import LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-!
# Pruebas adversariales de los Impuestos Especiales (Ley 38/1992)

Casos límite y trampas jurídicas sobre la formalización de la **Ley 38/1992, de 28 de diciembre, de
Impuestos Especiales** (`LeyEspanola/ImpuestosEspeciales/LeyImpuestosEspeciales.lean`). Los casos se
escriben contra el texto oficial del BOE (`fuentes/es/BOE-A-1992-28741.md`, consolidado a
30/09/2026), no contra los `example` del módulo probado: se busca la frontera exacta —la cerveza que
queda en el epígrafe 2 y la que salta al 3, los mil litros de biodiésel que pagan como el gasóleo, el
megavatio-hora del ferrocarril que paga 0,50 € y no un euro— y la propiedad que debe valer para todo
dato (la cuota del tabaco que nunca baja del tipo único, la tarifa del hidrocarburo que no cambia al
partir el envío, el ferrocarril que paga lo mismo sea cual sea la base).

Criterio de las fronteras: el texto dice «no superior a», «inferior a», «superior a», «no inferior
a», «al menos» y «más de»; el límite queda dentro del efecto cuando dice «no superior a», «no
inferior a» o «al menos» y fuera cuando dice «superior a», «inferior a» o «más de». Cada caso lleva
en el comentario la lectura que aplica.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(1 % = 100), como en `LeyEspanola.ImpuestosEspeciales.Tipos`; las magnitudes físicas, en la unidad
de cada epígrafe (miles de litros, toneladas, gigajulios, hectolitros, centésimas de hectolitro,
grados centesimales, mililitros).

Cobertura: siete bloques.

1. Cerveza (arts. 20.4, 21.2.a, 26.1 y 26.2, 15.9): los cinco cortes del epígrafe —1,2 % vol.,
   2,8 % vol., 11, 15 y 19 grados Plato— con la tolerancia de 0,2 grados del apartado 2, que mueve
   cada frontera veinte centésimas de grado y, en el epígrafe 5, cambia el tipo por grado.
2. Alcohol y bebidas alcohólicas (arts. 20.6, 23.5, 23.6, 34, 39, 40.2.a y 41): el hectolitro de
   alcohol puro, la destilación artesanal, el tope de 16 litros del cosechero y los tipos canarios.
3. Hidrocarburos (arts. 50.1 con sus tarifas 1.ª y 2.ª, 50 bis.1, 51.5, 51.6, 52 bis y 52 ter): los
   diecisiete epígrafes vivos de la tarifa 1.ª con el tipo general y el especial, los biocarburantes
   de los epígrafes 1.13 a 1.15, las remisiones de la tarifa 2.ª, el depósito portátil y las
   devoluciones del gasóleo profesional —con su tipo cero de 2026— y del agrícola.
4. Electricidad (arts. 93, 94.5, 97, 98, 99, 100, 102.2 y 103): la no sujeción de 100 kW, el límite
   de 50 MW, la reducción del 85 % y del 100 %, el tipo de 5,11269632 % y la cuota mínima de 0,50 €
   por MWh de las embarcaciones atracadas y del ferrocarril frente al euro de los demás usos.
5. Matriculación (arts. 65, 66, 70, 70 bis y 68): la sujeción por cilindrada, eslora y peso, los
   epígrafes por emisiones, los tipos por territorio, la exención del art. 66.1.d con sus cuatro
   años, la reducción del 50 % de la familia numerosa y la cuota.
6. Labores del tabaco (arts. 15.9 y 60.1): los cuatro epígrafes con su tipo proporcional, su tipo
   específico y su tipo único mínimo, y las cuatro fronteras exactas en que el mínimo deja de morder.
7. Propiedades de cierre: linealidad de la tarifa del hidrocarburo, monotonía de la cuota del tabaco
   con el precio, la cuota mínima del ferrocarril expresada como 0,50 € por MWh y el orden de los
   límites de la presunción comercial.

Hallazgos de esta pasada (ninguna discrepancia de derecho: los siete bloques dan el resultado del
BOE). Quedan dos límites de la representación, que se documentan aquí porque un caso razonable
los roza:

* La cuota del alcohol de un volumen inferior a 2,5 litros sale por debajo de la legal: el
  [LIE 20.8] obliga a pasar por centésimas de hectolitro de alcohol puro y `centesimasDeAlcoholPuro`
  trunca dos veces, de modo que un litro de bebida de 40 % vol. da 0 centésimas (0 €) cuando la
  cuota legal son 3,83 €. Caso: 1 litro de whisky de 40 % vol. Fuente: LIE arts. 20.8 y 39, y la
  simplificación de magnitudes enteras del docstring del módulo. No afecta a la liquidación por
  hectolitros, que es la unidad del impuesto.
* `ConsumoDeElectricidad` admite a la vez `uso85` y `uso100`, combinación que no existe en la Ley
  (un suministro tiene un destino). El módulo da prioridad a la reducción del 100 % y, con
  `minimoElectricoPeseALaReduccionDel100 := false`, el mínimo vuelve a aplicarse porque la rama del
  `match` ya no es la del uso del 100 %. Se fija el comportamiento con un caso y se explica.
-/

namespace LeyEspanola.Pruebas.AdversarialesIIEE

open LeyEspanola.ImpuestosEspeciales
open LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-! ## 1. Impuesto sobre la Cerveza (arts. 20.4, 21.2.a, 26.1 y 26.2) -/

/-- [LIE 20.4] Una bebida de 1,2 % vol. es analcohólica; el texto dice «no superior a». -/
example : esBebidaAnalcoholica 120 = true := by decide

/-- [LIE 20.4] Con 1,21 % vol. ya no es analcohólica. -/
example : esBebidaAnalcoholica 121 = false := by decide

/-- [LIE 26.1, epígrafe 1.a)] El grado Plato no interviene por debajo de 1,2 % vol.: una cerveza de
0,5 % vol. y 21 grados Plato sigue en el epígrafe 1.a) y no tributa. -/
example : epigrafeCervezaDeterminado 50 2100 = .unoA := by decide

/-- [LIE 26.1, epígrafe 1.a)] El límite de 1,2 % vol. entra: 120 centésimas de grado. -/
example : epigrafeCervezaDeterminado 120 2100 = .unoA := by decide

/-- [LIE 26.1, epígrafe 1.b)] Una centésima más de grado saca la cerveza del epígrafe 1.a) aunque el
grado Plato sea altísimo. -/
example : epigrafeCervezaDeterminado 121 2100 = .unoB := by decide

/-- [LIE 26.1, epígrafe 1.b)] El techo del epígrafe 1.b) es 2,8 % vol.: 280 centésimas. -/
example : epigrafeCervezaDeterminado 280 2100 = .unoB := by decide

/-- [LIE 26.1, epígrafe 2] Con 2,81 % vol. empieza a decidir el grado Plato. -/
example : epigrafeCerveza 281 900 = .dos := by decide

/-- [LIE 26.1, epígrafe 3] Alcanzar 11 grados Plato deja la cerveza de 2,81 % vol. en el epígrafe
3 sin tolerancia. -/
example : epigrafeCerveza 281 1100 = .tres := by decide

/-- [LIE 26.1, epígrafe 3] El techo del epígrafe 3 es 15 grados Plato. -/
example : epigrafeCerveza 281 1500 = .tres := by decide

/-- [LIE 26.1, epígrafe 4] 15,01 grados Plato ya es epígrafe 4. -/
example : epigrafeCerveza 281 1501 = .cuatro := by decide

/-- [LIE 26.1, epígrafe 4] El techo del epígrafe 4 es 19 grados Plato. -/
example : epigrafeCerveza 281 1900 = .cuatro := by decide

/-- [LIE 26.1, epígrafe 5] 19,01 grados Plato abren el epígrafe 5, que se exige por grado. -/
example : epigrafeCerveza 281 1901 = .cinco := by decide

/-- [LIE 26.2] La tolerancia de 0,2 grados son 20 centésimas de grado Plato. -/
example : toleranciaGradoPlato = 20 := by decide

/-- [LIE 26.2] Con la lectura adoptada el grado determinante es el declarado menos la tolerancia:
11,10 grados Plato se determinan como 10,90. -/
example : gradoPlatoDeterminante 1110 = 1090 := by decide

/-- [LIE 26.2] Con la lectura contraria la tolerancia no toca el grado declarado. -/
example : gradoPlatoDeterminante 1110 { toleranciaGradoPlatoReduceElGrado := false } = 1110 := by
  decide

/-- [LIE 26.2] La resta de la tolerancia trunca en cero: 0,10 grados Plato quedan en cero y no en un
número negativo. -/
example : gradoPlatoDeterminante 10 = 0 := by decide

/-- [LIE 26.1, epígrafe 2] [LIE 26.2] Por la tolerancia, 11,19 grados Plato todavía se determinan
como 10,99 y la cerveza sigue en el epígrafe 2 (7,48 €/hl). -/
example : epigrafeCervezaDeterminado 300 1119 = .dos := by decide

/-- [LIE 26.1, epígrafe 3] [LIE 26.2] A 11,20 grados Plato la tolerancia deja el grado en 11,00
justo: el epígrafe 3 entra y la cuota sube a 9,96 €/hl. -/
example : epigrafeCervezaDeterminado 300 1120 = .tres := by decide

/-- [LIE 26.1, epígrafe 3] Sin tolerancia la misma cerveza de 11,19 grados Plato ya es epígrafe 3:
la lectura del apartado 2 vale 2,48 € por hectolitro. -/
example : epigrafeCervezaDeterminado 300 1119 { toleranciaGradoPlatoReduceElGrado := false } =
    .tres := by decide

/-- [LIE 26.1, epígrafe 3] [LIE 26.2] La frontera de 15 grados Plato también se mueve veinte
centésimas: 15,20 grados se determinan como 15,00 y siguen en el epígrafe 3. -/
example : epigrafeCervezaDeterminado 300 1520 = .tres := by decide

/-- [LIE 26.1, epígrafe 4] Una centésima más (15,21) lleva al epígrafe 4. -/
example : epigrafeCervezaDeterminado 300 1521 = .cuatro := by decide

/-- [LIE 26.1, epígrafe 4] [LIE 26.2] 19,20 grados Plato se determinan como 19,00 y la cerveza se
queda en el epígrafe 4: la tolerancia retrasa el epígrafe 5. -/
example : epigrafeCervezaDeterminado 300 1920 = .cuatro := by decide

/-- [LIE 26.1, epígrafe 5] [LIE 26.2] 19,21 grados ya no: 19,01 abre el epígrafe 5. -/
example : epigrafeCervezaDeterminado 300 1921 = .cinco := by decide

/-- [LIE 26.1, epígrafe 5] Sin tolerancia, 19,20 grados serían epígrafe 5 y la cuota pasaría de
13,56 € a 17,47 € por hectolitro. -/
example : epigrafeCervezaDeterminado 300 1920 { toleranciaGradoPlatoReduceElGrado := false } =
    .cinco := by decide

