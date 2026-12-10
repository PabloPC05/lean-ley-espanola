import LeyEspanola.IRPF.Liquidacion

/-!
# AEAT: las casillas del modelo 100 y su proyección desde la liquidación del IRPF

Este módulo no formaliza preceptos nuevos: pone número a lo que `LeyEspanola/IRPF/` ya calcula. La
declaración del Impuesto sobre la Renta de las Personas Físicas se presenta en el modelo 100, cuyas
casillas son las de Renta Web, y una formalización que se queda en «base liquidable general» sin decir
que eso es la casilla `[0505]` no permite contrastar el cálculo con la declaración que el contribuyente
firma. Aquí se declara la estructura `Modelo100` con las casillas numeradas y la función
`aModelo100 : Liquidacion.Datos → Liquidacion.Criterios → Modelo100`, que llena cada casilla con la
definición del módulo de `LeyEspanola/IRPF/` que la calcula.

Los números y las descripciones de las casillas son los del **diccionario del modelo 100 del ejercicio
2025** que publica la AEAT para el diseño de registro
(`https://sede.agenciatributaria.gob.es/static_files/Sede/Disenyo_registro/DR_100_199/diccionarioXSD_2025.properties`,
actualizado el 13-05-2026, y el formulario `D-100` del anexo I de la orden de aprobación del modelo,
sometido a audiencia el 27-01-2026). Cada campo cita su casilla y el precepto de la LIRPF
(BOE-A-2006-20764) que la llena.

## Qué se formaliza

Por bloques, y con la casilla de cada importe:

1. **Rendimientos del trabajo**, `[0003]` a `[0025]`: las retribuciones dinerarias y en especie, las
   contribuciones a planes de pensiones, las reducciones del art. 18 y los gastos del art. 19.2
   (`RendimientosTrabajo.gastosLetrasABC`, `gastosLetraE`, `otrosGastos`), con la reducción del art. 20
   en `[0023]` y el rendimiento neto reducido en `[0025]`.
2. **Rendimientos del capital mobiliario**, `[0027]` a `[0041]` y `[0060]`: los ingresos íntegros de los
   apartados 1 a 3 del art. 25 en `[0036]`, los gastos del art. 26.1 en `[0037]` y el reparto del art. 46
   entre la base del ahorro (`[0041]`) y la general (`[0060]`).
3. **Rendimientos del capital inmobiliario**, `[0089]` y `[0102]` a `[0156]`: los ingresos del art. 22.2, los
   gastos del art. 23.1 repartidos por concepto, la reducción del art. 23.2 en `[0150]` y el rendimiento
   neto reducido en `[0154]`.
4. **Bases imponibles** `[0435]` (general) y `[0460]` (ahorro); **bases liquidables** `[0500]`, `[0505]` y
   `[0510]`.
5. **Mínimo personal y familiar**: `[0519]` estatal y `[0520]` autonómico, con el reparto del art. 56.2
   entre las dos bases en `[0521]` a `[0524]`.
6. **Cuotas íntegras**: la escala aplicada a cada base en `[0528]` a `[0541]`, y los arts. 62 y 73 en
   `[0545]` y `[0546]`.
7. **Cuotas líquidas**: arts. 67 y 77 en `[0570]` y `[0571]`, las cuotas incrementadas `[0585]` y `[0586]`
   y su total `[0587]`, las deducciones de las letras a) y b) del art. 79 en `[0588]` a `[0590]`, las
   retenciones no practicadas del art. 99.5 en `[0591]` y la cuota resultante de la autoliquidación en
   `[0595]`.
8. **Retenciones y pagos a cuenta**, `[0592]` a `[0606]`, con el total en `[0609]`.
9. **Cuota diferencial** `[0610]`, las deducciones de los arts. 81 y 81 bis en `[0611]` a `[0669]`,
   **resultado de la declaración** `[0670]` y el resto a ingresar o a devolver `[0695]`.

La estructura es plana, como el formulario: un campo por casilla, con el número en el nombre. En las
casillas de importe, las que el esquema oficial declara `N102` —las que admiten signo— se tipan `Saldo` y
las que declara `P102`, `Centimos`. Con esa regla hay tres excepciones, dichas aquí: `[0011]` y `[0012]`
son `Centimos` aunque el esquema las declare `N102`, porque sus sumandos son importes no negativos y la
resta se trunca en cero; y `[0505]` es `Centimos` porque los arts. 63.1.1.º y 74.1.1.º solo gravan la base
efectiva y `Liquidacion.bases` ya trunca la base liquidable general en cero.

Las casillas que no son de importe se tipan por su naturaleza, no por el código del esquema: `[0100]` es
`Bool` porque el esquema la declara `LGC` —una marca, no un importe— y `[0101]` es un número de días
(`Nat`) porque la declara `P030`, positivo de tres dígitos sin decimales. Y donde el esquema usa el mismo
número para dos campos distintos —`[0598]` es `RET3` y `CRETING`, y `[0695]` es `TCPP112` y `TCNN112`— el
módulo deja un solo campo por número: `[0695]` se tipa `Saldo` porque recoge la versión positiva del resto
a ingresar de `TCPP112` y la negativa del resto cuya devolución se solicita de `TCNN112`.

No están todas las casillas del formulario: están las que llevan un importe que la liquidación usa, más
las dos que el esquema no tipa como importe —`[0100]`, que es una marca, y `[0101]`, que cuenta días— y que
se declaran con el tipo que les corresponde. Las que solo identifican o describen el bien o la renta
—referencia catastral, fechas de adquisición y transmisión, porcentajes de titularidad y de usufructo, clave
de situación, NIF del arrendatario— no tienen regla aritmética que comprobar y quedan fuera. Tampoco
`[0061]` a `[0088]` ni `[0118]` a `[0147]`, que son el detalle por inmueble y por concepto de los importes
que sí se consignan en `[0102]` a `[0156]`: el modelo 100 repite el bloque de gastos una vez por cada
inmueble, y la proyección lo da ya sumado, que es lo que necesita el cálculo de la cuota. Y `[0060]`, que el
formulario coloca al principio del bloque inmobiliario, no es una casilla de ese bloque: es la suma de
los rendimientos del capital mobiliario que van a la base imponible general, y así se documenta.

## Lo que la proyección no puede llenar

`Liquidacion` encadena los arts. 15 a 79: rentas, bases, mínimos, cuotas íntegras, cuotas líquidas, cuota
diferencial. Todo lo que la declaración pide y queda fuera de esos artículos se declara aquí como campo
con valor cero en la proyección, y se explica por qué:

Simplificación: las dos reducciones de las casillas `[0057]` y `[0058]` no se proyectan. `[0057]` es la
reducción de los rendimientos acogidos al régimen fiscal del acontecimiento «XXXVII Copa América
Barcelona» y `[0058]` la de los rendimientos de actividades artísticas obtenidos de manera excepcional;
`Liquidacion.Datos` no tiene campo para ninguna de las dos, de modo que restan cero en `[0025]` y en
`[0012]`. Las dos casillas se declaran en la estructura para que las fórmulas oficiales se lean enteras.
Caso: un rendimiento íntegro del trabajo de 60.000 € del que 6.000 € son el exceso sobre el 130 por
ciento de la media de los tres ejercicios anteriores, tiene `[0058]` = 1.800 € —el 30 por ciento de ese
exceso— y `[0012]` = 58.200 €; con la proyección, `[0012]` = 60.000 € y la base imponible general es
1.800 € mayor.
Fuente: diccionario del modelo 100, campos `TPRART` (`[0058]`) y `TPRAME` (`[0057]`), y sus fórmulas
`[0012] = … - [0058]` y `[0025] = [0022] - [0057] - [0023]`; LIRPF DA 60.ª y DF 36.ª de la Ley 31/2022, de
23 de diciembre, de PGE para 2023.

Simplificación: el modelo declara una fila por inmueble en `[0089]` —la renta imputada de cada inmueble
urbano no arrendado—, y esta estructura es plana, así que `[0089]` y su suma `[0155]` llevan las dos la
renta imputada del conjunto que calcula `Liquidacion.imputacionesArt85`, que es la regla única de
`CapitalInmobiliario.rentaImputadaConjunta` (la escala se aplica a la suma de los valores catastrales). La
renta se integra además en el compartimento a) de la base imponible general por el art. 48.a), así que
también entra en `[0435]`.
Caso: dos pisos urbanos no arrendados de 60.000 € de valor catastral con la redacción del art. 85.1 con
efectos desde 2027: `[0155]` y `[0089]` consignan los 1.400 € de la escala aplicada a la suma, frente a los
1.320 € que daría aplicarla inmueble a inmueble; con un solo piso las dos lecturas coinciden en 660 €.
Fuente: LIRPF art. 85.1 y 85.2 y art. 48.a) (BOE-A-2006-20764) y el diccionario del modelo 100, campos
`C_RII` (`[0089]`) e `IRIM` (`[0155]`, «suma de las casillas [0089]»).

Simplificación: `Liquidacion.Datos.capitalMobiliarioIntegros` es un importe único y el modelo 100 lo
reparte entre nueve conceptos, `[0027]` a `[0035]`. La proyección lo consigna solo en el total `[0036]` y
deja los conceptos a cero. El desglose no interviene en ningún cálculo de la cuota: es una obligación de
cumplimentación de la declaración, no del gravamen.
Caso: 1.000 € de dividendos dan `[0036]` = 1.000 € y `[0029]` = 0; la cuota es la misma que si el importe
se hubiera consignado en `[0029]`.
Fuente: diccionario del modelo 100, campos `B11` a `B1II` (`[0027]`–`[0036]`).

Simplificación: `CapitalInmobiliario.Gasto` declara los gastos del art. 23.1 con condición propia —los
del número 1.º del apartado 1.a), los tributos, los saldos de dudoso cobro, los servicios personales de
terceros y las dos amortizaciones— y no los cinco conceptos sin condición. La proyección deja por eso a
cero `[0109]` gastos de comunidad, `[0110]` formalización del contrato, `[0111]` defensa jurídica,
`[0113]` servicios y suministros y `[0114]` primas de seguro.
Caso: 600 € de gastos de comunidad de un piso alquilado no aparecen en `[0109]`; el rendimiento neto de
`[0149]` tampoco los resta, porque `CapitalInmobiliario.rendimientoNetoDel23punto1` solo admite las
listas de `Gasto` que el módulo declara.
Fuente: LIRPF art. 23.1.a.2.º (BOE-A-2006-20764), que enumera esos gastos como deducibles «que no tengan
el carácter de sancionadores», y el diccionario del modelo 100, campos `[0109]` a `[0114]`.

Simplificación: las deducciones que minoran la cuota resultante y las deducciones de la cuota diferencial
—`[0414]` por obtención de rendimientos del trabajo y `[0611]` a `[0669]`, de los arts. 81, 81 bis y
disposiciones adicionales— no tienen equivalente en `Liquidacion`, que se detiene en el art. 79. La
proyección las deja a cero, de modo que `[0595]` es la cuota líquida total minorada solo en las
deducciones del art. 79 y `[0670]` coincide con `[0610]`.
Caso: una contribuyente con 1.200 € de deducción por maternidad (`[0611]`) en una declaración con
`[0610]` = 0 tiene `[0670]` = −1.200 €, que se le devuelven; con la proyección, `[0670]` = 0 y no se le
devuelve nada.
Fuente: diccionario del modelo 100, campos `CLDED2` (`[0414]`), `MATER`, `DAFAS1` a `DAFAS5`,
`ABONO` a `ABONO5` (`[0611]`–`[0664]`) y el formulario D-100, página de «Resultado de la declaración».

Simplificación: las casillas `[0568]`, `[0569]`, `[0572]` a `[0584]` y `[0504]` —incrementos de las cuotas
líquidas por pérdida del derecho a deducciones de ejercicios anteriores, sus intereses de demora y la
regularización del abono anticipado por nacimiento o adopción— responden a rectificaciones de la propia
declaración y no a la liquidación del ejercicio. La proyección las deja a cero, de modo que `[0585]`
coincide con `[0570]` y `[0586]` con `[0571]`.
Caso: quien perdió en 2025 el derecho a una deducción de 2021 consigna el importe y los intereses en
`[0572]` a `[0576]`, y `[0585]` supera a `[0570]`; en la proyección no hay tal diferencia.
Fuente: diccionario del modelo 100, campos `CLEIN` (`[0585]`), `CLAIN` (`[0586]`) y las fórmulas que
publica en su descripción: `[0585] = [0570] + [0568] + [0582] + [0572] + [0573] + [0574] + [0576]` y
`[0586] = [0571] + [0569] + [0583] + [0577] + [0578] + [0579] + [0581] + [0504]`.

