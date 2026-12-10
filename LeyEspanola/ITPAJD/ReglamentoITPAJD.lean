import LeyEspanola.Nucleo.Calendario
import LeyEspanola.ITPAJD.Tipos
import LeyEspanola.ITPAJD.TransmisionesYActosJuridicos

/-!
# Reglamento del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Real Decreto 828/1995, de 29 de mayo, por el que se aprueba el Reglamento del Impuesto sobre Transmisiones
Patrimoniales y Actos Jurídicos Documentados (`BOE-A-1995-15071`), texto consolidado de
`fuentes/es/BOE-A-1995-15071.md` (BOE de 22/06/1995, última reforma publicada el 09/11/2018, fuente del BOE
actualizada a 18/12/2025). Desarrolla el texto refundido que formaliza
`LeyEspanola/ITPAJD/TransmisionesYActosJuridicos.lean` (`BOE-A-1993-25359`): las definiciones que el
Reglamento repite palabra por palabra se reutilizan de allí en vez de duplicarse, y sólo se formaliza lo que
el Reglamento añade o concreta.

Se formaliza:
* las tres modalidades y las dos reglas de incompatibilidad del art. 1: nunca un mismo acto se liquida a la vez
  por transmisiones patrimoniales onerosas y por operaciones societarias ([RITPAJD 1.2]) y el gravamen del
  soporte documental por actos jurídicos documentados sólo es incompatible con el del acto cuando una norma
  expresa lo declara ([RITPAJD 1.3]), con la cuota gradual del art. 72 como norma expresa ([RITPAJD 72]) y la
  regla de que el soporte añade un derecho aparte a los de las convenciones ([RITPAJD 4.2]);
* la calificación por la verdadera naturaleza jurídica ([RITPAJD 2.1], con la remisión a [LITPAJD 2.1]), la
  reserva de dominio como condición resolutoria del impago ([RITPAJD 2.3]) y la condición de las licencias
  ([RITPAJD 2.4]); la calificación de bienes: instalaciones permanentes y buques amarrados ([RITPAJD 3]);
* las concesiones administrativas: los actos y negocios administrativos equiparados ([RITPAJD 15]), la puerta del
  hecho imponible con su excepción de puertos y aeropuertos ([RITPAJD 10.1.B]), el tipo del 4 por 100 de la
  constitución frente al de la transmisión de los derechos del concesionario ([RITPAJD 10.3]) y
  la cascada de valoración del art. 43 —cantidad o canon, Fondo de Reversión, 2 por 100 por año de duración de
  los activos afectos con mínimo del 10 por 100 y sin exceder de su valor, valor señalado por la Administración
  y valor declarado— ([RITPAJD 43.1], [RITPAJD 43.2]);
* los arrendamientos: la base por todo el período, los seis años si no consta la duración y el mínimo de tres
  años de las fincas urbanas con prórroga forzosa ([RITPAJD 48]), la no sujeción de las prórrogas forzosas y la
  liquidación de las convencionales por el art. 10.2 ([RITPAJD 48], [RITPAJD 10.2]) y la cuota por la escala
  supletoria del art. 12.1 de la LITPAJD, porque la tarifa del art. 52 está derogada sin texto residual
  ([RITPAJD 48], [LITPAJD 12.1]);
* los derechos reales de garantía: la garantía simultánea o prevista que tributa sólo por préstamo
  ([RITPAJD 25.1]), las cuentas de crédito, el reconocimiento de deuda y el depósito retribuido como préstamos
  personales ([RITPAJD 25.2]) y la valoración por el capital garantizado con un máximo de cinco años de
  intereses y, si no consta, capital más tres años ([RITPAJD 44]); los demás derechos reales por el mayor del
  valor pactado y la capitalización al interés básico ([RITPAJD 45]) y las pensiones capitalizadas y valoradas
  con las reglas del usufructo ([RITPAJD 49]);
* los excesos de adjudicación declarados, con las excepciones del Código Civil y del Derecho Foral
  ([RITPAJD 11.1.B]) y los que resultan de la disolución del matrimonio con adjudicación de la vivienda habitual
  ([RITPAJD 32.3]); y los excesos comprobados en las sucesiones, con el umbral del 50 por 100 medido sobre el
  exceso y la salvedad de los valores del Impuesto sobre el Patrimonio ([RITPAJD 11.2]);
* la disolución de comunidades de bienes: la gravada en su constitución, que se liquida como disolución de
  sociedades ([RITPAJD 61.1]), y la proporcionada con las cuotas, que sólo tributa, en su caso, por actos
  jurídicos documentados y no por transmisiones patrimoniales onerosas aunque la comunidad haya explotado los
  bienes ([RITPAJD 61.2]), con la convención de comunidad que nace de la adquisición proindiviso
  con finalidad empresarial ([RITPAJD 60]);
* la condición resolutoria del precio aplazado en las transmisiones empresariales de inmuebles, que no tributa por
  transmisiones patrimoniales ([RITPAJD 12.2]) y que vuelve a tributar si la transmisión queda exenta en el IVA y
  el gravamen depende de la naturaleza del constituyente ([RITPAJD 12.3]);
* la incompatibilidad con el Impuesto sobre el Valor Añadido y la coordinación con los actos jurídicos
  documentados: la tipicidad y la no sujeción por IVA ([RITPAJD 31.1], [RITPAJD 31.2]), la liquidación por IVA de las transmisiones
  empresariales de inmuebles y la renuncia a la exención ([RITPAJD 33.1]), la subsistencia de las obligaciones
  por IVA y la devolución de los ingresos indebidos ([RITPAJD 33.2], [RITPAJD 33.3]), la compatibilidad de la no
  sujeción en transmisiones con la cuota gradual ([RITPAJD 73]) y la sujeción de las primeras copias de préstamos
  ([RITPAJD 74]);
* el plazo de presentación de treinta días hábiles, con el inicio en la firmeza de los documentos judiciales
  ([RITPAJD 102.1]), la falta de interrupción por el litigio y la suspensión de la autoliquidación
  ([RITPAJD 102.2], [RITPAJD 102.3]), la inactividad de seis meses ([RITPAJD 102.4]), la interrupción de la
  prescripción ([RITPAJD 102.5]) y la autoliquidación mensual del art. 102 bis;
* la comprobación de valores: la prevalencia del valor declarado mayor ([RITPAJD 91.3]), la notificación separada
  a los transmitentes ([RITPAJD 91.2]), el efecto sobre el Impuesto sobre el Patrimonio ([RITPAJD 91.4]) y la
  tasación pericial contradictoria con sus plazos, su límite del 10 por 100 y 120.202,42 euros, la prohibición de
  bajar del valor declarado y la imputación de los honorarios del tercer perito ([RITPAJD 120], [RITPAJD 121]);
* el cierre registral, la justificación del pago, la exención o la no sujeción para inscribir ([RITPAJD 122.1],
  [RITPAJD 123]) y la caducidad a los cinco años de la nota marginal de afección ([RITPAJD 122.4]).

No formalizado (con el motivo):
* [RITPAJD 5], [RITPAJD 6], [RITPAJD 7], [RITPAJD 8] y [RITPAJD 9] no formalizados: la afección de los bienes y
  el ámbito territorial reproducen los arts. 5 y 6 de la LITPAJD, ya formalizados, y el resto remite a la
  residencia del IRPF y del Impuesto sobre Sociedades y a los tribunales competentes, que son hechos externos.
* [RITPAJD 10.1.A)] no formalizado: reproduce la letra A) del art. 7.1 de la LITPAJD —las transmisiones onerosas
  por actos «inter vivos» de toda clase de bienes y derechos que integren el patrimonio de las personas físicas o
  jurídicas—, ya formalizada en `TransmisionesYActosJuridicos`. La letra B) del mismo apartado se cita en el tipo de
  la constitución de la concesión, con la excepción de los puertos y aeropuertos y con la divergencia de las
  infraestructuras ferroviarias que el texto del Reglamento no recoge.
* [RITPAJD 11.1.A], [RITPAJD 11.1.C], [RITPAJD 11.1.D], [RITPAJD 13], [RITPAJD 16] a [RITPAJD 20],
  [RITPAJD 22] a [RITPAJD 24] y [RITPAJD 26] a [RITPAJD 30] no formalizados: reproducen los arts. 7.2.A), 7.2.C),
  7.2.D), 16, 17, 14.1 a 14.3 y 15.2 de la LITPAJD, ya formalizados en `TransmisionesYActosJuridicos`, sin añadir
  regla propia; el art. 21 está derogado.
* [RITPAJD 34], [RITPAJD 35] y [RITPAJD 36] no formalizados: reproducen los arts. 8 y 9 de la LITPAJD sobre
  sujeto pasivo y responsables subsidiarios.
* [RITPAJD 37], [RITPAJD 38], [RITPAJD 40], [RITPAJD 41], [RITPAJD 42], [RITPAJD 46] y [RITPAJD 50] no
  formalizados: reproducen el art. 10 de la LITPAJD y las reglas del usufructo, la consolidación del dominio, el
  retracto y las demás bases especiales ya formalizadas; el interés básico del Banco de España y el salario mínimo
  interprofesional se reciben como importes, no se calculan.
* [RITPAJD 47] no formalizado: desarrolla la transmisión de créditos con una liquidación provisional sobre el valor
  declarado en diez días y una definitiva al conocerse el valor de los bienes, sin alterar la base del art. 17 de la
  LITPAJD.
* [RITPAJD 51] no formalizado: fija los tipos del 6, 4 y 1 por 100, que reproduce el art. 11 de la LITPAJD ya
  formalizado.
* [RITPAJD 52] y [RITPAJD 53] no formalizados: están derogados sin texto residual por la disposición derogatoria
  única del Real Decreto 1075/2017, así que el art. 52 no contiene ya remisión alguna que formalizar y la cuota de
  los arrendamientos se rige directamente por la escala del art. 12.1 de la LITPAJD, que se formaliza en
  `TransmisionesYActosJuridicos` y se reutiliza aquí.
* [RITPAJD 54] a [RITPAJD 65] no formalizados: reproducen los arts. 19 a 26 de la LITPAJD sobre operaciones
  societarias; la disolución de comunidades del art. 61 sí se formaliza porque añade la regla de la comunidad no
  gravada.
* [RITPAJD 66] a [RITPAJD 71], [RITPAJD 75] a [RITPAJD 87] no formalizados: reproducen los arts. 27 a 44 de la
  LITPAJD sobre documentos notariales, mercantiles y administrativos y sus cuotas fijas.
* [RITPAJD 88], [RITPAJD 89] y [RITPAJD 90] no formalizados: la lista de beneficios fiscales reproduce la del
  art. 45 de la LITPAJD, ya formalizada como lista cerrada de supuestos.
* [RITPAJD 92], [RITPAJD 93], [RITPAJD 94], [RITPAJD 95] y [RITPAJD 96] no formalizados: el devengo, la
  prescripción, las devoluciones y el régimen sancionador reproducen los arts. 49, 50 y 57 de la LITPAJD y
  remiten a la Ley 58/2003 General Tributaria, sin regla propia comprobable.
* [RITPAJD 97], [RITPAJD 98], [RITPAJD 99], [RITPAJD 100], [RITPAJD 101] y [RITPAJD 103] a [RITPAJD 119] no
  formalizados: son reglas de competencia, de presentación de documentos, de tramitación y de procedimiento (efectos
  timbrados y derecho de adquisición) que no fijan una regla de derecho tributario sustantivo comprobable; el deber de
  presentación del art. 98.1 se agota en el plazo del art. 102, que sí se formaliza, y los plazos de quince días de la
  tasación pericial y del art. 120.2 se formalizan como constantes.
* Las disposiciones adicionales y transitorias no formalizadas: son normas de Derecho transitorio y de organización
  (empleo obligatorio de efectos timbrados, delegación de funciones, pérdida de efecto de exenciones y actuación de las
  oficinas liquidadoras).

Reformas que el texto consolidado incorpora y que el modelo recoge:
* el Real Decreto 1075/2017, de 29 de diciembre, deroga los arts. 21, 52, 53, 57, 59 y 100, el apartado 1.b) del
  art. 43, el apartado 5 del art. 91 y el párrafo segundo del art. 68, y añade el art. 102 bis: por eso el art. 52
  no fija ya la escala de los arrendamientos y la que se aplica es la supletoria del art. 12.1 de la LITPAJD.
* el art. 43.2.c) remite a «los medios del artículo 52 de la Ley General Tributaria», hoy art. 57 de la
  Ley 58/2003: la remisión se modela como el derecho de la Administración a comprobar el valor declarado.

Simplificaciones:
* Los importes van en céntimos y los porcentajes en puntos básicos, como en `LeyEspanola.ITPAJD.Tipos`, con
  truncamiento al céntimo.
  Caso: el 2 por 100 de 1.000.000 € son 20.000 € exactos, pero el 2 por 100 de 99 € son 1,98 € y no 2 €.
  Fuente: RITPAJD arts. 43.2.a) y 51 (BOE-A-1995-15071), que no fijan regla de redondeo.
* Los 2.000.000 de pesetas del art. 121.4.ª se toman como 120.202,42 €, es decir 12.020.242 céntimos, que es la
  equivalencia legal al euro, y el interés básico del Banco de España y el salario mínimo interprofesional se
  reciben ya calculados como importes o como puntos básicos, porque el Reglamento los toma de normas y
  publicaciones ajenas y no fija su cuantía.
  Caso: una tasación del perito de la Administración de 100.000 € y otra del interesado de 92.000 € están dentro
  del límite del 10 por 100 y sirve la del interesado; con 111.000 € frente a 100.000 € el límite ya se pasa.
  Fuente: RITPAJD art. 121.4.ª (BOE-A-1995-15071); Ley 46/1998, sobre introducción del euro, que fija el tipo de
  conversión de 166,386 pesetas por euro.
* La «debida proporción» de las adjudicaciones con las cuotas de titularidad del art. 61.2 y la «naturaleza de
  las obligaciones impuestas al concesionario» del art. 43.1 se reciben como hechos ya calificados (`Bool`),
  porque el Reglamento no da la cifra ni el criterio de calificación.
  Caso: dos comuneros al 50 por 100 que se adjudican cada uno su mitad guardan la proporción; si uno recibe el
  60 por 100, el exceso se liquida por transmisiones patrimoniales onerosas.
  Fuente: RITPAJD arts. 61.2 y 43.1 (BOE-A-1995-15071).
* Las cuantías de las escalas supletorias de los arrendamientos y de la transmisión de valores se reciben como
  parámetros: el modelo formaliza la escala del art. 12.1 de la LITPAJD y la comunidad autónoma puede sustituirla.
  Caso: la cuota de un arrendamiento de 6.000 € de base es de 30,77 € con la escala supletoria y la que fije la
  comunidad autónoma si ha aprobado la suya.
  Fuente: RITPAJD art. 48 (BOE-A-1995-15071); LITPAJD arts. 11.1 y 12.1 (BOE-A-1993-25359).
* Los tipos de gravamen que el modelo aplica son los supletorios del Estado —el 6, el 4 y el 1 por 100 del art. 51.1
  y el 4 por 100 de la constitución de la concesión del art. 10.3—, que las comunidades autónomas pueden sustituir; a
  diferencia de las escalas, los tipos no se reciben como parámetro, sino como las constantes supletorias que fija el
  Reglamento.
  Caso: una compraventa de inmueble entre particulares tributa al 6 por 100 supletorio, y la comunidad autónoma que
  haya aprobado el 7 por 100 liquida ese 7 por 100, que el modelo no representa.
  Fuente: RITPAJD arts. 10.3 y 51.1 (BOE-A-1995-15071); LITPAJD arts. 11.1 y 12.1 (BOE-A-1993-25359).

Interpretación: el art. 1.3 hace de la compatibilidad la regla y de la incompatibilidad la excepción, de modo que
el silencio de las normas del impuesto se resuelve a favor de que el documento tribute además por actos jurídicos
documentados.
Caso: una escritura de compraventa de un inmueble sujeta a transmisiones patrimoniales onerosas no soporta la
cuota gradual del 0,50 por 100 del art. 72, porque el propio art. 72 excluye los actos sujetos a los conceptos
1.º y 2.º del art. 1.1; una escritura de obra nueva, que no está sujeta a ellos, sí la soporta.
Fuente: RITPAJD arts. 1.3, 72 y 74 (BOE-A-1995-15071).

Laguna: el art. 1.2 prohíbe liquidar un mismo acto por transmisiones patrimoniales onerosas y por operaciones
societarias, pero no dice cuál de los dos conceptos cede cuando el acto encaja en los dos; el modelo no elige por
su cuenta y sólo comprueba que la doble liquidación es inválida. La respuesta práctica la da el art. 2.1, que
manda estar a la verdadera naturaleza jurídica del acto.
Caso: una aportación de un inmueble a una sociedad que las partes documentan como compraventa se liquida por la
naturaleza real, no por la denominación.
Fuente: RITPAJD arts. 1.2 y 2.1 (BOE-A-1995-15071).

