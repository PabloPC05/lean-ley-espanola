import LeyEspanola.IRPF.Tipos

/-!
# Título I, Capítulo III de la LIRPF: período impositivo, devengo e imputación temporal

Formalización de los artículos 12, 13 y 14 de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre
la Renta de las Personas Físicas (LIRPF), sobre el texto consolidado del BOE con última actualización
de 25/11/2026 (`fuentes/es/BOE-A-2006-20764.md`, arts. 12 a 14).

Se formaliza:
* el período impositivo general, que es el año natural, y el devengo el 31 de diciembre ([LIRPF 12.1],
  [LIRPF 12.2]);
* el período impositivo inferior al año natural por fallecimiento en día distinto del 31 de diciembre,
  con devengo en la fecha del fallecimiento ([LIRPF 13.1], [LIRPF 13.2]);
* la regla general de imputación temporal por clases de renta ([LIRPF 14.1.a], [LIRPF 14.1.b],
  [LIRPF 14.1.c]) y la opción de cuartas partes de las ayudas a jóvenes agricultores ([LIRPF 14.1.b]);
* las reglas especiales del apartado 2: [LIRPF 14.2.a] pendencia de resolución judicial,
  [LIRPF 14.2.b] atrasos de rendimientos del trabajo, [LIRPF 14.2.c] ayudas públicas, [LIRPF 14.2.d]
  operaciones a plazos, efectos cambiarios y rentas vitalicias, [LIRPF 14.2.e] diferencias de divisas,
  [LIRPF 14.2.f] rentas estimadas, [LIRPF 14.2.g] reparación de la vivienda habitual, [LIRPF 14.2.h]
  seguros de vida con riesgo de inversión, [LIRPF 14.2.i] ayuda estatal directa a la entrada,
  [LIRPF 14.2.j] Patrimonio Histórico, [LIRPF 14.2.k] créditos vencidos y no cobrados, [LIRPF 14.2.l]
  jóvenes agricultores con destino societario y [LIRPF 14.2.m] empresas emergentes;
* la pérdida de la condición de contribuyente por cambio de residencia ([LIRPF 14.3]);
* el fallecimiento del contribuyente ([LIRPF 14.4]) y el fraccionamiento reglamentario de la deuda
  (RIRPF art. 63.3 y 63.4).

Simplificaciones:
* El módulo devuelve, con carácter general, los **períodos impositivos** a los que se imputa cada
  renta: el capítulo III decide cuándo se imputa y las cuantías dependen de los artículos 15 y
  siguientes. Solo se modelan las cuantías que el propio capítulo define (la diferencia de valor
  liquidativo del art. 14.2.h, el importe de la pérdida y la quita del convenio en el art. 14.2.k).
  Caso: el art. 14.2.d permite imputar «proporcionalmente» una operación a plazos; el modelo
  devuelve la lista de períodos de los cobros (`periodosDeCobro`) y no la fracción de precio de
  cada uno.
  Fuente: BOE-A-2006-20764, art. 14.2.d (texto consolidado, BOE 25/11/2026:
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).
* `Fecha` es año, mes y día sin validación de calendario y los plazos se comparan con `Fecha.le` y
  `Fecha.lt`; ninguna regla del capítulo depende del número de días de cada mes.
  Caso: el art. 14.2.d compara la entrega con el vencimiento del último plazo; el modelo lo hace con
  el mismo día del año siguiente (`masDeUnAnio`) y no cuenta días de cada mes.
  Fuente: BOE-A-2006-20764, art. 14.2.d, párrafo primero.
* El art. 14.1.b remite a la normativa del Impuesto sobre Sociedades y permite «especialidades que
  reglamentariamente puedan establecerse»: el modelo recibe el período que resulta de esa normativa
  como dato (`periodoNormativaImpuestoSociedades`) y no la formaliza.
  Caso: una actividad económica cuyo ingreso se devenga en 2024 y se cobra en 2025: el modelo toma
  el período que le da la normativa del Impuesto sobre Sociedades, no el del cobro ni el de la
  exigibilidad.
  Fuente: BOE-A-2006-20764, art. 14.1.b; la norma remitida (Ley 27/2014, del Impuesto sobre
  Sociedades) queda fuera de este capítulo.
* El art. 14.2.b exige «circunstancias justificadas no imputables al contribuyente»: la calificación
  de los hechos es un dato (`circunstanciasJustificadas`, `noImputablesAlContribuyente`) y el módulo
  comprueba la consecuencia jurídica (imputación al período de exigibilidad y autoliquidación
  complementaria sin sanción, intereses ni recargo).
  Caso: un atraso por error de la empresa pagadora de 2022 a 2025: con los dos datos en `true` el
  modelo imputa el rendimiento a 2022 y exime la complementaria de sanción, intereses y recargo.
  Fuente: BOE-A-2006-20764, art. 14.2.b.
* El régimen general de sanciones, intereses de demora y recargos de una autoliquidación complementaria
  fuera del supuesto del art. 14.2.b no está en este capítulo: se recibe como parámetro
  (`efectosGenerales`) y el módulo demuestra solo la exención que el precepto establece.
  Caso: una complementaria presentada fuera del plazo del art. 14.2.b no queda exenta por el modelo: se
  le aplican los efectos generales que se le pasen.
  Fuente: BOE-A-2006-20764, art. 14.2.b; el régimen general es el de la Ley 58/2003, General
  Tributaria (arts. 27 y 191), fuera de este capítulo.

Interpretaciones:
* El art. 13.1 dice «en un día distinto al 31 de diciembre»: morir el 31 de diciembre deja el período
  como año natural y el devengo no cambia de fecha.
  Caso: fallecimiento el 31/12/2024 — período 2024 completo y devengo el 31/12/2024; fallecimiento el
  30/12/2024 — período del 1/1/2024 al 30/12/2024 y devengo ese día.
  Fuente: BOE-A-2006-20764, arts. 13.1 y 12.2.
* El art. 14.3, párrafo segundo, permite al contribuyente que traslada su residencia a otro Estado
  miembro de la Unión Europea «presentar a medida en que se vayan obteniendo» autoliquidaciones
  complementarias, pero cada una es «correspondiente al último período que deba declararse»: la
  opción cambia cuándo se presenta la complementaria, no el período al que la renta se imputa.
  Caso: renta pendiente que habría correspondido imputar a 2026 y último período declarado 2024: con
  la opción hay una complementaria del período 2024 que se presenta en el plazo de 2026; sin la
  opción, la renta se integra en la declaración de 2024.
  Fuente: BOE-A-2006-20764, art. 14.3, párrafos primero y segundo.
* El art. 14.2.c, en la redacción consolidada, no regula la prestación por desempleo en la modalidad
  de pago único: regula las ganancias patrimoniales derivadas de ayudas públicas y remite a las
  opciones de las letras g), i), j) y l). La prestación por desempleo en pago único tiene su regla en
  el art. 7.n y, en lo no exento, en la regla general del art. 14.1.a.
  Caso: prestación por desempleo cobrada en pago único en 2025 y destinada a las finalidades del Real
  Decreto 1044/1985: el capítulo III no le da regla especial; se aplica la exención del art. 7.n y,
  en lo no exento, la exigibilidad del art. 14.1.a.
  Fuente: BOE-A-2006-20764, arts. 14.2.c y 7.n (texto consolidado, BOE 25/11/2026).

Lo que no se formaliza:
- [LIRPF 14.2.h] no formalizado en parte: los requisitos del art. 89 del Real Decreto 1060/2015 y la
  política de inversión que reproduce un índice bursátil se reciben como dato
  (`provisionesEnConjuntosSeparadosDeActivos`); su detalle es reglamentario y no está en el capítulo.
- [LIRPF 14.2.k] no formalizado en parte: qué es quita, convenio y conclusión del concurso lo define
  la Ley 22/2003, Concursal (arts. 71 bis, disposición adicional cuarta, 133 y 176), que el modelo no
  formaliza; se recibe la circunstancia y la causa de conclusión como datos.
- [LIRPF 14.3] no formalizado en parte: «en las condiciones que se fijen reglamentariamente» se
  recibe como parámetro (`mesesParaLaComplementaria`), fijado en tres meses por el art. 63.2 RIRPF.
-/

namespace LeyEspanola.IRPF.ImputacionTemporal

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 14.2.d: ¿la opción por la imputación proporcional se ejerce operación a operación?
  `true` = sí, operación a operación (lectura adoptada: el texto dice «el contribuyente podrá optar
  por imputar proporcionalmente las rentas obtenidas en tales operaciones»); `false` = la opción se
  ejerce una sola vez y alcanza a todas las operaciones a plazos del ejercicio.
  Caso: un contribuyente con dos operaciones a plazos en 2024, una con cobros hasta 2025 y otra con
  cobros hasta 2027, ejerce la opción: con `true` puede aplicarla solo a la segunda y tributar la
  primera en el período de la entrega; con `false` la opción alcanza a las dos.
  Fuente: BOE-A-2006-20764, art. 14.2.d, párrafo primero («las rentas obtenidas en tales
  operaciones»). -/
  opcionRentasAPlazosPorOperacion : Bool := true
  /-- Art. 14.2.d: «el período transcurrido entre la entrega o la puesta a disposición y el
  vencimiento del último plazo». ¿Cuenta la puesta a disposición cuando es anterior a la entrega?
  `true` = sí (lectura adoptada: el texto enumera las dos alternativas como punto de partida del
  cómputo); `false` = solo la entrega.
  Caso: puesta a disposición el 1/12/2020, entrega el 1/2/2021 y último plazo el 15/12/2021: con
  `true` el período es de más de un año y la operación es a plazos; con `false` son diez meses y
  medio y no lo es.
  Fuente: BOE-A-2006-20764, art. 14.2.d, párrafo primero. -/
  cuentaDesdeLaPuestaADisposicion : Bool := true
  /-- Art. 14.2.h: la letra excluye su regla especial cuando las provisiones están invertidas en
  instituciones de inversión colectiva predeterminadas o en conjuntos separados de activos (B).
  `true` = la exclusión se aplica (lectura literal adoptada); `false` = la regla se aplica también a
  esos contratos, porque los párrafos siguientes reconocen al tomador la facultad de elegir entre
  ellos.
  Caso: póliza en la que el tomador solo puede elegir entre tres conjuntos separados de activos
  designados en el contrato: con `true` no hay imputación anual de la diferencia de valor
  liquidativo; con `false` sí la hay.
  Fuente: BOE-A-2006-20764, art. 14.2.h, párrafos segundo a sexto. -/
  exclusionDeContratosConIICPredeterminadas : Bool := true

/-! ## Ejercicio y período impositivo (art. 12) -/

/-- Período impositivo: ejercicio, fecha de inicio y fecha de fin. -/
structure PeriodoImpositivo where
  /-- Ejercicio al que se refiere el período. -/
  ejercicio : Nat
  /-- Primer día del período. -/
  inicio : Fecha
  /-- Último día del período. -/
  fin : Fecha
  deriving Repr, DecidableEq

/-- [LIRPF 12.1] El período impositivo general es el año natural del ejercicio: del 1 de enero al 31
de diciembre. -/
def periodoAnioNatural (ejercicio : Nat) : PeriodoImpositivo where
  ejercicio := ejercicio
  inicio := ⟨ejercicio, 1, 1⟩
  fin := ⟨ejercicio, 12, 31⟩

/-- [LIRPF 12.2] [LIRPF 13.2] El impuesto se devenga el último día del período impositivo: el 31 de
diciembre en el período anual y la fecha del fallecimiento en el período abreviado del art. 13. -/
def PeriodoImpositivo.devengo (p : PeriodoImpositivo) : Fecha := p.fin

/-- [LIRPF 12.1] ¿El período va del 1 de enero al 31 de diciembre de su ejercicio? -/
def PeriodoImpositivo.esAnioNatural (p : PeriodoImpositivo) : Bool :=
  p.inicio.anio == p.ejercicio && p.inicio.mes == 1 && p.inicio.dia == 1 &&
    p.fin.anio == p.ejercicio && p.fin.mes == 12 && p.fin.dia == 31

/-- [LIRPF 12.2] ¿Se devenga el impuesto el 31 de diciembre del ejercicio? -/
def PeriodoImpositivo.devengaEl31DeDiciembre (p : PeriodoImpositivo) : Bool :=
  p.devengo.anio == p.ejercicio && p.devengo.mes == 12 && p.devengo.dia == 31

example : (periodoAnioNatural 2024).esAnioNatural = true := by decide
example : (periodoAnioNatural 2024).devengaEl31DeDiciembre = true := by decide
example : (periodoAnioNatural 2024).devengo = ⟨2024, 12, 31⟩ := by decide

/-- [LIRPF 12.1] El período general es el año natural. -/
theorem periodoAnioNatural_es_anio_natural (n : Nat) : (periodoAnioNatural n).esAnioNatural = true := by
  simp [periodoAnioNatural, PeriodoImpositivo.esAnioNatural]

/-- [LIRPF 12.2] El período general devenga el impuesto el 31 de diciembre. -/
theorem periodoAnioNatural_devenga_el_31 (n : Nat) :
    (periodoAnioNatural n).devengaEl31DeDiciembre = true := by
  simp [periodoAnioNatural, PeriodoImpositivo.devengaEl31DeDiciembre, PeriodoImpositivo.devengo]

/-- [LIRPF 12.2] Dos ejercicios consecutivos no comparten ningún período impositivo: el período de
2024 termina el 31/12/2024 y el de 2025 empieza el 1/1/2025. -/
theorem periodos_consecutivos_no_se_solapan (n : Nat) :
    (periodoAnioNatural n).fin = ⟨n, 12, 31⟩ ∧ (periodoAnioNatural (n + 1)).inicio = ⟨n + 1, 1, 1⟩ :=
  ⟨rfl, rfl⟩

/-! ## Período impositivo inferior al año natural (art. 13) -/

/-- [LIRPF 13.1] El fallecimiento se produce en un día distinto al 31 de diciembre. -/
def falleceEnDiaDistintoDel31DeDiciembre (f : Fecha) : Bool :=
  !(f.mes == 12 && f.dia == 31)