Simplificación: el modelo 100 pide desglosar las retenciones e ingresos a cuenta por la fuente de la renta
—`[0596]` trabajo, `[0597]` capital mobiliario, `[0598]` arrendamientos de inmuebles urbanos, `[0599]`
actividades económicas y `[0603]` ganancias patrimoniales, aparte de las atribuidas por las entidades en
atribución de rentas en `[0592]` a `[0594]` y `[0600]` y de los pagos fraccionados de `[0604]`— y
`Liquidacion.MinoracionesCuotaDiferencial.retencionesEIngresosACuenta` es un agregado de la letra e) del
art. 79.1. La proyección consigna el agregado en `[0596]` y deja el resto a cero, de modo que el total
`[0609]` sí es el correcto.
Caso: un asalariado con 6.000 € retenidos del trabajo y 500 € del alquiler de un local: la declaración
lleva 6.000 en `[0596]` y 500 en `[0598]`; la proyección pone 6.500 en `[0596]` y 0 en `[0598]`. La cuota
diferencial `[0610]` es la misma, porque solo se resta el total.
Fuente: diccionario del modelo 100, campos `RET10` y siguientes y la fórmula de `PAGOS` (`[0609]` =
suma de `[0592]` + `[0593]` + `[0594]` + `[0596]` a `[0606]`).

Fricción: la casilla que el formulario rotula como «cuota líquida» no es una sola. `[0585]` es la cuota
líquida **estatal incrementada** y `[0586]` la autonómica; la cuota líquida total incrementada es
`[0587] = [0585] + [0586]`, y la suma de las cuotas líquidas sin incrementar, `[0570] + [0571]`, es la
cuota líquida total del art. 79, que no tiene casilla propia. Quien lea `[0585]` como «total» suma una
vez la parte estatal y ninguna la autonómica.
Caso: cuota líquida estatal de 30.000 € y autonómica de 30.000 €: `[0585]` = 30.000, `[0586]` = 30.000,
`[0587]` = 60.000. Tomar `[0585]` por el total declara la mitad.
Fuente: diccionario del modelo 100, campos `CLEIN` (`[0585]`), `CLAIN` (`[0586]`) y `CLIQT` (`[0587]`).

## Criterios

Los del encadenamiento son los de `Liquidacion.Criterios`, que `aModelo100` recibe tal cual: este módulo
no abre ninguna bifurcación nueva sobre el texto.
-/

namespace LeyEspanola.AEAT

open LeyEspanola.IRPF

set_option maxRecDepth 10000

/-! ## Los gastos del capital inmobiliario, casilla a casilla -/

/-- Gastos del art. 23.1 agrupados por la casilla del modelo 100 en la que se consignan. El reparto por
conceptos es el del formulario, no el del límite conjunto del número 1.º del apartado 1.a), que se aplica
sobre la suma. Solo tiene campo para los conceptos que `CapitalInmobiliario.Gasto` declara; los de las
casillas `[0109]` a `[0111]`, `[0113]` y `[0114]` no llegan aquí y quedan a cero. -/
structure GastosInmobiliariosPorCasilla where
  /-- `[0105]` Intereses de los capitales invertidos en la adquisición o mejora y demás gastos de
  financiación. -/
  c0105 : Centimos := 0
  /-- `[0106]` Gastos de reparación y conservación. -/
  c0106 : Centimos := 0
  /-- `[0112]` Otras cantidades devengadas por terceros por servicios personales. -/
  c0112 : Centimos := 0
  /-- `[0115]` Tributos, recargos y tasas. -/
  c0115 : Centimos := 0
  /-- `[0116]` Saldos de dudoso cobro. -/
  c0116 : Centimos := 0
  /-- `[0117]` Amortización de bienes muebles. -/
  c0117 : Centimos := 0
  /-- `[0131]` Amortización del inmueble y de las mejoras. -/
  c0131 : Centimos := 0
  /-- `[0148]` Otros gastos fiscalmente deducibles. -/
  c0148 : Centimos := 0
  deriving Repr, DecidableEq

/-- Suma de los gastos consignados en las casillas de concepto. -/
def GastosInmobiliariosPorCasilla.total (g : GastosInmobiliariosPorCasilla) : Centimos :=
  g.c0105 + g.c0106 + g.c0112 + g.c0115 + g.c0116 + g.c0117 + g.c0131 + g.c0148

/-- Acumula un gasto del art. 23.1 en la casilla de su concepto, con el importe que el art. 23.1 admite
—el de `CapitalInmobiliario.importeDeducible`, que ya aplica el tope de la amortización y las condiciones
de los tributos y de los saldos de dudoso cobro—. -/
def GastosInmobiliariosPorCasilla.acumular (integros : Centimos)
    (g : GastosInmobiliariosPorCasilla) (x : CapitalInmobiliario.Gasto) :
    GastosInmobiliariosPorCasilla :=
  match x with
  | .interesesYFinanciacion i => { g with c0105 := g.c0105 + i }
  | .reparacionYConservacion i => { g with c0106 := g.c0106 + i }
  | .serviciosPersonalesDeTerceros i => { g with c0112 := g.c0112 + i }
  | .tributosTasasYRecargos i incide sancionador =>
      { g with c0115 := g.c0115 + (if incide && !sancionador then i else 0) }
  | .saldoDeDudosoCobro i justificado =>
      { g with c0116 := g.c0116 + (if justificado then i else 0) }
  | .amortizacionDeBienesCedidos i efectiva =>
      { g with c0117 := g.c0117 + (if efectiva then i else 0) }
  | .amortizacionDelInmueble i coste valorCatastral =>
      { g with c0131 := g.c0131 +
          minCentimos i (CapitalInmobiliario.amortizacionMaximaDelInmueble coste valorCatastral) }
  | .depreciacionDeDerechoDeUso parte => { g with c0148 := g.c0148 + minCentimos parte integros }

/-- Reparte una lista de gastos del art. 23.1 por las casillas de concepto del modelo 100. -/
def gastosInmobiliariosPorCasilla (integros : Centimos) (gs : List CapitalInmobiliario.Gasto) :
    GastosInmobiliariosPorCasilla :=
  gs.foldl (GastosInmobiliariosPorCasilla.acumular integros) {}

example : (gastosInmobiliariosPorCasilla (euros 12000)
    [.interesesYFinanciacion (euros 1000), .reparacionYConservacion (euros 500)]).c0105
    = euros 1000 := by decide
example : (gastosInmobiliariosPorCasilla (euros 12000)
    [.interesesYFinanciacion (euros 1000), .reparacionYConservacion (euros 500)]).total
    = euros 1500 := by decide
example : (gastosInmobiliariosPorCasilla (euros 12000)
    [.tributosTasasYRecargos (euros 200) true true]).c0115 = 0 := by decide
example : (gastosInmobiliariosPorCasilla (euros 12000)
    [.amortizacionDelInmueble (euros 3000) (euros 200000) (euros 60000)]).c0131
    = euros 3000 := by decide
example : (gastosInmobiliariosPorCasilla (euros 12000)
    [.amortizacionDelInmueble (euros 9000) (euros 200000) (euros 60000)]).c0131
    = euros 6000 := by decide

/-- [LIRPF 23.1.b] La amortización consignada en `[0131]` es la del art. 23.1.b) con su tope del 3 por
ciento de la base: 9.000 € sobre 200.000 € de coste se quedan en 6.000 €. -/
theorem amortizacionConsignada_respetaElTresPorCiento (i coste valorCatastral integros : Centimos) :
    (gastosInmobiliariosPorCasilla integros
      [.amortizacionDelInmueble i coste valorCatastral]).c0131 =
      minCentimos i (CapitalInmobiliario.amortizacionMaximaDelInmueble coste valorCatastral) := by
  simp [gastosInmobiliariosPorCasilla, GastosInmobiliariosPorCasilla.acumular]

/-! ## La estructura de casillas -/

