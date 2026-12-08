import LeyEspanola.IRPF.Tipos

/-!
# Rendimientos del trabajo (arts. 17 a 20 y disposición adicional 53.ª LIRPF)

Sección 1.ª del Capítulo II del Título III y disposición adicional quincuagésima tercera de la
Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas, según el texto
consolidado del BOE (`fuentes/es/BOE-A-2006-20764.md`, última actualización 25/11/2026). El art. 20
está en la redacción del art. 3.1 del Real Decreto-ley 4/2024, de 26 de junio, con efectos desde el
1 de enero de 2024 (cifras verificadas en el texto consolidado, no de memoria).

Se formaliza:
* qué es rendimiento íntegro del trabajo y qué rentas lo son «en todo caso», con la enumeración
  completa de las clases de los apartados 1 y 2 ([LIRPF 17.1], [LIRPF 17.2]);
* cuándo una renta de los párrafos c) y d) del art. 17.2 o de las relaciones laborales especiales de
  artistas y de agentes comerciales se recalifica como actividad económica ([LIRPF 17.3]);
* la imputación fiscal obligatoria de las primas de seguros colectivos, con sus umbrales de 50 y
  100.000 euros ([LIRPF 17.1.f]);
* la exclusión de los gastos de viaje de los cargos públicos ([LIRPF 17.2.b]) y las reglas de
  integración de prestaciones de mutualidades de previsión social y de planes de previsión social
  empresarial ([LIRPF 17.2.a]);
* el tratamiento de las dietas y asignaciones para gastos de viaje, con el límite reglamentario de
  manutención y la regla de los nueve meses ([LIRPF 17.1.d]);
* la reducción del 30 % por rendimientos irregulares: período de generación superior a dos años o
  irregularidad notoria, imputación en un único período, límite de 300.000 euros, regla de los cinco
  períodos impositivos anteriores con la excepción de los despidos y escala de reducción del límite
  entre 700.000,01 y 1.000.000 de euros ([LIRPF 18.1], [LIRPF 18.2]);
* la reducción del 30 % de las prestaciones del art. 17.2.a) 1.ª y 2.ª percibidas en forma de capital
  ([LIRPF 18.3]) y la exclusión de las contribuciones empresariales imputadas ([LIRPF 18.4]);
* los gastos deducibles del art. 19.2 con sus topes —cotizaciones, derechos pasivos, colegios de
  huérfanos, sindicatos y colegios profesionales, defensa jurídica, otros gastos de 2.000 euros y sus
  incrementos— y el límite de la letra f) ([LIRPF 19.1], [LIRPF 19.2]);
* la reducción por obtención de rendimientos del trabajo y la prohibición de saldo negativo
  ([LIRPF 20]);
* la integración al 50 % de los rendimientos obtenidos por la gestión de fondos vinculados al
  emprendimiento ([LIRPF DA53]).

Simplificaciones:
* Los porcentajes se aplican en céntimos con división entera truncada, igual que en
  `LeyEspanola.IRPF.Tipos`; la diferencia de un céntimo respecto al redondeo al céntimo más próximo
  no altera ningún umbral.
  Caso: el 30 % de 33,33 euros (3.333 céntimos) da `999` céntimos truncando, frente a `1000` con
  redondeo simétrico; en ambos casos la reducción es menor que el rendimiento y el neto sigue siendo
  positivo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo) y la convención documentada en `LeyEspanola/IRPF/Tipos.lean`.
* La regla de los cinco períodos impositivos anteriores del art. 18.2 se recibe como un dato: el
  campo `aplicadaReduccionEnCincoAniosAnteriores` significa que el contribuyente obtuvo, en alguno de
  los cinco períodos anteriores, otros rendimientos con período de generación superior a dos años a
  los que aplicó esta reducción. El modelo comprueba la consecuencia (no hay reducción) pero no
  reconstruye el historial.
  Caso: un directivo cobra en 2026 un bonus trienal de 50.000 euros y en 2024 aplicó la reducción a
  otro bonus trienal: con el dato a `true` la reducción es cero; con `false`, 15.000 euros.
  Fuente: LIRPF art. 18.2, párrafo 3.º (texto consolidado BOE-A-2006-20764).
* La «parte que corresponda a los fines esenciales» de las cuotas colegiales del art. 19.2.d) se toma
  como el importe declarado de la cuota: el texto no da una regla de reparto y el Reglamento fija
  solo el tope de 500 euros.
  Caso: una cuota colegial de 700 euros con colegiación obligatoria deduce 500 euros, cualquiera que
  sea el desglose entre fines esenciales y resto.
  Fuente: LIRPF art. 19.2.d y Real Decreto 439/2007 (RIRPF), art. 10, 500 euros anuales
  (`fuentes/es/BOE-A-2007-6820.md`).
* El límite del art. 18.2 se calcula sobre la cuantía agregada del rendimiento y de los demás
  rendimientos del mismo grupo de sociedades, pero el modelo no reparte ese límite entre varios
  rendimientos del grupo; lo aplica al rendimiento que se está calculando.
  Caso: dos rendimientos de 600.000 euros cada uno procedentes de dos empresas del mismo grupo dan
  una cuantía agregada de 1.200.000 euros, de modo que el límite es cero para el rendimiento
  calculado.
  Fuente: LIRPF art. 18.2, párrafo 7.º, con la remisión al art. 42 del Código de Comercio.

Interpretaciones:
* El art. 18.2, párrafo 5.º, reduce el límite de 300.000 euros solo para los rendimientos que
  «deriven de la extinción de la relación laboral, común o especial, o de la relación mercantil a que
  se refiere el artículo 17.2 e)»; los demás rendimientos con período de generación superior a dos
  años conservan el límite de 300.000 euros aunque superen 700.000 euros.
  Caso: un bonus trienal de 1.500.000 euros de un directivo no cesado tributa con reducción sobre
  300.000 euros (90.000 euros de reducción); la misma cuantía como indemnización por despido no
  admite reducción alguna.
  Fuente: LIRPF art. 18.2, párrafos 4.º a 6.º (texto consolidado BOE-A-2006-20764).
* La reducción del art. 20 se resta del rendimiento neto del art. 19.1, que ya incluye los 2.000
  euros de la letra f), mientras que los tramos se miden sobre la base del propio art. 20, que
  excluye la letra f); el saldo se trunca en cero porque el último párrafo prohíbe que sea negativo.
  Caso: con 16.000 euros de rendimiento íntegro, 2.200 euros de gastos de las letras a) a e) y los
  2.000 euros de la letra f), la base del art. 20 es 13.800 euros, la reducción 7.302 euros y el
  saldo 4.498 euros, siendo el neto del art. 19.1 de 11.800 euros; medir los tramos sobre ese neto
  daría la misma reducción por coincidir en el tramo de la letra a). La diferencia aparece con
  18.000 euros de íntegro y 2.500 euros de gastos de las letras a) a e): la base del art. 20 es
  15.500 euros, en el tramo de la letra b), y la reducción 6.168 euros, mientras que el neto con la
  letra f) es 13.500 euros y, medido ahí, caería en el tramo de la letra a) y daría 7.302 euros.
  Fuente: LIRPF art. 19.1, art. 19.2.f) y art. 20, párrafos 2.º y 3.º (texto consolidado
  BOE-A-2006-20764).

No formalizado:
- [LIRPF 17.1.f] no formalizado en parte: la obligación de mantener la elección de imputación
  voluntaria «hasta la extinción del contrato de seguro» es una regla de conducta sin consecuencia
  cuantificable en la ley; el modelo comprueba los umbrales de 50 y 100.000 euros y no la
  irrevocabilidad.
- [LIRPF 17.2.k] no formalizado en parte: la remisión a la disposición adicional decimoctava fija los
  límites de las aportaciones a patrimonios protegidos, que no están en esta sección; aquí solo se
  formaliza la calificación como rendimiento del trabajo.
- [LIRPF 19.2.d] no formalizado en parte: la ley remite el tope de las cuotas colegiales al
  reglamento («con el límite que reglamentariamente se establezca»); el modelo aplica los 500 euros
  del art. 10 del RIRPF como constante con su cita, no como cifra de la ley.
-/

namespace LeyEspanola.IRPF.RendimientosTrabajo

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 18.2, párrafos 5.º a 7.º: ¿la parte exenta de la indemnización (art. 7.e) computa en la
  «cuantía total del rendimiento del trabajo a computar» que decide si el límite de 300.000 euros se
  reduce? `true` = computa el importe bruto de la indemnización, porque el párrafo 7.º define esa
  cuantía como la «suma aritmética de los rendimientos del trabajo anteriormente indicados» sin
  descontar la parte exenta (lectura adoptada); `false` = no computa, porque la cuantía se refiere a
  los rendimientos a los que se aplica la reducción y la parte exenta no es rendimiento sujeto.
  Caso: despido con 800.000 euros de indemnización de los que 300.000 están exentos, de modo que el
  rendimiento sujeto es 500.000: con `true` la cuantía es 800.000, el límite baja a 200.000 y la
  reducción es 60.000 euros; con `false` la cuantía es 500.000, el límite sigue en 300.000 y la
  reducción 90.000 euros.
  Fuente: LIRPF art. 7.e y art. 18.2, párrafos 5.º a 7.º (texto consolidado BOE-A-2006-20764, última
  actualización 25/11/2026). -/
  parteExentaComputaEnLaCuantia : Bool := true

/-! ## Constantes legales -/

/-- Importe en céntimos a partir de euros enteros y céntimos: `centimos 19747 50` = 19.747,50 €. -/
def centimos (enteros cts : Centimos) : Centimos := enteros * 100 + cts

/-- [LIRPF 18.2] Límite general del rendimiento sobre el que se aplica la reducción del 30 %. -/
def limiteBaseReduccion185 : Centimos := euros 300000

/-- [LIRPF 18.2] Umbral inferior de la escala que reduce el límite: 700.000 euros. -/
def umbralEscalaReduccion : Centimos := euros 700000

/-- [LIRPF 18.2] Umbral a partir del cual el límite es cero: 1.000.000 de euros. -/
def techoEscalaReduccion : Centimos := euros 1000000

/-- [LIRPF 19.2.f] Otros gastos deducibles distintos de los anteriores: 2.000 euros anuales. -/
def topeOtrosGastos : Centimos := euros 2000

/-- [LIRPF 19.2.f] Incremento por traslado de residencia habitual a otro municipio: 2.000 euros. -/
def incrementoPorMovilidadGeografica : Centimos := euros 2000

/-- [LIRPF 19.2.f] Incremento por ser trabajador activo con discapacidad: 3.500 euros. -/
def incrementoDiscapacidadTrabajadorActivo : Centimos := euros 3500

/-- [LIRPF 19.2.f] Incremento reforzado, con ayuda de terceras personas, movilidad reducida o grado
igual o superior al 65 %: 7.750 euros. -/
def incrementoDiscapacidadReforzado : Centimos := euros 7750

/-- [LIRPF 19.2.d] Tope de las cuotas satisfechas a colegios profesionales con colegiación
obligatoria, fijado por el art. 10 del RIRPF (Real Decreto 439/2007). -/
def topeCuotasColegiales : Centimos := euros 500

/-- [LIRPF 19.2.e] Tope de los gastos de defensa jurídica: 300 euros anuales. -/
def topeDefensaJuridica : Centimos := euros 300

/-- [LIRPF 20] Rentas distintas de las del trabajo, excluidas las exentas, que no pueden superarse:
6.500 euros. -/
def limiteRentasDistintasDelTrabajo : Centimos := euros 6500

/-- [LIRPF 20] Los rendimientos netos del trabajo deben ser inferiores a 19.747,50 euros. -/
def limiteRendimientoNeto20 : Centimos := centimos 19747 50