/-- [LIRPF 13.2] Período impositivo abreviado: del 1 de enero del ejercicio a la fecha del
fallecimiento, que es el último día del período. -/
def periodoPorFallecimiento (ejercicio : Nat) (f : Fecha) : PeriodoImpositivo where
  ejercicio := ejercicio
  inicio := ⟨ejercicio, 1, 1⟩
  fin := { f with anio := ejercicio }

/-- [LIRPF 13.1] Período impositivo del contribuyente en el ejercicio: el año natural, o el abreviado
si fallece en un día distinto del 31 de diciembre. -/
def periodoDelContribuyente (ejercicio : Nat) (fallecimiento : Option Fecha) : PeriodoImpositivo :=
  match fallecimiento with
  | none => periodoAnioNatural ejercicio
  | some f =>
    if falleceEnDiaDistintoDel31DeDiciembre f then periodoPorFallecimiento ejercicio f
    else periodoAnioNatural ejercicio

/-- [LIRPF 13.1] El período impositivo es inferior al año natural cuando se acorta por fallecimiento. -/
def EsInferiorAlAnioNatural (p : PeriodoImpositivo) : Prop := p.esAnioNatural = false

instance (p : PeriodoImpositivo) : Decidable (EsInferiorAlAnioNatural p) :=
  inferInstanceAs (Decidable (p.esAnioNatural = false))

example : EsInferiorAlAnioNatural (periodoDelContribuyente 2024 (some ⟨2024, 3, 15⟩)) := by decide
example : ¬ EsInferiorAlAnioNatural (periodoDelContribuyente 2024 (some ⟨2024, 12, 31⟩)) := by decide
example : ¬ EsInferiorAlAnioNatural (periodoDelContribuyente 2024 none) := by decide
example : (periodoDelContribuyente 2024 (some ⟨2024, 3, 15⟩)).devengo = ⟨2024, 3, 15⟩ := by decide
example : (periodoDelContribuyente 2024 (some ⟨2024, 12, 31⟩)).devengo = ⟨2024, 12, 31⟩ := by decide
example : (periodoDelContribuyente 2024 (some ⟨2024, 3, 15⟩)).inicio = ⟨2024, 1, 1⟩ := by decide

/-- [LIRPF 13.1] El período es el año natural salvo que el fallecimiento sea en un día distinto del
31 de diciembre. -/
theorem fallecimiento_el_31_no_acorta (n : Nat) :
    periodoDelContribuyente n (some ⟨n, 12, 31⟩) = periodoAnioNatural n := by
  unfold periodoDelContribuyente falleceEnDiaDistintoDel31DeDiciembre
  simp

/-- [LIRPF 13.1] El fallecimiento en un día distinto del 31 de diciembre acorta el período; quien no
fallece conserva el año natural. -/
theorem fallecimiento_acorta_el_periodo (n : Nat) (f : Fecha) :
    (periodoDelContribuyente n (some f)).esAnioNatural =
      !falleceEnDiaDistintoDel31DeDiciembre f := by
  unfold periodoDelContribuyente falleceEnDiaDistintoDel31DeDiciembre
  cases h1 : f.mes == 12 <;> cases h2 : f.dia == 31 <;>
    simp [h1, h2, periodoAnioNatural, periodoPorFallecimiento, PeriodoImpositivo.esAnioNatural]

/-- [LIRPF 13.2] En el período abreviado el impuesto se devenga en la fecha del fallecimiento. -/
theorem devengo_el_dia_del_fallecimiento (n : Nat) (f : Fecha)
    (h : falleceEnDiaDistintoDel31DeDiciembre f = true) :
    (periodoDelContribuyente n (some f)).devengo = { f with anio := n } := by
  unfold periodoDelContribuyente
  simp [h, PeriodoImpositivo.devengo, periodoPorFallecimiento]

/-- [LIRPF 13.2] El período abreviado empieza el 1 de enero del ejercicio del fallecimiento. -/
theorem inicio_del_periodo_abreviado (n : Nat) (f : Fecha) :
    (periodoDelContribuyente n (some f)).inicio = ⟨n, 1, 1⟩ := by
  unfold periodoDelContribuyente
  by_cases h : falleceEnDiaDistintoDel31DeDiciembre f = true
  · simp [h, periodoPorFallecimiento]
  · simp only [Bool.not_eq_true] at h
    simp [h, periodoAnioNatural]

/-- [LIRPF 12.2] [LIRPF 13.1] Solo el período anual devenga el 31 de diciembre: el período abreviado
por fallecimiento en un día distinto devenga en la fecha del fallecimiento y no el 31 de diciembre. -/
theorem devengo_31_solo_en_el_periodo_anual (n : Nat) (f : Fecha)
    (h : falleceEnDiaDistintoDel31DeDiciembre f = true) :
    (periodoDelContribuyente n (some f)).devengaEl31DeDiciembre = false := by
  have hfin : (periodoDelContribuyente n (some f)).devengo = { f with anio := n } :=
    devengo_el_dia_del_fallecimiento n f h
  unfold PeriodoImpositivo.devengaEl31DeDiciembre
  rw [hfin]
  unfold PeriodoImpositivo.devengo falleceEnDiaDistintoDel31DeDiciembre at *
  cases h1 : f.mes == 12 <;> cases h2 : f.dia == 31 <;> simp [h1, h2] at h ⊢

/-! ## Regla general de imputación temporal (art. 14.1) -/

/-- Clases de renta del art. 6.2 a las que el art. 14.1 da un criterio propio de imputación. -/
inductive ClaseRentaImputable where
  /-- Rendimientos del trabajo. -/
  | rendimientoDelTrabajo
  /-- Rendimientos del capital. -/
  | rendimientoDelCapital
  /-- Rendimientos de actividades económicas. -/
  | rendimientoDeActividadEconomica
  /-- Ganancias y pérdidas patrimoniales. -/
  | gananciaOPerdidaPatrimonial
  deriving Repr, DecidableEq

/-- Hecho al que el art. 14.1 anuda la imputación temporal de una renta. -/
inductive HitoImputacion where
  /-- El período en que la renta es exigible por su perceptor. -/
  | exigibilidad
  /-- El período que resulte de la normativa del Impuesto sobre Sociedades. -/
  | normativaImpuestoSociedades
  /-- El período en que tiene lugar la alteración patrimonial. -/
  | alteracionPatrimonial
  deriving Repr, DecidableEq

/-- [LIRPF 14.1.a] [LIRPF 14.1.b] [LIRPF 14.1.c] Hito de imputación de cada clase de renta: el
trabajo y el capital por exigibilidad, las actividades económicas según el Impuesto sobre Sociedades
y las ganancias y pérdidas patrimoniales por la alteración patrimonial. -/
def hitoDeImputacion (clase : ClaseRentaImputable) : HitoImputacion :=
  match clase with
  | .rendimientoDelTrabajo => .exigibilidad
  | .rendimientoDelCapital => .exigibilidad
  | .rendimientoDeActividadEconomica => .normativaImpuestoSociedades
  | .gananciaOPerdidaPatrimonial => .alteracionPatrimonial

example : hitoDeImputacion .rendimientoDelTrabajo = .exigibilidad := by decide
example : hitoDeImputacion .rendimientoDelCapital = .exigibilidad := by decide
example : hitoDeImputacion .rendimientoDeActividadEconomica = .normativaImpuestoSociedades := by decide
example : hitoDeImputacion .gananciaOPerdidaPatrimonial = .alteracionPatrimonial := by decide

/-- Una renta con los tres períodos que el art. 14.1 considera. -/
structure RentaImputable where
  /-- Clase de renta. -/
  clase : ClaseRentaImputable
  /-- Período en que la renta es exigible por su perceptor ([LIRPF 14.1.a]). -/
  periodoExigibilidad : Nat
  /-- Período en que tiene lugar la alteración patrimonial ([LIRPF 14.1.c]). -/
  periodoAlteracionPatrimonial : Nat
  /-- Período que resulta de la normativa del Impuesto sobre Sociedades ([LIRPF 14.1.b]). -/
  periodoNormativaImpuestoSociedades : Nat
  deriving Repr, DecidableEq

/-- Una renta de la clase indicada, con sus tres períodos de referencia. -/
def renta (clase : ClaseRentaImputable) (exigibilidad alteracion sociedades : Nat) : RentaImputable where
  clase := clase
  periodoExigibilidad := exigibilidad
  periodoAlteracionPatrimonial := alteracion
  periodoNormativaImpuestoSociedades := sociedades

/-- [LIRPF 14.1.a] [LIRPF 14.1.b] [LIRPF 14.1.c] Período impositivo al que se imputa la renta según su
clase. -/
def RentaImputable.periodoDeImputacion (r : RentaImputable) : Nat :=
  match hitoDeImputacion r.clase with
  | .exigibilidad => r.periodoExigibilidad
  | .normativaImpuestoSociedades => r.periodoNormativaImpuestoSociedades
  | .alteracionPatrimonial => r.periodoAlteracionPatrimonial

example : (renta .rendimientoDelTrabajo 2023 2024 2025).periodoDeImputacion = 2023 := by decide
example : (renta .rendimientoDelCapital 2023 2024 2025).periodoDeImputacion = 2023 := by decide
example : (renta .rendimientoDeActividadEconomica 2023 2024 2025).periodoDeImputacion = 2025 := by decide
example : (renta .gananciaOPerdidaPatrimonial 2023 2024 2025).periodoDeImputacion = 2024 := by decide

/-- [LIRPF 14.1.a] Los rendimientos del trabajo se imputan al período en que son exigibles por su
perceptor, no al del cobro ni al de la alteración patrimonial. -/
theorem trabajo_al_periodo_de_exigibilidad (e a i : Nat) :
    (renta .rendimientoDelTrabajo e a i).periodoDeImputacion = e := rfl

/-- [LIRPF 14.1.a] Los rendimientos del capital siguen el mismo criterio de exigibilidad. -/
theorem capital_al_periodo_de_exigibilidad (e a i : Nat) :
    (renta .rendimientoDelCapital e a i).periodoDeImputacion = e := rfl

/-- [LIRPF 14.1.b] Los rendimientos de actividades económicas se imputan según la normativa del
Impuesto sobre Sociedades, no por exigibilidad ni por cobro. -/
theorem actividad_economica_segun_el_impuesto_sobre_sociedades (e a i : Nat) :
    (renta .rendimientoDeActividadEconomica e a i).periodoDeImputacion = i := rfl

/-- [LIRPF 14.1.c] Las ganancias y pérdidas patrimoniales se imputan al período en que tiene lugar la
alteración patrimonial. -/
theorem ganancia_al_periodo_de_la_alteracion (e a i : Nat) :
    (renta .gananciaOPerdidaPatrimonial e a i).periodoDeImputacion = a := rfl

/-- [LIRPF 14.1.a] Dos rendimientos del trabajo exigibles en el mismo período se imputan al mismo
período aunque se cobren en años distintos: el cobro no desplaza la imputación. -/
theorem trabajo_misma_exigibilidad_misma_imputacion (e a i a' i' : Nat) :
    (renta .rendimientoDelTrabajo e a i).periodoDeImputacion =
      (renta .rendimientoDelTrabajo e a' i').periodoDeImputacion := rfl

/-- [LIRPF 14.1.c] La exigibilidad tampoco desplaza una ganancia patrimonial: dos ganancias con la
misma alteración patrimonial se imputan al mismo período. -/
theorem ganancia_misma_alteracion_misma_imputacion (e e' a i i' : Nat) :
    (renta .gananciaOPerdidaPatrimonial e a i).periodoDeImputacion =
      (renta .gananciaOPerdidaPatrimonial e' a i').periodoDeImputacion := rfl

/-- [LIRPF 14.1.b] [LIRPF 14.2.g] [LIRPF 14.2.i] [LIRPF 14.2.j] [LIRPF 14.2.l] Los períodos en que se
imputa una ayuda que puede fraccionarse por cuartas partes: el de obtención y los tres siguientes. -/
def periodosPorCuartasPartes (periodoObtencion : Nat) : List Nat :=
  [periodoObtencion, periodoObtencion + 1, periodoObtencion + 2, periodoObtencion + 3]

example : periodosPorCuartasPartes 2023 = [2023, 2024, 2025, 2026] := by decide
example : periodosPorCuartasPartes 2026 = [2026, 2027, 2028, 2029] := by decide

/-- [LIRPF 14.1.b] La opción de cuartas partes son cuatro períodos, no tres ni cinco. -/
theorem cuartasPartes_son_cuatro (p : Nat) : (periodosPorCuartasPartes p).length = 4 := by
  simp [periodosPorCuartasPartes]

/-- [LIRPF 14.1.b] [LIRPF 14.2.l] Ayudas públicas para la primera instalación de jóvenes agricultores
previstas en el Marco Nacional de Desarrollo Rural de España. -/
structure AyudaJovenesAgricultores where
  /-- Está prevista en el Marco Nacional de Desarrollo Rural de España. -/
  marcoNacionalDeDesarrolloRural : Bool
  /-- Se destina a la primera instalación del joven agricultor. -/
  primeraInstalacion : Bool
  /-- Se destina a la adquisición de una participación en el capital de empresas agrícolas
  societarias ([LIRPF 14.2.l]). -/
  destinadaACapitalDeEmpresaAgricolaSocietaria : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.1.b] ¿La ayuda puede imputarse por cuartas partes? Basta con que sea una ayuda del Marco
Nacional para la primera instalación: el destino societario del art. 14.2.l es un supuesto añadido,
no un requisito de la opción general. -/
def AyudaJovenesAgricultores.puedeImputarsePorCuartasPartes
    (a : AyudaJovenesAgricultores) : Prop :=
  a.marcoNacionalDeDesarrolloRural = true ∧ a.primeraInstalacion = true

instance (a : AyudaJovenesAgricultores) : Decidable a.puedeImputarsePorCuartasPartes :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨true, true, false⟩ : AyudaJovenesAgricultores).puedeImputarsePorCuartasPartes := by
  decide
example : (⟨true, true, true⟩ : AyudaJovenesAgricultores).puedeImputarsePorCuartasPartes := by
  decide
example : ¬ (⟨true, false, false⟩ : AyudaJovenesAgricultores).puedeImputarsePorCuartasPartes := by
  decide
example : ¬ (⟨false, true, true⟩ : AyudaJovenesAgricultores).puedeImputarsePorCuartasPartes := by
  decide

