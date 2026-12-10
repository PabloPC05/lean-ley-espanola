import LeyEspanola.OtrosTributos.Tipos

/-!
# Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los
# incentivos fiscales al mecenazgo

Se formaliza la ley completa sobre el texto consolidado de `fuentes/es/BOE-A-2002-25039.md` (1.020
líneas, texto consolidado a 20 de diciembre de 2023, con la reforma del Real Decreto-ley 6/2023 con
efectos de 1 de enero de 2024). Las citas van entre corchetes con la sigla LMec y el precepto.

## Qué se formaliza

Título I:
* el objeto, la definición de mecenazgo como participación privada en actividades de interés general
  ([LMec 1.1]), la supletoriedad de las normas tributarias generales ([LMec 1.2]) y la salvaguarda
  de los regímenes forales y de los tratados ([LMec 1.3]).

Título II, régimen fiscal especial de las entidades sin fines lucrativos:
* las siete clases de entidad del artículo 2, con la exclusión de las residentes en jurisdicciones no
  cooperativas y sus dos excepciones ([LMec 2]);
* los diez requisitos del artículo 3: fines de interés general ([LMec 3.1.º]); destino de al menos el
  70 % de las rentas e ingresos en el plazo que va del ejercicio en que se obtienen a los cuatro
  años siguientes a su cierre, y del resto a dotación patrimonial o reservas ([LMec 3.2]), con las dos
  partidas que el precepto excluye del cálculo: la transmisión onerosa de inmuebles afectos
  reinvertida ([LMec 3.2.b]) y las aportaciones o donaciones en concepto de dotación patrimonial
  ([LMec 3.2.c]); límite del 40 % de las explotaciones económicas ajenas al objeto ([LMec 3.3]);
  destinatarios principales ([LMec 3.4]); gratuidad de los cargos y prohibición de que quienes los
  desempeñan participen en los resultados económicos ([LMec 3.5]); destino del patrimonio en la
  disolución y prohibición de reversión ([LMec 3.6]); inscripción en el registro ([LMec 3.7]);
  obligaciones contables ([LMec 3.8]); rendición de cuentas en seis meses ([LMec 3.9]); memoria
  económica anual ([LMec 3.10]);
* el domicilio fiscal y el orden de sus criterios ([LMec 4]); la normativa aplicable, con la lectura
  de las referencias al Impuesto sobre Sociedades como referencias al Impuesto sobre la Renta de no
  Residentes para las letras f) y g) del artículo 2 ([LMec 5]);
* las rentas exentas ([LMec 6]) y el catálogo cerrado de doce explotaciones económicas exentas, con
  los quince servicios de acción social del número 1.º, la exigencia de exención en el IVA para la
  enseñanza ([LMec 7.7.º]), la exclusión del deporte de espectáculo ([LMec 7.10.º]), el límite del
  20 % de las explotaciones auxiliares ([LMec 7.11.º]) y el umbral de 20.000 € de las de escasa
  relevancia ([LMec 7.12.º]);
* la base imponible y los gastos no deducibles, con el reparto proporcional ([LMec 8.1],
  [LMec 8.2]); la valoración de los bienes en la entidad adquirente ([LMec 9]); el tipo del 10 %
  ([LMec 10]); las obligaciones contables ([LMec 11]); las rentas no sujetas a retención
  ([LMec 12]); la obligación de declarar la totalidad de las rentas, exentas y no exentas
  ([LMec 13]); la opción por el régimen, su carácter indefinido y la regularización del
  incumplimiento ([LMec 14.1], [LMec 14.2], [LMec 14.3]);
* las exenciones en el Impuesto sobre Bienes Inmuebles ([LMec 15.1]), en el Impuesto sobre
  Actividades Económicas ([LMec 15.2]) y en el Impuesto sobre el Incremento de Valor de los Terrenos
  de Naturaleza Urbana ([LMec 15.3]), y sus condiciones de aplicación ([LMec 15.4], [LMec 15.5]).

Título III, incentivos fiscales al mecenazgo:
* las cinco clases de entidad beneficiaria ([LMec 16]) y las que designan las disposiciones
  adicionales;
* los donativos, donaciones y aportaciones deducibles, con la recompensa simbólica del 15 % y el
  tope de 25.000 € ([LMec 17.1], [LMec 17.2]) y la revocación ([LMec 17.3]); la base de las
  deducciones, con el usufructo al 2 % del valor catastral y el límite del valor normal de mercado
  ([LMec 18.1], [LMec 18.2]);
* la deducción en el IRPF: escala del 80 % sobre los primeros 250 € y del 40 % sobre el resto, con
  el 45 % por fidelización ([LMec 19.1]) y el cómputo de la base a efectos del límite ([LMec 19.2]);
* la deducción en el IS: 40 % de la base, 50 % por fidelización, límite del 15 % de la base
  imponible y arrastre de diez períodos ([LMec 20.1], [LMec 20.2]);
* la deducción en el IRNR, con establecimiento permanente y sin él ([LMec 21.1], [LMec 21.2]); las
  actividades prioritarias de mecenazgo y la elevación de cinco puntos ([LMec 22]); la exención de
  las rentas y del incremento de valor de los terrenos en los donativos ([LMec 23.1], [LMec 23.2]);
  la certificación justificativa con sus seis extremos ([LMec 24.1] a [LMec 24.3]);
* los convenios de colaboración empresarial ([LMec 25.1] a [LMec 25.3]), los gastos en actividades de
  interés general ([LMec 26.1], [LMec 26.2]) y los programas de apoyo a acontecimientos de
  excepcional interés público con sus límites máximos ([LMec 27.1] a [LMec 27.5]).

Disposiciones: el 10 % residual por donativos del artículo 55.3 de la Ley 40/1998 y la imputación por
cuartas partes del artículo 14.2 de la misma ley ([LMec DA1.1], [LMec DA1.2]); el 10 % de las
entidades a las que se aplica este régimen y la contabilidad separable ([LMec DA2.3], [LMec DA2.7]);
la exención del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados
([LMec DA3]); el patrimonio histórico de las Comunidades Autónomas ([LMec DA4]); Cruz Roja, la
Organización Nacional de Ciegos Españoles, la Obra Pía de los Santos Lugares, los consorcios y museos
designados, las fundaciones de entidades religiosas, la Iglesia Católica y otras confesiones, el
Instituto de España y las Reales Academias ([LMec DA5] a [LMec DA10]); la obra social de las cajas de
ahorro ([LMec DA11]); las federaciones deportivas ([LMec DA12.1], [LMec DA12.2]); las entidades
benéficas de construcción ([LMec DA13]); las consultas vinculantes ([LMec DA14]); el Patrimonio
Mundial de la Unesco ([LMec DA15]); las Haciendas locales ([LMec DA16]); las remisiones normativas
([LMec DA17]); el Museo Nacional del Prado y el Museo Nacional Centro de Arte Reina Sofía
([LMec DA18], [LMec DA19]); los regímenes transitorios ([LMec DT1] a [LMec DT4]); la derogación
([LMec DD]); la habilitación a la Ley de Presupuestos Generales del Estado ([LMec DF1]) y la entrada
en vigor ([LMec DF3]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), de modo que el 10 % es 1000 y el 45 % es 4500; la aplicación de un porcentaje
  trunca al céntimo porque la ley no fija regla de redondeo, y los umbrales de los artículos 3, 7 y
  17 se comprueban multiplicando, sin dividir, para que la frontera sea exacta.
  Caso: una explotación auxiliar con 200 € de cifra de negocios sobre 1.000 € de ingresos totales
  respeta el 20 % del artículo 7.11.º y con 201 € no.
  Fuente: [LMec 10], [LMec 7.11.º], [LMec 17.2]; `LeyEspanola/OtrosTributos/Tipos.lean`
  (`aplicarPuntosBasicos`).
* El plazo del artículo 3.2 se lleva por años contados desde el ejercicio en que se obtienen las
  rentas, no por fechas: el año 0 es el de obtención y los años 1 a 4 son los cuatro siguientes al
  cierre del ejercicio.
  Caso: rentas de 2020 destinadas en 2024 cumplen el plazo y destinadas en 2025 no lo cumplen.
  Fuente: [LMec 3.2], que fija el plazo «entre el inicio del ejercicio en que se hayan obtenido las
  respectivas rentas e ingresos y los cuatro años siguientes al cierre de dicho ejercicio».
* Los datos de la entidad y del donativo se reciben ya cuantificados: el módulo no determina la base
  imponible del Impuesto sobre Sociedades conforme a su propia ley ni valora los bienes donados, que
  llegan como importes o como valoraciones.
  Caso: una entidad con 1.000 € de rentas de explotaciones no exentas y 500 € de rentas exentas
  declara una base imponible de 1.000 €, sin que el módulo recalcule esas cifras.
  Fuente: [LMec 8.1], que remite a la normativa general del Impuesto sobre Sociedades en lo no
  previsto.
* Los límites que la ley no cifra llegan como datos o parámetros: el de las dietas exceptuadas de
  gravamen del artículo 3.5.º, como dato de si se respeta o no; el porcentaje del límite de la base de
  la deducción del artículo 19.2, que el artículo 69.1 de la Ley 35/2006 fija en el 10 % de la base
  liquidable; el interés legal del dinero del artículo 18.1.e); y los intereses de demora del artículo
  14.3.
  Caso: con una base liquidable de 15.000 € y el límite del 10 % la deducción del artículo 19 se
  topa en la base de 1.500 €, y con el límite en el 5 % en 750 €.
  Fuente: [LMec 3.5], [LMec 19.2], [LMec 18.1.e)]; artículo 69.1 de la Ley 35/2006, de 28 de
  noviembre (`fuentes/es/BOE-A-2006-20764.md`), al que remite el artículo 19.2.
* La deducción del artículo 20 se da como importe deducible: la ley la aplica sobre la cuota íntegra
  «minorada en las deducciones y bonificaciones» del Título VI de la Ley del Impuesto sobre Sociedades,
  y el módulo no reconstruye esa cuota previa.
  Caso: una entidad con una cuota íntegra de 100.000 € minorada en 20.000 € y una base de deducción de
  10.000 € deduce 4.000 €, que es lo que devuelve el módulo, sin volver a restar la minoración.
  Fuente: [LMec 20.1].
* La fidelización de los artículos 19.1 y 20.1 se modela con los tres importes donados a la misma
  entidad (este ejercicio y los dos inmediatos anteriores) y no con fechas.
  Caso: con 1.000 € en 2023 y 1.000 € en 2024 y nada en 2022, el modelo no aprecia fidelización
  salvo que se active `Criterios.fidelizacionRequiereDosEjercicios := false`.
  Fuente: [LMec 19.1], [LMec 20.1].

## Interpretaciones

* El artículo 3.2 exige destinar el 70 % «de las siguientes rentas e ingresos» y enumera tres clases
  (explotaciones, transmisiones y otros ingresos): la lectura adoptada suma las tres y comprueba el
  70 % del conjunto, que es la que no obliga a cumplir el porcentaje clase por clase. La otra lectura
  queda en `Criterios.setentaPorCientoPorClase`.
  Caso: rentas de explotaciones de 100 € y otros ingresos de 100 €, con 60 € destinados de las
  primeras y 100 € de los segundos: sumando se destina el 80 % y se cumple; clase por clase las
  explotaciones solo llegan al 60 % y no se cumple.
  Fuente: [LMec 3.2], cuyo segundo párrafo manda destinar «el resto de las rentas e ingresos a
  incrementar la dotación patrimonial o las reservas», lo que supone un único porcentaje sobre el
  total.
* La fidelización de los artículos 19.1 y 20.1 exige donativos «en los dos períodos impositivos
  inmediatos anteriores»: la lectura adoptada pide donativos en los dos ejercicios anteriores y
  compara los tres importes; la alternativa solo compara importes y admite al donante que empezó el
  año anterior. La bifurcación queda en `Criterios.fidelizacionRequiereDosEjercicios`.
  Caso: donativos de 1.000 € en 2023 y 1.000 € en 2024, sin donativo en 2022: con la lectura
  adoptada el exceso sobre 250 € va al 40 % y con la otra al 45 %.
  Fuente: [LMec 19.1], [LMec 20.1].
* El artículo 19.1 aplica la escala a «la base de la deducción correspondiente al conjunto» y el
  párrafo segundo habla del exceso «en favor de esa misma entidad»: no dice cómo se reparte el tramo
  de 250 € cuando hay varias entidades. La lectura adoptada da un único tramo de 250 € para el
  conjunto y aplica el 45 % al exceso que corresponde a las entidades fidelizadas; la otra da un
  tramo de 250 € a cada entidad. La bifurcación queda en `Criterios.tramoInicialPorEntidad`.
  Caso: dos donativos de 200 € a dos entidades fidelizadas: con un solo tramo la deducción es 267,50
  € (200 € del 80 % de 250 € y 67,50 € del 45 % de 150 €) y con un tramo por entidad, 320 €.
  Fuente: [LMec 19.1].
* El artículo 3.9 pide rendir cuentas «antes de transcurridos seis meses desde el cierre»: se computa
  el mes sexto dentro del plazo, de modo que unas cuentas rendidas a los seis meses cumplen y a los
  siete no.
  Caso: cuentas rendidas a los 6 meses del cierre cumplen el requisito y a los 7 no.
  Fuente: [LMec 3.9].
* Fricción: la disposición adicional duodécima se refiere a «el párrafo e) del artículo 2» cuando las
  federaciones deportivas, el Comité Olímpico Español y el Comité Paralímpico Español son la letra d);
  se toma como destinatarias a las entidades deportivas, que son las que nombra el preámbulo de la ley
  al describir la excepción.
  Caso: una federación deportiva no incluye en el cómputo del 40 % los ingresos de sus espectáculos
  deportivos, y una fundación no deportiva no puede acogerse a esa exclusión.
  Fuente: [LMec DA12.1], [LMec 2.d)], preámbulo IV de la Ley 49/2002.
* El artículo 3.5 exime a las entidades de la letra e) del artículo 2 de «lo dispuesto en el párrafo
  anterior», que es la gratuidad de los cargos y el reembolso de gastos, pero no de la prohibición de
  participar en los resultados económicos que fija el párrafo cuarto: la lectura adoptada extiende esa
  prohibición a las federaciones y asociaciones de entidades sin fines lucrativos.
  Caso: una federación que retribuye a sus patronos cumple el número 5.º, y no lo cumple si esos
  patronos participan en los resultados de una explotación no exenta.
  Fuente: [LMec 3.5], párrafos primero, segundo y cuarto.

## No formalizado

- [LMec DA1.3] no formalizado: modifica el artículo 55.5 de la Ley 40/1998 (deducción del 15 % por
  actuaciones de protección del patrimonio histórico), precepto de otra ley que se formaliza en su
  propio módulo.
- [LMec DA2.1] no formalizado: nueva redacción del artículo 9.2 de la Ley 43/1995, que declara
  parcialmente exentas a las entidades sin ánimo de lucro, materia del Impuesto sobre Sociedades.
- [LMec DA2.2] no formalizado: nueva redacción del artículo 26.2 de la Ley 43/1995, con los tipos del
  25 % de mutuas, sociedades de garantía recíproca, cooperativas de crédito, colegios profesionales y
  partidos políticos; materia del Impuesto sobre Sociedades.
- [LMec DA2.4] no formalizado: nueva redacción del artículo 35 de la Ley 43/1995 (deducción del 15 %
  por el patrimonio histórico y por producciones cinematográficas y edición de libros); materia del
  Impuesto sobre Sociedades.
- [LMec DA2.5] no formalizado: nueva redacción del artículo 134 de la Ley 43/1995 (rentas exentas de
  las entidades parcialmente exentas), con los plazos de reinversión de tres y siete años; materia
  del Impuesto sobre Sociedades.
- [LMec DA2.6] no formalizado: nueva redacción del artículo 135 de la Ley 43/1995 (base imponible de
  las entidades parcialmente exentas); materia del Impuesto sobre Sociedades.
- [LMec DA15] no formalizado: la relación del anexo enumera ciudades, conjuntos y bienes declarados
  Patrimonio Mundial por la Unesco; es un catálogo de lugares, no una regla, y las deducciones a las
  que sirve se remiten a las disposiciones adicionales primera y segunda.
- [LMec DF2] no formalizado: habilita al Gobierno para dictar las disposiciones de desarrollo y
  ejecución de la ley, sin regla comprobable.
-/

namespace LeyEspanola.OtrosTributos.Mecenazgo

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LMec 19.1] [LMec 20.1] La fidelización exige donativos «en los dos períodos impositivos
  inmediatos anteriores» y que el importe de este ejercicio y el del anterior sean, en cada uno de
  ellos, iguales o superiores al del ejercicio inmediato anterior. `true` = hay que haber donado en
  los dos ejercicios anteriores, de modo que el primero de una serie no fideliza (lectura adoptada);
  `false` = basta con que los importes no bajen, de modo que quien empezó el año anterior fideliza.
  Caso: donativos de 1.000 € en 2023 y 1.000 € en 2024, sin donativo en 2022: con `true` el exceso
  sobre 250 € va al 40 % y con `false` al 45 %.
  Fuente: BOE-A-2002-25039, arts. 19.1 y 20.1, que hablan de donativos «en los dos períodos
  impositivos inmediatos anteriores» en favor de una misma entidad. -/
  fidelizacionRequiereDosEjercicios : Bool := true
  /-- [LMec 3.2] El requisito de destinar el 70 % se refiere a «las siguientes rentas e ingresos»,
  que el precepto enumera en tres clases. `false` = se suma el conjunto de las tres y se comprueba el
  70 % del total (lectura adoptada); `true` = hay que llegar al 70 % en cada clase por separado.
  Caso: rentas de explotaciones de 100 € y otros ingresos de 100 €, con 60 € destinados de las
  primeras y 100 € de los segundos: con `false` se destina el 80 % y se cumple; con `true` las
  explotaciones se quedan en el 60 % y no se cumple.
  Fuente: BOE-A-2002-25039, art. 3.2, y su párrafo final, que manda destinar «el resto de las rentas
  e ingresos» a dotación patrimonial o reservas, lo que presupone un único porcentaje del total. -/
  setentaPorCientoPorClase : Bool := false
  /-- [LMec 19.1] La escala del artículo se aplica a «la base de la deducción correspondiente al
  conjunto» de donativos y el párrafo segundo aplica el 45 % al exceso «en favor de esa misma
  entidad», sin decir cómo se reparte el tramo de 250 € entre varias entidades. `false` = un único
  tramo de 250 € al 80 % para el conjunto, y el 45 % sobre el exceso de las entidades fidelizadas
  (lectura adoptada); `true` = un tramo de 250 € al 80 % por cada entidad.
  Caso: dos donativos de 200 € a dos entidades fidelizadas: con `false` la deducción es 267,50 € y
  con `true` 320 €.
  Fuente: BOE-A-2002-25039, art. 19.1, párrafos primero y segundo. -/
  tramoInicialPorEntidad : Bool := false

/-! ## Porcentajes y umbrales -/

/-- `parte` alcanza el porcentaje `pb` (en puntos básicos) de `total`, sin dividir: la comparación se
hace multiplicando los dos lados por diez mil, de modo que la frontera del porcentaje es exacta. -/
def AlcanzaElPorcentaje (parte total : Centimos) (pb : PuntosBasicos) : Bool :=
  decide (total * pb ≤ parte * 10000)

/-- `parte` no excede el porcentaje `pb` (en puntos básicos) de `total`, sin dividir. -/
def NoExcedeElPorcentaje (parte total : Centimos) (pb : PuntosBasicos) : Bool :=
  decide (parte * 10000 ≤ total * pb)

/-- La aplicación de un porcentaje en puntos básicos no disminuye al crecer el importe. -/
theorem aplicarPuntosBasicos_mono {a b : Centimos} (pb : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos a pb ≤ aplicarPuntosBasicos b pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- Cualquier importe alcanza el 100 % de sí mismo, y por tanto también cualquier porcentaje menor. -/
theorem alcanza_su_propio_importe (total : Centimos) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    AlcanzaElPorcentaje total total pb = true := by
  unfold AlcanzaElPorcentaje
  exact decide_eq_true (Nat.mul_le_mul_left total h)

example : AlcanzaElPorcentaje (euros 700) (euros 1000) 7000 = true := by decide
example : AlcanzaElPorcentaje (euros 699) (euros 1000) 7000 = false := by decide
example : NoExcedeElPorcentaje (euros 400) (euros 1000) 4000 = true := by decide
example : NoExcedeElPorcentaje (euros 401) (euros 1000) 4000 = false := by decide

/-! ## Objeto, mecenazgo y ámbito de aplicación (art. 1) -/

/-- Territorios con régimen tributario propio a los que remite el artículo 1.3. -/
inductive Territorio where
  /-- Territorio en el que rige la ley estatal sin régimen foral. -/
  | regimenComun
  /-- Territorios Históricos del País Vasco (Concierto Económico). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico). -/
  | navarra
  deriving Repr, DecidableEq

/-- [LMec 1.3] Los regímenes tributarios forales de Concierto y Convenio económico en vigor quedan a
salvo: la ley se entiende sin perjuicio de ellos. -/
def TieneRegimenForal : Territorio → Bool
  | .regimenComun => false
  | .paisVasco => true
  | .navarra => true

theorem los_forales_son_paisVasco_y_navarra :
    [Territorio.paisVasco, .navarra].all TieneRegimenForal = true ∧
      TieneRegimenForal .regimenComun = false := by decide

/-- [LMec 1.1] Una actuación es mecenazgo cuando hay participación privada en la realización de una
actividad de interés general: son los dos elementos que da la definición. -/
structure Actuacion where
  /-- La financiación o la aportación procede de un sujeto privado. -/
  participacionPrivada : Bool := true
  /-- La actividad realizada es de interés general. -/
  actividadDeInteresGeneral : Bool := true
  deriving Repr, DecidableEq

/-- [LMec 1.1] Es mecenazgo la actuación que reúne la participación privada y la actividad de
interés general. -/
def Actuacion.EsMecenazgo (a : Actuacion) : Bool :=
  a.participacionPrivada && a.actividadDeInteresGeneral

theorem el_mecenazgo_exige_ambos_elementos (a : Actuacion)
    (h : a.actividadDeInteresGeneral = false) : a.EsMecenazgo = false := by
  simp [Actuacion.EsMecenazgo, h]

example : Actuacion.EsMecenazgo { participacionPrivada := true, actividadDeInteresGeneral := true } =
    true := by decide
example : Actuacion.EsMecenazgo { participacionPrivada := false } = false := by decide

/-- [LMec 1.2] En lo no previsto en la ley se aplican las normas tributarias generales: la ley no
agota la regulación del régimen. -/
def RemiteALasNormasTributariasGenerales : Bool := true

/-- [LMec 1.3] La ley se aplica también en los territorios forales sin perjuicio de su régimen
propio, de modo que la remisión a la Ley 58/2003 y a los tratados se mantiene en los tres. -/
def SeAplicaSinPerjuicioDelRegimenForal (_t : Territorio) : Bool := true

theorem la_ley_se_aplica_en_los_tres_territorios :
    [Territorio.regimenComun, .paisVasco, .navarra].all SeAplicaSinPerjuicioDelRegimenForal =
      true := by decide