/-- Las casillas del modelo 100 que recogen la liquidación del Impuesto. Un campo por casilla, con el
número oficial en el nombre y el precepto de la LIRPF que la llena en su documentación. Las casillas que
el esquema de la AEAT declara `N102` son `Saldo` y las que declara `P102`, `Centimos`. Los importes están
en céntimos de euro, como en el resto de `LeyEspanola/IRPF/`. -/
structure Modelo100 where
  /-- `[0003]` [LIRPF 17] Retribuciones dinerarias, incluidas las pensiones compensatorias y las
  anualidades por alimentos no exentas. Importe íntegro. -/
  c0003 : Centimos := 0
  /-- `[0004]` [LIRPF 43.1] Retribuciones en especie: valoración. El art. 42 define el concepto; la
  norma de valoración es el art. 43.1. -/
  c0004 : Centimos := 0
  /-- `[0005]` [LIRPF 43] Ingresos a cuenta sobre las retribuciones en especie. -/
  c0005 : Centimos := 0
  /-- `[0006]` [LIRPF 43.2] Ingresos a cuenta repercutidos al perceptor. -/
  c0006 : Centimos := 0
  /-- `[0007]` [LIRPF 43.2] Importe íntegro de las retribuciones en especie, `[0004] + [0005] - [0006]`:
  el valor se adiciona al ingreso a cuenta «salvo que su importe hubiera sido repercutido al perceptor de
  la renta». -/
  c0007 : Centimos := 0
  /-- `[0008]` [LIRPF 17.1] Contribuciones empresariales a planes de pensiones, planes de previsión social
  empresarial y mutualidades de previsión social imputadas al contribuyente. -/
  c0008 : Centimos := 0
  /-- `[0009]` [LIRPF 43.1.1.º.e)] [LIRPF 17.1] Contribuciones empresariales a seguros colectivos de
  dependencia imputadas y cantidades aportadas por la empresa por decisión del trabajador: el art.
  43.1.1.º.e) valora «las cantidades satisfechas por empresarios a los seguros de dependencia» y el
  17.1 las incluye entre los rendimientos íntegros del trabajo. -/
  c0009 : Centimos := 0
  /-- `[0010]` [LIRPF 54] Aportaciones al patrimonio protegido de personas con discapacidad de cuyo
  patrimonio es titular el contribuyente. -/
  c0010 : Centimos := 0
  /-- `[0011]` [LIRPF 18.2 y 3] Reducciones de los rendimientos obtenidos de forma notoriamente irregular
  y de los generados en más de dos años. -/
  c0011 : Centimos := 0
  /-- `[0012]` [LIRPF 17] Total de ingresos íntegros computables: `[0003] + [0007] + [0008] + [0024] +
  [0009] + [0010] - [0011] - [0058]`. -/
  c0012 : Centimos := 0
  /-- `[0013]` [LIRPF 19.2.a) a c)] Cotizaciones a la Seguridad Social o a mutualidades obligatorias de
  funcionarios, detracciones por derechos pasivos y cotizaciones a colegios de huérfanos: las tres letras
  se consignan en esta casilla y se deducen por su importe. -/
  c0013 : Centimos := 0
  /-- `[0014]` [LIRPF 19.2.d)] Cuotas satisfechas a sindicatos. -/
  c0014 : Centimos := 0
  /-- `[0015]` [LIRPF 19.2.d)] Cuotas satisfechas a colegios profesionales, solo con colegiación
  obligatoria. La LIRPF remite aquí al «límite que reglamentariamente se establezca»; el tope de 500 €
  anuales que aplica la proyección es el que publica el diccionario del modelo 100. -/
  c0015 : Centimos := 0
  /-- `[0016]` [LIRPF 19.2.e)] Gastos de defensa jurídica derivados de litigios con el empleador, con el
  tope de 300 € anuales. -/
  c0016 : Centimos := 0
  /-- `[0017]` [LIRPF 19.1] Rendimiento neto previo: `[0012] - [0013] - [0014] - [0015] - [0016]`. -/
  c0017 : Saldo := 0
  /-- `[0018]` [LIRPF 19.1] Suma de los rendimientos netos previos de todos los pagadores. -/
  c0018 : Saldo := 0
  /-- `[0019]` [LIRPF 19.2.f)] Otros gastos deducibles: los 2.000 € anuales con carácter general. -/
  c0019 : Centimos := 0
  /-- `[0020]` [LIRPF 19.2.f)] Incremento de 2.000 € del desempleado que acepta un puesto que exige
  trasladar la residencia a otro municipio. -/
  c0020 : Centimos := 0
  /-- `[0021]` [LIRPF 19.2.f)] Incremento de 3.500 € o de 7.750 € del trabajador activo con
  discapacidad. -/
  c0021 : Centimos := 0
  /-- `[0022]` [LIRPF 19.1] Rendimiento neto. Es `[0017]` menos los otros gastos del art. 19.2.f) con
  el límite de su último párrafo, que se aplica sobre el conjunto: `[0022]` no es siempre
  `[0017] - [0019] + [0020] + [0021]`, porque los tres sumandos de los otros gastos van juntos al
  límite. -/
  c0022 : Saldo := 0
  /-- `[0023]` [LIRPF 20] Reducción por obtención de rendimientos del trabajo, en su cuantía general. -/
  c0023 : Centimos := 0
  /-- `[0024]` [LIRPF 17.1] Cantidades aportadas por la empresa a planes de pensiones que derivan de una
  decisión del trabajador. -/
  c0024 : Centimos := 0
  /-- `[0025]` [LIRPF 20, último párrafo] Rendimiento neto reducido del trabajo: `[0022] - [0057] -
  [0023]`, sin que pueda resultar negativo. -/
  c0025 : Saldo := 0
  /-- `[0027]` [LIRPF 25.2] Intereses de cuentas, depósitos y activos financieros en general. -/
  c0027 : Saldo := 0
  /-- `[0028]` [LIS DT 6.ª] Intereses de activos financieros con derecho a la bonificación: la bonificación
  es la que reconoce la disposición transitoria 6.ª de la Ley 27/2014, del Impuesto sobre Sociedades. -/
  c0028 : Centimos := 0
  /-- `[0029]` [LIRPF 25.1] Dividendos y demás rendimientos por la participación en fondos propios. -/
  c0029 : Centimos := 0
  /-- `[0030]` [LIRPF 25.2] Rendimientos procedentes de la transmisión o amortización de Letras del
  Tesoro. -/
  c0030 : Saldo := 0
  /-- `[0031]` [LIRPF 25.2] Rendimientos de la transmisión, amortización o reembolso de otros activos
  financieros. -/
  c0031 : Saldo := 0
  /-- `[0032]` [LIRPF 25.3] Rendimientos de contratos de seguro de vida o invalidez y de operaciones de
  capitalización. -/
  c0032 : Saldo := 0
  /-- `[0033]` [LIRPF 25.4] Rentas que tienen por causa la imposición de capitales y otros rendimientos
  del capital mobiliario del ahorro. -/
  c0033 : Saldo := 0
  /-- `[0034]` [LIRPF 25.2] Rendimientos de valores de deuda subordinada o de participaciones preferentes.
  -/
  c0034 : Saldo := 0
  /-- `[0035]` [LIRPF DA 26.ª y 25.3] Rendimientos de seguros de vida, depósitos y contratos que
  instrumentan planes de ahorro a largo plazo: los seguros y operaciones de capitalización son renta del
  ahorro por el art. 25.3 y el régimen del plan es el de la disposición adicional 26.ª. -/
  c0035 : Saldo := 0
  /-- `[0036]` [LIRPF 25] Total de ingresos íntegros del capital mobiliario. -/
  c0036 : Saldo := 0
  /-- `[0037]` [LIRPF 26.1.a)] Gastos de administración y depósito de valores negociables, que son los
  únicos deducibles de los rendimientos del art. 25.1 y 25.2. -/
  c0037 : Centimos := 0
  /-- `[0038]` [LIRPF 26.1] Rendimiento neto del capital mobiliario: `[0036] - [0037]`. -/
  c0038 : Saldo := 0
  /-- `[0039]` [LIRPF DT 4.ª] Reducción aplicable a rendimientos derivados de determinados contratos de
  seguro. -/
  c0039 : Centimos := 0
  /-- `[0040]` [LIRPF 26.1] Rendimiento neto reducido del capital mobiliario: `[0038] - [0039]`. -/
  c0040 : Saldo := 0
  /-- `[0041]` [LIRPF 46.a)] Suma de los rendimientos reducidos del capital mobiliario que se integran
  en la base imponible del ahorro. -/
  c0041 : Saldo := 0
  /-- `[0057]` [LIRPF DF 36.ª de la Ley 31/2022] Reducción de los rendimientos acogidos al régimen fiscal
  del acontecimiento «XXXVII Copa América Barcelona», que resta en `[0025]`. -/
  c0057 : Centimos := 0
  /-- `[0058]` [LIRPF DA 60.ª] Reducción por los rendimientos de actividades artísticas obtenidos de
  manera excepcional, que resta en `[0012]`. -/
  c0058 : Centimos := 0
  /-- `[0060]` [LIRPF 45 y 46.a), párrafo segundo] Suma de los rendimientos reducidos del capital
  mobiliario que se integran en la base imponible general: los del art. 25.2 en la parte que excede del
  triple de los fondos propios de la entidad vinculada, que la letra a) del art. 46 aparta de la renta
  del ahorro y el art. 45 deja en la general. -/
  c0060 : Saldo := 0
  /-- `[0089]` [LIRPF 85] Renta inmobiliaria imputada de los inmuebles urbanos no arrendados. -/
  c0089 : Centimos := 0
  /-- `[0100]` [LIRPF 23.2] El arrendamiento tiene derecho a la reducción por arrendamiento de vivienda: el
  esquema la declara `LGC`, una marca. Se marca cuando la reducción del art. 23.2 procede, y no procede
  si el contrato incumple el art. 17.6 de la Ley 29/1994 o si la autoliquidación se presentó después de
  iniciado el procedimiento de verificación, comprobación limitada o inspección. Lo que la proyección lee
  es el importe que calcula `CapitalInmobiliario.reduccionPorArrendamientoDeVivienda`: si el arrendamiento
  tiene derecho pero el rendimiento neto positivo del art. 23.1 es cero, la reducción es cero y la casilla
  no se marca. -/
  c0100 : Bool := false
  /-- `[0101]` [LIRPF 23.2] Número de días en que el inmueble ha estado arrendado. El esquema la declara
  `P030` —positivo de tres dígitos sin decimales—, así que es un cómputo de días y no un importe. -/
  c0101 : Nat := 0
  /-- `[0102]` [LIRPF 22.2] Ingresos íntegros computables del capital inmobiliario. -/
  c0102 : Centimos := 0
  /-- `[0103]` [LIRPF 23.1.a.1.º] Importe pendiente de deducir de los cuatro ejercicios anteriores. -/
  c0103 : Centimos := 0
  /-- `[0104]` [LIRPF 23.1.a.1.º] Importe de esos excesos que se aplica en esta declaración. La
  proyección los aplica conjuntamente con los gastos del ejercicio en `[0107]`. -/
  c0104 : Centimos := 0
  /-- `[0105]` [LIRPF 23.1.a.1.º] Intereses de los capitales invertidos en la adquisición o mejora y
  demás gastos de financiación. -/
  c0105 : Centimos := 0
  /-- `[0106]` [LIRPF 23.1.a.1.º] Gastos de reparación y conservación. -/
  c0106 : Centimos := 0
  /-- `[0107]` [LIRPF 23.1.a.1.º] Intereses y gastos de reparación y conservación que se aplican en la
  declaración, con el límite conjunto de los rendimientos íntegros. -/
  c0107 : Centimos := 0
  /-- `[0108]` [LIRPF 23.1.a.1.º] Importe del ejercicio que queda pendiente de deducir en los cuatro
  siguientes. -/
  c0108 : Centimos := 0
  /-- `[0109]` [LIRPF 23.1.a.2.º] Gastos de comunidad. -/
  c0109 : Centimos := 0
  /-- `[0110]` [LIRPF 23.1.a.2.º] Gastos de formalización del contrato. -/
  c0110 : Centimos := 0
  /-- `[0111]` [LIRPF 23.1.a.2.º] Gastos de defensa jurídica. -/
  c0111 : Centimos := 0
  /-- `[0112]` [LIRPF 23.1.a.4.º] Otras cantidades devengadas por terceros por servicios personales. -/
  c0112 : Centimos := 0
  /-- `[0113]` [LIRPF 23.1.a.2.º] Servicios y suministros: electricidad, agua, internet, gas. -/
  c0113 : Centimos := 0
  /-- `[0114]` [LIRPF 23.1.a.2.º] Primas de contratos de seguro. -/
  c0114 : Centimos := 0
  /-- `[0115]` [LIRPF 23.1.a.2.º] Tributos, recargos y tasas, salvo los de carácter sancionador. -/
  c0115 : Centimos := 0
  /-- `[0116]` [LIRPF 23.1.a.3.º] Saldos de dudoso cobro justificados. -/
  c0116 : Centimos := 0
  /-- `[0117]` [LIRPF 23.1.b)] Amortización de los bienes muebles cedidos con el inmueble. -/
  c0117 : Centimos := 0
  /-- `[0131]` [LIRPF 23.1.b)] Amortización del inmueble y de las mejoras. -/
  c0131 : Centimos := 0
  /-- `[0148]` [LIRPF 23.1.b)] Otros gastos fiscalmente deducibles, entre ellos la depreciación del
  derecho de uso o disfrute. -/
  c0148 : Centimos := 0
  /-- `[0149]` [LIRPF 23.1] Rendimiento neto del capital inmobiliario, con el límite conjunto del número
  1.º del apartado 1.a). -/
  c0149 : Saldo := 0
  /-- `[0150]` [LIRPF 23.2] Reducción por arrendamiento de inmuebles destinados a vivienda. -/
  c0150 : Centimos := 0
  /-- `[0151]` [LIRPF 23.3] Reducción por rendimientos generados en más de dos años u obtenidos de forma
  notoriamente irregular. -/
  c0151 : Saldo := 0
  /-- `[0152]` [LIRPF 24] Rendimiento mínimo computable en caso de parentesco. -/
  c0152 : Centimos := 0
  /-- `[0153]` [LIRPF 99.2] Retenciones e ingresos a cuenta del capital inmobiliario. -/
  c0153 : Centimos := 0
  /-- `[0154]` [LIRPF 23.1 y 23.2] Rendimiento neto reducido del capital inmobiliario: la cantidad mayor
  de `[0149] - [0150] - [0151]` y `[0152]`. -/
  c0154 : Saldo := 0
  /-- `[0155]` [LIRPF 85] Suma de las rentas inmobiliarias imputadas. -/
  c0155 : Centimos := 0
  /-- `[0156]` [LIRPF 22 y 23] Suma de los rendimientos netos reducidos del capital inmobiliario. -/
  c0156 : Saldo := 0
  /-- `[0248]` [LIRPF 81 bis] Deducción por cónyuge no separado legalmente con discapacidad. -/
  c0248 : Centimos := 0
  /-- `[0249]` [LIRPF 81 bis] Abono anticipado de la deducción anterior correspondiente al ejercicio. -/
  c0249 : Centimos := 0
  /-- `[0414]` [LIRPF DA 61.ª] Deducción por obtención de rendimientos del trabajo que minora la cuota
  resultante de la autoliquidación: su apartado 2 la resta de la cuota líquida total del art. 79 una vez
  practicada la deducción del art. 80 de la LIRPF. -/
  c0414 : Centimos := 0
  /-- `[0435]` [LIRPF 47 y 48] Base imponible general. -/
  c0435 : Saldo := 0
  /-- `[0460]` [LIRPF 49] Base imponible del ahorro. -/
  c0460 : Centimos := 0
  /-- `[0500]` [LIRPF 50.1] Base liquidable general: el resultado de practicar en la base imponible general
  las reducciones de los arts. 51, 53, 54, 55 y de la disposición adicional 11.ª, sin que pueda resultar
  negativa. -/
  c0500 : Saldo := 0
  /-- `[0505]` [LIRPF 50.1] Base liquidable general sometida a gravamen. -/
  c0505 : Centimos := 0
  /-- `[0510]` [LIRPF 50.2] Base liquidable del ahorro. -/
  c0510 : Centimos := 0
  /-- `[0519]` [LIRPF 56.1] Parte estatal del mínimo personal y familiar. -/
  c0519 : Centimos := 0
  /-- `[0520]` [LIRPF 56.3] Mínimo personal y familiar incrementado o disminuido a efectos del cálculo
  del gravamen autonómico. -/
  c0520 : Centimos := 0
  /-- `[0521]` [LIRPF 56.2] Parte del mínimo personal y familiar que forma parte de la base liquidable
  general en el gravamen estatal. -/
  c0521 : Centimos := 0
  /-- `[0522]` [LIRPF 56.2] Parte del mínimo personal y familiar que forma parte de la base liquidable
  del ahorro en el gravamen estatal. -/
  c0522 : Centimos := 0
  /-- `[0523]` [LIRPF 56.2] Parte del mínimo personal y familiar que forma parte de la base liquidable
  general en el gravamen autonómico. -/
  c0523 : Centimos := 0
  /-- `[0524]` [LIRPF 56.2] Parte del mínimo personal y familiar que forma parte de la base liquidable
  del ahorro en el gravamen autonómico. -/
  c0524 : Centimos := 0
  /-- `[0528]` [LIRPF 63.1] Escala general estatal aplicada a la base liquidable general de `[0505]`. -/
  c0528 : Centimos := 0
  /-- `[0529]` [LIRPF 74.1] Escala autonómica aplicada a la base liquidable general de `[0505]`. -/
  c0529 : Centimos := 0
  /-- `[0530]` [LIRPF 63.1.2.º] Escala general estatal aplicada a la parte del mínimo de `[0521]`. -/
  c0530 : Centimos := 0
  /-- `[0531]` [LIRPF 74.1.2.º] Escala autonómica aplicada a la parte del mínimo de `[0523]`. -/
  c0531 : Centimos := 0
  /-- `[0532]` [LIRPF 63.1] Cuota de la base liquidable general en el gravamen estatal: `[0528] -
  [0530]`. -/
  c0532 : Centimos := 0
  /-- `[0533]` [LIRPF 74.1] Cuota de la base liquidable general en el gravamen autonómico: `[0529] -
  [0531]`. -/
  c0533 : Centimos := 0
  /-- `[0536]` [LIRPF 66.1] Escala del ahorro estatal aplicada a la base liquidable del ahorro de
  `[0510]`. -/
  c0536 : Centimos := 0
  /-- `[0537]` [LIRPF 76] Escala del ahorro autonómica aplicada a la base liquidable del ahorro de
  `[0510]`. -/
  c0537 : Centimos := 0
  /-- `[0538]` [LIRPF 66.1.2.º] Escala del ahorro estatal aplicada a la parte del mínimo de `[0522]`. -/
  c0538 : Centimos := 0
  /-- `[0539]` [LIRPF 76] Escala del ahorro autonómica aplicada a la parte del mínimo de `[0524]`. -/
  c0539 : Centimos := 0
  /-- `[0540]` [LIRPF 66.1] Cuota de la base liquidable del ahorro en el gravamen estatal: `[0536] -
  [0538]`. -/
  c0540 : Centimos := 0
  /-- `[0541]` [LIRPF 76] Cuota de la base liquidable del ahorro en el gravamen autonómico: `[0537] -
  [0539]`. -/
  c0541 : Centimos := 0
  /-- `[0545]` [LIRPF 62] Cuota íntegra estatal: `[0532] + [0540]`. -/
  c0545 : Centimos := 0
  /-- `[0546]` [LIRPF 73] Cuota íntegra autonómica: `[0533] + [0541]`. -/
  c0546 : Centimos := 0
  /-- `[0570]` [LIRPF 67] Cuota líquida estatal. -/
  c0570 : Centimos := 0
  /-- `[0571]` [LIRPF 77] Cuota líquida autonómica. -/
  c0571 : Centimos := 0
  /-- `[0585]` [LIRPF 67] Cuota líquida estatal incrementada por las regularizaciones de `[0568]`,
  `[0572]` a `[0574]`, `[0576]` y `[0582]`. No es la cuota líquida total: la total es `[0587]`. -/
  c0585 : Centimos := 0
  /-- `[0586]` [LIRPF 77] Cuota líquida autonómica incrementada por las regularizaciones de `[0569]`,
  `[0577]` a `[0579]`, `[0581]`, `[0583]` y `[0504]`. -/
  c0586 : Centimos := 0
  /-- `[0587]` Cuota líquida incrementada total: `[0585] + [0586]`. -/
  c0587 : Centimos := 0
  /-- `[0588]` [LIRPF 80] Deducción por doble imposición internacional de las rentas obtenidas y
  gravadas en el extranjero. -/
  c0588 : Centimos := 0
  /-- `[0589]` [LIRPF 91.10] Deducción por doble imposición en la transparencia fiscal internacional. -/
  c0589 : Centimos := 0
  /-- `[0590]` [LIRPF 92.4] Deducción por doble imposición en la imputación de rentas por cesión de
  derechos de imagen. -/
  c0590 : Centimos := 0
  /-- `[0591]` [LIRPF 99.5, párrafo segundo] Retenciones no practicadas efectivamente que, no obstante,
  son deducibles de la cuota: el perceptor resta la cantidad que debió ser retenida. Las toma del campo
  `retencionesNoPracticadas` de `Liquidacion.Datos`, que no es una letra del art. 79: el diccionario del
  modelo 100 le da el campo `CLDED6`, distinto del `RET11` de la casilla `[0606]`. -/
  c0591 : Centimos := 0
  /-- `[0592]` [LIRPF 89.2] Retenciones e ingresos a cuenta del capital mobiliario atribuidos a los
  socios de entidades en atribución de rentas: el art. 89.2 los deduce «en la misma proporción en que se
  atribuyan las rentas». -/
  c0592 : Centimos := 0
  /-- `[0593]` [LIRPF 89.2] Retenciones e ingresos a cuenta del capital inmobiliario atribuidos. -/
  c0593 : Centimos := 0
  /-- `[0594]` [LIRPF 89.2] Retenciones e ingresos a cuenta de actividades económicas atribuidos. -/
  c0594 : Centimos := 0
  /-- `[0595]` [LIRPF 79] Cuota resultante de la autoliquidación: `[0587] - [0588] - [0414] - [0589] -
  [0590] - [0591]`. -/
  c0595 : Centimos := 0
  /-- `[0596]` [LIRPF 99.2] Retenciones e ingresos a cuenta por rendimientos del trabajo. -/
  c0596 : Centimos := 0
  /-- `[0597]` [LIRPF 99.2] Retenciones e ingresos a cuenta por rendimientos del capital mobiliario. -/
  c0597 : Centimos := 0
  /-- `[0598]` [LIRPF 99.2] Retenciones e ingresos a cuenta por rendimientos del capital inmobiliario. -/
  c0598 : Centimos := 0
  /-- `[0599]` [LIRPF 99.2] Retenciones e ingresos a cuenta por rendimientos de actividades
  económicas. -/
  c0599 : Centimos := 0
  /-- `[0600]` [LIRPF 99.2] Retenciones e ingresos a cuenta por ganancias y pérdidas patrimoniales
  imputables al ejercicio, atribuidos. -/
  c0600 : Centimos := 0
  /-- `[0601]` [LIS 43.1.b).5.º y 45.1] Retenciones e ingresos a cuenta imputados por las agrupaciones de
  interés económico y las uniones temporales de empresas: el art. 43.1.b).5.º de la Ley 27/2014 imputa a
  los socios «las retenciones e ingresos a cuenta correspondientes a la entidad» y el 45.1 extiende el
  régimen a las uniones temporales; se deducen por el `[LIRPF 79.1.e)]`. -/
  c0601 : Centimos := 0
  /-- `[0602]` [LIRPF 92.8] Ingresos a cuenta de la imputación de rentas por cesión de derechos de
  imagen. -/
  c0602 : Centimos := 0
  /-- `[0603]` [LIRPF 99.2] Retenciones e ingresos a cuenta por ganancias patrimoniales, incluidos
  premios. -/
  c0603 : Centimos := 0
  /-- `[0604]` [LIRPF 99.7] Pagos fraccionados ingresados por actividades económicas: el apartado 7 es el
  que obliga a los contribuyentes que las ejercen a efectuar pagos fraccionados, y el 79.1.e) el que los
  deduce de la cuota líquida total. -/
  c0604 : Centimos := 0
  /-- `[0605]` [LIRPF 79.1.d)] [LIRPF 99.8] Las dos partidas de la letra d) del art. 79, que son una sola:
  las retenciones e ingresos a cuenta del art. 99.8 practicados durante el período en que se produce el
  cambio de residencia y las cuotas satisfechas del Impuesto sobre la Renta de no Residentes devengadas en
  ese mismo período. El diccionario del modelo 100 la rotula «Cuotas del Impuesto sobre la Renta de no
  Residentes», con nota, y no le da ninguna otra casilla a la letra d). Campo `RET10`. -/
  c0605 : Centimos := 0
  /-- `[0606]` [LIRPF 99.11 y 79.1.c)] Retenciones del art. 11 de la Directiva 2003/48/CE devengadas antes
  del 1 de enero de 2019: el art. 99.11 las califica de pagos a cuenta y el art. 79.1.c) las deduce de la
  cuota líquida total. Campo `RET11` del diccionario. -/
  c0606 : Centimos := 0
  /-- `[0609]` [LIRPF 79.1.e)] Total de pagos a cuenta: `[0592] + [0593] + [0594] + [0596]` a `[0606]`.
  -/
  c0609 : Centimos := 0
  /-- `[0610]` [LIRPF 79] Cuota diferencial: `[0595] - [0609]`. Puede ser negativa, y entonces procede
  la devolución. -/
  c0610 : Saldo := 0
  /-- `[0611]` [LIRPF 81.1] Deducción por maternidad. -/
  c0611 : Centimos := 0
  /-- `[0612]` [LIRPF 81.1] Abono anticipado de la deducción por maternidad correspondiente al
  ejercicio. -/
  c0612 : Centimos := 0
  /-- `[0613]` [LIRPF 81.2] Incremento de la deducción por maternidad por gastos en guarderías o centros
  de educación infantil. -/
  c0613 : Centimos := 0
  /-- `[0623]` [LIRPF 81 bis] Deducción por descendientes con discapacidad. -/
  c0623 : Centimos := 0
  /-- `[0624]` [LIRPF 81 bis] Abono anticipado de esa deducción correspondiente al ejercicio. -/
  c0624 : Centimos := 0
  /-- `[0636]` [LIRPF 81 bis] Deducción por ascendientes con discapacidad. -/
  c0636 : Centimos := 0
  /-- `[0637]` [LIRPF 81 bis] Abono anticipado de esa deducción correspondiente al ejercicio. -/
  c0637 : Centimos := 0
  /-- `[0660]` [LIRPF 81 bis] Deducción por familia numerosa. -/
  c0660 : Centimos := 0
  /-- `[0661]` [LIRPF 81 bis] Abono anticipado de esa deducción correspondiente al ejercicio. -/
  c0661 : Centimos := 0
  /-- `[0662]` [LIRPF 81 bis] Deducción por familia monoparental con hijos a cargo. -/
  c0662 : Centimos := 0
  /-- `[0663]` [LIRPF 81 bis] Abono anticipado de esa deducción correspondiente al ejercicio. -/
  c0663 : Centimos := 0
  /-- `[0664]` [LIRPF 81 bis] Cobro anticipado a regularizar por descendientes sin derecho al mínimo por
  descendientes. -/
  c0664 : Centimos := 0
  /-- `[0666]` [LIRPF 81 bis] Cobro anticipado a regularizar por ascendientes sin derecho al mínimo por
  ascendientes. -/
  c0666 : Centimos := 0
  /-- `[0669]` Discrepancia de criterio administrativo en la autoliquidación rectificativa. -/
  c0669 : Saldo := 0
  /-- `[0670]` Resultado de la declaración: `[0610] - [0611] + [0612] - [0613] - [0623] + [0624] -
  [0636] + [0637] - [0248] + [0249] - [0660] + [0661] - [0662] + [0663] + [0664] + [0666] + [0669]`.
  Positivo, es lo que se ingresa; negativo, lo que se devuelve. -/
  c0670 : Saldo := 0
  /-- `[0693]` Importe del resultado a ingresar de `[0670]` cuya suspensión se solicita. -/
  c0693 : Centimos := 0
  /-- `[0694]` Importe del resultado a devolver de `[0670]` a cuyo cobro efectivo se renuncia. -/
  c0694 : Centimos := 0
  /-- `[0695]` Resto a ingresar del resultado de la declaración, `[0670] - [0693]` cuando `[0670]` no es
  negativo, o resto del resultado cuya devolución se solicita, `[0670] - [0694]` cuando lo es. El esquema
  la divide en dos campos: `TCPP112`, `P102` «positiva o igual a cero», para lo que se ingresa, y
  `TCNN112`, `N102` «negativa o igual a cero», para lo que se devuelve; el módulo la tipa `Saldo` porque
  un solo campo recoge la una o la otra. -/
  c0695 : Saldo := 0
  deriving Repr, DecidableEq

