import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades: naturaleza, hecho imponible y contribuyentes (arts. 1 a 9 LIS)

Formaliza los Títulos I, II y III de la **Ley 27/2014, de 27 de noviembre, del Impuesto sobre
Sociedades** (LIS), sobre el texto consolidado de `fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328,
texto consolidado a 21/11/2026).

Se formaliza:
* la naturaleza del Impuesto como tributo de carácter directo y de naturaleza personal que grava la
  renta de las sociedades y demás entidades jurídicas de acuerdo con las normas de la Ley ([LIS 1]);
* el ámbito de aplicación espacial en todo el territorio español, con las zonas adyacentes a las aguas
  territoriales y sus tres requisitos ([LIS 2.1]) y la salvedad de los regímenes tributarios forales de
  concierto y convenio económico en vigor en los Territorios Históricos del País Vasco y en la Comunidad
  Foral de Navarra ([LIS 2.2]);
* la prevalencia de los tratados y convenios internacionales incorporados al ordenamiento interno
  conforme al art. 96 de la Constitución ([LIS 3]);
* el hecho imponible como obtención de renta por el contribuyente, cualquiera que fuese su fuente u
  origen ([LIS 4.1]), y las dos imputaciones que el apartado 2 hace equivaler a la obtención de renta
  ([LIS 4.2]);
* el concepto de actividad económica: ordenación por cuenta propia de medios de producción y de recursos
  humanos o de uno de ambos con la finalidad de intervenir en la producción o distribución de bienes o
  servicios ([LIS 5.1]); la exigencia de una persona empleada con contrato laboral y jornada completa en
  el arrendamiento de inmuebles ([LIS 5.1]); y la determinación del concepto teniendo en cuenta a todas
  las sociedades del grupo del art. 42 del Código de Comercio, con independencia de la residencia y de
  la obligación de consolidar ([LIS 5.1]);
* la entidad patrimonial: más de la mitad del activo constituido por valores o no afecto a una actividad
  económica ([LIS 5.2]); la media de los balances trimestrales —o de los consolidados si es dominante—
  como valor del activo, de los valores y de los elementos no afectos ([LIS 5.2]); la exclusión del
  dinero y de los derechos de crédito procedentes de una transmisión del período impositivo o de los dos
  anteriores ([LIS 5.2]); y las cuatro exclusiones de valores de las letras a) a d), con el 5 % del
  capital, el año de posesión, la organización de medios materiales y personales y la no patrimonialidad
  de la participada ([LIS 5.2.a], [LIS 5.2.b], [LIS 5.2.c], [LIS 5.2.d]);
* las entidades en régimen de atribución de rentas: su catálogo, el destinatario y las partidas de la
  atribución ([LIS 6.1]) y su no sujeción, salvo la excepción del art. 15 bis.12 ([LIS 6.2]);
* los contribuyentes: las once letras del apartado 1 con la exclusión de la sociedad civil sin objeto
  mercantil ([LIS 7.1.a] a [LIS 7.1.k]) y la sujeción por la totalidad de la renta con independencia del
  lugar de producción y de la residencia del pagador ([LIS 7.2]);
* la residencia en territorio español por los tres criterios alternativos —constitución conforme a las
  leyes españolas, domicilio social y sede de dirección efectiva— ([LIS 8.1.a], [LIS 8.1.b], [LIS 8.1.c]),
  la presunción para las entidades radicadas en un país o territorio de nula tributación o calificado
  como paraíso fiscal con su doble salvedad ([LIS 8.1]) y el domicilio fiscal con sus tres criterios y
  la preferencia del mayor valor del inmovilizado ([LIS 8.2]);
* las exenciones: los ocho grupos de sujetos totalmente exentos ([LIS 9.1.a] a [LIS 9.1.h]), la exención
  parcial de las entidades sin ánimo de lucro del título II de la Ley 49/2002 ([LIS 9.2]), los sujetos
  parcialmente exentos del capítulo XIV del título VII ([LIS 9.3.a] a [LIS 9.3.f]) —con la frontera entre
  la letra a) y el apartado 2— y la de los partidos políticos ([LIS 9.4]).

El orden de las secciones sigue el de los títulos. El art. 7.1 recibe la residencia como dato
(`Entidad.residenteEnTerritorioEspanol`), porque su texto la presupone —«cuando tengan su residencia en
territorio español»— y la fija el art. 8.1: el enlace entre los dos se cierra con `Entidad.conResidencia`
y con el teorema `sinResidenciaPorElArt81_noEsContribuyente`.

No formalizado:
- [LIS 2.1] no formalizado en parte: se formaliza que el territorio español comprende las zonas
  adyacentes a las aguas territoriales; el alcance material de esas zonas se remite a «la legislación
  española y el derecho internacional» y llega como dato (`DatosDeLaZonaAdyacente`).
- [LIS 3] no formalizado en parte: se formaliza la regla de prevalencia del tratado; el art. 96 de la
  Constitución se modela como campo (`haPasadoAFormarParteDelOrdenamientoInterno`) y el contenido de
  cada tratado como dato, porque no lo fija esta Ley.
- [LIS 5.1] no formalizado en parte: la pertenencia al grupo se determina «según los criterios
  establecidos en el artículo 42 del Código de Comercio», que este módulo no formaliza; llega como dato
  (`formaParteDelGrupo`).
- [LIS 5.2] no formalizado en parte: el 5 % de la letra d) se computa «teniendo en cuenta a todas las
  sociedades que formen parte de un grupo», pero el porcentaje llega ya referido al grupo
  (`pbDelCapitalDeLaParticipada`), sin reconstruirlo a partir de las participaciones de cada sociedad.
- [LIS 6.1] no formalizado: la regla de atribución se remite a la Sección 2.ª del Título X de la Ley
  35/2006, que no se formaliza en este módulo (se formaliza en `LeyEspanola.IRPF`); aquí se modelan el
  catálogo de entidades, el destinatario de la atribución y las partidas que se atribuyen.
- [LIS 7.3] no formalizado: es una regla de denominación —«se designarán abreviada e indistintamente por
  las denominaciones sociedades o entidades»— sin consecuencia comprobable sobre la sujeción.
- [LIS 8.1] no formalizado en parte: los territorios de nula tributación y los calificados como paraíso
  fiscal se determinan por la disposición adicional primera de la Ley 36/2006, que no se formaliza; el
  dato llega como campo (`radicadaEnPaisONulaTributacionOParaisoFiscal`).
- [LIS 9.1] no formalizado en parte: las letras b), e), f) y g) identifican sujetos por la norma que los
  crea (Ley 6/1997, Ley 28/2006 y las leyes de creación de los organismos autónomos y agencias); se
  enumeran por su denominación legal, sin comprobar su constitución ni su adscripción.
- [LIS 9.2] no formalizado en parte: se formaliza la clase de exención; el alcance de lo exento lo fijan
  los términos del título II de la Ley 49/2002, que no se formaliza aquí.
- [LIS 9.3] no formalizado en parte: se formaliza la clase de exención; los términos y el alcance son los
  del capítulo XIV del título VII de esta Ley, que queda fuera del rango de este módulo.
- [LIS 9.4] no formalizado en parte: se formaliza la clase de exención; los términos son los de la Ley
  Orgánica 8/2007, que no se formaliza.

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en
  `LeyEspanola.IS.Tipos`: el 5 % de la letra d) del art. 5.2 son 500 puntos básicos.
  Caso: una participación del 4,99 % (499 pb) no abre la letra d) y computa como valor; una del 5 %
  (500 pb) la abre si concurren los demás requisitos.
  Fuente: art. 5.2.d) LIS (BOE-A-2014-12328): «Los que otorguen, al menos, el 5 por ciento del capital
  de una entidad».
* El «plazo mínimo de un año» de la letra d) del art. 5.2 se mide en meses (`mesesDePosesion`, 12 = un
  año), y no en días, porque la Ley no fija una cifra de días y el cómputo de un año de fecha a fecha no
  altera ningún umbral del precepto.
  Caso: una participación poseída 11 meses no abre la letra d) y computa como valor; a los 12 meses deja
  de computar.
  Fuente: art. 5.2.d) LIS: «se posean durante un plazo mínimo de un año».
* «más de la mitad de su activo» se computa como `activo / 2 < valoresYNoAfectos`, con la división
  entera truncada: la mitad exacta no es «más de la mitad».
  Caso: un activo de 100 con 50 de valores no es patrimonial (50 no es más de la mitad); con 51, sí.
  Fuente: art. 5.2, párrafo 1.º, LIS: «aquella en la que más de la mitad de su activo esté constituido
  por valores o no esté afecto... a una actividad económica».
* El valor del activo, de los valores y de los elementos no afectos es la media aritmética entera de los
  balances trimestrales que se aportan, truncada al céntimo; el módulo no lleva la contabilidad ni
  reconstruye los balances.
  Caso: tres balances trimestrales con un activo de 100, 100 y 101 euros dan una media de 100,33 euros, y
  con esa media se compara el numerador; sin balances, la media es 0.
  Fuente: art. 5.2, párrafo 2.º, LIS: «será el que se deduzca de la media de los balances trimestrales
  del ejercicio de la entidad o... de los balances consolidados».
* La afectación de cada elemento a una actividad económica se recibe como dato (`afecto`), al que
  corresponde la determinación del concepto que hace `esActividadEconomicaEnElGrupo`: el art. 5.2 se limita
  a remitirse «en los términos del apartado anterior».
  Caso: un inmueble arrendado sin ninguna persona empleada con contrato laboral y jornada completa no
  está afecto y computa en el numerador, mientras que con un empleado dedicado a su ordenación sí está
  afecto y no computa.
  Fuente: art. 5.2, párrafo 1.º, LIS: «...o no esté afecto, en los términos del apartado anterior, a una
  actividad económica».
* El destino de los balances consolidados se recibe como dato (`balancesConsolidadosDelGrupo`): el
  precepto no cambia la regla de la media, sino qué balances se promedian.
  Caso: una entidad dominante de un grupo aporta los balances consolidados y su socia dependiente los
  individuales; la media y la comparación con la mitad se hacen igual en los dos casos.
  Fuente: art. 5.2, párrafo 2.º, LIS: «...o, en caso de que sea dominante de un grupo..., de los balances
  consolidados».
* El arrendamiento de inmuebles del art. 5.1, párrafo 2.º, se modela con el número de personas empleadas
  con contrato laboral y jornada completa dedicadas a la ordenación: el precepto exige «al menos, una
  persona empleada con contrato laboral y jornada completa», sin fijar su categoría ni su dedicación.
  Caso: un arrendamiento ordenado por un trabajador a jornada completa es actividad económica; el mismo
  inmueble ordenado solo por el arrendador, sin contrato laboral, no lo es.
  Fuente: art. 5.1, párrafo 2.º, LIS: «se entenderá que existe actividad económica, únicamente cuando
  para su ordenación se utilice, al menos, una persona empleada con contrato laboral y jornada completa».
* El lugar del domicilio fiscal del art. 8.2 se modela como un identificador (`Lugar`), no como una
  dirección: el artículo solo resuelve cuál de los lugares posibles prevalece.
  Caso: domicilio social en el municipio 1 y gestión efectiva en el municipio 2, sin centralización en el
  domicilio social: el domicilio fiscal es el 2, que es lo que el modelo devuelve.
  Fuente: art. 8.2 LIS: «será el de su domicilio social, siempre que en él esté efectivamente centralizada
  la gestión administrativa y la dirección de sus negocios. En otro caso, se atenderá al lugar en que se
  realice dicha gestión o dirección».
* El alcance de las exenciones parciales no se calcula: el módulo determina la clase de exención que
  corresponde al sujeto, porque la parte exenta la fijan el título II de la Ley 49/2002, el capítulo XIV
  del título VII y la Ley Orgánica 8/2007.
  Caso: un colegio profesional está parcialmente exento (clase del art. 9.3) y el Estado totalmente
  exento (art. 9.1); el modelo no cuantifica la parte exenta en ninguno de los dos casos.
  Fuente: arts. 9.2, 9.3 y 9.4 LIS: «en los términos previstos en el título II de la Ley 49/2002», «en
  los términos previstos en el capítulo XIV del título VII de esta Ley» y «en los términos establecidos
  en la Ley Orgánica 8/2007».

Interpretaciones:
* El art. 2.2 declara la aplicación del apartado 1 «sin perjuicio de» los regímenes forales y no dice cuál es
  el efecto de esa salvedad. Se lee como regla de prevalencia: donde rige un concierto o convenio económico
  en vigor esta Ley no despliega su aplicación directa, y la zona sigue dentro del ámbito del apartado 1
  (`aplicacionDirectaDeLaLey`, `enElAmbitoDelImpuesto`).
  Caso: en un Territorio Histórico del País Vasco la zona entra en el ámbito del Impuesto y, a la vez, esta
  Ley no se aplica directamente: el Impuesto se exige por el concierto económico, no por esta Ley.
  Fuente: art. 2.2 LIS (BOE-A-2014-12328): «Lo dispuesto en el apartado anterior se entenderá sin perjuicio
  de los regímenes tributarios forales de concierto y convenio económico en vigor, respectivamente, en los
  Territorios Históricos de la Comunidad Autónoma del País Vasco y en la Comunidad Foral de Navarra».
* El art. 5.2.d) exige que «la entidad participada no esté comprendida en este apartado». Se lee referido
  al apartado 2 —la participada no puede ser a su vez entidad patrimonial— y no a la propia letra d),
  lectura esta última que haría circular la exclusión.
  Caso: se posee el 10 % del capital de una sociedad que a su vez es patrimonial: no se abre la letra d),
  el valor computa y puede empujar a la entidad a ser patrimonial; si la participada opera, el valor no
  computa.
  Fuente: art. 5.2.d) LIS (BOE-A-2014-12328): la frase cierra el apartado 2 («y la entidad participada no
  esté comprendida en este apartado»), y el apartado se abre definiendo la entidad patrimonial.
* La letra d) del art. 5.2 admite la participación como valor no computable cuando se posee «con la finalidad
  de dirigir y gestionar la participación» y «se disponga de la correspondiente organización de medios
  materiales y personales». Se lee que esa organización presupone la afectación de la participación a la
  actividad de dirección y gestión —los medios se ordenan para dirigir la participada, no para mantener el
  valor de cartera—, de modo que la participación no computa ni como valor ni como elemento no afecto.
  Caso: una sociedad posee el 10 % de una participada que dirige con su propia organización y, además, un
  elemento no afecto de 200.000 €: la participación no computa de ninguna de las dos maneras y la entidad no
  es patrimonial (el numerador es el 18,18 % del activo); con una participación del 4 %, que no abre la letra
  d), el valor computa y la entidad sí es patrimonial.
  Fuente: art. 5.2.d) LIS (BOE-A-2014-12328): «con la finalidad de dirigir y gestionar la participación,
  siempre que se disponga de la correspondiente organización de medios materiales y personales».
* El art. 5.1, párrafo 2.º, se lee exigiendo que la persona empleada se utilice «para su ordenación», es
  decir, que su trabajo sirva a la ordenación del arrendamiento y no a cualquier otra finalidad de la
  entidad.
  Caso: una sociedad que arrienda un inmueble y tiene un empleado dedicado a otra actividad no realiza
  actividad económica por ese arrendamiento; si el empleado ordena el arrendamiento, sí.
  Fuente: art. 5.1, párrafo 2.º, LIS: «se entenderá que existe actividad económica, únicamente cuando para
  su ordenación se utilice, al menos, una persona empleada con contrato laboral y jornada completa».
* La presunción del art. 8.1, párrafo 3.º, cede solo si la entidad acredita las dos condiciones de la
  salvedad, porque el precepto las une con «así como»: la dirección y gestión efectivas en aquel país y
  los motivos económicos válidos con razones empresariales sustantivas.
  Caso: una entidad radicada en un país de nula tributación acredita que su dirección y gestión efectivas
  tienen lugar allí, pero no que su constitución responda a motivos económicos válidos: la presunción de
  residencia en España se mantiene.
  Fuente: art. 8.1, párrafo 3.º, LIS: «salvo que dicha entidad acredite que su dirección y efectiva
  gestión tienen lugar en aquel país o territorio, así como que la constitución y operativa de la entidad
  responde a motivos económicos válidos y razones empresariales sustantivas distintas de la gestión de
  valores u otros activos».
* El art. 6.2 se lee como no sujeción de la entidad y sujeción de los socios, herederos, comuneros o
  partícipes: la excepción del art. 15 bis.12 no convierte a la entidad en contribuyente del Impuesto,
  sino que somete a ella la partida concreta que ese precepto regula.
  Caso: una comunidad de bienes con una operación de asimetría híbrida del art. 15 bis.12 tributa por esa
  partida y atribuye el resto de sus rentas a los comuneros.
  Fuente: art. 6.2 LIS: «no tributarán por el Impuesto sobre Sociedades, a excepción de lo dispuesto en el
  apartado 12 del artículo 15 bis de esta Ley».
* La frontera entre el art. 9.2 y el art. 9.3.a) se resuelve por la aplicación del título II de la Ley
  49/2002: la entidad sin ánimo de lucro a la que ese título se aplica queda en el apartado 2 y la que no
  queda en la letra a) del apartado 3. Las dos clases son parciales, pero por normas distintas.
  Caso: una asociación sin ánimo de lucro a la que no se aplica el título II de la Ley 49/2002 está
  parcialmente exenta por el art. 9.3.a) y no por el art. 9.2.
  Fuente: art. 9.3.a) LIS: «Las entidades e instituciones sin ánimo de lucro no incluidas en el apartado
  anterior».

Criterios:
* Dos bifurcaciones del texto quedan parametrizadas en `Criterios`, cada una con su caso y su fuente en
  el docstring del campo: la persona empleada del grupo en el arrendamiento del art. 5.1 y el alcance de
  la exclusión del dinero y derechos de crédito del art. 5.2.

Laguna:
* El art. 5.2 no dice cómo se calcula «la media de los balances trimestrales» cuando la entidad no tiene
  cuatro balances —porque se constituyó durante el ejercicio o porque se extinguió—. El modelo promedia
  los balances que se aportan (`media`) y devuelve 0 si no hay ninguno, con lo que una entidad sin
  balances no es patrimonial.
  Caso: una sociedad constituida en el cuarto trimestre aporta un único balance y su media es ese balance;
  si no aporta ninguno, el modelo no la declara patrimonial.
  Fuente: art. 5.2, párrafo 2.º, LIS, que habla de «la media de los balances trimestrales del ejercicio»
  sin resolver los ejercicios incompletos.

Fricción:
* El art. 7.1.i) declara contribuyentes a los fondos de garantía de inversiones y el art. 9.1.c) los
  declara totalmente exentos. No es contradicción: la exención presupone la sujeción, de modo que el fondo
  es contribuyente y no satisface cuota. Lo comprueba
  `elFondoDeGarantiaDeInversiones_esContribuyenteYEstaTotalmenteExento`.
-/

namespace LeyEspanola.IS.HechoImponibleYContribuyentes

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 5.1, párrafos 2.º y 3.º: en el arrendamiento de inmuebles se exige «al menos, una persona
  empleada con contrato laboral y jornada completa», sin decir de qué sociedad ha de ser empleada.
  `true` = basta con que la emplee cualquier sociedad del grupo del art. 42 del Código de Comercio,
  porque el párrafo 3.º manda determinar el concepto «teniendo en cuenta a todas» las del grupo (lectura
  adoptada); `false` = ha de emplearla la propia entidad arrendadora.
  Caso: una sociedad tiene arrendado su único inmueble y ningún empleado, pero su matriz —del mismo
  grupo— tiene un trabajador con contrato laboral y jornada completa dedicado a esa ordenación; con
  `true` hay actividad económica y la sociedad no es patrimonial, con `false` no la hay.
  Fuente: art. 5.1, párrafos 2.º y 3.º, LIS (BOE-A-2014-12328): el párrafo 3.º manda tener en cuenta a
  todas las sociedades del grupo y el párrafo 2.º exige «una persona empleada», sin decir de quién. -/
  personaEmpleadaDelGrupoCuenta : Bool := true
  /-- Art. 5.2, párrafo 2.º: el dinero y los derechos de crédito procedentes de la transmisión, que el
  precepto ordena que «no se computarán», ¿se excluyen solo del numerador —valores y elementos no afectos—
  o también del valor total del activo? `true` = de los dos, porque dice «no se computarán» sin limitar
  (lectura adoptada); `false` = solo del numerador.
  Caso: se vende por 40.000 euros un inmueble afecto y el precio queda en tesorería; el activo son esos
  40.000 y, además, 30.000 afectos y 40.000 no afectos. Con `true` la entidad es patrimonial (40.000 superan
  la mitad de 70.000); con `false` no lo es (40.000 no superan la mitad de 110.000).
  Fuente: art. 5.2, párrafo 2.º, LIS (BOE-A-2014-12328): «A estos efectos no se computarán, en su caso, el
  dinero o derechos de crédito procedentes de la transmisión..., que se haya realizado en el período
  impositivo o en los dos períodos impositivos anteriores». -/
  exclusionDeLaTransmisionRecienteTambienEnElDenominador : Bool := true
  deriving Repr, DecidableEq

/-! ## Naturaleza y ámbito de aplicación (arts. 1 a 3) -/

/-- [LIS 1] Notas con las que el artículo define la naturaleza del Impuesto. -/
inductive NotaDeLaNaturaleza where
  /-- [LIS 1] Carácter directo. -/
  | caracterDirecto
  /-- [LIS 1] Naturaleza personal. -/
  | naturalezaPersonal
  deriving Repr, DecidableEq

/-- [LIS 1] Configuración del tributo: las notas que se le atribuyen, la renta que grava y el mandato de
aplicarse «de acuerdo con las normas de esta Ley». -/
structure Naturaleza where
  /-- [LIS 1] Notas que el artículo predica del tributo. -/
  notas : List NotaDeLaNaturaleza := [.caracterDirecto, .naturalezaPersonal]
  /-- [LIS 1] Grava la renta de las sociedades y demás entidades jurídicas. -/
  gravaLaRentaDeSociedadesYDemasEntidadesJuridicas : Bool := true
  /-- [LIS 1] Grava esa renta de acuerdo con las normas de esta Ley. -/
  conformeALasNormasDeEstaLey : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 1] ¿Se predican del tributo el carácter directo y la naturaleza personal? -/
def Naturaleza.esDirectoYPersonal (n : Naturaleza) : Bool :=
  decide (NotaDeLaNaturaleza.caracterDirecto ∈ n.notas) &&
    decide (NotaDeLaNaturaleza.naturalezaPersonal ∈ n.notas)

/-- [LIS 1] ¿Responde la configuración a la definición del artículo: tributo directo y personal que
grava la renta de las sociedades y demás entidades jurídicas con arreglo a las normas de la Ley? -/
def Naturaleza.esElTributoDelArt1 (n : Naturaleza) : Bool :=
  n.esDirectoYPersonal && n.gravaLaRentaDeSociedadesYDemasEntidadesJuridicas &&
    n.conformeALasNormasDeEstaLey

example : ({} : Naturaleza).esElTributoDelArt1 = true := by decide
example : (Naturaleza.esDirectoYPersonal { notas := [] }) = false := by decide
example : (Naturaleza.esElTributoDelArt1 { gravaLaRentaDeSociedadesYDemasEntidadesJuridicas := false }) =
    false := by decide

/-- [LIS 1] Sin una de las dos notas no hay tributo directo y personal, y el Impuesto no responde a la
definición del artículo: las dos se exigen conjuntamente. -/
theorem sin_caracterDirecto_noEsElTributoDelArt1 (n : Naturaleza)
    (h : NotaDeLaNaturaleza.caracterDirecto ∉ n.notas) : n.esElTributoDelArt1 = false := by
  have hd : decide (NotaDeLaNaturaleza.caracterDirecto ∈ n.notas) = false := by
    simpa using h
  simp [Naturaleza.esElTributoDelArt1, Naturaleza.esDirectoYPersonal, hd]

/-- [LIS 1] Un tributo que no grave la renta de las sociedades y demás entidades jurídicas no es el del
artículo, aunque sea directo y personal: el sujeto forma parte de la definición. -/
theorem sinGravarLaRentaDeLasEntidades_noEsElTributoDelArt1 (n : Naturaleza)
    (h : n.gravaLaRentaDeSociedadesYDemasEntidadesJuridicas = false) :
    n.esElTributoDelArt1 = false := by
  simp [Naturaleza.esElTributoDelArt1, h]

/-- [LIS 2] Zona del ámbito espacial del Impuesto. Los Territorios Históricos del País Vasco y la
Comunidad Foral de Navarra están dentro del territorio español: lo que cambia en ellos es el régimen del
apartado 2, no el ámbito del apartado 1. -/
inductive Zona where
  /-- [LIS 2.1] Territorio español no sometido a régimen foral. -/
  | territorioComun
  /-- [LIS 2.1] Territorio Histórico de la Comunidad Autónoma del País Vasco. -/
  | territorioHistoricoDelPaisVasco
  /-- [LIS 2.1] Comunidad Foral de Navarra. -/
  | comunidadForalDeNavarra
  /-- [LIS 2.1, párrafo 2.º] Zona adyacente a las aguas territoriales sobre la que España pueda ejercer
  los derechos que le correspondan. -/
  | zonaAdyacenteALasAguasTerritoriales
  deriving Repr, DecidableEq

/-- [LIS 2.1, párrafo 2.º] Datos de la zona adyacente a las aguas territoriales: los derechos que España
pueda ejercer sobre el suelo y el subsuelo marino, las aguas suprayacentes y sus recursos naturales, y el
título conforme a la legislación española y al derecho internacional. -/
structure DatosDeLaZonaAdyacente where
  /-- España puede ejercer los derechos que le correspondan sobre el suelo y el subsuelo marino, las aguas
  suprayacentes y sus recursos naturales. -/
  espanaPuedeEjercerLosDerechosQueLeCorrespondan : Bool := true
  /-- El reconocimiento resulta de la legislación española. -/
  reconocidaPorLaLegislacionEspanola : Bool := true
  /-- El reconocimiento resulta del derecho internacional. -/
  reconocidaPorElDerechoInternacional : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 2.1] ¿Se aplica el Impuesto en la zona? El apartado 1 lo aplica en todo el territorio español,
que comprende las zonas adyacentes a las aguas territoriales cuando concurren los tres requisitos del
párrafo 2.º. -/
def enElAmbitoDelImpuesto (z : Zona) (d : DatosDeLaZonaAdyacente := {}) : Bool :=
  match z with
  | .territorioComun => true
  | .territorioHistoricoDelPaisVasco => true
  | .comunidadForalDeNavarra => true
  | .zonaAdyacenteALasAguasTerritoriales =>
    d.espanaPuedeEjercerLosDerechosQueLeCorrespondan && d.reconocidaPorLaLegislacionEspanola &&
      d.reconocidaPorElDerechoInternacional

/-- [LIS 2.2] ¿Rige en la zona un régimen tributario foral de concierto o convenio económico en vigor? -/
def tieneRegimenForal : Zona → Bool
  | .territorioHistoricoDelPaisVasco => true
  | .comunidadForalDeNavarra => true
  | .territorioComun => false
  | .zonaAdyacenteALasAguasTerritoriales => false

/-- [LIS 2.2] ¿Despliega esta Ley su aplicación en la zona? Interpretación: la salvedad del apartado 2 se lee
como regla de prevalencia —«se entenderá sin perjuicio»—, de modo que donde rige un régimen foral de
concierto o convenio esta Ley no se aplica directamente, sin que la zona salga del ámbito del apartado 1.
Caso: en un Territorio Histórico del País Vasco el Impuesto se exige por el concierto económico y no por esta
Ley, aunque la zona esté en el ámbito del apartado 1.
Fuente: art. 2.2 LIS: «Lo dispuesto en el apartado anterior se entenderá sin perjuicio de los regímenes
tributarios forales de concierto y convenio económico en vigor...». -/
def aplicacionDirectaDeLaLey (z : Zona) (d : DatosDeLaZonaAdyacente := {}) : Bool :=
  enElAmbitoDelImpuesto z d && !tieneRegimenForal z

example : enElAmbitoDelImpuesto .territorioComun = true := by decide
example : enElAmbitoDelImpuesto .territorioHistoricoDelPaisVasco = true := by decide
example : enElAmbitoDelImpuesto .comunidadForalDeNavarra = true := by decide
example : enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales = true := by decide
example :
    enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales
      { reconocidaPorElDerechoInternacional := false } = false := by decide
example : tieneRegimenForal .comunidadForalDeNavarra = true := by decide
example : tieneRegimenForal .territorioComun = false := by decide
example : aplicacionDirectaDeLaLey .territorioComun = true := by decide
example : aplicacionDirectaDeLaLey .territorioHistoricoDelPaisVasco = false := by decide
example : aplicacionDirectaDeLaLey .comunidadForalDeNavarra = false := by decide

/-- [LIS 2.1] El ámbito del apartado 1 alcanza a todo el territorio español: cualquier zona que no sea la
adyacente a las aguas territoriales entra sin más requisitos. -/
theorem el_ambito_alcanzaTodoElTerritorioEspanol (z : Zona) (d : DatosDeLaZonaAdyacente)
    (h : z ≠ .zonaAdyacenteALasAguasTerritoriales) : enElAmbitoDelImpuesto z d = true := by
  cases z with
  | territorioComun => rfl
  | territorioHistoricoDelPaisVasco => rfl
  | comunidadForalDeNavarra => rfl
  | zonaAdyacenteALasAguasTerritoriales => exact absurd rfl h

/-- [LIS 2.1, párrafo 2.º] La zona adyacente queda fuera del ámbito si falta el reconocimiento del derecho
internacional: los tres requisitos se exigen conjuntamente. -/
theorem zonaAdyacente_sinReconocimientoInternacional_noEntra (d : DatosDeLaZonaAdyacente)
    (h : d.reconocidaPorElDerechoInternacional = false) :
    enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales d = false := by
  simp [enElAmbitoDelImpuesto, h]

/-- [LIS 2.2] Donde rige un régimen foral de concierto o convenio económico, la salvedad del apartado 2 impide
la aplicación directa de esta Ley (interpretación expuesta en la cabecera del módulo). -/
theorem en_territorioForal_noSeAplicaDirectamente (d : DatosDeLaZonaAdyacente) :
    aplicacionDirectaDeLaLey .territorioHistoricoDelPaisVasco d = false := by
  simp [aplicacionDirectaDeLaLey, tieneRegimenForal, enElAmbitoDelImpuesto]

/-- [LIS 2.1 y 2.2] La salvedad foral no reduce el ámbito: en el territorio común, donde no rige régimen
foral alguno, la Ley se aplica directamente. -/
theorem en_territorioComun_seAplicaDirectamente (d : DatosDeLaZonaAdyacente) :
    aplicacionDirectaDeLaLey .territorioComun d = true := by
  simp [aplicacionDirectaDeLaLey, tieneRegimenForal, enElAmbitoDelImpuesto]

/-- [LIS 3] Tratado o convenio internacional que puede desplazar lo establecido en la Ley. -/
structure TratadoOConvenio where
  /-- [LIS 3] Ha pasado a formar parte del ordenamiento interno de conformidad con el art. 96 de la
  Constitución. -/
  haPasadoAFormarParteDelOrdenamientoInterno : Bool := true
  /-- Regula la materia del Impuesto de modo distinto a esta Ley. -/
  regulaLaMateriaDelImpuesto : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 3] Norma que rige cuando concurren la Ley y un tratado o convenio internacional. -/
inductive NormaAplicable where
  /-- Lo establecido en esta Ley. -/
  | leyDelImpuesto
  /-- Lo dispuesto en el tratado o convenio internacional. -/
  | tratadoOConvenioInternacional
  deriving Repr, DecidableEq

/-- [LIS 3] Lo establecido en esta Ley se entiende sin perjuicio de lo dispuesto en los tratados y
convenios que hayan pasado a formar parte del ordenamiento interno: prevalece el tratado. -/
def normaQuePrevalece (t : TratadoOConvenio) : NormaAplicable :=
  if t.haPasadoAFormarParteDelOrdenamientoInterno && t.regulaLaMateriaDelImpuesto then
    .tratadoOConvenioInternacional
  else .leyDelImpuesto

-- ENLACE: CE art. 96 (TituloIII.Tratados): la incorporación del tratado al ordenamiento interno se
-- recibe como campo de `TratadoOConvenio` y no se formaliza aquí, porque este módulo solo importa
-- `LeyEspanola.IS.Tipos`; lo que la LIS fija es la consecuencia, la prevalencia del tratado.

example : normaQuePrevalece {} = .tratadoOConvenioInternacional := by decide
example : normaQuePrevalece { haPasadoAFormarParteDelOrdenamientoInterno := false } = .leyDelImpuesto :=
  by decide
example : normaQuePrevalece { regulaLaMateriaDelImpuesto := false } = .leyDelImpuesto := by decide

/-- [LIS 3] Un tratado que ha pasado a formar parte del ordenamiento interno y regula la materia desplaza
lo establecido en la Ley. -/
theorem el_tratadoIncorporado_prevalece (t : TratadoOConvenio)
    (h : t.haPasadoAFormarParteDelOrdenamientoInterno = true)
    (hm : t.regulaLaMateriaDelImpuesto = true) :
    normaQuePrevalece t = .tratadoOConvenioInternacional := by
  unfold normaQuePrevalece
  exact ite_eq_left (by simp [h, hm])

/-- [LIS 3] Un tratado que no ha pasado a formar parte del ordenamiento interno no desplaza la Ley: la
salvedad del artículo solo alcanza a los incorporados conforme al art. 96 de la Constitución. -/
theorem el_tratadoNoIncorporado_noDesplazaLaLey (t : TratadoOConvenio)
    (h : t.haPasadoAFormarParteDelOrdenamientoInterno = false) :
    normaQuePrevalece t = .leyDelImpuesto := by
  unfold normaQuePrevalece
  exact ite_eq_right (by simp [h])

/-! ## Hecho imponible (art. 4) -/

/-- [LIS 4.1] Jurisdicción donde se produce la renta o en la que reside el pagador. El art. 4.1 no la tiene
en cuenta («cualquiera que fuese su fuente u origen») y el art. 7.2 la declara indiferente. -/
inductive Jurisdiccion where
  /-- España. -/
  | espana
  /-- El extranjero. -/
  | extranjera
  deriving Repr, DecidableEq

/-- [LIS 4.1] Fuente u origen de la renta obtenida por el contribuyente. El artículo no los enumera ni los
limita: se recogen como datos del hecho imponible. -/
inductive FuenteUOrigen where
  /-- Renta procedente de una actividad económica. -/
  | actividadEconomica
  /-- Renta procedente del patrimonio. -/
  | rendimientoDelPatrimonio
  /-- Ganancia o pérdida patrimonial. -/
  | gananciaOPerdidaPatrimonial
  /-- Renta de fuente extranjera. -/
  | fuenteExtranjera
  /-- Renta pagada por un no residente. -/
  | pagadaPorNoResidente
  deriving Repr, DecidableEq

/-- [LIS 4.1] Renta obtenida por el contribuyente: si se ha obtenido, su importe en céntimos con signo, su
fuente u origen y su localización. -/
structure RentaObtenida where
  /-- Se ha obtenido la renta: el presupuesto de hecho se ha realizado. -/
  obtenida : Bool := true
  /-- Importe en céntimos de euro; negativo en las pérdidas. -/
  importe : Saldo := 0
  /-- [LIS 4.1] Fuente u origen de la renta. -/
  fuenteUOrigen : FuenteUOrigen := .actividadEconomica
  /-- [LIS 7.2] Lugar donde se hubiere producido la renta. -/
  lugarDeProduccion : Jurisdiccion := .espana
  /-- [LIS 7.2] Residencia del pagador. -/
  residenciaDelPagador : Jurisdiccion := .espana
  deriving Repr, DecidableEq

/-- [LIS 4.1] ¿Se realiza el hecho imponible? Se realiza por la obtención de renta por el contribuyente,
cualquiera que fuese su fuente u origen: la fuente, el origen, el importe y el lugar no se miran. -/
def hayHechoImponible (esContribuyente : Bool) (r : RentaObtenida) : Bool :=
  esContribuyente && r.obtenida

example : hayHechoImponible true {} = true := by decide
example : hayHechoImponible false {} = false := by decide
example : hayHechoImponible true { obtenida := false } = false := by decide
example : hayHechoImponible true { importe := -euros 500 } = true := by decide

/-- [LIS 4.1] La fuente u origen de la renta no excluye el hecho imponible: dos rentas iguales en todo
menos en su fuente lo realizan igual. -/
theorem laFuenteYElOrigen_no_excluyen (e : Bool) (r r' : RentaObtenida) (h : r.obtenida = r'.obtenida) :
    hayHechoImponible e r = hayHechoImponible e r' := by
  simp [hayHechoImponible, h]

/-- [LIS 4.1] El hecho imponible no depende de la fuente, del origen, del importe ni del lugar de la renta:
es la mera obtención por el contribuyente. -/
theorem elHechoImponible_ignoraLaFuenteElImporteYElLugar (e : Bool) (r : RentaObtenida)
    (f : FuenteUOrigen) (i : Saldo) (l p : Jurisdiccion) :
    hayHechoImponible e
        { r with fuenteUOrigen := f, importe := i, lugarDeProduccion := l, residenciaDelPagador := p } =
      hayHechoImponible e r := rfl

/-- [LIS 4.1] Sin la condición de contribuyente no hay hecho imponible: el artículo lo exige «por el
contribuyente». -/
theorem sinContribuyente_noHayHechoImponible (r : RentaObtenida) :
    hayHechoImponible false r = false := by
  simp [hayHechoImponible]

/-- [LIS 4.2] Regímenes en los que la obtención de renta se entiende producida por imputación. -/
inductive RegimenDeImputacion where
  /-- Ningún régimen de imputación: rige la regla general del apartado 1. -/
  | ninguno
  /-- [LIS 4.2, párrafo 1.º] Régimen especial de agrupaciones de interés económico, españolas y europeas. -/
  | agrupacionDeInteresEconomico
  /-- [LIS 4.2, párrafo 1.º] Régimen especial de uniones temporales de empresas. -/
  | unionTemporalDeEmpresas
  /-- [LIS 4.2, párrafo 2.º] Régimen de transparencia fiscal internacional. -/
  | transparenciaFiscalInternacional
  deriving Repr, DecidableEq

/-- [LIS 4.2, párrafo 2.º] Rentas positivas: la regla de transparencia fiscal internacional solo imputa las
de signo positivo, de modo que las negativas se computan como cero. -/
def soloRentasPositivas (s : Saldo) : Saldo :=
  if 0 < s then s else 0

/-- [LIS 4.2] Renta imputable al contribuyente según el régimen: en las agrupaciones de interés económico y
en las uniones temporales de empresas, las bases imponibles, gastos o demás partidas de la entidad
sometida al régimen —también las negativas—; en la transparencia fiscal internacional, solo las rentas
positivas de la entidad no residente. -/
def rentaImputable (r : RegimenDeImputacion) (basesImponiblesGastosYDemasPartidas : Saldo)
    (rentasDeLaEntidadNoResidente : Saldo) : Saldo :=
  match r with
  | .ninguno => basesImponiblesGastosYDemasPartidas
  | .agrupacionDeInteresEconomico => basesImponiblesGastosYDemasPartidas
  | .unionTemporalDeEmpresas => basesImponiblesGastosYDemasPartidas
  | .transparenciaFiscalInternacional => soloRentasPositivas rentasDeLaEntidadNoResidente

example : rentaImputable .agrupacionDeInteresEconomico (-euros 300) 0 = -euros 300 := by decide
example : rentaImputable .unionTemporalDeEmpresas (euros 700) 0 = euros 700 := by decide
example : rentaImputable .transparenciaFiscalInternacional 0 (euros 300) = euros 300 := by decide
example : rentaImputable .transparenciaFiscalInternacional 0 (-euros 300) = 0 := by decide
example : rentaImputable .ninguno (euros 700) 0 = euros 700 := by decide

/-- [LIS 4.2, párrafo 2.º] La transparencia fiscal internacional no imputa las rentas negativas de la
entidad no residente: solo las positivas. -/
theorem transparencia_noImputaRentasNegativas (s : Saldo) (h : s ≤ 0) : soloRentasPositivas s = 0 := by
  unfold soloRentasPositivas
  exact ite_eq_right (Int.not_lt.mpr h)

/-- [LIS 4.2, párrafo 2.º] Una renta positiva de la entidad no residente se imputa en su integridad. -/
theorem transparencia_imputaLaRentaPositiva (s : Saldo) (h : 0 < s) : soloRentasPositivas s = s := by
  unfold soloRentasPositivas
  exact ite_eq_left h

/-- [LIS 4.2, párrafo 1.º] En las agrupaciones de interés económico y en las uniones temporales de empresas
lo imputado son las bases imponibles, gastos o demás partidas de la entidad sometida al régimen: las
rentas de una entidad no residente no intervienen en esa imputación. -/
theorem agrupacionesYUniones_no_miranLasRentasDeLaNoResidente (r : RegimenDeImputacion)
    (partidas a b : Saldo) (h : r = .agrupacionDeInteresEconomico ∨ r = .unionTemporalDeEmpresas) :
    rentaImputable r partidas a = rentaImputable r partidas b := by
  rcases h with h | h <;> simp [rentaImputable, h]


/-! ## Actividad económica (art. 5.1) -/

/-- [LIS 5.1] Datos de la ordenación por cuenta propia de medios de producción y de recursos humanos o de
uno de ambos con la finalidad de intervenir en la producción o distribución de bienes o servicios. -/
structure Actividad where
  /-- [LIS 5.1, párrafo 1.º] La ordenación es por cuenta propia. -/
  ordenacionPorCuentaPropia : Bool := true
  /-- [LIS 5.1, párrafo 1.º] Se ordenan medios de producción. -/
  mediosDeProduccion : Bool := false
  /-- [LIS 5.1, párrafo 1.º] Se ordenan recursos humanos. -/
  recursosHumanos : Bool := false
  /-- [LIS 5.1, párrafo 1.º] La ordenación tiene la finalidad de intervenir en la producción o
  distribución de bienes o servicios. -/
  finalidadDeIntervenirEnLaProduccionODistribucion : Bool := true
  /-- [LIS 5.1, párrafo 2.º] La ordenación es un arrendamiento de inmuebles. -/
  esArrendamientoDeInmuebles : Bool := false
  /-- [LIS 5.1, párrafo 2.º] Personas empleadas con contrato laboral y jornada completa que se utilizan
  para la ordenación del arrendamiento. -/
  personasEmpleadasConContratoLaboralYJornadaCompleta : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 5.1, párrafo 1.º] ¿Concurre la ordenación por cuenta propia de medios de producción y de recursos
humanos o de uno de ambos con la finalidad de intervenir en la producción o distribución de bienes o
servicios? Basta con uno de los dos medios. -/
def Actividad.ordenaMediosParaIntervenir (a : Actividad) : Bool :=
  a.ordenacionPorCuentaPropia && (a.mediosDeProduccion || a.recursosHumanos) &&
    a.finalidadDeIntervenirEnLaProduccionODistribucion

/-- [LIS 5.1, párrafo 2.º] ¿Se utiliza al menos una persona empleada con contrato laboral y jornada
completa para la ordenación? -/
def Actividad.empleaUnaPersonaAJornadaCompleta (a : Actividad) : Bool :=
  a.personasEmpleadasConContratoLaboralYJornadaCompleta ≥ 1

/-- [LIS 5.1] ¿Es actividad económica la ordenación? En el arrendamiento de inmuebles solo lo es si se
utiliza, al menos, una persona empleada con contrato laboral y jornada completa. -/
def Actividad.esActividadEconomica (a : Actividad) : Bool :=
  a.ordenaMediosParaIntervenir && (!a.esArrendamientoDeInmuebles || a.empleaUnaPersonaAJornadaCompleta)

/-- [LIS 5.1, párrafo 2.º] Arrendamiento de inmuebles ordenado con recursos humanos propios y sin ninguna
persona empleada con contrato laboral y jornada completa. -/
def arrendamientoSinEmpleados : Actividad := { recursosHumanos := true, esArrendamientoDeInmuebles := true }

/-- [LIS 5.1, párrafo 2.º] El mismo arrendamiento con una persona empleada con contrato laboral y jornada
completa dedicada a la ordenación. -/
def arrendamientoConUnEmpleado : Actividad :=
  { recursosHumanos := true, esArrendamientoDeInmuebles := true,
    personasEmpleadasConContratoLaboralYJornadaCompleta := 1 }

example : (Actividad.esActividadEconomica { mediosDeProduccion := true }) = true := by decide
example : (Actividad.esActividadEconomica { recursosHumanos := true }) = true := by decide
example : (Actividad.esActividadEconomica {}) = false := by decide
example : (Actividad.esActividadEconomica arrendamientoSinEmpleados) = false := by decide
example : (Actividad.esActividadEconomica arrendamientoConUnEmpleado) = true := by decide
example :
    (Actividad.esActividadEconomica
      { mediosDeProduccion := true, finalidadDeIntervenirEnLaProduccionODistribucion := false }) =
        false := by decide
example : (Actividad.esActividadEconomica { mediosDeProduccion := true, ordenacionPorCuentaPropia := false }) =
    false := by decide

/-- [LIS 5.1, párrafo 2.º] Un arrendamiento de inmuebles sin ninguna persona empleada con contrato laboral
y jornada completa no es actividad económica, aunque se ordenen medios de producción. -/
theorem el_arrendamientoSinEmpleado_noEsActividadEconomica (a : Actividad)
    (ha : a.esArrendamientoDeInmuebles = true)
    (h : a.personasEmpleadasConContratoLaboralYJornadaCompleta = 0) :
    a.esActividadEconomica = false := by
  have hd : decide (a.personasEmpleadasConContratoLaboralYJornadaCompleta ≥ 1) = false :=
    decide_eq_false_iff_not.mpr (by simp [h])
  simp [Actividad.esActividadEconomica, Actividad.empleaUnaPersonaAJornadaCompleta, ha, hd]

/-- [LIS 5.1, párrafo 2.º] Un arrendamiento de inmuebles que emplea a una persona con contrato laboral y
jornada completa sí es actividad económica, si la ordenación tiene la finalidad del párrafo 1.º. -/
theorem el_arrendamientoConUnEmpleado_siEsActividadEconomica (a : Actividad)
    (ha : a.esArrendamientoDeInmuebles = true) (ho : a.ordenaMediosParaIntervenir = true)
    (h : a.personasEmpleadasConContratoLaboralYJornadaCompleta ≥ 1) :
    a.esActividadEconomica = true := by
  have hd : decide (a.personasEmpleadasConContratoLaboralYJornadaCompleta ≥ 1) = true :=
    decide_eq_true_eq.mpr h
  simp [Actividad.esActividadEconomica, Actividad.empleaUnaPersonaAJornadaCompleta, ha, ho, hd]

/-- [LIS 5.1, párrafo 1.º] Sin medios de producción ni recursos humanos no hay actividad económica: la
ordenación de «uno de ambos» exige al menos uno. -/
theorem sinMediosNiRecursosHumanos_noEsActividadEconomica (a : Actividad)
    (h1 : a.mediosDeProduccion = false) (h2 : a.recursosHumanos = false) :
    a.esActividadEconomica = false := by
  simp [Actividad.esActividadEconomica, Actividad.ordenaMediosParaIntervenir, h1, h2]

/-- [LIS 5.1, párrafo 1.º] Basta con ordenar recursos humanos, sin medios de producción, para que haya
actividad económica: el párrafo pide «los medios de producción y de recursos humanos o de uno de ambos». -/
theorem conSoloRecursosHumanos_hayActividadEconomica (a : Actividad)
    (h : a.recursosHumanos = true) (hc : a.ordenacionPorCuentaPropia = true)
    (hf : a.finalidadDeIntervenirEnLaProduccionODistribucion = true)
    (ha : a.esArrendamientoDeInmuebles = false) : a.esActividadEconomica = true := by
  simp [Actividad.esActividadEconomica, Actividad.ordenaMediosParaIntervenir, h, hc, hf, ha]

/-- [LIS 5.1, párrafo 3.º] Grupo de sociedades según los criterios del art. 42 del Código de Comercio, con
las actividades de sus sociedades a efectos de la determinación del concepto. -/
structure GrupoDeSociedades where
  /-- [LIS 5.1, párrafo 3.º] La entidad forma parte de un grupo de sociedades según los criterios del
  art. 42 del Código de Comercio. -/
  formaParteDelGrupo : Bool := false
  /-- [LIS 5.1, párrafo 3.º] Hay sociedades del grupo residentes fuera de España: el artículo lo declara
  indiferente. -/
  haySociedadesNoResidentes : Bool := false
  /-- [LIS 5.1, párrafo 3.º] Hay sociedades del grupo no obligadas a formular cuentas anuales
  consolidadas: el artículo lo declara indiferente. -/
  haySociedadesSinObligacionDeConsolidar : Bool := false
  /-- [LIS 5.1] Actividades de las demás sociedades del grupo, con sus datos del art. 5.1. -/
  actividadesDeLasDemasSociedades : List Actividad := []
  /-- [LIS 5.1, párrafo 2.º] Personas empleadas con contrato laboral y jornada completa en las demás
  sociedades del grupo para la ordenación del arrendamiento. Solo computan si el criterio
  `Criterios.personaEmpleadaDelGrupoCuenta` lo permite. -/
  personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 5.1, párrafo 3.º] Grupo del art. 42 del Código de Comercio con una persona empleada a jornada
completa para la ordenación de los arrendamientos del grupo. -/
def grupoConUnaPersonaEmpleada : GrupoDeSociedades :=
  { formaParteDelGrupo := true,
    personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo := 1 }

/-- [LIS 5.1, párrafo 3.º] Grupo del art. 42 del Código de Comercio cuya única otra sociedad ordena medios de
producción. -/
def grupoConOtraSociedadQueActua : GrupoDeSociedades :=
  { formaParteDelGrupo := true, actividadesDeLasDemasSociedades := [{ mediosDeProduccion := true }] }

/-- [LIS 5.1, párrafo 3.º] El concepto de actividad económica se determina teniendo en cuenta a todas las
sociedades del grupo, con independencia de su residencia y de la obligación de formular cuentas anuales
consolidadas: la entidad realiza actividad económica si la realiza ella o cualquiera de las demás. -/
def esActividadEconomicaEnElGrupo (a : Actividad) (g : GrupoDeSociedades)
    (c : Criterios := {}) : Bool :=
  a.esActividadEconomica ||
    (g.formaParteDelGrupo &&
      (g.actividadesDeLasDemasSociedades.any (fun b => b.esActividadEconomica) ||
        (c.personaEmpleadaDelGrupoCuenta && a.esArrendamientoDeInmuebles &&
          a.ordenaMediosParaIntervenir &&
          g.personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo ≥ 1)))

example : esActividadEconomicaEnElGrupo { recursosHumanos := true } {} = true := by decide
example : esActividadEconomicaEnElGrupo {} {} = false := by decide
example : esActividadEconomicaEnElGrupo {} grupoConOtraSociedadQueActua = true := by decide
example :
    esActividadEconomicaEnElGrupo arrendamientoSinEmpleados grupoConUnaPersonaEmpleada = true := by decide
example :
    esActividadEconomicaEnElGrupo arrendamientoSinEmpleados grupoConUnaPersonaEmpleada
      { personaEmpleadaDelGrupoCuenta := false } = false := by decide
example : esActividadEconomicaEnElGrupo {} { formaParteDelGrupo := true } = false := by decide

/-- [LIS 5.1, párrafo 3.º] La residencia de las sociedades del grupo y la obligación de formular cuentas
anuales consolidadas no alteran el concepto: los dos datos son indiferentes por mandato del párrafo. -/
theorem laResidenciaYLaConsolidacion_noAlteranElConcepto (a : Actividad) (c : Criterios)
    (g : GrupoDeSociedades) (x y : Bool) :
    esActividadEconomicaEnElGrupo a { g with haySociedadesNoResidentes := x } c =
      esActividadEconomicaEnElGrupo a { g with haySociedadesSinObligacionDeConsolidar := y } c := rfl

/-- [LIS 5.1, párrafos 2.º y 3.º] Si el criterio admite la persona empleada de otra sociedad del grupo, el
arrendamiento de la entidad sin empleados propios es actividad económica en cuanto el grupo dispone de una
persona con contrato laboral y jornada completa. -/
theorem con_elCriterio_laPersonaEmpleadaDelGrupoBasta (a : Actividad) (g : GrupoDeSociedades)
    (hg : g.formaParteDelGrupo = true) (ha : a.esArrendamientoDeInmuebles = true)
    (ho : a.ordenaMediosParaIntervenir = true)
    (h : g.personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo ≥ 1) :
    esActividadEconomicaEnElGrupo a g { personaEmpleadaDelGrupoCuenta := true } = true := by
  have hd : decide (g.personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo ≥ 1) = true :=
    decide_eq_true_eq.mpr h
  simp [esActividadEconomicaEnElGrupo, hg, ha, ho, hd]

/-- [LIS 5.1, párrafo 3.º] Si la entidad no forma parte de un grupo y no realiza por sí misma actividad
económica, tampoco la realiza por el grupo: el párrafo manda mirar a las demás, no presumirla. -/
theorem fueraDelGrupo_noHayActividadEconomica (a : Actividad) (g : GrupoDeSociedades)
    (ha : a.esActividadEconomica = false) (hgrupo : g.formaParteDelGrupo = false) :
    esActividadEconomicaEnElGrupo a g = false := by
  simp [esActividadEconomicaEnElGrupo, ha, hgrupo]

/-- [LIS 5.1 y 5.2] ¿Está afecto a una actividad económica el arrendamiento de un inmueble de la entidad con
sus propias personas empleadas con contrato laboral y jornada completa? El concepto se determina teniendo en
cuenta a todas las sociedades del grupo, que es a lo que el art. 5.2 se remite con «en los términos del
apartado anterior». -/
def arrendamientoAfecto (personasEmpleadasPropias : Nat) (g : GrupoDeSociedades)
    (c : Criterios := {}) : Bool :=
  esActividadEconomicaEnElGrupo
    { recursosHumanos := true, esArrendamientoDeInmuebles := true,
      personasEmpleadasConContratoLaboralYJornadaCompleta := personasEmpleadasPropias } g c

-- Una persona empleada propia basta, sin grupo de sociedades, para que el arrendamiento esté afecto.
example : arrendamientoAfecto 1 {} = true := by decide

-- Cero personas empleadas propias y una persona empleada a jornada completa en el grupo: el arrendamiento
-- está afecto con los criterios por defecto.
example : arrendamientoAfecto 0 grupoConUnaPersonaEmpleada = true := by decide

-- Si el criterio exige que la persona empleada sea de la propia entidad arrendadora, el mismo arrendamiento
-- no está afecto.
example : arrendamientoAfecto 0 grupoConUnaPersonaEmpleada { personaEmpleadaDelGrupoCuenta := false } =
    false := by decide

/-! ## Entidad patrimonial (art. 5.2) -/

/-- [LIS 5.2] Elemento del activo de la entidad con los datos que el apartado usa para computarlo. -/
structure ElementoDelActivo where
  /-- Valor del elemento en céntimos de euro, tal como resulta de la media de los balances trimestrales. -/
  valor : Centimos := 0
  /-- [LIS 5.2, párrafo 1.º] El elemento es un valor (acción, participación u otro valor). -/
  esValor : Bool := false
  /-- [LIS 5.2, párrafo 1.º] El elemento está afecto a una actividad económica en los términos del
  apartado 1. -/
  afecto : Bool := false
  /-- [LIS 5.2.a)] Se posee para dar cumplimiento a obligaciones legales y reglamentarias. -/
  obligacionesLegalesYReglamentarias : Bool := false
  /-- [LIS 5.2.b)] Incorpora derechos de crédito nacidos de relaciones contractuales establecidas como
  consecuencia del desarrollo de actividades económicas. -/
  derechoDeCreditoDeActividadEconomica : Bool := false
  /-- [LIS 5.2.c)] Se posee por una sociedad de valores como consecuencia del ejercicio de la actividad
  constitutiva de su objeto. -/
  deSociedadDeValoresPorLaActividadDeSuObjeto : Bool := false
  /-- [LIS 5.2.d)] Porcentaje del capital de la entidad participada, en puntos básicos (500 = 5 %). -/
  pbDelCapitalDeLaParticipada : PuntosBasicos := 0
  /-- [LIS 5.2.d)] Meses de posesión de la participación (12 = un año). -/
  mesesDePosesion : Nat := 0
  /-- [LIS 5.2.d)] Se posee con la finalidad de dirigir y gestionar la participación. -/
  conFinalidadDeDirigirYGestionarLaParticipacion : Bool := false
  /-- [LIS 5.2.d)] Se dispone de la correspondiente organización de medios materiales y personales. -/
  organizacionDeMediosMaterialesYPersonales : Bool := false
  /-- [LIS 5.2.d)] La entidad participada no está comprendida en el apartado 2: no es a su vez entidad
  patrimonial. -/
  participadaNoComprendidaEnElApartado2 : Bool := true
  /-- [LIS 5.2, párrafo 2.º] El elemento es dinero o derecho de crédito procedente de la transmisión de un
  elemento patrimonial afecto o de un valor de las letras a) a d). -/
  dineroODerechoDeCreditoDeUnaTransmision : Bool := false
  /-- [LIS 5.2, párrafo 2.º] Períodos impositivos transcurridos desde esa transmisión: 0 = el propio
  período impositivo, 1 y 2 = los dos anteriores. -/
  periodosDesdeLaTransmision : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 5.2.d)] ¿Concurren las condiciones de la letra d)? Se exige al menos el 5 % del capital, un año de
posesión, la finalidad de dirigir y gestionar la participación, organización de medios materiales y
personales y que la participada no esté comprendida en el apartado 2. -/
def ElementoDelActivo.cumpleLaLetraD (e : ElementoDelActivo) : Bool :=
  e.pbDelCapitalDeLaParticipada ≥ 500 && e.mesesDePosesion ≥ 12 &&
    e.conFinalidadDeDirigirYGestionarLaParticipacion && e.organizacionDeMediosMaterialesYPersonales &&
    e.participadaNoComprendidaEnElApartado2

/-- [LIS 5.2] ¿Se computa el elemento como valor? Los de las letras a) a d) no se computan. -/
def ElementoDelActivo.esValorComputable (e : ElementoDelActivo) : Bool :=
  e.esValor && !e.obligacionesLegalesYReglamentarias && !e.derechoDeCreditoDeActividadEconomica &&
    !e.deSociedadDeValoresPorLaActividadDeSuObjeto && !e.cumpleLaLetraD

/-- [LIS 5.2, párrafo 2.º] ¿Se excluye el elemento del cómputo por ser dinero o derecho de crédito
procedente de una transmisión realizada en el período impositivo o en los dos anteriores? -/
def ElementoDelActivo.transmisionReciente (e : ElementoDelActivo) : Bool :=
  e.dineroODerechoDeCreditoDeUnaTransmision && e.periodosDesdeLaTransmision ≤ 2

/-- [LIS 5.2, párrafos 1.º y 2.º] ¿Concurre en el elemento el supuesto del apartado: es un valor computable o
no está afecto a una actividad económica, y no es de los que el párrafo 2.º manda no computar («el dinero o
derechos de crédito procedentes de la transmisión... que se haya realizado en el período impositivo o en los
dos períodos impositivos anteriores»)? Un valor afecto sigue siendo valor: el apartado no lo excluye, y de ahí
las letras a) a d). -/
def ElementoDelActivo.computaEnElNumerador (e : ElementoDelActivo) : Bool :=
  !e.transmisionReciente && (e.esValorComputable || !e.afecto)

/-- [LIS 5.2, párrafos 1.º y 2.º] ¿Entra el valor del elemento en el activo total? El criterio
`exclusionDeLaTransmisionRecienteTambienEnElDenominador` decide si el dinero y los derechos de crédito de una
transmisión reciente se excluyen también de aquí, o solo del numerador. -/
def ElementoDelActivo.computaEnElDenominador (e : ElementoDelActivo) (c : Criterios := {}) : Bool :=
  !(c.exclusionDeLaTransmisionRecienteTambienEnElDenominador && e.transmisionReciente)

/-- [LIS 5.2.d)] Participación del 10 % del capital poseída dos años con la finalidad de dirigir y
gestionar y con organización de medios materiales y personales. La organización de medios que exige la
letra d) presupone que la participación está afecta a la actividad de dirección y gestión: los medios se
ordenan para dirigir la participada, no para mantener el valor de cartera. Por eso no computa ni como
valor —la letra d) lo excluye— ni como elemento no afecto. -/
def participacionDelDiezPorCiento : ElementoDelActivo :=
  { esValor := true, afecto := true, pbDelCapitalDeLaParticipada := 1000, mesesDePosesion := 24,
    conFinalidadDeDirigirYGestionarLaParticipacion := true,
    organizacionDeMediosMaterialesYPersonales := true }

/-- [LIS 5.2.d)] La misma participación con el 4 % del capital. -/
def participacionDelCuatroPorCiento : ElementoDelActivo := { participacionDelDiezPorCiento with
  pbDelCapitalDeLaParticipada := 400 }

/-- [LIS 5.2.d)] La misma participación del 10 % poseída once meses. -/
def participacionDeOnceMeses : ElementoDelActivo := { participacionDelDiezPorCiento with
  mesesDePosesion := 11 }

example : (ElementoDelActivo.esValorComputable { esValor := true }) = true := by decide
example : (ElementoDelActivo.esValorComputable { esValor := true, afecto := true }) = true := by decide
example :
    (ElementoDelActivo.esValorComputable { esValor := true, obligacionesLegalesYReglamentarias := true }) =
      false := by decide
example : (ElementoDelActivo.cumpleLaLetraD participacionDelDiezPorCiento) = true := by decide
example : (ElementoDelActivo.cumpleLaLetraD participacionDelCuatroPorCiento) = false := by decide
example : (ElementoDelActivo.cumpleLaLetraD participacionDeOnceMeses) = false := by decide
example : (ElementoDelActivo.computaEnElNumerador { afecto := true }) = false := by decide
example : (ElementoDelActivo.computaEnElNumerador { afecto := false }) = true := by decide

/-- [LIS 5.2.d)] Una participación que cumple la letra d) no se computa como valor: la organización de
medios y la finalidad de dirigir y gestionar la sacan del cómputo de los valores. -/
theorem laLetraD_excluyeElValor (e : ElementoDelActivo) (h : e.cumpleLaLetraD = true) :
    e.esValorComputable = false := by
  simp [ElementoDelActivo.esValorComputable, h]

/-- [LIS 5.2.d)] Sin el 5 % del capital no se abre la letra d) y el valor computa, aunque se posea con la
finalidad de dirigir y gestionar la participación. -/
theorem sinElCincoPorCiento_elValorComputa (e : ElementoDelActivo)
    (h : e.pbDelCapitalDeLaParticipada < 500) : e.cumpleLaLetraD = false := by
  have hd : decide (e.pbDelCapitalDeLaParticipada ≥ 500) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)
  simp [ElementoDelActivo.cumpleLaLetraD, hd]

/-- [LIS 5.2.d)] Sin el año de posesión tampoco se abre la letra d): el plazo mínimo es un requisito
autónomo del porcentaje. -/
theorem sinElAnioDePosesion_noJuegaLaLetraD (e : ElementoDelActivo)
    (h : e.mesesDePosesion < 12) : e.cumpleLaLetraD = false := by
  have hd : decide (e.mesesDePosesion ≥ 12) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)
  simp [ElementoDelActivo.cumpleLaLetraD, hd]

/-- [LIS 5.2.a)] Un valor poseído para dar cumplimiento a obligaciones legales y reglamentarias no computa. -/
theorem elValorPorObligacionesLegales_noComputa (e : ElementoDelActivo)
    (h : e.obligacionesLegalesYReglamentarias = true) : e.esValorComputable = false := by
  simp [ElementoDelActivo.esValorComputable, h]

/-- [LIS 5.2.b)] Un valor que incorpora derechos de crédito nacidos de relaciones contractuales de
actividades económicas no computa. -/
theorem elCreditoDeActividadEconomica_noComputa (e : ElementoDelActivo)
    (h : e.derechoDeCreditoDeActividadEconomica = true) : e.esValorComputable = false := by
  simp [ElementoDelActivo.esValorComputable, h]

/-- [LIS 5.2.c)] Un valor poseído por una sociedad de valores como consecuencia del ejercicio de la
actividad constitutiva de su objeto no computa. -/
theorem elValorDeLaSociedadDeValores_noComputa (e : ElementoDelActivo)
    (h : e.deSociedadDeValoresPorLaActividadDeSuObjeto = true) : e.esValorComputable = false := by
  simp [ElementoDelActivo.esValorComputable, h]

/-- [LIS 5.2, párrafo 2.º] El dinero y los derechos de crédito de una transmisión del período impositivo o
de los dos anteriores quedan fuera del cómputo. -/
theorem laTransmisionReciente_quedaFuera (e : ElementoDelActivo)
    (h : e.dineroODerechoDeCreditoDeUnaTransmision = true) (hp : e.periodosDesdeLaTransmision ≤ 2) :
    e.transmisionReciente = true := by
  simp [ElementoDelActivo.transmisionReciente, h, hp]

/-- [LIS 5.2, párrafo 2.º] Pasados más de dos períodos impositivos, el dinero y los derechos de crédito de
la transmisión ya no se excluyen. -/
theorem laTransmisionAntigua_noQuedaFuera (e : ElementoDelActivo)
    (h : 3 ≤ e.periodosDesdeLaTransmision) : e.transmisionReciente = false := by
  have hd : decide (e.periodosDesdeLaTransmision ≤ 2) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)
  simp [ElementoDelActivo.transmisionReciente, hd]

/-- [LIS 5.2] Balance trimestral del ejercicio: sus elementos del activo. -/
structure BalanceTrimestral where
  /-- Elementos del activo del balance. -/
  elementos : List ElementoDelActivo := []
  deriving Repr, DecidableEq

/-- [LIS 5.2, párrafo 2.º] Valor del activo del balance: la suma de los valores de sus elementos que entran
en el denominador. -/
def BalanceTrimestral.valorDelActivo (b : BalanceTrimestral) (c : Criterios := {}) : Centimos :=
  b.elementos.foldl (fun acc e => if e.computaEnElDenominador c then acc + e.valor else acc) 0

/-- [LIS 5.2, párrafos 1.º y 2.º] Valor de los valores y de los elementos no afectos del balance: la suma de
los que computan en el numerador. -/
def BalanceTrimestral.valorComputable (b : BalanceTrimestral) : Centimos :=
  b.elementos.foldl (fun acc e => if e.computaEnElNumerador then acc + e.valor else acc) 0

/-- [LIS 5.2, párrafo 2.º] Ejercicio de la entidad: sus balances trimestrales —o los consolidados, si es
dominante de un grupo según los criterios del art. 42 del Código de Comercio. -/
structure Ejercicio where
  /-- Balances trimestrales del ejercicio. -/
  balances : List BalanceTrimestral := []
  /-- [LIS 5.2, párrafo 2.º] Los balances son los consolidados del grupo, por ser la entidad dominante. El
  dato no cambia la regla de la media: cambia qué balances se promedian. -/
  balancesConsolidadosDelGrupo : Bool := false
  deriving Repr, DecidableEq

/-- Media aritmética entera de una lista de importes, truncada al céntimo; 0 si no hay ninguno que
promediar. -/
def media (xs : List Centimos) : Centimos :=
  if xs.isEmpty then 0 else sumaCentimos xs / xs.length

/-- [LIS 5.2, párrafo 2.º] Valor medio del activo del ejercicio: la media de los balances trimestrales. -/
def Ejercicio.valorMedioDelActivo (ej : Ejercicio) (c : Criterios := {}) : Centimos :=
  media (ej.balances.map (fun b => b.valorDelActivo c))

/-- [LIS 5.2, párrafo 2.º] Valor medio de los valores y de los elementos no afectos del ejercicio. -/
def Ejercicio.valorMedioComputable (ej : Ejercicio) : Centimos :=
  media (ej.balances.map (fun b => b.valorComputable))

/-- [LIS 5.2] ¿Es la entidad patrimonial, es decir, no realiza una actividad económica? Lo es cuando más de
la mitad de su activo está constituido por valores o no está afecto a una actividad económica. -/
def entidadPatrimonial (ej : Ejercicio) (c : Criterios := {}) : Bool :=
  ej.valorMedioDelActivo c / 2 < ej.valorMedioComputable

/-- [LIS 5.2] Elemento afecto a una actividad económica que no es valor. -/
def elementoAfecto (v : Centimos) : ElementoDelActivo := { valor := v, afecto := true }

/-- [LIS 5.2] Elemento no afecto a una actividad económica que no es valor. -/
def elementoNoAfecto (v : Centimos) : ElementoDelActivo := { valor := v, afecto := false }

/-- [LIS 5.2] Valor no afecto a una actividad económica. -/
def valorNoAfecto (v : Centimos) : ElementoDelActivo := { valor := v, esValor := true, afecto := false }

/-- [LIS 5.2] Balance trimestral con los elementos indicados. -/
def balanceDe (es : List ElementoDelActivo) : BalanceTrimestral := { elementos := es }

/-- [LIS 5.2] Ejercicio con los balances trimestrales indicados. -/
def ejercicioDe (bs : List BalanceTrimestral) : Ejercicio := { balances := bs }

example : media [] = 0 := by decide
example : media [euros 100, euros 300] = euros 200 := by decide
example : media [euros 100, euros 100, euros 101] = eurosC 100 33 := by decide

example :
    entidadPatrimonial (ejercicioDe [balanceDe [elementoAfecto (euros 100),
      valorNoAfecto (euros 300)]]) = true := by decide
example :
    entidadPatrimonial (ejercicioDe [balanceDe [elementoAfecto (euros 100),
      elementoAfecto (euros 100)]]) = false := by decide
example : entidadPatrimonial (ejercicioDe []) = false := by decide
example : entidadPatrimonial (ejercicioDe [balanceDe [elementoNoAfecto (euros 100)]]) = true := by decide
example :
    entidadPatrimonial (ejercicioDe [balanceDe [elementoNoAfecto (euros 100),
      elementoAfecto (euros 100)]]) = false := by decide

-- Una participación del 10 % que cumple la letra d) está afecta: 900.000 € de participación y 200.000 € de
-- elemento no afecto sobre un activo de 1.100.000 € dejan el numerador en el 18,18 % del activo.
example :
    entidadPatrimonial (ejercicioDe [balanceDe
      [{ participacionDelDiezPorCiento with valor := euros 900000 },
        elementoNoAfecto (euros 200000)]]) = false := by decide

-- La misma participación con el 4 % no abre la letra d): computa como valor aunque esté afecta y la
-- entidad es patrimonial.
example :
    entidadPatrimonial (ejercicioDe [balanceDe
      [{ participacionDelCuatroPorCiento with valor := euros 900000 },
        elementoNoAfecto (euros 200000)]]) = true := by decide

-- Un inmueble arrendado por la entidad sin empleados propios: el arrendamiento es actividad económica
-- porque el grupo tiene una persona empleada a jornada completa, así que el inmueble está afecto, no
-- computa y la entidad no es patrimonial (200.000 sobre 1.100.000, el 18,18 %).
example :
    entidadPatrimonial (ejercicioDe [balanceDe
      [{ valor := euros 900000, afecto := arrendamientoAfecto 0 grupoConUnaPersonaEmpleada },
        elementoNoAfecto (euros 200000)]]) = false := by decide

-- Con el criterio que no admite la persona empleada del grupo, el arrendamiento deja de ser actividad
-- económica, el inmueble no está afecto y sus 900.000 € computan: la entidad es patrimonial.
example :
    entidadPatrimonial (ejercicioDe [balanceDe
      [{ valor := euros 900000,
          afecto := arrendamientoAfecto 0 grupoConUnaPersonaEmpleada
            { personaEmpleadaDelGrupoCuenta := false } },
        elementoNoAfecto (euros 200000)]]) { personaEmpleadaDelGrupoCuenta := false } = true := by decide

/-- [LIS 5.2] Una entidad sin balances no es patrimonial: sin activo no hay mitad que superar, y el
precepto no la presume. -/
theorem sinBalances_noEsPatrimonial : entidadPatrimonial (ejercicioDe []) = false := by decide

/-- [LIS 5.2] Más de la mitad: con la mitad exacta del activo en valores o elementos no afectos la entidad
no es patrimonial. -/
theorem laMitadExacta_noBasta :
    entidadPatrimonial (ejercicioDe [balanceDe [elementoNoAfecto (euros 50),
      elementoAfecto (euros 50)]]) = false := by decide

/-- [LIS 5.2] Con un céntimo más que la mitad del activo en valores o elementos no afectos, la entidad es
patrimonial. -/
theorem unCentimoMasDeLaMitad_basta :
    entidadPatrimonial (ejercicioDe [balanceDe [elementoNoAfecto (eurosC 50 1),
      elementoAfecto (eurosC 49 99)]]) = true := by decide

/-- [LIS 5.2] Si el numerador es cero, la entidad no es patrimonial: no hay valores ni elementos no afectos
que superen la mitad del activo. -/
theorem conElNumeradorACero_noEsPatrimonial (ej : Ejercicio) (c : Criterios)
    (h : ej.valorMedioComputable = 0) : entidadPatrimonial ej c = false := by
  simp [entidadPatrimonial, h]

/-- [LIS 5.2, párrafo 2.º] La regla de la media no distingue los balances individuales de los consolidados:
lo que cambia es la lista de balances que se aporta. -/
theorem laMedia_noDistingueConsolidados (ej : Ejercicio) (c : Criterios) (x : Bool) :
    entidadPatrimonial { ej with balancesConsolidadosDelGrupo := x } c = entidadPatrimonial ej c := rfl

/-- [LIS 5.2, párrafo 1.º] La entidad es patrimonial exactamente cuando más de la mitad de su activo medio
está constituido por valores o no está afecto. -/
theorem esPatrimonial_iff_masDeLaMitad (ej : Ejercicio) (c : Criterios) :
    entidadPatrimonial ej c = true ↔ ej.valorMedioDelActivo c / 2 < ej.valorMedioComputable := by
  simp [entidadPatrimonial]

/-! ## El dinero y los derechos de crédito de una transmisión reciente (art. 5.2, párrafo 2.º) -/

/-- [LIS 5.2, párrafo 2.º] Dinero de la venta de un inmueble afecto, cobrado en el propio período
impositivo. -/
def dineroDeUnaVentaReciente : ElementoDelActivo :=
  { valor := euros 40000, afecto := false, dineroODerechoDeCreditoDeUnaTransmision := true,
    periodosDesdeLaTransmision := 0 }

/-- [LIS 5.2, párrafo 2.º] Ejercicio con un inmueble afecto de 30.000 €, un elemento no afecto de 40.000 € y
los 40.000 € de la venta de otro inmueble afecto, cobrados en el propio período impositivo. -/
def ejercicioConVentaReciente : Ejercicio :=
  ejercicioDe [balanceDe [elementoAfecto (euros 30000), elementoNoAfecto (euros 40000),
    dineroDeUnaVentaReciente]]

/-- [LIS 5.2, párrafo 2.º] El mismo ejercicio con la venta realizada cuatro períodos impositivos antes. -/
def ejercicioConVentaAntigua : Ejercicio :=
  ejercicioDe [balanceDe [elementoAfecto (euros 30000), elementoNoAfecto (euros 40000),
    { dineroDeUnaVentaReciente with periodosDesdeLaTransmision := 4 }]]

example : entidadPatrimonial ejercicioConVentaReciente = true := by decide
example :
    entidadPatrimonial ejercicioConVentaReciente
      { exclusionDeLaTransmisionRecienteTambienEnElDenominador := false } = false := by decide
example : entidadPatrimonial ejercicioConVentaAntigua = true := by decide

/-- [LIS 5.2, párrafo 2.º] El dinero de la venta de un elemento afecto, cobrado en el período impositivo o
en los dos anteriores, no computa en el activo total si el criterio lo excluye de los dos lados. -/
theorem laVentaReciente_noComputaEnElDenominador (c : Criterios)
    (h : c.exclusionDeLaTransmisionRecienteTambienEnElDenominador = true) :
    dineroDeUnaVentaReciente.computaEnElDenominador c = false := by
  simp [dineroDeUnaVentaReciente, ElementoDelActivo.computaEnElDenominador,
    ElementoDelActivo.transmisionReciente, h]

/-- [LIS 5.2, párrafo 2.º] El dinero de la venta reciente no computa nunca en el numerador: el párrafo 2.º lo
ordena sin distinguir, y el criterio solo alcanza al activo total. -/
theorem laVentaReciente_noComputaEnElNumerador :
    dineroDeUnaVentaReciente.computaEnElNumerador = false := by
  simp [dineroDeUnaVentaReciente, ElementoDelActivo.computaEnElNumerador,
    ElementoDelActivo.transmisionReciente]

/-- [LIS 5.2, párrafo 2.º] Con la exclusión del dinero de la venta reciente, el activo del ejercicio se
reduce a los 70.000 € que no proceden de la transmisión. -/
theorem laVentaReciente_reduceElActivo :
    ejercicioConVentaReciente.valorMedioDelActivo = euros 70000 := by decide

/-! ## Atribución de rentas (art. 6) -/

/-- [LIS 6.1] Entidades en régimen de atribución de rentas: sus rentas, y las retenciones e ingresos a
cuenta soportados, se atribuyen a sus miembros. -/
inductive EntidadEnAtribucionDeRentas where
  /-- [LIS 6.1] Sociedad civil que no tiene la consideración de contribuyente de este Impuesto. -/
  | sociedadCivilNoContribuyente
  /-- [LIS 6.1] Herencia yacente. -/
  | herenciaYacente
  /-- [LIS 6.1] Comunidad de bienes. -/
  | comunidadDeBienes
  /-- [LIS 6.1] Demás entidades a que se refiere el art. 35.4 de la Ley 58/2003, General Tributaria. -/
  | otraEntidadDelApartado4DelArt35DeLaLGT
  deriving Repr, DecidableEq

/-- [LIS 6.1] Miembro a quien se atribuyen las rentas de la entidad. -/
inductive Miembro where
  /-- Socio de una sociedad civil. -/
  | socio
  /-- Heredero de una herencia yacente. -/
  | heredero
  /-- Comunero de una comunidad de bienes. -/
  | comunero
  /-- Partícipe de las demás entidades del art. 35.4 de la Ley General Tributaria. -/
  | participe
  deriving Repr, DecidableEq

/-- [LIS 6.1] Las cuatro clases de entidades del apartado 1, en su orden. -/
def entidadesDelApartado1 : List EntidadEnAtribucionDeRentas :=
  [.sociedadCivilNoContribuyente, .herenciaYacente, .comunidadDeBienes,
   .otraEntidadDelApartado4DelArt35DeLaLGT]

/-- [LIS 6.1] ¿Está la entidad en el catálogo del apartado 1? -/
def EntidadEnAtribucionDeRentas.enElCatalogo (e : EntidadEnAtribucionDeRentas) : Bool :=
  decide (e ∈ entidadesDelApartado1)

/-- [LIS 6.1] ¿A quién se atribuyen las rentas? A los socios, herederos, comuneros o partícipes,
respectivamente. -/
def EntidadEnAtribucionDeRentas.miembroAlQueSeAtribuyen :
    EntidadEnAtribucionDeRentas → Miembro
  | .sociedadCivilNoContribuyente => .socio
  | .herenciaYacente => .heredero
  | .comunidadDeBienes => .comunero
  | .otraEntidadDelApartado4DelArt35DeLaLGT => .participe

/-- [LIS 6.1] Partidas que se atribuyen a los miembros: las rentas y las retenciones e ingresos a cuenta
soportados. -/
structure Atribucion where
  /-- Rentas de la entidad, en céntimos con signo. -/
  rentas : Saldo := 0
  /-- Retenciones e ingresos a cuenta soportados, en céntimos. -/
  retencionesEIngresosACuenta : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 6.1] Renta atribuida a un miembro: la de la entidad, sin alteración, porque el precepto la atribuye
«de acuerdo con lo establecido en la Sección 2.ª del Título X» de la Ley 35/2006, cuyas reglas no fija esta
Ley. -/
def rentaAtribuida (_e : EntidadEnAtribucionDeRentas) (a : Atribucion) : Saldo :=
  a.rentas

/-- [LIS 6.2] ¿Tributa la entidad por el Impuesto sobre Sociedades? No, salvo por lo dispuesto en el
apartado 12 del art. 15 bis. -/
def tributaPorElImpuesto (_e : EntidadEnAtribucionDeRentas)
    (excepcionDelApartado12DelArt15Bis : Bool) : Bool :=
  excepcionDelApartado12DelArt15Bis

example : entidadesDelApartado1.length = 4 := by decide
example : EntidadEnAtribucionDeRentas.sociedadCivilNoContribuyente.enElCatalogo = true := by decide
example : (EntidadEnAtribucionDeRentas.miembroAlQueSeAtribuyen .herenciaYacente) = .heredero := by decide
example : (EntidadEnAtribucionDeRentas.miembroAlQueSeAtribuyen .comunidadDeBienes) = .comunero := by decide
example : tributaPorElImpuesto .comunidadDeBienes false = false := by decide
example : tributaPorElImpuesto .comunidadDeBienes true = true := by decide

/-- [LIS 6.1] Las cuatro clases del apartado 1 son las únicas entidades en régimen de atribución: no hay una
quinta fuera del catálogo. -/
theorem todo_entidad_enAtribucion_estaEnElCatalogo (e : EntidadEnAtribucionDeRentas) :
    e.enElCatalogo = true := by
  cases e <;> decide

/-- [LIS 6.1] El destinatario de la atribución depende de la clase de entidad: dos entidades que atribuyen a
miembros distintos son entidades distintas, de modo que la correspondencia entre clase y miembro es
inyectiva. -/
theorem clasesDistintas_destinatariosDistintos (e e' : EntidadEnAtribucionDeRentas)
    (h : e.miembroAlQueSeAtribuyen = e'.miembroAlQueSeAtribuyen) : e = e' := by
  cases e <;> cases e' <;> simp_all [EntidadEnAtribucionDeRentas.miembroAlQueSeAtribuyen]

/-- [LIS 6.2] Las entidades en régimen de atribución de rentas no tributan por el Impuesto sobre Sociedades:
sin la excepción del art. 15 bis.12 no hay sujeción. -/
theorem sinLaExcepcionDel15Bis12_noTributan (e : EntidadEnAtribucionDeRentas) :
    tributaPorElImpuesto e false = false := by
  simp [tributaPorElImpuesto]

/-- [LIS 6.2] Cuando concurre la excepción del apartado 12 del art. 15 bis, la entidad tributa por la partida
que ese precepto regula y no por el resto de sus rentas, que se atribuyen a los miembros (art. 6.1): la
excepción no la convierte en contribuyente del Impuesto. -/
theorem conLaExcepcionDel15Bis12_siTributan (e : EntidadEnAtribucionDeRentas) :
    tributaPorElImpuesto e true = true := by
  simp [tributaPorElImpuesto]

/-- [LIS 6.1] La atribución no altera las rentas: lo que se atribuye es la renta de la entidad, y las
retenciones e ingresos a cuenta van con ella. -/
theorem laAtribucion_noAlteraLasRentas (e : EntidadEnAtribucionDeRentas) (a : Atribucion) :
    rentaAtribuida e a = a.rentas := rfl

/-! ## Contribuyentes (art. 7) -/

/-- [LIS 7.1] Clases de entidades que, con residencia en territorio español, son contribuyentes del Impuesto.
Las once letras del apartado 1 se recogen en doce clases, porque la letra e) comprende dos entidades
distintas (los fondos de capital-riesgo y los fondos de inversión colectiva de tipo cerrado). -/
inductive ClaseDeEntidad where
  /-- [LIS 7.1.a)] Personas jurídicas, excluidas las sociedades civiles que no tengan objeto mercantil. -/
  | personaJuridica
  /-- [LIS 7.1.b)] Sociedades agrarias de transformación (Real Decreto 1776/1981, de 3 de agosto). -/
  | sociedadAgrariaDeTransformacion
  /-- [LIS 7.1.c)] Fondos de inversión (Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión
  Colectiva). -/
  | fondoDeInversion
  /-- [LIS 7.1.d)] Uniones temporales de empresas (Ley 18/1982, de 26 de mayo). -/
  | unionTemporalDeEmpresas
  /-- [LIS 7.1.e)] Fondos de capital-riesgo (Ley 22/2014, de 12 de noviembre). -/
  | fondoDeCapitalRiesgo
  /-- [LIS 7.1.e)] Fondos de inversión colectiva de tipo cerrado (Ley 22/2014, de 12 de noviembre). -/
  | fondoDeInversionColectivaDeTipoCerrado
  /-- [LIS 7.1.f)] Fondos de pensiones (texto refundido aprobado por el Real Decreto Legislativo 1/2002, de
  29 de noviembre). -/
  | fondoDePensiones
  /-- [LIS 7.1.g)] Fondos de regulación del mercado hipotecario (Ley 2/1981, de 25 de marzo). -/
  | fondoDeRegulacionDelMercadoHipotecario
  /-- [LIS 7.1.h)] Fondos de titulización (Ley 5/2015, de fomento de la financiación empresarial). -/
  | fondoTitulizacion
  /-- [LIS 7.1.i)] Fondos de garantía de inversiones (Ley 24/1988, de 28 de julio, del Mercado de Valores). -/
  | fondoDeGarantiaDeInversiones
  /-- [LIS 7.1.j)] Comunidades titulares de montes vecinales en mano común (Ley 55/1980, de 11 de noviembre,
  o la legislación autonómica correspondiente). -/
  | comunidadTitularDeMontesVecinalesEnManoComun
  /-- [LIS 7.1.k)] Fondos de Activos Bancarios (disposición adicional décima de la Ley 9/2012, de 14 de
  noviembre). -/
  | fondoDeActivosBancarios
  deriving Repr, DecidableEq

/-- [LIS 7.1] Las doce clases del apartado 1, en el orden de sus letras. -/
def clasesDelApartado1 : List ClaseDeEntidad :=
  [.personaJuridica, .sociedadAgrariaDeTransformacion, .fondoDeInversion, .unionTemporalDeEmpresas,
   .fondoDeCapitalRiesgo, .fondoDeInversionColectivaDeTipoCerrado, .fondoDePensiones,
   .fondoDeRegulacionDelMercadoHipotecario, .fondoTitulizacion, .fondoDeGarantiaDeInversiones,
   .comunidadTitularDeMontesVecinalesEnManoComun, .fondoDeActivosBancarios]

/-- [LIS 7.1] ¿Está la clase en el catálogo del apartado 1? -/
def ClaseDeEntidad.enElCatalogo (c : ClaseDeEntidad) : Bool := decide (c ∈ clasesDelApartado1)

/-- [LIS 7.1] Entidad con los datos de la sujeción del apartado 1: su clase, su residencia y, para las
personas jurídicas, si es una sociedad civil y si tiene objeto mercantil. -/
structure Entidad where
  /-- Clase de entidad del apartado 1. -/
  clase : ClaseDeEntidad := .personaJuridica
  /-- [LIS 7.1] Tiene su residencia en territorio español, en el sentido del art. 8.1. -/
  residenteEnTerritorioEspanol : Bool := true
  /-- [LIS 7.1.a)] Es una sociedad civil. -/
  esSociedadCivil : Bool := false
  /-- [LIS 7.1.a)] La sociedad civil tiene objeto mercantil. -/
  tieneObjetoMercantil : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 7.1.a)] ¿Queda la entidad excluida por ser una sociedad civil sin objeto mercantil? La exclusión
solo alcanza a las personas jurídicas de la letra a). -/
def Entidad.excluidaPorSociedadCivilSinObjetoMercantil (e : Entidad) : Bool :=
  (e.clase == .personaJuridica) && e.esSociedadCivil && !e.tieneObjetoMercantil

/-- [LIS 7.1] Es contribuyente la entidad de una de las clases del apartado 1 cuando tiene su residencia en
territorio español, salvo la sociedad civil sin objeto mercantil. -/
def Entidad.esContribuyente (e : Entidad) : Bool :=
  e.clase.enElCatalogo && e.residenteEnTerritorioEspanol &&
    !e.excluidaPorSociedadCivilSinObjetoMercantil

/-- [LIS 7.1] «Ser contribuyente» como proposición. -/
def Entidad.EsContribuyente (e : Entidad) : Prop := e.esContribuyente = true

instance (e : Entidad) : Decidable e.EsContribuyente :=
  inferInstanceAs (Decidable (e.esContribuyente = true))

/-- [LIS 7.2] Renta gravable: los contribuyentes son gravados por la totalidad de la renta que obtengan,
con independencia del lugar donde se hubiere producido y cualquiera que sea la residencia del pagador. -/
def esGravable (e : Entidad) (r : RentaObtenida) : Bool := e.esContribuyente && r.obtenida

/-- [LIS 7.1.j)] Comunidad titular de montes vecinales en mano común residente fuera de España. -/
def comunidadDeMontesNoResidente : Entidad :=
  { clase := .comunidadTitularDeMontesVecinalesEnManoComun, residenteEnTerritorioEspanol := false }

example : clasesDelApartado1.length = 12 := by decide
example : ({} : Entidad).esContribuyente = true := by decide
example : ({} : Entidad).EsContribuyente := by decide
example : (Entidad.esContribuyente { residenteEnTerritorioEspanol := false }) = false := by decide
example : (Entidad.esContribuyente { esSociedadCivil := true }) = false := by decide
example : (Entidad.esContribuyente { esSociedadCivil := true, tieneObjetoMercantil := true }) = true := by decide
example : (Entidad.esContribuyente { clase := .fondoDePensiones }) = true := by decide
example : (Entidad.esContribuyente { clase := .fondoDeActivosBancarios }) = true := by decide
example : comunidadDeMontesNoResidente.esContribuyente = false := by decide
example : esGravable {} { importe := -euros 900, lugarDeProduccion := .extranjera } = true := by decide

/-- [LIS 7.1] Toda clase del apartado 1 está en el catálogo: no queda ninguna de las doce fuera. -/
theorem todo_clase_estaEnElCatalogo (c : ClaseDeEntidad) : c.enElCatalogo = true := by
  cases c <;> decide

/-- [LIS 7.1.a)] Una sociedad civil sin objeto mercantil, aunque sea persona jurídica y resida en España, no
es contribuyente: la letra a) la excluye expresamente. -/
theorem laSociedadCivilSinObjetoMercantil_noEsContribuyente (e : Entidad)
    (hclase : e.clase = .personaJuridica) (hsoc : e.esSociedadCivil = true)
    (hmcr : e.tieneObjetoMercantil = false) (hres : e.residenteEnTerritorioEspanol = true) :
    e.esContribuyente = false := by
  simp [Entidad.esContribuyente, Entidad.excluidaPorSociedadCivilSinObjetoMercantil, hclase, hsoc, hmcr,
    hres]

/-- [LIS 7.1.a)] La sociedad civil con objeto mercantil sí es contribuyente: la exclusión de la letra a) solo
alcanza a la que carece de objeto mercantil. -/
theorem laSociedadCivilConObjetoMercantil_siEsContribuyente (e : Entidad)
    (hcat : e.clase.enElCatalogo = true) (hmcr : e.tieneObjetoMercantil = true)
    (hres : e.residenteEnTerritorioEspanol = true) : e.esContribuyente = true := by
  simp [Entidad.esContribuyente, Entidad.excluidaPorSociedadCivilSinObjetoMercantil, hcat, hmcr, hres]

/-- [LIS 7.1] Sin residencia en territorio español no se es contribuyente: el apartado 1 somete a las
entidades «cuando tengan su residencia en territorio español». -/
theorem sinResidencia_noEsContribuyente (e : Entidad)
    (h : e.residenteEnTerritorioEspanol = false) : e.esContribuyente = false := by
  simp [Entidad.esContribuyente, h]

/-- [LIS 7.2] El lugar de producción de la renta y la residencia del pagador no excluyen nada: el
contribuyente es gravado por la totalidad de la renta que obtenga. -/
theorem laTotalidadDeLaRenta_noDependeDelLugar (e : Entidad) (r : RentaObtenida) (l p : Jurisdiccion) :
    esGravable e { r with lugarDeProduccion := l, residenciaDelPagador := p } = esGravable e r := rfl

/-- [LIS 7.1 y 7.2] El fondo de pensiones es contribuyente y lo es por la totalidad de la renta que obtenga,
también por la de fuente extranjera pagada por un no residente. -/
theorem elFondoDePensiones_tributaPorTodo (r : RentaObtenida) (h : r.obtenida = true) :
    esGravable { clase := .fondoDePensiones }
      { r with lugarDeProduccion := .extranjera, residenciaDelPagador := .extranjera } = true := by
  simp [esGravable, Entidad.esContribuyente, ClaseDeEntidad.enElCatalogo, clasesDelApartado1,
    Entidad.excluidaPorSociedadCivilSinObjetoMercantil, h]

/-! ## Residencia y domicilio fiscal (art. 8) -/

/-- [LIS 8.1] Datos de la residencia de la entidad: los tres requisitos alternativos del apartado 1 y la
glosa de la letra c). -/
structure DatosDeResidencia where
  /-- [LIS 8.1.a)] Se ha constituido conforme a las leyes españolas. -/
  constituidaConformeALeyesEspanolas : Bool := false
  /-- [LIS 8.1.b)] Tiene su domicilio social en territorio español. -/
  domicilioSocialEnTerritorioEspanol : Bool := false
  /-- [LIS 8.1.c)] Tiene su sede de dirección efectiva en territorio español. -/
  sedeDeDireccionEfectivaEnTerritorioEspanol : Bool := false
  /-- [LIS 8.1.c), párrafo 2.º] En España radica la dirección y control del conjunto de sus actividades, que
  es lo que determina que la sede de dirección efectiva esté en territorio español. -/
  direccionYControlDelConjuntoDeSusActividadesEnTerritorioEspanol : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 8.1.c), párrafo 2.º] Se entiende que la entidad tiene su sede de dirección efectiva en territorio
español cuando en él radica la dirección y control del conjunto de sus actividades. -/
def DatosDeResidencia.esResidentePorSedeDeDireccionEfectiva (d : DatosDeResidencia) : Bool :=
  d.sedeDeDireccionEfectivaEnTerritorioEspanol &&
    d.direccionYControlDelConjuntoDeSusActividadesEnTerritorioEspanol

/-- [LIS 8.1] Es residente en territorio español la entidad en la que concurra alguno de los tres requisitos:
son alternativos y basta uno. -/
def DatosDeResidencia.esResidente (d : DatosDeResidencia) : Bool :=
  d.constituidaConformeALeyesEspanolas || d.domicilioSocialEnTerritorioEspanol ||
    d.esResidentePorSedeDeDireccionEfectiva

/-- [LIS 8.1, párrafo 3.º] Datos de la presunción de residencia de las entidades radicadas en un país o
territorio de nula tributación o calificado como paraíso fiscal. -/
structure PresuncionDeResidencia where
  /-- Está radicada en un país o territorio de nula tributación —según el apartado 2 de la disposición
  adicional primera de la Ley 36/2006, de 29 de noviembre— o calificado como paraíso fiscal —según el
  apartado 1 de la misma disposición adicional—. -/
  radicadaEnPaisONulaTributacionOParaisoFiscal : Bool := false
  /-- Sus activos principales consisten, directa o indirectamente, en bienes situados o derechos que se
  cumplan o ejerciten en territorio español. -/
  activosPrincipalesEnEspana : Bool := false
  /-- Su actividad principal se desarrolla en territorio español. -/
  actividadPrincipalEnEspana : Bool := false
  /-- Acredita que su dirección y efectiva gestión tienen lugar en aquel país o territorio. -/
  acreditaDireccionYGestionEfectivasEnAquelPais : Bool := false
  /-- Acredita que su constitución y operativa responden a motivos económicos válidos y a razones
  empresariales sustantivas distintas de la gestión de valores u otros activos. -/
  acreditaMotivosEconomicosValidosYRazonesEmpresarialesSustantivas : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 8.1, párrafo 3.º] ¿Puede la Administración tributaria presumir que la entidad tiene su residencia en
territorio español? La presunción cede si la entidad acredita las dos condiciones de la salvedad: la
dirección y gestión efectivas en aquel país y los motivos económicos válidos con razones empresariales
sustantivas. -/
def PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana
    (p : PresuncionDeResidencia) : Bool :=
  p.radicadaEnPaisONulaTributacionOParaisoFiscal &&
    (p.activosPrincipalesEnEspana || p.actividadPrincipalEnEspana) &&
    !(p.acreditaDireccionYGestionEfectivasEnAquelPais &&
        p.acreditaMotivosEconomicosValidosYRazonesEmpresarialesSustantivas)

/-- [LIS 8.1] Residencia de la entidad: la que resulta de los tres criterios del apartado 1 o, si no
concurre ninguno, la que la Administración puede presumir por el párrafo 3.º. -/
def residenciaEnTerritorioEspanol (d : DatosDeResidencia) (p : PresuncionDeResidencia) : Bool :=
  d.esResidente || p.puedePresumirseLaResidenciaEnEspana

/-- [LIS 8.1, párrafo 3.º] Entidad radicada en un territorio de nula tributación cuyos activos principales
están situados en España. -/
def presuncionConActivosPrincipalesEnEspana : PresuncionDeResidencia :=
  { radicadaEnPaisONulaTributacionOParaisoFiscal := true, activosPrincipalesEnEspana := true }

/-- [LIS 8.2] Lugar del domicilio fiscal: el domicilio social o el lugar donde se realiza la gestión o
dirección, identificados por un número de municipio. -/
abbrev Lugar := Nat

/-- [LIS 8.2] Datos del domicilio fiscal: el domicilio social, el lugar de la gestión o dirección y el del
mayor valor del inmovilizado. -/
structure DatosDeDomicilioFiscal where
  /-- Domicilio social de la entidad. -/
  domicilioSocial : Lugar := 0
  /-- [LIS 8.2] En el domicilio social está efectivamente centralizada la gestión administrativa y la
  dirección de sus negocios. -/
  gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial : Bool := false
  /-- [LIS 8.2] Lugar en que se realiza dicha gestión o dirección. -/
  lugarDeLaGestionODireccion : Lugar := 0
  /-- [LIS 8.2, párrafo 2.º] El lugar de la gestión o dirección puede establecerse con los criterios
  anteriores; si no, prevalece el del mayor valor del inmovilizado. -/
  puedeEstablecerseElLugarDeLaGestionODireccion : Bool := false
  /-- [LIS 8.2, párrafo 2.º] Lugar donde radica el mayor valor del inmovilizado. -/
  lugarDelMayorValorDelInmovilizado : Lugar := 0
  deriving Repr, DecidableEq

/-- [LIS 8.2] Criterio con el que se determina el domicilio fiscal, en el orden del artículo. -/
inductive CriterioDelDomicilio where
  /-- El domicilio social, porque en él está centralizada la gestión y la dirección. -/
  | domicilioSocial
  /-- El lugar en que se realiza la gestión o la dirección de los negocios. -/
  | lugarDeLaGestionODireccion
  /-- El lugar donde radica el mayor valor del inmovilizado, si no puede establecerse otro. -/
  | lugarDelMayorValorDelInmovilizado
  deriving Repr, DecidableEq

/-- [LIS 8.2] Criterio aplicable según el apartado: el domicilio social si en él está efectivamente
centralizada la gestión administrativa y la dirección de los negocios; en otro caso, el lugar de esa gestión
o dirección; y si no puede establecerse, el del mayor valor del inmovilizado. -/
def criterioDelDomicilioFiscal (d : DatosDeDomicilioFiscal) : CriterioDelDomicilio :=
  if d.gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial then .domicilioSocial
  else if d.puedeEstablecerseElLugarDeLaGestionODireccion then .lugarDeLaGestionODireccion
  else .lugarDelMayorValorDelInmovilizado

/-- [LIS 8.2] Domicilio fiscal del contribuyente residente, según el criterio que resulte del apartado. -/
def domicilioFiscal (d : DatosDeDomicilioFiscal) : Lugar :=
  match criterioDelDomicilioFiscal d with
  | .domicilioSocial => d.domicilioSocial
  | .lugarDeLaGestionODireccion => d.lugarDeLaGestionODireccion
  | .lugarDelMayorValorDelInmovilizado => d.lugarDelMayorValorDelInmovilizado

/-- [LIS 8.1.c)] Entidad con sede de dirección efectiva en España, pero sin que en ella radique la dirección
y control del conjunto de sus actividades. -/
def sedeSinDireccionYControl : DatosDeResidencia :=
  { sedeDeDireccionEfectivaEnTerritorioEspanol := true,
    direccionYControlDelConjuntoDeSusActividadesEnTerritorioEspanol := false }

/-- [LIS 8.1, párrafo 3.º] La presunción de la entidad radicada en territorio de nula tributación con las dos
acreditaciones de la salvedad. -/
def presuncionConLasDosAcreditaciones : PresuncionDeResidencia :=
  { presuncionConActivosPrincipalesEnEspana with
    acreditaDireccionYGestionEfectivasEnAquelPais := true,
    acreditaMotivosEconomicosValidosYRazonesEmpresarialesSustantivas := true }

example : ({} : DatosDeResidencia).esResidente = false := by decide
example : (DatosDeResidencia.esResidente { constituidaConformeALeyesEspanolas := true }) = true := by decide
example : (DatosDeResidencia.esResidente { domicilioSocialEnTerritorioEspanol := true }) = true := by decide
example : (DatosDeResidencia.esResidente { sedeDeDireccionEfectivaEnTerritorioEspanol := true }) = true := by
  decide
example : sedeSinDireccionYControl.esResidente = false := by decide
example : PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana {} = false := by decide
example : PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana
    presuncionConActivosPrincipalesEnEspana = true := by decide
example : PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana
    presuncionConLasDosAcreditaciones = false := by decide
example : residenciaEnTerritorioEspanol {} presuncionConActivosPrincipalesEnEspana = true := by decide
example : residenciaEnTerritorioEspanol {} {} = false := by decide

/-- [LIS 8.2] Domicilio social 7 con la gestión administrativa y la dirección centralizadas en él. -/
def domicilioConGestionCentralizada : DatosDeDomicilioFiscal :=
  { domicilioSocial := 7, gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial := true }

/-- [LIS 8.2] Domicilio social 7 y gestión efectiva en el 9, sin centralización en el domicilio social. -/
def domicilioConGestionFuera : DatosDeDomicilioFiscal :=
  { domicilioSocial := 7, lugarDeLaGestionODireccion := 9,
    puedeEstablecerseElLugarDeLaGestionODireccion := true }

/-- [LIS 8.2, párrafo 2.º] Ni domicilio social centralizado ni lugar de gestión establecible: el mayor valor
del inmovilizado radica en el 11. -/
def domicilioSinLugarEstablecible : DatosDeDomicilioFiscal :=
  { domicilioSocial := 7, lugarDeLaGestionODireccion := 9, lugarDelMayorValorDelInmovilizado := 11 }

example : criterioDelDomicilioFiscal {} = .lugarDelMayorValorDelInmovilizado := by decide
example : domicilioFiscal domicilioConGestionCentralizada = 7 := by decide
example : domicilioFiscal domicilioConGestionFuera = 9 := by decide
example : domicilioFiscal domicilioSinLugarEstablecible = 11 := by decide
example : criterioDelDomicilioFiscal domicilioConGestionCentralizada = .domicilioSocial := by decide
example : criterioDelDomicilioFiscal domicilioSinLugarEstablecible = .lugarDelMayorValorDelInmovilizado := by
  decide

/-- [LIS 8.1] Los tres criterios del apartado 1 son alternativos: basta con haberse constituido conforme a
las leyes españolas para ser residente, aunque el domicilio social y la sede estén fuera. -/
theorem elPrimerCriterio_basta (d : DatosDeResidencia)
    (h : d.constituidaConformeALeyesEspanolas = true) : d.esResidente = true := by
  simp [DatosDeResidencia.esResidente, h]

/-- [LIS 8.1.c)] La sede de dirección efectiva exige que en España radique la dirección y control del
conjunto de las actividades: sin ese control no hay residencia por la letra c). -/
theorem sinDireccionYControl_noHayResidenciaPorLaLetraC (d : DatosDeResidencia)
    (h : d.direccionYControlDelConjuntoDeSusActividadesEnTerritorioEspanol = false) :
    d.esResidentePorSedeDeDireccionEfectiva = false := by
  simp [DatosDeResidencia.esResidentePorSedeDeDireccionEfectiva, h]

/-- [LIS 8.1] Sin ninguno de los tres requisitos la entidad no es residente por el apartado 1: la residencia
no se presume por el apartado 1, sino, en su caso, por el párrafo 3.º. -/
theorem sinNingunRequisito_noEsResidente (d : DatosDeResidencia)
    (h1 : d.constituidaConformeALeyesEspanolas = false)
    (h2 : d.domicilioSocialEnTerritorioEspanol = false)
    (h3 : d.sedeDeDireccionEfectivaEnTerritorioEspanol = false) : d.esResidente = false := by
  simp [DatosDeResidencia.esResidente, DatosDeResidencia.esResidentePorSedeDeDireccionEfectiva, h1, h2, h3]

/-- [LIS 8.1, párrafo 3.º] Fuera de los territorios de nula tributación y de los calificados como paraíso
fiscal la presunción no opera: el párrafo solo alcanza a las entidades radicadas en ellos. -/
theorem fueraDeLosTerritoriosDelParrafo3_noHayPresuncion (p : PresuncionDeResidencia)
    (h : p.radicadaEnPaisONulaTributacionOParaisoFiscal = false) :
    p.puedePresumirseLaResidenciaEnEspana = false := by
  simp [PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana, h]

/-- [LIS 8.1, párrafo 3.º] La salvedad exige las dos acreditaciones: acreditada solo la dirección y gestión
efectivas, la presunción de residencia en España se mantiene. -/
theorem conUnaSolaAcreditacion_laPresuncionSeMantiene (p : PresuncionDeResidencia)
    (hr : p.radicadaEnPaisONulaTributacionOParaisoFiscal = true)
    (ha : p.activosPrincipalesEnEspana = true)
    (hdir : p.acreditaDireccionYGestionEfectivasEnAquelPais = true)
    (hm : p.acreditaMotivosEconomicosValidosYRazonesEmpresarialesSustantivas = false) :
    p.puedePresumirseLaResidenciaEnEspana = true := by
  simp [PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana, hr, ha, hdir, hm]

/-- [LIS 8.1, párrafo 3.º] Acreditadas las dos condiciones de la salvedad, la presunción cede y la entidad no
se tiene por residente por el párrafo 3.º. -/
theorem conLasDosAcreditaciones_laPresuncionCede (p : PresuncionDeResidencia)
    (hdir : p.acreditaDireccionYGestionEfectivasEnAquelPais = true)
    (hm : p.acreditaMotivosEconomicosValidosYRazonesEmpresarialesSustantivas = true) :
    p.puedePresumirseLaResidenciaEnEspana = false := by
  simp [PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana, hdir, hm]

/-- [LIS 7.1 y 8.1] Entidad con la residencia que resulta de los criterios del art. 8.1: la residencia que
exige el art. 7.1 es la que fija el art. 8.1. -/
def Entidad.conResidencia (d : DatosDeResidencia) (clase : ClaseDeEntidad) : Entidad :=
  { clase := clase, residenteEnTerritorioEspanol := d.esResidente }

/-- [LIS 7.1 y 8.1] Una entidad que no es residente por ninguno de los tres criterios del art. 8.1 no es
contribuyente del Impuesto: las dos condiciones se encadenan. -/
theorem sinResidenciaPorElArt81_noEsContribuyente (d : DatosDeResidencia) (clase : ClaseDeEntidad)
    (h : d.esResidente = false) : (Entidad.conResidencia d clase).esContribuyente = false := by
  simp [Entidad.esContribuyente, Entidad.conResidencia, h]

/-- [LIS 8.2] Con la gestión administrativa y la dirección centralizadas en el domicilio social, el domicilio
fiscal es el domicilio social. -/
theorem conGestionCentralizada_rigeElDomicilioSocial (d : DatosDeDomicilioFiscal)
    (h : d.gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial = true) :
    criterioDelDomicilioFiscal d = .domicilioSocial := by
  unfold criterioDelDomicilioFiscal
  exact ite_eq_left (by simp [h])

/-- [LIS 8.2] Sin centralización en el domicilio social, el domicilio fiscal es el lugar donde se realiza la
gestión o la dirección de los negocios. -/
theorem sinGestionCentralizada_rigeElLugarDeLaGestion (d : DatosDeDomicilioFiscal)
    (h1 : d.gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial = false)
    (h2 : d.puedeEstablecerseElLugarDeLaGestionODireccion = true) :
    domicilioFiscal d = d.lugarDeLaGestionODireccion := by
  simp [domicilioFiscal, criterioDelDomicilioFiscal, h1, h2]

/-- [LIS 8.2, párrafo 2.º] Si no puede establecerse el lugar del domicilio fiscal por los criterios
anteriores, prevalece aquel donde radica el mayor valor del inmovilizado. -/
theorem sinLugarEstablecible_rigeElMayorInmovilizado (d : DatosDeDomicilioFiscal)
    (h1 : d.gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial = false)
    (h2 : d.puedeEstablecerseElLugarDeLaGestionODireccion = false) :
    domicilioFiscal d = d.lugarDelMayorValorDelInmovilizado := by
  simp [domicilioFiscal, criterioDelDomicilioFiscal, h1, h2]

/-- [LIS 8.2] El domicilio fiscal no se identifica sin más con el domicilio social: sin centralización de la
gestión en él, el criterio es otro. -/
theorem sinGestionCentralizada_noRigeElDomicilioSocial (d : DatosDeDomicilioFiscal)
    (h : d.gestionAdministrativaYDireccionCentralizadasEnElDomicilioSocial = false) :
    criterioDelDomicilioFiscal d ≠ .domicilioSocial := by
  cases hp : d.puedeEstablecerseElLugarDeLaGestionODireccion <;>
    simp [criterioDelDomicilioFiscal, h, hp]

/-! ## Exenciones (art. 9) -/

/-- [LIS 9] Clase de exención que corresponde a un sujeto según el artículo: total (apartado 1) o parcial
(apartados 2, 3 y 4), con la norma que la delimita. -/
inductive ClaseDeExencion where
  /-- [LIS 9.1] Exención total del apartado 1. -/
  | total
  /-- [LIS 9.2] Exención parcial en los términos del título II de la Ley 49/2002. -/
  | parcialLey49_2002
  /-- [LIS 9.3] Exención parcial en los términos del capítulo XIV del título VII de esta Ley. -/
  | parcialCapituloXIV
  /-- [LIS 9.4] Exención parcial en los términos de la Ley Orgánica 8/2007. -/
  | parcialLeyOrganica8_2007
  /-- Ninguno de los supuestos del artículo. -/
  | sinExencion
  deriving Repr, DecidableEq

/-- [LIS 9.1] Sujetos totalmente exentos por el apartado 1, en el orden de sus letras. -/
inductive SujetoTotalmenteExento where
  /-- [LIS 9.1.a)] El Estado. -/
  | estado
  /-- [LIS 9.1.a)] Las Comunidades Autónomas. -/
  | comunidadAutonoma
  /-- [LIS 9.1.a)] Las entidades locales. -/
  | entidadLocal
  /-- [LIS 9.1.b)] Los organismos autónomos del Estado. -/
  | organismoAutonomoDelEstado
  /-- [LIS 9.1.b) y f)] Las entidades de derecho público de análogo carácter de las Comunidades Autónomas y
  de las entidades locales. Las dos letras las mencionan con la misma fórmula, de modo que se recogen una
  sola vez. -/
  | entidadDeDerechoPublicoAnalogico
  /-- [LIS 9.1.c)] El Banco de España. -/
  | bancoDeEspana
  /-- [LIS 9.1.c)] El Fondo de Garantía de Depósitos de Entidades de Crédito. -/
  | fondoDeGarantiaDeDepositosDeEntidadesDeCredito
  /-- [LIS 9.1.c)] Los Fondos de garantía de inversiones. -/
  | fondoDeGarantiaDeInversiones
  /-- [LIS 9.1.d)] Las Entidades Gestoras y Servicios Comunes de la Seguridad Social. -/
  | entidadGestoraYServiciosComunesDeLaSeguridadSocial
  /-- [LIS 9.1.e)] El Instituto de España. -/
  | institutoDeEspana
  /-- [LIS 9.1.e)] Las Reales Academias oficiales integradas en el Instituto de España. -/
  | realAcademiaOficialIntegradaEnElInstitutoDeEspana
  /-- [LIS 9.1.e)] Las instituciones de las Comunidades Autónomas con lengua oficial propia que tengan fines
  análogos a los de la Real Academia Española. -/
  | institucionAutonomicaConLenguaOficialPropia
  /-- [LIS 9.1.f)] Los organismos públicos mencionados en las disposiciones adicionales novena y décima,
  apartado 1, de la Ley 6/1997, de 14 de abril. -/
  | organismoPublicoDeLasDisposicionesAdicionalesDeLaLey6_1997
  /-- [LIS 9.1.g)] Las Agencias Estatales de las disposiciones adicionales primera, segunda y tercera de la
  Ley 28/2006, de 18 de julio. -/
  | agenciaEstatalDeLaLey28_2006
  /-- [LIS 9.1.g)] Los organismos públicos que estuvieran totalmente exentos y se transformen en Agencias
  estatales. -/
  | organismoPublicoTransformadoEnAgenciaEstatal
  /-- [LIS 9.1.h)] El Consejo Internacional de Supervisión Pública en estándares de auditoría, ética
  profesional y materias relacionadas. -/
  | consejoInternacionalDeSupervisionPublica
  deriving Repr, DecidableEq

/-- [LIS 9.1] Los dieciséis sujetos del apartado 1, en el orden de sus letras. -/
def sujetosDelApartado1 : List SujetoTotalmenteExento :=
  [.estado, .comunidadAutonoma, .entidadLocal, .organismoAutonomoDelEstado,
   .entidadDeDerechoPublicoAnalogico, .bancoDeEspana, .fondoDeGarantiaDeDepositosDeEntidadesDeCredito,
   .fondoDeGarantiaDeInversiones, .entidadGestoraYServiciosComunesDeLaSeguridadSocial, .institutoDeEspana,
   .realAcademiaOficialIntegradaEnElInstitutoDeEspana, .institucionAutonomicaConLenguaOficialPropia,
   .organismoPublicoDeLasDisposicionesAdicionalesDeLaLey6_1997, .agenciaEstatalDeLaLey28_2006,
   .organismoPublicoTransformadoEnAgenciaEstatal, .consejoInternacionalDeSupervisionPublica]

/-- [LIS 9.1] ¿Está el sujeto en el catálogo del apartado 1? -/
def SujetoTotalmenteExento.enElCatalogo (s : SujetoTotalmenteExento) : Bool :=
  decide (s ∈ sujetosDelApartado1)

/-- [LIS 9.3] Sujetos parcialmente exentos en los términos del capítulo XIV del título VII de esta Ley. La
letra a) figura en el catálogo para que estén las seis letras; su tratamiento operativo es
`Sujeto.sinAnimoDeLucro`, que resuelve la frontera con el apartado 2 por la aplicación del título II de la
Ley 49/2002. -/
inductive SujetoParcialmenteExento where
  /-- [LIS 9.3.a)] Una entidad o institución sin ánimo de lucro no incluida en el apartado anterior. -/
  | entidadSinAnimoDeLucroNoIncluidaEnElApartado2
  /-- [LIS 9.3.b)] Las uniones, federaciones y confederaciones de cooperativas. -/
  | unionFederacionOConfederacionDeCooperativas
  /-- [LIS 9.3.c)] Los colegios profesionales. -/
  | colegioProfesional
  /-- [LIS 9.3.c)] Las asociaciones empresariales. -/
  | asociacionEmpresarial
  /-- [LIS 9.3.c)] Las cámaras oficiales. -/
  | camaraOficial
  /-- [LIS 9.3.c)] Los sindicatos de trabajadores. -/
  | sindicatoDeTrabajadores
  /-- [LIS 9.3.d)] Los fondos de promoción de empleo constituidos al amparo del art. 22 de la Ley 27/1984,
  de 26 de julio. -/
  | fondoDePromocionDeEmpleo
  /-- [LIS 9.3.e)] Las Mutuas Colaboradoras de la Seguridad Social. -/
  | mutuaColaboradoraDeLaSeguridadSocial
  /-- [LIS 9.3.f)] Puertos del Estado y las entidades de derecho público equivalentes de las Comunidades
  Autónomas. -/
  | puertosDelEstadoOEntidadAutonomicaEquivalente
  deriving Repr, DecidableEq

/-- [LIS 9.3] Los nueve sujetos del apartado 3, en el orden de sus letras. -/
def sujetosDelApartado3 : List SujetoParcialmenteExento :=
  [.entidadSinAnimoDeLucroNoIncluidaEnElApartado2, .unionFederacionOConfederacionDeCooperativas,
   .colegioProfesional, .asociacionEmpresarial, .camaraOficial, .sindicatoDeTrabajadores,
   .fondoDePromocionDeEmpleo, .mutuaColaboradoraDeLaSeguridadSocial,
   .puertosDelEstadoOEntidadAutonomicaEquivalente]

/-- [LIS 9.3] ¿Está el sujeto en el catálogo del apartado 3? -/
def SujetoParcialmenteExento.enElCatalogo (s : SujetoParcialmenteExento) : Bool :=
  decide (s ∈ sujetosDelApartado3)

/-- [LIS 9.2 y 9.3.a)] Entidad o institución sin ánimo de lucro: queda en el apartado 2 si le es de aplicación
el título II de la Ley 49/2002 y en la letra a) del apartado 3 si no. Las dos son exenciones parciales, pero
por normas distintas. -/
def exencionDeLaEntidadSinAnimoDeLucro (leEsDeAplicacionElTituloIILey49_2002 : Bool) :
    ClaseDeExencion :=
  if leEsDeAplicacionElTituloIILey49_2002 then .parcialLey49_2002 else .parcialCapituloXIV

/-- [LIS 9] Sujeto del artículo: los del apartado 1, las entidades sin ánimo de lucro de los apartados 2 y
3.a), los del apartado 3, los partidos políticos del apartado 4 y los que no están en ninguno. -/
inductive Sujeto where
  /-- [LIS 9.1] Sujeto del apartado 1. -/
  | delApartado1 (clase : SujetoTotalmenteExento)
  /-- [LIS 9.2 y 9.3.a)] Entidad o institución sin ánimo de lucro, con el dato de si le es de aplicación el
  título II de la Ley 49/2002. -/
  | sinAnimoDeLucro (leEsDeAplicacionElTituloIILey49_2002 : Bool)
  /-- [LIS 9.3] Sujeto del apartado 3. -/
  | delApartado3 (clase : SujetoParcialmenteExento)
  /-- [LIS 9.4] Partido político en los términos de la Ley Orgánica 8/2007. -/
  | partidoPolitico
  /-- Sujeto que no está en ninguno de los supuestos del artículo. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIS 9] Clase de exención del sujeto: la total del apartado 1 y las parciales de los apartados 2, 3 y 4. -/
def claseDeExencion : Sujeto → ClaseDeExencion
  | .delApartado1 _ => .total
  | .sinAnimoDeLucro b => exencionDeLaEntidadSinAnimoDeLucro b
  | .delApartado3 _ => .parcialCapituloXIV
  | .partidoPolitico => .parcialLeyOrganica8_2007
  | .ninguno => .sinExencion

/-- [LIS 9.1] ¿Está el sujeto totalmente exento del Impuesto? -/
def estaTotalmenteExento (s : Sujeto) : Bool := claseDeExencion s == .total

/-- [LIS 9.2, 9.3 y 9.4] ¿Está el sujeto parcialmente exento del Impuesto? -/
def estaParcialmenteExento (s : Sujeto) : Bool :=
  match claseDeExencion s with
  | .total => false
  | .sinExencion => false
  | .parcialLey49_2002 => true
  | .parcialCapituloXIV => true
  | .parcialLeyOrganica8_2007 => true

/-- [LIS 9.1] «Estar totalmente exento» como proposición. -/
def Sujeto.EstaTotalmenteExento (s : Sujeto) : Prop := estaTotalmenteExento s = true

instance (s : Sujeto) : Decidable s.EstaTotalmenteExento :=
  inferInstanceAs (Decidable (estaTotalmenteExento s = true))

/-- [LIS 9.1] La exención total alcanza a toda la renta del sujeto; las parciales, solo a la parte que fijan
sus normas. -/
def ClaseDeExencion.alcanzaATodaLaRenta : ClaseDeExencion → Bool
  | .total => true
  | .parcialLey49_2002 => false
  | .parcialCapituloXIV => false
  | .parcialLeyOrganica8_2007 => false
  | .sinExencion => false

example : sujetosDelApartado1.length = 16 := by decide
example : sujetosDelApartado3.length = 9 := by decide
example : claseDeExencion (.delApartado1 .estado) = .total := by decide
example : claseDeExencion (.delApartado1 .bancoDeEspana) = .total := by decide
example : claseDeExencion (.sinAnimoDeLucro true) = .parcialLey49_2002 := by decide
example : claseDeExencion (.sinAnimoDeLucro false) = .parcialCapituloXIV := by decide
example : claseDeExencion (.delApartado3 .colegioProfesional) = .parcialCapituloXIV := by decide
example : claseDeExencion .partidoPolitico = .parcialLeyOrganica8_2007 := by decide
example : claseDeExencion .ninguno = .sinExencion := by decide
example : estaTotalmenteExento (.delApartado1 .entidadLocal) = true := by decide
example : estaTotalmenteExento (.delApartado1 .fondoDeGarantiaDeInversiones) = true := by decide
example : estaTotalmenteExento (.delApartado3 .colegioProfesional) = false := by decide
example : estaTotalmenteExento .ninguno = false := by decide
example : estaParcialmenteExento (.delApartado3 .sindicatoDeTrabajadores) = true := by decide
example : estaParcialmenteExento (.delApartado1 .estado) = false := by decide
example : estaParcialmenteExento .ninguno = false := by decide
example : SujetoTotalmenteExento.bancoDeEspana.enElCatalogo = true := by decide
example : SujetoParcialmenteExento.mutuaColaboradoraDeLaSeguridadSocial.enElCatalogo = true := by decide
example : (ClaseDeExencion.total).alcanzaATodaLaRenta = true := by decide
example : (ClaseDeExencion.parcialCapituloXIV).alcanzaATodaLaRenta = false := by decide
example : (.delApartado1 .estado : Sujeto).EstaTotalmenteExento := by decide

/-- [LIS 9.1] Toda clase de sujeto del apartado 1 está en su catálogo: no queda ninguna fuera de las letras
a) a h). -/
theorem todo_sujetoDelApartado1_estaEnElCatalogo (s : SujetoTotalmenteExento) :
    s.enElCatalogo = true := by
  cases s <;> decide

/-- [LIS 9.3] Toda clase de sujeto del apartado 3 está en su catálogo: no queda ninguna fuera de las letras
a) a f). -/
theorem todo_sujetoDelApartado3_estaEnElCatalogo (s : SujetoParcialmenteExento) :
    s.enElCatalogo = true := by
  cases s <;> decide

/-- [LIS 9.1 y 9.2] La exención del apartado 1 es incompatible con las parciales: el sujeto totalmente exento
no lo está parcialmente. -/
theorem laExencionTotal_excluyeLaParcial (s : Sujeto) (h : estaTotalmenteExento s = true) :
    estaParcialmenteExento s = false := by
  cases s with
  | delApartado1 x => rfl
  | sinAnimoDeLucro b =>
    cases b <;> simp [estaTotalmenteExento, claseDeExencion, exencionDeLaEntidadSinAnimoDeLucro] at h
  | delApartado3 x => simp [estaTotalmenteExento, claseDeExencion] at h
  | partidoPolitico => simp [estaTotalmenteExento, claseDeExencion] at h
  | ninguno => simp [estaTotalmenteExento, claseDeExencion] at h

/-- [LIS 9.3 y 9.4] Ni los sujetos del apartado 3 ni las entidades sin ánimo de lucro de los apartados 2 y
3.a) están totalmente exentos: sus exenciones son parciales por definición. -/
theorem losApartados3Y4_noSonExencionTotal (clase : SujetoParcialmenteExento) (b : Bool) :
    estaTotalmenteExento (.delApartado3 clase) = false ∧
      estaTotalmenteExento (.sinAnimoDeLucro b) = false := by
  cases b <;> simp [estaTotalmenteExento, claseDeExencion, exencionDeLaEntidadSinAnimoDeLucro]

/-- [LIS 9.2 y 9.3.a)] La entidad sin ánimo de lucro está siempre parcialmente exenta, sea cual sea la
aplicación del título II de la Ley 49/2002: lo que cambia es la norma que la delimita, no la parcialidad. -/
theorem laEntidadSinAnimoDeLucro_estaSiempreParcialmenteExenta (b : Bool) :
    estaParcialmenteExento (.sinAnimoDeLucro b) = true := by
  cases b <;> decide

/-- [LIS 9.2 y 9.3.a)] La aplicación del título II de la Ley 49/2002 decide la norma de la exención parcial:
con él, la del apartado 2; sin él, la letra a) del apartado 3. -/
theorem sinElTituloIILey49_2002_rigeElApartado3a :
    estaTotalmenteExento (.sinAnimoDeLucro false) = false ∧
      estaParcialmenteExento (.sinAnimoDeLucro false) = true := by
  decide

/-- [LIS 9.4] El partido político está parcialmente exento y no totalmente exento: su exención se delimita por
la Ley Orgánica 8/2007. -/
theorem elPartidoPolitico_estaParcialmenteExento :
    estaParcialmenteExento .partidoPolitico = true ∧ estaTotalmenteExento .partidoPolitico = false := by
  decide

/-- [LIS 9.1] La exención total es la única que alcanza a toda la renta: las parciales de los apartados 2, 3 y
4 no son totales. -/
theorem soloLaExencionTotal_alcanzaATodaLaRenta (s : Sujeto)
    (h : estaTotalmenteExento s = true) : (claseDeExencion s).alcanzaATodaLaRenta = true := by
  cases s with
  | delApartado1 x => rfl
  | sinAnimoDeLucro b =>
    cases b <;> simp [estaTotalmenteExento, claseDeExencion, exencionDeLaEntidadSinAnimoDeLucro] at h
  | delApartado3 x => simp [estaTotalmenteExento, claseDeExencion] at h
  | partidoPolitico => simp [estaTotalmenteExento, claseDeExencion] at h
  | ninguno => simp [estaTotalmenteExento, claseDeExencion] at h

/-! ## Fricción entre el art. 7.1.i) y el art. 9.1.c) -/

/-- [LIS 7.1.i) y 9.1.c)] El fondo de garantía de inversiones es contribuyente del Impuesto y, a la vez, está
totalmente exento: la exención del art. 9.1 no excluye la condición de contribuyente del art. 7.1, de modo
que el fondo está sujeto y no satisface cuota. -/
theorem elFondoDeGarantiaDeInversiones_esContribuyenteYEstaTotalmenteExento :
    (Entidad.esContribuyente { clase := .fondoDeGarantiaDeInversiones }) = true ∧
      estaTotalmenteExento (.delApartado1 .fondoDeGarantiaDeInversiones) = true := by
  decide

/-- [LIS 7.1 y 9.1] La sujeción y la exención total son compatibles: la condición de contribuyente del art.
7.1 no excluye la exención del art. 9.1 ni esta excluye aquella, como muestra el fondo de garantía de
inversiones, que es contribuyente ([LIS 7.1.i]) y está totalmente exento ([LIS 9.1.c]). -/
theorem laExencionYLaSujecion_sonCompatibles (clase : SujetoTotalmenteExento) (e : Entidad)
    (he : e.clase.enElCatalogo = true) (hres : e.residenteEnTerritorioEspanol = true)
    (hno : e.excluidaPorSociedadCivilSinObjetoMercantil = false) :
    estaTotalmenteExento (.delApartado1 clase) = true ∧ e.esContribuyente = true := by
  exact ⟨by simp [estaTotalmenteExento, claseDeExencion],
    by simp [Entidad.esContribuyente, he, hres, hno]⟩

/-! ## Propuestas para el núcleo -/

/-
Dos definiciones de este módulo se usarán en los demás módulos del Impuesto sobre Sociedades, de modo que
su sitio natural es `LeyEspanola/IS/Tipos.lean`, que aquí no se modifica:

* `media`, la media aritmética entera de una lista de importes en céntimos con truncamiento al céntimo:
  la necesitan el art. 5.2 (media de los balances trimestrales) y los preceptos que promedian magnitudes
  contables del ejercicio.

* `Jurisdiccion` —España o el extranjero—, que sirve para todo precepto que distinga la fuente de la renta
  o la residencia del pagador, como el art. 7.2.
-/