/-- [LIE 26.1, epígrafe 5] En el epígrafe 5 la cuota es 0,91 € por hectolitro y grado Plato: 19,01
grados dan 17,29 €. -/
example : cuotaCervezaPorHectolitro 300 1921 = 1729 := by decide

/-- [LIE 26.1, epígrafe 5] [LIE 26.2] 20 grados declarados se determinan como 19,80 y dan 18,01 €
por hectolitro, ya por encima de los 13,56 € del epígrafe 4. -/
example : cuotaCervezaPorHectolitro 300 2000 = 1801 := by decide

/-- [LIE 26.1, epígrafe 5] 21 grados Plato dan 18,92 €: la división por cien trunca los 18,928 €
exactos. -/
example : cuotaCervezaPorHectolitro 300 2100 = 1892 := by decide

/-- [LIE 26.1, epígrafe 4] La cuota del epígrafe 4 no depende del grado Plato exacto: 15,40 y 19,20
grados pagan los mismos 13,56 €. -/
example : cuotaCervezaPorHectolitro 300 1540 = 1356 := by decide

/-- [LIE 26.1, epígrafe 4] [LIE 26.2] Una cerveza que declara 19,20 grados Plato paga los 13,56 €
del epígrafe 4 porque la tolerancia la deja en 19,00. -/
example : cuotaCervezaPorHectolitro 300 1920 = 1356 := by decide

/-- [LIE 26.1, epígrafe 3] El epígrafe 3 paga 9,96 € por hectolitro. -/
example : cuotaCervezaPorHectolitro 300 1300 = 996 := by decide

/-- [LIE 26.1, epígrafe 2] El epígrafe 2 paga 7,48 € por hectolitro. -/
example : cuotaCervezaPorHectolitro 300 900 = 748 := by decide

/-- [LIE 26.1, epígrafe 1.b)] El epígrafe 1.b) paga 2,75 € por hectolitro con cualquier grado
Plato. -/
example : cuotaCervezaPorHectolitro 280 2100 = 275 := by decide

/-- [LIE 26.1, epígrafe 1.a)] El epígrafe 1.a) no paga nada. -/
example : cuotaCervezaPorHectolitro 120 2100 = 0 := by decide

/-- [LIE 26.1, epígrafe 5] El epígrafe 5 no tiene tipo fijo: su «tipo» es cero porque la cuota se
calcula por grado Plato en `cuotaCervezaPorHectolitro`. -/
example : tipoCerveza .cinco = 0 := by decide

/-- [LIE 26.1, epígrafe 5] El tipo del epígrafe 5 es 0,91 € por hectolitro y grado Plato, o 91 céntimos. -/
example : tipoPorGradoPlatoCerveza = 91 := by decide

/-- [LIE 21.2.a)] La franquicia del viajero llega a 16 litros de cerveza. -/
example : exentaLaImportacionDelViajero { edad := 18, litrosDeCerveza := 16 } = true := by decide

/-- [LIE 21.2.a)] Con 17 litros de cerveza la franquicia no cubre el equipaje. -/
example : exentaLaImportacionDelViajero { edad := 18, litrosDeCerveza := 17 } = false := by decide

/-- [LIE 21.2.a)] A los diecisiete años no hay franquicia: la Ley dice «mayores de diecisiete». -/
example : exentaLaImportacionDelViajero { edad := 17, litrosDeCerveza := 1 } = false := by decide

/-- [LIE 15.9] La cerveza se presume no comercial hasta 110 litros. -/
example : limiteNoComercial .cervezas = 110 := by decide

/-- [LIE 15.9] Alcanzar los 110 litros no dispara la presunción: el texto dice «exceda». -/
example : sePresumeComercial .cervezas 110 = false := by decide

/-- [LIE 15.9] Un litro más sí. -/
example : sePresumeComercial .cervezas 111 = true := by decide

/-- [LIE 26.1] El epígrafe 5 no puede costar menos que el 4: a partir de 19 grados el precio por
grado (0,91 €) ya supera el tipo plano del epígrafe 4. -/
theorem el_epigrafe_cinco_no_es_mas_barato :
    tipoCerveza .cuatro < tipoPorGradoPlatoCerveza * 1900 / 100 := by decide

/-- [LIE 26.2] La tolerancia retrasa el epígrafe 5 veinte centésimas: los mismos 19,20 grados van al
epígrafe 4 con la lectura adoptada y al 5 con la literal, donde el tipo pasa de 13,56 € a 17,47 € por
hectolitro. -/
theorem la_tolerancia_retrasa_el_epigrafe_cinco :
    epigrafeCervezaDeterminado 300 1920 = .cuatro ∧
      epigrafeCervezaDeterminado 300 1920 { toleranciaGradoPlatoReduceElGrado := false } = .cinco :=
  by decide

/-- [LIE 26.1, epígrafe 1.a)] Por debajo de 1,2 % vol. la cuota es cero cualquiera que sea el grado
Plato y cualquiera que sea la lectura de la tolerancia. -/
theorem la_cerveza_sin_alcohol_no_tributa_nunca (p : Nat) (c : Criterios) :
    cuotaCervezaPorHectolitro 100 p c = 0 := by
  simp [cuotaCervezaPorHectolitro, epigrafeCervezaDeterminado, epigrafeCerveza, tipoCerveza]

/-- [LIE 26.1, epígrafe 1.b)] Con 1,21 % vol. la cuota ya no depende del grado Plato: son siempre
2,75 € por hectolitro. -/
theorem la_cerveza_de_121_centesimas_paga_275 (p : Nat) (c : Criterios) :
    cuotaCervezaPorHectolitro 121 p c = 275 := by
  simp [cuotaCervezaPorHectolitro, epigrafeCervezaDeterminado, epigrafeCerveza, tipoCerveza]

/-! ## 2. Alcohol y bebidas derivadas (arts. 20.6, 23.5, 23.6, 34, 39, 40.2.a y 41) -/

/-- [LIE 20.6] El destilador artesanal no puede pasar de 10 hectolitros de alcohol puro al año. -/
example : esDestiladorArtesanal 10 = true := by decide

/-- [LIE 20.6] Con 11 hectolitros deja de ser artesanal. -/
example : esDestiladorArtesanal 11 = false := by decide

/-- [LIE 39] El tipo del alcohol es 958,94 € por hectolitro de alcohol puro. -/
example : tipoAlcohol false = eurosC 958 94 := by decide

/-- [LIE 39] [LIE 23.6] En Canarias, 750,36 € por hectolitro de alcohol puro. -/
example : tipoAlcohol true = eurosC 750 36 := by decide

/-- [LIE 20.8] [LIE 39] Un hectolitro de bebida de 40 % vol. son 40 centésimas de hectolitro de
alcohol puro. -/
example : centesimasDeAlcoholPuro 4000 100 = 40 := by decide

/-- [LIE 20.8] Un hectolitro de bebida de 15 % vol. son 15 centésimas de alcohol puro. -/
example : centesimasDeAlcoholPuro 1500 100 = 15 := by decide

/-- [LIE 20.8] El producto del grado por el volumen trunca: 2,5 hectolitros de 43 % vol. dan 107
centésimas de alcohol puro y no 107,5. -/
example : centesimasDeAlcoholPuro 4300 250 = 107 := by decide

/-- [LIE 39] Un hectolitro de 40 % vol. paga 383,57 € en la península: 40 centésimas a 958,94 €. -/
example : cuotaAlcohol (centesimasDeAlcoholPuro 4000 100) false = eurosC 383 57 := by decide

/-- [LIE 39] La cuota del alcohol a 43 centésimas de hectolitro de alcohol puro: 412,34 €, porque el
céntimo final (412,3442 €) se trunca. -/
example : cuotaAlcohol 43 false = 41234 := by decide

/-- [LIE 39] Un cuarto de hectolitro de alcohol puro paga 239,73 €: el tipo por hectolitro se divide
en centésimas y trunca 239,735 €. -/
example : cuotaAlcohol 25 false = 23973 := by decide

/-- [LIE 39] [LIE 23.6] Las mismas 40 centésimas en Canarias: 300,14 €. -/
example : cuotaAlcohol 40 true = 30014 := by decide

/-- [LIE 39] Sin alcohol puro no hay cuota. -/
example : cuotaAlcohol 0 false = 0 := by decide

/-- [LIE 20.8] La doble truncación de las centésimas deja sin cuota el litro de whisky: 1 litro de
40 % vol. (1 centésima de hectolitro) da 0 centésimas de alcohol puro y, por tanto, 0 €, frente a los
3,83 € que salen de 0,004 hectolitros de alcohol puro. Es el límite de representación documentado en
el docstring, no una regla de la Ley. -/
example : cuotaAlcohol (centesimasDeAlcoholPuro 4000 1) false = 0 := by decide

/-- [LIE 20.8] Con tres litros la truncación ya da una centésima de alcohol puro (1,2). -/
example : centesimasDeAlcoholPuro 4000 3 = 1 := by decide

/-- [LIE 40.2.a.4.º] La base de la tarifa primera de la destilación artesanal: 500 litros de caldera,
50 grados y 3 días dan 1.200 centésimas de hectolitro de alcohol puro. -/
example : baseTarifaPrimeraDestilacion 500 5000 3 = 1200 := by decide

/-- [LIE 40.2.a.4.º] La misma fórmula con datos que no son redondos: 777 litros, 43,21 grados y 2
días dan 1.074 centésimas (1.074,37 truncado). -/
example : baseTarifaPrimeraDestilacion 777 4321 2 = 1074 := by decide

/-- [LIE 40.2.a.5.º] El tipo de la tarifa primera es 839,15 € por hectolitro de alcohol puro. -/
example : tipoDestilacionArtesanal false = eurosC 839 15 := by decide

/-- [LIE 40.2.a.5.º] [LIE 23.6] En Canarias, 653,34 €. -/
example : tipoDestilacionArtesanal true = eurosC 653 34 := by decide

/-- [LIE 40.2.a)] La cuota de la tarifa primera con la base anterior: 10.069,80 €. -/
example : cuotaDestilacionArtesanal 500 5000 3 false = euros 10069 + 80 := by decide

/-- [LIE 41] El tipo del cosechero es 226,36 € por hectolitro de alcohol puro. -/
example : tipoCosechero false = eurosC 226 36 := by decide

/-- [LIE 41] [LIE 23.6] En Canarias, 175,40 €. -/
example : tipoCosechero true = eurosC 175 40 := by decide

/-- [LIE 41] El tipo del cosechero se limita a 16 litros de alcohol puro por cosechero y año. -/
example : limiteCosecheroLitros = 16 := by decide

/-- [LIE 41] Los 16 litros del tope pagan 36,21 €: 0,16 hectolitros a 226,36 €. -/
example : cuotaCosechero 16 false = euros 36 + 21 := by decide

