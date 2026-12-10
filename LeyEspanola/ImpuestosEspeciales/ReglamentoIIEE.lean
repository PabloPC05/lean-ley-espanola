import LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales
import LeyEspanola.Nucleo.Calendario

/-!
# Reglamento de los Impuestos Especiales (Real Decreto 1165/1995)

Formaliza las reglas comprobables del **Reglamento de los Impuestos Especiales**, aprobado por el
Real Decreto 1165/1995, de 7 de julio (BOE-A-1995-18266), en el texto consolidado de 24/09/2026
(`fuentes/es/BOE-A-1995-18266.md`, legalize-es@b8d18522). Cada declaración cita el precepto del que
sale como `[RIE 43.2.b.1.º]`.

Se formaliza:

* **Garantías** ([RIE 43]): las clases de obligado que las prestan antes de la inscripción en el
  registro territorial ([RIE 43.1]); la base y el porcentaje de fabricantes ([RIE 43.2.a],
  [RIE 43.2.b]), con la porción de alcohol desnaturalizado al 1,5 por 100 ([RIE 43.2.b.1.º]) y la de
  bioetanol y biometanol al 2,5 por 100 ([RIE 43.2.b.8.º]); las de los depósitos fiscales
  ([RIE 43.3]) con sus ocho importes mínimos y la no exigibilidad del mínimo para el vino
  ([RIE 43.3.c.9.º]); las de los almacenes fiscales ([RIE 43.4]); la deducción de hasta el 80 por
  100 cuando el depositario no es titular ([RIE 43.6]); las de destinatarios registrados y
  certificados ([RIE 43.7]); la de representantes fiscales ([RIE 43.8]); la garantía global de los
  expedidores registrados con sus mínimos y sus dos excepciones de volumen ([RIE 43.9.b]); la de
  3.000 euros de vino y tarifa 2.ª con destino intracomunitario ([RIE 43.10]); la garantía global de
  los depositarios autorizados expedidores intracomunitarios, con el 1 por 1.000 de los envíos
  marítimos, fluviales o por tuberías y del vino, el 1 por 100 del valor del gas natural y de la
  tarifa 2.ª ([RIE 43.11.a.1.º], [RIE 43.11.a.2.º]), sus mínimos ([RIE 43.11.a.3.º]) y, en las
  bebidas derivadas de hasta 25.000 litros, el mínimo del euro por litro de alcohol puro con 3.000
  euros, que se aplica junto al 2,5 por 100 y no en su lugar ([RIE 43.11.a.3.º], último guion); la
  garantía complementaria de una sola expedición ([RIE 43.9.b]); la no exigibilidad a las
  Administraciones públicas ([RIE 43.3.e]); la actualización en quince días naturales ([RIE 43.14]);
  la dispensa por debajo de 1.000 euros y su excepción intracomunitaria ([RIE 43.15]); la garantía
  fija de 6.000 euros de los líquidos para cigarrillos electrónicos y la exoneración de las tiendas
  libres de impuestos ([RIE 43.16]); el requisito del 50 por 100 de fabricación propia para recibir
  en fábrica y, si no se alcanza, la garantía de los importes mínimos de los depósitos fiscales
  ([RIE 45.1]) y la garantía global ante una sola oficina gestora ([RIE 45.2]).

* **Porcentajes reglamentarios de pérdidas**: el concepto, la regla de que se aplican sobre la
  entrada del proceso y la suma ponderada de los procesos integrales ([RIE 1.12]); el exceso como
  bien fabricado y salido ([RIE 15.1]); la proporcionalidad por días del trimestre ([RIE 15.4]) y
  las pérdidas no consignadas ([RIE 15.5]); las pérdidas en la circulación interna, con el asiento
  en cinco días naturales y la prueba en cuatro meses ([RIE 16.A.2] a [RIE 16.A.6]); los recuentos
  trimestrales y las existencias medias ([RIE 51.1], [RIE 51.4]) con la regularización del 1 por 100
  de las diferencias en más ([RIE 52.5]); y las tablas completas de cerveza ([RIE 61.1],
  [RIE 61.2]), vino ([RIE 67.1]), productos intermedios ([RIE 72.A] y la ponderación de
  [RIE 72.B]), alcohol y bebidas derivadas ([RIE 90.1]) con la tabla de usuarios de alcohol exento
  ([RIE 90.2]), hidrocarburos ([RIE 116.2], con las cuatro agrupaciones de epígrafes y los
  porcentajes térmicos de [RIE 116.3]), coeficientes reglamentarios de conversión ([RIE 116.4] a
  [RIE 116.6]) y corrección por gasolinas recuperadas ([RIE 116.7]), y labores del tabaco
  ([RIE 127]).

* **Circulación intracomunitaria en régimen suspensivo** (EMCS y documento administrativo
  electrónico): los supuestos en que el documento es exigible y sus excepciones ([RIE 22.1] a
  [RIE 22.3]); el borrador presentado con una antelación no superior a siete días ([RIE 29.A.1.1.º],
  [RIE 29.B.1.a]); la asignación del código administrativo de referencia ([RIE 29.A.1.2.º]) y su
  carácter insubsanable ([RIE 28.2]); la notificación de recepción en cinco días hábiles
  ([RIE 31.A.1.a], [RIE 31.B.1.a]); la devolución del ejemplar en cinco días y el aviso de falta de
  recepción en un mes ([RIE 29.B.2.c]); la autorización de recepción de seis meses prorrogable tres
  ([RIE 31.A.6.d], [RIE 33 bis.d]) y la ejecución de la garantía al vencer; la presunción de
  irregularidad en el ámbito interno a los cuatro meses y la prueba dentro de los tres años
  ([RIE 17.3] a [RIE 17.5]); y los ciento veinte días de almacenamiento para la exportación con su
  comunicación en quince días ([RIE 14.3]).

* **Plazos de liquidación**: el periodo mensual y el plazo de veinte días naturales de hidrocarburos,
  labores del tabaco y líquidos para cigarrillos electrónicos ([RIE 44.3.a]); la autoliquidación por
  cada periodo de cada tipo y la obligación de declarar incluso a cero ([RIE 44.1]); la declaración
  por establecimiento con operaciones de cada mes o trimestre ([RIE 44.5]); el periodo trimestral del
  carbón ([RIE 140.3]); y el de la electricidad, trimestral salvo que el periodo del IVA sea mensual
  por volumen de operaciones ([RIE 147.3]).

* **Devoluciones**: la cuota que se devuelve, igual a la soportada y, si no es determinable, al tipo
  vigente tres meses antes ([RIE 6.1], [RIE 6.2]); la liquidación provisional que se convierte en
  definitiva a los cuatro años ([RIE 6.3]); el plazo de resolución de seis meses con su silencio
  ([RIE 6.7]) y los tres plazos del reenvío a fábrica ([RIE 6.8]); la agrupación mensual de las
  exportaciones en los siete primeros días del mes siguiente ([RIE 7.1]) y la exclusión de las
  cuotas ya devueltas ([RIE 7.2]); la solicitud trimestral de los envíos garantizados en los veinte
  primeros días ([RIE 9.5]) y la conservación de documentos durante cuatro años ([RIE 9.7]); el
  gasóleo bonificado: quién puede recibirlo, la acreditación del consumidor final, la tarjeta a
  nombre del solicitante para la devolución del gasóleo agrícola ([RIE 106.3.c]), el asiento en
  veinticuatro horas y la conservación durante cuatro años ([RIE 106.3.d]), con los importes de la
  devolución que fija la Ley ([LIE 52 bis.6], [LIE 52 ter]); y la relación trimestral de las
  entidades emisoras de tarjetas-gasóleo bonificado hasta el día 20 del mes siguiente
  ([RIE 107.2], [RIE 107.3]).

El módulo formaliza el Reglamento, no la Ley 38/1992: los conceptos y los tipos que ésta fija se
reciben importando `LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales` (la devolución del
gasóleo de uso profesional y del agrícola) o como parámetros.

Simplificaciones:
* Los porcentajes se llevan en partes por cien mil (100 % = 100000) y los importes en céntimos, con
  truncamiento al céntimo inferior (`aplicarPorcentaje`). El Reglamento baja hasta el 0,035 por 100
  del [RIE 116.2.p], que no cabe en puntos básicos.
  Caso: 1.000.000 de euros al 0,035 por 100 son 350 euros; en puntos básicos habría que redondear el
  tipo a 0 o a 1 y daría 0 o 1.000 euros.
  Fuente: RIE arts. 116.2.p y 43.2.b, y LIE art. 50.1 (BOE-A-1995-18266, BOE-A-1992-28741).
* Las bases de las garantías son importes de cuotas ya calculados: el modelo no reproduce el cálculo
  de la media anual de salidas ni el tipo de cada epígrafe, que son datos del establecimiento y de
  la Ley.
  Caso: un depósito fiscal de hidrocarburos con 500.000 euros de cuotas anuales entra en el modelo
  como base de 500.000 euros, no como 12.500 toneladas por el tipo del epígrafe 1.5.
  Fuente: RIE arts. 43.2.a y 43.3.a, que definen la base como «el importe de las cuotas que
  resultarían de aplicar el tipo impositivo vigente».
* Los plazos en días hábiles usan el `Calendario` del núcleo, que recibe como parámetro qué días lo
  son; los plazos en meses se cuentan con `Calendario.masMeses` y los de años con el parámetro
  `DiasPorAnio`.
  Caso: la notificación de recepción del [RIE 31.A.1.a] presentada el sexto día hábil es tardía; con
  un calendario que sólo excluya los domingos, ese mismo día natural puede ser el quinto hábil.
  Fuente: RIE arts. 31.A.1.a y 31.B.1.a («cinco días hábiles») y CE art. 90.1 para el cómputo de
  fecha a fecha (Núcleo/Calendario).
* Las tablas de pérdidas se modelan como funciones de un tipo inductivo por impuesto, con `none`
  cuando el texto no fija porcentaje para ese proceso en ese régimen.
  Caso: en una fábrica de cerveza de 8.000 hectólitros el proceso conjunto del [RIE 61.2.c] no tiene
  porcentaje —la tabla reducida sólo alcanza a las fábricas de hasta 5.000 hectólitros— y el modelo
  devuelve `none` en lugar de un 12 por 100 que el texto no da para ese supuesto.
  Fuente: RIE arts. 61.1 y 61.2 (BOE-A-1995-18266).
* Los días de cada trimestre y de cada año son parámetros (`diasDelTrimestre`, `DiasPorAnio`): el
  Reglamento habla de trimestres naturales y de años sin fijar su duración en días.
  Caso: el porcentaje de pérdidas proporcional del [RIE 15.4] aplicado a 45 días de un trimestre de
  90 da la mitad del porcentaje; con un trimestre de 92 días da un 48,9 por 100.
  Fuente: RIE art. 15.4, que remite a «los días del trimestre transcurridos».

Interpretaciones: las cuatro bifurcaciones que el texto no resuelve están en `Criterios`, cada una
con su caso y su fuente.

Laguna: el art. 44.3, en la redacción de la disposición final 5.5 de la Ley 7/2024, sólo fija el
periodo de liquidación de los impuestos sobre hidrocarburos, labores del tabaco y líquidos para
cigarrillos electrónicos (letra a); los impuestos sobre el alcohol y las bebidas alcohólicas, la
cerveza, el vino y los productos intermedios ya no tienen periodo asignado, aunque el art. 44.5
sigue hablando de «cada mes o trimestre natural, según el caso» y el art. 60.1 de un libro resumen
«de periodicidad mensual o trimestral, según el período de liquidación aplicable al sujeto pasivo».
El modelo devuelve `none` para esos cuatro impuestos y no inventa el periodo.
Fuente: RIE arts. 44.3, 44.5 y 60.1, y Ley 7/2024, disposición final 5.5 (BOE-A-2024-26694).

Fricción: la tabla de garantías de los fabricantes da el 2,5 por 100 a la porción de bioetanol y
biometanol ([RIE 43.2.b.8.º]) y la de los depósitos fiscales no la recoge ([RIE 43.3.b.8.º]), de modo
que el mismo producto tiene garantía distinta según el establecimiento que lo expide; el modelo
respeta la diferencia en lugar de igualarla.
Fuente: RIE arts. 43.2.b.8.º y 43.3.b.8.º (BOE-A-1995-18266).

No formalizado:
- [RIE 2] [RIE 3] [RIE 4] [RIE 5] no formalizados: devengo en autoconsumos, perfeccionamiento fiscal y
  exenciones en avituallamientos y relaciones internacionales; su comprobación depende de requisitos
  documentales y de la legislación aduanera, sin umbral ni cuantía propia. Del [RIE 1] se citan las
  definiciones que se usan ([RIE 1.4] documento administrativo electrónico, [RIE 1.12] pérdidas).
- [RIE 8] [RIE 10] no formalizados: devoluciones por introducción en fábrica o depósito fiscal, en
  envíos garantizados y en ventas a distancia; su importe es el de las cuotas soportadas ([RIE 6.1],
  que sí se formaliza) y el resto son requisitos de documento, anotación y plazo de las solicitudes
  que no cambian la cuantía.
- [RIE 11] [RIE 12] [RIE 13] [RIE 13 bis] no formalizados: autorización de depósitos fiscales,
  depósitos de recepción, almacenes fiscales y reexpedidores; sus volúmenes mínimos trimestrales
  ([RIE 11.2.a]) son requisitos de una autorización discrecional y no alteran ni la garantía ni la
  liquidación.
- [RIE 18] [RIE 20] [RIE 21] [RIE 23] a [RIE 27] [RIE 30] [RIE 32] [RIE 32 bis] [RIE 33] a
  [RIE 33 septies] [RIE 34] a [RIE 39] no formalizados: repercusión, competencia y clases de
  documentos, marcas fiscales, ventas en ruta, circulación por carretera, ferrocarril, mar y aire,
  reintroducción y justificación de la circulación; son reglas de documentación y de procedimiento
  sin umbral ni cuantía. Los procedimientos de emergencia por indisponibilidad del EMCS de los arts.
  30, 30 bis y 32 bis están además derogados.
- [RIE 40] [RIE 41] [RIE 42] [RIE 46] [RIE 47] [RIE 48] [RIE 49] [RIE 50] no formalizados:
  inscripción registral, código de actividad, cambio de titular, control de locales, inspección,
  intervención y contabilidad reglamentaria; fijan obligaciones formales sin magnitud comprobable.
- [RIE 44 bis] no formalizado salvo el plazo de seis meses de la devolución ([RIE 44 bis.4.b]): el
  resto regula la autoliquidación rectificativa y remite a los arts. 120 y 122 de la Ley General
  Tributaria.
- [RIE 53] a [RIE 60] [RIE 62] a [RIE 66] [RIE 68] a [RIE 71] [RIE 73] a [RIE 89] [RIE 91] a
  [RIE 105] [RIE 108] a [RIE 115] [RIE 117] a [RIE 126] [RIE 128] a [RIE 139] [RIE 141] a
  [RIE 146] [RIE 147 bis] no formalizados: exenciones por destino, regímenes de destilación
  artesanal, requisitos de envases, declaraciones de trabajo, contabilidad, autorizaciones de uso y
  de devolución de los hidrocarburos, prohibiciones de uso y sanciones especiales; acreditan extremos
  fácticos o remiten a la Ley y a la orden ministerial de modelos, sin porcentaje ni plazo que el
  Reglamento cuantifique. De los arts. 140 y 147 sí se formaliza el periodo de liquidación
  ([RIE 140.3], [RIE 147.3]).
- [RIE 135] a [RIE 137] [RIE 138] [RIE 139] [RIE 141] [RIE 141 bis] [RIE 142] a [RIE 146] no
  formalizados: reconocimiento previo de los supuestos de no sujeción y de exención del Impuesto sobre
  Determinados Medios de Transporte, inscripción registral y procedimientos de las exenciones y de la
  reducción de la base del carbón y de la electricidad; son trámites documentales sin magnitud
  comprobable propia.
- Disposición adicional primera y disposiciones transitorias primera a quinta no formalizadas: fijan
  referencias de órganos y plazos de inscripción transitorios ya agotados.
-/

namespace LeyEspanola.ImpuestosEspeciales.Reglamento

open LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 43.2.b.1.º y 43.3.b.1.º: tras fijar el 2,5 por 100 del alcohol y el 1,5 por 100 de la
  porción de alcohol desnaturalizado, el texto dice «El importe de esta garantía no podrá ser
  superior a 20.000.000 euros». `true` = el tope se aplica a la suma de las dos porciones (adoptada:
  el tope va referido a «esta garantía», que es la del alcohol en conjunto); `false` = el tope se
  aplica sólo a la porción del 2,5 por 100 y la del 1,5 por 100 queda fuera.
  Caso: base de 2.000.000.000 de euros con la mitad de las salidas desnaturalizadas; con `true` la
  garantía es de 20.000.000 de euros y con `false` de 35.000.000 de euros.
  Fuente: RIE art. 43.2.b.1.º, párrafos primero y segundo (BOE-A-1995-18266). -/
  topeDeVeinteMillonesCubreLasDosPorcionesDeAlcohol : Bool := true
  /-- Art. 90.1.b: «En la rectificación y destilación de alcohol: El 3 por 100 y el 1,5 por 100,
  respectivamente... Cuando se trate de la destilación de orujos en aparatos de baja presión, este
  porcentaje se elevará al 5 por 100». `true` = el 5 por 100 sustituye sólo al 1,5 por 100 de la
  destilación (adoptada: «este porcentaje» es el último citado); `false` = sustituye a los dos.
  Caso: 1.000 litros de alcohol puro destilados de orujos en aparatos de baja presión y rectificados
  en la misma fábrica; con `true` se admiten 50 litros en la destilación y 30 en la rectificación, y
  con `false` 50 en cada uno.
  Fuente: RIE art. 90.1.b (BOE-A-1995-18266). -/
  elCincoPorCientoDeOrujosSustituyeSoloAlDeDestilacion : Bool := true
  /-- Art. 1.12, último inciso, y art. 72.B: el porcentaje de un proceso integral es «la suma
  ponderada de los porcentajes reglamentarios» de los procesos simples, y el de los productos
  intermedios del art. 32 de la Ley se obtiene ponderando los del vino y el alcohol. `true` = la
  media ponderada se trunca al entero inferior (adoptada, como el resto de porcentajes del modelo);
  `false` = se redondea al entero más próximo.
  Caso: 1 litro de alcohol al 1,6 por 100 y 2 litros de vino al 0,5 por 100 dan 2.600/3 = 866,67
  partes por cien mil; con `true` se aplican 866 y con `false` 867.
  Fuente: RIE arts. 1.12 y 72.B (BOE-A-1995-18266). -/
  laSumaPonderadaSeTruncaAlEnteroInferior : Bool := true
  /-- Art. 43.9.b y 43.10: el apartado 9 exime de garantía a los expedidores registrados «que lo sean
  solo de vino y bebidas fermentadas», y el apartado 10 exige 3.000 euros a los que lo sean «solo de
  vino y bebidas fermentadas y de los productos de la tarifa 2.ª» cuando el destino es el ámbito
  comunitario no interno. `true` = el apartado 10 prevalece y el expedidor sólo de vino con destino
  intracomunitario presta 3.000 euros (adoptada: es la regla específica del supuesto); `false` = la
  exención del apartado 9 prevalece y sólo la tarifa 2.ª presta los 3.000 euros.
  Caso: expedidor registrado sólo de vino que importa en régimen suspensivo con destino a otro Estado
  miembro; con `true` presta 3.000 euros y con `false` ninguna garantía.
  Fuente: RIE arts. 43.9.b, párrafo cuarto, y 43.10, párrafo primero (BOE-A-1995-18266). -/
  losExpedidoresDeVinoConDestinoIntracomunitarioPrestanTresMil : Bool := true