/-- Resto del resultado de la declaración de `[0695]`: al resultado de `[0670]` se le descuenta lo
que se suspende si es a ingresar y lo que se renuncia a cobrar si es a devolver. Lo que se ingresa no
puede quedar negativo —`TCPP112` es una casilla `P102`—, de modo que se trunca en cero; lo que se
devuelve queda negativo o igual a cero sin más, que es lo que pide `TCNN112`. -/
def restoDelResultado (resultado : Saldo) (suspension renuncia : Centimos) : Saldo :=
  if 0 ≤ resultado then
    max 0 (resultado - (suspension : Saldo))
  else resultado - (renuncia : Saldo)

/-- `[0695]` en la versión a ingresar: el resto de `TCPP112` nunca es negativo. -/
theorem restoDelResultado_aIngresar_noEsNegativo (resultado : Saldo) (suspension renuncia : Centimos)
    (h : 0 ≤ resultado) : 0 ≤ restoDelResultado resultado suspension renuncia := by
  unfold restoDelResultado
  rw [ite_eq_left h]
  exact Int.le_max_left 0 _

/-- `[0695]` en la versión a devolver: el resto de `TCNN112` nunca es positivo. -/
theorem restoDelResultado_aDevolver_noEsPositivo (resultado : Saldo) (suspension renuncia : Centimos)
    (h : resultado ≤ 0) : restoDelResultado resultado suspension renuncia ≤ 0 := by
  unfold restoDelResultado
  by_cases h0 : 0 ≤ resultado
  · rw [ite_eq_left h0]
    have hz : resultado = 0 := Int.le_antisymm h h0
    rw [hz, Int.zero_sub,
      Int.max_eq_left (Int.neg_nonpos_of_nonneg (Int.natCast_nonneg suspension))]
    exact Int.le_refl 0
  · rw [ite_eq_right h0]
    exact Int.le_trans (Int.sub_le_self resultado (Int.natCast_nonneg renuncia)) h