/-- [LIRPF 20.a] Tope del tramo de la letra a): 14.852 euros. -/
def tramoA20 : Centimos := euros 14852

/-- [LIRPF 20.b] Tope del tramo de la letra b): 17.673,52 euros. -/
def tramoB20 : Centimos := centimos 17673 52

/-- [LIRPF 20.a] Reducción de la letra a): 7.302 euros anuales. -/
def reduccionTramoA20 : Centimos := euros 7302

/-- [LIRPF 20.c] Reducción de la letra c): 2.364,34 euros. -/
def reduccionTramoC20 : Centimos := centimos 2364 34

/-- [LIRPF 17.1.f] Importe de prima a partir del cual la imputación fiscal es obligatoria: 100.000
euros anuales por contribuyente y por el mismo empresario. -/
def umbralPrimaImputacionObligatoria : Centimos := euros 100000

/-- [LIRPF 17.1.f] Importe del capital en riesgo a partir del cual la imputación es obligatoria:
50 euros anuales. -/
def umbralCapitalEnRiesgo : Centimos := euros 50

/-- [LIRPF 17.1.d] Límite reglamentario de manutención diaria con pernoctación en España, art.
9.A.3.a).1.º del RIRPF: 53,34 euros. -/
def limiteManutencionConPernoctacion : Centimos := centimos 53 34

/-- [LIRPF 17.1.d] Límite reglamentario de manutención diaria sin pernoctación en España, art.
9.A.3.a).2.º del RIRPF: 26,67 euros. -/
def limiteManutencionSinPernoctacion : Centimos := centimos 26 67

/-- [LIRPF DA53] Período mínimo de mantenimiento de las participaciones: cinco años. -/
def aniosMantenimientoCarriedInterest : Nat := 5

/-- [LIRPF DA53] Porcentaje de integración en la base imponible: 50 %. -/
def porcentajeIntegracionCarriedInterest : PuntosBasicos := 5000

/-! ## Art. 17. Rendimientos íntegros del trabajo -/

/-- Clases de rendimientos del trabajo enumeradas por los apartados 1 y 2 del art. 17. -/
inductive ClaseRendimientoTrabajo where
  /-- Art. 17.1.a) Los sueldos y salarios. -/
  | sueldosYSalarios
  /-- Art. 17.1.b) Las prestaciones por desempleo. -/
  | prestacionesPorDesempleo
  /-- Art. 17.1.c) Las remuneraciones en concepto de gastos de representación. -/
  | gastosDeRepresentacion
  /-- Art. 17.1.d) Las dietas y asignaciones para gastos de viaje. -/
  | dietasYGastosDeViaje
  /-- Art. 17.1.e) Contribuciones de los promotores de planes de pensiones. -/
  | aportacionesDePromotoresDePlanes
  /-- Art. 17.1.f) Contribuciones de los empresarios para compromisos por pensiones imputadas. -/
  | contribucionesEmpresarialesPorPensiones
  /-- Art. 17.2.a).1.ª Pensiones y haberes pasivos de regímenes públicos y clases pasivas. -/
  | prestacionesPublicas
  /-- Art. 17.2.a).2.ª Prestaciones de mutualidades obligatorias de funcionarios y colegios de
  huérfanos. -/
  | prestacionesDeMutualidadesDeFuncionarios
  /-- Art. 17.2.a).3.ª Prestaciones de planes de pensiones. -/
  | prestacionesDePlanesDePensiones
  /-- Art. 17.2.a).4.ª Prestaciones de mutualidades de previsión social. -/
  | prestacionesDeMutualidadesDePrevisionSocial
  /-- Art. 17.2.a).5.ª Prestaciones de planes de previsión social empresarial. -/
  | prestacionesDePlanesDePrevisionSocialEmpresarial
  /-- Art. 17.2.a).6.ª Prestaciones de planes de previsión asegurados. -/
  | prestacionesDePlanesDePrevisionAsegurados
  /-- Art. 17.2.a).7.ª Prestaciones de seguros de dependencia. -/
  | prestacionesDeSegurosDeDependencia
  /-- Art. 17.2.b) Cantidades abonadas por razón del cargo a cargos públicos representativos. -/
  | retribucionesPorRazonDelCargo
  /-- Art. 17.2.c) Rendimientos de impartir cursos, conferencias, coloquios, seminarios y similares.
  -/
  | cursosConferenciasYSeminarios
  /-- Art. 17.2.d) Rendimientos de obras literarias, artísticas o científicas cedidas. -/
  | obrasLiterariasArtisticasOCientificas
  /-- Art. 17.2.e) Retribuciones de administradores y miembros de órganos representativos. -/
  | retribucionesDeAdministradores
  /-- Art. 17.2.f) Pensiones compensatorias del cónyuge y anualidades por alimentos. -/
  | pensionesCompensatoriasYAnualidades
  /-- Art. 17.2.g) Derechos especiales de contenido económico de fundadores o promotores. -/
  | derechosEspecialesDeFundadores
  /-- Art. 17.2.h) Las becas. -/
  | becas
  /-- Art. 17.2.i) Retribuciones por colaborar en actividades humanitarias o de asistencia social. -/
  | colaboracionEnActividadesHumanitarias
  /-- Art. 17.2.j) Retribuciones de relaciones laborales de carácter especial. -/
  | relacionesLaboralesDeCaracterEspecial
  /-- Art. 17.3 Relación laboral especial de los artistas en espectáculos públicos. -/
  | relacionEspecialDeArtistas
  /-- Art. 17.3 Relación laboral especial de quienes intervienen en operaciones mercantiles por
  cuenta de uno o más empresarios sin asumir el riesgo y ventura. -/
  | relacionEspecialDeAgentesComerciales
  /-- Art. 17.2.k) Aportaciones a patrimonios protegidos de personas con discapacidad. -/
  | aportacionesAPatrimoniosProtegidos
  deriving Repr, DecidableEq

/-- [LIRPF 17.2.a] Prestaciones del art. 17.2.a): son las que el art. 18.2 excluye de la reducción del
30 %. -/
def ClaseRendimientoTrabajo.esPrestacionDel172a : ClaseRendimientoTrabajo → Bool
  | .prestacionesPublicas
  | .prestacionesDeMutualidadesDeFuncionarios
  | .prestacionesDePlanesDePensiones
  | .prestacionesDeMutualidadesDePrevisionSocial
  | .prestacionesDePlanesDePrevisionSocialEmpresarial
  | .prestacionesDePlanesDePrevisionAsegurados
  | .prestacionesDeSegurosDeDependencia => true
  | _ => false

/-- [LIRPF 18.3] Prestaciones del art. 17.2.a).1.ª y 2.ª, las únicas que admiten la reducción del 30 %
en forma de capital. -/
def ClaseRendimientoTrabajo.esPrestacionDel172a1o2 : ClaseRendimientoTrabajo → Bool
  | .prestacionesPublicas
  | .prestacionesDeMutualidadesDeFuncionarios => true
  | _ => false

/-- [LIRPF 17.3] Clases a las que alcanza la recalificación del art. 17.3: los párrafos c) y d) del
art. 17.2 y las dos relaciones laborales especiales que el precepto nombra. -/
def ClaseRendimientoTrabajo.recalificablePorEl173 : ClaseRendimientoTrabajo → Bool
  | .cursosConferenciasYSeminarios
  | .obrasLiterariasArtisticasOCientificas
  | .relacionEspecialDeArtistas
  | .relacionEspecialDeAgentesComerciales => true
  | _ => false

/-- Las veinticinco clases enumeradas por los apartados 1 y 2 del art. 17 y por el art. 17.3. -/
def clasesDelArticulo17 : List ClaseRendimientoTrabajo :=
  [ .sueldosYSalarios, .prestacionesPorDesempleo, .gastosDeRepresentacion, .dietasYGastosDeViaje,
    .aportacionesDePromotoresDePlanes, .contribucionesEmpresarialesPorPensiones,
    .prestacionesPublicas, .prestacionesDeMutualidadesDeFuncionarios,
    .prestacionesDePlanesDePensiones, .prestacionesDeMutualidadesDePrevisionSocial,
    .prestacionesDePlanesDePrevisionSocialEmpresarial, .prestacionesDePlanesDePrevisionAsegurados,
    .prestacionesDeSegurosDeDependencia, .retribucionesPorRazonDelCargo,
    .cursosConferenciasYSeminarios, .obrasLiterariasArtisticasOCientificas,
    .retribucionesDeAdministradores, .pensionesCompensatoriasYAnualidades,
    .derechosEspecialesDeFundadores, .becas, .colaboracionEnActividadesHumanitarias,
    .relacionesLaboralesDeCaracterEspecial, .relacionEspecialDeArtistas,
    .relacionEspecialDeAgentesComerciales, .aportacionesAPatrimoniosProtegidos ]

example : clasesDelArticulo17.length = 25 := by decide

/-- Datos de una renta a efectos de su calificación por el art. 17. -/
structure Calificacion where
  /-- Clase enumerada del art. 17, si la renta está en la enumeración. -/
  clase : Option ClaseRendimientoTrabajo := none
  /-- Art. 17.1: la renta deriva, directa o indirectamente, del trabajo personal. -/
  derivaDeTrabajoPersonal : Bool := false
  /-- Art. 17.1: deriva de una relación laboral o estatutaria. -/
  relacionLaboralOEstatutaria : Bool := false
  /-- Art. 17.1: tiene el carácter de rendimiento de actividades económicas. -/
  esRendimientoDeActividadesEconomicas : Bool := false
  /-- Art. 17.3: supone la ordenación por cuenta propia de medios de producción o de recursos
  humanos, o de uno de ambos. -/
  ordenacionPorCuentaPropia : Bool := false
  /-- Art. 17.3: con la finalidad de intervenir en la producción o distribución de bienes o
  servicios. -/
  finalidadDeIntervenirEnProduccionODistribucion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 17.3] Recalificación como rendimiento de actividades económicas: las clases del art.
17.2.c) y d) y las relaciones laborales especiales de artistas y de agentes comerciales se califican
como actividades económicas cuando suponen la ordenación por cuenta propia de medios de producción o
de recursos humanos, o de uno de ambos, con la finalidad de intervenir en la producción o
distribución de bienes o servicios. -/
def Calificacion.recalificaComoActividadEconomica (q : Calificacion) : Bool :=
  q.ordenacionPorCuentaPropia && q.finalidadDeIntervenirEnProduccionODistribucion &&
    match q.clase with
    | some c => c.recalificablePorEl173
    | none => false

/-- [LIRPF 17.1] [LIRPF 17.2] [LIRPF 17.3] Calificación como rendimiento íntegro del trabajo: son
rendimientos del trabajo las contraprestaciones que derivan, directa o indirectamente, del trabajo
personal o de una relación laboral o estatutaria y no son rendimientos de actividades económicas; las
clases enumeradas en el art. 17.2 lo son «en todo caso», aunque no conste la derivación del trabajo
personal, y el art. 17.3 prevalece sobre esa enumeración. -/
def Calificacion.esRendimientoDelTrabajo (q : Calificacion) : Bool :=
  if q.recalificaComoActividadEconomica then false
  else
    match q.clase with
    | some _ => true
    | none =>
      (q.derivaDeTrabajoPersonal || q.relacionLaboralOEstatutaria) &&
        !q.esRendimientoDeActividadesEconomicas

/-- [LIRPF 17.1] [LIRPF 17.2] [LIRPF 17.3] Predicado de calificación, decidible sobre los datos de la
renta. -/
def EsRendimientoIntegroDelTrabajo (q : Calificacion) : Prop :=
  q.esRendimientoDelTrabajo = true