/-! ## Unidades: porcentajes sobre céntimos -/

/-- Porcentaje en partes por cien mil (100 % = 100000): 2,5 % = 2500, 1 por 1.000 = 100 y 0,035 % =
35. Es la unidad que necesita el Reglamento, que baja hasta la milésima de punto porcentual
([RIE 116.2.p]). -/
abbrev PartesPorCienMil := Nat

/-- [RIE 43.2.b] [RIE 116.2] Importe que resulta de aplicar un porcentaje, truncando al céntimo
inferior. -/
def aplicarPorcentaje (importe : Centimos) (p : PartesPorCienMil) : Centimos :=
  importe * p / 100000

/-- Paso de puntos básicos (100 % = 10000) del módulo de tipos a partes por cien mil, que es la unidad
del Reglamento ([RIE 116.2.p]). -/
def dePuntosBasicos (pb : PuntosBasicos) : PartesPorCienMil := pb * 10

/-- [RIE 43.2.b] Aplicar un porcentaje en partes por cien mil y en puntos básicos da lo mismo: las dos
unidades son la misma escala. -/
theorem aplicarPorcentaje_de_puntos_basicos (importe : Centimos) (pb : PuntosBasicos) :
    aplicarPorcentaje importe (dePuntosBasicos pb) = aplicarPuntosBasicos importe pb := by
  have h : importe * (pb * 10) = 10 * (importe * pb) := by ac_rfl
  unfold aplicarPorcentaje dePuntosBasicos aplicarPuntosBasicos
  rw [h]
  have h2 : 10 * (importe * pb) / (10 * 10000) = importe * pb / 10000 :=
    Nat.mul_div_mul_left (importe * pb) 10000 (by decide)
  simpa using h2

/-- [RIE 43.2.b] Un tipo mayor nunca da un importe menor. -/
theorem porcentaje_mayor_da_importe_mayor (importe : Centimos) {p q : PartesPorCienMil} (h : p ≤ q) :
    aplicarPorcentaje importe p ≤ aplicarPorcentaje importe q := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

-- 1.000 euros al 6 por 100 son 60 euros.
example : aplicarPorcentaje (euros 1000) 6000 = euros 60 := by decide
-- 1.000 euros al 1 por 1.000 son 1 euro.
example : aplicarPorcentaje (euros 1000) 100 = euros 1 := by decide
-- 1.000.000 de euros al 0,035 por 100 son 350 euros.
example : aplicarPorcentaje (euros 1000000) 35 = euros 350 := by decide
-- El 2,5 % en puntos básicos coincide con el 2,5 % en partes por cien mil.
example : dePuntosBasicos 250 = 2500 := by decide

/-! ## Garantías de fábricas, depósitos y almacenes (art. 43) -/

/-- [RIE 43.1] Clases de obligado a prestar garantía antes de la inscripción en el registro
territorial, por cada establecimiento. -/
inductive ClaseEstablecimiento where
  /-- [RIE 43.2] Fabricante. -/
  | fabricante
  /-- [RIE 43.3] Titular de un depósito fiscal. -/
  | depositoFiscal
  /-- [RIE 43.4] Titular de un almacén fiscal. -/
  | almacenFiscal
  /-- [RIE 43.7] Destinatario registrado o certificado. -/
  | destinatarioRegistrado
  /-- [RIE 43.8] Representante fiscal. -/
  | representanteFiscal
  deriving Repr, DecidableEq

/-- [RIE 43.2.b] Categorías de producto de las tablas de garantías del art. 43. Las filas que el
texto distingue («alcohol» y su porción desnaturalizada, «cerveza, vino y bebidas fermentadas» y
«cerveza conjuntamente con vino») son categorías distintas porque llevan porcentaje o mínimo
distinto. -/
inductive Categoria where
  /-- Alcohol sin desnaturalizar y porción no desnaturalizada de las salidas de alcohol. -/
  | alcohol
  /-- Porción de alcohol total o parcialmente desnaturalizado ([RIE 43.2.b.1.º]). -/
  | alcoholDesnaturalizado
  /-- Bebidas derivadas. -/
  | bebidasDerivadas
  /-- Bebidas derivadas conjuntamente con otras bebidas alcohólicas ([RIE 43.2.b.5.º]). -/
  | bebidasDerivadasConOtras
  /-- Productos intermedios. -/
  | productosIntermedios
  /-- Productos intermedios con otras bebidas alcohólicas excepto derivadas ([RIE 43.2.b.6.º]). -/
  | productosIntermediosConOtras
  /-- Cerveza, vino y bebidas fermentadas. -/
  | cervezaVinoFermentadas
  /-- Cerveza sola, a efectos de los mínimos de depósitos y almacenes. -/
  | cerveza
  /-- Cerveza conjuntamente con vino y otras bebidas fermentadas ([RIE 43.3.c.5.º]). -/
  | cervezaConVino
  /-- Vino y bebidas fermentadas exclusivamente. -/
  | vinoYFermentadas
  /-- Extractos y concentrados alcohólicos exclusivamente. -/
  | extractos
  /-- Hidrocarburos y labores del tabaco. -/
  | hidrocarburos
  /-- Depósitos fiscales de hidrocarburos excepto los de GLP, gas natural, biocarburantes y tarifa
  2.ª ([RIE 43.3.c.1.º]). -/
  | hidrocarburosExceptoGLP
  /-- Gas licuado de petróleo. -/
  | glp
  /-- Gas natural. -/
  | gasNatural
  /-- Productos de la tarifa 2.ª del Impuesto sobre Hidrocarburos. -/
  | tarifa2
  /-- Tarifa 2.ª acondicionada para su venta al por menor en envases de hasta 25 litros
  ([RIE 43.3.c.2.º]). -/
  | tarifa2Menudeo
  /-- Porción de bioetanol o biometanol de las salidas ([RIE 43.2.b.8.º]). -/
  | bioetanolBiometanol
  /-- Productos del Impuesto sobre los Líquidos para Cigarrillos Electrónicos ([RIE 43.16]). -/
  | liquidos
  deriving Repr, DecidableEq

/-- [RIE 43.2.b] Tabla de porcentajes de los fabricantes. -/
def porcentajeFabricante : Categoria → Option PartesPorCienMil
  | .alcohol => some 2500
  | .alcoholDesnaturalizado => some 1500
  | .bebidasDerivadas => some 6000
  | .bebidasDerivadasConOtras => some 6000
  | .productosIntermedios => some 2000
  | .productosIntermediosConOtras => some 2000
  | .cervezaVinoFermentadas => some 1000
  | .cerveza => some 1000
  | .vinoYFermentadas => some 1000
  | .cervezaConVino => some 1000
  | .extractos => some 5000
  | .hidrocarburos => some 100
  | .hidrocarburosExceptoGLP => some 100
  | .glp => some 100
  | .gasNatural => some 100
  | .tarifa2 => some 100
  | .tarifa2Menudeo => some 100
  | .bioetanolBiometanol => some 2500
  | .liquidos => none

/-- [RIE 43.3.b] Tabla de porcentajes de los depósitos fiscales. El [RIE 43.3.b.8.º] no recoge la
excepción del bioetanol, a diferencia del [RIE 43.2.b.8.º]. -/
def porcentajeDepositoFiscal : Categoria → Option PartesPorCienMil
  | .alcohol => some 2500
  | .alcoholDesnaturalizado => some 1500
  | .bebidasDerivadas => some 6000
  | .bebidasDerivadasConOtras => some 6000
  | .productosIntermedios => some 2000
  | .productosIntermediosConOtras => some 2000
  | .cervezaVinoFermentadas => some 1000
  | .cerveza => some 1000
  | .cervezaConVino => some 1000
  | .vinoYFermentadas => some 1000
  | .extractos => some 5000
  | .hidrocarburos => some 100
  | .hidrocarburosExceptoGLP => some 100
  | .glp => some 100
  | .gasNatural => some 100
  | .tarifa2 => some 100
  | .tarifa2Menudeo => some 100
  | .bioetanolBiometanol => some 100
  | .liquidos => none

/-- [RIE 43.4.b] Tabla de porcentajes de los almacenes fiscales. -/
def porcentajeAlmacenFiscal : Categoria → Option PartesPorCienMil
  | .alcohol => some 2500
  | .alcoholDesnaturalizado => some 1500
  | .bebidasDerivadas => some 6000
  | .productosIntermedios => some 2000
  | .cervezaVinoFermentadas => some 1000
  | .cerveza => some 1000
  | .vinoYFermentadas => some 1000
  | .hidrocarburos => some 100
  | .hidrocarburosExceptoGLP => some 100
  | .glp => some 100
  | .gasNatural => some 100
  | .tarifa2 => some 100
  | .bioetanolBiometanol => some 100
  | _ => none

/-- [RIE 43.7.b] Tabla de porcentajes de los destinatarios registrados y certificados: el 2 por 100 de
alcohol y bebidas alcohólicas, extractos incluidos, y el 0,5 por 1.000 de hidrocarburos o labores del
tabaco. -/
def porcentajeDestinatarioRegistrado : Categoria → Option PartesPorCienMil
  | .alcohol => some 2000
  | .alcoholDesnaturalizado => some 2000
  | .bebidasDerivadas => some 2000
  | .bebidasDerivadasConOtras => some 2000
  | .productosIntermedios => some 2000
  | .productosIntermediosConOtras => some 2000
  | .cervezaVinoFermentadas => some 2000
  | .cerveza => some 2000
  | .vinoYFermentadas => some 2000
  | .extractos => some 2000
  | .hidrocarburos => some 50
  | .hidrocarburosExceptoGLP => some 50
  | .glp => some 50
  | .gasNatural => some 50
  | .tarifa2 => some 50
  | .tarifa2Menudeo => some 50
  | .bioetanolBiometanol => some 50
  | _ => none

/-- [RIE 43.2.b] [RIE 43.3.b] [RIE 43.4.b] [RIE 43.7.b] [RIE 43.8.b] Porcentaje de la base que se
exige como garantía, por clase de establecimiento y categoría. `none` = la categoría no figura en la
tabla de esa clase de establecimiento, o el apartado 1 a 11 no se le aplica ([RIE 43.16]). -/
def porcentajeGarantia : ClaseEstablecimiento → Categoria → Option PartesPorCienMil
  | .fabricante => porcentajeFabricante
  | .depositoFiscal => porcentajeDepositoFiscal
  | .almacenFiscal => porcentajeAlmacenFiscal
  | .destinatarioRegistrado => porcentajeDestinatarioRegistrado
  | .representanteFiscal => fun c => if c = .liquidos then none else some 2500

/-- [RIE 43.3.c] [RIE 43.4.c] [RIE 43.7.c] Importe mínimo de la garantía por establecimiento y
categoría. `none` = el texto no exige mínimo, incluidos los depósitos y almacenes que se dedican al
almacenamiento exclusivo de vino y bebidas fermentadas ([RIE 43.3.c.9.º], [RIE 43.4.c.2.º]) y los
destinatarios registrados que sólo reciben vino ([RIE 43.7.c]). -/
def minimoGarantia : ClaseEstablecimiento → Categoria → Option Centimos
  | .depositoFiscal, .hidrocarburosExceptoGLP => some 45000000
  | .depositoFiscal, .extractos => some 600000
  | .depositoFiscal, .tarifa2Menudeo => some 600000
  | .depositoFiscal, .cerveza => some 1000000
  | .depositoFiscal, .cervezaConVino => some 1000000
  | .depositoFiscal, .productosIntermedios => some 1500000
  | .depositoFiscal, .productosIntermediosConOtras => some 1500000
  | .depositoFiscal, .glp => some 1500000
  | .depositoFiscal, .vinoYFermentadas => none
  | .depositoFiscal, .liquidos => none
  | .depositoFiscal, _ => some 6000000
  | .almacenFiscal, .glp => some 1000000
  | .almacenFiscal, .vinoYFermentadas => none
  | .almacenFiscal, .liquidos => none
  | .almacenFiscal, _ => some 3000000
  | .destinatarioRegistrado, .vinoYFermentadas => none
  | .destinatarioRegistrado, .cerveza => some 300000
  | .destinatarioRegistrado, .productosIntermedios => some 300000
  | .destinatarioRegistrado, .extractos => some 300000
  | .destinatarioRegistrado, .liquidos => none
  | .destinatarioRegistrado, _ => some 3000000
  | _, _ => none

/-- [RIE 43.2.b.1.º] [RIE 43.3.b.1.º] [RIE 43.7.b.1.º] Tope de veinte millones de euros: el del
alcohol en fábricas y depósitos y el de los destinatarios registrados de alcohol y bebidas
alcohólicas. -/
def topeGarantia : ClaseEstablecimiento → Categoria → Option Centimos
  | .fabricante, .alcohol => some 2000000000
  | .fabricante, .alcoholDesnaturalizado => some 2000000000
  | .depositoFiscal, .alcohol => some 2000000000
  | .depositoFiscal, .alcoholDesnaturalizado => some 2000000000
  | .destinatarioRegistrado, .alcohol => some 2000000000
  | .destinatarioRegistrado, .alcoholDesnaturalizado => some 2000000000
  | .destinatarioRegistrado, .bebidasDerivadas => some 2000000000
  | .destinatarioRegistrado, .bebidasDerivadasConOtras => some 2000000000
  | .destinatarioRegistrado, .productosIntermedios => some 2000000000
  | .destinatarioRegistrado, .productosIntermediosConOtras => some 2000000000
  | .destinatarioRegistrado, .cervezaVinoFermentadas => some 2000000000
  | .destinatarioRegistrado, .cerveza => some 2000000000
  | .destinatarioRegistrado, .vinoYFermentadas => some 2000000000
  | .destinatarioRegistrado, .extractos => some 2000000000
  | _, _ => none

/-- [RIE 43.2.b] Garantía que resulta de aplicar el porcentaje a la base; 0 si la tabla no fija
porcentaje para esa categoría. -/
def garantiaPorcentual (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos) : Centimos :=
  match porcentajeGarantia e c with
  | none => 0
  | some p => aplicarPorcentaje base p

/-- [RIE 43.2.b] [RIE 43.3.c] Garantía del establecimiento: el porcentaje sobre la base, sin bajar
del importe mínimo cuando la tabla lo fija. -/
def importeGarantia (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos) : Centimos :=
  match minimoGarantia e c with
  | none => garantiaPorcentual e c base
  | some m => max m (garantiaPorcentual e c base)

/-- [RIE 43.2.b.1.º] Garantía exigible: el importe del porcentaje o del mínimo, sin pasar del tope
cuando la tabla lo fija. -/
def garantiaExigible (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos) : Centimos :=
  match topeGarantia e c with
  | none => importeGarantia e c base
  | some t => min (importeGarantia e c base) t

/-- [RIE 43.3.c] La garantía nunca queda por debajo del mínimo que fija la tabla. -/
theorem garantia_respeta_el_minimo (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos)
    (m : Centimos) (h : minimoGarantia e c = some m) : m ≤ importeGarantia e c base := by
  unfold importeGarantia
  rw [h]
  exact Nat.le_max_left m _

/-- [RIE 43.2.b.1.º] La garantía nunca supera el tope que fija la tabla. -/
theorem garantia_no_supera_el_tope (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos)
    (t : Centimos) (h : topeGarantia e c = some t) : garantiaExigible e c base ≤ t := by
  unfold garantiaExigible
  rw [h]
  exact Nat.min_le_right _ _

-- Un depósito fiscal de hidrocarburos con 500.000 euros de base paga el mínimo de 450.000 euros.
example : importeGarantia .depositoFiscal .hidrocarburosExceptoGLP (euros 500000) = euros 450000 :=
  by decide
-- El mismo depósito con 1.000.000.000 de euros de base paga el 1 por 1.000 y supera el mínimo.
example :
    importeGarantia .depositoFiscal .hidrocarburosExceptoGLP (euros 1000000000) = euros 1000000 :=
  by decide
-- Un almacén fiscal de cerveza y vino tiene el mínimo general de 30.000 euros.
example : importeGarantia .almacenFiscal .cervezaVinoFermentadas (euros 100000) = euros 30000 :=
  by decide
example : importeGarantia .almacenFiscal .hidrocarburos (euros 10000) = euros 30000 := by decide
-- Un destinatario registrado de cerveza tiene el mínimo reducido de 3.000 euros.
example : importeGarantia .destinatarioRegistrado .cerveza (euros 10000) = euros 3000 := by decide
-- Un destinatario registrado de hidrocarburos paga 0,5 por 1.000 con el mínimo de 30.000 euros.
example : importeGarantia .destinatarioRegistrado .hidrocarburos (euros 1000000) = euros 30000 :=
  by decide
example : importeGarantia .destinatarioRegistrado .hidrocarburos (euros 100000000) = euros 50000 :=
  by decide
-- La garantía de un depósito fiscal sólo de vino no tiene mínimo: paga el 1 por 1.000 de la base.
example :
    garantiaExigible .depositoFiscal .vinoYFermentadas (euros 100000) = euros 1000 := by decide
-- El alcohol de un fabricante no pasa de veinte millones de euros.
example : garantiaExigible .fabricante .alcohol (euros 1000000000) = euros 20000000 := by decide
example : garantiaExigible .fabricante .alcohol (euros 2000000000) = euros 20000000 := by decide
-- Los líquidos para cigarrillos electrónicos no entran en esta tabla: tienen garantía fija.
example : porcentajeGarantia .fabricante .liquidos = none := by decide

/-- [RIE 43.2.b.1.º] [RIE 43.3.b.1.º] Garantía del alcohol cuando hay salidas desnaturalizadas: el
2,5 por 100 sobre la base no desnaturalizada y el 1,5 por 100 sobre la desnaturalizada, con el tope de
veinte millones sobre la suma (`Criterios.topeDeVeinteMillonesCubreLasDosPorcionesDeAlcohol`). -/
def garantiaDelAlcohol (baseTotal baseDesnaturalizada : Centimos) (c : Criterios := {}) : Centimos :=
  let sinDesnaturalizar := baseTotal - baseDesnaturalizada
  let porcionSin := aplicarPorcentaje sinDesnaturalizar 2500
  let porcionDes := aplicarPorcentaje baseDesnaturalizada 1500
  if c.topeDeVeinteMillonesCubreLasDosPorcionesDeAlcohol then
    min (porcionSin + porcionDes) 2000000000
  else
    min porcionSin 2000000000 + porcionDes

-- 1.000.000 de euros al 2,5 por 100 son 25.000 euros.
example : garantiaDelAlcohol (euros 1000000) 0 = euros 25000 := by decide
-- 1.000.000 de euros con la mitad desnaturalizada: 12.500 + 7.500 = 20.000 euros.
example : garantiaDelAlcohol (euros 1000000) (euros 500000) = euros 20000 := by decide
-- Con el tope en la suma, 2.000 millones de base y la mitad desnaturalizada dan 20.000.000 euros.
example : garantiaDelAlcohol (euros 2000000000) (euros 1000000000) = euros 20000000 := by decide
-- Con el tope sólo en la porción del 2,5 por 100, los mismos datos dan 35.000.000 euros.
example :
    garantiaDelAlcohol (euros 2000000000) (euros 1000000000)
      { topeDeVeinteMillonesCubreLasDosPorcionesDeAlcohol := false } = euros 35000000 := by decide

/-- [RIE 43.2.b.1.º] El alcohol desnaturalizado paga el 1,5 por 100 y el no desnaturalizado el 2,5 por
100. -/
theorem el_alcohol_desnaturalizado_tiene_menos_porcentaje :
    porcentajeGarantia .fabricante .alcoholDesnaturalizado = some 1500 ∧
      porcentajeGarantia .fabricante .alcohol = some 2500 := by decide

