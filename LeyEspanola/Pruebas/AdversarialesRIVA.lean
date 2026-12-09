import LeyEspanola.IVA.ReglamentoIVA

/-!
# Pruebas adversariales del Reglamento del IVA (RD 1624/1992)

Casos límite y propiedades de seguridad sobre `LeyEspanola/IVA/ReglamentoIVA.lean` en los seis bloques
donde el Reglamento decide algo comprobable y donde un error de cómputo se traduce en una cuota: los
plazos de las exportaciones y del régimen de viajeros del art. 9, las transferencias de bienes del
art. 13.4.3.º, la modificación de la base imponible del art. 24, la prorrata y los sectores
diferenciados del art. 28, el registro de devolución mensual del art. 30 y el suministro inmediato de
información de los arts. 62 a 70.

Cada caso se escribe contra el texto oficial del BOE (`BOE-A-1992-28925`, consolidado), no contra los
`example` del módulo probado: se busca la frontera exacta —el día anterior y el día siguiente al
vencimiento, el céntimo que separa «exceda» de «no exceda», el mes justo de la validez mínima de la
opción— y la propiedad que vale para todo dato.

Criterio de los plazos, que es el núcleo del bloque 1: el Reglamento no cuenta los meses de una sola
manera. Donde dice «los tres meses siguientes a aquel en que se haya efectuado la entrega» (art.
9.1.2.ºB.d) el plazo corre por meses naturales y vence el último día del mes de vencimiento, de modo que
una entrega del 15 de marzo admite la salida hasta el 30 de junio. Donde dice «siguientes a la fecha»
(arts. 9.1.2.ºA.b), 9.1.3.ºd) y 9.1.4.º) vence el mismo día del mes de vencimiento, recortado al último
del mes si no existe, de modo que el 15 de junio ya es el último día. Los dos cómputos solo coinciden
cuando la entrega cae el último día del mes: por eso las pruebas de frontera se hacen con entregas del
día 1, del 15 y del 30 o 31 del mismo mes y con salidas del día anterior al vencimiento, del vencimiento
y del día siguiente.

Criterio de las fronteras de umbral: donde el Reglamento dice «exceda en un 20 por 100 o más» el 20 por
100 exacto entra y un céntimo menos no; donde dice «supere» el importe exacto no entra; donde dice
«antes del día 16» el día 16 queda fuera; donde dice «transcurrido el plazo» la notificación del último
día del plazo todavía no lo ha agotado.

Cobertura: 183 `example`, todos resueltos con `decide`, y 36 teoremas de regresión, en seis bloques y un
séptimo que reúne las fronteras:

1. `art. 9` — plazos de exportación: los dos cómputos de meses, el recorte del día 31, el año bisiesto,
   los quince días del reembolso al viajero, el mes de conducción a la aduana, los seis meses de los
   trabajos sobre bienes muebles, los tres meses de los Organismos reconocidos y de los servicios
   vinculados, y el efecto del incumplimiento (liquidar y repercutir).
2. `art. 13.4.3.º` — transferencias intracomunitarias: en la transferencia no hay adquirente y por eso
   no se le pide su número de identificación, sino el que el Estado miembro de destino atribuye al
   propio sujeto, más el gravamen en destino; en la entrega ordinaria rige el número del adquirente y
   no los extremos de la transferencia.
3. `art. 24` — modificación de la base imponible: la factura rectificativa y la acreditación de su
   remisión, la copia a la administración concursal como obligación autónoma que no condiciona la
   minoración, los requisitos del apartado 2 con sus exclusiones, el plazo de un mes de la comunicación
   electrónica, las cuotas rectificadas del concurso y la devolución de impuestos especiales.
4. `art. 28` — prorrata y sectores diferenciados: la validez mínima de tres años naturales, el año
   mínimo de revocación, el 20 por 100 de la solicitud de régimen común, los plazos del porcentaje
   provisional y el silencio positivo del art. 28.2 frente al desestimatorio del art. 30.5.
5. `art. 30` — registro de devolución mensual: los cinco requisitos, el silencio de tres meses, los
   efectos según el momento de la solicitud, la permanencia mínima, la exclusión, la baja voluntaria de
   noviembre y el período del que puede pedirse la devolución.
6. `arts. 62 a 70` — libros registro y suministro inmediato: los cuatro libros, el límite de
   6.010.121,04 euros, los cuatro y ocho días que computan descontados sábados, domingos y festivos
   nacionales, el día 16, los siete días de la anotación sin factura y la rectificación registral.
7. `fronteras` — los umbrales de los seis bloques reunidos en dos teoremas, para que una corrección
   futura no desplace una frontera sin que salte una prueba.

Fricción: el art. 28.1.2.º compara las cuotas del régimen común con las de los regímenes independientes
y el modelo aplica la comparación tal cual, de modo que con cero cuotas en los dos lados el «exceso»
del 20 por 100 se cumple por el 0 ≥ 0 y el régimen común no surte efectos. El texto no contempla un
supuesto sin cuotas deducibles y el resultado no tiene consecuencias prácticas, pero aquí no se fija
como criterio: las pruebas del 20 por 100 usan importes positivos.

Fricción: en el art. 24.3 la base se reduce con resta truncada en cero (`Nat`), de modo que una
devolución de impuestos especiales mayor que la base declarada la deja en cero y no en un saldo
negativo. La aritmética de `LeyEspanola.IVA.Tipos` documenta esa truncatura y las pruebas la respetan.

Nota sobre el modelo de los días del art. 69 bis: `PlazoDeSuministro` recibe la lista de días
transcurridos y el día 16 del mes siguiente se comprueba sobre las fechas, de modo que las dos
condiciones son independientes. Las pruebas aíslan cada una y lo dicen en el comentario.
-/

namespace LeyEspanola.Pruebas.AdversarialesRIVA

open LeyEspanola.IVA
open LeyEspanola.IVA.ReglamentoIVA

/-! ## 1. Plazos de las exportaciones (art. 9)

El art. 9 no usa un solo cómputo de meses. Aquí se fijan los dos y la frontera entre ellos. -/

/-! ### 1.1 El cómputo hasta el fin del mes del art. 9.1.2.ºB.d) -/

/-- [RIVA 9.1.2.ºB.d)] Tres meses desde el 2 de mayo, contados hasta el fin del mes de vencimiento: el
plazo vence el 31 de agosto y no el 2 de agosto. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2025, 5, 2⟩ 3 = ⟨2025, 8, 31⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] Tres meses desde el 20 de noviembre cruzan el fin de año: vencen el 28 de febrero
de 2026, último día de febrero de un año común. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2025, 11, 20⟩ 3 = ⟨2026, 2, 28⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] Los mismos tres meses desde el 20 de noviembre de 2023 vencen el 29 de febrero de
2024: el año bisiesto alarga el plazo del viajero un día. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2023, 11, 20⟩ 3 = ⟨2024, 2, 29⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] Tres meses desde el 31 de diciembre de 2026 vencen el 31 de marzo de 2027: el
plazo no se queda en el mes de la entrega ni pierde el cambio de año. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2026, 12, 31⟩ 3 = ⟨2027, 3, 31⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] Un plazo de doce meses vuelve al mismo mes del año siguiente, con el último día
de ese mes. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2026, 8, 31⟩ 12 = ⟨2027, 8, 31⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] Un plazo de cero meses ya vence el último día del mes de la entrega: el cómputo
no mira el día, sino el mes. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2026, 3, 15⟩ 0 = ⟨2026, 3, 31⟩ := by decide

/-- [RIVA 9.1.2.ºB.d)] El vencimiento hasta el fin del mes no depende del día de la entrega: dos
entregas del mismo mes, el 1 y el 31, vencen el mismo día. -/
theorem elFinDelMesNoDependeDelDiaDeLaEntrega (a m d d' n : Nat) :
    finDePlazoMeses .hastaElFinDelMes ⟨a, m, d⟩ n =
      finDePlazoMeses .hastaElFinDelMes ⟨a, m, d'⟩ n := by
  simp [finDePlazoMeses]

/-- [RIVA 9.1.2.ºB.d)] Con este cómputo el día del vencimiento es siempre el último del mes de
vencimiento, sea cual sea la entrega. -/
theorem elVencimientoEsElUltimoDiaDelMes (f : Fecha) (n : Nat) :
    (finDePlazoMeses .hastaElFinDelMes f n).dia =
      diasDelMes (finDePlazoMeses .hastaElFinDelMes f n).anio
        (finDePlazoMeses .hastaElFinDelMes f n).mes := by
  simp [finDePlazoMeses]

/-- [RIVA 9] El cómputo hasta el fin del mes nunca vence antes que el de fecha a fecha: coinciden en el
año y en el mes y el primero lleva el último día del mes. -/
theorem elFinDelMesNoAcortaElPlazo (f : Fecha) (n : Nat) :
    (finDePlazoMeses .deFechaAFecha f n).anio = (finDePlazoMeses .hastaElFinDelMes f n).anio ∧
      (finDePlazoMeses .deFechaAFecha f n).mes = (finDePlazoMeses .hastaElFinDelMes f n).mes ∧
        (finDePlazoMeses .deFechaAFecha f n).dia ≤
          (finDePlazoMeses .hastaElFinDelMes f n).dia := by
  refine ⟨by simp [finDePlazoMeses, sumarMeses], by simp [finDePlazoMeses, sumarMeses], ?_⟩
  simp only [finDePlazoMeses, sumarMeses]
  split <;> omega

/-! ### 1.2 El cómputo de fecha a fecha del art. 9.1.2.ºA.b) y del art. 9.1.3.ºd) -/