/-- [LIE 41] Un litro más no añade cuota: el exceso queda fuera del tipo reducido. -/
example : cuotaCosechero 17 false = cuotaCosechero 16 false := by decide

/-- [LIE 41] Ocho litros pagan la mitad que el tope: 18,10 €. -/
example : cuotaCosechero 8 false = euros 18 + 10 := by decide

/-- [LIE 41] [LIE 23.6] El tope de 16 litros en Canarias: 28,06 €. -/
example : cuotaCosechero 16 true = 2806 := by decide

/-- [LIE 34] Los productos intermedios de hasta 15 % vol. pagan 38,48 € por hectolitro. -/
example : tipoProductosIntermedios false false = eurosC 38 48 := by decide

/-- [LIE 34] Los de más de 15 % vol., 64,13 €. -/
example : tipoProductosIntermedios true false = eurosC 64 13 := by decide

/-- [LIE 23.5] En Canarias, 30,14 € para los de hasta 15 % vol. -/
example : tipoProductosIntermedios false true = eurosC 30 14 := by decide

/-- [LIE 23.5] Y 50,21 € para los demás. -/
example : tipoProductosIntermedios true true = eurosC 50 21 := by decide

/-- [LIE 34] Medio hectolitro de producto intermedio de hasta 15 % vol. paga 19,24 €. -/
example : cuotaProductosIntermedios 50 false false = eurosC 19 24 := by decide

/-- [LIE 34] Hectolitro y medio de producto de más de 15 % vol.: 96,19 € (96,195 truncado). -/
example : cuotaProductosIntermedios 150 true false = 9619 := by decide

/-- [LIE 39] [LIE 23.6] El alcohol canario paga 208,58 € menos por hectolitro de alcohol puro. -/
theorem el_alcohol_canario_paga_menos :
    tipoAlcohol false - tipoAlcohol true = eurosC 208 58 := by decide

/-- [LIE 39] [LIE 40.2.a.5.º] El tipo del destilador artesanal es menor que el general en los dos
territorios: el régimen es un beneficio, no un recargo. -/
theorem el_artesanal_paga_menos (canarias : Bool) :
    tipoDestilacionArtesanal canarias < tipoAlcohol canarias := by
  cases canarias <;> decide

/-- [LIE 40.2.a.4.º] Sin días de autorización no hay base: la tarifa primera se pide por días. -/
theorem sin_dias_no_hay_base (litrosDeCaldera gradoCent : Nat) :
    baseTarifaPrimeraDestilacion litrosDeCaldera gradoCent 0 = 0 := by
  unfold baseTarifaPrimeraDestilacion
  simp

/-- [LIE 41] Pasado el tope de 16 litros la cuota del cosechero no crece, porque el tipo reducido no
alcanza al exceso. -/
theorem el_tope_del_cosechero_corta_la_cuota (litros : Nat) (h : limiteCosecheroLitros < litros)
    (canarias : Bool) :
    cuotaCosechero litros canarias = cuotaCosechero limiteCosecheroLitros canarias := by
  unfold cuotaCosechero
  have hmin : minCentimos litros limiteCosecheroLitros = limiteCosecheroLitros :=
    Nat.min_eq_right (Nat.le_of_lt h)
  rw [hmin]
  rfl

/-! ## 3. Impuesto sobre Hidrocarburos (arts. 50.1, 50 bis.1, 51.5, 51.6, 52 bis y 52 ter) -/

/-- [LIE 50.1, tarifa 1.ª] El gasóleo de uso general tiene 307 € de tipo general por 1.000 litros. -/
example : tipoGeneral .unoTres = euros 307 := by decide

/-- [LIE 50.1, tarifa 1.ª] Y 72 € de tipo especial. -/
example : tipoEspecial .unoTres = euros 72 := by decide

/-- [LIE 50.1] El tipo de gravamen del gasóleo de uso general es la suma: 379 € por 1.000 litros. -/
example : tipoGravamen .unoTres = euros 379 := by decide

/-- [LIE 50.1] El gasóleo bonificado del epígrafe 1.4: 78,71 € más 18 € dan 96,71 € por 1.000
litros. -/
example : tipoGravamen .unoCuatro = eurosC 96 71 := by decide

/-- [LIE 50.1] El fuelóleo del epígrafe 1.5 tributa por tonelada: 14 € más 3 € dan 17 €. -/
example : tipoGravamen .unoCinco = euros 17 := by decide

/-- [LIE 50.1] El GLP para uso general no lleva tipo especial: 57,47 € por tonelada. -/
example : tipoGravamen .unoSeis = eurosC 57 47 := by decide

/-- [LIE 50.1] El GLP para usos distintos de carburante: 15 € por tonelada, sin tipo especial. -/
example : tipoGravamen .unoOcho = euros 15 := by decide

/-- [LIE 50.1] El gas natural de uso general: 1,15 € por gigajulio. -/
example : tipoGravamen .unoNueve = 115 := by decide

/-- [LIE 50.1] El gas natural de uso profesional sin cogeneración: 0,15 € por gigajulio. -/
example : tipoGravamen .unoDiezDos = 15 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol mezclado con gasolina de 98 I.O. (epígrafe 1.13.a) paga
503,92 € por 1.000 litros: 431,92 € generales más 72 € especiales. -/
example : tipoGravamen .unoTreceA = eurosC 503 92 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol mezclado con las demás gasolinas o sin mezclar (1.13.b):
472,69 € por 1.000 litros. -/
example : tipoGravamen .unoTreceB = eurosC 472 69 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El biodiésel para uso como carburante (1.14) paga los mismos 379 € por
1.000 litros que el gasóleo de uso general. -/
example : tipoGravamen .unoCatorce = tipoGravamen .unoTres := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El biodiésel para combustible y el biometanol (1.15) pagan los mismos
96,71 € que el gasóleo bonificado. -/
example : tipoGravamen .unoQuince = tipoGravamen .unoCuatro := by decide

/-- [LIE 50.1] El queroseno para uso general: 306 € más 72 € dan 378 € por 1.000 litros. -/
example : tipoGravamen .unoOnce = euros 378 := by decide

/-- [LIE 50.1] El queroseno para usos distintos de carburante: 78,71 € por 1.000 litros, sin tipo
especial. -/
example : tipoGravamen .unoDoce = eurosC 78 71 := by decide

/-- [LIE 50.1] Las gasolinas con plomo del epígrafe 1.1: 433,79 € más 72 € dan 505,79 €. -/
example : tipoGravamen .unoUno = eurosC 505 79 := by decide

/-- [LIE 50.1] El fuelóleo se cuenta por toneladas. -/
example : unidadDe .unoCinco = .toneladas := by decide

/-- [LIE 50.1] El gas natural se cuenta por gigajulios. -/
example : unidadDe .unoNueve = .gigajulios := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El biocarburante del epígrafe 1.13.a se cuenta por miles de litros. -/
example : unidadDe .unoTreceA = .milesDeLitros := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El biocarburante del epígrafe 1.15 también se cuenta por miles de
litros, aunque tribute como combustible. -/
example : unidadDe .unoQuince = .milesDeLitros := by decide

/-- [LIE 50.1] 500 toneladas de fuelóleo a 17 € la tonelada: 8.500 €. -/
example : cuotaHidrocarburos .unoCinco 500 = euros 8500 := by decide

/-- [LIE 50.1] Diez mil litros de gasóleo de uso general (10 unidades del epígrafe 1.3): 3.790 €. -/
example : cuotaHidrocarburos .unoTres 10 = euros 3790 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] Diez mil litros de biodiésel para carburante pagan lo mismo que el
gasóleo: 3.790 €. -/
example : cuotaHidrocarburos .unoCatorce 10 = euros 3790 := by decide

/-- [LIE 50.1] Cien gigajulios de gas natural de uso general: 115 €. -/
example : cuotaHidrocarburos .unoNueve 100 = 11500 := by decide

/-- [LIE 50.1, tarifa 2.ª] El epígrafe 2.20 (desechos de aceites) remite al 1.5, el del fuelóleo. -/
example : tipoGravamenTarifaDos .dosVeinte = euros 17 := by decide

/-- [LIE 50.1, tarifa 2.ª] El epígrafe 2.2 (benzoles) remite al 1.1, el de las gasolinas con
plomo. -/
example : tipoGravamenTarifaDos .dosDos = eurosC 505 79 := by decide

/-- [LIE 50.1, tarifa 2.ª] El epígrafe 2.13.1 remite al 1.10.1: 0,65 € por gigajulio. -/
example : tipoGravamenTarifaDos .dosTreceUno = 65 := by decide

/-- [LIE 50.1, tarifa 2.ª] El epígrafe 2.13.2 remite al 1.10.2: 0,15 € por gigajulio. -/
example : tipoGravamenTarifaDos .dosTreceDos = 15 := by decide

/-- [LIE 50.1, tarifa 2.ª] Los aceites crudos para uso general remiten al queroseno de uso
general. -/
example : remisionTarifaDos .dosCinco = .unoOnce := by decide

/-- [LIE 50.1, tarifa 2.ª] Los aceites crudos para usos distintos de carburante remiten al 1.12. -/
example : remisionTarifaDos .dosSeis = .unoDoce := by decide

/-- [LIE 50.1] Los epígrafes de la tarifa 1.ª con tipo especial son once. -/
example : epigrafesConTipoEspecial.length = 11 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol mezclado con las demás gasolinas (1.13.b) paga menos que el
mezclado con la gasolina de 98 I.O. (1.13.a): el epígrafe sigue a la gasolina con la que se mezcla, no
al biocarburante. Los epígrafes 1.16 y 1.17, suprimidos, no tienen constructor: la tarifa viva tiene
diecisiete epígrafes. -/
example : tipoGravamen .unoTreceB < tipoGravamen .unoTreceA := by decide

/-- [LIE 51.5] El depósito portátil exento de un turismo son 10 litros. -/
example : limiteDepositoPortatil = 10 := by decide

/-- [LIE 51.6] El de un vehículo comercial, 200 litros. -/
example : limiteDepositoComercial = 200 := by decide

/-- [LIE 51.5] Diez litros en depósito portátil están exentos. -/
example : exentaLaImportacionDeCarburante 10 false = true := by decide

/-- [LIE 51.5] Once litros ya no: el límite se rebasa con el litro siguiente. -/
example : exentaLaImportacionDeCarburante 11 false = false := by decide

/-- [LIE 51.6] Doscientos litros en un vehículo comercial están exentos. -/
example : exentaLaImportacionDeCarburante 200 true = true := by decide

/-- [LIE 51.6] Doscientos uno, no. -/
example : exentaLaImportacionDeCarburante 201 true = false := by decide

/-- [LIE 51.5] [LIE 51.6] Un turismo no hereda los 200 litros del vehículo comercial. -/
example : exentaLaImportacionDeCarburante 200 false = false := by decide