/-- [LIRPF 14.1.b] Períodos de imputación de la ayuda: los cuatro de la opción si se ejerce, y solo el
de obtención si no se ejerce o si la ayuda no es de las previstas. -/
def AyudaJovenesAgricultores.periodosDeImputacion (a : AyudaJovenesAgricultores)
    (periodoObtencion : Nat) (optaPorCuartasPartes : Bool) : List Nat :=
  if a.marcoNacionalDeDesarrolloRural && a.primeraInstalacion && optaPorCuartasPartes then
    periodosPorCuartasPartes periodoObtencion
  else [periodoObtencion]

/-- [LIRPF 14.1.b] La opción de cuartas partes es facultativa: sin ejercerla, la ayuda se imputa al
período en que se obtiene. -/
theorem ayuda_sin_opcion_al_periodo_de_obtencion (a : AyudaJovenesAgricultores) (p : Nat) :
    a.periodosDeImputacion p false = [p] := by
  simp [AyudaJovenesAgricultores.periodosDeImputacion]

/-- [LIRPF 14.1.b] Ejercida la opción sobre una ayuda del Marco Nacional para la primera instalación,
la ayuda se imputa por cuartas partes. -/
theorem ayuda_con_opcion_por_cuartas_partes (a : AyudaJovenesAgricultores) (p : Nat)
    (h : a.marcoNacionalDeDesarrolloRural = true) (h2 : a.primeraInstalacion = true) :
    a.periodosDeImputacion p true = periodosPorCuartasPartes p := by
  simp [AyudaJovenesAgricultores.periodosDeImputacion, h, h2]

/-- [LIRPF 14.1.b] Una ayuda que no está en el Marco Nacional de Desarrollo Rural no puede imputarse
por cuartas partes aunque el contribuyente lo pretenda. -/
theorem ayuda_fuera_del_marco_no_admite_cuartas_partes (a : AyudaJovenesAgricultores) (p : Nat)
    (h : a.marcoNacionalDeDesarrolloRural = false) :
    a.periodosDeImputacion p true = [p] := by
  simp [AyudaJovenesAgricultores.periodosDeImputacion, h]

/-! ## Reglas especiales: pendencia de resolución judicial (art. 14.2.a) -/

/-- [LIRPF 14.2.a] Renta no satisfecha en todo o en parte porque está pendiente de resolución judicial
la determinación del derecho a su percepción o de su cuantía. -/
structure RentaPendienteDeResolucionJudicial where
  /-- Se ha dejado de satisfacer la totalidad o parte de la renta. -/
  noSatisfechaTotalidadOParte : Bool
  /-- La determinación del derecho a la percepción o de la cuantía está pendiente de resolución
  judicial. -/
  pendienteDeResolucionJudicial : Bool
  /-- La resolución judicial ha adquirido firmeza. -/
  resolucionFirme : Bool
  /-- Período en que la renta habría sido exigible de no mediar la pendencia. -/
  periodoDeExigibilidad : Nat
  /-- Período en que la resolución judicial adquiere firmeza. -/
  periodoDeFirmeza : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.a] Concurren las circunstancias de la letra a): renta no satisfecha y pendiente de
resolución judicial. -/
def RentaPendienteDeResolucionJudicial.concurrenLasCircunstancias
    (r : RentaPendienteDeResolucionJudicial) : Bool :=
  r.noSatisfechaTotalidadOParte && r.pendienteDeResolucionJudicial

/-- [LIRPF 14.2.a] ¿La renta se imputa ya? Solo cuando la resolución adquiere firmeza. -/
def RentaPendienteDeResolucionJudicial.periodoDeImputacion
    (r : RentaPendienteDeResolucionJudicial) : Option Nat :=
  if r.resolucionFirme then some r.periodoDeFirmeza else none

example : (⟨true, true, true, 2022, 2025⟩ : RentaPendienteDeResolucionJudicial).periodoDeImputacion
    = some 2025 := by decide
example : (⟨true, true, false, 2022, 2025⟩ : RentaPendienteDeResolucionJudicial).periodoDeImputacion
    = none := by decide
example : (⟨true, true, true, 2022, 2025⟩ : RentaPendienteDeResolucionJudicial).concurrenLasCircunstancias
    = true := by decide
example : (⟨false, true, true, 2022, 2025⟩ : RentaPendienteDeResolucionJudicial).concurrenLasCircunstancias
    = false := by decide

/-- [LIRPF 14.2.a] Mientras la resolución judicial no es firme no se imputa nada: la renta no se
imputa al período en que habría sido exigible. -/
theorem pendencia_sin_firmeza_no_imputa (r : RentaPendienteDeResolucionJudicial)
    (h : r.resolucionFirme = false) : r.periodoDeImputacion = none := by
  simp [RentaPendienteDeResolucionJudicial.periodoDeImputacion, h]

/-- [LIRPF 14.2.a] Con la resolución firme, la renta se imputa al período en que adquiere firmeza. -/
theorem pendencia_imputa_al_periodo_de_firmeza (r : RentaPendienteDeResolucionJudicial)
    (h : r.resolucionFirme = true) : r.periodoDeImputacion = some r.periodoDeFirmeza := by
  simp [RentaPendienteDeResolucionJudicial.periodoDeImputacion, h]

/-- [LIRPF 14.2.a] Si la firmeza cae en un período distinto del de exigibilidad, la imputación no es la
que habría correspondido sin la pendencia. -/
theorem pendencia_desplaza_la_imputacion (r : RentaPendienteDeResolucionJudicial)
    (h : r.resolucionFirme = true) (hd : r.periodoDeFirmeza ≠ r.periodoDeExigibilidad) :
    r.periodoDeImputacion ≠ some r.periodoDeExigibilidad := by
  rw [pendencia_imputa_al_periodo_de_firmeza r h]
  intro hc
  exact hd (Option.some.inj hc)

/-! ## Reglas especiales: atrasos de rendimientos del trabajo (art. 14.2.b) -/

/-- [LIRPF 14.2.b] Rendimientos del trabajo percibidos en un período distinto al de exigibilidad por
circunstancias justificadas no imputables al contribuyente. -/
structure AtrasoDeRendimientosDelTrabajo where
  /-- Concurren circunstancias justificadas. -/
  circunstanciasJustificadas : Bool
  /-- Las circunstancias no son imputables al contribuyente. -/
  noImputableAlContribuyente : Bool
  /-- Se perciben en un período distinto al de exigibilidad. -/
  percibidoEnPeriodoDistinto : Bool
  /-- Período en que fueron exigibles. -/
  periodoDeExigibilidad : Nat
  /-- Período en que se perciben. -/
  periodoDePercepcion : Nat
  /-- Fecha en que se perciben. -/
  fechaDePercepcion : Fecha
  /-- Final del inmediato siguiente plazo de declaraciones por el impuesto. -/
  fechaFinalDelPlazoDeDeclaraciones : Fecha
  /-- Fecha de presentación de la autoliquidación complementaria. -/
  fechaDePresentacion : Fecha
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.b] Concurren las circunstancias de la letra b). -/
def AtrasoDeRendimientosDelTrabajo.concurrenLasCircunstancias
    (a : AtrasoDeRendimientosDelTrabajo) : Bool :=
  a.circunstanciasJustificadas && a.noImputableAlContribuyente && a.percibidoEnPeriodoDistinto

/-- [LIRPF 14.2.b] La autoliquidación complementaria se presenta en el plazo que media entre la fecha
en que se perciben los rendimientos y el final del inmediato siguiente plazo de declaraciones. -/
def AtrasoDeRendimientosDelTrabajo.enPlazoDePresentacion
    (a : AtrasoDeRendimientosDelTrabajo) : Bool :=
  Fecha.le a.fechaDePercepcion a.fechaDePresentacion &&
    Fecha.le a.fechaDePresentacion a.fechaFinalDelPlazoDeDeclaraciones

/-- [LIRPF 14.2.b] Los rendimientos se imputan al período en que fueron exigibles. -/
def AtrasoDeRendimientosDelTrabajo.periodoDeImputacion
    (a : AtrasoDeRendimientosDelTrabajo) : Nat :=
  a.periodoDeExigibilidad

/-- Efectos de una autoliquidación complementaria: sanción, intereses de demora y recargo. -/
structure EfectosLiquidacion where
  /-- Se exige sanción. -/
  sancion : Bool
  /-- Se exigen intereses de demora. -/
  interesesDeDemora : Bool
  /-- Se exige recargo. -/
  recargo : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.b] El régimen del precepto: sin sanción, ni intereses de demora ni recargo alguno. -/
def sinSancionNiInteresesNiRecargo : EfectosLiquidacion :=
  { sancion := false, interesesDeDemora := false, recargo := false }

/-- ¿La liquidación queda libre de sanción, intereses y recargo? -/
def EfectosLiquidacion.exento (e : EfectosLiquidacion) : Prop :=
  e.sancion = false ∧ e.interesesDeDemora = false ∧ e.recargo = false

instance (e : EfectosLiquidacion) : Decidable e.exento :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIRPF 14.2.b] Efectos de la autoliquidación complementaria del atraso. Fuera del supuesto del
precepto se aplican los efectos generales, que el módulo recibe como parámetro. -/
def efectosComplementaria (a : AtrasoDeRendimientosDelTrabajo)
    (efectosGenerales : EfectosLiquidacion) : EfectosLiquidacion :=
  if a.concurrenLasCircunstancias && a.enPlazoDePresentacion then sinSancionNiInteresesNiRecargo
  else efectosGenerales

example : sinSancionNiInteresesNiRecargo.exento := by decide
example : ¬ ({ sancion := true, interesesDeDemora := false, recargo := false } :
    EfectosLiquidacion).exento := by decide
example : ¬ ({ sancion := false, interesesDeDemora := true, recargo := false } :
    EfectosLiquidacion).exento := by decide
example : (⟨true, true, true, 2022, 2025, ⟨2025, 5, 2⟩, ⟨2026, 6, 30⟩, ⟨2025, 5, 20⟩⟩
    : AtrasoDeRendimientosDelTrabajo).concurrenLasCircunstancias = true := by decide
example : (⟨true, true, true, 2022, 2025, ⟨2025, 5, 2⟩, ⟨2026, 6, 30⟩, ⟨2025, 5, 20⟩⟩
    : AtrasoDeRendimientosDelTrabajo).periodoDeImputacion = 2022 := by decide
example : (⟨true, true, true, 2022, 2025, ⟨2025, 5, 2⟩, ⟨2026, 6, 30⟩, ⟨2025, 5, 20⟩⟩
    : AtrasoDeRendimientosDelTrabajo).enPlazoDePresentacion = true := by decide
example : (⟨false, true, true, 2022, 2025, ⟨2025, 5, 2⟩, ⟨2026, 6, 30⟩, ⟨2025, 5, 20⟩⟩
    : AtrasoDeRendimientosDelTrabajo).concurrenLasCircunstancias = false := by decide

/-- [LIRPF 14.2.b] Con las circunstancias justificadas y la complementaria en plazo, no hay sanción,
ni intereses de demora ni recargo, sean cuales sean los efectos generales. -/
theorem atraso_sin_sancion_ni_intereses_ni_recargo (a : AtrasoDeRendimientosDelTrabajo)
    (generales : EfectosLiquidacion) (h : a.concurrenLasCircunstancias = true)
    (hp : a.enPlazoDePresentacion = true) :
    (efectosComplementaria a generales).exento := by
  simp [efectosComplementaria, h, hp, sinSancionNiInteresesNiRecargo, EfectosLiquidacion.exento]

/-- [LIRPF 14.2.b] El atraso se imputa al período de exigibilidad y no al de percepción. -/
theorem atraso_no_se_imputa_al_periodo_de_percepcion (a : AtrasoDeRendimientosDelTrabajo)
    (h : a.periodoDePercepcion ≠ a.periodoDeExigibilidad) :
    a.periodoDeImputacion ≠ a.periodoDePercepcion := by
  intro hc
  exact h hc.symm

/-- [LIRPF 14.2.b] Fuera del plazo de presentación no se aplica el régimen de la letra b): la
complementaria no queda sin recargo por el solo hecho de que concurran las circunstancias. -/
theorem complementaria_fuera_de_plazo_no_se_exime (a : AtrasoDeRendimientosDelTrabajo)
    (generales : EfectosLiquidacion) (h : a.enPlazoDePresentacion = false) :
    efectosComplementaria a generales = generales := by
  simp [efectosComplementaria, h]

/-! ## Reglas especiales: atrasos por pendencia judicial (art. 14.2.b, párrafo primero) -/

/-- [LIRPF 14.2.b] Cuando concurren las circunstancias del art. 14.2.a, los rendimientos del trabajo se
consideran exigibles en el período en que la resolución judicial adquiere firmeza. -/
def exigibilidadDelTrabajoConPendenciaJudicial (r : RentaPendienteDeResolucionJudicial)
    (exigibilidadOrdinaria : Nat) : Nat :=
  if r.concurrenLasCircunstancias then r.periodoDeFirmeza else exigibilidadOrdinaria

/-- [LIRPF 14.2.b] Con pendencia de resolución judicial la exigibilidad se traslada al período de
firmeza, y es ahí donde el rendimiento se imputa. -/
theorem pendencia_traslada_la_exigibilidad (r : RentaPendienteDeResolucionJudicial)
    (e : Nat) (h : r.concurrenLasCircunstancias = true) :
    exigibilidadDelTrabajoConPendenciaJudicial r e = r.periodoDeFirmeza := by
  simp [exigibilidadDelTrabajoConPendenciaJudicial, h]

/-- [LIRPF 14.2.b] Sin las circunstancias del art. 14.2.a rige la exigibilidad ordinaria. -/
theorem sin_pendencia_rige_la_exigibilidad_ordinaria (r : RentaPendienteDeResolucionJudicial)
    (e : Nat) (h : r.noSatisfechaTotalidadOParte = false) :
    exigibilidadDelTrabajoConPendenciaJudicial r e = e := by
  simp [exigibilidadDelTrabajoConPendenciaJudicial, RentaPendienteDeResolucionJudicial.concurrenLasCircunstancias, h]

/-! ## Reglas especiales: ganancias patrimoniales por ayudas públicas (art. 14.2.c) -/