/-! ## Entidades sin fines lucrativos (art. 2) -/

/-- [LMec 2] Clases de entidad que la ley considera sin fines lucrativos, letras a) a g). Las letras
f) y g) son entidades no residentes. -/
inductive ClaseDeEntidad where
  /-- [LMec 2.a] Las fundaciones. -/
  | fundacion
  /-- [LMec 2.b] Las asociaciones declaradas de utilidad pública. -/
  | asociacionDeUtilidadPublica
  /-- [LMec 2.c] Las organizaciones no gubernamentales de desarrollo de la Ley 23/1998. -/
  | ongDeDesarrollo
  /-- [LMec 2.d] Las federaciones deportivas, el Comité Olímpico Español y el Comité Paralímpico
  Español. -/
  | entidadDeportiva
  /-- [LMec 2.e] Las federaciones y asociaciones de las entidades de las letras anteriores. -/
  | federacionOAsociacionDeEntidades
  /-- [LMec 2.f] Las entidades no residentes que operen en España con establecimiento permanente y
  sean análogas a las anteriores. -/
  | noResidenteConEstablecimientoPermanente
  /-- [LMec 2.g] Las entidades residentes en un Estado miembro de la Unión Europea o del Espacio
  Económico Europeo con asistencia mutua, sin establecimiento permanente en España. -/
  | residenteEnLaUnionEuropeaSinEstablecimientoPermanente
  deriving Repr, DecidableEq

/-- [LMec 2] Las siete clases del artículo, en el orden de sus letras. -/
def clasesDeEntidad : List ClaseDeEntidad :=
  [.fundacion, .asociacionDeUtilidadPublica, .ongDeDesarrollo, .entidadDeportiva,
   .federacionOAsociacionDeEntidades, .noResidenteConEstablecimientoPermanente,
   .residenteEnLaUnionEuropeaSinEstablecimientoPermanente]

theorem las_clases_del_articulo_2_son_siete : clasesDeEntidad.length = 7 := by decide

/-- [LMec 2.f] [LMec 2.g] Las dos clases no residentes, a las que el artículo 5 lee sus referencias
al Impuesto sobre Sociedades como referencias al Impuesto sobre la Renta de no Residentes. -/
def ClaseDeEntidad.EsNoResidente : ClaseDeEntidad → Bool
  | .noResidenteConEstablecimientoPermanente => true
  | .residenteEnLaUnionEuropeaSinEstablecimientoPermanente => true
  | _ => false

theorem las_no_residentes_son_las_letras_f_y_g :
    [ClaseDeEntidad.noResidenteConEstablecimientoPermanente,
      .residenteEnLaUnionEuropeaSinEstablecimientoPermanente].all ClaseDeEntidad.EsNoResidente =
        true ∧
      ClaseDeEntidad.EsNoResidente .fundacion = false := by decide

/-- [LMec 2.d] Las entidades deportivas, a las que la disposición adicional duodécima excluye del
cómputo del 40 %. -/
def ClaseDeEntidad.EsDeportiva : ClaseDeEntidad → Bool
  | .entidadDeportiva => true
  | _ => false

/-- [LMec 2] Datos de una entidad que condicionan su inclusión en el artículo. Los campos se
inicializan en el valor que no excluye, de modo que un caso se construye cambiando el que se quiere
probar. -/
structure Entidad where
  /-- Clase del artículo 2 a la que pertenece. -/
  clase : ClaseDeEntidad := .fundacion
  /-- Residente en una jurisdicción no cooperativa. -/
  residenteEnJurisdiccionNoCooperativa : Bool := false
  /-- Estado miembro de la Unión Europea, que es la excepción propia de la letra f). -/
  estadoMiembroDeLaUnionEuropea : Bool := false
  /-- Su constitución y operativa responden a motivos económicos válidos. -/
  acreditaMotivosEconomicosValidos : Bool := false
  deriving Repr, DecidableEq

/-- [LMec 2] Exclusión de las entidades residentes en jurisdicciones no cooperativas. La letra f)
solo la salva si se trata de un Estado miembro de la Unión Europea y se acreditan motivos económicos
válidos; la letra g) exige únicamente los motivos económicos válidos. -/
def Entidad.ExcluidaPorJurisdiccionNoCooperativa (e : Entidad) : Bool :=
  match e.clase with
  | .noResidenteConEstablecimientoPermanente =>
      e.residenteEnJurisdiccionNoCooperativa &&
        !(e.estadoMiembroDeLaUnionEuropea && e.acreditaMotivosEconomicosValidos)
  | .residenteEnLaUnionEuropeaSinEstablecimientoPermanente =>
      e.residenteEnJurisdiccionNoCooperativa && !e.acreditaMotivosEconomicosValidos
  | _ => false

/-- [LMec 2.f] Una entidad no residente con establecimiento permanente de un Estado miembro de la
Unión Europea que acredita motivos económicos válidos no queda excluida. -/
example : (Entidad.ExcluidaPorJurisdiccionNoCooperativa
    { clase := .noResidenteConEstablecimientoPermanente
      residenteEnJurisdiccionNoCooperativa := true
      estadoMiembroDeLaUnionEuropea := true
      acreditaMotivosEconomicosValidos := true }) = false := by decide

/-- [LMec 2.f] La misma entidad fuera de la Unión Europea queda excluida aunque acredite motivos
económicos válidos: la excepción de la letra f) exige las dos cosas. -/
example : (Entidad.ExcluidaPorJurisdiccionNoCooperativa
    { clase := .noResidenteConEstablecimientoPermanente
      residenteEnJurisdiccionNoCooperativa := true
      acreditaMotivosEconomicosValidos := true }) = true := by decide

/-- [LMec 2.g] En la letra g) basta acreditar motivos económicos válidos, sin que la entidad tenga
que ser de un Estado miembro. -/
example : (Entidad.ExcluidaPorJurisdiccionNoCooperativa
    { clase := .residenteEnLaUnionEuropeaSinEstablecimientoPermanente
      residenteEnJurisdiccionNoCooperativa := true
      acreditaMotivosEconomicosValidos := true }) = false := by decide

/-- [LMec 2] La exclusión por jurisdicción no cooperativa solo alcanza a las letras f) y g): una
fundación residente en España no se ve afectada por ese dato. -/
theorem la_exclusion_solo_alcanza_a_las_no_residentes (e : Entidad)
    (h : e.clase = .fundacion) : e.ExcluidaPorJurisdiccionNoCooperativa = false := by
  obtain ⟨clase, residente, union, motivos⟩ := e
  subst h
  rfl

/-! ## Requisitos de las entidades sin fines lucrativos (art. 3) -/

/-- [LMec 3.2] Las tres clases de rentas e ingresos sobre las que se calcula el 70 %: rentas de las
explotaciones económicas (letra a), rentas de transmisiones de bienes o derechos (letra b) y los
demás ingresos, ya deducidos los gastos de obtención (letra c). -/
inductive ClaseDeRenta where
  /-- [LMec 3.2.a] Rentas de las explotaciones económicas que desarrolle. -/
  | explotaciones
  /-- [LMec 3.2.b] Rentas derivadas de la transmisión de bienes o derechos de su titularidad. -/
  | transmisiones
  /-- [LMec 3.2.c] Ingresos por cualquier otro concepto, deducidos los gastos de obtención. -/
  | otrosIngresos
  deriving Repr, DecidableEq

/-- [LMec 3.2] Las tres clases, en el orden de las letras a) a c). -/
def clasesDeRenta : List ClaseDeRenta := [.explotaciones, .transmisiones, .otrosIngresos]

theorem las_clases_de_renta_son_tres : clasesDeRenta.length = 3 := by decide

/-- [LMec 3.2] Rentas e ingresos del ejercicio en las tres clases, con las dos partidas que el
precepto manda dejar fuera del cálculo: la transmisión onerosa de inmuebles afectos reinvertida
[LMec 3.2.b] y las aportaciones o donaciones recibidas en concepto de dotación patrimonial
[LMec 3.2.c]. Las dos se descuentan en `Rentas.importe`. -/
structure Rentas where
  /-- [LMec 3.2.a] Rentas de las explotaciones económicas. -/
  deExplotaciones : Centimos := 0
  /-- [LMec 3.2.b] Rentas de transmisiones. -/
  deTransmisiones : Centimos := 0
  /-- [LMec 3.2.c] Otros ingresos, netos de los gastos de obtención. -/
  deOtrosIngresos : Centimos := 0
  /-- [LMec 3.2.b] Parte de las rentas de transmisiones que no entra en el cálculo: la obtenida en
  la transmisión onerosa de bienes inmuebles en los que la entidad desarrolla la actividad propia
  de su objeto o finalidad específica, siempre que el importe de la transmisión se reinvierta en
  bienes y derechos en los que concurra esa circunstancia. -/
  transmisionDeInmuebleAfectoReinvertida : Centimos := 0
  /-- [LMec 3.2.c] Parte de los demás ingresos que no entra en el cálculo: las aportaciones o
  donaciones recibidas en concepto de dotación patrimonial en el momento de la constitución o en un
  momento posterior. -/
  dotacionPatrimonial : Centimos := 0
  deriving Repr, DecidableEq

/-- [LMec 3.2] Importe de cada clase de renta, ya descontadas las partidas que el precepto excluye
del cálculo. La resta trunca en cero, de modo que una exclusión mayor que la renta de su clase deja
la clase en cero. -/
def Rentas.importe (r : Rentas) : ClaseDeRenta → Centimos
  | .explotaciones => r.deExplotaciones
  | .transmisiones => r.deTransmisiones - r.transmisionDeInmuebleAfectoReinvertida
  | .otrosIngresos => r.deOtrosIngresos - r.dotacionPatrimonial

/-- [LMec 3.2] Total de las rentas e ingresos de las tres clases, que es la base del 70 %: la suma de
los importes ya depurados de `Rentas.importe`, para que las dos lecturas del porcentaje —del
conjunto y clase por clase— compartan la misma base. -/
def Rentas.total (r : Rentas) : Centimos :=
  r.importe .explotaciones + r.importe .transmisiones + r.importe .otrosIngresos

/-- [LMec 3.2] Aplicación de rentas e ingresos a los fines: clase de renta, importe y año en que se
aplica, contado desde el ejercicio en que se obtuvo la renta (0 = ese ejercicio). -/
structure Destino where
  /-- Clase de renta a la que se aplica el importe. -/
  clase : ClaseDeRenta := .explotaciones
  /-- Importe aplicado a los fines. -/
  importe : Centimos := 0
  /-- Años transcurridos desde el ejercicio en que se obtuvo la renta. -/
  anio : Nat := 0
  deriving Repr, DecidableEq

/-- [LMec 3.2] Último año del plazo: los cuatro años siguientes al cierre del ejercicio en que se
obtuvieron las rentas. -/
def ultimoAnioDelPlazo : Nat := 4

/-- [LMec 3.2] El destino cuenta si se aplica en el ejercicio en que se obtuvo la renta o en los
cuatro años siguientes a su cierre. -/
def DentroDelPlazo (anio : Nat) : Bool :=
  decide (anio ≤ ultimoAnioDelPlazo)

/-- [LMec 3.2] Aplicaciones de rentas de una clase que caen dentro del plazo. -/
def destinosDeLaClase (destinos : List Destino) (clase : ClaseDeRenta) : List Destino :=
  destinos.filter (fun d => decide (d.clase = clase) && DentroDelPlazo d.anio)

/-- [LMec 3.2] Importe aplicado a los fines en una clase de renta, dentro del plazo. -/
def destinado (destinos : List Destino) (clase : ClaseDeRenta) : Centimos :=
  (destinosDeLaClase destinos clase).map (·.importe) |>.sum

/-- [LMec 3.2] Importe aplicado a los fines en el conjunto de las tres clases, dentro del plazo. -/
def destinadoTotal (destinos : List Destino) : Centimos :=
  ((destinos.filter (fun d => DentroDelPlazo d.anio)).map (·.importe)).sum

/-- [LMec 3.2] Requisito de destino: al menos el 70 % de las rentas e ingresos a los fines, dentro
del plazo. La lectura adoptada comprueba el 70 % del conjunto; `Criterios.setentaPorCientoPorClase`
lo comprueba clase por clase. El resto va a incrementar la dotación patrimonial o las reservas, lo
que no exige comprobación aparte. -/
def CumpleDestinoDeRentas (r : Rentas) (destinos : List Destino) (c : Criterios := {}) : Bool :=
  if c.setentaPorCientoPorClase then
    clasesDeRenta.all (fun k => AlcanzaElPorcentaje (destinado destinos k) (r.importe k) 7000)
  else
    AlcanzaElPorcentaje (destinadoTotal destinos) r.total 7000

/-- [LMec 3.2] Con rentas de explotaciones de 1.000 € y 700 € destinadas se cumple el 70 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 } [{ importe := euros 700 }] =
    true := by decide

/-- [LMec 3.2] Con 699 € no se llega al 70 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 } [{ importe := euros 699 }] =
    false := by decide

/-- [LMec 3.2] El destino fuera del plazo no cuenta, aunque sea del importe exacto. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ importe := euros 700, anio := 5 }] = false := by decide

/-- [LMec 3.2] El destino en el último año del plazo sí cuenta. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ importe := euros 700, anio := 4 }] = true := by decide

/-- [LMec 3.2] Sumando las tres clases se cumple el 70 % del total aunque una de ellas se quede muy
por debajo. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ clase := .explotaciones, importe := euros 60 },
      { clase := .otrosIngresos, importe := euros 100 }] = true := by decide

/-- [LMec 3.2] Con la lectura clase por clase, las explotaciones solo llegan al 60 % y no se
cumple. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ clase := .explotaciones, importe := euros 60 },
      { clase := .otrosIngresos, importe := euros 100 }]
    { setentaPorCientoPorClase := true } = false := by decide

/-- [LMec 3.2.b] La transmisión onerosa de un inmueble afecto reinvertida no entra en la base del
70 %: con 100.000 € de explotaciones y una transmisión de 200.000 € reinvertida la base es de
100.000 €, el 70 % son 70.000 € y los 100.000 € destinados cumplen; sin la exclusión la base sería de
300.000 € y los 100.000 € destinados no llegarían a los 210.000 € exigidos. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 200000
      transmisionDeInmuebleAfectoReinvertida := euros 200000 }
    [{ importe := euros 100000 }] = true := by decide

/-- [LMec 3.2.b] Sin la reinversión la misma transmisión sí computa: la base es de 300.000 €, el
70 % son 210.000 € y los 100.000 € destinados no llegan. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 200000 }
    [{ importe := euros 100000 }] = false := by decide

/-- [LMec 3.2.c] La dotación patrimonial tampoco entra en la base: 50.000 € de explotaciones y
150.000 € de otros ingresos de los que 100.000 € son donaciones en concepto de dotación patrimonial
dan una base de 100.000 €, de modo que 70.000 € destinados alcanzan el 70 %. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 50000
      deOtrosIngresos := euros 150000
      dotacionPatrimonial := euros 100000 }
    [{ clase := .otrosIngresos, importe := euros 70000 }] = true := by decide

theorem el_plazo_son_cuatro_anios (anio : Nat) (h : 4 < anio) : DentroDelPlazo anio = false := by
  unfold DentroDelPlazo ultimoAnioDelPlazo
  exact decide_eq_false (by omega)

theorem el_ultimo_anio_del_plazo_cuenta : DentroDelPlazo ultimoAnioDelPlazo = true := by decide

/-- [LMec 3.3] Requisito de actividad: el importe neto de la cifra de negocios de las explotaciones
económicas no exentas ajenas al objeto no puede exceder del 40 % de los ingresos totales de la
entidad. -/
def CumpleLimiteDeExplotacionesAjenas (cifraDeNegociosNoExentas ingresosTotales : Centimos) : Bool :=
  NoExcedeElPorcentaje cifraDeNegociosNoExentas ingresosTotales 4000

/-- [LMec 3.3] El 40 % exacto está permitido: la ley dice «no excede». -/
example : CumpleLimiteDeExplotacionesAjenas (euros 400) (euros 1000) = true := by decide

/-- [LMec 3.3] Un euro más sobre los ingresos totales agota el requisito. -/
example : CumpleLimiteDeExplotacionesAjenas (euros 401) (euros 1000) = false := by decide

/-- [LMec 3.4] [LMec 3.5] Excepciones que el artículo 3 reconoce a los números 4.º y 5.º: las
actividades de investigación científica y desarrollo tecnológico, las de asistencia social y las
deportivas del artículo 20.Uno.8.º y 13.º de la Ley 37/1992, las fundaciones de conservación del
patrimonio histórico y las entidades de la letra e) del artículo 2. -/
structure ExencionesDeLosNumeros4Y5 where
  /-- La actividad es de investigación científica o desarrollo tecnológico. -/
  investigacionODesarrollo : Bool := false
  /-- La actividad es de asistencia social del artículo 20.Uno.8.º del IVA. -/
  asistenciaSocial : Bool := false
  /-- La actividad es deportiva del artículo 20.Uno.13.º del IVA. -/
  deportiva : Bool := false
  /-- Es una fundación de conservación y restauración del patrimonio histórico. -/
  fundacionDePatrimonioHistorico : Bool := false
  /-- Es una entidad de la letra e) del artículo 2. -/
  esFederacionOAsociacion : Bool := false
  deriving Repr, DecidableEq

/-- [LMec 3.4] Excepción al requisito de destinatarios principales del número 4.º. -/
def ExencionesDeLosNumeros4Y5.EximeDelNumero4 (e : ExencionesDeLosNumeros4Y5) : Bool :=
  e.investigacionODesarrollo || e.asistenciaSocial || e.deportiva ||
    e.fundacionDePatrimonioHistorico || e.esFederacionOAsociacion

/-- [LMec 3.5] Excepción al requisito de gratuidad del número 5.º: solo las entidades de la letra e)
del artículo 2, sin perjuicio del régimen de las asociaciones declaradas de utilidad pública. -/
def ExencionesDeLosNumeros4Y5.EximeDelNumero5 (e : ExencionesDeLosNumeros4Y5) : Bool :=
  e.esFederacionOAsociacion

/-- [LMec 3.4] Una fundación de conservación del patrimonio histórico no queda sujeta al requisito de
destinatarios principales. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4
    { fundacionDePatrimonioHistorico := true } = true := by decide

/-- [LMec 3.4] Una fundación corriente sí queda sujeta. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 {} = false := by decide

/-- [LMec 3.5] La investigación no exime de la gratuidad de los cargos: solo lo hace la letra e). -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5
    { investigacionODesarrollo := true } = false := by decide

/-- [LMec 3] Datos de la entidad que deciden los diez requisitos del artículo. Los campos se
inicializan en el valor que cumple el requisito, de modo que un caso se construye cambiando el que se
quiere incumplir. -/
structure DatosEntidad where
  /-- [LMec 3.1.º] Persigue fines de interés general. -/
  persigueFinesDeInteresGeneral : Bool := true
  /-- [LMec 3.2] Rentas e ingresos del ejercicio. -/
  rentas : Rentas := {}
  /-- [LMec 3.2] Aplicaciones de rentas e ingresos a los fines. -/
  destinos : List Destino := []
  /-- [LMec 3.3] Cifra de negocios de las explotaciones no exentas ajenas al objeto. -/
  cifraDeNegociosNoExentas : Centimos := 0
  /-- [LMec 3.3] Ingresos totales de la entidad. -/
  ingresosTotales : Centimos := 0
  /-- [LMec DA12.1] Ingresos de espectáculos deportivos, que no entran en el cómputo del 40 % cuando
  la entidad es deportiva. -/
  ingresosDeEspectaculosDeportivos : Centimos := 0
  /-- [LMec DA12.1] La entidad es una de las deportivas del artículo 2. -/
  esEntidadDeportiva : Bool := false
  /-- [LMec 3.4] Ninguno de los fundadores, asociados, patronos, representantes, miembros de los
  órganos de gobierno ni sus cónyuges o parientes hasta el cuarto grado es destinatario principal. -/
  noEsDestinatarioPrincipal : Bool := true
  /-- [LMec 3.4] Ninguno de ellos se beneficia de condiciones especiales para usar los servicios. -/
  noSeBeneficiaDeCondicionesEspeciales : Bool := true
  /-- [LMec 3.4] [LMec 3.5] Excepciones de los números 4.º y 5.º. -/
  exenciones : ExencionesDeLosNumeros4Y5 := {}
  /-- [LMec 3.5] Los cargos de patrono, representante estatutario y miembro del órgano de gobierno
  son gratuitos. -/
  cargosGratuitos : Bool := true
  /-- [LMec 3.5] Las cantidades percibidas como reembolso de gastos no exceden de los límites del
  Impuesto sobre la Renta de las Personas Físicas para las dietas exceptuadas de gravamen. -/
  dietasDentroDelLimiteDelIRPF : Bool := true
  /-- [LMec 3.5] Los administradores que representan a la entidad en sociedades mercantiles perciben
  retribución por esa condición. -/
  retribuyeAAdministradoresEnMercantiles : Bool := false
  /-- [LMec 3.5] Esa retribución se reintegra a la entidad representada. -/
  losAdministradoresReintegranLaRetribucion : Bool := false
  /-- [LMec 3.5] Algún patrono, representante estatutario o miembro del órgano de gobierno participa
  en los resultados económicos de la entidad, por sí mismo o a través de persona o entidad
  interpuesta. -/
  participaEnLosResultadosEconomicos : Bool := false
  /-- [LMec 3.6] En caso de disolución el patrimonio se destina en su totalidad a entidades
  beneficiarias del mecenazgo o a entidades públicas no fundacionales de interés general. -/
  patrimonioAEntidadesBeneficiariasEnDisolucion : Bool := true
  /-- [LMec 3.6] Su régimen jurídico permite la reversión del patrimonio al aportante o a sus
  herederos o legatarios. -/
  permiteReversionDelPatrimonio : Bool := false
  /-- [LMec 3.6] La reversión solo está prevista en favor de entidades beneficiarias del mecenazgo. -/
  reversionSoloAFavorDeBeneficiarias : Bool := false
  /-- [LMec DA11] El patrimonio se destina a la obra social de las cajas de ahorro. -/
  destinoAObraSocialDeCajasDeAhorro : Bool := false
  /-- [LMec 3.7] Está inscrita en el registro correspondiente. -/
  inscritaEnElRegistro : Bool := true
  /-- [LMec 3.8] Cumple las obligaciones contables de su normativa o, en su defecto, del Código de
  Comercio. -/
  cumpleObligacionesContables : Bool := true
  /-- [LMec 3.9] Meses transcurridos desde el cierre del ejercicio hasta rendir cuentas. -/
  mesesHastaRendirCuentas : Nat := 6
  /-- [LMec 3.10] Elabora anualmente la memoria económica con ingresos y gastos por categorías y
  proyectos y con el porcentaje de participación en entidades mercantiles. -/
  elaboraMemoriaEconomica : Bool := true
  deriving Repr, DecidableEq

/-- [LMec 3.3] Cumplimiento del límite del 40 %, con la exclusión de los ingresos de espectáculos
deportivos de las entidades deportivas que ordena la disposición adicional duodécima.

