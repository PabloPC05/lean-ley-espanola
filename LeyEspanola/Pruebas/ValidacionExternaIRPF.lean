import LeyEspanola.IRPF.Liquidacion
import LeyEspanola.IRPF.TributacionConjunta

/-!
# Validación externa del IRPF: supuestos prácticos publicados

Este módulo no formaliza preceptos: contrasta las definiciones de `LeyEspanola/IRPF/` y de
`Liquidacion.lean` con **soluciones numéricas publicadas** por la AEAT, por Iberley y por otras
fuentes docentes. Cada caso es un `example ... := by decide` que reproduce la magnitud que la fuente
publica, con su URL en el docstring. Los casos 1 a 26 reproducen cifras publicadas; los casos 27 y 28
comprueban además el encadenamiento de `Liquidacion` de extremo a extremo, el primero con un supuesto
de construcción propia sobre magnitudes normativas y el segundo con el «Ejemplo 1» del Manual de Renta
2024.

Qué se comprueba, por bloques:

1. Rendimientos del trabajo: gastos del art. 19.2.f) (2.000 euros más 3.500 por discapacidad del
   trabajador activo), límite de la letra f) y reducción del art. 20 en sus tres tramos.
2. Arrendamiento de vivienda: reducciones del art. 23.2 del 60, 50 y 90 por ciento.
3. Imputación de rentas inmobiliarias del art. 85: 1,1 por ciento, prorrateo por días y el 2 por
   ciento de los municipios sin revisión catastral.
4. Integración y compensación con el tope del 25 por ciento de los arts. 48 y 49.1.
5. Cuotas íntegras: escalas de los arts. 63, 66, 74 y 76 y reparto del mínimo del art. 56.2.
6. Anualidades por alimentos de los arts. 64 y 75, con la escala aplicada separadamente.
7. Mínimos personales y familiares de los arts. 57 a 61, con el prorrateo de la norma 1.ª.
8. Deducciones: donativos de la Ley 49/2002, maternidad del art. 81 y reducción por tributación
   conjunta del art. 84.
9. Capital mobiliario (art. 26.1), ganancias y pérdidas patrimoniales (arts. 33 y 35), previsión
   social (arts. 51 y 52) y vivienda habitual del régimen transitorio (DT 18.ª).
10. La liquidación de extremo a extremo: las rentas imputadas del art. 85 y las actividades económicas
    de los arts. 27 a 32 en la base imponible general y en la compensación del art. 48, y el prorrateo
    del mínimo de la norma 1.ª del art. 61 tal como lo aplica el flujo.

Veintiocho supuestos y ciento diecisiete comprobaciones, con la solución numérica de la fuente en el
docstring de cada una.

## Cómo leer las diferencias

Los importes se llevan en céntimos con **división entera truncada** (`Tipos.aplicarPB`), mientras que
la AEAT redondea al céntimo más próximo (art. 11 de la Ley 46/1998). Donde el truncamiento cambia el
último céntimo, el `example` afirma **el importe que da el modelo** y el docstring dice cuál publica la
fuente y por qué difieren: son discrepancias de redondeo, no de regla.

Hubo una diferencia que **no** era de redondeo y que esta batería destapó: el caso 6. El ejemplo
oficial de 2024 imputa «2 % (46.200 euros × 90/366) = 227,21», mientras que
`CapitalInmobiliario.prorratearPorDias` dividía siempre entre 365 —`importe * dias / 365`— y daba
227,83. Los 62 céntimos no eran el último dígito: eran el resultado de prorratear un año de 366 días
como si tuviera 365, y llevado al límite hacían que un inmueble poseído todo un bisiesto imputara más
que el porcentaje anual que fija el art. 85.1. La batería afirmaba el importe del modelo y aislaba la
diferencia, que es como se destapó el defecto; hoy el prorrateo usa la duración real del período
(`CapitalInmobiliario.diasDelPeriodo`, 365 o 366) y los cuatro `example` del caso 6 comprueban el
importe publicado, una diferencia de cero céntimos y el tope del 2 por ciento en el año completo.
-/

namespace LeyEspanola.Pruebas.ValidacionExternaIRPF

open LeyEspanola.IRPF

/-- Euros y céntimos a céntimos, como los escribe la fuente. -/
def cts (enteros centimos : Nat) : Centimos := enteros * 100 + centimos

/-! ## 1. Rendimientos del trabajo: arts. 19.2.f) y 20 -/

/-- Caso 1. Trabajador con discapacidad del 33 por ciento, despedido improcedentemente en 2024.
Rendimientos íntegros computables 17.240 euros, cotizaciones 3.600.

La AEAT publica: rendimiento neto previo 13.640; otros gastos del art. 19.2.f) 2.000; gastos por
discapacidad 3.500; **rendimiento neto 8.140**; **reducción del art. 20 de 7.302**; **rendimiento
neto reducido 838**.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 3, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c03-rendimientos-trabajo/caso-practico.html -/
def gastosDiscapacidad : RendimientosTrabajo.GastosDeducibles where
  cotizacionesSeguridadSocial := cts 3600 0
  gradoDiscapacidad := .grado33
  trabajadorActivo := true

/-- [LIRPF 19.2.f] Los 2.000 euros de otros gastos más los 3.500 del incremento por discapacidad del
trabajador activo: 5.500 euros, que es lo que la AEAT resta en el caso 1. -/
example : RendimientosTrabajo.otrosGastosTeoricos gastosDiscapacidad = cts 5500 0 := by decide

/-- Caso 1: el rendimiento neto publicado, 8.140 euros. -/
example : RendimientosTrabajo.rendimientoNeto gastosDiscapacidad (cts 17240 0) = 814000 := by decide

/-- Caso 1: la reducción publicada del art. 20, 7.302 euros. -/
example :
    RendimientosTrabajo.reduccionPorObtencionDeRendimientos gastosDiscapacidad (cts 17240 0)
      (cts 5500 0) = 730200 := by decide

/-- Caso 1: el rendimiento neto reducido publicado, 838 euros. -/
example :
    RendimientosTrabajo.rendimientoNetoTrasReduccion20 gastosDiscapacidad (cts 17240 0)
      (cts 5500 0) = 83800 := by decide

/-- Caso 2. Reducción del art. 20 en el tramo c), con el resto de gastos del art. 19.2: rendimientos
íntegros 21.500, Seguridad Social 1.350, cuotas sindicales 190 y cuotas colegiales 400 con
colegiación obligatoria.

Iberley publica el rendimiento neto a efectos del art. 20 (19.560) y la reducción:
«2.364,34 − [1,14 × (19.560 − 17.673,52)] = 213,75 euros anuales».

**El modelo da 213,76**: un céntimo más, porque `reduccion20` trunca `(exceso × 114) / 100` (2.150,58)
donde la fuente redondea (2.150,59).