instance (q : Calificacion) : Decidable (EsRendimientoIntegroDelTrabajo q) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF 17.1.a] Un sueldo es rendimiento del trabajo por la cláusula general. -/
example : EsRendimientoIntegroDelTrabajo
    { clase := some .sueldosYSalarios, relacionLaboralOEstatutaria := true } := by decide

/-- [LIRPF 17.1.b] Una prestación por desempleo también. -/
example : EsRendimientoIntegroDelTrabajo
    { clase := some .prestacionesPorDesempleo, derivaDeTrabajoPersonal := true } := by decide

/-- [LIRPF 17.1] Una renta que no deriva del trabajo ni de una relación laboral no es rendimiento del
trabajo por la cláusula general. -/
example : ¬ EsRendimientoIntegroDelTrabajo { clase := none } := by decide

/-- [LIRPF 17.1] Un rendimiento de actividades económicas declarado como tal queda fuera. -/
example : ¬ EsRendimientoIntegroDelTrabajo
    { derivaDeTrabajoPersonal := true, esRendimientoDeActividadesEconomicas := true } := by decide

/-- [LIRPF 17.2] La enumeración prevalece: una beca es rendimiento del trabajo aunque el dato de la
derivación del trabajo personal no conste. -/
example : EsRendimientoIntegroDelTrabajo { clase := some .becas } := by decide

/-- [LIRPF 17.3] Una conferencia organizada por cuenta propia, con medios de producción y finalidad de
intervenir en el mercado, es actividad económica y no rendimiento del trabajo. -/
example : ¬ EsRendimientoIntegroDelTrabajo
    { clase := some .cursosConferenciasYSeminarios, ordenacionPorCuentaPropia := true,
      finalidadDeIntervenirEnProduccionODistribucion := true } := by decide

/-- [LIRPF 17.3] La misma conferencia sin ordenación por cuenta propia es rendimiento del trabajo. -/
example : EsRendimientoIntegroDelTrabajo
    { clase := some .cursosConferenciasYSeminarios,
      finalidadDeIntervenirEnProduccionODistribucion := true } := by decide

/-- [LIRPF 17.3] El art. 17.3 no alcanza a las retribuciones de administradores: aunque organicen
medios por cuenta propia, siguen siendo rendimiento del trabajo del art. 17.2.e). -/
example : EsRendimientoIntegroDelTrabajo
    { clase := some .retribucionesDeAdministradores, ordenacionPorCuentaPropia := true,
      finalidadDeIntervenirEnProduccionODistribucion := true } := by decide

/-- [LIRPF 17.3] Un artista en espectáculos públicos con ordenación por cuenta propia se recalifica. -/
example : ¬ EsRendimientoIntegroDelTrabajo
    { clase := some .relacionEspecialDeArtistas, ordenacionPorCuentaPropia := true,
      finalidadDeIntervenirEnProduccionODistribucion := true } := by decide

/-- [LIRPF 17.3] Alcanza a los párrafos c) y d) del art. 17.2 y a las dos relaciones especiales
nombradas, y solo a ellas. -/
theorem recalificables_son_cuatro :
    clasesDelArticulo17.filter ClaseRendimientoTrabajo.recalificablePorEl173
      = [.cursosConferenciasYSeminarios, .obrasLiterariasArtisticasOCientificas,
         .relacionEspecialDeArtistas, .relacionEspecialDeAgentesComerciales] := by
  decide

/-- [LIRPF 17.3] Si concurre la ordenación por cuenta propia con la finalidad de intervenir en el
mercado, la renta no es rendimiento del trabajo. -/
theorem recalificacion_prevalece (q : Calificacion)
    (h : q.recalificaComoActividadEconomica = true) : q.esRendimientoDelTrabajo = false := by
  unfold Calificacion.esRendimientoDelTrabajo
  rw [ite_eq_left h]

/-- [LIRPF 17.2] Toda clase enumerada es rendimiento del trabajo mientras no se recalifique por el
art. 17.3. -/
theorem enumeracion_en_todo_caso (c : ClaseRendimientoTrabajo) :
    ({ clase := some c } : Calificacion).esRendimientoDelTrabajo = true := by
  unfold Calificacion.esRendimientoDelTrabajo Calificacion.recalificaComoActividadEconomica
  simp

/-! ## Orden y mínimos sobre céntimos -/

/-- `minCentimos a b` nunca supera a su primer argumento. -/
theorem minCentimos_es_menor_que_el_primero (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  by_cases h : a ≤ b
  · rw [ite_eq_left h]
    exact Nat.le_refl a
  · rw [ite_eq_right h]
    exact Nat.le_of_not_le h

/-- `minCentimos a b` nunca supera a su segundo argumento. -/
theorem minCentimos_es_menor_que_el_segundo (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  by_cases h : a ≤ b
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact Nat.le_refl b

/-- La aplicación de un porcentaje entero respeta el orden de las bases. -/
theorem aplicarPorcentaje_monotona {a b : Centimos} (h : a ≤ b) (pct : Nat) :
    aplicarPorcentaje a pct ≤ aplicarPorcentaje b pct := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pct h)

/-! ### Imputación de primas de seguros colectivos (art. 17.1.f) -/

/-- Datos de un contrato de seguro colectivo a efectos del art. 17.1.f). -/
structure ImputacionDePrimas where
  /-- El contrato es un seguro de riesgo. -/
  esSeguroDeRiesgo : Bool := false
  /-- El contrato cubre conjuntamente las contingencias de jubilación y de fallecimiento o
  incapacidad. -/
  cubreJubilacionYFallecimientoOIncapacidad : Bool := false
  /-- La parte de la prima que corresponde al capital en riesgo excede de 50 euros anuales. -/
  capitalEnRiesgoExcede50Euros : Bool := false
  /-- Prima anual satisfecha por el mismo empresario respecto del contribuyente. -/
  primaAnual : Centimos := 0
  /-- Seguro colectivo contratado a consecuencia de un despido colectivo del art. 51 del Estatuto de
  los Trabajadores. -/
  derivadoDeDespidoColectivo : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 17.1.f] La imputación fiscal es obligatoria en los contratos de seguro de riesgo. -/
def ImputacionDePrimas.imputacionObligatoriaPorRiesgo (p : ImputacionDePrimas) : Bool :=
  p.esSeguroDeRiesgo

/-- [LIRPF 17.1.f] Cuando el contrato cubre conjuntamente jubilación y fallecimiento o incapacidad, es
obligatoria la imputación de la parte de las primas que corresponda al capital en riesgo, siempre que
esa parte exceda de 50 euros anuales. -/
def ImputacionDePrimas.imputacionObligatoriaPorCapitalEnRiesgo (p : ImputacionDePrimas) : Bool :=
  p.cubreJubilacionYFallecimientoOIncapacidad && p.capitalEnRiesgoExcede50Euros

/-- [LIRPF 17.1.f] Importe cuya imputación es obligatoria en todo caso: el que exceda de 100.000 euros
anuales por contribuyente y respecto del mismo empresario, salvo los seguros colectivos contratados a
consecuencia de despidos colectivos del art. 51 del Estatuto de los Trabajadores. -/
def ImputacionDePrimas.importeDeImputacionObligatoria (p : ImputacionDePrimas) : Centimos :=
  if p.derivadoDeDespidoColectivo then 0
  else if p.primaAnual ≤ umbralPrimaImputacionObligatoria then 0
  else p.primaAnual - umbralPrimaImputacionObligatoria

example : ({ primaAnual := euros 150000 } : ImputacionDePrimas).importeDeImputacionObligatoria
    = euros 50000 := by decide

/-- [LIRPF 17.1.f] Con exactamente 100.000 euros no hay exceso: la ley dice «el importe que exceda».
-/
example : ({ primaAnual := euros 100000 } : ImputacionDePrimas).importeDeImputacionObligatoria
    = 0 := by decide

/-- [LIRPF 17.1.f] Un céntimo por encima de 100.000 euros ya obliga a imputar ese céntimo. -/
example : ({ primaAnual := centimos 100000 1 } : ImputacionDePrimas).importeDeImputacionObligatoria
    = 1 := by decide

/-- [LIRPF 17.1.f] La excepción del art. 51 del Estatuto de los Trabajadores deja el exceso sin
imputación obligatoria. -/
example : ImputacionDePrimas.importeDeImputacionObligatoria
    { primaAnual := euros 200000, derivadoDeDespidoColectivo := true } = 0 := by decide

/-- [LIRPF 17.1.f] Sin capital en riesgo por encima de 50 euros no hay imputación obligatoria por esa
parte. -/
example : ImputacionDePrimas.imputacionObligatoriaPorCapitalEnRiesgo
    { cubreJubilacionYFallecimientoOIncapacidad := true, capitalEnRiesgoExcede50Euros := false }
    = false := by decide

/-- [LIRPF 17.1.f] Con capital en riesgo por encima de 50 euros sí. -/
example : ImputacionDePrimas.imputacionObligatoriaPorCapitalEnRiesgo
    { cubreJubilacionYFallecimientoOIncapacidad := true, capitalEnRiesgoExcede50Euros := true }
    = true := by decide

/-- [LIRPF 17.1.f] Un seguro de riesgo obliga a imputar sin necesidad de que cubra jubilación y
fallecimiento conjuntamente. -/
example : ({ esSeguroDeRiesgo := true } : ImputacionDePrimas).imputacionObligatoriaPorRiesgo
    = true := by decide

/-- [LIRPF 17.1.f] El umbral de 50 euros es el del capital en riesgo, no el de la prima: se comprueba
que sin la cobertura conjunta no hay imputación obligatoria aunque el capital exceda de 50. -/
example : ImputacionDePrimas.imputacionObligatoriaPorCapitalEnRiesgo
    { capitalEnRiesgoExcede50Euros := true } = false := by decide

/-! ### Dietas y asignaciones para gastos de viaje (art. 17.1.d) -/

/-- [LIRPF 17.1.d] Parte sujeta de una asignación para gastos de manutención y estancia: el exceso
sobre el límite que fije el reglamento. Los gastos de locomoción y los normales de manutención y
estancia dentro de ese límite no se incluyen en el rendimiento íntegro. -/
def excesoDeManutencion (asignacion limite : Centimos) : Centimos :=
  restarSinNegativo asignacion limite

/-- [LIRPF 17.1.d] Cuando el desplazamiento y la permanencia duran más de nueve meses, la asignación
para manutención y estancia no queda exceptuada de gravamen. -/
def excesoDeManutencionDurante (mesesDePermanencia : Nat) (asignacion limite : Centimos) : Centimos :=
  if mesesDePermanencia > 9 then asignacion else excesoDeManutencion asignacion limite

example : excesoDeManutencion (euros 60) limiteManutencionConPernoctacion = centimos 6 66 := by
  decide

/-- [LIRPF 17.1.d] Justo en el límite reglamentario no hay exceso. -/
example : excesoDeManutencion limiteManutencionConPernoctacion limiteManutencionConPernoctacion
    = 0 := by decide

example : excesoDeManutencion limiteManutencionSinPernoctacion limiteManutencionSinPernoctacion
    = 0 := by decide

/-- [LIRPF 17.1.d] Sin pernoctación el límite es menor: 30 euros dejan 3,33 euros sujetos. -/
example : excesoDeManutencion (euros 30) limiteManutencionSinPernoctacion = centimos 3 33 := by
  decide

/-- [LIRPF 17.1.d] Nueve meses de permanencia siguen dentro de la excepción. -/
example : excesoDeManutencionDurante 9 (euros 60) limiteManutencionConPernoctacion
    = centimos 6 66 := by decide