/-- [RIE 43.6] Deducción máxima cuando los productos los ha fabricado o almacenado un depositario
autorizado que no es titular del depósito o almacén: hasta el 80 por 100 de las cuotas. -/
def deduccionPorDepositarioNoTitular (cuotas : Centimos) : Centimos :=
  aplicarPorcentaje cuotas 80000

/-- [RIE 43.6] Garantía del titular con la deducción aplicada, sin bajar de cero ni superar la
garantía. -/
def garantiaConDeduccion (garantia cuotas : Centimos) (autorizada : Bool) : Centimos :=
  if autorizada then garantia - minCentimos (deduccionPorDepositarioNoTitular cuotas) garantia
  else garantia

-- 100.000 euros de cuotas permiten deducir 80.000 euros.
example : deduccionPorDepositarioNoTitular (euros 100000) = euros 80000 := by decide
-- Con la autorización, la garantía de 100.000 euros baja a 20.000.
example : garantiaConDeduccion (euros 100000) (euros 100000) true = euros 20000 := by decide
-- Sin ella se mantiene.
example : garantiaConDeduccion (euros 100000) (euros 100000) false = euros 100000 := by decide
-- Si la deducción supera la garantía, no se resta más de lo que hay.
example : garantiaConDeduccion (euros 10000) (euros 100000) true = 0 := by decide

/-- [RIE 43.6] La deducción nunca aumenta la garantía del titular. -/
theorem la_deduccion_nunca_aumenta_la_garantia (garantia cuotas : Centimos) :
    garantiaConDeduccion garantia cuotas true ≤ garantia := by
  have h : garantiaConDeduccion garantia cuotas true =
      garantia - minCentimos (deduccionPorDepositarioNoTitular cuotas) garantia := rfl
  rw [h]
  exact Nat.sub_le _ _

/-- [RIE 43.9.b] Mínimo de la garantía global del expedidor registrado, con las tres excepciones del
apartado: gas natural y GLP a 30.000 euros, extractos a 6.000 y productos intermedios y cerveza a
6.000 o 1.500 según los litros anuales. -/
def minimoGarantiaGlobalDelExpedidor : Categoria → Nat → Option Centimos
  | .gasNatural, _ => some 3000000
  | .glp, _ => some 3000000
  | .extractos, _ => some 600000
  | .productosIntermedios, litros => some (if litros ≤ 100000 then 150000 else 600000)
  | .cerveza, litros => some (if litros ≤ 200000 then 150000 else 600000)
  | .vinoYFermentadas, _ => none
  | _, _ => some 6000000

/-- [RIE 43.9.b] Garantía global del expedidor registrado: el 2,5 por 100 de las cuotas del año
anterior, con el mínimo que corresponda; no se exige ninguna si sólo expide vino y bebidas
fermentadas. -/
def garantiaGlobalDelExpedidorRegistrado (c : Categoria) (cuotasDelAnioAnterior : Centimos)
    (litrosAnuales : Nat) : Centimos :=
  match minimoGarantiaGlobalDelExpedidor c litrosAnuales with
  | none => 0
  | some m => max m (aplicarPorcentaje cuotasDelAnioAnterior 2500)

-- 4.000.000 de euros de cuotas al 2,5 por 100 son 100.000 euros, por encima del mínimo.
example :
    garantiaGlobalDelExpedidorRegistrado .bebidasDerivadas (euros 4000000) 0 = euros 100000 :=
  by decide
-- Con 100.000 euros de cuotas, el 2,5 por 100 son 2.500 y manda el mínimo de 60.000.
example :
    garantiaGlobalDelExpedidorRegistrado .bebidasDerivadas (euros 100000) 0 = euros 60000 :=
  by decide
-- Un expedidor de cerveza con 200.000 litros anuales tiene el mínimo reducido de 1.500 euros.
example : garantiaGlobalDelExpedidorRegistrado .cerveza (euros 10000) 200000 = euros 1500 := by decide
-- Con 200.001 litros el mínimo vuelve a 6.000 euros.
example : garantiaGlobalDelExpedidorRegistrado .cerveza (euros 10000) 200001 = euros 6000 := by decide
-- Los productos intermedios cambian de mínimo a partir de 100.000 litros.
example :
    garantiaGlobalDelExpedidorRegistrado .productosIntermedios (euros 10000) 100001 = euros 6000 :=
  by decide
-- Un expedidor sólo de vino no presta garantía.
example : garantiaGlobalDelExpedidorRegistrado .vinoYFermentadas (euros 1000000) 0 = 0 := by decide
-- El gas natural y el GLP tienen el mínimo de 30.000 euros.
example : garantiaGlobalDelExpedidorRegistrado .gasNatural (euros 10000) 0 = euros 30000 := by decide

/-- [RIE 43.10] Expedidor registrado con destino al ámbito comunitario no interno: sólo de vino y
bebidas fermentadas y de la tarifa 2.ª, 3.000 euros; en lo demás, las reglas del apartado 9. -/
def garantiaDelExpedidorConDestinoIntracomunitario (c : Categoria) (cuotas : Centimos)
    (litros : Nat) (criterios : Criterios := {}) : Centimos :=
  match c with
  | .vinoYFermentadas =>
      if criterios.losExpedidoresDeVinoConDestinoIntracomunitarioPrestanTresMil then euros 3000
      else 0
  | .tarifa2 => euros 3000
  | _ => garantiaGlobalDelExpedidorRegistrado c cuotas litros

example : garantiaDelExpedidorConDestinoIntracomunitario .tarifa2 (euros 1000) 0 = euros 3000 :=
  by decide
example :
    garantiaDelExpedidorConDestinoIntracomunitario .vinoYFermentadas (euros 1000) 0 = euros 3000 :=
  by decide
example :
    garantiaDelExpedidorConDestinoIntracomunitario .vinoYFermentadas (euros 1000) 0
      { losExpedidoresDeVinoConDestinoIntracomunitarioPrestanTresMil := false } = 0 := by decide

/-- [RIE 43.11.a.1.º] [RIE 43.11.a.2.º] Porcentaje de la garantía global del depositario autorizado
que expide al ámbito comunitario no interno: el 2,5 por 100 de las cuotas, salvo el 1 por 1.000 de los
envíos de hidrocarburos por vía marítima, fluvial o tuberías fijas y de vino y bebidas fermentadas, y
el 1 por 100 del valor del gas natural y de la tarifa 2.ª. -/
def porcentajeGarantiaIntracomunitaria (c : Categoria) (porViaMaritimaOTuberia : Bool) :
    PartesPorCienMil :=
  match c, porViaMaritimaOTuberia with
  | .hidrocarburos, true => 100
  | .hidrocarburosExceptoGLP, true => 100
  | .glp, true => 100
  | .vinoYFermentadas, _ => 100
  | .gasNatural, _ => 1000
  | .tarifa2, _ => 1000
  | _, _ => 2500

/-- [RIE 43.11.a.3.º] Mínimo de la garantía global intracomunitaria; `none` sólo para las bebidas
derivadas de hasta 25.000 litros de alcohol puro, que tienen regla propia en euros por litro. -/
def minimoGarantiaIntracomunitaria : Categoria → Nat → Option Centimos
  | .gasNatural, _ => some 3000000
  | .glp, _ => some 3000000
  | .extractos, _ => some 600000
  | .productosIntermedios, litros => some (if litros ≤ 100000 then 150000 else 600000)
  | .cerveza, litros => some (if litros ≤ 200000 then 150000 else 600000)
  | .vinoYFermentadas, _ => some 100000
  | .tarifa2, _ => some 100000
  | .bebidasDerivadas, litros => if litros ≤ 25000 then none else some 6000000
  | _, _ => some 6000000

/-- [RIE 43.11.a.2.º] [RIE 43.11.a.3.º] Bebidas derivadas con envíos anuales de hasta 25.000 litros de
alcohol puro: sigue siendo exigible el 2,5 por 100 de la base del apartado 2.º, con el mínimo propio
que sustituye al de 60.000 euros, un euro por cada litro de alcohol puro y 3.000 euros. -/
def garantiaDeBebidasDerivadasPequenias (base : Centimos) (litrosDeAlcoholPuro : Nat) : Centimos :=
  max (max (euros 3000) (litrosDeAlcoholPuro * 100)) (aplicarPorcentaje base 2500)

/-- [RIE 43.11.a] Garantía global del depositario autorizado que expide al ámbito comunitario no
interno: base de cuotas (o del valor en el gas natural y la tarifa 2.ª), porcentaje, mínimo y la regla
del euro por litro de las bebidas derivadas pequeñas. -/
def garantiaIntracomunitaria (c : Categoria) (base : Centimos) (litrosDeAlcoholPuro : Nat)
    (porViaMaritimaOTuberia : Bool) : Centimos :=
  match c with
  | .bebidasDerivadas =>
      if litrosDeAlcoholPuro ≤ 25000 then
        garantiaDeBebidasDerivadasPequenias base litrosDeAlcoholPuro
      else max 6000000 (aplicarPorcentaje base 2500)
  | _ =>
      match minimoGarantiaIntracomunitaria c litrosDeAlcoholPuro with
      | none => aplicarPorcentaje base (porcentajeGarantiaIntracomunitaria c porViaMaritimaOTuberia)
      | some m =>
          max m (aplicarPorcentaje base (porcentajeGarantiaIntracomunitaria c porViaMaritimaOTuberia))

-- 10.000.000 de euros de cuotas al 2,5 por 100 son 250.000 euros.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 10000000) 100000 false = euros 250000 :=
  by decide
-- Los hidrocarburos por vía marítima pagan el 1 por 1.000: 100.000 euros, por encima del mínimo.
example : garantiaIntracomunitaria .hidrocarburos (euros 100000000) 0 true = euros 100000 := by decide
-- Por carretera pagan el 2,5 por 100.
example : garantiaIntracomunitaria .hidrocarburos (euros 100000000) 0 false = euros 2500000 :=
  by decide
-- Con 10.000.000 de euros la vía marítima da 10.000 euros y manda el mínimo de 60.000.
example : garantiaIntracomunitaria .hidrocarburos (euros 10000000) 0 true = euros 60000 := by decide
-- El vino paga el 1 por 1.000 con el mínimo de 1.000 euros.
example : garantiaIntracomunitaria .vinoYFermentadas (euros 100000) 0 false = euros 1000 := by decide
-- 20.000 litros: el euro por litro da 20.000 euros y supera el 2,5 por 100 de 400.000.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 400000) 20000 false = euros 20000 :=
  by decide
-- 1.000 litros dan 1.000 euros, pero manda el mínimo de 3.000.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 40000) 1000 false = euros 3000 :=
  by decide
-- La excepción no descarta el 2,5 por 100: 250.000 euros superan el euro por litro y el mínimo.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 10000000) 1000 false = euros 250000 :=
  by decide
-- Con 25.001 litros se sale de la regla del euro por litro.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 10000000) 25001 false = euros 250000 :=
  by decide

/-- [RIE 43.9.b] Garantía complementaria de una sola expedición cuando su cuota supera la garantía
global constituida: se presta por la diferencia. -/
def garantiaComplementaria (garantiaGlobal cuotaDeLaExpedicion : Centimos) : Centimos :=
  cuotaDeLaExpedicion - minCentimos cuotaDeLaExpedicion garantiaGlobal

-- Una expedición de 80.000 euros con una garantía global de 60.000 exige 20.000 de complementaria.
example : garantiaComplementaria (euros 60000) (euros 80000) = euros 20000 := by decide
-- Si la cuota cabe en la garantía, no hay complementaria.
example : garantiaComplementaria (euros 60000) (euros 50000) = 0 := by decide

/-- [RIE 43.9.b] La garantía complementaria se anula cuando la expedición cabe en la garantía global. -/
theorem sin_complementaria_si_la_cuota_cabe (garantia cuota : Centimos) (h : cuota ≤ garantia) :
    garantiaComplementaria garantia cuota = 0 := by
  have hmin : minCentimos cuota garantia = cuota := by
    unfold minCentimos
    split
    · rfl
    · next hge => exact absurd h hge
  unfold garantiaComplementaria
  rw [hmin, Nat.sub_self]

/-- [RIE 43.15] Dispensa de presentar la garantía cuando su importe es inferior a 1.000 euros, salvo
que se trate de garantías exigibles en procedimientos de circulación intracomunitaria. -/
def garantiaDispensada (importe : Centimos) (circulacionIntracomunitaria : Bool) : Bool :=
  decide (importe < euros 1000) && !circulacionIntracomunitaria

-- 999 euros: dispensado si no hay circulación intracomunitaria.
example : garantiaDispensada (euros 999) false = true := by decide
-- 999 euros con circulación intracomunitaria: no hay dispensa.
example : garantiaDispensada (euros 999) true = false := by decide
-- 1.000 euros justos: tampoco hay dispensa.
example : garantiaDispensada (euros 1000) false = false := by decide

/-- [RIE 43.15] La excepción intracomunitaria impide la dispensa cualquiera que sea el importe. -/
theorem la_circulacion_intracomunitaria_nunca_esta_dispensada (importe : Centimos) :
    garantiaDispensada importe true = false := by
  unfold garantiaDispensada
  cases decide (importe < euros 1000) <;> rfl

/-- [RIE 43.16] Garantía de los fabricantes, titulares de depósitos fiscales y expedidores registrados
de líquidos para cigarrillos electrónicos: 6.000 euros, con exoneración de las tiendas libres de
impuestos. -/
def garantiaDeLiquidosParaCigarrillosElectronicos (tiendaLibreDeImpuestos : Bool) : Centimos :=
  if tiendaLibreDeImpuestos then 0 else euros 6000

example : garantiaDeLiquidosParaCigarrillosElectronicos false = euros 6000 := by decide
example : garantiaDeLiquidosParaCigarrillosElectronicos true = 0 := by decide

/-- [RIE 43.3.e] [RIE 43.16] Modo de cumplir la garantía según quién sea el titular. -/
inductive ModoDeGarantia where
  /-- Garantía prestada en alguno de los medios del Reglamento General de Recaudación. -/
  | garantiaPrestada
  /-- [RIE 43.3.e] Comunicación de la Administración pública titular. -/
  | compromisoDeLaAdministracion
  /-- [RIE 43.16] Tienda libre de impuestos exonerada. -/
  | exonerado
  deriving Repr, DecidableEq

/-- [RIE 43.3.e] [RIE 43.16] Modo de cumplir la garantía según quién sea el titular. -/
def modoDeCumplirLaGarantia (esAdministracionPublica : Bool) (esTiendaLibre : Bool) : ModoDeGarantia :=
  if esAdministracionPublica then .compromisoDeLaAdministracion
  else if esTiendaLibre then .exonerado
  else .garantiaPrestada

example : modoDeCumplirLaGarantia true false = .compromisoDeLaAdministracion := by decide
example : modoDeCumplirLaGarantia false true = .exonerado := by decide
example : modoDeCumplirLaGarantia false false = .garantiaPrestada := by decide

/-- [RIE 43.3.e] La Administración pública titular nunca queda obligada a prestar la garantía. -/
theorem la_administracion_publica_no_presta_garantia (esTiendaLibre : Bool) :
    modoDeCumplirLaGarantia true esTiendaLibre ≠ .garantiaPrestada := by
  cases esTiendaLibre <;> decide

/-- [RIE 43.14] Plazo para presentar la actualización de la garantía cuando hay deudas en periodo
ejecutivo: quince días naturales. -/
def diasParaActualizarLaGarantia : Nat := 15

/-- [RIE 43.14] La actualización de la garantía vence a los quince días naturales. -/
def ActualizacionEnPlazo (notificacion presentacion : Dia) : Prop :=
  presentacion ≤ notificacion + diasParaActualizarLaGarantia

instance (notificacion presentacion : Dia) : Decidable (ActualizacionEnPlazo notificacion presentacion) :=
  inferInstanceAs (Decidable (_ ≤ _))

-- Notificada el día 100, la garantía se presenta hasta el 115.
example : ActualizacionEnPlazo 100 115 := by decide
example : ¬ ActualizacionEnPlazo 100 116 := by decide

/-- [RIE 43.14] Presentar después de los quince días naturales deja la garantía sin actualizar. -/
theorem la_actualizacion_tardia_incumple_el_plazo (notificacion presentacion : Dia)
    (h : notificacion + diasParaActualizarLaGarantia < presentacion) :
    ¬ ActualizacionEnPlazo notificacion presentacion := by
  unfold ActualizacionEnPlazo
  exact Nat.not_le.mpr h

/-- [RIE 45.1] La fábrica que recibe productos en régimen suspensivo sin transformarlos conserva el
régimen si la fabricación supone al menos el 50 por 100 del volumen de las salidas anuales. -/
def alcanzaElCincuentaPorCientoDeFabricacion (porcentajeDeFabricacionPropia : PartesPorCienMil) :
    Bool :=
  decide (5000 ≤ porcentajeDeFabricacionPropia)

example : alcanzaElCincuentaPorCientoDeFabricacion 5000 = true := by decide
example : alcanzaElCincuentaPorCientoDeFabricacion 4999 = false := by decide

/-- [RIE 45.1] Si no se alcanza el 50 por 100, la fábrica necesita la garantía a la que remite el
art. 43.2.c), que no es la del depósito fiscal calculada sobre una base, sino los importes mínimos que
el art. 43.3.c fija para los depósitos fiscales de cada categoría. -/
def garantiaAdicionalDeLaFabricaReceptora (porcentajeDeFabricacionPropia : PartesPorCienMil)
    (c : Categoria) : Centimos :=
  if alcanzaElCincuentaPorCientoDeFabricacion porcentajeDeFabricacionPropia then 0
  else (minimoGarantia .depositoFiscal c).getD 0

example : garantiaAdicionalDeLaFabricaReceptora 6000 .hidrocarburosExceptoGLP = 0 := by decide
-- Con el 40 por 100 presta el mínimo de 450.000 de un depósito fiscal de hidrocarburos.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .hidrocarburosExceptoGLP = euros 450000 :=
  by decide
-- El de un depósito fiscal de cerveza son 10.000 euros, al margen de la base de la fábrica.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .cerveza = euros 10000 := by decide
-- No hay mínimo que ajustar si el depósito se dedica sólo a vino y bebidas fermentadas.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .vinoYFermentadas = 0 := by decide

/-- [RIE 45.1] La fábrica que cumple el 50 por 100 no presta la garantía de depósito fiscal. -/
theorem la_fabrica_que_cumple_el_cincuenta_por_ciento_no_presta_garantia_adicional
    (p : PartesPorCienMil) (c : Categoria) (h : alcanzaElCincuentaPorCientoDeFabricacion p = true) :
    garantiaAdicionalDeLaFabricaReceptora p c = 0 := by
  unfold garantiaAdicionalDeLaFabricaReceptora
  rw [h]
  rfl

/-- [RIE 45.2] Modo de prestar garantía cuando la empresa tiene establecimientos en varias oficinas
gestoras: una garantía global ante una sola de ellas que responda de todos. -/
def GarantiaGlobalSuficiente (garantiaGlobal : Centimos) (porEstablecimiento : List Centimos) : Prop :=
  porEstablecimiento.all (fun g => decide (g ≤ garantiaGlobal)) = true

instance (garantiaGlobal : Centimos) (porEstablecimiento : List Centimos) :
    Decidable (GarantiaGlobalSuficiente garantiaGlobal porEstablecimiento) :=
  inferInstanceAs (Decidable (_ = true))

-- Una garantía de 10.000 euros cubre tres establecimientos de 1.000, 2.000 y 3.000.
example : GarantiaGlobalSuficiente (euros 10000) [euros 1000, euros 2000, euros 3000] := by decide
-- No cubre uno de 20.000.
example : ¬ GarantiaGlobalSuficiente (euros 10000) [euros 1000, euros 20000] := by decide