Fuente: Iberley, «Caso práctico: reducción del IRPF por obtención de rendimientos del trabajo
(art. 20 LIRPF)»
https://www.iberley.es/practicos/caso-practico-reduccion-irpf-obtencion-rendimientos-trabajo-art-20-lirpf-119725 -/
def gastosConColegiacion : RendimientosTrabajo.GastosDeducibles where
  cotizacionesSeguridadSocial := cts 1350 0
  cuotasSindicales := cts 190 0
  cuotasColegiales := cts 400 0
  colegiacionObligatoria := true

/-- Caso 2: la base de la reducción, 19.560 euros, tal como la publica Iberley. -/
example : RendimientosTrabajo.baseReduccion20 gastosConColegiacion (cts 21500 0) = 1956000 :=
  by decide

/-- Caso 2: la reducción del art. 20. Publicada 213,75; el modelo trunca y da 213,76. -/
example :
    RendimientosTrabajo.reduccionPorObtencionDeRendimientos gastosConColegiacion (cts 21500 0)
      (cts 3000 0) = 21376 := by decide

/-- Caso 3. El requisito de rentas distintas del trabajo del art. 20: la AEAT lo publica como «siempre
que no tengan rentas, excluidas las exentas, distintas de las del trabajo superiores a 6.500 euros».

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 3, «Fase 3ª: Determinación del rendimiento neto
reducido»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c03-rendimientos-trabajo/rendimiento-neto-trabajo-integrar-base-imponible/fase-3-determinacion-rendimiento-neto-reducido.html -/
example : RendimientosTrabajo.reduccion20 (euros 10000) (euros 6500) = euros 7302 := by decide

/-- Caso 3: un céntimo por encima del umbral y la reducción desaparece. -/
example : RendimientosTrabajo.reduccion20 (euros 10000) (euros 6501) = 0 := by decide

/-- Caso 3: el umbral del rendimiento neto, 19.747,50 euros, es excluyente: justo en él no hay
reducción. -/
example : RendimientosTrabajo.reduccion20 (cts 19747 50) 0 = 0 := by decide

/-- Caso 3: un céntimo por debajo del umbral del art. 20 la reducción ya es positiva (2 céntimos). -/
example : RendimientosTrabajo.reduccion20 (cts 19747 49) 0 = 2 := by decide

/-! ## 2. Arrendamiento de vivienda: art. 23.2 en sus tres redacciones -/

/-- Caso 4. El supuesto de tres viviendas del manual de 2024 da tres reducciones publicadas:
(60 % × 2.434,64) = **1.460,78** bajo el primer contrato —anterior al 26 de mayo de 2023—,
(50 % × 4.108,50) = **2.054,25** bajo el segundo y (90 % × 3.287,09) = **2.958,38** en la vivienda de
zona de mercado residencial tensionado alquilada por primera vez.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 4, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c04-rendimientos-capital-inmobiliario/caso-practico.html -/
example : aplicarPB (cts 2434 64) 6000 = cts 1460 78 := by decide

/-- Caso 4: la reducción del 50 por ciento del contrato celebrado tras la Ley 12/2023. -/
example : aplicarPB (cts 4108 50) 5000 = cts 2054 25 := by decide

/-- Caso 4: la reducción del 90 por ciento de la vivienda en zona de mercado residencial tensionado. -/
example : aplicarPB (cts 3287 09) 9000 = cts 2958 38 := by decide

/-- Caso 4: el contrato anterior al 26 de mayo de 2023 se rige por la redacción de la DT 38.ª.1 y su
reducción es del 60 por ciento. -/
def contratoAnteriorALaLey12 : CapitalInmobiliario.ArrendamientoDeVivienda where
  fechaDeCelebracion := ⟨2021, 1, 1⟩
  rentaInicial := cts 1000 0

/-- Caso 4: el contrato posterior se rige por la redacción de la DT 38.ª.2 y su reducción por defecto
es del 50 por ciento. -/
def contratoPosteriorALaLey12 : CapitalInmobiliario.ArrendamientoDeVivienda where
  fechaDeCelebracion := ⟨2023, 8, 15⟩
  rentaInicial := cts 1000 0

/-- Caso 4: vivienda alquilada por primera vez en zona de mercado residencial tensionado, que es la
letra b) del art. 23.2 del texto consolidado (contratos desde el 1 de diciembre de 2026): 90 por
ciento. -/
def contratoZonaTensionada : CapitalInmobiliario.ArrendamientoDeVivienda where
  fechaDeCelebracion := ⟨2027, 1, 1⟩
  rentaInicial := cts 650 0
  primeraVezQueSeAlquila := true
  zonaDeMercadoResidencialTensionado := true

/-- Caso 4: nuevo contrato del mismo arrendador con una rebaja de la renta superior al 5 por ciento en
zona de mercado residencial tensionado, que es la letra a).1.º del art. 23.2 de la redacción de la
DT 38.ª.2 (contratos celebrados entre el 26 de mayo de 2023 y el 30 de noviembre de 2026): 90 por
ciento. -/
def contratoRebajaZonaTensionada : CapitalInmobiliario.ArrendamientoDeVivienda where
  fechaDeCelebracion := ⟨2024, 1, 1⟩
  rentaInicial := cts 650 0
  ultimaRentaDelContratoAnteriorActualizada := cts 800 0
  nuevoContratoDelMismoArrendador := true
  zonaDeMercadoResidencialTensionado := true

/-- Caso 4: 60 por ciento sobre 2.434,64 euros con el contrato anterior a la Ley 12/2023. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda contratoAnteriorALaLey12
      (cts 2434 64) 0 = cts 1460 78 := by decide

/-- Caso 4: 50 por ciento sobre 4.108,50 euros con el contrato posterior. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda contratoPosteriorALaLey12
      (cts 4108 50) 0 = cts 2054 25 := by decide

/-- Caso 4: 90 por ciento sobre 3.287,09 euros por la letra b) del texto consolidado, que es la que
rige un contrato celebrado a partir del 1 de diciembre de 2026. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda contratoZonaTensionada
      (cts 3287 09) 0 = cts 2958 38 := by decide

/-- Caso 4: los mismos 90 por ciento sobre los mismos 3.287,09 euros para un contrato de 2024, que va
por la letra a).1.º de la redacción de la DT 38.ª.2. Es la reducción que publica la AEAT en la vivienda
de Granollers. -/
example :
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda contratoRebajaZonaTensionada
      (cts 3287 09) 0 = cts 2958 38 := by decide

/-- Caso 4: la firma de `reduccionDel2025`, que recibe además la base sobre la que se aplica el
porcentaje, da el mismo importe publicado: el 90 por ciento de 3.287,09 euros son 2.958,38. -/
example :
    CapitalInmobiliario.reduccionDel2025 contratoRebajaZonaTensionada (cts 3287 09) = cts 2958 38 :=
  by decide

/-- Caso 5. El manual de 2025 repite el supuesto con la única novedad del tipo de imputación: la renta
imputada del inmueble de 46.200 euros de valor catastral, poseído 90 días, pasa a
«1,1 % (46.200 euros × (90/365)) = 125,31» y la de la vivienda alquilada a un familiar, de 13.800
euros de valor catastral, a **151,80**.