Fricción: el art. 48 llama «prórroga forzosa» a la que impone la legislación arrendaticia y la excluye del
impuesto, mientras que el art. 10.2 grava como ampliación del contenido la prórroga convencional; los dos usan la
misma palabra «prórroga» para dos hechos que producen efectos opuestos, y el modelo los separa en
`ClaseDeProrroga`.

Laguna: el art. 121.8.ª hace abonar los gastos de la pericia al sujeto pasivo cuando la tasación del tercer perito
es superior en un 20 por 100 al valor declarado y a la Administración «caso de ser inferior», pero no dice nada de
la franja entre el valor declarado y ese 20 por 100; el modelo no la resuelve y comprueba que en ella ninguna de las
dos partes queda obligada por el texto (`LaFranjaDelVeintePorCienNoTieneRegla`).
Caso: una tasación del tercer perito de 1.100 € sobre un valor declarado de 1.000 € no llega al 20 por 100 ni es
inferior al valor declarado, y el precepto no atribuye los gastos a ninguna de las dos partes.
Fuente: RITPAJD art. 121.8.ª (BOE-A-1995-15071).

Convención de cómputo: un plazo de `n` días hábiles «desde» el día en que se causa el acto se cuenta, como en
`LeyEspanola.Nucleo.Calendario`, desde el día siguiente (el día de inicio no cuenta).
Fuente: Ley 58/2003 General Tributaria, art. 30.2 (BOE-A-2003-23186), que cuenta los plazos «a partir del día
siguiente» al que surta efecto el hecho.
-/

namespace LeyEspanola.ITPAJD.Reglamento

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 43.1: el precepto manda fijar el valor real del derecho «por la aplicación de la regla o reglas que,
  en atención a la naturaleza de las obligaciones impuestas al concesionario, resulten aplicables», y entre ellas
  figuran la cantidad o canon del pago (letra a) y el Fondo de Reversión (letra c); no dice si, cuando concurren
  las dos, se acumulan. `true` = se acumulan, sumando canon y Fondo de Reversión (lectura adoptada: el plural «la
  regla o reglas» es el único que da sentido a que se enumeren reglas que pueden concurrir); `false` = se aplica
  sólo la primera que concurra, empezando por el canon.
  Caso: una concesión con un canon de 100.000 € y un Fondo de Reversión de 20.000 € tiene una base de 120.000 €
  con `true` y de 100.000 € con `false`.
  Fuente: RITPAJD art. 43.1 (BOE-A-1995-15071): «la aplicación de la regla o reglas que ... resulten aplicables
  de las que se indican a continuación». -/
  lasReglasDelApartado1Del43SeAcumulan : Bool := true
  /-- Art. 48, párrafo segundo: «Las convencionales [prórrogas] se regirán por lo establecido en el artículo 10.2
  de este Reglamento», que grava «la ampliación posterior de su contenido que implique para su titular un
  incremento patrimonial, el cual servirá de base para la exigencia del tributo»; no dice si la base de la
  prórroga es sólo el período prorrogado o todo el contrato con su prórroga. `true` = sólo el período prorrogado
  (lectura adoptada: el art. 10.2 grava el incremento, no el contrato entero, que ya se liquidó); `false` = todo
  el contrato con la prórroga, con la doble liquidación del período ya liquidado.
  Caso: un arrendamiento de 12.000 € al año pactado por 5 años, prorrogado por 2 más: con `true` la prórroga
  tributa sobre 24.000 € y con `false` sobre 84.000 €.
  Fuente: RITPAJD arts. 10.2 y 48, párrafo segundo (BOE-A-1995-15071). -/
  laProrrogaConvencionalSeLiquidaSoloPorElPeriodoProrrogado : Bool := true
  /-- Art. 61.2: la disolución de la comunidad que «no haya realizado actividades empresariales» y reparte con la
  debida proporción «sólo tributará, en su caso, por Actos Jurídicos Documentados». Leída como condición
  acumulativa, la comunidad empresarial que reparte exactamente en proporción a las cuotas tributaría por
  transmisiones patrimoniales onerosas aunque no haya exceso de adjudicación alguno, que es lo único que el
  art. 11.1.B) permite gravar. `true` = la proporción con las cuotas decide por sí sola y la actividad
  empresarial no añade gravamen (lectura adoptada: el hecho imponible es el exceso y sin exceso no hay
  transmisión que liquidar); `false` = se exige además la ausencia de actividad empresarial y, habiéndola, la
  disolución se liquida por transmisiones patrimoniales onerosas.
  Caso: dos socios con el 50 por 100 cada uno de un local que explotaron en común se adjudican cada uno su
  mitad: con `true` no tributa por el impuesto, sólo en su caso por actos jurídicos documentados, y con `false`
  tributa por transmisiones patrimoniales onerosas por el importe adjudicado a cada uno.
  Fuente: RITPAJD arts. 11.1.B) y 61.2 (BOE-A-1995-15071). -/
  laActividadEmpresarialNoImpideLaDisolucionSinExceso : Bool := true

/-! ## Título preliminar: modalidades e incompatibilidad (arts. 1 a 4) -/

/-- [RITPAJD 1.1] Las tres modalidades del tributo, que el Reglamento enumera igual que el art. 1.1 de la
LITPAJD; se reutiliza el tipo de `TransmisionesYActosJuridicos` para no duplicar el vocabulario. -/
abbrev Modalidad := TransmisionesYActosJuridicos.Modalidad

/-- [RITPAJD 1.1] Las transmisiones patrimoniales onerosas. -/
abbrev ModalidadTPO : Modalidad := .transmisionesPatrimonialesOnerosas

/-- [RITPAJD 1.1] Las operaciones societarias. -/
abbrev ModalidadOS : Modalidad := .operacionesSocietarias

/-- [RITPAJD 1.1] Los actos jurídicos documentados. -/
abbrev ModalidadAJD : Modalidad := .actosJuridicosDocumentados

/-- [RITPAJD 1.2] Un mismo acto no puede ser liquidado a la vez por el concepto de transmisiones patrimoniales
onerosas y por el de operaciones societarias. -/
def NoDobleLiquidacion (porTpo porOs : Bool) : Bool := !(porTpo && porOs)

example : NoDobleLiquidacion true false = true := by decide
example : NoDobleLiquidacion false true = true := by decide
example : NoDobleLiquidacion false false = true := by decide
example : NoDobleLiquidacion true true = false := by decide

/-- [RITPAJD 1.2] La prohibición del art. 1.2 equivale a exigir que no concurran a la vez los dos conceptos. -/
theorem la_modalidad_unica_equivale_a_la_prohibicion (porTpo porOs : Bool) :
    NoDobleLiquidacion porTpo porOs = true ↔ ¬ (porTpo = true ∧ porOs = true) := by
  cases porTpo <;> cases porOs <;> simp [NoDobleLiquidacion]

/-- [RITPAJD 1.2] Si el acto se pretende liquidar por los dos conceptos, la liquidación es inválida aunque el
documento tribute además por actos jurídicos documentados. -/
theorem concurrir_tpo_y_os_invalida_la_liquidacion (porTpo porOs : Bool) (htpo : porTpo = true)
    (hos : porOs = true) : NoDobleLiquidacion porTpo porOs = false := by
  rw [htpo, hos]
  rfl

/-- [RITPAJD 1.3] Datos de un acto documentado a efectos de la compatibilidad de su gravamen con el del soporte
documental. -/
structure Soporte where
  /-- El acto o contrato se liquida por transmisiones patrimoniales onerosas o por operaciones societarias. -/
  elActoSeLiquidaPorTpoOOs : Bool := false
  /-- Una norma reguladora del impuesto declara expresamente la incompatibilidad con el soporte documental. -/
  unaNormaExpresaDeclaraLaIncompatibilidad : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 1.3] El gravamen del soporte documental por actos jurídicos documentados sólo es incompatible con el
del acto cuando una norma expresa lo declara: la compatibilidad es la regla. -/
def ElSoporteEsIncompatible (s : Soporte) : Bool :=
  s.elActoSeLiquidaPorTpoOOs && s.unaNormaExpresaDeclaraLaIncompatibilidad

example : ElSoporteEsIncompatible { elActoSeLiquidaPorTpoOOs := true } = false := by decide
example :
    ElSoporteEsIncompatible {
      elActoSeLiquidaPorTpoOOs := true
      unaNormaExpresaDeclaraLaIncompatibilidad := true } = true := by decide
example :
    ElSoporteEsIncompatible { unaNormaExpresaDeclaraLaIncompatibilidad := true } = false := by decide

/-- [RITPAJD 1.3] Sin norma expresa, el documento soporta además el gravamen de actos jurídicos documentados
aunque el acto tribute por transmisiones patrimoniales onerosas u operaciones societarias. -/
theorem sin_norma_expresa_el_soporte_tributa (s : Soporte)
    (h : s.unaNormaExpresaDeclaraLaIncompatibilidad = false) : ElSoporteEsIncompatible s = false := by
  unfold ElSoporteEsIncompatible
  rw [h]
  cases s.elActoSeLiquidaPorTpoOOs <;> rfl

/-- [RITPAJD 1.3] Quien sostenga que el documento no soporta el gravamen tiene que poder señalar la norma expresa
que lo declara. -/
theorem la_incompatibilidad_exige_norma_expresa (s : Soporte) (h : ElSoporteEsIncompatible s = true) :
    s.unaNormaExpresaDeclaraLaIncompatibilidad = true := by
  cases hn : s.unaNormaExpresaDeclaraLaIncompatibilidad with
  | false =>
      rw [sin_norma_expresa_el_soporte_tributa s hn] at h
      exact Bool.noConfusion h
  | true => rfl

/-- [RITPAJD 72] Primera copia de escritura o acta notarial a efectos de la cuota gradual del 0,50 por 100. -/
structure PrimeraCopia where
  /-- Tiene por objeto cantidad o cosa valuable. -/
  objetoCantidadOCosaValuable : Bool := true
  /-- Contiene actos o contratos inscribibles en el Registro de la Propiedad, Mercantil o de la Propiedad
  Industrial. -/
  inscribibleEnRegistro : Bool := true
  /-- Está sujeta al Impuesto sobre Sucesiones y Donaciones. -/
  sujetoASucesionesYDonaciones : Bool := false
  /-- Está sujeta a los conceptos 1.º y 2.º del art. 1.1: transmisiones patrimoniales onerosas u operaciones
  societarias. -/
  sujetoATpoOOs : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 72] Las primeras copias de escrituras y actas notariales con objeto valuable e inscribibles
tributan, además, al 0,50 por 100 cuando no están sujetas al Impuesto sobre Sucesiones y Donaciones ni a los
conceptos de transmisiones patrimoniales onerosas u operaciones societarias: es la norma expresa que hace
incompatible el soporte con el acto. -/
def SujetaALaCuotaGradual (p : PrimeraCopia) : Bool :=
  p.objetoCantidadOCosaValuable && p.inscribibleEnRegistro && !p.sujetoASucesionesYDonaciones &&
    !p.sujetoATpoOOs

example : SujetaALaCuotaGradual {} = true := by decide
example : SujetaALaCuotaGradual { sujetoATpoOOs := true } = false := by decide
example : SujetaALaCuotaGradual { sujetoASucesionesYDonaciones := true } = false := by decide
example : SujetaALaCuotaGradual { inscribibleEnRegistro := false } = false := by decide
example : SujetaALaCuotaGradual { objetoCantidadOCosaValuable := false } = false := by decide

/-- [RITPAJD 72] La escritura que documenta un acto ya sujeto a transmisiones patrimoniales onerosas o a
operaciones societarias no soporta la cuota gradual: es la incompatibilidad expresa del art. 1.3. -/
theorem la_cuota_gradual_no_se_anade_a_tpo_ni_a_os (p : PrimeraCopia) (h : p.sujetoATpoOOs = true) :
    SujetaALaCuotaGradual p = false := by
  unfold SujetaALaCuotaGradual
  rw [h]
  simp

/-- [RITPAJD 72] El art. 72 exige el objeto valuable y la inscribibilidad: sin cualquiera de los dos no hay cuota
gradual, aunque el acto no esté sujeto a las otras modalidades. -/
theorem sin_objeto_valuable_o_sin_inscripcion_no_hay_cuota_gradual (p : PrimeraCopia)
    (h : p.objetoCantidadOCosaValuable = false ∨ p.inscribibleEnRegistro = false) :
    SujetaALaCuotaGradual p = false := by
  unfold SujetaALaCuotaGradual
  rcases h with h | h <;> rw [h] <;> simp

/-- [RITPAJD 2.1] La calificación atiende a la verdadera naturaleza jurídica del acto; el Reglamento repite el
art. 2.1 de la LITPAJD, cuya definición se reutiliza. -/
abbrev Calificacion := TransmisionesYActosJuridicos.Calificacion

/-- [RITPAJD 2.1] Se liquida por la naturaleza real del acto, no por la denominación de las partes. -/
def ModalidadLiquidable (c : Calificacion) : Modalidad := c.naturalezaReal

/-- [RITPAJD 2.1] La calificación del Reglamento prescinde igualmente de la denominación y de los defectos de
validez o eficacia. -/
theorem el_reglamento_tambien_atiende_a_la_naturaleza_real (m m' : Modalidad) (d : Bool) :
    ModalidadLiquidable
        { naturalezaReal := m, denominacionDeLasPartes := m', defectosDeValidezOEficacia := d } = m :=
  rfl

/-- [RITPAJD 2.3] La reserva del dominio hasta el total pago del precio se entiende hecha con la condición
resolutoria del impago del precio. -/
def CondicionDeLaReservaDeDominio : TransmisionesYActosJuridicos.Condicion := .resolutoria

example : TransmisionesYActosJuridicos.SeLiquidaAhora CondicionDeLaReservaDeDominio = true := by decide
example : TransmisionesYActosJuridicos.ProcedeDevolucionDel2 CondicionDeLaReservaDeDominio = true := by decide

/-- [RITPAJD 2.4] La condición que subordina la transmisión de terrenos o solares al otorgamiento de licencias o
autorizaciones cuya denegación no afecte a la licitud de la transmisión recibe la misma calificación que la
reserva de dominio, es decir, la de condición resolutoria; si la denegación afecta a la licitud, es la condición
ordinaria del Código Civil y aplaza la liquidación mientras no se cumpla.
Interpretación: el art. 2.4 dice «la misma calificación» y el apartado inmediatamente anterior, el 2.3, califica
la reserva de dominio como condición resolutoria.
Caso: una venta de solar sujeta a la obtención de licencia de edificación, cuya denegación no impide vender, se
liquida desde luego y da derecho a devolución si la licencia se deniega; una venta de suelo rústico cuya
denegación haría ilícita la venta no se liquida hasta que se otorgue.
Fuente: RITPAJD arts. 2.2, 2.3 y 2.4 (BOE-A-1995-15071). -/
def CondicionDeLasLicencias (laDenegacionAfectaALaLicitudDeLaTransmision : Bool) :
    TransmisionesYActosJuridicos.Condicion :=
  if laDenegacionAfectaALaLicitudDeLaTransmision then .suspensiva else .resolutoria

example : CondicionDeLasLicencias false = .resolutoria := by decide
example : CondicionDeLasLicencias true = .suspensiva := by decide

/-- [RITPAJD 2.4] Si la denegación no afecta a la licitud, la licencia no aplaza la liquidación. -/
theorem la_licencia_que_no_afecta_a_la_licitud_no_aplaza_la_liquidacion :
    TransmisionesYActosJuridicos.SeLiquidaAhora (CondicionDeLasLicencias false) = true := rfl

/-- [RITPAJD 2.4] Si la denegación afecta a la licitud, la condición es suspensiva y la liquidación se aplaza. -/
theorem la_licencia_que_afecta_a_la_licitud_aplaza_la_liquidacion :
    TransmisionesYActosJuridicos.SeLiquidaAhora (CondicionDeLasLicencias true) = false := rfl

/-- [RITPAJD 3] Bien a efectos de su calificación jurídica en el Reglamento. -/
structure BienDelReglamento where
  /-- Calificación conforme al Código Civil o, en su defecto, al Derecho Administrativo. -/
  calificacionCivil : TransmisionesYActosJuridicos.CalificacionCivil := .sinCalificar
  /-- Instalación de cualquier clase establecida con carácter permanente. -/
  instalacionDeCaracterPermanente : Bool := false
  /-- Por la forma de su construcción la instalación es transportable. -/
  transportablePorSuConstruccion : Bool := false
  /-- El terreno sobre el que se asienta no pertenece al dueño de la instalación. -/
  terrenoDeOtroDuenio : Bool := false
  /-- Buque destinado por su objeto y condiciones a permanecer en un punto fijo de un río, lago o costa. -/
  buqueDestinadoAPermanecerEnUnPuntoFijo : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 3.2 y 3.3] Son bienes inmuebles las instalaciones de cualquier clase establecidas con carácter
permanente, aunque por su construcción sean transportables y aunque el terreno no pertenezca a su dueño, y los
buques destinados a permanecer en un punto fijo de un río, lago o costa. -/
def EsInmuebleEnElReglamento (b : BienDelReglamento) : Bool :=
  (b.calificacionCivil == .inmueble) || b.instalacionDeCaracterPermanente ||
    b.buqueDestinadoAPermanecerEnUnPuntoFijo

example : EsInmuebleEnElReglamento { calificacionCivil := .inmueble } = true := by decide
example : EsInmuebleEnElReglamento { calificacionCivil := .mueble } = false := by decide
example :
    EsInmuebleEnElReglamento {
      calificacionCivil := .mueble
      instalacionDeCaracterPermanente := true } = true := by decide
example : EsInmuebleEnElReglamento { buqueDestinadoAPermanecerEnUnPuntoFijo := true } = true := by decide

/-- [RITPAJD 3.2] Una instalación permanente es inmueble aunque sea transportable por su construcción y aunque el
terreno sea de otro: son las dos circunstancias que el precepto manda no tener en cuenta. -/
theorem la_instalacion_permanente_es_inmueble_pase_lo_que_pase (transportable terrenoDeOtro : Bool) :
    EsInmuebleEnElReglamento
        { calificacionCivil := .mueble
          instalacionDeCaracterPermanente := true
          transportablePorSuConstruccion := transportable
          terrenoDeOtroDuenio := terrenoDeOtro } = true := by
  cases transportable <;> cases terrenoDeOtro <;> rfl

/-- [RITPAJD 3.3] Un buque amarrado a un punto fijo de un río, lago o costa se califica como inmueble. -/
theorem el_buque_amarrado_es_inmueble (b : BienDelReglamento)
    (h : b.buqueDestinadoAPermanecerEnUnPuntoFijo = true) : EsInmuebleEnElReglamento b = true := by
  unfold EsInmuebleEnElReglamento
  rw [h]
  simp

/-- [RITPAJD 4.2] Número de derechos que se exigen por un documento: los de sus convenciones, más el del
soporte documental cuando tributa, que se añade una sola vez y no una por convención. -/
def DerechosDelDocumento (convenciones : Nat) (excepcionExpresa : Bool) (elSoporteTributa : Bool) : Nat :=
  TransmisionesYActosJuridicos.DerechosExigidos convenciones excepcionExpresa +
    (if elSoporteTributa then 1 else 0)

example : DerechosDelDocumento 1 false false = 1 := by decide
example : DerechosDelDocumento 1 false true = 2 := by decide
example : DerechosDelDocumento 3 false true = 4 := by decide
example : DerechosDelDocumento 3 true true = 2 := by decide
example : DerechosDelDocumento 3 true false = 1 := by decide

/-- [RITPAJD 4.2] El gravamen del soporte documental se suma a los derechos de las convenciones, sin sustituirlos
ni multiplicarse por ellas. -/
theorem el_soporte_anade_un_derecho_y_solo_uno (n : Nat) (e : Bool) :
    DerechosDelDocumento n e true = TransmisionesYActosJuridicos.DerechosExigidos n e + 1 := rfl

/-- [RITPAJD 4.1 y 4.2] Con una sola convención y sin soporte se debe un solo derecho, y con soporte, dos: el de
la convención y el del documento, nunca dos por la convención. -/
theorem una_convencion_nunca_paga_dos_veces_el_mismo_derecho (e s : Bool) :
    DerechosDelDocumento 1 e s = 1 + (if s then 1 else 0) := by
  cases e <;> cases s <;> rfl

/-! ## Concesiones administrativas (arts. 10, 15 y 43) -/

/-- [RITPAJD 15] Acto o negocio administrativo a efectos de su equiparación a las concesiones administrativas. -/
structure ActoAdministrativo where
  /-- Otorga facultades de gestión de servicios públicos. -/
  otorgaFacultadesDeGestionDeServiciosPublicos : Bool := false
  /-- Atribuye el uso privativo o el aprovechamiento especial de bienes de dominio o uso público. -/
  atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos : Bool := false
  /-- Origina un desplazamiento patrimonial en favor de particulares. -/
  originaDesplazamientoPatrimonialEnFavorDeParticulares : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 15] Se equiparan a las concesiones administrativas los actos y negocios administrativos, cualquiera
