import LeyEspanola.ISD.ReglamentoISD

/-!
# Pruebas adversariales del Reglamento del Impuesto sobre Sucesiones y Donaciones (RD 1629/1991)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/ISD/ReglamentoISD.lean`. Cada caso se escribe contra el texto oficial del Reglamento
(`BOE-A-1991-27678`, texto consolidado a 05/04/2023), no contra los `example` del módulo probado: se
busca la frontera exacta —el usufructo temporal que llega justo al tope del 70 por 100 y el que se
queda por debajo, el vitalicio que ya está en el mínimo del 10 por 100 y el que aún no, la pensión
cuya duración no consta y la que consta— y la propiedad que debe valer para todo dato (el ajuar que
no crece con lo que el art. 34.3 excluye de su base, el uso y la habitación que nunca valen más que
el usufructo del que salen, la pensión temporal que no se extingue y no se deduce menos que la que
sí).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los porcentajes en puntos básicos
(`1 % = 100`, `70 % = 7000`), como en `LeyEspanola.ISD.Tipos`; las fechas son `Dia := Nat` y los
cómputos de plazos son los de `LeyEspanola.Nucleo.Calendario`.

Criterio de las fronteras: el Reglamento dice «sin exceder del 70 por 100», «menos de veinte años»,
«con el límite mínimo del 10 por 100», «no se computarán las fracciones de tiempo inferiores al
año», «transcurrido un mes», «dentro del plazo de tres años». El límite entra en el efecto cuando el
texto usa «no exceda», «hasta» o «transcurrido», y queda fuera cuando usa «inferior a», «menos de» o
«más de». Cada caso lleva en su comentario la lectura que aplica.

Las bifurcaciones interpretativas del módulo se prueban por los dos lados: el año vigésimo del
usufructo vitalicio (`usufructoVitalicioDesdeVeinte`), el plazo de prescripción
(`aniosDePrescripcionLosDeLaLeyGeneralTributaria`), el de acumulación a la sucesión
(`aniosDeAcumulacionALaSucesionLosDeLaLey`), la base teórica del art. 51.2
(`laBaseTeoricaDescuentaLaReduccion`) y el tope de la pensión temporal que no se extingue
(`laPensionTemporalSinLimiteEsElCapitalIntegro`).

Cobertura: 242 comprobaciones `example ... := by decide` y 34 teoremas repartidos en trece bloques
—usufructo temporal, usufructo vitalicio y nuda propiedad, persona jurídica y uso y habitación,
cargas, pensiones, deudas, gastos, ajuar doméstico, caudal y participación individual, acumulación,
desmembración y tipo medio, plazos y prescripción— más un bloque final con una liquidación
encadenada del ajuar a la cuota.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí:

* `Pension.parteDelCapitalTemporal` de una pensión temporal que no se extingue al fallecer el
  pensionista deduce el 2 por 100 por año «sin que rija el límite» del usufructo (art. 31.4). Con
  sesenta años de duración deduce el 120 por 100 del capital —480.000 € sobre un capital de
  400.000 €—, más que la propia pensión que se capitaliza. La lectura alternativa
  (`laPensionTemporalSinLimiteEsElCapitalIntegro`) lo corta en el capital íntegro; se prueban las
  dos en el bloque 5.
* `Pension.valorDeducible` de una pensión temporal cuya duración consta como cero años completos y
  sin fracción —`Duracion.mk 0 false`— vale cero, porque el 2 por 100 por año se aplica a cero años.
  El art. 49.a) solo computa un año cuando la fracción existe, de modo que una pensión así queda sin
  valor; el caso se prueba para dejar constancia del comportamiento.
* `valorDeclaradoDelAjuar` con `.valorInferiorAcreditado importe` se queda con el menor entre el
  importe y la regla del 3 por 100 (`minCentimos`). El art. 34.2 solo admite la prueba fehaciente de
  un valor *inferior*, así que acreditar 9.000 € sobre una base que da 6.000 € devuelve 6.000 € y no
  9.000 €; el caso está en el bloque 8.
* `liquidacionDelNuevoNudoPropietario` con la tarifa de prueba del módulo —que no grava hasta
  100.000 €— devuelve cero cuando el valor del usufructo no llega a ese mínimo, aunque el art. 51.3
  mande aplicar «la escala de gravamen correspondiente». No es una conclusión jurídica sino el
  efecto de la tarifa que se recibe como parámetro; se prueba en el bloque 11.
-/

namespace LeyEspanola.Pruebas.AdversarialesRISD

open LeyEspanola
open LeyEspanola.Calendario
open LeyEspanola.ISD
open LeyEspanola.ISD.ReglamentoISD

/-! ## 0. Datos de partida -/

/-- Carga perpetua que pesa directamente sobre los bienes y merma su capital: el censo del art. 31.1. -/
def censoDeducibleEnPrueba : Carga :=
  { naturaleza := .perpetua, establecidaDirectamenteSobreLosBienes := true,
    disminuyeRealmenteElCapitalYValor := true, valor := euros 20000 }

/-- La misma carga con una hipoteca encima: pesa sobre los bienes, pero no los disminuye. -/
def hipotecaEnPrueba : Carga := { censoDeducibleEnPrueba with esHipotecaOPrenda := true }

/-- Carga perpetua cuya duración no consta en los documentos presentados. -/
def cargaSinDuracionEnLosDocumentos : Carga :=
  { censoDeducibleEnPrueba with constaDuracionEnLosDocumentos := false }

/-- Carga perpetua cuya duración consta en los documentos presentados. -/
def cargaConDuracionEnLosDocumentos : Carga := censoDeducibleEnPrueba

/-- Tributo satisfecho por los herederos y no acreditado de otro modo: la cantidad del art. 32.2. -/
def deudaPorTributoSatisfechaPorLosHerederos : DeudaDelCausante :=
  { esTributoOSeguridadSocial := true, satisfechaPorLosHerederosAlbaceasOAdministradores := true }

/-- Capitalización al interés básico del Banco de España de una renta anual ([RISD 31.4]). -/
def capitalizacionDePrueba (rentaAnual : Centimos) (interes : PuntosBasicos) : Centimos :=
  ({ rentaAnual := rentaAnual, interesBasicoDelBancoDeEspana := interes } : Pension).capitalizacion

/-- Pensión vitalicia de 12.000 € al año, capitalizada al 3 por 100, de la edad que se indique. -/
def pensionVitaliciaDePrueba (edad : Nat) : Pension :=
  { rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, edadDelPensionista := edad }

/-- Pensión temporal de 12.000 € al año, capitalizada al 3 por 100, que puede o no extinguirse al
fallecer el pensionista. -/
def pensionTemporalDePrueba (anios : Nat) (seExtingue : Bool) : Pension :=
  { rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
    duracion := ⟨anios, false⟩, seExtingueAlFallecimientoDelPensionista := seExtingue }

/-- Pensión temporal de ocho meses que se extingue al fallecer el pensionista. -/
def pensionDeOchoMeses : Pension :=
  { rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
    duracion := ⟨0, true⟩ }

/-- Pensión temporal de tres años y siete meses que se extingue al fallecer el pensionista. -/
def pensionDeTresAniosYSieteMeses : Pension :=
  { rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
    duracion := ⟨3, true⟩ }

/-- Pensión temporal de 5.000 € al año cuya duración no consta en los documentos presentados. -/
def pensionTemporalSinDuracionEnLosDocumentos : Pension :=
  { rentaAnual := euros 5000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
    constaDuracionEnLosDocumentos := false }

/-- Pensión temporal cuya duración consta como cero años completos y sin fracción de año. -/
def pensionDeDuracionCero : Pension :=
  { rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false }

/-- Caudal relicto con las tres partidas que el art. 34.3 excluye de la base del ajuar. -/
def caudalConPartidasExcluidas : CaudalRelicto :=
  { bienesInventariados := euros 200000, bienesAdicionados := euros 40000,
    donacionesAcumuladas := euros 30000, segurosDeVida := euros 50000 }

/-! ## 1. Usufructo temporal (art. 49.a) -/

/-- [RISD 49.a)] Porcentaje del usufructo temporal: 2 por 100 por cada período de un año. Un
usufructo de un año vale el 2 por 100. -/
example : porcentajeUsufructoTemporal 1 = 200 := by decide

/-- [RISD 49.a)] Sin años no hay porcentaje: el 2 por 100 se aplica «por cada período de un año». -/
example : porcentajeUsufructoTemporal 0 = 0 := by decide

/-- [RISD 49.a)] Frontera por debajo del tope: treinta y cuatro años dan el 68 por 100, dos puntos
menos que el máximo. -/
example : porcentajeUsufructoTemporal 34 = 6800 := by decide

/-- [RISD 49.a)] Frontera en el tope: treinta y cinco años dan exactamente el 70 por 100. -/
example : porcentajeUsufructoTemporal 35 = 7000 := by decide

/-- [RISD 49.a)] Frontera por encima: treinta y seis años pasarían del 70 por 100 y el precepto lo
corta ahí. -/
example : porcentajeUsufructoTemporal 36 = 7000 := by decide

/-- [RISD 49.a)] «No se computarán las fracciones de tiempo inferiores al año»: tres años y medio
son tres años. -/
example : (Duracion.aniosComputables ⟨3, true⟩) = 3 := by decide

/-- [RISD 49.a)] «El usufructo por tiempo inferior a un año se computará en el 2 por 100»: nueve
meses cuentan como un año. -/
example : (Duracion.aniosComputables ⟨0, true⟩) = 1 := by decide

/-- [RISD 49.a)] Sin fracción de año, los años computables son los que hay, aunque sean cero. -/
example : (Duracion.aniosComputables ⟨0, false⟩) = 0 := by decide

/-- [RISD 49.a)] La fracción tampoco suma cuando ya hay muchos años completos. -/
example : (Duracion.aniosComputables ⟨35, false⟩) = 35 := by decide

/-- [RISD 49.a)] Usufructo temporal de diez años sobre 100.000 €: el 20 por 100, 20.000 €. -/
example : usufructoTemporal ⟨10, false⟩ (euros 100000) = euros 20000 := by decide

/-- [RISD 49.a)] Un usufructo de nueve meses sobre 100.000 € vale el 2 por 100, 2.000 €, y no cero. -/
example : usufructoTemporal ⟨0, true⟩ (euros 100000) = euros 2000 := by decide

/-- [RISD 49.a)] Un usufructo sin años y sin fracción no vale nada: no hay período que computar. -/
example : usufructoTemporal ⟨0, false⟩ (euros 100000) = 0 := by decide

/-- [RISD 49.a)] Tres años y medio sobre 100.000 €: la fracción no se computa, 6.000 €. -/
example : usufructoTemporal ⟨3, true⟩ (euros 100000) = euros 6000 := by decide

/-- [RISD 49.a)] El porcentaje se trunca al céntimo: un año sobre 1 € da dos céntimos. -/
example : usufructoTemporal ⟨1, false⟩ (euros 1) = 2 := by decide

/-- [RISD 49.a)] Un año sobre 333 € da 6,66 €: la división entera del módulo trunca y no redondea. -/
example : usufructoTemporal ⟨1, false⟩ (euros 333) = 666 := by decide

/-- El porcentaje del usufructo temporal es el mínimo entre el 2 por 100 por año y el tope del
70 por 100, que es como lo escribe el art. 49.a). -/
theorem porcentajeUsufructoTemporal_es_el_minimo (anios : Nat) :
    porcentajeUsufructoTemporal anios = minCentimos (200 * anios) 7000 := by
  simp [porcentajeUsufructoTemporal, minCentimos]