/-- [LIE 52 bis.6.a)] El tipo estatal de la devolución con los tipos vigentes: 1 € del tipo general
(307 - 306) y 24 € del especial (72 - 48) dan 25 € por 1.000 litros. -/
example : tipoEstatalDeDevolucion (tipoGeneral .unoTres) (tipoEspecial .unoTres) = euros 25 := by
  decide

/-- [LIE 52 bis.6.a)] Si el tipo general baja de 306 €, la resta se trunca en cero: no hay tipo
negativo. -/
example : tipoEstatalDeDevolucion 30000 7200 = euros 24 := by decide

/-- [LIE 52 bis.6.a)] Con los tipos por debajo de los sustraendos, el tipo de la devolución es
cero. -/
example : tipoEstatalDeDevolucion 30600 4800 = 0 := by decide

/-- [LIE 52 bis.6.a)] Cada euro que sube el tipo general por encima de 306 € se traslada a la
devolución. -/
example : tipoEstatalDeDevolucion 30800 4900 = 300 := by decide

/-- [LIE 52 bis.6] El tipo de la devolución vigente en 2026 es cero por la nota de vigencia. -/
example : tipoDeDevolucionVigente = 0 := by decide

/-- [LIE 52 bis.6.a)] Con el tipo del apartado 6.a) la devolución vuelve a ser de 25 €. -/
example : tipoDeDevolucionVigente false = euros 25 := by decide

/-- [LIE 52 bis.6.c)] El tope anual de un taxi son 5.000 litros. -/
example : limiteAnualDeDevolucion .taxi = 5000 := by decide

/-- [LIE 52 bis.6.c)] El de un camión o un autobús, 50.000 litros. -/
example : limiteAnualDeDevolucion .viajeros = 50000 := by decide

/-- [LIE 52 bis.4] Cincuenta mil litros de un camión con el tipo del apartado 6.a): 1.250 €. -/
example : devolucionDelGasoleoProfesional .viajeros 50 (tipoCeroTemporal := false) = euros 1250 := by
  decide

/-- [LIE 52 bis.6.c)] Cinco mil litros de un taxi: 125 €. -/
example : devolucionDelGasoleoProfesional .taxi 5 (tipoCeroTemporal := false) = euros 125 := by
  decide

/-- [LIE 52 bis.6.c)] El tope del taxi corta la devolución: cincuenta mil litros devuelven lo mismo
que cinco mil, 125 €, y no diez veces más. -/
example : devolucionDelGasoleoProfesional .taxi 50 (tipoCeroTemporal := false) = euros 125 := by
  decide

/-- [LIE 52 bis.6] Con el tipo cero vigente, ni el camión ni el taxi devuelven nada. -/
example : devolucionDelGasoleoProfesional .mercancias 50 = 0 := by decide

/-- [LIE 52 ter] El gasóleo agrícola devuelve 63,71 € por 1.000 litros. -/
example : tipoDeDevolucionDelGasoleoAgricola = eurosC 63 71 := by decide

/-- [LIE 52 ter] Cien mil litros de gasóleo agrícola devuelven 6.371 €. -/
example : devolucionDelGasoleoAgricola 100 = euros 6371 := by decide

/-- [LIE 52 ter] La devolución agrícola es lineal: no tiene tope anual, a diferencia de la del
gasóleo profesional. -/
example : devolucionDelGasoleoAgricola 200 = 2 * devolucionDelGasoleoAgricola 100 := by decide

/-- [LIE 50.1] Los seis epígrafes sin tipo especial se gravan con su único tipo: el 1.6, el 1.8, el
1.9, el 1.10.1, el 1.10.2 y el 1.12. -/
theorem seis_epigrafes_sin_tipo_especial :
    tipoGravamen .unoSeis = tipoGeneral .unoSeis ∧
      tipoGravamen .unoOcho = tipoGeneral .unoOcho ∧
        tipoGravamen .unoNueve = tipoGeneral .unoNueve ∧
          tipoGravamen .unoDiezUno = tipoGeneral .unoDiezUno ∧
            tipoGravamen .unoDiezDos = tipoGeneral .unoDiezDos ∧
              tipoGravamen .unoDoce = tipoGeneral .unoDoce := by decide

/-- [LIE 50.1] La tarifa es lineal en la cantidad: partir un envío en dos no cambia la cuota total,
porque no hay escalones ni mínimos por operación. -/
theorem partir_el_envio_no_cambia_la_cuota (e : EpigrafeHidrocarburo) (a b : Nat) :
    cuotaHidrocarburos e (a + b) = cuotaHidrocarburos e a + cuotaHidrocarburos e b := by
  unfold cuotaHidrocarburos
  exact Nat.mul_add (tipoGravamen e) a b

/-- [LIE 50.1] [LIE 50 bis.1] El biodiésel paga exactamente como el gasóleo de uso general para
cualquier volumen: el beneficio de los biocarburantes no está en el tipo. -/
theorem el_biodiesel_paga_como_el_gasoleo (milesDeLitros : Nat) :
    cuotaHidrocarburos .unoCatorce milesDeLitros = cuotaHidrocarburos .unoTres milesDeLitros := by
  rfl

/-- [LIE 50.1, tarifa 2.ª] Ningún epígrafe de la tarifa 2.ª baja de los 15 céntimos por unidad: los
que remiten al gas natural profesional pagan 0,15 € por gigajulio. -/
theorem la_tarifa_dos_nunca_es_cero (e : EpigrafeTarifaDos) : 15 ≤ tipoGravamenTarifaDos e := by
  cases e <;> decide

/-- [LIE 51.5] Por debajo del límite del depósito portátil la importación está exenta para cualquier
cantidad entera. -/
theorem el_deposito_portatil_exime_hasta_el_limite (litros : Nat) (h : litros ≤ limiteDepositoPortatil) :
    exentaLaImportacionDeCarburante litros false = true := by
  unfold exentaLaImportacionDeCarburante limiteDepositoPortatil at *
  simp [h]

/-- [LIE 52 bis.6.c)] El tope del taxi corta la devolución del gasóleo profesional, igual que el del
camión: 50.000 litros de taxi devuelven lo mismo que 5.000. -/
theorem el_tope_del_taxi_corta_la_devolucion (miles : Nat) (h : 5 < miles) :
    devolucionDelGasoleoProfesional .taxi miles (tipoCeroTemporal := false) =
      devolucionDelGasoleoProfesional .taxi 5 (tipoCeroTemporal := false) := by
  unfold devolucionDelGasoleoProfesional tipoDeDevolucionVigente
  have hmin : minCentimos miles 5 = 5 := Nat.min_eq_right (Nat.le_of_lt h)
  rw [show limiteAnualDeDevolucion .taxi / 1000 = 5 from rfl, hmin]
  rfl

/-- [LIE 52 bis.6] Con el tipo cero de 2026 la devolución del gasóleo profesional es cero para todo
volumen y todo vehículo: el tope anual deja de tener efecto. -/
theorem el_tipo_cero_anula_toda_devolucion (v : VehiculoDeGasoleoProfesional) (miles : Nat) :
    devolucionDelGasoleoProfesional v miles = 0 := by
  simp [devolucionDelGasoleoProfesional, tipoDeDevolucionVigente]

/-- [LIE 52 ter] La devolución del gasóleo agrícola crece con los litros empleados. -/
theorem el_gasoleo_agricola_crece (a b : Nat) (h : a ≤ b) :
    devolucionDelGasoleoAgricola a ≤ devolucionDelGasoleoAgricola b := by
  unfold devolucionDelGasoleoAgricola
  exact Nat.mul_le_mul_left _ h

/-! ## 4. Impuesto Especial sobre la Electricidad (arts. 93 a 104) -/

/-- [LIE 93] El autoconsumo de 100 kW de generadores no está sujeto: el texto dice «no superior a
100 kilovatios». -/
example : noSujetaLaElectricidad 100 = true := by decide

/-- [LIE 93] Con 101 kW el autoconsumo entra en el impuesto. -/
example : noSujetaLaElectricidad 101 = false := by decide

/-- [LIE 94.5] La potencia instalada máxima de la exención de renovables es de 50 MW. -/
example : potenciaMaximaExentaMW = 50 := by decide

/-- [LIE 94.5] Una instalación de 50 MW está exenta. -/
example : exentaLaElectricidad .renovablesCogeneracionResiduos 50 = true := by decide

/-- [LIE 94.5] Una de 51 MW no lo está. -/
example : exentaLaElectricidad .renovablesCogeneracionResiduos 51 = false := by decide

/-- [LIE 94.6] La exención de las pilas de combustible no tiene límite de potencia. -/
example : exentaLaElectricidad .pilasDeCombustible 500 = true := by decide

/-- [LIE 98.1] La reducción por riegos agrícolas es del 85 %: 8.500 puntos básicos. -/
example : porcentajeDeReduccion85 = 8500 := by decide

/-- [LIE 98.2] [LIE 98.3] La reducción por embarcaciones atracadas y ferrocarril es del 100 %. -/
example : porcentajeDeReduccion100 = 10000 := by decide

/-- [LIE 98] Sin uso declarado no hay reducción. -/
example : porcentajeDeReduccion { } = 0 := by decide

/-- [LIE 98.1] El suministro para riego agrícola deja la base liquidable en el 15 %. -/
example : baseLiquidableElectricidad { baseImponible := euros 100, uso85 := some .riegosAgricolas } =
    euros 15 := by decide

/-- [LIE 98.2] El suministro a un buque atracado deja la base liquidable en cero. -/
example : baseLiquidableElectricidad
    { baseImponible := euros 300, uso100 := some .embarcacionesAtracadas } = 0 := by decide

/-- [LIE 98.3] El suministro al ferrocarril, también. -/
example : baseLiquidableElectricidad { baseImponible := euros 300, uso100 := some .ferrocarril } =
    0 := by decide

/-- [LIE 98] Sobre una base de un céntimo la reducción del 85 % se trunca en cero y la base
liquidable no baja de cero ni cambia. -/
example : baseLiquidableElectricidad { baseImponible := 1 } = 1 := by decide

/-- [LIE 99.1] El tipo del impuesto es el 5,11269632 %, llevado a diezmillonésimas de punto
porcentual. -/
example : tipoElectricidadEnDiezmillonesimas = 511269632 := by decide

/-- [LIE 99.1] El denominador del tipo es 10¹⁰. -/
example : denominadorDelTipoElectricidad = 10000000000 := by decide

/-- [LIE 99.1] [LIE 100] Una base liquidable de 1.000 € paga 51,12 €. -/
example : cuotaIntegraElectrica (euros 1000) = euros 51 + 12 := by decide

/-- [LIE 99.1] Una base de 100 € paga 5,11 €: los 5,11269632 € se truncan al céntimo. -/
example : cuotaIntegraElectrica (euros 100) = 511 := by decide

/-- [LIE 99.1] Un céntimo de base no devenga cuota íntegra: el 5,11269632 % de un céntimo se trunca
en cero. -/
example : cuotaIntegraElectrica 1 = 0 := by decide