Interpretación: los ingresos de espectáculos deportivos no se computan como ingresos de explotaciones
económicas no exentas —que es el numerador del porcentaje— y los ingresos totales de la entidad
siguen siendo el denominador, de modo que la exclusión favorece a las federaciones, que es el sentido
de la excepción. Además la disposición adicional duodécima declara esas rentas exentas
([LMec DA12.2]).
Caso: una federación con 1.000 € de ingresos totales, de ellos 100 € de espectáculos deportivos, y
450 € de cifra de negocios no exenta computa 350 € (35 %) y cumple, mientras que sin la exclusión
computaría el 45 % y no cumpliría.
Fuente: [LMec DA12.1], [LMec 3.3]. -/
def DatosEntidad.CumpleLimiteDeExplotaciones (e : DatosEntidad) : Bool :=
  let deportivos := if e.esEntidadDeportiva then e.ingresosDeEspectaculosDeportivos else 0
  CumpleLimiteDeExplotacionesAjenas (e.cifraDeNegociosNoExentas - deportivos) e.ingresosTotales

/-- [LMec 3.4] Cumplimiento del número 4.º, con sus excepciones. -/
def DatosEntidad.CumpleRequisitoDeDestinatarios (e : DatosEntidad) : Bool :=
  e.exenciones.EximeDelNumero4 || (e.noEsDestinatarioPrincipal && e.noSeBeneficiaDeCondicionesEspeciales)

/-- [LMec 3.5] Cumplimiento del número 5.º en la gratuidad de los cargos: cargos gratuitos, dietas
dentro de los límites del IRPF y, para los administradores de sociedades mercantiles, reintegro de
la retribución a la entidad. La prohibición de participar en los resultados económicos se comprueba
aparte, en `DatosEntidad.NoParticipaEnLosResultadosEconomicos`. -/
def DatosEntidad.CumpleGratuidadDeLosCargos (e : DatosEntidad) : Bool :=
  e.exenciones.EximeDelNumero5 ||
    (e.cargosGratuitos && e.dietasDentroDelLimiteDelIRPF &&
      (!e.retribuyeAAdministradoresEnMercantiles || e.losAdministradoresReintegranLaRetribucion))

/-- [LMec 3.5] Cumplimiento de la prohibición de participar en los resultados económicos: «Tales
personas no podrán participar en los resultados económicos de la entidad, ni por sí mismas, ni a
través de persona o entidad interpuesta».

Interpretación: la exención del párrafo segundo alcanza solo a «lo dispuesto en el párrafo anterior»,
que es la gratuidad y el reembolso de gastos, de modo que esta prohibición —párrafo cuarto— se aplica
también a las entidades de la letra e) del artículo 2.
Caso: una federación exenta de la gratuidad cuyos patronos participan en los resultados de una
explotación no exenta incumple el número 5.º y no es entidad sin fines lucrativos.
Fuente: [LMec 3.5], párrafos primero, segundo y cuarto. -/
def DatosEntidad.NoParticipaEnLosResultadosEconomicos (e : DatosEntidad) : Bool :=
  !e.participaEnLosResultadosEconomicos

/-- [LMec 3.6] Cumplimiento del número 6.º: destino del patrimonio a entidades beneficiarias o a
entidades públicas no fundacionales, sin reversión al aportante salvo que sea en favor de una entidad
beneficiaria. La disposición adicional undécima admite además el destino a la obra social de las
cajas de ahorro. -/
def DatosEntidad.CumpleDestinoDelPatrimonioEnDisolucion (e : DatosEntidad) : Bool :=
  (e.patrimonioAEntidadesBeneficiariasEnDisolucion || e.destinoAObraSocialDeCajasDeAhorro) &&
    (!e.permiteReversionDelPatrimonio || e.reversionSoloAFavorDeBeneficiarias)

/-- [LMec 3.9] Plazo de rendición de cuentas: seis meses desde el cierre del ejercicio. -/
def mesesParaRendirCuentas : Nat := 6

/-- [LMec 3.9] Las cuentas se rinden dentro del plazo si no pasan de seis meses desde el cierre. -/
def DatosEntidad.CumpleLaRendicionDeCuentas (e : DatosEntidad) : Bool :=
  decide (e.mesesHastaRendirCuentas ≤ mesesParaRendirCuentas)

/-- [LMec 3] Los diez requisitos del artículo, que se cumplen todos a la vez. -/
def CumpleLosRequisitos (e : DatosEntidad) (c : Criterios := {}) : Bool :=
  e.persigueFinesDeInteresGeneral &&
    CumpleDestinoDeRentas e.rentas e.destinos c &&
    e.CumpleLimiteDeExplotaciones &&
    e.CumpleRequisitoDeDestinatarios &&
    e.CumpleGratuidadDeLosCargos &&
    e.NoParticipaEnLosResultadosEconomicos &&
    e.CumpleDestinoDelPatrimonioEnDisolucion &&
    e.inscritaEnElRegistro &&
    e.cumpleObligacionesContables &&
    e.CumpleLaRendicionDeCuentas &&
    e.elaboraMemoriaEconomica

example : CumpleLosRequisitos {} = true := by decide

/-- [LMec 3.1.º] Una entidad cuyos fines no son de interés general no cumple el artículo, aunque
cumpla todo lo demás. -/
theorem sin_fines_de_interes_general_no_se_cumple (e : DatosEntidad) (c : Criterios)
    (h : e.persigueFinesDeInteresGeneral = false) : CumpleLosRequisitos e c = false := by
  simp [CumpleLosRequisitos, h]

/-- [LMec 3.7] La falta de inscripción en el registro impide cumplir los requisitos. -/
theorem sin_inscripcion_no_se_cumple (e : DatosEntidad) (c : Criterios)
    (h : e.inscritaEnElRegistro = false) : CumpleLosRequisitos e c = false := by
  simp [CumpleLosRequisitos, h]

/-- [LMec 3.9] Las cuentas rendidas a los siete meses no cumplen el plazo. -/
example : (DatosEntidad.CumpleLaRendicionDeCuentas { mesesHastaRendirCuentas := 7 }) = false := by
  decide

/-- [LMec 3.9] Las rendidas a los seis meses sí lo cumplen. -/
example : (DatosEntidad.CumpleLaRendicionDeCuentas { mesesHastaRendirCuentas := 6 }) = true := by
  decide

/-- [LMec 3.6] La reversión del patrimonio al aportante impide cumplir el número 6.º. -/
example : (DatosEntidad.CumpleDestinoDelPatrimonioEnDisolucion
    { permiteReversionDelPatrimonio := true }) = false := by decide

/-- [LMec 3.6] La reversión a otra entidad beneficiaria del mecenazgo sí lo cumple. -/
example : (DatosEntidad.CumpleDestinoDelPatrimonioEnDisolucion
    { permiteReversionDelPatrimonio := true, reversionSoloAFavorDeBeneficiarias := true }) = true := by
  decide

/-- [LMec DA11] El destino a la obra social de las cajas de ahorro cumple el número 6.º sin necesidad
de acudir a una entidad beneficiaria del mecenazgo. -/
example : (DatosEntidad.CumpleDestinoDelPatrimonioEnDisolucion
    { patrimonioAEntidadesBeneficiariasEnDisolucion := false
      destinoAObraSocialDeCajasDeAhorro := true }) = true := by decide

/-- [LMec 3.5] Retribuir a un administrador de una sociedad mercantil sin reintegro rompe la
gratuidad. -/
example : (DatosEntidad.CumpleGratuidadDeLosCargos
    { retribuyeAAdministradoresEnMercantiles := true }) = false := by decide

/-- [LMec 3.5] El reintegro de esa retribución a la entidad representada la conserva. -/
example : (DatosEntidad.CumpleGratuidadDeLosCargos
    { retribuyeAAdministradoresEnMercantiles := true
      losAdministradoresReintegranLaRetribucion := true }) = true := by decide

/-- [LMec 3.5] Un patrono que participa en los resultados económicos de la entidad, por sí mismo o
por persona o entidad interpuesta, rompe el número 5.º y la entidad no cumple el artículo 3, aunque
los cargos sean gratuitos y las demás condiciones del número se cumplan. -/
example : CumpleLosRequisitos { participaEnLosResultadosEconomicos := true } = false := by decide

/-- [LMec 3.5] La misma entidad sin esa participación cumple el artículo 3. -/
example : CumpleLosRequisitos { participaEnLosResultadosEconomicos := false } = true := by decide

/-- [LMec 3.5] La exención de la letra e) del artículo 2 alcanza a la gratuidad de los cargos, no a la
prohibición de participar en los resultados: la federación que retribuye a sus patronos y en la que
ninguno participa en los resultados cumple el artículo 3. -/
example : CumpleLosRequisitos
    { exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false } = true := by decide

/-- [LMec 3.5] La misma federación no lo cumple si esos patronos participan en los resultados
económicos. -/
example : CumpleLosRequisitos
    { exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false
      participaEnLosResultadosEconomicos := true } = false := by decide

/-- [LMec 3.4] Ser destinatario principal de las actividades impide cumplir el número 4.º. -/
example : (DatosEntidad.CumpleRequisitoDeDestinatarios { noEsDestinatarioPrincipal := false }) =
    false := by decide

/-- [LMec 3.4] Una fundación de conservación del patrimonio histórico queda exenta del número 4.º. -/
example : (DatosEntidad.CumpleRequisitoDeDestinatarios
    { noEsDestinatarioPrincipal := false
      exenciones := { fundacionDePatrimonioHistorico := true } }) = true := by decide

/-- [LMec DA12.1] Los ingresos de espectáculos deportivos no entran en el cómputo del 40 % de una
entidad deportiva: 450 € de cifra de negocios no exenta con 100 € de espectáculos deportivos sobre
1.000 € de ingresos totales computan el 35 % y cumplen. -/
example : (DatosEntidad.CumpleLimiteDeExplotaciones
    { cifraDeNegociosNoExentas := euros 450
      ingresosTotales := euros 1000
      ingresosDeEspectaculosDeportivos := euros 100
      esEntidadDeportiva := true }) = true := by decide

/-- [LMec 3.3] La misma entidad sin ser deportiva no puede excluir esos ingresos y supera el 40 %. -/
example : (DatosEntidad.CumpleLimiteDeExplotaciones
    { cifraDeNegociosNoExentas := euros 450
      ingresosTotales := euros 1000
      ingresosDeEspectaculosDeportivos := euros 100 }) = false := by decide

/-! ## Entidad sin fines lucrativos y aplicación del régimen (arts. 2, 3 y 14) -/

/-- [LMec 2] [LMec 3] Entidad sin fines lucrativos a efectos de la ley: pertenece a una de las clases
del artículo 2, no está excluida por la jurisdicción y cumple los requisitos del artículo 3. -/
def EsEntidadSinFinesLucrativos (e : Entidad) (d : DatosEntidad) (c : Criterios := {}) : Bool :=
  !e.ExcluidaPorJurisdiccionNoCooperativa && CumpleLosRequisitos d c

example : EsEntidadSinFinesLucrativos {} {} = true := by decide

/-- [LMec 2] Una entidad residente en una jurisdicción no cooperativa no es entidad sin fines
lucrativos aunque cumpla los requisitos. -/
example : EsEntidadSinFinesLucrativos
    { clase := .residenteEnLaUnionEuropeaSinEstablecimientoPermanente
      residenteEnJurisdiccionNoCooperativa := true } {} = false := by decide

/-- [LMec 3] Una entidad sin fines lucrativos es, por definición del modelo, la que cumple los
requisitos del artículo 3. -/
theorem entidad_sin_fines_lucrativos_cumple_los_requisitos (e : Entidad) (d : DatosEntidad)
    (c : Criterios) (h : EsEntidadSinFinesLucrativos e d c = true) :
    CumpleLosRequisitos d c = true := by
  unfold EsEntidadSinFinesLucrativos at h
  exact (Bool.and_eq_true ..).mp h |>.2

/-! ## Domicilio fiscal (art. 4) -/

/-- [LMec 4] Criterios del domicilio fiscal, en el orden del artículo. -/
inductive CriterioDeDomicilio where
  /-- Domicilio estatutario, si allí está centralizada la gestión y la dirección. -/
  | estatutario
  /-- Lugar donde se realiza la gestión y la dirección, si no es el estatutario. -/
  | dondeSeGestionaYDirige
  /-- Lugar donde radica el mayor valor del inmovilizado, si no se puede aplicar ninguno de los
  anteriores. -/
  | mayorValorDelInmovilizado
  deriving Repr, DecidableEq

/-- [LMec 4] El domicilio fiscal es el estatutario si allí está centralizada la gestión y dirección;
en otro caso, el lugar donde se realiza esa gestión, y si no puede establecerse, el del mayor valor
del inmovilizado. -/
def DomicilioFiscal (gestionEnElEstatutario : Bool) (gestionIdentificable : Bool) :
    CriterioDeDomicilio :=
  if gestionEnElEstatutario then .estatutario
  else if gestionIdentificable then .dondeSeGestionaYDirige
  else .mayorValorDelInmovilizado

example : DomicilioFiscal true true = .estatutario := by decide
example : DomicilioFiscal false true = .dondeSeGestionaYDirige := by decide
example : DomicilioFiscal false false = .mayorValorDelInmovilizado := by decide

/-- [LMec 4] Con la gestión centralizada en el domicilio estatutario, el domicilio fiscal es ese y no
el del mayor valor del inmovilizado. -/
theorem el_domicilio_estatutario_prefiere_la_gestion (gestionIdentificable : Bool) :
    DomicilioFiscal true gestionIdentificable = .estatutario := by
  unfold DomicilioFiscal
  exact ite_eq_left rfl

/-! ## Normativa aplicable (art. 5) -/

/-- [LMec 5] Impuesto por el que tributan las entidades sin fines lucrativos. -/
inductive Impuesto where
  /-- Impuesto sobre Sociedades. -/
  | sociedades
  /-- Impuesto sobre la Renta de no Residentes. -/
  | noResidentes
  deriving Repr, DecidableEq

/-- [LMec 5] Las entidades de las letras f) y g) del artículo 2 tributan por el Impuesto sobre la
Renta de no Residentes, y las demás por el Impuesto sobre Sociedades. -/
def ImpuestoAplicable (clase : ClaseDeEntidad) : Impuesto :=
  if clase.EsNoResidente then .noResidentes else .sociedades

example : ImpuestoAplicable .fundacion = .sociedades := by decide
example : ImpuestoAplicable .noResidenteConEstablecimientoPermanente = .noResidentes := by decide
example : ImpuestoAplicable .residenteEnLaUnionEuropeaSinEstablecimientoPermanente = .noResidentes :=
  by decide

/-- [LMec 5] Las entidades no residentes del artículo 2 no tributan por el Impuesto sobre
Sociedades. -/
theorem las_no_residentes_no_tributan_por_sociedades (clase : ClaseDeEntidad)
    (h : clase.EsNoResidente = true) : ImpuestoAplicable clase = .noResidentes := by
  unfold ImpuestoAplicable
  rw [h]
  rfl


/-! ## Rentas exentas (art. 6) -/

/-- [LMec 6] Conceptos de renta exenta del artículo. Las tres letras del número 1.º se separan porque
cada una tiene su propia condición; los demás números van como conceptos propios. -/
inductive ConceptoDeRenta where
  /-- [LMec 6.1.º.a)] Donativos y donaciones recibidos para colaborar en los fines, incluidas las
  aportaciones en concepto de dotación patrimonial y las ayudas de los convenios de colaboración
  empresarial del artículo 25 y del patrocinio publicitario de la Ley 34/1988. -/
  | donativosYAyudas
  /-- [LMec 6.1.º.b)] Cuotas satisfechas por asociados, colaboradores o benefactores. -/
  | cuotasDeAsociados
  /-- [LMec 6.1.º.c)] Subvenciones. -/
  | subvenciones
  /-- [LMec 6.2.º] Rentas procedentes del patrimonio mobiliario e inmobiliario: dividendos,
  participaciones en beneficios, intereses, cánones y alquileres. -/
  | rentasDelPatrimonio
  /-- [LMec 6.3.º] Rentas derivadas de adquisiciones o transmisiones, por cualquier título, de bienes
  o derechos, incluidas las de la disolución y liquidación. -/
  | adquisicionesYTransmisiones
  /-- [LMec 6.4.º] Rentas obtenidas en el ejercicio de las explotaciones económicas exentas del
  artículo 7. -/
  | explotacionesExentas
  /-- [LMec 6.5.º] Rentas que deban ser atribuidas o imputadas a la entidad y procedan de rentas
  exentas de los números anteriores. -/
  | rentasAtribuidasOImputadas
  deriving Repr, DecidableEq

/-- [LMec 6] Los siete conceptos del artículo, en el orden de sus números y letras. -/
def conceptosDeRenta : List ConceptoDeRenta :=
  [.donativosYAyudas, .cuotasDeAsociados, .subvenciones, .rentasDelPatrimonio,
   .adquisicionesYTransmisiones, .explotacionesExentas, .rentasAtribuidasOImputadas]

theorem los_conceptos_de_renta_son_siete : conceptosDeRenta.length = 7 := by decide

/-- [LMec 6] Una renta, con los datos que excluyen la exención: la subvención que financia una
explotación económica no exenta, la cuota que da derecho a una prestación de una explotación no
exenta y la renta imputada que no procede de renta exenta. -/
structure Renta where
  /-- Concepto del artículo en el que encaja. -/
  concepto : ConceptoDeRenta := .donativosYAyudas
  /-- [LMec 6.1.º.c)] La subvención está destinada a financiar la realización de una explotación
  económica no exenta. -/
  destinadaAExplotacionNoExenta : Bool := false
  /-- [LMec 6.1.º.b)] La cuota se corresponde con el derecho a percibir una prestación derivada de
  una explotación económica no exenta. -/
  daDerechoAPrestacionNoExenta : Bool := false
  /-- [LMec 6.4.º] La explotación de la que procede la renta está exenta por el artículo 7. -/
  laExplotacionEstaExenta : Bool := true
  /-- [LMec 6.5.º] La renta atribuida o imputada procede de rentas exentas de los números
  anteriores. -/
  procedeDeRentaExenta : Bool := true
  deriving Repr, DecidableEq

/-- [LMec 6] La renta está exenta del Impuesto sobre Sociedades según su concepto, con las
condiciones de las letras b) y c) del número 1.º, la exención de la explotación para el número 4.º y
el origen exento para el número 5.º. -/
def Renta.EsExenta (r : Renta) : Bool :=
  match r.concepto with
  | .donativosYAyudas => true
  | .cuotasDeAsociados => !r.daDerechoAPrestacionNoExenta
  | .subvenciones => !r.destinadaAExplotacionNoExenta
  | .rentasDelPatrimonio => true
  | .adquisicionesYTransmisiones => true
  | .explotacionesExentas => r.laExplotacionEstaExenta
  | .rentasAtribuidasOImputadas => r.procedeDeRentaExenta

/-- [LMec 6.1.º.c)] Una subvención destinada a financiar una explotación económica no exenta no está
exenta. -/
theorem la_subvencion_para_explotacion_no_exenta_no_esta_exenta (r : Renta)
    (h : r.concepto = .subvenciones) (hd : r.destinadaAExplotacionNoExenta = true) :
    r.EsExenta = false := by
  obtain ⟨concepto, destinada, cuota, explotacion, procede⟩ := r
  cases concepto <;> simp_all [Renta.EsExenta]

example : Renta.EsExenta { concepto := .subvenciones } = true := by decide
example : Renta.EsExenta { concepto := .subvenciones, destinadaAExplotacionNoExenta := true } =
    false := by decide
example : Renta.EsExenta { concepto := .cuotasDeAsociados } = true := by decide
example : Renta.EsExenta { concepto := .cuotasDeAsociados, daDerechoAPrestacionNoExenta := true } =
    false := by decide
example : Renta.EsExenta { concepto := .explotacionesExentas, laExplotacionEstaExenta := false } =
    false := by decide
example : Renta.EsExenta { concepto := .rentasAtribuidasOImputadas, procedeDeRentaExenta := false } =
    false := by decide

/-- [LMec 6.1.º.a)] Los donativos están exentos aunque financien una explotación no exenta: la
condición de destino solo se impone a las subvenciones. -/
theorem los_donativos_no_dependen_de_su_destino (r : Renta) (h : r.concepto = .donativosYAyudas)
    (hd : r.destinadaAExplotacionNoExenta = true) : r.EsExenta = true := by
  obtain ⟨concepto, destinada, cuota, explotacion, procede⟩ := r
  cases concepto <;> simp_all [Renta.EsExenta]

/-! ## Explotaciones económicas exentas (art. 7) -/

/-- [LMec 7.1.º] Los servicios de promoción y gestión de la acción social y de asistencia social e
inclusión social de las letras a) a ñ) del número 1.º. -/
inductive ServicioSocial where
  /-- [LMec 7.1.º.a)] Protección de la infancia y de la juventud. -/
  | proteccionDeLaInfanciaYLaJuventud
  /-- [LMec 7.1.º.b)] Asistencia a la tercera edad. -/
  | asistenciaATerceraEdad
  /-- [LMec 7.1.º.c)] Asistencia a personas en riesgo de exclusión o dificultad social o víctimas de
  malos tratos. -/
  | personasEnRiesgoDeExclusion
  /-- [LMec 7.1.º.d)] Asistencia a personas con discapacidad, con la formación ocupacional, la
  inserción laboral y la explotación de granjas, talleres y centros especiales. -/
  | personasConDiscapacidad
  /-- [LMec 7.1.º.e)] Asistencia a minorías étnicas. -/
  | minoriasEtnicas
  /-- [LMec 7.1.º.f)] Asistencia a refugiados y asilados. -/
  | refugiadosYAsilados
  /-- [LMec 7.1.º.g)] Asistencia a emigrantes, inmigrantes y transeúntes. -/
  | emigrantesEInmigrantes
  /-- [LMec 7.1.º.h)] Asistencia a personas con cargas familiares no compartidas. -/
  | cargasFamiliaresNoCompartidas
  /-- [LMec 7.1.º.i)] Acción social comunitaria y familiar. -/
  | accionSocialComunitariaYFamiliar
  /-- [LMec 7.1.º.j)] Asistencia a exreclusos. -/
  | exreclusos
  /-- [LMec 7.1.º.k)] Reinserción social y prevención de la delincuencia. -/
  | reinsercionSocialYPrevencionDeLaDelincuencia
  /-- [LMec 7.1.º.l)] Asistencia a alcohólicos y toxicómanos. -/
  | alcoholicosYToxicomanos
  /-- [LMec 7.1.º.m)] Cooperación para el desarrollo. -/
  | cooperacionParaElDesarrollo
  /-- [LMec 7.1.º.n)] Inclusión social de las personas de las letras anteriores. -/
  | inclusionSocial
  /-- [LMec 7.1.º.ñ)] Acciones de inserción sociolaboral de personas en riesgo de exclusión
  social. -/
  | insercionSociolaboral
  deriving Repr, DecidableEq