Fuente: AEAT, Manual práctico de Renta 2025, capítulo 4, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c04-rendimientos-capital-inmobiliario/caso-practico.html -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (euros 13800), diasDePosesionEnElPeriodo := 365 }
      2025 (some 2015) = cts 151 80 := by decide

/-- Caso 5: 125,31 euros publicados frente a 125,30 del modelo, que trunca el producto por el tipo. -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (cts 46200 0), diasDePosesionEnElPeriodo := 90 }
      2025 (some 2015) = cts 125 30 := by decide

/-! ## 3. Imputación de rentas inmobiliarias: el prorrateo por días del art. 85.1 -/

/-- Caso 6. El mismo inmueble, los mismos 90 días, en 2024: el manual de 2024 publica
«2 % (46.200 euros × 90/366) = 227,21» y el modelo da **227,21**, de modo que ahora coincide. El
divisor del prorrateo es la duración del período —366 días en el bisiesto—, que es lo que manda el
art. 85.1 al repartir el valor catastral «de forma proporcional al número de días que corresponda en
cada período impositivo».

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 4, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c04-rendimientos-capital-inmobiliario/caso-practico.html -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (cts 46200 0), diasDePosesionEnElPeriodo := 90 }
      2024 none = cts 227 21 := by decide

/-- Caso 6: la diferencia entre la renta imputada del modelo para 2024 y los 227,21 euros que publica
la AEAT es de cero céntimos: el prorrateo ya no se separa del ejemplo oficial. -/
example :
    CapitalInmobiliario.rentaImputada
        { clase := .urbano, valorCatastral := some (cts 46200 0), diasDePosesionEnElPeriodo := 90 }
        2024 none - cts 227 21 = 0 := by decide

/-- Caso 6: el mismo defecto llevado al límite ya no existe. Un inmueble poseído los 366 días de 2024
imputa 200.000 céntimos sobre 100.000 euros de valor catastral: exactamente el 2 por ciento anual que
fija el art. 85.1, ni un céntimo más. -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (euros 100000), diasDePosesionEnElPeriodo := 366 }
      2024 none = 200000 := by decide

/-- Caso 6: el exceso sobre los 2.000 euros que como máximo admite el art. 85.1 es de cero céntimos:
el año completo no hace crecer la renta imputada por encima de su cuantía legal. -/
example :
    CapitalInmobiliario.rentaImputada
        { clase := .urbano, valorCatastral := some (euros 100000), diasDePosesionEnElPeriodo := 366 }
        2024 none - euros 2000 = 0 := by decide

/-- Caso 7. El 2 por ciento se aplica cuando el municipio no ha revisado los valores catastrales en el
período ni en los diez anteriores: 2 % × 200.000 euros = 4.000 euros en 2026.

Fuente: LIRPF art. 85.1 y DA 55.ª; el módulo lo ilustra en su docstring con el mismo inmueble.
BOE-A-2006-20764, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764 -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (euros 200000), diasDePosesionEnElPeriodo := 365 }
      2026 none = euros 4000 := by decide

/-- Caso 7: el mismo inmueble en 2027, con la escala del texto consolidado: 1,1 % de 100.000 más 1,5 %
de los otros 100.000 = 2.600 euros. -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (euros 200000), diasDePosesionEnElPeriodo := 365 }
      2027 none = euros 2600 := by decide

/-- Caso 7: con revisión catastral de 2020, en 2026 el tipo es el 1,1 por ciento. -/
example :
    CapitalInmobiliario.rentaImputada
      { clase := .urbano, valorCatastral := some (euros 200000), diasDePosesionEnElPeriodo := 365 }
      2026 (some 2020) = euros 2200 := by decide

/-! ## 4. Integración y compensación: el tope del 25 por ciento (arts. 48 y 49.1) -/

/-- Caso 8. Rentas generales de 45.300 euros (trabajo 50.000, actividad −5.000, imputación 300) y un
saldo negativo de ganancias y pérdidas no derivadas de transmisión de 5.100. La AEAT publica el tope
—«11.325 euros (25 por 100 s/45.300)»— y la compensación íntegra de los 5.100.

Fuente: AEAT, Manual práctico de Renta 2025, capítulo 12, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html -/
def saldosGeneralesCaso8 : BaseImponibleYLiquidable.SaldosGenerales :=
  { compartimentoA := eurosInt 45300, compartimentoB := eurosInt (-5100) }

/-- Caso 8: el tope del 25 por ciento publicado, 11.325 euros. -/
example : BaseImponibleYLiquidable.limiteVeinticinco (eurosInt 45300) = euros 11325 := by decide

/-- Caso 8: la compensación publicada del saldo negativo de 2025, 5.100 euros. -/
example : saldosGeneralesCaso8.compensacion = euros 5100 := by decide

/-- Caso 8: la base imponible general sin las partidas de ejercicios anteriores, que es lo que el
modelo puede recibir: 45.300 − 5.100 = 40.200 euros. La AEAT llega a 39.600 porque compensa además
600 euros de 2021, partida que `SaldosGenerales` no admite. -/
example : saldosGeneralesCaso8.baseImponibleGeneral = eurosInt 40200 := by decide

/-- Caso 8: si el saldo negativo del compartimento b) excediera del tope, el modelo solo compensa el
25 por ciento. -/
example : (BaseImponibleYLiquidable.SaldosGenerales.mk (eurosInt 45300) (eurosInt (-20000))).compensacion
    = euros 11325 := by decide

/-- Caso 9. La base del ahorro del mismo supuesto: rendimientos negativos de capital mobiliario de 800
euros y un saldo positivo de ganancias por transmisión de 4.000. La AEAT publica el tope —«1.000 (25
por 100 s/4.000)»— y la compensación de 800.

Fuente: AEAT, Manual práctico de Renta 2025, capítulo 12, «Caso práctico» (misma URL que el caso 8). -/
def saldosAhorroCaso9 : BaseImponibleYLiquidable.SaldosAhorro :=
  { rendimientosCapitalMobiliario := eurosInt (-800), gananciasPerdidasTransmision := eurosInt 4000 }

/-- Caso 9: el tope del 25 por ciento de la base del ahorro, 1.000 euros. -/
example : BaseImponibleYLiquidable.limiteVeinticinco (eurosInt 4000) = euros 1000 := by decide

/-- Caso 9: la compensación de los rendimientos negativos publicada, 800 euros. -/
example : saldosAhorroCaso9.compensacionDeRendimientos = euros 800 := by decide

/-- Caso 9: la base imponible del ahorro sin las pérdidas de ejercicios anteriores: 4.000 − 800 =
3.200 euros. La AEAT llega a 200 porque compensa además 3.000 euros de 2021 y 2022, partidas que
`SaldosAhorro` no admite. -/
example : saldosAhorroCaso9.baseImponible = euros 3200 := by decide

/-! ## 5. Cuotas íntegras: escalas de los arts. 63 y 66 y reparto del mínimo del art. 56.2 -/