/-- El mínimo de dos importes no crece cuando no crece su primer argumento. -/
theorem minCentimos_monotono (a a' b : Centimos) (h : a ≤ a') :
    minCentimos a b ≤ minCentimos a' b := by
  unfold minCentimos
  by_cases ha : a ≤ b
  · rw [ite_eq_left ha]
    by_cases ha' : a' ≤ b
    · rw [ite_eq_left ha']; exact h
    · rw [ite_eq_right ha']; exact ha
  · rw [ite_eq_right ha]
    by_cases ha' : a' ≤ b
    · rw [ite_eq_left ha']
      exact absurd (Nat.lt_of_lt_of_le (Nat.lt_of_not_ge ha) (Nat.le_trans h ha'))
        (Nat.lt_irrefl b)
    · rw [ite_eq_right ha']; exact Nat.le_refl b

/-- [RISD 49.a)] El porcentaje del usufructo temporal nunca baja al añadir años: cada período de un
año suma dos puntos hasta el tope. -/
theorem el_usufructo_temporal_crece_con_los_anios (anios anios' : Nat) (h : anios ≤ anios') :
    porcentajeUsufructoTemporal anios ≤ porcentajeUsufructoTemporal anios' := by
  rw [porcentajeUsufructoTemporal_es_el_minimo, porcentajeUsufructoTemporal_es_el_minimo]
  exact minCentimos_monotono _ _ 7000 (Nat.mul_le_mul_left 200 h)

/-- [RISD 49.a)] Un usufructo por tiempo inferior a un año se computa en el 2 por 100 del valor, sea
cual sea el valor de los bienes. -/
theorem usufructo_temporal_de_menos_de_un_anio_es_el_dos_por_ciento (valor : Centimos) :
    usufructoTemporal ⟨0, true⟩ valor = aplicarPuntosBasicos valor 200 := by
  simp [usufructoTemporal, Duracion.aniosComputables, porcentajeUsufructoTemporal]

/-! ## 2. Usufructo vitalicio (art. 49.b) y nuda propiedad (art. 49.c) -/

/-- [RISD 49.b)] «Cuando el usufructuario cuente menos de veinte años» el porcentaje es el 70 por
100, sin descuento alguno. -/
example : porcentajeUsufructoVitalicio 0 = 7000 := by decide

/-- [RISD 49.b)] Frontera por debajo: a los diecinueve años todavía se aplica el 70 por 100 íntegro. -/
example : porcentajeUsufructoVitalicio 19 = 7000 := by decide

/-- [RISD 49.b)] Con la lectura adoptada, a los veinte años ya se descuenta el primer punto: 69 por
100. -/
example : porcentajeUsufructoVitalicio 20 = 6900 := by decide

/-- [RISD 49.b)] Con la lectura literal, a los veinte años todavía no se descuenta nada: 70 por 100. -/
example : porcentajeUsufructoVitalicio 20 { usufructoVitalicioDesdeVeinte := false } = 7000 := by
  decide

/-- [RISD 49.b)] Un año más: 68 por 100. -/
example : porcentajeUsufructoVitalicio 21 = 6800 := by decide

/-- [RISD 49.b)] Los treinta años valen el 59 por 100: el «89 menos la edad» de la práctica. -/
example : porcentajeUsufructoVitalicio 30 = 5900 := by decide

/-- [RISD 49.b)] A los sesenta y nueve años el porcentaje es el 20 por 100. -/
example : porcentajeUsufructoVitalicio 69 = 2000 := by decide

/-- [RISD 49.b)] A los setenta, el 19 por 100. -/
example : porcentajeUsufructoVitalicio 70 = 1900 := by decide

/-- [RISD 49.b)] A los setenta y ocho, el 11 por 100: un punto por encima del mínimo. -/
example : porcentajeUsufructoVitalicio 78 = 1100 := by decide

/-- [RISD 49.b)] A los setenta y nueve se llega justo al mínimo del 10 por 100. -/
example : porcentajeUsufructoVitalicio 79 = 1000 := by decide

/-- [RISD 49.b)] Con la lectura literal el mínimo se alcanza un año más tarde: a los setenta y nueve
años todavía vale el 11 por 100. -/
example : porcentajeUsufructoVitalicio 79 { usufructoVitalicioDesdeVeinte := false } = 1100 := by
  decide

/-- [RISD 49.b)] «Con el límite mínimo del 10 por 100»: a los ochenta años sigue en el 10 por 100. -/
example : porcentajeUsufructoVitalicio 80 = 1000 := by decide

/-- [RISD 49.b)] El mínimo no baja por muchos años que se cuenten: a los doscientos, el 10 por 100. -/
example : porcentajeUsufructoVitalicio 200 = 1000 := by decide

/-- [RISD 49.b)] Usufructo vitalicio de un treintañero sobre 100.000 €: el 59 por 100, 59.000 €. -/
example : usufructoVitalicio 30 (euros 100000) = euros 59000 := by decide

/-- [RISD 49.b)] Usufructo vitalicio de un nonagenario sobre 100.000 €: el mínimo del 10 por 100,
10.000 €. -/
example : usufructoVitalicio 90 (euros 100000) = euros 10000 := by decide

/-- [RISD 49.c)] «El valor de la nuda propiedad se computará por la diferencia entre el valor del
usufructo y el valor total»: 100.000 € menos 59.000 €, 41.000 €. -/
example : nudaPropiedad (euros 100000) (euros 59000) = euros 41000 := by decide

/-- [RISD 49.c)] La resta está truncada: si el usufructo superase el valor total —lo que no cabe en
el Reglamento— la nuda propiedad sería cero y no un importe negativo. -/
example : nudaPropiedad (euros 100000) (euros 120000) = 0 := by decide

/-- [RISD 49.b)] Con la lectura literal, el porcentaje del usufructo vitalicio es «90 menos la edad»
entre los veinte y los setenta y nueve años. -/
theorem el_porcentaje_vitalicio_literal_es_noventa_menos_la_edad (edad : Nat)
    (hVeinte : 20 ≤ edad) (hSetentaYNueve : edad ≤ 79) :
    porcentajeUsufructoVitalicio edad { usufructoVitalicioDesdeVeinte := false } =
      9000 - 100 * edad := by
  have hNoMenor : ¬ edad < 20 := Nat.not_lt.mpr hVeinte
  have hResta : restaDelUsufructoVitalicio edad { usufructoVitalicioDesdeVeinte := false } =
      edad - 20 := by
    simp [restaDelUsufructoVitalicio]
  have hRestaLe :
      restaDelUsufructoVitalicio edad { usufructoVitalicioDesdeVeinte := false } ≤ 60 := by
    rw [hResta]; omega
  unfold porcentajeUsufructoVitalicio
  rw [ite_eq_right (by simp [hNoMenor]), ite_eq_left hRestaLe, hResta]
  have hcien : 100 * edad = 100 * (edad - 20) + 2000 := by
    have hsplit : edad = (edad - 20) + 20 := by omega
    rw [hsplit, Nat.mul_add]
    omega
  rw [hcien, Nat.add_comm (100 * (edad - 20)) 2000, <- Nat.sub_sub]

/-- [RISD 49.b)] La lectura literal y la adoptada no coinciden: entre los veinte y los setenta y
nueve años la literal valora un punto más. Es la bifurcación que el texto no resuelve. -/
theorem el_criterio_literal_valora_un_punto_mas (edad : Nat) (hVeinte : 20 ≤ edad)
    (hSetentaYNueve : edad ≤ 79) :
    porcentajeUsufructoVitalicio edad { usufructoVitalicioDesdeVeinte := false } =
      porcentajeUsufructoVitalicio edad + 100 := by
  rw [el_porcentaje_vitalicio_literal_es_noventa_menos_la_edad edad hVeinte hSetentaYNueve,
    el_porcentaje_vitalicio_es_ochenta_y_nueve_menos_la_edad edad hVeinte hSetentaYNueve]
  have hX : 100 * edad ≤ 8900 := by omega
  calc 9000 - 100 * edad = 100 + 8900 - 100 * edad := by rfl
    _ = 100 + (8900 - 100 * edad) := Nat.add_sub_assoc hX 100
    _ = (8900 - 100 * edad) + 100 := Nat.add_comm _ _

/-- [RISD 49.b)] El usufructo vitalicio vale menos cuanto mayor es el usufructuario: entre los veinte
y los setenta y nueve años, cada año quita un punto. -/
theorem el_usufructo_vitalicio_decrece_con_la_edad (edad edad' : Nat) (hVeinte : 20 ≤ edad)
    (hSetentaYNueve : edad' ≤ 79) (h : edad ≤ edad') :
    porcentajeUsufructoVitalicio edad' ≤ porcentajeUsufructoVitalicio edad := by
  rw [el_porcentaje_vitalicio_es_ochenta_y_nueve_menos_la_edad edad hVeinte
      (Nat.le_trans h hSetentaYNueve),
    el_porcentaje_vitalicio_es_ochenta_y_nueve_menos_la_edad edad' (Nat.le_trans hVeinte h)
      hSetentaYNueve]
  exact Nat.sub_le_sub_left (Nat.mul_le_mul_left 100 h) 8900

/-- [RISD 49.b)] [RISD 49.c)] Usufructo vitalicio y nuda propiedad se reparten el valor total: el
70 por 100 del tope deja siempre algo al nudo propietario. -/
theorem el_usufructo_vitalicio_y_la_nuda_propiedad_suman_el_valor (edad valor : Nat)
    (c : Criterios) :
    nudaPropiedad valor (usufructoVitalicio edad valor c) + usufructoVitalicio edad valor c =
      valor := by
  refine usufructo_mas_nuda_propiedad valor _ ?_
  unfold usufructoVitalicio
  exact Nat.le_trans
    (aplicarPuntosBasicos_monotono_en_el_porcentaje valor _ 7000
      (el_porcentaje_vitalicio_no_supera_el_setenta edad c))
    (aplicarPuntosBasicos_le_importe valor 7000 (by decide))

/-- [RISD 49.b)] [RISD 31.4] La pensión vitalicia del pensionista más joven nunca se valora por menos
que la del mayor: el art. 31.4 toma del capital la parte de la edad con las reglas del usufructo. -/
theorem la_pension_vitalicia_del_mas_joven_no_vale_menos (edad edad' : Nat) (hVeinte : 20 ≤ edad)
    (hSetentaYNueve : edad' ≤ 79) (h : edad ≤ edad') (valor : Centimos) :
    aplicarPuntosBasicos valor (porcentajeUsufructoVitalicio edad') ≤
      aplicarPuntosBasicos valor (porcentajeUsufructoVitalicio edad) :=
  aplicarPuntosBasicos_monotono_en_el_porcentaje valor _ _
    (el_usufructo_vitalicio_decrece_con_la_edad edad edad' hVeinte hSetentaYNueve h)

/-! ## 3. Usufructo mixto, persona jurídica, uso y habitación y disfrute equiparable (arts. 49.c,
49.d, 50, 51.5, 51.7, 51.8 y 52.1) -/

/-- [RISD 49.c)] «En los usufructos vitalicios que, a su vez, sean temporales, la nuda propiedad se
valorará aplicando [...] aquella que le atribuya menor valor»: con diez años de plazo y treinta de
edad manda el vitalicio, el 59 por 100, y el usufructo vale 59.000 €. -/
example : usufructoVitalicioYTemporal ⟨10, false⟩ 30 (euros 100000) = euros 59000 := by decide

/-- [RISD 49.c)] Con cuarenta años de plazo manda el temporal con su tope del 70 por 100: 70.000 €. -/
example : usufructoVitalicioYTemporal ⟨40, false⟩ 30 (euros 100000) = euros 70000 := by decide

