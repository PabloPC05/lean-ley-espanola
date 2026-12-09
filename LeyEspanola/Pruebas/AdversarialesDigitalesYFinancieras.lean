import LeyEspanola.OtrosTributos.DigitalesYFinancieras

set_option autoImplicit false

/-!
# Pruebas adversariales del Impuesto sobre Determinados Servicios Digitales y del Impuesto sobre las
Transacciones Financieras (Leyes 4/2020 y 5/2020)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/OtrosTributos/DigitalesYFinancieras.lean`. Cada caso se escribe contra el texto oficial del
BOE (`BOE-A-2020-12355` para el IDSD y `BOE-A-2020-12356` para el ITF), no contra los `example` del
módulo probado: se busca la frontera exacta —el importe que queda justo dentro y el que queda justo
fuera— y la propiedad que debe valer para todo dato (la cuota que nunca consume la base, la base
intradía que nunca supera la contraprestación computable del día, la multa anual siempre dentro de su
mínimo y su máximo).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`3 % = 300`, `0,2 % = 20`), como en `LeyEspanola.OtrosTributos.Tipos`.

Criterio de las fronteras: el art. 8.1 dice «superen los dos umbrales» y el art. 2.1.b) del ITF dice
«superior a 1.000 millones de euros», de modo que en los dos casos el límite queda fuera y basta un
céntimo más para entrar; el art. 2.3 del ITF usa en cambio «antes del 31 de diciembre», que sí excluye el
día 31. Cada caso lleva en el comentario la letra o el apartado que aplica.

Cobertura: 212 comprobaciones `example ... := by decide` y 47 teoremas de regresión en dieciséis
bloques:

1. `Umbrales`: los dos umbrales acumulativos del art. 8.1 y su carácter estricto.
2. `GrupoYMoneda`: los importes del grupo del art. 8.3 y el tipo de cambio del art. 8.2.
3. `ElevacionAlAnio`: la elevación del art. 8.1, párrafo 2, y la disposición transitoria única.
4. `TipoYCuotaIDSD`: el 3 por ciento del art. 11 y la cuota íntegra del art. 12.
5. `Finalidades`: la «única o principal finalidad» del art. 6.c) con sus dos lecturas.
6. `Sanciones`: el 0,5 por ciento con mínimo y máximo «por cada año natural» del art. 15.2.
7. `HechoImponibleYLocalizacion`: las no sujeciones del art. 6 y las reglas del art. 7.
8. `GestionIDSD`: la base imponible del art. 10, el devengo del art. 9, las obligaciones del art. 13, el
   trimestre del art. 14 y las disposiciones del IDSD.
9. `CapitalizacionITF`: el umbral de 1.000 millones del art. 2.1.b), las condiciones del art. 2.1 y el
   requisito del primer año de la disposición transitoria.
10. `CertificadosYPublicacion`: los certificados de depósito del art. 2.2.a y la relación del art. 2.3.
11. `ExencionesITF`: las trece exenciones del art. 3.1 y las comunicaciones del art. 3.2.
12. `BaseITF`: la contraprestación sin gastos del art. 5.1 y las reglas del art. 5.2.
13. `Intradia`: la base del art. 5.3, con la exclusión de las operaciones exentas del art. 3.1.
14. `TipoYCuotaITF`: el 0,2 por ciento del art. 7.
15. `SujetoPasivoYResponsabilidad`: la determinación del art. 6.2 y la responsabilidad del art. 6.3.
16. `DevengoYGestionITF`: el devengo del art. 4, el mes del art. 8 y las disposiciones del ITF.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí porque no se edita el
módulo bajo prueba:

* `elevarAlAnio` divide entre los días de actividad, de modo que con cero días de actividad el importe
  elevado es cero (`Nat` divide por cero). El art. 8.1, párrafo 2, presupone una actividad iniciada y no
  contempla ese caso: es un artefacto del modelo y no una regla del precepto.
* `Reparto` no exige que los recuentos en el territorio no superen los totales: con cinco apariciones en
  el territorio sobre cuatro totales la base de la publicidad supera los ingresos totales, que es lo que
  el módulo demuestra solo bajo la hipótesis `enTerritorio ≤ total`.
* `Prestacion` no exige que los pesos de las finalidades del art. 6.c) sumen 10.000 puntos básicos: con
  pesos que suman 11.000 la lectura amplia y la estricta dan resultados distintos sin que el total
  represente un porcentaje.
* `TipoDeCambio.EsElUltimoDelAnio` es verdadero para cualquier tipo sobre una lista vacía: sin
  publicaciones en el año natural, el modelo acepta cualquier tipo de cambio.
* `Ingresos.Netos` resta con la resta truncada de `Nat`: si el IVA supera el importe cobrado la base es
  cero y no un saldo negativo, hipótesis que el art. 10.1 no contempla.
* `baseIntradia` recibe dos listas de operaciones sin fecha ni sujeto: el art. 5.3 exige que las
  adquisiciones y las transmisiones las ordene o ejecute el mismo sujeto pasivo, respecto del mismo
  adquirente y con liquidación en la misma fecha, extremos que el modelo deja al llamador.
* `Adquisicion` recibe la capitalización ya calculada: el modelo no comprueba que corresponda al 1 de
  diciembre del año anterior a la adquisición, como exige el art. 2.1.b).
* La escala del art. 15.2 no puede graduar ninguna sanción real: como todo contribuyente supera los
  750.000.000 € de cifra de negocios del art. 8.1.a), el 0,5 por ciento supera siempre el máximo y la
  multa anual es siempre de 400.000 €. El mínimo de 15.000 € y la zona proporcional solo alcanzan a
  quien no es contribuyente.
-/

namespace LeyEspanola.Pruebas.AdversarialesDigitalesYFinancieras

open LeyEspanola.OtrosTributos

/-! # Impuesto sobre Determinados Servicios Digitales (Ley 4/2020) -/

section ImpuestoDigital

open LeyEspanola.OtrosTributos.DigitalesYFinancieras

/-! ## 1. Umbrales de la condición de contribuyente (art. 8.1) -/

/-- [IDSD 8.1.a] El umbral de la cifra de negocios son 750.000.000 €, en céntimos. -/
example : umbralDeCifraDeNegocios = 75000000000 := by decide

/-- [IDSD 8.1.b] El umbral de los ingresos digitales son 3.000.000 €, en céntimos. -/
example : umbralDeIngresosDigitales = 300000000 := by decide

/-- [IDSD 8.1] Un céntimo más en cada umbral basta para ser contribuyente: la frontera por arriba es el
céntimo siguiente al umbral, no el umbral. -/
example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := umbralDeCifraDeNegocios + 1
      ingresosDigitales := umbralDeIngresosDigitales + 1 } := by decide

/-- [IDSD 8.1.a] Exactamente 750.000.000 € de cifra de negocios no bastan aunque los ingresos digitales
superen su umbral. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := umbralDeCifraDeNegocios
      ingresosDigitales := umbralDeIngresosDigitales + 1 }) := by decide

/-- [IDSD 8.1.b] Exactamente 3.000.000 € de ingresos digitales no bastan aunque la cifra de negocios
supere su umbral. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := umbralDeCifraDeNegocios + 1
      ingresosDigitales := umbralDeIngresosDigitales }) := by decide

/-- [IDSD 8.1] Un céntimo por debajo del umbral de la cifra de negocios deja fuera al que por lo demás lo
cumple todo. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := umbralDeCifraDeNegocios - 1
      ingresosDigitales := euros 100000000 }) := by decide

/-- [IDSD 8.1] Los umbrales son acumulativos, no alternativos: una cifra de negocios de 3.000 millones no
compensa unos ingresos digitales de 100.000 €, que no llegan al umbral de la letra b). -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 3000000000, ingresosDigitales := euros 100000 }) := by decide

/-- [IDSD 8.1] Y al revés: 100 millones de ingresos digitales no compensan una cifra de negocios de un
millón de euros. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 1000000, ingresosDigitales := euros 100000000 }) := by decide

/-- [IDSD 8.1] Una gran tecnológica con 2.000 millones de cifra de negocios y 10 millones de ingresos
digitales en España es contribuyente. -/
example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 2000000000, ingresosDigitales := euros 10000000 } := by decide

/-- [IDSD 8.1] Una empresa con 50 millones de cifra de negocios y 5 millones de ingresos digitales no lo
es: los ingresos digitales superan su umbral pero la cifra de negocios queda muy lejos del suyo. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 50000000, ingresosDigitales := euros 5000000 }) := by decide

/-- [IDSD 8.1] Alcanzar el umbral de la cifra de negocios no es superarlo: una entidad con exactamente
750.000.000 € queda fuera por mucha actividad digital que tenga. -/
theorem alcanzar_la_cifra_de_negocios_no_basta (m : Magnitudes)
    (h : m.cifraComputable = umbralDeCifraDeNegocios) : ¬ m.SuperaUmbrales := by
  intro hs
  unfold Magnitudes.SuperaUmbrales at hs
  rw [h] at hs
  exact absurd hs.1 (Nat.lt_irrefl _)

/-- [IDSD 8.1.b] Que la cifra de negocios o los ingresos digitales no superen su umbral basta para no ser
contribuyente, porque los dos umbrales se exigen a la vez. -/
theorem los_dos_umbrales_se_exigen_a_la_vez (m : Magnitudes)
    (h : m.ingresosComputables ≤ umbralDeIngresosDigitales) : ¬ m.SuperaUmbrales := by
  intro hs
  unfold Magnitudes.SuperaUmbrales at hs
  exact absurd hs.2 (Nat.not_lt.mpr h)

/-- [IDSD 8.1] De la condición de contribuyente se sigue que ambas magnitudes superan su umbral: no hay
contribuyente con una sola de las dos. -/
theorem el_contribuyente_supera_los_dos_umbrales (m : Magnitudes) (h : m.SuperaUmbrales) :
    umbralDeCifraDeNegocios < m.cifraComputable ∧
      umbralDeIngresosDigitales < m.ingresosComputables :=
  h

/-! ## 2. Grupo (art. 8.3) y tipo de cambio (art. 8.2) -/

/-- [IDSD 8.3] Una sociedad de un grupo con 900 millones de cifra de negocios propia no es contribuyente
si el grupo solo tiene 100 millones: cuentan las cifras del grupo, no las de la entidad. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 900000000
      ingresosDigitales := euros 4000000
      enGrupo := true
      cifraDeNegociosDelGrupo := euros 100000000
      ingresosDigitalesDelGrupo := euros 1000000 }) := by decide

/-- [IDSD 8.3] Al revés, una entidad sin cifras propias es contribuyente porque su grupo supera los dos
umbrales. -/
example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := 0
      ingresosDigitales := 0
      enGrupo := true
      cifraDeNegociosDelGrupo := euros 751000000
      ingresosDigitalesDelGrupo := euros 3000001 } := by decide

/-- [IDSD 8.3.b] Los ingresos digitales del grupo se computan sin eliminar las prestaciones intragrupo: la
entidad no llega a los 3.000.000 € por sí misma y sí los supera por el grupo. -/
example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 2000000
      ingresosDigitales := euros 500000
      enGrupo := true
      cifraDeNegociosDelGrupo := euros 760000000
      ingresosDigitalesDelGrupo := euros 3000001 } := by decide

/-- [IDSD 8.3] El umbral del grupo también es estricto: exactamente 750.000.000 € de cifra de negocios del
grupo no hacen contribuyentes a sus entidades. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { enGrupo := true
      cifraDeNegociosDelGrupo := euros 750000000
      ingresosDigitalesDelGrupo := euros 10000000 }) := by decide

/-- [IDSD 8.3] Sin estar en un grupo las cifras del grupo no se miran: rellenarlas no convierte en
contribuyente a quien no llega por sí mismo. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 1000000
      ingresosDigitales := euros 1000000
      enGrupo := false
      cifraDeNegociosDelGrupo := euros 900000000
      ingresosDigitalesDelGrupo := euros 5000000 }) := by decide

/-- [IDSD 8.3, párrafo 2] Superados los umbrales del grupo, es contribuyente la entidad que realiza el
hecho imponible aunque no le corresponda ningún ingreso digital. -/
example : EsContribuyenteDelGrupo true true := by decide

/-- [IDSD 8.3, párrafo 2] La entidad del grupo que no realiza el hecho imponible no es contribuyente. -/
example : ¬ EsContribuyenteDelGrupo true false := by decide

/-- [IDSD 8.3, párrafo 2] Y si el grupo no supera los umbrales, ninguna de sus entidades lo es. -/
example : ¬ EsContribuyenteDelGrupo false true := by decide

/-- [IDSD 8.2] El tipo de cambio aplicable es el de la última publicación del año: uno de 300 puntos no
queda desplazado por otro de 100. -/
example : (⟨1, 300⟩ : TipoDeCambio).EsElUltimoDelAnio [⟨1, 100⟩, ⟨1, 300⟩] := by decide

/-- [IDSD 8.2] Una publicación posterior en el año deja de ser aplicable el tipo anterior. -/
example : ¬ (⟨1, 299⟩ : TipoDeCambio).EsElUltimoDelAnio [⟨1, 299⟩, ⟨1, 300⟩] := by decide

/-- [IDSD 8.2] Artefacto del modelo: sobre una lista vacía de publicaciones cualquier tipo de cambio es «el
último» del año, porque la comprobación se hace sobre los tipos publicados y no hay ninguno. -/
example : (⟨3, 100⟩ : TipoDeCambio).EsElUltimoDelAnio [] := by decide

/-- [IDSD 8.2] Un tipo de cambio de dos unidades por euro convierte 1.000 € en 500 €. -/
example : TipoDeCambio.aEuros { unidadesPorEuro := 2 } (euros 1000) = euros 500 := by decide

/-- [IDSD 8.2] Con una unidad por euro la conversión no altera el importe. -/
example : TipoDeCambio.aEuros { unidadesPorEuro := 1 } (euros 1234) = euros 1234 := by decide

/-- [IDSD 8.3] En un grupo la cifra de negocios computable es la del grupo y no la de la entidad. -/
theorem en_grupo_cuentan_las_cifras_del_grupo (m : Magnitudes) (h : m.enGrupo = true) :
    m.cifraComputable = m.cifraDeNegociosDelGrupo ∧
      m.ingresosComputables = m.ingresosDigitalesDelGrupo := by
  constructor
  · simp only [Magnitudes.cifraComputable, h]
  · simp only [Magnitudes.ingresosComputables, h]

/-- [IDSD 8.3] Las cifras propias de la entidad no pueden rescatar a quien no alcanza los umbrales del
grupo: si el grupo no los supera, la entidad no es contribuyente por muchos ingresos que tenga. -/
theorem las_cifras_propias_no_rescatan_al_grupo (m : Magnitudes) (h : m.enGrupo = true)
    (hg : m.cifraDeNegociosDelGrupo ≤ umbralDeCifraDeNegocios) : ¬ m.SuperaUmbrales := by
  have hc : m.cifraComputable = m.cifraDeNegociosDelGrupo := by
    simp only [Magnitudes.cifraComputable, h]
  intro hs
  unfold Magnitudes.SuperaUmbrales at hs
  rw [hc] at hs
  exact absurd hs.1 (Nat.not_lt.mpr hg)

/-! ## 3. Elevación al año (art. 8.1, párrafo 2, y disposición transitoria única) -/

/-- [IDSD 8.1, párrafo 2] Un año completo de actividad no se eleva: el importe queda igual. -/
example : elevarAlAnio (euros 3000000) 365 365 = euros 3000000 := by decide

/-- [IDSD 8.1, párrafo 2] 500.000 € en 73 días —la quinta parte del año— se elevan a 2.500.000 €. -/
example : elevarAlAnio (euros 500000) 73 365 = euros 2500000 := by decide

/-- [IDSD 8.1, párrafo 2] 2.000.000 € en 200 días se elevan a 3.650.000 €, que superan el umbral del
art. 8.1.b) aunque los ingresos reales no lo alcancen. -/
example : elevarAlAnio (euros 2000000) 200 365 = euros 3650000 := by decide

/-- [IDSD 8.1.b] 600.000 € en 73 días se elevan exactamente a 3.000.000 €: el umbral se alcanza pero no se
supera, de modo que la entidad no es contribuyente. -/
example : elevarAlAnio (euros 600000) 73 365 = umbralDeIngresosDigitales := by decide

/-- [IDSD 8.1.b] La misma elevación deja la entidad fuera del impuesto. -/
example : ¬ (umbralDeIngresosDigitales < elevarAlAnio (euros 600000) 73 365) := by decide

/-- [IDSD 8.1.b] Cien euros más de ingresos reales en el mismo periodo elevan a 3.000.500 € y convierten a
la entidad en contribuyente: la frontera pasa por 100 € de ingresos. -/
example : umbralDeIngresosDigitales < elevarAlAnio (euros 600100) 73 365 := by decide

/-- [IDSD 8.1, párrafo 2] Con 365 días del año, 1.800.000 € en 219 días se elevan exactamente a
3.000.000 €. -/
example : elevarAlAnio (euros 1800000) 219 365 = euros 3000000 := by decide

/-- [IDSD 8.1, párrafo 2] El año bisiesto sube el importe elevado: los mismos 1.800.000 € en 219 días, sobre
366 días, se elevan a 3.008.219,17 €. -/
example : elevarAlAnio (euros 1800000) 219 366 = 300821917 := by decide

/-- [IDSD 8.1, párrafo 2] Sin ingresos, la elevación al año sigue siendo cero. -/
example : elevarAlAnio 0 100 365 = 0 := by decide

/-- [IDSD 8.1, párrafo 2] Artefacto del modelo: con cero días de actividad la elevación al año da cero,
porque la división de `Nat` por cero es cero. El precepto presupone una actividad iniciada y no contempla
ese caso. -/
example : elevarAlAnio (euros 1000000) 0 365 = 0 := by decide

/-- [IDSD DT] La elevación del primer periodo se aplica igual: 600.000 € en 73 días se elevan a los
3.000.000 € del umbral. -/
example : ingresosDelPrimerPeriodo (euros 600000) 73 365 = euros 3000000 := by decide

/-- [IDSD DT] Un periodo completo de 365 días no eleva nada. -/
example : ingresosDelPrimerPeriodo (euros 2000000) 365 365 = euros 2000000 := by decide

/-- [IDSD 8.1, párrafo 2] Una quinta parte del año de actividad eleva el importe exactamente al quíntuplo,
porque 365 es cinco veces 73. -/
theorem la_elevacion_de_una_quinta_parte_del_anio_es_el_quintuplo (importe : Centimos) :
    elevarAlAnio importe 73 365 = 5 * importe := by
  unfold elevarAlAnio
  have h : importe * 365 = 5 * importe * 73 := by
    rw [show (365 : Nat) = 5 * 73 from rfl, Nat.mul_left_comm, Nat.mul_assoc]
  rw [h]
  exact Nat.mul_div_cancel (5 * importe) (by decide)

/-- [IDSD 8.1, párrafo 2] Elevar al año nunca rebaja el importe realizado cuando la actividad duró menos
que el año: la elevación solo puede subirlo o dejarlo igual. -/
theorem la_elevacion_no_rebaja_el_importe (importe : Centimos) {diasDeActividad diasDelAnio : Nat}
    (h1 : 0 < diasDeActividad) (h2 : diasDeActividad ≤ diasDelAnio) :
    importe ≤ elevarAlAnio importe diasDeActividad diasDelAnio := by
  unfold elevarAlAnio
  rw [Nat.le_div_iff_mul_le h1]
  exact Nat.mul_le_mul_left importe h2

/-- [IDSD 8.1, párrafo 2] La elevación al año decide por sí sola la condición de contribuyente: con
600.000 € en 73 días no se supera el umbral y con 600.100 € sí, sin que cambie nada más. -/
theorem la_elevacion_decide_la_condicion_de_contribuyente :
    (¬ (umbralDeIngresosDigitales < elevarAlAnio (euros 600000) 73 365)) ∧
      umbralDeIngresosDigitales < elevarAlAnio (euros 600100) 73 365 := by
  decide

/-! ## 4. Tipo impositivo y cuota íntegra (arts. 11 y 12) -/

/-- [IDSD 11] El tipo es el 3 por ciento, es decir, 300 puntos básicos. -/
example : tipoImpositivo = 300 := by decide

/-- [IDSD 11] El tipo no es el 10 por ciento. -/
example : tipoImpositivo ≠ 100 := by decide

/-- [IDSD 11] El tipo no es el 0,3 por ciento: 300 puntos básicos son el 3 por ciento, no el 0,3. -/
example : tipoImpositivo ≠ 30 := by decide

/-- [IDSD 12] La cuota íntegra de una base de 1.000.000 € son 30.000 €. -/
example : cuotaIntegra (euros 1000000) = euros 30000 := by decide

/-- [IDSD 12] La cuota íntegra del umbral de ingresos digitales, 3.000.000 €, son 90.000 €. -/
example : cuotaIntegra (euros 3000000) = euros 90000 := by decide

/-- [IDSD 12] La cuota íntegra del umbral de la cifra de negocios, 750.000.000 €, son 22.500.000 €. -/
example : cuotaIntegra (euros 750000000) = euros 22500000 := by decide

/-- [IDSD 12] La aplicación del 3 por ciento trunca al céntimo: un céntimo de base no devenga cuota. -/
example : cuotaIntegra 1 = 0 := by decide

/-- [IDSD 12] La frontera del truncamiento está en 34 céntimos de base: 33 no dan cuota y 34 dan un
céntimo. -/
example : cuotaIntegra 33 = 0 := by decide

/-- [IDSD 12] Con 34 céntimos de base el 3 por ciento da 1,02 céntimos y la cuota es un céntimo. -/
example : cuotaIntegra 34 = 1 := by decide

/-- [IDSD 11] El tipo es el 3 por ciento y no el 10 ni el 0,3, todo en una sola comprobación. -/
theorem el_tipo_es_el_tres_por_ciento_y_no_otro :
    tipoImpositivo = 300 ∧ tipoImpositivo ≠ 100 ∧ tipoImpositivo ≠ 30 := by decide

/-- [IDSD 12] La cuota íntegra de un importe entero de euros son tres céntimos por cada euro de base, es
decir, el 3 por ciento exacto y sin resto: 1.000.000 € de base dan 3.000.000 de céntimos, esto es, 30.000 €. -/
theorem la_cuota_de_un_importe_entero_es_el_tres_por_ciento (n : Nat) :
    cuotaIntegra (euros n) = 3 * n := by
  unfold cuotaIntegra tipoImpositivo aplicarPuntosBasicos euros
  have h : n * 100 * 300 = 3 * (n * 10000) := by
    rw [Nat.mul_assoc, show (100 : Nat) * 300 = 3 * 10000 from rfl, Nat.mul_left_comm]
  rw [h, ← Nat.mul_assoc]
  exact Nat.mul_div_cancel (3 * n) (by decide)

/-- [IDSD 12] El 3 por ciento nunca agota la base: con base positiva la cuota es estrictamente menor que
la base, porque 300 puntos básicos son menos que el total. -/
theorem la_cuota_no_alcanza_la_base {base : Centimos} (h : 0 < base) : cuotaIntegra base < base := by
  unfold cuotaIntegra tipoImpositivo aplicarPuntosBasicos
  rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 10000)]
  exact (Nat.mul_lt_mul_left h).mpr (by decide)

end ImpuestoDigital

section ImpuestoDigitalII

open LeyEspanola.OtrosTributos.DigitalesYFinancieras

/-! ## 5. La «única o principal finalidad» del art. 6.c) -/

/-- Interfaz multifacética con el 30 por ciento de contenidos, el 30 por ciento de comunicación, el 30 por
ciento de pagos y el 10 por ciento de publicidad: las tres finalidades de la letra c) pesan lo mismo. -/
def interfazRepartidaEntreLasTres : Prestacion :=
  { servicio := .intermediacion
    pesoContenidos := 3000
    pesoComunicacion := 3000
    pesoPago := 3000
    pesoOtrasFinalidades := 1000 }

/-- Interfaz multifacética con el 30 por ciento de contenidos y el 70 por ciento de publicidad. -/
def interfazConContenidosMinoritarios : Prestacion :=
  { servicio := .intermediacion, pesoContenidos := 3000, pesoOtrasFinalidades := 7000 }

/-- Interfaz con el 40 por ciento de contenidos, el 40 por ciento de pagos y el 30 por ciento de
publicidad: los pesos suman 11.000 puntos básicos porque el modelo no los normaliza. -/
def interfazConPesosSinNormalizar : Prestacion :=
  { servicio := .intermediacion
    pesoContenidos := 4000
    pesoPago := 4000
    pesoOtrasFinalidades := 3000 }

/-- [IDSD 6.c] Con las tres finalidades de la letra c) empatadas al 30 por ciento y solo un 10 por ciento de
publicidad, la intermediación no está sujeta con la lectura amplia: la finalidad más relevante pesa más
que el resto. -/
example : ¬ interfazRepartidaEntreLasTres.Sujeta := by decide

/-- [IDSD 6.c] La misma interfaz está sujeta con la lectura estricta: ninguna de las tres finalidades
supera la mitad del servicio. -/
example : interfazRepartidaEntreLasTres.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Con la misma finalidad de contenidos —el 30 por ciento— pero un 70 por ciento de publicidad
la intermediación sí está sujeta: lo que decide no es el peso de los contenidos, sino el del resto. -/
example : interfazConContenidosMinoritarios.Sujeta := by decide

/-- [IDSD 6.c] Y sigue sujeta con la lectura estricta. -/
example : interfazConContenidosMinoritarios.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Los pesos que no suman 10.000 puntos básicos dan resultados distintos según la lectura: la
finalidad más relevante —contenidos y pagos empatan al 40 por ciento— no llega a la mitad, de modo que la
lectura amplia no sujeta y la estricta sí. -/
example : ¬ interfazConPesosSinNormalizar.Sujeta := by decide

/-- [IDSD 6.c] La misma interfaz con pesos sin normalizar está sujeta con la lectura estricta. -/
example : interfazConPesosSinNormalizar.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Una intermediación cuya única finalidad del art. 6.c) es el pago, al 100 por ciento, no está
sujeta. -/
example : ¬ ({ servicio := .intermediacion, pesoPago := 10000 } : Prestacion).Sujeta := by decide

/-- Interfaz con el 60 por ciento de comunicación y el 40 por ciento de publicidad. -/
def interfazConComunicacionMayoritaria : Prestacion :=
  { servicio := .intermediacion, pesoComunicacion := 6000, pesoOtrasFinalidades := 4000 }

/-- [IDSD 6.c] Una intermediación con el 60 por ciento de comunicación y el 40 por ciento de publicidad no
está sujeta: la finalidad de comunicación supera la mitad con las dos lecturas. -/
example : ¬ interfazConComunicacionMayoritaria.Sujeta := by decide

/-- [IDSD 6.c] Con la lectura estricta tampoco se grava: el 60 por ciento de comunicación supera la mitad
del servicio. -/
example : ¬ interfazConComunicacionMayoritaria.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Con el 49,99 por ciento de contenidos y el 50,01 por ciento de publicidad la intermediación
está sujeta con las dos lecturas. -/
example : (intermediacionConContenidos 4999).Sujeta := by decide

/-- [IDSD 6.c] El 49,99 por ciento de contenidos tampoco basta con la lectura estricta. -/
example : (intermediacionConContenidos 4999).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Con el 50,01 por ciento de contenidos la no sujeción se da con las dos lecturas. -/
example : ¬ (intermediacionConContenidos 5001).Sujeta := by decide

/-- [IDSD 6.c] El 50,01 por ciento de contenidos tampoco se grava con la lectura estricta. -/
example : ¬ (intermediacionConContenidos 5001).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Una publicidad en línea está sujeta aunque el 90 por ciento de su contenido sea de
contenidos digitales: la letra c) solo alcanza a la intermediación. -/
example : (publicidadConContenidos 9000).Sujeta := by decide

/-- [IDSD 6.c] La misma publicidad sigue sujeta con la lectura estricta. -/
example : (publicidadConContenidos 9000).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Una transmisión de datos con el 100 por ciento de finalidad de contenidos está sujeta: la
letra c) no la cubre. -/
example : ({ servicio := .transmisionDatos, pesoContenidos := 10000 } : Prestacion).Sujeta := by decide

/-- [IDSD 6.c] Una intermediación sin ninguna finalidad de contenidos, comunicación o pago —todos los pesos
a cero— está sujeta con las dos lecturas, porque la letra c) exige que el peso de esa finalidad sea
positivo. -/
example : (intermediacionGravada).Sujeta ∧
    (intermediacionGravada).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] El peso del resto decide la no sujeción cuando la finalidad de la letra c) es la mayor: con
3.000 puntos de contenido y 7.000 de publicidad se grava, y con 3.000 y 1.000 no. -/
theorem el_peso_del_resto_decide_la_no_sujecion :
    interfazConContenidosMinoritarios.Sujeta ∧ ¬ interfazRepartidaEntreLasTres.Sujeta := by decide

/-- [IDSD 6.c] Sin ninguna finalidad de las tres de la letra c) no hay no sujeción posible, porque
`FinalidadCubierta` exige que el peso sea positivo. -/
theorem sin_finalidad_propia_no_hay_no_sujecion_del_art_6_c (p : Prestacion)
    (h0 : p.pesoDeEsaFinalidad = 0) (c : Criterios) :
    ¬ (p.servicio = .intermediacion ∧ p.FinalidadCubierta c) := by
  rintro ⟨-, hf⟩
  unfold Prestacion.FinalidadCubierta at hf
  rw [h0] at hf
  exact absurd hf.1 (by decide)

/-! ## 6. Infracciones y sanciones (art. 15) -/

/-- [IDSD 15.2] Con una cifra de negocios de 1.000.000 € el 0,5 por ciento son 5.000 €, por debajo del
mínimo: la multa del año es el mínimo de 15.000 €. -/
example : multaPorAnio (euros 1000000) = euros 15000 := by decide

/-- [IDSD 15.2] Un euro por debajo del punto en que el 0,5 por ciento iguala el mínimo —los 3.000.000 € de
la comprobación anterior— sigue dando el mínimo de 15.000 €. -/
example : multaPorAnio (euros 2999999) = euros 15000 := by decide

/-- [IDSD 15.2] Exactamente 3.000.000 € de cifra de negocios dan un 0,5 por ciento de 15.000 €, que es el
mínimo: la frontera del mínimo está en esa cifra. -/
example : multaPorAnio (euros 3000000) = euros 15000 := by decide

/-- [IDSD 15.2] Pasada la frontera, la multa empieza a crecer por encima del mínimo: 3.000.100 € dan
15.000,50 €. -/
example : multaPorAnio (euros 3000100) = 1500050 := by decide

/-- [IDSD 15.2] En la zona proporcional, 40.000.000 € de cifra de negocios dan 200.000 €. -/
example : multaPorAnio (euros 40000000) = euros 200000 := by decide

/-- [IDSD 15.2] Un euro antes de que el 0,5 por ciento toque el máximo la multa todavía no llega a 400.000 €:
79.999.999 € dan 399.999,99 €. -/
example : multaPorAnio (euros 79999999) = 39999999 := by decide

/-- [IDSD 15.2] Con 80.000.000 € el 0,5 por ciento llega justo a los 400.000 € del máximo. -/
example : multaPorAnio (euros 80000000) = euros 400000 := by decide

/-- [IDSD 15.2] Por encima de esa cifra la multa del año ya no crece: 80.000.001 € siguen dando 400.000 €. -/
example : multaPorAnio (euros 80000001) = euros 400000 := by decide

/-- [IDSD 15.2] Sin años de incumplimiento no hay sanción. -/
example : sancion [] = 0 := by decide

/-- [IDSD 15.2] Un año con una cifra de negocios de 1.000 € da la multa mínima de 15.000 €. -/
example : sancion [euros 1000] = euros 15000 := by decide

/-- [IDSD 15.2] El mínimo es de cada año: tres años con una cifra de negocios de 1.000 € suman 45.000 €, no
15.000 €. -/
example : sancion [euros 1000, euros 1000, euros 1000] = euros 45000 := by decide

/-- [IDSD 15.2] Un año en la zona proporcional y otro en el máximo suman 600.000 €: el tope de 400.000 €
no limita el total, porque es el tope de cada año. -/
example : sancion [euros 40000000, euros 80000000] = euros 600000 := by decide

/-- [IDSD 15.2] Tres años con cifra de negocios de 1.000 millones de euros suman 1.200.000 €, el triple del
máximo anual. -/
example : sancion (List.replicate 3 (euros 1000000000)) = euros 1200000 := by decide

/-- [IDSD 15.3] La reducción del artículo 188.3 de la Ley General Tributaria se aplica sobre la sanción ya
calculada: el 25 por ciento de 800.000 € deja 600.000 €. -/
example : sancionConReduccion [euros 1000000000, euros 1000000000] 2500 = euros 600000 := by decide

/-- [IDSD 15.3] Una reducción del 100 por ciento deja la sanción en cero. -/
example : sancionConReduccion [euros 1000000000, euros 1000000000] 10000 = 0 := by decide

/-- [IDSD 15.2] La multa de cada año nunca supera el máximo de 400.000 €, sea cual sea la cifra de
negocios. -/
theorem la_multa_anual_no_supera_el_maximo (cifraDeNegocios : Centimos) :
    multaPorAnio cifraDeNegocios ≤ euros 400000 :=
  Nat.max_le.mpr ⟨by decide, Nat.min_le_right _ _⟩

/-- [IDSD 15.2] La multa de cada año nunca baja del mínimo de 15.000 €, ni siquiera con cifra de negocios
cero. -/
theorem la_multa_anual_no_baja_del_minimo (cifraDeNegocios : Centimos) :
    euros 15000 ≤ multaPorAnio cifraDeNegocios :=
  Nat.le_max_left _ _

/-- [IDSD 15.2] Un solo año de incumplimiento ya devenga sanción positiva: no hay infracción sin multa. -/
theorem un_anio_de_incumplimiento_ya_se_sanciona (cifraDeNegocios : Centimos) (otras : List Centimos) :
    0 < sancion (cifraDeNegocios :: otras) := by
  have h1 : 0 < multaPorAnio cifraDeNegocios :=
    Nat.lt_of_lt_of_le (by decide : 0 < euros 15000) (la_multa_anual_no_baja_del_minimo _)
  unfold sancion
  rw [List.map_cons, List.sum_cons]
  exact Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)

/-- [IDSD 15.3] Sin reducción la sanción no cambia: el 0 por ciento deja el importe intacto. -/
theorem sin_reduccion_la_sancion_no_cambia (cifras : List Centimos) :
    sancionConReduccion cifras 0 = sancion cifras := by
  unfold sancionConReduccion
  simp [aplicarPuntosBasicos]

/-- [IDSD 15.2] El máximo es de cada año y no del total: con dos o más años de incumplimiento la sanción
alcanza o supera los 400.000 €, que es lo que el precepto pone como tope de una multa anual. -/
theorem el_maximo_es_de_cada_anio (anios : Nat) (h : 0 < anios) :
    euros 400000 ≤ sancion (List.replicate anios (euros 1000000000)) := by
  rw [sancion_con_cifra_constante]
  unfold sancionConCifraConstante
  rw [multa_es_el_maximo (euros 1000000000) (by decide)]
  exact Nat.le_mul_of_pos_left (euros 400000) h

/-- [IDSD 15.2] [IDSD 8.1.a] La escala del precepto no gradúa a ningún contribuyente: como todo
contribuyente supera los 750.000.000 € de cifra de negocios, el 0,5 por ciento supera siempre el máximo y
la multa anual es siempre de 400.000 €. -/
theorem la_multa_anual_de_todo_contribuyente_es_el_maximo (m : Magnitudes) (h : m.SuperaUmbrales) :
    multaPorAnio m.cifraComputable = euros 400000 :=
  multa_es_el_maximo m.cifraComputable (el_medio_por_ciento_supera_el_maximo h.1)

/-- [IDSD 15.2] [IDSD 8.3] La cifra de negocios sobre la que se calcula la multa es la del grupo, tal y
como la establece el art. 8, y no la de la entidad: una entidad con 40.000.000 € propios responde sobre la
cifra del grupo. -/
theorem la_multa_usa_la_cifra_del_grupo (m : Magnitudes) (h : m.enGrupo = true) :
    multaPorAnio m.cifraComputable = multaPorAnio m.cifraDeNegociosDelGrupo := by
  have hc : m.cifraComputable = m.cifraDeNegociosDelGrupo := by
    simp only [Magnitudes.cifraComputable, h]
  rw [hc]

/-! ## 7. Hecho imponible, no sujeciones y localización (arts. 5, 6 y 7) -/

/-- [IDSD 5] La publicidad en línea sin causa de no sujeción está sujeta. -/
example : publicidadGravada.Sujeta := by decide

/-- [IDSD 6.b] La entrega subyacente entre usuarios no está sujeta en la intermediación. -/
example : ¬ ({ intermediacionGravada with entregaSubyacente := true }).Sujeta := by decide

/-- [IDSD 6.f] La prestación intragrupo al 100 por ciento no está sujeta en la transmisión de datos. -/
example : ¬ ({ transmisionGravada with intragrupoCien := true }).Sujeta := by decide

/-- [IDSD 6.e] La letra e) solo cubre la transmisión de datos: la intermediación prestada por una entidad
financiera regulada sigue sujeta. -/
example : ({ intermediacionGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta := by
  decide

/-- [IDSD 6.d] Los servicios financieros regulados no están sujetos sea cual sea el servicio digital. -/
example : ¬ ({ intermediacionGravada with financieroRegulado := true }).Sujeta := by decide

/-- [IDSD 6.a] La venta directa en el sitio del proveedor no está sujeta en la transmisión de datos. -/
example : ¬ ({ transmisionGravada with ventaDirectaPropia := true }).Sujeta := by decide

/-- [IDSD 7.2.b] En la intermediación que facilita entregas subyacentes cuenta el momento de la conclusión
de la operación: el dispositivo allí situado localiza la prestación. -/
example : Localizacion.RealizadaEnTerritorio
    { servicio := .intermediacion
      facilitaEntregasSubyacentes := true
      momentoDeLaConclusion := { ipEnTerritorio := true } } := by decide

/-- [IDSD 7.4] La presunción de la dirección IP cede ante prueba admisible de otro lugar, también en la
transmisión de datos. -/
example : ¬ Localizacion.RealizadaEnTerritorio
    { servicio := .transmisionDatos
      momentoDeLaGeneracionDeLosDatos := { ipEnTerritorio := true, pruebaDeOtroLugar := true } } := by
  decide

/-- [IDSD 7.1] Sin ningún dispositivo situado en el territorio no hay sujeción. -/
example : ¬ ({ publicidadEnEspana with localizacion := { servicio := .publicidad } }).Sujeta := by
  decide

/-- [IDSD 5] Sin contribuyente que efectúe la prestación no hay sujeción, aunque el usuario esté en el
territorio. -/
example : ¬ ({ publicidadEnEspana with porContribuyente := false }).Sujeta := by decide

/-- [IDSD 7.5] Solo puede recopilarse el dato que permite localizar el dispositivo. -/
example : SePuedeRecopilar .otro = false := by decide

/-- [IDSD 6.e] La letra e) cubre la transmisión de datos y no la publicidad ni la intermediación. -/
theorem la_letra_e_solo_cubre_la_transmision :
    ¬ ({ transmisionGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta ∧
      ({ publicidadGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta ∧
        ({ intermediacionGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta := by
  decide

/-- [IDSD 7.1] [IDSD 7.2] Sin un dispositivo del usuario en el territorio en el momento que el apartado 2
fija para su servicio, la operación no está sujeta. -/
theorem sin_dispositivo_en_el_territorio_no_hay_sujecion (o : Operacion)
    (h : ¬ o.localizacion.momentoRelevante.EnTerritorio) : ¬ o.Sujeta := by
  intro hs
  unfold Operacion.Sujeta at hs
  exact h hs.2.2.1

/-! ## 8. Base imponible, devengo y gestión (arts. 9, 10, 13, 14 y 16) -/

/-- Datos de base de una publicidad con 2.000.000 € de ingresos que aparece una de cada dos veces en el
territorio. -/
def datosDePublicidadAMitad : DatosBase :=
  { ingresosTotales := euros 2000000
    reparto :=
      { aparicionesEnTerritorio := 1
        aparicionesTotales := 2 } }

/-- Datos de base de una transmisión de datos de 900.000 € en la que dos de cada tres usuarios generadores
están situados en el territorio. -/
def datosDeTransmisionDosDeTres : DatosBase :=
  { ingresosTotales := euros 900000
    reparto :=
      { generadoresEnTerritorio := 2
        generadoresTotales := 3 } }

/-- Datos de base de una intermediación con entregas subyacentes de 800.000 € en la que uno de cada cuatro
usuarios está situado en el territorio. -/
def datosDeIntermediacionConEntregas : DatosBase :=
  { ingresosTotales := euros 800000
    reparto :=
      { usuariosEnTerritorio := 1
        usuariosTotales := 4
        facilitaEntregasSubyacentes := true } }

/-- Datos de base de una intermediación sin entregas subyacentes: tres de cada cuatro usuarios están en el
territorio y 150.000 € derivan de cuentas abiertas allí. -/
def datosDeIntermediacionSinEntregas : DatosBase :=
  { ingresosTotales := euros 800000
    reparto :=
      { usuariosEnTerritorio := 3
        usuariosTotales := 4
        ingresosDeCuentasAbiertasEnTerritorio := euros 150000 } }

/-- Datos de base incoherentes: cinco apariciones en el territorio sobre cuatro totales. -/
def datosDeRepartoIncoherente : DatosBase :=
  { ingresosTotales := euros 1000000
    reparto :=
      { aparicionesEnTerritorio := 5
        aparicionesTotales := 4 } }

/-- Datos de base de una intermediación sin entregas subyacentes, con el número de usuarios como parámetro. -/
def datosDeIntermediacionConUsuarios (usuariosEnTerritorio usuariosTotales : Nat) : DatosBase :=
  { ingresosTotales := euros 1000000
    reparto :=
      { usuariosEnTerritorio := usuariosEnTerritorio
        usuariosTotales := usuariosTotales
        ingresosDeCuentasAbiertasEnTerritorio := euros 250000 } }

/-- [IDSD 10.1] La base son los ingresos sin el Impuesto sobre el Valor Añadido: de 1.210 € cobrados con 210 €
de IVA quedan 1.000 €. -/
example : Ingresos.Netos { importe := euros 1210, iva := euros 210 } = euros 1000 := by decide

/-- [IDSD 10.1] Y sin otros impuestos equivalentes: de 1.000 € con 50 € de otro impuesto quedan 950 €. -/
example : Ingresos.Netos { importe := euros 1000, otrosImpuestosEquivalentes := euros 50 } = euros 950 := by
  decide

/-- [IDSD 10.1] Artefacto del modelo: si el IVA supera el importe cobrado, la resta truncada de `Nat` deja la
base en cero y no en un saldo negativo. -/
example : Ingresos.Netos { importe := euros 100, iva := euros 150 } = 0 := by decide

/-- [IDSD 10.1] Entre entidades de un mismo grupo la base es el valor normal de mercado y no el precio pactado:
500 € pactados con un valor de mercado de 4.000 € dan una base de 4.000 €. -/
example : Ingresos.BaseEntreEntidadesDelGrupo { importe := euros 500 } (euros 4000) true = euros 4000 := by
  decide

/-- [IDSD 10.1] Fuera del grupo la base es el importe pactado. -/
example : Ingresos.BaseEntreEntidadesDelGrupo { importe := euros 500 } (euros 4000) = euros 500 := by decide

/-- [IDSD 10.2.a] En la publicidad se aplica a los ingresos totales la proporción de apariciones en el
territorio: 2.000.000 € con la mitad de las apariciones dan 1.000.000 €. -/
example : datosDePublicidadAMitad.base .publicidad = euros 1000000 := by decide

/-- [IDSD 10.2.c] En la transmisión de datos la proporción es la de los usuarios que generaron los datos: dos de
cada tres sobre 900.000 € dan 600.000 €. -/
example : datosDeTransmisionDosDeTres.base .transmisionDatos = euros 600000 := by decide

/-- [IDSD 10.2.b] En la intermediación con entregas subyacentes la proporción es la de los usuarios situados en
el territorio: uno de cada cuatro sobre 800.000 € deja 200.000 €. -/
example : datosDeIntermediacionConEntregas.base .intermediacion = euros 200000 := by decide

/-- [IDSD 10.2.b, párrafo 2] En los demás servicios de intermediación la base es el importe derivado de los
usuarios cuyas cuentas se abrieron en el territorio, no la proporción de usuarios del servicio. -/
example : datosDeIntermediacionSinEntregas.base .intermediacion = euros 150000 := by decide

/-- [IDSD 10.2.a] Artefacto del modelo: con más apariciones en el territorio que apariciones totales la base de
la publicidad supera los ingresos totales, porque `Reparto` no exige coherencia entre los recuentos. -/
example : datosDeRepartoIncoherente.base .publicidad = euros 1250000 := by decide

/-- [IDSD 10.3] Mientras la base no se conoce se aplica la provisional; conocida, la definitiva. -/
example : (BaseProvisional.aplicable
    { conocida := true, provisional := euros 300, definitiva := euros 400 }) = euros 400 := by decide

/-- [IDSD 10.3] La regularización cabe en el cuarto año siguiente al devengo y no en el quinto. -/
example : RegularizacionEnPlazo 4 ∧ ¬ RegularizacionEnPlazo 5 := by decide

/-- [IDSD 10.5] El método propio del impuesto es la estimación directa. -/
example : MetodoPreferente = .estimacionDirecta := by decide

/-- [IDSD 10.4] Determinada incorrectamente la base, sin rectificarla conforme a la Ley General Tributaria la
determinación no es correcta. -/
example : ¬ Determinacion.Correcta { incorrecta := true } := by decide

/-- [IDSD 10.4] Rectificada conforme a la Ley 58/2003, la determinación sí es correcta. -/
example : Determinacion.Correcta { incorrecta := true, rectificadaConformeALaGeneral := true } := by decide

/-- [IDSD 10.2.b, párrafo 2] En los demás servicios de intermediación la base no se prorratea por usuarios: con
250.000 € derivados de cuentas abiertas en el territorio, el número de usuarios del servicio no altera la base. -/
theorem la_intermediacion_sin_entregas_no_prorratea_por_usuarios (usuariosEnTerritorio usuariosTotales : Nat) :
    (datosDeIntermediacionConUsuarios usuariosEnTerritorio usuariosTotales).base .intermediacion =
      euros 250000 := by
  simp [datosDeIntermediacionConUsuarios, DatosBase.base]

/-! ### Devengo (art. 9) -/

/-- [IDSD 9] El impuesto se devenga por la prestación aunque no se haya cobrado nada. -/
example : (OperacionConPago.HayDevengo { prestada := true }) := by decide

/-- [IDSD 9] Sin prestación ni cobro anticipado no hay devengo. -/
example : ¬ (OperacionConPago.HayDevengo {}) := by decide

/-- [IDSD 9] El cobro anticipado devenga el impuesto antes de la prestación. -/
example : (OperacionConPago.HayDevengo { pagoAnticipado := true, cobrado := true }) := by decide

/-- [IDSD 9] El anticipo pactado pero no cobrado no devenga nada: la base del devengo anticipado es cero. -/
example : (OperacionConPago.devengadoAnticipado
    { pagoAnticipado := true, cobrado := false, percibido := euros 500 }) = 0 := by decide

/-- [IDSD 9] El devengo anticipado solo alcanza a los importes efectivamente percibidos, no al precio
pactado: de 1.000 € pactados con 250 € cobrados se devengan 250 €. -/
example : (OperacionConPago.devengadoAnticipado
    { pagoAnticipado := true, cobrado := true, percibido := euros 250 }) = euros 250 := by decide

/-- [IDSD 13.1] Las obligaciones formales nominadas son ocho. -/
example : obligacionesFormales.length = 8 := by decide

/-- [IDSD 13.1] Cumplir siete de las ocho obligaciones no es cumplirlas. -/
example : CumpleLasObligaciones (obligacionesFormales.take 7) = false := by decide

/-- [IDSD 13.1] Cumplir las ocho obligaciones nominadas es cumplirlas todas. -/
example : CumpleLasObligaciones obligacionesFormales = true := by decide

/-- [IDSD 13.1.e] La obligación de nombrar representante solo alcanza a los no establecidos en la Unión
Europea. -/
example : ExigeRepresentante false = true := by decide

/-- [IDSD 13.1.e] Una entidad establecida en la Unión Europea no ha de nombrar representante. -/
example : ¬ ExigeRepresentante true := by decide

/-- [IDSD 14] El periodo de liquidación es el trimestre natural: cuatro al año. -/
example : periodosDeLiquidacion.length = 4 := by decide

/-- [IDSD DF4] En 2020 el segundo trimestre no se exigía antes del 20 de diciembre. -/
example : PuedeExigirseAntesDel20DeDiciembre .segundo = false := by decide

/-- [IDSD DF4] El primer trimestre de 2020 sí se exigía en su plazo ordinario. -/
example : PuedeExigirseAntesDel20DeDiciembre .primero = true := by decide

/-- [IDSD 16] Sin agotar la vía económico-administrativa no cabe acudir a la jurisdicción
contencioso-administrativa. -/
example : ViaDisponible [] .contenciosoAdministrativa = false := by decide

/-- [IDSD 16] Agotada la vía económico-administrativa, la contencioso-administrativa es la única
competente. -/
example : ViaDisponible [.economicoAdministrativa] .contenciosoAdministrativa = true := by decide

/-- [IDSD DF3] La Ley de Presupuestos puede modificar los umbrales cuantitativos del impuesto. -/
example : ModificablePorLaLPGE .umbralesCuantitativos = true := by decide

/-- [IDSD DF3] La Ley de Presupuestos puede modificar los supuestos de no sujeción. -/
example : ModificablePorLaLPGE .supuestosDeNoSujecion = true := by decide

/-- [IDSD DF3] La Ley de Presupuestos no puede tocar las exenciones, que el IDSD no tiene. -/
example : ModificablePorLaLPGE .exenciones = false := by decide

/-- [IDSD DF5] El plazo para adaptar el régimen foral es de tres meses. -/
example : mesesParaAdaptarElRegimenForal = 3 := by decide

/-- [IDSD DF6] La ley entró en vigor a los tres meses de su publicación. -/
example : mesesHastaLaEntradaEnVigor = 3 := by decide

/-- [IDSD 9] El devengo por la prestación no exige el cobro: basta con que la operación se preste, se
ejecute o se efectúe. -/
theorem el_devengo_no_exige_cobro (o : OperacionConPago) (h : o.prestada = true) : o.HayDevengo :=
  Or.inr h

/-- [IDSD 13.1.e] Quien está establecido en la Unión Europea no tiene la obligación de nombrar
representante. -/
theorem el_establecido_en_la_union_no_nombra_representante (establecidoEnLaUnion : Bool)
    (h : establecidoEnLaUnion = true) : ¬ ExigeRepresentante establecidoEnLaUnion := by
  rw [h]
  decide

end ImpuestoDigitalII

/-! # Impuesto sobre las Transacciones Financieras (Ley 5/2020) -/

section ImpuestoTransacciones

open LeyEspanola.OtrosTributos.DigitalesYFinancieras.ITF
open LeyEspanola.OtrosTributos.DigitalesYFinancieras (Criterios ConceptoDelTributo)

/-! ## 9. Capitalización y condiciones de la sujeción (art. 2.1) -/

/-- [ITF 2.1] El umbral de capitalización bursátil son 1.000 millones de euros, en céntimos. -/
example : umbralDeCapitalizacion = 100000000000 := by decide

/-- Adquisición onerosa de acciones de una sociedad española cotizada en mercado regulado con 2.000
millones de euros de capitalización a 1 de diciembre del año anterior. -/
def adquisicionDeSociedadCotizada : Adquisicion :=
  { onerosa := true
    sociedadEspaniola := true
    admitidaANegociacionEnMercadoRegulado := true
    capitalizacion := euros 2000000000 }

/-- [ITF 2.1] La adquisición de acciones de una sociedad española cotizada que supera los 1.000 millones de
capitalización está sujeta. -/
example : adquisicionDeSociedadCotizada.Sujeta := by decide

/-- [ITF 2.1.b] Exactamente 1.000 millones de capitalización no llegan: el precepto exige que el valor sea
«superior» a esa cifra. -/
example : ¬ ({ adquisicionDeSociedadCotizada with capitalizacion := euros 1000000000 }).Sujeta := by
  decide

/-- [ITF 2.1.b] Un céntimo por encima de los 1.000 millones ya sujeta la adquisición. -/
example : ({ adquisicionDeSociedadCotizada with
    capitalizacion := umbralDeCapitalizacion + 1 }).Sujeta := by decide

/-- [ITF 2.1.b] Un céntimo por debajo deja la adquisición fuera del impuesto. -/
example : ¬ ({ adquisicionDeSociedadCotizada with
    capitalizacion := umbralDeCapitalizacion - 1 }).Sujeta := by decide

/-- [ITF 2.1.a] Sin cotización en un mercado regulado no hay sujeción, por mucha capitalización que tenga la
sociedad. -/
example : ¬ ({ adquisicionDeSociedadCotizada with
    admitidaANegociacionEnMercadoRegulado := false }).Sujeta := by decide

/-- [ITF 2.1] Una adquisición a título gratuito no está sujeta: el hecho imponible exige título oneroso. -/
example : ¬ ({ adquisicionDeSociedadCotizada with onerosa := false }).Sujeta := by decide

/-- [ITF 2.1] Las acciones de una sociedad que no es de nacionalidad española no están sujetas. -/
example : ¬ ({ adquisicionDeSociedadCotizada with sociedadEspaniola := false }).Sujeta := by decide

/-- [ITF 2.1, párrafo 2] La sujeción no depende de que la adquisición se ejecute en un centro de
negociación, a través de un internalizador sistemático... -/
example : ({ adquisicionDeSociedadCotizada with ejecucion := .internalizadorSistematico }).Sujeta := by
  decide

/-- [ITF 2.1, párrafo 2] ...o mediante acuerdos directos entre los contratantes. -/
example : ({ adquisicionDeSociedadCotizada with ejecucion := .acuerdoDirecto }).Sujeta := by decide

/-- [ITF 2.2.b] La adquisición que deriva de la ejecución de obligaciones convertibles está sujeta igual que
una compraventa. -/
example : ({ adquisicionDeSociedadCotizada with
    origen := .obligacionesConvertiblesOCanjeables }).Sujeta := by decide

/-- [ITF 2.2.b] La que deriva de la liquidación de instrumentos financieros derivados también. -/
example : ({ adquisicionDeSociedadCotizada with
    origen := .instrumentosFinancierosDerivados }).Sujeta := by decide

/-- [ITF 1.2] La sujeción no depende de que la adquisición se efectúe fuera de España. -/
example : ({ adquisicionDeSociedadCotizada with efectuadaFueraDeEspana := true }).Sujeta := by decide

/-- [ITF 1.2] Ni de que quien interviene en la operación no sea residente ni esté establecido en España. -/
example : ({ adquisicionDeSociedadCotizada with
    intervinienteNoEstablecidoEnEspana := true }).Sujeta := by decide

/-- [ITF 2.3] La relación de sociedades se publica antes del 31 de diciembre: el día 30 vale. -/
example : PublicacionEnPlazo 30 := by decide

/-- [ITF 2.3] El día 31 de diciembre no es «antes del 31 de diciembre». -/
example : ¬ PublicacionEnPlazo 31 := by decide

/-- [ITF DT.1] En el primer año el requisito se refiere a la capitalización un mes antes de la entrada en
vigor, con el mismo umbral. -/
example : CumpleElRequisitoDelPrimerAnio (euros 1000000001) := by decide

/-- [ITF DT.1] Exactamente 1.000 millones un mes antes de la entrada en vigor tampoco llegan. -/
example : ¬ CumpleElRequisitoDelPrimerAnio (euros 1000000000) := by decide

/-- [ITF 2.1] De la sujeción se siguen las cuatro condiciones del precepto: onerosidad, nacionalidad
española, cotización en mercado regulado y capitalización superior a 1.000 millones. -/
theorem las_cuatro_condiciones_son_necesarias (a : Adquisicion) (h : a.Sujeta) :
    a.onerosa = true ∧ a.sociedadEspaniola = true ∧
      a.admitidaANegociacionEnMercadoRegulado = true ∧
        umbralDeCapitalizacion < a.capitalizacion :=
  h

/-- [ITF 2.1.b] Una capitalización igual o inferior a 1.000 millones excluye la sujeción en todo caso. -/
theorem el_umbral_de_capitalizacion_es_estricto (a : Adquisicion)
    (h : a.capitalizacion ≤ umbralDeCapitalizacion) : ¬ a.Sujeta := by
  intro hs
  unfold Adquisicion.Sujeta at hs
  exact absurd hs.2.2.2 (Nat.not_lt.mpr h)

/-- [ITF 2.1] Sin cotización en un mercado regulado la sujeción no se da aunque la sociedad tenga una
capitalización enorme. -/
theorem la_cotizacion_es_indispensable (a : Adquisicion)
    (h : a.admitidaANegociacionEnMercadoRegulado = false) : ¬ a.Sujeta := by
  intro hs
  unfold Adquisicion.Sujeta at hs
  rw [h] at hs
  exact absurd hs.2.2.1 (by decide)

/-- [ITF 2.1] Sin título oneroso tampoco hay sujeción: la donación de acciones no es hecho imponible. -/
theorem la_onerosidad_es_indispensable (a : Adquisicion) (h : a.onerosa = false) : ¬ a.Sujeta := by
  intro hs
  unfold Adquisicion.Sujeta at hs
  rw [h] at hs
  exact absurd hs.1 (by decide)

/-! ## 10. Certificados de depósito y relación de sociedades (arts. 2.2.a y 2.3) -/

/-- [ITF 2.2.a] La adquisición onerosa de un certificado de depósito que representa acciones sujetas está
sujeta; el modelo no tiene en cuenta el lugar de establecimiento de la entidad emisora, como el precepto. -/
example : CertificadoDeDeposito.Sujeta { representaAccionesSujetas := true } := by decide

/-- [ITF 2.2.a, párrafo 2] La adquisición del certificado a cambio de las acciones que representa no está
sujeta. -/
example : ¬ (CertificadoDeDeposito.Sujeta
    { representaAccionesSujetas := true, aCambioDeLasAcciones := true }) := by decide

/-- [ITF 2.2.a, párrafo 2] La cancelación del certificado mediante entrega de las acciones tampoco. -/
example : ¬ (CertificadoDeDeposito.Sujeta
    { representaAccionesSujetas := true, cancelacionConEntregaDeLasAcciones := true }) := by decide

/-- [ITF 2.2.a] Un certificado que no representa acciones sujetas al impuesto queda fuera. -/
example : ¬ (CertificadoDeDeposito.Sujeta { aCambioDeLasAcciones := true }) := by decide

/-- [ITF 2.2.a, párrafo 2] La adquisición de acciones con la exclusiva finalidad de emitir los certificados
no está sujeta. -/
example : ¬ SujetaLaAccionParaEmitirCertificados true := by decide

/-- [ITF 2.2.a, párrafo 2] La adquisición de acciones para otro fin sí está sujeta. -/
example : SujetaLaAccionParaEmitirCertificados false := by decide

/-! ## 11. Exenciones y comunicaciones (art. 3) -/

/-- [ITF 3.1] Las exenciones del apartado 1 son trece. -/
example : exenciones.length = 13 := by decide

/-- [ITF 3.2] Once de las trece exenciones exigen comunicación del adquirente al sujeto pasivo. -/
example : exencionesConComunicacion.length = 11 := by decide

/-- [ITF 3.2] La estabilización de precios de la letra d) no figura entre las comunicaciones exigidas. -/
example : ExigeComunicacion .estabilizacionDePrecios = false := by decide

/-- [ITF 3.2] La creación de mercado de la letra g) tampoco. -/
example : ExigeComunicacion .creacionDeMercado = false := by decide

/-- [ITF 3.2] La exención intragrupo de la letra h) sí exige comunicación. -/
example : ExigeComunicacion .intragrupo = true := by decide

/-- [ITF 3.2] La exención de la recompra de acciones propias de la letra l) también. -/
example : ExigeComunicacion .recompraDeAccionesPropias = true := by decide

/-- [ITF 3.2] Y la de los fondos de pensiones de la letra m). -/
example : ExigeComunicacion .fondosDePensionesYPrevisionSocial = true := by decide

/-- [ITF 3.1.l] Un programa de recompra cuyo único propósito es reducir el capital está exento. -/
example : ProgramaDeRecompra.Exento
    { unicoPropositoAlgunoDeLosTres := true, objetivos := [.reduccionDelCapitalDelEmisor] } := by
  decide

/-- [ITF 3.1.l] Un programa sin ningún objetivo de los tres del precepto no está exento. -/
example : ¬ (ProgramaDeRecompra.Exento { unicoPropositoAlgunoDeLosTres := true }) := by decide

/-- [ITF 3.2] La comunicación que identifica el supuesto y conserva los justificantes permite aplicar la
exención. -/
example : ComunicacionDeExencion.Suficiente
    { identificacion := true, justificantesConservados := true } := by decide

/-- [ITF 3.2] Exigible el identificador de entidad jurídica, no comunicarlo impide aplicar la exención. -/
example : ¬ (ComunicacionDeExencion.Suficiente
    { identificacion := true, leiExigible := true, justificantesConservados := true }) := by decide

/-- [ITF 3.2] No exigible el identificador, su ausencia no estorba. -/
example : ComunicacionDeExencion.Suficiente
    { identificacion := true, leiExigible := false, leiComunicado := false,
      justificantesConservados := true } := by decide

/-- [ITF 3.2] Sin conservar los justificantes la comunicación no basta. -/
example : ¬ (ComunicacionDeExencion.Suficiente
    { identificacion := true, leiComunicado := true }) := by decide

/-- [ITF 3.2] Solo dos de las trece exenciones del art. 3.1 no exigen comunicación: la estabilización de
precios de la letra d) y la creación de mercado de la letra g). -/
theorem las_exenciones_sin_comunicacion_son_dos :
    exenciones.filter (fun e => ExigeComunicacion e == false) =
      [.estabilizacionDePrecios, .creacionDeMercado] := by
  decide

/-- [ITF 3.1.l] Con los mismos objetivos, un programa cuyo único propósito es alguno de los tres del
precepto está exento y el que no tiene ese propósito único no lo está: lo que decide es el propósito, no la
lista de objetivos. -/
theorem la_recompra_exige_el_proposito_unico :
    ProgramaDeRecompra.Exento
        { unicoPropositoAlgunoDeLosTres := true,
          objetivos := [.reduccionDelCapitalDelEmisor,
            .obligacionesDeConvertiblesEnAcciones] } ∧
      ¬ (ProgramaDeRecompra.Exento
        { objetivos := [.reduccionDelCapitalDelEmisor,
            .obligacionesDeConvertiblesEnAcciones] }) := by
  decide

/-! ## 12. Base imponible (arts. 5.1 y 5.2) -/

/-- Contraprestación de 12.000 € con 30 € de costes de infraestructura de mercado, 50 € de comisiones de
intermediación y 20 € de otros gastos. -/
def contraprestacionConGastos : Contraprestacion :=
  { importe := euros 12000
    costesDeInfraestructuraDeMercado := euros 30
    comisionesDeIntermediacion := euros 50
    otrosGastos := euros 20 }

/-- [ITF 5.1] Los gastos asociados a la operación suman 100 €. -/
example : contraprestacionConGastos.gastos = euros 100 := by decide

/-- [ITF 5.1] El desembolso total de la operación son 12.100 €. -/
example : contraprestacionConGastos.desembolso = euros 12100 := by decide

/-- [ITF 5.1] La base imponible es la contraprestación sin gastos: 12.000 € y no 12.100 €. -/
example : contraprestacionConGastos.BaseImponible (euros 9000) = euros 12000 := by decide

/-- [ITF 5.1] Si no se expresa el importe de la contraprestación, la base es el valor de cierre del mercado
regulado más relevante por liquidez el último día de negociación anterior. -/
example : (Contraprestacion.BaseImponible { expresada := false, importe := euros 12000 }
    (euros 9000)) = euros 9000 := by decide

/-- Importes de un contrato a efectos de las reglas especiales del art. 5.2: contraprestación de 12.000 €,
documento de emisión de 9.000 €, precio de ejercicio de 8.000 €, precio pactado de 11.000 €, precio de
entrega de 11.500 € y valor de cierre de 12.500 €. -/
def importesDelContrato : ImportesBase :=
  { contraprestacion := euros 12000
    valorDelDocumentoDeEmision := euros 9000
    precioDeEjercicio := euros 8000
    precioPactado := euros 11000
    precioDeEntregaAlVencimiento := euros 11500
    valorDeCierre := euros 12500 }

/-- [ITF 5.2] Sin regla especial la base es la contraprestación: 12.000 €. -/
example : importesDelContrato.base .contraprestacion = euros 12000 := by decide

/-- [ITF 5.2.a] Los convertibles se valoran por el valor establecido en el documento de emisión. -/
example : importesDelContrato.base .convertiblesOCanjeables = euros 9000 := by decide

/-- [ITF 5.2.b] Las opciones y derivados, por el precio de ejercicio fijado en el contrato. -/
example : importesDelContrato.base .ejercicioDeOpcionesODerivados = euros 8000 := by decide

/-- [ITF 5.2.c] La transacción a plazo no negociada en mercado regulado se valora por el precio pactado. -/
example : importesDelContrato.base .transaccionAPlazo = euros 11000 := by decide

/-- [ITF 5.2.c] Negociada en mercado regulado, la base pasa al precio de entrega al vencimiento. -/
example : ({ importesDelContrato with negociaEnMercadoRegulado := true }).base .transaccionAPlazo =
  euros 11500 := by decide

/-- [ITF 5.2.d] La liquidación de un contrato financiero se valora por el valor de cierre del mercado. -/
example : importesDelContrato.base .liquidacionDeContratoFinanciero = euros 12500 := by decide

/-- [ITF 5.2] Para aplicar las reglas especiales el adquirente ha de comunicar al sujeto pasivo los
elementos determinantes de la cuantificación. -/
example : ¬ PuedeAplicarLasReglasEspeciales false := by decide

/-- [ITF 5.1] La base no incluye los gastos ni las comisiones, pero el adquirente desembolsa el importe más
los gastos: la base de una operación expresada nunca supera el desembolso. -/
theorem la_base_expresada_no_supera_el_desembolso (c : Contraprestacion) (valorDeCierre : Centimos)
    (h : c.expresada = true) : c.BaseImponible valorDeCierre ≤ c.desembolso := by
  unfold Contraprestacion.BaseImponible Contraprestacion.desembolso
  rw [ite_eq_left h]
  exact Nat.le_add_right _ _

/-- [ITF 5.1] Expresar un precio de cero no es dejar de expresarlo: con contraprestación expresa de cero la
base es cero y no el valor de cierre del mercado. -/
theorem expresar_cero_no_es_no_expresar :
    (Contraprestacion.BaseImponible { expresada := true } (euros 5000)) = 0 ∧
      (Contraprestacion.BaseImponible { expresada := false } (euros 5000)) = euros 5000 := by
  decide

/-- [ITF 5.2.c] Que el derivado a plazo se negocie en un mercado regulado cambia la base imponible, pero no
la sujeción: son dos cuestiones distintas. -/
theorem el_plazo_negociado_cambia_la_base_y_no_la_sujecion :
    importesDelContrato.base .transaccionAPlazo ≠
      ({ importesDelContrato with negociaEnMercadoRegulado := true }).base .transaccionAPlazo := by
  decide

/-! ## 13. Base imponible intradía (art. 5.3) -/

/-- Adquisiciones intradía del día: 5.000 valores por 250.000 € y otros 5.000 adquiridos al amparo de una
exención del art. 3.1. -/
def adquisicionesConExentas : List ValoresDelDia :=
  [{ valores := 5000, contraprestacion := euros 250000 }, { valores := 5000, exenta := true }]

/-- Transmisiones del mismo día: 1.000 valores y 4.000 transmitidos al amparo de la misma exención. -/
def transmisionesConExentas : List ValoresDelDia :=
  [{ valores := 1000 }, { valores := 4000, exenta := true }]

/-- [ITF 5.3] 5.000 valores adquiridos —más 5.000 exentos— por 250.000 € y 1.000 transmitidos —más 4.000
exentos—: quedan 4.000 valores netos a 50 € de contraprestación media computable, de modo que la base son
200.000 €. -/
example : baseIntradia adquisicionesConExentas transmisionesConExentas = euros 200000 := by decide

/-- [ITF 5.3] Con el divisor referido a todos los valores adquiridos —10.000— la contraprestación media baja
a 25 € y la base, a 100.000 €, que es la mitad. -/
example : baseIntradia adquisicionesConExentas transmisionesConExentas
    { denominadorDelCocienteSinExentas := false } = euros 100000 := by decide

/-- [ITF 5.3] 1.000 valores adquiridos por 50.000 € y 250 transmitidos el mismo día: 750 valores netos a 50 €
dan una base de 37.500 €. -/
example : baseIntradia [{ valores := 1000, contraprestacion := euros 50000 }] [{ valores := 250 }] =
  euros 37500 := by decide

/-- [ITF 5.3] El cociente se trunca al céntimo: 3 valores por 10 € con uno transmitido dejan 2 valores netos a
3,33 € y una base de 6,66 €. -/
example : baseIntradia [{ valores := 3, contraprestacion := 1000 }] [{ valores := 1 }] = 666 := by decide

/-- [ITF 5.3] Cien valores adquiridos y cien transmitidos el mismo día, con 200.000 € de contraprestación, no
dejan base imponible: la diferencia es nula. -/
example : baseIntradia [{ valores := 100, contraprestacion := euros 200000 }] [{ valores := 100 }] = 0 := by
  decide

/-- [ITF 5.3] Con más transmisiones que adquisiciones tampoco hay base: la diferencia negativa no se computa
ni se compensa en días posteriores. -/
example : baseIntradia [{ valores := 100, contraprestacion := euros 200000 }] [{ valores := 150 }] = 0 := by
  decide

/-- [ITF 5.3] [ITF 3.1] Si todas las adquisiciones del día están exentas no hay valores computables y la base
es nula, aunque se hayan pactado 300.000 €. -/
example : baseIntradia [{ valores := 7000, contraprestacion := euros 300000, exenta := true }]
    [{ valores := 100 }] = 0 := by decide

/-- [ITF 5.3] Las contraprestaciones de las transmisiones no entran en el cálculo: las mismas 250
transmisiones pactadas a 999.999 € dan la misma base de 37.500 €. -/
example : baseIntradia [{ valores := 1000, contraprestacion := euros 50000 }]
    [{ valores := 250, contraprestacion := euros 999999 }] = euros 37500 := by decide

/-- [ITF 5.3] Una transmisión exenta tampoco resta del saldo: 2.000 valores adquiridos por 60.000 € con 500
vendidos y 500 vendidos al amparo de una exención dejan 1.500 valores netos a 30 €, es decir 45.000 €. -/
example : baseIntradia [{ valores := 2000, contraprestacion := euros 60000 }]
    [{ valores := 500 }, { valores := 500, exenta := true }] = euros 45000 := by decide

/-- [ITF 5.3] Añadir una adquisición exenta de 7.000 valores por 700.000 € no altera la base: ni suma valores
al saldo ni contraprestación al cociente. -/
example : baseIntradia (adquisicionesConExentas ++
    [{ valores := 7000, contraprestacion := euros 700000, exenta := true }]) transmisionesConExentas =
  euros 200000 := by decide

/-- [ITF 5.3] [ITF 7] La base intradía de 200.000 € paga 400 € al 0,2 por ciento. -/
example : cuotaIntegra (baseIntradia adquisicionesConExentas transmisionesConExentas) = euros 400 := by
  decide

/-- [ITF 5.3] Con el divisor de todos los adquiridos la cuota baja a 200 €: el criterio del divisor cambia
también la cuota. -/
example : cuotaIntegra (baseIntradia adquisicionesConExentas transmisionesConExentas
    { denominadorDelCocienteSinExentas := false }) = euros 200 := by decide

/-- [ITF 5.3] Los valores computables nunca superan los valores totales: las exenciones del art. 3.1 solo
pueden descontar. -/
theorem valoresComputables_le_valoresTotales (operaciones : List ValoresDelDia) :
    valoresComputables operaciones ≤ valoresTotales operaciones := by
  induction operaciones with
  | nil => exact Nat.le_refl 0
  | cons v vs ih =>
    have h : (if v.exenta then 0 else v.valores) ≤ v.valores := by
      cases v.exenta <;> simp
    simp only [valoresComputables, valoresTotales, List.map_cons, List.sum_cons]
    exact Nat.add_le_add h ih

/-- [ITF 5.3] La base intradía nunca supera la contraprestación computable del día: el saldo neto no puede
exceder los valores adquiridos, y el cociente, la suma de sus contraprestaciones. -/
theorem la_base_intradia_no_supera_la_contraprestacion_del_dia (adquisiciones transmisiones : List
    ValoresDelDia) (c : Criterios) :
    baseIntradia adquisiciones transmisiones c ≤ contraprestacionesComputables adquisiciones := by
  have htot : valoresComputables adquisiciones ≤ valoresTotales adquisiciones :=
    valoresComputables_le_valoresTotales adquisiciones
  have hle : saldoNeto adquisiciones transmisiones ≤
      (if c.denominadorDelCocienteSinExentas then valoresComputables adquisiciones
       else valoresTotales adquisiciones) := by
    refine Nat.le_trans (Nat.sub_le _ _) ?_
    cases c.denominadorDelCocienteSinExentas
    · exact htot
    · exact Nat.le_refl _
  unfold baseIntradia contraprestacionMedia
  calc
    saldoNeto adquisiciones transmisiones *
        (contraprestacionesComputables adquisiciones /
          (if c.denominadorDelCocienteSinExentas then valoresComputables adquisiciones
           else valoresTotales adquisiciones)) ≤
      (if c.denominadorDelCocienteSinExentas then valoresComputables adquisiciones
       else valoresTotales adquisiciones) *
        (contraprestacionesComputables adquisiciones /
          (if c.denominadorDelCocienteSinExentas then valoresComputables adquisiciones
           else valoresTotales adquisiciones)) := Nat.mul_le_mul_right _ hle
    _ ≤ contraprestacionesComputables adquisiciones := Nat.mul_div_le _ _

/-- [ITF 5.3] Con el criterio adoptado —divisor de los valores computables— una adquisición exenta no
cambia la base: el precepto manda excluirla del cálculo, de modo que ni suma valores al saldo ni
contraprestación al cociente. Con el divisor de todos los adquiridos, en cambio, sí la cambiaría. -/
theorem una_adquisicion_exenta_no_cambia_la_base (adquisiciones transmisiones : List ValoresDelDia)
    (v : ValoresDelDia) (h : v.exenta = true) :
    baseIntradia (adquisiciones ++ [v]) transmisiones {} = baseIntradia adquisiciones transmisiones {} := by
  simp [baseIntradia, saldoNeto, valoresComputables, contraprestacionesComputables, List.map_append, h]

/-- [ITF 5.3] La duda sobre el divisor solo cambia la base cuando hay adquisiciones exentas: si los valores
computables coinciden con los totales, las dos lecturas dan el mismo importe. -/
theorem el_divisor_solo_importa_si_hay_exenciones (adquisiciones transmisiones : List ValoresDelDia)
    (h : valoresComputables adquisiciones = valoresTotales adquisiciones) :
    baseIntradia adquisiciones transmisiones =
      baseIntradia adquisiciones transmisiones { denominadorDelCocienteSinExentas := false } := by
  simp [baseIntradia, h]

/-- [ITF 5.3] Las contraprestaciones de las transmisiones no entran en el cálculo: dos juegos de transmisiones
con los mismos valores computables dan la misma base, sea cual sea su precio. -/
theorem el_precio_de_las_transmisiones_no_entra_en_el_calculo (adquisiciones unasTransmisiones
    otrasTransmisiones : List ValoresDelDia) (c : Criterios)
    (h : valoresComputables unasTransmisiones = valoresComputables otrasTransmisiones) :
    baseIntradia adquisiciones unasTransmisiones c =
      baseIntradia adquisiciones otrasTransmisiones c := by
  unfold baseIntradia saldoNeto
  rw [h]

/-! ## 14. Tipo impositivo y cuota (art. 7) -/

/-- [ITF 7] El tipo es el 0,2 por ciento, es decir, 20 puntos básicos. -/
example : tipoImpositivo = 20 := by decide

/-- [ITF 7] El tipo no es el 2 por ciento. -/
example : tipoImpositivo ≠ 200 := by decide

/-- [ITF 7] El tipo tampoco es el 0,02 por ciento. -/
example : tipoImpositivo ≠ 2 := by decide

/-- [ITF 7] Una adquisición de 10.000 € paga 20 €. -/
example : cuotaIntegra (euros 10000) = euros 20 := by decide

/-- [ITF 7] Una adquisición de 1.000 € paga 2 €. -/
example : cuotaIntegra (euros 1000) = euros 2 := by decide

/-- [ITF 7] Una adquisición de 2.500 € paga 5 €. -/
example : cuotaIntegra (euros 2500) = euros 5 := by decide

/-- [ITF 7] Una adquisición de 100 millones de euros paga 200.000 €. -/
example : cuotaIntegra (euros 100000000) = euros 200000 := by decide

/-- [ITF 7] El truncamiento al céntimo deja la cuota en cero por debajo de 500 céntimos de base. -/
example : cuotaIntegra 499 = 0 := by decide

/-- [ITF 7] Con 500 céntimos de base el 0,2 por ciento da exactamente un céntimo. -/
example : cuotaIntegra 500 = 1 := by decide

/-- [ITF 7] El tipo es el 0,2 por ciento y no el 2 ni el 0,02, todo en una sola comprobación. -/
theorem el_tipo_es_el_cero_dos_por_ciento_y_no_otro :
    tipoImpositivo = 20 ∧ tipoImpositivo ≠ 200 ∧ tipoImpositivo ≠ 2 := by decide

/-- [ITF 7] La cuota de un importe entero de euros es una quinta parte de céntimo por cada euro de base:
10.000 € de base dan 2.000 céntimos de cuota, esto es, 20 €. -/
theorem la_cuota_de_un_importe_entero_es_el_cero_dos_por_ciento (n : Nat) :
    cuotaIntegra (euros n) = n / 5 := by
  unfold cuotaIntegra tipoImpositivo aplicarPuntosBasicos euros
  have h : n * 100 * 20 = 2000 * n := by
    rw [Nat.mul_assoc, show (100 : Nat) * 20 = 2000 from rfl, Nat.mul_comm]
  rw [h, show (10000 : Nat) = 2000 * 5 from rfl]
  exact Nat.mul_div_mul_left n 5 (by decide)

/-- [ITF 7] El 0,2 por ciento nunca agota la base: con base positiva la cuota del ITF es estrictamente menor
que la base. -/
theorem la_cuota_del_itf_no_alcanza_la_base {base : Centimos} (h : 0 < base) :
    cuotaIntegra base < base := by
  unfold cuotaIntegra tipoImpositivo aplicarPuntosBasicos
  rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 10000)]
  exact (Nat.mul_lt_mul_left h).mpr (by decide)

/-! ## 15. Contribuyentes, sujetos pasivos y responsables (art. 6) -/

/-- [ITF 6.2.a] Quien adquiere por cuenta propia es el propio contribuyente. -/
example : (SujetoPasivoSegun .porCuentaPropia false).EsContribuyente = true := by decide

/-- [ITF 6.2.b.1.º] En un centro de negociación sin intermediarios es sujeto pasivo el miembro del mercado. -/
example : SujetoPasivoSegun .enCentroDeNegociacion false = .miembroDelMercado := by decide

/-- [ITF 6.2.b.2.º] En el ámbito de un internalizador sistemático sin intermediarios lo es el propio
internalizador. -/
example : SujetoPasivoSegun .enInternalizadorSistematico false = .internalizadorSistematico := by decide

/-- [ITF 6.2.b.2.º] Si un intermediario recibe la orden directamente del adquirente, es él el sujeto pasivo. -/
example : SujetoPasivoSegun .enInternalizadorSistematico true = .intermediarioQueRecibeLaOrden := by decide

/-- [ITF 6.2.b.3.º] Al margen del centro de negociación y del internalizador, es sujeto pasivo el
intermediario que recibe la orden o realiza la entrega. -/
example : SujetoPasivoSegun .alMargenDeCentroYDeInternalizador false =
  .intermediarioQueRecibeLaOrdenORealizaLaEntrega := by decide

/-- [ITF 6.2.b.4.º] Sin ningún interviniente, es sujeto pasivo la entidad que presta el servicio de
depósito. -/
example : SujetoPasivoSegun .sinIntervinientes false = .entidadQuePrestaElServicioDeDeposito := by decide

/-- [ITF 6.1] El contribuyente es el adquirente: la entidad depositaria no lo es, es sustituta. -/
example : (SujetoPasivoSegun .sinIntervinientes false).EsContribuyente = false := by decide

/-- [ITF 6.3] Es responsable solidario el adquirente que comunicó información errónea determinante de la
aplicación indebida de una exención. -/
example : Comunicacion.ResponsableSolidario
    { realizada := true, erroneaOInexacta := true, determinaAplicacionIndebidaOMenorBase := true } := by
  decide

/-- [ITF 6.3] Una información errónea que no determina aplicación indebida ni menor base no genera
responsabilidad. -/
example : ¬ (Comunicacion.ResponsableSolidario
    { realizada := true, erroneaOInexacta := true }) := by decide

/-- [ITF 6.3] En el supuesto del art. 6.2.b.4.º, no comunicar al depositario genera responsabilidad
solidaria. -/
example : Comunicacion.ResponsablePorFaltaDeComunicacion { realizada := false } := by decide

/-- [ITF 6.3] La responsabilidad alcanza solo a la deuda correspondiente a la aplicación indebida, no a la
totalidad de la deuda tributaria. -/
example : AlcanceDeLaResponsabilidad (euros 1000) (euros 200) = euros 200 := by decide

/-- [ITF 6.2] Solo el sujeto pasivo que adquiere por cuenta propia es contribuyente; todas las demás
modalidades son sustitutos del contribuyente, que es el adquirente. -/
theorem solo_el_que_actua_por_cuenta_propia_es_contribuyente (m : Modalidad) (b : Bool)
    (h : m ≠ .porCuentaPropia) : (SujetoPasivoSegun m b).EsContribuyente = false := by
  cases m with
  | porCuentaPropia => exact absurd rfl h
  | enCentroDeNegociacion => cases b <;> rfl
  | enInternalizadorSistematico => cases b <;> rfl
  | alMargenDeCentroYDeInternalizador => cases b <;> rfl
  | sinIntervinientes => cases b <;> rfl

/-- [ITF 6.2.b.2.º] En el ámbito de un internalizador sistemático el sujeto pasivo es siempre sustituto,
intervenga o no un intermediario que reciba la orden. -/
theorem en_el_internalizador_es_sustituto (b : Bool) :
    (SujetoPasivoSegun .enInternalizadorSistematico b).EsContribuyente = false := by
  cases b <;> rfl

/-- [ITF 6.3] Sin inexactitud en la comunicación no hay responsabilidad solidaria, aunque la operación se
haya liquidado mal por otra causa. -/
theorem sin_inexactitud_no_hay_responsabilidad_solidaria (c : Comunicacion)
    (h : c.erroneaOInexacta = false) : ¬ c.ResponsableSolidario := by
  intro hr
  unfold Comunicacion.ResponsableSolidario at hr
  rw [h] at hr
  exact absurd hr.1 (by decide)

/-! ## 16. Devengo, gestión y disposiciones del ITF (arts. 4, 8 y DF3) -/

/-- [ITF 4] El impuesto se devenga en la anotación registral a favor del adquirente derivada de la
liquidación. -/
example : Anotacion.HayDevengo { aFavorDelAdquirente := true, derivaDeLaLiquidacion := true } := by decide

/-- [ITF 4] La anotación a favor del adquirente que no deriva de la liquidación no devenga. -/
example : ¬ Anotacion.HayDevengo { aFavorDelAdquirente := true } := by decide

/-- [ITF 8.3] El periodo de liquidación es el mes natural: doce al año. -/
example : periodosDeLiquidacion.length = 12 := by decide

/-- [ITF 8.3] La deuda del impuesto no puede aplazarse ni fraccionarse. -/
example : ¬ SePuedeAplazarOFraccionar := by decide

/-- [ITF 8.2] Por la vía del depositario central de valores se presenta una autoliquidación por cada sujeto
pasivo: cinco sujetos, cinco autoliquidaciones. -/
example : autoliquidacionesDelDepositario 5 = 5 := by decide

/-- [ITF 8.5] Usar la información para presentar la autoliquidación e ingresar está admitido. -/
example : UsoAdmitido .presentarLaAutoliquidacionYEfectuarElIngreso = true := by decide

/-- [ITF 8.5] Cualquier otro uso está vedado por la reserva de la información. -/
example : UsoAdmitido .cualquierOtroUso = false := by decide

/-- [ITF DF3] La Ley de Presupuestos puede modificar el tipo impositivo del ITF. -/
example : ModificablePorLaLPGE .tipoImpositivo = true := by decide

/-- [ITF DF3] La Ley de Presupuestos no puede modificar la base imponible del ITF. -/
example : ModificablePorLaLPGE .baseImponible = false := by decide

/-- [ITF DF3] Ni el devengo. -/
example : ModificablePorLaLPGE .devengo = false := by decide

/-- [IDSD DF3] [ITF DF3] La Ley de Presupuestos puede mover los umbrales cuantitativos del IDSD y no los del
ITF: cada ley tiene su propia lista. -/
theorem la_lpg_mueve_los_umbrales_del_idsd_y_no_los_del_itf :
    LeyEspanola.OtrosTributos.DigitalesYFinancieras.ModificablePorLaLPGE
        .umbralesCuantitativos = true ∧
      ModificablePorLaLPGE .umbralesCuantitativos = false := by
  decide

/-- [ITF DF3] La Ley de Presupuestos puede modificar el tipo y las exenciones del ITF, que son las dos
materias que el precepto le reserva expresamente. -/
theorem la_lpg_puede_cambiar_el_tipo_y_las_exenciones_del_itf :
    ModificablePorLaLPGE .tipoImpositivo = true ∧ ModificablePorLaLPGE .exenciones = true := by decide

end ImpuestoTransacciones

end LeyEspanola.Pruebas.AdversarialesDigitalesYFinancieras