/-- Caso 10. Base liquidable general 23.900 euros, base liquidable del ahorro 2.800 y mínimo personal
y familiar 5.550. La AEAT publica la escala general aplicada (2.112,75 + 555 = 2.667,75), la cuota del
mínimo (527,25) y la **cuota íntegra estatal 2.406,50** con el ahorro (2.800 × 9,50 % = 266).

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 15, «Ejemplo práctico: cálculo de las cuotas
íntegras estatal y autonómica»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c15-calculo-impuesto-determinacion-cuotas-integras/ejemplo-practico-calculo-cuotas-integras-autonomica.html -/
example : aplicarEscala CuotaYEscalas.escalaGeneralEstatal (euros 23900) = cts 2667 75 := by decide

/-- Caso 10: la escala aplicada al mínimo, 5.550 al 9,50 por ciento = 527,25. -/
example : aplicarEscala CuotaYEscalas.escalaGeneralEstatal (euros 5550) = cts 527 25 := by decide

/-- Caso 10: la cuota de la base liquidable general estatal, 2.140,50 euros. -/
example : CuotaYEscalas.cuotaIntegraGeneralEstatal (euros 23900) (euros 5550) = cts 2140 50 :=
  by decide

/-- Caso 10: la cuota de la base liquidable del ahorro, 2.800 × 9,50 % = 266 euros. -/
example :
    CuotaYEscalas.cuotaIntegraAhorroEstatal (euros 2800) (euros 5550) (euros 23900) = euros 266 :=
  by decide

/-- Caso 10: la cuota íntegra estatal publicada, 2.406,50 euros. -/
example :
    CuotaYEscalas.cuotaIntegraEstatal { general := euros 23900, ahorro := euros 2800 } (euros 5550) =
      cts 2406 50 := by decide

/-- Caso 11. El reparto del mínimo del art. 56.2 cuando la base liquidable general no lo absorbe
entero: el mínimo forma parte de la base liquidable general por el importe de esta última y de la del
ahorro por el resto, y lo que no cabe en ninguna de las dos no se imputa. El modelo lo hace con
`minimoEnGeneral` y `minimoEnAhorro`, que es el reparto que el Modelo 100 publica en las casillas
[0521] a [0524].

Fuente: LIRPF art. 56.2, BOE-A-2006-20764. -/
example : CuotaYEscalas.minimoEnGeneral (euros 5550) (euros 2000) = euros 2000 := by decide

/-- Caso 11: el resto del mínimo, 5.550 − 2.000 = 3.550, cabe entero en una base del ahorro de 5.000. -/
example : CuotaYEscalas.minimoEnAhorro (euros 5550) (euros 2000) (euros 5000) = euros 3550 :=
  by decide

/-- Caso 11: si la base del ahorro es menor que ese resto, el mínimo se imputa solo hasta ella. -/
example : CuotaYEscalas.minimoEnAhorro (euros 5550) (euros 2000) (euros 1000) = euros 1000 :=
  by decide

/-- Caso 11: con una base general de 5.000 el resto del mínimo es 550 y no se pierde nada. -/
example : CuotaYEscalas.minimoEnAhorro (euros 5550) (euros 5000) (euros 10000) = euros 550 :=
  by decide

/-- Caso 12. La escala del ahorro de los arts. 66.1 y 76 no cambia en los tres primeros tramos desde
2023: 19, 21 y 23 por ciento, cada uno por mitad en las dos cuotas.

Fuente: LIRPF arts. 66.1 y 76, BOE-A-2006-20764. -/
example : aplicarEscala CuotaYEscalas.escalaAhorroEstatal (euros 6000) = euros 570 := by decide

/-- Caso 12: 6.000 al 19 por ciento más 44.000 al 21 por ciento, por mitad: 5.190 euros. -/
example : aplicarEscala CuotaYEscalas.escalaAhorroEstatal (euros 50000) = euros 5190 := by decide

/-- Caso 12: 6.000 al 19, 44.000 al 21 y 150.000 al 23, por mitad: 22.440 euros. -/
example : aplicarEscala CuotaYEscalas.escalaAhorroEstatal (euros 200000) = euros 22440 := by decide

/-- Caso 12: la escala autonómica del ahorro coincide tramo a tramo con la estatal, como publica el
art. 76. -/
example : CuotaYEscalas.escalaAhorroAutonomica = CuotaYEscalas.escalaAhorroEstatal := by decide

/-! ## 6. Anualidades por alimentos: arts. 64 y 75 -/

/-- Escala autonómica de la Comunitat Valenciana que el ejemplo de la AEAT publica en sus tres puntos:
12.000 al 9 por ciento, cuota acumulada de 5.530 hasta 42.000 y 20 por ciento sobre el resto. Los
tramos intermedios no aparecen en el ejemplo y no hacen falta para reproducirlo.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 15, «Ejemplo: Anualidades por alimentos en favor
de los hijos»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c15-calculo-impuesto-determinacion-cuotas-integras/especialidades-determinacion-cuota-integra-estatal-autonomica/anualidades-alimentos-favor-hijos/ejemplo-anualidades-alimentos-favor-hijos.html -/
def escalaValenciana2024 : List TramoEscala :=
  [⟨0, 0, 900⟩, ⟨euros 42000, cts 5530 0, 2000⟩]

/-- Caso 13. Base liquidable general 63.000 euros, anualidades por alimentos de 12.000 satisfechas por
decisión judicial a hijos sin derecho al mínimo por descendientes, base liquidable del ahorro 5.000 y
mínimo personal y familiar 5.550 (autonómico 6.105).

La AEAT publica: cuota general estatal 8.425,75 − 715,35 = **7.710,40**; cuota general autonómica
8.410 − 727,65 = **7.682,35**; ahorro 475 en cada cuota; **cuota íntegra estatal 8.185,40** y **cuota
íntegra autonómica 8.157,35**. -/
def anualidadesCaso13 : CuotaYEscalas.AnualidadesAlimentos :=
  CuotaYEscalas.anualidadesJudiciales (euros 12000)

/-- Caso 13: la escala general aplicada separadamente a las anualidades y al resto, 8.425,75 euros. -/
example :
    aplicarEscala CuotaYEscalas.escalaGeneralEstatal (euros 12000) +
        aplicarEscala CuotaYEscalas.escalaGeneralEstatal (euros 51000) = cts 8425 75 := by decide

/-- Caso 13: la escala general aplicada al mínimo incrementado en 1.980 euros, 7.530 al 9,50 por
ciento = 715,35. -/
example :
    aplicarEscala CuotaYEscalas.escalaGeneralEstatal
      (minCentimos (euros 5550 + CuotaYEscalas.incrementoMinimoAnualidades) (euros 63000)) =
        cts 715 35 := by decide

/-- Caso 13: la cuota general estatal publicada, 7.710,40 euros. -/
example :
    CuotaYEscalas.cuotaIntegraGeneralEstatalConAnualidades anualidadesCaso13 (euros 63000)
      (euros 5550) = cts 7710 40 := by decide

/-- Caso 13: la cuota general autonómica publicada, 7.682,35 euros, con el mínimo autonómico de 6.105
incrementado en 1.980: 8.085 al 9 por ciento = 727,65. -/
example :
    CuotaYEscalas.cuotaIntegraGeneralAutonomicaConAnualidades escalaValenciana2024 anualidadesCaso13
      (euros 63000) (euros 6105) = cts 7682 35 := by decide