/-- [LIRPF 17.1.d] Diez meses ya no: se incluye la asignación entera. -/
example : excesoDeManutencionDurante 10 (euros 60) limiteManutencionConPernoctacion
    = euros 60 := by decide

/-! ### Prestaciones e imputaciones del art. 17.2 -/

/-- [LIRPF 17.2.a).4.ª] Las prestaciones por jubilación e invalidez de mutualidades de previsión social
se integran en el importe que exceda de las aportaciones que no pudieron reducir la base imponible. -/
def integracionPrestacionMutualidad (percibido aportacionesNoReducidas : Centimos) : Centimos :=
  restarSinNegativo percibido aportacionesNoReducidas

/-- [LIRPF 17.2.a).5.ª] Las prestaciones de seguros colectivos distintos de los planes de previsión
social empresarial se integran en la medida en que excedan de las contribuciones imputadas y de las
aportaciones del trabajador. -/
def integracionPrestacionDeSeguroColectivo (percibido contribucionesImputadas
    aportacionesDelTrabajador : Centimos) : Centimos :=
  restarSinNegativo percibido (contribucionesImputadas + aportacionesDelTrabajador)

/-- [LIRPF 17.2.b] Las cantidades abonadas por razón del cargo a cargos públicos representativos se
incluyen con exclusión de la parte que las instituciones asignen para gastos de viaje y
desplazamiento. -/
def retribucionDeCargoPublicoSujeta (retribucion gastosDeViajeYDesplazamiento : Centimos) :
    Centimos :=
  restarSinNegativo retribucion gastosDeViajeYDesplazamiento

example : integracionPrestacionMutualidad (euros 30000) (euros 20000) = euros 10000 := by decide

/-- [LIRPF 17.2.a).4.ª] Si las aportaciones cubren la prestación, no hay nada que integrar. -/
example : integracionPrestacionMutualidad (euros 10000) (euros 25000) = 0 := by decide

example : integracionPrestacionDeSeguroColectivo (euros 50000) (euros 30000) (euros 5000)
    = euros 15000 := by decide

example : retribucionDeCargoPublicoSujeta (euros 80000) (euros 12000) = euros 68000 := by decide

/-! ## Art. 18. Reducciones por rendimientos irregulares -/

/-- [LIRPF 18.2] Supuestos que el reglamento califica como rendimientos obtenidos de forma notoriamente
irregular en el tiempo (art. 12.1 del RIRPF). -/
inductive SupuestoIrregularidad where
  /-- Art. 12.1.a) RIRPF: cantidades por traslado a otro centro de trabajo que excedan de los importes
  del art. 9 del RIRPF. -/
  | trasladoACentroDeTrabajo
  /-- Art. 12.1.b) RIRPF: indemnizaciones de regímenes públicos por lesiones no invalidantes. -/
  | indemnizacionesDeRegimenesPublicos
  /-- Art. 12.1.c) RIRPF: prestaciones por lesiones no invalidantes o incapacidad permanente. -/
  | prestacionesPorLesionesOIncapacidad
  /-- Art. 12.1.d) RIRPF: prestaciones por fallecimiento y gastos de sepelio. -/
  | prestacionesPorFallecimientoYSepelio
  /-- Art. 12.1.e) RIRPF: compensación o reparación de complementos salariales o modificación de las
  condiciones de trabajo. -/
  | compensacionDeComplementosSalariales
  /-- Art. 12.1.f) RIRPF: cantidades por resolución de mutuo acuerdo de la relación laboral. -/
  | resolucionDeMutuoAcuerdo
  /-- Art. 12.1.g) RIRPF: premios literarios, artísticos o científicos no exentos. -/
  | premiosLiterariosArtisticosOCientificos
  deriving Repr, DecidableEq

/-- [LIRPF 18.2] Los siete supuestos reglamentarios de irregularidad notoria. -/
def supuestosNotoriamenteIrregulares : List SupuestoIrregularidad :=
  [ .trasladoACentroDeTrabajo, .indemnizacionesDeRegimenesPublicos,
    .prestacionesPorLesionesOIncapacidad, .prestacionesPorFallecimientoYSepelio,
    .compensacionDeComplementosSalariales, .resolucionDeMutuoAcuerdo,
    .premiosLiterariosArtisticosOCientificos ]

example : supuestosNotoriamenteIrregulares.length = 7 := by decide

/-- Datos de un rendimiento a efectos de la reducción del art. 18.2. -/
structure RendimientoIrregular where
  /-- Importe íntegro del rendimiento. -/
  importe : Centimos
  /-- Años del período de generación; en los rendimientos por extinción de la relación laboral, los
  años de servicio del trabajador. -/
  aniosDeGeneracion : Nat := 0
  /-- Supuesto reglamentario de irregularidad notoria, si concurre. -/
  supuestoIrregularidad : Option SupuestoIrregularidad := none
  /-- El rendimiento se imputa en un único período impositivo. -/
  imputadoEnUnicoPeriodo : Bool := true
  /-- El rendimiento es una prestación del art. 17.2.a). -/
  esPrestacionDel172a : Bool := false
  /-- La prestación se percibe en forma de renta. -/
  enFormaDeRenta : Bool := false
  /-- El rendimiento deriva de la extinción de una relación laboral, común o especial. -/
  derivaDeExtincionDeLaRelacion : Bool := false
  /-- El rendimiento deriva de la relación mercantil del art. 17.2.e). -/
  derivaDeRelacionMercantilDel172e : Bool := false
  /-- En alguno de los cinco períodos impositivos anteriores el contribuyente obtuvo otros
  rendimientos con período de generación superior a dos años a los que aplicó esta reducción. -/
  aplicadaReduccionEnCincoAniosAnteriores : Bool := false
  /-- Es una contribución empresarial imputada que reduce la base imponible (arts. 51, 53 y
  disposición adicional undécima). -/
  esContribucionEmpresarialImputadaQueReduceLaBase : Bool := false
  /-- Parte del importe que está exenta (art. 7.e). -/
  parteExenta : Centimos := 0
  /-- Otros rendimientos del trabajo de la misma empresa o de empresas del mismo grupo de sociedades
  (art. 42 del Código de Comercio). -/
  otrosRendimientosDelGrupo : List Centimos := []
  deriving Repr, DecidableEq

/-- [LIRPF 18.2] Cumplimiento de la regla de los cinco períodos impositivos anteriores: la reducción
no se aplica si en alguno de ellos se aplicó a otros rendimientos con período de generación superior a
dos años. Los rendimientos derivados de la extinción de la relación laboral no se tienen en cuenta a
estos efectos. -/
def RendimientoIrregular.cumpleReglaDeLosCincoAnios (r : RendimientoIrregular) : Bool :=
  r.derivaDeExtincionDeLaRelacion || !r.aplicadaReduccionEnCincoAniosAnteriores

/-- [LIRPF 18.2] El rendimiento tiene un período de generación superior a dos años. -/
def RendimientoIrregular.tienePeriodoDeGeneracionLargo (r : RendimientoIrregular) : Bool :=
  decide (r.aniosDeGeneracion > 2)

/-- [LIRPF 18.2] El rendimiento está calificado reglamentariamente como obtenido de forma notoriamente
irregular en el tiempo. -/
def RendimientoIrregular.esNotoriamenteIrregular (r : RendimientoIrregular) : Bool :=
  r.supuestoIrregularidad.isSome

/-- [LIRPF 18.1] [LIRPF 18.2] [LIRPF 18.4] Procedencia de la reducción del 30 %: rendimiento distinto
de los del art. 17.2.a), imputado en un único período impositivo, no percibido en forma de renta, no
derivado de contribuciones empresariales imputadas que reduzcan la base imponible, y con período de
generación superior a dos años —con la regla de los cinco períodos— o irregularidad notoria. -/
def RendimientoIrregular.aplicaReduccion (r : RendimientoIrregular) : Bool :=
  r.imputadoEnUnicoPeriodo && !r.enFormaDeRenta && !r.esPrestacionDel172a &&
    !r.esContribucionEmpresarialImputadaQueReduceLaBase &&
      ((r.tienePeriodoDeGeneracionLargo && r.cumpleReglaDeLosCincoAnios) ||
        r.esNotoriamenteIrregular)

/-- [LIRPF 18.2] Predicado de procedencia de la reducción del 30 %, decidible sobre los datos del
rendimiento. -/
def ProcedeLaReduccionDel30 (r : RendimientoIrregular) : Prop := r.aplicaReduccion = true

instance (r : RendimientoIrregular) : Decidable (ProcedeLaReduccionDel30 r) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF 18.2] Cuantía total del rendimiento a computar: la suma aritmética del propio rendimiento y
de los demás rendimientos del trabajo procedentes de la propia empresa o de otras empresas del grupo
de sociedades. -/
def RendimientoIrregular.cuantiaTotal (r : RendimientoIrregular) : Centimos :=
  r.otrosRendimientosDelGrupo.foldl (fun acumulado otro => acumulado + otro) r.importe

/-- [LIRPF 18.2] Escala de reducción del límite de 300.000 euros para los rendimientos derivados de la
extinción de la relación laboral o de la relación mercantil del art. 17.2.e): hasta 700.000 euros el
límite es 300.000; entre 700.000,01 y 1.000.000 de euros el límite es 300.000 menos la diferencia
entre la cuantía y 700.000; a partir de 1.000.000 de euros el límite es cero. -/
def limiteEscalaReduccion (cuantia : Centimos) : Centimos :=
  if cuantia ≤ umbralEscalaReduccion then limiteBaseReduccion185
  else if cuantia < techoEscalaReduccion then
    limiteBaseReduccion185 - (cuantia - umbralEscalaReduccion)
  else 0

/-- [LIRPF 18.2] Cuantía del rendimiento sobre la que se aplica la reducción del 30 %: 300.000 euros
como regla general y, para los rendimientos por extinción de la relación laboral o mercantil, la que
resulte de la escala del párrafo 5.º. -/
def limiteBaseReduccion (r : RendimientoIrregular) (c : Criterios := {}) : Centimos :=
  if r.derivaDeExtincionDeLaRelacion || r.derivaDeRelacionMercantilDel172e then
    limiteEscalaReduccion
      (r.cuantiaTotal - (if c.parteExentaComputaEnLaCuantia then 0 else r.parteExenta))
  else limiteBaseReduccion185

/-- [LIRPF 18.2] Reducción del 30 % sobre la parte del rendimiento sujeto que no supere el límite. La
reducción se aplica sobre el rendimiento íntegro minorado en la parte exenta del art. 7.e), que no
es rendimiento del trabajo a computar, y no sobre el importe bruto de la indemnización. -/
def reduccion18_2 (r : RendimientoIrregular) (c : Criterios := {}) : Centimos :=
  if r.aplicaReduccion then
    aplicarPorcentaje (minCentimos (r.importe - r.parteExenta) (limiteBaseReduccion r c)) 30
  else 0

/-- Rendimiento con período de generación de tres años, imputado en un único período impositivo y sin
circunstancias especiales, para las comprobaciones. -/
def rendimientoBase (importe : Centimos) : RendimientoIrregular where
  importe := importe
  aniosDeGeneracion := 3

/-- [LIRPF 18.2] Un rendimiento de tres años imputado en un solo período procede. -/
example : ProcedeLaReduccionDel30 (rendimientoBase (euros 100000)) := by decide

/-- [LIRPF 18.2] Uno de dos años no procede. -/
example : ¬ ProcedeLaReduccionDel30 { rendimientoBase (euros 100000) with aniosDeGeneracion := 2 } :=
  by decide

/-- [LIRPF 18.2] Un rendimiento de 100.000 euros con período de generación de tres años reduce 30.000.
-/
example : reduccion18_2 (rendimientoBase (euros 100000)) = euros 30000 := by decide