/-- [RIE 45.2] Una garantía global insuficiente no cubre el establecimiento que la supera. -/
theorem una_garantia_global_insuficiente_no_cubre_el_establecimiento (garantiaGlobal g : Centimos)
    (gs : List Centimos) (hm : g ∈ gs) (h : garantiaGlobal < g) :
    ¬ GarantiaGlobalSuficiente garantiaGlobal gs := by
  intro hs
  unfold GarantiaGlobalSuficiente at hs
  have hall := (List.all_eq_true.mp hs) g hm
  have hle : g ≤ garantiaGlobal := of_decide_eq_true hall
  exact (Nat.not_le.mpr h) hle


/-! ## Porcentajes reglamentarios de pérdidas -/

/-- [RIE 1.12] Porcentaje reglamentario de pérdidas: límite máximo de pérdidas admisibles sin
necesidad de justificación o prueba. -/
abbrev PorcentajePerdidas := PartesPorCienMil

/-- [RIE 1.12] Pérdidas admisibles: se aplican sobre la cantidad de productos de entrada en el proceso
u operación. -/
def perdidaAdmisible (entrada : Nat) (p : PorcentajePerdidas) : Nat :=
  entrada * p / 100000

/-- [RIE 15.1] [RIE 16.A.2] ¿Exceden las pérdidas del porcentaje reglamentario? -/
def ExcedeElPorcentaje (entrada perdida : Nat) (p : PorcentajePerdidas) : Prop :=
  perdidaAdmisible entrada p < perdida

instance (entrada perdida : Nat) (p : PorcentajePerdidas) :
    Decidable (ExcedeElPorcentaje entrada perdida p) :=
  inferInstanceAs (Decidable (_ < _))

/-- [RIE 15.1] Pérdidas que se consideran bien fabricado y salido de fábrica o depósito fiscal, o
autoconsumido. -/
def cantidadSujetaPorExceso (entrada perdida : Nat) (p : PorcentajePerdidas) : Nat :=
  perdida - perdidaAdmisible entrada p

/-- [RIE 15.1] Lo perdido se reparte entre lo admisible y lo que se sujeta. -/
theorem el_exceso_mas_lo_admisible_es_lo_perdido (entrada perdida : Nat) (p : PorcentajePerdidas)
    (h : perdidaAdmisible entrada p ≤ perdida) :
    cantidadSujetaPorExceso entrada perdida p + perdidaAdmisible entrada p = perdida := by
  unfold cantidadSujetaPorExceso
  exact Nat.sub_add_cancel h

/-- [RIE 15.1] Si las pérdidas no exceden del porcentaje no hay cantidad que sujetar. -/
theorem sin_exceso_no_hay_cantidad_sujeta (entrada perdida : Nat) (p : PorcentajePerdidas)
    (h : perdida ≤ perdidaAdmisible entrada p) : cantidadSujetaPorExceso entrada perdida p = 0 := by
  unfold cantidadSujetaPorExceso
  exact Nat.sub_eq_zero_of_le h

-- El 6 por 100 de 1.000 litros son 60 litros admisibles.
example : perdidaAdmisible 1000 6000 = 60 := by decide
-- 61 litros perdidos exceden y 60 no.
example : ExcedeElPorcentaje 1000 61 6000 := by decide
example : ¬ ExcedeElPorcentaje 1000 60 6000 := by decide
-- De 80 litros perdidos, 20 se consideran salidos de fábrica.
example : cantidadSujetaPorExceso 1000 80 6000 = 20 := by decide

/-- [RIE 15.4] Porcentaje proporcional a los días transcurridos del trimestre. -/
def porcentajeProporcionalALosDias (p : PorcentajePerdidas) (diasTranscurridos
    diasDelTrimestre : Nat) : PorcentajePerdidas :=
  p * diasTranscurridos / diasDelTrimestre

/-- [RIE 15.4] Al final del trimestre el porcentaje proporcional es el entero. -/
theorem el_porcentaje_proporcional_completo (p diasDelTrimestre : Nat) (h : 0 < diasDelTrimestre) :
    porcentajeProporcionalALosDias p diasDelTrimestre diasDelTrimestre = p := by
  unfold porcentajeProporcionalALosDias
  exact Nat.mul_div_cancel p h

/-- [RIE 15.4] A mitad de trimestre el porcentaje proporcional no supera el del trimestre entero. -/
theorem el_porcentaje_proporcional_no_supera_el_del_trimestre (p diasTranscurridos
    diasDelTrimestre : Nat) (hd : diasTranscurridos ≤ diasDelTrimestre)
    (ht : 0 < diasDelTrimestre) :
    porcentajeProporcionalALosDias p diasTranscurridos diasDelTrimestre ≤ p := by
  unfold porcentajeProporcionalALosDias
  calc p * diasTranscurridos / diasDelTrimestre
      ≤ p * diasDelTrimestre / diasDelTrimestre :=
        Nat.div_le_div_right (Nat.mul_le_mul_left p hd)
    _ = p := Nat.mul_div_cancel p ht

-- La mitad de un trimestre de 90 días da la mitad del porcentaje.
example : porcentajeProporcionalALosDias 6000 45 90 = 3000 := by decide

/-- [RIE 15.5] Si en el cierre contable del trimestre no se consignan pérdidas, se tiene por no
habidas. -/
def perdidasConsignadas (consignadas : Bool) (perdidas : Nat) : Nat :=
  if consignadas then perdidas else 0

example : perdidasConsignadas false 500 = 0 := by decide
example : perdidasConsignadas true 500 = 500 := by decide

/-! ### Cerveza (arts. 61) -/

/-- [RIE 61.1] Procesos de la cerveza con porcentaje reglamentario de pérdidas. -/
inductive ProcesoDeCerveza where
  /-- [RIE 61.1.a] Primeras materias. -/
  | primerasMaterias
  /-- [RIE 61.1.b] Cocción. -/
  | coccion
  /-- [RIE 61.1.c.1.º] Fermentación y maduración separadas. -/
  | fermentacionYMaduracionSeparadas
  /-- [RIE 61.1.c.2.º] Fermentación y maduración sucesivas en el mismo tanque. -/
  | fermentacionYMaduracionEnElMismoTanque
  /-- [RIE 61.1.d] Almacenamiento a granel. -/
  | almacenamientoAGranel
  /-- [RIE 61.1.e] Envasado en barriles. -/
  | envasadoEnBarriles
  /-- [RIE 61.1.e] Llenado de grandes formatos. -/
  | envasadoEnGrandesFormatos
  /-- [RIE 61.1.e] Demás tipos de envases. -/
  | envasadoEnOtrosEnvases
  /-- [RIE 61.1.f] Almacenamiento de cerveza envasada en barriles. -/
  | almacenamientoEnvasadaEnBarriles
  /-- [RIE 61.1.f] Almacenamiento de cerveza envasada en otros envases. -/
  | almacenamientoEnvasadaEnOtrosEnvases
  /-- [RIE 61.1.g] Transporte a granel en régimen suspensivo. -/
  | transporteAGranel
  /-- [RIE 61.2.c] Proceso conjunto de las fábricas de hasta 5.000 hectólitros. -/
  | conjuntoElaboracionEnvasadoAlmacenamientoYTransporte
  deriving Repr, DecidableEq

/-- [RIE 61.2] Fábrica cuya producción anual no supera los 5.000 hectólitros: tabla reducida. -/
def esPequeniaFabricaDeCerveza (produccionAnualEnHectolitros : Nat) : Bool :=
  decide (produccionAnualEnHectolitros ≤ 5000)

/-- [RIE 61.1] [RIE 61.2] Porcentaje reglamentario de pérdidas de la cerveza, según la producción
anual y el doble filtrado. En la tabla reducida no hay porcentaje por proceso para el envasado, el
almacenamiento ni el transporte: van en el proceso conjunto del [RIE 61.2.c]. -/
def porcentajeCerveza (produccionAnualEnHectolitros : Nat) (dobleFiltrado : Bool) :
    ProcesoDeCerveza → Option PorcentajePerdidas :=
  fun proceso =>
    if esPequeniaFabricaDeCerveza produccionAnualEnHectolitros then
      match proceso with
      | .primerasMaterias => some 2000
      | .coccion => some 6000
      | .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte => some 12000
      | _ => none
    else
      match proceso with
      | .primerasMaterias => some 2000
      | .coccion => some 5900
      | .fermentacionYMaduracionSeparadas => some (if dobleFiltrado then 7800 else 6900)
      | .fermentacionYMaduracionEnElMismoTanque => some (if dobleFiltrado then 7000 else 6000)
      | .almacenamientoAGranel => some 250
      | .envasadoEnBarriles => some 1500
      | .envasadoEnGrandesFormatos => some 2500
      | .envasadoEnOtrosEnvases => some 3500
      | .almacenamientoEnvasadaEnBarriles => some 50
      | .almacenamientoEnvasadaEnOtrosEnvases => some 1000
      | .transporteAGranel => some 500
      | .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte => none

-- La cocción de una fábrica grande tiene el 5,9 por 100.
example : porcentajeCerveza 10000 false .coccion = some 5900 := by decide
-- La misma fábrica de 5.000 hectólitros tiene el 6 por 100.
example : porcentajeCerveza 5000 false .coccion = some 6000 := by decide
-- El doble filtrado eleva el porcentaje de fermentación y maduración separadas.
example :
    porcentajeCerveza 10000 true .fermentacionYMaduracionSeparadas = some 7800 := by decide
example :
    porcentajeCerveza 10000 false .fermentacionYMaduracionSeparadas = some 6900 := by decide
-- La pequeña fábrica no tiene porcentaje por proceso de envasado.
example : porcentajeCerveza 5000 false .envasadoEnBarriles = none := by decide
-- Su proceso conjunto es el 12 por 100.
example :
    porcentajeCerveza 5000 false .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte = some 12000 :=
  by decide
-- Con 5.001 hectólitros ya se aplica la tabla general.
example :
    porcentajeCerveza 5001 false .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte = none :=
  by decide

/-- [RIE 61.2] Las fábricas de hasta 5.000 hectólitros tienen un proceso conjunto en lugar de la tabla
por procesos. -/
theorem la_pequenia_cervecera_usa_el_proceso_conjunto :
    porcentajeCerveza 5000 false .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte = some 12000 ∧
      porcentajeCerveza 5001 false .conjuntoElaboracionEnvasadoAlmacenamientoYTransporte = none :=
  by decide

/-- [RIE 61.1.c.1.º] El doble filtrado eleva el porcentaje de la elaboración. -/
theorem el_doble_filtrado_eleva_el_porcentaje_de_la_elaboracion :
    porcentajeCerveza 10000 false .fermentacionYMaduracionSeparadas = some 6900 ∧
      porcentajeCerveza 10000 true .fermentacionYMaduracionSeparadas = some 7800 := by decide

/-! ### Vino y bebidas fermentadas (art. 67) -/

/-- [RIE 67.1] Procesos del vino con porcentaje reglamentario de pérdidas. -/
inductive ProcesoDeVino where
  /-- [RIE 67.1.a] Transformación del mosto en producto objeto del impuesto. -/
  | transformacionDelMosto
  /-- [RIE 67.1.b] Almacenamiento de productos terminados o en curso de elaboración. -/
  | almacenamiento
  /-- [RIE 67.1.c] Embotellado. -/
  | embotellado
  /-- [RIE 67.1.d] Transporte y descarga en continentes de más de 200 litros. -/
  | transporte
  deriving Repr, DecidableEq

/-- [RIE 67.1] Porcentaje reglamentario de pérdidas del vino; el almacenamiento en envases de madera
no revestidos se eleva al 1,5 por 100. -/
def porcentajeVino (envasesDeMaderaSinRevestir : Bool) : ProcesoDeVino → PorcentajePerdidas
  | .transformacionDelMosto => 1500
  | .almacenamiento => if envasesDeMaderaSinRevestir then 1500 else 500
  | .embotellado => 500
  | .transporte => 500

example : porcentajeVino false .transformacionDelMosto = 1500 := by decide
example : porcentajeVino false .almacenamiento = 500 := by decide
example : porcentajeVino true .almacenamiento = 1500 := by decide

/-- [RIE 67.1.b] El almacenamiento en envases de madera no revestidos triplica el porcentaje. -/
theorem la_madera_sin_revestir_triplica_el_almacenamiento_del_vino :
    porcentajeVino true .almacenamiento = 3 * porcentajeVino false .almacenamiento := by decide

/-! ### Productos intermedios (art. 72) -/

/-- [RIE 72.A] Procesos de los productos intermedios con porcentaje reglamentario de pérdidas. -/
inductive ProcesoDeIntermedios where
  /-- [RIE 72.A.1.a] Elaboración que no implica maceración. -/
  | elaboracionSinMaceracion
  /-- [RIE 72.A.1.b] Elaboración mediante maceración. -/
  | elaboracionConMaceracion
  /-- [RIE 72.A.1.c] Almacenamiento en envases de madera no revestidos. -/
  | almacenamientoEnEnvasesDeMadera
  /-- [RIE 72.A.1.d] Almacenamiento en otros envases. -/
  | almacenamientoEnOtrosEnvases
  /-- [RIE 72.A.1.e] Crianza bajo velo de flor. -/
  | crianzaBajoVeloDeFlor
  /-- [RIE 72.A.2] Embotellado. -/
  | embotellado
  /-- [RIE 72.A.3] Transporte en continentes de más de 200 litros. -/
  | transporte
  deriving Repr, DecidableEq

/-- [RIE 72.A] Porcentaje reglamentario de pérdidas de los productos intermedios, sobre el volumen de
producto a 20 grados. -/
def porcentajeIntermedios : ProcesoDeIntermedios → PorcentajePerdidas
  | .elaboracionSinMaceracion => 1000
  | .elaboracionConMaceracion => 3000
  | .almacenamientoEnEnvasesDeMadera => 1500
  | .almacenamientoEnOtrosEnvases => 500
  | .crianzaBajoVeloDeFlor => 1600
  | .embotellado => 500
  | .transporte => 500

example : porcentajeIntermedios .elaboracionConMaceracion = 3000 := by decide
example : porcentajeIntermedios .crianzaBajoVeloDeFlor = 1600 := by decide

/-- [RIE 72.A.1.e] El porcentaje del velo de flor se aplica con independencia de los demás del
apartado. -/
theorem el_velo_de_flor_tiene_porcentaje_propio :
    porcentajeIntermedios .crianzaBajoVeloDeFlor = 1600 ∧
      porcentajeIntermedios .almacenamientoEnOtrosEnvases = 500 := by decide

/-! ### Alcohol y bebidas derivadas (art. 90) -/

/-- [RIE 90.1] Procesos del alcohol y de las bebidas derivadas con porcentaje reglamentario de
pérdidas. -/
inductive ProcesoDeAlcohol where
  /-- [RIE 90.1.a] Fermentación alcohólica de las melazas y demás sustancias azucaradas. -/
  | fermentacionDeSustanciasAzucaradas
  /-- [RIE 90.1.b] Rectificación de alcohol. -/
  | rectificacion
  /-- [RIE 90.1.b] Destilación de alcohol. -/
  | destilacion
  /-- [RIE 90.1.b] Destilación de orujos en aparatos de baja presión. -/
  | destilacionDeOrujosEnBajaPresion
  /-- [RIE 90.1.c.2.º] Elaboración en frío sin maceración. -/
  | elaboracionEnFrioSinMaceracion
  /-- [RIE 90.1.c.3.º] Elaboración en frío con maceración. -/
  | elaboracionEnFrioConMaceracion
  /-- [RIE 90.1.c.4.º] Elaboración en caliente. -/
  | elaboracionEnCaliente
  /-- [RIE 90.1.c.5.º] Elaboración por añejamiento. -/
  | elaboracionPorAniejamiento
  /-- [RIE 90.1.d] Embotellado o envasado para la venta al por menor. -/
  | embotellado
  /-- [RIE 90.1.e] Almacenamiento de alcohol y bebidas derivadas en envases distintos de botellas. -/
  | almacenamientoEnEnvasesDistintosDeBotellas
  /-- [RIE 90.1.f] Almacenamiento de primeras materias. -/
  | almacenamientoDePrimerasMaterias
  /-- [RIE 90.1.f] Almacenamiento de melazas, orujos y demás materias primas no líquidas. -/
  | almacenamientoDePrimerasMateriasNoLiquidas
  /-- [RIE 90.1.g] Transporte en continentes de más de 200 litros, incluida la descarga. -/
  | transporte
  deriving Repr, DecidableEq

/-- [RIE 90.1.b] Rectificación en una fábrica que destila orujos en aparatos de baja presión: el 3 por
100 de la letra b), salvo la lectura alternativa de
`Criterios.elCincoPorCientoDeOrujosSustituyeSoloAlDeDestilacion`, que extiende a la rectificación el 5
por 100 de la destilación de orujos. -/
def porcentajeRectificacionConOrujos (c : Criterios := {}) : PorcentajePerdidas :=
  if c.elCincoPorCientoDeOrujosSustituyeSoloAlDeDestilacion then 3000 else 5000

/-- [RIE 90.1] Porcentaje reglamentario de pérdidas del alcohol y de las bebidas derivadas. -/
def porcentajeAlcohol (envasesDeMaderaSinRevestir : Bool) : ProcesoDeAlcohol → PorcentajePerdidas
  | .fermentacionDeSustanciasAzucaradas => 10000
  | .rectificacion => 3000
  | .destilacion => 1500
  | .destilacionDeOrujosEnBajaPresion => 5000
  | .elaboracionEnFrioSinMaceracion => 1000
  | .elaboracionEnFrioConMaceracion => 3000
  | .elaboracionEnCaliente => 3000
  | .elaboracionPorAniejamiento => if envasesDeMaderaSinRevestir then 1500 else 500
  | .embotellado => 500
  | .almacenamientoEnEnvasesDistintosDeBotellas => if envasesDeMaderaSinRevestir then 1500 else 500
  | .almacenamientoDePrimerasMaterias => 1000
  | .almacenamientoDePrimerasMateriasNoLiquidas => 5000
  | .transporte => 500

example : porcentajeAlcohol false .rectificacion = 3000 := by decide
example : porcentajeAlcohol false .destilacion = 1500 := by decide
example : porcentajeAlcohol false .destilacionDeOrujosEnBajaPresion = 5000 := by decide
example : porcentajeAlcohol false .elaboracionPorAniejamiento = 500 := by decide
example : porcentajeAlcohol true .elaboracionPorAniejamiento = 1500 := by decide

/-- [RIE 90.1.b] [RIE 90.1.c.1.º] La fabricación por destilación directa se rige por los mismos
porcentajes que la rectificación y la destilación. -/
theorem la_destilacion_directa_reitera_los_porcentajes :
    porcentajeAlcohol false .rectificacion = 3000 ∧
      porcentajeAlcohol false .destilacion = 1500 := by decide

/-- [RIE 90.1.b] Pérdidas admisibles de una fábrica que destila orujos en aparatos de baja presión y
rectifica el alcohol: la rectificación al 3 por 100 y la destilación al 5 por 100. -/
def perdidasAdmisiblesDeOrujos (c : Criterios) (litrosPuestosEnTrabajo : Nat) : Nat :=
  perdidaAdmisible litrosPuestosEnTrabajo (porcentajeRectificacionConOrujos c) +
    perdidaAdmisible litrosPuestosEnTrabajo 5000

-- 1.000 litros de alcohol puro: 30 litros por la rectificación y 50 por la destilación.
example : perdidasAdmisiblesDeOrujos {} 1000 = 80 := by decide
-- Con la lectura alternativa, la rectificación también va al 5 por 100: 100 litros.
example :
    perdidasAdmisiblesDeOrujos { elCincoPorCientoDeOrujosSustituyeSoloAlDeDestilacion := false }
      1000 = 100 := by decide