/-- Caso 13: la cuota íntegra estatal publicada, 8.185,40 euros. -/
example :
    CuotaYEscalas.cuotaIntegraGeneralEstatalConAnualidades anualidadesCaso13 (euros 63000)
        (euros 5550) +
      CuotaYEscalas.cuotaIntegraAhorroEstatal (euros 5000) (euros 5550) (euros 63000) =
        cts 8185 40 := by decide

/-- Caso 13: la cuota íntegra autonómica publicada, 8.157,35 euros. -/
example :
    CuotaYEscalas.cuotaIntegraGeneralAutonomicaConAnualidades escalaValenciana2024 anualidadesCaso13
        (euros 63000) (euros 6105) +
      CuotaYEscalas.cuotaEscala CuotaYEscalas.escalaAhorroAutonomica (euros 5000)
        (CuotaYEscalas.minimoEnAhorro (euros 6105) (euros 63000) (euros 5000)) =
        cts 8157 35 := by decide

/-- Caso 14. La especialidad del art. 64 solo procede con decisión judicial, sin derecho de los hijos
al mínimo por descendientes y con una anualidad inferior a la base liquidable general; el módulo
además exige importe positivo.

Fuente: LIRPF arts. 64 y 75, BOE-A-2006-20764. -/
example : CuotaYEscalas.procedeAnualidades anualidadesCaso13 (euros 63000) = true := by decide

/-- Caso 14: una anualidad igual a la base liquidable general no entra en la especialidad. -/
example : CuotaYEscalas.procedeAnualidades anualidadesCaso13 (euros 12000) = false := by decide

/-- Caso 14: sin decisión judicial no hay especialidad. -/
example :
    CuotaYEscalas.procedeAnualidades
      (CuotaYEscalas.anualidadesSinDecisionJudicial (euros 12000)) (euros 63000) = false := by decide

/-- Caso 14: si los hijos conservan el mínimo por descendientes, tampoco. -/
example :
    CuotaYEscalas.procedeAnualidades
      (CuotaYEscalas.anualidadesConDerechoAlMinimoPorDescendientes (euros 12000)) (euros 63000) =
        false := by decide

/-! ## 7. Mínimos personales y familiares: arts. 57 a 61 -/

/-- Caso 15. Tributación conjunta del «Ejemplo 1» del Manual de Renta 2024: los tres hijos que declara
`Minimos.hijosDelEjemploDeLaAeat` —el mayor, de 27 años, con un grado de discapacidad acreditado del 33
por 100, que por eso genera el mínimo aunque haya superado los 25; el segundo de 22 años y el tercero de
19—. La AEAT publica el mínimo por descendientes (2.400 + 2.700 + 4.000 = 9.100), el de discapacidad
(3.000) y el **total 17.650** con los 5.550 del contribuyente.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
example : Minimos.minimoPorDescendientes Minimos.hijosDelEjemploDeLaAeat = euros 9100 := by decide

/-- Caso 15: el mínimo por discapacidad del descendiente, 3.000 euros. -/
example :
    Minimos.minimoPorDiscapacidad {} Minimos.hijosDelEjemploDeLaAeat []
      = euros 3000 := by decide

/-- Caso 15: el mínimo personal y familiar de la declaración conjunta, 17.650 euros. -/
example :
    Minimos.minimoPersonalYFamiliar
      { descendientes := Minimos.hijosDelEjemploDeLaAeat, discapacidadDelContribuyente := {} } = euros 17650 :=
  by decide

/-- Caso 16. Declaración individual de los mismos padres: la AEAT publica el mínimo por descendientes
prorrateado por partes iguales (1.200 + 1.350 + 2.000 = 4.550), el de discapacidad también por mitad
(50 % de 3.000 = 1.500) y el **total 11.600**.

Es el prorrateo de la norma 1.ª del art. 61. Aquí se calcula con `Minimos.prorrateo` directamente;
`Minimos.Circunstancias.concurrentes` lo expresa dentro del mínimo personal y familiar y el caso 28 lo
comprueba de extremo a extremo con el flujo de `Liquidacion`. -/
def dosProgenitores : List Minimos.Concurrente :=
  [{ grado := 1, rentasAnuales := euros 20000 }, { grado := 1, rentasAnuales := euros 20000 }]

/-- Caso 16: el mínimo por descendientes prorrateado, 4.550 euros. -/
example :
    (Minimos.prorrateo (Minimos.minimoPorDescendientes Minimos.hijosDelEjemploDeLaAeat) dosProgenitores).headD 0 =
      euros 4550 := by decide

/-- Caso 16: el mínimo por discapacidad prorrateado, 1.500 euros. -/
example :
    (Minimos.prorrateo (Minimos.minimoPorDiscapacidad {} Minimos.hijosDelEjemploDeLaAeat [])
        dosProgenitores).headD 0 = euros 1500 := by decide

/-- Caso 16: el mínimo personal y familiar de la declaración individual, 11.600 euros. -/
example :
    Minimos.minimoDelContribuyente 40 +
        (Minimos.prorrateo (Minimos.minimoPorDescendientes Minimos.hijosDelEjemploDeLaAeat) dosProgenitores).headD 0 +
      (Minimos.prorrateo (Minimos.minimoPorDiscapacidad {} Minimos.hijosDelEjemploDeLaAeat [])
        dosProgenitores).headD 0 = euros 11600 := by decide

/-- Caso 17. Los incrementos por edad del art. 57.2: 5.550 de base, 1.150 desde los 65 años y 1.400 más
desde los 75, que es lo que publica el cuadro de mínimos de la AEAT («+ 1.150 euros anuales, mayor de 65
años»). La frontera es la edad cumplida, la lectura de la AEAT que adopta
`Minimos.Criterios.incrementoDesdeEdadCumplida`: con 65 años al devengo el mínimo ya es 6.700, mientras
que con la lectura literal del «superior a 65 años» seguiría en 5.550 hasta los 66
(`Minimos.edadDelIncremento`).

Fuente: LIRPF arts. 57.1 y 57.2 (BOE-A-2006-20764); AEAT, Manual práctico de Renta 2024, «Cuadro
comparativo de los importes de los mínimos personales y familiares»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/minimo-autonomico-personal-familiar/cuadro-minimos-personales-familiares-estatal-autonomicos.html
y, para la frontera de edad, Manual práctico de Renta 2025, «Mínimo del contribuyente», que aplica los
incrementos a los «contribuyentes de edad igual o superior a 65 años o a 75 años»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html -/
example : Minimos.minimoDelContribuyente 65 = euros 6700 := by decide

/-- Caso 17: con 66 años, 6.700 euros. -/
example : Minimos.minimoDelContribuyente 66 = euros 6700 := by decide

/-- Caso 17: con 76 años, 8.100 euros. -/
example : Minimos.minimoDelContribuyente 76 = euros 8100 := by decide

/-- Caso 18. El ajuste autonómico del art. 56.3: la Comunidad de Madrid aprueba un mínimo del
contribuyente de 5.956,65 euros frente a los 5.550 estatales, de modo que el ajuste que recibe la
definición es 406,65 euros y el mínimo del gravamen autonómico pasa a 5.956,65.