/-- [LIRPF 14.2.c] Ganancia patrimonial derivada de una ayuda pública. -/
structure GananciaPorAyudaPublica where
  /-- Período en que tiene lugar el cobro de la ayuda. -/
  periodoDeCobro : Nat
  /-- La ayuda es de las que admiten la opción de cuartas partes (letras g, i, j y l). -/
  admiteOpcionDeCuartasPartes : Bool
  /-- El contribuyente ejerce la opción de cuartas partes. -/
  optaPorCuartasPartes : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.c] La ganancia se imputa al período del cobro; la opción de las letras g), i), j) y l)
la reparte por cuartas partes cuando la ayuda la admite. -/
def GananciaPorAyudaPublica.periodosDeImputacion (g : GananciaPorAyudaPublica) : List Nat :=
  if g.admiteOpcionDeCuartasPartes && g.optaPorCuartasPartes then
    periodosPorCuartasPartes g.periodoDeCobro
  else [g.periodoDeCobro]

example : (⟨2024, false, false⟩ : GananciaPorAyudaPublica).periodosDeImputacion = [2024] := by decide
example : (⟨2024, false, true⟩ : GananciaPorAyudaPublica).periodosDeImputacion = [2024] := by decide
example : (⟨2024, true, false⟩ : GananciaPorAyudaPublica).periodosDeImputacion = [2024] := by decide
example : (⟨2024, true, true⟩ : GananciaPorAyudaPublica).periodosDeImputacion
    = [2024, 2025, 2026, 2027] := by decide

/-- [LIRPF 14.2.c] Sin ejercer la opción de cuartas partes, la ganancia por ayuda pública se imputa al
período del cobro. -/
theorem ayuda_publica_al_periodo_del_cobro (g : GananciaPorAyudaPublica)
    (h : (g.admiteOpcionDeCuartasPartes && g.optaPorCuartasPartes) = false) :
    g.periodosDeImputacion = [g.periodoDeCobro] := by
  simp [GananciaPorAyudaPublica.periodosDeImputacion, h]

/-- [LIRPF 14.2.c] Ejercida la opción sobre una ayuda que la admite, la ganancia se imputa por cuartas
partes desde el cobro. -/
theorem ayuda_publica_por_cuartas_partes (g : GananciaPorAyudaPublica)
    (h : g.admiteOpcionDeCuartasPartes = true) (h2 : g.optaPorCuartasPartes = true) :
    g.periodosDeImputacion = periodosPorCuartasPartes g.periodoDeCobro := by
  simp [GananciaPorAyudaPublica.periodosDeImputacion, h, h2]

/-- [LIRPF 14.2.c] La opción de cuartas partes no existe para una ayuda que no la admite: el
contribuyente que la pretende sigue imputando al período del cobro. -/
theorem opcion_no_disponible_no_reparte (g : GananciaPorAyudaPublica)
    (h : g.admiteOpcionDeCuartasPartes = false) (_h2 : g.optaPorCuartasPartes = true) :
    g.periodosDeImputacion = [g.periodoDeCobro] := by
  simp [GananciaPorAyudaPublica.periodosDeImputacion, h]

/-! ## Reglas especiales: operaciones a plazos o con precio aplazado (art. 14.2.d) -/

/-- Suma años a una fecha conservando mes y día. -/
def sumarAnios (f : Fecha) (n : Nat) : Fecha := { f with anio := f.anio + n }

/-- [LIRPF 14.2.d] «El período transcurrido entre la entrega o la puesta a disposición y el vencimiento
del último plazo sea superior al año»: el vencimiento es posterior al mismo día del año siguiente. -/
def masDeUnAnio (entrega vencimiento : Fecha) : Bool := Fecha.lt (sumarAnios entrega 1) vencimiento

example : masDeUnAnio ⟨2020, 3, 15⟩ ⟨2021, 3, 15⟩ = false := by decide
example : masDeUnAnio ⟨2020, 3, 15⟩ ⟨2021, 3, 16⟩ = true := by decide
example : masDeUnAnio ⟨2020, 12, 31⟩ ⟨2021, 12, 31⟩ = false := by decide
example : masDeUnAnio ⟨2020, 12, 31⟩ ⟨2022, 1, 1⟩ = true := by decide

/-- [LIRPF 14.2.d] Operación a plazos o con precio aplazado. -/
structure OperacionAPlazos where
  /-- El precio se percibe, total o parcialmente, mediante pagos sucesivos. -/
  pagosSucesivos : Bool
  /-- Fecha de la entrega. -/
  entrega : Fecha
  /-- Fecha de la puesta a disposición, si la hubo. -/
  puestaADisposicion : Option Fecha
  /-- Vencimiento del último plazo. -/
  vencimientoUltimoPlazo : Fecha
  /-- Período en que se entrega el bien o se presta el servicio. -/
  periodoDeEntrega : Nat
  /-- El contribuyente opta por la imputación proporcional a los cobros. -/
  optaPorImputacionProporcional : Bool
  /-- La operación deriva de un contrato de rentas vitalicias o temporales. -/
  rentaVitaliciaOTemporal : Bool
  /-- Período en que se transmiten en firme los efectos cambiarios, si los hubo. -/
  periodoDeTransmisionDeEfectos : Option Nat
  /-- Períodos en que se hacen exigibles los cobros sucesivos. -/
  periodosDeCobro : List Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.d] Fecha desde la que se cuenta el período: la entrega o, si el criterio lo admite y es
anterior, la puesta a disposición. -/
def OperacionAPlazos.fechaDeReferencia (o : OperacionAPlazos) (c : Criterios := {}) : Fecha :=
  match o.puestaADisposicion with
  | none => o.entrega
  | some p => if c.cuentaDesdeLaPuestaADisposicion && Fecha.lt p o.entrega then p else o.entrega

/-- [LIRPF 14.2.d] ¿Es una operación a plazos o con precio aplazado? Precio por pagos sucesivos y más de
un año entre la entrega o la puesta a disposición y el vencimiento del último plazo. -/
def OperacionAPlazos.esOperacionAPlazosB (o : OperacionAPlazos) (c : Criterios := {}) : Bool :=
  o.pagosSucesivos && masDeUnAnio (o.fechaDeReferencia c) o.vencimientoUltimoPlazo

/-- [LIRPF 14.2.d] La operación es a plazos o con precio aplazado. -/
def OperacionAPlazos.EsOperacionAPlazos (o : OperacionAPlazos) (c : Criterios := {}) : Prop :=
  o.esOperacionAPlazosB c = true

instance (o : OperacionAPlazos) (c : Criterios) : Decidable (o.EsOperacionAPlazos c) :=
  inferInstanceAs (Decidable (o.esOperacionAPlazosB c = true))

/-- [LIRPF 14.2.d] ¿Alcanza la opción a esta operación? Por operación si el criterio lo permite; si no,
la opción se ejerce una sola vez para todas las operaciones a plazos del ejercicio. -/
def OperacionAPlazos.opcionAlcanza (o : OperacionAPlazos) (opcionGlobal : Bool)
    (c : Criterios := {}) : Bool :=
  if c.opcionRentasAPlazosPorOperacion then o.optaPorImputacionProporcional
  else opcionGlobal || o.optaPorImputacionProporcional

/-- [LIRPF 14.2.d] Períodos en que se imputa la renta de la operación. Las rentas vitalicias y
temporales quedan fuera «en ningún caso». En los demás supuestos manda el párrafo segundo: si el precio
se instrumentó con efectos cambiarios transmitidos en firme antes del vencimiento, la renta se imputa al
período de la transmisión; y si no, se imputa a los períodos de los cobros cuando se ha optado y la
operación es a plazos. -/
def OperacionAPlazos.periodosDeImputacion (o : OperacionAPlazos) (opcionGlobal : Bool := false)
    (c : Criterios := {}) : List Nat :=
  if o.rentaVitaliciaOTemporal then [o.periodoDeEntrega]
  else
    match o.periodoDeTransmisionDeEfectos with
    | some p => [p]
    | none =>
      if o.esOperacionAPlazosB c && o.opcionAlcanza opcionGlobal c then o.periodosDeCobro
      else [o.periodoDeEntrega]

/-- Una operación a plazos con pagos sucesivos hasta 2027. -/
def operacionAPlazosEjemplo : OperacionAPlazos where
  pagosSucesivos := true
  entrega := ⟨2024, 3, 15⟩
  puestaADisposicion := none
  vencimientoUltimoPlazo := ⟨2027, 3, 15⟩
  periodoDeEntrega := 2024
  optaPorImputacionProporcional := true
  rentaVitaliciaOTemporal := false
  periodoDeTransmisionDeEfectos := none
  periodosDeCobro := [2024, 2025, 2026, 2027]

example : operacionAPlazosEjemplo.esOperacionAPlazosB = true := by decide
example : operacionAPlazosEjemplo.EsOperacionAPlazos := by decide
example : ¬ ({ operacionAPlazosEjemplo with vencimientoUltimoPlazo := ⟨2025, 3, 15⟩ } :
    OperacionAPlazos).EsOperacionAPlazos := by decide
example : operacionAPlazosEjemplo.periodosDeImputacion = [2024, 2025, 2026, 2027] := by decide
example : operacionAPlazosEjemplo.periodosDeImputacion false { cuentaDesdeLaPuestaADisposicion := false }
    = [2024, 2025, 2026, 2027] := by decide
example : (operacionAPlazosEjemplo.periodosDeImputacion false { opcionRentasAPlazosPorOperacion := false })
    = [2024, 2025, 2026, 2027] := by decide

/-- Sin pagos sucesivos no hay operación a plazos aunque el último plazo venza años después. -/
example : ({ operacionAPlazosEjemplo with pagosSucesivos := false } :
    OperacionAPlazos).esOperacionAPlazosB = false := by decide

/-- [LIRPF 14.2.d] Con pagos sucesivos pero el último plazo dentro del año, no hay operación a plazos. -/
example : ({ operacionAPlazosEjemplo with vencimientoUltimoPlazo := ⟨2025, 3, 15⟩ } :
    OperacionAPlazos).esOperacionAPlazosB = false := by decide

/-- [LIRPF 14.2.d] Operación con la puesta a disposición anterior a la entrega. -/
def operacionConPuestaADisposicion : OperacionAPlazos where
  pagosSucesivos := true
  entrega := ⟨2024, 3, 15⟩
  puestaADisposicion := some ⟨2023, 3, 14⟩
  vencimientoUltimoPlazo := ⟨2025, 3, 14⟩
  periodoDeEntrega := 2023
  optaPorImputacionProporcional := true
  rentaVitaliciaOTemporal := false
  periodoDeTransmisionDeEfectos := none
  periodosDeCobro := [2023, 2024]

/-- [LIRPF 14.2.d] La misma operación, derivada de un contrato de renta vitalicia y con el precio
instrumentado en efectos cambiarios. -/
def operacionVitaliciaConEfectos : OperacionAPlazos where
  pagosSucesivos := true
  entrega := ⟨2024, 3, 15⟩
  puestaADisposicion := none
  vencimientoUltimoPlazo := ⟨2027, 3, 15⟩
  periodoDeEntrega := 2024
  optaPorImputacionProporcional := true
  rentaVitaliciaOTemporal := true
  periodoDeTransmisionDeEfectos := some 2025
  periodosDeCobro := [2024, 2025, 2026, 2027]

/-- [LIRPF 14.2.d] «En ningún caso»: la operación derivada de un contrato de renta vitalicia no recibe el
tratamiento de la operación a plazos ni el del párrafo de los efectos cambiarios: se imputa al período
en que se constituye. -/
example : operacionVitaliciaConEfectos.periodosDeImputacion = [2024] := by decide

/-- [LIRPF 14.2.d] Si la puesta a disposición es anterior a la entrega y el criterio la computa, el
período supera el año; sin ese criterio, no. -/
example : operacionConPuestaADisposicion.esOperacionAPlazosB = true := by decide
example : operacionConPuestaADisposicion.esOperacionAPlazosB
    { cuentaDesdeLaPuestaADisposicion := false } = false := by decide

/-- [LIRPF 14.2.d] Ejercitada la opción, la renta se imputa a los períodos en que los cobros se hacen
exigibles, y no al de la entrega. -/
theorem operacion_a_plazos_imputa_a_los_cobros (o : OperacionAPlazos) (c : Criterios)
    (hefectos : o.periodoDeTransmisionDeEfectos = none) (hvitalicia : o.rentaVitaliciaOTemporal = false)
    (haplazos : o.esOperacionAPlazosB c = true) (hopcion : o.opcionAlcanza true c = true) :
    o.periodosDeImputacion true c = o.periodosDeCobro := by
  simp [OperacionAPlazos.periodosDeImputacion, hefectos, hvitalicia, haplazos, hopcion]

/-- [LIRPF 14.2.d] Sin la opción, la renta se imputa al período de la entrega. -/
theorem operacion_a_plazos_sin_opcion (o : OperacionAPlazos) (c : Criterios)
    (hefectos : o.periodoDeTransmisionDeEfectos = none) (hvitalicia : o.rentaVitaliciaOTemporal = false)
    (hopcion : o.opcionAlcanza false c = false) :
    o.periodosDeImputacion false c = [o.periodoDeEntrega] := by
  simp [OperacionAPlazos.periodosDeImputacion, hefectos, hvitalicia, hopcion]

/-- [LIRPF 14.2.d] Párrafo segundo: si los efectos cambiarios se transmiten en firme antes del
vencimiento, la renta se imputa al período de la transmisión, aunque la operación sea a plazos y se
haya optado por la imputación proporcional. -/
theorem efectos_cambiarios_al_periodo_de_la_transmision (o : OperacionAPlazos) (p : Nat)
    (h : o.periodoDeTransmisionDeEfectos = some p) (hv : o.rentaVitaliciaOTemporal = false)
    (opcionGlobal : Bool) (c : Criterios) :
    o.periodosDeImputacion opcionGlobal c = [p] := by
  simp [OperacionAPlazos.periodosDeImputacion, h, hv]

/-- [LIRPF 14.2.d] Párrafo tercero: las operaciones derivadas de contratos de rentas vitalicias o
temporales no tienen el tratamiento de la operación a plazos para el transmitente. -/
theorem renta_vitalicia_excluida (o : OperacionAPlazos) (opcionGlobal : Bool) (c : Criterios)
    (h : o.rentaVitaliciaOTemporal = true) :
    o.periodosDeImputacion opcionGlobal c = [o.periodoDeEntrega] := by
  simp [OperacionAPlazos.periodosDeImputacion, h]