/-- [LMec 7.1.º] Los quince servicios de acción social del número 1.º. -/
def serviciosSociales : List ServicioSocial :=
  [.proteccionDeLaInfanciaYLaJuventud, .asistenciaATerceraEdad, .personasEnRiesgoDeExclusion,
   .personasConDiscapacidad, .minoriasEtnicas, .refugiadosYAsilados, .emigrantesEInmigrantes,
   .cargasFamiliaresNoCompartidas, .accionSocialComunitariaYFamiliar, .exreclusos,
   .reinsercionSocialYPrevencionDeLaDelincuencia, .alcoholicosYToxicomanos,
   .cooperacionParaElDesarrollo, .inclusionSocial, .insercionSociolaboral]

theorem los_servicios_sociales_son_quince : serviciosSociales.length = 15 := by decide

/-- [LMec 7] Las doce explotaciones económicas exentas del artículo, en el orden de sus números. -/
inductive Explotacion where
  /-- [LMec 7.1.º] Servicios de promoción y gestión de la acción social y de asistencia social e
  inclusión social, con sus actividades auxiliares o complementarias. -/
  | accionSocial (servicio : ServicioSocial)
  /-- [LMec 7.2.º] Servicios de hospitalización o asistencia sanitaria. -/
  | hospitalizacionOAsistenciaSanitaria
  /-- [LMec 7.3.º] Investigación, desarrollo e innovación en los términos del artículo 35 de la Ley
  27/2014. -/
  | investigacionDesarrolloEInnovacion
  /-- [LMec 7.4.º] Bienes de interés cultural, museos, bibliotecas, archivos y centros de
  documentación. -/
  | bienesDeInteresCulturalYMuseos
  /-- [LMec 7.5.º] Organización de representaciones musicales, coreográficas, teatrales,
  cinematográficas o circenses. -/
  | representacionesArtisticas
  /-- [LMec 7.6.º] Parques y otros espacios naturales protegidos de características similares. -/
  | parquesYEspaciosNaturales
  /-- [LMec 7.7.º] Enseñanza y formación profesional en todos los niveles y grados, con las
  enseñanzas especiales que enumera. -/
  | ensenanzaYFormacionProfesional
  /-- [LMec 7.8.º] Organización de exposiciones, conferencias, coloquios, cursos o seminarios. -/
  | exposicionesYConferencias
  /-- [LMec 7.9.º] Elaboración, edición, publicación y venta de libros, revistas, folletos, material
  audiovisual y material multimedia. -/
  | edicionYVentaDeLibros
  /-- [LMec 7.10.º] Servicios deportivos a personas físicas que practiquen deporte o educación
  física. -/
  | serviciosDeportivos
  /-- [LMec 7.11.º] Explotaciones de carácter meramente auxiliar o complementario. -/
  | auxiliaresOComplementarias
  /-- [LMec 7.12.º] Explotaciones económicas de escasa relevancia. -/
  | escasaRelevancia
  deriving Repr, DecidableEq

/-- [LMec 7] Las doce explotaciones del artículo. -/
def explotacionesDelArticulo7 : List Explotacion :=
  [.accionSocial .proteccionDeLaInfanciaYLaJuventud, .hospitalizacionOAsistenciaSanitaria,
   .investigacionDesarrolloEInnovacion, .bienesDeInteresCulturalYMuseos, .representacionesArtisticas,
   .parquesYEspaciosNaturales, .ensenanzaYFormacionProfesional, .exposicionesYConferencias,
   .edicionYVentaDeLibros, .serviciosDeportivos, .auxiliaresOComplementarias, .escasaRelevancia]

theorem las_explotaciones_exentas_son_doce : explotacionesDelArticulo7.length = 12 := by decide

/-- [LMec 7.12.º] Una explotación es de escasa relevancia si su importe neto de la cifra de negocios
del ejercicio no supera en conjunto 20.000 euros. -/
def esDeEscasaRelevancia (cifraDeNegocios : Centimos) : Bool :=
  decide (cifraDeNegocios ≤ euros 20000)

example : esDeEscasaRelevancia (euros 20000) = true := by decide
example : esDeEscasaRelevancia (euros 20000 + 1) = false := by decide
example : esDeEscasaRelevancia (euros 20001) = false := by decide

/-- [LMec 7.11.º] El límite del 20 % de las explotaciones auxiliares sobre los ingresos totales: por
encima, dejan de ser meramente auxiliares y no están exentas. -/
def CumpleElLimiteDeLasAuxiliares (cifraDeNegociosAuxiliares ingresosTotales : Centimos) : Bool :=
  NoExcedeElPorcentaje cifraDeNegociosAuxiliares ingresosTotales 2000

example : CumpleElLimiteDeLasAuxiliares (euros 200) (euros 1000) = true := by decide
example : CumpleElLimiteDeLasAuxiliares (euros 201) (euros 1000) = false := by decide

/-- [LMec 7] Hechos de la explotación que el artículo exige para la exención: que se desarrolle en
cumplimiento del objeto o finalidad específica, la exención en el IVA de la enseñanza, la condición
de actividad del artículo 35 de la Ley 27/2014, los deberes de visita y exposición pública, la
exclusión del deporte de espectáculo y los dos umbrales de los números 11.º y 12.º. -/
structure HechosDeLaExplotacion where
  /-- [LMec 7] Se desarrolla en cumplimiento del objeto o finalidad específica de la entidad. -/
  enCumplimientoDeSuObjeto : Bool := true
  /-- [LMec 7.3.º] Es actividad de investigación, desarrollo e innovación del artículo 35 de la Ley
  27/2014. -/
  esActividadDelArticulo35DeLaLey27_2014 : Bool := true
  /-- [LMec 7.4.º] Cumple las exigencias de la normativa del patrimonio histórico, en particular los
  deberes de visita y exposición pública. -/
  cumpleLosDeberesDeVisitaYExposicionPublica : Bool := true
  /-- [LMec 7.7.º] La enseñanza está exenta del Impuesto sobre el Valor Añadido. -/
  exentaDelIVA : Bool := true
  /-- [LMec 7.10.º] El servicio es un espectáculo deportivo. -/
  esEspectaculoDeportivo : Bool := false
  /-- [LMec 7.10.º] El servicio se presta a deportistas profesionales. -/
  sePrestaADeportistasProfesionales : Bool := false
  /-- [LMec 7.11.º] Cifra de negocios del conjunto de las explotaciones auxiliares o
  complementarias. -/
  cifraDeNegociosAuxiliares : Centimos := 0
  /-- [LMec 7.11.º] Ingresos totales de la entidad. -/
  ingresosTotales : Centimos := 0
  /-- [LMec 7.12.º] Cifra de negocios de la explotación de escasa relevancia. -/
  cifraDeNegociosDeLaExplotacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LMec 7] La explotación está exenta si se desarrolla en cumplimiento del objeto y cumple la
condición propia de su número: la actividad del artículo 35 de la Ley 27/2014 para la investigación,
los deberes de visita para los bienes de interés cultural, la exención en el IVA para la enseñanza, la
exclusión del espectáculo y del deportista profesional para los servicios deportivos, el 20 % para las
auxiliares y los 20.000 € para las de escasa relevancia. -/
def Explotacion.EsExenta (e : Explotacion) (h : HechosDeLaExplotacion) : Bool :=
  h.enCumplimientoDeSuObjeto &&
    (match e with
      | .accionSocial _ => true
      | .hospitalizacionOAsistenciaSanitaria => true
      | .investigacionDesarrolloEInnovacion => h.esActividadDelArticulo35DeLaLey27_2014
      | .bienesDeInteresCulturalYMuseos => h.cumpleLosDeberesDeVisitaYExposicionPublica
      | .representacionesArtisticas => true
      | .parquesYEspaciosNaturales => true
      | .ensenanzaYFormacionProfesional => h.exentaDelIVA
      | .exposicionesYConferencias => true
      | .edicionYVentaDeLibros => true
      | .serviciosDeportivos => !h.esEspectaculoDeportivo && !h.sePrestaADeportistasProfesionales
      | .auxiliaresOComplementarias =>
          CumpleElLimiteDeLasAuxiliares h.cifraDeNegociosAuxiliares h.ingresosTotales
      | .escasaRelevancia => esDeEscasaRelevancia h.cifraDeNegociosDeLaExplotacion)

/-- [LMec 7] La acción social está exenta para cualquiera de los quince servicios, siempre que se
desarrolle en cumplimiento del objeto. -/
theorem la_accion_social_esta_exenta (s : ServicioSocial) (h : HechosDeLaExplotacion)
    (ho : h.enCumplimientoDeSuObjeto = true) : (Explotacion.accionSocial s).EsExenta h = true := by
  simp [Explotacion.EsExenta, ho]

/-- [LMec 7] Fuera del objeto o finalidad específica ninguna de las doce explotaciones está exenta. -/
theorem fuera_del_objeto_no_hay_exencion (e : Explotacion) (h : HechosDeLaExplotacion)
    (ho : h.enCumplimientoDeSuObjeto = false) : e.EsExenta h = false := by
  simp [Explotacion.EsExenta, ho]

/-- [LMec 7.7.º] La enseñanza sin exención en el IVA no está exenta del Impuesto sobre Sociedades. -/
theorem la_ensenanza_exige_la_exencion_del_iva (h : HechosDeLaExplotacion)
    (hi : h.exentaDelIVA = false) : Explotacion.ensenanzaYFormacionProfesional.EsExenta h = false := by
  simp [Explotacion.EsExenta, hi]

/-- [LMec 7.10.º] El deporte de espectáculo no está exento, aunque sea un servicio deportivo. -/
example : Explotacion.serviciosDeportivos.EsExenta { esEspectaculoDeportivo := true } = false := by
  decide

/-- [LMec 7.10.º] El servicio deportivo a deportistas profesionales tampoco. -/
example : Explotacion.serviciosDeportivos.EsExenta { sePrestaADeportistasProfesionales := true } =
    false := by decide

/-- [LMec 7.10.º] El servicio deportivo a personas que practican deporte sí está exento. -/
example : Explotacion.serviciosDeportivos.EsExenta {} = true := by decide

/-- [LMec 7.11.º] Una explotación auxiliar de 200 € sobre 1.000 € de ingresos (20 %) está exenta. -/
example : Explotacion.auxiliaresOComplementarias.EsExenta
    { cifraDeNegociosAuxiliares := euros 200, ingresosTotales := euros 1000 } = true := by decide

/-- [LMec 7.11.º] Con 201 € supera el 20 % y deja de estar exenta. -/
example : Explotacion.auxiliaresOComplementarias.EsExenta
    { cifraDeNegociosAuxiliares := euros 201, ingresosTotales := euros 1000 } = false := by decide

/-- [LMec 7.12.º] La explotación de escasa relevancia de 20.000 € está exenta. -/
example : Explotacion.escasaRelevancia.EsExenta
    { cifraDeNegociosDeLaExplotacion := euros 20000 } = true := by decide

/-- [LMec 7.12.º] Un céntimo más la deja fuera del umbral. -/
example : Explotacion.escasaRelevancia.EsExenta
    { cifraDeNegociosDeLaExplotacion := euros 20000 + 1 } = false := by decide

/-- [LMec 7.12.º] Las explotaciones de escasa relevancia no tienen límite porcentual: solo el importe
de 20.000 €. -/
theorem la_escasa_relevancia_tiene_un_solo_limite (h : HechosDeLaExplotacion)
    (ho : h.enCumplimientoDeSuObjeto = true)
    (hh : esDeEscasaRelevancia h.cifraDeNegociosDeLaExplotacion = true) :
    Explotacion.escasaRelevancia.EsExenta h = true := by
  simp [Explotacion.EsExenta, ho, hh]

/-! ## Base imponible, gastos y tipo de gravamen (arts. 8, 9 y 10) -/

/-- [LMec 8.1] En la base imponible solo se incluyen las rentas derivadas de las explotaciones
económicas no exentas: la lista de rentas llega con la marca de exención. -/
def BaseImponible (rentas : List (Centimos × Bool)) : Centimos :=
  ((rentas.filter (fun r => !r.2)).map (·.1)).sum

example : BaseImponible [] = 0 := by decide
example : BaseImponible [(euros 100, true), (euros 200, false)] = euros 200 := by decide
example : BaseImponible [(euros 100, true), (euros 200, true)] = 0 := by decide

/-- [LMec 8.1] Una renta exenta no entra en la base imponible: añadirla a la lista no cambia la
base. -/
theorem la_renta_exenta_no_entra_en_la_base (importe : Centimos) (rentas : List (Centimos × Bool)) :
    BaseImponible ((importe, true) :: rentas) = BaseImponible rentas := by
  simp [BaseImponible]

/-- [LMec 8.1] Una renta no exenta sí entra en la base: la aumenta en su importe. -/
theorem la_renta_no_exenta_entra_en_la_base (importe : Centimos)
    (rentas : List (Centimos × Bool)) :
    BaseImponible ((importe, false) :: rentas) = importe + BaseImponible rentas := by
  simp [BaseImponible, List.sum_cons]

/-- [LMec 8.2] Gastos que la ley excluye de la deducción además de los de la normativa general. -/
inductive Gasto where
  /-- [LMec 8.2.a)] Gasto imputable exclusivamente a rentas exentas. -/
  | exclusivoDeRentasExentas
  /-- [LMec 8.2.b)] Amortización de elementos patrimoniales no afectos a explotaciones gravadas. -/
  | amortizacionDeElementosNoAfectos
  /-- [LMec 8.2.c)] Cantidades que constituyan aplicación de resultados. -/
  | aplicacionDeResultados
  /-- Gasto general, que se rige por la normativa del Impuesto sobre Sociedades. -/
  | general
  deriving Repr, DecidableEq

/-- [LMec 8.2] Solo es deducible el gasto general: los tres supuestos del artículo no lo son. -/
def Gasto.EsDeducible : Gasto → Bool
  | .general => true
  | _ => false

example : Gasto.EsDeducible .general = true := by decide
example : Gasto.EsDeducible .aplicacionDeResultados = false := by decide
example : Gasto.EsDeducible .exclusivoDeRentasExentas = false := by decide

/-- [LMec 8.2.a)] El gasto parcialmente imputable a rentas no exentas se deduce en el porcentaje que
representen los ingresos de las explotaciones no exentas sobre los ingresos totales. -/
def GastoParcialmenteImputableDeducible (gasto ingresosNoExentos ingresosTotales : Centimos) :
    Centimos :=
  gasto * ingresosNoExentos / ingresosTotales

example : GastoParcialmenteImputableDeducible (euros 100) (euros 500) (euros 1000) = euros 50 := by
  decide
example : GastoParcialmenteImputableDeducible (euros 100) (euros 1000) (euros 1000) = euros 100 := by
  decide
example : GastoParcialmenteImputableDeducible (euros 100) 0 (euros 1000) = 0 := by decide

/-- [LMec 8.2.b)] La amortización de un elemento afecto parcialmente a actividades exentas no es
deducible en el porcentaje en que lo está. -/
def AmortizacionDeducible (amortizacion : Centimos) (porcentajeAfectoAExenta : PuntosBasicos) :
    Centimos :=
  amortizacion - aplicarPuntosBasicos amortizacion porcentajeAfectoAExenta

example : AmortizacionDeducible (euros 1000) 4000 = euros 600 := by decide
example : AmortizacionDeducible (euros 1000) 0 = euros 1000 := by decide

/-- [LMec 8.2.b)] La amortización deducible nunca supera la amortización del ejercicio. -/
theorem la_amortizacion_deducible_no_supera_la_del_ejercicio (amortizacion : Centimos)
    (porcentaje : PuntosBasicos) : AmortizacionDeducible amortizacion porcentaje ≤ amortizacion :=
  Nat.sub_le _ _

/-- [LMec 9] Bienes y derechos del patrimonio resultante de la disolución que se transmiten a otra
entidad sin fines lucrativos. -/
structure BienTransmitido where
  /-- Valor que tenía en la entidad disuelta antes de la transmisión. -/
  valorEnLaDisuelta : Centimos := 0
  /-- Año de adquisición por la entidad disuelta. -/
  anioDeAdquisicion : Nat := 0
  deriving Repr, DecidableEq

/-- [LMec 9] En la adquirente se mantienen los mismos valores que tenía la entidad disuelta. -/
def ValorEnLaAdquirente (b : BienTransmitido) : Centimos := b.valorEnLaDisuelta

/-- [LMec 9] Se mantiene igualmente la fecha de adquisición por parte de la entidad disuelta. -/
def AnioDeAdquisicionEnLaAdquirente (b : BienTransmitido) : Nat := b.anioDeAdquisicion

/-- [LMec 9] La entidad adquirente conserva valor y antigüedad, de modo que la transmisión no
actualiza los valores fiscales. -/
theorem la_adquirente_conserva_valores_y_antiguedad (b : BienTransmitido) :
    ValorEnLaAdquirente b = b.valorEnLaDisuelta ∧
      AnioDeAdquisicionEnLaAdquirente b = b.anioDeAdquisicion := ⟨rfl, rfl⟩

example : ValorEnLaAdquirente { valorEnLaDisuelta := euros 5000, anioDeAdquisicion := 1998 } =
    euros 5000 := by decide

/-- [LMec 10] La base imponible positiva de las rentas de explotaciones no exentas se grava al tipo
del 10 por 100. -/
def tipoImpositivo : PuntosBasicos := 1000