Fuente: LIRPF art. 56.3 y Ley 22/2009, de 18 de diciembre, a la que remite; Decreto Legislativo
1/2010 de la Comunidad de Madrid, art. 38 sexies (importes del mínimo personal y familiar). -/
def ajusteMadrid : Saldo := cts 406 65

/-- Caso 18: con el ajuste de Madrid el mínimo del gravamen autonómico es 5.956,65 euros. -/
example : Minimos.minimoPersonalYFamiliarAutonomico { ajusteAutonomico := ajusteMadrid } =
    cts 5956 65 := by decide

/-- Caso 18: sin ajuste, el mínimo autonómico coincide con el estatal. -/
example : Minimos.minimoPersonalYFamiliarAutonomico {} = euros 5550 := by decide

/-- Caso 18: el ajuste negativo reduce el mínimo y no puede dejarlo por debajo de cero. -/
example : Minimos.minimoPersonalYFamiliarAutonomico { ajusteAutonomico := eurosInt (-9000) } = 0 :=
  by decide

/-! ## 8. Deducciones: donativos, maternidad y tributación conjunta -/

/-- Caso 19. Donativo de 1.000 euros a una entidad de la Ley 49/2002: la AEAT publica 80 por ciento de
los primeros 250 (200) más 40 por ciento de los 750 restantes (300), **500 euros**.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 16, «Ejemplo: deducción por donativos»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c16-deducciones-generales-cuota/deducciones-donativos-otras-aportaciones/donativos-realizados-entidades-incluidas/ejemplo-deduccion-donativos.html -/
example : Deducciones.deduccionDonativoLey49 { importe := euros 1000 } = euros 500 := by decide

/-- Caso 19: los primeros 250 euros van al 80 por ciento. -/
example : Deducciones.deduccionDonativoLey49 { importe := euros 250 } = euros 200 := by decide

/-- Caso 19: el donativo recurrente sube el tramo que excede de 250 euros al 45 por ciento. -/
example :
    Deducciones.deduccionDonativoLey49 { importe := euros 1000, recurrente := true } = cts 537 50 :=
  by decide

/-- Caso 20. Maternidad: mellizos con ocho meses de alta y el mes de los 30 días de cotización. La
AEAT publica «(8 × 100 + 150) × 2 = 1.900» para los mellizos y «(4 × 100 + 150) = 550» para el hijo
mayor, **2.450 en total**, y un incremento de guardería de **166,67** («1.000/12 × 2»).

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 18, caso a) del ejemplo de la deducción por
maternidad
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c18-cuota-liquida-resultante-autoliquidacion/resultado-declaracion/deduccion-maternidad-incremento-adicional-gastos-custodia/ejemplo-deduccion-maternidad-incremento-gastos-custodia/caso-a-alta-ss-posterioridad-nacimiento.html -/
def maternidadMellizo : Deducciones.Maternidad where
  mesesEdad := 10
  mesesConDerecho := 8
  altaPosteriorAlNacimiento := true
  diasCotizados := 30

/-- Caso 20: cada mellizo aporta 800 euros de cuantía mensual más los 150 del mes de cotización. -/
example : Deducciones.deduccionMaternidadTotal maternidadMellizo = euros 950 := by decide

/-- Caso 20: la deducción de los dos mellizos, 1.900 euros. -/
example : Deducciones.deduccionMaternidadTotal maternidadMellizo * 2 = euros 1900 := by decide

/-- Caso 20: el hijo mayor, con cuatro meses, aporta 550 euros. -/
example :
    Deducciones.deduccionMaternidadTotal { maternidadMellizo with mesesConDerecho := 4 } = euros 550 :=
  by decide

/-- Caso 20: el total publicado, 2.450 euros. -/
example :
    Deducciones.deduccionMaternidadTotal maternidadMellizo * 2 +
        Deducciones.deduccionMaternidadTotal { maternidadMellizo with mesesConDerecho := 4 } =
      euros 2450 := by decide

/-- Caso 20: el incremento de guardería de dos meses, 166,66 euros. La AEAT publica 166,67 porque
redondea 1.000/12; el modelo trunca. -/
example :
    Deducciones.incrementoGuarderia
      { maternidadMellizo with mesesCustodia := 2, gastoEfectivoCustodia := euros 2290 } = cts 166 66 :=
  by decide

/-- Caso 21. El resultado de la declaración del caso a): la AEAT publica «1.500 − 2.450 − 166,67 =
−1.116,67». Con el incremento de guardería que da el modelo sale −1.116,66.

Fuente: la misma del caso 20. -/
example :
    ((euros 1500 : Saldo) -
        (Deducciones.deduccionMaternidadTotal maternidadMellizo * 2 +
            Deducciones.deduccionMaternidadTotal { maternidadMellizo with mesesConDerecho := 4 } : Centimos) -
      (Deducciones.incrementoGuarderia
        { maternidadMellizo with mesesCustodia := 2, gastoEfectivoCustodia := euros 2290 } : Centimos)) =
      (-111666 : Saldo) := by decide

/-- Caso 22. La reducción por tributación conjunta del art. 84.2: 3.400 euros para la unidad familiar
de los apartados 1.º y 2.º del art. 82 y 2.150 para la del apartado 1.º del art. 82.2 con hijos.

Fuente: LIRPF arts. 82 y 84.2, BOE-A-2006-20764. -/
example : TributacionConjunta.importeReduccion .primera = euros 3400 := by decide

/-- Caso 22: la modalidad de progenitor con hijos, 2.150 euros. -/
example : TributacionConjunta.importeReduccion .segunda = euros 2150 := by decide

/-- Caso 22: la reducción se aplica a la base imponible general y, si no cabe, al remanente de la del
ahorro. -/
example :
    TributacionConjunta.aplicarReduccion (euros 3400) { general := euros 1000, ahorro := euros 5000 } =
      { general := 0, ahorro := euros 2600 } := by decide

/-! ## 9. Capital mobiliario, ganancias patrimoniales, previsión social y vivienda habitual -/

/-- Caso 23. Capital mobiliario del ahorro: ingresos íntegros de 3.929 euros (cupón de obligaciones 450,
conversión 1.440, dividendos 1.502, intereses 37 y participaciones preferentes 500) y 90 euros de gastos
de administración y depósito. La AEAT publica «Rendimiento neto (3.929 − 90) = **3.839**».

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 5, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/caso-practico.html -/
example :
    CapitalMobiliario.rendimientoNeto .valoresNegociables (cts 3929 0)
      [{ clase := .administracionYDeposito, importe := cts 90 0 }] = 383900 := by decide

/-- Caso 23: los gastos de administración y depósito no se deducen de los rendimientos que no son de
valores negociables: los mismos 90 euros dejan el rendimiento íntegro intacto. -/
example :
    CapitalMobiliario.rendimientoNeto .arrendamientoDeBienesMueblesNegociosOMinas (cts 3929 0)
      [{ clase := .administracionYDeposito, importe := cts 90 0 }] = 392900 := by decide