que sea su modalidad o denominación, por los que, como consecuencia del otorgamiento de facultades de gestión de
servicios públicos o de la atribución del uso privativo o del aprovechamiento especial de bienes de dominio o uso
público, se origine un desplazamiento patrimonial en favor de particulares. -/
def EquiparadoAConcesionAdministrativa (a : ActoAdministrativo) : Bool :=
  (a.otorgaFacultadesDeGestionDeServiciosPublicos ||
      a.atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos) &&
    a.originaDesplazamientoPatrimonialEnFavorDeParticulares

example : EquiparadoAConcesionAdministrativa { otorgaFacultadesDeGestionDeServiciosPublicos := true } = false :=
  by decide
example :
    EquiparadoAConcesionAdministrativa {
      otorgaFacultadesDeGestionDeServiciosPublicos := true
      originaDesplazamientoPatrimonialEnFavorDeParticulares := true } = true := by decide
example :
    EquiparadoAConcesionAdministrativa {
      atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos := true
      originaDesplazamientoPatrimonialEnFavorDeParticulares := true } = true := by decide

/-- [RITPAJD 15] Sin desplazamiento patrimonial en favor de particulares no hay concesión ni acto equiparado, por
mucha facultad de gestión o de uso privativo que se otorgue. -/
theorem sin_desplazamiento_patrimonial_no_hay_concesion (a : ActoAdministrativo)
    (h : a.originaDesplazamientoPatrimonialEnFavorDeParticulares = false) :
    EquiparadoAConcesionAdministrativa a = false := by
  unfold EquiparadoAConcesionAdministrativa
  rw [h]
  simp

/-- [RITPAJD 15] El desplazamiento patrimonial por sí solo tampoco basta: tiene que venir del otorgamiento de
facultades de gestión o de la atribución del uso privativo o aprovechamiento especial de bienes públicos. -/
theorem el_desplazamiento_solo_no_hace_la_concesion (a : ActoAdministrativo)
    (hg : a.otorgaFacultadesDeGestionDeServiciosPublicos = false)
    (hu : a.atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos = false) :
    EquiparadoAConcesionAdministrativa a = false := by
  unfold EquiparadoAConcesionAdministrativa
  rw [hg, hu]
  simp

/-- [RITPAJD 10.1.B) y 10.3] Las concesiones administrativas tributan en todo caso como constitución de derechos al
tipo del párrafo b) del art. 51.1, es decir, al 4 por 100, cualesquiera que sean su naturaleza, duración y los
bienes sobre los que recaigan. Es el tipo supletorio del Estado: las comunidades autónomas han asumido la potestad
sobre los tipos del impuesto y pueden aprobar otro, que el modelo no recibe como parámetro, de modo que el 4 por
100 es el supletorio y no el tipo de todo el territorio.
Nota: la letra B) del art. 10.1 excluye de la sujeción las concesiones que tengan por objeto la cesión del derecho a
utilizar inmuebles o instalaciones en puertos y aeropuertos; esa exclusión se formaliza en
`TransmisionesYActosJuridicos.SujetaActoTPO`, con la letra del art. 7.1.B) de la LITPAJD, que desde la Ley 11/2021
excluye también las infraestructuras ferroviarias. El Reglamento no recoge esa segunda exclusión porque su texto no
se ha actualizado, y el modelo no la añade aquí.
Caso: una concesión de explotación de un quiosco de prensa en la vía pública tributa al 4 por 100; la cesión del
derecho a utilizar un local en un aeropuerto no está sujeta, y la de una infraestructura ferroviaria tampoco lo
está por la LITPAJD, aunque el Reglamento no lo diga.
Fuente: RITPAJD arts. 10.1.B) y 10.3 (BOE-A-1995-15071); LITPAJD art. 7.1.B) (BOE-A-1993-25359), reformado por la
Ley 11/2021. -/
def TipoDeLaConstitucionDeLaConcesion : PuntosBasicos := 400

/-- [RITPAJD 10.3] La transmisión de los derechos del concesionario tributa por el tipo que corresponda a la
naturaleza mueble o inmueble de los derechos transmitidos, que son los supletorios del art. 51.1.a) y b), sujetos
igualmente a los tipos que aprueben las comunidades autónomas. -/
def TipoDeLaTransmisionDeLosDerechosDelConcesionario (inmueble : Bool) : PuntosBasicos :=
  if inmueble then 600 else 400

example : TipoDeLaTransmisionDeLosDerechosDelConcesionario true = 600 := by decide
example : TipoDeLaTransmisionDeLosDerechosDelConcesionario false = 400 := by decide

/-- [RITPAJD 10.3] La constitución de una concesión sobre inmuebles no tributa al tipo de los inmuebles: tributa
al 4 por 100 y sólo la transmisión de los derechos del concesionario llega al 6 por 100. -/
theorem la_concesion_sobre_inmuebles_no_tributa_al_tipo_de_los_inmuebles :
    TipoDeLaConstitucionDeLaConcesion ≠ TipoDeLaTransmisionDeLosDerechosDelConcesionario true := by
  decide

/-- [RITPAJD 10.3] Con los tipos supletorios, la constitución de la concesión nunca tributa más que la transmisión
de los derechos del concesionario, sea cual sea la naturaleza de éstos: el 4 por 100 de una no pasa del 6 o del 4
por 100 de la otra. El orden puede alterarlo el tipo autonómico, que el modelo no representa. -/
theorem la_constitucion_no_tributa_mas_que_la_transmision (inmueble : Bool) :
    TipoDeLaConstitucionDeLaConcesion ≤ TipoDeLaTransmisionDeLosDerechosDelConcesionario inmueble := by
  cases inmueble <;> decide

/-- [RITPAJD 43.2.a)] Porcentaje de la base de la concesión cuando se valoran los activos fijos afectos: el 2 por
100 por cada año de duración, con el mínimo del 10 por 100 y con el máximo del 100 por 100 del valor de los
activos, que es lo que impide que la base exceda de ese valor. -/
def PorcentajeDeLaConcesionPorLosActivos (anios : Nat) : PuntosBasicos :=
  maxCentimos 1000 (minCentimos 10000 (200 * anios))

example : PorcentajeDeLaConcesionPorLosActivos 0 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 2 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 5 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 10 = 2000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 60 = 10000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 100 = 10000 := by decide

/-- [RITPAJD 43.2.a)] El porcentaje de los activos fijos está siempre entre el 10 y el 100 por 100. -/
theorem el_porcentaje_de_los_activos_esta_entre_el_diez_y_el_cien (n : Nat) :
    1000 ≤ PorcentajeDeLaConcesionPorLosActivos n ∧ PorcentajeDeLaConcesionPorLosActivos n ≤ 10000 := by
  refine ⟨TransmisionesYActosJuridicos.le_maxCentimos_izq 1000 (minCentimos 10000 (200 * n)), ?_⟩
  exact TransmisionesYActosJuridicos.maxCentimos_le (by decide) (minCentimos_le_izq 10000 (200 * n))

/-- Si un importe no supera a ninguno de otros dos, tampoco supera al menor de ellos. -/
theorem le_minCentimos {x a b : Centimos} (ha : x ≤ a) (hb : x ≤ b) : x ≤ minCentimos a b := by
  unfold minCentimos
  split
  · exact ha
  · exact hb

/-- [RITPAJD 43.2.a)] Base de la concesión por el valor de los activos fijos afectos, sin que pueda exceder de
ese valor. -/
def BaseDeLaConcesionPorLosActivos (valorDeLosActivosFijos : Centimos) (anios : Nat) : Centimos :=
  minCentimos valorDeLosActivosFijos
    (aplicarPuntosBasicos valorDeLosActivosFijos (PorcentajeDeLaConcesionPorLosActivos anios))

example : BaseDeLaConcesionPorLosActivos (euros 1000000) 10 = euros 200000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 1 = euros 100000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 80 = euros 1000000 := by decide

/-- [RITPAJD 43.2.a)] «Sin que el máximo pueda exceder del valor de los activos»: la base por este medio nunca
supera el valor de los activos fijos afectos. -/
theorem la_base_por_los_activos_no_excede_su_valor (v : Centimos) (n : Nat) :
    BaseDeLaConcesionPorLosActivos v n ≤ v := minCentimos_le_izq v _

/-- [RITPAJD 43.2.a)] «Con el mínimo del 10 por 100»: la base por los activos nunca baja del 10 por 100 de su
valor, por corta que sea la concesión. -/
theorem la_base_por_los_activos_no_baja_del_diez_por_cien (v : Centimos) (n : Nat) :
    aplicarPuntosBasicos v 1000 ≤ BaseDeLaConcesionPorLosActivos v n := by
  refine le_minCentimos (aplicarPuntosBasicos_le_importe v 1000 (by decide)) ?_
  exact TransmisionesYActosJuridicos.aplicarPuntosBasicos_mono v
    (el_porcentaje_de_los_activos_esta_entre_el_diez_y_el_cien n).1

/-- [RITPAJD 43] Datos de una concesión administrativa a efectos de su base imponible. -/
structure ConcesionAdministrativa where
  /-- Cantidad total señalada por la Administración en concepto de precio o canon [43.1.a)]. -/
  cantidadTotalSenialadaPorLaAdministracion : Option Centimos := none
  /-- El concesionario está obligado a revertir a la Administración bienes determinados [43.1.c)]. -/
  obligacionDeRevertirBienesALaAdministracion : Bool := false
  /-- Valor del Fondo de Reversión que debe constituir [43.1.c)]. -/
  valorDelFondoDeReversion : Centimos := 0
  /-- Valor de los activos fijos afectos a la explotación, uso o aprovechamiento [43.2.a)]. -/
  valorDeLosActivosFijosAfectos : Option Centimos := none
  /-- Años de duración de la concesión [43.2.a)]. -/
  aniosDeDuracion : Nat := 0
  /-- Valor señalado por la respectiva Administración Pública [43.2.b)]. -/
  valorSenialadoPorLaAdministracionPublica : Option Centimos := none
  /-- Valor declarado por los interesados [43.2.c)]. -/
  valorDeclaradoPorLosInteresados : Centimos := 0
  deriving Repr, DecidableEq

/-- [RITPAJD 43.1 y 43.2] Base imponible de la concesión administrativa: la cantidad señalada por la
Administración en concepto de precio o canon, acumulando el Fondo de Reversión si hay obligación de revertir; a
falta de cantidad, el Fondo de Reversión; a falta de ambas, el 2 por 100 por año de los activos fijos afectos con
mínimo del 10 por 100 y sin exceder de su valor; y en defecto de todo ello, el valor señalado por la Administración
y, si no lo hay, el declarado por los interesados. -/
def BaseImponibleDeLaConcesion (c : Criterios := {}) (k : ConcesionAdministrativa) : Centimos :=
  match k.cantidadTotalSenialadaPorLaAdministracion, k.obligacionDeRevertirBienesALaAdministracion with
  | some cantidad, true =>
      if c.lasReglasDelApartado1Del43SeAcumulan then cantidad + k.valorDelFondoDeReversion else cantidad
  | some cantidad, false => cantidad
  | none, true => k.valorDelFondoDeReversion
  | none, false =>
      match k.valorDeLosActivosFijosAfectos with
      | some activos => BaseDeLaConcesionPorLosActivos activos k.aniosDeDuracion
      | none =>
          match k.valorSenialadoPorLaAdministracionPublica with
          | some senialado => senialado
          | none => k.valorDeclaradoPorLosInteresados

example : BaseImponibleDeLaConcesion {} { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000) } =
    euros 100000 := by decide
example :
    BaseImponibleDeLaConcesion {}
      { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000)
        obligacionDeRevertirBienesALaAdministracion := true
        valorDelFondoDeReversion := euros 20000 } = euros 120000 := by decide
example :
    BaseImponibleDeLaConcesion { lasReglasDelApartado1Del43SeAcumulan := false }
      { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000)
        obligacionDeRevertirBienesALaAdministracion := true
        valorDelFondoDeReversion := euros 20000 } = euros 100000 := by decide
example :
    BaseImponibleDeLaConcesion {}
      { obligacionDeRevertirBienesALaAdministracion := true
        valorDelFondoDeReversion := euros 20000 } = euros 20000 := by decide
example :
    BaseImponibleDeLaConcesion {}
      { valorDeLosActivosFijosAfectos := some (euros 1000000)
        aniosDeDuracion := 10 } = euros 200000 := by decide
example :
    BaseImponibleDeLaConcesion {}
      { valorSenialadoPorLaAdministracionPublica := some (euros 50000) } = euros 50000 := by decide
example : BaseImponibleDeLaConcesion {} { valorDeclaradoPorLosInteresados := euros 30000 } = euros 30000 :=
  by decide

/-- [RITPAJD 43.1.a)] Cuando la Administración señala una cantidad total en concepto de precio o canon y no hay
obligación de revertir, la base es esa cantidad, sin acudir a las reglas de los activos fijos. -/
theorem el_canon_senialado_es_la_base (c : Criterios) (k : ConcesionAdministrativa) (q : Centimos)
    (hc : k.cantidadTotalSenialadaPorLaAdministracion = some q)
    (hr : k.obligacionDeRevertirBienesALaAdministracion = false) :
    BaseImponibleDeLaConcesion c k = q := by
  unfold BaseImponibleDeLaConcesion
  rw [hc, hr]