/-- [RIE 90.2] Usuarios que reciben alcohol con exención: pérdidas que se consideran justificadas sin
necesidad de prueba. -/
def porcentajeAlcoholDeUsuario (envasesDeMaderaSinRevestir : Bool) :
    ProcesoDeAlcohol → Option PorcentajePerdidas
  | .elaboracionEnFrioSinMaceracion => some 1000
  | .elaboracionEnFrioConMaceracion => some 3000
  | .elaboracionEnCaliente => some 3000
  | .embotellado => some 500
  | .almacenamientoEnEnvasesDistintosDeBotellas =>
      some (if envasesDeMaderaSinRevestir then 1500 else 500)
  | .transporte => some 500
  | _ => none

example : porcentajeAlcoholDeUsuario false .elaboracionEnFrioConMaceracion = some 3000 := by decide
example : porcentajeAlcoholDeUsuario false .rectificacion = none := by decide

/-- [RIE 90.2] El usuario de alcohol exento no tiene porcentaje de rectificación ni de destilación:
esas pérdidas no se le presumen. -/
theorem el_usuario_de_alcohol_exento_no_tiene_porcentaje_de_destilacion :
    porcentajeAlcoholDeUsuario false .rectificacion = none ∧
      porcentajeAlcoholDeUsuario false .destilacion = none := by decide

/-! ### Hidrocarburos (art. 116) -/

/-- [RIE 116.2.ñ] [RIE 116.2.o] Agrupaciones de epígrafes de la tarifa 1.ª a las que el Reglamento da
el mismo porcentaje de almacenamiento y de carga, transporte y descarga. -/
inductive GrupoDeEpigrafe where
  /-- Epígrafes 1.1, 1.2.1, 1.2.2 y 1.13. -/
  | grupoA
  /-- Epígrafes 1.11 y 1.12. -/
  | grupoB
  /-- Epígrafes 1.3, 1.4, 1.5, 1.14, 1.15, 1.16 y 1.17. -/
  | grupoC
  /-- Epígrafes 1.6, 1.8, 1.9, 1.10.1 y 1.10.2. -/
  | grupoD
  deriving Repr, DecidableEq

/-- [RIE 116.2] [RIE 116.3] Procesos de los hidrocarburos con porcentaje reglamentario de pérdidas. -/
inductive ProcesoDeHidrocarburos where
  /-- [RIE 116.2.a] Destilación atmosférica. -/
  | destilacionAtmosferica
  /-- [RIE 116.2.b] Destilación a vacío del crudo reducido. -/
  | destilacionAlVacio
  /-- [RIE 116.2.c] Refinación de naftas por el proceso merox. -/
  | refinacionDeNaftasMerox
  /-- [RIE 116.2.d] Hidrocraqueo. -/
  | hidrocraqueo
  /-- [RIE 116.2.e] Craqueo con reducción de viscosidad. -/
  | craqueoConReduccionDeViscosidad
  /-- [RIE 116.2.f] Craqueo catalítico, incluido el coque. -/
  | craqueoCatalitico
  /-- [RIE 116.2.g] Reformado catalítico. -/
  | reformadoCatalitico
  /-- [RIE 116.2.h] Hidrodesulfuración de gasolinas, gasóleos y queroseno. -/
  | hidrodesulfuracion
  /-- [RIE 116.2.i] Alquilación. -/
  | alquilacion
  /-- [RIE 116.2.j] Isomerización. -/
  | isomerizacion
  /-- [RIE 116.2.k] Obtención de hidrocarburos aromáticos a partir de gasolinas de pirólisis o de
  reformado. -/
  | aromaticosDeGasolinas
  /-- [RIE 116.2.l] Obtención de aceites base para lubricantes a partir de aceites pesados. -/
  | aceitesBaseParaLubricantes
  /-- [RIE 116.2.m] Mezcla de productos volátiles para obtener disolventes. -/
  | mezclaDeDisolventes
  /-- [RIE 116.2.n] Craqueo de nafta para la obtención de olefinas. -/
  | craqueoDeNaftaParaOlefinas
  /-- [RIE 116.2.ñ] Almacenamiento, sobre las existencias medias del trimestre. -/
  | almacenamiento
  /-- [RIE 116.2.o] Carga, transporte y descarga. -/
  | cargaTransporteYDescarga
  /-- [RIE 116.2.p] Red de oleoductos autorizada como depósito fiscal. -/
  | redDeOleoductos
  /-- [RIE 116.2.r] Producción de ETBE destinado a la aditivación de las gasolinas sin plomo. -/
  | produccionDeETBE
  /-- [RIE 116.3.a] Reformado de naftas con vapor de agua en procesos cíclicos. -/
  | reformadoDeNaftasConVaporCiclico
  /-- [RIE 116.3.b] Reformado de naftas con vapor de agua en procesos continuos. -/
  | reformadoDeNaftasConVaporContinuo
  deriving Repr, DecidableEq

/-- [RIE 116.2] [RIE 116.3] Porcentaje reglamentario de pérdidas de los hidrocarburos. Los del
apartado 3 se miden en kilocalorías ([RIE 116.1]). La red de gasoductos del [RIE 116.2.q] no tiene
porcentaje propio: remite a la normativa de gestión técnica del sistema gasista. -/
def porcentajeHidrocarburos (grupo : GrupoDeEpigrafe) :
    ProcesoDeHidrocarburos → Option PorcentajePerdidas
  | .destilacionAtmosferica => some 700
  | .destilacionAlVacio => some 300
  | .refinacionDeNaftasMerox => some 100
  | .hidrocraqueo => some 1000
  | .craqueoConReduccionDeViscosidad => some 900
  | .craqueoCatalitico => some 7000
  | .reformadoCatalitico => some 500
  | .hidrodesulfuracion => some 1000
  | .alquilacion => some 500
  | .isomerizacion => some 500
  | .aromaticosDeGasolinas => some 1000
  | .aceitesBaseParaLubricantes => some 800
  | .mezclaDeDisolventes => some 200
  | .craqueoDeNaftaParaOlefinas => some 3000
  | .almacenamiento =>
      some (match grupo with
        | .grupoA => 950
        | .grupoB => 550
        | .grupoC => 350
        | .grupoD => 2050)
  | .cargaTransporteYDescarga =>
      some (match grupo with
        | .grupoA => 1000
        | .grupoB => 600
        | .grupoC => 400
        | .grupoD => 2100)
  | .redDeOleoductos => some 35
  | .produccionDeETBE => some 500
  | .reformadoDeNaftasConVaporCiclico => some 12000
  | .reformadoDeNaftasConVaporContinuo => some 7000

example : porcentajeHidrocarburos .grupoA .destilacionAtmosferica = some 700 := by decide
example : porcentajeHidrocarburos .grupoA .almacenamiento = some 950 := by decide
example : porcentajeHidrocarburos .grupoD .almacenamiento = some 2050 := by decide
example : porcentajeHidrocarburos .grupoC .cargaTransporteYDescarga = some 400 := by decide
example : porcentajeHidrocarburos .grupoA .redDeOleoductos = some 35 := by decide

/-- [RIE 116.2.ñ] Los epígrafes 1.6, 1.8, 1.9, 1.10.1 y 1.10.2 admiten en el almacenamiento más del
doble de pérdidas que los epígrafes 1.1, 1.2.1, 1.2.2 y 1.13. -/
theorem los_epigrafes_pesados_admiten_mas_perdidas_de_almacenamiento :
    (porcentajeHidrocarburos .grupoA .almacenamiento).getD 0 <
      (porcentajeHidrocarburos .grupoD .almacenamiento).getD 0 := by decide

/-- [RIE 116.2.ñ] [RIE 116.2.o] El almacenamiento admite menos pérdidas que la carga y el transporte
en todos los grupos de epígrafes. -/
theorem el_almacenamiento_admite_menos_que_el_transporte (grupo : GrupoDeEpigrafe) :
    (porcentajeHidrocarburos grupo .almacenamiento).getD 0 <
      (porcentajeHidrocarburos grupo .cargaTransporteYDescarga).getD 0 := by
  cases grupo <;> decide

/-! ### Coeficientes de conversión y correcciones (art. 116) -/

/-- [RIE 116.6] Productos con coeficiente reglamentario de conversión. -/
inductive CoeficienteDeConversion where
  /-- [RIE 116.6.a] Ciclohexano por hidrogenación del benceno. -/
  | ciclohexanoDesdeBenceno
  /-- [RIE 116.6.b] Benceno por desalquilación de una mezcla de benceno, tolueno y xileno. -/
  | bencenoDesdeBTX
  /-- [RIE 116.6.b] Benceno por desalquilación de un concentrado bencénico. -/
  | bencenoDesdeConcentradoBenzenico
  /-- [RIE 116.6.c] Hidrógeno a partir del reformado de GLP. -/
  | hidrogenoDesdeGLP
  /-- [RIE 116.6.c] Hidrógeno a partir de hidrocarburos superiores. -/
  | hidrogenoDesdeHidrocarburosSuperiores
  /-- [RIE 116.6.c] Hidrógeno a partir de gas natural. -/
  | hidrogenoDesdeGasNatural
  /-- [RIE 116.6.c] Hidrógeno a partir de nafta ligera. -/
  | hidrogenoDesdeNaftaLigera
  /-- [RIE 116.6.d] Gas de síntesis a partir de GLP. -/
  | gasDeSintesisDesdeGLP
  /-- [RIE 116.6.d] Gas de síntesis a partir de hidrocarburos superiores. -/
  | gasDeSintesisDesdeHidrocarburosSuperiores
  /-- [RIE 116.6.e] Metanol a partir de GLP vía gas de síntesis. -/
  | metanolDesdeGLP
  /-- [RIE 116.6.e] Metanol a partir de hidrocarburos superiores. -/
  | metanolDesdeHidrocarburosSuperiores
  /-- [RIE 116.6.f] Anhídrido ftálico a partir de oxileno. -/
  | anhidridoFtalicoDesdeOxileno
  /-- [RIE 116.6.g] Anhídrido maleico a partir de benceno. -/
  | anhidridoMaleicoDesdeBenceno
  /-- [RIE 116.6.h] Ácido fumárico a partir de benceno, vía anhídrido maleico. -/
  | acidoFumaricoDesdeBenceno
  /-- [RIE 116.6.i] Fenol a partir de benceno por sulfonación. -/
  | fenolPorSulfonacion
  /-- [RIE 116.6.i] Fenol a partir de benceno por cloración. -/
  | fenolPorCloracion
  /-- [RIE 116.6.i] Fenol a partir de benceno por cumeno. -/
  | fenolPorCumeno
  /-- [RIE 116.6.j] Estireno a partir de benceno. -/
  | estirenoDesdeBenceno
  deriving Repr, DecidableEq

/-- [RIE 116.6] Coeficiente reglamentario de conversión en milésimas de kilogramo de producto final por
kilogramo de primera materia: 1,07 = 1070. -/
def coeficienteReglamentarioDeConversion : CoeficienteDeConversion → Nat
  | .ciclohexanoDesdeBenceno => 1070
  | .bencenoDesdeBTX => 650
  | .bencenoDesdeConcentradoBenzenico => 760
  | .hidrogenoDesdeGLP => 388
  | .hidrogenoDesdeHidrocarburosSuperiores => 363
  | .hidrogenoDesdeGasNatural => 306
  | .hidrogenoDesdeNaftaLigera => 317
  | .gasDeSintesisDesdeGLP => 1590
  | .gasDeSintesisDesdeHidrocarburosSuperiores => 1800
  | .metanolDesdeGLP => 1510
  | .metanolDesdeHidrocarburosSuperiores => 1710
  | .anhidridoFtalicoDesdeOxileno => 1020
  | .anhidridoMaleicoDesdeBenceno => 800
  | .acidoFumaricoDesdeBenceno => 910
  | .fenolPorSulfonacion => 1000
  | .fenolPorCloracion => 960
  | .fenolPorCumeno => 1100
  | .estirenoDesdeBenceno => 1160

/-- [RIE 116.5.a] Cantidad mínima de producto final que debe obtenerse de una primera materia. -/
def cantidadMinimaDeProductoFinal (primeraMateria : Nat) (c : CoeficienteDeConversion) : Nat :=
  primeraMateria * coeficienteReglamentarioDeConversion c / 1000

/-- [RIE 116.4] Hay defecto de conversión cuando se obtiene menos de lo que fija el coeficiente
reglamentario. -/
def DefectoDeConversion (primeraMateria obtenido : Nat) (c : CoeficienteDeConversion) : Prop :=
  obtenido < cantidadMinimaDeProductoFinal primeraMateria c

instance (primeraMateria obtenido : Nat) (c : CoeficienteDeConversion) :
    Decidable (DefectoDeConversion primeraMateria obtenido c) :=
  inferInstanceAs (Decidable (_ < _))

/-- [RIE 116.4] La diferencia por defecto de conversión se considera pérdida que excede del porcentaje
reglamentario y se sujeta entera. -/
def cantidadSujetaPorDefectoDeConversion (primeraMateria obtenido : Nat)
    (c : CoeficienteDeConversion) : Nat :=
  cantidadMinimaDeProductoFinal primeraMateria c - obtenido

-- 1.000 kilogramos de benceno deben dar 1.070 kilogramos de ciclohexano.
example : cantidadMinimaDeProductoFinal 1000 .ciclohexanoDesdeBenceno = 1070 := by decide
-- Con 1.060 kilogramos hay defecto de 10 y se sujetan los 10.
example : DefectoDeConversion 1000 1060 .ciclohexanoDesdeBenceno := by decide
example : cantidadSujetaPorDefectoDeConversion 1000 1060 .ciclohexanoDesdeBenceno = 10 := by decide
-- Con 1.070 kilogramos no hay defecto ni cantidad que sujetar.
example : ¬ DefectoDeConversion 1000 1070 .ciclohexanoDesdeBenceno := by decide
example : cantidadSujetaPorDefectoDeConversion 1000 1070 .ciclohexanoDesdeBenceno = 0 := by decide

/-- [RIE 116.4] Si no hay defecto de conversión no hay cantidad que sujetar. -/
theorem sin_defecto_de_conversion_no_hay_cantidad_sujeta (primeraMateria obtenido : Nat)
    (c : CoeficienteDeConversion) (h : cantidadMinimaDeProductoFinal primeraMateria c ≤ obtenido) :
    cantidadSujetaPorDefectoDeConversion primeraMateria obtenido c = 0 := by
  unfold cantidadSujetaPorDefectoDeConversion
  exact Nat.sub_eq_zero_of_le h

/-- [RIE 116.7] Corrección contable por gasolinas evaporadas y recuperadas en fábricas y depósitos
fiscales con dispositivos de recuperación de vapores: el 0,16 por 100 del volumen que salió con
devengo y sin exención. -/
def correccionPorGasolinasRecuperadas (volumenQueSalioConDevengo : Nat) : Nat :=
  volumenQueSalioConDevengo * 160 / 100000

example : correccionPorGasolinasRecuperadas 1000000 = 1600 := by decide
example : correccionPorGasolinasRecuperadas 20000 = 32 := by decide

/-! ### Labores del tabaco (art. 127) -/

/-- [RIE 127.A] Procesos de las labores del tabaco con porcentaje reglamentario de pérdidas. -/
inductive ProcesoDeTabaco where
  /-- [RIE 127.A.1.a] Cigarrillos negros: batido. -/
  | cigarrillosNegrosBatido
  /-- [RIE 127.A.1.b] Cigarrillos negros: picado. -/
  | cigarrillosNegrosPicado
  /-- [RIE 127.A.1.c] Cigarrillos negros: elaboración del cigarrillo. -/
  | cigarrillosNegrosElaboracion
  /-- [RIE 127.A.2.a] Cigarrillos rubios: batido. -/
  | cigarrillosRubiosBatido
  /-- [RIE 127.A.2.b] Cigarrillos rubios: preparación de ligas. -/
  | cigarrillosRubiosPreparacionDeLigas
  /-- [RIE 127.A.2.c] Cigarrillos rubios: picado. -/
  | cigarrillosRubiosPicado
  /-- [RIE 127.A.2.d] Cigarrillos rubios: elaboración del cigarrillo. -/
  | cigarrillosRubiosElaboracion
  /-- [RIE 127.A.3.a] Cigarros puros o cigarritos: elaboración de la tripa. -/
  | cigarrosTripa
  /-- [RIE 127.A.3.b] Cigarros puros o cigarritos: capas de tabaco natural. -/
  | cigarrosCapasNaturales
  /-- [RIE 127.A.3.c] Cigarros puros o cigarritos: capas de tabaco homogeneizado. -/
  | cigarrosCapasHomogeneizado
  /-- [RIE 127.A.3.d] Cigarros puros o cigarritos: elaboración del cigarro. -/
  | cigarrosElaboracion
  deriving Repr, DecidableEq

/-- [RIE 127.A] Porcentaje reglamentario de pérdidas de las labores del tabaco. -/
def porcentajeTabaco : ProcesoDeTabaco → PorcentajePerdidas
  | .cigarrillosNegrosBatido => 6000
  | .cigarrillosNegrosPicado => 6000
  | .cigarrillosNegrosElaboracion => 7000
  | .cigarrillosRubiosBatido => 6000
  | .cigarrillosRubiosPreparacionDeLigas => 5000
  | .cigarrillosRubiosPicado => 4000
  | .cigarrillosRubiosElaboracion => 4000
  | .cigarrosTripa => 30000
  | .cigarrosCapasNaturales => 30000
  | .cigarrosCapasHomogeneizado => 30000
  | .cigarrosElaboracion => 9000

/-- [RIE 127.C] Humedad tipo de las mediciones de tabaco: 14 por 100. -/
def humedadTipoDelTabaco : PartesPorCienMil := 14000

example : porcentajeTabaco .cigarrillosNegrosElaboracion = 7000 := by decide
example : porcentajeTabaco .cigarrillosRubiosPicado = 4000 := by decide
example : porcentajeTabaco .cigarrosTripa = 30000 := by decide
example : humedadTipoDelTabaco = 14000 := by decide

/-- [RIE 127.A] El cigarrillo negro admite más pérdidas en la elaboración que el rubio. -/
theorem el_cigarrillo_negro_admite_mas_perdidas_que_el_rubio :
    porcentajeTabaco .cigarrillosRubiosElaboracion <
      porcentajeTabaco .cigarrillosNegrosElaboracion := by decide

/-- [RIE 127.A.3] Las capas y la tripa de los cigarros admiten el porcentaje más alto de la tabla. -/
theorem las_capas_del_cigarro_admiten_el_treinta_por_ciento :
    porcentajeTabaco .cigarrosCapasNaturales = 30000 ∧
      porcentajeTabaco .cigarrosCapasHomogeneizado = 30000 ∧
      porcentajeTabaco .cigarrosTripa = 30000 := by decide

/-! ### Recuentos y diferencias (arts. 51 y 52) -/

/-- [RIE 51.1] Recuentos de existencias al año: al menos uno al final de cada trimestre natural. -/
def recuentosAlAnio (recuentosPorTrimestre : Nat) : Nat := 4 * recuentosPorTrimestre

example : recuentosAlAnio 1 = 4 := by decide

/-- [RIE 51.4] Existencias medias trimestrales: promedio de las almacenadas al final de cada uno de
los días del trimestre. -/
def existenciasMediasTrimestrales (sumaDeExistencias diasDelTrimestre : Nat) : Nat :=
  sumaDeExistencias / diasDelTrimestre

/-- [RIE 51.4] Muestreo autorizado por la oficina gestora: promedio de los días 1, 8, 15 y 23 de los
tres meses del trimestre. -/
def existenciasMediasPorMuestreo (dia1 dia8 dia15 dia23 : Nat) : Nat :=
  (dia1 + dia8 + dia15 + dia23) / 4