/-- [RIVA 9.1.3.ºd)] Seis meses de fecha a fecha desde el 2 de mayo vencen el 2 de noviembre. -/
example : finDePlazoMeses .deFechaAFecha ⟨2025, 5, 2⟩ 6 = ⟨2025, 11, 2⟩ := by decide

/-- [RIVA 9.1.2.ºA.b)] Un mes desde el 31 de enero vence el 28 de febrero: el día 31 no existe y se
recorta al último del mes. -/
example : finDePlazoMeses .deFechaAFecha ⟨2025, 1, 31⟩ 1 = ⟨2025, 2, 28⟩ := by decide

/-- [RIVA 9.1.2.ºA.b)] El mismo mes desde el 31 de enero de un año bisiesto vence el 29 de febrero. -/
example : finDePlazoMeses .deFechaAFecha ⟨2024, 1, 31⟩ 1 = ⟨2024, 2, 29⟩ := by decide

/-- [RIVA 9.1.3.ºd)] Un mes desde el 31 de octubre vence el 30 de noviembre: noviembre no tiene día 31. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 10, 31⟩ 1 = ⟨2026, 11, 30⟩ := by decide

/-- [RIVA 9.1.3.ºd)] Dos meses desde el 31 de octubre vencen el 31 de diciembre: diciembre sí tiene día
31 y el recorte no se arrastra de un mes al siguiente. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 10, 31⟩ 2 = ⟨2026, 12, 31⟩ := by decide

/-- [RIVA 9.1.3.ºd)] Dos meses desde el 31 de agosto vencen el 31 de octubre, y no el 30: el recorte de
septiembre no se propaga. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 8, 31⟩ 2 = ⟨2026, 10, 31⟩ := by decide

/-- [RIVA 9.1.3.ºd)] Seis meses desde el 31 de agosto de 2026 vencen el 28 de febrero de 2027, con el día
recortado. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 8, 31⟩ 6 = ⟨2027, 2, 28⟩ := by decide

/-- [RIVA 9] Los dos cómputos no coinciden cuando la entrega no cae el último día del mes: el 15 de
marzo vence el 15 de junio de fecha a fecha y el 30 de junio hasta el fin del mes. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 3, 15⟩ 3 ≠
    finDePlazoMeses .hastaElFinDelMes ⟨2026, 3, 15⟩ 3 := by decide

/-- [RIVA 9] Los dos cómputos coinciden cuando la entrega cae el último día del mes: desde el 31 de
mayo, tres meses son el 31 de agosto en ambos. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 5, 31⟩ 3 =
    finDePlazoMeses .hastaElFinDelMes ⟨2026, 5, 31⟩ 3 := by decide

/-! ### 1.3 Fronteras de día en los plazos de meses -/

/-- [RIVA 9.1.2.ºB.d)] Salir el 16 de junio está dentro de los tres meses del 15 de marzo contados hasta
el fin del mes: el plazo llega al 30 de junio. -/
example : dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ 3 = true := by decide

/-- [RIVA 9] El mismo 16 de junio quedaría fuera si el plazo se contara de fecha a fecha: es el error que
la prueba anterior detecta si alguien sustituye el cómputo. -/
example : dentroDelPlazo .deFechaAFecha ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ 3 = false := by decide

/-- [RIVA 9.1.2.ºB.d)] El 30 de junio, último día del mes de vencimiento, sigue dentro del plazo. -/
example : dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 6, 30⟩ 3 = true := by decide

/-- [RIVA 9.1.2.ºB.d)] El 1 de julio queda fuera: el plazo se agotó con el mes de junio. -/
example : dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 7, 1⟩ 3 = false := by decide

/-- [RIVA 9.1.2.ºB.d)] El día exacto del vencimiento cuenta como dentro: el 30 de junio no es un día
tarde. -/
example : DentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 6, 30⟩ 3 := by decide

/-- [RIVA 9.1.2.ºB.d)] El día siguiente al vencimiento ya no cumple el predicado. -/
example : ¬ DentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 7, 1⟩ 3 := by decide

/-- [RIVA 9] El plazo de meses se cierra el día del vencimiento y no el anterior: el `Bool` del plazo
equivale a que el fin no sea posterior al vencimiento. -/
theorem elPlazoEnBoolEsElPlazo (modo : ComputoDeMeses) (inicio fin : Fecha) (meses : Nat) :
    dentroDelPlazo modo inicio fin meses = true ↔
      fin.le (finDePlazoMeses modo inicio meses) = true := by
  simp [dentroDelPlazo, DentroDelPlazo, Fecha.AntesOIgual]

/-! ### 1.4 Quince días naturales: el reembolso al viajero del art. 9.1.2.ºB.e) -/

/-- [RIVA 9.1.2.ºB.e)] Quince días desde el 20 de junio llegan al 5 de julio. -/
example : sumarDias ⟨2025, 6, 20⟩ 15 = ⟨2025, 7, 5⟩ := by decide

/-- [RIVA 9.1.2.ºB.e)] Quince días desde el 20 de diciembre de 2026 llegan al 4 de enero de 2027. -/
example : sumarDias ⟨2026, 12, 20⟩ 15 = ⟨2027, 1, 4⟩ := by decide

/-- [RIVA 9.1.2.ºB.e)] Quince días desde el 20 de febrero de un año común llegan al 7 de marzo. -/
example : sumarDias ⟨2026, 2, 20⟩ 15 = ⟨2026, 3, 7⟩ := by decide

/-- [RIVA 9.1.2.ºB.e)] Quince días desde el 1 de marzo llegan al 16: ese día está dentro y el 17, ya el
decimosexto, fuera. -/
example : dentroDelPlazoDias ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ 15 = true := by decide

/-- [RIVA 9.1.2.ºB.e)] El 17 de marzo, decimosexto día, queda fuera del plazo de quince. -/
example : dentroDelPlazoDias ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ 15 = false := by decide

/-! ### 1.5 Año bisiesto y duración de los meses -/

/-- [RIVA 9] El año 2000 es bisiesto por la regla de los siglos divisibles por 400. -/
example : esBisiesto 2000 = true := by decide

/-- [RIVA 9] El año 1900 no es bisiesto: es siglo y no es divisible por 400. -/
example : esBisiesto 1900 = false := by decide

/-- [RIVA 9] El año 2100 tampoco es bisiesto, aunque sea divisible por 4. -/
example : esBisiesto 2100 = false := by decide

/-- [RIVA 9] 2024 fue bisiesto y 2025 no. -/
example : esBisiesto 2024 = true ∧ esBisiesto 2025 = false := by decide

/-- [RIVA 9] Febrero de 2024 tiene 29 días y febrero de 2025 tiene 28. -/
example : diasDelMes 2024 2 = 29 ∧ diasDelMes 2025 2 = 28 := by decide

/-- [RIVA 9] Un mes que no existe no tiene días: el modelo devuelve cero en vez de inventar un
calendario. -/
example : diasDelMes 2026 13 = 0 := by decide

/-! ### 1.6 El régimen de viajeros del art. 9.1.2.ºB) -/

/-- [RIVA 9.1.2.ºB.d)] Entrega del 30 de diciembre de 2025 y salida el 31 de marzo de 2026: los tres
meses siguientes al de la entrega son enero, febrero y marzo, de modo que el plazo vence el 31 de marzo
y la salida es puntual. -/
example :
    (⟨true, true, true, true, true, ⟨2025, 12, 30⟩, ⟨2026, 3, 31⟩, ⟨2026, 4, 1⟩,
        ⟨2026, 4, 10⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] La misma entrega con salida el 31 de marzo no estaría en plazo si se contara de
fecha a fecha, porque ese cómputo vence el 30 de marzo: el día 31 distingue las dos lecturas. -/
example : dentroDelPlazo .deFechaAFecha ⟨2025, 12, 30⟩ ⟨2026, 3, 31⟩ 3 = false := by decide

/-- [RIVA 9.1.2.ºB.d)] Salir el 1 de abril de 2026 queda fuera de los tres meses del 30 de diciembre. -/
example :
    ¬ (⟨true, true, true, true, true, ⟨2025, 12, 30⟩, ⟨2026, 4, 1⟩, ⟨2026, 4, 2⟩,
        ⟨2026, 4, 10⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] Entrega del 15 de marzo de 2026 y salida el 16 de junio: dentro, porque el plazo
llega al 30 de junio. -/
example :
    (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 16⟩, ⟨2026, 6, 20⟩,
        ⟨2026, 6, 25⟩⟩ : EntregaARegimenDeViajeros).exentaB = true := by decide

/-- [RIVA 9.1.2.ºB.d)] Entrega del 15 de marzo de 2026 y salida el 1 de julio: fuera de plazo, aunque la
factura, la residencia, el documento electrónico y el visado estén completos. -/
example :
    ¬ (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 7, 1⟩, ⟨2026, 7, 2⟩,
        ⟨2026, 7, 3⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.e)] Quince días desde la recepción del documento visado el 12 de junio de 2026 llegan
al 27 de junio: reembolsar ese día está en plazo. -/
example :
    (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 12⟩,
        ⟨2026, 6, 27⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.e)] Reembolsar el 28 de junio, un día después del vencimiento, hace perder la
exención a la entrega entera. -/
example :
    ¬ (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 12⟩,
        ⟨2026, 6, 28⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.e)] El reembolso de quince días cruza el fin de mes: recibido el documento el 20 de
junio, reembolsar el 5 de julio es puntual. -/
example :
    (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 20⟩,
        ⟨2026, 7, 5⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] Sin el visado de la aduana no hay exención aunque la salida esté holgadamente
dentro de plazo. -/
example :
    ¬ (⟨true, true, true, true, false, ⟨2026, 3, 15⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 12⟩,
        ⟨2026, 6, 20⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.c)] Sin documento electrónico de reembolso no hay exención: no hay nada que visar ni