/-- [RITPAJD 43.1.c)] Sin cantidad señalada, la obligación de revertir lleva a la base por el valor del Fondo de
Reversión. -/
theorem el_fondo_de_reversion_es_la_base_si_no_hay_canon (c : Criterios) (k : ConcesionAdministrativa)
    (hc : k.cantidadTotalSenialadaPorLaAdministracion = none)
    (hr : k.obligacionDeRevertirBienesALaAdministracion = true) :
    BaseImponibleDeLaConcesion c k = k.valorDelFondoDeReversion := by
  unfold BaseImponibleDeLaConcesion
  rw [hc, hr]

/-- [RITPAJD 43.2.a)] Cuando la base se fija por los activos fijos afectos, nunca excede del valor de esos
activos, aunque la concesión dure cien años. -/
theorem la_base_de_la_concesion_no_excede_el_valor_de_los_activos (c : Criterios)
    (k : ConcesionAdministrativa) (v : Centimos)
    (hc : k.cantidadTotalSenialadaPorLaAdministracion = none)
    (hr : k.obligacionDeRevertirBienesALaAdministracion = false)
    (ha : k.valorDeLosActivosFijosAfectos = some v) :
    BaseImponibleDeLaConcesion c k ≤ v := by
  unfold BaseImponibleDeLaConcesion
  rw [hc, hr, ha]
  exact la_base_por_los_activos_no_excede_su_valor v k.aniosDeDuracion

/-- [RITPAJD 43.2.c)] El valor declarado por los interesados sólo rige en defecto de las demás reglas: si la
Administración ha señalado la cantidad y no hay obligación de revertir, declarar menos no rebaja la base. -/
theorem el_valor_declarado_no_rebaja_el_canon (c : Criterios) (k : ConcesionAdministrativa) (q : Centimos)
    (hc : k.cantidadTotalSenialadaPorLaAdministracion = some q)
    (hr : k.obligacionDeRevertirBienesALaAdministracion = false)
    (hdecl : k.valorDeclaradoPorLosInteresados < q) :
    k.valorDeclaradoPorLosInteresados < BaseImponibleDeLaConcesion c k := by
  rw [el_canon_senialado_es_la_base c k q hc hr]
  exact hdecl

/-! ## Arrendamientos (arts. 10.2, 14 y 48) -/

/-- [RITPAJD 10.2] La ampliación posterior del contenido de un derecho que implique para su titular un incremento
patrimonial se liquida como constitución de derechos, y la base es ese incremento, no el valor del derecho
preexistente: el precepto dice que el incremento «servirá de base para la exigencia del tributo». -/
def BaseDeLaAmpliacionDeUnDerecho (incrementoPatrimonial : Centimos) : Centimos :=
  incrementoPatrimonial

example : BaseDeLaAmpliacionDeUnDerecho (euros 2000) = euros 2000 := by decide

/-- [RITPAJD 10.2] La ampliación no se liquida sobre el derecho entero: mientras el derecho preexistente valga algo,
la base del incremento es menor que el valor del derecho ya ampliado. -/
theorem la_ampliacion_no_se_liquida_sobre_el_derecho_entero (i v : Centimos) (hv : 0 < v) :
    BaseDeLaAmpliacionDeUnDerecho i < i + v := by
  unfold BaseDeLaAmpliacionDeUnDerecho
  exact Nat.lt_add_of_pos_right hv

/-- [RITPAJD 48 y 14] Clase de prórroga que se produce en un arrendamiento: la forzosa que impone la legislación
arrendaticia no queda sujeta y la convencional se rige por el art. 10.2 ([RITPAJD 10.2]). El art. 14 equipara al
arrendamiento la aparcería y el subarriendo. -/
inductive ClaseDeProrroga where
  /-- Sin prórroga. -/
  | ninguna
  /-- Prórroga forzosa conforme a la legislación específica: no queda sujeta. -/
  | forzosa
  /-- Prórroga convencional: se rige por el art. 10.2. -/
  | convencional
  deriving Repr, DecidableEq

/-- [RITPAJD 14] Contratos que el Reglamento equipara a los de arrendamiento. -/
abbrev ContratoDeUso := TransmisionesYActosJuridicos.ContratoDeUso

/-- [RITPAJD 14] La aparcería y el subarriendo se liquidan como arrendamiento. -/
theorem aparceria_y_subarriendo_son_arrendamiento_en_el_reglamento (c : ContratoDeUso) :
    TransmisionesYActosJuridicos.ConceptoDelContratoDeUso c =
      TransmisionesYActosJuridicos.ActoTPO.arrendamiento :=
  TransmisionesYActosJuridicos.aparceria_y_subarriendo_son_arrendamiento c

/-- [RITPAJD 48] Arrendamiento a efectos de su base imponible. -/
structure Arrendamiento where
  /-- Renta anual pactada. -/
  rentaAnual : Centimos := 0
  /-- Duración pactada del contrato, si consta. -/
  duracionPactadaEnAnios : Option Nat := none
  /-- Finca urbana sujeta a prórroga forzosa. -/
  fincaUrbanaSujetaAProrrogaForzosa : Bool := false
  /-- Prórroga que se produce. -/
  prorrogaQueSeProduce : ClaseDeProrroga := .ninguna
  /-- Años de la prórroga convencional. -/
  aniosDeLaProrrogaConvencional : Nat := 0
  deriving Repr, DecidableEq

/-- [RITPAJD 48] Años que se computan: los de duración del contrato, con un mínimo de tres en las fincas urbanas
sujetas a prórroga forzosa, y seis cuando la duración no consta. -/
def AniosQueSeComputan (a : Arrendamiento) : Nat :=
  match a.duracionPactadaEnAnios with
  | some n => if a.fincaUrbanaSujetaAProrrogaForzosa then maxCentimos n 3 else n
  | none => 6

example : AniosQueSeComputan { duracionPactadaEnAnios := some 5 } = 5 := by decide
example : AniosQueSeComputan {} = 6 := by decide
example : AniosQueSeComputan { duracionPactadaEnAnios := some 1 } = 1 := by decide
example : AniosQueSeComputan { duracionPactadaEnAnios := some 1, fincaUrbanaSujetaAProrrogaForzosa := true } = 3 :=
  by decide

/-- [RITPAJD 48] Base que se liquida por la prórroga convencional, que el art. 48 remite al 10.2 y es el incremento
patrimonial de la ampliación, con la bifurcación sobre si comprende sólo el período prorrogado o todo el contrato
con su prórroga. -/
def BaseDeLaProrrogaConvencional (c : Criterios := {}) (a : Arrendamiento) : Centimos :=
  match c.laProrrogaConvencionalSeLiquidaSoloPorElPeriodoProrrogado with
  | true => a.rentaAnual * a.aniosDeLaProrrogaConvencional
  | false => a.rentaAnual * (AniosQueSeComputan a + a.aniosDeLaProrrogaConvencional)

/-- [RITPAJD 48] Base del arrendamiento: la cantidad total que hay que satisfacer por todo el período computable,
más la de la prórroga convencional si la hay. Las prórrogas forzosas no quedan sujetas y no añaden base. -/
def BaseDelArrendamientoReglamento (c : Criterios := {}) (a : Arrendamiento) : Centimos :=
  a.rentaAnual * AniosQueSeComputan a +
    (match a.prorrogaQueSeProduce with
      | .convencional => BaseDeLaProrrogaConvencional c a
      | _ => 0)

example : BaseDelArrendamientoReglamento {} { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5 } =
    euros 60000 := by decide
example : BaseDelArrendamientoReglamento {} { rentaAnual := euros 12000 } = euros 72000 := by decide
example :
    BaseDelArrendamientoReglamento {}
      { rentaAnual := euros 12000, duracionPactadaEnAnios := some 1
        fincaUrbanaSujetaAProrrogaForzosa := true } = euros 36000 := by decide
example :
    BaseDelArrendamientoReglamento {}
      { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
        prorrogaQueSeProduce := .forzosa } = euros 60000 := by decide
example :
    BaseDelArrendamientoReglamento {}
      { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
        prorrogaQueSeProduce := .convencional, aniosDeLaProrrogaConvencional := 2 } = euros 84000 := by decide
example :
    BaseDelArrendamientoReglamento { laProrrogaConvencionalSeLiquidaSoloPorElPeriodoProrrogado := false }
      { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
        prorrogaQueSeProduce := .convencional, aniosDeLaProrrogaConvencional := 2 } = euros 144000 := by decide

/-- [RITPAJD 48] Cuando la duración no consta se computan seis años, sin perjuicio de las liquidaciones
adicionales si el contrato sigue vigente. -/
theorem el_arrendamiento_sin_duracion_computa_seis_anios (a : Arrendamiento)
    (h : a.duracionPactadaEnAnios = none) : AniosQueSeComputan a = 6 := by
  unfold AniosQueSeComputan
  rw [h]

/-- [RITPAJD 48] En las fincas urbanas sujetas a prórroga forzosa el plazo computable nunca baja de tres años,
aunque el contrato se pacte por menos. -/
theorem la_prorroga_forzosa_impone_tres_anios (a : Arrendamiento)
    (h : a.fincaUrbanaSujetaAProrrogaForzosa = true) : 3 ≤ AniosQueSeComputan a := by
  cases hd : a.duracionPactadaEnAnios with
  | none => rw [el_arrendamiento_sin_duracion_computa_seis_anios a hd]; decide
  | some n =>
      unfold AniosQueSeComputan
      rw [hd, h]
      exact TransmisionesYActosJuridicos.le_maxCentimos_der n 3

/-- [RITPAJD 48] La prórroga forzosa no queda sujeta: no añade base a la del contrato. -/
theorem la_prorroga_forzosa_no_anade_base (c : Criterios) (a : Arrendamiento)
    (h : a.prorrogaQueSeProduce = .forzosa) :
    BaseDelArrendamientoReglamento c a = a.rentaAnual * AniosQueSeComputan a := by
  unfold BaseDelArrendamientoReglamento
  rw [h]
  exact Nat.add_zero _

/-- [RITPAJD 48] La prórroga convencional añade a la base la del período prorrogado. -/
theorem la_prorroga_convencional_anade_la_del_periodo_prorrogado (a : Arrendamiento)
    (h : a.prorrogaQueSeProduce = .convencional) :
    BaseDelArrendamientoReglamento {} a =
      a.rentaAnual * AniosQueSeComputan a + a.rentaAnual * a.aniosDeLaProrrogaConvencional := by
  unfold BaseDelArrendamientoReglamento BaseDeLaProrrogaConvencional
  rw [h]

/-- [RITPAJD 48] La tarifa del art. 52 está derogada sin texto residual, de modo que la cuota del arrendamiento se
rige directamente por la escala supletoria del art. 12.1 de la LITPAJD o por la que haya aprobado la comunidad
autónoma, que el modelo recibe como parámetro en `Criterios`. -/
def CuotaDelArrendamiento (c : TransmisionesYActosJuridicos.Criterios := {}) (base : Centimos) : Centimos :=
  TransmisionesYActosJuridicos.CuotaDeArrendamientoEscala c base

example : CuotaDelArrendamiento {} (BaseDelArrendamientoReglamento {} { rentaAnual := euros 1000 }) = 3077 :=
  by decide
example :
    CuotaDelArrendamiento {}
      (BaseDelArrendamientoReglamento {} { rentaAnual := euros 1000, duracionPactadaEnAnios := some 10 }) = 4000 :=
  by decide