/-- [LIE 99.2.a)] El mínimo de los usos industriales, embarcaciones atracadas y ferrocarril es 0,50 €
por MWh. -/
example : minimoPorMWh { usoIndustrial := some .altaTension } = 50 := by decide

/-- [LIE 99.2.b)] El mínimo de los demás usos es 1 € por MWh. -/
example : minimoPorMWh { } = 100 := by decide

/-- [LIE 99.2.a)] [LIE 98.3] El ferrocarril tiene el mínimo reducido sin declarar uso industrial
alguno. -/
example : minimoPorMWh { uso100 := some .ferrocarril } = 50 := by decide

/-- [LIE 99.2.a)] [LIE 98.2] El buque atracado en puerto, también. -/
example : minimoPorMWh { uso100 := some .embarcacionesAtracadas } = 50 := by decide

/-- [LIE 99.2.a)] [LIE 99.3.b)] El riego agrícola en baja tensión es uso industrial a efectos del
mínimo. -/
example : minimoPorMWh { usoIndustrial := some .bajaTensionRiegoAgricola } = 50 := by decide

/-- [LIE 99.2.b)] Un suministro para riego agrícola sin uso industrial declarado soporta el mínimo
general del euro. -/
example : minimoPorMWh { uso85 := some .riegosAgricolas } = 100 := by decide

/-- [LIE 99.2] Diez megavatios-hora de uso general devengan 10 € de cuota mínima. -/
example : cuotaMinimaElectrica { megavatiosHora := 10 } = euros 10 := by decide

/-- [LIE 99.2.a)] Dos megavatios-hora al ferrocarril devengan 1 € de cuota mínima. -/
example : cuotaMinimaElectrica { megavatiosHora := 2, uso100 := some .ferrocarril } = euros 1 := by
  decide

/-- [LIE 99.2.a)] Dos megavatios-hora a un buque atracado, también 1 €. -/
example : cuotaMinimaElectrica
    { megavatiosHora := 2, uso100 := some .embarcacionesAtracadas } = euros 1 := by decide

/-- [LIE 98.3] [LIE 99.2.a)] Dos megavatios-hora al ferrocarril con base de 300 €: la base
liquidable es cero y la cuota es el mínimo de 1 €, o 0,50 € por MWh. -/
example : cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .ferrocarril } =
    euros 1 := by decide

/-- [LIE 98.3] [LIE 99.4] Con la lectura que no aplica el mínimo a la reducción del 100 %, la misma
electricidad de ferrocarril no paga nada. -/
example : cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .ferrocarril }
    { minimoElectricoPeseALaReduccionDel100 := false } = 0 := by decide

/-- [LIE 98.2] [LIE 99.2.a)] Dos megavatios-hora a un buque atracado con base de 300 €: 1 €, el
mínimo de 0,50 € por MWh. -/
example : cuotaElectrica
    { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .embarcacionesAtracadas } =
      euros 1 := by decide

/-- [LIE 98.2] Con la lectura contraria, el buque atracado no paga nada. -/
example : cuotaElectrica
    { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .embarcacionesAtracadas }
      { minimoElectricoPeseALaReduccionDel100 := false } = 0 := by decide

/-- [LIE 98] Un suministro con los dos usos declarados a la vez —combinación que la Ley no
contempla— se resuelve por la reducción del 100 %; con la lectura que excluye el mínimo de esa
reducción, la rama del `match` ya no es la suya y el mínimo vuelve a aplicarse: 2 MWh de ferrocarril
pagan 1 € igualmente. -/
example : cuotaElectrica
    { baseImponible := euros 300, megavatiosHora := 2, uso85 := some .riegosAgricolas,
      uso100 := some .ferrocarril } { minimoElectricoPeseALaReduccionDel100 := false } = euros 1 := by
  decide

/-- [LIE 100] Un suministro industrial de 10.000 € de base y 10 MWh paga 511,26 €: la cuota íntegra
supera con holgura el mínimo de 5 €. -/
example : cuotaElectrica { baseImponible := euros 10000, megavatiosHora := 10,
                           usoIndustrial := some .altaTension } = euros 511 + 26 := by decide

/-- [LIE 99.2] Con base de un céntimo y 1 MWh la cuota íntegra es cero y manda el mínimo: 0,50 € por
el uso industrial. -/
example : cuotaElectrica { baseImponible := 1, megavatiosHora := 1,
                           usoIndustrial := some .altaTension } = 50 := by decide

/-- [LIE 99.2.b)] El mismo céntimo sin uso industrial: 1 €. -/
example : cuotaElectrica { baseImponible := 1, megavatiosHora := 1 } = 100 := by decide

/-- [LIE 99.2.a)] Con base de 10 € y 1 MWh la cuota íntegra (51 céntimos) ya supera el mínimo
industrial (50 céntimos): manda la íntegra. -/
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                           usoIndustrial := some .altaTension } = 51 := by decide

/-- [LIE 98.1.f)] La reducción del 5 % de compras no exime del mínimo: con base de 10 € y 1 MWh la
cuota íntegra es de 7 céntimos y manda el euro. -/
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                           uso85 := some .comprasElectricidadMasDel5 } = 100 := by decide

/-- [LIE 98.1.d)] [LIE 99.4] El coste de electricidad superior al 50 % sí exime del mínimo: la cuota
es la íntegra, 7 céntimos. -/
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                           uso85 := some .costeElectricidadMasDel50 } = 7 := by decide

/-- [LIE 98.1.c)] [LIE 99.4] Los procesos metalúrgicos tampoco soportan el mínimo, ni siquiera con
100 MWh: 76 céntimos sobre 150 € de base liquidable. -/
example : cuotaElectrica { baseImponible := euros 100, megavatiosHora := 100,
                           uso85 := some .procesosMetalurgicos } = 76 := by decide

/-- [LIE 98.1.e)] [LIE 99.4] Los riegos agrícolas no están en la lista del [LIE 99.4]: con 10 MWh y
base de 100 € la cuota íntegra es de 0,76 € y manda el mínimo de 5 €, porque el riego en baja tensión
es uso industrial del [LIE 99.3.b)] y su mínimo es de 0,50 € por MWh. -/
example : cuotaElectrica { baseImponible := euros 100, megavatiosHora := 10,
                           uso85 := some .riegosAgricolas,
                           usoIndustrial := some .bajaTensionRiegoAgricola } = euros 5 := by decide

/-- [LIE 99.4] Los cuatro usos exceptuados del mínimo son las letras a) a d) del [LIE 98.1]. -/
example : exentoDelMinimoPorMWh .reduccionQuimicaOElectroliticos = true := by decide

/-- [LIE 99.4] La letra e) del [LIE 98.1] (riegos agrícolas) no está exceptuada. -/
example : exentoDelMinimoPorMWh .riegosAgricolas = false := by decide

/-- [LIE 99.4] La letra f) (compras del 5 %) tampoco. -/
example : exentoDelMinimoPorMWh .comprasElectricidadMasDel5 = false := by decide

/-- [LIE 99.4] La letra d) (coste superior al 50 %), sí. -/
example : exentoDelMinimoPorMWh .costeElectricidadMasDel50 = true := by decide

/-- [LIE 97] La base imponible es la del Impuesto sobre el Valor Añadido sin las cuotas del propio
impuesto: 1.100 € menos 100 € dan 1.000 €. -/
example : baseImponibleElectrica (euros 1100) (euros 100) = euros 1000 := by decide

/-- [LIE 97] Si las cuotas superan la base del Impuesto sobre el Valor Añadido, la resta se trunca en
cero. -/
example : baseImponibleElectrica (euros 100) (euros 150) = 0 := by decide

/-- [LIE 103.1] La sanción por no comunicar los datos es del 15 %. -/
example : porcentajeDeLaSancionElectrica .noComunicarLosDatos = 1500 := by decide

/-- [LIE 103] La sanción por incumplir los requisitos del beneficio es del 10 %. -/
example : multaElectrica .incumplirLosRequisitos (euros 10000) = euros 1000 := by decide

/-- [LIE 103.1] Sobre 10.000 € de diferencia de cuotas, la sanción del 15 % son 1.500 €. -/
example : multaElectrica .noComunicarLosDatos (euros 10000) = euros 1500 := by decide

/-- [LIE 102.2] La exención de las pilas de combustible exige inscripción en el registro
territorial. -/
example : exigeInscripcionEnElRegistroTerritorial .pilasDeCombustible = true := by decide

/-- [LIE 102.2] La de las instalaciones del sector, también. -/
example : exigeInscripcionEnElRegistroTerritorial .instalacionesDelSector = true := by decide

/-- [LIE 102.2] La diplomática no la exige. -/
example : exigeInscripcionEnElRegistroTerritorial .diplomatica = false := by decide

/-- [LIE 98.3] [LIE 99.2.a)] El ferrocarril paga exactamente 0,50 € por MWh, sea cual sea el consumo:
2 MWh son 1 €, y no los 2 € del mínimo general. -/
theorem el_ferrocarril_paga_medio_euro_por_mwh (mwh : Nat) :
    cuotaElectrica { baseImponible := euros 300, megavatiosHora := mwh, uso100 := some .ferrocarril } =
      50 * mwh := by
  have h : baseLiquidableElectricidad
      { baseImponible := euros 300, megavatiosHora := mwh, uso100 := some .ferrocarril } = 0 := by
    unfold baseLiquidableElectricidad porcentajeDeReduccion porcentajeDeReduccion100 restarTruncado
    rw [aplicarElTotalNoCambiaElImporte]
    exact Nat.sub_self _
  unfold cuotaElectrica
  rw [h]
  simp [cuotaIntegraElectrica, maxCentimos, cuotaMinimaElectrica, minimoPorMWh, esUsoIndustrial]

/-- [LIE 98.2] [LIE 99.2.a)] El buque atracado en puerto paga lo mismo sea cual sea la base: la
reducción del 100 % la deja en cero y solo queda el mínimo de 0,50 € por MWh. -/
theorem el_buque_atracado_paga_medio_euro_por_mwh (b : Centimos) (mwh : Nat) :
    cuotaElectrica { baseImponible := b, megavatiosHora := mwh,
                     uso100 := some .embarcacionesAtracadas } = 50 * mwh := by
  have h : baseLiquidableElectricidad
      { baseImponible := b, megavatiosHora := mwh, uso100 := some .embarcacionesAtracadas } = 0 := by
    unfold baseLiquidableElectricidad porcentajeDeReduccion porcentajeDeReduccion100 restarTruncado
    rw [aplicarElTotalNoCambiaElImporte]
    exact Nat.sub_self _
  unfold cuotaElectrica
  rw [h]
  simp [cuotaIntegraElectrica, maxCentimos, cuotaMinimaElectrica, minimoPorMWh, esUsoIndustrial]