/-- [LMec 10] La cuota íntegra es la base imponible positiva gravada al tipo del artículo. -/
def cuotaIntegra (baseImponible : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponible tipoImpositivo

theorem el_tipo_es_el_diez_por_ciento : tipoImpositivo = 1000 := rfl

theorem la_cuota_de_base_cero : cuotaIntegra 0 = 0 := aplicarPuntosBasicos_cero 1000

/-- [LMec 10] La cuota íntegra crece con la base imponible. -/
theorem la_cuota_integra_es_monotona {a b : Centimos} (h : a ≤ b) : cuotaIntegra a ≤ cuotaIntegra b :=
  aplicarPuntosBasicos_mono tipoImpositivo h

example : cuotaIntegra (euros 100000) = euros 10000 := by decide
example : cuotaIntegra (euros 1000000) = euros 100000 := by decide
example : cuotaIntegra (euros 15) = 150 := by decide

/-! ## Obligaciones contables, retenciones y declaración (arts. 11, 12 y 13) -/

/-- [LMec 11] Las entidades con rentas de explotaciones no exentas tienen las obligaciones contables
del Impuesto sobre Sociedades. -/
def SujetaALasObligacionesContables (obtieneRentasNoExentas : Bool) : Bool :=
  obtieneRentasNoExentas

example : SujetaALasObligacionesContables true = true := by decide
example : SujetaALasObligacionesContables false = false := by decide

/-- [LMec 11] La contabilidad debe llevarse de forma que permita identificar los ingresos y gastos de
las explotaciones económicas no exentas. -/
def ContabilidadPermiteIdentificarLoNoExento (identifica : Bool) : Bool := identifica

/-- [LMec 11] Una contabilidad que no permite identificar los ingresos y gastos de las
explotaciones no exentas incumple la obligación de llevarla de esa forma. -/
theorem la_contabilidad_debe_separar_lo_no_exento (identifica : Bool) (h : identifica = false) :
    ContabilidadPermiteIdentificarLoNoExento identifica = false := by
  simp [ContabilidadPermiteIdentificarLoNoExento, h]

/-- [LMec 12] Las rentas exentas en virtud de esta ley no están sometidas a retención ni ingreso a
cuenta. -/
def SujetaARetencion (exenta : Bool) : Bool :=
  !exenta

theorem las_rentas_exentas_no_sufren_retencion : SujetaARetencion true = false := rfl

example : SujetaARetencion true = false := by decide
example : SujetaARetencion false = true := by decide

/-- [LMec 13] La obligación de declarar alcanza a la totalidad de las rentas, exentas y no exentas:
se cumple si cada renta del ejercicio figura entre las declaradas. -/
def CumpleLaObligacionDeDeclarar (rentas declaradas : List (Centimos × Bool)) : Bool :=
  rentas.all (fun r => declaradas.any (fun d => decide (d = r)))

example : CumpleLaObligacionDeDeclarar [(euros 100, true), (euros 200, false)]
    [(euros 100, true), (euros 200, false)] = true := by decide

/-- [LMec 13] Declarar solo las rentas no exentas incumple la obligación. -/
example : CumpleLaObligacionDeDeclarar [(euros 100, true), (euros 200, false)]
    [(euros 200, false)] = false := by decide

/-- [LMec 13] Sin rentas en el ejercicio la obligación no tiene nada que declarar. -/
theorem sin_rentas_nada_que_declarar : CumpleLaObligacionDeDeclarar [] [] = true := rfl

/-- [LMec 13] Dejar fuera una renta exenta basta para incumplir la obligación de declarar la
totalidad. -/
theorem omitir_una_renta_exenta_incumple (importe : Centimos) :
    CumpleLaObligacionDeDeclarar [(importe, true), (importe, false)] [(importe, false)] = false := by
  simp [CumpleLaObligacionDeDeclarar]

/-! ## Opción por el régimen y regularización (art. 14) -/

/-- [LMec 14.1] La entidad que opta queda vinculada al régimen de forma indefinida mientras cumpla
los requisitos del artículo 3 y no renuncie a él. -/
def VinculacionIndefinida (opta cumpleLosRequisitos renuncia : Bool) : Bool :=
  opta && cumpleLosRequisitos && !renuncia

example : VinculacionIndefinida true true false = true := by decide
example : VinculacionIndefinida true true true = false := by decide
example : VinculacionIndefinida true false false = false := by decide

/-- [LMec 14.1] La renuncia, en la forma reglamentaria, pone fin a la vinculación indefinida. -/
theorem la_renuncia_desvincula (opta cumple : Bool) :
    VinculacionIndefinida opta cumple true = false := by
  simp [VinculacionIndefinida]

/-- [LMec 14.2] La aplicación del régimen está condicionada al cumplimiento de los requisitos, que
deben ser probados por la entidad: la carga de la prueba no es de la Administración. -/
def IncumbeLaPruebaALaEntidad : Bool := true

/-- [LMec 14.3] Requisitos del artículo 3, para identificar el período que se regulariza cuando se
incumple uno de ellos. -/
inductive Requisito where
  /-- [LMec 3.1.º] Fines de interés general. -/
  | fines
  /-- [LMec 3.2] Destino de las rentas e ingresos. -/
  | destinoDeLasRentas
  /-- [LMec 3.3] Límite de las explotaciones económicas ajenas. -/
  | explotacionesAjenas
  /-- [LMec 3.4] Destinatarios principales. -/
  | destinatarios
  /-- [LMec 3.5] Gratuidad de los cargos. -/
  | cargosGratuitos
  /-- [LMec 3.6] Destino del patrimonio en la disolución. -/
  | destinoEnDisolucion
  /-- [LMec 3.7] Inscripción en el registro. -/
  | registro
  /-- [LMec 3.8] Obligaciones contables. -/
  | contables
  /-- [LMec 3.9] Rendición de cuentas. -/
  | rendicionDeCuentas
  /-- [LMec 3.10] Memoria económica. -/
  | memoriaEconomica
  deriving Repr, DecidableEq

/-- [LMec 14.3] Los diez requisitos del artículo 3. -/
def requisitosDelArticulo3 : List Requisito :=
  [.fines, .destinoDeLasRentas, .explotacionesAjenas, .destinatarios, .cargosGratuitos,
   .destinoEnDisolucion, .registro, .contables, .rendicionDeCuentas, .memoriaEconomica]

theorem los_requisitos_del_articulo_3_son_diez : requisitosDelArticulo3.length = 10 := by decide

/-- [LMec 14.3] Ejercicios cuyas cuotas se ingresan al incumplirse un requisito, contados desde el
ejercicio del incumplimiento: el del incumplimiento para todos salvo el destino de las rentas, que se
refiere al ejercicio en que se obtuvieron los ingresos no aplicados, y el destino del patrimonio en la
disolución, que alcanza al del incumplimiento y a los cuatro anteriores. -/
def PeriodosARegularizar : Requisito → List Nat
  | .destinoDeLasRentas => [0]
  | .destinoEnDisolucion => [0, 1, 2, 3, 4]
  | _ => [0]

/-- [LMec 14.3] El incumplimiento del número 6.º obliga a regularizar cinco ejercicios: el del
incumplimiento y los cuatro anteriores. -/
theorem el_destino_en_disposicion_alcanza_cinco_ejercicios :
    (PeriodosARegularizar .destinoEnDisolucion).length = 5 := by decide

/-- [LMec 14.3] Los demás requisitos solo obligan a regularizar el ejercicio correspondiente. -/
theorem solo_el_destino_en_disposicion_arrastra_cuatro_ejercicios (r : Requisito)
    (h : r ≠ .destinoEnDisolucion) : (PeriodosARegularizar r).length = 1 := by
  cases r <;> first | rfl | exact absurd rfl h

/-- [LMec 14.3] El incumplimiento obliga a ingresar las cuotas de los tributos devengados en los
ejercicios que correspondan. -/
def DebeIngresarLasCuotas (cumpleLosRequisitos : Bool) : Bool :=
  !cumpleLosRequisitos

/-- [LMec 14.3] A las cuotas se añaden los intereses de demora que procedan, que la ley no cifra y
llegan como parámetro. -/
def CuotasConInteresesDeDemora (cuotas interesesDeDemora : Centimos) : Centimos :=
  cuotas + interesesDeDemora

example : CuotasConInteresesDeDemora (euros 10000) (euros 500) = euros 10500 := by decide

/-- [LMec 14.3] Los intereses de demora se suman a las cuotas y no las minoran. -/
theorem los_intereses_se_suman_a_las_cuotas (cuotas intereses : Centimos) :
    cuotas ≤ CuotasConInteresesDeDemora cuotas intereses :=
  Nat.le_add_right _ _

/-- [LMec 14.3] Si los requisitos no se cumplen, hay que ingresar las cuotas. -/
theorem el_incumplimiento_obliga_a_ingresar (d : DatosEntidad) (c : Criterios)
    (h : CumpleLosRequisitos d c = false) : DebeIngresarLasCuotas (CumpleLosRequisitos d c) = true := by
  simp [DebeIngresarLasCuotas, h]

/-- [LMec 14.3] Cumplidos los requisitos no hay nada que regularizar por esta vía. -/
theorem sin_incumplimiento_no_hay_ingreso (d : DatosEntidad) (c : Criterios)
    (h : CumpleLosRequisitos d c = true) : DebeIngresarLasCuotas (CumpleLosRequisitos d c) = false := by
  simp [DebeIngresarLasCuotas, h]

/-! ## Tributos locales (art. 15) -/

/-- [LMec 15] Los tres tributos locales a los que alcanza la exención. -/
inductive TributoLocal where
  /-- [LMec 15.1] Impuesto sobre Bienes Inmuebles. -/
  | bienesInmuebles
  /-- [LMec 15.2] Impuesto sobre Actividades Económicas. -/
  | actividadesEconomicas
  /-- [LMec 15.3] Impuesto sobre el Incremento de Valor de los Terrenos de Naturaleza Urbana. -/
  | incrementoDeValorDeLosTerrenos
  deriving Repr, DecidableEq

/-- [LMec 15.1] Están exentos del Impuesto sobre Bienes Inmuebles los bienes de los que sean titulares
las entidades sin fines lucrativos, excepto los afectos a explotaciones económicas no exentas del
Impuesto sobre Sociedades. -/
def ExentoEnElIBI (esTitular : Bool) (afectoAExplotacionNoExenta : Bool) : Bool :=
  esTitular && !afectoAExplotacionNoExenta

example : ExentoEnElIBI true false = true := by decide
example : ExentoEnElIBI true true = false := by decide
example : ExentoEnElIBI false false = false := by decide

/-- [LMec 15.1] Un bien afecto a una explotación económica no exenta no está exento en el IBI. -/
theorem el_bien_afecto_a_explotacion_no_exenta_no_esta_exento (esTitular : Bool) :
    ExentoEnElIBI esTitular true = false := by
  simp [ExentoEnElIBI]

/-- [LMec 15.2] Las entidades sin fines lucrativos están exentas del Impuesto sobre Actividades
Económicas por las explotaciones económicas del artículo 7. -/
def ExentoEnElIAE (explotacionDelArticulo7 : Bool) : Bool :=
  explotacionDelArticulo7

example : ExentoEnElIAE true = true := by decide
example : ExentoEnElIAE false = false := by decide

/-- [LMec 15.2] La exención no dispensa de presentar la declaración de alta en la matrícula ni la de
baja en caso de cese. -/
def DebePresentarDeclaracionDeAlta (cesa : Bool) : Bool :=
  !cesa

/-- [LMec 15.2] La declaración de baja se presenta cuando cesa la actividad. -/
def DebePresentarDeclaracionDeBaja (cesa : Bool) : Bool :=
  cesa

/-- [LMec 15.2] Aunque la explotación esté exenta, la entidad presenta alta mientras no cese y baja
cuando cesa. -/
theorem la_exencion_no_dispensa_de_las_declaraciones (cesa : Bool) :
    DebePresentarDeclaracionDeAlta cesa = !DebePresentarDeclaracionDeBaja cesa := by
  cases cesa <;> rfl

/-- [LMec 15.3] Están exentos del Impuesto sobre el Incremento de Valor de los Terrenos de Naturaleza
Urbana los incrementos cuando la obligación legal de satisfacer el impuesto recaiga sobre una entidad
sin fines lucrativos. En las transmisiones onerosas la exención exige además que los terrenos cumplan,
en el momento del devengo, los requisitos del Impuesto sobre Bienes Inmuebles. -/
def ExentoEnElIIVTNU (obligadoEsEntidadSinFinesLucrativos : Bool) (transmisionOnerosa : Bool)
    (cumpleLosRequisitosDelIBI : Bool) : Bool :=
  obligadoEsEntidadSinFinesLucrativos && (!transmisionOnerosa || cumpleLosRequisitosDelIBI)

example : ExentoEnElIIVTNU true false false = true := by decide
example : ExentoEnElIIVTNU true true true = true := by decide
example : ExentoEnElIIVTNU true true false = false := by decide
example : ExentoEnElIIVTNU false false true = false := by decide

/-- [LMec 15.3] En la transmisión onerosa la exención del IIVTNU se condiciona al cumplimiento de los
requisitos del IBI: sin ellos no hay exención. -/
theorem la_transmision_onerosa_exige_los_requisitos_del_ibi (cumple : Bool) :
    ExentoEnElIIVTNU true true cumple = cumple := by
  cases cumple <;> rfl

/-- [LMec 15.4] La aplicación de las exenciones exige comunicar al ayuntamiento el ejercicio de la
opción por el régimen y cumplir los requisitos del régimen fiscal especial. -/
def ExencionLocalAplicable (hayExencion comunicaLaOpcion cumpleLosRequisitos : Bool) : Bool :=
  hayExencion && comunicaLaOpcion && cumpleLosRequisitos

example : ExencionLocalAplicable true true true = true := by decide
example : ExencionLocalAplicable true false true = false := by decide
example : ExencionLocalAplicable true true false = false := by decide

/-- [LMec 15.4] Sin comunicación al ayuntamiento no se aplica la exención local. -/
theorem sin_comunicacion_no_hay_exencion_local (cumple : Bool) :
    ExencionLocalAplicable true false cumple = false := by
  simp [ExencionLocalAplicable]

/-- [LMec 15.5] La ley se entiende sin perjuicio de las exenciones del texto refundido de la Ley
Reguladora de las Haciendas Locales, que se suman a las de este artículo. -/
def SeAnadenALasDeLaLeyReguladoraDeLasHaciendasLocales : Bool := true

/-! ## Entidades beneficiarias del mecenazgo (art. 16) -/

/-- [LMec 16] Clases de entidad beneficiaria del mecenazgo, letras a) a e). -/
inductive Beneficiario where
  /-- [LMec 16.a)] Las entidades sin fines lucrativos a las que sea de aplicación el régimen fiscal
  del Título II. -/
  | entidadSinFinesLucrativos
  /-- [LMec 16.b)] El Estado, las Comunidades Autónomas, las Entidades Locales y sus organismos
  autónomos y entidades autónomas análogas. -/
  | estadoYAdministracionesPublicas
  /-- [LMec 16.c)] Las universidades públicas y los colegios mayores adscritos a ellas. -/
  | universidadesPublicasYColegiosMayores
  /-- [LMec 16.d)] El Instituto Cervantes, el Institut Ramon Llull y las demás instituciones con
  fines análogos de las Comunidades Autónomas con lengua oficial propia. -/
  | institutoCervantesEInstitucionesAnalogas
  /-- [LMec 16.e)] Los Organismos Públicos de Investigación dependientes de la Administración General
  del Estado. -/
  | organismosPublicosDeInvestigacion
  deriving Repr, DecidableEq

/-- [LMec 16] Las cinco clases del artículo. -/
def beneficiariosDelArticulo16 : List Beneficiario :=
  [.entidadSinFinesLucrativos, .estadoYAdministracionesPublicas,
   .universidadesPublicasYColegiosMayores, .institutoCervantesEInstitucionesAnalogas,
   .organismosPublicosDeInvestigacion]

theorem las_clases_de_beneficiario_son_cinco : beneficiariosDelArticulo16.length = 5 := by decide

/-- [LMec 16.a)] Las entidades sin fines lucrativos son beneficiarias solo si les es de aplicación el
régimen fiscal del Título II; las demás clases del artículo lo son por su propia condición. -/
def Beneficiario.EsBeneficiario (b : Beneficiario) (tieneElRegimenDelTituloII : Bool) : Bool :=
  match b with
  | .entidadSinFinesLucrativos => tieneElRegimenDelTituloII
  | _ => true

example : Beneficiario.EsBeneficiario .entidadSinFinesLucrativos false = false := by decide
example : Beneficiario.EsBeneficiario .entidadSinFinesLucrativos true = true := by decide
example : Beneficiario.EsBeneficiario .estadoYAdministracionesPublicas false = true := by decide

/-- [LMec 16.a)] Una entidad sin fines lucrativos a la que no se aplica el régimen del Título II no es
beneficiaria del mecenazgo. -/
theorem sin_regimen_del_titulo_ii_no_hay_beneficio (tieneElRegimen : Bool)
    (h : tieneElRegimen = false) :
    Beneficiario.EsBeneficiario .entidadSinFinesLucrativos tieneElRegimen = false := by
  simp [Beneficiario.EsBeneficiario, h]

/-- [LMec DA5] [LMec DA6] [LMec DA7] [LMec DA8] [LMec DA9] [LMec DA10] [LMec DA13] [LMec DA18]
[LMec DA19] Entidades a las que una disposición adicional de la ley atribuye el régimen del mecenazgo
o el del Título II, o las dos cosas. -/
inductive BeneficiarioPorDisposicion where
  /-- [LMec DA5] La Cruz Roja Española. -/
  | cruzRoja
  /-- [LMec DA5] La Organización Nacional de Ciegos Españoles. -/
  | organizacionNacionalDeCiegos
  /-- [LMec DA6] La Obra Pía de los Santos Lugares. -/
  | obraPiaDeLosSantosLugares
  /-- [LMec DA7] El consorcio Casa de América. -/
  | consorcioCasaDeAmerica
  /-- [LMec DA7] El consorcio Casa de Asia. -/
  | consorcioCasaDeAsia
  /-- [LMec DA7] El «Institut Europeu de la Mediterrània». -/
  | institutEuropeuDeLaMediterrania
  /-- [LMec DA7] El Museo Nacional de Arte de Cataluña. -/
  | museoNacionalDeArteDeCataluna
  /-- [LMec DA18] El Museo Nacional del Prado. -/
  | museoNacionalDelPrado
  /-- [LMec DA19] El Museo Nacional Centro de Arte Reina Sofía. -/
  | museoNacionalCentroDeArteReinaSofia
  /-- [LMec DA9] La Iglesia Católica y las iglesias, confesiones y comunidades religiosas con acuerdos
  de cooperación. -/
  | iglesiaCatolicaYOtrasConfesiones
  /-- [LMec DA10] El Instituto de España y las Reales Academias integradas en él. -/
  | institutoDeEspanaYRealesAcademias
  /-- [LMec DA13] Las entidades benéficas de construcción de la Ley de 15 de julio de 1954. -/
  | entidadBeneficaDeConstruccion
  deriving Repr, DecidableEq

/-- [LMec DA5] [LMec DA6] [LMec DA8] [LMec DA13] Régimen fiscal que cada disposición atribuye: el
del Título II (artículos 5 a 15) y el del mecenazgo (artículos 16 a 25). -/
structure RegimenFiscal where
  /-- Artículos 5 a 15, régimen de las entidades sin fines lucrativos. -/
  tituloII : Bool := false
  /-- Artículos 16 a 25, incentivos fiscales al mecenazgo. -/
  mecenazgo : Bool := false
  deriving Repr, DecidableEq

/-- [LMec DA5] [LMec DA6] [LMec DA7] [LMec DA8] [LMec DA9] [LMec DA10] [LMec DA13] [LMec DA16]
[LMec DA18] [LMec DA19] Régimen que corresponde a cada entidad designada. La Cruz Roja, la
Organización Nacional de Ciegos Españoles, la Obra Pía y la Iglesia Católica reciben los dos; los
consorcios y museos solo el del mecenazgo; las entidades benéficas de construcción solo el del
Título II. -/
def BeneficiarioPorDisposicion.Regimen : BeneficiarioPorDisposicion → RegimenFiscal
  | .cruzRoja => ⟨true, true⟩
  | .organizacionNacionalDeCiegos => ⟨true, true⟩
  | .obraPiaDeLosSantosLugares => ⟨true, true⟩
  | .consorcioCasaDeAmerica => ⟨false, true⟩
  | .consorcioCasaDeAsia => ⟨false, true⟩
  | .institutEuropeuDeLaMediterrania => ⟨false, true⟩
  | .museoNacionalDeArteDeCataluna => ⟨false, true⟩
  | .museoNacionalDelPrado => ⟨false, true⟩
  | .museoNacionalCentroDeArteReinaSofia => ⟨false, true⟩
  | .iglesiaCatolicaYOtrasConfesiones => ⟨true, true⟩
  | .institutoDeEspanaYRealesAcademias => ⟨false, true⟩
  | .entidadBeneficaDeConstruccion => ⟨true, false⟩

/-- [LMec DA13] Las entidades benéficas de construcción no disfrutan de los incentivos al mecenazgo,
aunque sí del régimen del Título II. -/
example : BeneficiarioPorDisposicion.entidadBeneficaDeConstruccion.Regimen.mecenazgo = false := by
  decide

/-- [LMec DA5] La Cruz Roja disfruta de los dos regímenes. -/
example : BeneficiarioPorDisposicion.cruzRoja.Regimen = ⟨true, true⟩ := by decide

/-- [LMec DA13] El régimen de mecenazgo de las entidades benéficas de construcción no alcanza a los
artículos 16 a 25. -/
theorem las_beneficas_de_construccion_no_tienen_mecenazgo :
    BeneficiarioPorDisposicion.entidadBeneficaDeConstruccion.Regimen.mecenazgo = false ∧
      BeneficiarioPorDisposicion.entidadBeneficaDeConstruccion.Regimen.tituloII = true := by decide

/-- [LMec DA5] [LMec DA6] [LMec DA8] [LMec DA13] Requisitos propios que la disposición exige a la
entidad designada: la gratuidad de los cargos del número 5.º del artículo 3 y, para las fundaciones
religiosas, la certificación de la inscripción en el Registro de Entidades Religiosas. -/
def BeneficiarioPorDisposicion.RequisitosPropios : BeneficiarioPorDisposicion → List Requisito
  | .cruzRoja => [.cargosGratuitos]
  | .organizacionNacionalDeCiegos => [.cargosGratuitos]
  | .obraPiaDeLosSantosLugares => [.cargosGratuitos]
  | .consorcioCasaDeAmerica => []
  | .consorcioCasaDeAsia => []
  | .institutEuropeuDeLaMediterrania => []
  | .museoNacionalDeArteDeCataluna => []
  | .museoNacionalDelPrado => []
  | .museoNacionalCentroDeArteReinaSofia => []
  | .iglesiaCatolicaYOtrasConfesiones => []
  | .institutoDeEspanaYRealesAcademias => []
  | .entidadBeneficaDeConstruccion => [.cargosGratuitos]

/-- [LMec DA18] El Museo Nacional del Prado no queda sujeto a requisito propio alguno. -/
theorem el_prado_no_tiene_requisitos_propios :
    BeneficiarioPorDisposicion.museoNacionalDelPrado.RequisitosPropios = [] := rfl

/-- [LMec DA5] La Cruz Roja solo accede al régimen si cumple la gratuidad de los cargos del artículo
3.5.º. -/
theorem la_cruz_roja_exige_cargos_gratuitos :
    BeneficiarioPorDisposicion.cruzRoja.RequisitosPropios = [.cargosGratuitos] := rfl

/-! ## Donativos, donaciones y aportaciones deducibles (art. 17) -/

/-- [LMec 17.1] Modalidades de donativo, donación y aportación deducibles, letras a) a f). -/
inductive Aportacion where
  /-- [LMec 17.1.a)] Donativos y donaciones dinerarias. -/
  | dineraria
  /-- [LMec 17.1.a)] Donativos y donaciones de bienes o de derechos. -/
  | deBienesODerechos
  /-- [LMec 17.1.b)] Cuotas de afiliación a asociaciones. -/
  | cuotasDeAfiliacion
  /-- [LMec 17.1.c)] Constitución de un derecho real de usufructo sobre bienes, derechos o valores. -/
  | usufructo
  /-- [LMec 17.1.d)] Donativos o donaciones de bienes del Patrimonio Histórico Español inscritos en el
  Registro general de bienes de interés cultural o incluidos en el Inventario general. -/
  | bienesDelPatrimonioHistorico
  /-- [LMec 17.1.e)] Donativos o donaciones de bienes culturales de calidad garantizada. -/
  | bienesCulturalesDeCalidadGarantizada
  /-- [LMec 17.1.f)] Cesión de uso de un bien mueble o inmueble por tiempo determinado. -/
  | cesionDeUso
  deriving Repr, DecidableEq

/-- [LMec 17.1] Las siete modalidades de las letras a) a f). -/
def modalidadesDeAportacion : List Aportacion :=
  [.dineraria, .deBienesODerechos, .cuotasDeAfiliacion, .usufructo, .bienesDelPatrimonioHistorico,
   .bienesCulturalesDeCalidadGarantizada, .cesionDeUso]

theorem las_modalidades_de_aportacion_son_siete : modalidadesDeAportacion.length = 7 := by decide

/-- [LMec 17.1] [LMec 17.2] Un donativo, donación o aportación, con los caracteres que la ley exige y
los valores del donativo y de lo que el donante recibe. -/
structure Donativo where
  /-- Modalidad del apartado 1. -/
  aportacion : Aportacion := .dineraria
  /-- [LMec 17.1] El donativo es irrevocable. -/
  irrevocable : Bool := true
  /-- [LMec 17.1] El donativo es puro. -/
  puro : Bool := true
  /-- [LMec 17.1] El donativo es simple. -/
  simple : Bool := true
  /-- [LMec 17.1.b)] La cuota de afiliación se corresponde con el derecho a percibir una prestación
  presente o futura. -/
  laCuotaDaDerechoAPrestacion : Bool := false
  /-- Valor del donativo, donación o aportación. -/
  valor : Centimos := 0
  /-- Valor de los bienes o servicios de carácter simbólico entregados o prestados por el
  donatario. -/
  valorDeLoRecibido : Centimos := 0
  deriving Repr, DecidableEq

/-- [LMec 17.1] Los donativos han de ser irrevocables, puros y simples. -/
def Donativo.EsIrrevocablePuroYSimple (d : Donativo) : Bool :=
  d.irrevocable && d.puro && d.simple

/-- [LMec 17.2] Recompensa simbólica: el valor de lo recibido no puede representar más del 15 % del
valor del donativo y, en todo caso, no puede superar 25.000 euros. -/
def Donativo.DentroDelLimiteDeRecompensaSimbolica (d : Donativo) : Bool :=
  NoExcedeElPorcentaje d.valorDeLoRecibido d.valor 1500 && decide (d.valorDeLoRecibido ≤ euros 25000)

example : Donativo.DentroDelLimiteDeRecompensaSimbolica
    { valor := euros 1000, valorDeLoRecibido := euros 150 } = true := by decide
example : Donativo.DentroDelLimiteDeRecompensaSimbolica
    { valor := euros 1000, valorDeLoRecibido := euros 150 + 1 } = false := by decide
example : Donativo.DentroDelLimiteDeRecompensaSimbolica
    { valor := euros 200000, valorDeLoRecibido := euros 25000 } = true := by decide
example : Donativo.DentroDelLimiteDeRecompensaSimbolica
    { valor := euros 200000, valorDeLoRecibido := euros 25000 + 1 } = false := by decide

/-- [LMec 17.2] El límite del 15 % y el tope de 25.000 euros se suman: hay que respetar los dos. -/
theorem la_recompensa_simbolica_respeta_los_dos_limites (d : Donativo)
    (h : Donativo.DentroDelLimiteDeRecompensaSimbolica d = true) :
    NoExcedeElPorcentaje d.valorDeLoRecibido d.valor 1500 = true ∧
      decide (d.valorDeLoRecibido ≤ euros 25000) = true := by
  unfold Donativo.DentroDelLimiteDeRecompensaSimbolica at h
  exact Bool.and_eq_true .. ▸ h

/-- [LMec 17.1] [LMec 17.2] El donativo da derecho a deducción si es irrevocable, puro y simple, si la
modalidad es deducible —sin que la cuota de afiliación dé derecho a una prestación— y si lo recibido
es simbólico dentro de los dos límites del apartado 2. -/
def Donativo.DaDerechoADeduccion (d : Donativo) : Bool :=
  d.EsIrrevocablePuroYSimple &&
    (!(d.aportacion == .cuotasDeAfiliacion) || !d.laCuotaDaDerechoAPrestacion) &&
      (decide (d.valorDeLoRecibido = 0) || d.DentroDelLimiteDeRecompensaSimbolica)

example : Donativo.DaDerechoADeduccion { valor := euros 1000 } = true := by decide
example : Donativo.DaDerechoADeduccion { valor := euros 1000, irrevocable := false } = false := by
  decide