/-- [RITPAJD 48] La cuota del arrendamiento es función de la base: dos contratos con la misma base soportan la
misma cuota, aunque difieran en renta y en duración. -/
theorem la_cuota_solo_depende_de_la_base (a a' : Arrendamiento)
    (h : BaseDelArrendamientoReglamento {} a = BaseDelArrendamientoReglamento {} a') :
    CuotaDelArrendamiento {} (BaseDelArrendamientoReglamento {} a) =
      CuotaDelArrendamiento {} (BaseDelArrendamientoReglamento {} a') := by
  rw [h]

/-! ## Derechos reales de garantía (arts. 25 y 44) -/

/-- [RITPAJD 25.1] Momento en que se constituye la garantía real de un préstamo. -/
structure GarantiaDeUnPrestamo where
  /-- La garantía se constituye simultáneamente con la concesión del préstamo. -/
  seConstituyeSimultaneamenteConElPrestamo : Bool := false
  /-- En el otorgamiento del préstamo estaba prevista la posterior constitución de la garantía. -/
  estabaPrevistaEnElOtorgamientoDelPrestamo : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 25.1] La constitución de fianzas y de derechos de hipoteca, prenda y anticresis en garantía de un
préstamo tributa exclusivamente por el concepto de préstamo, y no además por constitución de derechos, cuando la
garantía es simultánea o estaba prevista. -/
def TributaSoloComoPrestamo (g : GarantiaDeUnPrestamo) : Bool :=
  g.seConstituyeSimultaneamenteConElPrestamo || g.estabaPrevistaEnElOtorgamientoDelPrestamo

example : TributaSoloComoPrestamo {} = false := by decide
example : TributaSoloComoPrestamo { seConstituyeSimultaneamenteConElPrestamo := true } = true := by decide
example : TributaSoloComoPrestamo { estabaPrevistaEnElOtorgamientoDelPrestamo := true } = true := by decide

/-- [RITPAJD 25.1] La simultaneidad o la previsión es lo que decide la sujeción única por préstamo: una garantía
constituida después y no prevista no se ampara en el precepto. -/
theorem la_garantia_no_prevista_no_tributa_solo_por_prestamo (g : GarantiaDeUnPrestamo)
    (h1 : g.seConstituyeSimultaneamenteConElPrestamo = false)
    (h2 : g.estabaPrevistaEnElOtorgamientoDelPrestamo = false) : TributaSoloComoPrestamo g = false := by
  unfold TributaSoloComoPrestamo
  rw [h1, h2]
  rfl

/-- [RITPAJD 25.2] Las cuentas de crédito, el reconocimiento de deuda y el depósito retribuido se liquidan como
préstamos personales, con la definición del art. 15.2 de la LITPAJD. -/
theorem las_figuras_del_25_2_tributan_como_prestamo :
    TransmisionesYActosJuridicos.ConceptoDeLaFiguraAsimilada
          TransmisionesYActosJuridicos.FiguraAsimiladaAlPrestamo.cuentaDeCredito =
        TransmisionesYActosJuridicos.ActoTPO.prestamo ∧
      TransmisionesYActosJuridicos.ConceptoDeLaFiguraAsimilada
          TransmisionesYActosJuridicos.FiguraAsimiladaAlPrestamo.reconocimientoDeDeuda =
        TransmisionesYActosJuridicos.ActoTPO.prestamo ∧
      TransmisionesYActosJuridicos.ConceptoDeLaFiguraAsimilada
          TransmisionesYActosJuridicos.FiguraAsimiladaAlPrestamo.depositoRetribuido =
        TransmisionesYActosJuridicos.ActoTPO.prestamo := ⟨rfl, rfl, rfl⟩

/-- [RITPAJD 44] Datos de una hipoteca, prenda o anticresis a efectos de su valoración. -/
structure GarantiaReal where
  /-- Capital garantizado. -/
  capitalGarantizado : Centimos := 0
  /-- Intereses anuales asegurados. -/
  interesesAnuales : Centimos := 0
  /-- Años de intereses que se aseguran. -/
  aniosDeInteresesAsegurados : Nat := 0
  /-- Indemnizaciones aseguradas. -/
  indemnizaciones : Centimos := 0
  /-- Penas por incumplimiento aseguradas. -/
  penasPorIncumplimiento : Centimos := 0
  /-- Consta expresamente el importe de la cantidad garantizada. -/
  constaElImporteDeLaCantidadGarantizada : Bool := true
  deriving Repr, DecidableEq

/-- [RITPAJD 44] Intereses que entran en la base: los asegurados, con un máximo de cinco años; si no consta el
importe de la cantidad garantizada, el capital y tres años de intereses. -/
def InteresesComputables (g : GarantiaReal) : Centimos :=
  match g.constaElImporteDeLaCantidadGarantizada with
  | true => g.interesesAnuales * minCentimos g.aniosDeInteresesAsegurados 5
  | false => g.interesesAnuales * 3

/-- [RITPAJD 44] Las hipotecas, prendas y anticresis se valoran por el importe de la obligación o capital
garantizado, comprendiendo los intereses con un máximo de cinco años, las indemnizaciones y las penas por
incumplimiento. -/
def BaseDeLaGarantiaReal (g : GarantiaReal) : Centimos :=
  g.capitalGarantizado + InteresesComputables g + g.indemnizaciones + g.penasPorIncumplimiento

example :
    BaseDeLaGarantiaReal
      { capitalGarantizado := euros 100000
        interesesAnuales := euros 3000
        aniosDeInteresesAsegurados := 3
        indemnizaciones := euros 500
        penasPorIncumplimiento := euros 200 } = euros 109700 := by decide
example :
    BaseDeLaGarantiaReal
      { capitalGarantizado := euros 100000, interesesAnuales := euros 3000
        aniosDeInteresesAsegurados := 7 } = euros 115000 := by decide
example :
    BaseDeLaGarantiaReal
      { capitalGarantizado := euros 100000, interesesAnuales := euros 3000
        aniosDeInteresesAsegurados := 7
        constaElImporteDeLaCantidadGarantizada := false } = euros 109000 := by decide

/-- [RITPAJD 44] Los intereses no se computan por más de cinco años, por largo que sea el plazo asegurado. -/
theorem los_intereses_se_computan_con_un_maximo_de_cinco_anios (g : GarantiaReal)
    (h : g.constaElImporteDeLaCantidadGarantizada = true) :
    InteresesComputables g ≤ g.interesesAnuales * 5 := by
  unfold InteresesComputables
  rw [h]
  exact Nat.mul_le_mul_left _ (minCentimos_le_der _ _)

/-- [RITPAJD 44] Asegurar intereses por siete años o por veinte da la misma base: el quinto año es el último que
se computa. -/
theorem el_plazo_asegurado_mas_alla_de_cinco_anios_no_aumenta_la_base (cap interes : Centimos)
    (penas indemn : Centimos) :
    BaseDeLaGarantiaReal
        { capitalGarantizado := cap, interesesAnuales := interes, aniosDeInteresesAsegurados := 7,
          indemnizaciones := indemn, penasPorIncumplimiento := penas } =
      BaseDeLaGarantiaReal
        { capitalGarantizado := cap, interesesAnuales := interes, aniosDeInteresesAsegurados := 20,
          indemnizaciones := indemn, penasPorIncumplimiento := penas } := by
  unfold BaseDeLaGarantiaReal InteresesComputables
  rfl

/-- [RITPAJD 44] Si no consta el importe de la cantidad garantizada, se toman el capital y tres años de intereses
cualquiera que sea el plazo pactado. -/
theorem sin_constar_la_cantidad_se_toman_tres_anios (g : GarantiaReal)
    (h : g.constaElImporteDeLaCantidadGarantizada = false) :
    InteresesComputables g = g.interesesAnuales * 3 := by
  unfold InteresesComputables
  rw [h]

/-- [RITPAJD 44] La base de la garantía nunca baja del capital garantizado. -/
theorem la_base_de_la_garantia_no_baja_del_capital (g : GarantiaReal) :
    g.capitalGarantizado ≤ BaseDeLaGarantiaReal g := by
  unfold BaseDeLaGarantiaReal
  exact Nat.le_add_right_of_le
    (Nat.le_add_right_of_le (Nat.le_add_right_of_le (Nat.le_refl g.capitalGarantizado)))

/-! ## Derechos reales no incluidos y pensiones (arts. 45 y 49) -/

/-- [RITPAJD 45] Capitalización al interés básico del Banco de España de una renta o pensión anual: el capital que
produce esa renta al tipo básico, que el modelo recibe como puntos básicos porque el interés no lo fija el
Reglamento. -/
def CapitalizacionAlInteresBasico (rentaAnual : Centimos) (interesBasico : PuntosBasicos) : Centimos :=
  rentaAnual * 10000 / interesBasico

example : CapitalizacionAlInteresBasico (euros 4000) 400 = euros 100000 := by decide
example : CapitalizacionAlInteresBasico (euros 4000) 500 = euros 80000 := by decide

/-- [RITPAJD 45] Los derechos reales no incluidos en los artículos anteriores se imputan por el capital, precio o
valor pactado si es igual o mayor que la capitalización al interés básico de la renta o pensión anual, y por esta
capitalización si aquél fuese menor. -/
def BaseDeLosDerechosRealesNoIncluidos (capitalPactado capitalizacionAlInteresBasico : Centimos) : Centimos :=
  TransmisionesYActosJuridicos.BaseDeDerechoRealNoIncluido capitalPactado capitalizacionAlInteresBasico

example : BaseDeLosDerechosRealesNoIncluidos (euros 50000) (euros 40000) = euros 50000 := by decide
example : BaseDeLosDerechosRealesNoIncluidos (euros 50000) (euros 60000) = euros 60000 := by decide

/-- [RITPAJD 45] La base del derecho real no incluido nunca baja de la capitalización al interés básico. -/
theorem el_derecho_no_incluido_no_baja_de_la_capitalizacion (p k : Centimos) :
    k ≤ BaseDeLosDerechosRealesNoIncluidos p k := TransmisionesYActosJuridicos.le_maxCentimos_der p k

/-- [RITPAJD 45] Si la capitalización supera el valor pactado, la base es la capitalización: no vale pactar una
renta pequeña para rebajar el impuesto. -/
theorem si_la_capitalizacion_supera_lo_pactado_manda_la_capitalizacion (p k : Centimos) (h : p ≤ k) :
    BaseDeLosDerechosRealesNoIncluidos p k = k :=
  TransmisionesYActosJuridicos.maxCentimos_eq_right h

/-- [RITPAJD 45] La capitalización respeta el orden de las rentas: una renta mayor da un capital mayor. -/
theorem la_capitalizacion_crece_con_la_renta (r r' : Centimos) (i : PuntosBasicos) (h : r ≤ r') :
    CapitalizacionAlInteresBasico r i ≤ CapitalizacionAlInteresBasico r' i := by
  unfold CapitalizacionAlInteresBasico
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 10000 h)

/-- [RITPAJD 49] Base de la pensión vitalicia: el capital resultante de capitalizar la pensión al interés básico, y
de él la parte que, según las reglas del usufructo, corresponda a la edad del pensionista. -/
def BaseDeLaPensionVitalicia (capitalizacionDeUnaAnualidad : Centimos) (edadDelPensionista : Nat)
    (c : TransmisionesYActosJuridicos.Criterios := {}) : Centimos :=
  TransmisionesYActosJuridicos.ValorUsufructoVitalicio capitalizacionDeUnaAnualidad edadDelPensionista c

/-- [RITPAJD 49] Base de la pensión temporal: del capital resultante de capitalizar la pensión, la parte que
corresponda a la duración de la pensión según las reglas del usufructo temporal. -/
def BaseDeLaPensionTemporal (capitalizacionDeUnaAnualidad : Centimos) (aniosDeDuracion : Nat) : Centimos :=
  TransmisionesYActosJuridicos.ValorUsufructoTemporal capitalizacionDeUnaAnualidad aniosDeDuracion

/-- [RITPAJD 49, párrafo segundo] La capitalización se hace sobre la cantidad que corresponda a una anualidad: una
pensión pactada por meses se multiplica por doce antes de capitalizarla. -/
def ImporteAnualDeLaPension (importePorPeriodo : Centimos) (periodosAlAnio : Nat) : Centimos :=
  importePorPeriodo * periodosAlAnio

example : ImporteAnualDeLaPension (euros 500) 12 = euros 6000 := by decide
example : ImporteAnualDeLaPension (euros 1500) 4 = euros 6000 := by decide

/-- [RITPAJD 49, párrafo segundo] El importe anual es el de una anualidad: doce mensualidades o cuatro trimestres
dan la misma base, que es lo que impide liquidar por la pensión de un solo período. -/
theorem el_importe_anual_es_el_de_una_anualidad :
    ImporteAnualDeLaPension (euros 500) 12 = ImporteAnualDeLaPension (euros 1500) 4 := rfl

/-- [RITPAJD 49] Si el importe de la pensión no se cuantifica en unidades monetarias, la base se obtiene
capitalizando el importe anual del salario mínimo interprofesional, que el modelo recibe ya capitalizado, con la
definición del art. 10.5.f) de la LITPAJD. -/
def CapitalizacionDelSalarioMinimo (salarioMinimoInterprofesionalAnualCapitalizado : Centimos) : Centimos :=
  TransmisionesYActosJuridicos.CapitalizacionDelSalarioMinimo salarioMinimoInterprofesionalAnualCapitalizado

example : BaseDeLaPensionVitalicia (euros 200000) 30 = euros 118000 := by decide
example : BaseDeLaPensionTemporal (euros 200000) 10 = euros 40000 := by decide

/-- [RITPAJD 49] La pensión vitalicia sigue las reglas del usufructo vitalicio: queda siempre entre el 10 y el 70
por 100 de la capitalización. -/
theorem la_pension_vitalicia_queda_entre_el_diez_y_el_setenta (x : Centimos) (edad : Nat)
    (c : TransmisionesYActosJuridicos.Criterios) :
    TransmisionesYActosJuridicos.DiezPorCiento x ≤ BaseDeLaPensionVitalicia x edad c ∧
      BaseDeLaPensionVitalicia x edad c ≤ TransmisionesYActosJuridicos.SetentaPorCiento x :=
  TransmisionesYActosJuridicos.usufructo_vitalicio_entre_el_diez_y_el_setenta x edad c

/-- [RITPAJD 49] La pensión temporal no excede del 70 por 100 de la capitalización, por muchos años que dure. -/
theorem la_pension_temporal_no_excede_del_setenta (x : Centimos) (n : Nat) :
    BaseDeLaPensionTemporal x n ≤ TransmisionesYActosJuridicos.SetentaPorCiento x :=
  TransmisionesYActosJuridicos.usufructo_temporal_no_excede_del_setenta x n

/-- [RITPAJD 49] Cuanto mayor es el pensionista, menor es la parte del capital que se le imputa: la pensión
vitalicia de ochenta años se queda en el mínimo del 10 por 100 en las dos lecturas del criterio del usufructo. -/
example : BaseDeLaPensionVitalicia (euros 200000) 80 = euros 20000 := by decide
example : BaseDeLaPensionVitalicia (euros 200000) 80
    { elUnoPorCientoSeRestaDesdeLosDiecinueveAnios := false } = euros 20000 := by decide

/-! ## Excesos de adjudicación (arts. 11 y 32.3) -/

/-- [RITPAJD 11.1.B), 11.2 y 32.3] Datos de un exceso de adjudicación. -/
structure ExcesoDeAdjudicacion where
  /-- Precepto del Código Civil o del Derecho Foral del que resulta el exceso, si es uno de los exceptuados. -/
  preceptoDelCodigoCivilQueLoExceptua : TransmisionesYActosJuridicos.PreceptoDelExceso := .ninguno
  /-- El exceso es efecto patrimonial de la disolución del matrimonio o del cambio de su régimen económico. -/
  disolucionDelMatrimonioOCambioDeRegimen : Bool := false
  /-- Es consecuencia necesaria de la adjudicación a uno de los cónyuges de la vivienda habitual. -/
  consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual : Bool := false
  /-- Valor comprobado de lo adjudicado. -/
  valorAdjudicado : Centimos := 0
  /-- Valor que correspondería al adjudicatario en virtud de su título, comprobado. -/
  valorDelTituloComprobado : Centimos := 0
  /-- Valor declarado del mismo título. -/
  valorDelTituloDeclarado : Centimos := 0
  /-- Los valores declarados son iguales o superiores a los que resultarían del Impuesto sobre el Patrimonio. -/
  losValoresDeclaradosAlcanzanLosDelPatrimonio : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 11.1.B) y 32.3] El exceso de adjudicación declarado se liquida salvo que resulte de los preceptos
exceptuados del Código Civil y del Derecho Foral —arts. 821, 829, 1.056, párrafo segundo, y 1.062, párrafo primero—
o que sea consecuencia necesaria de la adjudicación de la vivienda habitual a uno de los cónyuges en la disolución
del matrimonio o el cambio de régimen económico. -/
def ExcesoDeclaradoLiquidable (e : ExcesoDeAdjudicacion) : Bool :=
  !(TransmisionesYActosJuridicos.ExcesoExceptuado e.preceptoDelCodigoCivilQueLoExceptua) &&
    !(e.disolucionDelMatrimonioOCambioDeRegimen &&
      e.consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual)

/-- [RITPAJD 11.2] Superación del 50 por 100 del valor que correspondería por el título, que el art. 11.2 mide
sobre el exceso: se reutiliza el umbral del art. 7.2.B) de la LITPAJD en vez de duplicarlo, porque el Reglamento
reproduce su letra. -/
abbrev SuperaElCincuentaPorCienDelTitulo := TransmisionesYActosJuridicos.SuperaElCincuentaPorCienDelTitulo

example : SuperaElCincuentaPorCienDelTitulo (euros 160000) (euros 100000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 50000) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 1350001) (euros 900000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 1350000) (euros 900000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 15001) (euros 10000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 15000) (euros 10000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 50001) (euros 100000) = false := by decide

/-- [RITPAJD 11.2] En las sucesiones por causa de muerte el exceso comprobado se liquida como transmisión
patrimonial onerosa cuando el valor comprobado de lo adjudicado excede del 50 por 100 del que correspondería por el
título, salvo que los valores declarados sean iguales o superiores a los del Impuesto sobre el Patrimonio; el
umbral y la salvedad son los mismos del art. 7.2.B) de la LITPAJD y se reutilizan, y se mantienen las excepciones
del Código Civil y del Derecho Foral del art. 11.1.B), que son reglas de la partición y no del modo de fijar el
valor. No se aplica la exclusión del art. 32.3, que el texto reserva a los excesos declarados. -/
def ExcesoComprobadoEnSucesionLiquidable (c : TransmisionesYActosJuridicos.Criterios := {})
    (e : ExcesoDeAdjudicacion) : Bool :=
  !(TransmisionesYActosJuridicos.ExcesoExceptuado e.preceptoDelCodigoCivilQueLoExceptua) &&
    !e.losValoresDeclaradosAlcanzanLosDelPatrimonio &&
    SuperaElCincuentaPorCienDelTitulo e.valorAdjudicado
      (TransmisionesYActosJuridicos.ValorDelTituloEnElExceso c e.valorDelTituloComprobado
        e.valorDelTituloDeclarado)

example : ExcesoDeclaradoLiquidable {} = true := by decide
example : ExcesoDeclaradoLiquidable { preceptoDelCodigoCivilQueLoExceptua := .articulo821 } = false := by decide
example :
    ExcesoDeclaradoLiquidable {
      preceptoDelCodigoCivilQueLoExceptua := .articulo1062ParrafoPrimero } = false := by decide
example :
    ExcesoDeclaradoLiquidable {
      preceptoDelCodigoCivilQueLoExceptua := .derechoForalDelMismoFundamento } = false := by decide
example :
    ExcesoDeclaradoLiquidable {
      disolucionDelMatrimonioOCambioDeRegimen := true
      consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := true } = false := by decide
example :
    ExcesoDeclaradoLiquidable {
      disolucionDelMatrimonioOCambioDeRegimen := true
      consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := false } = true := by decide
example :
    ExcesoComprobadoEnSucesionLiquidable {}
      { valorAdjudicado := euros 160000, valorDelTituloComprobado := euros 100000,
        valorDelTituloDeclarado := euros 100000 } = true := by decide
example :
    ExcesoComprobadoEnSucesionLiquidable {}
      { valorAdjudicado := euros 50000, valorDelTituloComprobado := euros 100000,
        valorDelTituloDeclarado := euros 100000 } = false := by decide
example :
    ExcesoComprobadoEnSucesionLiquidable {}
      { valorAdjudicado := euros 150000, valorDelTituloComprobado := euros 100000,
        valorDelTituloDeclarado := euros 100000 } = false := by decide

/-- [RITPAJD 11.1.B)] El exceso que resulta de los preceptos exceptuados no se liquida, ni declarado ni comprobado
en una sucesión. -/
theorem el_exceso_exceptuado_no_se_liquida (c : TransmisionesYActosJuridicos.Criterios)
    (e : ExcesoDeAdjudicacion)
    (h : TransmisionesYActosJuridicos.ExcesoExceptuado e.preceptoDelCodigoCivilQueLoExceptua = true) :
    ExcesoDeclaradoLiquidable e = false ∧ ExcesoComprobadoEnSucesionLiquidable c e = false := by
  have hd : ExcesoDeclaradoLiquidable e = false := by
    unfold ExcesoDeclaradoLiquidable
    rw [h]
    simp
  refine ⟨hd, ?_⟩
  unfold ExcesoComprobadoEnSucesionLiquidable
  rw [h]
  rfl

/-- [RITPAJD 32.3] El exceso que es consecuencia necesaria de adjudicar la vivienda habitual a un cónyuge en la
disolución del matrimonio o el cambio de régimen económico no se liquida. -/
theorem el_exceso_de_la_vivienda_habitual_no_se_liquida (e : ExcesoDeAdjudicacion)
    (h1 : e.disolucionDelMatrimonioOCambioDeRegimen = true)
    (h2 : e.consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual = true) :
    ExcesoDeclaradoLiquidable e = false := by
  unfold ExcesoDeclaradoLiquidable
  rw [h1, h2]
  simp