/-- [LIE 99.2] La cuota mínima de un período es el mínimo por MWh por los megavatios-hora. -/
theorem la_cuota_minima_del_ferrocarril (mwh : Nat) :
    cuotaMinimaElectrica { megavatiosHora := mwh, uso100 := some .ferrocarril } = 50 * mwh := by
  simp [cuotaMinimaElectrica, minimoPorMWh, esUsoIndustrial]

/-- [LIE 99.4] En los usos exceptuados del mínimo la cuota es exactamente la cuota íntegra: no hay
elevación por el consumo del período. -/
theorem el_minimo_no_alcanza_a_los_usos_exceptuados (u : UsoConReduccion85)
    (h : exentoDelMinimoPorMWh u = true) (b : Centimos) (mwh : Nat) :
    cuotaElectrica { baseImponible := b, megavatiosHora := mwh, uso85 := some u } =
      cuotaIntegraElectrica (baseLiquidableElectricidad
        { baseImponible := b, megavatiosHora := mwh, uso85 := some u }) := by
  unfold cuotaElectrica
  simp [h]

/-- [LIE 99.2.a)] [LIE 99.3] El mínimo de los usos industriales es la mitad del general, para
cualquiera de los tres usos industriales de la Ley. -/
theorem el_minimo_industrial_es_la_mitad (u : UsoIndustrial) :
    2 * minimoPorMWh { usoIndustrial := some u } = minimoPorMWh { } := by
  cases u <;> decide

/-- [LIE 98] La reducción de la base liquidable nunca aumenta la base imponible. -/
theorem la_reduccion_no_aumenta_la_base (c : ConsumoDeElectricidad) :
    baseLiquidableElectricidad c ≤ c.baseImponible := by
  unfold baseLiquidableElectricidad restarTruncado
  exact Nat.sub_le _ _

/-- [LIE 99.2] El mínimo no depende de la base: dos suministros con el mismo uso y el mismo consumo
soportan la misma cuota mínima. -/
theorem el_minimo_no_mira_la_base (a b : Centimos) (mwh : Nat) (u : Option UsoIndustrial) :
    cuotaMinimaElectrica { baseImponible := a, megavatiosHora := mwh, usoIndustrial := u } =
      cuotaMinimaElectrica { baseImponible := b, megavatiosHora := mwh, usoIndustrial := u } := by
  rfl

/-! ## 5. Impuesto sobre Determinados Medios de Transporte (arts. 65, 66, 67, 68, 69 y 70) -/

/-- [LIE 65.1.a)] Un turismo está sujeto por su sola clase. -/
example : sujetoAIedmt { } = true := by decide

/-- [LIE 65.1.a.4.º] El ciclomotor no está sujeto. -/
example : sujetoAIedmt { clase := .ciclomotor } = false := by decide

/-- [LIE 65.1.a.2.º] El autobús de las categorías M2 o M3 tampoco. -/
example : sujetoAIedmt { clase := .autobusM2M3 } = false := by decide

/-- [LIE 65.1.a.6.º] El vehículo para personas con movilidad reducida está excluido del hecho
imponible. -/
example : sujetoAIedmt { clase := .paraMovilidadReducida } = false := by decide

/-- [LIE 65.1.a.5.º] La motocicleta de 250 cm³ no está sujeta: el texto dice «no exceda de 250
centímetros cúbicos». -/
example : sujetoAIedmt { clase := .motocicleta, cilindrada := 250 } = false := by decide

/-- [LIE 65.1.a.5.º] La de 251 cm³ sí. -/
example : sujetoAIedmt { clase := .motocicleta, cilindrada := 251 } = true := by decide

/-- [LIE 65.1.a.5.º] La motocicleta de 16 kW o menos no está sujeta. -/
example : sujetoAIedmt { clase := .motocicleta, potenciaCEE := 16 } = false := by decide

/-- [LIE 65.1.a.5.º] La de 17 kW sí, aunque su cilindrada sea mínima. -/
example : sujetoAIedmt { clase := .motocicleta, potenciaCEE := 17 } = true := by decide

/-- [LIE 65.1.b)] La embarcación de 8 metros de eslora no está sujeta: el texto dice «superior a
ocho metros». -/
example : sujetoAIedmt { clase := .embarcacion, esloraMetros := 8 } = false := by decide

/-- [LIE 65.1.b)] La de 9 metros, sí. -/
example : sujetoAIedmt { clase := .embarcacion, esloraMetros := 9 } = true := by decide

/-- [LIE 65.1.b)] La moto náutica está sujeta cualquiera que sea su eslora. -/
example : sujetoAIedmt { clase := .motoNautica, esloraMetros := 0 } = true := by decide

/-- [LIE 65.1.c)] La aeronave de 1.550 kilogramos de peso máximo al despegue no está sujeta. -/
example : sujetoAIedmt { clase := .aeronave, pesoMaximoDespegue := 1550 } = false := by decide

/-- [LIE 65.1.c)] La de 1.551 kilogramos, sí. -/
example : sujetoAIedmt { clase := .aeronave, pesoMaximoDespegue := 1551 } = true := by decide

/-- [LIE 65.1.a.1.º] El vehículo N1 no afecto significativamente a una actividad económica está
sujeto. -/
example : sujetoAIedmt { clase := .camionN1 } = true := by decide

/-- [LIE 65.1.a.1.º] El N1 afecto significativamente no lo está. -/
example : sujetoAIedmt { clase := .camionN1, afectoSignificativamente := true } = false := by
  decide

/-- [LIE 65.1.a.1.º] El N2 o N3 no está sujeto. -/
example : sujetoAIedmt { clase := .camionN2N3 } = false := by decide

/-- [LIE 65.1.a.1.º] Pero el N2 o N3 acondicionado como vivienda vuelve a estar sujeto. -/
example : sujetoAIedmt { clase := .comoVivienda } = true := by decide

/-- [LIE 65.1.d)] Sin traslado de residencia el plazo de matriculación es de treinta días. -/
example : plazoDeMatriculacion false = 30 := by decide

/-- [LIE 65.1.d)] Con traslado de residencia, de sesenta. -/
example : plazoDeMatriculacion true = 60 := by decide

/-- [LIE 65.3] El plazo para autoliquidar por cambio de circunstancias es de cuatro años; solo baja
a dos para la autoescuela y el alquiler. -/
example : aniosParaAutoliquidar false = 4 := by decide

/-- [LIE 65.3] [LIE 66.1.b)] [LIE 66.1.c)] Las dos exenciones que acortan el plazo a dos años. -/
example : aniosParaAutoliquidar true = 2 := by decide

/-- [LIE 70.1, epígrafe 1.º.a)] El turismo de 120 g/km va al epígrafe 1.º. -/
example : epigrafeDe { emisiones := some 120 } = .uno := by decide

/-- [LIE 70.1, epígrafe 2.º] El de 121 g/km, al 2.º. -/
example : epigrafeDe { emisiones := some 121 } = .dos := by decide

/-- [LIE 70.1, epígrafe 2.º] El 2.º llega hasta 159 g/km. -/
example : epigrafeDe { emisiones := some 159 } = .dos := by decide

/-- [LIE 70.1, epígrafe 3.º] 160 g/km ya es epígrafe 3.º. -/
example : epigrafeDe { emisiones := some 160 } = .tres := by decide

/-- [LIE 70.1, epígrafe 3.º] El 3.º llega hasta 199 g/km. -/
example : epigrafeDe { emisiones := some 199 } = .tres := by decide

/-- [LIE 70.1, epígrafe 4.º.a)] 200 g/km es epígrafe 4.º. -/
example : epigrafeDe { emisiones := some 200 } = .cuatro := by decide

/-- [LIE 70.1, epígrafe 4.º.b)] Las emisiones no acreditadas también van al epígrafe 4.º. -/
example : epigrafeDe { } = .cuatro := by decide

/-- [LIE 70.1, epígrafe 1.º.b)] El vehículo de un solo motor no de combustión interna va al
epígrafe 1.º aunque declare emisiones altas. -/
example : epigrafeDe { electricoPuro := true, emisiones := some 300 } = .uno := by decide

/-- [LIE 70.1, epígrafe 4.º.d)] El «quad» va al epígrafe 4.º aunque tenga 100 g/km. -/
example : epigrafeDe { clase := .quad, emisiones := some 100 } = .cuatro := by decide

/-- [LIE 70.1, epígrafe 4.º.e)] La moto náutica, también al 4.º. -/
example : epigrafeDe { clase := .motoNautica } = .cuatro := by decide

/-- [LIE 70.1, epígrafe 5.º.b)] La embarcación de recreo va al epígrafe 5.º. -/
example : epigrafeDe { clase := .embarcacion, esloraMetros := 12 } = .cinco := by decide

/-- [LIE 70.1, epígrafe 6.º] La motocicleta de 100 g/km va al epígrafe 6.º. -/
example : epigrafeDe { clase := .motocicleta, emisiones := some 100 } = .seis := by decide

/-- [LIE 70.1, epígrafe 7.º] La de 101 g/km, al 7.º. -/
example : epigrafeDe { clase := .motocicleta, emisiones := some 101 } = .siete := by decide

/-- [LIE 70.1, epígrafe 7.º] El 7.º llega hasta 120 g/km. -/
example : epigrafeDe { clase := .motocicleta, emisiones := some 120 } = .siete := by decide

/-- [LIE 70.1, epígrafe 8.º] La de 121 g/km, al 8.º. -/
example : epigrafeDe { clase := .motocicleta, emisiones := some 121 } = .ocho := by decide

/-- [LIE 70.1, epígrafe 9.º] La de 140 g/km, al 9.º. -/
example : epigrafeDe { clase := .motocicleta, emisiones := some 140 } = .nueve := by decide

/-- [LIE 70.1, epígrafe 9.º.c)] Con 74 kW y 0,66 kW/kg la motocicleta va al 9.º aunque declare
90 g/km. -/
example : epigrafeDe { clase := .motocicleta, potenciaCEE := 74, relacionPotenciaMasa := 66,
                       emisiones := some 90 } = .nueve := by decide

/-- [LIE 70.1, epígrafe 9.º.c)] Con 73 kW manda la emisión: 90 g/km la dejan en el 6.º. -/
example : epigrafeDe { clase := .motocicleta, potenciaCEE := 73, relacionPotenciaMasa := 66,
                       emisiones := some 90 } = .seis := by decide

/-- [LIE 70.2.b)] En la península el epígrafe 1.º no paga nada. -/
example : tipoIedmt .uno .peninsulaYBaleares = 0 := by decide

/-- [LIE 70.2.b)] El 2.º paga el 4,75 %. -/
example : tipoIedmt .dos .peninsulaYBaleares = 475 := by decide

/-- [LIE 70.2.b)] El 5.º de las embarcaciones y aeronaves paga el 12 %. -/
example : tipoIedmt .cinco .peninsulaYBaleares = 1200 := by decide

/-- [LIE 70.2.b)] El 4.º paga el 14,75 % en la península. -/
example : tipoIedmt .cuatro .peninsulaYBaleares = 1475 := by decide