example : Donativo.DaDerechoADeduccion
    { aportacion := .cuotasDeAfiliacion, laCuotaDaDerechoAPrestacion := true } = false := by decide
example : Donativo.DaDerechoADeduccion
    { aportacion := .cuotasDeAfiliacion, laCuotaDaDerechoAPrestacion := false } = true := by decide

/-- [LMec 17.1] Sin irrevocabilidad no hay derecho a deducción, sea cual sea la modalidad. -/
theorem el_donativo_irrevocable_es_requisito (d : Donativo) (h : d.irrevocable = false) :
    d.DaDerechoADeduccion = false := by
  simp [Donativo.DaDerechoADeduccion, Donativo.EsIrrevocablePuroYSimple, h]

/-- [LMec 17.2] Un donativo con recompensa simbólica por encima del límite sigue dando derecho a
deducción si lo recibido es simbólico dentro de los dos topes. -/
example : Donativo.DaDerechoADeduccion
    { valor := euros 10000, valorDeLoRecibido := euros 1000 } = true := by decide

/-- [LMec 17.2] Si lo recibido supera el 15 %, el donativo no da derecho a deducción. -/
example : Donativo.DaDerechoADeduccion
    { valor := euros 10000, valorDeLoRecibido := euros 2000 } = false := by decide

/-- [LMec 17.3] La revocación de la donación por los supuestos del Código Civil obliga al donante a
ingresar las cuotas correspondientes a las deducciones aplicadas en el período en que se produce. -/
def CuotasAIngresarPorRevocacion (revocada : Bool) (deduccionesAplicadas : Centimos) : Centimos :=
  if revocada then deduccionesAplicadas else 0

/-- [LMec 17.3] Sin revocación no hay ingreso. -/
theorem sin_revocacion_no_se_ingresa_nada (deduccionesAplicadas : Centimos) :
    CuotasAIngresarPorRevocacion false deduccionesAplicadas = 0 := by
  unfold CuotasAIngresarPorRevocacion
  exact ite_eq_right (by decide)

/-- [LMec 17.3] Revocada la donación, se ingresan las deducciones aplicadas. -/
theorem la_revocacion_obliga_a_ingresar (deduccionesAplicadas : Centimos) :
    CuotasAIngresarPorRevocacion true deduccionesAplicadas = deduccionesAplicadas := by
  unfold CuotasAIngresarPorRevocacion
  exact ite_eq_left rfl

example : CuotasAIngresarPorRevocacion true (euros 450) = euros 450 := by decide
example : CuotasAIngresarPorRevocacion false (euros 450) = 0 := by decide

/-! ## Base de las deducciones (art. 18) -/

/-- [LMec 18.1.a)] En los donativos dinerarios la base es su importe. -/
def BaseDelDonativoDinerario (importe : Centimos) : Centimos := importe

/-- [LMec 18.1.b)] En los donativos de bienes o derechos, el valor contable que tuviesen en el momento
de la transmisión y, en su defecto, el valor determinado conforme al Impuesto sobre el Patrimonio. -/
def BaseDeLosBienesODerechos (valorContable : Option Centimos) (valorDelImpuestoSobreElPatrimonio :
    Centimos) : Centimos :=
  match valorContable with
  | some valor => valor
  | none => valorDelImpuestoSobreElPatrimonio

/-- [LMec 18.1.c)] En el usufructo sobre bienes inmuebles, el 2 % del valor catastral, determinado
proporcionalmente al número de días del período impositivo. -/
def BaseDelUsufructoDeInmueble (valorCatastral : Centimos) (diasDelPeriodo diasDelAnio : Nat) :
    Centimos :=
  aplicarPuntosBasicos valorCatastral 200 * diasDelPeriodo / diasDelAnio

/-- [LMec 18.1.d)] En el usufructo sobre valores, el importe anual de los dividendos o intereses
percibidos por el usufructuario. -/
def BaseDelUsufructoDeValores (dividendosOIntereses : Centimos) : Centimos := dividendosOIntereses

/-- [LMec 18.1.e)] En el usufructo sobre otros bienes y derechos, el interés legal del dinero de cada
ejercicio aplicado al valor del usufructo. -/
def BaseDelUsufructoDeOtrosBienes (valorDelUsufructo : Centimos) (interesLegalDelDinero :
    PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos valorDelUsufructo interesLegalDelDinero

/-- [LMec 18.1.f)] En los bienes culturales y del Patrimonio Histórico, la valoración de la Junta de
Calificación, Valoración y Exportación. -/
def BaseDeLosBienesCulturales (valoracionDeLaJunta : Centimos) : Centimos := valoracionDeLaJunta

/-- [LMec 18.1.g)] En la cesión de uso, los gastos soportados por el cedente que habrían sido
deducibles de haberse cedido de forma onerosa, distintos de tributos e intereses de capitales ajenos
y debidamente contabilizados. -/
def BaseDeLaCesionDeUso (gastosSoportados : Centimos) (habrianSidoDeducibles incluyenTributosOIntereses
    contabilizados : Bool) : Centimos :=
  if habrianSidoDeducibles && !incluyenTributosOIntereses && contabilizados then gastosSoportados
  else 0

example : BaseDeLaCesionDeUso (euros 600) true false true = euros 600 := by decide
example : BaseDeLaCesionDeUso (euros 600) true true true = 0 := by decide
example : BaseDeLaCesionDeUso (euros 600) false false true = 0 := by decide
example : BaseDelUsufructoDeInmueble (euros 100000) 365 365 = euros 2000 := by decide
example : BaseDeLosBienesODerechos none (euros 3000) = euros 3000 := by decide
example : BaseDeLosBienesODerechos (some (euros 2500)) (euros 3000) = euros 2500 := by decide

/-- [LMec 18.1.g)] La cesión de uso cuya base se calcula con gastos que incluyen tributos o intereses
de capitales ajenos no tiene base. -/
theorem la_cesion_con_tributos_no_tiene_base (gastos : Centimos) (contabilizados : Bool) :
    BaseDeLaCesionDeUso gastos true true contabilizados = 0 := by
  unfold BaseDeLaCesionDeUso
  simp

/-- [LMec 18.2] La base tiene como límite máximo el valor normal en el mercado del bien o derecho en el
momento de su transmisión. -/
def BaseConElLimiteDelValorDeMercado (base valorNormalDeMercado : Centimos) : Centimos :=
  min base valorNormalDeMercado

example : BaseConElLimiteDelValorDeMercado (euros 5000) (euros 3000) = euros 3000 := by decide
example : BaseConElLimiteDelValorDeMercado (euros 2000) (euros 3000) = euros 2000 := by decide

/-- [LMec 18.2] La base limitada nunca supera el valor normal de mercado. -/
theorem la_base_no_supera_el_valor_de_mercado (base valorNormalDeMercado : Centimos) :
    BaseConElLimiteDelValorDeMercado base valorNormalDeMercado ≤ valorNormalDeMercado :=
  Nat.min_le_right _ _

/-! ## Deducción en el Impuesto sobre la Renta de las Personas Físicas (art. 19) -/

/-- [LMec 19.1] Primer tramo de la escala: 250 euros. -/
def tramoInicialDelIRPF : Centimos := euros 250

/-- [LMec 19.1] Porcentaje del primer tramo: 80 %. -/
def tipoDelTramoInicial : PuntosBasicos := 8000

/-- [LMec 19.1] Porcentaje del resto de la base: 40 %. -/
def tipoDelResto : PuntosBasicos := 4000

/-- [LMec 19.1] Porcentaje del resto de la base en favor de una entidad fidelizada: 45 %. -/
def tipoDelRestoConFidelizacion : PuntosBasicos := 4500

/-- [LMec 19.1] La aplicación de un porcentaje no disminuye al aumentar el porcentaje. -/
theorem aplicarPuntosBasicos_mono_pb {importe : Centimos} {pb pb' : PuntosBasicos} (h : pb ≤ pb') :
    aplicarPuntosBasicos importe pb ≤ aplicarPuntosBasicos importe pb' := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- [LMec 19.1] [LMec 20.1] Importes donados a una misma entidad en el ejercicio y en los dos
inmediatos anteriores, que es lo que la ley compara para apreciar la fidelización. -/
structure Historial where
  /-- Importe donado en este ejercicio. -/
  esteEjercicio : Centimos := 0
  /-- Importe donado en el período impositivo inmediato anterior. -/
  haceUnEjercicio : Centimos := 0
  /-- Importe donado en el período impositivo anterior a ese. -/
  haceDosEjercicios : Centimos := 0
  deriving Repr, DecidableEq

/-- [LMec 19.1] [LMec 20.1] La entidad está fidelizada si se le hicieron donativos en los dos períodos
impositivos inmediatos anteriores y el importe de este ejercicio y el del anterior son, en cada uno de
ellos, iguales o superiores al del ejercicio inmediato anterior. Con
`Criterios.fidelizacionRequiereDosEjercicios := false` basta que los importes no bajen. -/
def Historial.Fidelizada (h : Historial) (c : Criterios := {}) : Bool :=
  decide (h.haceUnEjercicio ≤ h.esteEjercicio) && decide (h.haceDosEjercicios ≤ h.haceUnEjercicio) &&
    (if c.fidelizacionRequiereDosEjercicios then
      decide (0 < h.haceUnEjercicio) && decide (0 < h.haceDosEjercicios)
     else true)

/-- [LMec 19.1] Con donativos crecientes en los tres ejercicios la entidad está fidelizada. -/
example : (Historial.mk (euros 1000) (euros 1000) (euros 1000)).Fidelizada = true := by decide

/-- [LMec 19.1] Si el donativo baja respecto del ejercicio anterior, no hay fidelización. -/
example : (Historial.mk (euros 500) (euros 1000) (euros 1000)).Fidelizada = false := by decide

/-- [LMec 19.1] Quien empezó a donar el año anterior no fideliza con la lectura adoptada. -/
example : (Historial.mk (euros 1000) (euros 1000) 0).Fidelizada = false := by decide

/-- [LMec 19.1] Con la lectura que solo compara importes, ese mismo donante sí fideliza. -/
example : (Historial.mk (euros 1000) (euros 1000) 0).Fidelizada
    { fidelizacionRequiereDosEjercicios := false } = true := by decide

/-- [LMec 19.1] La fidelización no exige donativos de importe creciente, sino igual o superior: tres
donativos iguales la producen. -/
theorem el_donativo_igual_mantiene_la_fidelizacion (importe : Centimos) (h : 0 < importe) :
    (Historial.mk importe importe importe).Fidelizada = true := by
  unfold Historial.Fidelizada
  simp [h]

/-- [LMec 19.1] [LMec 20.1] El criterio cambia la fidelización de quien empezó a donar el año anterior:
con la lectura adoptada no la hay y con la otra sí. -/
theorem el_criterio_cambia_la_fidelizacion (h : Historial)
    (h1 : h.haceUnEjercicio = h.esteEjercicio) (h0 : h.haceDosEjercicios = 0) :
    h.Fidelizada = false ∧ h.Fidelizada { fidelizacionRequiereDosEjercicios := false } = true := by
  constructor
  · simp [Historial.Fidelizada, h0]
  · simp [Historial.Fidelizada, h1, h0]

/-- [LMec 19.1] Historial de un donante que solo donó en este ejercicio y en el anterior. -/
def historialDeQuienEmpieza : Historial := ⟨euros 1000, euros 1000, 0⟩

/-- [LMec 19.1] Ese donante no está fidelizado con la lectura adoptada. -/
def fidelizacionDeQuienEmpieza : Bool := historialDeQuienEmpieza.Fidelizada

/-- [LMec 19.1] Con la lectura que solo compara importes, sí lo está. -/
def fidelizacionSinDosEjercicios : Bool :=
  historialDeQuienEmpieza.Fidelizada { fidelizacionRequiereDosEjercicios := false }

example : fidelizacionDeQuienEmpieza = false := by decide
example : fidelizacionSinDosEjercicios = true := by decide

/-- [LMec 19.1] Deducción de la base de una sola entidad: el 80 % de los primeros 250 euros y el 40 %
del resto, o el 45 % si la entidad está fidelizada. -/
def deduccionDeUnaEntidad (base : Centimos) (fidelizada : Bool) : Centimos :=
  aplicarPuntosBasicos (min base tramoInicialDelIRPF) tipoDelTramoInicial +
    aplicarPuntosBasicos (base - min base tramoInicialDelIRPF)
      (if fidelizada then tipoDelRestoConFidelizacion else tipoDelResto)

example : deduccionDeUnaEntidad (euros 250) false = euros 200 := by decide
example : deduccionDeUnaEntidad (euros 1000) false = euros 500 := by decide
example : deduccionDeUnaEntidad (euros 1000) true = euros 537 + 50 := by decide
example : deduccionDeUnaEntidad 0 false = 0 := by decide

/-- [LMec 19.1] Hasta 250 euros de base la deducción es el 80 % de la base: el segundo tramo no tiene
importe. -/
theorem la_deduccion_hasta_250_euros (base : Centimos) (fidelizada : Bool)
    (h : base ≤ tramoInicialDelIRPF) :
    deduccionDeUnaEntidad base fidelizada = aplicarPuntosBasicos base tipoDelTramoInicial := by
  unfold deduccionDeUnaEntidad
  rw [Nat.min_eq_left h]
  simp [aplicarPuntosBasicos]

/-- [LMec 19.1] La fidelización no reduce la deducción: el 45 % del resto es mayor que el 40 %. -/
theorem la_fidelizacion_aumenta_la_deduccion_de_la_entidad (base : Centimos) :
    deduccionDeUnaEntidad base false ≤ deduccionDeUnaEntidad base true := by
  unfold deduccionDeUnaEntidad
  simp only [Bool.false_eq_true, ite_false, ite_true]
  exact Nat.add_le_add_left (aplicarPuntosBasicos_mono_pb (by decide)) _

/-- [LMec 19.1] Donativo con derecho a deducción, con su base y la marca de fidelización. -/
structure DonativoDeclarado where
  /-- Base de la deducción del donativo. -/
  importe : Centimos := 0
  /-- La entidad está fidelizada en los términos del párrafo segundo. -/
  fidelizada : Bool := false
  deriving Repr, DecidableEq

/-- [LMec 19.1] Base de la deducción del conjunto de donativos. -/
def baseDelConjunto (donativos : List DonativoDeclarado) : Centimos :=
  (donativos.map (·.importe)).sum

/-- [LMec 19.1] Base de la deducción en favor de las entidades fidelizadas. -/
def baseDeLasEntidadesFidelizadas (donativos : List DonativoDeclarado) : Centimos :=
  ((donativos.filter (·.fidelizada)).map (·.importe)).sum

/-- [LMec 19.1] Deducción de la cuota íntegra del Impuesto sobre la Renta de las Personas Físicas: la
escala del 80 % hasta 250 euros y del 40 % del resto, con el 45 % del resto en favor de las entidades
fidelizadas. Con `Criterios.tramoInicialPorEntidad` la escala se aplica entidad por entidad; sin él,
el tramo de 250 euros es único para el conjunto.

Simplificación: cuando se dona a varias entidades y solo algunas están fidelizadas, el exceso que se
considera en favor de ellas es el menor entre la base de esas entidades y el exceso del conjunto,
porque la ley no fija ese reparto.
Caso: donativos de 500 € a una entidad fidelizada y 500 € a otra que no lo está: el exceso de 750 € se
reparte en 500 € al 45 % y 250 € al 40 %, y la deducción es 525 €.
Fuente: [LMec 19.1], que ordena aplicar la escala al conjunto y el 45 % al exceso «en favor de esa
misma entidad». -/
def deduccionIRPF (donativos : List DonativoDeclarado) (c : Criterios := {}) : Centimos :=
  if c.tramoInicialPorEntidad then
    (donativos.map (fun d => deduccionDeUnaEntidad d.importe d.fidelizada)).sum
  else
    let total := baseDelConjunto donativos
    let tramo := min total tramoInicialDelIRPF
    let exceso := total - tramo
    let excesoFidelizado := min (baseDeLasEntidadesFidelizadas donativos) exceso
    aplicarPuntosBasicos tramo tipoDelTramoInicial +
      aplicarPuntosBasicos excesoFidelizado tipoDelRestoConFidelizacion +
        aplicarPuntosBasicos (exceso - excesoFidelizado) tipoDelResto

/-- [LMec 19.1] Sin donativos no hay deducción. -/
theorem sin_donativos_no_hay_deduccion (c : Criterios) : deduccionIRPF [] c = 0 := by
  unfold deduccionIRPF
  cases c.tramoInicialPorEntidad <;>
    simp [baseDelConjunto, baseDeLasEntidadesFidelizadas, aplicarPuntosBasicos]

/-- [LMec 19.1] Un donativo de 250 euros a una entidad no fidelizada deduce 200 euros. -/
example : deduccionIRPF [{ importe := euros 250 }] = euros 200 := by decide

/-- [LMec 19.1] Un donativo de 1.000 euros no fidelizado deduce 200 euros del primer tramo y 300 del
resto. -/
example : deduccionIRPF [{ importe := euros 1000 }] = euros 500 := by decide

/-- [LMec 19.1] El mismo donativo de 1.000 euros a una entidad fidelizada deduce 200 euros del primer
tramo y 337,50 del resto. -/
example : deduccionIRPF [{ importe := euros 1000, fidelizada := true }] = euros 537 + 50 := by decide

/-- [LMec 19.1] Con dos donativos de 200 euros a entidades fidelizadas y un solo tramo de 250 euros, la
deducción es de 267,50 euros. -/
example : deduccionIRPF [{ importe := euros 200, fidelizada := true },
    { importe := euros 200, fidelizada := true }] = euros 267 + 50 := by decide

/-- [LMec 19.1] La fidelización que calcula el historial es la que decide el porcentaje: con un
donante que empezó el año anterior y la lectura que lo admite, el donativo de 1.000 euros deduce
537,50 euros. -/
example : deduccionIRPF [{ importe := euros 1000, fidelizada := fidelizacionSinDosEjercicios }] =
    euros 537 + 50 := by decide

/-- [LMec 19.1] Con la lectura adoptada, ese mismo donante deduce 500 euros. -/
example : deduccionIRPF [{ importe := euros 1000, fidelizada := fidelizacionDeQuienEmpieza }] =
    euros 500 := by decide

/-- [LMec 19.1] Con un tramo por entidad, los mismos donativos deducen 320 euros. -/
example : deduccionIRPF [{ importe := euros 200, fidelizada := true },
    { importe := euros 200, fidelizada := true }] { tramoInicialPorEntidad := true } =
      euros 320 := by decide

/-- [LMec 19.1] La fidelización solo alcanza a la base de las entidades fidelizadas: el donativo a una
entidad no fidelizada va al 40 %. -/
example : deduccionIRPF [{ importe := euros 500, fidelizada := true },
    { importe := euros 500 }] = euros 525 := by decide

/-- [LMec 19.1] El tramo de 250 euros al 80 % se aplica una sola vez al conjunto: dos donativos de
1.000 euros no duplican el primer tramo. -/
example : deduccionIRPF [{ importe := euros 1000 }, { importe := euros 1000 }] = euros 900 := by
  decide

/-- [LMec 19.2] Límite de la base de la deducción: el porcentaje no lo fija esta ley, que se remite al
artículo 69.1 de la Ley 35/2006, y llega como parámetro. -/
def limiteBaseLiquidablePorDefecto : PuntosBasicos := 1000

/-- [LMec 19.2] Base de la deducción computable a efectos del límite del artículo 69.1 de la Ley
35/2006: no puede exceder del porcentaje fijado sobre la base liquidable. -/
def baseComputableIRPF (base baseLiquidable : Centimos) (limite : PuntosBasicos) : Centimos :=
  min base (aplicarPuntosBasicos baseLiquidable limite)

example : baseComputableIRPF (euros 2000) (euros 15000) limiteBaseLiquidablePorDefecto = euros 1500 :=
  by decide
example : baseComputableIRPF (euros 1000) (euros 15000) limiteBaseLiquidablePorDefecto = euros 1000 :=
  by decide

/-- [LMec 19.2] La base computable nunca supera el límite de la base liquidable. -/
theorem la_base_no_supera_el_limite_de_la_base_liquidable (base baseLiquidable : Centimos)
    (limite : PuntosBasicos) :
    baseComputableIRPF base baseLiquidable limite ≤ aplicarPuntosBasicos baseLiquidable limite :=
  Nat.min_le_right _ _

/-! ## Deducción en el Impuesto sobre Sociedades (art. 20) -/

/-- [LMec 20.1] Porcentaje general de la deducción: 40 %. -/
def tipoGeneralEnElIS : PuntosBasicos := 4000

/-- [LMec 20.1] Porcentaje en favor de una entidad fidelizada: 50 %. -/
def tipoFidelizadoEnElIS : PuntosBasicos := 5000

/-- [LMec 20.2] Límite de la base de la deducción: el 15 % de la base imponible del período. -/
def limiteDeLaBaseEnElIS : PuntosBasicos := 1500

/-- [LMec 20.1] [LMec 20.2] Años de arrastre de las cantidades no deducidas: los diez inmediatos y
sucesivos. -/
def aniosDeArrastre : Nat := 10

/-- [LMec 20.2] Base de la deducción limitada al 15 % de la base imponible. -/
def baseDeducibleEnElIS (base baseImponible : Centimos) : Centimos :=
  min base (aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIS)

/-- [LMec 20.1] Deducción de la cuota íntegra del Impuesto sobre Sociedades: el 40 % de la base, o el
50 % si la entidad está fidelizada. -/
def deduccionIS (base baseImponible : Centimos) (fidelizada : Bool) : Centimos :=
  aplicarPuntosBasicos (baseDeducibleEnElIS base baseImponible)
    (if fidelizada then tipoFidelizadoEnElIS else tipoGeneralEnElIS)

example : deduccionIS (euros 10000) (euros 100000) false = euros 4000 := by decide
example : deduccionIS (euros 10000) (euros 100000) true = euros 5000 := by decide
example : deduccionIS (euros 20000) (euros 100000) false = euros 6000 := by decide
example : deduccionIS (euros 20000) (euros 100000) true = euros 7500 := by decide

/-- [LMec 20.2] La base de la deducción no excede del 15 % de la base imponible. -/
theorem la_base_no_excede_del_quince_por_ciento (base baseImponible : Centimos) :
    baseDeducibleEnElIS base baseImponible ≤ aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIS :=
  Nat.min_le_right _ _

/-- [LMec 20.1] El 50 % por fidelización no reduce la deducción del 40 % general. -/
theorem la_fidelizacion_aumenta_la_deduccion_del_is (base baseImponible : Centimos) :
    deduccionIS base baseImponible false ≤ deduccionIS base baseImponible true := by
  unfold deduccionIS
  simp only [Bool.false_eq_true, ite_false, ite_true]
  exact aplicarPuntosBasicos_mono_pb (by decide)

/-- [LMec 20.1] [LMec 20.2] Cantidades de la base que no caben en el límite y se arrastran. -/
def excedenteArrastrable (base baseImponible : Centimos) : Centimos :=
  base - baseDeducibleEnElIS base baseImponible

example : excedenteArrastrable (euros 20000) (euros 100000) = euros 5000 := by decide