/-- [RITPAJD 32.3 frente a 11.2] La exclusión de la vivienda habitual se reserva a los excesos declarados: si la
comprobación hace aflorar un exceso de los que se liquidan en la sucesión, tributa aunque la adjudicación sea la de la
vivienda habitual en la disolución del matrimonio o el cambio de régimen económico. -/
theorem la_vivienda_habitual_excluye_el_declarado_pero_no_el_comprobado (e : ExcesoDeAdjudicacion)
    (hd : e.disolucionDelMatrimonioOCambioDeRegimen = true)
    (hc : e.consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual = true)
    (hp : e.preceptoDelCodigoCivilQueLoExceptua = .ninguno)
    (hn : e.losValoresDeclaradosAlcanzanLosDelPatrimonio = false)
    (hu : e.valorAdjudicado * 100 > e.valorDelTituloComprobado * 150) :
    ExcesoDeclaradoLiquidable e = false ∧ ExcesoComprobadoEnSucesionLiquidable {} e = true := by
  have hdecl : ExcesoDeclaradoLiquidable e = false := by
    unfold ExcesoDeclaradoLiquidable
    rw [hd, hc]
    simp
  refine ⟨hdecl, ?_⟩
  have hv : TransmisionesYActosJuridicos.ValorDelTituloEnElExceso {}
      e.valorDelTituloComprobado e.valorDelTituloDeclarado = e.valorDelTituloComprobado := rfl
  have hs : SuperaElCincuentaPorCienDelTitulo e.valorAdjudicado e.valorDelTituloComprobado = true := by
    exact decide_eq_true hu
  unfold ExcesoComprobadoEnSucesionLiquidable
  rw [hp, hn, hv, hs]
  rfl

/-- [RITPAJD 32.3] La disolución del matrimonio por sí sola no excluye el exceso si no es consecuencia necesaria de
la adjudicación de la vivienda habitual: la adjudicación de otro bien en exceso sigue liquidándose. -/
theorem la_disolucion_sin_la_vivienda_habitual_deja_el_exceso (e : ExcesoDeAdjudicacion)
    (h1 : e.disolucionDelMatrimonioOCambioDeRegimen = true)
    (h2 : e.consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual = false)
    (hp : e.preceptoDelCodigoCivilQueLoExceptua = .ninguno) :
    ExcesoDeclaradoLiquidable e = true := by
  unfold ExcesoDeclaradoLiquidable
  rw [h1, h2, hp]
  rfl

/-- [RITPAJD 11.2] El exceso comprobado en una sucesión no se liquida si no supera la mitad de lo que
corresponde por el título: el umbral se mide sobre el exceso, no sobre el título. -/
theorem el_exceso_comprobado_exige_superar_el_cincuenta_por_cien (e : ExcesoDeAdjudicacion)
    (h : e.valorAdjudicado * 100 ≤ e.valorDelTituloComprobado * 150) :
    ExcesoComprobadoEnSucesionLiquidable {} e = false := by
  have hv : TransmisionesYActosJuridicos.ValorDelTituloEnElExceso {}
      e.valorDelTituloComprobado e.valorDelTituloDeclarado = e.valorDelTituloComprobado := rfl
  have hno : SuperaElCincuentaPorCienDelTitulo e.valorAdjudicado e.valorDelTituloComprobado = false :=
    decide_eq_false (Nat.not_lt.mpr h)
  unfold ExcesoComprobadoEnSucesionLiquidable
  rw [hv, hno]
  simp

/-- [RITPAJD 11.2] Si los valores declarados alcanzan los del Impuesto sobre el Patrimonio, el exceso comprobado no
se liquida por alto que sea el valor adjudicado. -/
theorem los_valores_del_patrimonio_excluyen_el_exceso_comprobado (e : ExcesoDeAdjudicacion)
    (h : e.losValoresDeclaradosAlcanzanLosDelPatrimonio = true) :
    ExcesoComprobadoEnSucesionLiquidable {} e = false := by
  unfold ExcesoComprobadoEnSucesionLiquidable
  rw [h]
  simp

/-- [RITPAJD 11.2] El exceso comprobado se liquida por el concepto de transmisión patrimonial onerosa, no por el de
operaciones societarias. -/
theorem el_exceso_se_liquida_por_transmisiones_onerosas :
    ExcesoComprobadoEnSucesionLiquidable {}
        { valorAdjudicado := euros 160000, valorDelTituloComprobado := euros 100000,
          valorDelTituloDeclarado := euros 100000 } = true ∧
      ModalidadTPO ≠ ModalidadOS := by
  refine ⟨by decide, ?_⟩
  decide

/-! ## Disolución de comunidades de bienes (arts. 60 y 61) -/

/-- [RITPAJD 60.1] Liquidaciones que produce la adquisición proindiviso de bienes por dos o más personas: la de la
propia adquisición y, si se hace constar la finalidad de realizar con los bienes actividades empresariales, la de
la convención para constituir una comunidad de bienes sujeta a operaciones societarias. -/
def LiquidacionesDeLaAdquisicionProindiviso (seHaceConstarLaFinalidadEmpresarial : Bool) : List Modalidad :=
  if seHaceConstarLaFinalidadEmpresarial
  then [.transmisionesPatrimonialesOnerosas, .operacionesSocietarias]
  else [.transmisionesPatrimonialesOnerosas]

example : LiquidacionesDeLaAdquisicionProindiviso false = [.transmisionesPatrimonialesOnerosas] := by decide
example :
    LiquidacionesDeLaAdquisicionProindiviso true =
      [.transmisionesPatrimonialesOnerosas, .operacionesSocietarias] := by decide

/-- [RITPAJD 60.1] La comunidad de bienes se liquida con independencia de la adquisición: la finalidad empresarial
añade la operación societaria a la transmisión patrimonial onerosa, no la sustituye. -/
theorem la_comunidad_se_liquida_ademas_de_la_adquisicion :
    ModalidadTPO ∈ LiquidacionesDeLaAdquisicionProindiviso true ∧
      ModalidadOS ∈ LiquidacionesDeLaAdquisicionProindiviso true := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RITPAJD 60.2] La venta de participaciones indivisas de un buque con reserva de otra u otras por el vendedor se
liquida, con independencia de la transmisión, por el concepto de constitución de sociedad. -/
def LiquidacionesDeLaVentaDeParticipacionesDeBuque (seReservaOtrasParticipacionesElVendedor : Bool) :
    List Modalidad :=
  match seReservaOtrasParticipacionesElVendedor with
  | true => [.transmisionesPatrimonialesOnerosas, .operacionesSocietarias]
  | false => [.transmisionesPatrimonialesOnerosas]

/-- [RITPAJD 60.2] Sin reserva de participaciones no hay constitución de sociedad que liquidar. -/
theorem sin_reserva_no_hay_constitucion_de_sociedad :
    LiquidacionesDeLaVentaDeParticipacionesDeBuque false =
      [.transmisionesPatrimonialesOnerosas] := rfl

/-- [RITPAJD 61] Comunidad de bienes que se disuelve. -/
structure DisolucionDeCondominio where
  /-- La comunidad resultó gravada en su constitución. -/
  laComunidadResultoGravadaEnSuConstitucion : Bool := false
  /-- La comunidad ha realizado actividades empresariales. -/
  realizoActividadesEmpresariales : Bool := false
  /-- Las adjudicaciones guardan la debida proporción con las cuotas de titularidad. -/
  lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas : Bool := true
  /-- Valor de los bienes, derechos o porciones adjudicados a cada comunero. -/
  valorDeLoAdjudicadoACadaComunero : Centimos := 0
  deriving Repr, DecidableEq

/-- [RITPAJD 61.1 y 61.2] Concepto por el que se liquida la disolución: por operaciones societarias si la comunidad
resultó gravada en su constitución, que es lo que la equipara a la disolución de sociedades; por ninguno del
impuesto si las adjudicaciones guardan la debida proporción con las cuotas, supuesto en que sólo tributa, en su
caso, por actos jurídicos documentados; y por transmisiones patrimoniales onerosas en el exceso de adjudicación de
los demás casos.
Interpretación: lo que el art. 11.1.B) grava es el exceso de adjudicación declarado, así que la proporción con las
cuotas es la que decide: si se guarda no hay exceso que liquidar y la actividad empresarial de la comunidad no
convierte por sí sola la división en una transmisión; si no se guarda, tributa el exceso. La exigencia del art.
61.2 de que la comunidad «no haya realizado actividades empresariales» se recoge en la bifurcación
`laActividadEmpresarialNoImpideLaDisolucionSinExceso`, porque leída como condición acumulativa gravaría una
división sin exceso alguno.
Caso: dos hermanos que recibieron por herencia un local al 50 por 100 y lo explotaron en común se lo adjudican el
uno al 60 por 100 y el otro al 40 por 100: el 10 por 100 de exceso tributa por transmisiones patrimoniales onerosas;
si se lo repartieran al 50 por 100, no tributaría, aunque lo hayan explotado en común.
Fuente: RITPAJD arts. 11.1.B) y 61 (BOE-A-1995-15071). -/
def ConceptoDeLaDisolucion (c : Criterios := {}) (d : DisolucionDeCondominio) : Option Modalidad :=
  if d.laComunidadResultoGravadaEnSuConstitucion then some .operacionesSocietarias
  else if d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas then
    (if c.laActividadEmpresarialNoImpideLaDisolucionSinExceso then none
      else if d.realizoActividadesEmpresariales then some .transmisionesPatrimonialesOnerosas else none)
  else some .transmisionesPatrimonialesOnerosas

example : ConceptoDeLaDisolucion {} {} = none := by decide
example : ConceptoDeLaDisolucion {} { laComunidadResultoGravadaEnSuConstitucion := true } =
    some .operacionesSocietarias := by decide
example : ConceptoDeLaDisolucion {} { realizoActividadesEmpresariales := true } = none := by decide
example :
    ConceptoDeLaDisolucion { laActividadEmpresarialNoImpideLaDisolucionSinExceso := false }
      { realizoActividadesEmpresariales := true } = some .transmisionesPatrimonialesOnerosas := by decide
example :
    ConceptoDeLaDisolucion {} { lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas := false } =
      some .transmisionesPatrimonialesOnerosas := by decide
example :
    ConceptoDeLaDisolucion {} { laComunidadResultoGravadaEnSuConstitucion := true, realizoActividadesEmpresariales := true }
      = some .operacionesSocietarias := by decide

/-- [RITPAJD 61.1] La comunidad gravada en su constitución se disuelve como una sociedad: tributa por operaciones
societarias por el importe de lo adjudicado a cada comunero. -/
theorem la_comunidad_gravada_se_disuelve_como_sociedad (c : Criterios) (d : DisolucionDeCondominio)
    (h : d.laComunidadResultoGravadaEnSuConstitucion = true) :
    ConceptoDeLaDisolucion c d = some .operacionesSocietarias := by
  unfold ConceptoDeLaDisolucion
  rw [h]
  rfl