/-- [LIRPF 14.2.d] Por operación, una operación sin opción no queda alcanzada aunque el contribuyente
haya optado por otra. -/
theorem opcion_por_operacion_no_arrastra (o : OperacionAPlazos)
    (h : o.optaPorImputacionProporcional = false) :
    o.opcionAlcanza true { opcionRentasAPlazosPorOperacion := true } = false := by
  simp [OperacionAPlazos.opcionAlcanza, h]

/-- [LIRPF 14.2.d] Con la opción única, ejercerla alcanza a todas las operaciones a plazos del
contribuyente, también a las que no la pidieron. -/
theorem opcion_unica_alcanza_a_todas (o : OperacionAPlazos) :
    o.opcionAlcanza true { opcionRentasAPlazosPorOperacion := false } = true := by
  simp [OperacionAPlazos.opcionAlcanza]

/-- [LIRPF 14.2.d] Párrafo tercero: cuando se transmiten bienes o derechos a cambio de una renta
vitalicia o temporal, la ganancia o pérdida patrimonial del rentista se imputa al período en que se
constituye la renta. -/
structure RentaVitaliciaDelRentista where
  /-- Período en que se constituye la renta. -/
  periodoDeConstitucionDeLaRenta : Nat
  /-- Período en que se cobra la primera anualidad. -/
  periodoDelPrimerCobro : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.d] La ganancia o pérdida del rentista se imputa al período de constitución de la renta. -/
def RentaVitaliciaDelRentista.periodoDeImputacion (r : RentaVitaliciaDelRentista) : Nat :=
  r.periodoDeConstitucionDeLaRenta

example : (⟨2024, 2025⟩ : RentaVitaliciaDelRentista).periodoDeImputacion = 2024 := by decide

/-- [LIRPF 14.2.d] El rentista no imputa la ganancia al período del primer cobro de la renta. -/
theorem rentista_no_imputa_al_primer_cobro (r : RentaVitaliciaDelRentista)
    (h : r.periodoDelPrimerCobro ≠ r.periodoDeConstitucionDeLaRenta) :
    r.periodoDeImputacion ≠ r.periodoDelPrimerCobro := by
  intro hc
  exact h hc.symm

/-! ## Reglas especiales: diferencias de divisas (art. 14.2.e) -/

/-- Momento en que se cobra o se paga el saldo en divisas. -/
inductive MomentoDeCobroOPago where
  /-- Cobro del saldo. -/
  | cobro
  /-- Pago del saldo. -/
  | pago
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.e] Diferencias en las cuentas representativas de saldos en divisas o en moneda
extranjera por la modificación de sus cotizaciones. -/
structure DiferenciaPorDivisas where
  /-- Período en que se modifica la cotización. -/
  periodoDeLaModificacionDeLaCotizacion : Nat
  /-- Momento del cobro o del pago. -/
  momento : MomentoDeCobroOPago
  /-- Período en que se cobra. -/
  periodoDelCobro : Nat
  /-- Período en que se paga. -/
  periodoDelPago : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.e] La diferencia se imputa en el momento del cobro o del pago respectivo. -/
def DiferenciaPorDivisas.periodoDeImputacion (d : DiferenciaPorDivisas) : Nat :=
  match d.momento with
  | .cobro => d.periodoDelCobro
  | .pago => d.periodoDelPago

example : (⟨2023, .cobro, 2024, 2025⟩ : DiferenciaPorDivisas).periodoDeImputacion = 2024 := by decide
example : (⟨2023, .pago, 2024, 2026⟩ : DiferenciaPorDivisas).periodoDeImputacion = 2026 := by decide

/-- [LIRPF 14.2.e] La diferencia no se imputa cuando cambia la cotización, sino al cobrar o al pagar. -/
theorem divisas_al_cobro_no_a_la_modificacion (d : DiferenciaPorDivisas)
    (hm : d.momento = .cobro) (h : d.periodoDelCobro ≠ d.periodoDeLaModificacionDeLaCotizacion) :
    d.periodoDeImputacion ≠ d.periodoDeLaModificacionDeLaCotizacion := by
  simp [DiferenciaPorDivisas.periodoDeImputacion, hm]
  exact h

/-! ## Reglas especiales: rentas estimadas (art. 14.2.f) -/

/-- [LIRPF 14.2.f] Renta estimada del art. 6.5: prestaciones de bienes, derechos o servicios que se
presumen retribuidas. -/
structure RentaEstimada where
  /-- Período en que la prestación se entiende producida. -/
  periodoEnQueSeEntiendeProducida : Nat
  /-- Período en que la Administración la regulariza. -/
  periodoDeRegularizacion : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.f] La renta estimada se imputa al período en que se entiende producida. -/
def RentaEstimada.periodoDeImputacion (r : RentaEstimada) : Nat := r.periodoEnQueSeEntiendeProducida

example : (⟨2021, 2025⟩ : RentaEstimada).periodoDeImputacion = 2021 := by decide

/-- [LIRPF 14.2.f] El período de regularización no desplaza la renta estimada: se imputa al período en
que la prestación se entiende producida. -/
theorem renta_estimada_no_se_desplaza_a_la_regularizacion (r : RentaEstimada)
    (h : r.periodoDeRegularizacion ≠ r.periodoEnQueSeEntiendeProducida) :
    r.periodoDeImputacion ≠ r.periodoDeRegularizacion := by
  intro hc
  exact h hc.symm

/-! ## Reglas especiales: reparación de la vivienda habitual (art. 14.2.g) -/

/-- [LIRPF 14.2.g] Ayudas públicas percibidas como compensación por defectos estructurales de
construcción de la vivienda habitual y destinadas a su reparación. -/
structure AyudaReparacionViviendaHabitual where
  /-- Compensa defectos estructurales de construcción. -/
  compensaDefectosEstructuralesDeConstruccion : Bool
  /-- Se refiere a la vivienda habitual del contribuyente. -/
  viviendaHabitual : Bool
  /-- Se destina a la reparación de la vivienda. -/
  destinadaAReparacion : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.g] ¿La ayuda es de las que pueden imputarse por cuartas partes? -/
def AyudaReparacionViviendaHabitual.admiteCuartasPartes
    (a : AyudaReparacionViviendaHabitual) : Bool :=
  a.compensaDefectosEstructuralesDeConstruccion && a.viviendaHabitual && a.destinadaAReparacion

/-- [LIRPF 14.2.g] La ayuda puede imputarse por cuartas partes. -/
def AyudaReparacionViviendaHabitual.PuedeImputarsePorCuartasPartes
    (a : AyudaReparacionViviendaHabitual) : Prop :=
  a.admiteCuartasPartes = true

instance (a : AyudaReparacionViviendaHabitual) :
    Decidable a.PuedeImputarsePorCuartasPartes :=
  inferInstanceAs (Decidable (a.admiteCuartasPartes = true))

/-- [LIRPF 14.2.g] Períodos de imputación: los cuatro de la opción si se ejerce, y solo el de obtención
si no. -/
def AyudaReparacionViviendaHabitual.periodosDeImputacion
    (a : AyudaReparacionViviendaHabitual) (periodoObtencion : Nat)
    (optaPorCuartasPartes : Bool) : List Nat :=
  if a.admiteCuartasPartes && optaPorCuartasPartes then
    periodosPorCuartasPartes periodoObtencion
  else [periodoObtencion]

example : (⟨true, true, true⟩ : AyudaReparacionViviendaHabitual).PuedeImputarsePorCuartasPartes := by
  decide
example : ¬ (⟨true, true, false⟩ : AyudaReparacionViviendaHabitual).PuedeImputarsePorCuartasPartes := by
  decide
example : (⟨true, true, true⟩ : AyudaReparacionViviendaHabitual).periodosDeImputacion 2024 true
    = [2024, 2025, 2026, 2027] := by decide
example : (⟨true, true, true⟩ : AyudaReparacionViviendaHabitual).periodosDeImputacion 2024 false
    = [2024] := by decide

/-- [LIRPF 14.2.g] La opción de cuartas partes alcanza a la obtención y a los tres períodos siguientes,
también cuando la reparación se alarga más de un año. -/
theorem reparacion_por_cuartas_partes (a : AyudaReparacionViviendaHabitual) (p : Nat)
    (h : a.admiteCuartasPartes = true) :
    a.periodosDeImputacion p true = [p, p + 1, p + 2, p + 3] := by
  simp [AyudaReparacionViviendaHabitual.periodosDeImputacion, h, periodosPorCuartasPartes]

/-- [LIRPF 14.2.g] Una ayuda destinada a otra cosa que la reparación de defectos estructurales de la
vivienda habitual no admite cuartas partes. -/
theorem reparacion_ajena_a_la_vivienda_habitual (a : AyudaReparacionViviendaHabitual) (p : Nat)
    (h : a.viviendaHabitual = false) : a.periodosDeImputacion p true = [p] := by
  simp [AyudaReparacionViviendaHabitual.periodosDeImputacion,
    AyudaReparacionViviendaHabitual.admiteCuartasPartes, h]

/-! ## Reglas especiales: seguros de vida con riesgo de inversión (art. 14.2.h) -/

/-- [LIRPF 14.2.h] Contrato de seguro de vida en el que el tomador asume el riesgo de la inversión. -/
structure SeguroDeVidaConRiesgoDeInversion where
  /-- El tomador asume el riesgo de la inversión. -/
  tomadorAsumeElRiesgoDeLaInversion : Bool
  /-- A) El tomador tiene la facultad de modificar las inversiones afectas a la póliza. -/
  tomadorPuedeModificarLasInversiones : Bool
  /-- B.a) Las provisiones están invertidas en instituciones de inversión colectiva predeterminadas en
  el contrato. -/
  provisionesEnInstitucionesDeInversionColectiva : Bool
  /-- B.b) Las provisiones están invertidas en conjuntos separados de activos reflejados de forma
  separada en el balance de la entidad aseguradora. -/
  provisionesEnConjuntosSeparadosDeActivos : Bool
  /-- Las condiciones se cumplen durante toda la vigencia del contrato. -/
  condicionesDuranteTodaLaVigencia : Bool
  /-- Valor liquidativo de los activos afectos al comienzo del período impositivo. -/
  valorLiquidativoAlInicio : Saldo
  /-- Valor liquidativo de los activos afectos al final del período impositivo. -/
  valorLiquidativoAlFinal : Saldo
  /-- Período impositivo del contrato. -/
  periodo : Nat
  /-- Rendimiento derivado de la percepción de cantidades del contrato. -/
  rendimientoDeLaPercepcion : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.h] ¿Se aplica la regla especial? Se aplica si el tomador asume el riesgo y tiene la
facultad de modificar las inversiones (A) y si el contrato no cae en la exclusión de la letra B, esto
es, si las provisiones no están invertidas en instituciones de inversión colectiva predeterminadas ni
en conjuntos separados de activos. El criterio `exclusionDeContratosConIICPredeterminadas` decide si
esa exclusión se aplica. -/
def SeguroDeVidaConRiesgoDeInversion.aplicaReglaEspecial
    (s : SeguroDeVidaConRiesgoDeInversion) (c : Criterios := {}) : Bool :=
  s.tomadorAsumeElRiesgoDeLaInversion && s.condicionesDuranteTodaLaVigencia &&
    s.tomadorPuedeModificarLasInversiones &&
    (if c.exclusionDeContratosConIICPredeterminadas then
      !(s.provisionesEnInstitucionesDeInversionColectiva || s.provisionesEnConjuntosSeparadosDeActivos)
    else true)

/-- [LIRPF 14.2.h] Diferencia entre el valor liquidativo de los activos afectos a la póliza al final y
al comienzo del período impositivo: es el importe que se imputa como rendimiento del capital mobiliario
del art. 25.3. -/
def SeguroDeVidaConRiesgoDeInversion.diferenciaImputable
    (s : SeguroDeVidaConRiesgoDeInversion) : Saldo :=
  s.valorLiquidativoAlFinal - s.valorLiquidativoAlInicio

/-- [LIRPF 14.2.h] El importe imputado se integra en el período impositivo del contrato. -/
def SeguroDeVidaConRiesgoDeInversion.periodoDeImputacion
    (s : SeguroDeVidaConRiesgoDeInversion) : Nat :=
  s.periodo

/-- [LIRPF 14.2.h] El importe imputado minora el rendimiento derivado de la percepción de cantidades en
estos contratos. -/
def SeguroDeVidaConRiesgoDeInversion.rendimientoNeto
    (s : SeguroDeVidaConRiesgoDeInversion) : Saldo :=
  s.rendimientoDeLaPercepcion - s.diferenciaImputable

/-- Un contrato con riesgo de inversión del tomador y libertad para modificar las inversiones. -/
def seguroConRiesgoDeInversion : SeguroDeVidaConRiesgoDeInversion where
  tomadorAsumeElRiesgoDeLaInversion := true
  tomadorPuedeModificarLasInversiones := true
  provisionesEnInstitucionesDeInversionColectiva := false
  provisionesEnConjuntosSeparadosDeActivos := false
  condicionesDuranteTodaLaVigencia := true
  valorLiquidativoAlInicio := 100000
  valorLiquidativoAlFinal := 103500
  periodo := 2024
  rendimientoDeLaPercepcion := 200000

example : seguroConRiesgoDeInversion.aplicaReglaEspecial = true := by decide
example : seguroConRiesgoDeInversion.diferenciaImputable = 3500 := by decide
example : seguroConRiesgoDeInversion.periodoDeImputacion = 2024 := by decide
example : seguroConRiesgoDeInversion.rendimientoNeto = 196500 := by decide

/-- [LIRPF 14.2.h.A] Sin facultad del tomador para modificar las inversiones no se aplica la regla
especial. -/
theorem seguro_sin_facultad_de_modificar_no_aplica (s : SeguroDeVidaConRiesgoDeInversion)
    (c : Criterios) (h : s.tomadorPuedeModificarLasInversiones = false) :
    s.aplicaReglaEspecial c = false := by
  simp [SeguroDeVidaConRiesgoDeInversion.aplicaReglaEspecial, h]