plazo que reembolsar. -/
example :
    ¬ (⟨true, true, false, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 12⟩,
        ⟨2026, 6, 20⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB)] La exención del viajero exige a la vez las cinco condiciones documentales y los dos
plazos. -/
theorem viajero_exenta_descompone (v : EntregaARegimenDeViajeros) (h : v.Exenta) :
    v.factura = true ∧ v.residenciaAcreditada = true ∧
      v.documentoElectronicoDeReembolso = true ∧ v.datosDelViajero = true ∧
        v.visadoDeLaAduana = true ∧
          dentroDelPlazo .hastaElFinDelMes v.entrega v.salida plazoDeSalidaDelViajero = true ∧
            dentroDelPlazoDias v.recepcionDelDocumentoVisado v.reembolso
              plazoDeReembolsoAlViajero = true := by
  simpa [EntregaARegimenDeViajeros.Exenta, EntregaARegimenDeViajeros.exentaB, Bool.and_eq_true,
    and_assoc] using h

/-- [RIVA 9.2] La salida del viajero fuera de plazo obliga a liquidar y repercutir el Impuesto al
destinatario. -/
theorem salidaTardiaObligaALiquidar (v : EntregaARegimenDeViajeros)
    (h : dentroDelPlazo .hastaElFinDelMes v.entrega v.salida plazoDeSalidaDelViajero = false) :
    efectoDelIncumplimiento v.exentaB = .liquidarYRepercutir := by
  simp [efectoDelIncumplimiento, EntregaARegimenDeViajeros.exentaB, h]

/-! ### 1.7 La expedición comercial del art. 9.1.2.ºA) -/

/-- [RIVA 9.1.2.ºA.b)] Puesta a disposición el 31 de enero de 2026 y conducción a la aduana el 28 de
febrero: el mes vence el 28 porque el 31 no existe en febrero, y la conducción es puntual. -/
example :
    (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2026, 1, 31⟩, ⟨2026, 2, 28⟩, true, true,
        true⟩ : ExpedicionComercial).Exenta := by decide

/-- [RIVA 9.1.2.ºA.b)] La conducción el 1 de marzo queda fuera del mes siguiente al 31 de enero. -/
example :
    ¬ (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2026, 1, 31⟩, ⟨2026, 3, 1⟩, true, true,
        true⟩ : ExpedicionComercial).Exenta := by decide

/-- [RIVA 9.1.2.ºA.b)] Del 10 de enero al 10 de febrero hay exactamente un mes: la conducción es
puntual. -/
example :
    (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2026, 1, 10⟩, ⟨2026, 2, 10⟩, true, true,
        true⟩ : ExpedicionComercial).exentaB = true := by decide

/-- [RIVA 9.1.2.ºA.b)] Del 10 de enero al 11 de febrero hay un mes y un día: la exención se pierde. -/
example :
    ¬ (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2026, 1, 10⟩, ⟨2026, 2, 11⟩, true, true,
        true⟩ : ExpedicionComercial).Exenta := by decide

/-- [RIVA 9.1.2.ºA.c)] Sin la copia diligenciada por la aduana de salida, la expedición no está exenta
aunque haya salido dentro del mes. -/
example :
    ¬ (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2026, 1, 10⟩, ⟨2026, 2, 5⟩, true, true,
        false⟩ : ExpedicionComercial).Exenta := by decide

/-! ### 1.8 Los trabajos sobre bienes muebles del art. 9.1.3.º) -/

/-- [RIVA 9.1.3.ºd)] Recepción el 31 de agosto de 2026 y terminación el 28 de febrero de 2027: seis meses
de fecha a fecha con el día recortado, dentro de plazo. -/
example :
    (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2026, 8, 31⟩, ⟨2027, 2, 28⟩, false,
        true, ⟨2027, 3, 20⟩, true⟩ : TrabajosSobreBienesMuebles).Exenta := by decide

/-- [RIVA 9.1.3.ºd)] Terminar el 1 de marzo de 2027, seis meses y un día después de la recepción del 31
de agosto, deja los trabajos fuera de la exención. -/
example :
    ¬ (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2026, 8, 31⟩, ⟨2027, 3, 1⟩, false,
        true, ⟨2027, 3, 20⟩, true⟩ : TrabajosSobreBienesMuebles).Exenta := by decide

/-- [RIVA 9.1.3.ºd)] Con la prórroga autorizada, ocho meses de trabajos siguen exentos. -/
example :
    (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2026, 8, 31⟩, ⟨2027, 4, 30⟩, true,
        true, ⟨2027, 5, 20⟩, true⟩ : TrabajosSobreBienesMuebles).exentaB = true := by decide

/-- [RIVA 9.1.3.ºe)] Terminados los trabajos el 31 de julio, el envío a la aduana el 31 de agosto es
puntual: el mes siguiente tiene su mismo día 31. -/
example :
    (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2026, 2, 28⟩, ⟨2026, 7, 31⟩, false,
        true, ⟨2026, 8, 31⟩, true⟩ : TrabajosSobreBienesMuebles).Exenta := by decide

/-- [RIVA 9.1.3.ºe)] El envío el 1 de septiembre queda fuera del mes siguiente a la terminación del 31 de
julio. -/
example :
    ¬ (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2026, 2, 28⟩, ⟨2026, 7, 31⟩, false,
        true, ⟨2026, 9, 1⟩, true⟩ : TrabajosSobreBienesMuebles).Exenta := by decide

/-- [RIVA 9.1.3.º] El envío tardío a la aduana impide la exención aunque los trabajos hayan durado menos
de seis meses. -/
theorem envioTardioImpideLaExencionDeLosTrabajos (t : TrabajosSobreBienesMuebles)
    (h : dentroDelPlazo .deFechaAFecha t.terminacion t.envioAAduana
      plazoDeEnvioAAduanaTrasLosTrabajos = false) : ¬ t.Exenta := by
  simp [TrabajosSobreBienesMuebles.Exenta, TrabajosSobreBienesMuebles.exentaB, h]

/-! ### 1.9 Los Organismos reconocidos del art. 9.1.4.º) y los servicios del art. 9.1.5.º) -/

/-- [RIVA 9.1.4.º] Adquisición el 15 de enero y exportación el 15 de abril: tres meses de fecha a fecha y
la copia del documento de salida remitida dentro de los quince días. -/
example :
    (⟨true, ⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 1, 15⟩, ⟨2025, 4, 15⟩, false, true,
        ⟨2025, 4, 30⟩⟩ : EntregaAOrganismoReconocido).Exenta := by decide

/-- [RIVA 9.1.4.º] Exportar el 16 de abril, tres meses y un día después de la adquisición del 15 de
enero, impide la exención: este plazo es de fecha a fecha, no hasta el fin de abril. -/
example :
    ¬ (⟨true, ⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 1, 15⟩, ⟨2025, 4, 16⟩, false, true,
        ⟨2025, 4, 30⟩⟩ : EntregaAOrganismoReconocido).Exenta := by decide

/-- [RIVA 9.1.4.º] La exportación puntual con la copia remitida el 1 de mayo no basta: los quince días
desde el 15 de abril llegan al 30. -/
example :
    ¬ (⟨true, ⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 1, 15⟩, ⟨2025, 4, 15⟩, false, true,
        ⟨2025, 5, 1⟩⟩ : EntregaAOrganismoReconocido).Exenta := by decide

/-- [RIVA 9.1.5.º] Servicio prestado el 10 de enero, salida el 10 de abril y documentos remitidos al
prestador el 10 de julio: tres meses por cada lado. -/
example :
    (⟨true, true, true, false, ⟨2025, 1, 10⟩, ⟨2025, 4, 10⟩, true,
        ⟨2025, 7, 10⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.5.º] La salida el 11 de abril queda fuera de los tres meses desde la prestación del 10 de
enero. -/
example :
    ¬ (⟨true, true, true, false, ⟨2025, 1, 10⟩, ⟨2025, 4, 11⟩, true,
        ⟨2025, 7, 10⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.5.º] La remisión de los documentos de la salida al prestador el 11 de julio queda fuera de
los tres meses desde la salida del 10 de abril. -/
example :
    ¬ (⟨true, true, true, false, ⟨2025, 1, 10⟩, ⟨2025, 4, 10⟩, true,
        ⟨2025, 7, 11⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.5.º] Los servicios previos e imprescindibles no exigen haberse prestado desde la
expedición, pero sí los tres meses por cada lado. -/
example :
    (⟨true, true, false, true, ⟨2025, 1, 10⟩, ⟨2025, 4, 10⟩, true,
        ⟨2025, 7, 10⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.1.º] Los cuatro justificantes de la exportación son necesarios y basta que falte uno. -/
example : JustificantesDeLaExportacion.completos ⟨true, true, true, false⟩ = false ∧
    JustificantesDeLaExportacion.completos ⟨true, true, true, true⟩ = true := by decide

/-! ## 2. Transferencias intracomunitarias (art. 13.4.3.º)

En la transferencia de bienes del art. 9.3 de la Ley no hay adquirente: su número de identificación no
puede exigirse. Lo que el art. 13.4.3.º pide es el número que el Estado miembro de destino atribuye al
propio sujeto que transfiere, más el gravamen en destino del art. 13.4.2.º. -/

/-- [RIVA 13.4.3.º] Transferencia con el número atribuido en destino y el gravamen en destino, sin el
número del adquirente (que no existe): está exenta. -/
example :
    (⟨true, .elementosDelArticulo45Bis, false, .transferenciaDeBienesDelArt9Tres, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4.3.º] Transferencia sin el número que el Estado miembro de destino atribuye al sujeto: no
hay exención aunque el resto esté cumplido. -/
example :
    ¬ (⟨true, .elementosDelArticulo45Bis, false, .transferenciaDeBienesDelArt9Tres, true,
        false⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4.2.º] Transferencia sin gravamen en el Estado miembro de destino: no hay exención. -/