/-- [LIRPF 18.2] El límite de 300.000 euros muerde: 500.000 euros solo reducen sobre 300.000. -/
example : reduccion18_2 (rendimientoBase (euros 500000)) = euros 90000 := by decide

/-- [LIRPF 18.2] Sin extinción de la relación laboral, un millón y medio de euros conserva el límite de
300.000: la escala del párrafo 5.º no se aplica. -/
example : reduccion18_2 (rendimientoBase (euros 1500000)) = euros 90000 := by decide

/-- [LIRPF 18.2] Con extinción de la relación laboral, la escala rebaja el límite: 800.000 euros dejan
el límite en 200.000. -/
example : limiteBaseReduccion { rendimientoBase (euros 800000) with
    derivaDeExtincionDeLaRelacion := true } = euros 200000 := by decide

/-- [LIRPF 18.2] La reducción correspondiente a ese límite es de 60.000 euros. -/
example : reduccion18_2 { rendimientoBase (euros 800000) with
    derivaDeExtincionDeLaRelacion := true } = euros 60000 := by decide

/-- [LIRPF 18.2] La reducción se aplica sobre el rendimiento sujeto, no sobre el bruto: una
indemnización de 800.000 euros con 180.000 exentos por el art. 7.e) deja 620.000 sujetos, el límite
de la escala es de 200.000 —la cuantía computable es 800.000— y la reducción de 60.000 euros. -/
example : reduccion18_2 { rendimientoBase (euros 800000) with
    derivaDeExtincionDeLaRelacion := true, parteExenta := euros 180000 } = euros 60000 := by decide

/-- [LIRPF 18.2] El 30 % no alcanza a la parte exenta: 200.000 euros brutos con 180.000 exentos
dejan 20.000 sujetos y la reducción es de 6.000 euros, no de los 60.000 que daría aplicar el
porcentaje al importe bruto de la indemnización. -/
example : reduccion18_2 { rendimientoBase (euros 200000) with
    derivaDeExtincionDeLaRelacion := true, parteExenta := euros 180000 } = euros 6000 := by decide

/-- [LIRPF 18.2] Frontera inferior de la escala: en 700.000 euros justos el límite sigue siendo
300.000. -/
example : limiteBaseReduccion { rendimientoBase (euros 700000) with
    derivaDeExtincionDeLaRelacion := true } = euros 300000 := by decide

/-- [LIRPF 18.2] Un céntimo por encima de 700.000 euros ya rebaja el límite en un céntimo. -/
example : limiteBaseReduccion { rendimientoBase (centimos 700000 1) with
    derivaDeExtincionDeLaRelacion := true } = 29999999 := by decide

/-- [LIRPF 18.2] Frontera superior: con 1.000.000 de euros justos el límite es cero. -/
example : limiteBaseReduccion { rendimientoBase (euros 1000000) with
    derivaDeExtincionDeLaRelacion := true } = 0 := by decide

/-- [LIRPF 18.2] Y por encima de un millón la reducción es cero. -/
example : reduccion18_2 { rendimientoBase (euros 1500000) with
    derivaDeExtincionDeLaRelacion := true } = 0 := by decide

/-- [LIRPF 18.2] La misma escala se aplica a la relación mercantil del art. 17.2.e). -/
example : reduccion18_2 { rendimientoBase (euros 900000) with
    derivaDeRelacionMercantilDel172e := true } = euros 30000 := by decide

/-- [LIRPF 18.2] La regla de los cinco períodos impide la reducción al rendimiento con período de
generación superior a dos años. -/
example : reduccion18_2 { rendimientoBase (euros 50000) with
    aplicadaReduccionEnCincoAniosAnteriores := true } = 0 := by decide

/-- [LIRPF 18.2] Pero no alcanza a los rendimientos por extinción de la relación laboral. -/
example : reduccion18_2 { rendimientoBase (euros 50000) with
    aplicadaReduccionEnCincoAniosAnteriores := true,
    derivaDeExtincionDeLaRelacion := true } = euros 15000 := by decide

/-- [LIRPF 18.2] Un rendimiento notoriamente irregular de un año de generación sí reduce. -/
example : reduccion18_2 { rendimientoBase (euros 10000) with
    aniosDeGeneracion := 1,
    supuestoIrregularidad := some .premiosLiterariosArtisticosOCientificos }
    = euros 3000 := by decide

/-- [LIRPF 18.2] Pero también ha de imputarse en un único período impositivo. -/
example : reduccion18_2 { rendimientoBase (euros 10000) with
    aniosDeGeneracion := 1,
    supuestoIrregularidad := some .premiosLiterariosArtisticosOCientificos,
    imputadoEnUnicoPeriodo := false } = 0 := by decide

/-- [LIRPF 18.2] Un período de generación de dos años no es «superior a dos años». -/
example : reduccion18_2 { rendimientoBase (euros 10000) with aniosDeGeneracion := 2 } = 0 := by
  decide

/-- [LIRPF 18.2] Las prestaciones del art. 17.2.a) no admiten la reducción del art. 18.2. -/
example : reduccion18_2 { rendimientoBase (euros 10000) with esPrestacionDel172a := true } = 0 := by
  decide

/-- [LIRPF 18.1] Percibida en forma de renta, la prestación no admite porcentaje de reducción. -/
example : reduccion18_2 { rendimientoBase (euros 10000) with enFormaDeRenta := true } = 0 := by
  decide

/-- [LIRPF 18.4] Las contribuciones empresariales imputadas que reducen la base imponible no admiten la
reducción. -/
example : reduccion18_2 { rendimientoBase (euros 10000) with
    esContribucionEmpresarialImputadaQueReduceLaBase := true } = 0 := by decide

/-- [LIRPF 18.2] La cuantía total suma los rendimientos del mismo grupo: dos rendimientos de 600.000
euros llevan la cuantía a 1.200.000 y el límite a cero. -/
example : limiteBaseReduccion { rendimientoBase (euros 600000) with
    derivaDeExtincionDeLaRelacion := true,
    otrosRendimientosDelGrupo := [euros 600000] } = 0 := by decide

/-- [LIRPF 18.2] Sin embargo, dos rendimientos de 200.000 euros suman 400.000 y no rebajan el límite.
-/
example : limiteBaseReduccion { rendimientoBase (euros 200000) with
    derivaDeExtincionDeLaRelacion := true,
    otrosRendimientosDelGrupo := [euros 200000] } = euros 300000 := by decide

/-- [LIRPF 18.2] Con la lectura adoptada, la parte exenta computa en la cuantía y una indemnización
de 800.000 euros con 300.000 exentos baja el límite a 200.000. -/
example : limiteBaseReduccion { rendimientoBase (euros 800000) with
    derivaDeExtincionDeLaRelacion := true, parteExenta := euros 300000 } = euros 200000 := by decide

/-- [LIRPF 18.2] Con la lectura alternativa, la parte exenta no computa y el límite sigue en
300.000. -/
example : limiteBaseReduccion { rendimientoBase (euros 800000) with
    derivaDeExtincionDeLaRelacion := true, parteExenta := euros 300000 }
    { parteExentaComputaEnLaCuantia := false } = euros 300000 := by decide

/-- [LIRPF 18.2] La escala nunca eleva el límite por encima de 300.000 euros. -/
theorem limiteEscalaReduccion_no_supera_el_general (cuantia : Centimos) :
    limiteEscalaReduccion cuantia ≤ limiteBaseReduccion185 := by
  unfold limiteEscalaReduccion
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.sub_le _ _
    · exact Nat.zero_le _

/-- [LIRPF 18.2] La reducción del 30 % nunca supera el 30 % del rendimiento sujeto —el íntegro
minorado en la parte exenta del art. 7.e—, para cualquier criterio interpretativo. -/
theorem reduccion18_2_acotada (r : RendimientoIrregular) (c : Criterios) :
    reduccion18_2 r c ≤ aplicarPorcentaje (r.importe - r.parteExenta) 30 := by
  unfold reduccion18_2
  split
  · exact aplicarPorcentaje_monotona (minCentimos_es_menor_que_el_primero _ _) 30
  · exact Nat.zero_le _

/-- [LIRPF 18.2] Sin los requisitos del precepto no hay reducción. -/
theorem sin_requisitos_no_hay_reduccion (r : RendimientoIrregular) (c : Criterios)
    (h : r.aplicaReduccion = false) : reduccion18_2 r c = 0 := by
  unfold reduccion18_2
  rw [ite_eq_right (by simp [h])]

/-- [LIRPF 18.2] Los rendimientos que no derivan de la extinción de la relación laboral ni de la
relación mercantil del art. 17.2.e) conservan el límite de 300.000 euros. -/
theorem sin_extincion_el_limite_es_300000 (r : RendimientoIrregular) (c : Criterios)
    (h1 : r.derivaDeExtincionDeLaRelacion = false)
    (h2 : r.derivaDeRelacionMercantilDel172e = false) :
    limiteBaseReduccion r c = limiteBaseReduccion185 := by
  unfold limiteBaseReduccion
  rw [ite_eq_right (by simp [h1, h2])]

/-- [LIRPF 18.2] Cobrado de forma fraccionada, el período de generación se computa según el cociente
del art. 12.2 del RIRPF: años de generación entre períodos de fraccionamiento superior a dos. -/
def cocienteDeFraccionamientoSuperaDos (aniosDeGeneracion periodosDeFraccionamiento : Nat) : Bool :=
  decide (0 < periodosDeFraccionamiento ∧ 2 * periodosDeFraccionamiento < aniosDeGeneracion)

example : cocienteDeFraccionamientoSuperaDos 7 3 = true := by decide
example : cocienteDeFraccionamientoSuperaDos 6 3 = false := by decide

/-- [LIRPF 18.2] Sin períodos de fraccionamiento el cociente no existe y no hay reducción. -/
example : cocienteDeFraccionamientoSuperaDos 6 0 = false := by decide

/-- [LIRPF 18.3] Prestación del art. 17.2.a).1.ª o 2.ª a efectos de la reducción del 30 % en forma de
capital. -/
structure PrestacionEnCapital where
  /-- Importe de la prestación percibida en forma de capital. -/
  importe : Centimos
  /-- La prestación es de las del art. 17.2.a).1.ª o 2.ª. -/
  esPrestacionDel172a1o2 : Bool := true
  /-- Se percibe en forma de capital. -/
  enFormaDeCapital : Bool := true
  /-- Años transcurridos desde la primera aportación. -/
  aniosDesdeLaPrimeraAportacion : Nat := 0
  /-- La prestación es por invalidez. -/
  esPorInvalidez : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 18.3] El plazo de dos años no se exige en las prestaciones por invalidez. -/
def PrestacionEnCapital.cumpleElPlazo (p : PrestacionEnCapital) : Bool :=
  p.esPorInvalidez || decide (p.aniosDesdeLaPrimeraAportacion > 2)

/-- [LIRPF 18.3] Procedencia de la reducción del 30 %: prestación del art. 17.2.a).1.ª o 2.ª percibida
en forma de capital, con más de dos años desde la primera aportación salvo invalidez. -/
def PrestacionEnCapital.aplicaReduccion183 (p : PrestacionEnCapital) : Bool :=
  p.esPrestacionDel172a1o2 && p.enFormaDeCapital && p.cumpleElPlazo

/-- [LIRPF 18.3] Reducción del 30 % de la prestación percibida en forma de capital. -/
def reduccion18_3 (p : PrestacionEnCapital) : Centimos :=
  if p.aplicaReduccion183 then aplicarPorcentaje p.importe 30 else 0

/-- Prestación de 100.000 euros percibida en capital tres años después de la primera aportación. -/
def prestacionBase (importe : Centimos) : PrestacionEnCapital where
  importe := importe
  aniosDesdeLaPrimeraAportacion := 3