/-- [LIRPF 14.2.h.B] Con las provisiones invertidas en instituciones de inversión colectiva
predeterminadas, la regla especial del art. 14.2.h no se aplica. -/
theorem seguro_con_IIC_no_aplica (s : SeguroDeVidaConRiesgoDeInversion)
    (hriesgo : s.tomadorAsumeElRiesgoDeLaInversion = true)
    (hfacultad : s.tomadorPuedeModificarLasInversiones = true)
    (hvigencia : s.condicionesDuranteTodaLaVigencia = true)
    (hiic : s.provisionesEnInstitucionesDeInversionColectiva = true) :
    s.aplicaReglaEspecial { exclusionDeContratosConIICPredeterminadas := true } = false := by
  simp [SeguroDeVidaConRiesgoDeInversion.aplicaReglaEspecial, hriesgo, hfacultad, hvigencia, hiic]

/-- [LIRPF 14.2.h] El importe imputado minora el rendimiento de la percepción: si la diferencia de
valor liquidativo del período es positiva, el rendimiento neto no supera lo percibido. -/
theorem rendimiento_neto_no_supera_lo_percibido (s : SeguroDeVidaConRiesgoDeInversion)
    (h : 0 ≤ s.diferenciaImputable) : s.rendimientoNeto ≤ s.rendimientoDeLaPercepcion := by
  have key : ∀ (a b : Int), 0 ≤ b → a - b ≤ a := by
    intro a b hb
    omega
  exact key s.rendimientoDeLaPercepcion s.diferenciaImputable h

/-! ## Reglas especiales: ayuda estatal directa a la entrada (art. 14.2.i) -/

/-- [LIRPF 14.2.i] Ayuda incluida en los planes estatales para el acceso por primera vez a la vivienda
en propiedad, percibida en pago único como Ayuda Estatal Directa a la Entrada (AEDE). -/
structure AyudaEstatalDirectaALaEntrada where
  /-- Está incluida en los planes estatales para el acceso por primera vez a la vivienda en propiedad. -/
  planEstatalAccesoPrimeraViviendaEnPropiedad : Bool
  /-- Se percibe mediante pago único. -/
  pagoUnico : Bool
  /-- Es Ayuda Estatal Directa a la Entrada. -/
  esAyudaEstatalDirectaALaEntrada : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.i] ¿La ayuda es la del precepto? -/
def AyudaEstatalDirectaALaEntrada.admiteCuartasPartes
    (a : AyudaEstatalDirectaALaEntrada) : Bool :=
  a.planEstatalAccesoPrimeraViviendaEnPropiedad && a.pagoUnico && a.esAyudaEstatalDirectaALaEntrada

/-- [LIRPF 14.2.i] Períodos de imputación: cuartas partes si se ejerce la opción, y solo el de obtención
si no. -/
def AyudaEstatalDirectaALaEntrada.periodosDeImputacion (a : AyudaEstatalDirectaALaEntrada)
    (periodoObtencion : Nat) (optaPorCuartasPartes : Bool) : List Nat :=
  if a.admiteCuartasPartes && optaPorCuartasPartes then
    periodosPorCuartasPartes periodoObtencion
  else [periodoObtencion]

example : (⟨true, true, true⟩ : AyudaEstatalDirectaALaEntrada).admiteCuartasPartes = true := by decide
example : (⟨true, false, true⟩ : AyudaEstatalDirectaALaEntrada).admiteCuartasPartes = false := by decide
example : (⟨true, true, true⟩ : AyudaEstatalDirectaALaEntrada).periodosDeImputacion 2025 true
    = [2025, 2026, 2027, 2028] := by decide

/-- [LIRPF 14.2.i] La AEDE percibida en pago único se imputa por cuartas partes si se ejerce la
opción. -/
theorem aede_por_cuartas_partes (a : AyudaEstatalDirectaALaEntrada) (p : Nat)
    (h : a.admiteCuartasPartes = true) :
    a.periodosDeImputacion p true = [p, p + 1, p + 2, p + 3] := by
  simp [AyudaEstatalDirectaALaEntrada.periodosDeImputacion, h, periodosPorCuartasPartes]

/-- [LIRPF 14.2.i] Una ayuda que no se percibe en pago único queda fuera de la letra i). -/
theorem aede_fuera_del_pago_unico (a : AyudaEstatalDirectaALaEntrada) (p : Nat)
    (h : a.pagoUnico = false) : a.periodosDeImputacion p true = [p] := by
  simp [AyudaEstatalDirectaALaEntrada.periodosDeImputacion,
    AyudaEstatalDirectaALaEntrada.admiteCuartasPartes, h]

/-! ## Reglas especiales: Patrimonio Histórico Español (art. 14.2.j) -/

/-- [LIRPF 14.2.j] Ayudas públicas a los titulares de bienes integrantes del Patrimonio Histórico
Español inscritos en el Registro general de bienes de interés cultural y destinadas exclusivamente a su
conservación o rehabilitación. -/
structure AyudaPatrimonioHistorico where
  /-- El titular lo es de un bien inscrito en el Registro general de bienes de interés cultural. -/
  bienInscritoEnElRegistroGeneralDeBienesDeInteresCultural : Bool
  /-- Se destina exclusivamente a la conservación o rehabilitación del bien. -/
  destinadaExclusivamenteAConservacionORehabilitacion : Bool
  /-- Se cumplen las exigencias de la Ley 16/1985, en particular los deberes de visita y exposición
  pública. -/
  cumpleLosDeberesDeVisitaYExposicionPublica : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.j] ¿La ayuda es la del precepto? -/
def AyudaPatrimonioHistorico.admiteCuartasPartes (a : AyudaPatrimonioHistorico) : Bool :=
  a.bienInscritoEnElRegistroGeneralDeBienesDeInteresCultural &&
    a.destinadaExclusivamenteAConservacionORehabilitacion &&
    a.cumpleLosDeberesDeVisitaYExposicionPublica

/-- [LIRPF 14.2.j] Períodos de imputación: cuartas partes si se ejerce la opción, y solo el de obtención
si no. -/
def AyudaPatrimonioHistorico.periodosDeImputacion (a : AyudaPatrimonioHistorico)
    (periodoObtencion : Nat) (optaPorCuartasPartes : Bool) : List Nat :=
  if a.admiteCuartasPartes && optaPorCuartasPartes then
    periodosPorCuartasPartes periodoObtencion
  else [periodoObtencion]

example : (⟨true, true, true⟩ : AyudaPatrimonioHistorico).admiteCuartasPartes = true := by decide
example : (⟨true, true, false⟩ : AyudaPatrimonioHistorico).admiteCuartasPartes = false := by decide
example : (⟨true, true, true⟩ : AyudaPatrimonioHistorico).periodosDeImputacion 2024 true
    = [2024, 2025, 2026, 2027] := by decide

/-- [LIRPF 14.2.j] La opción exige cumplir los deberes de visita y exposición pública de la Ley 16/1985:
sin ellos la ayuda no se imputa por cuartas partes. -/
theorem patrimonio_historico_sin_deberes_de_exposicion (a : AyudaPatrimonioHistorico) (p : Nat)
    (h : a.cumpleLosDeberesDeVisitaYExposicionPublica = false) :
    a.periodosDeImputacion p true = [p] := by
  simp [AyudaPatrimonioHistorico.periodosDeImputacion, AyudaPatrimonioHistorico.admiteCuartasPartes, h]

/-- [LIRPF 14.2.j] Con los requisitos cumplidos, la ayuda se imputa por cuartas partes desde el período
de obtención. -/
theorem patrimonio_historico_por_cuartas_partes (a : AyudaPatrimonioHistorico) (p : Nat)
    (h : a.admiteCuartasPartes = true) :
    a.periodosDeImputacion p true = [p, p + 1, p + 2, p + 3] := by
  simp [AyudaPatrimonioHistorico.periodosDeImputacion, h, periodosPorCuartasPartes]

/-! ## Reglas especiales: jóvenes agricultores con destino societario (art. 14.2.l) -/

/-- [LIRPF 14.2.l] La ayuda para la primera instalación de jóvenes agricultores destinada a adquirir una
participación en el capital de empresas agrícolas societarias puede imputarse por cuartas partes.
Fricción: el art. 14.1.b ya permite la opción para toda ayuda del Marco Nacional destinada a la primera
instalación, sin exigir ese destino, de modo que la letra l) añade un supuesto y no restringe el
anterior.
Caso: ayuda del Marco Nacional para la primera instalación destinada a maquinaria: cabe imputarla por
cuartas partes por el art. 14.1.b aunque no se destine a capital de una sociedad agrícola.
Fuente: BOE-A-2006-20764, arts. 14.1.b y 14.2.l (texto consolidado, BOE 25/11/2026). -/
theorem ayuda_societaria_por_cuartas_partes (a : AyudaJovenesAgricultores) (p : Nat)
    (h : a.marcoNacionalDeDesarrolloRural = true) (h2 : a.primeraInstalacion = true)
    (_h3 : a.destinadaACapitalDeEmpresaAgricolaSocietaria = true) :
    a.periodosDeImputacion p true = [p, p + 1, p + 2, p + 3] := by
  simp [AyudaJovenesAgricultores.periodosDeImputacion, h, h2, periodosPorCuartasPartes]

/-! ## Reglas especiales: créditos vencidos y no cobrados (art. 14.2.k) -/

/-- [LIRPF 14.2.k] Circunstancias que permiten imputar la pérdida patrimonial derivada de un crédito
vencido y no cobrado. -/
inductive CircunstanciaCreditoIncobrable where
  /-- 1.º Quita establecida en un acuerdo de refinanciación judicialmente homologable (art. 71 bis y
  disposición adicional cuarta de la Ley 22/2003) o en un acuerdo extrajudicial de pagos (Título X). -/
  | quitaEnAcuerdoDeRefinanciacion
  /-- 2.º Convenio concursal en el que se acuerda una quita, que se computa por su cuantía. -/
  | convenioConcursalConQuita
  /-- 2.º, párrafo segundo: conclusión del procedimiento concursal sin que se haya satisfecho el
  crédito. -/
  | conclusionDelConcursoSinCobro
  /-- 3.º Plazo de un año desde el inicio de un procedimiento judicial de ejecución del crédito,
  distinto de los de concurso. -/
  | plazoDeUnAnioEnEjecucionJudicial
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.k] Crédito vencido y no cobrado. -/
structure CreditoVencidoYNoCobrado where
  /-- El crédito está vencido. -/
  vencido : Bool
  /-- El crédito no se ha cobrado. -/
  noCobrado : Bool
  /-- Circunstancia concurrente de la letra k). -/
  circunstancia : CircunstanciaCreditoIncobrable
  /-- Número de la causa de conclusión del concurso del art. 176 de la Ley 22/2003; `0` si no hay
  conclusión del concurso. -/
  causaDeConclusion : Nat
  /-- Período en que concurre la circunstancia. -/
  periodoDeLaCircunstancia : Nat
  /-- Período en que se cobra el crédito con posterioridad, si se cobra. -/
  cobroPosterior : Option Nat
  /-- Cuantía de la quita acordada en el convenio concursal, si la hubo. -/
  cuantiaDeLaQuita : Centimos
  /-- Importe del crédito no cobrado. -/
  importeDelCreditoNoCobrado : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.k.2.º] Las causas 1.ª, 4.ª y 5.ª del art. 176 de la Ley 22/2003 impiden imputar la
pérdida al concluir el concurso. -/
def causaQueImpideLaImputacion (causa : Nat) : Bool :=
  causa == 1 || causa == 4 || causa == 5

/-- [LIRPF 14.2.k] ¿Se puede imputar la pérdida patrimonial en el período de la circunstancia? -/
def CreditoVencidoYNoCobrado.esImputableB (k : CreditoVencidoYNoCobrado) : Bool :=
  k.vencido && k.noCobrado &&
    (match k.circunstancia with
      | .conclusionDelConcursoSinCobro => !causaQueImpideLaImputacion k.causaDeConclusion
      | _ => true)

/-- [LIRPF 14.2.k] La pérdida patrimonial por el crédito vencido y no cobrado es imputable. -/
def CreditoVencidoYNoCobrado.EsImputable (k : CreditoVencidoYNoCobrado) : Prop :=
  k.esImputableB = true

instance (k : CreditoVencidoYNoCobrado) : Decidable k.EsImputable :=
  inferInstanceAs (Decidable (k.esImputableB = true))

/-- [LIRPF 14.2.k] Período al que se imputa la pérdida: el de la circunstancia, si concurre. -/
def CreditoVencidoYNoCobrado.periodosDeImputacion (k : CreditoVencidoYNoCobrado) : Option Nat :=
  if k.esImputableB then some k.periodoDeLaCircunstancia else none

/-- [LIRPF 14.2.k] Período en que se imputa la ganancia patrimonial por el cobro posterior del crédito. -/
def CreditoVencidoYNoCobrado.periodoDeLaGananciaPorCobro (k : CreditoVencidoYNoCobrado) : Option Nat :=
  k.cobroPosterior

/-- [LIRPF 14.2.k.2.º] Importe de la pérdida patrimonial imputable. En el convenio concursal con quita
la pérdida se computa por la cuantía de la quita; en los demás supuestos, por el importe del crédito no
cobrado. -/
def CreditoVencidoYNoCobrado.importeDeLaPerdida (k : CreditoVencidoYNoCobrado) : Centimos :=
  match k.circunstancia with
  | .convenioConcursalConQuita => k.cuantiaDeLaQuita
  | _ => k.importeDelCreditoNoCobrado

/-- Un crédito vencido y no cobrado por una quita en un acuerdo de refinanciación. -/
def creditoConQuita : CreditoVencidoYNoCobrado where
  vencido := true
  noCobrado := true
  circunstancia := .quitaEnAcuerdoDeRefinanciacion
  causaDeConclusion := 0
  periodoDeLaCircunstancia := 2024
  cobroPosterior := none
  cuantiaDeLaQuita := 0
  importeDelCreditoNoCobrado := 1000000

/-- El mismo crédito, concluido el concurso por la causa 4.ª del art. 176 de la Ley 22/2003. -/
def creditoConConclusionPorCausa4 : CreditoVencidoYNoCobrado where
  vencido := true
  noCobrado := true
  circunstancia := .conclusionDelConcursoSinCobro
  causaDeConclusion := 4
  periodoDeLaCircunstancia := 2024
  cobroPosterior := none
  cuantiaDeLaQuita := 0
  importeDelCreditoNoCobrado := 1000000