/-- [RISD 49.c)] La nuda propiedad del usufructo mixto se queda con la regla que menos le atribuye:
70.000 € de usufructo dejan 30.000 €. -/
example : nudaPropiedadVitaliciaYTemporal ⟨40, false⟩ 30 (euros 100000) = euros 30000 := by decide

/-- [RISD 49.d)] Usufructo a favor de una persona jurídica por veintinueve años: el 58 por 100, por
debajo del tope del 60 por 100. -/
example : usufructoDePersonaJuridica ⟨29, false⟩ (euros 100000) = euros 58000 := by decide

/-- [RISD 49.d)] A los treinta años el 2 por 100 anual llega justo al 60 por 100. -/
example : usufructoDePersonaJuridica ⟨30, false⟩ (euros 100000) = euros 60000 := by decide

/-- [RISD 49.d)] A los treinta y cinco años la letra a) daría el 70 por 100, pero la persona jurídica
se queda en el 60 por 100. -/
example : usufructoDePersonaJuridica ⟨35, false⟩ (euros 100000) = euros 60000 := by decide

/-- [RISD 49.d)] «Este mismo porcentaje se tendrá en cuenta cuando la duración del usufructo sea
indeterminada»: el 60 por 100 del total. -/
example : usufructoDeDuracionIndeterminada (euros 100000) = euros 60000 := by decide

/-- [RISD 49.d)] El 60 por 100 de una base de 333 € da 199,80 €: el porcentaje es una regla de
valoración y no un importe fijo. -/
example : usufructoDeDuracionIndeterminada (euros 333) = 19980 := by decide

/-- [RISD 50] Uso y habitación: el 75 por 100 del 70 por 100 del usufructo, 52,50 por 100. -/
example : porcentajeDelUsoYHabitacion 7000 = 5250 := by decide

/-- [RISD 50] Con un usufructo vitalicio del 59 por 100, el uso y la habitación valen el 44,25 por
100. -/
example : porcentajeDelUsoYHabitacion 5900 = 4425 := by decide

/-- [RISD 50] Uso y habitación vitalicios de un treintañero sobre 100.000 €: 44.250 €. -/
example : usoYHabitacion (porcentajeUsufructoVitalicio 30) (euros 100000) = euros 44250 := by decide

/-- [RISD 52.1)] El disfrute con facultad de disponer de los bienes se liquida por el pleno dominio. -/
example : conceptoDelDerechoADisfrutar ⟨true, false⟩ = .plenoDominio := by decide

/-- [RISD 52.1)] Sin facultad de disponer y sin carácter vitalicio, se liquida por usufructo
temporal. -/
example : conceptoDelDerechoADisfrutar ⟨false, false⟩ = .usufructoTemporal := by decide

/-- [RISD 51.7] Mientras la condición resolutoria distinta de la vida no se cumple se liquida como
usufructo vitalicio. -/
example : reglaDelUsufructoConCondicionResolutoria false = .vitalicia := by decide

/-- [RISD 51.8] Con usufructo, la extinción del uso y la habitación se liquida al usufructuario. -/
example : sujetoDeLaExtincionDelUsoYHabitacion true = .usufructuario := by decide

/-- [RISD 51.5] En los usufructos sucesivos se toma el de mayor porcentaje: entre el 59 por 100 y el
20 por 100, el 59 por 100. -/
example : porcentajeDelUsufructoDeMayorValor [5900, 2000] = 5900 := by decide

/-- [RISD 51.5] Sin usufructos que considerar, el porcentaje es cero. -/
example : porcentajeDelUsufructoDeMayorValor [] = 0 := by decide

/-- [RISD 51.5] Nuda propiedad de dos usufructos sucesivos sobre 100.000 €: la que deja el mayor, el
59 por 100, 41.000 €. -/
example : nudaPropiedadConUsufructosSucesivos [5900, 2000] (euros 100000) = euros 41000 := by decide

/-- [RISD 51.5] Con los dos cónyuges fallecidos se practica la liquidación por consolidación del
dominio. -/
example : hayConsolidacionDelUsufructoDeLosDosConyuges 2 := by decide

/-- [RISD 51.5] Con uno vivo, no. -/
example : ¬ hayConsolidacionDelUsufructoDeLosDosConyuges 1 := by decide

/-- [RISD 49.c)] El usufructo vitalicio y temporal a la vez no baja de ninguno de los dos: se toma el
mayor para dejar al nudo propietario con el menor de los dos valores. -/
theorem el_usufructo_mixto_es_al_menos_cada_uno_de_los_dos (d : Duracion) (edad valor : Nat)
    (c : Criterios) :
    usufructoTemporal d valor ≤ usufructoVitalicioYTemporal d edad valor c ∧
      usufructoVitalicio edad valor c ≤ usufructoVitalicioYTemporal d edad valor c :=
  ⟨le_maximo_izquierda _ _, le_maximo_derecha _ _⟩

/-- [RISD 50] El uso y la habitación nunca valen más que el usufructo del que salen: son el 75 por
100 de su valor, no un derecho autónomo de mayor cuantía. -/
theorem el_uso_y_la_habitacion_no_valen_mas_que_el_usufructo (porcentaje : PuntosBasicos) :
    porcentajeDelUsoYHabitacion porcentaje ≤ porcentaje := by
  unfold porcentajeDelUsoYHabitacion
  refine Nat.le_trans
    (Nat.div_le_div_right (Nat.mul_le_mul_left porcentaje (by decide : 7500 ≤ 10000))) ?_
  exact Nat.le_of_eq (Nat.mul_div_cancel _ (by decide : 0 < 10000))

/-! ## 4. Cargas y gravámenes deducibles (arts. 31.1 a 31.3 y 36) -/

/-- [RISD 31.1] Carga perpetua establecida sobre los bienes que merma su capital: deducible. -/
example : censoDeducibleEnPrueba.Deducible := by decide

/-- [RISD 31.1] La hipoteca no es carga deducible aunque pese sobre los bienes y merme su valor. -/
example : ¬ hipotecaEnPrueba.Deducible := by decide

/-- [RISD 31.1] Una carga que es obligación personal del adquirente no se deduce, aunque sea perpetua
y disminuya el valor. -/
example :
    ¬ Carga.Deducible
      { naturaleza := .perpetua, establecidaDirectamenteSobreLosBienes := true,
        disminuyeRealmenteElCapitalYValor := true, esObligacionPersonalDelAdquirente := true } := by
  decide

/-- [RISD 31.1] Una carga que no es perpetua, temporal ni redimible queda fuera: el precepto cierra
la lista de naturalezas deducibles. -/
example :
    ¬ Carga.Deducible
      { naturaleza := .otra, establecidaDirectamenteSobreLosBienes := true,
        disminuyeRealmenteElCapitalYValor := true } := by decide

/-- [RISD 31.1] Sin estar «directamente establecida sobre los bienes» no hay deducción. -/
example :
    ¬ Carga.Deducible
      { naturaleza := .perpetua, establecidaDirectamenteSobreLosBienes := false,
        disminuyeRealmenteElCapitalYValor := true } := by decide

/-- [RISD 31.1] Si no disminuye realmente el capital y el valor de lo transmitido, tampoco se
deduce. -/
example :
    ¬ Carga.Deducible
      { naturaleza := .temporal, establecidaDirectamenteSobreLosBienes := true,
        disminuyeRealmenteElCapitalYValor := false } := by decide

/-- [RISD 31.2] «Cuando en los documentos presentados no constase expresamente la duración [...] se
considerará ilimitada». -/
example : duracionConsiderada false 20 = .ilimitada := by decide

/-- [RISD 31.2] Si la duración consta, se toma la que figura en los documentos y no la ilimitada. -/
example : duracionConsiderada true 20 = .laQueConsta 20 := by decide

/-- [RISD 31.2] La carga cuya duración no consta en los documentos se valora como ilimitada, aunque
se hayan pactado veinte años. -/
example : cargaSinDuracionEnLosDocumentos.duracionAplicable 20 = .ilimitada := by decide

/-- [RISD 31.2] Con la duración en los documentos, la carga se valora por ella: treinta años. -/
example : cargaConDuracionEnLosDocumentos.duracionAplicable 30 = .laQueConsta 30 := by decide

/-- [RISD 31.3] El censo se deduce por el capital que deba entregarse para su redención. -/
example : (Censo.mk (euros 20000) (euros 1000)).valorDeducible = euros 20000 := by decide

/-- [RISD 36.1] La carga deducible en la donación es la del art. 31.1: rigen los mismos requisitos. -/
example :
    cargaDeducibleEnDonacion
      { naturaleza := .perpetua, establecidaDirectamenteSobreLosBienes := true,
        disminuyeRealmenteElCapitalYValor := true } := by decide

/-- [RISD 36.2] La duración de la carga se computa igual en la donación que por causa de muerte: la
que no consta se considera ilimitada. -/
example : duracionConsideradaEnDonacion cargaSinDuracionEnLosDocumentos 20 = .ilimitada := by decide

/-- [RISD 31.1] Una carga que no es perpetua, temporal ni redimible no se deduce aunque disminuya el
valor de lo transmitido. -/
theorem la_carga_de_otra_naturaleza_no_se_deduce (c : Carga) (h : c.naturaleza = .otra) :
    ¬ c.Deducible := by
  rintro ⟨hNaturaleza, -⟩
  rw [h] at hNaturaleza
  exact hNaturaleza rfl

/-- [RISD 31.2] Cuando la duración no consta en los documentos presentados, la carga se considera
ilimitada y así pasa a la valoración. -/
theorem la_carga_sin_duracion_en_los_documentos_se_considera_ilimitada (c : Carga) (anios : Nat)
    (h : c.constaDuracionEnLosDocumentos = false) : c.duracionAplicable anios = .ilimitada := by
  unfold Carga.duracionAplicable
  rw [h]
  exact sin_duracion_en_los_documentos_se_considera_ilimitada anios
/-! ## 5. Pensiones (arts. 31.2 y 31.4) -/

/-- [RISD 31.4] Una pensión de 12.000 € al año capitalizada al interés básico del 3 por 100 vale
400.000 €. -/
example : capitalizacionDePrueba (euros 12000) 300 = euros 400000 := by decide

/-- [RISD 31.4] Al 4 por 100 el mismo capital baja a 300.000 €: el interés básico es un dato y cambia
más de 60.000 € de base. -/
example : capitalizacionDePrueba (euros 12000) 400 = euros 300000 := by decide

/-- [RISD 31.4] La capitalización trunca al céntimo: 5.000 € al 3 por 100 dan 166.666,66 €. -/
example : capitalizacionDePrueba (euros 5000) 300 = eurosC 166666 66 := by decide

/-- [RISD 31.4] Con un interés básico de cero la división entera del módulo da cero: el Reglamento no
fija el tipo y un tipo real nunca es cero. -/
example : capitalizacionDePrueba (euros 12000) 0 = 0 := by decide

/-- [RISD 31.4] Pensión vitalicia de un treintañero: el 59 por 100 de 400.000 €, 236.000 €. -/
example : (pensionVitaliciaDePrueba 30).valorDeducible = euros 236000 := by decide

/-- [RISD 31.4] La misma pensión vitalicia a los sesenta y cinco años: el 24 por 100, 96.000 €. -/
example : (pensionVitaliciaDePrueba 65).valorDeducible = euros 96000 := by decide

/-- [RISD 31.4] [RISD 49.b)] A los setenta y nueve años la pensión vitalicia se queda en el mínimo
del 10 por 100 del capital, 40.000 €. -/
example : (pensionVitaliciaDePrueba 79).valorDeducible = euros 40000 := by decide