example :
    ¬ (⟨true, .elementosDelArticulo45Bis, true, .transferenciaDeBienesDelArt9Tres, false,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4] A la transferencia le siguen faltando las condiciones del art. 25 de la Ley y la prueba
de la expedición: sin ellas no hay exención aunque los extremos del apartado 3 estén. -/
example :
    ¬ (⟨false, .cualquierMedioAdmitidoEnDerecho, false, .transferenciaDeBienesDelArt9Tres, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.2] La entrega ordinaria con el número del adquirente y los elementos del art. 45 bis está
exenta aunque no haya gravamen ni número en destino: no son sus requisitos. -/
example :
    (⟨true, .elementosDelArticulo45Bis, true, .entregaDeBienes, false,
        false⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.3] La entrega ordinaria sin el número de identificación del adquirente no está exenta,
aunque tenga el número atribuido en destino. -/
example :
    ¬ (⟨true, .elementosDelArticulo45Bis, false, .entregaDeBienes, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.2] Sin medio de prueba de la expedición no hay exención en ninguna de las dos clases. -/
example :
    ¬ (⟨true, .ninguno, true, .entregaDeBienes, true, true⟩ :
      EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.2] Los elementos del art. 45 bis del Reglamento de Ejecución (UE) 282/2011 justifican la
expedición igual que cualquier otro medio admitido en derecho. -/
example : ((MedioDePruebaDeLaExpedicion.elementosDelArticulo45Bis).justifica,
    (MedioDePruebaDeLaExpedicion.cualquierMedioAdmitidoEnDerecho).justifica,
    (MedioDePruebaDeLaExpedicion.ninguno).justifica) = (true, true, false) := by decide

/-- [RIVA 13.4.3.º] Con las condiciones del art. 25, la prueba de la expedición, el gravamen en destino y
el número atribuido en destino basta: la transferencia está exenta sin número del adquirente. -/
theorem laTransferenciaNoExigeElNumeroDelAdquirente (e : EntregaIntracomunitaria)
    (hc : e.clase = .transferenciaDeBienesDelArt9Tres)
    (h1 : e.condicionesDelArticulo25 = true) (h2 : e.medioDePrueba.justifica = true)
    (hg : e.gravamenEnElEstadoMiembroDeDestino = true)
    (hn : e.nifIvaAtribuidoPorElEstadoMiembroDeDestino = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h1, h2, hg, hn]

/-- [RIVA 13.4.3.º] Todo lo que exige la transferencia es el número del propio sujeto en destino y el
gravamen en destino: la exención los implica. -/
theorem laTransferenciaExentaExigeDestino (e : EntregaIntracomunitaria)
    (h : e.Exenta) (hc : e.clase = .transferenciaDeBienesDelArt9Tres) :
    e.gravamenEnElEstadoMiembroDeDestino = true ∧
      e.nifIvaAtribuidoPorElEstadoMiembroDeDestino = true := by
  have h' : e.condicionesDelArticulo25 = true ∧ e.medioDePrueba.justifica = true ∧
      e.gravamenEnElEstadoMiembroDeDestino = true ∧
        e.nifIvaAtribuidoPorElEstadoMiembroDeDestino = true := by
    simpa [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, Bool.and_eq_true,
      and_assoc] using h
  exact ⟨h'.2.2.1, h'.2.2.2⟩

/-- [RIVA 13.3] La entrega ordinaria exenta implica el número de identificación del adquirente. -/
theorem laEntregaOrdinariaExentaExigeElNumeroDelAdquirente (e : EntregaIntracomunitaria)
    (h : e.Exenta) (hc : e.clase = .entregaDeBienes) :
    e.nifIvaDelAdquirenteSuministrado = true := by
  have h' : e.condicionesDelArticulo25 = true ∧ e.medioDePrueba.justifica = true ∧
      e.nifIvaDelAdquirenteSuministrado = true := by
    simpa [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, Bool.and_eq_true,
      and_assoc] using h
  exact h'.2.2

/-- [RIVA 13.2] La exención intracomunitaria, sea cual sea la clase, exige la prueba de la expedición. -/
theorem sinPruebaDeLaExpedicionNoHayExencionIntracomunitaria (e : EntregaIntracomunitaria)
    (h : e.Exenta) : e.medioDePrueba.justifica = true := by
  cases hc : e.clase <;>
    have h' := h <;>
    simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, Bool.and_eq_true,
      and_assoc] at h' <;>
    exact h'.2.1

/-! ## 3. Modificación de la base imponible (art. 24) -/

/-- [RIVA 24.2.a).2.º] El crédito incobrable con el deudor no concursado procede con la factura
rectificativa, la anotación registral y la comunicación dentro del mes siguiente. -/
example : incobrableCumplidor.ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.1] La copia a la administración concursal es una obligación autónoma: sin ella la base se
minora igualmente. -/
example : ({ concursoCumplidor with copiaALaAdministracionConcursal := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.1] Acreditada la expedición y la remisión de la rectificativa, el descuento posterior minora
la base aunque todos los requisitos del apartado 2 estén sin cumplir: no se le exigen. -/
example :
    (⟨.descuentosOBonificacionesPosteriores, true, false, false, false, ⟨2026, 1, 1⟩, ⟨2026, 1, 1⟩,
        false, false, false, false, true, false, false, false, false⟩ :
      ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.1] Sin factura rectificativa no minora ninguna causa, ni siquiera el descuento posterior. -/
example :
    ¬ (⟨.descuentosOBonificacionesPosteriores, false, false, false, false, ⟨2026, 1, 1⟩,
        ⟨2026, 1, 1⟩, true, true, true, false, true, false, true, false, false⟩ :
      ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.1, párrafo segundo] En el concurso del art. 80.Tres la minoración exige acreditar la
remisión de la rectificativa al destinatario: sin la acreditación no procede. -/
example : ({ concursoCumplidor with acreditaLaRemisionAlDestinatario := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] La comunicación electrónica del 11 de junio, un mes y un día después de la
expedición del 10 de mayo, llega tarde y la minoración no procede. -/
example :
    ¬ ({ incobrableCumplidor with
        expedicionDeLaRectificativa := ⟨2025, 5, 10⟩
        comunicacionElectronica := ⟨2025, 6, 11⟩ } :
      ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] El mismo día del mes siguiente es el último del plazo: expedición el 10 de mayo y
comunicación el 10 de junio está en plazo. -/
example :
    ({ incobrableCumplidor with
        expedicionDeLaRectificativa := ⟨2025, 5, 10⟩
        comunicacionElectronica := ⟨2025, 6, 10⟩ } :
      ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.2.a).1.º] La operación debe estar anotada en el libro registro de facturas expedidas: sin
anotación no hay minoración en el crédito incobrable. -/
example : ({ incobrableCumplidor with anotadaEnElLibroDeFacturasExpedidas := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] El crédito garantizado, afianzado o asegurado no permite minorar la base. -/
example : ({ concursoCumplidor with noEstaGarantizadoAfianzadoOAsegurado := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] El crédito entre personas o entidades vinculadas no permite minorar la base. -/
example : ({ concursoCumplidor with noEsCreditoEntreVinculados := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] El destinatario no establecido en el territorio de aplicación del Impuesto impide
la minoración si no está en un procedimiento de insolvencia del Reglamento (UE) 2015/848. -/
example : ({ concursoCumplidor with destinatarioEstablecido := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] El procedimiento de insolvencia del Reglamento (UE) 2015/848 exceptúa la
exclusión del destinatario no establecido y la minoración procede. -/
example : ({ concursoCumplidor with
    destinatarioEstablecido := false
    destinatarioEnProcedimientoDeInsolvencia := true } :
    ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.2.a).c')] Con un Ente público deudor se exige el certificado del órgano competente y no la
reclamación del cobro: con la reclamación sola no procede. -/
example : ({ incobrableCumplidor with esEntePublico := true } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).c')] Con el certificado del Ente público deudor la minoración procede sin reclamación. -/
example : ({ incobrableCumplidor with
    esEntePublico := true
    cobroInstado := false
    certificadoDelEntePublico := true } :
    ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.2.a).2.º] Con el deudor concursado, la factura rectificativa anterior al auto salva la
minoración del crédito incobrable. -/
example : ({ incobrableCumplidor with
    deudorNoDeclaradoEnConcurso := false
    facturaAnteriorAlAuto := true } :
    ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.2.a).2.º] La factura posterior al auto de declaración del concurso no permite minorar. -/
example : ({ incobrableCumplidor with deudorNoDeclaradoEnConcurso := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] Con la lectura restrictiva del criterio, la factura anterior al auto solo vale si
el deudor está en un procedimiento de insolvencia del Reglamento (UE) 2015/848. -/
example : ({ incobrableCumplidor with
    deudorNoDeclaradoEnConcurso := false
    facturaAnteriorAlAuto := true } : ModificacionDeLaBase).procedeLaMinoracion
      { elIncobrableAdmiteLaRectificativaAnteriorAlAuto := false } = false := by decide

/-- [RIVA 24.2.a).2.º] En la lectura restrictiva, el procedimiento de insolvencia del Reglamento (UE)
2015/848 devuelve la minoración. -/
example : ({ incobrableCumplidor with
    deudorNoDeclaradoEnConcurso := false
    facturaAnteriorAlAuto := true
    destinatarioEnProcedimientoDeInsolvencia := true } :
    ModificacionDeLaBase).procedeLaMinoracion
      { elIncobrableAdmiteLaRectificativaAnteriorAlAuto := false } = true := by decide

/-- [RIVA 24.2.a).2.º] Sin la acreditación de la remisión no procede la minoración del incobrable. -/
theorem sinAcreditarLaRemisionNoProcedeLaMinoracion (c : Criterios) (m : ModificacionDeLaBase)
    (h : m.cumpleLaAcreditacionDeLaRemision = false) : ¬ m.ProcedeLaMinoracion c := by
  simp [ModificacionDeLaBase.ProcedeLaMinoracion, ModificacionDeLaBase.procedeLaMinoracion, h]

/-- [RIVA 24.1] La copia a la administración concursal no entra en el cálculo de la minoración: darla o
no darla deja el resultado igual. -/
theorem laCopiaALaAdministracionConcursalNoCondicionaLaMinoracion (c : Criterios)
    (m : ModificacionDeLaBase) :
    ({ m with copiaALaAdministracionConcursal := !m.copiaALaAdministracionConcursal } :
        ModificacionDeLaBase).procedeLaMinoracion c = m.procedeLaMinoracion c := by
  rfl

/-- [RIVA 24.2.b).1.º] El incumplimiento del destinatario no condiciona la minoración del acreedor: el
modelo lo declara y no lo hace depender de ninguna otra variable. -/
theorem elDestinatarioNoEsCondicionDeLaMinoracion :
    elIncumplimientoDelDestinatarioImpideLaMinoracionDelAcreedor = false := by decide

/-- [RIVA 24.2.b).2.º] Cien euros deducidos menos veinte rectificados dejan ochenta de deducción
(8.000 céntimos). -/
example : cuotasRectificadasAMenorar (euros 100) (euros 20) = 8000 := by decide