/-- Sin solicitar la suspensión ni renunciar a la devolución, el resto de `[0695]` es el resultado de la
declaración de `[0670]`. -/
theorem restoDelResultado_sinSolicitudes (resultado : Saldo) :
    restoDelResultado resultado 0 0 = resultado := by
  unfold restoDelResultado
  by_cases h : 0 ≤ resultado
  · rw [ite_eq_left h]
    rw [show resultado - ((0 : Centimos) : Saldo) = resultado by simp]
    exact Int.max_eq_right h
  · rw [ite_eq_right h]
    simp

/-- `[0695]` Si la suspensión solicitada en `[0693]` supera lo que hay que ingresar, `TCPP112` se
queda en cero y no en un número negativo. -/
example : restoDelResultado (eurosInt 1000) (euros 1500) 0 = 0 := by decide
example : restoDelResultado (eurosInt 1000) (euros 400) 0 = eurosInt 600 := by decide

/-- `[0695]` La renuncia de `[0694]` se descuenta del resultado a devolver y este queda negativo, que
es lo que admite `TCNN112`. -/
example : restoDelResultado (eurosInt (-1000)) 0 (euros 400) = eurosInt (-1400) := by decide

/-! ## La proyección de la liquidación sobre las casillas -/

/-- Proyecta una liquidación del IRPF sobre las casillas del modelo 100: llena cada casilla con la
definición del módulo de `LeyEspanola/IRPF/` que la calcula, y deja a cero las que corresponden a
conceptos que `Liquidacion` no modela —el desglose del capital mobiliario por conceptos, las reducciones
de `[0057]` y `[0058]`, las rentas inmobiliarias imputadas de `[0089]` y `[0155]`, las regularizaciones
de las cuotas líquidas y las deducciones de los arts. 81 y 81 bis—, según las simplificaciones del
docstring del módulo. -/
def aModelo100 (d : Liquidacion.Datos) (c : Liquidacion.Criterios) : Modelo100 :=
  let g := d.trabajoGastos
  -- Rendimientos del trabajo
  let c0003 : Centimos := d.trabajoIntegro
  let c0004 : Centimos := 0
  let c0005 : Centimos := 0
  let c0006 : Centimos := 0
  let c0007 : Centimos := c0004 + c0005 - c0006
  let c0008 : Centimos := 0
  let c0009 : Centimos := 0
  let c0010 : Centimos := 0
  let c0024 : Centimos := 0
  let c0011 : Centimos := 0
  let c0057 : Centimos := 0
  let c0058 : Centimos := 0
  let c0012 : Centimos := c0003 + c0007 + c0008 + c0024 + c0009 + c0010 - c0011 - c0058
  let c0013 : Centimos := RendimientosTrabajo.gastosLetrasABC g
  let c0014 : Centimos := g.cuotasSindicales
  let c0015 : Centimos :=
    if g.colegiacionObligatoria then
      minCentimos g.cuotasColegiales RendimientosTrabajo.topeCuotasColegiales
    else 0
  let c0016 : Centimos := RendimientosTrabajo.gastosLetraE g
  let c0017 : Saldo := (c0012 : Saldo) - ((c0013 + c0014 + c0015 + c0016 : Centimos) : Saldo)
  let c0018 : Saldo := c0017
  let c0019 : Centimos := RendimientosTrabajo.topeOtrosGastos
  let c0020 : Centimos := RendimientosTrabajo.incrementoPorMovilidad g
  let c0021 : Centimos := RendimientosTrabajo.incrementoPorDiscapacidad g
  let c0022 : Saldo := RendimientosTrabajo.rendimientoNeto g d.trabajoIntegro
  let c0023 : Centimos :=
    RendimientosTrabajo.reduccionPorObtencionDeRendimientos g d.trabajoIntegro
      d.rentasDistintasDelTrabajoNoExentas
  let c0025 : Saldo :=
    RendimientosTrabajo.saldoTrasReduccion20 (c0022 - (c0057 : Saldo)) c0023
  -- Rendimientos del capital mobiliario
  let c0027 : Saldo := 0
  let c0028 : Centimos := 0
  let c0029 : Centimos := 0
  let c0030 : Saldo := 0
  let c0031 : Saldo := 0
  let c0032 : Saldo := 0
  let c0033 : Saldo := 0
  let c0034 : Saldo := 0
  let c0035 : Saldo := 0
  let c0036 : Saldo := (d.capitalMobiliarioIntegros : Saldo)
  let c0037 : Centimos :=
    CapitalMobiliario.importeGastosDeducibles d.claseCapitalMobiliario d.capitalMobiliarioGastos
  let c0038 : Saldo := c0036 - (c0037 : Saldo)
  let c0039 : Centimos := 0
  let c0040 : Saldo := c0038 - (c0039 : Saldo)
  let enElAhorro := Liquidacion.vaALaBaseDelAhorro d.origenCapitalMobiliario
  let c0041 : Saldo := if enElAhorro then c0040 else 0
  let c0060 : Saldo := if enElAhorro then 0 else c0040
  -- Rendimientos del capital inmobiliario
  let gastosInm := gastosInmobiliariosPorCasilla d.inmobiliarioIntegros d.inmobiliarioGastos
  let c0102 : Centimos := d.inmobiliarioIntegros
  let c0103 : Centimos := d.inmobiliarioExcesosPendientes.suma
  let c0104 : Centimos := 0
  let c0105 : Centimos := gastosInm.c0105
  let c0106 : Centimos := gastosInm.c0106
  let c0109 : Centimos := 0
  let c0110 : Centimos := 0
  let c0111 : Centimos := 0
  let c0112 : Centimos := gastosInm.c0112
  let c0113 : Centimos := 0
  let c0114 : Centimos := 0
  let c0115 : Centimos := gastosInm.c0115
  let c0116 : Centimos := gastosInm.c0116
  let c0117 : Centimos := gastosInm.c0117
  let c0131 : Centimos := gastosInm.c0131
  let c0148 : Centimos := gastosInm.c0148
  let c0149 : Saldo := Liquidacion.rendimientoInmobiliarioNeto d
  let c0150 : Centimos := Liquidacion.reduccionInmobiliaria d
  let c0151 : Saldo := 0
  let c0152 : Centimos := 0
  let c0153 : Centimos := 0
  let c0154 : Saldo := Liquidacion.rendimientoInmobiliario d
  let c0155 : Centimos := Liquidacion.imputacionesArt85 d
  let c0156 : Saldo := c0154
  -- Bases imponibles y liquidables
  let c0435 : Saldo := (Liquidacion.baseImponible d).general
  let c0460 : Centimos := (Liquidacion.baseImponible d).ahorro
  let c0500 : Saldo := (Liquidacion.baseLiquidable d).general
  let c0505 : Centimos := (Liquidacion.bases d).general
  let c0510 : Centimos := (Liquidacion.bases d).ahorro
  -- Mínimo personal y familiar
  let c0519 : Centimos := Liquidacion.minimo d
  let c0520 : Centimos := Liquidacion.minimoAutonomico d
  let c0521 : Centimos := CuotaYEscalas.minimoEnGeneral c0519 c0505
  let c0522 : Centimos := CuotaYEscalas.minimoEnAhorro c0519 c0505 c0510
  let c0523 : Centimos := CuotaYEscalas.minimoEnGeneral c0520 c0505
  let c0524 : Centimos := CuotaYEscalas.minimoEnAhorro c0520 c0505 c0510
  -- Cuotas íntegras
  let c0528 : Centimos := aplicarEscala CuotaYEscalas.escalaGeneralEstatal c0505
  let c0529 : Centimos := aplicarEscala d.escalas.general c0505
  let c0530 : Centimos := aplicarEscala CuotaYEscalas.escalaGeneralEstatal c0521
  let c0531 : Centimos := aplicarEscala d.escalas.general c0523
  let c0532 : Centimos := c0528 - c0530
  let c0533 : Centimos := c0529 - c0531
  let c0536 : Centimos := aplicarEscala CuotaYEscalas.escalaAhorroEstatal c0510
  let c0537 : Centimos := aplicarEscala d.escalas.ahorro c0510
  let c0538 : Centimos := aplicarEscala CuotaYEscalas.escalaAhorroEstatal c0522
  let c0539 : Centimos := aplicarEscala d.escalas.ahorro c0524
  let c0540 : Centimos := c0536 - c0538
  let c0541 : Centimos := c0537 - c0539
  let c0545 : Centimos := c0532 + c0540
  let c0546 : Centimos := c0533 + c0541
  -- Cuotas líquidas
  let c0570 : Centimos := Liquidacion.cuotaLiquidaEstatal d
  let c0571 : Centimos := Liquidacion.cuotaLiquidaAutonomica c d
  let c0585 : Centimos := c0570
  let c0586 : Centimos := c0571
  let c0587 : Centimos := c0585 + c0586
  -- Cuota resultante de la autoliquidación
  let c0414 : Centimos := 0
  let c0588 : Centimos := d.minoraciones.dobleImposicionInternacional
  let c0589 : Centimos := d.minoraciones.deduccionArt9110
  let c0590 : Centimos := d.minoraciones.deduccionArt924
  let c0591 : Centimos := d.retencionesNoPracticadas
  let c0595 : Centimos := c0587 - c0588 - c0414 - c0589 - c0590 - c0591
  -- Retenciones e ingresos a cuenta
  let c0592 : Centimos := 0
  let c0593 : Centimos := 0
  let c0594 : Centimos := 0
  let c0596 : Centimos := d.minoraciones.retencionesEIngresosACuenta
  let c0597 : Centimos := 0
  let c0598 : Centimos := 0
  let c0599 : Centimos := 0
  let c0600 : Centimos := 0
  let c0601 : Centimos := 0
  let c0602 : Centimos := 0
  let c0603 : Centimos := 0
  let c0604 : Centimos := d.minoraciones.pagosFraccionados
  let c0605 : Centimos := d.minoraciones.cuotasIRNRCambioDeResidencia
    + d.minoraciones.retencionesPorCambioDeResidencia
  let c0606 : Centimos := d.minoraciones.retencionesArt9911
  let c0609 : Centimos :=
    c0592 + c0593 + c0594 + c0596 + c0597 + c0598 + c0599 + c0600 + c0601 + c0602 + c0603 + c0604
      + c0605 + c0606
  -- Cuota diferencial y resultado
  let c0610 : Saldo := (c0595 : Saldo) - (c0609 : Saldo)
  let c0611 : Centimos := 0
  let c0612 : Centimos := 0
  let c0613 : Centimos := 0
  let c0623 : Centimos := 0
  let c0624 : Centimos := 0
  let c0636 : Centimos := 0
  let c0637 : Centimos := 0
  let c0248 : Centimos := 0
  let c0249 : Centimos := 0
  let c0660 : Centimos := 0
  let c0661 : Centimos := 0
  let c0662 : Centimos := 0
  let c0663 : Centimos := 0
  let c0664 : Centimos := 0
  let c0666 : Centimos := 0
  let c0669 : Saldo := 0
  let c0670 : Saldo :=
    c0610 - (c0611 : Saldo) + (c0612 : Saldo) - (c0613 : Saldo) - (c0623 : Saldo) + (c0624 : Saldo)
      - (c0636 : Saldo) + (c0637 : Saldo) - (c0248 : Saldo) + (c0249 : Saldo) - (c0660 : Saldo)
      + (c0661 : Saldo) - (c0662 : Saldo) + (c0663 : Saldo) + (c0664 : Saldo) + (c0666 : Saldo)
      + c0669
  let c0693 : Centimos := 0
  let c0694 : Centimos := 0
  let c0695 : Saldo := restoDelResultado c0670 c0693 c0694
  { c0003 := c0003, c0004 := c0004, c0005 := c0005, c0006 := c0006, c0007 := c0007
    c0008 := c0008, c0009 := c0009, c0010 := c0010, c0011 := c0011, c0012 := c0012
    c0013 := c0013, c0014 := c0014, c0015 := c0015, c0016 := c0016, c0017 := c0017
    c0018 := c0018, c0019 := c0019, c0020 := c0020, c0021 := c0021, c0022 := c0022
    c0023 := c0023, c0024 := c0024, c0025 := c0025
    c0027 := c0027, c0028 := c0028, c0029 := c0029, c0030 := c0030, c0031 := c0031
    c0032 := c0032, c0033 := c0033, c0034 := c0034, c0035 := c0035, c0036 := c0036
    c0037 := c0037, c0038 := c0038, c0039 := c0039, c0040 := c0040, c0041 := c0041
    c0057 := c0057, c0058 := c0058
    c0060 := c0060
    c0089 := c0155, c0100 := decide (0 < Liquidacion.reduccionInmobiliaria d), c0101 := 0
    c0102 := c0102, c0103 := c0103, c0104 := c0104, c0105 := c0105, c0106 := c0106
    c0107 := CapitalInmobiliario.deducibleDelPrimerNumero d.inmobiliarioIntegros
      (CapitalInmobiliario.gastosDelPrimerNumero d.inmobiliarioGastos)
      d.inmobiliarioExcesosPendientes d.inmobiliarioCriterios
    c0108 := CapitalInmobiliario.excesoQuePasa d.inmobiliarioIntegros
      (CapitalInmobiliario.gastosDelPrimerNumero d.inmobiliarioGastos)
      d.inmobiliarioExcesosPendientes d.inmobiliarioCriterios
    c0109 := c0109, c0110 := c0110, c0111 := c0111, c0112 := c0112, c0113 := c0113, c0114 := c0114
    c0115 := c0115, c0116 := c0116, c0117 := c0117, c0131 := c0131, c0148 := c0148
    c0149 := c0149, c0150 := c0150, c0151 := c0151, c0152 := c0152, c0153 := c0153
    c0154 := c0154, c0155 := c0155, c0156 := c0156
    c0248 := c0248, c0249 := c0249, c0414 := c0414
    c0435 := c0435, c0460 := c0460, c0500 := c0500, c0505 := c0505, c0510 := c0510
    c0519 := c0519, c0520 := c0520, c0521 := c0521, c0522 := c0522, c0523 := c0523
    c0524 := c0524
    c0528 := c0528, c0529 := c0529, c0530 := c0530, c0531 := c0531, c0532 := c0532
    c0533 := c0533, c0536 := c0536, c0537 := c0537, c0538 := c0538, c0539 := c0539
    c0540 := c0540, c0541 := c0541, c0545 := c0545, c0546 := c0546
    c0570 := c0570, c0571 := c0571, c0585 := c0585, c0586 := c0586, c0587 := c0587
    c0588 := c0588, c0589 := c0589, c0590 := c0590, c0591 := c0591, c0592 := c0592
    c0593 := c0593, c0594 := c0594, c0595 := c0595
    c0596 := c0596, c0597 := c0597, c0598 := c0598, c0599 := c0599, c0600 := c0600
    c0601 := c0601, c0602 := c0602, c0603 := c0603, c0604 := c0604, c0605 := c0605
    c0606 := c0606, c0609 := c0609, c0610 := c0610
    c0611 := c0611, c0612 := c0612, c0613 := c0613, c0623 := c0623, c0624 := c0624
    c0636 := c0636, c0637 := c0637
    c0660 := c0660, c0661 := c0661, c0662 := c0662, c0663 := c0663, c0664 := c0664
    c0666 := c0666, c0669 := c0669
    c0670 := c0670, c0693 := c0693, c0694 := c0694, c0695 := c0695 }