/-- [RISD 31.4] [RISD 49.b)] Con la lectura literal, a los setenta y nueve años la pensión vitalicia
se deduce por el 11 por 100, 44.000 €: cien puntos básicos de diferencia. -/
example : (pensionVitaliciaDePrueba 79).valorDeducible
    { usufructoVitalicioDesdeVeinte := false } = euros 44000 := by decide

/-- [RISD 31.4] [RISD 49.a)] Pensión temporal de cuarenta años que se extingue al fallecer el
pensionista: rige el tope del usufructo, el 70 por 100 de 400.000 €. -/
example : (pensionTemporalDePrueba 40 true).valorDeducible = euros 280000 := by decide

/-- [RISD 31.4] La misma pensión temporal que no se extingue al fallecer el pensionista: «no regirá el
límite fijado en la de los usufructos», el 80 por 100, 320.000 €. -/
example : (pensionTemporalDePrueba 40 false).valorDeducible = euros 320000 := by decide

/-- [RISD 31.4] Sin el tope del usufructo, una pensión temporal de sesenta años deduce el 120 por 100
del capital —480.000 €— sobre los 400.000 € que se capitalizan: más que la propia pensión. -/
example : (pensionTemporalDePrueba 60 false).valorDeducible = euros 480000 := by decide

/-- [RISD 31.4] La lectura que inaplica toda la regla del usufructo corta esa pensión en el capital
íntegro: 400.000 € y no 480.000 €. -/
example : (pensionTemporalDePrueba 60 false).valorDeducible
    { laPensionTemporalSinLimiteEsElCapitalIntegro := true } = euros 400000 := by decide

/-- [RISD 31.4] [RISD 49.a)] Pensión temporal de veinte años que no se extingue al fallecer: el 2 por
100 por año sin tope, 40 por 100 de 400.000 €, 160.000 €. -/
example : (pensionTemporalDePrueba 20 false).valorDeducible = euros 160000 := by decide

/-- [RISD 31.4] [RISD 49.a)] Pensión temporal de ocho meses que se extingue al fallecer el
pensionista: el usufructo por tiempo inferior a un año se computa en el 2 por 100, 8.000 €. -/
example : (pensionDeOchoMeses).valorDeducible = euros 8000 := by decide

/-- [RISD 31.4] [RISD 49.a)] Una pensión de tres años y siete meses se computa como tres años: 6 por
100 del capital, 24.000 €. -/
example : (pensionDeTresAniosYSieteMeses).valorDeducible = euros 24000 := by decide

/-- [RISD 31.2] [RISD 31.4] Pensión temporal de 5.000 € al año cuya duración no consta en los
documentos: se considera ilimitada y se deduce el capital íntegro, 166.666,66 €, y no cero. -/
example : (pensionTemporalSinDuracionEnLosDocumentos).valorDeducible = eurosC 166666 66 := by
  decide

/-- [RISD 31.4] [RISD 49.a)] Pensión temporal cuya duración consta como cero años completos y sin
fracción: el 2 por 100 por año se aplica a cero años y no se deduce nada. El art. 49.a) solo computa
un año cuando hay fracción, así que una pensión de ese tipo queda sin valor. -/
example : (pensionDeDuracionCero).valorDeducible = 0 := by decide

/-- [RISD 31.2] Una pensión temporal cuya duración no consta en los documentos presentados se valora
con la duración ilimitada del art. 31.2. -/
theorem una_pension_temporal_sin_duracion_se_valora_como_ilimitada (p : Pension)
    (h : p.constaDuracionEnLosDocumentos = false) : p.duracionAplicable = .ilimitada := by
  unfold Pension.duracionAplicable
  rw [h]
  exact sin_duracion_en_los_documentos_se_considera_ilimitada p.duracion.anios

/-- [RISD 31.4] [RISD 49.a)] La pensión temporal que no se extingue al fallecer el pensionista nunca se
deduce por menos que la que sí se extingue: a partir de treinta y cinco años el 2 por 100 por año sin
tope alcanza el 70 por 100 con que se corta la otra. -/
theorem la_pension_que_no_se_extingue_no_se_deduce_menos (p : Pension)
    (hAnios : 35 ≤ p.duracion.aniosComputables) :
    aplicarPuntosBasicos p.capitalizacion
        (porcentajeUsufructoTemporal p.duracion.aniosComputables) ≤
      aplicarPuntosBasicos p.capitalizacion (200 * p.duracion.aniosComputables) := by
  refine aplicarPuntosBasicos_monotono_en_el_porcentaje _ _ _ ?_
  unfold porcentajeUsufructoTemporal
  by_cases hc : 200 * p.duracion.aniosComputables ≤ 7000
  · rw [ite_eq_left hc]
    exact Nat.le_refl _
  · rw [ite_eq_right hc]
    simpa using Nat.mul_le_mul_left 200 hAnios

/-! ## 6. Deudas del causante y del donante (arts. 32 y 37) -/

/-- [RISD 32.1] Deuda a favor de un tercero acreditada en documento público: deducible. -/
example : DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .documentoPublico } := by decide

/-- [RISD 32.1] Deuda a favor de un heredero, aunque conste en sentencia judicial firme: no se
deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .heredero, acreditacion := .sentenciaJudicialFirme } := by decide

/-- [RISD 32.1] La exclusión alcanza al legatario de parte alícuota. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .legatarioDeParteAlicuota, acreditacion := .documentoPublico } := by decide

/-- [RISD 32.1] Y al cónyuge, ascendiente, descendiente o hermano de éstos. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .conyugeAscendienteDescendienteOHermanoDeHerederoOLegatario,
      acreditacion := .documentoPrivadoConRequisitosDelArticulo1227 } := by decide

/-- [RISD 32.1] Sin acreditación de ningún modo y sin ser cantidad del art. 32.2, la deuda no se
deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada } := by decide

/-- [RISD 32.2] El tributo satisfecho por los herederos se deduce sin la acreditación del art. 32.1,
aunque la liquidación se gire después del fallecimiento. -/
example : DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada, esTributoOSeguridadSocial := true,
      satisfechaPorLosHerederosAlbaceasOAdministradores := true,
      giradaDespuesDelFallecimiento := true } := by decide

/-- [RISD 32.2] Si el tributo no lo satisfacen los herederos, albaceas o administradores no es
cantidad del apartado 2 y, sin acreditación, no se deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada, esTributoOSeguridadSocial := true,
      satisfechaPorLosHerederosAlbaceasOAdministradores := false } := by decide

/-- [RISD 32.1] [RISD 32.2] El art. 32.2 no salva la exclusión del acreedor: un tributo a favor de un
heredero no se deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .heredero, acreditacion := .noAcreditada, esTributoOSeguridadSocial := true,
      satisfechaPorLosHerederosAlbaceasOAdministradores := true } := by decide

/-- [RISD 32.2] La condición de cantidad del apartado 2 exige las dos cosas: tributo o cuota de la
Seguridad Social y pago por los herederos, albaceas o administradores. -/
example :
    deudaPorTributoSatisfechaPorLosHerederos.EsTributoOSeguridadSocialSatisfechaPorLosHerederos := by
  decide

/-- [RISD 32.2] Sin el pago por los herederos no es cantidad del apartado 2. -/
example :
    ¬ ({ esTributoOSeguridadSocial := true,
         satisfechaPorLosHerederosAlbaceasOAdministradores := false } :
        DeudaDelCausante).EsTributoOSeguridadSocialSatisfechaPorLosHerederos := by decide

/-- [RISD 37.1] Deuda del donante garantizada con derecho real, asumida por el adquirente con
liberación del deudor: deducible en la donación. -/
example : DeudaDelDonante.Deducible
    { garantizadaConDerechoRealSobreLosBienesAdquiridos := true,
      elAdquirenteAsumioFehacientementeLaObligacion := true,
      conLiberacionDelPrimitivoDeudor := true } := by decide

/-- [RISD 37.1] Sin asunción fehaciente de la obligación, la deuda garantizada no se deduce. -/
example : ¬ DeudaDelDonante.Deducible
    { garantizadaConDerechoRealSobreLosBienesAdquiridos := true,
      elAdquirenteAsumioFehacientementeLaObligacion := false,
      conLiberacionDelPrimitivoDeudor := true } := by decide

/-- [RISD 37.2] Con asunción no hay derecho a la devolución dentro de los cinco años: las dos vías son
alternativas. -/
example : ¬ (DeudaDelDonante.mk true true true 0).DerechoADevolucion 60 true := by decide

/-- [RISD 37.2] Sin asunción y acreditando el pago dentro de los cinco años, hay derecho a la
devolución. -/
example : (DeudaDelDonante.mk false false false 0).DerechoADevolucion 60 true := by decide

/-- [RISD 37.2] Pasados los cinco años —sesenta y un meses—, ya no cabe acreditar el pago. -/
example : ¬ (DeudaDelDonante.mk false false false 0).DerechoADevolucion 61 true := by decide

/-- [RISD 32.2] El tributo que paga quien no es heredero, albaceas ni administrador solo se deduce
por la vía del art. 32.1, acreditando la deuda. -/
theorem el_tributo_pagado_por_un_tercero_solo_se_deduce_acreditando_la_deuda
    (d : DeudaDelCausante)
    (hNoHerederos : d.satisfechaPorLosHerederosAlbaceasOAdministradores = false)
    (hNoAcreditada : d.acreditacion = .noAcreditada) : ¬ d.Deducible := by
  rintro ⟨-, hAcreditacion | h322⟩
  · exact hAcreditacion hNoAcreditada
  · exact sin_los_herederos_el_tributo_no_es_cantidad_del_articulo_32_2 d hNoHerederos h322

/-- [RISD 37.1] [RISD 37.2] En la donación, la deducción de la deuda y el derecho a la devolución son
alternativas: no cabe deducir la deuda y además recuperar la porción de Impuesto por haberla pagado. -/
theorem no_caben_la_deduccion_y_la_devolucion_de_la_misma_deuda (d : DeudaDelDonante) (meses : Nat)
    (pago : Bool) : ¬ (d.Deducible ∧ d.DerechoADevolucion meses pago) := by
  rintro ⟨hDeduce, hDevolucion⟩
  have hAsume : d.elAdquirenteAsumioFehacientementeLaObligacion = true := hDeduce.2.1
  rw [hDevolucion.1] at hAsume
  exact absurd hAsume (by decide)

/-! ## 7. Gastos deducibles (arts. 33.1 y 33.2) -/

/-- [RISD 33.1.a)] Gasto del litigio justificado y ocasionado en interés común de todos los herederos:
deducible. -/
example : Gasto.Deducible
    { clase := .litigio, justificado := true, interesComunDeTodosLosHerederos := true } := by decide

/-- [RISD 33.1.a)] El gasto del litigio en interés de uno solo de los herederos no se deduce. -/
example : ¬ Gasto.Deducible
    { clase := .litigio, justificado := true, interesComunDeTodosLosHerederos := false } := by decide

/-- [RISD 33.1.a)] El gasto de arbitraje sigue la misma regla que el del litigio. -/
example : Gasto.Deducible
    { clase := .arbitraje, justificado := true, interesComunDeTodosLosHerederos := true } := by decide

/-- [RISD 33.1.b)] Los gastos de última enfermedad satisfechos por los herederos se deducen. -/
example : Gasto.Deducible
    { clase := .ultimaEnfermedad, justificado := true, satisfechoPorLosHerederos := true } := by
  decide

/-- [RISD 33.1.b)] Si no los satisfacen los herederos, no se deducen. -/
example : ¬ Gasto.Deducible
    { clase := .ultimaEnfermedad, justificado := true, satisfechoPorLosHerederos := false } := by
  decide