/-- Caso 23: el arrendamiento de la cafetería es renta general y sus gastos necesarios se deducen:
«Rendimiento neto (15.600 − 4.660) = 10.940». -/
example :
    CapitalMobiliario.rendimientoNeto .arrendamientoDeBienesMueblesNegociosOMinas (cts 15600 0)
      [{ clase := .necesarioParaLaObtencion, importe := cts 4660 0 }] = 1094000 := by decide

/-- Caso 24. Ganancias y pérdidas patrimoniales del supuesto de la AEAT: un fondo de inversión
(15.800 − 15.000) da **800**; un inmueble transmitido por 148.100 con un valor de adquisición de 96.380
da **51.720**; y las preferentes canjeadas (6.560 − 15.500) dan **−8.940**.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 11, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c11-ganancias-perdidas-patrimoniales/caso-practico.html -/
example : Liquidacion.gananciaDeLaTransmision (cts 15800 0) (cts 15000 0) = eurosInt 800 := by decide

/-- Caso 24: el inmueble, con los gastos de la transmisión y de la adquisición ya netos en los dos
valores. -/
example :
    Liquidacion.gananciaDeLaTransmision (cts 148100 0) (cts 96380 0) = eurosInt 51720 := by decide

/-- Caso 24: las participaciones preferentes canjeadas dan una pérdida de 8.940 euros. -/
example :
    Liquidacion.gananciaDeLaTransmision (cts 6560 0) (cts 15500 0) = eurosInt (-8940) := by decide

/-- Caso 24: la ganancia de 82.000 euros de la vivienda habitual reinvertida está exenta y no se integra
en la base imponible. -/
example : GananciasPatrimoniales.importeIntegrable true (eurosInt 82000) = 0 := by decide

/-- Caso 25. Previsión social: la AEAT publica que las aportaciones propias van «dentro del límite
general por aportaciones y contribuciones empresariales de 1.500 euros», que el límite porcentual es «30
% s/55.500 = 16.650» y que con 1.500 de aportación propia y 2.500 de contribución empresarial la
reducción aplicable es **4.000**.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 13, «Caso práctico»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c13-determinacion-renta-contribuyente-sujeta-gravamen/caso-practico.html -/
def aportacionesCaso25 : BaseImponibleYLiquidable.AportacionesPrevisionSocial where
  aportacionesPropias := euros 1500
  contribucionEmpresarial := ⟨euros 2500, 0⟩

/-- Caso 25: el 30 por ciento de 55.500 es 16.650, de modo que el límite es el general de 1.500. -/
example : BaseImponibleYLiquidable.limiteRendimientosArt52 (eurosInt 55500) 0 = euros 1500 := by decide

/-- Caso 25: con la contribución empresarial de 2.500 el límite sube a 1.500 + 2.500 = 4.000 euros. -/
example :
    BaseImponibleYLiquidable.limiteArt52 (eurosInt 55500) 0 aportacionesCaso25 = euros 4000 :=
  by decide

/-- Caso 25: la reducción aplicable publicada, 4.000 euros. -/
example :
    BaseImponibleYLiquidable.reduccionPrevisionSocial (eurosInt 55500) 0 aportacionesCaso25 =
      euros 4000 := by decide

/-- Caso 25: los incrementos del art. 52.1 nunca pasan del tope conjunto de 8.500 euros. -/
example :
    BaseImponibleYLiquidable.incrementosArt52
      { aportacionesAutonomo := euros 20000, contribucionEmpresarial := ⟨euros 20000, 0⟩ } =
        euros 8500 := by decide

/-- Caso 26. Deducción por inversión en vivienda habitual del régimen transitorio: 7.500 euros
satisfechos dan **1.125** (15 por ciento), y la base máxima de 9.040 euros limita la deducción a
**1.356**.

Fuente: AEAT, Manual práctico de Renta 2024, «Cantidades satisfechas con derecho a deducción y base
máxima deducible»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c16-deducciones-generales-cuota/deduccion-inversion-vivienda-habitual-regimen-transitorio/modalidades-deduccion/adquisicion-construc-rehabilitacion-ampliacion-vivienda-habitual/cantidades-satisfechas-derecho-deduccion-base-deducible.html -/
example : Deducciones.deduccionViviendaTotal { importeSatisfecho := euros 7500 } = euros 1125 :=
  by decide

/-- Caso 26: por encima de 9.040 euros la deducción se corta en 1.356. -/
example : Deducciones.deduccionViviendaTotal { importeSatisfecho := euros 20000 } = euros 1356 :=
  by decide

/-- Caso 26: la deducción se reparte por mitad entre las dos cuotas. -/
example : Deducciones.deduccionViviendaEstatal { importeSatisfecho := euros 7500 } = cts 562 50 :=
  by decide

/-! ## 10. La liquidación de extremo a extremo: rentas imputadas, actividades económicas y el
prorrateo del mínimo del art. 61 norma 1.ª -/

/-- Caso 27. Un piso vacío de 30.939,50 euros de valor catastral en un municipio sin revisión
catastral, poseído todo 2025: el art. 85.1 imputa el 2 por ciento, **618,79 euros**. Es una de las dos
rentas que el flujo de `Liquidacion` no podía recibir, porque `Datos` no tenía campo donde ponerla, y
se comprueba aquí que llega hasta la base imponible general y que ensancha el tope de compensación del
art. 48.

Es un supuesto de construcción propia —no reproduce una liquidación publicada— armado con las
magnitudes normativas: el 2 por ciento del art. 85.1 para el municipio sin revisión, los 5.000 euros
de rendimiento neto de una actividad económica de los arts. 27 a 32 y una pérdida de 4.000 euros no
derivada de una transmisión.

Fuente: LIRPF arts. 45, 48.a) y 85.1, BOE-A-2006-20764 -/
def pisoVacioCaso27 : CapitalInmobiliario.Inmueble where
  clase := .urbano
  valorCatastral := some (cts 30939 50)
  diasDePosesionEnElPeriodo := 365

/-- Caso 27: el contribuyente del piso vacío y la actividad económica, con la pérdida patrimonial en el
compartimento b). La imputación se pide a `CapitalInmobiliario.rentaImputadaConjunta`, que es lo que el
campo `imputacionesInmobiliarias` documenta. -/
def conImputacionYActividad : Liquidacion.Datos where
  imputacionesInmobiliarias := CapitalInmobiliario.rentaImputadaConjunta [pisoVacioCaso27] 2025 none
  actividadesEconomicas := eurosInt 5000
  gananciaSinTransmision := eurosInt (-4000)
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 1200 }

/-- Caso 27: los 618,79 euros de renta imputada que el art. 85.1 calcula para el piso vacío. -/
example : CapitalInmobiliario.rentaImputadaConjunta [pisoVacioCaso27] 2025 none = cts 618 79 :=
  by decide

/-- Caso 27: el campo nuevo del `Datos` recibe esa renta imputada. -/
example : conImputacionYActividad.imputacionesInmobiliarias = cts 618 79 := by decide