/-- [RIVA 24.2.b).2.º] La minoración es monótona: cuanto más se dedujo, más queda tras rectificar. -/
theorem laMinoracionEsMonotona {a b : Centimos} (h : a ≤ b) (r : Centimos) :
    cuotasRectificadasAMenorar a r ≤ cuotasRectificadasAMenorar b r := by
  unfold cuotasRectificadasAMenorar
  exact Int.sub_le_sub_right (Int.ofNat_le.mpr h) _

/-- [RIVA 24.2.b).3.º] La parte no deducible de la cuota rectificada se declara en el período anterior al
concurso. -/
example : (⟨euros 200, euros 800, false, false⟩ :
    CuotasRectificadasDelConcurso).periodoDeLaParteNoDeducible = some .periodoAnteriorAlConcurso := by
  decide

/-- [RIVA 24.2.b).3.º] Si no hay parte no deducible, no hay nada que declarar aparte. -/
example : (⟨0, euros 1000, false, false⟩ :
    CuotasRectificadasDelConcurso).periodoDeLaParteNoDeducible = none := by decide

/-- [RIVA 24.2.b).3.º] La parte deducible va al período en que se dedujo si no ha prescrito el derecho
ni el destinatario está en insolvencia. -/
example : (⟨0, euros 1000, false, false⟩ :
    CuotasRectificadasDelConcurso).periodoDeLaParteDeducible = .periodoEnQueSeDedujo := by decide

/-- [RIVA 24.2.b).3.º] Con el derecho de la Administración prescrito, la parte deducible se traslada al
período anterior al concurso. -/
example : (⟨0, euros 1000, true, false⟩ :
    CuotasRectificadasDelConcurso).periodoDeLaParteDeducible = .periodoAnteriorAlConcurso := by decide

/-- [RIVA 24.2.b).3.º] Un céntimo de parte no deducible ya obliga a declararla aparte. -/
example : (⟨1, euros 1000, false, false⟩ :
    CuotasRectificadasDelConcurso).hayParteNoDeducible = true := by decide

/-- [RIVA 24.2.b).4.º] La rectificación del destinatario presentada el último día del plazo de la
autoliquidación del período de recepción está en plazo. -/
example : (⟨⟨2026, 2, 5⟩, ⟨2026, 3, 20⟩, ⟨2026, 3, 20⟩⟩ :
    DeclaracionDelDestinatario).enPlazo = true := by decide

/-- [RIVA 24.2.b).4.º] Presentada el 21 de marzo, un día después del vencimiento, está fuera de plazo. -/
example : (⟨⟨2026, 2, 5⟩, ⟨2026, 3, 20⟩, ⟨2026, 3, 21⟩⟩ :
    DeclaracionDelDestinatario).enPlazo = false := by decide

/-- [RIVA 24.2.b).1.º] El destinatario que no comunica ni consigna la minoración no impide que el
acreedor minore: las dos cosas se dan a la vez. -/
example : concursoCumplidor.procedeLaMinoracion {} = true ∧
    (⟨false, false⟩ : ObligacionesDelDestinatario).consignoLaMinoracionEnLaAutoliquidacion =
      false := by decide

/-- [RIVA 24.3] Base de 5.000 euros con 250 de impuestos especiales devueltos: la base queda en 4.750. -/
example : (⟨euros 5000, euros 250, false⟩ :
    AdquisicionConDevolucionDeImpuestosEspeciales).baseTrasLaDevolucion = euros 4750 := by decide

/-- [RIVA 24.3] La devolución igual a la base deja la base en cero. -/
example : (⟨euros 500, euros 500, false⟩ :
    AdquisicionConDevolucionDeImpuestosEspeciales).baseTrasLaDevolucion = 0 := by decide

/-- [RIVA 24.3] Con la cuota ya deducida totalmente no procede regularizar nada. -/
example : procedeRegularizarLaCuota ⟨euros 1000, euros 100, true⟩ = false := by decide

/-- [RIVA 24.3] La reducción de la base no altera la declaración recapitulativa del art. 78. -/
example : seModificaLaDeclaracionRecapitulativa = false := by decide

/-- [RIVA 24.3] La reducción de la base es exactamente el importe devuelto cuando cabe restarlo. -/
theorem laReduccionEsLaDevolucion (a : AdquisicionConDevolucionDeImpuestosEspeciales)
    (h : a.devolucionDeImpuestosEspeciales ≤ a.baseDeclarada) :
    a.baseDeclarada - a.baseTrasLaDevolucion = a.devolucionDeImpuestosEspeciales := by
  unfold AdquisicionConDevolucionDeImpuestosEspeciales.baseTrasLaDevolucion
  rw [Nat.sub_sub_self h]

/-! ## 4. Prorrata y sectores diferenciados (art. 28) -/

/-- [RIVA 28.1.1.º] La opción por la prorrata especial tiene una validez mínima de tres años naturales. -/
example : aniosDeValidezMinimaDeLaProrrata = 3 := by decide

/-- [RIVA 28.1.1.º] Opción ejercitada en 2025: el último año cubierto es 2027 y el primer año en que cabe
revocar es 2028. -/
example : anioUltimoCubierto {} ⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2028,
    .ultimaDeclaracionLiquidacionDelAnio, true⟩ = 2027 := by decide

/-- [RIVA 28.1.1.º] La validez mínima son tres años naturales en las dos lecturas: lo que cambia es cuáles
son, no cuántos. -/
theorem laValidezMinimaSonTresAnios (c : Criterios) (o : OpcionProrrataEspecial) :
    anioUltimoCubierto c o - anioPrimeroCubierto c o + 1 = 3 := by
  simp [anioUltimoCubierto, aniosDeValidezMinimaDeLaProrrata]

/-- [RIVA 28.1.1.º] Con la lectura que excluye el año de la opción, la misma opción de 2025 cubre
2026-2028 y el primer año de revocación es 2029. -/
example : anioMinimoDeRevocacion { opcionProrrataEspecialIncluyeElAnioDeLaOpcion := false }
    ⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2029, .ultimaDeclaracionLiquidacionDelAnio,
      true⟩ = 2029 := by decide

/-- [RIVA 28.1.1.º] La revocación de 2027 no procede con la lectura adoptada: el período mínimo termina
ese año. -/
example : ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2027,
    .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] Con la otra lectura, revocar en 2027 —el último año cubierto— sí procede. -/
example : (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2027,
    .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).procedeLaRevocacion
      { revocacionDesdeElAnioSiguienteAlUltimoCubierto := false } = true := by decide

/-- [RIVA 28.1.1.º] Revocar en la última declaración-liquidación de 2028 procede con la lectura
adoptada. -/
example : (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2028,
    .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] La revocación presentada fuera de la última declaración-liquidación del año no
procede aunque hayan pasado los tres años. -/
example : ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2028, .fueraDePlazo, true⟩ :
    OpcionProrrataEspecial).ProcedeLaRevocacion {} := by decide

/-- [RIVA 28.1.1.º] Sin revocación expresa se sigue en la prorrata especial indefinidamente. -/
example : ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2030,
    .ultimaDeclaracionLiquidacionDelAnio, false⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] La opción no cabe fuera de los plazos del artículo. -/
example : (⟨.fueraDePlazo, 2025, 2025, .ultimaDeclaracionLiquidacionDelAnio, false⟩ :
    OpcionProrrataEspecial).procedeElEjercicio = false := by decide

/-- [RIVA 28.1.1.º] La revocación exige que el sujeto pasivo la haya pedido expresamente. -/
theorem laRevocacionExigePeticionExpresa (c : Criterios) (o : OpcionProrrataEspecial)
    (h : o.procedeLaRevocacion c = true) : o.revocada = true := by
  have h' : o.revocada = true ∧
      (o.momentoDeLaRevocacion == .ultimaDeclaracionLiquidacionDelAnio) = true ∧
        decide (anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion) = true := by
    simpa [OpcionProrrataEspecial.procedeLaRevocacion, Bool.and_eq_true, and_assoc] using h
  exact h'.1