/-- [LIE 70.2.b)] En Canarias el 4.º paga el 13,75 %, un punto menos. -/
example : tipoIedmt .cuatro .canarias = 1375 := by decide

/-- [LIE 70.2.c)] En Ceuta y Melilla el tipo es cero en todos los epígrafes. -/
example : tipoIedmt .nueve .ceutaYMelilla = 0 := by decide

/-- [LIE 70.4.a)] El coeficiente de importación desde Ceuta y Melilla en el primer año es 1,00. -/
example : coeficienteDeImportacion .primerAnio = 10000 := by decide

/-- [LIE 70.4] El tipo del epígrafe 4.º importado en el segundo año: 14,75 × 0,67 = 9,88 %. -/
example : tipoTrasImportacion .cuatro .peninsulaYBaleares .segundoAnio = 988 := by decide

/-- [LIE 70.4.c)] En el tercer o cuarto año: 13,75 × 0,42 = 5,77 % en Canarias. -/
example : tipoTrasImportacion .cuatro .canarias .tercerOCuartoAnio = 577 := by decide

/-- [LIE 66.1.d.1.º)] La exención del vehículo de una persona con discapacidad exige cuatro años
desde la matriculación anterior: con cuatro años se cumple. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = true := by decide

/-- [LIE 66.1.d.1.º)] Con tres años no: el texto dice «al menos cuatro años». -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 3, reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.1.d.1.º)] El siniestro total acreditado exime de esperar los cuatro años. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 0, siniestroTotalAcreditado := true,
      reconocimientoPrevio := true } = true := by decide

/-- [LIE 66.2] Sin la certificación de la minusvalía no hay exención, aunque hayan pasado los cuatro
años. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.1.d)] Sin uso exclusivo del vehículo tampoco: la letra d) lo exige. -/
example : exentaIedmt .minusvalidos
    { certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.2] La exención de la letra d) exige reconocimiento previo de la Administración. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 4 } = false := by decide

/-- [LIE 66.1.d.2.º)] Transmitir el vehículo «inter vivos» dentro de los cuatro años siguientes
incumple el número 2.º, aunque hayan pasado los cuatro de la matriculación anterior. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 4, sinTransmisionEnCuatroAnios := false,
      reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.1.d.1.º)] [LIE 66.1.d.2.º)] El siniestro total levanta la espera, pero no el requisito de
no transmitir en los cuatro años siguientes: son dos requisitos distintos. -/
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 0, siniestroTotalAcreditado := true,
      sinTransmisionEnCuatroAnios := false, reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.2] La letra d) está en la lista de exenciones con reconocimiento previo. -/
example : exigeReconocimientoPrevio .minusvalidos = true := by decide

/-- [LIE 66.2] La letra e) (matrícula diplomática) no está en esa lista: exige certificación de
Asuntos Exteriores, no reconocimiento previo. -/
example : exigeReconocimientoPrevio .diplomatica = false := by decide

/-- [LIE 66.4] La reducción del 50 % pide al menos cinco plazas: con cinco concurre. -/
example : reduccionDeLaBase { plazas := 5 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = 5000 := by decide

/-- [LIE 66.4] Con nueve plazas sigue concurriendo: el máximo es nueve, incluida la del conductor. -/
example : reduccionDeLaBase { plazas := 9 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = 5000 := by decide

/-- [LIE 66.4] Con cuatro plazas no hay reducción, aunque la familia esté calificada. -/
example : reduccionDeLaBase { plazas := 4 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = 0 := by decide

/-- [LIE 66.4] Con diez plazas tampoco: se pasa del máximo. -/
example : reduccionDeLaBase { plazas := 10 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = 0 := by decide

/-- [LIE 66.4.b)] La reducción exige cuatro años desde la matriculación anterior con la misma
reducción: con tres años no hay reducción. -/
example : reduccionDeLaBase { plazas := 7 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 3,
      reconocimientoPrevio := true } = 0 := by decide

/-- [LIE 66.5.a)] La autocaravana tiene una reducción del 30 %. -/
example : reduccionDeLaBase { autocaravana := true } { } = 3000 := by decide

/-- [LIE 66.5.b)] El vehículo acondicionado como vivienda, también. -/
example : reduccionDeLaBase { comoVivienda := true } { } = 3000 := by decide

/-- [LIE 66.4] [LIE 66.5] Un turismo normal no tiene reducción de la base. -/
example : reduccionDeLaBase { } { } = 0 := by decide

/-- [LIE 70 bis.1] Un turismo de 130 g/km con base de 20.000 € paga 950 €: el 4,75 % del epígrafe
2.º. -/
example : cuotaIedmt { emisiones := some 130 } (euros 20000) .peninsulaYBaleares { } = euros 950 := by
  decide

/-- [LIE 70 bis.1] Uno de 210 g/km con la misma base paga 2.950 €: el 14,75 % del epígrafe 4.º. -/
example : cuotaIedmt { emisiones := some 210 } (euros 20000) .peninsulaYBaleares { } = euros 2950 := by
  decide

/-- [LIE 70.2.c)] El mismo vehículo matriculado en Ceuta y Melilla no paga nada. -/
example : cuotaIedmt { emisiones := some 210 } (euros 20000) .ceutaYMelilla { } = 0 := by decide

/-- [LIE 70.2.b)] En Canarias paga 2.750 €: el 13,75 %. -/
example : cuotaIedmt { emisiones := some 210 } (euros 20000) .canarias { } = euros 2750 := by decide

/-- [LIE 70.1, epígrafe 1.º.a)] [LIE 70 bis.1] Un turismo de 110 g/km no paga nada sea cual sea su
base. -/
example : cuotaIedmt { emisiones := some 110 } (euros 100000) .peninsulaYBaleares { } = 0 := by decide

/-- [LIE 66.4] [LIE 70 bis.1] La familia numerosa con cinco plazas paga la mitad: 130 g/km y
20.000 € pasan de 950 € a 475 €. -/
example : cuotaIedmt { emisiones := some 130, plazas := 5 } (euros 20000) .peninsulaYBaleares
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = euros 475 := by decide

/-- [LIE 66.4] La reducción se practica sobre la base antes de aplicar el tipo: 20.000 € menos el
50 % son 10.000 € de base liquidable. -/
example : baseLiquidableIedmt (euros 20000) { plazas := 7 }
    { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = euros 10000 := by decide

/-- [LIE 69.a)] El medio nuevo se valora por la base del Impuesto sobre el Valor Añadido. -/
example : baseImponibleIedmt .nuevo (euros 20000) (euros 12000) = euros 20000 := by decide

/-- [LIE 69.b)] El usado, por el valor de mercado. -/
example : baseImponibleIedmt .usado (euros 20000) (euros 12000) = euros 12000 := by decide

/-- [LIE 70 bis.1] Una embarcación de 12 metros con base de 50.000 € paga 6.000 €: el 12 % del
epígrafe 5.º. -/
example : cuotaIedmt { clase := .embarcacion, esloraMetros := 12 } (euros 50000)
    .peninsulaYBaleares { } = euros 6000 := by decide

/-- [LIE 66.3.d)] La devolución del revendedor nunca supera la cuota satisfecha. -/
example : devolucionDelRevendedor (euros 300) (euros 10000) 475 = euros 300 := by decide

/-- [LIE 66.3] Si la cuota satisfecha cubre el valor del envío, la devolución es la del valor. -/
example : devolucionDelRevendedor (euros 950) (euros 10000) 475 = euros 475 := by decide

/-- [LIE 68.1] Sin solicitud de matriculación y sin plazo vencido no hay devengo. -/
example : diaDelDevengo false false = false := by decide

/-- [LIE 68.1] Con el plazo del [LIE 65.1.d)] vencido, el impuesto se devenga aunque no se haya
presentado la solicitud. -/
example : diaDelDevengo false true = true := by decide

/-- [LIE 66.1.d.1.º)] La exención del vehículo de una persona con discapacidad exige haber esperado
cuatro años: con tres o menos años no se aplica, sea cual sea el resto de los requisitos. -/
theorem la_exencion_del_minusvalido_exige_cuatro_anios (n : Nat) (h : n < 4) :
    exentaIedmt .minusvalidos
      { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
        aniosDesdeLaMatriculacionAnterior := n, reconocimientoPrevio := true } = false := by
  have hnot : ¬ (4 ≤ n) := by omega
  simp [exentaIedmt, cumpleLaCondicionDeLaExencion, exigeReconocimientoPrevio, hnot]

/-- [LIE 66.1.d)] [LIE 66.2] Los requisitos de la letra d) son acumulativos: falta el uso exclusivo,
la certificación, el reconocimiento previo o la abstención de transmitir, y no hay exención por muchos
años que hayan pasado. -/
theorem el_minusvalido_necesita_los_cuatro_requisitos :
    exentaIedmt .minusvalidos
        { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
          aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = true ∧
      exentaIedmt .minusvalidos
          { certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 4,
            reconocimientoPrevio := true } = false ∧
        exentaIedmt .minusvalidos
            { afectacionExclusiva := true, aniosDesdeLaMatriculacionAnterior := 4,
              reconocimientoPrevio := true } = false ∧
          exentaIedmt .minusvalidos
              { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
                aniosDesdeLaMatriculacionAnterior := 4 } = false ∧
            exentaIedmt .minusvalidos
                { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
                  aniosDesdeLaMatriculacionAnterior := 4, sinTransmisionEnCuatroAnios := false,
                  reconocimientoPrevio := true } = false := by decide

/-- [LIE 65.3] [LIE 66.1.d)] El plazo para autoliquidar la exención de la letra d) es de cuatro años,
no de dos: la reducción a dos años solo alcanza a las letras b) y c). -/
theorem el_minusvalido_conserva_los_cuatro_anios_de_plazo :
    2 < aniosParaAutoliquidar false ∧ aniosParaAutoliquidar true = 2 := by decide

/-- [LIE 70.2] El tipo canario es exactamente un punto porcentual menor que el de la península en
todos los epígrafes que tributan. -/
theorem canarias_descuenta_un_punto (e : EpigrafeIedmt) :
    tipoEnCanarias e + 100 = tipoEnPeninsula e ∨ tipoEnPeninsula e = 0 := by
  cases e <;> decide

/-- [LIE 70.4] El coeficiente de importación baja con los años: ninguna importación desde Ceuta y
Melilla paga más que la del año anterior. -/
theorem el_coeficiente_baja_con_los_anios :
    coeficienteDeImportacion .tercerOCuartoAnio < coeficienteDeImportacion .segundoAnio ∧
      coeficienteDeImportacion .segundoAnio < coeficienteDeImportacion .primerAnio := by decide