/-! ## Auxiliares aritméticos de la cuota -/

/-- Con las cuatro deducciones de la cuota resultante en cero, restarlas no altera la cuota líquida
total: es lo que afirma `[0595] = [0570] + [0571]` sin deducciones. -/
theorem restaDeLaCuotaConDeduccionesNulas (a b x y z w : Nat) (h : x + y + z + w = 0) :
    a + b - x - 0 - y - z - w = a + b := by omega

/-- [LIRPF 79] La cuota diferencial es la cuota líquida total menos las deducciones de la cuota
resultante y los pagos a cuenta, cuando aquellas caben en la cuota: es la operación de
`CuotaYEscalas.cuotaDiferencial` descompuesta en las casillas `[0588]` a `[0609]`. -/
theorem cuotaDiferencialDeLasCasillas (cli cauto x y z w pagos : Nat)
    (h : x + y + z + w ≤ cli + cauto) :
    (((cli + cauto) - x - 0 - y - z - w : Nat) : Int) - (pagos : Int)
      = ((cli + cauto : Nat) : Int) - ((x + y + z + w + pagos : Nat) : Int) := by omega

/-! ## Las rentas, casilla a casilla -/

/-- `[0025]` es el rendimiento neto reducido del trabajo del art. 20 tal como lo calcula
`RendimientosTrabajo`: los ingresos íntegros de `[0012]` menos los gastos del art. 19.2, con el límite
de los otros gastos, la reducción del art. 20 y la de `[0057]`. -/
theorem c0025_esElRendimientoNetoReducidoDelTrabajo (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0025 = Liquidacion.rendimientoTrabajo d := by
  simp [aModelo100, Liquidacion.rendimientoTrabajo, RendimientosTrabajo.rendimientoNetoTrasReduccion20]

/-- `[0022]` es el rendimiento neto del trabajo del art. 19.1, con el límite del último párrafo del
art. 19.2.f) aplicado sobre el conjunto de los otros gastos deducibles. -/
theorem c0022_esElRendimientoNetoDelArt19 (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0022 =
      RendimientosTrabajo.rendimientoNeto d.trabajoGastos d.trabajoIntegro := rfl

/-- [LIRPF 17] [LIRPF DA 60.ª] `[0012]` es la fórmula oficial del diccionario del modelo, que descuenta
la reducción de `[0058]` junto con la de `[0011]`: los seis sumandos del art. 17 y las dos reducciones. -/
theorem c0012_esLaFormulaOficial (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0012 = (aModelo100 d c).c0003 + (aModelo100 d c).c0007
      + (aModelo100 d c).c0008 + (aModelo100 d c).c0024 + (aModelo100 d c).c0009
      + (aModelo100 d c).c0010 - (aModelo100 d c).c0011 - (aModelo100 d c).c0058 := rfl

/-- [LIRPF 20, último párrafo] `[0025]` descuenta de `[0022]` la reducción de `[0057]` antes de la del
art. 20 de `[0023]`, y trunca el saldo en cero. En la proyección `[0057]` es cero, porque `Liquidacion`
no modela el régimen de la Copa América Barcelona. -/
theorem c0025_descuentaLaReduccionDel0057 (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0025 =
      RendimientosTrabajo.saldoTrasReduccion20
        ((aModelo100 d c).c0022 - ((aModelo100 d c).c0057 : Saldo)) (aModelo100 d c).c0023 := rfl

/-- Las dos reducciones que restan en `[0012]` y `[0025]` no se proyectan: sin campo en
`Liquidacion.Datos`, la proyección las consigna por cero. -/
theorem c0057_y_c0058_quedanACero (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0057 = 0 ∧ (aModelo100 d c).c0058 = 0 := ⟨rfl, rfl⟩

/-- [LIRPF 46] Los rendimientos del capital mobiliario no se duplican: van al ahorro en `[0041]` o a la
renta general en `[0060]`, nunca a las dos. -/
theorem capitalMobiliario_enUnaSolaBase (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0041 = 0 ∨ (aModelo100 d c).c0060 = 0 := by
  simp only [aModelo100]
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- `[0154]` es el rendimiento neto reducido del capital inmobiliario del art. 23, con la reducción del
art. 23.2 por arrendamiento de vivienda ya practicada. -/
theorem c0154_esElRendimientoNetoReducidoDelCapitalInmobiliario (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0154 = Liquidacion.rendimientoInmobiliario d := rfl

/-- `[0149]` es el rendimiento neto del capital inmobiliario del art. 23.1, con el límite conjunto del
número 1.º del apartado 1.a) aplicado. -/
theorem c0149_esElRendimientoNetoDelCapitalInmobiliario (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0149 = Liquidacion.rendimientoInmobiliarioNeto d := rfl

/-- [LIRPF 85.1] `[0155]` y su desglose `[0089]` llevan la renta imputada del art. 85 tal como la calcula
la regla única del flujo: con la escala aplicada a la suma de los valores catastrales, dos pisos de
60.000 € imputan 1.400 € en cada una de las dos casillas y no los 1.320 € de aplicarla inmueble a
inmueble. -/
example :
    (aModelo100
        { anioImpositivo := 2027
          inmueblesImputados :=
            [ { clase := .urbano, valorCatastral := some (euros 60000)
                diasDePosesionEnElPeriodo := 365 }
            , { clase := .urbano, valorCatastral := some (euros 60000)
                diasDePosesionEnElPeriodo := 365 } ] }
        {}).c0155 = euros 1400 := by
  decide

/-- [LIRPF 85.1] [LIRPF 48.a)] La renta imputada del art. 85 no se queda en su casilla: entra en el
compartimento a) de la base imponible general, de modo que un piso no arrendado de 60.000 € sin ninguna
otra renta da `[0435]` = `[0155]` = 1.200 € con la redacción del tipo único de 2026 —el 2 por ciento,
porque los valores catastrales no constan revisados—. -/
example :
    (aModelo100
        { anioImpositivo := 2026
          inmueblesImputados :=
            [ { clase := .urbano, valorCatastral := some (euros 60000)
                diasDePosesionEnElPeriodo := 365 } ] }
        {}).c0435 = ((euros 1200 : Centimos) : Saldo) ∧
      (aModelo100
        { anioImpositivo := 2026
          inmueblesImputados :=
            [ { clase := .urbano, valorCatastral := some (euros 60000)
                diasDePosesionEnElPeriodo := 365 } ] }
        {}).c0155 = euros 1200 := by
  decide

/-- [LIRPF 23.2] `[0100]` se marca exactamente cuando la reducción por arrendamiento de vivienda procede
con importe positivo: no basta con que el inmueble esté arrendado. -/
theorem c0100_seMarcaCuandoLaReduccionProcede (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0100 = true ↔ 0 < Liquidacion.reduccionInmobiliaria d := by
  simp [aModelo100]

/-- [LIRPF 23.2] `[0100]` es la marca de `[0150]`: se marca si y solo si la casilla de la reducción
consigna un importe positivo. -/
theorem c0100_marcaLaReduccionDe0150 (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0100 = true ↔ 0 < (aModelo100 d c).c0150 :=
  c0100_seMarcaCuandoLaReduccionProcede d c

/-! ## Las bases y el mínimo -/

/-- `[0435]` es la base imponible general y `[0460]` la del ahorro: las del art. 47, con las
compensaciones de los arts. 48 y 49 ya practicadas. -/
theorem basesImponibles_sonLasDelArt47 (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0435 = (Liquidacion.baseImponible d).general ∧
      (aModelo100 d c).c0460 = (Liquidacion.baseImponible d).ahorro := ⟨rfl, rfl⟩

/-- `[0510]` es la base liquidable del ahorro del art. 50.2. -/
theorem c0510_esLaBaseLiquidableDelAhorro (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0510 = (Liquidacion.baseLiquidable d).ahorro := rfl

/-- `[0505]` nunca supera la base liquidable general de `[0500]` cuando esa base no es negativa: el
gravamen de los arts. 63.1.1.º y 74.1.1.º alcanza solo a la base efectiva. -/
theorem c0505_noSuperaLaBaseLiquidableGeneral (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (h : 0 ≤ (aModelo100 d c).c0500) :
    ((aModelo100 d c).c0505 : Saldo) ≤ (aModelo100 d c).c0500 := by
  have htoNat : (((aModelo100 d c).c0500).toNat : Saldo) = (aModelo100 d c).c0500 :=
    Int.toNat_of_nonneg h
  simp only [aModelo100, Liquidacion.bases, partePositiva] at htoNat ⊢
  rw [htoNat]
  exact Int.le_refl _

/-- [LIRPF 56.2] Las casillas `[0521]` y `[0522]` reparten la parte estatal del mínimo personal y
familiar entre las dos bases liquidables, y ese reparto no excede del mínimo de `[0519]`. -/
theorem minimoRepartido_noExcedeElMinimo (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0521 + (aModelo100 d c).c0522 ≤ (aModelo100 d c).c0519 := by
  have hle : ∀ a b : Centimos, minCentimos a b ≤ a := by
    intro a b
    unfold minCentimos
    split
    · exact Nat.le_refl a
    · rename_i h
      exact Nat.le_of_lt (Nat.lt_of_not_le h)
  have hgen : CuotaYEscalas.minimoEnGeneral (Liquidacion.minimo d) (Liquidacion.bases d).general
      ≤ Liquidacion.minimo d := CuotaYEscalas.minimoEnGeneral_le _ _
  have haho :
      CuotaYEscalas.minimoEnAhorro (Liquidacion.minimo d) (Liquidacion.bases d).general
          (Liquidacion.bases d).ahorro
        ≤ Liquidacion.minimo d -
            CuotaYEscalas.minimoEnGeneral (Liquidacion.minimo d) (Liquidacion.bases d).general := by
    unfold CuotaYEscalas.minimoEnAhorro CuotaYEscalas.minimoEnGeneral
    exact hle _ _
  calc (aModelo100 d c).c0521 + (aModelo100 d c).c0522
      ≤ CuotaYEscalas.minimoEnGeneral (Liquidacion.minimo d) (Liquidacion.bases d).general +
          (Liquidacion.minimo d -
            CuotaYEscalas.minimoEnGeneral (Liquidacion.minimo d) (Liquidacion.bases d).general) :=
        Nat.add_le_add_left haho _
    _ = Liquidacion.minimo d := Nat.add_sub_cancel' hgen
    _ = (aModelo100 d c).c0519 := rfl

/-- [LIRPF 56.2] Cuando la base liquidable del ahorro cubre el resto del mínimo, las dos casillas del
reparto suman exactamente el mínimo de `[0519]`. -/
theorem minimoRepartido_sumaElMinimoCuandoCabe (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios)
    (h : (aModelo100 d c).c0519 - (aModelo100 d c).c0521 ≤ (aModelo100 d c).c0510) :
    (aModelo100 d c).c0521 + (aModelo100 d c).c0522 = (aModelo100 d c).c0519 := by
  simp only [aModelo100] at h ⊢
  exact CuotaYEscalas.minimoEnGeneral_add_minimoEnAhorro _ _ _ h

/-! ## Las cuotas -/

/-- La cuota íntegra estatal es la suma de las cuotas de las dos bases: `[0545] = [0532] + [0540]`. -/
theorem cuotaIntegraEstatal_esLaSumaDeSusPartes (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0545 = (aModelo100 d c).c0532 + (aModelo100 d c).c0540 := rfl

/-- La cuota íntegra autonómica es la suma de las cuotas de las dos bases: `[0546] = [0533] +
[0541]`. -/
theorem cuotaIntegraAutonomica_esLaSumaDeSusPartes (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0546 = (aModelo100 d c).c0533 + (aModelo100 d c).c0541 := rfl

/-- `[0545]` es la cuota íntegra estatal del art. 62 tal como la calcula `CuotaYEscalas`: la escala
general aplicada a la base liquidable general menos la aplicada a la parte del mínimo, más lo mismo en
la escala del ahorro. -/
theorem c0545_esLaCuotaIntegraEstatalDelArt62 (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0545 = Liquidacion.cuotaIntegraEstatal d := rfl

/-- `[0546]` es la cuota íntegra autonómica del art. 73 tal como la calcula `CuotaYEscalas`, con la
escala general que haya aprobado la comunidad autónoma. -/
theorem c0546_esLaCuotaIntegraAutonomicaDelArt73 (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0546 = Liquidacion.cuotaIntegraAutonomica d := rfl

/-- La cuota líquida total del art. 79 es la suma de las dos cuotas líquidas y no tiene casilla propia:
`[0570] + [0571]` es la cuota líquida total, mientras que `[0585]` es solo la parte estatal
incrementada. -/
theorem cuotaLiquidaTotal_esLaSumaDeLasDosCasillas (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0570 + (aModelo100 d c).c0571 = Liquidacion.cuotaLiquidaTotal c d := rfl

/-- `[0587]` es la cuota líquida incrementada total, `[0585] + [0586]`. -/
theorem cuotaLiquidaIncrementadaTotal_esLaSuma (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0587 = (aModelo100 d c).c0585 + (aModelo100 d c).c0586 := rfl

/-- Sin las regularizaciones de `[0568]`, `[0569]`, `[0572]` a `[0584]` y `[0504]`, la cuota líquida
incrementada total `[0587]` es exactamente la cuota líquida total del art. 79: `[0570] + [0571]`. -/
theorem c0587_sinRegularizaciones (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0587 = (aModelo100 d c).c0570 + (aModelo100 d c).c0571 := rfl

/-- [LIRPF 67.2] [LIRPF 77.2] Las deducciones nunca elevan la cuota: las dos cuotas líquidas quedan por
debajo de las íntegras. -/
theorem cuotasLiquidas_noSuperanLasIntegras (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0570 ≤ (aModelo100 d c).c0545 ∧
      (aModelo100 d c).c0571 ≤ (aModelo100 d c).c0546 :=
  ⟨Deducciones.cuotaLiquidaEstatal_le_cuotaIntegra _ _,
   CuotaYEscalas.cuotaLiquidaAutonomica_le _ _ _⟩

/-! ## La cuota resultante y la cuota diferencial -/

/-- [LIRPF 79] Sin las deducciones de las letras a) y b) del art. 79.1 ni las retenciones no practicadas
del art. 99.5, la cuota resultante de la autoliquidación es la cuota líquida total:
`[0595] = [0570] + [0571]`. -/
theorem c0595_sinDeduccionesDeLaCuota (d : Liquidacion.Datos) (c : Liquidacion.Criterios)
    (h : (aModelo100 d c).c0588 + (aModelo100 d c).c0589 + (aModelo100 d c).c0590
          + (aModelo100 d c).c0591 = 0) :
    (aModelo100 d c).c0595 = (aModelo100 d c).c0570 + (aModelo100 d c).c0571 := by
  simp only [aModelo100] at h ⊢
  exact restaDeLaCuotaConDeduccionesNulas _ _ _ _ _ _ h

/-- [LIRPF 79.1.e)] El total de pagos a cuenta de `[0609]` es la suma de las casillas de los pagos
efectivamente satisfechos, `[0592]` a `[0606]`. -/
theorem c0609_esLaSumaDeLosPagos (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0609 = (aModelo100 d c).c0592 + (aModelo100 d c).c0593
      + (aModelo100 d c).c0594 + (aModelo100 d c).c0596 + (aModelo100 d c).c0597
      + (aModelo100 d c).c0598 + (aModelo100 d c).c0599 + (aModelo100 d c).c0600
      + (aModelo100 d c).c0601 + (aModelo100 d c).c0602 + (aModelo100 d c).c0603
      + (aModelo100 d c).c0604 + (aModelo100 d c).c0605 + (aModelo100 d c).c0606 := rfl

/-- [LIRPF 79] La cuota diferencial es la cuota resultante de la autoliquidación menos el total de
pagos a cuenta: `[0610] = [0595] - [0609]`. -/
theorem c0610_esLaCuotaResultanteMenosLosPagos (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0610 = ((aModelo100 d c).c0595 : Saldo) -
      ((aModelo100 d c).c0609 : Saldo) := rfl

/-- [LIRPF 79.1.a)] [LIRPF 79.1.b)] Las tres deducciones de las letras a) y b) del art. 79 que el modelo
resta en la cuota resultante son las de `Liquidacion.MinoracionesCuotaDiferencial`. -/
theorem deduccionesDeLaCuotaResultante_sonLasDelArt79 (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0588 = d.minoraciones.dobleImposicionInternacional ∧
      (aModelo100 d c).c0589 = d.minoraciones.deduccionArt9110 ∧
      (aModelo100 d c).c0590 = d.minoraciones.deduccionArt924 := ⟨rfl, rfl, rfl⟩

/-- [LIRPF 99.5, párrafo segundo] La casilla `[0591]` no es una letra del art. 79: lleva las retenciones no
practicadas que el perceptor deduce de la cuota, de modo que sale de `Liquidacion.Datos` y no de
`minoraciones`. El diccionario del modelo 100 le da el campo `CLDED6`, no el `RET11` de la `[0606]`. -/
theorem c0591_sonLasRetencionesNoPracticadas (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0591 = d.retencionesNoPracticadas := rfl

/-- [LIRPF 79.1.c)] [LIRPF 99.11] La casilla `[0606]` es la letra c) del art. 79: las retenciones del art.
11 de la Directiva 2003/48/CE, y no las del art. 99.8, que son la letra d) y van en la `[0605]`. -/
theorem c0606_sonLasRetencionesDeLaDirectiva (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0606 = d.minoraciones.retencionesArt9911 := rfl

/-- [LIRPF 79.1.d)] [LIRPF 99.8] La casilla `[0605]` reúne las dos partidas de la letra d) del art. 79: las
retenciones del art. 99.8 por el cambio de residencia y las cuotas del Impuesto sobre la Renta de no
Residentes devengadas en ese período. -/
theorem c0605_sonLasDosPartidasDeLaLetraD (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0605 = d.minoraciones.cuotasIRNRCambioDeResidencia
      + d.minoraciones.retencionesPorCambioDeResidencia := rfl

/-- [LIRPF 99.5] [LIRPF 99.11] [LIRPF 79.1.d)] Cada casilla recibe su concepto y ninguna el de otra: 300 €
de retenciones no practicadas van a `[0591]`, 200 € del art. 11 de la Directiva a `[0606]` y 100 € del
art. 99.8 más 50 € de cuotas del IRNR, las dos de la letra d), a `[0605]`. -/
example :
    (aModelo100
        { retencionesNoPracticadas := euros 300
          minoraciones :=
            { retencionesArt9911 := euros 200
              retencionesPorCambioDeResidencia := euros 100
              cuotasIRNRCambioDeResidencia := euros 50 } } {}).c0591 = euros 300 ∧
      (aModelo100
        { retencionesNoPracticadas := euros 300
          minoraciones :=
            { retencionesArt9911 := euros 200
              retencionesPorCambioDeResidencia := euros 100
              cuotasIRNRCambioDeResidencia := euros 50 } } {}).c0606 = euros 200 ∧
      (aModelo100
        { retencionesNoPracticadas := euros 300
          minoraciones :=
            { retencionesArt9911 := euros 200
              retencionesPorCambioDeResidencia := euros 100
              cuotasIRNRCambioDeResidencia := euros 50 } } {}).c0605 = euros 150 := by
  decide

/-- [LIRPF DA 61.ª, apartado 2] La deducción por obtención de rendimientos del trabajo restaría de
`[0595]` una vez practicada la del art. 80 en `[0588]`, que es el orden de la fórmula del modelo; pero
`Liquidacion` se detiene en el art. 79 y no la modela, así que la proyección la deja en cero. -/
theorem c0414_quedaACero (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0414 = 0 := rfl

/-- [LIRPF 79] Lo que resta la cuota resultante —las letras a) y b), `[0588]` a `[0590]`— y lo que resta la
cuota diferencial —las letras c), d) y e), `[0609]`— suman el total de minoraciones del art. 79. La `[0591]`
queda fuera de la suma porque no es una letra del precepto: es la retención no practicada del art. 99.5,
párrafo segundo. -/
theorem c0609_masDeducciones_esElTotalDelArt79 (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0609 + ((aModelo100 d c).c0588 + (aModelo100 d c).c0589
      + (aModelo100 d c).c0590) =
      d.minoraciones.total := by
  simp only [aModelo100, CuotaYEscalas.MinoracionesCuotaDiferencial.total,
    Nat.zero_add, Nat.add_zero]
  ac_rfl

/-- [LIRPF 79] Sin las deducciones de los arts. 81 y 81 bis, el resultado de la declaración es la cuota
diferencial: `[0670] = [0610]`. -/
theorem c0670_sinDeduccionesDeLaCuotaDiferencial (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0670 = (aModelo100 d c).c0610 := by
  simp [aModelo100]

/-- Sin solicitar la suspensión ni renunciar a la devolución, el resto de `[0695]` es el resultado de la
declaración de `[0670]`: así lo deja la proyección. -/
theorem c0695_esElResultado (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    (aModelo100 d c).c0695 = (aModelo100 d c).c0670 := by
  simp only [aModelo100]
  exact restoDelResultado_sinSolicitudes _



/-! ## Escenarios: la declaración de un asalariado -/

/-- Asalariado con 30.000 € de sueldo, 2.000 € de cotizaciones y 200 € de cuota sindical, sin cargas
familiares y con 6.000 € retenidos: la misma liquidación de `Liquidacion.asalariadoSimple`. -/
def asalariadoSimple : Modelo100 := aModelo100 Liquidacion.asalariadoSimple {}

example : asalariadoSimple.c0003 = euros 30000 := by decide
example : asalariadoSimple.c0013 = euros 2000 := by decide
example : asalariadoSimple.c0014 = euros 200 := by decide
example : asalariadoSimple.c0017 = eurosInt 27800 := by decide
example : asalariadoSimple.c0019 = euros 2000 := by decide
example : asalariadoSimple.c0022 = eurosInt 25800 := by decide
example : asalariadoSimple.c0025 = eurosInt 25800 := by decide
example : asalariadoSimple.c0435 = eurosInt 25800 := by decide
example : asalariadoSimple.c0460 = 0 := by decide
example : asalariadoSimple.c0505 = euros 25800 := by decide
example : asalariadoSimple.c0510 = 0 := by decide
example : asalariadoSimple.c0519 = euros 5550 := by decide
example : asalariadoSimple.c0521 = euros 5550 := by decide
example : asalariadoSimple.c0522 = 0 := by decide
example : asalariadoSimple.c0532 = 242550 := by decide
example : asalariadoSimple.c0540 = 0 := by decide
example : asalariadoSimple.c0545 = 242550 := by decide
example : asalariadoSimple.c0546 = 242550 := by decide
example : asalariadoSimple.c0570 = 242550 := by decide
example : asalariadoSimple.c0571 = 242550 := by decide
example : asalariadoSimple.c0585 = 242550 := by decide
example : asalariadoSimple.c0586 = 242550 := by decide
example : asalariadoSimple.c0587 = 485100 := by decide
example : asalariadoSimple.c0595 = 485100 := by decide
example : asalariadoSimple.c0609 = euros 6000 := by decide
example : asalariadoSimple.c0610 = -114900 := by decide
example : asalariadoSimple.c0670 = -114900 := by decide
example : asalariadoSimple.c0695 = -114900 := by decide

/-- La casilla `[0585]` no es la cuota líquida total: es la parte estatal incrementada, y la total
—sin casilla propia— es la suma de `[0585]` y `[0586]`. -/
example : asalariadoSimple.c0585 + asalariadoSimple.c0586 = asalariadoSimple.c0587 := by decide
example : asalariadoSimple.c0585 ≠ asalariadoSimple.c0587 := by decide

/-- [LIRPF 19.2.d)] El tope de 500 € de `[0015]` es el que publica el diccionario del modelo, no la
LIRPF: 800 € de cuotas colegiales con colegiación obligatoria se consignan por 500 €. -/
example : (aModelo100 { Liquidacion.asalariadoSimple with
    trabajoGastos := { cotizacionesSeguridadSocial := euros 2000, cuotasColegiales := euros 800
                       colegiacionObligatoria := true } } {}).c0015 = euros 500 := by decide

/-- [LIRPF 85] La proyección no consigna rentas inmobiliarias imputadas: `[0089]` y `[0155]` quedan a
cero, según la simplificación que lo declara. -/
example : asalariadoSimple.c0089 = 0 := by decide
example : asalariadoSimple.c0155 = 0 := by decide

/-! ## Escenarios: capital inmobiliario -/

/-- Asalariado con 24.000 € de sueldo que arrienda una vivienda por 12.000 €, con 1.000 € de intereses,
500 € de reparaciones, 200 € de tributos y 3.000 € de amortización: el art. 23.2 reduce el rendimiento
neto a la mitad. -/
def conAlquilerDeVivienda : Modelo100 := aModelo100 Liquidacion.asalariadoConAlquilerDeVivienda {}

example : conAlquilerDeVivienda.c0100 = true := by decide
example : conAlquilerDeVivienda.c0102 = euros 12000 := by decide
example : conAlquilerDeVivienda.c0105 = euros 1000 := by decide
example : conAlquilerDeVivienda.c0106 = euros 500 := by decide
example : conAlquilerDeVivienda.c0115 = euros 200 := by decide
example : conAlquilerDeVivienda.c0131 = euros 3000 := by decide
example : conAlquilerDeVivienda.c0107 = euros 1500 := by decide
example : conAlquilerDeVivienda.c0149 = eurosInt 7300 := by decide
example : conAlquilerDeVivienda.c0150 = euros 3650 := by decide
example : conAlquilerDeVivienda.c0154 = eurosInt 3650 := by decide
example : conAlquilerDeVivienda.c0156 = eurosInt 3650 := by decide
example : conAlquilerDeVivienda.c0609 = euros 3000 := by decide

/-- [LIRPF 23.2] El contrato de `[0100]` que incumple el art. 17.6 de la Ley 29/1994 no da derecho a la
reducción: la casilla no se marca y `[0150]` queda a cero aunque el inmueble esté arrendado. -/
example : (aModelo100 { Liquidacion.asalariadoConAlquilerDeVivienda with
    inmobiliarioArrendamiento :=
      some { fechaDeCelebracion := ⟨2026, 1, 1⟩
             rentaInicial := euros 12000
             ultimaRentaDelContratoAnteriorActualizada := euros 12000
             nuevoContratoDelMismoArrendador := true
             cumpleElArt17punto6LAU := false } } {}).c0100 = false := by decide
example : (aModelo100 { Liquidacion.asalariadoConAlquilerDeVivienda with
    inmobiliarioArrendamiento :=
      some { fechaDeCelebracion := ⟨2026, 1, 1⟩
             rentaInicial := euros 12000
             ultimaRentaDelContratoAnteriorActualizada := euros 12000
             nuevoContratoDelMismoArrendador := true
             cumpleElArt17punto6LAU := false } } {}).c0150 = 0 := by decide

/-- [LIRPF 23.2] Tampoco procede la reducción si la autoliquidación se presentó después de iniciado el
procedimiento de verificación, comprobación limitada o inspección. -/
example : (aModelo100 { Liquidacion.asalariadoConAlquilerDeVivienda with
    inmobiliarioArrendamiento :=
      some { fechaDeCelebracion := ⟨2026, 1, 1⟩
             rentaInicial := euros 12000
             ultimaRentaDelContratoAnteriorActualizada := euros 12000
             nuevoContratoDelMismoArrendador := true
             autoliquidacionPresentadaAntesDelProcedimiento := false } } {}).c0100
    = false := by decide
example : (aModelo100 { Liquidacion.asalariadoConAlquilerDeVivienda with
    inmobiliarioArrendamiento :=
      some { fechaDeCelebracion := ⟨2026, 1, 1⟩
             rentaInicial := euros 12000
             ultimaRentaDelContratoAnteriorActualizada := euros 12000
             nuevoContratoDelMismoArrendador := true
             autoliquidacionPresentadaAntesDelProcedimiento := false } } {}).c0150
    = 0 := by decide

/-- [LIRPF 23.2] `[0101]` cuenta días y no importes: la proyección la deja a cero porque el número de
días de cada uso no interviene en ningún cálculo de la cuota. -/
example : conAlquilerDeVivienda.c0101 = 0 := by decide

/-! ## Escenarios: capital mobiliario y compensación del ahorro -/

/-- Inversor sin rentas del trabajo con 40.000 € de rendimientos del capital mobiliario del ahorro y una
pérdida patrimonial de 10.000 € por una transmisión: el art. 49.1 solo deja compensar el 25 por ciento,
de modo que la base del ahorro es 30.000 €. -/
def inversorConCompensacion : Modelo100 := aModelo100 Liquidacion.inversorConCompensacionDelAhorro {}

example : inversorConCompensacion.c0036 = eurosInt 40000 := by decide
example : inversorConCompensacion.c0037 = 0 := by decide
example : inversorConCompensacion.c0038 = eurosInt 40000 := by decide
example : inversorConCompensacion.c0041 = eurosInt 40000 := by decide
example : inversorConCompensacion.c0060 = 0 := by decide
example : inversorConCompensacion.c0460 = euros 30000 := by decide
example : inversorConCompensacion.c0505 = 0 := by decide
example : inversorConCompensacion.c0510 = euros 30000 := by decide

/-- [LIRPF 26.1] El gasto de administración y depósito sí reduce el rendimiento consignado en
`[0037]`; la contraprestación de una gestión discrecional de carteras, no. -/
example : (aModelo100 { Liquidacion.inversorConCompensacionDelAhorro with
    capitalMobiliarioGastos := [{ clase := .administracionYDeposito, importe := euros 500 }] } {}).c0037
    = euros 500 := by decide
example : (aModelo100 { Liquidacion.inversorConCompensacionDelAhorro with
    capitalMobiliarioGastos :=
      [{ clase := .gestionDiscrecionalDeCarteras, importe := euros 500 }] } {}).c0037
    = 0 := by decide

/-! ## Escenarios: el mínimo que no encuentra base -/

/-- 12.000 € de sueldo con la reducción del art. 20 y 1.000 € de capital mobiliario del ahorro: el
mínimo de 5.550 € supera la base liquidable general de 1.698 €. -/
def minimoQueNoEncuentraBase : Modelo100 := aModelo100 Liquidacion.minimoQueNoEncuentraBase {}

example : minimoQueNoEncuentraBase.c0025 = eurosInt 1698 := by decide
example : minimoQueNoEncuentraBase.c0505 = euros 1698 := by decide
example : minimoQueNoEncuentraBase.c0519 = euros 5550 := by decide
example : minimoQueNoEncuentraBase.c0521 = euros 1698 := by decide
example : minimoQueNoEncuentraBase.c0522 = euros 1000 := by decide
example : minimoQueNoEncuentraBase.c0545 = 0 := by decide
example : minimoQueNoEncuentraBase.c0595 = 0 := by decide
example : minimoQueNoEncuentraBase.c0610 = -60000 := by decide

/-! ## Escenarios: deducciones de la cuota íntegra -/

/-- Asalariado con 40.000 € de sueldo que deduce 349,73 € del art. 68.6 por el alquiler de su vivienda
habitual, 1.000 € de donativos del art. 68.3 y 200 € de deducción autonómica. -/
def conDeduccionesDelArt68 : Modelo100 := aModelo100 Liquidacion.conDeduccionesDelArt68 {}

example : conDeduccionesDelArt68.c0545 = 389100 := by decide
example : conDeduccionesDelArt68.c0546 = 389100 := by decide
example : conDeduccionesDelArt68.c0570 = 304127 := by decide
example : conDeduccionesDelArt68.c0571 = 319100 := by decide
example : conDeduccionesDelArt68.c0587 = 623227 := by decide
example : conDeduccionesDelArt68.c0595 = 623227 := by decide
example : conDeduccionesDelArt68.c0610 = -276773 := by decide

end LeyEspanola.AEAT