/-- [LMec 20.2] Si la base cabe en el límite no hay excedente que arrastrar. -/
theorem sin_excedente_si_la_base_cabe (base baseImponible : Centimos)
    (h : base ≤ aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIS) :
    excedenteArrastrable base baseImponible = 0 := by
  unfold excedenteArrastrable baseDeducibleEnElIS
  rw [Nat.min_eq_left h, Nat.sub_self]

/-- [LMec 20.1] [LMec 20.2] Las cantidades no deducidas se aplican en los períodos que concluyan en
los diez años inmediatos y sucesivos. -/
def AplicableEnElAnio (anios : Nat) : Bool :=
  decide (0 < anios ∧ anios ≤ aniosDeArrastre)

example : AplicableEnElAnio 10 = true := by decide
example : AplicableEnElAnio 11 = false := by decide
example : AplicableEnElAnio 0 = false := by decide

/-- [LMec 20.2] Pasados los diez años ya no se puede aplicar el excedente. -/
theorem fuera_del_plazo_de_arrastre_no_se_aplica (anios : Nat) (h : 10 < anios) :
    AplicableEnElAnio anios = false := by
  unfold AplicableEnElAnio aniosDeArrastre
  exact decide_eq_false (by omega)

/-! ## Deducción en el Impuesto sobre la Renta de no Residentes (art. 21) -/

/-- [LMec 21.1] Límite de la base de la deducción del contribuyente sin establecimiento permanente:
el 15 % de la base imponible del conjunto de las declaraciones presentadas en el plazo de un año. -/
def limiteDeLaBaseEnElIRNR : PuntosBasicos := 1500

/-- [LMec 21.1] El plazo para aplicar la deducción es de un año desde la fecha del donativo. -/
def mesesDelPlazoDelIRNR : Nat := 12

/-- [LMec 21.1] El donativo está dentro del plazo de un año desde su fecha. -/
def DentroDelPlazoDelIRNR (meses : Nat) : Bool :=
  decide (meses ≤ mesesDelPlazoDelIRNR)

/-- [LMec 21.1] Base de la deducción del contribuyente sin establecimiento permanente, limitada al
15 % de la base imponible del conjunto de las declaraciones del plazo. -/
def baseDeducibleEnElIRNR (base baseImponible : Centimos) : Centimos :=
  min base (aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIRNR)

/-- [LMec 21.1] [LMec 21.2] Los contribuyentes sin establecimiento permanente aplican la deducción del
artículo 19 con la base limitada al 15 %; los que lo tienen aplican la del artículo 20. -/
def deduccionIRNR (conEstablecimientoPermanente : Bool) (base baseImponible : Centimos)
    (fidelizada : Bool) : Centimos :=
  if conEstablecimientoPermanente then deduccionIS base baseImponible fidelizada
  else deduccionIRPF [{ importe := baseDeducibleEnElIRNR base baseImponible,
                        fidelizada := fidelizada }]

example : deduccionIRNR false (euros 1000) (euros 100000) false = euros 500 := by decide
example : deduccionIRNR false (euros 40000) (euros 100000) false = euros 6100 := by decide
example : deduccionIRNR true (euros 10000) (euros 100000) false = euros 4000 := by decide

/-- [LMec 21.1] Sin establecimiento permanente la base no excede del 15 % de la base imponible. -/
theorem la_base_del_irnr_no_excede_del_quince_por_ciento (base baseImponible : Centimos) :
    baseDeducibleEnElIRNR base baseImponible ≤
      aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIRNR :=
  Nat.min_le_right _ _

/-- [LMec 21.1] Pasado el año desde el donativo no se aplica la deducción en el IRNR. -/
theorem fuera_del_plazo_del_irnr_no_hay_deduccion (meses : Nat) (h : 12 < meses) :
    DentroDelPlazoDelIRNR meses = false := by
  unfold DentroDelPlazoDelIRNR mesesDelPlazoDelIRNR
  exact decide_eq_false (by omega)

/-- [LMec 21.1] El donativo del mes doce está dentro del plazo de un año. -/
theorem el_mes_doce_esta_en_el_plazo : DentroDelPlazoDelIRNR 12 = true := by decide

/-- [LMec 21.2] Con establecimiento permanente se aplica la deducción del artículo 20, no la del
artículo 19. -/
theorem con_establecimiento_permanente_se_aplica_el_articulo_20 (base baseImponible : Centimos)
    (fidelizada : Bool) :
    deduccionIRNR true base baseImponible fidelizada = deduccionIS base baseImponible fidelizada := by
  unfold deduccionIRNR
  exact ite_eq_left rfl

/-! ## Actividades prioritarias de mecenazgo (art. 22) -/

/-- [LMec 22] Elevación máxima de los porcentajes y límites: cinco puntos porcentuales. -/
def elevacionMaximaDeLasActividadesPrioritarias : PuntosBasicos := 500

/-- [LMec 22] El tipo aplicable cuando la actividad es prioritaria: se eleva en la elevación que fije la
Ley de Presupuestos, sin pasar de cinco puntos. -/
def tipoConActividadPrioritaria (tipo : PuntosBasicos) (esPrioritaria : Bool)
    (elevacion : PuntosBasicos) : PuntosBasicos :=
  if esPrioritaria then tipo + min elevacion elevacionMaximaDeLasActividadesPrioritarias
  else tipo

example : tipoConActividadPrioritaria tipoGeneralEnElIS true 500 = 4500 := by decide
example : tipoConActividadPrioritaria tipoGeneralEnElIS true 300 = 4300 := by decide
example : tipoConActividadPrioritaria tipoGeneralEnElIS false 500 = 4000 := by decide
example : tipoConActividadPrioritaria tipoGeneralEnElIS true 800 = 4500 := by decide

/-- [LMec 22] La elevación nunca pasa de cinco puntos porcentuales. -/
theorem la_elevacion_no_supera_cinco_puntos (tipo elevacion : PuntosBasicos)
    (esPrioritaria : Bool) :
    tipoConActividadPrioritaria tipo esPrioritaria elevacion ≤
      tipo + elevacionMaximaDeLasActividadesPrioritarias := by
  unfold tipoConActividadPrioritaria
  by_cases h : esPrioritaria = true
  · rw [ite_eq_left h]
    exact Nat.add_le_add_left (Nat.min_le_right _ _) _
  · rw [ite_eq_right h]
    exact Nat.le_add_right _ _

/-- [LMec 22] El límite del 15 % de la base imponible se eleva como máximo a 20 % en las actividades
prioritarias. -/
def limiteConActividadPrioritaria (limite : PuntosBasicos) : PuntosBasicos :=
  limite + elevacionMaximaDeLasActividadesPrioritarias

example : limiteConActividadPrioritaria limiteDeLaBaseEnElIS = 2000 := by decide

/-- [LMec 22] El límite elevado de las actividades prioritarias equivale al 20 % de la base
imponible. -/
theorem el_limite_elevado_es_el_veinte_por_ciento :
    limiteConActividadPrioritaria limiteDeLaBaseEnElIS = 2000 := rfl

/-! ## Exención de las rentas de los donativos (art. 23) -/

/-- [LMec 23.1] Las ganancias patrimoniales y rentas positivas puestas de manifiesto con ocasión de los
donativos del artículo 17 están exentas en el impuesto personal del donante. -/
def ExentaLaGananciaDelDonativo (esDonativoDelArticulo17 : Bool) : Bool :=
  esDonativoDelArticulo17

example : ExentaLaGananciaDelDonativo true = true := by decide
example : ExentaLaGananciaDelDonativo false = false := by decide

/-- [LMec 23.1] Una ganancia que no procede de un donativo del artículo 17 no está exenta. -/
theorem sin_donativo_del_articulo_17_no_hay_exencion (h : esDonativoDelArticulo17 = false) :
    ExentaLaGananciaDelDonativo esDonativoDelArticulo17 = false := by
  simp [ExentaLaGananciaDelDonativo, h]

/-- [LMec 23.2] Los incrementos de valor de los terrenos puestos de manifiesto en las transmisiones
realizadas con ocasión de los donativos del artículo 17 están exentos del Impuesto sobre el Incremento
de Valor de los Terrenos de Naturaleza Urbana. -/
def ExentoElIncrementoDelDonativo (esDonativoDelArticulo17 : Bool) : Bool :=
  esDonativoDelArticulo17

example : ExentoElIncrementoDelDonativo true = true := by decide
example : ExentoElIncrementoDelDonativo false = false := by decide

/-- [LMec 23] Las dos exenciones del artículo dependen del mismo hecho: que el donativo sea de los del
artículo 17. -/
theorem las_dos_exenciones_del_articulo_23_coinciden (esDonativoDelArticulo17 : Bool) :
    ExentaLaGananciaDelDonativo esDonativoDelArticulo17 =
      ExentoElIncrementoDelDonativo esDonativoDelArticulo17 := rfl

/-! ## Justificación de los donativos (art. 24) -/

/-- [LMec 24.3] Extremos que la certificación de la entidad beneficiaria debe contener como mínimo,
letras a) a f). -/
inductive ExtremoDeLaCertificacion where
  /-- [LMec 24.3.a)] Número de identificación fiscal y datos de identificación personal del donante y de
  la entidad donataria. -/
  | identificacionDelDonanteYDelDonatario
  /-- [LMec 24.3.b)] Mención expresa de que la entidad donataria está incluida entre las del artículo
  16. -/
  | mencionDeLaInclusionEnElArticulo16
  /-- [LMec 24.3.c)] Fecha e importe del donativo cuando sea dinerario. -/
  | fechaEImporteDelDonativoDinerario
  /-- [LMec 24.3.d)] Documento público u otro documento auténtico que acredite la entrega del bien
  donado cuando no sea dinero. -/
  | documentoQueAcreditaLaEntregaDelBien
  /-- [LMec 24.3.e)] Destino que la entidad donataria dará al objeto donado. -/
  | destinoDelObjetoDonado
  /-- [LMec 24.3.f)] Mención expresa del carácter irrevocable de la donación. -/
  | caracterIrrevocableDeLaDonacion
  deriving Repr, DecidableEq

/-- [LMec 24.3] Los seis extremos mínimos de la certificación. -/
def extremosDeLaCertificacion : List ExtremoDeLaCertificacion :=
  [.identificacionDelDonanteYDelDonatario, .mencionDeLaInclusionEnElArticulo16,
   .fechaEImporteDelDonativoDinerario, .documentoQueAcreditaLaEntregaDelBien,
   .destinoDelObjetoDonado, .caracterIrrevocableDeLaDonacion]

theorem los_extremos_de_la_certificacion_son_seis : extremosDeLaCertificacion.length = 6 := by decide

/-- [LMec 24.3] La certificación contiene todos los extremos mínimos. -/
def CertificacionCompleta (extremos : List ExtremoDeLaCertificacion) : Bool :=
  extremosDeLaCertificacion.all (fun e => extremos.any (fun x => decide (x = e)))

example : CertificacionCompleta extremosDeLaCertificacion = true := by decide
example : CertificacionCompleta [.identificacionDelDonanteYDelDonatario] = false := by decide

/-- [LMec 24.1] La efectividad de los donativos se justifica mediante certificación expedida por la
entidad beneficiaria, que ha de ser completa. -/
def JustificaLaDeduccion (hayCertificacion esCompleta : Bool) : Bool :=
  hayCertificacion && esCompleta

example : JustificaLaDeduccion true true = true := by decide
example : JustificaLaDeduccion true false = false := by decide
example : JustificaLaDeduccion false true = false := by decide

/-- [LMec 24.3] Una certificación a la que le falta un extremo no justifica la deducción. -/
theorem una_certificacion_incompleta_no_justifica (extremos : List ExtremoDeLaCertificacion)
    (e : ExtremoDeLaCertificacion) (h : e ∈ extremosDeLaCertificacion)
    (he : CertificacionCompleta extremos = true) : extremos.any (fun x => decide (x = e)) = true := by
  unfold CertificacionCompleta at he
  exact List.all_eq_true.mp he e h

/-- [LMec 24.2] La entidad beneficiaria remite a la Administración tributaria la información sobre las
certificaciones expedidas. -/
def RemiteLaInformacionDeLasCertificaciones (remite : Bool) : Bool := remite

example : RemiteLaInformacionDeLasCertificaciones true = true := by decide
example : RemiteLaInformacionDeLasCertificaciones false = false := by decide

/-! ## Convenios de colaboración empresarial (art. 25) -/

/-- [LMec 25.1] Convenio de colaboración empresarial en actividades de interés general: la entidad
beneficiaria recibe una ayuda económica y se compromete por escrito a difundir la participación del
colaborador en sus actividades. -/
structure Convenio where
  /-- [LMec 25.1] Compromiso escrito de difundir, por cualquier medio, la participación del
  colaborador. -/
  difusionComprometidaPorEscrito : Bool := true
  /-- [LMec 25.1] Ayuda económica para las actividades de la entidad, dineraria, en especie o en
  prestación de servicios del colaborador. -/
  ayudaEconomica : Centimos := 0
  deriving Repr, DecidableEq

/-- [LMec 25.1] Es convenio del artículo el que reúne la ayuda económica y el compromiso escrito de
difusión. -/
def Convenio.EsConvenioDelArticulo25 (c : Convenio) : Bool :=
  c.difusionComprometidaPorEscrito && decide (0 < c.ayudaEconomica)

example : Convenio.EsConvenioDelArticulo25 { ayudaEconomica := euros 10000 } = true := by decide
example : Convenio.EsConvenioDelArticulo25 { ayudaEconomica := 0 } = false := by decide
example : Convenio.EsConvenioDelArticulo25
    { difusionComprometidaPorEscrito := false, ayudaEconomica := euros 10000 } = false := by decide

/-- [LMec 25.1] Sin compromiso escrito de difusión no hay convenio de colaboración. -/
theorem sin_difusion_no_hay_convenio (c : Convenio) (h : c.difusionComprometidaPorEscrito = false) :
    c.EsConvenioDelArticulo25 = false := by
  simp [Convenio.EsConvenioDelArticulo25, h]

/-- [LMec 25.1] La difusión en el marco del convenio no constituye una prestación de servicios. -/
def LaDifusionEsUnaPrestacionDeServicios : Bool := false

/-- [LMec 25.2] Las cantidades satisfechas o los gastos realizados son deducibles para determinar la
base imponible del Impuesto sobre Sociedades, la del Impuesto sobre la Renta de no Residentes de los
contribuyentes con establecimiento permanente o el rendimiento neto de la actividad económica en
estimación directa del Impuesto sobre la Renta de las Personas Físicas. -/
def GastoDeduciblePorElConvenio (esConvenioDelArticulo25 : Bool) : Bool :=
  esConvenioDelArticulo25

example : GastoDeduciblePorElConvenio true = true := by decide
example : GastoDeduciblePorElConvenio false = false := by decide

/-- [LMec 25.2] Las rentas positivas que se pongan de manifiesto con ocasión de las ayudas están
exentas en los impuestos que graven la renta del colaborador. -/
def ExentaLaRentaPositivaDelColaborador (esConvenioDelArticulo25 : Bool) : Bool :=
  esConvenioDelArticulo25

/-- [LMec 25.2] La misma ayuda que hace deducible el gasto deja exenta la renta positiva del
colaborador. -/
theorem el_convenio_deduce_el_gasto_y_exime_la_renta (esConvenio : Bool) :
    GastoDeduciblePorElConvenio esConvenio = ExentaLaRentaPositivaDelColaborador esConvenio := rfl

/-- [LMec 25.3] El régimen del convenio es incompatible con los demás incentivos fiscales de la ley:
quien aplica uno no puede aplicar el otro sobre la misma ayuda. -/
def AdmitenLosDosIncentivos (aplicaElConvenio aplicaOtroIncentivo : Bool) : Bool :=
  !(aplicaElConvenio && aplicaOtroIncentivo)

example : AdmitenLosDosIncentivos true false = true := by decide
example : AdmitenLosDosIncentivos true true = false := by decide
example : AdmitenLosDosIncentivos false false = true := by decide

/-- [LMec 25.3] La ayuda acogida al convenio no puede acogerse además a otro incentivo de la ley. -/
theorem el_convenio_es_incompatible_con_los_demas_incentivos
    (h : aplicaElConvenio = true) (h' : aplicaOtroIncentivo = true) :
    AdmitenLosDosIncentivos aplicaElConvenio aplicaOtroIncentivo = false := by
  simp [AdmitenLosDosIncentivos, h, h']

/-! ## Gastos en actividades de interés general (art. 26) -/

/-- [LMec 26.1] Son deducibles los gastos realizados para los fines de interés general del artículo
3.1.º, en el Impuesto sobre Sociedades, en el Impuesto sobre la Renta de no Residentes con
establecimiento permanente y en el rendimiento neto de la actividad económica en estimación directa del
Impuesto sobre la Renta de las Personas Físicas. -/
def GastoEnActividadesDeInteresGeneral (esGastoParaUnFinDeInteresGeneral : Bool) : Bool :=
  esGastoParaUnFinDeInteresGeneral

example : GastoEnActividadesDeInteresGeneral true = true := by decide
example : GastoEnActividadesDeInteresGeneral false = false := by decide

/-- [LMec 26.2] La deducción de estos gastos es incompatible con los demás incentivos fiscales de la
ley. -/
def AdmiteLaDeduccionYOtroIncentivo (deduceElGasto aplicaOtroIncentivo : Bool) : Bool :=
  !(deduceElGasto && aplicaOtroIncentivo)

/-- [LMec 26.2] Deducir el gasto en actividades de interés general excluye los demás incentivos sobre
el mismo gasto. -/
theorem el_gasto_de_interes_general_no_admite_otro_incentivo (h : aplicaOtroIncentivo = true) :
    AdmiteLaDeduccionYOtroIncentivo true aplicaOtroIncentivo = false := by
  simp [AdmiteLaDeduccionYOtroIncentivo, h]

/-! ## Programas de apoyo a acontecimientos de excepcional interés público (art. 27) -/

/-- [LMec 27.1] Programa de apoyo a un acontecimiento de excepcional interés público: el conjunto de
incentivos fiscales específicos aplicables a las actuaciones que se realicen para asegurar el adecuado
desarrollo de los acontecimientos que, en su caso, se determinen por ley. -/
def esProgramaDeApoyo (determinadoPorLey : Bool) : Bool :=
  determinadoPorLey

example : esProgramaDeApoyo true = true := by decide
example : esProgramaDeApoyo false = false := by decide

/-- [LMec 27.1] El programa de apoyo solo existe si una ley determina el acontecimiento. -/
theorem sin_ley_no_hay_programa (h : determinadoPorLey = false) :
    esProgramaDeApoyo determinadoPorLey = false := by
  simp [esProgramaDeApoyo, h]

/-- [LMec 27.2.a)] Duración máxima de un programa: tres años. -/
def duracionMaximaDelPrograma : Nat := 3

/-- [LMec 27.2] Extremos que la ley que aprueba el programa debe regular, letras a) a d). -/
structure Programa where
  /-- [LMec 27.2.a)] Duración del programa, que podrá ser de hasta tres años. -/
  duracionEnAnios : Nat := 3
  /-- [LMec 27.2.b)] Se crea un consorcio o se designa un órgano administrativo que certifique la
  adecuación de los gastos e inversiones. -/
  hayConsorcioUOrganoAdministrativo : Bool := true
  /-- [LMec 27.2.b)] En el consorcio u órgano están representadas las Administraciones interesadas y,
  en todo caso, el Ministerio de Hacienda. -/
  representaAlMinisterioDeHacienda : Bool := true
  /-- [LMec 27.2.b)] La certificación cuenta con el voto favorable de la representación del Ministerio
  de Hacienda. -/
  votoFavorableDeHacienda : Bool := true
  /-- [LMec 27.2.c)] Se fijan las líneas básicas de las actuaciones. -/
  lineasBasicasDeLasActuaciones : Bool := true
  /-- [LMec 27.2.d)] Los beneficios fiscales se fijan dentro de los límites del apartado 3. -/
  beneficiosDentroDeLosLimites : Bool := true
  deriving Repr, DecidableEq

/-- [LMec 27.2] El programa cumple los extremos que su ley debe regular: duración de hasta tres años,
consorcio u órgano con el Ministerio de Hacienda, voto favorable de Hacienda para certificar, líneas
básicas y beneficios dentro de los límites. -/
def Programa.Valido (p : Programa) : Bool :=
  decide (p.duracionEnAnios ≤ duracionMaximaDelPrograma) &&
    p.hayConsorcioUOrganoAdministrativo && p.representaAlMinisterioDeHacienda &&
      p.votoFavorableDeHacienda && p.lineasBasicasDeLasActuaciones &&
        p.beneficiosDentroDeLosLimites

example : Programa.Valido {} = true := by decide
example : Programa.Valido { duracionEnAnios := 4 } = false := by decide
example : Programa.Valido { votoFavorableDeHacienda := false } = false := by decide
example : Programa.Valido { representaAlMinisterioDeHacienda := false } = false := by decide
example : Programa.Valido { beneficiosDentroDeLosLimites := false } = false := by decide

/-- [LMec 27.2.b)] Sin el voto favorable de la representación del Ministerio de Hacienda no hay
certificación y el programa no es válido. -/
theorem sin_voto_de_hacienda_no_hay_certificacion (p : Programa)
    (h : p.votoFavorableDeHacienda = false) : p.Valido = false := by
  simp [Programa.Valido, h]

/-- [LMec 27.2.a)] Un programa de más de tres años no es válido. -/
theorem un_programa_de_mas_de_tres_anios_no_es_valido (p : Programa) (h : 3 < p.duracionEnAnios) :
    p.Valido = false := by
  have hd : decide (p.duracionEnAnios ≤ duracionMaximaDelPrograma) = false := by
    unfold duracionMaximaDelPrograma
    exact decide_eq_false (by omega)
  simp [Programa.Valido, hd]

/-- [LMec 27.3] Beneficios fiscales que cada programa puede establecer como máximo, apartados primero a
quinto. -/
inductive BeneficioDelPrograma where
  /-- [LMec 27.3, primero] Deducción del 15 % de los gastos de propaganda y publicidad, con el límite
  del 90 % de las donaciones al consorcio. -/
  | deduccionPorPropagandaYPublicidad
  /-- [LMec 27.3, segundo] Deducciones por donativos al consorcio de los artículos 19, 20 y 21, con la
  elevación de cinco puntos del mecenazgo prioritario. -/
  | deduccionesPorDonativosAlConsorcio
  /-- [LMec 27.3, tercero] Bonificación del 95 % de la cuota del Impuesto sobre Transmisiones
  Patrimoniales y Actos Jurídicos Documentados. -/
  | bonificacionEnElITPAJD
  /-- [LMec 27.3, cuarto] Bonificación del 95 % de las cuotas y recargos del Impuesto sobre
  Actividades Económicas. -/
  | bonificacionEnElIAE
  /-- [LMec 27.3, quinto] Bonificación del 95 % de todos los impuestos y tasas locales. -/
  | bonificacionEnLosTributosLocales
  deriving Repr, DecidableEq