/-- [RISD 33.1.c)] Los gastos de entierro y funeral justificados y proporcionados al caudal se
deducen. -/
example : Gasto.Deducible
    { clase := .entierroYFuneral, justificado := true, guardaLaDebidaProporcion := true } := by decide

/-- [RISD 33.1.c)] Los que no guardan la debida proporción con el caudal, conforme a los usos y
costumbres de la localidad, no se deducen. -/
example : ¬ Gasto.Deducible
    { clase := .entierroYFuneral, justificado := true, guardaLaDebidaProporcion := false } := by
  decide

/-- [RISD 33.2] Los gastos de administración del caudal relicto no se deducen nunca, aunque estén
justificados. -/
example : ¬ Gasto.Deducible
    { clase := .administracionDelCaudalRelicto, justificado := true } := by decide

/-- [RISD 33.1] Del gasto deducible se deduce su importe. -/
example :
    ({ clase := .entierroYFuneral, justificado := true, guardaLaDebidaProporcion := true,
       importe := euros 3000 } : Gasto).importeDeducible = euros 3000 := by decide

/-- [RISD 33.1] Del gasto no deducible no se deduce nada, aunque tenga importe. -/
example :
    ({ clase := .entierroYFuneral, justificado := true, guardaLaDebidaProporcion := false,
       importe := euros 3000 } : Gasto).importeDeducible = 0 := by decide

/-- [RISD 33.1.a)] El gasto del litigio que no se ocasionó en interés común de todos los herederos no
se deduce aunque esté justificado con su testimonio de autos. -/
theorem el_gasto_particular_del_litigio_no_se_deduce (g : Gasto) (hClase : g.clase = .litigio)
    (hComun : g.interesComunDeTodosLosHerederos = false) : ¬ g.Deducible := by
  rintro ⟨-, h⟩
  rw [hClase, hComun] at h
  simp at h

/-! ## 8. Ajuar doméstico (arts. 23.1.a, 23.2, 34 y LISD 15) -/

/-- [LISD 15] El porcentaje del ajuar doméstico es el tres por ciento, en puntos básicos. -/
example : porcentajeDelAjuar = 300 := by decide

/-- [RISD 34.2] [LISD 15] Un caudal de 200.000 € da un ajuar de 6.000 €. -/
example : ajuarSegunLaRegla (euros 200000) = euros 6000 := by decide

/-- [RISD 34.2] Sin caudal no hay ajuar. -/
example : ajuarSegunLaRegla 0 = 0 := by decide

/-- [RISD 34.2] El 3 por 100 de 333.333 € son 9.999,99 €: la división entera trunca y no redondea. -/
example : ajuarSegunLaRegla (euros 333333) = 999999 := by decide

/-- [RISD 34.2] El 3 por 100 de un euro son tres céntimos. -/
example : ajuarSegunLaRegla (euros 1) = 3 := by decide

/-- [RISD 34.2] Sin prueba y sin declaración superior, el ajuar es el de la regla del 3 por 100. -/
example : valorDeclaradoDelAjuar (euros 200000) 0 .sinPrueba = euros 6000 := by decide

/-- [RISD 34.2] «El ajuar doméstico se estimará en el valor declarado, siempre que sea superior»: un
valor declarado de 9.000 € sustituye a los 6.000 € de la regla. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 9000) .sinPrueba = euros 9000 := by decide

/-- [RISD 34.2] Un valor declarado igual al de la regla deja el ajuar en esos mismos 6.000 €. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 6000) .sinPrueba = euros 6000 := by decide

/-- [RISD 34.2] Un valor declarado inferior que no se acredita no rebaja el ajuar: siguen siendo los
6.000 € de la regla. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 3000) .sinPrueba = euros 6000 := by decide

/-- [RISD 34.2] «Salvo que el inferior declarado se acredite fehacientemente»: probados 4.000 €, el
ajuar baja a 4.000 €. -/
example : valorDeclaradoDelAjuar (euros 200000) 0 (.valorInferiorAcreditado (euros 4000)) =
    euros 4000 := by decide

/-- [RISD 34.2] La prueba solo sirve para bajar: acreditar 9.000 € sobre una base que da 6.000 €
devuelve 6.000 €, porque el precepto habla del «inferior declarado». -/
example : valorDeclaradoDelAjuar (euros 200000) 0 (.valorInferiorAcreditado (euros 9000)) =
    euros 6000 := by decide

/-- [RISD 34.1] «Salvo que los interesados acrediten fehacientemente su inexistencia»: acreditada, el
ajuar es cero aunque se hubieran declarado 9.000 €. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 9000) .inexistenciaAcreditada = 0 := by decide

/-- [RISD 34.3] Inventario de 200.000 €, 40.000 € de bienes adicionados, 30.000 € de donaciones
acumuladas y 50.000 € de seguros de vida: la base del ajuar son los 200.000 € del inventario. -/
example : baseDelAjuar caudalConPartidasExcluidas = euros 200000 := by decide

/-- [RISD 34.3] Un caudal relicto sin partidas excluidas tiene por base su inventario. -/
example : baseDelAjuar { bienesInventariados := euros 75000 } = euros 75000 := by decide

/-- [RISD 34.3] Ajuar de un caudal de 200.000 € con vivienda habitual de 100.000 € de valor catastral:
6.000 € menos el 3 por 100 del catastro, 3.000 €. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 100000) .sinAcreditacion = euros 3000 := by
  decide

/-- [RISD 34.3] Sin vivienda habitual no hay minoración: el ajuar neto son los 6.000 € íntegros. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba 0 .sinAcreditacion = euros 6000 := by decide

/-- [RISD 34.3] Si los interesados acreditan que los bienes entregados al cónyuge valen 5.000 €, el
ajuar neto baja a 1.000 €. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 100000) (.acreditadoSuperior (euros 5000)) =
    euros 1000 := by decide

/-- [RISD 34.3] Acreditar 2.000 € no rebaja la minoración: «salvo que los interesados acrediten
fehacientemente uno superior» al 3 por 100 del catastro, que son 3.000 €. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 100000) (.acreditadoSuperior (euros 2000)) =
    euros 3000 := by decide

/-- [RISD 34.3] Si el 3 por 100 del catastro iguala el ajuar, al causahabiente no le queda ajuar que
imputar. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 200000) .sinAcreditacion = 0 := by decide

/-- [RISD 34.3] Lo que se entrega al cónyuge sobreviviente es el 3 por 100 del valor catastral de la
vivienda habitual. -/
example : valorDeLosBienesDelConyuge (euros 100000) .sinAcreditacion = euros 3000 := by decide

/-- [RISD 34.3] Un valor acreditado inferior al 3 por 100 del catastro no reduce lo que se le
entrega. -/
example :
    valorDeLosBienesDelConyuge (euros 100000) (.acreditadoSuperior (euros 2000)) = euros 3000 := by
  decide

/-- [RISD 34.1] Sin prueba de inexistencia y sin estar en el inventario, la oficina adiciona de oficio
el ajuar que resulte de la regla. -/
example : ajuarQueSeAdicionaDeOficio false .sinPrueba (euros 6000) = euros 6000 := by decide

/-- [RISD 34.1] Si el ajuar ya figura en el inventario no se adiciona dos veces. -/
example : ajuarQueSeAdicionaDeOficio true .sinPrueba (euros 6000) = 0 := by decide

/-- [RISD 34.1] La prueba fehaciente de inexistencia impide la adición de oficio. -/
example : ajuarQueSeAdicionaDeOficio false .inexistenciaAcreditada (euros 6000) = 0 := by decide

/-- [RISD 23.1.a)] El ajuar se adiciona al caudal hereditario junto con los bienes inventariados y los
adicionados: 200.000 + 6.000 + 40.000 €. -/
example :
    ({ bienesInventariados := euros 200000, ajuar := euros 6000,
       bienesAdicionados := euros 40000 } : Caudal).total = euros 246000 := by decide

/-- [RISD 23.2] Al causahabiente con bienes determinados y una participación del 50 por 100 en el
resto de la masa se le computa la mitad del ajuar: 3.000 € de 6.000 €. -/
example :
    imputacionDelAjuarYAdicionados
      { bienesDeterminadosConExclusionDeLosDemas := true, participaEnElRestoDeLaMasa := true,
        proporcionEnElResto := 5000 } (euros 6000) = euros 3000 := by decide

/-- [RISD 23.2] Al causahabiente con bienes determinados y sin participación en el resto no se le
imputa ajuar alguno. -/
example :
    imputacionDelAjuarYAdicionados
      { bienesDeterminadosConExclusionDeLosDemas := true } (euros 6000) = 0 := by decide

/-- [RISD 23.1.a)] Al causahabiente sin bienes determinados se le imputa el ajuar entero. -/
example : imputacionDelAjuarYAdicionados {} (euros 6000) = euros 6000 := by decide

/-- [RISD 34.3] La base del ajuar no crece con los bienes adicionados: el precepto los excluye
expresamente del caudal sobre el que se aplica el porcentaje. -/
theorem el_ajuar_no_crece_con_los_bienes_adicionados (r : CaudalRelicto) (adicionados : Centimos) :
    baseDelAjuar { r with bienesAdicionados := adicionados } = baseDelAjuar r := by
  rw [la_base_del_ajuar_es_el_inventario, la_base_del_ajuar_es_el_inventario]

/-- [RISD 34.3] Ni con las donaciones acumuladas, que tampoco entran en el caudal relicto a estos
efectos. -/
theorem el_ajuar_no_crece_con_las_donaciones_acumuladas (r : CaudalRelicto)
    (donaciones : Centimos) :
    baseDelAjuar { r with donacionesAcumuladas := donaciones } = baseDelAjuar r := by
  rw [la_base_del_ajuar_es_el_inventario, la_base_del_ajuar_es_el_inventario]

/-- [RISD 34.3] Ni con los seguros sobre la vida, individuales o colectivos: su importe queda fuera de
la base del ajuar. -/
theorem el_ajuar_no_crece_con_los_seguros_de_vida (r : CaudalRelicto) (seguros : Centimos) :
    baseDelAjuar { r with segurosDeVida := seguros } = baseDelAjuar r := by
  rw [la_base_del_ajuar_es_el_inventario, la_base_del_ajuar_es_el_inventario]

/-- [RISD 34.2] Sin declaración superior, el ajuar es siempre el que resulta de la regla del 3 por
100: declarar cero no lo reduce. -/
theorem sin_declaracion_superior_el_ajuar_es_el_de_la_regla (base : Centimos) :
    valorDeclaradoDelAjuar base 0 .sinPrueba = ajuarSegunLaRegla base := by
  unfold valorDeclaradoDelAjuar
  exact maxCentimos_es_el_izquierdo _ _ (Nat.zero_le _)

/-- [RISD 34.2] El valor inferior que se acredita nunca supera el de la regla: la prueba solo puede
bajar el ajuar. -/
theorem el_ajuar_inferior_acreditado_nunca_supera_la_regla (base importe : Centimos) :
    valorDeclaradoDelAjuar base 0 (.valorInferiorAcreditado importe) ≤ ajuarSegunLaRegla base :=
  minCentimos_le_der importe (ajuarSegunLaRegla base)