example : reduccion18_3 (prestacionBase (euros 100000)) = euros 30000 := by decide

/-- [LIRPF 18.3] Con dos años justos no hay reducción: el texto exige «más de dos años». -/
example : reduccion18_3 { prestacionBase (euros 100000) with aniosDesdeLaPrimeraAportacion := 2 }
    = 0 := by decide

example : reduccion18_3 { prestacionBase (euros 100000) with aniosDesdeLaPrimeraAportacion := 3 }
    = euros 30000 := by decide

/-- [LIRPF 18.3] En la invalidez el plazo no se exige. -/
example : reduccion18_3 { prestacionBase (euros 100000) with
    aniosDesdeLaPrimeraAportacion := 0,
    esPorInvalidez := true } = euros 30000 := by decide

/-- [LIRPF 18.3] Percibida en forma de renta no hay reducción. -/
example : reduccion18_3 { prestacionBase (euros 100000) with enFormaDeCapital := false } = 0 := by
  decide

/-- [LIRPF 18.3] Las prestaciones de otras letras del art. 17.2.a) no se reducen. -/
example : reduccion18_3 { prestacionBase (euros 100000) with esPrestacionDel172a1o2 := false } = 0 :=
  by decide

/-- [LIRPF 18.2] Las dos reducciones del art. 18 cubren supuestos disjuntos: el art. 18.2 excluye las
prestaciones del art. 17.2.a), de modo que una prestación de ese apartado no reduce por el 18.2 ni
aunque tenga período de generación superior a dos años. -/
theorem prestacion_del_17_2_a_no_admite_la_reduccion_del_18_2 (r : RendimientoIrregular)
    (c : Criterios) (h : r.esPrestacionDel172a = true) : reduccion18_2 r c = 0 := by
  apply sin_requisitos_no_hay_reduccion
  unfold RendimientoIrregular.aplicaReduccion
  rw [h]
  simp

/-- [LIRPF 18.3] Con los requisitos del precepto la reducción del 30 % se aplica sobre la prestación
percibida en forma de capital. -/
theorem reduccion18_3_procede_con_los_requisitos (p : PrestacionEnCapital)
    (h : p.aplicaReduccion183 = true) :
    reduccion18_3 p = aplicarPorcentaje p.importe 30 := by
  unfold reduccion18_3
  rw [ite_eq_left h]

/-- [LIRPF 18.2] Con período de generación de dos años como máximo y sin irregularidad notoria, la
reducción es cero. -/
theorem periodo_corto_sin_irregularidad_no_reduce (r : RendimientoIrregular) (c : Criterios)
    (h1 : r.supuestoIrregularidad = none) (h2 : r.aniosDeGeneracion ≤ 2) :
    reduccion18_2 r c = 0 := by
  have hno : r.esNotoriamenteIrregular = false := by
    unfold RendimientoIrregular.esNotoriamenteIrregular
    rw [h1]
    rfl
  have hcorto : r.tienePeriodoDeGeneracionLargo = false := by
    unfold RendimientoIrregular.tienePeriodoDeGeneracionLargo
    exact decide_eq_false_iff_not.mpr (by omega)
  have h3 : r.aplicaReduccion = false := by
    unfold RendimientoIrregular.aplicaReduccion
    rw [hno, hcorto]
    simp
  exact sin_requisitos_no_hay_reduccion r c h3

/-! ## Art. 19. Gastos deducibles y rendimiento neto -/

/-- Gastos deducibles y circunstancias del contribuyente a efectos del art. 19.2. -/
structure GastosDeducibles where
  /-- Art. 19.2.a) Cotizaciones a la Seguridad Social o a mutualidades obligatorias de funcionarios.
  -/
  cotizacionesSeguridadSocial : Centimos := 0
  /-- Art. 19.2.b) Detracciones por derechos pasivos. -/
  derechosPasivos : Centimos := 0
  /-- Art. 19.2.c) Cotizaciones a colegios de huérfanos o entidades similares. -/
  colegiosDeHuerfanos : Centimos := 0
  /-- Art. 19.2.d) Cuotas satisfechas a sindicatos. -/
  cuotasSindicales : Centimos := 0
  /-- Art. 19.2.d) Cuotas satisfechas a colegios profesionales. -/
  cuotasColegiales : Centimos := 0
  /-- Art. 19.2.d) La colegiación tiene carácter obligatorio para el desempeño del trabajo. -/
  colegiacionObligatoria : Bool := false
  /-- Art. 19.2.e) Gastos de defensa jurídica derivados de litigios con quien paga los rendimientos.
  -/
  gastosDefensaJuridica : Centimos := 0
  /-- Art. 19.2.f) Párrafo 2.º: desempleado inscrito que acepta un puesto que exige trasladar la
  residencia habitual a otro municipio. -/
  desempleadoQueAceptaTraslado : Bool := false
  /-- Art. 19.2.f) Párrafo 2.º: el período impositivo es el del cambio de residencia o el siguiente.
  -/
  periodoDelCambioOElSiguiente : Bool := false
  /-- Art. 19.2.f) Párrafo 3.º: grado de discapacidad reconocido. -/
  gradoDiscapacidad : GradoDiscapacidad := .ninguna
  /-- Art. 19.2.f) Párrafo 3.º: obtiene los rendimientos como trabajador activo. -/
  trabajadorActivo : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 19.2.a] [LIRPF 19.2.b] [LIRPF 19.2.c] Cotizaciones a la Seguridad Social o mutualidades,
detracciones por derechos pasivos y cotizaciones a colegios de huérfanos: se deducen por su importe. -/
def gastosLetrasABC (g : GastosDeducibles) : Centimos :=
  g.cotizacionesSeguridadSocial + g.derechosPasivos + g.colegiosDeHuerfanos

/-- [LIRPF 19.2.d] Cuotas a sindicatos y a colegios profesionales: para los colegios, solo si la
colegiación es obligatoria y con el límite reglamentario de 500 euros. -/
def gastosLetraD (g : GastosDeducibles) : Centimos :=
  g.cuotasSindicales +
    (if g.colegiacionObligatoria then minCentimos g.cuotasColegiales topeCuotasColegiales else 0)

/-- [LIRPF 19.2.e] Gastos de defensa jurídica, con el límite de 300 euros anuales. -/
def gastosLetraE (g : GastosDeducibles) : Centimos :=
  minCentimos g.gastosDefensaJuridica topeDefensaJuridica

/-- [LIRPF 19.2] Gastos de las letras a) a e): son los que el art. 20 permite restar del rendimiento
íntegro para medir los tramos de su reducción. -/
def gastosLetrasAED (g : GastosDeducibles) : Centimos :=
  gastosLetrasABC g + gastosLetraD g + gastosLetraE g

/-- [LIRPF 19.2.f] Párrafo 3.º: incremento por discapacidad del trabajador activo, de 3.500 euros y de
7.750 euros cuando necesita ayuda de terceras personas o tiene movilidad reducida o un grado igual o
superior al 65 %. -/
def incrementoPorDiscapacidad (g : GastosDeducibles) : Centimos :=
  if g.trabajadorActivo then
    match g.gradoDiscapacidad with
    | .ninguna => 0
    | .grado33 => incrementoDiscapacidadTrabajadorActivo
    | .grado33MovilidadOAsistencia => incrementoDiscapacidadReforzado
    | .grado65OMas => incrementoDiscapacidadReforzado
  else 0

/-- [LIRPF 19.2.f] Párrafo 2.º: incremento de 2.000 euros anuales en el período impositivo del cambio
de residencia y en el siguiente. -/
def incrementoPorMovilidad (g : GastosDeducibles) : Centimos :=
  if g.desempleadoQueAceptaTraslado && g.periodoDelCambioOElSiguiente then
    incrementoPorMovilidadGeografica
  else 0

/-- [LIRPF 19.2.f] Importe teórico de «otros gastos»: 2.000 euros anuales más los incrementos por
movilidad geográfica y por discapacidad. -/
def otrosGastosTeoricos (g : GastosDeducibles) : Centimos :=
  topeOtrosGastos + incrementoPorMovilidad g + incrementoPorDiscapacidad g

/-- [LIRPF 19.2.f] Último párrafo: los otros gastos tienen como límite el rendimiento íntegro del
trabajo una vez minorado por el resto de gastos deducibles. -/
def otrosGastos (g : GastosDeducibles) (rendimientoIntegro : Centimos) : Centimos :=
  minCentimos (otrosGastosTeoricos g) (restarSinNegativo rendimientoIntegro (gastosLetrasAED g))

/-- [LIRPF 19.2] Total de gastos deducibles: los de las letras a) a e) más los otros gastos de la
letra f) con su límite. -/
def totalGastosDeducibles (g : GastosDeducibles) (rendimientoIntegro : Centimos) : Centimos :=
  gastosLetrasAED g + otrosGastos g rendimientoIntegro

/-- [LIRPF 19.1] Rendimiento neto del trabajo: el rendimiento íntegro minorado en los gastos
deducibles. Se expresa con signo porque la ley no impone aquí un suelo de cero. -/
def rendimientoNeto (g : GastosDeducibles) (rendimientoIntegro : Centimos) : Saldo :=
  (rendimientoIntegro : Saldo) - (totalGastosDeducibles g rendimientoIntegro : Saldo)

/-- Gastos de un asalariado con 2.000 euros de cotizaciones y 200 de cuota sindical. -/
def gastosBase : GastosDeducibles where
  cotizacionesSeguridadSocial := euros 2000
  cuotasSindicales := euros 200

example : gastosLetrasABC gastosBase = euros 2000 := by decide
example : gastosLetraD gastosBase = euros 200 := by decide

/-- [LIRPF 19.2.d] Las cuotas a sindicatos no tienen tope legal: 2.000 euros se deducen enteros. -/
example : gastosLetraD { gastosBase with cuotasSindicales := euros 2000 } = euros 2000 := by decide

/-- [LIRPF 19.2.d] Las cuotas colegiales, con colegiación obligatoria, se cortan en 500 euros. -/
example : gastosLetraD { gastosBase with
    cuotasColegiales := euros 700,
    colegiacionObligatoria := true } = euros 700 := by decide

/-- [LIRPF 19.2.d] Justo 500 euros de cuota colegial se deducen íntegros. -/
example : gastosLetraD { gastosBase with
    cuotasColegiales := euros 500,
    colegiacionObligatoria := true,
    cuotasSindicales := 0 } = euros 500 := by decide

/-- [LIRPF 19.2.d] Sin colegiación obligatoria la cuota colegial no se deduce. -/
example : gastosLetraD { gastosBase with cuotasColegiales := euros 700 } = euros 200 := by decide

/-- [LIRPF 19.2.e] Los gastos de defensa jurídica se cortan en 300 euros. -/
example : gastosLetraE { gastosBase with gastosDefensaJuridica := euros 500 } = euros 300 := by decide

/-- [LIRPF 19.2.e] Frontera: 300 euros justos se deducen enteros. -/
example : gastosLetraE { gastosBase with gastosDefensaJuridica := euros 300 } = euros 300 := by decide

example : gastosLetraE { gastosBase with gastosDefensaJuridica := euros 299 } = euros 299 := by decide

/-- [LIRPF 19.2.f] Un trabajador activo con discapacidad del 33 % incrementa los otros gastos en 3.500
euros. -/
example : otrosGastosTeoricos { gastosBase with
    gradoDiscapacidad := .grado33,
    trabajadorActivo := true } = euros 5500 := by decide