/-- [RIVA 28.1.1.º] Toda revocación que procede cae en un año no anterior al mínimo, sea cual sea la
lectura de los tres años. -/
theorem laRevocacionNoSeAdelantaAlMinimo (c : Criterios) (o : OpcionProrrataEspecial)
    (h : o.procedeLaRevocacion c = true) :
    anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion := by
  have h' : o.revocada = true ∧
      (o.momentoDeLaRevocacion == .ultimaDeclaracionLiquidacionDelAnio) = true ∧
        decide (anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion) = true := by
    simpa [OpcionProrrataEspecial.procedeLaRevocacion, Bool.and_eq_true, and_assoc] using h
  exact of_decide_eq_true h'.2.2

/-- [RIVA 28.1.2.º] El 20 por 100 exacto de exceso ya impide que el régimen de deducción común surta
efectos: 1.200 euros frente a 1.000. -/
example : excedeEnVeintePorCiento {} ⟨.noviembreDelAnioAnterior, 2025, ⟨2024, 1, 1⟩,
    ⟨2024, 11, 1⟩, euros 1200, euros 1000, false, false⟩ = true := by decide

/-- [RIVA 28.1.2.º] Un céntimo menos de exceso, 119.999 frente a 100.000 céntimos, deja el régimen con
efectos. -/
example : excedeEnVeintePorCiento {} ⟨.noviembreDelAnioAnterior, 2025, ⟨2024, 1, 1⟩,
    ⟨2024, 11, 1⟩, 119999, 100000, false, false⟩ = false := by decide

/-- [RIVA 28.1.2.º] Cuotas iguales en los dos regímenes no son exceso alguno. -/
example : excedeEnVeintePorCiento {} ⟨.noviembreDelAnioAnterior, 2025, ⟨2024, 1, 1⟩,
    ⟨2024, 11, 1⟩, euros 1000, euros 1000, false, false⟩ = false := by decide

/-- [RIVA 28.1.2.º] Con la lectura que mide el exceso sobre el importe del régimen común, los mismos
1.200 frente a 1.000 no llegan al 20 por 100. -/
example : excedeEnVeintePorCiento { elVeintePorCientoSeCalculaSobreElRegimenIndependiente := false }
    ⟨.noviembreDelAnioAnterior, 2025, ⟨2024, 1, 1⟩, ⟨2024, 11, 1⟩, euros 1200, euros 1000, false,
      false⟩ = false := by decide

/-- [RIVA 28.1.2.º] La solicitud de noviembre del año anterior, presentada el 10 de noviembre de 2024
para 2025 y con cuotas iguales, surte efectos. -/
example : solicitudDeNoviembre.SurteEfectos {} := by decide

/-- [RIVA 28.1.2.º] La solicitud presentada el 10 de diciembre ya no es la de noviembre y no surte
efectos. -/
example : ({ solicitudDeNoviembre with presentacion := ⟨2024, 12, 10⟩ } :
    SolicitudDeRegimenComun).surteEfectos {} = false := by decide

/-- [RIVA 28.1.2.º] La de noviembre de 2024 no vale para los efectos de 2026: la solicitud se refiere al
año siguiente. -/
example : ({ solicitudDeNoviembre with anioDeEfectos := 2026 } :
    SolicitudDeRegimenComun).surteEfectos {} = false := by decide

/-- [RIVA 28.1.2.º] La renuncia del sujeto pasivo en diciembre anterior deja la solicitud sin efectos. -/
example : ({ solicitudDeNoviembre with renunciadaPorElSujetoPasivo := true } :
    SolicitudDeRegimenComun).surteEfectos {} = false := by decide

/-- [RIVA 28.1.2.º] La revocación por la Administración también deja la solicitud sin efectos. -/
example : ({ solicitudDeNoviembre with revocadaPorLaAdministracion := true } :
    SolicitudDeRegimenComun).surteEfectos {} = false := by decide

/-- [RIVA 28.1.2.º] La solicitud al inicio de la actividad se presenta hasta el fin del mes siguiente al
comienzo: comienzo el 15 de marzo y presentación el 30 de abril. -/
example : (⟨.hastaElMesSiguienteAlComienzo, 2025, ⟨2025, 3, 15⟩, ⟨2025, 4, 30⟩, euros 1000,
    euros 1000, false, false⟩ : SolicitudDeRegimenComun).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.2.º] Presentada el 1 de mayo, fuera del fin de abril. -/
example : (⟨.hastaElMesSiguienteAlComienzo, 2025, ⟨2025, 3, 15⟩, ⟨2025, 5, 1⟩, euros 1000,
    euros 1000, false, false⟩ : SolicitudDeRegimenComun).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.2.º] El fin del mes siguiente al 10 de junio de 2025 es el 31 de julio de 2025. -/
example : finDelMesSiguiente ⟨2025, 6, 10⟩ = ⟨2025, 7, 31⟩ := by decide

/-- [RIVA 28.1.3.º] La solicitud de un porcentaje provisional distinto del definitivo se presenta en
enero del año de los efectos. -/
example : (⟨.distintoDelFijadoComoDefinitivo, ⟨2026, 1, 31⟩, 2026, ⟨2024, 7, 1⟩, ⟨2024, 7, 1⟩,
    false⟩ : SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.3.º] Presentada el 1 de febrero ya no es enero. -/
example : (⟨.distintoDelFijadoComoDefinitivo, ⟨2026, 2, 1⟩, 2026, ⟨2024, 7, 1⟩, ⟨2024, 7, 1⟩,
    false⟩ : SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.3.º.b)] Si las circunstancias sobrevenidas se producen el 10 de junio, el plazo llega al
31 de julio y no al 30. -/
example : (⟨.distintoDelFijadoComoDefinitivo, ⟨2025, 7, 31⟩, 2025, ⟨2025, 6, 10⟩, ⟨2024, 7, 1⟩,
    false⟩ : SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.4.º] La propuesta del porcentaje del inicio solo está en plazo si se formula con la
declaración censal de inicio. -/
example : (⟨.alIniciarLaActividad, ⟨2025, 3, 15⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩,
    false⟩ : SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.5.º] La solicitud del porcentaje del inicio sin propuesta se presenta hasta el fin del mes
siguiente al comienzo: comienzo el 15 de marzo y solicitud el 30 de abril. -/
example : (⟨.delInicioSinPropuesta, ⟨2025, 4, 30⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩,
    false⟩ : SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.2] Las solicitudes del art. 28 se entienden concedidas si transcurre el mes sin
notificación: el silencio es positivo y el plazo de resolución es de un mes. -/
example : silencioPositivoEnLasSolicitudesDel28 = true ∧ plazoDeLaAdministracionParaResolver = 1 := by
  decide

/-- [RIVA 28.2] El exceso del 20 por 100 impide el régimen común en el año, sea cual sea la lectura del
término de comparación. -/
theorem elExcesoImpideElRegimenComun (c : Criterios) (s : SolicitudDeRegimenComun)
    (h : excedeEnVeintePorCiento c s = true) : ¬ s.SurteEfectos c := by
  simp [SolicitudDeRegimenComun.SurteEfectos, SolicitudDeRegimenComun.surteEfectos, h]

/-- [RIVA 28.1.1.º] La revocación que procede no cae en el año de la opción con la lectura adoptada. -/
theorem laRevocacionNoSeAdelantaAlAnioDeLaOpcion (o : OpcionProrrataEspecial)
    (h : o.procedeLaRevocacion {} = true) : o.anioDeLaOpcion < o.anioDeLaRevocacion := by
  have hm := laRevocacionNoSeAdelantaAlMinimo {} o h
  simp [anioMinimoDeRevocacion, anioUltimoCubierto, anioPrimeroCubierto,
    aniosDeValidezMinimaDeLaProrrata] at hm
  omega

/-! ## 5. Registro de devolución mensual (art. 30) -/

/-- [RIVA 30.3] Los cinco requisitos de la inscripción concurren: la solicitud cumple. -/
example : RequisitosDelRegistro.cumple ⟨true, true, true, true, true⟩ = true := by decide

/-- [RIVA 30.3.a)] Sin solicitud por declaración censal no hay inscripción. -/
example : RequisitosDelRegistro.cumple ⟨false, true, true, true, true⟩ = false := by decide

/-- [RIVA 30.3.b)] No estar al corriente de las obligaciones tributarias impide la inscripción. -/
example : RequisitosDelRegistro.cumple ⟨true, false, true, true, true⟩ = false := by decide

/-- [RIVA 30.3.c)] La baja cautelar o la revocación del número de identificación fiscal impide la
inscripción. -/
example : RequisitosDelRegistro.cumple ⟨true, true, false, true, true⟩ = false := by decide

/-- [RIVA 30.3.f)] Optar por el régimen especial de declaración anual de pequeños empresarios impide la
inscripción: la opción del registro lleva implícita su renuncia. -/
example : RequisitosDelRegistro.cumple ⟨true, true, true, true, false⟩ = false := by decide

/-- [RIVA 30.5] Presentada la solicitud el 10 de noviembre de 2025, la notificación del 11 de febrero de
2026 llega después del 10 y el plazo de silencio ha transcurrido. -/
example : transcurrioElPlazoDeSilencioDelRegistro ⟨2025, 11, 10⟩ ⟨2026, 2, 11⟩ = true := by decide

/-- [RIVA 30.5] La notificación del 10 de febrero, último día de los tres meses, está dentro de plazo y no
hay silencio. -/
example : transcurrioElPlazoDeSilencioDelRegistro ⟨2025, 11, 10⟩ ⟨2026, 2, 10⟩ = false := by decide

/-- [RIVA 30.5] El silencio del registro es desestimatorio cuando no hay notificación expresa dentro de
plazo. -/
example : seEntiendeDesestimadaLaSolicitudDeInscripcion false true = true := by decide

/-- [RIVA 30.5] La notificación expresa, aunque llegue tarde, descarta el silencio: la Administración ha
resuelto. -/
example : seEntiendeDesestimadaLaSolicitudDeInscripcion true true = false := by decide