/-- El máximo de dos importes no crece cuando no crece su primer argumento. -/
theorem maxCentimos_monotono (a a' b : Centimos) (h : a ≤ a') :
    maxCentimos a b ≤ maxCentimos a' b := by
  unfold maxCentimos
  by_cases ha : a ≤ b
  · rw [ite_eq_left ha]
    by_cases ha' : a' ≤ b
    · rw [ite_eq_left ha']; exact Nat.le_refl b
    · rw [ite_eq_right ha']
      exact Nat.le_of_lt (Nat.lt_of_not_ge ha')
  · rw [ite_eq_right ha]
    by_cases ha' : a' ≤ b
    · rw [ite_eq_left ha']
      exact absurd (Nat.lt_of_lt_of_le (Nat.lt_of_not_ge ha) (Nat.le_trans h ha'))
        (Nat.lt_irrefl b)
    · rw [ite_eq_right ha']; exact h

/-- [RISD 34.3] La parte que se entrega al cónyuge sobreviviente crece con el valor catastral de la
vivienda habitual: es el 3 por 100 de ese valor, salvo que se acredite uno superior. -/
theorem la_parte_del_conyuge_crece_con_el_valor_catastral (catastral catastral' : Centimos)
    (a : AcreditacionDelConyuge) (h : catastral ≤ catastral') :
    valorDeLosBienesDelConyuge catastral a ≤ valorDeLosBienesDelConyuge catastral' a := by
  cases a with
  | sinAcreditacion => exact aplicarPuntosBasicos_monotono_en_la_base catastral catastral' 300 h
  | acreditadoSuperior importe =>
    exact maxCentimos_monotono _ _ _
      (aplicarPuntosBasicos_monotono_en_la_base catastral catastral' 300 h)

/-- [RISD 34.3] Y por eso el ajuar neto de los causahabientes no crece con el valor catastral de la
vivienda: cuanto más vale la casa, más se lleva el cónyuge. -/
theorem el_ajuar_neto_no_crece_con_el_valor_catastral (base declarado : Centimos)
    (prueba : PruebaDelAjuar) (catastral catastral' : Centimos) (a : AcreditacionDelConyuge)
    (h : catastral ≤ catastral') :
    ajuarNeto base declarado prueba catastral' a ≤
      ajuarNeto base declarado prueba catastral a := by
  unfold ajuarNeto restarTruncado
  exact Nat.sub_le_sub_left
    (la_parte_del_conyuge_crece_con_el_valor_catastral catastral catastral' a h) _

/-! ## 9. Caudal, participación individual y adquisiciones «inter vivos» (arts. 22 a 24 y 35) -/

/-- [RISD 22] [RISD 24.1] Participación de 100.000 € con 5.000 € de cargas, 3.000 € de deudas y
2.000 € de gastos deducibles: valor neto de 90.000 €. -/
example :
    valorNeto
      { valorDeLosBienes := euros 100000, cargasDeducibles := euros 5000,
        deudasDeducibles := euros 3000, gastosDeducibles := euros 2000 } = euros 90000 := by decide

/-- [RISD 24.1.c)] La parte que disfruta de un beneficio fiscal tampoco se computa: el 50 por 100 de
100.000 € se descuenta además de las cargas, deudas y gastos, y el valor neto baja a 40.000 €. -/
example :
    valorNeto
      { valorDeLosBienes := euros 100000, cargasDeducibles := euros 5000,
        deudasDeducibles := euros 3000, gastosDeducibles := euros 2000,
        proporcionDelBeneficioFiscal := 5000 } = euros 40000 := by decide

/-- [RISD 22] Las deducciones están truncadas: si superan el valor de los bienes, el valor neto es
cero y no un importe negativo. -/
example : valorNeto { valorDeLosBienes := euros 1000, cargasDeducibles := euros 5000 } = 0 := by decide

/-- [RISD 24.1.c)] El descuento del beneficio fiscal es el porcentaje sobre el valor de los bienes: el
25 por 100 de 80.000 €, 20.000 €. -/
example :
    ({ valorDeLosBienes := euros 80000, proporcionDelBeneficioFiscal := 2500 } :
        Participacion).descuentoPorBeneficioFiscal = euros 20000 := by decide

/-- [RISD 24.2] A quien no se le atribuyó el bien gravado no le afecta la deducción de la carga. -/
example : deduccionQueAfectaAlCausahabiente (euros 5000) false = 0 := by decide

/-- [RISD 24.2] A quien sí se le atribuyó, sí. -/
example : deduccionQueAfectaAlCausahabiente (euros 5000) true = euros 5000 := by decide

/-- [RISD 35] Base imponible de la donación: 100.000 € menos 5.000 € de cargas y 3.000 € de deudas
deducibles, 92.000 €. -/
example : valorNetoEnDonacion (euros 100000) (euros 5000) (euros 3000) = euros 92000 := by decide

/-- [RISD 23.3] El Impuesto que satisface el legatario no cambia la base de los demás causahabientes. -/
example : baseDeLosDemasCausahabientes (euros 50000) (euros 3000) = euros 50000 := by decide

/-! ## 10. Acumulación de donaciones entre sí y a la sucesión (arts. 60 y 61) -/

/-- [RISD 60.1] Una donación de 1.080 días antes —tres años de treinta días— se acumula a la actual:
está dentro del plazo. -/
example : (DonacionAcumulable.mk true true 0 1080 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Un día después del plazo de tres años, ya no se acumula. -/
example : ¬ (DonacionAcumulable.mk true true 0 1081 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Donaciones de donantes distintos no se acumulan aunque estén dentro del plazo. -/
example : ¬ (DonacionAcumulable.mk false true 0 100 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Tampoco se acumulan las hechas a donatarios distintos. -/
example : ¬ (DonacionAcumulable.mk true false 0 100 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] El plazo se cuenta desde la fecha de cada una: una donación de 100 días antes se
acumula con otra de 1.180 días, justo en el límite. -/
example : (DonacionAcumulable.mk true true 100 1180 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Un día más y queda fuera. -/
example : ¬ (DonacionAcumulable.mk true true 100 1181 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Una donación posterior a la actual no se acumula: el plazo corre hacia atrás. -/
example : ¬ (DonacionAcumulable.mk true true 200 100 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 61.1] Con el plazo de la ley —cuatro años—, una donación de 1.440 días antes se acumula a
la sucesión. -/
example : SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1440 := by decide

/-- [RISD 61.1] Un día después de los cuatro años ya no se acumula con el plazo de la ley. -/
example : ¬ SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1441 := by decide

/-- [RISD 61.1] Con el plazo del Reglamento —cinco años—, la misma donación sí se acumula: la
fricción entre el art. 61.1 y el art. 30.2 de la Ley 29/1987. -/
example : SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1441
    { aniosDeAcumulacionALaSucesionLosDeLaLey := false } := by decide

/-- [RISD 61.1] [LISD 30.2] La fricción en un caso: una donación de cuatro años y medio antes del
fallecimiento se acumula con el texto del Reglamento y no con el de la ley. -/
example : ¬ SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1600 ∧
    SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1600
      { aniosDeAcumulacionALaSucesionLosDeLaLey := false } := by decide

/-- [RISD 61.1] Una donación hecha el mismo día del fallecimiento se acumula: el plazo de cuatro años
la comprende. -/
example : SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 0 := by decide

/-- [RISD 61.1] Una donación posterior al fallecimiento no se acumula a la sucesión. -/
example : ¬ SeAcumulaALaSucesion Calendario.conFinesDeSemana 100 50 := by decide

/-- [RISD 60.1] [RISD 60.2] Base de la acumulación de dos donaciones de 100.000 € y 50.000 € más la
actual de 20.000 €: 170.000 €. -/
example : baseDeLaAcumulacion [euros 100000, euros 50000] (euros 20000) = euros 170000 := by decide

/-- [RISD 60.1] Sin donaciones anteriores, la base de la acumulación es la de la donación actual. -/
example : baseDeLaAcumulacion [] (euros 20000) = euros 20000 := by decide

/-- [RISD 60.5] La variación posterior del valor no altera lo que se acumula: se computa el valor
comprobado en su día. -/
example : valorDeLaDonacionAcumulada (euros 100000) (euros 130000) = euros 100000 := by decide

/-- [RISD 60.3] [RISD 61.3] Cuota a deducir por las donaciones acumuladas: el tipo medio de 1.166
puntos básicos aplicado a los 100.000 € comprobados en su día, 11.660 €. -/
example : deduccionPorLasCuotasSatisfechas 1166 [euros 100000] = euros 11660 := by decide

/-- [RISD 60.3] Si por las donaciones anteriores no se satisfizo el Impuesto, no hay nada que
deducir. -/
example : deduccionProcedente false 1166 [euros 100000] = 0 := by decide

/-- [RISD 60.1] Si las cuotas satisfechas superan la cuota de la acumulación, la cuota queda en cero. -/
example : cuotaTrasLasCuotasSatisfechas (euros 20000) (euros 35000) = 0 := by decide

/-- [RISD 60.1] Si no la superan, se resta lo satisfecho: 20.000 € menos 5.000 €, 15.000 €. -/
example : cuotaTrasLasCuotasSatisfechas (euros 20000) (euros 5000) = euros 15000 := by decide

/-- [RISD 60.4] Donación de bienes comunes hecha por los dos cónyuges de 100.000 €: si la nueva la
hace uno solo de ellos, solo se acumula su mitad, 50.000 €. -/
example : parteImputableAlConyugeQueDona (euros 100000) 5000 = euros 50000 := by decide

/-- [RISD 60.4] Si la participación del cónyuge que dona es del 25 por 100, se acumulan 25.000 €. -/
example : parteImputableAlConyugeQueDona (euros 100000) 2500 = euros 25000 := by decide

/-- [RISD 61.1] Si lo ingresado por las donaciones supera la liquidación de la sucesión, se devuelve
el exceso: 30.000 € menos 25.000 €, 5.000 €. -/
example : devolucionPorLasDonacionesAcumuladas (euros 30000) (euros 25000) = euros 5000 := by decide

/-- [RISD 61.1] Sin exceso no hay devolución. -/
example : devolucionPorLasDonacionesAcumuladas (euros 20000) (euros 30000) = 0 := by decide

/-- [RISD 61.1] Una donación posterior al fallecimiento del donante no se acumula a su sucesión, por
mucho que el donante y el donatario sean los mismos. -/
theorem la_donacion_posterior_al_fallecimiento_no_se_acumula (cal : Calendario) (donacion sucesion : Dia)
    (c : Criterios) (h : sucesion < donacion) : ¬ SeAcumulaALaSucesion cal donacion sucesion c := by
  rintro ⟨hDesde, -⟩
  exact absurd hDesde (Nat.not_le.mpr h)

/-- [RISD 60.3] [RISD 61.3] La deducción por las cuotas satisfechas nunca supera el valor comprobado
de las donaciones acumuladas: el tipo medio se aplica sobre ellas, no las aumenta. -/
theorem la_deduccion_por_las_cuotas_satisfechas_no_supera_lo_acumulado (tipo : PuntosBasicos)
    (valores : List Centimos) (h : tipo ≤ 10000) :
    deduccionPorLasCuotasSatisfechas tipo valores ≤ sumaCentimos valores :=
  aplicarPuntosBasicos_le_importe _ _ h

/-! ## 11. Desmembración del dominio, consolidación y tipo medio (arts. 46.b y 51) -/

/-- [RISD 46.b)] El tipo medio efectivo es la cuota dividida por la base, en puntos básicos: 765 €
sobre 10.000 € son 765 puntos, el 7,65 por 100. -/
example : tipoMedioEfectivo (euros 765) (euros 10000) = 765 := by decide

/-- [RISD 46.b)] El tipo se expresa con dos decimales exactos: 1 € sobre 3 € son 3.333 puntos básicos,
el 33,33 por 100. -/
example : tipoMedioEfectivo (euros 1) (euros 3) = 3333 := by decide

/-- [RISD 46.b)] Una cuota igual a la base da el 100 por 100. -/
example : tipoMedioEfectivo (euros 100) (euros 100) = 10000 := by decide

/-- [RISD 46.b)] Una base de cero —que el impuesto no contempla— da tipo cero por la división entera
del módulo. -/
example : tipoMedioEfectivo (euros 5) 0 = 0 := by decide

/-- [RISD 51.2] Base liquidable teórica del tipo medio con la lectura adoptada: los 300.000 € del
valor íntegro menos la reducción de 60.000 €, 240.000 €. -/
example : (⟨euros 300000, 3000, euros 60000⟩ : Desmembracion).baseTeorica = euros 240000 := by decide

/-- [RISD 51.2] Con la lectura literal, la base teórica es el valor íntegro sin descontar la
reducción: 300.000 €. -/
example : (⟨euros 300000, 3000, euros 60000⟩ : Desmembracion).baseTeorica
    { laBaseTeoricaDescuentaLaReduccion := false } = euros 300000 := by decide

/-- [RISD 51.2] [RISD 46.b)] El tipo medio de la desmembración con la tarifa de prueba es de 1.166
puntos básicos, el 11,66 por 100. -/
example : (⟨euros 300000, 3000, euros 60000⟩ : Desmembracion).tipoMedioDeGravamen tarifaDePrueba =
    1166 := by decide

/-- [RISD 51.2] Con la base teórica sin reducción, el tipo medio sube a 1.333 puntos básicos: la
bifurcación cambia la liquidación del nudo propietario. -/
example : (⟨euros 300000, 3000, euros 60000⟩ : Desmembracion).tipoMedioDeGravamen tarifaDePrueba
    { laBaseTeoricaDescuentaLaReduccion := false } = 1333 := by decide

/-- [RISD 51.2] La liquidación al nudo propietario: el 11,66 por 100 de 150.000 €, 17.490 €. -/
example : liquidacionDelNudoPropietario tarifaDePrueba ⟨euros 300000, 3000, euros 60000⟩ =
    euros 17490 := by decide

/-- [RISD 51.2] Al extinguirse el usufructo, el primer nudo propietario paga sobre los 90.000 € del
usufructo con el mismo tipo medio, ya agotada la reducción: 10.494 €. -/
example : liquidacionAlExtinguirseElUsufructo tarifaDePrueba ⟨euros 300000, 3000, euros 60000⟩
    (euros 60000) = euros 10494 := by decide

/-- [RISD 51.2] Si la reducción no se agotó —aquí solo se agotaron 0 € de 20.000 €—, el resto minora
la base del usufructo: 7.000.000 de céntimos al 12,85 por 100, 8.995 €. -/
example : liquidacionAlExtinguirseElUsufructo tarifaDePrueba ⟨euros 300000, 3000, euros 20000⟩ 0 =
    899500 := by decide

/-- [RISD 51.3] Al consolidarse el pleno dominio, el nuevo nudo propietario tributa por el valor del
usufructo, 150.000 €, con la escala del título: 10.000 € con la tarifa de prueba. -/
example : liquidacionDelNuevoNudoPropietario tarifaDePrueba ⟨euros 300000, 5000, 0⟩ = euros 10000 := by
  decide

/-- [RISD 51.3] Con un usufructo del 30 por 100 —90.000 €— la tarifa de prueba no gira cuota, porque
no grava hasta 100.000 €: el efecto lo produce la tarifa recibida como parámetro y no el precepto. -/
example : liquidacionDelNuevoNudoPropietario tarifaDePrueba ⟨euros 300000, 3000, 0⟩ = 0 := by decide

/-- [RISD 51.4] Por una causa distinta del plazo o de la muerte se paga la mayor de las dos
liquidaciones: 30.000 € frente a 20.000 €, se pagan 30.000 €. -/
example : liquidacionAlConsolidarseElDominio .otraCausa (euros 30000) (euros 20000) = euros 30000 := by
  decide

/-- [RISD 51.4] Y si la del negocio que extingue el usufructo es la mayor, se paga esa: 30.000 €. -/
example : liquidacionAlConsolidarseElDominio .otraCausa (euros 20000) (euros 30000) = euros 30000 := by
  decide

/-- [RISD 51.4] Por el cumplimiento del plazo se paga la liquidación pendiente y no se compara con
nada: 20.000 € aunque el negocio valga 50.000 €. -/
example : liquidacionAlConsolidarseElDominio .cumplimientoDelPlazo (euros 20000) (euros 50000) =
    euros 20000 := by decide

/-- [RISD 51.4] Si la consolidación se opera en el usufructuario, paga la liquidación del negocio por
el que adquiere la nuda propiedad: 20.000 €. -/
example : consolidacionEnElUsufructuarioONudoPropietario .usufructuario (euros 30000) (euros 20000) =
    euros 20000 := by decide

/-- [RISD 51.4] El tercero que adquiere simultáneamente el usufructo y la nuda propiedad no paga
liquidación por la consolidación: solo las de sus dos adquisiciones. -/
example : consolidacionEnElUsufructuarioONudoPropietario .terceroAdquirenteSimultaneo (euros 30000)
    (euros 20000) = 0 := by decide

/-- [RISD 51.8] El aumento de la nuda propiedad por la extinción del usufructo: de 40.000 € a
100.000 €, 60.000 €. -/
example : aumentoDeLaNudaPropiedad (euros 40000) (euros 100000) = euros 60000 := by decide

/-- [RISD 51.8] Si la nuda propiedad no aumenta —la extinción no le aporta nada—, no hay nada que
liquidar. -/
example : aumentoDeLaNudaPropiedad (euros 100000) (euros 40000) = 0 := by decide

/-- [RISD 51.2] La base liquidable teórica del tipo medio nunca supera el valor íntegro de los bienes:
la reducción del nudo propietario solo puede restar. -/
theorem la_base_teorica_no_supera_el_valor_integro (d : Desmembracion) (c : Criterios) :
    d.baseTeorica c ≤ d.valorTotal := by
  unfold Desmembracion.baseTeorica restarTruncado
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

/-- [RISD 46.b)] Sin cuota no hay tipo medio: el tipo de una liquidación sin cuota tributaria es cero. -/
theorem el_tipo_medio_es_cero_si_la_cuota_es_cero (base : Centimos) :
    tipoMedioEfectivo 0 base = 0 := by
  simp [tipoMedioEfectivo]

/-! ## 12. Plazos de presentación, prórroga y suspensión (arts. 67, 68 y 69) -/

/-- [RISD 67.1.a)] Las adquisiciones por causa de muerte se presentan en seis meses. -/
example : computoDelPlazo .porCausaDeMuerte = { meses := 6 } := by decide

/-- [RISD 67.1.b)] «En los demás supuestos» el plazo es de treinta días hábiles. -/
example : computoDelPlazo .interVivos = { diasHabiles := 30 } := by decide

/-- [RISD 67.1.a)] Seis meses de fecha a fecha con el calendario de prueba: el día 180 está en plazo. -/
example : EnPlazoDePresentacion Calendario.conFinesDeSemana .porCausaDeMuerte 0 180 := by decide

/-- [RISD 67.1.a)] El día 181, fuera de plazo. -/
example : ¬ EnPlazoDePresentacion Calendario.conFinesDeSemana .porCausaDeMuerte 0 181 := by decide

/-- [RISD 67.1.a)] La adquisición del usufructo pendiente del fallecimiento tiene el mismo plazo de
seis meses, aunque la desmembración se hiciera «inter vivos». -/
example :
    EnPlazoDePresentacion Calendario.conFinesDeSemana .usufructoPendienteDelFallecimiento 0 180 := by
  decide

/-- [RISD 67.1.b)] Treinta días hábiles desde el día siguiente al del acto: el día 30 está en plazo. -/
example : EnPlazoDePresentacion Calendario.conFinesDeSemana .interVivos 0 30 := by decide

/-- [RISD 67.1.b)] Al día 45 ya han transcurrido más de treinta días hábiles. -/
example : ¬ EnPlazoDePresentacion Calendario.conFinesDeSemana .interVivos 0 45 := by decide

/-- [RISD 67.1] El día del acto no se cuenta: presentar el mismo día 0 no es estar en plazo. -/
example : ¬ EnPlazoDePresentacion Calendario.conFinesDeSemana .interVivos 0 0 := by decide

/-- [RISD 68.2] [RISD 68.4] La solicitud de prórroga se presenta dentro de los cinco primeros meses:
el día 150 está en plazo. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0 { fecha := 150 } =
    .concedidaExpresamente := by decide

/-- [RISD 68.4] Un día después —el 151— ya es tarde y la prórroga no se concede. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0 { fecha := 151 } = .fueraDePlazo := by
  decide

/-- [RISD 68.5] La solicitud en plazo, denegada y notificada, se deniega. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0
    { fecha := 150, denegadaYNotificada := true } = .denegada := by decide

/-- [RISD 68.3] «Transcurrido un mes desde la presentación de la solicitud sin que se hubiese
notificado acuerdo, se entenderá concedida»: el silencio la concede. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0
    { fecha := 100, mesesSinNotificarAcuerdo := 1 } = .concedidaPorSilencio := by decide

/-- [RISD 68.3] Sin que transcurra el mes no hay silencio que valga: se entiende concedida solo si la
oficina la concede. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0 { fecha := 100 } =
    .concedidaExpresamente := by decide

/-- [RISD 68.1] La prórroga es «por un plazo igual al señalado para su presentación»: seis meses más
seis, doce. -/
example : plazoResultante .concedidaExpresamente {} = { meses := 12 } := by decide

/-- [RISD 68.4] La solicitud fuera de plazo no prorroga nada: siguen siendo seis meses. -/
example : plazoResultante .fueraDePlazo {} = { meses := 6 } := by decide

/-- [RISD 68.5] La denegación notificada amplía el plazo en los días transcurridos hasta la
notificación: seis meses más veinte días. -/
example : plazoResultante .denegada { diasHastaLaNotificacionDeLaDenegacion := 20 } =
    { meses := 6, diasDeAmpliacion := 20 } := by decide

/-- [RISD 68.6] Con prórroga concedida el vencimiento es el de doce meses: el día 360 en el calendario
de prueba. -/
example : vencimientoDelPlazo Calendario.conFinesDeSemana 0 { meses := 12 } = 360 := by decide

/-- [RISD 68.6] Presentar el día 360 es hacerlo en plazo con la prórroga. -/
example : EnPlazoConProrroga Calendario.conFinesDeSemana 0 360 { meses := 12 } := by decide

/-- [RISD 68.6] El día 361 ya es tarde. -/
example : ¬ EnPlazoConProrroga Calendario.conFinesDeSemana 0 361 { meses := 12 } := by decide

/-- [RISD 67.1.a)] Sin prórroga, el día 181 está fuera de plazo aunque con prórroga estuviera dentro. -/
example : ¬ EnPlazoConProrroga Calendario.conFinesDeSemana 0 181 { meses := 6 } := by decide

/-- [RISD 68.5] Denegada y notificada a los veinte días, el plazo vence veinte días después de los
seis meses: el día 200 está en plazo. -/
example : EnPlazoConProrroga Calendario.conFinesDeSemana 0 200
    { meses := 6, diasDeAmpliacion := 20 } := by decide

/-- [RISD 68.6] La prórroga por silencio también lleva aparejada la obligación de intereses de
demora. -/
example : devengaInteresesDeDemora .concedidaPorSilencio = true := by decide

/-- [RISD 68.6] La solicitud fuera de plazo no prorroga nada y no devenga intereses de demora. -/
example : devengaInteresesDeDemora .fueraDePlazo = false := by decide

/-- [RISD 68.6] La denegación notificada tampoco: no hay prórroga concedida. -/
example : devengaInteresesDeDemora .denegada = false := by decide

/-- [RISD 68.7] Finalizado el plazo sin presentar, procede la liquidación provisional: el día 181
frente a un vencimiento en el 180. -/
example : ProcedeLiquidacionProvisional Calendario.conFinesDeSemana 0 { meses := 6 } false 181 := by
  decide

/-- [RISD 68.7] El mismo día del vencimiento todavía no procede. -/
example : ¬ ProcedeLiquidacionProvisional Calendario.conFinesDeSemana 0 { meses := 6 } false 180 := by
  decide

/-- [RISD 68.7] Si se presentaron los documentos, no hay liquidación provisional aunque el plazo esté
vencido. -/
example : ¬ ProcedeLiquidacionProvisional Calendario.conFinesDeSemana 0 { meses := 6 } true 400 := by
  decide

/-- [RISD 69.1] El litigio promovido antes de presentar interrumpe el plazo de presentación. -/
example : efectoDeLaActuacion .demandaDeTestamentaria .antesDePresentar = .interrumpeElPlazo := by
  decide

/-- [RISD 69.2] El promovido después de presentar en plazo suspende la liquidación, no el plazo. -/
example : efectoDeLaActuacion .demandaDeTestamentaria .despuesDePresentarEnPlazo =
    .suspendeLaLiquidacion := by decide

/-- [RISD 69.3] El promovido después de expirar el plazo requiere la presentación y suspende la
liquidación. -/
example : efectoDeLaActuacion .demandaDeTestamentaria .despuesDeExpirarElPlazo =
    .requiereLaPresentacionYSuspendeLaLiquidacion := by decide

/-- [RISD 69.4] El promovido después de practicada la liquidación aplaza el pago. -/
example : efectoDeLaActuacion .procedimientoPenalSobreFalsedad .despuesDePracticadaLaLiquidacion =
    .aplazaElPago := by decide

/-- [RISD 69.5] La apertura de testamento es diligencia de jurisdicción voluntaria: no hay cuestión
litigiosa ni efecto sobre el plazo. -/
example : efectoDeLaActuacion .aperturaDeTestamento .antesDePresentar = .ninguno := by decide

/-- [RISD 69.5] La declaración de herederos sin oposición tampoco es cuestión litigiosa. -/
example : efectoDeLaActuacion .declaracionDeHerederosSinOposicion .despuesDePresentarEnPlazo =
    .ninguno := by decide

/-- [RISD 69.1] [RISD 69.8] Solo son cuestiones litigiosas el litigio de testamentaría y el
procedimiento penal por falsedad. -/
example : esCuestionLitigiosa .demandaDeTestamentaria = true := by decide

/-- [RISD 69.5] La reclamación de deudas contra la testamentaría no lo es mientras no se prevenga el
juicio universal. -/
example : esCuestionLitigiosa .reclamacionDeDeudasContraLaTestamentaria = false := by decide

/-- [RISD 69.1] Firme la resolución el día 100, el plazo se cuenta de nuevo desde el día siguiente, el
101. -/
example : (CuestionLitigiosa.mk 0 100 .sentenciaEnCasoDeOposicion).reinicioDelPlazo = 101 := by
  decide

/-- [RISD 69.9] Con seis meses de inactividad de las partes la Administración puede exigir la
presentación del documento. -/
example : LaAdministracionPuedeExigirLaPresentacion 6 := by decide

/-- [RISD 69.9] Con cinco, todavía no. -/
example : ¬ LaAdministracionPuedeExigirLaPresentacion 5 := by decide

/-- [RISD 68.4] La solicitud presentada fuera de los cinco primeros meses no amplía el plazo: el
vencimiento sigue siendo el de los seis meses del art. 67.1.a). -/
theorem la_solicitud_fuera_de_los_cinco_meses_no_amplia_el_plazo (cal : Calendario)
    (fallecimiento : Dia) (s : SolicitudDeProrroga)
    (h : ¬ DentroDeMeses cal fallecimiento s.fecha mesesParaSolicitarLaProrroga) :
    vencimientoDelPlazo cal fallecimiento
        (plazoResultante (resultadoDeLaProrroga cal fallecimiento s) s) =
      cal.masMeses fallecimiento mesesDelPlazoMortisCausa := by
  rw [la_solicitud_tardia_no_prorroga cal fallecimiento s h]
  rfl

/-- [RISD 68.5] [RISD 68.6] La denegación notificada nunca amplía tanto como la concesión: los días
transcurridos hasta la notificación no llegan a los seis meses de la prórroga. -/
theorem la_denegacion_no_amplia_tanto_como_la_concesion (cal : Calendario) (fallecimiento : Dia)
    (s : SolicitudDeProrroga)
    (hCal : cal.masMeses fallecimiento mesesDelPlazoMortisCausa +
        s.diasHastaLaNotificacionDeLaDenegacion ≤
      cal.masMeses fallecimiento (mesesDelPlazoMortisCausa + mesesDeProrroga)) :
    vencimientoDelPlazo cal fallecimiento (plazoResultante .denegada s) ≤
      vencimientoDelPlazo cal fallecimiento (plazoResultante .concedidaExpresamente s) := by
  simpa [vencimientoDelPlazo, plazoResultante] using hCal

/-! ## 13. Prescripción (art. 48) -/

/-- [RISD 48.1] [LGT 66] Con el criterio adoptado el plazo es el de la Ley General Tributaria: cuatro
años. -/
example : aniosDePrescripcion = 4 := by decide

/-- [RISD 48.1] Con el criterio del texto reglamentario, cinco años. -/
example : aniosDePrescripcion { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false } = 5 := by
  decide

/-- [RISD 48.1] Cuatro años contados desde el fin del plazo de presentación el día 100 vencen el
1.540: el 1.541 ya está prescrito. -/
example : Prescrito Calendario.conFinesDeSemana 1541 { finDelPlazoDePresentacion := 100 } := by decide

/-- [RISD 48.1] El mismo día del vencimiento todavía no. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1540 { finDelPlazoDePresentacion := 100 } := by
  decide

/-- [RISD 48.1] [LGT 66] Con el plazo de cinco años del Reglamento, la liquidación del día 1.541 no
está prescrita: es la fricción de la diferencia de un año. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1541 { finDelPlazoDePresentacion := 100 }
    { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false } := by decide

/-- [RISD 48.2] Si la adquisición consta en documento privado cuya fecha surte efectos frente a
terceros el día 300, el cómputo no empieza hasta entonces: el día 1.541 no está prescrito. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1541
    { finDelPlazoDePresentacion := 100, incorporadaADocumentoPrivado := true,
      eficaciaFrenteATerceros := 300 } := by decide

/-- [RISD 48.2] Y prescribe cuatro años después de ese día 300, el 1.741. -/
example : Prescrito Calendario.conFinesDeSemana 1741
    { finDelPlazoDePresentacion := 100, incorporadaADocumentoPrivado := true,
      eficaciaFrenteATerceros := 300 } := by decide

/-- [RISD 48.3] Presentados los documentos el día 200, el cómputo vuelve a empezar ahí: el día 1.541
no está prescrito. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1541
    { finDelPlazoDePresentacion := 100, presentadosLosDocumentos := true,
      fechaDeLaPresentacion := 200 } := by decide

/-- [RISD 48.3] Y prescribe cuatro años más tarde, el 1.641. -/
example : Prescrito Calendario.conFinesDeSemana 1641
    { finDelPlazoDePresentacion := 100, presentadosLosDocumentos := true,
      fechaDeLaPresentacion := 200 } := by decide

/-- [RISD 48.2] Inicio del cómputo con documento privado: la fecha en que surte efectos frente a
terceros, 300, y no el fin del plazo de presentación. -/
example : (ComputoDeLaPrescripcion.mk 100 0 true 300 false 0).inicioDelDerechoALiquidar = 300 := by
  decide

/-- [RISD 48.1] Sin documento privado, el cómputo empieza el día en que finaliza el plazo de
presentación. -/
example : (ComputoDeLaPrescripcion.mk 100 0 false 300 false 0).inicioDelDerechoALiquidar = 100 := by
  decide

/-- [RISD 48.3] La presentación del art. 64 interrumpe el cómputo: empieza a correr el día de la
presentación, no el del fin del plazo. -/
example : (ComputoDeLaPrescripcion.mk 100 0 false 300 true 250).inicioEfectivo = 250 := by decide

/-- [RISD 48.1] La acción para imponer sanciones se cuenta desde la comisión de la infracción. -/
example : (ComputoDeLaPrescripcion.mk 0 400 false 0 false 0).inicioDeLaAccionSancionadora = 400 := by
  decide

/-- [RISD 48.1] [LGT 66] En el año de diferencia entre los dos plazos está toda la fricción: una
liquidación notificada después de los cuatro años y antes de los cinco está prescrita con el plazo de
la Ley General Tributaria y no con el del Reglamento. -/
theorem la_liquidacion_entre_los_dos_plazos_esta_prescrita_solo_con_el_de_la_lgt
    (cal : Calendario) (inicio hoy : Dia)
    (hEntre : cal.masMeses inicio (12 * aniosDePrescripcionEnLaLeyGeneralTributaria) < hoy)
    (hNoReglamento : hoy ≤ cal.masMeses inicio (12 * aniosDePrescripcionEnElReglamento)) :
    Prescrito cal hoy { finDelPlazoDePresentacion := inicio } ∧
      ¬ Prescrito cal hoy { finDelPlazoDePresentacion := inicio }
        { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false } := by
  constructor
  · exact hEntre
  · exact Nat.not_lt.mpr hNoReglamento

/-- [RISD 48.2] El documento privado cuya fecha surte efectos frente a terceros después de finalizado
el plazo de presentación retrasa el inicio del cómputo: la liquidación prescribe más tarde que con
documento público. -/
theorem el_documento_privado_retrasa_el_inicio_del_computo (p : ComputoDeLaPrescripcion)
    (hPrivado : p.incorporadaADocumentoPrivado = true)
    (hNoPresentado : p.presentadosLosDocumentos = false)
    (hFecha : p.finDelPlazoDePresentacion < p.eficaciaFrenteATerceros) :
    p.finDelPlazoDePresentacion < p.inicioEfectivo := by
  unfold ComputoDeLaPrescripcion.inicioEfectivo
  rw [ite_eq_right (by simp [hNoPresentado])]
  rw [show p.inicioDelDerechoALiquidar = p.eficaciaFrenteATerceros from by
    unfold ComputoDeLaPrescripcion.inicioDelDerechoALiquidar
    rw [ite_eq_left hPrivado]]
  exact hFecha

/-! ## 14. Liquidación encadenada: del ajuar a la cuota -/

/-- [RISD 34.3] Un caudal inventariado de 200.000 € con vivienda habitual de 50.000 € de valor
catastral deja un ajuar neto de 4.500 € para los causahabientes. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 50000) .sinAcreditacion = euros 4500 := by
  decide

/-- [RISD 22] Sumados esos 4.500 € a los 200.000 € inventariados y minorados por 4.500 € de deudas,
la base imponible de la participación queda en 200.000 €. -/
example :
    valorNeto
      { valorDeLosBienes := euros 204500, deudasDeducibles := euros 4500 } = euros 200000 := by
  decide

/-- [RISD 46.b)] La cuota de esa base con la tarifa de prueba —el 20 por 100 de lo que excede de
100.000 €— es de 20.000 €. -/
example : aplicarTarifa tarifaDePrueba (euros 200000) = euros 20000 := by decide

/-- [RISD 46.b)] Y el tipo medio efectivo de esa liquidación es el 10 por 100: la mitad de la base
tributa al 20 por 100. -/
example : tipoMedioEfectivo (aplicarTarifa tarifaDePrueba (euros 200000)) (euros 200000) = 1000 := by
  decide

end LeyEspanola.Pruebas.AdversarialesRISD