/-- El mismo crédito, concluido el concurso por una causa distinta de las del art. 176.1.º, 4.º y 5.º. -/
def creditoConConclusionPorCausa2 : CreditoVencidoYNoCobrado where
  vencido := true
  noCobrado := true
  circunstancia := .conclusionDelConcursoSinCobro
  causaDeConclusion := 2
  periodoDeLaCircunstancia := 2024
  cobroPosterior := none
  cuantiaDeLaQuita := 0
  importeDelCreditoNoCobrado := 1000000

/-- Un crédito con convenio concursal que acuerda una quita de 4.000 euros sobre 10.000. -/
def creditoConConvenioYQuita : CreditoVencidoYNoCobrado where
  vencido := true
  noCobrado := true
  circunstancia := .convenioConcursalConQuita
  causaDeConclusion := 0
  periodoDeLaCircunstancia := 2025
  cobroPosterior := none
  cuantiaDeLaQuita := euros 4000
  importeDelCreditoNoCobrado := euros 10000

/-- Un crédito que se cobra en 2028, después de computada la pérdida. -/
def creditoCobradoDespues : CreditoVencidoYNoCobrado where
  vencido := true
  noCobrado := true
  circunstancia := .quitaEnAcuerdoDeRefinanciacion
  causaDeConclusion := 0
  periodoDeLaCircunstancia := 2024
  cobroPosterior := some 2028
  cuantiaDeLaQuita := 0
  importeDelCreditoNoCobrado := euros 10000

example : creditoConConvenioYQuita.periodosDeImputacion = some 2025 := by decide
example : creditoConConvenioYQuita.importeDeLaPerdida = euros 4000 := by decide
example : creditoConQuita.importeDeLaPerdida = euros 10000 := by decide
example : creditoCobradoDespues.periodoDeLaGananciaPorCobro = some 2028 := by decide
example : creditoConQuita.EsImputable := by decide
example : creditoConQuita.periodosDeImputacion = some 2024 := by decide
example : ¬ creditoConConclusionPorCausa4.EsImputable := by decide
example : creditoConConclusionPorCausa4.periodosDeImputacion = none := by decide
example : creditoConConclusionPorCausa2.EsImputable := by decide
example : creditoConConclusionPorCausa2.periodosDeImputacion = some 2024 := by decide
example : causaQueImpideLaImputacion 1 = true := by decide
example : causaQueImpideLaImputacion 5 = true := by decide
example : causaQueImpideLaImputacion 2 = false := by decide
example : causaQueImpideLaImputacion 3 = false := by decide

/-- [LIRPF 14.2.k] Un crédito no vencido no permite imputar pérdida alguna. -/
theorem credito_no_vencido_no_imputa (k : CreditoVencidoYNoCobrado) (h : k.vencido = false) :
    k.periodosDeImputacion = none := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB, h]

/-- [LIRPF 14.2.k] Un crédito cobrado tampoco: la pérdida exige que el crédito no se haya cobrado. -/
theorem credito_cobrado_no_imputa (k : CreditoVencidoYNoCobrado) (h : k.noCobrado = false) :
    k.periodosDeImputacion = none := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB, h]

/-- [LIRPF 14.2.k.2.º] La conclusión del concurso por las causas 1.ª, 4.ª o 5.ª del art. 176 de la Ley
22/2003 no permite imputar la pérdida, aunque el crédito esté vencido y no cobrado. -/
theorem conclusion_por_las_causas_excluidas_no_imputa (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia = .conclusionDelConcursoSinCobro)
    (hcausa : causaQueImpideLaImputacion k.causaDeConclusion = true) :
    k.periodosDeImputacion = none := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB,
    hc, hcausa]

/-- [LIRPF 14.2.k.2.º] La conclusión del concurso por otra causa sí permite imputar la pérdida en el
período en que concluye. -/
theorem conclusion_por_otra_causa_imputa (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia = .conclusionDelConcursoSinCobro)
    (hv : k.vencido = true) (hn : k.noCobrado = true)
    (hcausa : causaQueImpideLaImputacion k.causaDeConclusion = false) :
    k.periodosDeImputacion = some k.periodoDeLaCircunstancia := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB,
    hc, hv, hn, hcausa]

/-- [LIRPF 14.2.k.1.º] La quita de un acuerdo de refinanciación permite imputar la pérdida en el período
en que el acuerdo adquiere eficacia. -/
theorem quita_en_refinanciacion_imputa (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia = .quitaEnAcuerdoDeRefinanciacion)
    (hv : k.vencido = true) (hn : k.noCobrado = true) :
    k.periodosDeImputacion = some k.periodoDeLaCircunstancia := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB,
    hc, hv, hn]

/-- [LIRPF 14.2.k.3.º] El cumplimiento del plazo de un año desde el inicio del procedimiento de
ejecución permite imputar la pérdida en ese período. -/
theorem plazo_de_un_anio_en_ejecucion_imputa (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia = .plazoDeUnAnioEnEjecucionJudicial)
    (hv : k.vencido = true) (hn : k.noCobrado = true) :
    k.periodosDeImputacion = some k.periodoDeLaCircunstancia := by
  simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB,
    hc, hv, hn]

/-- [LIRPF 14.2.k.2.º] El convenio concursal con quita permite imputar la pérdida, y solo por la
cuantía de la quita. -/
theorem convenio_con_quita_imputa_y_solo_por_la_quita (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia = .convenioConcursalConQuita)
    (hv : k.vencido = true) (hn : k.noCobrado = true) :
    k.periodosDeImputacion = some k.periodoDeLaCircunstancia ∧
      k.importeDeLaPerdida = k.cuantiaDeLaQuita := by
  refine ⟨?_, ?_⟩
  · simp [CreditoVencidoYNoCobrado.periodosDeImputacion, CreditoVencidoYNoCobrado.esImputableB,
      hc, hv, hn]
  · simp [CreditoVencidoYNoCobrado.importeDeLaPerdida, hc]

/-- [LIRPF 14.2.k.2.º] Fuera del convenio con quita, la pérdida se computa por el importe del crédito no
cobrado y no por una quita. -/
theorem fuera_del_convenio_la_perdida_es_el_credito (k : CreditoVencidoYNoCobrado)
    (hc : k.circunstancia ≠ .convenioConcursalConQuita) :
    k.importeDeLaPerdida = k.importeDelCreditoNoCobrado := by
  cases h : k.circunstancia <;>
    simp [CreditoVencidoYNoCobrado.importeDeLaPerdida, h] at *

/-- [LIRPF 14.2.k] El cobro posterior a la pérdida genera una ganancia patrimonial en el período del
cobro, no en el de la pérdida. -/
theorem cobro_posterior_en_su_periodo (k : CreditoVencidoYNoCobrado) (p : Nat)
    (h : k.cobroPosterior = some p) :
    k.periodoDeLaGananciaPorCobro = some p := by
  simp [CreditoVencidoYNoCobrado.periodoDeLaGananciaPorCobro, h]

/-- [LIRPF 14.2.k] Si el cobro posterior cae en un período distinto, la ganancia no se imputa al período
en que se computó la pérdida. -/
theorem cobro_posterior_fuera_del_periodo_de_la_perdida (k : CreditoVencidoYNoCobrado) (p : Nat)
    (h : k.cobroPosterior = some p) (hd : p ≠ k.periodoDeLaCircunstancia) :
    k.periodoDeLaGananciaPorCobro ≠ some k.periodoDeLaCircunstancia := by
  rw [cobro_posterior_en_su_periodo k p h]
  intro hc
  exact hd (Option.some.inj hc)

/-! ## Reglas especiales: rendimientos en especie de empresas emergentes (art. 14.2.m) -/

/-- [LIRPF 14.2.m] Rendimientos del trabajo en especie derivados de la entrega de acciones o
participaciones de una empresa emergente de la Ley 28/2022 que no están exentos por superar la cuantía
del art. 42. -/
structure RendimientoEnEspecieDeEmpresaEmergente where
  /-- Cumple los requisitos del art. 42.3.f). -/
  cumpleLosRequisitosDelArt42Punto3F : Bool
  /-- No está exento por superar la cuantía prevista en el art. 42. -/
  noExentoPorSuperarLaCuantiaDelArt42 : Bool
  /-- Período en que se entregan las acciones o participaciones. -/
  periodoDeEntrega : Nat
  /-- Período en que el capital de la sociedad se admite a negociación en bolsa o en un sistema
  multilateral de negociación. -/
  periodoDeAdmisionANegociacion : Option Nat
  /-- Período en que se produce la salida del patrimonio del contribuyente. -/
  periodoDeSalidaDelPatrimonio : Option Nat
  /-- Período de exigibilidad ordinaria si la regla especial no se aplica. -/
  periodoDeExigibilidadOrdinaria : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.2.m] ¿Se aplica la regla especial de la letra m)? -/
def RendimientoEnEspecieDeEmpresaEmergente.aplicaLaReglaEspecial
    (r : RendimientoEnEspecieDeEmpresaEmergente) : Bool :=
  r.cumpleLosRequisitosDelArt42Punto3F && r.noExentoPorSuperarLaCuantiaDelArt42

/-- [LIRPF 14.2.m] Período de imputación: el de la admisión a negociación o el de la salida del
patrimonio, el que ocurra primero, y el del cumplimiento de los diez años desde la entrega si no ocurre
ninguna de las dos cosas. -/
def RendimientoEnEspecieDeEmpresaEmergente.periodoDeImputacion
    (r : RendimientoEnEspecieDeEmpresaEmergente) : Nat :=
  if r.aplicaLaReglaEspecial then
    match r.periodoDeAdmisionANegociacion, r.periodoDeSalidaDelPatrimonio with
    | some a, some s => Nat.min a s
    | some a, none => a
    | none, some s => s
    | none, none => r.periodoDeEntrega + 10
  else r.periodoDeExigibilidadOrdinaria

/-- Un rendimiento en especie de una empresa emergente todavía sin admisión ni salida. -/
def rendimientoEmergenteSinSalida : RendimientoEnEspecieDeEmpresaEmergente where
  cumpleLosRequisitosDelArt42Punto3F := true
  noExentoPorSuperarLaCuantiaDelArt42 := true
  periodoDeEntrega := 2024
  periodoDeAdmisionANegociacion := none
  periodoDeSalidaDelPatrimonio := none
  periodoDeExigibilidadOrdinaria := 2024

/-- El mismo rendimiento, con admisión a negociación en 2027 y salida del patrimonio en 2026. -/
def rendimientoEmergenteConSalidaAntes : RendimientoEnEspecieDeEmpresaEmergente where
  cumpleLosRequisitosDelArt42Punto3F := true
  noExentoPorSuperarLaCuantiaDelArt42 := true
  periodoDeEntrega := 2024
  periodoDeAdmisionANegociacion := some 2027
  periodoDeSalidaDelPatrimonio := some 2026
  periodoDeExigibilidadOrdinaria := 2024

/-- El mismo rendimiento, con solo admisión a negociación. -/
def rendimientoEmergenteSoloAdmision : RendimientoEnEspecieDeEmpresaEmergente where
  cumpleLosRequisitosDelArt42Punto3F := true
  noExentoPorSuperarLaCuantiaDelArt42 := true
  periodoDeEntrega := 2024
  periodoDeAdmisionANegociacion := some 2029
  periodoDeSalidaDelPatrimonio := none
  periodoDeExigibilidadOrdinaria := 2024

example : rendimientoEmergenteSinSalida.periodoDeImputacion = 2034 := by decide
example : rendimientoEmergenteConSalidaAntes.periodoDeImputacion = 2026 := by decide
example : rendimientoEmergenteSoloAdmision.periodoDeImputacion = 2029 := by decide
example : ({ rendimientoEmergenteSinSalida with cumpleLosRequisitosDelArt42Punto3F := false } :
    RendimientoEnEspecieDeEmpresaEmergente).periodoDeImputacion = 2024 := by decide

/-- [LIRPF 14.2.m] Sin admisión ni salida, el rendimiento se imputa en el período en que se cumple el
plazo de diez años contado desde la entrega. -/
theorem plazo_de_diez_anios_desde_la_entrega (r : RendimientoEnEspecieDeEmpresaEmergente)
    (haplica : r.aplicaLaReglaEspecial = true) (hadmision : r.periodoDeAdmisionANegociacion = none)
    (hsalida : r.periodoDeSalidaDelPatrimonio = none) :
    r.periodoDeImputacion = r.periodoDeEntrega + 10 := by
  simp [RendimientoEnEspecieDeEmpresaEmergente.periodoDeImputacion, haplica, hadmision, hsalida]

/-- [LIRPF 14.2.m] Con admisión y salida, manda la primera de las dos circunstancias: el período de
imputación es el menor de los dos. -/
theorem primera_de_las_dos_circunstancias (r : RendimientoEnEspecieDeEmpresaEmergente) (a s : Nat)
    (haplica : r.aplicaLaReglaEspecial = true) (hadmision : r.periodoDeAdmisionANegociacion = some a)
    (hsalida : r.periodoDeSalidaDelPatrimonio = some s) :
    r.periodoDeImputacion = Nat.min a s := by
  simp [RendimientoEnEspecieDeEmpresaEmergente.periodoDeImputacion, haplica, hadmision, hsalida]

/-- [LIRPF 14.2.m] La imputación nunca es posterior a la primera de las dos circunstancias. -/
theorem imputacion_no_posterior_a_la_admision (r : RendimientoEnEspecieDeEmpresaEmergente) (a s : Nat)
    (haplica : r.aplicaLaReglaEspecial = true) (hadmision : r.periodoDeAdmisionANegociacion = some a)
    (hsalida : r.periodoDeSalidaDelPatrimonio = some s) :
    r.periodoDeImputacion ≤ a := by
  rw [primera_de_las_dos_circunstancias r a s haplica hadmision hsalida]
  exact Nat.min_le_left a s

/-- [LIRPF 14.2.m] Si la regla especial no se aplica, rige la exigibilidad ordinaria del art. 14.1.a. -/
theorem sin_regla_especial_rige_la_exigibilidad (r : RendimientoEnEspecieDeEmpresaEmergente)
    (h : r.aplicaLaReglaEspecial = false) :
    r.periodoDeImputacion = r.periodoDeExigibilidadOrdinaria := by
  simp [RendimientoEnEspecieDeEmpresaEmergente.periodoDeImputacion, h]