example : existenciasMediasTrimestrales 1800 90 = 20 := by decide
example : existenciasMediasPorMuestreo 10 20 30 40 = 25 := by decide

/-- [RIE 51.4] Estimación provisional de los periodos mensuales: un tercio del porcentaje trimestral. -/
def terceraParteDelPorcentajeTrimestral (p : PorcentajePerdidas) : PorcentajePerdidas :=
  p / 3

/-- [RIE 51.4] Los tres tercios de los meses no superan el porcentaje del trimestre. -/
theorem las_tres_partes_no_superan_el_trimestral (p : PorcentajePerdidas) :
    3 * terceraParteDelPorcentajeTrimestral p ≤ p := by
  unfold terceraParteDelPorcentajeTrimestral
  calc 3 * (p / 3) = p / 3 * 3 := Nat.mul_comm 3 (p / 3)
    _ ≤ p := Nat.div_mul_le_self p 3

example : terceraParteDelPorcentajeTrimestral 950 = 316 := by decide
example : 3 * terceraParteDelPorcentajeTrimestral 950 = 948 := by decide

/-- [RIE 52.5] Las diferencias en más que no excedan del 1 por 100 del saldo contable no se tienen en
cuenta. -/
def diferenciaEnMasNoSeTieneEnCuenta (saldoContable diferencia : Nat) : Prop :=
  diferencia * 100000 ≤ saldoContable * 1000

instance (saldoContable diferencia : Nat) :
    Decidable (diferenciaEnMasNoSeTieneEnCuenta saldoContable diferencia) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : diferenciaEnMasNoSeTieneEnCuenta 1000 10 := by decide
example : ¬ diferenciaEnMasNoSeTieneEnCuenta 1000 11 := by decide

/-- [RIE 52.5] Una diferencia del 1 por 100 justo no se tiene en cuenta y una mayor sí. -/
theorem la_tolerancia_del_uno_por_ciento_es_exacta :
    diferenciaEnMasNoSeTieneEnCuenta 2000 20 ∧ ¬ diferenciaEnMasNoSeTieneEnCuenta 2000 21 :=
  by decide

/-! ### Pérdidas en la circulación (art. 16) -/

/-- [RIE 16.A.5] El asiento de regularización se practica en cinco días naturales desde la presentación
de la notificación de recepción. -/
def AsientoDeRegularizacionEnPlazo (notificacion asiento : Dia) : Prop :=
  asiento ≤ notificacion + 5

instance (notificacion asiento : Dia) : Decidable (AsientoDeRegularizacionEnPlazo notificacion asiento) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [RIE 16.A.6] La prueba del caso fortuito o de fuerza mayor se presenta en cuatro meses desde la
expedición. -/
def PruebaDeLaPerdidaEnPlazo (cal : Calendario) (expedicion hoy : Dia) : Prop :=
  cal.DentroDeMeses expedicion hoy 4

instance (cal : Calendario) (expedicion hoy : Dia) :
    Decidable (PruebaDeLaPerdidaEnPlazo cal expedicion hoy) :=
  inferInstanceAs (Decidable (cal.DentroDeMeses expedicion hoy 4))

/-- [RIE 16.A.2] [RIE 16.A.7] Cantidad que se integra en la base por pérdidas en la circulación: el
exceso sobre el porcentaje reglamentario, salvo que se acredite el caso fortuito o la fuerza mayor. -/
def perdidaEnCirculacionSujeta (entrada perdida : Nat) (p : PorcentajePerdidas)
    (pruebaDeFuerzaMayor : Bool) : Nat :=
  if pruebaDeFuerzaMayor then 0 else cantidadSujetaPorExceso entrada perdida p

-- 1.000 litros con un 0,5 por 100: 5 litros admisibles; con 8 litros perdidos se sujetan 3.
example : perdidaEnCirculacionSujeta 1000 8 500 false = 3 := by decide
-- Con la prueba de la fuerza mayor no se sujeta nada.
example : perdidaEnCirculacionSujeta 1000 8 500 true = 0 := by decide

/-- [RIE 16.A.6] La prueba de la fuerza mayor deja la pérdida sin cantidad sujeta. -/
theorem la_fuerza_mayor_elimina_la_cantidad_sujeta (entrada perdida : Nat) (p : PorcentajePerdidas) :
    perdidaEnCirculacionSujeta entrada perdida p true = 0 := by
  unfold perdidaEnCirculacionSujeta
  rfl

/-! ### Procesos integrales (art. 1.12 y art. 72.B) -/

/-- [RIE 1.12] Porcentaje de un proceso integral: la suma ponderada de los porcentajes de los procesos
simples, truncada. -/
def porcentajeDelProcesoIntegralTruncado (p1 c1 p2 c2 : Nat) : PorcentajePerdidas :=
  (p1 * c1 + p2 * c2) / (c1 + c2)

/-- [RIE 1.12] El mismo porcentaje redondeado al entero más próximo, para la lectura alternativa de
`Criterios.laSumaPonderadaSeTruncaAlEnteroInferior`. -/
def porcentajeDelProcesoIntegralRedondeado (p1 c1 p2 c2 : Nat) : PorcentajePerdidas :=
  (p1 * c1 + p2 * c2 + (c1 + c2) / 2) / (c1 + c2)

/-- [RIE 1.12] Porcentaje de un proceso integral: la suma ponderada, truncada o redondeada según
`Criterios`. -/
def porcentajeDelProcesoIntegral (p1 c1 p2 c2 : Nat) (c : Criterios := {}) : PorcentajePerdidas :=
  if c.laSumaPonderadaSeTruncaAlEnteroInferior then
    porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2
  else porcentajeDelProcesoIntegralRedondeado p1 c1 p2 c2

/-- [RIE 1.12] Con dos procesos simples ordenados, el porcentaje del proceso integral queda entre los
dos. -/
theorem el_proceso_integral_truncado_queda_entre_dos (p1 c1 p2 c2 : Nat) (h : 0 < c1 + c2)
    (hle : p1 ≤ p2) :
    p1 ≤ porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2 ∧
      porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2 ≤ p2 := by
  have h1 : p1 * c2 ≤ p2 * c2 := Nat.mul_le_mul_right c2 hle
  have h2 : p1 * c1 ≤ p2 * c1 := Nat.mul_le_mul_right c1 hle
  constructor
  · unfold porcentajeDelProcesoIntegralTruncado
    rw [Nat.le_div_iff_mul_le h, Nat.mul_add]
    exact Nat.add_le_add_left h1 (p1 * c1)
  · unfold porcentajeDelProcesoIntegralTruncado
    rw [Nat.div_le_iff_le_mul h, Nat.mul_add]
    omega

/-- [RIE 1.12] El porcentaje de un proceso integral nunca sale del intervalo de los procesos simples. -/
theorem el_proceso_integral_queda_entre_los_simples (p1 c1 p2 c2 : Nat) (h : 0 < c1 + c2) :
    min p1 p2 ≤ porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2 ∧
      porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2 ≤ max p1 p2 := by
  rcases Nat.le_total p1 p2 with hle | hle
  · obtain ⟨bajo, alto⟩ := el_proceso_integral_truncado_queda_entre_dos p1 c1 p2 c2 h hle
    rw [Nat.min_eq_left hle, Nat.max_eq_right hle]
    exact ⟨bajo, alto⟩
  · obtain ⟨bajo, alto⟩ := el_proceso_integral_truncado_queda_entre_dos p2 c2 p1 c1 (by omega) hle
    have hcomm : porcentajeDelProcesoIntegralTruncado p2 c2 p1 c1
        = porcentajeDelProcesoIntegralTruncado p1 c1 p2 c2 := by
      unfold porcentajeDelProcesoIntegralTruncado
      rw [Nat.add_comm c2 c1, Nat.add_comm (p2 * c2) (p1 * c1)]
    rw [Nat.min_eq_right hle, Nat.max_eq_left hle, ← hcomm]
    exact ⟨bajo, alto⟩

-- 1 litro al 1,6 por 100 y 2 litros al 0,5 por 100 ponderan 866,67: truncado, 866.
example : porcentajeDelProcesoIntegral 1600 1 500 2 = 866 := by decide
-- Redondeado, 867.
example :
    porcentajeDelProcesoIntegral 1600 1 500 2 { laSumaPonderadaSeTruncaAlEnteroInferior := false } =
      867 := by decide
-- Una ponderación sin decimales da lo mismo por las dos vías: 1.600 y 500 al 50 por 100 son 1.050.
example : porcentajeDelProcesoIntegralTruncado 1600 1 500 1 = 1050 := by decide
example : porcentajeDelProcesoIntegralRedondeado 1600 1 500 1 = 1050 := by decide

/-- [RIE 72.B] Productos intermedios del art. 32 de la Ley: se aplican los porcentajes del vino y del
alcohol en proporción a las cantidades empleadas en su elaboración. -/
def porcentajeDeLosIntermediosDelArticulo32 (litrosDeVino litrosDeAlcohol : Nat)
    (c : Criterios := {}) : PorcentajePerdidas :=
  porcentajeDelProcesoIntegral (porcentajeVino false .almacenamiento) litrosDeVino
    (porcentajeAlcohol false .rectificacion) litrosDeAlcohol c

-- Con 2 litros de vino y 1 de alcohol: (500+500+3.000)/3 = 1.333,33, truncado 1.333.
example : porcentajeDeLosIntermediosDelArticulo32 2 1 = 1333 := by decide
-- Con la misma cantidad de cada uno: (500+3.000)/2 = 1.750.
example : porcentajeDeLosIntermediosDelArticulo32 1 1 = 1750 := by decide

/-- [RIE 72.B] La ponderación de los productos intermedios queda siempre entre los porcentajes del vino
y del alcohol. -/
theorem la_ponderacion_de_los_intermedios_queda_entre_el_vino_y_el_alcohol
    (litrosDeVino litrosDeAlcohol : Nat) (h : 0 < litrosDeVino + litrosDeAlcohol) :
    min (porcentajeVino false .almacenamiento) (porcentajeAlcohol false .rectificacion) ≤
        porcentajeDeLosIntermediosDelArticulo32 litrosDeVino litrosDeAlcohol ∧
      porcentajeDeLosIntermediosDelArticulo32 litrosDeVino litrosDeAlcohol ≤
        max (porcentajeVino false .almacenamiento) (porcentajeAlcohol false .rectificacion) :=
  el_proceso_integral_queda_entre_los_simples _ _ _ _ h


/-! ## Circulación intracomunitaria en régimen suspensivo (EMCS) -/

/-- [RIE 22.1] Supuestos de circulación de productos objeto de los impuestos especiales de fabricación. -/
inductive SupuestoDeCirculacion where
  /-- [RIE 22.1.a] Circulación en régimen suspensivo, interna e intracomunitaria. -/
  | suspensivoInternoOIntracomunitario
  /-- [RIE 22.1.b] Circulación interna con aplicación de un supuesto de exención. -/
  | internoConExencion
  /-- [RIE 22.1.c] Circulación interna con aplicación de un tipo impositivo reducido. -/
  | internoConTipoReducido
  /-- [RIE 22.2.a] Avituallamiento de combustibles y carburantes a aeronaves. -/
  | avituallamientoDeCombustiblesAAeronaves
  /-- [RIE 22.2.b] Hidrocarburos a tipo reducido vendidos por un detallista a un consumidor final. -/
  | hidrocarburosATipoReducidoVendidosPorDetallista
  /-- [RIE 22.2.c] Ventas en ruta. -/
  | ventasEnRuta
  /-- [RIE 22.2.d] Tarifa 2.ª con la exención del art. 51.1 de la Ley. -/
  | tarifa2ConExencion
  /-- [RIE 22.2.e] Gasóleo del epígrafe 1.4 trasladado por el consumidor final autorizado. -/
  | gasoleoBonificadoEnTrasladoDelConsumidorFinal
  /-- [RIE 22.2.f] Devolución a fábrica o depósito fiscal de productos almacenados para la
  exportación. -/
  | devolucionAFabricaParaExportacion
  /-- [RIE 22.2.g] Supuestos en que la oficina gestora autoriza otro documento. -/
  | autorizadoPorLaOficinaGestora
  /-- [RIE 22.3] Importaciones que se descargan por tuberías fijas en fábrica o depósito fiscal. -/
  | importacionPorTuberiaAFabricaODeposito
  deriving Repr, DecidableEq

/-- [RIE 22.1] [RIE 22.2] [RIE 22.3] ¿Exige el Reglamento documento administrativo electrónico? -/
def exigeDocumentoAdministrativoElectronico : SupuestoDeCirculacion → Bool
  | .suspensivoInternoOIntracomunitario => true
  | .internoConExencion => true
  | .internoConTipoReducido => true
  | .avituallamientoDeCombustiblesAAeronaves => false
  | .hidrocarburosATipoReducidoVendidosPorDetallista => false
  | .ventasEnRuta => false
  | .tarifa2ConExencion => false
  | .gasoleoBonificadoEnTrasladoDelConsumidorFinal => false
  | .devolucionAFabricaParaExportacion => false
  | .autorizadoPorLaOficinaGestora => false
  | .importacionPorTuberiaAFabricaODeposito => false

example :
    exigeDocumentoAdministrativoElectronico .suspensivoInternoOIntracomunitario = true := by decide
example : exigeDocumentoAdministrativoElectronico .internoConExencion = true := by decide
example : exigeDocumentoAdministrativoElectronico .ventasEnRuta = false := by decide
example : exigeDocumentoAdministrativoElectronico .importacionPorTuberiaAFabricaODeposito = false :=
  by decide

/-- [RIE 22.1] La circulación en régimen suspensivo exige documento administrativo electrónico, sea
interna o intracomunitaria. -/
theorem el_regimen_suspensivo_exige_documento_administrativo_electronico :
    exigeDocumentoAdministrativoElectronico .suspensivoInternoOIntracomunitario = true ∧
      exigeDocumentoAdministrativoElectronico .internoConTipoReducido = true := by decide

/-- [RIE 29.A.1.1.º] [RIE 29.B.1.a] El borrador del documento se presenta con una antelación no
superior a los siete días anteriores a la fecha de expedición. -/
def BorradorDentroDeLosSieteDias (presentacion expedicion : Dia) : Prop :=
  presentacion ≤ expedicion ∧ expedicion ≤ presentacion + 7

instance (presentacion expedicion : Dia) :
    Decidable (BorradorDentroDeLosSieteDias presentacion expedicion) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Presentado el día 10 para expedir el 17: justo siete días de antelación.
example : BorradorDentroDeLosSieteDias 10 17 := by decide
-- Presentado el 10 para expedir el 18: ocho días, fuera de plazo.
example : ¬ BorradorDentroDeLosSieteDias 10 18 := by decide

/-- [RIE 29.A.1.1.º] Un borrador presentado con más de siete días de antelación no vale. -/
theorem el_borrador_no_puede_adelantarse_mas_de_siete_dias (presentacion expedicion : Dia)
    (h : presentacion + 7 < expedicion) : ¬ BorradorDentroDeLosSieteDias presentacion expedicion := by
  rintro ⟨_, h2⟩
  exact absurd h2 (Nat.not_le.mpr h)

/-- [RIE 22] [RIE 29.A.1.2.º] Estado de una expedición: cuándo se presentó el borrador, cuándo se
expide, si la Agencia Tributaria asignó el código administrativo de referencia y si la copia acompaña a
los productos. -/
structure Expedicion where
  /-- Día de presentación del borrador del documento administrativo electrónico. -/
  presentacionDelBorrador : Dia
  /-- Fecha de expedición que figura en el documento. -/
  fechaDeExpedicion : Dia
  /-- ¿Se ha asignado el código administrativo de referencia? -/
  arcAsignado : Bool
  /-- ¿Acompaña a los productos una copia del documento o el código? -/
  acompanaLaCopia : Bool
  deriving Repr, DecidableEq

/-- [RIE 29.A.1.2.º] [RIE 29.B.1.b] La expedición está amparada si se asignó el código administrativo
de referencia, la copia acompaña a los productos y el borrador se presentó dentro de los siete días
anteriores. -/
def Expedicion.amparada (e : Expedicion) : Bool :=
  e.arcAsignado && e.acompanaLaCopia &&
    decide (BorradorDentroDeLosSieteDias e.presentacionDelBorrador e.fechaDeExpedicion)

-- Expedición completa: amparada.
example : (⟨10, 15, true, true⟩ : Expedicion).amparada = true := by decide
-- Sin copia a bordo no está amparada.
example : (⟨10, 15, true, false⟩ : Expedicion).amparada = false := by decide
-- Con el borrador presentado ocho días antes tampoco.
example : (⟨10, 18, true, true⟩ : Expedicion).amparada = false := by decide

/-- [RIE 28.2] La carencia del código administrativo de referencia no es subsanable: sin él la
circulación no queda amparada aunque se aporte después. -/
theorem la_carencia_de_arc_no_se_subsana (e : Expedicion) (h : e.arcAsignado = false) :
    e.amparada = false := by
  unfold Expedicion.amparada
  rw [h]
  rfl

/-- [RIE 31.A.1.a] [RIE 31.B.1.a] Notificación de recepción: tan pronto como se reciban los productos
y, en todo caso, dentro de los cinco días hábiles siguientes a la terminación de la circulación. -/
def NotificacionDeRecepcionEnPlazo (cal : Calendario) (finDeLaCirculacion notificacion : Dia) : Prop :=
  cal.DentroDeHabiles finDeLaCirculacion notificacion 5

instance (cal : Calendario) (finDeLaCirculacion notificacion : Dia) :
    Decidable (NotificacionDeRecepcionEnPlazo cal finDeLaCirculacion notificacion) :=
  inferInstanceAs (Decidable (cal.DentroDeHabiles finDeLaCirculacion notificacion 5))

/-- [RIE 31.A.1.a] [RIE 31.B.1.a] Días para notificar la recepción; `none` si la oficina gestora
autoriza la ampliación previa justificación, porque el texto no fija entonces un número. -/
def diasParaNotificarLaRecepcion (ampliacionAutorizada : Bool) : Option Nat :=
  if ampliacionAutorizada then none else some 5

-- Recepción el día 100 y notificación el 107: cinco días hábiles con fines de semana.
example : NotificacionDeRecepcionEnPlazo Calendario.conFinesDeSemana 100 107 := by decide
-- El día 108 ya es el sexto día hábil.
example : ¬ NotificacionDeRecepcionEnPlazo Calendario.conFinesDeSemana 100 108 := by decide
-- Con días naturales el quinto día es el 105.
example : NotificacionDeRecepcionEnPlazo Calendario.naturales 100 105 := by decide

/-- [RIE 31.A.1.a] [RIE 31.B.1.a] Notificar más tarde del quinto día hábil incumple el plazo. -/
theorem la_notificacion_tardia_incumple_el_plazo (cal : Calendario) (fin notificacion : Dia)
    (h : cal.habilesEntre fin notificacion > 5) :
    ¬ NotificacionDeRecepcionEnPlazo cal fin notificacion := by
  rintro ⟨_, hle⟩
  omega

example : diasParaNotificarLaRecepcion false = some 5 := by decide
example : diasParaNotificarLaRecepcion true = none := by decide

/-- [RIE 29.B.2.c] El ejemplar diligenciado se devuelve al expedidor en el plazo máximo de cinco días
desde la recepción. -/
def DevuelveElEjemplarEnPlazo (recepcion devolucion : Dia) : Prop :=
  devolucion ≤ recepcion + 5

instance (recepcion devolucion : Dia) : Decidable (DevuelveElEjemplarEnPlazo recepcion devolucion) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [RIE 29.B.2.c] La falta de recepción del ejemplar se comunica a la Agencia Tributaria en el plazo
máximo de un mes desde el envío de los productos. -/
def AvisoDeFaltaDeRecepcionEnPlazo (cal : Calendario) (envio aviso : Dia) : Prop :=
  cal.DentroDeMeses envio aviso 1