/-- [RITPAJD 61.2] La comunidad que no realizó actividades empresariales y reparte en proporción a las cuotas no
tributa por el impuesto: sólo queda, en su caso, el gravamen documental. -/
theorem la_comunidad_no_empresarial_y_proporcionada_no_tributa (d : DisolucionDeCondominio)
    (h1 : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (h2 : d.realizoActividadesEmpresariales = false)
    (h3 : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = true) :
    ConceptoDeLaDisolucion {} d = none := by
  unfold ConceptoDeLaDisolucion
  rw [h1, h2, h3]
  rfl

/-- [RITPAJD 61.2] La comunidad que sí realizó actividades empresariales pero reparte en proporción a las cuotas
tampoco tributa: sin exceso de adjudicación no hay transmisión que liquidar y la letra del art. 61.2 no puede
crear un hecho imponible que el art. 11.1.B) no contempla. -/
theorem la_comunidad_empresarial_y_proporcionada_no_tributa (d : DisolucionDeCondominio)
    (h1 : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (h2 : d.realizoActividadesEmpresariales = true)
    (h3 : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = true) :
    ConceptoDeLaDisolucion {} d = none := by
  unfold ConceptoDeLaDisolucion
  rw [h1, h2, h3]
  rfl

/-- [RITPAJD 61.2] La lectura alternativa del art. 61.2, que exige además la ausencia de actividad empresarial,
liquida por transmisiones patrimoniales onerosas la comunidad empresarial que reparte en proporción: es lo que
decide la bifurcación, que la lectura adoptada rechaza. -/
theorem la_letra_del_61_2_liquidaria_la_comunidad_empresarial_proporcionada (d : DisolucionDeCondominio)
    (h1 : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (h2 : d.realizoActividadesEmpresariales = true)
    (h3 : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = true) :
    ConceptoDeLaDisolucion { laActividadEmpresarialNoImpideLaDisolucionSinExceso := false } d =
      some .transmisionesPatrimonialesOnerosas := by
  unfold ConceptoDeLaDisolucion
  rw [h1, h2, h3]
  rfl

/-- [RITPAJD 61.2] La proporción con las cuotas de titularidad es lo que decide: si la comunidad reparte en exceso,
el exceso tributa por transmisiones patrimoniales onerosas, haya realizado o no actividades empresariales. -/
theorem la_comunidad_que_no_guarda_la_proporcion_tributa_por_el_exceso (c : Criterios)
    (d : DisolucionDeCondominio)
    (h1 : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (h3 : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = false) :
    ConceptoDeLaDisolucion c d = some .transmisionesPatrimonialesOnerosas := by
  unfold ConceptoDeLaDisolucion
  rw [h1, h3]
  rfl

/-! ## Incompatibilidad con el IVA y coordinación con los actos jurídicos documentados (arts. 12.2, 31, 33, 73 y 74) -/

/-- [RITPAJD 12.2] La condición resolutoria explícita que garantiza el precio aplazado en una transmisión
empresarial de bien inmueble sujeta y no exenta al IVA no tributa ni por ese impuesto ni por transmisiones
patrimoniales, y lo
mismo la hipoteca del precio aplazado sobre los mismos bienes; el Reglamento reproduce el art. 7.3 de la LITPAJD,
cuya definición se reutiliza. -/
theorem la_condicion_resolutoria_de_la_transmision_empresarial_no_tributa
    (g : TransmisionesYActosJuridicos.GarantiaDelPrecioAplazado)
    (h : g.transmisionEmpresarialSujetaYNoExentaAlIVA = true)
    (hc : g.condicionResolutoriaExplicita = true) :
    TransmisionesYActosJuridicos.SujetaLaGarantiaDelPrecio g = false :=
  TransmisionesYActosJuridicos.la_garantia_en_transmision_empresarial_no_tributa g h hc

/-- [RITPAJD 12.3] Si la transmisión empresarial de inmuebles queda exenta en el IVA y tributa por transmisiones
patrimoniales onerosas, también tributa por esa modalidad la constitución de la condición resolutoria de la
compraventa en garantía del precio aplazado, siempre que el gravamen proceda en función de la naturaleza de la
persona o entidad que la constituya. -/
def SujetaLaCondicionResolutoriaPorTpo (laTransmisionTributaPorTpo
    procedeElGravamenPorLaNaturalezaDeLaPersonaQueLaConstituye : Bool) : Bool :=
  laTransmisionTributaPorTpo && procedeElGravamenPorLaNaturalezaDeLaPersonaQueLaConstituye

example : SujetaLaCondicionResolutoriaPorTpo true true = true := by decide
example : SujetaLaCondicionResolutoriaPorTpo true false = false := by decide
example : SujetaLaCondicionResolutoriaPorTpo false true = false := by decide

/-- [RITPAJD 12.3] Exenta la transmisión en el IVA, la condición resolutoria sólo tributa por transmisiones
patrimoniales onerosas si además el gravamen depende de la naturaleza del constituyente: sin esa segunda condición no
hay liquidación por la modalidad. -/
theorem la_condicion_resolutoria_exenta_en_iva_solo_tributa_si_depende_del_constituyente (t : Bool) :
    SujetaLaCondicionResolutoriaPorTpo t false = false := by
  unfold SujetaLaCondicionResolutoriaPorTpo
  simp

/-- [RITPAJD 31.2] Datos de la operación a efectos de la no sujeción por el Impuesto sobre el Valor Añadido; el
Reglamento reproduce el art. 7.5 de la LITPAJD, cuya definición se reutiliza. -/
abbrev OperacionConIVA := TransmisionesYActosJuridicos.OperacionConIVA

/-- [RITPAJD 31.1 y 31.2] Hecho imponible de la modalidad de transmisiones patrimoniales onerosas en el Reglamento:
el acto tiene que estar consignado expresamente y no estar amparado por la no sujeción por IVA. -/
structure HechoImponibleTPO where
  /-- El acto o contrato está consignado expresamente en el texto refundido o en el Reglamento. -/
  consignadoExpresamente : Bool := false
  /-- Datos de la operación a efectos de la no sujeción por IVA. -/
  operacion : OperacionConIVA := {}
  deriving Repr, DecidableEq

/-- [RITPAJD 31.1 y 31.2] Están sujetos por transmisiones patrimoniales onerosas los actos consignados
expresamente, salvo que sean operaciones de empresarios o profesionales o entregas y prestaciones sujetas al IVA, con
las excepciones de los inmuebles exentos y del patrimonio empresarial no sujeto. -/
def SujetaPorTpo (h : HechoImponibleTPO) : Bool :=
  h.consignadoExpresamente && !TransmisionesYActosJuridicos.NoSujetaPorIVA h.operacion

example : SujetaPorTpo {} = false := by decide
example : SujetaPorTpo { consignadoExpresamente := true } = true := by decide
example :
    SujetaPorTpo {
      consignadoExpresamente := true
      operacion := { transmitenteEmpresarioOProfesional := true } } = false := by decide
example :
    SujetaPorTpo {
      consignadoExpresamente := true
      operacion := { inmueble := true, entregaOArrendamientoDeInmueble := true, exentaEnIVA := true } } = true := by
  decide

/-- [RITPAJD 31.1] El Reglamento no sujeta por transmisiones patrimoniales onerosas ningún acto que no esté
consignado expresamente: la tipicidad es una condición necesaria de la sujeción. -/
theorem sin_tipicidad_no_hay_sujecion (h : HechoImponibleTPO) (hc : h.consignadoExpresamente = false) :
    SujetaPorTpo h = false := by
  unfold SujetaPorTpo
  rw [hc]
  rfl

/-- [RITPAJD 31.2] La entrega de un inmueble exenta del IVA queda sujeta por transmisiones patrimoniales onerosas
cuando el acto está consignado: es la excepción que el Reglamento mantiene junto a la no sujeción general. -/
theorem la_entrega_de_inmueble_exenta_de_iva_queda_sujeta (h : HechoImponibleTPO)
    (hc : h.consignadoExpresamente = true) (he : h.operacion.exentaEnIVA = true)
    (hr : h.operacion.renunciaALaExencion = false) (hi : h.operacion.inmueble = true)
    (hentrega : h.operacion.entregaOArrendamientoDeInmueble = true) : SujetaPorTpo h = true := by
  unfold SujetaPorTpo
  rw [hc, TransmisionesYActosJuridicos.inmueble_exento_de_iva_queda_sujeto h.operacion he hr hi (Or.inl hentrega)]
  rfl

/-- [RITPAJD 31.2] La operación sujeta al IVA de un empresario o profesional no se liquida además por transmisiones
patrimoniales onerosas: es la incompatibilidad entre los dos tributos. -/
theorem la_operacion_no_exenta_sujeta_al_iva_no_tributa_por_tpo (h : HechoImponibleTPO)
    (hc : h.consignadoExpresamente = true) (hx : h.operacion.exentaEnIVA = false)
    (hs : h.operacion.sujetaAlIVA = true)
    (hp : h.operacion.patrimonioEmpresarialNoSujetoAlIVA = false) : SujetaPorTpo h = false := by
  unfold SujetaPorTpo
  rw [hc]
  simp [TransmisionesYActosJuridicos.NoSujetaPorIVA, hx, hs, hp]

/-- [RITPAJD 33] Transmisión empresarial de bienes inmuebles a efectos del Impuesto sobre el Valor Añadido. -/
structure TransmisionEmpresarialDeInmueble where
  /-- Está sujeta y no exenta al IVA. -/
  sujetaYNoExentaAlIVA : Bool := false
  /-- Se renuncia a la exención del IVA conforme a su normativa. -/
  seRenunciaALaExencionDelIVA : Bool := false
  /-- A pesar de todo, se autoliquidó por transmisiones patrimoniales onerosas. -/
  seAutoliquidoPorTpo : Bool := false
  /-- Se repercutió indebidamente el IVA en una transmisión que debía liquidarse por transmisiones onerosas. -/
  seRepercutioElIVAIndebidamente : Bool := false
  deriving Repr, DecidableEq

/-- [RITPAJD 33.1] Todas las transmisiones empresariales de inmuebles sujetas y no exentas al IVA se liquidan sin
excepción por dicho tributo, y lo mismo cuando se renuncia a la exención. -/
def SeLiquidaPorIVA (t : TransmisionEmpresarialDeInmueble) : Bool :=
  t.sujetaYNoExentaAlIVA || t.seRenunciaALaExencionDelIVA

/-- [RITPAJD 33.1] Lo que no se liquida por IVA se liquida por transmisiones patrimoniales onerosas. -/
def SeLiquidaPorTpoLaTransmision (t : TransmisionEmpresarialDeInmueble) : Bool := !SeLiquidaPorIVA t

/-- [RITPAJD 33.2] Aunque se autoliquide por transmisiones patrimoniales onerosas, el sujeto pasivo no queda
eximido de sus obligaciones por IVA. -/
def SubsisteLaObligacionPorIVA (t : TransmisionEmpresarialDeInmueble) : Bool :=
  t.seAutoliquidoPorTpo && SeLiquidaPorIVA t

/-- [RITPAJD 33.2] En ese caso procede la devolución de los ingresos indebidos por transmisiones patrimoniales
onerosas. -/
def ProcedeLaDevolucionDeLosIngresosIndebidos (t : TransmisionEmpresarialDeInmueble) : Bool :=
  t.seAutoliquidoPorTpo && SeLiquidaPorIVA t

/-- [RITPAJD 33.3] Si procediendo la liquidación por transmisiones onerosas se repercutió indebidamente el IVA, el
vendedor tiene derecho a la devolución de los ingresos indebidos por IVA. -/
def ProcedeLaDevolucionDelIVARepercutidoIndebidamente (t : TransmisionEmpresarialDeInmueble) : Bool :=
  t.seRepercutioElIVAIndebidamente && SeLiquidaPorTpoLaTransmision t

example : SeLiquidaPorIVA { sujetaYNoExentaAlIVA := true } = true := by decide
example : SeLiquidaPorIVA { seRenunciaALaExencionDelIVA := true } = true := by decide
example : SeLiquidaPorIVA {} = false := by decide
example : SeLiquidaPorTpoLaTransmision {} = true := by decide
example : SubsisteLaObligacionPorIVA { sujetaYNoExentaAlIVA := true, seAutoliquidoPorTpo := true } = true := by
  decide
example :
    ProcedeLaDevolucionDelIVARepercutidoIndebidamente
      { seRepercutioElIVAIndebidamente := true } = true := by decide

/-- [RITPAJD 33.2] La autoliquidación por transmisiones patrimoniales onerosas de una transmisión que debía
liquidarse por IVA no exime de las obligaciones por IVA ni impide pedir la devolución de lo ingresado. -/
theorem la_autoliquidacion_por_tpo_no_exime_de_las_obligaciones_por_iva
    (t : TransmisionEmpresarialDeInmueble) (ha : t.seAutoliquidoPorTpo = true)
    (hi : SeLiquidaPorIVA t = true) :
    SubsisteLaObligacionPorIVA t = true ∧ ProcedeLaDevolucionDeLosIngresosIndebidos t = true := by
  unfold SubsisteLaObligacionPorIVA ProcedeLaDevolucionDeLosIngresosIndebidos
  rw [ha, hi]
  exact ⟨rfl, rfl⟩

/-- [RITPAJD 33.1] La renuncia a la exención del IVA basta para que la transmisión se liquide por IVA y no por
transmisiones patrimoniales onerosas. -/
theorem la_renuncia_a_la_exencion_liquida_por_iva (t : TransmisionEmpresarialDeInmueble)
    (h : t.seRenunciaALaExencionDelIVA = true) : SeLiquidaPorTpoLaTransmision t = false := by
  unfold SeLiquidaPorTpoLaTransmision SeLiquidaPorIVA
  rw [h]
  simp

/-- [RITPAJD 73] La no sujeción por transmisiones patrimoniales onerosas de la condición resolutoria explícita de
las transmisiones empresariales del art. 12.2 no impide la cuota gradual de actos jurídicos documentados cuando el
documento cumple el art. 72. -/
def SujetaLaCondicionResolutoriaALaCuotaGradual (p : PrimeraCopia) : Bool :=
  SujetaALaCuotaGradual { p with sujetoATpoOOs := false }

/-- [RITPAJD 73] Una condición resolutoria explícita de una transmisión empresarial no sujeta a transmisiones
onerosas tributa, si es inscribible y tiene objeto valuable, por la cuota gradual del documento. -/
theorem la_condicion_resolutoria_tributa_por_la_cuota_gradual :
    SujetaLaCondicionResolutoriaALaCuotaGradual { sujetoATpoOOs := true } = true := by decide

/-- [RITPAJD 74] Sujeción del préstamo a efectos de su primera copia: por transmisiones patrimoniales onerosas o
por el Impuesto sobre el Valor Añadido. -/
inductive SujecionDelPrestamo where
  /-- El préstamo está sujeto a transmisiones patrimoniales onerosas. -/
  | sujetoATpo
  /-- El préstamo está sujeto al Impuesto sobre el Valor Añadido. -/
  | sujetoAlIVA
  deriving Repr, DecidableEq

/-- [RITPAJD 74] Las primeras copias de escrituras de préstamo no soportan la cuota gradual si el préstamo está
sujeto a transmisiones patrimoniales onerosas [74.1] y sí la soportan si está sujeto al IVA y son inscribibles en el
Registro de la Propiedad o en el Mercantil [74.2]. -/
def SujetaLaPrimeraCopiaDeUnPrestamo (s : SujecionDelPrestamo) (inscribible : Bool) : Bool :=
  match s with
  | .sujetoATpo => false
  | .sujetoAlIVA => inscribible

example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoATpo true = false := by decide
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoAlIVA true = true := by decide
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoAlIVA false = false := by decide

/-- [RITPAJD 74.1] El préstamo sujeto a transmisiones patrimoniales onerosas ya tributa por esa modalidad: su
primera copia no soporta además la cuota gradual, sea o no inscribible. -/
theorem el_prestamo_sujeto_a_tpo_no_soporta_la_cuota_gradual (i : Bool) :
    SujetaLaPrimeraCopiaDeUnPrestamo .sujetoATpo i = false := by cases i <;> rfl

/-- [RITPAJD 74.2] El préstamo sujeto al IVA sólo soporta la cuota gradual si la escritura es inscribible: sin
inscripción no hay cuota. -/
theorem el_prestamo_sujeto_al_iva_sin_inscripcion_no_tributa :
    SujetaLaPrimeraCopiaDeUnPrestamo .sujetoAlIVA false = false := rfl

/-! ## Plazo de presentación (arts. 102 y 102 bis) -/

/-- [RITPAJD 102.1] El plazo para presentar las declaraciones-liquidaciones junto con el documento o la declaración
sustitutiva es de treinta días hábiles desde que se cause el acto o contrato. -/
def plazoDePresentacionEnDiasHabiles : Nat := 30

/-- [RITPAJD 102.1] Documento que se presenta a liquidación. -/
inductive Documento where
  /-- Documento notarial o privado. -/
  | notarialOPrivado
  /-- Documento judicial. -/
  | judicial
  deriving Repr, DecidableEq

/-- [RITPAJD 102.1] Día en que se entiende causado el acto o contrato: el de su otorgamiento y, en los documentos
judiciales, el de firmeza de la resolución judicial. -/
def InicioDelPlazo : Documento → Dia → Dia → Dia
  | .judicial, _, fechaDeFirmeza => fechaDeFirmeza
  | .notarialOPrivado, fechaDelActo, _ => fechaDelActo

/-- [RITPAJD 102.1] La presentación cae dentro del plazo si no transcurren más de treinta días hábiles desde que se
causó el acto, con el cómputo de `LeyEspanola.Nucleo.Calendario`. -/
def DentroDelPlazoDePresentacion (cal : Calendario) (doc : Documento) (fechaDelActo fechaDeFirmeza
    fechaDePresentacion : Dia) : Prop :=
  cal.DentroDeHabiles (InicioDelPlazo doc fechaDelActo fechaDeFirmeza) fechaDePresentacion
    plazoDePresentacionEnDiasHabiles

instance (cal : Calendario) (doc : Documento) (a f p : Dia) :
    Decidable (DentroDelPlazoDePresentacion cal doc a f p) :=
  inferInstanceAs
    (Decidable (cal.DentroDeHabiles (InicioDelPlazo doc a f) p plazoDePresentacionEnDiasHabiles))

example : DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 30 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 31 := by decide
example : DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 46 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 49 := by decide
example : DentroDelPlazoDePresentacion Calendario.naturales .judicial 0 10 40 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .judicial 0 10 41 := by decide

/-- [RITPAJD 102.1] Con el calendario de días naturales el plazo equivale a treinta días contados desde el día
siguiente al del acto. -/
theorem con_dias_naturales_el_plazo_son_treinta_dias (doc : Documento) (a f p : Dia) :
    DentroDelPlazoDePresentacion Calendario.naturales doc a f p ↔
      InicioDelPlazo doc a f < p ∧ p ≤ InicioDelPlazo doc a f + 30 := by
  unfold DentroDelPlazoDePresentacion plazoDePresentacionEnDiasHabiles
  exact Calendario.dentroDeHabiles_naturales _ _ _

/-- [RITPAJD 102.1] En los documentos judiciales el plazo no corre desde la fecha del acto, sino desde la firmeza de
la resolución: la misma presentación puede estar en plazo como documento judicial y fuera de plazo como privado. -/
theorem el_documento_judicial_cuenta_desde_la_firmeza (a f : Dia) :
    InicioDelPlazo .judicial a f = f := rfl

example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 10 40 := by decide

/-- [RITPAJD 102.2 a 102.5] Litigio promovido sobre la transmisión. -/
structure Litigio where
  /-- Se ha interpuesto demanda sobre la transmisión. -/
  demandaInterpuesta : Bool := false
  /-- Meses que las partes han dejado de instar la continuación del litigio. -/
  mesesSinInstarLaContinuacion : Nat := 0
  deriving Repr, DecidableEq

/-- [RITPAJD 102.2] El litigio no interrumpe el plazo de presentación. -/
def SeInterrumpeElPlazoDePresentacion (_ : Litigio) : Bool := false

/-- [RITPAJD 102.2] El sujeto pasivo puede suspender la práctica de la autoliquidación desde la interposición de la
demanda hasta el día siguiente a la firmeza de la resolución. -/
def PuedeSuspenderseLaAutoliquidacion (l : Litigio) : Bool := l.demandaInterpuesta

/-- [RITPAJD 102.5] La suspensión de la autoliquidación interrumpe el plazo de prescripción de la acción de la
Administración para liquidar. -/
def SeInterrumpeLaPrescripcion (l : Litigio) : Bool := PuedeSuspenderseLaAutoliquidacion l

/-- [RITPAJD 102.4] Meses de inactividad tras los que la Administración puede exigir la práctica de las
autoliquidaciones. -/
def mesesDeInactividadQuePermitenExigirLaAutoliquidacion : Nat := 6

/-- [RITPAJD 102.4] Si las partes dejan de instar la continuación del litigio durante seis meses, la Administración
puede exigir la práctica de las autoliquidaciones con los ingresos que procedan. -/
def LaAdministracionPuedeExigirLaAutoliquidacion (l : Litigio) : Bool :=
  decide (mesesDeInactividadQuePermitenExigirLaAutoliquidacion ≤ l.mesesSinInstarLaContinuacion)

example : LaAdministracionPuedeExigirLaAutoliquidacion { mesesSinInstarLaContinuacion := 5 } = false := by decide
example : LaAdministracionPuedeExigirLaAutoliquidacion { mesesSinInstarLaContinuacion := 6 } = true := by decide

/-- [RITPAJD 102.2] Aunque se interponga demanda sobre la transmisión, el plazo de presentación no se interrumpe: lo
que el precepto permite es suspender la práctica de la autoliquidación, no detener el plazo. -/
theorem el_litigio_no_interrumpe_el_plazo_pero_permite_suspender (l : Litigio)
    (h : l.demandaInterpuesta = true) :
    SeInterrumpeElPlazoDePresentacion l = false ∧ PuedeSuspenderseLaAutoliquidacion l = true := by
  have hsusp : PuedeSuspenderseLaAutoliquidacion l = true := h
  exact ⟨rfl, hsusp⟩

/-- [RITPAJD 102.5] Interponer la demanda permite suspender la autoliquidación e interrumpe la prescripción de la
acción de la Administración. -/
theorem la_demanda_suspende_la_autoliquidacion_e_interrumpe_la_prescripcion (l : Litigio)
    (h : l.demandaInterpuesta = true) :
    PuedeSuspenderseLaAutoliquidacion l = true ∧ SeInterrumpeLaPrescripcion l = true := by
  have h1 : PuedeSuspenderseLaAutoliquidacion l = true := h
  unfold SeInterrumpeLaPrescripcion
  exact ⟨h1, h1⟩

/-- [RITPAJD 102.4] La inactividad sólo habilita a la Administración a partir del sexto mes. -/
theorem la_inactividad_de_cinco_meses_no_habilita_a_la_administracion (l : Litigio)
    (h : l.mesesSinInstarLaContinuacion = 5) : LaAdministracionPuedeExigirLaAutoliquidacion l = false := by
  unfold LaAdministracionPuedeExigirLaAutoliquidacion
  rw [h]
  exact decide_eq_false (by decide)

/-- [RITPAJD 102 bis] Umbral de adquisiciones mensuales a partir del que se puede autoliquidar por meses completos:
más de cien. -/
def adquisicionesMensualesQuePermitenAutoliquidarPorMesCompleto : Nat := 100

/-- [RITPAJD 102 bis] Importe individual máximo de cada adquisición para autoliquidar por meses completos. -/
def importeMaximoPorAdquisicionParaAutoliquidarPorMesCompleto : Centimos := euros 1000

/-- [RITPAJD 102 bis] Plazo de la autoliquidación mensual: treinta días hábiles desde el último día del mes que se
liquide. -/
def plazoDel102bisEnDiasHabiles : Nat := 30

/-- [RITPAJD 102 bis] Los empresarios que adquieren regularmente a particulares más de cien bienes muebles al mes,
por importe individual de hasta 1.000 euros, pueden autoliquidar todas las adquisiciones de cada mes completo. -/
def AdmiteAutoliquidacionMensual (adquisicionesDelMes : Nat) (importeIndividualMaximo : Centimos) : Bool :=
  decide (adquisicionesMensualesQuePermitenAutoliquidarPorMesCompleto < adquisicionesDelMes) &&
    decide (importeIndividualMaximo ≤ importeMaximoPorAdquisicionParaAutoliquidarPorMesCompleto)

example : AdmiteAutoliquidacionMensual 100 (euros 500) = false := by decide
example : AdmiteAutoliquidacionMensual 101 (euros 500) = true := by decide
example : AdmiteAutoliquidacionMensual 101 (euros 1000) = true := by decide
example : AdmiteAutoliquidacionMensual 101 (euros 1001) = false := by decide

/-- [RITPAJD 102 bis] Cien adquisiciones no bastan: el precepto exige una cantidad superior a cien. -/
theorem cien_adquisiciones_no_permiten_la_autoliquidacion_mensual (i : Centimos) :
    AdmiteAutoliquidacionMensual 100 i = false := by
  unfold AdmiteAutoliquidacionMensual adquisicionesMensualesQuePermitenAutoliquidarPorMesCompleto
  rw [decide_eq_false (by decide : ¬ (100 < 100))]
  rfl

/-- [RITPAJD 102 bis] Una adquisición de más de 1.000 euros impide la autoliquidación conjunta del mes. -/
theorem la_adquisicion_de_mas_de_mil_euros_impide_la_autoliquidacion_conjunta (n : Nat) :
    AdmiteAutoliquidacionMensual n (euros 1001) = false := by
  unfold AdmiteAutoliquidacionMensual importeMaximoPorAdquisicionParaAutoliquidarPorMesCompleto
  rw [decide_eq_false (by decide : ¬ (euros 1001 ≤ euros 1000))]
  simp

/-! ## Comprobación de valores y tasación pericial contradictoria (arts. 91, 120 y 121) -/

/-- [RITPAJD 91.3] Cuando el valor declarado por los interesados es superior al resultante de la comprobación, el
declarado tiene la consideración de base imponible. -/
def BaseTrasLaComprobacion (valorDeclarado valorComprobado : Centimos) : Centimos :=
  maxCentimos valorDeclarado valorComprobado

example : BaseTrasLaComprobacion (euros 100000) (euros 120000) = euros 120000 := by decide
example : BaseTrasLaComprobacion (euros 120000) (euros 100000) = euros 120000 := by decide
example : BaseTrasLaComprobacion (euros 100000) (euros 100000) = euros 100000 := by decide

/-- [RITPAJD 91.3] La comprobación de valores nunca rebaja la base por debajo del valor declarado. -/
theorem la_comprobacion_no_rebaja_la_base (d c : Centimos) : d ≤ BaseTrasLaComprobacion d c :=
  TransmisionesYActosJuridicos.le_maxCentimos_izq d c

/-- [RITPAJD 91.3] Si lo comprobado no supera lo declarado, la base es lo declarado. -/
theorem el_valor_declarado_mayor_es_la_base (d c : Centimos) (h : c ≤ d) :
    BaseTrasLaComprobacion d c = d := TransmisionesYActosJuridicos.maxCentimos_eq_left h

/-- [RITPAJD 91.2] Los nuevos valores se notifican por separado al transmitente cuando pueden tener repercusiones
tributarias para él, para que pueda impugnarlos o pedir la tasación pericial contradictoria. -/
def SeNotificaAlTransmitente (losNuevosValoresTienenRepercusionParaElTransmitente : Bool) : Bool :=
  losNuevosValoresTienenRepercusionParaElTransmitente

/-- [RITPAJD 91.4] Si el valor comprobado supera el que resultaría de las reglas del Impuesto sobre el Patrimonio,
surte efecto en las liquidaciones de ese impuesto por la anualidad corriente y las siguientes. -/
def SurteEfectoEnElImpuestoSobreElPatrimonio (valorComprobado valorSegunLasReglasDelPatrimonio : Centimos) :
    Bool :=
  decide (valorSegunLasReglasDelPatrimonio < valorComprobado)

example : SurteEfectoEnElImpuestoSobreElPatrimonio (euros 120000) (euros 100000) = true := by decide
example : SurteEfectoEnElImpuestoSobreElPatrimonio (euros 100000) (euros 120000) = false := by decide

/-- [RITPAJD 91.4] Si la comprobación no supera el valor del Impuesto sobre el Patrimonio, no surte efecto en las
liquidaciones de ese impuesto. -/
theorem la_comprobacion_que_no_supera_el_patrimonio_no_surte_efecto (c p : Centimos) (h : c ≤ p) :
    SurteEfectoEnElImpuestoSobreElPatrimonio c p = false := by
  unfold SurteEfectoEnElImpuestoSobreElPatrimonio
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- [RITPAJD 120.1] La tasación pericial contradictoria se promueve en corrección del resultado de la comprobación,
así que sólo procede contra un valor comprobado superior al declarado. -/
def ProcedeLaTasacionPericialContradictoria (valorDeclarado valorComprobado : Centimos) : Bool :=
  decide (valorDeclarado < valorComprobado)

example : ProcedeLaTasacionPericialContradictoria (euros 100000) (euros 120000) = true := by decide
example : ProcedeLaTasacionPericialContradictoria (euros 120000) (euros 100000) = false := by decide

/-- [RITPAJD 120.1 y 91.3] Cuando lo comprobado no supera lo declarado no hay corrección que pedir: la base es la
declarada y no procede la tasación pericial contradictoria. -/
theorem sin_comprobacion_al_alza_no_hay_tasacion (d c : Centimos) (h : c ≤ d) :
    ProcedeLaTasacionPericialContradictoria d c = false := by
  unfold ProcedeLaTasacionPericialContradictoria
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- [RITPAJD 120.2] Días que tienen los transmitentes para solicitar la tasación desde la notificación separada. -/
def diasParaSolicitarlaTasacionLosTransmitentes : Nat := 15

/-- [RITPAJD 121, reglas 1.ª a 3.ª y 5.ª] Días para formular la hoja de aprecio o para designar perito. -/
def diasParaLaHojaDeAprecio : Nat := 15

/-- [RITPAJD 121.4.ª] Límite porcentual: la tasación del perito de la Administración no puede exceder en más del 10
por 100 a la del interesado para que sirva esta. -/
def limitePorcentualDeLaTasacionDeLaAdministracion : PuntosBasicos := 1000

/-- [RITPAJD 121.4.ª] Límite en cuantía: la tasación de la Administración no puede ser superior en 20.000.000 de
pesetas, es decir 120.202,42 euros, a la del interesado. -/
def limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado : Centimos := eurosC 120202 42

/-- [RITPAJD 121.4.ª] Si la tasación del perito de la Administración no excede en más del 10 por 100 ni es superior
en 120.202,42 euros a la del interesado, sirve la tasación del interesado. -/
def SirveLaTasacionDelInteresado (tasacionDeLaAdministracion tasacionDelInteresado : Centimos) : Bool :=
  decide (tasacionDeLaAdministracion * 10000 ≤ tasacionDelInteresado * 11000) &&
    decide (tasacionDeLaAdministracion ≤
      tasacionDelInteresado + limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado)

example : SirveLaTasacionDelInteresado (euros 100000) (euros 92000) = true := by decide
example : SirveLaTasacionDelInteresado (euros 130000) (euros 90000) = false := by decide
example : SirveLaTasacionDelInteresado (euros 110000) (euros 100000) = true := by decide
example : SirveLaTasacionDelInteresado (euros 111000) (euros 100000) = false := by decide

/-- [RITPAJD 121.4.ª] Si sirve la tasación del interesado y es mayor que el valor declarado, es la base; si no, la
base es el valor declarado. -/
def BaseSiSirveLaTasacionDelInteresado (tasacionDelInteresado valorDeclarado : Centimos) : Centimos :=
  maxCentimos tasacionDelInteresado valorDeclarado

/-- [RITPAJD 121.6.ª] En ningún caso sirve de base el resultado de la tasación pericial si es menor que el valor
declarado por los interesados. -/
def BaseTrasLaTasacionPericial (resultadoDeLaTasacion valorDeclarado : Centimos) : Centimos :=
  maxCentimos resultadoDeLaTasacion valorDeclarado

example : BaseTrasLaTasacionPericial (euros 90000) (euros 100000) = euros 100000 := by decide
example : BaseSiSirveLaTasacionDelInteresado (euros 95000) (euros 90000) = euros 95000 := by decide

/-- [RITPAJD 121.6.ª] La tasación pericial contradictoria nunca hace bajar la base del valor declarado. -/
theorem la_tasacion_no_baja_del_valor_declarado (t d : Centimos) :
    d ≤ BaseTrasLaTasacionPericial t d := TransmisionesYActosJuridicos.le_maxCentimos_der t d

/-- [RITPAJD 121.4.ª] La base que resulta de la tasación del interesado tampoco baja del valor declarado. -/
theorem la_tasacion_del_interesado_no_baja_del_valor_declarado (t d : Centimos) :
    d ≤ BaseSiSirveLaTasacionDelInteresado t d := TransmisionesYActosJuridicos.le_maxCentimos_der t d

/-- [RITPAJD 121.4.ª] Fuera del límite del 10 por 100 no sirve la tasación del interesado y se nombra perito
tercero. -/
theorem fuera_del_limite_del_diez_por_cien_no_sirve_la_tasacion_del_interesado (a i : Centimos)
    (h : i * 11000 < a * 10000) : SirveLaTasacionDelInteresado a i = false := by
  unfold SirveLaTasacionDelInteresado
  rw [decide_eq_false (Nat.not_le.mpr h)]
  rfl

/-- [RITPAJD 121.4.ª] Fuera del límite de 120.202,42 euros tampoco sirve la tasación del interesado. -/
theorem fuera_del_limite_en_euros_no_sirve_la_tasacion_del_interesado (a i : Centimos)
    (h : i + limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado < a) :
    SirveLaTasacionDelInteresado a i = false := by
  unfold SirveLaTasacionDelInteresado
  rw [decide_eq_false (Nat.not_le.mpr h)]
  cases decide (a * 10000 ≤ i * 11000) <;> rfl

/-- [RITPAJD 121.8.ª] Los gastos de la pericia los abona el sujeto pasivo cuando la tasación del tercer perito es
«superior en un 20 por 100» al valor declarado; el texto no dice «en más de», así que una tasación de 120 sobre un
valor declarado de 100 ya es superior en ese 20 por 100 y el borde entra. -/
def PagaLosGastosDeLaPericiaElSujetoPasivo (valorDelTercerPerito valorDeclarado : Centimos) : Bool :=
  decide (valorDeclarado * 120 ≤ valorDelTercerPerito * 100)

example : PagaLosGastosDeLaPericiaElSujetoPasivo (euros 120) (euros 100) = true := by decide
example : PagaLosGastosDeLaPericiaElSujetoPasivo (euros 121) (euros 100) = true := by decide
example : PagaLosGastosDeLaPericiaElSujetoPasivo (euros 119) (euros 100) = false := by decide
example : PagaLosGastosDeLaPericiaElSujetoPasivo (euros 80) (euros 100) = false := by decide

/-- [RITPAJD 121.8.ª] Los gastos los abona la Administración cuando la tasación del tercer perito es inferior al
valor declarado. -/
def AbonaLosGastosLaAdministracion (valorDelTercerPerito valorDeclarado : Centimos) : Bool :=
  decide (valorDelTercerPerito < valorDeclarado)

example : AbonaLosGastosLaAdministracion (euros 80) (euros 100) = true := by decide
example : AbonaLosGastosLaAdministracion (euros 100) (euros 100) = false := by decide
example : AbonaLosGastosLaAdministracion (euros 119) (euros 100) = false := by decide

/-- [RITPAJD 121.8.ª] La franja que el precepto no regula: una tasación del tercer perito superior al valor
declarado pero no en un 20 por 100 no es «superior en un 20 por 100» ni «inferior», de modo que el precepto no
dice quién abona los gastos de la pericia. -/
def LaFranjaDelVeintePorCienNoTieneRegla (valorDelTercerPerito valorDeclarado : Centimos) : Bool :=
  !PagaLosGastosDeLaPericiaElSujetoPasivo valorDelTercerPerito valorDeclarado &&
    !AbonaLosGastosLaAdministracion valorDelTercerPerito valorDeclarado

example : LaFranjaDelVeintePorCienNoTieneRegla (euros 100) (euros 100) = true := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (euros 119) (euros 100) = true := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (euros 120) (euros 100) = false := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (euros 80) (euros 100) = false := by decide

/-- [RITPAJD 121.8.ª] Una tasación del tercer perito que no llega al 20 por 100 del valor declarado no traslada
los gastos al sujeto pasivo. -/
theorem la_tasacion_que_no_llega_al_veinte_por_cien_no_traslada_los_gastos (v d : Centimos)
    (h : v * 100 < d * 120) : PagaLosGastosDeLaPericiaElSujetoPasivo v d = false := by
  unfold PagaLosGastosDeLaPericiaElSujetoPasivo
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [RITPAJD 121.8.ª] En la franja entre el valor declarado y el 20 por 100 ni el sujeto pasivo ni la
Administración quedan obligados por el texto a abonar los gastos de la pericia. -/
theorem en_la_franja_del_veinte_por_cien_nadie_queda_obligado (v d : Centimos) (h1 : d ≤ v)
    (h2 : v * 100 < d * 120) :
    PagaLosGastosDeLaPericiaElSujetoPasivo v d = false ∧
      AbonaLosGastosLaAdministracion v d = false := by
  refine ⟨la_tasacion_que_no_llega_al_veinte_por_cien_no_traslada_los_gastos v d h2, ?_⟩
  unfold AbonaLosGastosLaAdministracion
  exact decide_eq_false (Nat.not_lt.mpr h1)

/-! ## Cierre registral (arts. 122 y 123) -/

/-- [RITPAJD 122.1 y 123] Los registros y las oficinas públicas no admiten un documento que contenga acto o contrato
sujeto sin que se justifique el pago, la exención o la no sujeción. -/
def SeJustificaLaSituacionFiscal (pago exencion noSujecion : Bool) : Bool :=
  pago || exencion || noSujecion

example : SeJustificaLaSituacionFiscal true false false = true := by decide
example : SeJustificaLaSituacionFiscal false true false = true := by decide
example : SeJustificaLaSituacionFiscal false false true = true := by decide
example : SeJustificaLaSituacionFiscal false false false = false := by decide

/-- [RITPAJD 122.1] Sin justificación del pago, de la exención o de la no sujeción no hay inscripción. -/
theorem sin_justificacion_no_hay_inscripcion :
    SeJustificaLaSituacionFiscal false false false = false := rfl

/-- [RITPAJD 122.4] Años tras los que la nota marginal de afección queda sin efecto y debe cancelarse. -/
def aniosDeVigenciaDeLaNotaMarginalDeAfeccion : Nat := 5

/-- [RITPAJD 122.4] La nota marginal de afección sigue vigente mientras no transcurran cinco años desde que se
extendió. -/
def LaNotaMarginalSigueVigente (aniosTranscurridos : Nat) : Bool :=
  decide (aniosTranscurridos < aniosDeVigenciaDeLaNotaMarginalDeAfeccion)

example : LaNotaMarginalSigueVigente 4 = true := by decide
example : LaNotaMarginalSigueVigente 5 = false := by decide

/-- [RITPAJD 122.4] La nota marginal de afección caduca a los cinco años, sin necesidad de resolución alguna. -/
theorem la_nota_marginal_caduca_a_los_cinco_anios (n : Nat) (h : 5 ≤ n) :
    LaNotaMarginalSigueVigente n = false := by
  unfold LaNotaMarginalSigueVigente aniosDeVigenciaDeLaNotaMarginalDeAfeccion
  exact decide_eq_false (Nat.not_lt.mpr h)

/-! ## Propuestas para el núcleo -/

/-!
* `le_minCentimos` es el dual de los lemas del máximo que ya viven en
  `LeyEspanola.ITPAJD.TransmisionesYActosJuridicos` (`le_maxCentimos_izq`, `maxCentimos_eq_left`): conviene
  llevarlos a `LeyEspanola/ITPAJD/Tipos.lean`, junto a `minCentimos_le_izq`, para que cualquier módulo que acote una
  base imponible por abajo no tenga que repetirlos.
* `plazoDePresentacionEnDiasHabiles` y `DentroDelPlazoDePresentacion` repiten el patrón que el Reglamento del IRPF y
  los reglamentos de los demás tributos cedidos usan («n días hábiles desde que se cause el acto»), así que el
  patrón —no la cifra— debería vivir en `LeyEspanola/Nucleo/Calendario.lean` como
  `Calendario.DentroDeHabilesDesdeElHecho`, y cada reglamento conservar su constante.
-/

end LeyEspanola.ITPAJD.Reglamento