/-! ## Pérdida de la condición de contribuyente por cambio de residencia (art. 14.3) -/

/-- Destino del traslado de residencia. -/
inductive DestinoDelTraslado where
  /-- Otro Estado miembro de la Unión Europea. -/
  | estadoMiembroDeLaUnionEuropea
  /-- Cualquier otro Estado. -/
  | otroEstado
  deriving Repr, DecidableEq

/-- Renta pendiente de imputación, con el período en que habría correspondido imputarla. -/
structure RentaPendienteDeImputacion where
  /-- Período en que habría correspondido imputar la renta de no haberse perdido la condición. -/
  periodoQueHabriaCorrespondido : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 14.3] Pérdida de la condición de contribuyente por cambio de residencia. -/
structure PerdidaDeLaCondicionDeContribuyente where
  /-- Último período impositivo que deba declararse por este impuesto. -/
  ultimoPeriodoQueDebaDeclararse : Nat
  /-- Estado al que se traslada la residencia. -/
  destino : DestinoDelTraslado
  /-- El contribuyente opta por presentar una autoliquidación a medida que obtiene cada renta. -/
  optaPorPresentarAMedida : Bool
  /-- Rentas pendientes de imputación. -/
  rentasPendientes : List RentaPendienteDeImputacion
  /-- Meses del plazo reglamentario de la autoliquidación complementaria, que el art. 14.3 remite a
  las condiciones que se fijen reglamentariamente (art. 63.2 RIRPF: tres meses). -/
  mesesParaLaComplementaria : Nat := 3
  deriving Repr, DecidableEq

/-- [LIRPF 14.3] ¿Cabe la opción de imputar a medida que se obtienen las rentas? Solo si el traslado es
a otro Estado miembro de la Unión Europea. -/
def PerdidaDeLaCondicionDeContribuyente.hayOpcionDeImputacionAMedida
    (p : PerdidaDeLaCondicionDeContribuyente) : Bool :=
  match p.destino with
  | .estadoMiembroDeLaUnionEuropea => true
  | .otroEstado => false

/-- [LIRPF 14.3] Período al que se imputan todas las rentas pendientes: el último que deba declararse. -/
def PerdidaDeLaCondicionDeContribuyente.periodosDeImputacion
    (p : PerdidaDeLaCondicionDeContribuyente) : List Nat :=
  [p.ultimoPeriodoQueDebaDeclararse]

/-- [LIRPF 14.3] Períodos en cuyo plazo de declaración se presenta cada autoliquidación complementaria.
Sin la opción (o fuera de la Unión Europea) hay una sola complementaria, la del último período. -/
def PerdidaDeLaCondicionDeContribuyente.periodosDePresentacion
    (p : PerdidaDeLaCondicionDeContribuyente) : List Nat :=
  if p.hayOpcionDeImputacionAMedida && p.optaPorPresentarAMedida then
    p.rentasPendientes.map (·.periodoQueHabriaCorrespondido)
  else [p.ultimoPeriodoQueDebaDeclararse]

/-- Traslado de residencia a otro Estado miembro de la Unión Europea con dos rentas pendientes. -/
def perdidaDeResidenciaEnLaUnionEuropea : PerdidaDeLaCondicionDeContribuyente where
  ultimoPeriodoQueDebaDeclararse := 2024
  destino := .estadoMiembroDeLaUnionEuropea
  optaPorPresentarAMedida := true
  rentasPendientes := [⟨2026⟩, ⟨2027⟩]

/-- El mismo traslado, a un Estado que no es miembro de la Unión Europea. -/
def perdidaDeResidenciaFueraDeLaUnionEuropea : PerdidaDeLaCondicionDeContribuyente where
  ultimoPeriodoQueDebaDeclararse := 2024
  destino := .otroEstado
  optaPorPresentarAMedida := true
  rentasPendientes := [⟨2026⟩, ⟨2027⟩]

example : perdidaDeResidenciaEnLaUnionEuropea.periodosDeImputacion = [2024] := by decide
example : perdidaDeResidenciaEnLaUnionEuropea.periodosDePresentacion = [2026, 2027] := by decide
example : perdidaDeResidenciaFueraDeLaUnionEuropea.periodosDeImputacion = [2024] := by decide
example : perdidaDeResidenciaFueraDeLaUnionEuropea.periodosDePresentacion = [2024] := by decide
example : perdidaDeResidenciaEnLaUnionEuropea.hayOpcionDeImputacionAMedida = true := by decide
example : perdidaDeResidenciaFueraDeLaUnionEuropea.hayOpcionDeImputacionAMedida = false := by decide
example : perdidaDeResidenciaEnLaUnionEuropea.mesesParaLaComplementaria = 3 := by decide

/-- [LIRPF 14.3] Las rentas pendientes se integran siempre en el último período que deba declararse,
también si el contribuyente opta por presentar la complementaria a medida que las obtiene: la opción
cambia cuándo se presenta, no el período de imputación. -/
theorem rentas_pendientes_al_ultimo_periodo (p : PerdidaDeLaCondicionDeContribuyente) :
    p.periodosDeImputacion = [p.ultimoPeriodoQueDebaDeclararse] := rfl

/-- [LIRPF 14.3] El traslado a un Estado que no es miembro de la Unión Europea no abre la opción: la
renta se imputa al último período aunque el contribuyente marque la opción. -/
theorem traslado_fuera_de_la_union_europea_no_hay_opcion
    (p : PerdidaDeLaCondicionDeContribuyente) (h : p.destino = .otroEstado)
    (_hopta : p.optaPorPresentarAMedida = true) :
    p.periodosDePresentacion = [p.ultimoPeriodoQueDebaDeclararse] := by
  simp [PerdidaDeLaCondicionDeContribuyente.periodosDePresentacion,
    PerdidaDeLaCondicionDeContribuyente.hayOpcionDeImputacionAMedida, h]

/-- [LIRPF 14.3] Con la opción, cada renta pendiente tiene su autoliquidación complementaria del último
período, presentada en el plazo del período en que habría correspondido imputarla. -/
theorem opcion_de_un_estado_miembro_presenta_en_cada_periodo
    (p : PerdidaDeLaCondicionDeContribuyente) (h : p.hayOpcionDeImputacionAMedida = true)
    (hopta : p.optaPorPresentarAMedida = true) :
    p.periodosDePresentacion = p.rentasPendientes.map (·.periodoQueHabriaCorrespondido) := by
  simp [PerdidaDeLaCondicionDeContribuyente.periodosDePresentacion, h, hopta]

/-- [LIRPF 14.3] Sin la opción hay una sola autoliquidación complementaria, la del último período. -/
theorem sin_opcion_una_sola_complementaria (p : PerdidaDeLaCondicionDeContribuyente)
    (h : p.optaPorPresentarAMedida = false) :
    p.periodosDePresentacion = [p.ultimoPeriodoQueDebaDeclararse] := by
  simp [PerdidaDeLaCondicionDeContribuyente.periodosDePresentacion, h]

/-! ## Fallecimiento del contribuyente (art. 14.4) -/

/-- [LIRPF 14.3] La autoliquidación complementaria del cambio de residencia se practica sin sanción, ni
intereses de demora ni recargo alguno. -/
def efectosComplementariaPorCambioDeResidencia : EfectosLiquidacion :=
  sinSancionNiInteresesNiRecargo

/-- [LIRPF 14.3] La complementaria del cambio de residencia está exenta de sanción, intereses de demora y
recargo, tanto si se imputa todo al último período como si se presenta a medida que se obtienen las
rentas. -/
theorem cambio_de_residencia_sin_sancion_ni_intereses_ni_recargo :
    efectosComplementariaPorCambioDeResidencia.exento := by
  simp [efectosComplementariaPorCambioDeResidencia, sinSancionNiInteresesNiRecargo,
    EfectosLiquidacion.exento]

/-- [LIRPF 14.4] Fallecimiento del contribuyente con rentas pendientes de imputación. -/
structure FallecimientoDelContribuyente where
  /-- Último período impositivo que deba declararse. -/
  ultimoPeriodoQueDebaDeclararse : Nat
  /-- Rentas pendientes de imputación. -/
  rentasPendientes : List RentaPendienteDeImputacion
  /-- Los sucesores del causante solicitan el fraccionamiento del art. 63.3 RIRPF. -/
  solicitanElFraccionamiento : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 14.4] Todas las rentas pendientes se integran en la base imponible del último período que deba
declararse. -/
def FallecimientoDelContribuyente.periodosDeImputacion
    (f : FallecimientoDelContribuyente) : List Nat :=
  [f.ultimoPeriodoQueDebaDeclararse]

/-- Inserta un valor al principio si no está ya en la lista. -/
def insertarSiFalta (x : Nat) (xs : List Nat) : List Nat :=
  if xs.contains x then xs else x :: xs

/-- Valores distintos de una lista, conservando el orden de aparición. -/
def periodosDistintos (xs : List Nat) : List Nat := xs.foldr insertarSiFalta []

/-- [RIRPF 63.4.c] Períodos distintos a los que habría correspondido imputar las rentas pendientes. -/
def FallecimientoDelContribuyente.periodosPendientesDistintos
    (f : FallecimientoDelContribuyente) : List Nat :=
  periodosDistintos (f.rentasPendientes.map (·.periodoQueHabriaCorrespondido))

/-- [RIRPF 63.4.c] Años de fraccionamiento: los períodos a los que correspondería imputar las rentas, con
el límite de cuatro años. -/
def FallecimientoDelContribuyente.aniosDeFraccionamiento
    (f : FallecimientoDelContribuyente) : Nat :=
  Nat.min f.periodosPendientesDistintos.length 4

/-- [RIRPF 63.4.c] Períodos que superan el límite de cuatro años, cuya parte se imputa por partes iguales
durante el período de fraccionamiento. -/
def FallecimientoDelContribuyente.periodosQueSuperanElLimite
    (f : FallecimientoDelContribuyente) : Nat :=
  f.periodosPendientesDistintos.length - 4

/-- Un fallecimiento con tres rentas pendientes en dos períodos distintos. -/
def fallecimientoConDosPeriodos : FallecimientoDelContribuyente where
  ultimoPeriodoQueDebaDeclararse := 2024
  rentasPendientes := [⟨2026⟩, ⟨2027⟩, ⟨2026⟩]
  solicitanElFraccionamiento := true

/-- Un fallecimiento con seis rentas pendientes en seis períodos distintos. -/
def fallecimientoConSeisPeriodos : FallecimientoDelContribuyente where
  ultimoPeriodoQueDebaDeclararse := 2024
  rentasPendientes := [⟨2026⟩, ⟨2027⟩, ⟨2028⟩, ⟨2029⟩, ⟨2030⟩, ⟨2031⟩]
  solicitanElFraccionamiento := true

example : periodosDistintos [2025, 2026, 2025] = [2026, 2025] := by decide
example : (periodosDistintos [2025, 2026, 2025]).length = 2 := by decide
example : periodosDistintos [] = [] := by decide
example : fallecimientoConDosPeriodos.periodosDeImputacion = [2024] := by decide
example : fallecimientoConDosPeriodos.periodosPendientesDistintos = [2027, 2026] := by decide
example : fallecimientoConDosPeriodos.aniosDeFraccionamiento = 2 := by decide
example : fallecimientoConSeisPeriodos.aniosDeFraccionamiento = 4 := by decide
example : fallecimientoConSeisPeriodos.periodosQueSuperanElLimite = 2 := by decide

/-- [LIRPF 14.4] Todas las rentas pendientes se integran en el último período que deba declararse. -/
theorem fallecimiento_todas_las_rentas_al_ultimo_periodo
    (f : FallecimientoDelContribuyente) :
    f.periodosDeImputacion = [f.ultimoPeriodoQueDebaDeclararse] := rfl

/-- [RIRPF 63.3] El fraccionamiento de la deuda no añade períodos de imputación: las rentas pendientes
siguen siendo un único período, aunque la deuda se pague en varios años. -/
theorem fraccionamiento_no_anade_periodos (f : FallecimientoDelContribuyente) :
    f.periodosDeImputacion.length = 1 := by
  simp [FallecimientoDelContribuyente.periodosDeImputacion]

/-- [RIRPF 63.4.c] El fraccionamiento nunca pasa de cuatro años, por muchas rentas pendientes que haya. -/
theorem fraccionamiento_limitado_a_cuatro (f : FallecimientoDelContribuyente) :
    f.aniosDeFraccionamiento ≤ 4 :=
  Nat.min_le_right _ _

/-- [RIRPF 63.4.c] Con cuatro o más períodos pendientes, el fraccionamiento es exactamente de cuatro
años: el límite es un techo, no un reparto proporcional. -/
theorem fraccionamiento_de_cuatro_con_cuatro_periodos (f : FallecimientoDelContribuyente)
    (h : 4 ≤ f.periodosPendientesDistintos.length) :
    f.aniosDeFraccionamiento = 4 :=
  Nat.min_eq_right h

/-- [RIRPF 63.4.c] Los períodos que caben en el fraccionamiento más los que lo superan son todos los
períodos pendientes: no se pierde ninguna renta. -/
theorem periodosQueSuperanElLimite_suma (f : FallecimientoDelContribuyente)
    (h : 4 ≤ f.periodosPendientesDistintos.length) :
    f.periodosQueSuperanElLimite + f.aniosDeFraccionamiento =
      f.periodosPendientesDistintos.length := by
  unfold FallecimientoDelContribuyente.periodosQueSuperanElLimite
    FallecimientoDelContribuyente.aniosDeFraccionamiento
  simp only [Nat.min_eq_right h]
  exact Nat.sub_add_cancel h

/-! ## Propuestas para el núcleo -/

/-!
`sumarAnios` y `masDeUnAnio` son aritmética de calendario que necesita cualquier norma con plazos
expresados en años (aquí el art. 14.2.d y, en el mismo capítulo, los diez años del art. 14.2.m y los
cuatro del art. 14.2.g). Deberían vivir en `Nucleo/Calendario.lean`, junto a `DentroDeMeses`, que
resuelve el mismo problema para meses. Se definen aquí porque este módulo no puede modificar el núcleo.

`periodosDistintos` y `insertarSiFalta` son utilidades de listas que encajan en `Nucleo/Listas.lean`;
se definen aquí por la misma razón.
-/