instance (cal : Calendario) (envio aviso : Dia) :
    Decidable (AvisoDeFaltaDeRecepcionEnPlazo cal envio aviso) :=
  inferInstanceAs (Decidable (cal.DentroDeMeses envio aviso 1))

example : DevuelveElEjemplarEnPlazo 100 105 := by decide
example : ¬ DevuelveElEjemplarEnPlazo 100 106 := by decide
-- Un mes con el calendario de 30 días por mes: hasta el día 130.
example : AvisoDeFaltaDeRecepcionEnPlazo Calendario.naturales 100 130 := by decide
example : ¬ AvisoDeFaltaDeRecepcionEnPlazo Calendario.naturales 100 131 := by decide

/-- [RIE 31.A.6.d] [RIE 33 bis.d] Meses de validez de la autorización de recepción: seis, prorrogables
por tres más. -/
def mesesDeValidezDeLaAutorizacion (prorrogada : Bool) : Nat :=
  if prorrogada then 9 else 6

/-- [RIE 31.A.6.d] [RIE 33 bis.d] ¿Está vigente la autorización de recepción en la fecha indicada? -/
def ValidezDeLaAutorizacionDeRecepcion (cal : Calendario) (prorrogada : Bool) (expedicion fecha : Dia) :
    Prop :=
  cal.DentroDeMeses expedicion fecha (mesesDeValidezDeLaAutorizacion prorrogada)

instance (cal : Calendario) (prorrogada : Bool) (expedicion fecha : Dia) :
    Decidable (ValidezDeLaAutorizacionDeRecepcion cal prorrogada expedicion fecha) :=
  inferInstanceAs
    (Decidable (cal.DentroDeMeses expedicion fecha (mesesDeValidezDeLaAutorizacion prorrogada)))

/-- [RIE 31.A.6.d] [RIE 33 bis.d] Transcurrida la validez y, en su caso, la prórroga sin cancelar la
garantía, se ejecuta la garantía prestada. -/
def SeEjecutaLaGarantia (cal : Calendario) (prorrogada cancelada : Bool) (expedicion fecha : Dia) :
    Bool :=
  !cancelada && !decide (ValidezDeLaAutorizacionDeRecepcion cal prorrogada expedicion fecha)

-- A los 180 días la autorización de seis meses sigue vigente.
example : ValidezDeLaAutorizacionDeRecepcion Calendario.naturales false 0 180 := by decide
-- A los 181 ya no, y la garantía se ejecuta si no se canceló.
example : SeEjecutaLaGarantia Calendario.naturales false false 0 181 = true := by decide
-- Con la prórroga de tres meses llega hasta el día 270.
example : ValidezDeLaAutorizacionDeRecepcion Calendario.naturales true 0 270 := by decide
example : ¬ ValidezDeLaAutorizacionDeRecepcion Calendario.naturales true 0 271 := by decide
-- Cancelada la garantía, no hay ejecución.
example : SeEjecutaLaGarantia Calendario.naturales false true 0 400 = false := by decide

/-- [RIE 31.A.6.d] La prórroga alarga la autorización tres meses: de seis a nueve. -/
theorem la_prorroga_alarga_la_autorizacion_tres_meses :
    mesesDeValidezDeLaAutorizacion true = mesesDeValidezDeLaAutorizacion false + 3 := by decide

/-- [RIE 31.A.6.d] Con la autorización cancelada nunca se ejecuta la garantía. -/
theorem la_garantia_cancelada_no_se_ejecuta (cal : Calendario) (prorrogada : Bool)
    (expedicion fecha : Dia) :
    SeEjecutaLaGarantia cal prorrogada true expedicion fecha = false := by
  unfold SeEjecutaLaGarantia
  rfl

/-- [RIE 17.3] Han transcurrido `meses` meses desde `desde` hasta `hasta`. -/
def TranscurridosMeses (cal : Calendario) (desde hasta : Dia) (meses : Nat) : Prop :=
  cal.masMeses desde meses ≤ hasta

instance (cal : Calendario) (desde hasta : Dia) (meses : Nat) :
    Decidable (TranscurridosMeses cal desde hasta meses) :=
  inferInstanceAs (Decidable (cal.masMeses desde meses ≤ hasta))

/-- [RIE 17.3] Si a los cuatro meses de la expedición no consta prueba de la regularidad de la
operación ni del lugar de la irregularidad, se entiende producida en el ámbito territorial interno. -/
def IrregularidadPresuntaEnElAmbitoInterno (cal : Calendario) (expedicion hoy : Dia)
    (prueba : Bool) : Prop :=
  TranscurridosMeses cal expedicion hoy 4 ∧ prueba = false

instance (cal : Calendario) (expedicion hoy : Dia) (prueba : Bool) :
    Decidable (IrregularidadPresuntaEnElAmbitoInterno cal expedicion hoy prueba) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Expedición el día 100: a los cuatro meses (120 días) sin prueba, la irregularidad es interna.
example : IrregularidadPresuntaEnElAmbitoInterno Calendario.naturales 100 220 false := by decide
-- Un día antes todavía no.
example : ¬ IrregularidadPresuntaEnElAmbitoInterno Calendario.naturales 100 219 false := by decide
-- Con prueba no hay presunción.
example : ¬ IrregularidadPresuntaEnElAmbitoInterno Calendario.naturales 100 220 true := by decide

/-- [RIE 17.3] La presunción de irregularidad interna exige que hayan pasado los cuatro meses. -/
theorem la_presuncion_de_irregularidad_interna_necesita_los_cuatro_meses (cal : Calendario)
    (expedicion hoy : Dia) (prueba : Bool) (h : ¬ TranscurridosMeses cal expedicion hoy 4) :
    ¬ IrregularidadPresuntaEnElAmbitoInterno cal expedicion hoy prueba := by
  intro hp
  exact h hp.1

/-- [RIE 17.4] [RIE 17.5] Tres años desde el comienzo de la circulación. -/
def DentroDeLosTresAnios (diasPorAnio : DiasPorAnio) (inicio hoy : Dia) : Prop :=
  hoy ≤ inicio + 3 * diasPorAnio

instance (diasPorAnio : DiasPorAnio) (inicio hoy : Dia) :
    Decidable (DentroDeLosTresAnios diasPorAnio inicio hoy) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [RIE 17.5] Presentada la prueba de la regularidad dentro de los tres años, procede devolver la
deuda ingresada por la presunción. -/
def procedeLaDevolucionTrasLaPrueba (diasPorAnio : DiasPorAnio) (inicio hoy : Dia) (prueba : Bool) :
    Bool :=
  prueba && decide (DentroDeLosTresAnios diasPorAnio inicio hoy)

-- Prueba al año y medio de una circulación: procede la devolución.
example : procedeLaDevolucionTrasLaPrueba 365 0 500 true = true := by decide
-- Prueba pasados tres años: ya no.
example : procedeLaDevolucionTrasLaPrueba 365 0 1096 true = false := by decide
-- Sin prueba no hay devolución.
example : procedeLaDevolucionTrasLaPrueba 365 0 500 false = false := by decide

/-- [RIE 17.5] Sin prueba de la regularidad no hay devolución, aunque esté dentro de los tres años. -/
theorem sin_prueba_no_hay_devolucion (diasPorAnio : DiasPorAnio) (inicio hoy : Dia) :
    procedeLaDevolucionTrasLaPrueba diasPorAnio inicio hoy false = false := by
  unfold procedeLaDevolucionTrasLaPrueba
  rfl

/-- [RIE 14.3] Días que pueden almacenarse los productos salidos en régimen suspensivo con destino a la
exportación en los lugares autorizados por la aduana sin perder el régimen. -/
def diasDeAlmacenamientoParaLaExportacion : Nat := 120

/-- [RIE 14.3] ¿Siguen los productos en régimen suspensivo? -/
def SigueEnRegimenSuspensivo (diasAlmacenados : Nat) : Prop :=
  diasAlmacenados ≤ diasDeAlmacenamientoParaLaExportacion

instance (diasAlmacenados : Nat) : Decidable (SigueEnRegimenSuspensivo diasAlmacenados) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [RIE 14.3] Vencido el plazo sin exportar ni devolver, la ultimación se comunica a la oficina gestora
en quince días naturales. -/
def ComunicacionDeLaUltimacionEnPlazo (vencimiento comunicacion : Dia) : Prop :=
  comunicacion ≤ vencimiento + 15

instance (vencimiento comunicacion : Dia) :
    Decidable (ComunicacionDeLaUltimacionEnPlazo vencimiento comunicacion) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : SigueEnRegimenSuspensivo 120 := by decide
example : ¬ SigueEnRegimenSuspensivo 121 := by decide
example : ComunicacionDeLaUltimacionEnPlazo 220 230 := by decide
example : ¬ ComunicacionDeLaUltimacionEnPlazo 220 236 := by decide

/-- [RIE 14.3] Pasados los ciento veinte días sin exportar, el régimen suspensivo queda ultimado y hay
que liquidar. -/
theorem pasado_el_plazo_de_exportacion_se_ultima_el_regimen (dias : Nat)
    (h : diasDeAlmacenamientoParaLaExportacion < dias) : ¬ SigueEnRegimenSuspensivo dias := by
  unfold SigueEnRegimenSuspensivo
  exact Nat.not_le.mpr h

/-! ## Periodos y plazos de liquidación (arts. 44, 140 y 147) -/

/-- [RIE 44.3] [RIE 140.3] [RIE 147.3] Periodos de liquidación del Reglamento. -/
inductive PeriodoDeLiquidacion where
  /-- Un mes natural. -/
  | mensual
  /-- Un trimestre natural. -/
  | trimestral
  /-- Un año natural. -/
  | anual
  deriving Repr, DecidableEq

/-- [RIE 44.3.a] [RIE 140.3] [RIE 147.3] El plazo de presentación es de veinte días naturales en los
tres periodos. -/
def diasDePlazoDePresentacion : PeriodoDeLiquidacion → Nat
  | .mensual => 20
  | .trimestral => 20
  | .anual => 20

/-- [RIE 44.3.a] Vencimiento de la autoliquidación: veinte días naturales desde el fin del periodo. -/
def vencimientoDeLaAutoliquidacion (finDelPeriodo : Dia) : Dia :=
  finDelPeriodo + 20

/-- [RIE 44.3.a] [RIE 140.3] [RIE 147.3] ¿Se presenta la autoliquidación dentro de plazo? -/
def PresentadaEnPlazo (finDelPeriodo presentacion : Dia) : Prop :=
  presentacion ≤ vencimientoDeLaAutoliquidacion finDelPeriodo

instance (finDelPeriodo presentacion : Dia) : Decidable (PresentadaEnPlazo finDelPeriodo presentacion) :=
  inferInstanceAs (Decidable (_ ≤ _))

-- Fin de mes el día 31: se presenta hasta el 20 del mes siguiente.
example : PresentadaEnPlazo 31 51 := by decide
example : ¬ PresentadaEnPlazo 31 52 := by decide

/-- [RIE 44.3.a] Presentar después del vencimiento es presentar fuera de plazo. -/
theorem presentar_despues_del_vencimiento_es_fuera_de_plazo (finDelPeriodo presentacion : Dia)
    (h : vencimientoDeLaAutoliquidacion finDelPeriodo < presentacion) :
    ¬ PresentadaEnPlazo finDelPeriodo presentacion := by
  unfold PresentadaEnPlazo
  exact Nat.not_le.mpr h

/-- [RIE 44.3.a] Impuestos especiales de fabricación cuyo periodo de liquidación fija el Reglamento. -/
inductive ImpuestoDeFabricacion where
  /-- Impuesto sobre Hidrocarburos. -/
  | hidrocarburos
  /-- Impuesto sobre las Labores del Tabaco. -/
  | laboresDelTabaco
  /-- Impuesto sobre los Líquidos para Cigarrillos Electrónicos. -/
  | liquidosParaCigarrillosElectronicos
  /-- Impuesto sobre el Alcohol y Bebidas Derivadas. -/
  | alcoholYBebidasDerivadas
  /-- Impuesto sobre Productos Intermedios. -/
  | productosIntermedios
  /-- Impuesto sobre la Cerveza. -/
  | cerveza
  /-- Impuesto sobre el Vino y Bebidas Fermentadas. -/
  | vinoYFermentadas
  deriving Repr, DecidableEq

/-- [RIE 44.3.a] Periodo de liquidación de los impuestos de fabricación. `none` en los cuatro impuestos
del alcohol: el art. 44.3, tras la Ley 7/2024, sólo fija el periodo mensual de la letra a) y la laguna
se deja sin cubrir (ver el docstring del módulo). -/
def periodoDeLiquidacion : ImpuestoDeFabricacion → Option PeriodoDeLiquidacion
  | .hidrocarburos => some .mensual
  | .laboresDelTabaco => some .mensual
  | .liquidosParaCigarrillosElectronicos => some .mensual
  | .alcoholYBebidasDerivadas => none
  | .productosIntermedios => none
  | .cerveza => none
  | .vinoYFermentadas => none

example : periodoDeLiquidacion .hidrocarburos = some .mensual := by decide
example : periodoDeLiquidacion .laboresDelTabaco = some .mensual := by decide
example : periodoDeLiquidacion .cerveza = none := by decide

/-- [RIE 44.3.a] Los hidrocarburos, las labores del tabaco y los líquidos liquidan por meses. -/
theorem hidrocarburos_tabaco_y_liquidos_liquidan_por_meses :
    periodoDeLiquidacion .hidrocarburos = some .mensual ∧
      periodoDeLiquidacion .laboresDelTabaco = some .mensual ∧
      periodoDeLiquidacion .liquidosParaCigarrillosElectronicos = some .mensual := by decide

/-- [RIE 140.3] Periodo de liquidación del Impuesto Especial sobre el Carbón: un trimestre natural. -/
def periodoDeLiquidacionDelCarbon : PeriodoDeLiquidacion := .trimestral

example : periodoDeLiquidacionDelCarbon = .trimestral := by decide
example : diasDePlazoDePresentacion periodoDeLiquidacionDelCarbon = 20 := by decide

/-- [RIE 147.3] Periodo de liquidación del IVA del contribuyente, que el Reglamento toma como
referencia para la electricidad. -/
inductive PeriodoDeIVA where
  /-- Periodo mensual. -/
  | mensual
  /-- Periodo trimestral. -/
  | trimestral
  deriving Repr, DecidableEq

/-- [LIVA 121] Umbral de volumen de operaciones del periodo mensual del IVA: 6.010.121,04 euros. -/
def umbralMensualDeIVA : Centimos := 601012104

/-- [RIE 147.3] Periodo del IVA por volumen de operaciones: mensual si se supera el umbral. -/
def periodoDeIVAPorVolumen (volumenDeOperaciones : Centimos) : PeriodoDeIVA :=
  if umbralMensualDeIVA < volumenDeOperaciones then .mensual else .trimestral

/-- [RIE 147.3] Periodo de liquidación de la electricidad: el del IVA, trimestral salvo que aquél sea
mensual. -/
def periodoDeLiquidacionDeLaElectricidad : PeriodoDeIVA → PeriodoDeLiquidacion
  | .mensual => .mensual
  | .trimestral => .trimestral

-- 6.010.121,04 euros justos no superan el umbral: trimestral.
example : periodoDeIVAPorVolumen (eurosC 6010121 4) = .trimestral := by decide
-- Un céntimo más: mensual.
example : periodoDeIVAPorVolumen (eurosC 6010121 5) = .mensual := by decide
-- Y con él, la electricidad pasa a mensual.
example :
    periodoDeLiquidacionDeLaElectricidad (periodoDeIVAPorVolumen (eurosC 6010121 5)) = .mensual :=
  by decide
example :
    periodoDeLiquidacionDeLaElectricidad (periodoDeIVAPorVolumen (eurosC 1000000 0)) = .trimestral :=
  by decide

/-- [RIE 147.3] Por debajo del umbral del IVA la electricidad liquida por trimestres y por encima por
meses. -/
theorem la_electricidad_sigue_el_periodo_del_IVA (volumen : Centimos) :
    (periodoDeIVAPorVolumen volumen = .mensual →
        periodoDeLiquidacionDeLaElectricidad (periodoDeIVAPorVolumen volumen) = .mensual) ∧
      (periodoDeIVAPorVolumen volumen = .trimestral →
        periodoDeLiquidacionDeLaElectricidad (periodoDeIVAPorVolumen volumen) = .trimestral) := by
  constructor
  · intro h
    rw [h]
    rfl
  · intro h
    rw [h]
    rfl

/-- [RIE 147.3] Los contribuyentes del art. 96.3 de la Ley liquidan por año natural, con autoliquidación
en los veinte primeros días naturales de abril. -/
def periodoDeLosContribuyentesDelArticulo96Tres : PeriodoDeLiquidacion := .anual

example : periodoDeLosContribuyentesDelArticulo96Tres = .anual := by decide
example : diasDePlazoDePresentacion periodoDeLosContribuyentesDelArticulo96Tres = 20 := by decide

/-- [RIE 44.1] Obligados a autoliquidar. -/
inductive ObligadoALiquidar where
  /-- Depositario autorizado. -/
  | depositarioAutorizado
  /-- Contribuyente. -/
  | contribuyente
  /-- Sustituto del contribuyente, como en el gas natural. -/
  | sustitutoDelContribuyente
  deriving Repr, DecidableEq

/-- [RIE 44.1] El depositario autorizado y, en el gas natural, el sustituto del contribuyente declaran
aunque la cuota sea cero; el contribuyente, no. Párrafo 2.º del apartado 1. -/
def debeAutoliquidarSinCuota : ObligadoALiquidar → Bool
  | .depositarioAutorizado => true
  | .contribuyente => false
  | .sustitutoDelContribuyente => true

example : debeAutoliquidarSinCuota .depositarioAutorizado = true := by decide
example : debeAutoliquidarSinCuota .contribuyente = false := by decide
example : debeAutoliquidarSinCuota .sustitutoDelContribuyente = true := by decide

/-- [RIE 44.1] El depositario autorizado autoliquida incluso en los periodos con cuota cero. -/
theorem el_depositario_autorizado_declara_incluso_a_cero :
    debeAutoliquidarSinCuota .depositarioAutorizado = true := by decide

/-- [RIE 44.1] En el gas natural la obligación de declarar a cero es de quien es sujeto pasivo como
sustituto del contribuyente, no del contribuyente sustituido. -/
theorem el_sustituto_del_contribuyente_declara_incluso_a_cero :
    debeAutoliquidarSinCuota .sustitutoDelContribuyente = true ∧
      debeAutoliquidarSinCuota .contribuyente = false := by decide

/-- [RIE 44.1] Si dentro del periodo cambian los tipos, se presenta una autoliquidación por cada tramo
de tipo distinto. -/
def autoliquidacionesPorCambioDeTipos (tramosConTipoDistinto : Nat) : Nat :=
  max 1 tramosConTipoDistinto

example : autoliquidacionesPorCambioDeTipos 0 = 1 := by decide
example : autoliquidacionesPorCambioDeTipos 3 = 3 := by decide

/-- [RIE 44.1] Nunca hay menos de una autoliquidación por periodo. -/
theorem siempre_hay_al_menos_una_autoliquidacion (tramos : Nat) :
    1 ≤ autoliquidacionesPorCambioDeTipos tramos := by
  unfold autoliquidacionesPorCambioDeTipos
  exact Nat.le_max_left 1 tramos

/-- [RIE 44.5] La declaración comprende las operaciones de cada establecimiento en cada mes o trimestre
natural, según el caso. -/
def declaracionesPorEstablecimientoYPeriodo (establecimientos periodos : Nat) : Nat :=
  establecimientos * periodos