/-- [LIRPF 19.2.f] El incremento reforzado es de 7.750 euros con grado igual o superior al 65 %. -/
example : otrosGastosTeoricos { gastosBase with
    gradoDiscapacidad := .grado65OMas,
    trabajadorActivo := true } = euros 9750 := by decide

/-- [LIRPF 19.2.f] También con movilidad reducida o ayuda de terceras personas. -/
example : otrosGastosTeoricos { gastosBase with
    gradoDiscapacidad := .grado33MovilidadOAsistencia,
    trabajadorActivo := true } = euros 9750 := by decide

/-- [LIRPF 19.2.f] Sin ser trabajador activo no hay incremento por discapacidad. -/
example : otrosGastosTeoricos { gastosBase with gradoDiscapacidad := .grado33 } = euros 2000 := by
  decide

/-- [LIRPF 19.2.f] El traslado de residencia añade 2.000 euros en el año del cambio y en el siguiente.
-/
example : otrosGastosTeoricos { gastosBase with
    desempleadoQueAceptaTraslado := true,
    periodoDelCambioOElSiguiente := true } = euros 4000 := by decide

/-- [LIRPF 19.2.f] Fuera de esos dos períodos no hay incremento por movilidad. -/
example : otrosGastosTeoricos { gastosBase with desempleadoQueAceptaTraslado := true }
    = euros 2000 := by decide

/-- [LIRPF 19.2.f] El límite de la letra f) muerde: con 2.500 euros de rendimiento íntegro y 2.200 de
gastos de las letras a) a e) solo caben 300 euros de otros gastos. -/
example : otrosGastos gastosBase (euros 2500) = euros 300 := by decide

/-- [LIRPF 19.2.f] Si el resto de gastos agota el rendimiento íntegro, los otros gastos son cero. -/
example : otrosGastos gastosBase (euros 1000) = 0 := by decide

/-- [LIRPF 19.2.f] El límite de la letra f) no alcanza a los gastos de las letras a) a e): con 1.000
euros de rendimiento íntegro y 2.200 de gastos, el neto es negativo. -/
example : rendimientoNeto gastosBase (euros 1000) = eurosInt (-1200) := by decide

/-- [LIRPF 19.1] Cálculo ordinario: 20.000 euros de rendimiento íntegro y 4.200 de gastos dan 15.800 de
rendimiento neto. -/
example : rendimientoNeto gastosBase (euros 20000) = eurosInt 15800 := by decide

/-- [LIRPF 19.1] [LIRPF 19.2.f] Con gastos de las letras a) a e) que no superan el rendimiento
íntegro, el total de gastos nunca lo supera: el límite de la letra f) lo impide. -/
theorem gastos_deducibles_acotados (g : GastosDeducibles) (rendimientoIntegro : Centimos)
    (h : gastosLetrasAED g ≤ rendimientoIntegro) :
    totalGastosDeducibles g rendimientoIntegro ≤ rendimientoIntegro := by
  unfold totalGastosDeducibles otrosGastos restarSinNegativo
  have h2 : minCentimos (otrosGastosTeoricos g) (rendimientoIntegro - gastosLetrasAED g)
      ≤ rendimientoIntegro - gastosLetrasAED g := minCentimos_es_menor_que_el_segundo _ _
  have h3 := Nat.add_le_add_left h2 (gastosLetrasAED g)
  have h4 : gastosLetrasAED g + (rendimientoIntegro - gastosLetrasAED g) = rendimientoIntegro :=
    Nat.add_sub_of_le h
  exact Nat.le_trans h3 (Nat.le_of_eq h4)

/-- [LIRPF 19.1] En ese caso el rendimiento neto del trabajo no es negativo. -/
theorem rendimiento_neto_no_negativo (g : GastosDeducibles) (rendimientoIntegro : Centimos)
    (h : gastosLetrasAED g ≤ rendimientoIntegro) : 0 ≤ rendimientoNeto g rendimientoIntegro := by
  unfold rendimientoNeto
  exact Int.sub_nonneg_of_le
    (Int.ofNat_le.mpr (gastos_deducibles_acotados g rendimientoIntegro h))

/-- [LIRPF 19.2.a] Las cotizaciones a la Seguridad Social se deducen en su totalidad, sin tope. -/
theorem cotizaciones_sin_tope (c : Centimos) (resto : GastosDeducibles) :
    gastosLetrasABC { resto with cotizacionesSeguridadSocial := c } =
      c + resto.derechosPasivos + resto.colegiosDeHuerfanos := by
  unfold gastosLetrasABC
  simp

/-! ## Art. 20. Reducción por obtención de rendimientos del trabajo -/

/-- [LIRPF 20] Reducción por obtención de rendimientos del trabajo, sobre el rendimiento neto que
resulta de minorar el íntegro en los gastos de las letras a) a e) del art. 19.2 y con el requisito de
que las rentas distintas del trabajo, excluidas las exentas, no superen 6.500 euros. Tramo a) hasta
14.852 euros: 7.302 euros; tramo b) hasta 17.673,52 euros: 7.302 menos 1,75 por la diferencia con
14.852; tramo c) hasta 19.747,50 euros: 2.364,34 menos 1,14 por la diferencia con 17.673,52. -/
def reduccion20 (rendimientoNeto rentasDistintasNoExentas : Centimos) : Centimos :=
  if rendimientoNeto < limiteRendimientoNeto20 then
    if rentasDistintasNoExentas ≤ limiteRentasDistintasDelTrabajo then
      if rendimientoNeto ≤ tramoA20 then reduccionTramoA20
      else if rendimientoNeto ≤ tramoB20 then
        restarSinNegativo reduccionTramoA20 (((rendimientoNeto - tramoA20) * 175) / 100)
      else restarSinNegativo reduccionTramoC20 (((rendimientoNeto - tramoB20) * 114) / 100)
    else 0
  else 0

/-- [LIRPF 20] Base sobre la que se mide la reducción: el rendimiento íntegro minorado en los gastos de
las letras a) a e) del art. 19.2, sin la letra f). -/
def baseReduccion20 (g : GastosDeducibles) (rendimientoIntegro : Centimos) : Centimos :=
  restarSinNegativo rendimientoIntegro (gastosLetrasAED g)

/-- [LIRPF 20] Reducción del art. 20 aplicada a los datos del contribuyente. -/
def reduccionPorObtencionDeRendimientos (g : GastosDeducibles) (rendimientoIntegro
    rentasDistintasNoExentas : Centimos) : Centimos :=
  reduccion20 (baseReduccion20 g rendimientoIntegro) rentasDistintasNoExentas

/-- [LIRPF 20] Saldo resultante de la reducción. El último párrafo del art. 20 prohíbe que sea negativo,
de modo que se trunca en cero. -/
def saldoTrasReduccion20 (neto : Saldo) (reduccion : Centimos) : Saldo :=
  if 0 ≤ neto - (reduccion : Saldo) then neto - (reduccion : Saldo) else 0

/-- [LIRPF 20] Rendimiento neto del trabajo tras la reducción por obtención de rendimientos del
trabajo. -/
def rendimientoNetoTrasReduccion20 (g : GastosDeducibles) (rendimientoIntegro
    rentasDistintasNoExentas : Centimos) : Saldo :=
  saldoTrasReduccion20 (rendimientoNeto g rendimientoIntegro)
    (reduccionPorObtencionDeRendimientos g rendimientoIntegro rentasDistintasNoExentas)

example : reduccion20 (euros 10000) (euros 5000) = euros 7302 := by decide

/-- [LIRPF 20.a] Frontera del tramo a): 14.852 euros justos siguen dando 7.302 euros. -/
example : reduccion20 (euros 14852) 0 = euros 7302 := by decide

/-- [LIRPF 20.b] Un céntimo por encima de 14.852 euros ya aplica la fórmula del 1,75. -/
example : reduccion20 (centimos 14852 1) 0 = 730199 := by decide

/-- [LIRPF 20.b] Con 16.000 euros la reducción es de 5.293 euros. -/
example : reduccion20 (euros 16000) 0 = euros 5293 := by decide

/-- [LIRPF 20.b] [LIRPF 20.c] Frontera de las letras b) y c): en 17.673,52 euros ambas dan 2.364,34
euros, de modo que la reducción es continua. -/
example : reduccion20 (centimos 17673 52) 0 = centimos 2364 34 := by decide

/-- [LIRPF 20.c] Un céntimo más ya aplica la fórmula del 1,14 sobre la letra c). -/
example : reduccion20 (centimos 17673 53) 0 = 236433 := by decide

/-- [LIRPF 20.c] Cerca del límite superior la reducción se agota: 19.747 euros dan 58 céntimos. -/
example : reduccion20 (euros 19747) 0 = 58 := by decide

/-- [LIRPF 20] Con 19.747,50 euros justos no hay reducción: el precepto exige rendimientos «inferiores
a 19.747,5 euros». -/
example : reduccion20 (centimos 19747 50) 0 = 0 := by decide

example : reduccion20 (euros 20000) 0 = 0 := by decide

/-- [LIRPF 20] Con 6.500 euros justos de rentas distintas no exentas la reducción procede. -/
example : reduccion20 (euros 10000) (euros 6500) = euros 7302 := by decide

/-- [LIRPF 20] Un céntimo más de rentas distintas la elimina. -/
example : reduccion20 (euros 10000) (centimos 6500 1) = 0 := by decide

/-- [LIRPF 20] El saldo tras la reducción nunca es negativo. -/
theorem saldo_tras_reduccion20_no_negativo (neto : Saldo) (reduccion : Centimos) :
    0 ≤ saldoTrasReduccion20 neto reduccion := by
  unfold saldoTrasReduccion20
  split
  · assumption
  · exact Int.le_refl 0

/-- [LIRPF 20] El rendimiento neto del trabajo tras la reducción del art. 20 nunca es negativo. -/
theorem rendimiento_neto_tras_art20_no_negativo (g : GastosDeducibles) (rendimientoIntegro
    rentasDistintasNoExentas : Centimos) :
    0 ≤ rendimientoNetoTrasReduccion20 g rendimientoIntegro rentasDistintasNoExentas :=
  saldo_tras_reduccion20_no_negativo _ _

/-- [LIRPF 20] Si la reducción supera el neto, el saldo es cero y no negativo: 5.000 euros de
rendimiento neto con la reducción de 7.302 euros dejan el saldo en cero. -/
example : saldoTrasReduccion20 (eurosInt 5000) (euros 7302) = 0 := by decide

/-- [LIRPF 20] Con 16.000 euros de íntegro y los gastos de `gastosBase`, el saldo es de 4.498 euros. -/
example : rendimientoNetoTrasReduccion20 gastosBase (euros 16000) 0 = eurosInt 4498 := by decide

/-- [LIRPF 20] [LIRPF 20.b] Los tramos se miden sin la letra f): con 18.000 euros de íntegro y 2.500
euros de gastos de las letras a) a e) la base del art. 20 es 15.500 euros —tramo de la letra b)— y la
reducción 6.168 euros. -/
example : reduccionPorObtencionDeRendimientos { cotizacionesSeguridadSocial := euros 2500 }
    (euros 18000) 0 = euros 6168 := by decide

/-- [LIRPF 20] Medir los tramos sobre el neto del art. 19.1, que ya incluye la letra f) —13.500
euros en el caso anterior— llevaría al tramo de la letra a) y daría 7.302 euros. -/
example : reduccion20 (partePositiva (rendimientoNeto { cotizacionesSeguridadSocial := euros 2500 }
    (euros 18000))) 0 = euros 7302 := by decide

/-- [LIRPF 20] Sin derecho a la reducción el saldo es el rendimiento neto del art. 19.1. -/
example : rendimientoNetoTrasReduccion20 gastosBase (euros 16000) (euros 6501)
    = rendimientoNeto gastosBase (euros 16000) := by decide