/-- [RIVA 30.5] Dentro de plazo y sin notificación todavía no hay silencio que consumir. -/
example : seEntiendeDesestimadaLaSolicitudDeInscripcion false false = false := by decide

/-- [RIVA 30.4] La solicitud de noviembre del año anterior produce efectos desde el 1 de enero. -/
example : efectoDeLaSolicitudDeInscripcion .noviembreDelAnioAnterior = .desdeElUnoDeEnero := by decide

/-- [RIVA 30.4] La presentada en el plazo de las autoliquidaciones periódicas produce efectos desde el día
siguiente al fin del período. -/
example : efectoDeLaSolicitudDeInscripcion .duranteLasAutoliquidacionesPeriodicas =
    .desdeElDiaSiguienteAlFinDelPeriodo := by decide

/-- [RIVA 30.4] La presentada fuera de plazo se desestima y se archiva. -/
example : efectoDeLaSolicitudDeInscripcion .fueraDePlazo = .desestimadaYArchivada := by decide

/-- [RIVA 30.4] La solicitud fuera de plazo no produce efecto equivalente al de la de noviembre. -/
theorem laSolicitudFueraDePlazoNoEsLaDeNoviembre :
    efectoDeLaSolicitudDeInscripcion .fueraDePlazo ≠
      efectoDeLaSolicitudDeInscripcion .noviembreDelAnioAnterior := by decide

/-- [RIVA 30.7] La permanencia mínima es de un año, y de dos si la inscripción se pidió en el plazo de las
autoliquidaciones periódicas. -/
example : aniosDePermanenciaMinima false = 1 ∧ aniosDePermanenciaMinima true = 2 := by decide

/-- [RIVA 30.6] La exclusión del registro impide volver a inscribirse durante tres años. -/
theorem laExclusionInhabilitaTresAnios : aniosDeInadmisionTrasLaExclusion = 3 := by decide

/-- [RIVA 30.1] Sin inscripción solo cabe pedir la devolución del último período del año: un trimestre
intermedio no. -/
example : periodoDelQueSePuedeSolicitarLaDevolucion false false = false ∧
    periodoDelQueSePuedeSolicitarLaDevolucion false true = true := by decide

/-- [RIVA 30.1] El inscrito puede pedir la devolución de cualquier período, también de un trimestre
intermedio. -/
example : periodoDelQueSePuedeSolicitarLaDevolucion true false = true := by decide

/-- [RIVA 30.1] El inscrito en el registro no liquida por trimestres: pasa al período mensual. -/
example : periodicidadDeLosInscritos = false := by decide

/-- [RIVA 30.8] La baja voluntaria se presenta en noviembre: el 31 de octubre no vale y el 30 de noviembre
sí. -/
example : laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 10, 31⟩ = false ∧
    laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 11, 30⟩ = true := by decide

/-- [RIVA 30.8] La baja por incumplimiento retrotrae sus efectos al inicio del mes y se presenta con la
autoliquidación de ese mes. -/
example : laBajaPorIncumplimientoSurteEfectosDesdeElInicioDelMes = true ∧
    laBajaPorIncumplimientoSePresentaConLaAutoliquidacionDelMes = true := by decide

/-- [RIVA 30.8] En el año de la baja por incumplimiento no puede volver a solicitarse la inscripción. -/
example : puedeVolverASolicitarseLaInscripcionEnElAnioDeLaBaja = false := by decide

/-- [RIVA 30.3] Quien tributa en el régimen simplificado no puede inscribirse en el registro, requiera o
no la devolución mensual. -/
theorem elSimplificadoNoSeInscribeEnElRegistro (r : RequisitosDelRegistro)
    (h : r.noRealizaActividadesDelSimplificado = false) : r.cumple = false := by
  simp [RequisitosDelRegistro.cumple, h]

/-- [RIVA 30.7] La permanencia mínima de la inscripción ordinaria no llega a la de la tardía. -/
theorem laPermanenciaTardiaEsMayor :
    aniosDePermanenciaMinima false < aniosDePermanenciaMinima true := by decide

/-- [RIVA 30.5] El silencio del registro contraria al del art. 28: uno desestima y el otro concede. -/
theorem elSilencioDelRegistroNoEsElDel28 :
    seEntiendeDesestimadaLaSolicitudDeInscripcion false true = true ∧
      silencioPositivoEnLasSolicitudesDel28 = true := by decide

/-! ## 6. Libros registro y suministro inmediato de información (arts. 62 a 70) -/

/-- [RIVA 62.1] Los libros registro generales son cuatro. -/
example : librosDelArticulo62.length = 4 := by decide

/-- [RIVA 62.1] El primero de los libros es el de facturas expedidas y el último el de determinadas
operaciones intracomunitarias. -/
example : librosDelArticulo62.head? = some .facturasExpedidas ∧
    librosDelArticulo62.getLast? = some .operacionesIntracomunitarias := by decide