example : declaracionesPorEstablecimientoYPeriodo 3 12 = 36 := by decide

/-! ## Devoluciones (arts. 6 a 10 y 106) -/

/-- [RIE 6.1] [RIE 6.2] Cuota que se devuelve: la soportada y, si no es determinable, la que resulte del
tipo vigente tres meses antes de la operación. -/
def cuotaADevolver (cuotasSoportadas cuotaConElTipoDeTresMesesAntes : Centimos)
    (determinable : Bool) : Centimos :=
  if determinable then cuotasSoportadas else cuotaConElTipoDeTresMesesAntes

-- Determinables, se devuelven las 1.210 euros soportadas.
example : cuotaADevolver (eurosC 1210 0) (euros 1200) true = euros 1210 := by decide
-- No determinables, se devuelven las 1.200 euros del tipo de tres meses antes.
example : cuotaADevolver (eurosC 1210 0) (euros 1200) false = euros 1200 := by decide

/-- [RIE 6.2] Cuando la cuota no es determinable se toma el tipo vigente tres meses antes y no el de la
fecha de la operación. -/
theorem la_cuota_no_determinable_usa_el_tipo_de_tres_meses_antes (soportadas sustitutiva : Centimos) :
    cuotaADevolver soportadas sustitutiva false = sustitutiva := by
  unfold cuotaADevolver
  rfl

/-- [RIE 6.3] Plazo de cuatro años para que la liquidación provisional de la devolución se convierta en
definitiva si la Inspección no la comprueba. -/
def liquidacionDeLaDevolucionEsDefinitiva (diasPorAnio : DiasPorAnio) (fechaDeLaOperacion hoy : Dia)
    (comprobada : Bool) : Bool :=
  comprobada || decide (fechaDeLaOperacion + 4 * diasPorAnio ≤ hoy)

-- Sin comprobación, a los cuatro años la liquidación provisional es definitiva.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 1460 false = true := by decide
-- Un día antes todavía no.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 1459 false = false := by decide
-- Comprobada por la Inspección, lo es desde luego.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 100 true = true := by decide

/-- [RIE 6.3] La comprobación de la Inspección convierte en definitiva la liquidación provisional antes
del plazo de cuatro años. -/
theorem la_comprobacion_adelanta_la_liquidacion_definitiva (diasPorAnio : DiasPorAnio)
    (fecha hoy : Dia) :
    liquidacionDeLaDevolucionEsDefinitiva diasPorAnio fecha hoy true = true := by
  unfold liquidacionDeLaDevolucionEsDefinitiva
  rfl

/-- [RIE 6.7] [RIE 6.8] Procedimientos de devolución con plazo máximo de resolución propio. -/
inductive ProcedimientoDeDevolucion where
  /-- [RIE 6.7.a] Suministros de carburantes en las relaciones internacionales. -/
  | suministroDeCarburantes
  /-- [RIE 6.7.b] Devoluciones por exportación. -/
  | exportacion
  /-- [RIE 6.7.c] Envíos al ámbito territorial de la Unión no interno. -/
  | envioAlAmbitoComunitarioNoInterno
  /-- [RIE 6.7.d] Devoluciones por utilización del alcohol en ciertos procesos. -/
  | alcoholEnProcesosIndustriales
  /-- [RIE 6.7.e] Devoluciones por utilización de hidrocarburos en ciertos usos. -/
  | hidrocarburosEnCiertosUsos
  /-- [RIE 6.7.f] Reciclado o destrucción de labores del tabaco. -/
  | recicladoODestruccionDeTabaco
  /-- [RIE 6.8] Reenvío de productos a fábrica o depósito fiscal. -/
  | reenvioAFabricaODepositoFiscal
  /-- [RIE 6.8] Determinación del importe de la cuota que procede devolver. -/
  | determinacionDelImporteDeLaCuota
  /-- [RIE 6.8] Pago del importe al solicitante por el depositario autorizado. -/
  | pagoDelImporteAlSolicitante
  deriving Repr, DecidableEq

/-- [RIE 6.7] [RIE 6.8] Plazo máximo de resolución: seis meses en los procedimientos del apartado 7 y en
la determinación del importe, siete días para autorizar el reenvío y un mes para hacer efectivo el
importe. -/
def plazoDeResolucion : ProcedimientoDeDevolucion → Plazo
  | .suministroDeCarburantes => Plazo.meses 6
  | .exportacion => Plazo.meses 6
  | .envioAlAmbitoComunitarioNoInterno => Plazo.meses 6
  | .alcoholEnProcesosIndustriales => Plazo.meses 6
  | .hidrocarburosEnCiertosUsos => Plazo.meses 6
  | .recicladoODestruccionDeTabaco => Plazo.meses 6
  | .reenvioAFabricaODepositoFiscal => Plazo.dias 7
  | .determinacionDelImporteDeLaCuota => Plazo.meses 6
  | .pagoDelImporteAlSolicitante => Plazo.meses 1

/-- [RIE 6.7] [RIE 6.8] Qué se entiende cuando no recae resolución expresa en el plazo. -/
inductive SentidoDelSilencio where
  /-- Se entiende estimada. -/
  | estimada
  /-- Se entiende desestimada. -/
  | desestimada
  /-- Se entiende que el importe es el de los datos consignados por el interesado. -/
  | elImporteDeLosDatosDelInteresado
  deriving Repr, DecidableEq

/-- [RIE 6.7] [RIE 6.8] Sentido del silencio de la Administración en cada procedimiento; `none` = el
texto no le atribuye ninguno, como al mes que el depositario autorizado receptor tiene para hacer
efectivo el importe de la devolución ([RIE 6.8], párrafo 3.º). -/
def sentidoDelSilencio : ProcedimientoDeDevolucion → Option SentidoDelSilencio
  | .suministroDeCarburantes => some .desestimada
  | .exportacion => some .desestimada
  | .envioAlAmbitoComunitarioNoInterno => some .desestimada
  | .alcoholEnProcesosIndustriales => some .desestimada
  | .hidrocarburosEnCiertosUsos => some .desestimada
  | .recicladoODestruccionDeTabaco => some .desestimada
  | .reenvioAFabricaODepositoFiscal => some .estimada
  | .determinacionDelImporteDeLaCuota => some .elImporteDeLosDatosDelInteresado
  | .pagoDelImporteAlSolicitante => none

example : sentidoDelSilencio .exportacion = some .desestimada := by decide
example : sentidoDelSilencio .reenvioAFabricaODepositoFiscal = some .estimada := by decide
example : sentidoDelSilencio .pagoDelImporteAlSolicitante = none := by decide
example : plazoDeResolucion .reenvioAFabricaODepositoFiscal = Plazo.dias 7 := by decide

/-- [RIE 6.7] El silencio de seis meses en la devolución por exportación la deja desestimada. -/
theorem el_silencio_deniega_la_devolucion_por_exportacion :
    sentidoDelSilencio .exportacion = some .desestimada := by decide

/-- [RIE 6.8] El silencio de siete días en el reenvío a fábrica lo entiende autorizado. -/
theorem el_reenvio_se_entiende_autorizado_por_silencio :
    sentidoDelSilencio .reenvioAFabricaODepositoFiscal = some .estimada := by decide

/-- [RIE 6.8] El mes del depositario autorizado para pagar no tiene silencio: el texto no dice qué
ocurre si vence sin hacer efectivo el importe, a diferencia de los plazos del apartado 7. -/
theorem el_pago_al_solicitante_no_tiene_silencio_previsto :
    sentidoDelSilencio .pagoDelImporteAlSolicitante = none := by decide

/-- [RIE 6.8] El plazo para autorizar el reenvío es de siete días y el de resolver la devolución por
exportación de seis meses. -/
theorem los_plazos_del_reenvio_y_de_la_devolucion_por_exportacion :
    plazoDeResolucion .reenvioAFabricaODepositoFiscal = Plazo.dias 7 ∧
      plazoDeResolucion .exportacion = Plazo.meses 6 := by decide

/-- [RIE 6.8] Si no se determina el importe en seis meses, se toma el de los datos del interesado. -/
theorem la_determinacion_del_importe_por_silencio_toma_los_datos_del_interesado :
    sentidoDelSilencio .determinacionDelImporteDeLaCuota = some .elImporteDeLosDatosDelInteresado :=
  by decide

/-- [RIE 7.2] Preceptos de la Ley que ya disponen la devolución de las cuotas y que, por tanto, no
pueden incluirse en la solicitud de devolución por exportación. -/
inductive PreceptoQueYaDisponeLaDevolucion where
  /-- Art. 22 de la Ley. -/
  | articulo22
  /-- Art. 43 de la Ley. -/
  | articulo43
  /-- Art. 52.a) de la Ley. -/
  | articulo52A
  deriving Repr, DecidableEq

/-- [RIE 7.2] ¿Puede incluirse en la solicitud de devolución por exportación una cuota cuya devolución
ya está dispuesta por alguno de esos preceptos? -/
def admiteLaSolicitud (p : Option PreceptoQueYaDisponeLaDevolucion) : Bool :=
  p.isNone

example : admiteLaSolicitud none = true := by decide
example : admiteLaSolicitud (some .articulo22) = false := by decide

/-- [RIE 7.2] Las cuotas ya devueltas por los arts. 22, 43 y 52.a) de la Ley no entran en la solicitud
de exportación. -/
theorem las_cuotas_ya_devueltas_por_la_ley_no_entran_en_la_solicitud :
    admiteLaSolicitud (some .articulo43) = false ∧ admiteLaSolicitud (some .articulo52A) = false :=
  by decide

/-- [RIE 7.1] Agrupación mensual de las exportaciones: la solicitud se presenta en los siete primeros
días del mes siguiente. -/
def AgrupacionDeExportacionesEnPlazo (finDelMes presentacion : Dia) : Prop :=
  finDelMes ≤ presentacion ∧ presentacion ≤ finDelMes + 7

instance (finDelMes presentacion : Dia) :
    Decidable (AgrupacionDeExportacionesEnPlazo finDelMes presentacion) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Fin de mes el día 31: la solicitud se presenta entre el 32 y el 38.
example : AgrupacionDeExportacionesEnPlazo 31 38 := by decide
example : ¬ AgrupacionDeExportacionesEnPlazo 31 39 := by decide
-- Y no antes del fin de mes.
example : ¬ AgrupacionDeExportacionesEnPlazo 31 30 := by decide

/-- [RIE 7.1] La agrupación mensual no admite presentar la solicitud pasados los siete primeros días del
mes siguiente. -/
theorem la_agrupacion_de_exportaciones_vence_el_dia_siete (finDelMes presentacion : Dia)
    (h : finDelMes + 7 < presentacion) : ¬ AgrupacionDeExportacionesEnPlazo finDelMes presentacion := by
  rintro ⟨_, h2⟩
  exact absurd h2 (Nat.not_le.mpr h)

/-- [RIE 9.5] Solicitud trimestral de las devoluciones por envíos garantizados: dentro de los veinte
primeros días del mes siguiente al trimestre. -/
def SolicitudTrimestralEnPlazo (finDelTrimestre presentacion : Dia) : Prop :=
  finDelTrimestre ≤ presentacion ∧ presentacion ≤ finDelTrimestre + 20

instance (finDelTrimestre presentacion : Dia) :
    Decidable (SolicitudTrimestralEnPlazo finDelTrimestre presentacion) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : SolicitudTrimestralEnPlazo 90 110 := by decide
example : ¬ SolicitudTrimestralEnPlazo 90 111 := by decide

/-- [RIE 9.7] [RIE 106.3.d] Documentos y registros de las devoluciones se conservan cuatro años a
disposición de la oficina gestora y de la inspección. -/
def aniosDeConservacionDeLaDocumentacion : Nat := 4

example : aniosDeConservacionDeLaDocumentacion = 4 := by decide

/-- [RIE 106.2] Datos del suministro de gasóleo con aplicación del tipo reducido del epígrafe 1.4
(«gasóleo bonificado»). -/
structure SuministroDeGasoleoBonificado where
  /-- ¿Está el receptor inscrito o autorizado como almacén fiscal, detallista o consumidor final? -/
  receptorAutorizado : Bool
  /-- ¿Acredita el consumidor final su condición con la declaración suscrita al efecto? -/
  declaracionDeConsumidorFinal : Bool
  /-- ¿Se paga con tarjeta-gasóleo bonificado o cheque-gasóleo bonificado? -/
  pagoConTarjetaOCheque : Bool
  /-- ¿La tarjeta está expedida a nombre del solicitante de la devolución? ([RIE 106.3.c]) -/
  tarjetaANombreDelSolicitante : Bool
  deriving Repr, DecidableEq

/-- [RIE 106.2] [RIE 106.3.c] [RIE 106.4] Procede el suministro de gasóleo bonificado si el receptor
está autorizado, acredita su condición y paga con tarjeta o cheque-gasóleo bonificado. -/
def procedeElSuministro (s : SuministroDeGasoleoBonificado) : Bool :=
  s.receptorAutorizado && s.declaracionDeConsumidorFinal && s.pagoConTarjetaOCheque

/-- [RIE 106.3.c] La devolución del gasóleo agrícola del art. 52 ter de la Ley exige que la
tarjeta-gasóleo bonificado esté expedida a nombre del solicitante. -/
def procedeDevolucionDelGasoleoAgricola (s : SuministroDeGasoleoBonificado) : Bool :=
  procedeElSuministro s && s.tarjetaANombreDelSolicitante

/-- [RIE 106.3.c] [LIE 52 ter] Devolución del gasóleo agrícola con los requisitos del Reglamento: el
importe es el de la Ley (63,71 euros por 1.000 litros) y se anula si no procede. -/
def devolucionDelGasoleoAgricolaConRequisitos (s : SuministroDeGasoleoBonificado)
    (milesDeLitros : Nat) : Centimos :=
  if procedeDevolucionDelGasoleoAgricola s then devolucionDelGasoleoAgricola milesDeLitros else 0

/-- [RIE 106] Suministro completo y conforme. -/
def suministroConforme : SuministroDeGasoleoBonificado :=
  ⟨true, true, true, true⟩

-- 100.000 litros con el suministro conforme: 6.371 euros.
example : devolucionDelGasoleoAgricolaConRequisitos suministroConforme 100 = euros 6371 := by decide
-- Sin tarjeta a nombre del solicitante, nada.
example :
    devolucionDelGasoleoAgricolaConRequisitos ⟨true, true, true, false⟩ 100 = 0 := by decide
-- Sin pago con tarjeta o cheque bonificado tampoco procede el suministro.
example : procedeElSuministro ⟨true, true, false, true⟩ = false := by decide
-- Sin declaración de consumidor final tampoco.
example : procedeElSuministro ⟨true, false, true, true⟩ = false := by decide

/-- [RIE 106.3.c] Sin tarjeta expedida a nombre del solicitante no hay devolución del gasóleo agrícola,
aunque consten el volumen y los demás requisitos. -/
theorem sin_tarjeta_a_nombre_del_solicitante_no_hay_devolucion_agricola
    (s : SuministroDeGasoleoBonificado) (milesDeLitros : Nat)
    (h : s.tarjetaANombreDelSolicitante = false) :
    devolucionDelGasoleoAgricolaConRequisitos s milesDeLitros = 0 := by
  unfold devolucionDelGasoleoAgricolaConRequisitos procedeDevolucionDelGasoleoAgricola
  simp [h]

/-- [RIE 106.3.c] Sin pago mediante tarjeta o cheque-gasóleo bonificado no procede el suministro con el
tipo reducido. -/
theorem sin_pago_con_tarjeta_no_procede_el_gasoleo_bonificado (s : SuministroDeGasoleoBonificado)
    (h : s.pagoConTarjetaOCheque = false) : procedeElSuministro s = false := by
  unfold procedeElSuministro
  simp [h]

/-- [RIE 6.1] [LIE 52 bis.6] Devolución parcial del gasóleo de uso profesional: el importe es el de la
Ley, pero sólo se reconoce si la solicitud se presenta en plazo (arts. 6 y 7 del Reglamento) y la cuota
es determinable. -/
def devolucionDelGasoleoDeUsoProfesional (v : VehiculoDeGasoleoProfesional) (milesDeLitros : Nat)
    (solicitudEnPlazo : Bool) (tipoCeroTemporal : Bool := true) : Centimos :=
  if solicitudEnPlazo then devolucionDelGasoleoProfesional v milesDeLitros tipoCeroTemporal else 0

-- 20.000 litros de un camión con la solicitud en plazo: 500 euros con el tipo de la Ley.
example :
    devolucionDelGasoleoDeUsoProfesional .mercancias 20 true (tipoCeroTemporal := false) = euros 500 :=
  by decide
-- Sin solicitud en plazo, nada.
example :
    devolucionDelGasoleoDeUsoProfesional .mercancias 20 false (tipoCeroTemporal := false) = 0 :=
  by decide
-- El tope anual de la Ley sigue cortando: 60.000 litros devuelven lo mismo que 50.000.
example :
    devolucionDelGasoleoDeUsoProfesional .mercancias 60 true (tipoCeroTemporal := false) =
      devolucionDelGasoleoDeUsoProfesional .mercancias 50 true (tipoCeroTemporal := false) :=
  by decide

/-- [RIE 7.1] La devolución del gasóleo de uso profesional se anula si la solicitud no se presenta en
plazo, aunque el volumen esté acreditado. -/
theorem sin_solicitud_en_plazo_no_hay_devolucion_del_gasoleo_profesional
    (v : VehiculoDeGasoleoProfesional) (milesDeLitros : Nat) (tipoCeroTemporal : Bool) :
    devolucionDelGasoleoDeUsoProfesional v milesDeLitros false tipoCeroTemporal = 0 := by
  unfold devolucionDelGasoleoDeUsoProfesional
  rfl

/-- [RIE 106.3.d] Los asientos de cargo del registro del detallista se efectúan dentro de las
veinticuatro horas siguientes a la recepción del gasóleo. -/
def horasParaElAsientoDeCargo : Nat := 24

/-- [RIE 106.3.d] El asiento de cargo está en plazo si se practica dentro de las veinticuatro horas. -/
def AsientoDeCargoEnPlazo (_recepcion asientoEnHoras : Nat) : Prop :=
  asientoEnHoras ≤ horasParaElAsientoDeCargo

instance (recepcion asientoEnHoras : Nat) :
    Decidable (AsientoDeCargoEnPlazo recepcion asientoEnHoras) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : AsientoDeCargoEnPlazo 100 24 := by decide
example : ¬ AsientoDeCargoEnPlazo 100 25 := by decide

/-- [RIE 107.2] [RIE 107.3] Las entidades emisoras de tarjetas y las de crédito presentan su relación
trimestral hasta el día 20 del mes siguiente a la terminación del trimestre. -/
def plazoDeLaRelacionDeTarjetas (finDelTrimestre : Dia) : Dia :=
  finDelTrimestre + 20

example : plazoDeLaRelacionDeTarjetas 90 = 110 := by decide

/-- [RIE 107.2] Si el trimestre termina el último día del mes, el día 20 del mes siguiente son veinte
días después. -/
theorem el_plazo_de_la_relacion_cae_el_dia_veinte_del_mes_siguiente :
    plazoDeLaRelacionDeTarjetas 31 = 51 ∧ plazoDeLaRelacionDeTarjetas 90 = 110 := by decide

/-- [RIE 44 bis.4.b] Plazo para efectuar la devolución solicitada con una autoliquidación
rectificativa: seis meses desde el fin del plazo reglamentario de presentación o desde la presentación.
-/
def mesesParaEfectuarLaDevolucionDeLaRectificativa : Nat := 6

example : mesesParaEfectuarLaDevolucionDeLaRectificativa = 6 := by decide

end LeyEspanola.ImpuestosEspeciales.Reglamento