/-- [LIRPF 20] La reducción del art. 20 es nula cuando las rentas distintas del trabajo superan 6.500
euros, cualquiera que sea el rendimiento neto. -/
theorem reduccion20_nula_con_rentas_altas (rendimientoNeto rentasDistintasNoExentas : Centimos)
    (h : limiteRentasDistintasDelTrabajo < rentasDistintasNoExentas) :
    reduccion20 rendimientoNeto rentasDistintasNoExentas = 0 := by
  unfold reduccion20
  by_cases h1 : rendimientoNeto < limiteRendimientoNeto20
  · rw [ite_eq_left h1, ite_eq_right (Nat.not_le.mpr h)]
  · rw [ite_eq_right h1]

/-- [LIRPF 20] En el límite de 19.747,50 euros la reducción es cero por el requisito de rendimientos
inferiores. -/
theorem reduccion20_nula_en_el_limite (rentasDistintasNoExentas : Centimos) :
    reduccion20 limiteRendimientoNeto20 rentasDistintasNoExentas = 0 := by
  unfold reduccion20
  rw [ite_eq_right (Nat.lt_irrefl _)]

/-- [LIRPF 20] La reducción de la letra a) se aplica hasta 14.852 euros. -/
theorem reduccion20_tramo_a (rendimientoNeto rentasDistintasNoExentas : Centimos)
    (h1 : rendimientoNeto ≤ tramoA20)
    (h2 : rentasDistintasNoExentas ≤ limiteRentasDistintasDelTrabajo)
    (h3 : rendimientoNeto < limiteRendimientoNeto20) :
    reduccion20 rendimientoNeto rentasDistintasNoExentas = reduccionTramoA20 := by
  unfold reduccion20
  rw [ite_eq_left h3, ite_eq_left h2, ite_eq_left h1]

/-! ## Disposición adicional 53.ª. Rendimientos por la gestión de fondos de emprendimiento -/

/-- Datos de un rendimiento por la gestión de fondos vinculados al emprendimiento, a la innovación y al
desarrollo de la actividad económica. -/
structure RendimientoDeGestionDeFondos where
  /-- Importe íntegro del rendimiento, incluidas las comisiones de éxito. -/
  importe : Centimos
  /-- Deriva de participaciones, acciones u otros derechos que otorgan derechos económicos especiales.
  -/
  derechosEconomicosEspeciales : Bool := false
  /-- Lo obtiene una persona administradora, gestora o empleada de la entidad, de su entidad gestora o
  de una entidad de su grupo. -/
  obtenidoPorAdministradorGestorOEmpleado : Bool := false
  /-- La entidad es una de las del apartado 2: Fondos de Inversión Alternativa cerrados, fondos de
  capital riesgo europeos, de emprendimiento social europeos, de inversión a largo plazo europeos u
  otros organismos análogos. -/
  entidadDelApartado2 : Bool := false
  /-- Los derechos económicos especiales están condicionados a que los restantes inversores obtengan
  una rentabilidad mínima definida en el reglamento o estatuto. -/
  condicionadoARentabilidadMinimaDeLosInversores : Bool := false
  /-- Años de mantenimiento de las participaciones, acciones o derechos. -/
  aniosDeMantenimiento : Nat := 0
  /-- Se produce la transmisión mortis causa. -/
  transmisionMortisCausa : Bool := false
  /-- Se liquidan anticipadamente, quedan sin efecto o se pierden, total o parcialmente, como
  consecuencia de un cambio de entidad gestora. -/
  circunstanciaPorCambioDeGestora : Bool := false
  /-- En esos casos, se mantuvieron ininterrumpidamente hasta que se produjo la circunstancia. -/
  mantenidoHastaLaCircunstancia : Bool := false
  /-- Los derechos económicos especiales proceden, directa o indirectamente, de una entidad residente en
  jurisdicción no cooperativa o sin normativa de asistencia mutua. -/
  procedeDeJurisdiccionNoCooperativa : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA53] Requisito de mantenimiento: cinco años como mínimo, salvo transmisión mortis causa o
liquidación anticipada, pérdida o falta de efecto por cambio de entidad gestora, en cuyo caso basta con
haber mantenido las participaciones ininterrumpidamente hasta que se produjo la circunstancia. -/
def RendimientoDeGestionDeFondos.cumpleElMantenimiento (r : RendimientoDeGestionDeFondos) : Bool :=
  if r.transmisionMortisCausa || r.circunstanciaPorCambioDeGestora then
    r.mantenidoHastaLaCircunstancia
  else decide (r.aniosDeMantenimiento ≥ aniosMantenimientoCarriedInterest)

/-- [LIRPF DA53] Requisitos para la integración al 50 %: entidad del apartado 2, obtención por
administrador, gestor o empleado, derechos económicos especiales condicionados a la rentabilidad mínima
de los restantes inversores, mantenimiento de las participaciones y ausencia de jurisdicción no
cooperativa. -/
def RendimientoDeGestionDeFondos.cumpleRequisitos (r : RendimientoDeGestionDeFondos) : Bool :=
  r.entidadDelApartado2 && r.obtenidoPorAdministradorGestorOEmpleado &&
    r.derechosEconomicosEspeciales && r.condicionadoARentabilidadMinimaDeLosInversores &&
      r.cumpleElMantenimiento && !r.procedeDeJurisdiccionNoCooperativa

/-- [LIRPF DA53] Predicado de concurrencia de los requisitos de la integración al 50 %, decidible
sobre los datos del rendimiento. -/
def CumpleLosRequisitosDeLaDA53 (r : RendimientoDeGestionDeFondos) : Prop :=
  r.cumpleRequisitos = true

instance (r : RendimientoDeGestionDeFondos) : Decidable (CumpleLosRequisitosDeLaDA53 r) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF DA53] Importe que se integra en la base imponible: el 50 % del rendimiento si concurren los
requisitos y el rendimiento íntegro en otro caso. -/
def baseImponibleCarriedInterest (r : RendimientoDeGestionDeFondos) : Centimos :=
  if r.cumpleRequisitos then aplicarPB r.importe porcentajeIntegracionCarriedInterest
  else r.importe

/-- [LIRPF DA53] Integración al 50 % sin que quepa exención ni reducción alguna: el importe de la
reducción que se hubiera calculado por el art. 18.2 se ignora cuando concurren los requisitos. -/
def importeIntegrable (r : RendimientoDeGestionDeFondos) (reduccion18_2 : Centimos) : Centimos :=
  if r.cumpleRequisitos then aplicarPB r.importe porcentajeIntegracionCarriedInterest
  else restarSinNegativo r.importe reduccion18_2

/-- Rendimiento de un fondo de capital riesgo con todos los requisitos y cinco años de mantenimiento. -/
def carriedInterestBase (importe : Centimos) : RendimientoDeGestionDeFondos where
  importe := importe
  derechosEconomicosEspeciales := true
  obtenidoPorAdministradorGestorOEmpleado := true
  entidadDelApartado2 := true
  condicionadoARentabilidadMinimaDeLosInversores := true
  aniosDeMantenimiento := 5

/-- [LIRPF DA53] Un carried interest de cinco años con todos los requisitos los cumple. -/
example : CumpleLosRequisitosDeLaDA53 (carriedInterestBase (euros 1000000)) := by decide

/-- [LIRPF DA53] Con una rentabilidad mínima no condicionada, no. -/
example : ¬ CumpleLosRequisitosDeLaDA53 { carriedInterestBase (euros 1000000) with
    condicionadoARentabilidadMinimaDeLosInversores := false } := by decide

/-- [LIRPF DA53] Un millón de euros de comisión de éxito se integra por 500.000. -/
example : baseImponibleCarriedInterest (carriedInterestBase (euros 1000000)) = euros 500000 := by
  decide

/-- [LIRPF DA53] Con cinco años de mantenimiento se cumple el mínimo legal. -/
example : (carriedInterestBase (euros 100)).cumpleRequisitos = true := by decide

/-- [LIRPF DA53] Con cuatro años no se cumple: se integra el importe íntegro. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    aniosDeMantenimiento := 4 } = euros 1000000 := by decide

/-- [LIRPF DA53] La transmisión mortis causa excusa los cinco años siempre que se haya mantenido
ininterrumpidamente hasta ella. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    transmisionMortisCausa := true, aniosDeMantenimiento := 1 } = euros 1000000 := by decide

example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    transmisionMortisCausa := true, aniosDeMantenimiento := 1,
    mantenidoHastaLaCircunstancia := true } = euros 500000 := by decide

/-- [LIRPF DA53] El cambio de entidad gestora funciona igual que la transmisión mortis causa. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    circunstanciaPorCambioDeGestora := true, aniosDeMantenimiento := 2,
    mantenidoHastaLaCircunstancia := true } = euros 500000 := by decide

/-- [LIRPF DA53] Los derechos económicos especiales deben estar condicionados a la rentabilidad mínima
de los restantes inversores. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    condicionadoARentabilidadMinimaDeLosInversores := false } = euros 1000000 := by decide

/-- [LIRPF DA53] La procedencia de una jurisdicción no cooperativa excluye el tratamiento. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    procedeDeJurisdiccionNoCooperativa := true } = euros 1000000 := by decide

/-- [LIRPF DA53] La entidad debe estar entre las del apartado 2. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    entidadDelApartado2 := false } = euros 1000000 := by decide

/-- [LIRPF DA53] Debe obtenerlo un administrador, gestor o empleado de la entidad o de su grupo. -/
example : baseImponibleCarriedInterest { carriedInterestBase (euros 1000000) with
    obtenidoPorAdministradorGestorOEmpleado := false } = euros 1000000 := by decide

/-- [LIRPF DA53] Si concurren los requisitos, la integración es de la mitad del importe y no cabe
reducción alguna del art. 18.2. -/
theorem da53_integra_la_mitad (r : RendimientoDeGestionDeFondos) (reduccion : Centimos)
    (h : r.cumpleRequisitos = true) :
    importeIntegrable r reduccion = aplicarPB r.importe porcentajeIntegracionCarriedInterest := by
  unfold importeIntegrable
  rw [ite_eq_left h]

/-- [LIRPF DA53] Sin los requisitos, el importe íntegro se reduce en la reducción del art. 18.2 que se
hubiera calculado. -/
theorem da53_sin_requisitos_se_aplica_la_reduccion (r : RendimientoDeGestionDeFondos)
    (reduccion : Centimos) (h : r.cumpleRequisitos = false) :
    importeIntegrable r reduccion = restarSinNegativo r.importe reduccion := by
  unfold importeIntegrable
  rw [ite_eq_right]
  simp [h]

/-- [LIRPF DA53] La integración al 50 % no admite reducción alguna: el importe obligatorio es el mismo
sea cual sea la reducción del art. 18.2 que se pretendiera. -/
theorem da53_ignora_cualquier_reduccion (r : RendimientoDeGestionDeFondos) (red1 red2 : Centimos)
    (h : r.cumpleRequisitos = true) : importeIntegrable r red1 = importeIntegrable r red2 := by
  rw [da53_integra_la_mitad r red1 h, da53_integra_la_mitad r red2 h]

/-! ## Propuestas para el núcleo -/

-- El ayudante `centimos` (euros enteros más céntimos) y las dos cotas de `minCentimos`
-- (`minCentimos_es_menor_que_el_primero` y `minCentimos_es_menor_que_el_segundo`) son vocabulario
-- aritmético común a todos los módulos del IRPF que manejen importes en céntimos. Lo natural es que
-- vivan en `LeyEspanola/IRPF/Tipos.lean`; aquí se definen porque este módulo no puede editar
-- `Tipos.lean`.

end LeyEspanola.IRPF.RendimientosTrabajo