/-- Caso 27: el campo nuevo de las actividades económicas recibe el rendimiento neto. -/
example : conImputacionYActividad.actividadesEconomicas = eurosInt 5000 := by decide

/-- Caso 27: [LIRPF 45] [LIRPF 48.a)] Las dos rentas nuevas son renta general y se integran sin
limitación en el compartimento a): 618,79 + 5.000 = 5.618,79 euros. -/
example : (Liquidacion.saldosGenerales conImputacionYActividad).compartimentoA = cts 5618 79 :=
  by decide

/-- Caso 27: la base imponible general las incluye: 5.618,79 − 1.404,69 de compensación. -/
example : (Liquidacion.baseImponible conImputacionYActividad).general = cts 4214 10 := by decide

/-- Caso 27: la base liquidable general es la misma, porque el supuesto no tiene reducciones del
art. 50. -/
example : (Liquidacion.baseLiquidable conImputacionYActividad).general = cts 4214 10 := by decide

/-- Caso 27: [LIRPF 48] La compensación del compartimento b) se limita al 25 por ciento del saldo
positivo de a), 1.404,69 euros, y no a los 1.250 que saldrían sin la imputación. -/
example : (Liquidacion.saldosGenerales conImputacionYActividad).compensacion = cts 1404 69 :=
  by decide

/-- Caso 27: [LIRPF 48] El tope que se aplica es exactamente el 25 por ciento del compartimento a), que
es el que las rentas nuevas han ensanchado. -/
example : (Liquidacion.saldosGenerales conImputacionYActividad).compensacion =
    BaseImponibleYLiquidable.limiteVeinticinco
      (Liquidacion.saldosGenerales conImputacionYActividad).compartimentoA := by decide

/-- Caso 27: sin la imputación el tope baja a 1.250 euros y sin la actividad a 154,69: cada una de las
dos rentas nuevas cuenta por separado, que es lo que distingue la integración del art. 48 de una suma
de importes. -/
example :
    (Liquidacion.saldosGenerales
      { conImputacionYActividad with imputacionesInmobiliarias := 0 }).compensacion = euros 1250 :=
  by decide

example :
    (Liquidacion.saldosGenerales
      { conImputacionYActividad with actividadesEconomicas := 0 }).compensacion = cts 154 69 :=
  by decide

/-- Caso 27: la liquidación completa lleva las dos rentas y la base a su resumen. -/
example : (Liquidacion.liquidacion conImputacionYActividad).imputacionesInmobiliarias = cts 618 79 :=
  by decide

example : (Liquidacion.liquidacion conImputacionYActividad).actividadesEconomicas = eurosInt 5000 :=
  by decide

example : (Liquidacion.liquidacion conImputacionYActividad).baseImponible.general = cts 4214 10 :=
  by decide

/-- Caso 28. El «Ejemplo 1» del Manual de Renta 2024, con los hijos y los concurrentes que ya declara
`Minimos.hijosDelEjemploDeLaAeat` y `Minimos.concurrentesDelEjemploDeLaAeat`, en tributación individual de
cada cónyuge: tres descendientes que generan 2.400 + 2.700 + 4.000 = 9.100 euros de mínimo por
descendientes, un grado de discapacidad del 33 por ciento del mayor que añade 3.000 y los 5.550 del
contribuyente. El art. 61 norma 1.ª reparte los mínimos por descendientes y por discapacidad entre los dos
progenitores, de modo que cada uno aplica 5.550 + 4.550 + 1.500 = **11.600 euros** y no los **17.650** de
la declaración conjunta.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
def conDosProgenitores : Liquidacion.Datos where
  trabajoIntegro := euros 30000
  trabajoGastos := { cotizacionesSeguridadSocial := euros 2000, cuotasSindicales := euros 200 }
  circunstancias :=
    { descendientes := Minimos.hijosDelEjemploDeLaAeat
      concurrentes := Minimos.concurrentesDelEjemploDeLaAeat }
  escalas := { general := CuotaYEscalas.escalaGeneralEstatal }
  minoraciones := { retencionesEIngresosACuenta := euros 6000 }

/-- Caso 28: [LIRPF 58] [LIRPF 61] El mínimo por descendientes que aplica cada progenitor es la mitad
del de la declaración conjunta: 9.100 / 2 = 4.550 euros, que son 1.200 + 1.350 + 2.000. -/
example : Minimos.Circunstancias.minimoDescendientes conDosProgenitores.circunstancias =
    euros 4550 := by decide

/-- Caso 28: [LIRPF 60] [LIRPF 61] El mínimo por discapacidad del hijo mayor también se reparte: la
mitad de 3.000 son 1.500 euros. -/
example : Minimos.Circunstancias.minimoDiscapacidad conDosProgenitores.circunstancias = euros 1500 :=
  by decide

/-- Caso 28: [LIRPF 56.3] [LIRPF 61] El mínimo personal y familiar que usa el flujo es 11.600 euros:
5.550 del contribuyente más 4.550 de descendientes más 1.500 de discapacidad. -/
example : Liquidacion.minimo conDosProgenitores = euros 11600 := by decide

/-- Caso 28: el mínimo que llega a la liquidación completa es el prorrateado, 11.600 euros. -/
example : (Liquidacion.liquidacion conDosProgenitores).minimo = euros 11600 := by decide

/-- Caso 28: [LIRPF 56.3] El mínimo del gravamen autonómico coincide, porque el supuesto no declara
ajuste de la comunidad. -/
example : (Liquidacion.liquidacion conDosProgenitores).minimoAutonomico = euros 11600 := by decide

/-- Caso 28: [LIRPF 56.2] Con una base liquidable general de 25.800 euros, todo el mínimo prorrateado se
imputa a la base general y nada a la del ahorro. -/
example : CuotaYEscalas.minimoEnGeneral (Liquidacion.minimo conDosProgenitores)
    (partePositiva (Liquidacion.baseLiquidable conDosProgenitores).general) = euros 11600 := by decide

example : CuotaYEscalas.minimoEnAhorro (Liquidacion.minimo conDosProgenitores)
    (partePositiva (Liquidacion.baseLiquidable conDosProgenitores).general)
    (Liquidacion.baseLiquidable conDosProgenitores).ahorro = 0 := by decide

/-- Caso 28: sin los concurrentes declarados —el valor por defecto de `Circunstancias`— el mismo
contribuyente aplicaría el mínimo íntegro de la declaración conjunta, 17.650 euros: el reparto de la
norma 1.ª rebaja 6.050 euros lo que el flujo resta de la cuota. -/
example : Liquidacion.minimo
    { conDosProgenitores with
      circunstancias := { descendientes := Minimos.hijosDelEjemploDeLaAeat } } =
      euros 17650 := by decide

/-- Caso 28: el mínimo del flujo es estrictamente menor con el prorrateo que sin él. -/
example : Liquidacion.minimo conDosProgenitores <
    Liquidacion.minimo
      { conDosProgenitores with
        circunstancias := { descendientes := Minimos.hijosDelEjemploDeLaAeat } } :=
  by decide

end LeyEspanola.Pruebas.ValidacionExternaIRPF