/-- [LMec 27.3] Los cinco beneficios máximos, en el orden de sus apartados. -/
def beneficiosMaximosDelPrograma : List BeneficioDelPrograma :=
  [.deduccionPorPropagandaYPublicidad, .deduccionesPorDonativosAlConsorcio, .bonificacionEnElITPAJD,
   .bonificacionEnElIAE, .bonificacionEnLosTributosLocales]

theorem los_beneficios_maximos_son_cinco : beneficiosMaximosDelPrograma.length = 5 := by decide

/-- [LMec 27.3, primero] Porcentaje de la deducción por propaganda y publicidad: 15 %. -/
def tipoDeLaDeduccionPorPropaganda : PuntosBasicos := 1500

/-- [LMec 27.3, primero] Límite de la deducción: el 90 % de las donaciones efectuadas al consorcio. -/
def limiteSobreLasDonacionesAlConsorcio : PuntosBasicos := 9000

/-- [LMec 27.3, tercero a quinto] Bonificación de los beneficios locales y del Impuesto sobre
Transmisiones Patrimoniales: 95 %. -/
def bonificacionDelPrograma : PuntosBasicos := 9500

/-- [LMec 27.3, sexto] En los programas de apoyo no se aplica el primer párrafo del apartado 2 del
artículo 9 de la Ley reguladora de las Haciendas Locales. -/
def SeAplicaElPrimerParrafoDelArticulo9_2EnLosProgramas : Bool := false

/-- [LMec 27.3, primero] Base de la deducción: el importe total del gasto cuando el contenido del
soporte publicitario se refiere de modo esencial a la divulgación del acontecimiento y el 25 % del
gasto en caso contrario. -/
def baseDeLaDeduccionPorPropaganda (gasto : Centimos) (contenidoEsencialALaDivulgacion : Bool) :
    Centimos :=
  if contenidoEsencialALaDivulgacion then gasto else gasto / 4

example : baseDeLaDeduccionPorPropaganda (euros 10000) true = euros 10000 := by decide
example : baseDeLaDeduccionPorPropaganda (euros 10000) false = euros 2500 := by decide

/-- [LMec 27.3, primero] Deducción por propaganda y publicidad: el 15 % de la base, sin exceder del
90 % de las donaciones efectuadas al consorcio. -/
def deduccionPorPropaganda (gasto donaciones : Centimos) (contenidoEsencial : Bool) : Centimos :=
  min
    (aplicarPuntosBasicos (baseDeLaDeduccionPorPropaganda gasto contenidoEsencial)
      tipoDeLaDeduccionPorPropaganda)
    (aplicarPuntosBasicos donaciones limiteSobreLasDonacionesAlConsorcio)

example : deduccionPorPropaganda (euros 10000) (euros 10000) true = euros 1500 := by decide
example : deduccionPorPropaganda (euros 10000) (euros 1000) true = euros 900 := by decide
example : deduccionPorPropaganda (euros 10000) (euros 1000) false = euros 375 := by decide

/-- [LMec 27.3, primero] La deducción por propaganda no supera el 90 % de las donaciones al
consorcio. -/
theorem la_deduccion_por_propaganda_no_supera_el_noventa_por_ciento (gasto donaciones : Centimos)
    (contenidoEsencial : Bool) :
    deduccionPorPropaganda gasto donaciones contenidoEsencial ≤
      aplicarPuntosBasicos donaciones limiteSobreLasDonacionesAlConsorcio :=
  Nat.min_le_right _ _

/-- [LMec 27.3, segundo] Las donaciones al consorcio se deducen con los artículos 19, 20 y 21
elevados en cinco puntos, como en el mecenazgo prioritario. -/
def tipoDelProgramaDeApoyo (tipo : PuntosBasicos) : PuntosBasicos :=
  tipo + elevacionMaximaDeLasActividadesPrioritarias

example : tipoDelProgramaDeApoyo tipoGeneralEnElIS = 4500 := by decide
example : tipoDelProgramaDeApoyo tipoDelResto = 4500 := by decide

/-- [LMec 27.4] La Administración tributaria comprueba la concurrencia de los requisitos y practica, en
su caso, la regularización que proceda. -/
def LaAdministracionCompruebaLosRequisitos : Bool := true

/-- [LMec 27.5] El procedimiento de aplicación de los beneficios se establece reglamentariamente. -/
def ElProcedimientoEsReglamentario : Bool := true

/-! ## Disposiciones adicionales -/

/-- [LMec DA1.1] Las ayudas públicas a la conservación o rehabilitación de bienes del Patrimonio
Histórico se imputan por cuartas partes en el período impositivo en que se obtienen y en los tres
siguientes. -/
def cuartasPartesDeLaAyuda (ayuda : Centimos) : Centimos :=
  ayuda / 4

/-- [LMec DA1.1] Períodos de imputación de la ayuda: el de obtención (0) y los tres siguientes. -/
def periodosDeImputacionDeLaAyuda : List Nat := [0, 1, 2, 3]

theorem las_ayudas_se_imputan_en_cuatro_periodos : periodosDeImputacionDeLaAyuda.length = 4 := by
  decide

example : cuartasPartesDeLaAyuda (euros 8000) = euros 2000 := by decide

/-- [LMec DA1.2] Deducción del 10 % de las cantidades donadas a fundaciones legalmente reconocidas que
rindan cuentas al protectorado y a asociaciones declaradas de utilidad pública no comprendidas en el
artículo 19 de esta ley. -/
def tipoResidualDeDonativos : PuntosBasicos := 1000

/-- [LMec DA1.2] Deducción residual del 10 % de las cantidades donadas a las entidades no comprendidas
en el artículo 19. -/
def deduccionResidual (cantidadesDonadas : Centimos) : Centimos :=
  aplicarPuntosBasicos cantidadesDonadas tipoResidualDeDonativos

example : deduccionResidual (euros 1000) = euros 100 := by decide
example : deduccionResidual 0 = 0 := by decide

/-- [LMec DA2.3] Las entidades a las que se aplica el régimen de esta ley tributan al 10 %. -/
def tipoDeLasEntidadesDelRegimen : PuntosBasicos := 1000

/-- [LMec DA2.3] El tipo que la disposición adicional fija en la Ley del Impuesto sobre Sociedades
coincide con el del artículo 10 de esta ley. -/
theorem el_tipo_de_la_disposicion_coincide_con_el_del_articulo_10 :
    tipoDeLasEntidadesDelRegimen = tipoImpositivo := rfl

/-- [LMec DA2.7] La contabilidad de las entidades del régimen debe permitir identificar los ingresos y
gastos de las rentas y explotaciones económicas no exentas. -/
def LaContabilidadIdentificaRentasYExplotacionesNoExentas : Bool := true

/-- [LMec DA2.7] La obligación contable de la disposición adicional es la del artículo 11: las dos
exigen identificar los ingresos y gastos de lo no exento. -/
theorem la_contabilidad_separada_es_la_del_articulo_11 :
    LaContabilidadIdentificaRentasYExplotacionesNoExentas =
      ContabilidadPermiteIdentificarLoNoExento true := rfl

/-- [LMec DA3] Las entidades del artículo 2 que se acojan al régimen fiscal especial del artículo 14
están exentas del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados, y a la
autoliquidación se acompaña la documentación que acredite el derecho a la exención. -/
def ExentoEnElITPAJD (esEntidadDelArticulo2 optaPorElRegimen documentaLaExencion : Bool) : Bool :=
  esEntidadDelArticulo2 && optaPorElRegimen && documentaLaExencion

example : ExentoEnElITPAJD true true true = true := by decide
example : ExentoEnElITPAJD true false true = false := by decide
example : ExentoEnElITPAJD true true false = false := by decide

/-- [LMec DA3] La exención del Impuesto sobre Transmisiones Patrimoniales exige haber ejercido la
opción por el régimen fiscal especial. -/
theorem sin_opcion_no_hay_exencion_del_itpajd (documenta : Bool) :
    ExentoEnElITPAJD true false documenta = false := by
  simp [ExentoEnElITPAJD]

/-- [LMec DA4] El régimen de los bienes del Patrimonio Histórico Español se aplica a los bienes
culturales declarados o inscritos por las Comunidades Autónomas, y su valoración la realizan sus
órganos competentes. -/
structure BienCulturalAutonomico where
  /-- Declarado o inscrito por la Comunidad Autónoma conforme a su normativa. -/
  declaradoOInscritoPorLaComunidad : Bool := true
  /-- Valoración efectuada por el órgano competente de la Comunidad Autónoma. -/
  valoradoPorSuOrganoCompetente : Bool := true
  deriving Repr, DecidableEq

/-- [LMec DA4] El régimen del patrimonio histórico alcanza al bien cultural autonómico declarado o
inscrito y valorado por su órgano competente. -/
def BienCulturalAutonomico.TieneElRegimen (b : BienCulturalAutonomico) : Bool :=
  b.declaradoOInscritoPorLaComunidad && b.valoradoPorSuOrganoCompetente

example : BienCulturalAutonomico.TieneElRegimen {} = true := by decide
example : BienCulturalAutonomico.TieneElRegimen { valoradoPorSuOrganoCompetente := false } = false :=
  by decide

/-- [LMec DA5] La comercialización por la Organización Nacional de Ciegos Españoles de cualquier tipo
de juego autorizado por el Gobierno es explotación económica exenta del artículo 7. -/
def EsExplotacionExentaElJuegoDeLaONCE (juegoAutorizadoPorElGobierno : Bool) : Bool :=
  juegoAutorizadoPorElGobierno

example : EsExplotacionExentaElJuegoDeLaONCE true = true := by decide
example : EsExplotacionExentaElJuegoDeLaONCE false = false := by decide

/-- [LMec DA8] La fundación propia de una entidad religiosa puede optar por el régimen de los
artículos 5 a 25 si presenta la certificación de su inscripción en el Registro de Entidades Religiosas
y cumple el número 5.º del artículo 3. -/
structure FundacionReligiosa where
  /-- Certificación de la inscripción en el Registro de Entidades Religiosas. -/
  certificaLaInscripcionEnElRegistroDeEntidadesReligiosas : Bool := true
  /-- Cumple la gratuidad de los cargos del número 5.º del artículo 3. -/
  cumpleLaGratuidadDeLosCargos : Bool := true
  deriving Repr, DecidableEq

/-- [LMec DA8] La fundación religiosa reúne las dos condiciones de la opción. -/
def FundacionReligiosa.PuedeOptar (f : FundacionReligiosa) : Bool :=
  f.certificaLaInscripcionEnElRegistroDeEntidadesReligiosas && f.cumpleLaGratuidadDeLosCargos

example : FundacionReligiosa.PuedeOptar {} = true := by decide
example : FundacionReligiosa.PuedeOptar
    { certificaLaInscripcionEnElRegistroDeEntidadesReligiosas := false } = false := by decide
example : FundacionReligiosa.PuedeOptar { cumpleLaGratuidadDeLosCargos := false } = false := by decide

/-- [LMec DA8] Sin la certificación del Registro de Entidades Religiosas la fundación no puede optar
por el régimen de los artículos 5 a 25. -/
theorem la_fundacion_religiosa_exige_la_certificacion (f : FundacionReligiosa)
    (h : f.certificaLaInscripcionEnElRegistroDeEntidadesReligiosas = false) :
    f.PuedeOptar = false := by
  simp [FundacionReligiosa.PuedeOptar, h]

/-- [LMec DA9.1] [LMec DA9.3] La Iglesia Católica y las iglesias, confesiones y comunidades religiosas
con acuerdos de cooperación reciben el régimen del Título II y son entidades beneficiarias del
mecenazgo. -/
theorem la_iglesia_catolica_recibe_los_dos_regimenes :
    BeneficiarioPorDisposicion.iglesiaCatolicaYOtrasConfesiones.Regimen = ⟨true, true⟩ := rfl

/-- [LMec DA9.2] Las asociaciones y entidades religiosas de los acuerdos de cooperación gozan del
régimen si cumplen los requisitos que la ley exige a las entidades sin fines lucrativos. -/
def LasEntidadesReligiosasTienenElRegimen (cumplenLosRequisitosDelArticulo3 : Bool) : Bool :=
  cumplenLosRequisitosDelArticulo3

/-- [LMec DA10] Las exenciones del artículo 15 se aplican al Instituto de España y a las Reales
Academias integradas en él y a las instituciones análogas de las Comunidades Autónomas con lengua
oficial propia. -/
def TieneLasExencionesDelArticulo15 (esInstitutoOAcademiaAnaloga : Bool) : Bool :=
  esInstitutoOAcademiaAnaloga

example : TieneLasExencionesDelArticulo15 true = true := by decide
example : TieneLasExencionesDelArticulo15 false = false := by decide

/-- [LMec DA12.2] Están exentas las rentas de las entidades deportivas que procedan de la celebración,
retransmisión o difusión de las competiciones en las que participen las selecciones nacionales o
autonómicas, cuando la organización sea de su exclusiva competencia. -/
def ExentaLaRentaDeLasCompeticiones (esDeportiva organizacionDeSuExclusivaCompetencia : Bool) : Bool :=
  esDeportiva && organizacionDeSuExclusivaCompetencia

example : ExentaLaRentaDeLasCompeticiones true true = true := by decide
example : ExentaLaRentaDeLasCompeticiones true false = false := by decide
example : ExentaLaRentaDeLasCompeticiones false true = false := by decide

/-- [LMec DA12.2] La exención de las competiciones exige que la organización sea de la exclusiva
competencia de la entidad. -/
theorem sin_competencia_exclusiva_no_hay_exencion :
    ExentaLaRentaDeLasCompeticiones true false = false := rfl

/-- [LMec DA14] Plazo para formular consultas vinculantes desde la entrada en vigor: seis meses. -/
def mesesDeLasConsultasVinculantes : Nat := 6

/-- [LMec DA14] La consulta se plantea dentro de los seis meses siguientes a la entrada en vigor. -/
def ConsultaEnPlazo (meses : Nat) : Bool :=
  decide (meses ≤ mesesDeLasConsultasVinculantes)

/-- [LMec DA14] Quién puede plantear las consultas: las federaciones y asociaciones de entidades, las
federaciones deportivas y las conferencias, comisiones y secretarías que representan a las entidades
religiosas. -/
inductive Consultante where
  /-- Federaciones y asociaciones de las entidades del artículo 2. -/
  | federacionesYAsociacionesDeEntidades
  /-- Federaciones deportivas españolas. -/
  | federacionesDeportivas
  /-- Conferencias, comisiones y secretarías que representan a las entidades religiosas. -/
  | conferenciasYComisionesReligiosas
  deriving Repr, DecidableEq

/-- [LMec DA14] Los tres legitimados para plantear las consultas. -/
def consultantesLegitimados : List Consultante :=
  [.federacionesYAsociacionesDeEntidades, .federacionesDeportivas,
   .conferenciasYComisionesReligiosas]

theorem los_consultantes_son_tres : consultantesLegitimados.length = 3 := by decide

example : ConsultaEnPlazo 6 = true := by decide
example : ConsultaEnPlazo 7 = false := by decide

/-- [LMec DA14] Pasados los seis meses ya no cabe plantear la consulta vinculante. -/
theorem fuera_del_plazo_no_hay_consulta (meses : Nat) (h : 6 < meses) :
    ConsultaEnPlazo meses = false := by
  unfold ConsultaEnPlazo mesesDeLasConsultasVinculantes
  exact decide_eq_false (by omega)

/-- [LMec DA16] No se aplica lo dispuesto en el primer párrafo del apartado 2 del artículo 9 de la Ley
reguladora de las Haciendas Locales. -/
def SeAplicaElApartado2DelArticulo9DeLaLeyDeHaciendasLocales : Bool := false

/-- [LMec DA17] Las remisiones al Título II de la Ley 30/1994 se entienden hechas a los preceptos de
esta ley. -/
def RemisionALaDerogadaLey30_1994 (remiteAlTituloII : Bool) : Bool :=
  remiteAlTituloII

/-- [LMec DA17] La remisión a la Ley 30/1994 se reconduce a esta ley, de modo que la referencia antigua
sigue produciendo efectos en los preceptos nuevos. -/
theorem la_remision_a_la_ley_30_1994_se_entiende_a_esta_ley :
    RemisionALaDerogadaLey30_1994 true = true := rfl

/-! ## Disposiciones transitorias, derogatoria y finales -/

/-- [LMec DT1] Las exenciones concedidas al amparo de la Ley 30/1994 mantienen su vigencia durante dos
años desde la entrada en vigor de esta ley. -/
def aniosDeVigenciaDeLasExencionesAnteriores : Nat := 2

/-- [LMec DT1] La exención anterior sigue vigente mientras no pasen los dos años. -/
def ExencionAnteriorVigente (anios : Nat) : Bool :=
  decide (anios ≤ aniosDeVigenciaDeLasExencionesAnteriores)

example : ExencionAnteriorVigente 2 = true := by decide
example : ExencionAnteriorVigente 3 = false := by decide

/-- [LMec DT2] Plazo de un año para que los administradores de sociedades mercantiles cumplan el
requisito del artículo 3.5.º. -/
def mesesParaLosAdministradores : Nat := 12

/-- [LMec DT3] Plazo de dos años para adaptar los estatutos al requisito del artículo 3.6.º. -/
def aniosParaAdaptarLosEstatutos : Nat := 2

/-- [LMec DT2] [LMec DT3] El plazo de adaptación de los estatutos es mayor que el de los
administradores. -/
theorem la_adaptacion_de_estatutos_tiene_mas_plazo :
    mesesParaLosAdministradores < aniosParaAdaptarLosEstatutos * 12 := by decide

/-- [LMec DT4] Porcentajes de la deducción del artículo 19 durante el período impositivo 2015: 50 %
hasta 150 euros, 27,5 % del resto y 32,5 % con fidelización. -/
def tramoInicialDe2015 : Centimos := euros 150

/-- [LMec DT4] Porcentaje del primer tramo en 2015: 50 %. -/
def tipoDelTramoInicialDe2015 : PuntosBasicos := 5000

/-- [LMec DT4] Porcentaje del resto en 2015: 27,5 %. -/
def tipoDelRestoDe2015 : PuntosBasicos := 2750

/-- [LMec DT4] Porcentaje del resto con fidelización en 2015: 32,5 %. -/
def tipoDelRestoConFidelizacionDe2015 : PuntosBasicos := 3250

/-- [LMec DT4] Porcentaje del artículo 20 con fidelización en 2015: 37,5 %. -/
def tipoFidelizadoEnElISDe2015 : PuntosBasicos := 3750

/-- [LMec DT4] Deducción del artículo 19 en el período impositivo 2015, con la escala y los porcentajes
de la disposición transitoria. -/
def deduccionIRPFDe2015 (base : Centimos) (fidelizada : Bool) : Centimos :=
  aplicarPuntosBasicos (min base tramoInicialDe2015) tipoDelTramoInicialDe2015 +
    aplicarPuntosBasicos (base - min base tramoInicialDe2015)
      (if fidelizada then tipoDelRestoConFidelizacionDe2015 else tipoDelRestoDe2015)

example : deduccionIRPFDe2015 (euros 150) false = euros 75 := by decide
example : deduccionIRPFDe2015 (euros 1000) false = euros 75 + euros 233 + 75 := by decide
example : deduccionIRPFDe2015 (euros 1000) true = euros 75 + euros 276 + 25 := by decide

/-- [LMec DT4] Los porcentajes de 2015 son inferiores a los vigentes: el 50 % del primer tramo es menor
que el 80 % del artículo 19. -/
theorem los_porcentajes_de_2015_son_menores :
    tipoDelTramoInicialDe2015 < tipoDelTramoInicial ∧
      tipoDelRestoDe2015 < tipoDelResto ∧
        tipoFidelizadoEnElISDe2015 < tipoFidelizadoEnElIS := by decide

/-- [LMec DD] Preceptos de la Ley 30/1994 que quedan derogados: el Título II y las disposiciones
adicionales cuarta a séptima, novena a duodécima y decimoquinta y decimosexta. -/
inductive PreceptoDerogado where
  /-- Título II de la Ley 30/1994. -/
  | tituloII
  /-- Disposiciones adicionales cuarta a séptima. -/
  | adicionalesCuartaASeptima
  /-- Disposiciones adicionales novena a duodécima. -/
  | adicionalesNovenaADuodecima
  /-- Disposiciones adicionales decimoquinta y decimosexta. -/
  | adicionalesDecimoquintaYDecimosexta
  deriving Repr, DecidableEq

/-- [LMec DD] Lo que se deroga de la Ley 30/1994 junto con las disposiciones que se opongan a esta
ley. -/
def preceptosDerogadosDeLaLey30_1994 : List PreceptoDerogado :=
  [.tituloII, .adicionalesCuartaASeptima, .adicionalesNovenaADuodecima,
   .adicionalesDecimoquintaYDecimosexta]

theorem los_preceptos_derogados_son_cuatro : preceptosDerogadosDeLaLey30_1994.length = 4 := by decide

/-- [LMec DF1] Conceptos que la Ley de Presupuestos Generales del Estado puede modificar, conforme al
artículo 134.7 de la Constitución. -/
inductive ConceptoModificable where
  /-- [LMec DF1.a)] El tipo de gravamen de las entidades sin fines lucrativos. -/
  | tipoDeGravamen
  /-- [LMec DF1.b)] Los porcentajes de deducción y los límites cuantitativos. -/
  | porcentajesYLimites
  /-- [LMec DF1.c)] Los acontecimientos de excepcional interés público y los extremos del artículo
  27.2. -/
  | acontecimientosDeExcepcionalInteresPublico
  deriving Repr, DecidableEq

/-- [LMec DF1] Los tres conceptos que la Ley de Presupuestos puede tocar. -/
def conceptosModificablesPorLaLeyDePresupuestos : List ConceptoModificable :=
  [.tipoDeGravamen, .porcentajesYLimites, .acontecimientosDeExcepcionalInteresPublico]

theorem los_conceptos_modificables_son_tres :
    conceptosModificablesPorLaLeyDePresupuestos.length = 3 := by decide

/-- [LMec DF1] La habilitación se hace conforme al artículo 134.7 de la Constitución, que permite a la
Ley de Presupuestos modificar tributos cuando una ley sustantiva lo prevé. -/
def LaHabilitacionSeHaceConformeAlArticulo134_7 : Bool := true

/-- [LMec DF3] La ley entró en vigor el día siguiente al de su publicación en el Boletín Oficial del
Estado, el 25 de diciembre de 2002. -/
def diasHastaLaEntradaEnVigor : Nat := 1

/-- [LMec DF3] Los efectos en el Impuesto sobre Sociedades, el Impuesto sobre Bienes Inmuebles y el
Impuesto sobre Actividades Económicas se producen solo en los períodos impositivos que se inicien a
partir de la entrada en vigor. -/
def SurteEfectosEnLosPeriodosQueSeInicienDespues (_impuesto : TributoLocal) : Bool := true

/-- [LMec DF3] Las disposiciones de los tributos locales surten efectos desde los períodos que se
inicien a partir de la entrada en vigor, de modo que los iniciados antes se rigen por la ley
anterior. -/
theorem los_tributos_locales_surten_efectos_despues :
    [TributoLocal.bienesInmuebles, .actividadesEconomicas].all
      SurteEfectosEnLosPeriodosQueSeInicienDespues = true := by decide
end LeyEspanola.OtrosTributos.Mecenazgo