/-- [LIE 66.4] [LIE 66.5] La reducción de la base solo puede ser del 50 %, del 30 % o nula: no hay
otros porcentajes. -/
theorem solo_hay_tres_reducciones (m : MedioTransporte) (d : DatosDeFamiliaNumerosa) :
    reduccionDeLaBase m d = 5000 ∨ reduccionDeLaBase m d = 3000 ∨ reduccionDeLaBase m d = 0 := by
  unfold reduccionDeLaBase
  split
  · exact Or.inl rfl
  · split
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)

/-! ## 6. Impuesto sobre las Labores del Tabaco (arts. 15.9 y 60.1) -/

/-- [LIE 15.9] Los cigarrillos se presumen no comerciales hasta 800 unidades. -/
example : limiteNoComercial .cigarrillos = 800 := by decide

/-- [LIE 15.9] Alcanzar las 800 unidades no dispara la presunción. -/
example : sePresumeComercial .cigarrillos 800 = false := by decide

/-- [LIE 15.9] Un cigarrillo más, sí. -/
example : sePresumeComercial .cigarrillos 801 = true := by decide

/-- [LIE 15.9] Las restantes labores tienen un límite de un kilogramo. -/
example : limiteNoComercial .restantesLabores = 1 := by decide

/-- [LIE 15.9] Un kilogramo no es cantidad comercial; dos kilogramos, sí. -/
example : sePresumeComercial .restantesLabores 1 = false := by decide

/-- [LIE 60.1, epígrafe 2] El tipo proporcional de los cigarrillos es el 48,5 %. -/
example : tipoProporcionalTabaco .cigarrillos = 4850 := by decide

/-- [LIE 60.1, epígrafe 1] El de los cigarros y cigarritos, el 15,8 %. -/
example : tipoProporcionalTabaco .cigarros = 1580 := by decide

/-- [LIE 60.1, epígrafe 3] El de la picadura para liar, el 37,68 %. -/
example : tipoProporcionalTabaco .picadura = 3768 := by decide

/-- [LIE 60.1, epígrafe 4] El de las demás labores, el 34 %. -/
example : tipoProporcionalTabaco .demasLabores = 3400 := by decide

/-- [LIE 60.1, epígrafe 2.b)] El tipo específico de los cigarrillos es 33,50 € por 1.000. -/
example : tipoEspecificoTabaco .cigarrillos = 3350 := by decide

/-- [LIE 60.1, epígrafe 3.b)] El de la picadura es 33,40 € por kilogramo. -/
example : tipoEspecificoTabaco .picadura = 3340 := by decide

/-- [LIE 60.1, epígrafe 1] Los cigarros no tienen tipo específico. -/
example : tipoEspecificoTabaco .cigarros = 0 := by decide

/-- [LIE 60.1, epígrafe 2] El tipo único mínimo de los cigarrillos es 150 € por 1.000. -/
example : tipoMinimoTabaco .cigarrillos = 15000 := by decide

/-- [LIE 60.1, epígrafe 1] El de los cigarros es 47 € por 1.000. -/
example : tipoMinimoTabaco .cigarros = 4700 := by decide

/-- [LIE 60.1, epígrafe 3] El de la picadura es 112,50 € por kilogramo. -/
example : tipoMinimoTabaco .picadura = 11250 := by decide

/-- [LIE 60.1, epígrafe 4] El de las demás labores es 30 € por kilogramo. -/
example : tipoMinimoTabaco .demasLabores = 3000 := by decide

/-- [LIE 60.1, epígrafe 2] Cinco euros por cajetilla de veinte cigarrillos (250 € por 1.000) dan
154,75 € por 1.000: 121,25 € proporcionales más 33,50 € específicos. -/
example : cuotaTabaco .cigarrillos 25000 = 15475 := by decide

/-- [LIE 60.1, epígrafe 2] El tipo único muerde hasta el último céntimo: con un precio de venta al
público de 240,22 € por 1.000 la cuota proporcional más la específica son 15.000 justos. -/
example : cuotaTabaco .cigarrillos 24022 = 15000 := by decide

/-- [LIE 60.1, epígrafe 2] Un céntimo más de precio (240,23 €) y la cuota ya supera el tipo único por
un céntimo. -/
example : cuotaTabaco .cigarrillos 24023 = 15001 := by decide

/-- [LIE 60.1, epígrafe 2] A precio cero la cuota es el tipo único mínimo. -/
example : cuotaTabaco .cigarrillos 0 = tipoMinimoTabaco .cigarrillos := by decide

/-- [LIE 60.1, epígrafe 1] Mil cigarros a 500 € (50.000 céntimos) pagan 79 €: el 15,8 %, sin tipo
específico. -/
example : cuotaTabaco .cigarros 50000 = 7900 := by decide

/-- [LIE 60.1, epígrafe 1] El mínimo de los cigarros muerde hasta 297,53 € por 1.000. -/
example : cuotaTabaco .cigarros 29753 = 4700 := by decide

/-- [LIE 60.1, epígrafe 1] Con 297,54 € ya se supera el mínimo por un céntimo. -/
example : cuotaTabaco .cigarros 29754 = 4701 := by decide

/-- [LIE 60.1, epígrafe 3] Un kilogramo de picadura a 400 € (40.000 céntimos) paga 184,12 €: 150,72 €
proporcionales más 33,40 € específicos. -/
example : cuotaTabaco .picadura 40000 = 18412 := by decide

/-- [LIE 60.1, epígrafe 3] El mínimo de la picadura muerde hasta 209,95 € por kilogramo. -/
example : cuotaTabaco .picadura 20995 = 11250 := by decide

/-- [LIE 60.1, epígrafe 3] Con 209,96 € la cuota ya es 112,51 €. -/
example : cuotaTabaco .picadura 20996 = 11251 := by decide

/-- [LIE 60.1, epígrafe 4] Las demás labores tienen un único tipo del 34 % con mínimo de 30 €: a
100 € el kilogramo pagan 34 €. -/
example : cuotaTabaco .demasLabores 10000 = 3400 := by decide

/-- [LIE 60.1, epígrafe 4] El mínimo de las demás labores muerde hasta 88,26 € por kilogramo. -/
example : cuotaTabaco .demasLabores 8826 = 3000 := by decide

/-- [LIE 60.1, epígrafe 4] Con 88,27 € son 30,01 €. -/
example : cuotaTabaco .demasLabores 8827 = 3001 := by decide

/-- [LIE 60.1, epígrafe 3] [LIE 60.1, epígrafe 4] Por kilogramo, el mínimo de la picadura para liar
es casi cuatro veces el de las demás labores: 112,50 € frente a 30 €. -/
example : tipoMinimoTabaco .demasLabores < tipoMinimoTabaco .picadura := by decide

/-- [LIE 60.1, epígrafe 2] El tipo único de los cigarros, medido por 1.000 unidades, es menor que el
de los cigarrillos: el producto popular soporta el mínimo más alto. -/
example : tipoMinimoTabaco .cigarros < tipoMinimoTabaco .cigarrillos := by decide

/-- [LIE 60.1] La cuota del tabaco nunca baja del tipo único mínimo, en ninguno de los cuatro
epígrafes y para ningún precio. -/
theorem la_cuota_del_tabaco_nunca_baja_del_minimo (e : EpigrafeTabaco) (p : Centimos) :
    tipoMinimoTabaco e ≤ cuotaTabaco e p := by
  unfold cuotaTabaco
  exact le_maxCentimos_der _ _

/-- [LIE 60.1] A precio de venta al público cero la cuota es el tipo único en los cuatro epígrafes:
el mínimo no es un suelo con margen, es la cuota. -/
theorem a_precio_cero_solo_queda_el_tipo_unico (e : EpigrafeTabaco) :
    cuotaTabaco e 0 = tipoMinimoTabaco e := by
  cases e <;> decide

/-- [LIE 60.1] `aplicarPuntosBasicos` es monótona: subir la base no baja el porcentaje aplicado. -/
theorem aplicarPuntosBasicos_monotono {p q : Centimos} (pb : PuntosBasicos) (h : p ≤ q) :
    aplicarPuntosBasicos p pb ≤ aplicarPuntosBasicos q pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- El máximo de dos importes es monótono en cada argumento. -/
theorem maximo_monotono {a c b d : Centimos} (h1 : a ≤ c) (h2 : b ≤ d) :
    maxCentimos a b ≤ maxCentimos c d := by
  unfold maxCentimos
  split
  · split
    · exact h2
    · next hcd => exact Nat.le_trans h2 (Nat.le_of_not_le hcd)
  · split
    · next hcd => exact Nat.le_trans h1 hcd
    · exact h1

/-- [LIE 60.1] La cuota del tabaco no baja al bajar el precio: el tipo único es un suelo y el
porcentaje, creciente. -/
theorem la_cuota_del_tabaco_crece_con_el_precio (e : EpigrafeTabaco) {p q : Centimos} (h : p ≤ q) :
    cuotaTabaco e p ≤ cuotaTabaco e q := by
  unfold cuotaTabaco
  exact maximo_monotono (Nat.add_le_add_right (aplicarPuntosBasicos_monotono _ h) _) (Nat.le_refl _)

/-! ## 7. Propiedades de cierre entre figuras -/

/-- [LIE 2.1.a)] [LIE 26.1, epígrafe 1.a)] La cerveza sin alcohol y el vino tranquilo no tributan:
los dos tipos son cero, por razones distintas (epígrafe 1.a) y tipo del [LIE 30]). -/
theorem la_cerveza_sin_alcohol_y_el_vino_no_tributan :
    cuotaCervezaPorHectolitro 100 1200 = tipoVino .vinoTranquilo := by decide

/-- [LIE 15.9] Los tres límites de la presunción comercial están ordenados: cigarrillos, cervezas y
vinos y bebidas fermentadas. -/
theorem los_limites_comerciales_estan_ordenados :
    limiteNoComercial .cervezas < limiteNoComercial .cigarrillos ∧
      limiteNoComercial .vinosYBebidasFermentadas < limiteNoComercial .cervezas := by decide

/-- [LIE 26.1] La cerveza no tributa solo por graduación alcohólica: dos cervezas con el mismo grado
y distinto grado Plato pagan cuotas distintas, al contrario que el vino o el alcohol. -/
theorem la_cerveza_paga_por_grado_plato :
    cuotaCervezaPorHectolitro 300 2000 ≠ cuotaCervezaPorHectolitro 300 1901 := by decide

/-- [LIE 99.2.a)] El ferrocarril y el buque atracado soportan exactamente el mismo mínimo, sea cual sea
el consumo: los dos destinos van juntos en la letra a) del [LIE 99.2] y ninguno de ellos necesita
declarar un uso industrial. -/
theorem el_ferrocarril_y_el_buque_pagan_el_mismo_minimo (mwh : Nat) :
    cuotaMinimaElectrica { megavatiosHora := mwh, uso100 := some .ferrocarril } =
      cuotaMinimaElectrica { megavatiosHora := mwh, uso100 := some .embarcacionesAtracadas } := by
  simp [cuotaMinimaElectrica, minimoPorMWh, esUsoIndustrial]