/-- [RIVA 62.2] El régimen general obliga a los cuatro libros. -/
example : (⟨.general, false⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros = true := by decide

/-- [RIVA 62.2] El régimen de la agricultura, ganadería y pesca no obliga a los cuatro libros. -/
example : (⟨.agriculturaGanaderiaYPesca, false⟩ :
    SujetoObligadoALosLibros).obligadoALosCuatroLibros = false := by decide

/-- [RIVA 62.2] Quien solo hace entregas ocasionales de medios de transporte nuevos no lleva los cuatro
libros aunque tribute por el régimen general. -/
example : (⟨.general, true⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros = false := by decide

/-- [RIVA 71.3] El límite del período de liquidación mensual es 6.010.121,04 euros. -/
example : limiteDelPeriodoDeLiquidacionMensual = 601012104 := by decide

/-- [RIVA 71.3] El importe exacto del límite no obliga al período mensual: el texto dice «hubiese
excedido». -/
example : (⟨limiteDelPeriodoDeLiquidacionMensual, false, 0, false, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = false := by decide

/-- [RIVA 71.3] Un céntimo más obliga al período mensual. -/
example : (⟨limiteDelPeriodoDeLiquidacionMensual + 1, false, 0, false, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 71.3.2.º] El volumen del patrimonio adquirido se suma al propio para comparar con el límite. -/
example : (⟨limiteDelPeriodoDeLiquidacionMensual, true, 1, false, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 71.3.2.º] Sin suma del transmitente, el mismo volumen exacto no obliga al período mensual. -/
example : (⟨limiteDelPeriodoDeLiquidacionMensual, true, 0, false, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = false := by decide

/-- [RIVA 71.3.4.º] El régimen especial del grupo de entidades obliga al período mensual con volumen
cero. -/
example : (⟨0, false, 0, false, true, false⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 71.3.5.º] El depositario fiscal de hidrocarburos liquida por meses con volumen cero. -/
example : (⟨0, false, 0, false, false, true⟩ :
    SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 62.6] Quien está inscrito en el registro de devolución mensual está obligado al suministro
electrónico. -/
example : (⟨0, false, 0, true, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).obligadoAlSuministro = true := by decide

/-- [RIVA 62.6] Quien liquida por trimestres y no está inscrito en el registro no está obligado al
suministro, aunque pueda optar. -/
example : (⟨0, false, 0, false, false, false⟩ :
    SujetoConPeriodoDeLiquidacion).obligadoAlSuministro = false := by decide

/-- [RIVA 69 bis.1.a)] Factura del viernes 6 de marzo de 2026 suministrada el jueves 12: cuatro días que
computan descontados el sábado y el domingo. -/
example :
    (⟨⟨2026, 3, 6⟩, ⟨2026, 3, 12⟩, false,
        [.sabado, .domingo, .habil, .habil, .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = true := by
  decide

/-- [RIVA 69 bis.1.a)] La misma factura suministrada el viernes 13: cinco días que computan y ya está
fuera de los cuatro. -/
example :
    (⟨⟨2026, 3, 6⟩, ⟨2026, 3, 13⟩, false,
        [.sabado, .domingo, .habil, .habil, .habil, .habil, .habil]⟩ :
      PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1.a)] Si la factura la expide el destinatario el plazo es de ocho días: el octavo, el 18
de marzo, sigue en plazo. -/
example :
    (⟨⟨2026, 3, 6⟩, ⟨2026, 3, 18⟩, true, [.habil, .habil, .habil, .habil, .habil, .habil, .habil,
        .habil]⟩ : PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1.a)] Con ocho días, el noveno queda fuera. -/
example :
    (⟨⟨2026, 3, 6⟩, ⟨2026, 3, 19⟩, true, [.habil, .habil, .habil, .habil, .habil, .habil, .habil,
        .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1, último párrafo] Un festivo nacional en el calendario no consume plazo: con él o sin
él el suministro queda igual. -/
example :
    (⟨⟨2026, 3, 6⟩, ⟨2026, 3, 11⟩, false,
        [.sabado, .domingo, .festivoNacional, .habil, .habil, .habil]⟩ :
      PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1] El día 16 del mes siguiente al 31 de marzo de 2026 es el 16 de abril. -/
example : diaDieciseisDelMesSiguiente ⟨2026, 3, 31⟩ = ⟨2026, 4, 16⟩ := by decide

/-- [RIVA 69 bis.1] El día 16 del mes siguiente al 29 de enero de 2026 es el 16 de febrero. -/
example : diaDieciseisDelMesSiguiente ⟨2026, 1, 29⟩ = ⟨2026, 2, 16⟩ := by decide

/-- [RIVA 69 bis.1] La rectificación registral se suministra antes del día 16 del mes siguiente al
conocimiento del error: conocido el 5 de marzo, el 15 de abril está en plazo. -/
example : enPlazoLaRectificacionEnElSuministro ⟨2026, 3, 5⟩ ⟨2026, 4, 15⟩ = true := by decide

/-- [RIVA 69 bis.3] El mismo 16 de abril queda fuera: el texto dice «antes del día 16». -/
example : enPlazoLaRectificacionEnElSuministro ⟨2026, 3, 5⟩ ⟨2026, 4, 16⟩ = false := by decide

/-- [RIVA 69.2] Las operaciones sin factura se anotan en los siete días siguientes: del 10 de marzo al 17
está dentro. -/
example : enPlazoLaAnotacionSinFactura ⟨2026, 3, 10⟩ ⟨2026, 3, 17⟩ = true := by decide

/-- [RIVA 69.2] Del 10 de marzo al 18 son ocho días: fuera del plazo de siete. -/
example : enPlazoLaAnotacionSinFactura ⟨2026, 3, 10⟩ ⟨2026, 3, 18⟩ = false := by decide

/-- [RIVA 69.2] El plazo de la anotación sin factura es mayor que el del suministro de facturas. -/
theorem laAnotacionSinFacturaTieneMasDiasQueElSuministro :
    diasDelSuministroDeFacturas < diasDeLaAnotacionSinFactura := by decide

/-- [RIVA 69 bis.1.a)] El plazo se amplía de cuatro a ocho días, no más, cuando la factura la expide el
destinatario. -/
theorem elPlazoDelDestinatarioEsElDoble :
    diasDelSuministroDeFacturasPorElDestinatario = 2 * diasDelSuministroDeFacturas := by decide

/-- [RIVA 68.4] Al obligado al suministro electrónico solo se le exige expresar los valores en euros: sin
orden de fechas ni paginación cumple. -/
example : (⟨false, true, false⟩ : RequisitosFormales).cumple true = true := by decide

/-- [RIVA 68.1] Al sujeto no obligado al suministro le hacen falta además el orden de fechas y la
numeración correlativa. -/
example : (⟨false, true, false⟩ : RequisitosFormales).cumple false = false := by decide

/-- [RIVA 68.1] Con todos los requisitos formales cumple cualquier sujeto. -/
example : (⟨true, true, true⟩ : RequisitosFormales).cumple false = true := by decide

/-- [RIVA 68.1] Sin expresar los valores en euros no cumple nadie, esté o no obligado al suministro. -/
example : (⟨true, false, true⟩ : RequisitosFormales).cumple true = false := by decide

/-- [RIVA 68.4] La obligación del suministro electrónico no exime del euro: el requisito que se conserva
es el del art. 68.1. -/
theorem elObligadoAlSuministroSigueExpresandoEnEuros (r : RequisitosFormales)
    (h : r.valoresEnEuros = false) : r.cumple true = false := by
  simp [RequisitosFormales.cumple, h]

/-- [RIVA 68.4] Al obligado al suministro no se le exigen el orden de fechas ni la paginación: dos
registros que solo se diferencian en esos requisitos cumplen igual. -/
theorem elObligadoAlSuministroNoNecesitaPaginacion (e : Bool) :
    (⟨e, true, false⟩ : RequisitosFormales).cumple true =
      (⟨e, true, true⟩ : RequisitosFormales).cumple true := by
  simp [RequisitosFormales.cumple]

/-- [RIVA 69 bis.1] El mismo día 16 del mes siguiente queda fuera aunque los cuatro días no se hayan
agotado: el límite absoluto se acumula al relativo. La lista de días aísla el cómputo de los cuatro
días, que aquí no es el que decide. -/
example :
    (⟨⟨2026, 3, 31⟩, ⟨2026, 4, 16⟩, false, [.habil, .habil, .habil, .habil]⟩ :
      PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1] El 15 de abril, en cambio, está antes del día 16 y dentro de los cuatro días. -/
example :
    (⟨⟨2026, 3, 31⟩, ⟨2026, 4, 15⟩, false, [.habil, .habil, .habil, .habil]⟩ :
      PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1] Agotar los cuatro días después del día 16 no sirve: el límite absoluto manda. -/
theorem elDiaDieciseisSeImponeAlosCuatroDias (p : PlazoDeSuministro)
    (h : Fecha.AntesDe p.suministro (diaDieciseisDelMesSiguiente p.expedicion) = false) :
    p.enPlazo = false := by
  simp [PlazoDeSuministro.enPlazo, h]

/-- [RIVA 69 bis.1, último párrafo] Descontar el sábado no cambia el resultado del suministro: la lista de
días es indiferente a él. -/
theorem elSabadoNoDecideElPlazo (e s : Fecha) (dias : List ClaseDeDia) :
    (⟨e, s, false, .sabado :: dias⟩ : PlazoDeSuministro).enPlazo =
      (⟨e, s, false, dias⟩ : PlazoDeSuministro).enPlazo := by
  simp [PlazoDeSuministro.enPlazo, PlazoDeSuministro.diasComputados, PlazoDeSuministro.dias,
    diasQueComputan, ClaseDeDia.computa]

/-- [RIVA 68 bis] La renuncia a la llevanza electrónica de los libros se presenta en noviembre. -/
example : laRenunciaALosLibrosSePresentaEnNoviembre ⟨2026, 11, 2⟩ = true ∧
    laRenunciaALosLibrosSePresentaEnNoviembre ⟨2026, 12, 1⟩ = false := by decide

/-- [RIVA 68 bis] Quien opta por la llevanza electrónica debe suministrar al menos un año natural. -/
example : aniosMinimosDeSuministroTrasLaOpcion = 1 := by decide

/-- [RIVA 70.1] La rectificación registral procede cuando consta el error y no antes. -/
example : procedeLaRectificacionRegistral true = true ∧
    procedeLaRectificacionRegistral false = false := by decide

/-- [RIVA 71.4] La declaración-liquidación trimestral se presenta hasta el día 20 del mes siguiente. -/
example : enPlazoLaTrimestral ⟨2026, 4, 20⟩ = true ∧ enPlazoLaTrimestral ⟨2026, 4, 21⟩ = false := by
  decide

/-- [RIVA 71.4] La del último período se presenta en los treinta primeros días de enero: el 30 vale y el
31 no. -/
example : enPlazoLaDelUltimoPeriodo ⟨2026, 1, 30⟩ = true ∧
    enPlazoLaDelUltimoPeriodo ⟨2026, 1, 31⟩ = false := by decide

/-- [RIVA 71.4] La mensual de los obligados al suministro vence el último día del mes siguiente: en año
bisiesto, el 29 de febrero. -/
example : enPlazoLaDeEneroDeLosObligadosAlSuministro ⟨2024, 2, 29⟩ = true ∧
    enPlazoLaDeEneroDeLosObligadosAlSuministro ⟨2025, 3, 1⟩ = false := by decide

/-- [RIVA 71.4] El plazo de la declaración del último período es mayor que el trimestral y coincide con el
mensual. -/
theorem elUltimoPeriodoTieneElPlazoMasLargo :
    diasDePresentacionTrimestral < diasDePresentacionDelUltimoPeriodo ∧
      diasDePresentacionMensual = diasDePresentacionDelUltimoPeriodo := by decide

/-- [RIVA 62.6] [RIVA 71.3] El período mensual y la obligación de suministro coinciden: el modelo no
separa el régimen de los libros del período de liquidación. -/
theorem elSuministroSigueAlPeriodoMensual (s : SujetoConPeriodoDeLiquidacion) :
    s.obligadoAlSuministro = s.periodoMensual := by
  rfl

/-! ## 7. Fronteras

Los umbrales de los seis bloques reunidos, para que una corrección futura no desplace una frontera sin
que salte una prueba. -/

/-- Fronteras: el 16 de junio dentro del plazo del viajero y fuera del de fecha a fecha, la transferencia
sin número de adquirente exenta, la copia al concurso que no condiciona la minoración, el 20 por 100
exacto que impide el régimen común, el silencio del registro desestimatorio y el día 16 del suministro. -/
theorem fronteras :
    dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ 3 = true ∧
      dentroDelPlazo .deFechaAFecha ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ 3 = false ∧
        (⟨true, .elementosDelArticulo45Bis, false, .transferenciaDeBienesDelArt9Tres, true,
            true⟩ : EntregaIntracomunitaria).Exenta ∧
          ({ concursoCumplidor with copiaALaAdministracionConcursal := false } :
              ModificacionDeLaBase).procedeLaMinoracion {} = true ∧
            excedeEnVeintePorCiento {} ⟨.noviembreDelAnioAnterior, 2025, ⟨2024, 1, 1⟩,
                ⟨2024, 11, 1⟩, euros 1200, euros 1000, false, false⟩ = true ∧
              seEntiendeDesestimadaLaSolicitudDeInscripcion false true = true ∧
                enPlazoLaRectificacionEnElSuministro ⟨2026, 3, 5⟩ ⟨2026, 4, 16⟩ = false := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Fronteras de los plazos de exportación: el último día del mes de vencimiento entra y el primero del
siguiente no, en los plazos del artículo 9. -/
theorem fronterasDeLosPlazosDeExportacion :
    dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 6, 30⟩ 3 = true ∧
      dentroDelPlazo .hastaElFinDelMes ⟨2026, 3, 15⟩ ⟨2026, 7, 1⟩ 3 = false ∧
        dentroDelPlazo .deFechaAFecha ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ 3 = true ∧
          dentroDelPlazo .deFechaAFecha ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ 3 = false ∧
            dentroDelPlazoDias ⟨2026, 6, 12⟩ ⟨2026, 6, 27⟩ 15 = true ∧
              dentroDelPlazoDias ⟨2026, 6, 12⟩ ⟨2026, 6, 28⟩ 15 = false := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end LeyEspanola.Pruebas.AdversarialesRIVA
