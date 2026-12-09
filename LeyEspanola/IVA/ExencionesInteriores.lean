import LeyEspanola.IVA.Tipos

/-!
# IVA: exenciones en operaciones interiores (art. 20 LIVA)

Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido, sobre el texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740, última actualización 25/11/2026), artículo 20
completo: apartado Uno (números 1.º a 28.º), apartado Dos (renuncia a las exenciones inmobiliarias) y
apartado Tres (entidades o establecimientos de carácter social). Los importes van en céntimos de euro
(`LeyEspanola.IVA.Centimos`) y las comparaciones porcentuales se hacen en aritmética entera exacta,
sin división, para que el kernel las decida.

Se formaliza:

* [LIVA 20.Uno.1] el servicio postal universal prestado por el operador u operadores que se
  comprometen a prestarlo, con la exclusión de los servicios cuyas condiciones se negocien
  individualmente;
* [LIVA 20.Uno.2] la hospitalización y la asistencia sanitaria de las entidades de Derecho público y
  de las entidades o establecimientos privados en régimen de precios autorizados o comunicados, los
  servicios directamente relacionados y las cuatro exclusiones (medicamentos para consumo externo,
  alimentación y alojamiento a personas distintas de los destinatarios y sus acompañantes, servicios
  veterinarios y arrendamientos de bienes de la entidad);
* [LIVA 20.Uno.3] la asistencia a personas físicas por profesionales médicos o sanitarios —con los
  psicólogos, logopedas y ópticos diplomados— relativa al diagnóstico, prevención y tratamiento de
  enfermedades, con independencia de quién sea el destinatario;
* [LIVA 20.Uno.4] las entregas de sangre, plasma, fluidos, tejidos y demás elementos del cuerpo
  humano para fines médicos o de investigación o para su procesamiento con idénticos fines;
* [LIVA 20.Uno.5] los servicios de estomatólogos, odontólogos, mecánicos dentistas y protésicos
  dentales y la entrega, reparación y colocación de prótesis dentales y ortopedias maxilares;
* [LIVA 20.Uno.6] los servicios de las uniones, agrupaciones o entidades autónomas a sus miembros,
  con las tres condiciones y la alternativa de la prorrata de deducción no superior al 10 por ciento,
  y la exclusión de los servicios prestados por sociedades mercantiles;
* [LIVA 20.Uno.7] las operaciones de la Seguridad Social para el cumplimiento de sus fines
  específicos, sin contraprestación distinta de las cotizaciones y sin las entregas de medicamentos o
  material sanitario realizadas por su cuenta;
* [LIVA 20.Uno.8] las doce modalidades de asistencia social de las entidades de Derecho público y de
  las entidades o establecimientos privados de carácter social, con el límite de los veinticinco años
  de las actividades análogas de protección de la infancia y la juventud y los servicios accesorios;
* [LIVA 20.Uno.9] la educación de la infancia y la juventud, la guarda y custodia, la enseñanza
  escolar, universitaria y de postgraduados, la de idiomas y la formación y reciclaje profesional de
  las entidades de Derecho público y de las entidades privadas autorizadas, su extensión a los
  servicios y entregas de bienes directamente relacionadas y sus cuatro exclusiones;
* [LIVA 20.Uno.10] las clases a título particular de personas físicas sobre materias incluidas en los
  planes de estudios, sin las que exigen alta en el Impuesto sobre Actividades Económicas;
* [LIVA 20.Uno.11] las cesiones de personal de las entidades religiosas inscritas en el Registro del
  Ministerio de Justicia para las tres finalidades del precepto;
* [LIVA 20.Uno.12] los servicios a sus miembros de las entidades sin finalidad lucrativa de fines
  políticos, sindicales, religiosos, patrióticos, filantrópicos o cívicos, con la condición de no
  distorsionar la competencia;
* [LIVA 20.Uno.13] los servicios deportivos a personas físicas de las cinco clases de prestadores y
  la exclusión de los espectáculos deportivos;
* [LIVA 20.Uno.14] las cuatro actividades culturales de las entidades de Derecho público y de las
  entidades o establecimientos culturales privados de carácter social;
* [LIVA 20.Uno.15] el transporte de enfermos o heridos en ambulancias o vehículos especialmente
  adaptados;
* [LIVA 20.Uno.16] los seguros, reaseguros, capitalización, modalidades de previsión y la mediación
  en esas operaciones;
* [LIVA 20.Uno.17] los sellos de Correos y efectos timbrados de curso legal en España por importe no
  superior a su valor facial, sin los servicios de expedición por cuenta de terceros;
* [LIVA 20.Uno.18] las catorce letras de operaciones financieras (depósitos, transmisión de
  depósitos, créditos y préstamos, operaciones relativas a préstamos concedidos, transmisión de
  préstamos, fianzas y avales, transmisión de garantías, transferencias y efectos de pago,
  transmisión de esos efectos, divisas, valores, transmisión de valores, mediación y gestión y
  depósito de instituciones de inversión colectiva) con sus excepciones;
* [LIVA 20.Uno.19] las loterías, apuestas y juegos de la Sociedad Estatal Loterías y Apuestas del
  Estado, la ONCE y los organismos autonómicos, los hechos imponibles de los tributos sobre el juego
  y las combinaciones aleatorias, con la salvedad de la gestión del bingo;
* [LIVA 20.Uno.20] los terrenos rústicos y demás no edificables, el concepto de terreno edificable y
  las dos exclusiones con sus excepciones;
* [LIVA 20.Uno.22] las segundas y ulteriores entregas de edificaciones: el concepto de primera
  entrega, la utilización ininterrumpida de dos años, las tres exclusiones y los dos requisitos de las
  obras de rehabilitación (más del 50 por ciento estructural y más del 25 por ciento del precio o
  valor de mercado descontado el suelo);
* [LIVA 20.Uno.23] los arrendamientos de terrenos y de viviendas, la extensión a garajes, anexos y
  muebles arrendados conjuntamente y las exclusiones de las letras a´) a j´);
* [LIVA 20.Uno.24] las entregas de bienes utilizados en operaciones exentas de este artículo cuando
  no se atribuyó al sujeto pasivo el derecho a la deducción total o parcial;
* [LIVA 20.Uno.25] las entregas de bienes cuya adquisición, afectación o importación determinó la
  exclusión total del derecho a deducir de los arts. 95 y 96;
* [LIVA 20.Uno.26] los servicios profesionales de artistas plásticos, escritores, colaboradores
  literarios, gráficos y fotográficos, compositores, autores de obras teatrales y de argumento, de
  guión y diálogos, traductores y adaptadores, incluidos los retribuidos con derechos de autor;
* [LIVA 20.Uno.28] las operaciones de los partidos políticos con motivo de manifestaciones de apoyo
  financiero organizadas en su exclusivo beneficio;
* [LIVA 20.Dos] la renuncia a las exenciones de los números 20.º y 22.º, sus dos títulos de
  atribución del derecho a la deducción (la deducción al adquirir y el destino previsible), la
  exigencia de que el adquirente sea sujeto pasivo en ejercicio de actividades empresariales o
  profesionales y la inversión del sujeto pasivo del art. 84.Uno.2.º.e);
* [LIVA 20.Tres] los tres requisitos de las entidades o establecimientos de carácter social, la
  excepción del requisito tercero para los números 8.º y 13.º y la calificación administrativa, que
  no es constitutiva.

No formalizado:
- [LIVA 20.Uno.21] no formalizado: el número está suprimido en el texto consolidado; no queda regla
  que formalizar.
- [LIVA 20.Uno.27] no formalizado: el número está suprimido en el texto consolidado; no queda regla
  que formalizar.
- [LIVA 20.Uno.18] no formalizado en la letra k).c´): la elusión del impuesto en la transmisión de
  valores no admitidos a negociación se aprecia «en los términos a que se refiere el artículo 108 de
  la Ley 24/1988, de 28 de julio, del Mercado de Valores», norma que no forma parte de la LIVA; se
  recibe como dato (`sePretendioEludirElImpuestoConValoresNoAdmitidos`).
- [LIVA 20.Uno.18] no formalizado en la letra n): la constitución de las instituciones «de acuerdo
  con su legislación específica» se recibe como dato en el tipo de institución; sus regímenes
  (Ley 35/2003 de instituciones de inversión colectiva, texto refundido de la Ley de ordenación y
  supervisión de los seguros privados, Ley 19/1992, Ley 5/2015) no se formalizan aquí.
- [LIVA 20.Uno.22] no formalizado en la letra A).b) y en la letra B): los requisitos de las entregas
  para rehabilitación por el adquirente son «los que reglamentariamente se establezcan», y la
  concreción de las obras análogas y conexas se recibe como importes y como dos hechos (vinculación
  indisociable y carácter de mero acabado); el Reglamento del IVA (Real Decreto 1624/1992) no forma
  parte de las fuentes de este repositorio.
- [LIVA 20.Uno.23] no formalizado en la expresión «edificios o parte de los mismos asimilados a
  viviendas de acuerdo con lo dispuesto en la Ley de Arrendamientos Urbanas» (letra g´): la
  asimilación la fija el art. 2 del texto refundido de la Ley de Arrendamientos Urbanos, que no forma
  parte de las fuentes; se recibe como tipo de bien (`edificioOParteAsimiladoAViviendaSegunLaLAU`).
- [LIVA 20.Dos] no formalizado en la forma: la renuncia se hace «en la forma y con los requisitos que
  se determinen reglamentariamente»; se modela como un dato (`cumpleLosRequisitosReglamentarios`) y no
  se formaliza el art. 8 del Reglamento del IVA.
- [LIVA 20.Tres] no formalizado en el procedimiento: la calificación se solicita «en las condiciones,
  términos y requisitos que se determinen reglamentariamente»; se modela que la calificación existe y
  que es vinculante, no el procedimiento para obtenerla.

Simplificaciones:
* Los porcentajes del art. 20.Uno.22.B) se comparan sin división: «más del 50 por ciento del coste
  total del proyecto» es `2 * costeComputable > costeTotal` y «exceda del 25 por ciento» es
  `100 * costeTotal > 25 * base`, de modo que el umbral es estricto y la comparación exacta.
  Caso: un proyecto de 200.000 euros con 100.000 euros de obras estructurales no es rehabilitación
  (el 50 por ciento exacto no es «más del 50 por ciento»), y con 100.001 euros sí lo es.
  Fuente: art. 20.Uno.22.B).1.º y .2.º LIVA, texto consolidado de `fuentes/es/BOE-A-1992-28740.md`.
* La superficie de los terrenos accesorios de la vivienda unifamiliar del art. 20.Uno.22.A) se modela
  como un número de metros cuadrados que se compara con los 5.000 del precepto.
  Caso: una vivienda unifamiliar con 5.000 metros cuadrados de terreno accesorios urbanizados sigue
  la regla general; con 5.001 metros cuadrados el exceso queda fuera de la exención.
  Fuente: art. 20.Uno.22.A) LIVA («los terrenos urbanizados de carácter accesorio no podrán exceder
  de 5.000 metros cuadrados»).
* El «régimen de precios autorizados o comunicados» del art. 20.Uno.2 y la «autorización» de las
  entidades privadas del art. 20.Uno.9 se reciben como datos del tipo de entidad: la LIVA no regula
  el procedimiento administrativo que los concede.
  Caso: una clínica privada con precios comunicados está exenta; la misma clínica con precios
  libremente fijados no lo está.
  Fuente: arts. 20.Uno.2 y 20.Uno.9 LIVA; la LIVA remite a la autorización administrativa sin
  regularla.
* Las obras conexas del art. 20.Uno.22.B) solo computan si su coste es inferior al de las obras de
  consolidación y análogas, si están vinculadas de forma indisociable y si no son mero acabado,
  ornato, mantenimiento o pintura de la fachada; los tres requisitos se modelan como dos hechos y una
  comparación de importes.
  Caso: unas obras de albañilería de 30.000 euros junto a 50.000 euros de consolidación estructural
  computan; las mismas de 60.000 euros no computan y pueden hacer perder el umbral del 50 por ciento.
  Fuente: art. 20.Uno.22.B) LIVA, párrafos sobre obras conexas.

Interpretaciones:
* [LIVA 20.Uno.3] «cualquiera que sea la persona destinataria de dichos servicios» se lee como que la
  exención no depende de quién contrate o reciba la asistencia, y no como que la asistencia pueda
  prestarse a quien no sea persona física: el primer inciso exige que el asistido sea persona física.
  Caso: una empresa contrata para sus empleados un reconocimiento médico: exento, porque el asistido
  es persona física y el destinatario es un tercero; el mismo reconocimiento a los animales de una
  explotación no lo está, por la exclusión de la veterinaria del número 2.º.c).
  Fuente: art. 20.Uno.3 LIVA («La asistencia a personas físicas por profesionales médicos o
  sanitarios, cualquiera que sea la persona destinataria de dichos servicios»).
* [LIVA 20.Uno.8] el límite de los veinticinco años se aplica a las actividades «otras análogas» de la
  letra a) y no a las que el precepto enumera (rehabilitación y formación de niños y jóvenes,
  asistencia a lactantes, custodia y atención a niños, cursos, excursiones, campamentos o viajes
  infantiles y juveniles), que ya llevan su propio destinatario.
  Caso: un campamento para jóvenes de 24 años está exento por la letra a); el mismo campamento para
  jóvenes de 25 años no lo está, porque deja de ser «menor de veinticinco años».
  Fuente: art. 20.Uno.8.a) LIVA.
* [LIVA 20.Uno.9.d)] «las entregas de bienes efectuadas a título oneroso» se lee dentro del párrafo
  segundo del número: la entrega onerosa de bienes no está exenta por ser «educación», pero sí por la
  extensión a las entregas «directamente relacionadas» hechas por la misma empresa docente. La
  lectura contraria (la letra d) se impone a la extensión) queda en
  `Criterios.letraDSeImponeALaExtension`.
  Caso: un colegio entrega a sus alumnos los libros de texto que exige su proyecto educativo: exento
  con la lectura adoptada y sujeto con la contraria.
  Fuente: art. 20.Uno.9, párrafos segundo y tercero.d) LIVA.
* [LIVA 20.Uno.13.e)] «entidades o establecimientos deportivos privados de carácter social» se lee
  conforme al art. 20.Tres, que es el que define el carácter social «a efectos de lo dispuesto en este
  artículo».
  Caso: un club privado sin ánimo de lucro cuyos cargos son gratuitos y que dedica sus beneficios a
  actividades exentas está exento por la letra e); un club que reparte beneficios entre sus socios no
  lo está.
  Fuente: art. 20.Tres LIVA, párrafo primero; art. 20.Uno.13.e) LIVA.
* [LIVA 20.Uno.22.A).a)] la duración mínima de diez años del contrato de arrendamiento financiero se
  lee como requisito del contrato cuya opción de compra se ejerce, de modo que el ejercicio de la
  opción de un contrato de duración inferior no queda excluido de la exención.
  Caso: una sociedad de arrendamiento financiero entrega la nave al ejercer la opción de un contrato
  de doce años: sujeto y no exento; con un contrato de ocho años la entrega vuelve a la exención del
  número 22.º.
  Fuente: art. 20.Uno.22.A).a) LIVA, párrafo segundo («Los contratos de arrendamiento financiero a que
  se refiere el párrafo anterior tendrán una duración mínima de diez años»).
* [LIVA 20.Dos] el «destino previsible» solo entra «cuando no cumpliéndose lo anterior», es decir, es
  subsidiario de la atribución del derecho a la deducción en la propia adquisición.
  Caso: quien adquiere sin derecho a deducción pero destina la vivienda a una actividad con derecho a
  deducción puede provocar la renuncia; quien adquiere con derecho a deducción parcial no necesita
  acudir al destino previsible.
  Fuente: art. 20.Dos LIVA.

Criterios interpretativos: las bifurcaciones que el texto no resuelve están en `Criterios`.
-/

namespace LeyEspanola.IVA.ExencionesInteriores

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 20.Uno.6, párrafo segundo: cuando la prorrata de deducción no excede del 10 por ciento y el
  servicio no se utiliza directa y exclusivamente en las operaciones que originan el derecho a la
  deducción, ¿la exención se aplica también aunque la actividad exenta sea una de las excluidas por la
  letra c) (números 16.º, 17.º, 18.º, 19.º, 20.º, 22.º, 23.º, 26.º y 28.º)? `false` = no, la letra c)
  sigue siendo exigible (lectura adoptada: el párrafo segundo solo sustituye la letra a)); `true` = sí.
  Caso: una agrupación de sociedades de seguros (número 16.º) con prorrata del 5 por ciento: con
  `false` sus servicios a los miembros no están exentos; con `true`, sí.
  Fuente: art. 20.Uno.6, párrafos primero.c) y segundo, LIVA, texto consolidado de
  `fuentes/es/BOE-A-1992-28740.md`. -/
  prorrataBajaTambienSalvaLaLetraC : Bool := false
  /-- Art. 20.Uno.9, letra d): ¿la exclusión de «las entregas de bienes efectuadas a título oneroso»
  se impone a la extensión del párrafo segundo a las entregas de bienes directamente relacionadas con
  la enseñanza? `false` = no, la extensión prevalece (lectura adoptada); `true` = sí.
  Caso: un colegio entrega los libros de texto exigidos por su proyecto educativo: con `false` la
  entrega está exenta por el párrafo segundo; con `true`, sujeta y no exenta.
  Fuente: art. 20.Uno.9, párrafo segundo y párrafo tercero.d), LIVA. -/
  letraDSeImponeALaExtension : Bool := false
  /-- Art. 20.Uno.9, párrafo tercero.a): los servicios prestados por las Asociaciones de Padres de
  Alumnos vinculadas a los centros docentes no se entenderán «en ningún caso» comprendidos en la
  letra a) —la exclusión de los servicios relativos a la práctica del deporte prestados por empresas
  distintas de los centros docentes—, de modo que el «en ningún caso» recae sobre quedar comprendido
  en la letra a) y no sobre quedar exento. `true` = esos servicios quedan fuera de la exención
  (lectura adoptada); `false` = solo quedan fuera de la letra a), con lo que vuelven al párrafo
  primero o a la extensión del párrafo segundo y están exentos.
  Caso: la asociación de padres de alumnos de un colegio organiza un curso de natación para los
  alumnos del centro: con `true` la operación está sujeta y no exenta; con `false`, exenta.
  Fuente: art. 20.Uno.9, párrafo tercero.a) LIVA («En ningún caso, se entenderán comprendidos en esta
  letra los servicios prestados por las Asociaciones de Padres de Alumnos vinculadas a los centros
  docentes»), texto consolidado de `fuentes/es/BOE-A-1992-28740.md`. -/
  deporteDeApaQuedaFueraDeLaExencion : Bool := true
  /-- Art. 20.Uno.19, párrafo segundo: ¿los servicios de gestión del bingo están exentos con
  independencia de quién organice el juego? `true` = sí, la excepción del final del párrafo los
  exime en todo caso (lectura adoptada); `false` = no, solo quedan exentos cuando el juego lo
  organiza alguna de las entidades del párrafo primero.
  Caso: una empresa gestiona el bingo de un casino privado: con `true` el servicio de gestión está
  exento; con `false`, sujeto y no exento.
  Fuente: art. 20.Uno.19, párrafo segundo LIVA («con excepción de los servicios de gestión del
  bingo»). -/
  gestionDelBingoExentaEnTodoCaso : Bool := true

/-! ## Números del apartado Uno -/

/-- [LIVA 20.Uno] Números del apartado Uno del art. 20. Se conservan el 21.º y el 27.º, suprimidos en
el texto consolidado, para que la numeración coincida con la de la ley. -/
inductive NumeroUno where
  | uno | dos | tres | cuatro | cinco | seis | siete | ocho | nueve | diez
  | once | doce | trece | catorce | quince | dieciseis | diecisiete | dieciocho | diecinueve
  | veinte | veintiuno | veintidos | veintitres | veinticuatro | veinticinco | veintiseis
  | veintisiete | veintiocho
  deriving Repr, DecidableEq

/-- [LIVA 20.Dos] Solo las exenciones de los números 20.º (terrenos no edificables) y 22.º (segundas
y ulteriores entregas de edificaciones) pueden ser objeto de renuncia. -/
def NumeroUno.sujetoARenuncia : NumeroUno → Bool
  | .veinte => true
  | .veintidos => true
  | _ => false

/-- [LIVA 20.Uno] El número 21.º está suprimido. -/
def NumeroUno.suprimido : NumeroUno → Bool
  | .veintiuno => true
  | .veintisiete => true
  | _ => false

/-- [LIVA 20.Dos] La renuncia alcanza a los números 20.º y 22.º y a ningún otro. -/
theorem renuncia_solo_veinte_y_veintidos (n : NumeroUno) :
    n.sujetoARenuncia = true ↔ (n = .veinte ∨ n = .veintidos) := by
  cases n <;> simp [NumeroUno.sujetoARenuncia]

/-- [LIVA 20.Dos] Las exenciones de los arrendamientos del número 23.º no son renunciables. -/
example : NumeroUno.veintitres.sujetoARenuncia = false := by decide
/-- [LIVA 20.Uno] Los números 21.º y 27.º están suprimidos en el texto consolidado. -/
example : NumeroUno.veintiuno.suprimido = true ∧ NumeroUno.veintisiete.suprimido = true := by decide
example : NumeroUno.veinte.suprimido = false := by decide
/-- [LIVA 20.Dos] Las exenciones del número 20.º sí lo son. -/
example : NumeroUno.veinte.sujetoARenuncia = true := by decide

/-! ## Número 1.º: servicio postal universal -/

/-- [LIVA 20.Uno.1] Datos de la operación de servicio postal universal. -/
structure DatosPostalUniversal where
  /-- La operación es una prestación de servicios o una entrega de bienes accesoria a ella. -/
  esPrestacionDeServiciosOEntregaAccesoria : Bool := true
  /-- Constituye el servicio postal universal. -/
  constituyeServicioPostalUniversal : Bool := true
  /-- La realiza el operador u operadores que se comprometen a prestar todo o parte del mismo. -/
  realizadoPorOperadorQueSeCompromete : Bool := true
  /-- Sus condiciones de prestación se negocian individualmente. -/
  condicionesNegociadasIndividualmente : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.1] Exenta la prestación de servicios y la entrega de bienes accesoria que constituya
el servicio postal universal realizada por el operador que se compromete a prestarlo, salvo que sus
condiciones se negocien individualmente. -/
def exentaPostalUniversal (d : DatosPostalUniversal) : Bool :=
  d.esPrestacionDeServiciosOEntregaAccesoria && d.constituyeServicioPostalUniversal &&
    d.realizadoPorOperadorQueSeCompromete && !d.condicionesNegociadasIndividualmente

/-- [LIVA 20.Uno.1] Predicado de exención del servicio postal universal. -/
def ExentaPostalUniversal (d : DatosPostalUniversal) : Prop :=
  exentaPostalUniversal d = true

instance (d : DatosPostalUniversal) : Decidable (ExentaPostalUniversal d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaPostalUniversal {} := by decide
example : ¬ ExentaPostalUniversal { condicionesNegociadasIndividualmente := true } := by decide
example : ¬ ExentaPostalUniversal { realizadoPorOperadorQueSeCompromete := false } := by decide
example : ¬ ExentaPostalUniversal { constituyeServicioPostalUniversal := false } := by decide

/-- [LIVA 20.Uno.1] La negociación individual de las condiciones excluye la exención, aunque se trate
del servicio postal universal y lo preste el operador comprometido. -/
theorem postal_negociado_individualmente_no_exento (d : DatosPostalUniversal)
    (h : d.condicionesNegociadasIndividualmente = true) : ¬ ExentaPostalUniversal d := by
  unfold ExentaPostalUniversal exentaPostalUniversal
  rw [h]
  simp

/-- [LIVA 20.Uno.1] El servicio postal universal queda exento en todo caso si no se negocia
individualmente y lo presta el operador comprometido. -/
theorem postal_no_negociado_exento (d : DatosPostalUniversal)
    (h : d.condicionesNegociadasIndividualmente = false) :
    (d.esPrestacionDeServiciosOEntregaAccesoria && d.constituyeServicioPostalUniversal &&
      d.realizadoPorOperadorQueSeCompromete) = true → ExentaPostalUniversal d := by
  intro hd
  unfold ExentaPostalUniversal exentaPostalUniversal
  rw [hd, h]
  rfl

/-! ## Números 2.º a 5.º: sanidad -/

/-- [LIVA 20.Uno.2] Titularidad de la entidad que presta la hospitalización o asistencia sanitaria:
las entidades de Derecho público y las entidades o establecimientos privados en régimen de precios
autorizados o comunicados están cubiertos; los demás, no. -/
inductive TitularidadSanitaria where
  /-- Entidad de Derecho público. -/
  | entidadDeDerechoPublico
  /-- Entidad o establecimiento privado en régimen de precios autorizados o comunicados. -/
  | privadaEnRegimenDePreciosAutorizadosOComunicados
  /-- Entidad o establecimiento privado en cualquier otro régimen de precios. -/
  | privadaEnOtroRegimen
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.2] ¿La titularidad está cubierta por el precepto? -/
def TitularidadSanitaria.cubierta : TitularidadSanitaria → Bool
  | .entidadDeDerechoPublico => true
  | .privadaEnRegimenDePreciosAutorizadosOComunicados => true
  | .privadaEnOtroRegimen => false

/-- [LIVA 20.Uno.2] Clase de prestación sanitaria: la hospitalización o asistencia sanitaria y las
demás directamente relacionadas con ellas. -/
inductive ClaseServicioSanitario where
  /-- Prestación de servicios de hospitalización o asistencia sanitaria. -/
  | hospitalizacionOAsistenciaSanitaria
  /-- Alimentación, alojamiento, quirófano, suministro de medicamentos y material sanitario u otros
  servicios análogos directamente relacionados con la hospitalización y la asistencia sanitaria. -/
  | directamenteRelacionado
  /-- Servicio ajeno a la hospitalización y a la asistencia sanitaria. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.2] ¿La clase de servicio está cubierta? -/
def ClaseServicioSanitario.cubierta : ClaseServicioSanitario → Bool
  | .hospitalizacionOAsistenciaSanitaria => true
  | .directamenteRelacionado => true
  | .otro => false

/-- [LIVA 20.Uno.2] Datos de la prestación sanitaria. -/
structure DatosHospitalizacion where
  /-- Titularidad de la entidad que presta el servicio. -/
  titularidad : TitularidadSanitaria := .entidadDeDerechoPublico
  /-- Clase de servicio prestado. -/
  clase : ClaseServicioSanitario := .hospitalizacionOAsistenciaSanitaria
  /-- El servicio es de alimentación o de alojamiento. -/
  esAlimentacionOAlojamiento : Bool := false
  /-- El destinatario es el paciente o su acompañante. -/
  destinatarioEsPacienteOAcompanante : Bool := true
  /-- Entrega de medicamentos para ser consumidos fuera del establecimiento. -/
  entregaDeMedicamentosParaConsumoFueraDelEstablecimiento : Bool := false
  /-- Servicio veterinario. -/
  esServicioVeterinario : Bool := false
  /-- Arrendamiento de bienes efectuado por la entidad. -/
  esArrendamientoDeBienesDeLaEntidad : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.2] Exenta la hospitalización y la asistencia sanitaria de las entidades de Derecho
público y de las privadas en régimen de precios autorizados o comunicados, con los servicios
directamente relacionados, y sin las cuatro operaciones que el precepto excluye. -/
def exentaHospitalizacion (d : DatosHospitalizacion) : Bool :=
  d.titularidad.cubierta && d.clase.cubierta &&
    !d.entregaDeMedicamentosParaConsumoFueraDelEstablecimiento &&
    !(d.esAlimentacionOAlojamiento && !d.destinatarioEsPacienteOAcompanante) &&
    !d.esServicioVeterinario && !d.esArrendamientoDeBienesDeLaEntidad

/-- [LIVA 20.Uno.2] Predicado de exención de la hospitalización y asistencia sanitaria. -/
def ExentaHospitalizacion (d : DatosHospitalizacion) : Prop := exentaHospitalizacion d = true

instance (d : DatosHospitalizacion) : Decidable (ExentaHospitalizacion d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaHospitalizacion {} := by decide
example : ExentaHospitalizacion { clase := .directamenteRelacionado, esAlimentacionOAlojamiento := true } := by
  decide
example : ¬ ExentaHospitalizacion { titularidad := .privadaEnOtroRegimen } := by decide
example : ¬ ExentaHospitalizacion { esServicioVeterinario := true } := by decide
example : ¬ ExentaHospitalizacion { clase := .directamenteRelacionado, esAlimentacionOAlojamiento := true, destinatarioEsPacienteOAcompanante := false } := by
  decide
example : ¬ ExentaHospitalizacion { entregaDeMedicamentosParaConsumoFueraDelEstablecimiento := true } := by
  decide
example : ¬ ExentaHospitalizacion { esArrendamientoDeBienesDeLaEntidad := true } := by decide

/-- [LIVA 20.Uno.2.c)] Los servicios veterinarios quedan fuera de la exención aunque los preste una
entidad de Derecho público en régimen de precios autorizados. -/
theorem veterinaria_no_exenta (d : DatosHospitalizacion) (h : d.esServicioVeterinario = true) :
    ¬ ExentaHospitalizacion d := by
  unfold ExentaHospitalizacion exentaHospitalizacion
  rw [h]
  simp

/-- [LIVA 20.Uno.2.d)] El arrendamiento de bienes de la propia entidad sanitaria no está exento: la
exención es de servicios sanitarios, no de arrendamientos. -/
theorem arrendamiento_de_la_entidad_no_exento (d : DatosHospitalizacion)
    (h : d.esArrendamientoDeBienesDeLaEntidad = true) : ¬ ExentaHospitalizacion d := by
  unfold ExentaHospitalizacion exentaHospitalizacion
  rw [h]
  simp

/-- [LIVA 20.Uno.2.b)] La alimentación y el alojamiento solo están exentos si su destinatario es el
paciente o su acompañante. -/
theorem alimentacion_a_terceros_no_exenta (d : DatosHospitalizacion)
    (h : d.esAlimentacionOAlojamiento = true)
    (h2 : d.destinatarioEsPacienteOAcompanante = false) : ¬ ExentaHospitalizacion d := by
  unfold ExentaHospitalizacion exentaHospitalizacion
  rw [h, h2]
  simp

/-- [LIVA 20.Uno.3] Categoría profesional del prestador de la asistencia: los profesionales médicos o
sanitarios del ordenamiento jurídico y, expresamente, los psicólogos, logopedas y ópticos diplomados
en centros oficiales o reconocidos por la Administración. -/
inductive CategoriaProfesionalSanitaria where
  /-- Profesional médico o sanitario según el ordenamiento jurídico. -/
  | profesionalDelOrdenamientoJuridico
  /-- Psicólogo, logopeda u óptico diplomado en centro oficial o reconocido por la Administración. -/
  | psicologoLogopedaUOpticoDiplomado
  /-- Cualquier otra persona. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.3] ¿La categoría profesional está cubierta? -/
def CategoriaProfesionalSanitaria.cubierta : CategoriaProfesionalSanitaria → Bool
  | .profesionalDelOrdenamientoJuridico => true
  | .psicologoLogopedaUOpticoDiplomado => true
  | .otra => false

/-- [LIVA 20.Uno.3] Persona a cuyo cargo se realiza la asistencia. El precepto la declara
indiferente («cualquiera que sea la persona destinataria de dichos servicios»). -/
inductive DestinatarioAsistencia where
  /-- El propio asistido paga o contrata el servicio. -/
  | elPropioAsistido
  /-- Un tercero (empresa, aseguradora, mutua) paga o contrata el servicio. -/
  | unTercero
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.3] Datos de la asistencia por profesionales médicos o sanitarios. -/
structure DatosAsistenciaProfesional where
  /-- Categoría profesional del prestador. -/
  categoria : CategoriaProfesionalSanitaria := .profesionalDelOrdenamientoJuridico
  /-- El asistido es una persona física. -/
  asistidoEsPersonaFisica : Bool := true
  /-- La prestación es asistencia médica, quirúrgica o sanitaria relativa al diagnóstico, prevención o
  tratamiento de enfermedades, incluidas las de análisis clínicos y exploraciones radiológicas. -/
  relativaAlDiagnosticoPrevencionOTratamiento : Bool := true
  /-- Persona a cuyo cargo se realiza la prestación. -/
  destinatario : DestinatarioAsistencia := .elPropioAsistido
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.3] Exenta la asistencia a personas físicas por profesionales médicos o sanitarios
relativa al diagnóstico, prevención o tratamiento de enfermedades, con independencia de quién sea el
destinatario. -/
def exentaAsistenciaProfesional (d : DatosAsistenciaProfesional) : Bool :=
  d.categoria.cubierta && d.asistidoEsPersonaFisica && d.relativaAlDiagnosticoPrevencionOTratamiento

/-- [LIVA 20.Uno.3] Predicado de exención de la asistencia por profesionales médicos o sanitarios. -/
def ExentaAsistenciaProfesional (d : DatosAsistenciaProfesional) : Prop :=
  exentaAsistenciaProfesional d = true

instance (d : DatosAsistenciaProfesional) : Decidable (ExentaAsistenciaProfesional d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaAsistenciaProfesional {} := by decide
example : ExentaAsistenciaProfesional { categoria := .psicologoLogopedaUOpticoDiplomado } := by decide
example : ¬ ExentaAsistenciaProfesional { categoria := .otra } := by decide
example : ¬ ExentaAsistenciaProfesional { asistidoEsPersonaFisica := false } := by decide
example : ¬ ExentaAsistenciaProfesional { relativaAlDiagnosticoPrevencionOTratamiento := false } := by
  decide

/-- [LIVA 20.Uno.3] La exención de la asistencia no depende de quién sea el destinatario: el mismo
servicio está exento tanto si lo paga el asistido como si lo paga un tercero. -/
theorem asistencia_independienteDelDestinatario (d : DatosAsistenciaProfesional) :
    exentaAsistenciaProfesional { d with destinatario := .unTercero } =
      exentaAsistenciaProfesional { d with destinatario := .elPropioAsistido } := rfl

/-- [LIVA 20.Uno.3] Un psicólogo, logopeda u óptico diplomado está cubierto aunque no sea profesional
sanitario del ordenamiento jurídico en sentido estricto. -/
theorem psicologo_logopeda_optico_cubiertos :
    (CategoriaProfesionalSanitaria.psicologoLogopedaUOpticoDiplomado).cubierta = true := by decide

/-- [LIVA 20.Uno.3] La asistencia a quien no es persona física no está exenta. -/
theorem asistencia_a_no_personaFisica_no_exenta (d : DatosAsistenciaProfesional)
    (h : d.asistidoEsPersonaFisica = false) : ¬ ExentaAsistenciaProfesional d := by
  unfold ExentaAsistenciaProfesional exentaAsistenciaProfesional
  rw [h]
  simp

/-- [LIVA 20.Uno.4] Clase de elemento del cuerpo humano entregado. -/
inductive ClaseElementoDelCuerpoHumano where
  /-- Sangre, plasma sanguíneo y demás fluidos. -/
  | sangrePlasmaYDemasFluidos
  /-- Tejidos y otros elementos del cuerpo humano. -/
  | tejidosYOtrosElementos
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.4] ¿La clase de elemento está cubierta? -/
def ClaseElementoDelCuerpoHumano.cubierta : ClaseElementoDelCuerpoHumano → Bool
  | .sangrePlasmaYDemasFluidos => true
  | .tejidosYOtrosElementos => true
  | .otro => false

/-- [LIVA 20.Uno.4] Fin de la entrega. -/
inductive FinDeLaEntrega where
  /-- Fines médicos. -/
  | finesMedicos
  /-- Fines de investigación. -/
  | finesDeInvestigacion
  /-- Procesamiento con fines médicos o de investigación. -/
  | procesamientoConIdenticosFines
  /-- Cualquier otro fin. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.4] ¿El fin de la entrega está cubierto? -/
def FinDeLaEntrega.cubierto : FinDeLaEntrega → Bool
  | .finesMedicos => true
  | .finesDeInvestigacion => true
  | .procesamientoConIdenticosFines => true
  | .otro => false

/-- [LIVA 20.Uno.4] Datos de la entrega de elementos del cuerpo humano. -/
structure DatosElementosDelCuerpoHumano where
  /-- Clase de elemento entregado. -/
  clase : ClaseElementoDelCuerpoHumano := .sangrePlasmaYDemasFluidos
  /-- Fin de la entrega. -/
  fin : FinDeLaEntrega := .finesMedicos
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.4] Exentas las entregas de sangre, plasma, fluidos, tejidos y demás elementos del
cuerpo humano para fines médicos o de investigación o para su procesamiento con idénticos fines. -/
def exentaElementosDelCuerpoHumano (d : DatosElementosDelCuerpoHumano) : Bool :=
  d.clase.cubierta && d.fin.cubierto

/-- [LIVA 20.Uno.4] Predicado de exención de las entregas de elementos del cuerpo humano. -/
def ExentaElementosDelCuerpoHumano (d : DatosElementosDelCuerpoHumano) : Prop :=
  exentaElementosDelCuerpoHumano d = true

instance (d : DatosElementosDelCuerpoHumano) : Decidable (ExentaElementosDelCuerpoHumano d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaElementosDelCuerpoHumano {} := by decide
example : ExentaElementosDelCuerpoHumano
    { clase := .tejidosYOtrosElementos, fin := .procesamientoConIdenticosFines } := by decide
example : ¬ ExentaElementosDelCuerpoHumano { fin := .otro } := by decide
example : ¬ ExentaElementosDelCuerpoHumano { clase := .otro } := by decide

/-- [LIVA 20.Uno.4] Una entrega de sangre para un fin distinto de los médicos, de investigación o de
procesamiento no está exenta. -/
theorem sangre_para_otro_fin_no_exenta (d : DatosElementosDelCuerpoHumano) (h : d.fin = .otro) :
    ¬ ExentaElementosDelCuerpoHumano d := by
  unfold ExentaElementosDelCuerpoHumano exentaElementosDelCuerpoHumano
  rw [h]
  simp [FinDeLaEntrega.cubierto]

/-- [LIVA 20.Uno.5] Profesión dental del prestador. -/
inductive ProfesionDental where
  /-- Estomatólogo. -/
  | estomatologo
  /-- Odontólogo. -/
  | odontologo
  /-- Mecánico dentista. -/
  | mecanicoDentista
  /-- Protésico dental. -/
  | protesicoDental
  /-- Cualquier otra profesión. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.5] ¿La profesión está cubierta? -/
def ProfesionDental.cubierta : ProfesionDental → Bool
  | .estomatologo => true
  | .odontologo => true
  | .mecanicoDentista => true
  | .protesicoDental => true
  | .otra => false

/-- [LIVA 20.Uno.5] Operación realizada por el profesional dental. -/
inductive OperacionDental where
  /-- Prestación de servicios en el ámbito de la propia profesión. -/
  | prestacionDeServicios
  /-- Entrega de prótesis dentales y ortopedias maxilares. -/
  | entregaDeProtesis
  /-- Reparación de prótesis dentales y ortopedias maxilares. -/
  | reparacionDeProtesis
  /-- Colocación de prótesis dentales y ortopedias maxilares. -/
  | colocacionDeProtesis
  /-- Cualquier otra operación. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.5] ¿La operación está cubierta? -/
def OperacionDental.cubierta : OperacionDental → Bool
  | .prestacionDeServicios => true
  | .entregaDeProtesis => true
  | .reparacionDeProtesis => true
  | .colocacionDeProtesis => true
  | .otra => false

/-- [LIVA 20.Uno.5] Datos de la operación dental. -/
structure DatosOperacionDental where
  /-- Profesión del prestador. -/
  profesion : ProfesionDental := .odontologo
  /-- Operación realizada. -/
  operacion : OperacionDental := .prestacionDeServicios
  /-- La prestación de servicios se realiza en el ámbito de la propia profesión. -/
  enElAmbitoDeLaPropiaProfesion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.5] Exentos los servicios de estomatólogos, odontólogos, mecánicos dentistas y
protésicos dentales en el ámbito de sus profesiones y la entrega, reparación y colocación de prótesis
dentales y ortopedias maxilares realizadas por los mismos. -/
def exentaOperacionDental (d : DatosOperacionDental) : Bool :=
  d.profesion.cubierta && d.operacion.cubierta &&
    (match d.operacion with
     | .prestacionDeServicios => d.enElAmbitoDeLaPropiaProfesion
     | _ => true)

/-- [LIVA 20.Uno.5] Predicado de exención de las operaciones dentales. -/
def ExentaOperacionDental (d : DatosOperacionDental) : Prop := exentaOperacionDental d = true

instance (d : DatosOperacionDental) : Decidable (ExentaOperacionDental d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaOperacionDental {} := by decide
example : ExentaOperacionDental { profesion := .protesicoDental, operacion := .colocacionDeProtesis } := by
  decide
example : ¬ ExentaOperacionDental { profesion := .otra } := by decide
example : ¬ ExentaOperacionDental { operacion := .otra } := by decide
example : ¬ ExentaOperacionDental { enElAmbitoDeLaPropiaProfesion := false } := by decide

/-- [LIVA 20.Uno.5] La entrega, reparación o colocación de prótesis no exige el requisito del ámbito
de la profesión, que el precepto impone solo a las prestaciones de servicios. -/
theorem protesis_no_exige_ambito (profesion : ProfesionDental) :
    exentaOperacionDental { profesion := profesion, operacion := .entregaDeProtesis, enElAmbitoDeLaPropiaProfesion := false } =
      exentaOperacionDental { profesion := profesion, operacion := .entregaDeProtesis, enElAmbitoDeLaPropiaProfesion := true } := by
  cases profesion <;> rfl

/-- [LIVA 20.Uno.5] Una operación dental fuera de las profesiones del precepto no está exenta. -/
theorem profesion_dental_no_cubierta_no_exenta (d : DatosOperacionDental)
    (h : d.profesion.cubierta = false) : ¬ ExentaOperacionDental d := by
  unfold ExentaOperacionDental exentaOperacionDental
  rw [h]
  simp

/-! ## Número 6.º: servicios de uniones y agrupaciones a sus miembros -/

/-- [LIVA 20.Uno.6] Datos de los servicios prestados directamente a sus miembros por una unión,
agrupación o entidad autónoma, incluidas las Agrupaciones de Interés Económico. -/
structure DatosAgrupacionDeMiembros where
  /-- Los servicios los presta una sociedad mercantil, que queda fuera de la exención. -/
  esSociedadMercantil : Bool := false
  /-- La entidad está constituida exclusivamente por personas que ejercen una actividad exenta o no
  sujeta al impuesto que no origina el derecho a la deducción. -/
  miembrosEjercenActividadExentaONoSujetaSinDeduccion : Bool := true
  /-- Letra a): los servicios se utilizan directa y exclusivamente en dicha actividad y son necesarios
  para el ejercicio de la misma. -/
  usoDirectoYExclusivoYNecesario : Bool := true
  /-- Letra b): los miembros se limitan a reembolsar la parte que les corresponde en los gastos hechos
  en común. -/
  miembrosSoloReembolsanGastosComunes : Bool := true
  /-- Letra c): la actividad exenta ejercida es una de las de los números 16.º, 17.º, 18.º, 19.º,
  20.º, 22.º, 23.º, 26.º y 28.º de este apartado. -/
  actividadExentaDeLosNumerosExcluidos : Bool := false
  /-- Prorrata de deducción del art. 104.Uno, en puntos básicos (`1000` = 10 por ciento). -/
  prorrataDeDeduccion : PuntosBasicos := 10000
  /-- El servicio se utiliza directa y exclusivamente en las operaciones que originan el derecho a la
  deducción. -/
  servicioUsadoSoloEnOperacionesConDerechoADeduccion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.6] Exentos los servicios prestados directamente a sus miembros por uniones,
agrupaciones o entidades autónomas constituidas por quienes ejercen una actividad exenta o no sujeta
sin derecho a deducción, con las condiciones de las letras a) a c); también por el párrafo segundo,
con la prorrata de deducción no superior al 10 por ciento. Los servicios de sociedades mercantiles
quedan fuera. -/
def exentaServiciosDeAgrupacion (d : DatosAgrupacionDeMiembros) (c : Criterios := {}) : Bool :=
  !d.esSociedadMercantil && d.miembrosEjercenActividadExentaONoSujetaSinDeduccion &&
    d.miembrosSoloReembolsanGastosComunes &&
    ((d.usoDirectoYExclusivoYNecesario && !d.actividadExentaDeLosNumerosExcluidos) ||
      (d.prorrataDeDeduccion ≤ 1000 && !d.servicioUsadoSoloEnOperacionesConDerechoADeduccion &&
        (c.prorrataBajaTambienSalvaLaLetraC || !d.actividadExentaDeLosNumerosExcluidos)))

/-- [LIVA 20.Uno.6] Predicado de exención de los servicios de agrupaciones a sus miembros. -/
def ExentaServiciosDeAgrupacion (d : DatosAgrupacionDeMiembros) (c : Criterios := {}) : Prop :=
  exentaServiciosDeAgrupacion d c = true

instance (d : DatosAgrupacionDeMiembros) (c : Criterios) :
    Decidable (ExentaServiciosDeAgrupacion d c) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaServiciosDeAgrupacion {} := by decide
example : ¬ ExentaServiciosDeAgrupacion { esSociedadMercantil := true } := by decide
example : ¬ ExentaServiciosDeAgrupacion { actividadExentaDeLosNumerosExcluidos := true } := by decide
example : ExentaServiciosDeAgrupacion
    { prorrataDeDeduccion := 1000, servicioUsadoSoloEnOperacionesConDerechoADeduccion := true } := by
  decide
example : ¬ ExentaServiciosDeAgrupacion
    { prorrataDeDeduccion := 1001, usoDirectoYExclusivoYNecesario := false,
      servicioUsadoSoloEnOperacionesConDerechoADeduccion := true } := by decide
example : ¬ ExentaServiciosDeAgrupacion
    { actividadExentaDeLosNumerosExcluidos := true, prorrataDeDeduccion := 500 } := by decide
example : ExentaServiciosDeAgrupacion
    { actividadExentaDeLosNumerosExcluidos := true, prorrataDeDeduccion := 500 }
    { prorrataBajaTambienSalvaLaLetraC := true } := by decide

/-- [LIVA 20.Uno.6] Los servicios prestados por sociedades mercantiles no están exentos nunca. -/
theorem sociedad_mercantil_no_exenta (d : DatosAgrupacionDeMiembros) (c : Criterios)
    (h : d.esSociedadMercantil = true) : ¬ ExentaServiciosDeAgrupacion d c := by
  unfold ExentaServiciosDeAgrupacion exentaServiciosDeAgrupacion
  rw [h]
  simp

/-- [LIVA 20.Uno.6] El párrafo segundo sustituye a la letra a): con la prorrata de deducción no
superior al 10 por ciento y un servicio que no se utiliza en exclusiva en operaciones con derecho a
deducción, la exención no exige el uso directo y exclusivo ni la necesidad del servicio. -/
theorem parrafo_segundo_sustituye_a_la_letra_a (d : DatosAgrupacionDeMiembros)
    (hm : d.esSociedadMercantil = false)
    (he : d.miembrosEjercenActividadExentaONoSujetaSinDeduccion = true)
    (hb : d.miembrosSoloReembolsanGastosComunes = true)
    (hu : d.usoDirectoYExclusivoYNecesario = false)
    (hx : d.actividadExentaDeLosNumerosExcluidos = false)
    (hs : d.servicioUsadoSoloEnOperacionesConDerechoADeduccion = false)
    (hp : d.prorrataDeDeduccion ≤ 1000) :
    exentaServiciosDeAgrupacion d = true := by
  unfold exentaServiciosDeAgrupacion
  rw [hm, he, hb, hu, hx, hs]
  simp [hp]

/-- [LIVA 20.Uno.6] Con una prorrata de deducción superior al 10 por ciento el párrafo segundo no
aplica, y sin la letra a) el servicio no está exento. -/
theorem prorrata_superior_al_diez_por_ciento_no_basta (d : DatosAgrupacionDeMiembros)
    (hm : d.esSociedadMercantil = false)
    (he : d.miembrosEjercenActividadExentaONoSujetaSinDeduccion = true)
    (hb : d.miembrosSoloReembolsanGastosComunes = true)
    (hu : d.usoDirectoYExclusivoYNecesario = false)
    (hx : d.actividadExentaDeLosNumerosExcluidos = false)
    (hp : 1000 < d.prorrataDeDeduccion) :
    exentaServiciosDeAgrupacion d = false := by
  unfold exentaServiciosDeAgrupacion
  rw [hm, he, hb, hu, hx]
  simp [Nat.not_le.mpr hp]

/-- [LIVA 20.Uno.6] Con la lectura adoptada, la prorrata baja no rescata la actividad de la letra c):
un seguro (número 16.º) prestado por una agrupación de sociedades de seguros con prorrata del 5 por
ciento no está exento, y sí lo está con la lectura contraria. -/
theorem criterio_de_la_prorrata_baja (d : DatosAgrupacionDeMiembros)
    (hm : d.esSociedadMercantil = false)
    (he : d.miembrosEjercenActividadExentaONoSujetaSinDeduccion = true)
    (hb : d.miembrosSoloReembolsanGastosComunes = true)
    (hu : d.usoDirectoYExclusivoYNecesario = false)
    (hx : d.actividadExentaDeLosNumerosExcluidos = true)
    (hs : d.servicioUsadoSoloEnOperacionesConDerechoADeduccion = false)
    (hp : d.prorrataDeDeduccion ≤ 1000) :
    exentaServiciosDeAgrupacion d { prorrataBajaTambienSalvaLaLetraC := true } = true ∧
      exentaServiciosDeAgrupacion d {} = false := by
  unfold exentaServiciosDeAgrupacion
  rw [hm, he, hb, hu, hx, hs]
  simp [hp]

/-! ## Número 7.º: operaciones de la Seguridad Social -/

/-- [LIVA 20.Uno.7] Datos de las operaciones de la Seguridad Social. -/
structure DatosSeguridadSocial where
  /-- Las realiza la Seguridad Social directamente o a través de sus entidades gestoras o
  colaboradoras. -/
  realizadaPorLaSeguridadSocialOSusEntidadesGestorasOColaboradoras : Bool := true
  /-- Se realizan para el cumplimiento de sus fines específicos. -/
  paraElCumplimientoDeSusFinesEspecificos : Bool := true
  /-- Quien las realiza percibe de los adquirentes o destinatarios alguna contraprestación distinta de
  las cotizaciones a la Seguridad Social. -/
  contraprestacionDistintaDeLasCotizaciones : Bool := false
  /-- Entrega de medicamentos o de material sanitario realizada por cuenta de la Seguridad Social. -/
  entregaDeMedicamentosOMaterialSanitarioPorCuentaDeLaSeguridadSocial : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.7] Exentas las entregas de bienes y prestaciones de servicios realizadas por la
Seguridad Social para el cumplimiento de sus fines específicos, siempre que no se perciba
contraprestación distinta de las cotizaciones; la exención no alcanza a las entregas de medicamentos o
material sanitario hechas por su cuenta. -/
def exentaSeguridadSocial (d : DatosSeguridadSocial) : Bool :=
  d.realizadaPorLaSeguridadSocialOSusEntidadesGestorasOColaboradoras && d.paraElCumplimientoDeSusFinesEspecificos &&
    !d.contraprestacionDistintaDeLasCotizaciones &&
    !d.entregaDeMedicamentosOMaterialSanitarioPorCuentaDeLaSeguridadSocial

/-- [LIVA 20.Uno.7] Predicado de exención de las operaciones de la Seguridad Social. -/
def ExentaSeguridadSocial (d : DatosSeguridadSocial) : Prop := exentaSeguridadSocial d = true

instance (d : DatosSeguridadSocial) : Decidable (ExentaSeguridadSocial d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaSeguridadSocial {} := by decide
example : ¬ ExentaSeguridadSocial { contraprestacionDistintaDeLasCotizaciones := true } := by decide
example : ¬ ExentaSeguridadSocial
    { entregaDeMedicamentosOMaterialSanitarioPorCuentaDeLaSeguridadSocial := true } := by decide
example : ¬ ExentaSeguridadSocial { paraElCumplimientoDeSusFinesEspecificos := false } := by decide

/-- [LIVA 20.Uno.7] Cobrar al adquirente algo distinto de las cotizaciones aparta la operación de la
exención, aunque la realice una entidad gestora para sus fines específicos. -/
theorem seguridadSocial_con_contraprestacion_no_exenta (d : DatosSeguridadSocial)
    (h : d.contraprestacionDistintaDeLasCotizaciones = true) : ¬ ExentaSeguridadSocial d := by
  unfold ExentaSeguridadSocial exentaSeguridadSocial
  rw [h]
  simp

/-! ## Número 8.º: asistencia social -/

/-- [LIVA 20.Uno.8] [LIVA 20.Tres] Titularidad del prestador de la asistencia social: entidades de
Derecho público y entidades o establecimientos privados de carácter social. -/
inductive TitularidadSocial where
  /-- Entidad de Derecho público. -/
  | entidadDeDerechoPublico
  /-- Entidad o establecimiento privado de carácter social, con los requisitos del art. 20.Tres. -/
  | privadaDeCaracterSocial
  /-- Entidad o establecimiento privado de otro carácter. -/
  | privadaDeOtroCaracter
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.8] ¿La titularidad está cubierta por el precepto? -/
def TitularidadSocial.cubierta : TitularidadSocial → Bool
  | .entidadDeDerechoPublico => true
  | .privadaDeCaracterSocial => true
  | .privadaDeOtroCaracter => false

/-- [LIVA 20.Uno.8] Las doce modalidades de asistencia social de las letras a) a l). -/
inductive ClaseAsistenciaSocial where
  /-- Letra a): protección de la infancia y de la juventud. -/
  | proteccionDeLaInfanciaYDeLaJuventud
  /-- Letra b): asistencia a la tercera edad. -/
  | asistenciaATerceraEdad
  /-- Letra c): educación especial y asistencia a personas con minusvalía. -/
  | educacionEspecialYAsistenciaAPersonasConMinusvalia
  /-- Letra d): asistencia a minorías étnicas. -/
  | asistenciaAMinoriasEtnicas
  /-- Letra e): asistencia a refugiados y asilados. -/
  | asistenciaARefugiadosYAsilados
  /-- Letra f): asistencia a transeúntes. -/
  | asistenciaATranseuntes
  /-- Letra g): asistencia a personas con cargas familiares no compartidas. -/
  | asistenciaAPersonasConCargasFamiliaresNoCompartidas
  /-- Letra h): acción social comunitaria y familiar. -/
  | accionSocialComunitariaYFamiliar
  /-- Letra i): asistencia a ex-reclusos. -/
  | asistenciaAExReclusos
  /-- Letra j): reinserción social y prevención de la delincuencia. -/
  | reinsercionSocialYPrevencionDeLaDelincuencia
  /-- Letra k): asistencia a alcohólicos y toxicómanos. -/
  | asistenciaAAlcoholicosYToxicomanos
  /-- Letra l): cooperación para el desarrollo. -/
  | cooperacionParaElDesarrollo
  /-- Actividad no comprendida en las letras a) a l). -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.8] ¿La modalidad está comprendida en las letras a) a l)? -/
def ClaseAsistenciaSocial.cubierta : ClaseAsistenciaSocial → Bool
  | .otra => false
  | _ => true

/-- [LIVA 20.Uno.8] Datos de la prestación de asistencia social. -/
structure DatosAsistenciaSocial where
  /-- Titularidad del prestador. -/
  titularidad : TitularidadSocial := .entidadDeDerechoPublico
  /-- Modalidad de asistencia. -/
  clase : ClaseAsistenciaSocial := .asistenciaATerceraEdad
  /-- La actividad de la letra a) es una de las «otras análogas» y no una de las enumeradas en ella. -/
  actividadAnalogicaDeLaLetraA : Bool := false
  /-- Edad del destinatario, en años. -/
  edadDelDestinatario : Nat := 4
  /-- El servicio es de alimentación, alojamiento o transporte accesorio de las prestaciones
  anteriores. -/
  esAccesorioDeAlimentacionAlojamientoOTransporte : Bool := false
  /-- La prestación principal a la que el servicio accede está comprendida en las letras a) a l). -/
  elPrincipalEstaComprendido : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.8] Exentas las doce modalidades de asistencia social prestadas por entidades de
Derecho público o privadas de carácter social, con el límite de los veinticinco años para las
actividades análogas de protección de la infancia y la juventud, y con los servicios de alimentación,
alojamiento o transporte accesorios de las anteriores. -/
def exentaAsistenciaSocial (d : DatosAsistenciaSocial) : Bool :=
  d.titularidad.cubierta &&
    ((d.clase.cubierta &&
        (match d.clase with
         | .proteccionDeLaInfanciaYDeLaJuventud =>
            !d.actividadAnalogicaDeLaLetraA || d.edadDelDestinatario < 25
         | _ => true)) ||
      (d.esAccesorioDeAlimentacionAlojamientoOTransporte && d.elPrincipalEstaComprendido))

/-- [LIVA 20.Uno.8] Predicado de exención de la asistencia social. -/
def ExentaAsistenciaSocial (d : DatosAsistenciaSocial) : Prop := exentaAsistenciaSocial d = true

instance (d : DatosAsistenciaSocial) : Decidable (ExentaAsistenciaSocial d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaAsistenciaSocial {} := by decide
example : ExentaAsistenciaSocial
    { titularidad := .privadaDeCaracterSocial, clase := .cooperacionParaElDesarrollo } := by decide
example : ¬ ExentaAsistenciaSocial { titularidad := .privadaDeOtroCaracter } := by decide
example : ¬ ExentaAsistenciaSocial { clase := .otra } := by decide
example : ExentaAsistenciaSocial
    { clase := .proteccionDeLaInfanciaYDeLaJuventud, actividadAnalogicaDeLaLetraA := true,
      edadDelDestinatario := 24 } := by decide
example : ¬ ExentaAsistenciaSocial
    { clase := .proteccionDeLaInfanciaYDeLaJuventud, actividadAnalogicaDeLaLetraA := true,
      edadDelDestinatario := 25 } := by decide
example : ExentaAsistenciaSocial
    { clase := .otra, esAccesorioDeAlimentacionAlojamientoOTransporte := true } := by decide
example : ¬ ExentaAsistenciaSocial
    { clase := .otra, esAccesorioDeAlimentacionAlojamientoOTransporte := true,
      elPrincipalEstaComprendido := false } := by decide

/-- [LIVA 20.Uno.8.a)] El límite de los veinticinco años deja fuera a quien ya los ha cumplido: la
actividad análoga deja de ser protección de la infancia y de la juventud. -/
theorem asistenciaSocial_limite_veinticincoAnios (d : DatosAsistenciaSocial)
    (ht : d.titularidad.cubierta = true)
    (hclase : d.clase = .proteccionDeLaInfanciaYDeLaJuventud)
    (ha : d.actividadAnalogicaDeLaLetraA = true) (hn : ¬ d.edadDelDestinatario < 25)
    (hacc : d.esAccesorioDeAlimentacionAlojamientoOTransporte = false) :
    ¬ ExentaAsistenciaSocial d := by
  unfold ExentaAsistenciaSocial exentaAsistenciaSocial
  rw [ht, hclase, ha, hacc]
  simp [hn]

/-- [LIVA 20.Uno.8] Los servicios de alimentación, alojamiento o transporte accesorios de una
prestación principal comprendida en las letras a) a l) están exentos aunque su clase no figure entre
ellas. -/
theorem asistenciaSocial_accesorio_exento (d : DatosAsistenciaSocial)
    (ht : d.titularidad.cubierta = true) (hclase : d.clase = .otra)
    (ha : d.esAccesorioDeAlimentacionAlojamientoOTransporte = true)
    (hp : d.elPrincipalEstaComprendido = true) :
    exentaAsistenciaSocial d = true := by
  unfold exentaAsistenciaSocial
  rw [ht, hclase, ha, hp]
  simp

/-! ## Número 9.º: educación -/

/-- [LIVA 20.Uno.9] Titularidad del prestador de la enseñanza: entidades de Derecho público y
entidades privadas autorizadas para el ejercicio de la actividad docente. -/
inductive TitularidadDocente where
  /-- Entidad de Derecho público. -/
  | entidadDeDerechoPublico
  /-- Entidad privada autorizada para el ejercicio de la actividad docente. -/
  | entidadPrivadaAutorizada
  /-- Entidad no autorizada. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.9] ¿La titularidad está cubierta? -/
def TitularidadDocente.cubierta : TitularidadDocente → Bool
  | .entidadDeDerechoPublico => true
  | .entidadPrivadaAutorizada => true
  | .otra => false

/-- [LIVA 20.Uno.9] Clase de operación educativa. -/
inductive ClaseEnsenanza where
  /-- Educación de la infancia y de la juventud. -/
  | educacionDeLaInfanciaYDeLaJuventud
  /-- Guarda y custodia de niños, incluida la atención en el comedor escolar y en las aulas en
  servicio de guardería fuera del horario escolar. -/
  | guardaYCustodiaDeNinos
  /-- Enseñanza escolar, universitaria y de postgraduados. -/
  | ensenanzaEscolarUniversitariaYDePostgraduados
  /-- Enseñanza de idiomas. -/
  | ensenanzaDeIdiomas
  /-- Formación y reciclaje profesional. -/
  | formacionYReciclajeProfesional
  /-- Prestación de servicios directamente relacionada con los servicios anteriores. -/
  | servicioDirectamenteRelacionado
  /-- Entrega de bienes directamente relacionada con los servicios anteriores. -/
  | entregaDeBienDirectamenteRelacionada
  /-- Servicios relativos a la práctica del deporte. -/
  | practicaDelDeporte
  /-- Alojamiento y alimentación prestados por Colegios Mayores o Menores y residencias de
  estudiantes. -/
  | alojamientoOAlimentacionDeColegioMayorOMenorOResidenciaDeEstudiantes
  /-- Enseñanza de escuela de conductores relativa a los permisos de conducción de las clases A y B y a
  los títulos, licencias o permisos de buques o aeronaves deportivos o de recreo. -/
  | escuelaDeConductoresDeVehiculos
  /-- Operación no comprendida en el precepto. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.9] ¿La clase es una de las enseñanzas enumeradas en el párrafo primero? -/
def ClaseEnsenanza.enunciada : ClaseEnsenanza → Bool
  | .educacionDeLaInfanciaYDeLaJuventud => true
  | .guardaYCustodiaDeNinos => true
  | .ensenanzaEscolarUniversitariaYDePostgraduados => true
  | .ensenanzaDeIdiomas => true
  | .formacionYReciclajeProfesional => true
  | _ => false

/-- [LIVA 20.Uno.9] ¿La clase es una de las que el párrafo segundo extiende (servicios y entregas de
bienes directamente relacionados)? -/
def ClaseEnsenanza.deLaExtension : ClaseEnsenanza → Bool
  | .servicioDirectamenteRelacionado => true
  | .entregaDeBienDirectamenteRelacionada => true
  | _ => false

/-- [LIVA 20.Uno.9] Datos de la operación educativa. -/
structure DatosEducacion where
  /-- Titularidad del prestador. -/
  titularidad : TitularidadDocente := .entidadDeDerechoPublico
  /-- Clase de operación. -/
  clase : ClaseEnsenanza := .ensenanzaEscolarUniversitariaYDePostgraduados
  /-- El servicio o la entrega directamente relacionados los realiza la misma empresa docente que
  presta los servicios educativos, con medios propios o ajenos. -/
  laMismaEmpresaDocente : Bool := true
  /-- El prestador es un centro docente. -/
  esCentroDocente : Bool := true
  /-- El prestador es una asociación de padres de alumnos vinculada a un centro docente. -/
  esAsociacionDePadresDeAlumnos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.9] Exentas las enseñanzas del párrafo primero prestadas por entidades de Derecho
público o entidades privadas autorizadas, los servicios y entregas de bienes directamente relacionados
del párrafo segundo y —si los presta el propio centro docente— los servicios de práctica del deporte;
quedan fuera el alojamiento y la alimentación de Colegios Mayores y residencias, las escuelas de
conductores de los permisos A y B y las entregas onerosas de bienes no relacionadas. La cláusula de
las asociaciones de padres de alumnos del párrafo tercero.a) se aplica según
`Criterios.deporteDeApaQuedaFueraDeLaExencion`. -/
def exentaEducacion (d : DatosEducacion) (c : Criterios := {}) : Bool :=
  d.titularidad.cubierta &&
    (d.clase.enunciada ||
      (d.clase.deLaExtension && d.laMismaEmpresaDocente &&
        !(d.clase = .entregaDeBienDirectamenteRelacionada && c.letraDSeImponeALaExtension)) ||
      (d.clase = .practicaDelDeporte && d.esCentroDocente &&
        !(c.deporteDeApaQuedaFueraDeLaExencion && d.esAsociacionDePadresDeAlumnos)))

/-- [LIVA 20.Uno.9] Predicado de exención de la educación. -/
def ExentaEducacion (d : DatosEducacion) (c : Criterios := {}) : Prop := exentaEducacion d c = true

instance (d : DatosEducacion) (c : Criterios) : Decidable (ExentaEducacion d c) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaEducacion {} := by decide
example : ExentaEducacion { clase := .ensenanzaDeIdiomas, titularidad := .entidadPrivadaAutorizada } := by
  decide
example : ¬ ExentaEducacion { titularidad := .otra } := by decide
example : ExentaEducacion { clase := .servicioDirectamenteRelacionado } := by decide
example : ¬ ExentaEducacion { clase := .servicioDirectamenteRelacionado, laMismaEmpresaDocente := false } := by
  decide
example : ExentaEducacion { clase := .entregaDeBienDirectamenteRelacionada } := by decide
example : ¬ ExentaEducacion { clase := .entregaDeBienDirectamenteRelacionada }
    { letraDSeImponeALaExtension := true } := by decide
example : ¬ ExentaEducacion
    { clase := .alojamientoOAlimentacionDeColegioMayorOMenorOResidenciaDeEstudiantes } := by decide
example : ¬ ExentaEducacion { clase := .escuelaDeConductoresDeVehiculos } := by decide
example : ¬ ExentaEducacion { clase := .practicaDelDeporte, esCentroDocente := false } := by decide
example : ¬ ExentaEducacion { clase := .practicaDelDeporte, esAsociacionDePadresDeAlumnos := true } := by
  decide
example : ¬ ExentaEducacion { clase := .practicaDelDeporte, esAsociacionDePadresDeAlumnos := true }
    { deporteDeApaQuedaFueraDeLaExencion := true } := by decide
example : ExentaEducacion { clase := .practicaDelDeporte, esAsociacionDePadresDeAlumnos := true }
    { deporteDeApaQuedaFueraDeLaExencion := false } := by decide

/-- [LIVA 20.Uno.9.a)] «En ningún caso, se entenderán comprendidos en esta letra los servicios
prestados por las Asociaciones de Padres de Alumnos vinculadas a los centros docentes»: el «en ningún
caso» recae sobre quedar comprendido en la letra a) —la exclusión de los servicios de práctica del
deporte de las empresas distintas de los centros docentes—, no sobre quedar exento. Si la asociación
no queda comprendida en la letra a), la exclusión no le alcanza y el servicio vuelve al párrafo
primero o a la extensión del párrafo segundo. Con la lectura adoptada
—`Criterios.deporteDeApaQuedaFueraDeLaExencion`— queda fuera de la exención; con la contraria, exento.
-/
theorem deporte_de_apa_no_exento (d : DatosEducacion) (c : Criterios)
    (ht : d.titularidad.cubierta = true) (hclase : d.clase = .practicaDelDeporte)
    (ha : d.esAsociacionDePadresDeAlumnos = true)
    (hc : c.deporteDeApaQuedaFueraDeLaExencion = true) :
    ¬ ExentaEducacion d c := by
  unfold ExentaEducacion exentaEducacion
  rw [ht, hclase, ha, hc]
  simp [ClaseEnsenanza.enunciada, ClaseEnsenanza.deLaExtension]

/-- [LIVA 20.Uno.9.a)] La práctica del deporte prestada por el propio centro docente no queda fuera por
la letra a), que solo excluye a las empresas distintas de los centros docentes, ni por la cláusula de
las asociaciones de padres de alumnos: vale con cualquier lectura de
`Criterios.deporteDeApaQuedaFueraDeLaExencion`. -/
theorem deporte_del_centro_docente_exento (d : DatosEducacion) (c : Criterios)
    (ht : d.titularidad.cubierta = true) (hclase : d.clase = .practicaDelDeporte)
    (hc : d.esCentroDocente = true) (ha : d.esAsociacionDePadresDeAlumnos = false) :
    exentaEducacion d c = true := by
  unfold exentaEducacion
  rw [ht, hclase, hc, ha]
  simp [ClaseEnsenanza.enunciada, ClaseEnsenanza.deLaExtension]

/-- [LIVA 20.Uno.9.d)] Con la letra d) imponiéndose a la extensión, la entrega onerosa de bienes
directamente relacionados deja de estar exenta; con la lectura adoptada por defecto, sigue exenta. -/
theorem la_letra_d_decide_la_entrega (d : DatosEducacion) (ht : d.titularidad.cubierta = true)
    (hclase : d.clase = .entregaDeBienDirectamenteRelacionada)
    (hm : d.laMismaEmpresaDocente = true) :
    exentaEducacion d = true ∧
      exentaEducacion d { letraDSeImponeALaExtension := true } = false := by
  unfold exentaEducacion
  rw [ht, hclase, hm]
  simp [ClaseEnsenanza.enunciada, ClaseEnsenanza.deLaExtension]

/-! ## Número 10.º: clases a título particular -/

/-- [LIVA 20.Uno.10] Datos de las clases a título particular. -/
structure DatosClasesParticulares where
  /-- Las presta una persona física. -/
  prestadaPorPersonaFisica : Bool := true
  /-- La materia está incluida en los planes de estudios de cualquier nivel o grado del sistema
  educativo. -/
  materiaIncluidaEnLosPlanesDeEstudios : Bool := true
  /-- Para realizarlas es necesario darse de alta en las tarifas de actividades empresariales o
  artísticas del Impuesto sobre Actividades Económicas. -/
  exigeAltaEnLasTarifasDelIAE : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.10] Exentas las clases a título particular prestadas por personas físicas sobre
materias incluidas en los planes de estudios; no lo están las que exigen alta en las tarifas de
actividades empresariales o artísticas del Impuesto sobre Actividades Económicas. -/
def exentaClasesParticulares (d : DatosClasesParticulares) : Bool :=
  d.prestadaPorPersonaFisica && d.materiaIncluidaEnLosPlanesDeEstudios &&
    !d.exigeAltaEnLasTarifasDelIAE

/-- [LIVA 20.Uno.10] Predicado de exención de las clases a título particular. -/
def ExentaClasesParticulares (d : DatosClasesParticulares) : Prop :=
  exentaClasesParticulares d = true

instance (d : DatosClasesParticulares) : Decidable (ExentaClasesParticulares d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaClasesParticulares {} := by decide
example : ¬ ExentaClasesParticulares { prestadaPorPersonaFisica := false } := by decide
example : ¬ ExentaClasesParticulares { materiaIncluidaEnLosPlanesDeEstudios := false } := by decide
example : ¬ ExentaClasesParticulares { exigeAltaEnLasTarifasDelIAE := true } := by decide

/-- [LIVA 20.Uno.10] El alta en las tarifas del Impuesto sobre Actividades Económicas convierte la
clase en empresarial y la deja fuera de la exención. -/
theorem clasesParticulares_con_alta_en_iae_no_exentas (d : DatosClasesParticulares)
    (h : d.exigeAltaEnLasTarifasDelIAE = true) : ¬ ExentaClasesParticulares d := by
  unfold ExentaClasesParticulares exentaClasesParticulares
  rw [h]
  simp

/-! ## Número 11.º: cesiones de personal de entidades religiosas -/

/-- [LIVA 20.Uno.11] Finalidad de la cesión de personal de una entidad religiosa. -/
inductive FinalidadCesionDePersonal where
  /-- Letra a): hospitalización, asistencia sanitaria y demás servicios directamente relacionados. -/
  | hospitalizacionYAsistenciaSanitaria
  /-- Letra b): asistencia social comprendida en el número 8.º de este apartado. -/
  | asistenciaSocialDelNumeroOcho
  /-- Letra c): educación, enseñanza, formación y reciclaje profesional. -/
  | educacionEnsenanzaYFormacion
  /-- Cualquier otra finalidad. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.11] ¿La finalidad está comprendida en las letras a) a c)? -/
def FinalidadCesionDePersonal.cubierta : FinalidadCesionDePersonal → Bool
  | .hospitalizacionYAsistenciaSanitaria => true
  | .asistenciaSocialDelNumeroOcho => true
  | .educacionEnsenanzaYFormacion => true
  | .otra => false

/-- [LIVA 20.Uno.11] Datos de la cesión de personal por una entidad religiosa. -/
structure DatosCesionDePersonal where
  /-- La entidad está inscrita en el Registro correspondiente del Ministerio de Justicia. -/
  inscritaEnElRegistroDelMinisterioDeJusticia : Bool := true
  /-- La cesión se realiza en cumplimiento de los fines de la entidad. -/
  realizadaEnCumplimientoDeSusFines : Bool := true
  /-- Finalidad de la cesión. -/
  finalidad : FinalidadCesionDePersonal := .asistenciaSocialDelNumeroOcho
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.11] Exentas las cesiones de personal realizadas en cumplimiento de sus fines por
entidades religiosas inscritas en el Registro del Ministerio de Justicia, para la hospitalización y
asistencia sanitaria, la asistencia social del número 8.º y la educación, enseñanza, formación y
reciclaje profesional. -/
def exentaCesionDePersonal (d : DatosCesionDePersonal) : Bool :=
  d.inscritaEnElRegistroDelMinisterioDeJusticia && d.realizadaEnCumplimientoDeSusFines &&
    d.finalidad.cubierta

/-- [LIVA 20.Uno.11] Predicado de exención de las cesiones de personal de entidades religiosas. -/
def ExentaCesionDePersonal (d : DatosCesionDePersonal) : Prop := exentaCesionDePersonal d = true

instance (d : DatosCesionDePersonal) : Decidable (ExentaCesionDePersonal d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaCesionDePersonal {} := by decide
example : ExentaCesionDePersonal { finalidad := .educacionEnsenanzaYFormacion } := by decide
example : ¬ ExentaCesionDePersonal { finalidad := .otra } := by decide
example : ¬ ExentaCesionDePersonal { inscritaEnElRegistroDelMinisterioDeJusticia := false } := by
  decide
example : ¬ ExentaCesionDePersonal { realizadaEnCumplimientoDeSusFines := false } := by decide

/-- [LIVA 20.Uno.11] Una entidad religiosa no inscrita en el Registro no está exenta, aunque ceda
personal para la asistencia social del número 8.º. -/
theorem cesion_sin_inscripcion_no_exenta (d : DatosCesionDePersonal)
    (h : d.inscritaEnElRegistroDelMinisterioDeJusticia = false) : ¬ ExentaCesionDePersonal d := by
  unfold ExentaCesionDePersonal exentaCesionDePersonal
  rw [h]
  simp

/-! ## Número 12.º: entidades sin finalidad lucrativa -/

/-- [LIVA 20.Uno.12] Objetivos de la entidad sin finalidad lucrativa. -/
inductive ObjetivoDeLaEntidad where
  /-- Objetivos de naturaleza política. -/
  | politico
  /-- Objetivos de naturaleza sindical. -/
  | sindical
  /-- Objetivos de naturaleza religiosa. -/
  | religioso
  /-- Objetivos de naturaleza patriótica. -/
  | patriotico
  /-- Objetivos de naturaleza filantrópica. -/
  | filantropico
  /-- Objetivos de naturaleza cívica. -/
  | civico
  /-- Objetivos de otra naturaleza. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.12] ¿El objetivo está comprendido en el precepto? -/
def ObjetivoDeLaEntidad.cubierto : ObjetivoDeLaEntidad → Bool
  | .politico => true
  | .sindical => true
  | .religioso => true
  | .patriotico => true
  | .filantropico => true
  | .civico => true
  | .otro => false

/-- [LIVA 20.Uno.12] Datos de los servicios prestados a sus miembros por una entidad sin finalidad
lucrativa legalmente reconocida. -/
structure DatosEntidadSinFinalidadLucrativa where
  /-- La entidad está legalmente reconocida. -/
  legalmenteReconocida : Bool := true
  /-- Carece de finalidad lucrativa. -/
  sinFinalidadLucrativa : Bool := true
  /-- Objetivo de la entidad. -/
  objetivo : ObjetivoDeLaEntidad := .sindical
  /-- Las operaciones se realizan para la consecución de sus finalidades específicas y directamente a
  sus miembros (Colegios profesionales, Cámaras Oficiales, organizaciones patronales y federaciones). -/
  paraSusFinalidadesEspecificasYASusMiembros : Bool := true
  /-- Percibe de los beneficiarios contraprestación distinta de las cotizaciones fijadas en sus
  estatutos. -/
  contraprestacionDistintaDeLasCotizacionesEstatutarias : Bool := false
  /-- La exención es susceptible de producir distorsiones de la competencia. -/
  susceptibleDeProducirDistorsionesDeCompetencia : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.12] Exentas las prestaciones de servicios y entregas de bienes accesorias realizadas
directamente a sus miembros por entidades legalmente reconocidas sin finalidad lucrativa, con fines
políticos, sindicales, religiosos, patrióticos, filantrópicos o cívicos, para sus finalidades
específicas y sin contraprestación distinta de las cotizaciones estatutarias, siempre que la exención
no sea susceptible de producir distorsiones de la competencia. -/
def exentaEntidadSinFinalidadLucrativa (d : DatosEntidadSinFinalidadLucrativa) : Bool :=
  d.legalmenteReconocida && d.sinFinalidadLucrativa && d.objetivo.cubierto &&
    d.paraSusFinalidadesEspecificasYASusMiembros &&
    !d.contraprestacionDistintaDeLasCotizacionesEstatutarias &&
    !d.susceptibleDeProducirDistorsionesDeCompetencia

/-- [LIVA 20.Uno.12] Predicado de exención de los servicios de entidades sin finalidad lucrativa. -/
def ExentaEntidadSinFinalidadLucrativa (d : DatosEntidadSinFinalidadLucrativa) : Prop :=
  exentaEntidadSinFinalidadLucrativa d = true

instance (d : DatosEntidadSinFinalidadLucrativa) :
    Decidable (ExentaEntidadSinFinalidadLucrativa d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaEntidadSinFinalidadLucrativa {} := by decide
example : ExentaEntidadSinFinalidadLucrativa { objetivo := .religioso } := by decide
example : ¬ ExentaEntidadSinFinalidadLucrativa { objetivo := .otro } := by decide
example : ¬ ExentaEntidadSinFinalidadLucrativa { sinFinalidadLucrativa := false } := by decide
example : ¬ ExentaEntidadSinFinalidadLucrativa
    { contraprestacionDistintaDeLasCotizacionesEstatutarias := true } := by decide
example : ¬ ExentaEntidadSinFinalidadLucrativa
    { susceptibleDeProducirDistorsionesDeCompetencia := true } := by decide

/-- [LIVA 20.Uno.12] La exención decae si es susceptible de producir distorsiones de la competencia,
aunque la entidad cumpla todos los demás requisitos. -/
theorem entidad_sin_lucro_con_distorsion_no_exenta (d : DatosEntidadSinFinalidadLucrativa)
    (h : d.susceptibleDeProducirDistorsionesDeCompetencia = true) :
    ¬ ExentaEntidadSinFinalidadLucrativa d := by
  unfold ExentaEntidadSinFinalidadLucrativa exentaEntidadSinFinalidadLucrativa
  rw [h]
  simp

/-! ## Número 13.º: servicios deportivos -/

/-- [LIVA 20.Uno.13] Prestadores de los servicios deportivos a personas físicas. -/
inductive PrestadorDeportivo where
  /-- Letra a): entidad de derecho público. -/
  | entidadDeDerechoPublico
  /-- Letra b): federación deportiva. -/
  | federacionDeportiva
  /-- Letra c): Comité Olímpico Español. -/
  | comiteOlimpicoEspanol
  /-- Letra d): Comité Paralímpico Español. -/
  | comiteParalimpicoEspanol
  /-- Letra e): entidad o establecimiento deportivo privado de carácter social. -/
  | entidadDeportivaPrivadaDeCaracterSocial
  /-- Cualquier otro prestador. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.13] ¿El prestador está comprendido en las letras a) a e)? -/
def PrestadorDeportivo.cubierto : PrestadorDeportivo → Bool
  | .entidadDeDerechoPublico => true
  | .federacionDeportiva => true
  | .comiteOlimpicoEspanol => true
  | .comiteParalimpicoEspanol => true
  | .entidadDeportivaPrivadaDeCaracterSocial => true
  | .otro => false

/-- [LIVA 20.Uno.13] Datos del servicio deportivo. -/
structure DatosServicioDeportivo where
  /-- Prestador del servicio. -/
  prestador : PrestadorDeportivo := .federacionDeportiva
  /-- El destinatario es una persona física que practica el deporte o la educación física. -/
  destinatarioPersonaFisicaQuePractica : Bool := true
  /-- El servicio está directamente relacionado con dicha práctica. -/
  directamenteRelacionadoConLaPractica : Bool := true
  /-- El servicio es un espectáculo deportivo. -/
  esEspectaculoDeportivo : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.13] Exentos los servicios prestados a personas físicas que practiquen el deporte o la
educación física, directamente relacionados con dicha práctica, por las entidades de derecho público,
las federaciones deportivas, el Comité Olímpico Español, el Comité Paralímpico Español y las entidades
o establecimientos deportivos privados de carácter social; la exención no alcanza a los espectáculos
deportivos. -/
def exentaServicioDeportivo (d : DatosServicioDeportivo) : Bool :=
  d.prestador.cubierto && d.destinatarioPersonaFisicaQuePractica &&
    d.directamenteRelacionadoConLaPractica && !d.esEspectaculoDeportivo

/-- [LIVA 20.Uno.13] Predicado de exención de los servicios deportivos. -/
def ExentaServicioDeportivo (d : DatosServicioDeportivo) : Prop := exentaServicioDeportivo d = true

instance (d : DatosServicioDeportivo) : Decidable (ExentaServicioDeportivo d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaServicioDeportivo {} := by decide
example : ExentaServicioDeportivo { prestador := .comiteParalimpicoEspanol } := by decide
example : ¬ ExentaServicioDeportivo { prestador := .otro } := by decide
example : ¬ ExentaServicioDeportivo { esEspectaculoDeportivo := true } := by decide
example : ¬ ExentaServicioDeportivo { destinatarioPersonaFisicaQuePractica := false } := by decide
example : ¬ ExentaServicioDeportivo { directamenteRelacionadoConLaPractica := false } := by decide

/-- [LIVA 20.Uno.13] El espectáculo deportivo no está exento aunque lo organice una federación
deportiva. -/
theorem espectaculoDeportivo_no_exento (d : DatosServicioDeportivo)
    (h : d.esEspectaculoDeportivo = true) : ¬ ExentaServicioDeportivo d := by
  unfold ExentaServicioDeportivo exentaServicioDeportivo
  rw [h]
  simp

/-- [LIVA 20.Uno.13] La exención alcanza a los cinco prestadores del precepto y a ningún otro. -/
theorem prestadores_deportivos_cubiertos (p : PrestadorDeportivo) :
    p.cubierto = true ↔ p ≠ .otro := by
  cases p <;> simp [PrestadorDeportivo.cubierto]

/-! ## Número 14.º: actividades culturales -/

/-- [LIVA 20.Uno.14] Titularidad del prestador de la actividad cultural. -/
inductive TitularidadCultural where
  /-- Entidad de Derecho público. -/
  | entidadDeDerechoPublico
  /-- Entidad o establecimiento cultural privado de carácter social. -/
  | privadaDeCaracterSocial
  /-- Entidad o establecimiento privado de otro carácter. -/
  | privadaDeOtroCaracter
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.14] ¿La titularidad está cubierta? -/
def TitularidadCultural.cubierta : TitularidadCultural → Bool
  | .entidadDeDerechoPublico => true
  | .privadaDeCaracterSocial => true
  | .privadaDeOtroCaracter => false

/-- [LIVA 20.Uno.14] Actividades culturales de las letras a) a d). -/
inductive ClaseActividadCultural where
  /-- Letra a): las propias de bibliotecas, archivos y centros de documentación. -/
  | propiasDeBibliotecasArchivosYCentrosDeDocumentacion
  /-- Letra b): visitas a museos, galerías de arte, pinacotecas, monumentos, lugares históricos,
  jardines botánicos, parques zoológicos y espacios naturales protegidos. -/
  | visitasAMuseosYEspaciosNaturalesProtegidos
  /-- Letra c): representaciones teatrales, musicales, coreográficas, audiovisuales y
  cinematográficas. -/
  | representacionesTeatralesMusicalesYCoreograficas
  /-- Letra d): organización de exposiciones y manifestaciones similares. -/
  | organizacionDeExposicionesYManifestacionesSimilares
  /-- Actividad no comprendida en las letras a) a d). -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.14] ¿La actividad está comprendida en las letras a) a d)? -/
def ClaseActividadCultural.cubierta : ClaseActividadCultural → Bool
  | .otra => false
  | _ => true

/-- [LIVA 20.Uno.14] Datos de la actividad cultural. -/
structure DatosActividadCultural where
  /-- Titularidad del prestador. -/
  titularidad : TitularidadCultural := .entidadDeDerechoPublico
  /-- Clase de actividad. -/
  clase : ClaseActividadCultural := .propiasDeBibliotecasArchivosYCentrosDeDocumentacion
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.14] Exentas las cuatro actividades culturales de las letras a) a d) prestadas por
entidades de Derecho público o por entidades o establecimientos culturales privados de carácter
social. -/
def exentaActividadCultural (d : DatosActividadCultural) : Bool :=
  d.titularidad.cubierta && d.clase.cubierta

/-- [LIVA 20.Uno.14] Predicado de exención de las actividades culturales. -/
def ExentaActividadCultural (d : DatosActividadCultural) : Prop := exentaActividadCultural d = true

instance (d : DatosActividadCultural) : Decidable (ExentaActividadCultural d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaActividadCultural {} := by decide
example : ExentaActividadCultural
    { titularidad := .privadaDeCaracterSocial, clase := .organizacionDeExposicionesYManifestacionesSimilares } := by
  decide
example : ¬ ExentaActividadCultural { titularidad := .privadaDeOtroCaracter } := by decide
example : ¬ ExentaActividadCultural { clase := .otra } := by decide

/-- [LIVA 20.Uno.14] Una entidad cultural privada sin carácter social no está exenta, aunque su
actividad sea una de las cuatro de las letras a) a d). -/
theorem cultura_privada_sin_caracter_social_no_exenta (d : DatosActividadCultural)
    (h : d.titularidad = .privadaDeOtroCaracter) : ¬ ExentaActividadCultural d := by
  unfold ExentaActividadCultural exentaActividadCultural
  rw [h]
  simp [TitularidadCultural.cubierta]

/-! ## Número 15.º: transporte de enfermos o heridos -/

/-- [LIVA 20.Uno.15] Datos del transporte de enfermos o heridos. -/
structure DatosTransporteDeEnfermos where
  /-- El transporte se realiza en ambulancia o en vehículo especialmente adaptado. -/
  enAmbulanciaOVehiculoEspecialmenteAdaptado : Bool := true
  /-- El transporte es de enfermos o heridos. -/
  transportaEnfermosOHeridos : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.15] Exento el transporte de enfermos o heridos en ambulancias o vehículos
especialmente adaptados para ello. -/
def exentaTransporteDeEnfermos (d : DatosTransporteDeEnfermos) : Bool :=
  d.enAmbulanciaOVehiculoEspecialmenteAdaptado && d.transportaEnfermosOHeridos

/-- [LIVA 20.Uno.15] Predicado de exención del transporte de enfermos o heridos. -/
def ExentaTransporteDeEnfermos (d : DatosTransporteDeEnfermos) : Prop :=
  exentaTransporteDeEnfermos d = true

instance (d : DatosTransporteDeEnfermos) : Decidable (ExentaTransporteDeEnfermos d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaTransporteDeEnfermos {} := by decide
example : ¬ ExentaTransporteDeEnfermos { enAmbulanciaOVehiculoEspecialmenteAdaptado := false } := by
  decide
example : ¬ ExentaTransporteDeEnfermos { transportaEnfermosOHeridos := false } := by decide

/-- [LIVA 20.Uno.15] Un transporte de viajeros en un vehículo no adaptado no está exento. -/
theorem transporte_no_adaptado_no_exento (d : DatosTransporteDeEnfermos)
    (h : d.enAmbulanciaOVehiculoEspecialmenteAdaptado = false) :
    ¬ ExentaTransporteDeEnfermos d := by
  unfold ExentaTransporteDeEnfermos exentaTransporteDeEnfermos
  rw [h]
  simp

/-! ## Número 16.º: seguros -/

/-- [LIVA 20.Uno.16] Clase de operación de seguro. -/
inductive ClaseOperacionDeSeguro where
  /-- Operación de seguro. -/
  | seguro
  /-- Operación de reaseguro. -/
  | reaseguro
  /-- Operación de capitalización. -/
  | capitalizacion
  /-- Modalidad de previsión comprendida dentro de las operaciones de seguro. -/
  | modalidadDePrevision
  /-- Servicio de mediación, incluida la captación de clientes, para la celebración del contrato entre
  las partes intervinientes. -/
  | mediacion
  /-- Operación no comprendida en el número. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.16] ¿La clase de operación está exenta? -/
def ClaseOperacionDeSeguro.cubierta : ClaseOperacionDeSeguro → Bool
  | .seguro => true
  | .reaseguro => true
  | .capitalizacion => true
  | .modalidadDePrevision => true
  | .mediacion => true
  | .otra => false

/-- [LIVA 20.Uno.16] Datos de la operación de seguro. -/
structure DatosOperacionDeSeguro where
  /-- Clase de operación. -/
  clase : ClaseOperacionDeSeguro := .seguro
  /-- El empresario o profesional que presta el servicio de mediación es empresario o profesional; el
  precepto lo declara indiferente. -/
  elMediadorEsEmpresarioOProfesional : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.16] Exentas las operaciones de seguro, reaseguro y capitalización, las modalidades de
previsión comprendidas en ellas y los servicios de mediación para la celebración del contrato, con
independencia de la condición del empresario o profesional que los preste. -/
def exentaOperacionDeSeguro (d : DatosOperacionDeSeguro) : Bool := d.clase.cubierta

/-- [LIVA 20.Uno.16] Predicado de exención de las operaciones de seguro. -/
def ExentaOperacionDeSeguro (d : DatosOperacionDeSeguro) : Prop := exentaOperacionDeSeguro d = true

instance (d : DatosOperacionDeSeguro) : Decidable (ExentaOperacionDeSeguro d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaOperacionDeSeguro {} := by decide
example : ExentaOperacionDeSeguro { clase := .reaseguro } := by decide
example : ExentaOperacionDeSeguro { clase := .mediacion } := by decide
example : ExentaOperacionDeSeguro { clase := .modalidadDePrevision } := by decide
example : ¬ ExentaOperacionDeSeguro { clase := .otra } := by decide

/-- [LIVA 20.Uno.16] El servicio de mediación está exento con independencia de la condición del
empresario o profesional que lo preste. -/
theorem mediacion_independienteDeLaCondicionDelMediador (d : DatosOperacionDeSeguro) :
    exentaOperacionDeSeguro { d with clase := .mediacion, elMediadorEsEmpresarioOProfesional := true } =
      exentaOperacionDeSeguro { d with clase := .mediacion, elMediadorEsEmpresarioOProfesional := false } :=
  rfl

/-- [LIVA 20.Uno.16] Las operaciones de seguro, reaseguro y capitalización están exentas; una operación
financiera que no sea de seguro no lo está por este número. -/
theorem seguro_reaseguro_capitalizacion_exentos :
    ClaseOperacionDeSeguro.seguro.cubierta = true ∧
      ClaseOperacionDeSeguro.reaseguro.cubierta = true ∧
        ClaseOperacionDeSeguro.capitalizacion.cubierta = true ∧
          ClaseOperacionDeSeguro.otra.cubierta = false := by decide

/-! ## Número 17.º: sellos de Correos y efectos timbrados -/

/-- [LIVA 20.Uno.17] Datos de la entrega de sellos de Correos y efectos timbrados. -/
structure DatosSellosYEfectosTimbrados where
  /-- Los sellos o efectos timbrados son de curso legal en España. -/
  cursoLegalEnEspana : Bool := true
  /-- Importe de la entrega, en céntimos. -/
  importe : Centimos := euros 1
  /-- Valor facial de los sellos o efectos, en céntimos. -/
  valorFacial : Centimos := euros 1
  /-- Servicio de expedición de los referidos bienes prestado en nombre y por cuenta de terceros. -/
  esServicioDeExpedicionPorCuentaDeTerceros : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.17] Exentas las entregas de sellos de Correos y efectos timbrados de curso legal en
España por importe no superior a su valor facial; la exención no se extiende a los servicios de
expedición prestados en nombre y por cuenta de terceros. -/
def exentaSellosYEfectosTimbrados (d : DatosSellosYEfectosTimbrados) : Bool :=
  d.cursoLegalEnEspana && d.importe ≤ d.valorFacial && !d.esServicioDeExpedicionPorCuentaDeTerceros

/-- [LIVA 20.Uno.17] Predicado de exención de las entregas de sellos y efectos timbrados. -/
def ExentaSellosYEfectosTimbrados (d : DatosSellosYEfectosTimbrados) : Prop :=
  exentaSellosYEfectosTimbrados d = true

instance (d : DatosSellosYEfectosTimbrados) : Decidable (ExentaSellosYEfectosTimbrados d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaSellosYEfectosTimbrados {} := by decide
example : ExentaSellosYEfectosTimbrados { importe := euros 1, valorFacial := euros 1 } := by decide
example : ExentaSellosYEfectosTimbrados { importe := euros 1, valorFacial := euros 2 } := by decide
example : ¬ ExentaSellosYEfectosTimbrados { importe := euros 2, valorFacial := euros 1 } := by decide
example : ¬ ExentaSellosYEfectosTimbrados { cursoLegalEnEspana := false } := by decide
example : ¬ ExentaSellosYEfectosTimbrados { esServicioDeExpedicionPorCuentaDeTerceros := true } := by
  decide

/-- [LIVA 20.Uno.17] La entrega por importe superior al valor facial no está exenta: el precepto exige
que el importe no sea superior al valor facial. -/
theorem sellos_por_encima_del_valor_facial_no_exentos (d : DatosSellosYEfectosTimbrados)
    (h : d.valorFacial < d.importe) : ¬ ExentaSellosYEfectosTimbrados d := by
  unfold ExentaSellosYEfectosTimbrados exentaSellosYEfectosTimbrados
  simp [Nat.not_le.mpr h]

/-- [LIVA 20.Uno.17] El servicio de expedición por cuenta de terceros no está exento aunque el importe
no supere el valor facial. -/
theorem expedicion_por_cuenta_de_terceros_no_exenta (d : DatosSellosYEfectosTimbrados)
    (h : d.esServicioDeExpedicionPorCuentaDeTerceros = true) : ¬ ExentaSellosYEfectosTimbrados d := by
  unfold ExentaSellosYEfectosTimbrados exentaSellosYEfectosTimbrados
  rw [h]
  simp

/-! ## Número 18.º: operaciones financieras -/

/-- [LIVA 20.Uno.18] Letras del número 18.º: las catorce clases de operaciones financieras exentas. -/
inductive LetraFinanciera where
  /-- Letra a): depósitos en efectivo en sus diversas formas y operaciones relacionadas. -/
  | a
  /-- Letra b): transmisión de depósitos en efectivo. -/
  | b
  /-- Letra c): concesión de créditos y préstamos en dinero. -/
  | c
  /-- Letra d): demás operaciones, incluida la gestión, relativas a préstamos o créditos efectuadas
  por quienes los concedieron. -/
  | d
  /-- Letra e): transmisión de préstamos o créditos. -/
  | e
  /-- Letra f): fianzas, avales, cauciones y demás garantías, y créditos documentarios. -/
  | f
  /-- Letra g): transmisión de garantías. -/
  | g
  /-- Letra h): operaciones relativas a transferencias, giros, cheques, libranzas, pagarés, letras de
  cambio, tarjetas de pago o de crédito y otras órdenes de pago. -/
  | h
  /-- Letra i): transmisión de los efectos y órdenes de pago de la letra anterior. -/
  | i
  /-- Letra j): compra, venta o cambio y servicios análogos sobre divisas, billetes de banco y
  monedas que sean medios legales de pago. -/
  | j
  /-- Letra k): servicios y operaciones, exceptuados el depósito y la gestión, relativos a acciones,
  participaciones, obligaciones y demás valores. -/
  | k
  /-- Letra l): transmisión de los valores de la letra anterior y servicios relacionados. -/
  | l
  /-- Letra m): mediación en las operaciones exentas de las letras anteriores y en las de igual
  naturaleza no realizadas en el ejercicio de actividades empresariales o profesionales. -/
  | m
  /-- Letra n): gestión y depósito de instituciones de inversión colectiva y demás entidades
  enumeradas. -/
  | n
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.18.n)] Instituciones cuyos servicios de gestión y depósito están exentos. -/
inductive InstitucionDeInversionColectiva where
  /-- Institución de inversión colectiva. -/
  | institucionDeInversionColectiva
  /-- Entidad de capital-riesgo gestionada por sociedad gestora autorizada y registrada en los
  Registros especiales administrativos. -/
  | entidadDeCapitalRiesgoGestionadaPorSociedadAutorizadaYRegistrada
  /-- Fondo de pensiones. -/
  | fondoDePensiones
  /-- Fondo de Regulación del Mercado Hipotecario. -/
  | fondoDeRegulacionDelMercadoHipotecario
  /-- Fondo de Titulización de Activos. -/
  | fondoDeTitulizacionDeActivos
  /-- Colectivo de jubilación. -/
  | colectivoDeJubilacion
  /-- Cualquier otra institución. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.18.n)] ¿La institución está comprendida en la letra n)? -/
def InstitucionDeInversionColectiva.cubierta : InstitucionDeInversionColectiva → Bool
  | .otra => false
  | _ => true

/-- [LIVA 20.Uno.18] Datos de la operación financiera. -/
structure DatosOperacionFinanciera where
  /-- Letra del número 18.º a la que responde la operación. -/
  letra : LetraFinanciera := .c
  /-- Letras a), h) e i): servicio de gestión de cobro de créditos, letras de cambio, recibos y otros
  documentos. -/
  esGestionDeCobro : Bool := false
  /-- Letra a): abono en cuenta de cheques o talones, que no se considera gestión de cobro. -/
  esAbonoEnCuentaDeChequesOTalones : Bool := false
  /-- Letras a), h) e i): servicios prestados al cedente en el marco de los contratos de «factoring». -/
  esServicioAlCedenteEnFactoring : Bool := false
  /-- Letras a), h) e i): anticipo de fondos en el contrato de «factoring», que sí está exento. -/
  esAnticipoDeFondosEnFactoring : Bool := false
  /-- Letra i): cesión de efectos en comisión de cobranza. -/
  esCesionDeEfectosEnComisionDeCobranza : Bool := false
  /-- Letra d): servicios prestados a los demás prestamistas en los préstamos sindicados. -/
  esServicioAOtrosPrestamistasEnPrestamoSindicado : Bool := false
  /-- Letra d): operación de permuta financiera, exenta en todo caso. -/
  esPermutaFinanciera : Bool := false
  /-- Letra f): gestión de garantías realizada por terceros; la de quienes concedieron el préstamo o
  la garantía está exenta. -/
  esGestionDeGarantiaRealizadaPorTercero : Bool := false
  /-- Letra k): la operación es depósito o gestión de los valores. -/
  esDepositoOGestionDeValores : Bool := false
  /-- Letra k).a´): valores representativos de mercaderías. -/
  valoraMercaderias : Bool := false
  /-- Letra k).b´): valores cuya posesión asegura de hecho o de derecho la propiedad, el uso o el
  disfrute exclusivo de un inmueble. -/
  aseguraElUsoODisfruteExclusivoDeUnInmueble : Bool := false
  /-- Letra k).c´): valores no admitidos a negociación en un mercado secundario oficial con cuya
  transmisión se pretendió eludir el impuesto. -/
  sePretendioEludirElImpuestoConValoresNoAdmitidos : Bool := false
  /-- Letra j): la operación recae sobre divisas, billetes de banco o monedas que son medios legales de
  pago. -/
  esDivisaBilleteOMonedaMedioLegalDePago : Bool := true
  /-- Letra j): moneda o billete de colección. -/
  esMonedaOBilleteDeColeccion : Bool := false
  /-- Letra j): pieza de oro, plata o platino. -/
  esPiezaDeOroPlataOPlatino : Bool := false
  /-- Letra j): moneda de colección entregada por su emisor por importe no superior a su valor facial. -/
  esMonedaDeColeccionEntregadaPorSuEmisorNoSuperiorAlValorFacial : Bool := false
  /-- Letra j): moneda de oro que tiene la consideración de oro de inversión del art. 140.2. -/
  esOroDeInversionDelArticulo140Dos : Bool := false
  /-- Letra m): mediación en una operación exenta de las letras anteriores o en una operación de igual
  naturaleza no realizada en el ejercicio de actividades empresariales o profesionales. -/
  mediaEnOperacionExentaODeIgualNaturalezaNoEmpresarial : Bool := true
  /-- Letra m): mediación en la transmisión o colocación en el mercado de depósitos, préstamos o
  valores por cuenta de las entidades emisoras, de los titulares o de otros intermediarios. -/
  esMediacionEnLaColocacionPorCuentaDeEmisoraTitularOIntermediario : Bool := false
  /-- Letra n): institución cuyos servicios de gestión y depósito se prestan. -/
  institucion : InstitucionDeInversionColectiva := .fondoDePensiones
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.18] Servicios de gestión de cobro y de «factoring» al cedente que las letras a), h) e
i) dejan fuera de la exención, salvo el abono en cuenta de cheques o talones (letra a) y el anticipo
de fondos (todas). -/
def DatosOperacionFinanciera.gestionDeCobroOFactoringExcluidos
    (d : DatosOperacionFinanciera) : Bool :=
  (d.esGestionDeCobro && !d.esAbonoEnCuentaDeChequesOTalones) ||
    (d.esServicioAlCedenteEnFactoring && !d.esAnticipoDeFondosEnFactoring)

/-- [LIVA 20.Uno.18] Exención de cada letra del número 18.º con sus excepciones. -/
def LetraFinanciera.exentaCon (letra : LetraFinanciera) (d : DatosOperacionFinanciera) : Bool :=
  match letra with
  | .a => !d.gestionDeCobroOFactoringExcluidos
  | .b => true
  | .c => true
  | .d => d.esPermutaFinanciera || !d.esServicioAOtrosPrestamistasEnPrestamoSindicado
  | .e => true
  | .f => !d.esGestionDeGarantiaRealizadaPorTercero
  | .g => true
  | .h => !d.gestionDeCobroOFactoringExcluidos
  | .i => !d.gestionDeCobroOFactoringExcluidos && !d.esCesionDeEfectosEnComisionDeCobranza
  | .j => !d.esOroDeInversionDelArticulo140Dos &&
      (d.esMonedaDeColeccionEntregadaPorSuEmisorNoSuperiorAlValorFacial ||
        (d.esDivisaBilleteOMonedaMedioLegalDePago && !d.esMonedaOBilleteDeColeccion &&
          !d.esPiezaDeOroPlataOPlatino))
  | .k => !d.esDepositoOGestionDeValores && !d.valoraMercaderias &&
      !d.aseguraElUsoODisfruteExclusivoDeUnInmueble &&
        !d.sePretendioEludirElImpuestoConValoresNoAdmitidos
  | .l => !d.valoraMercaderias && !d.aseguraElUsoODisfruteExclusivoDeUnInmueble &&
      !d.sePretendioEludirElImpuestoConValoresNoAdmitidos
  | .m => d.mediaEnOperacionExentaODeIgualNaturalezaNoEmpresarial ||
      d.esMediacionEnLaColocacionPorCuentaDeEmisoraTitularOIntermediario
  | .n => d.institucion.cubierta

/-- [LIVA 20.Uno.18] Exenta la operación financiera cuando lo está por la letra del precepto a la que
responde. -/
def exentaOperacionFinanciera (d : DatosOperacionFinanciera) : Bool := d.letra.exentaCon d

/-- [LIVA 20.Uno.18] Predicado de exención de las operaciones financieras. -/
def ExentaOperacionFinanciera (d : DatosOperacionFinanciera) : Prop :=
  exentaOperacionFinanciera d = true

instance (d : DatosOperacionFinanciera) : Decidable (ExentaOperacionFinanciera d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaOperacionFinanciera { letra := .a } := by decide
example : ExentaOperacionFinanciera { letra := .c } := by decide
example : ExentaOperacionFinanciera { letra := .e } := by decide
example : ExentaOperacionFinanciera { letra := .g } := by decide
example : ExentaOperacionFinanciera { letra := .j } := by decide
example : ExentaOperacionFinanciera { letra := .n } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .a, esGestionDeCobro := true } := by decide
example : ExentaOperacionFinanciera
    { letra := .a, esGestionDeCobro := true, esAbonoEnCuentaDeChequesOTalones := true } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .a, esServicioAlCedenteEnFactoring := true } := by
  decide
example : ExentaOperacionFinanciera
    { letra := .a, esServicioAlCedenteEnFactoring := true, esAnticipoDeFondosEnFactoring := true } := by
  decide
example : ¬ ExentaOperacionFinanciera
    { letra := .d, esServicioAOtrosPrestamistasEnPrestamoSindicado := true } := by decide
example : ExentaOperacionFinanciera
    { letra := .d, esServicioAOtrosPrestamistasEnPrestamoSindicado := true, esPermutaFinanciera := true } := by
  decide
example : ¬ ExentaOperacionFinanciera { letra := .f, esGestionDeGarantiaRealizadaPorTercero := true } := by
  decide
example : ExentaOperacionFinanciera { letra := .f } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .i, esCesionDeEfectosEnComisionDeCobranza := true } := by
  decide
example : ¬ ExentaOperacionFinanciera { letra := .j, esOroDeInversionDelArticulo140Dos := true } := by
  decide
example : ¬ ExentaOperacionFinanciera { letra := .j, esMonedaOBilleteDeColeccion := true } := by decide
example : ExentaOperacionFinanciera
    { letra := .j, esMonedaOBilleteDeColeccion := true, esMonedaDeColeccionEntregadaPorSuEmisorNoSuperiorAlValorFacial := true } := by
  decide
example : ¬ ExentaOperacionFinanciera { letra := .j, esPiezaDeOroPlataOPlatino := true } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .k, esDepositoOGestionDeValores := true } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .k, valoraMercaderias := true } := by decide
example : ¬ ExentaOperacionFinanciera { letra := .l, aseguraElUsoODisfruteExclusivoDeUnInmueble := true } := by
  decide
example : ¬ ExentaOperacionFinanciera { letra := .n, institucion := .otra } := by decide
example : ¬ ExentaOperacionFinanciera
    { letra := .m, mediaEnOperacionExentaODeIgualNaturalezaNoEmpresarial := false } := by decide

/-- [LIVA 20.Uno.18.d)] La permuta financiera está exenta en todo caso, aunque se preste a los demás
prestamistas de un préstamo sindicado. -/
theorem permuta_financiera_exenta_en_todo_caso (d : DatosOperacionFinanciera)
    (hl : d.letra = .d) (hp : d.esPermutaFinanciera = true) :
    exentaOperacionFinanciera d = true := by
  unfold exentaOperacionFinanciera
  rw [hl]
  simp [LetraFinanciera.exentaCon, hp]

/-- [LIVA 20.Uno.18.a)] La gestión de cobro de letras y recibos no está exenta, pero el abono en cuenta
de cheques o talones no se considera gestión de cobro. -/
theorem abono_en_cuenta_no_es_gestion_de_cobro (d : DatosOperacionFinanciera)
    (hl : d.letra = .a) (hg : d.esGestionDeCobro = true) (ha : d.esAbonoEnCuentaDeChequesOTalones = true)
    (hf : d.esServicioAlCedenteEnFactoring = false) :
    exentaOperacionFinanciera d = true := by
  unfold exentaOperacionFinanciera
  rw [hl]
  simp [LetraFinanciera.exentaCon, DatosOperacionFinanciera.gestionDeCobroOFactoringExcluidos, hg, ha, hf]

/-- [LIVA 20.Uno.18.a)] Sin el abono en cuenta, la gestión de cobro deja la operación fuera de la
exención. -/
theorem gestion_de_cobro_no_exenta (d : DatosOperacionFinanciera) (hl : d.letra = .a)
    (hg : d.esGestionDeCobro = true) (ha : d.esAbonoEnCuentaDeChequesOTalones = false) :
    ¬ ExentaOperacionFinanciera d := by
  unfold ExentaOperacionFinanciera exentaOperacionFinanciera
  rw [hl]
  simp [LetraFinanciera.exentaCon, DatosOperacionFinanciera.gestionDeCobroOFactoringExcluidos, hg, ha]

/-- [LIVA 20.Uno.18.j)] El oro de inversión del art. 140.2 no está exento por esta letra. -/
theorem oro_de_inversion_no_exento (d : DatosOperacionFinanciera) (hl : d.letra = .j)
    (h : d.esOroDeInversionDelArticulo140Dos = true) : ¬ ExentaOperacionFinanciera d := by
  unfold ExentaOperacionFinanciera exentaOperacionFinanciera
  rw [hl]
  simp [LetraFinanciera.exentaCon, h]

/-- [LIVA 20.Uno.18.k)] Los servicios y operaciones sobre valores no están exentos cuando consisten en
su depósito o su gestión. -/
theorem deposito_o_gestion_de_valores_no_exento (d : DatosOperacionFinanciera) (hl : d.letra = .k)
    (h : d.esDepositoOGestionDeValores = true) : ¬ ExentaOperacionFinanciera d := by
  unfold ExentaOperacionFinanciera exentaOperacionFinanciera
  rw [hl]
  simp [LetraFinanciera.exentaCon, h]

/-- [LIVA 20.Uno.18] La transmisión de préstamos y la concesión de créditos están exentas sin
excepciones, mientras que las letras a), h) e i) arrastran las suyas. -/
theorem letras_sin_excepciones :
    (∀ d : DatosOperacionFinanciera, d.letra = .b → exentaOperacionFinanciera d = true) ∧
      (∀ d : DatosOperacionFinanciera, d.letra = .c → exentaOperacionFinanciera d = true) ∧
        (∀ d : DatosOperacionFinanciera, d.letra = .e → exentaOperacionFinanciera d = true) ∧
          (∀ d : DatosOperacionFinanciera, d.letra = .g → exentaOperacionFinanciera d = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro d hl <;> (unfold exentaOperacionFinanciera; rw [hl]) <;> rfl

/-! ## Número 19.º: loterías, apuestas y juegos -/

/-- [LIVA 20.Uno.19] Organizadores de loterías, apuestas y juegos. -/
inductive OrganizadorDeJuegos where
  /-- Sociedad Estatal Loterías y Apuestas del Estado. -/
  | sociedadEstatalLoteriasYApuestasDelEstado
  /-- Organización Nacional de Ciegos (ONCE). -/
  | organizacionNacionalDeCiegos
  /-- Organismo correspondiente de una Comunidad Autónoma. -/
  | organismoAutonomico
  /-- Cualquier otro organizador. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.19] ¿El organizador está comprendido en el párrafo primero? -/
def OrganizadorDeJuegos.cubierto : OrganizadorDeJuegos → Bool
  | .sociedadEstatalLoteriasYApuestasDelEstado => true
  | .organizacionNacionalDeCiegos => true
  | .organismoAutonomico => true
  | .otro => false

/-- [LIVA 20.Uno.19] Datos de la lotería, apuesta o juego. -/
structure DatosLoteriasYApuestas where
  /-- Organizador del juego. -/
  organizador : OrganizadorDeJuegos := .sociedadEstatalLoteriasYApuestasDelEstado
  /-- La actividad constituye el hecho imponible de los tributos sobre el juego. -/
  constituyeHechoImponibleDeLosTributosSobreElJuego : Bool := false
  /-- La actividad es una combinación aleatoria. -/
  esCombinacionAleatoria : Bool := false
  /-- El servicio es de gestión u operación accesoria o complementaria de las anteriores. -/
  esServicioDeGestionUOperacionAccesoriaOComplementaria : Bool := false
  /-- El servicio accesorio es de gestión del bingo. -/
  esServicioDeGestionDelBingo : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.19] El párrafo segundo deja fuera los servicios de gestión y las operaciones
accesorias o complementarias que no constituyan el hecho imponible de los tributos sobre el juego,
salvo los servicios de gestión del bingo. -/
def DatosLoteriasYApuestas.fueraPorElSegundoParrafo (d : DatosLoteriasYApuestas)
    (c : Criterios := {}) : Bool :=
  d.esServicioDeGestionUOperacionAccesoriaOComplementaria &&
    !d.constituyeHechoImponibleDeLosTributosSobreElJuego &&
    !(d.esServicioDeGestionDelBingo &&
      (c.gestionDelBingoExentaEnTodoCaso || d.organizador.cubierto))

/-- [LIVA 20.Uno.19] Exentas las loterías, apuestas y juegos organizados por la Sociedad Estatal
Loterías y Apuestas del Estado, la ONCE y los organismos autonómicos, las actividades que constituyan
hecho imponible de los tributos sobre el juego y las combinaciones aleatorias, sin los servicios de
gestión y accesorios que no constituyan ese hecho imponible y con la salvedad de la gestión del bingo. -/
def exentaLoteriasYApuestas (d : DatosLoteriasYApuestas) (c : Criterios := {}) : Bool :=
  (d.organizador.cubierto || d.constituyeHechoImponibleDeLosTributosSobreElJuego ||
      d.esCombinacionAleatoria ||
        (d.esServicioDeGestionDelBingo && c.gestionDelBingoExentaEnTodoCaso)) &&
    !d.fueraPorElSegundoParrafo c

/-- [LIVA 20.Uno.19] Predicado de exención de las loterías, apuestas y juegos. -/
def ExentaLoteriasYApuestas (d : DatosLoteriasYApuestas) (c : Criterios := {}) : Prop :=
  exentaLoteriasYApuestas d c = true

instance (d : DatosLoteriasYApuestas) (c : Criterios) : Decidable (ExentaLoteriasYApuestas d c) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaLoteriasYApuestas {} := by decide
example : ExentaLoteriasYApuestas { organizador := .organizacionNacionalDeCiegos } := by decide
example : ExentaLoteriasYApuestas { organizador := .otro, esCombinacionAleatoria := true } := by decide
example : ExentaLoteriasYApuestas
    { organizador := .otro, constituyeHechoImponibleDeLosTributosSobreElJuego := true } := by decide
example : ¬ ExentaLoteriasYApuestas
    { organizador := .otro, esServicioDeGestionUOperacionAccesoriaOComplementaria := true } := by
  decide
example : ExentaLoteriasYApuestas
    { esServicioDeGestionUOperacionAccesoriaOComplementaria := true, esServicioDeGestionDelBingo := true } := by
  decide
example : ¬ ExentaLoteriasYApuestas
    { organizador := .otro, esServicioDeGestionUOperacionAccesoriaOComplementaria := true }
    { gestionDelBingoExentaEnTodoCaso := false } := by decide

/-- [LIVA 20.Uno.19] Los servicios de gestión y las operaciones accesorias que no constituyen el hecho
imponible de los tributos sobre el juego no están exentos, aunque organicen el juego las entidades del
párrafo primero. -/
theorem gestion_accesoria_no_exenta (d : DatosLoteriasYApuestas) (c : Criterios)
    (hg : d.esServicioDeGestionUOperacionAccesoriaOComplementaria = true)
    (hh : d.constituyeHechoImponibleDeLosTributosSobreElJuego = false)
    (hb : d.esServicioDeGestionDelBingo = false) : ¬ ExentaLoteriasYApuestas d c := by
  unfold ExentaLoteriasYApuestas exentaLoteriasYApuestas DatosLoteriasYApuestas.fueraPorElSegundoParrafo
  rw [hg, hh, hb]
  simp

/-- [LIVA 20.Uno.19] La gestión del bingo es la excepción del párrafo segundo: con la lectura adoptada
está exenta aunque el juego lo organice un particular. -/
theorem gestion_del_bingo_exenta (d : DatosLoteriasYApuestas)
    (ho : d.organizador = .otro) (hg : d.esServicioDeGestionUOperacionAccesoriaOComplementaria = true)
    (hb : d.esServicioDeGestionDelBingo = true) :
    ExentaLoteriasYApuestas d := by
  unfold ExentaLoteriasYApuestas exentaLoteriasYApuestas DatosLoteriasYApuestas.fueraPorElSegundoParrafo
  rw [ho, hg, hb]
  simp [OrganizadorDeJuegos.cubierto]

/-- [LIVA 20.Uno.19] Con la lectura contraria, la gestión del bingo de un particular no está exenta y sí
la de las entidades del párrafo primero. -/
theorem criterio_de_la_gestion_del_bingo (d : DatosLoteriasYApuestas)
    (ho : d.organizador = .otro) (hg : d.esServicioDeGestionUOperacionAccesoriaOComplementaria = true)
    (hb : d.esServicioDeGestionDelBingo = true)
    (hh : d.constituyeHechoImponibleDeLosTributosSobreElJuego = false) :
    ¬ ExentaLoteriasYApuestas d { gestionDelBingoExentaEnTodoCaso := false } := by
  unfold ExentaLoteriasYApuestas exentaLoteriasYApuestas DatosLoteriasYApuestas.fueraPorElSegundoParrafo
  rw [ho, hg, hb, hh]
  simp [OrganizadorDeJuegos.cubierto]

/-! ## Número 20.º: terrenos rústicos y no edificables -/

/-- [LIVA 20.Uno.20] Condición urbanística del terreno. -/
inductive CondicionDelTerreno where
  /-- Terreno rústico. -/
  | rustico
  /-- Terreno que no es edificable por cualquier otra causa. -/
  | noEdificablePorOtraCausa
  /-- Solar calificado como tal por la Ley sobre el Régimen del Suelo y Ordenación Urbana y demás
  normas urbanísticas. -/
  | solarPorLaLeyDelSuelo
  /-- Terreno apto para la edificación por haber sido autorizada ésta por la correspondiente licencia
  administrativa. -/
  | aptoParaEdificarPorLicenciaAdministrativa
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.20] ¿El terreno tiene la condición de edificable? -/
def CondicionDelTerreno.edificable : CondicionDelTerreno → Bool
  | .solarPorLaLeyDelSuelo => true
  | .aptoParaEdificarPorLicenciaAdministrativa => true
  | .rustico => false
  | .noEdificablePorOtraCausa => false

/-- [LIVA 20.Uno.20] Datos de la entrega de terreno. -/
structure DatosTerreno where
  /-- Condición urbanística del terreno. -/
  condicion : CondicionDelTerreno := .rustico
  /-- El terreno lleva enclavadas construcciones de cualquier naturaleza indispensables para el
  desarrollo de una explotación agraria. -/
  incluyeConstruccionesIndispensablesParaUnaExplotacionAgraria : Bool := false
  /-- El terreno está destinado exclusivamente a parques y jardines públicos o a superficies viales de
  uso público. -/
  destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico : Bool := false
  /-- El terreno está urbanizado o en curso de urbanización. -/
  urbanizadoOEnCursoDeUrbanizacion : Bool := false
  /-- El terreno tiene enclavadas edificaciones en curso de construcción o terminadas y se transmiten
  conjuntamente con él. -/
  seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas : Bool := false
  /-- La entrega de esas edificaciones está sujeta y no exenta del impuesto. -/
  laEntregaDeLaEdificacionEstaSujetaYNoExenta : Bool := false
  /-- En el terreno existen construcciones paralizadas, ruinosas o derruidas. -/
  existenConstruccionesParalizadasRuinosasODerruidas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.20] ¿El terreno es rústico o no edificable? -/
def DatosTerreno.noEdificable (d : DatosTerreno) : Bool := !d.condicion.edificable

/-- [LIVA 20.Uno.20] Exentas las entregas de terrenos rústicos y demás que no tengan la condición de
edificables, con las construcciones en ellos enclavadas indispensables para una explotación agraria, y
las de los destinados exclusivamente a parques y jardines públicos o a superficies viales de uso
público; quedan fuera las de terrenos urbanizados o en curso de urbanización —salvo esos destinos
públicos— y las de terrenos con edificaciones que se transmitan conjuntamente cuando la entrega de
éstas esté sujeta y no exenta, con la salvedad de las construcciones agrarias indispensables y las
paralizadas, ruinosas o derruidas de los terrenos no edificables. -/
def exentaTerreno (d : DatosTerreno) : Bool :=
  (d.noEdificable || d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico) &&
    (if d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico then true
     else !d.urbanizadoOEnCursoDeUrbanizacion) &&
    (if d.seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas &&
          d.laEntregaDeLaEdificacionEstaSujetaYNoExenta then
       d.noEdificable &&
         (d.existenConstruccionesParalizadasRuinosasODerruidas ||
           d.incluyeConstruccionesIndispensablesParaUnaExplotacionAgraria)
     else true)

/-- [LIVA 20.Uno.20] Predicado de exención de la entrega de terreno. -/
def ExentaTerreno (d : DatosTerreno) : Prop := exentaTerreno d = true

instance (d : DatosTerreno) : Decidable (ExentaTerreno d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaTerreno {} := by decide
example : ExentaTerreno { condicion := .noEdificablePorOtraCausa } := by decide
example : ¬ ExentaTerreno { condicion := .solarPorLaLeyDelSuelo } := by decide
example : ¬ ExentaTerreno { condicion := .aptoParaEdificarPorLicenciaAdministrativa } := by decide
example : ExentaTerreno
    { condicion := .solarPorLaLeyDelSuelo, destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico := true } := by
  decide
example : ¬ ExentaTerreno { urbanizadoOEnCursoDeUrbanizacion := true } := by decide
example : ExentaTerreno
    { urbanizadoOEnCursoDeUrbanizacion := true, destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico := true } := by
  decide
example : ¬ ExentaTerreno
    { seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas := true, laEntregaDeLaEdificacionEstaSujetaYNoExenta := true } := by
  decide
example : ExentaTerreno
    { seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas := true, laEntregaDeLaEdificacionEstaSujetaYNoExenta := true,
      existenConstruccionesParalizadasRuinosasODerruidas := true } := by decide
example : ¬ ExentaTerreno
    { condicion := .solarPorLaLeyDelSuelo, seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas := true,
      laEntregaDeLaEdificacionEstaSujetaYNoExenta := true, existenConstruccionesParalizadasRuinosasODerruidas := true } := by
  decide

/-- [LIVA 20.Uno.20] Los terrenos destinados exclusivamente a parques y jardines públicos o a
superficies viales de uso público están exentos aunque sean edificables o estén urbanizados. -/
theorem parquesYVialesExentosSiempre (d : DatosTerreno)
    (h : d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico = true)
    (he : d.seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas = false) :
    exentaTerreno d = true := by
  unfold exentaTerreno
  rw [h, he]
  simp

/-- [LIVA 20.Uno.20] Un solar no destinado a parques, jardines o viales no está exento. -/
theorem solar_no_exento (d : DatosTerreno) (hc : d.condicion = .solarPorLaLeyDelSuelo)
    (hp : d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico = false)
    (he : d.seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas = false) :
    ¬ ExentaTerreno d := by
  unfold ExentaTerreno exentaTerreno DatosTerreno.noEdificable
  rw [hc, hp, he]
  simp [CondicionDelTerreno.edificable]

/-- [LIVA 20.Uno.20.a)] Un terreno rústico ya urbanizado o en curso de urbanización no está exento si
no se destina a parques, jardines o viales. -/
theorem terreno_urbanizado_no_exento (d : DatosTerreno)
    (hp : d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico = false)
    (hu : d.urbanizadoOEnCursoDeUrbanizacion = true)
    (he : d.seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas = false) :
    ¬ ExentaTerreno d := by
  unfold ExentaTerreno exentaTerreno
  rw [hp, hu, he]
  simp

/-- [LIVA 20.Uno.20.b)] La salvedad de las construcciones paralizadas, ruinosas o derruidas solo
alcanza a los terrenos no edificables. -/
theorem construccionesParalizadasSoloEnNoEdificables (d : DatosTerreno)
    (hc : d.condicion = .solarPorLaLeyDelSuelo)
    (hp : d.destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico = false)
    (he : d.seTransmiteConjuntamenteConEdificacionesEnCursoOTerminadas = true)
    (hs : d.laEntregaDeLaEdificacionEstaSujetaYNoExenta = true)
    (hr : d.existenConstruccionesParalizadasRuinosasODerruidas = true) :
    ¬ ExentaTerreno d := by
  unfold ExentaTerreno exentaTerreno DatosTerreno.noEdificable
  rw [hc, hp, he, hs, hr]
  simp [CondicionDelTerreno.edificable]

/-! ## Número 22.º: segundas y ulteriores entregas de edificaciones -/

/-- [LIVA 20.Uno.22.B)] Datos de las obras de rehabilitación de una edificación. -/
structure DatosRehabilitacion where
  /-- Coste total del proyecto de rehabilitación, en céntimos. -/
  costeTotalDelProyecto : Centimos := euros 100000
  /-- Coste de las obras de consolidación o tratamiento de elementos estructurales, fachadas o
  cubiertas. -/
  costeDeConsolidacionOTratamientoEstructural : Centimos := euros 60000
  /-- Coste de las obras análogas a las de rehabilitación. -/
  costeDeObrasAnalogas : Centimos := 0
  /-- Coste de las obras conexas a las de rehabilitación. -/
  costeDeObrasConexas : Centimos := 0
  /-- Las obras conexas están vinculadas a las de consolidación de forma indisociable. -/
  lasObrasConexasEstanVinculadasDeFormaIndisociable : Bool := true
  /-- Las obras conexas consisten en el mero acabado u ornato de la edificación o en el simple
  mantenimiento o pintura de la fachada. -/
  lasObrasConexasSonMeroAcabadoOrnatoOMantenimiento : Bool := false
  /-- Precio de adquisición de la edificación, en céntimos. -/
  precioDeAdquisicionDeLaEdificacion : Centimos := euros 200000
  /-- Valor de mercado de la edificación en el momento del inicio de las obras, en céntimos. -/
  valorDeMercadoDeLaEdificacion : Centimos := euros 200000
  /-- Parte proporcional del precio de adquisición o del valor de mercado correspondiente al suelo. -/
  parteProporcionalCorrespondienteAlSuelo : Centimos := euros 50000
  /-- La edificación se adquirió durante los dos años inmediatamente anteriores al inicio de las
  obras de rehabilitación. -/
  adquiridaEnLosDosAniosInmediatamenteAnterioresAlInicioDeLasObras : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.22.B)] Coste de las obras conexas que computa: solo el de las vinculadas de forma
indisociable, que no consisten en mero acabado, ornato o mantenimiento y cuyo coste total es inferior
al de las obras de consolidación y análogas. -/
def DatosRehabilitacion.costeDeObrasConexasComputable (d : DatosRehabilitacion) : Centimos :=
  if d.costeDeObrasConexas < d.costeDeConsolidacionOTratamientoEstructural + d.costeDeObrasAnalogas &&
      d.lasObrasConexasEstanVinculadasDeFormaIndisociable &&
        !d.lasObrasConexasSonMeroAcabadoOrnatoOMantenimiento then
    d.costeDeObrasConexas
  else 0

/-- [LIVA 20.Uno.22.B).1.º] Coste que se corresponde con obras de consolidación, tratamiento
estructural, análogas y conexas. -/
def DatosRehabilitacion.costeComputableEnElNumerador (d : DatosRehabilitacion) : Centimos :=
  d.costeDeConsolidacionOTratamientoEstructural + d.costeDeObrasAnalogas +
    d.costeDeObrasConexasComputable

/-- [LIVA 20.Uno.22.B).1.º] Más del 50 por ciento del coste total del proyecto se corresponde con esas
obras. Se compara `2 * costeComputable > costeTotal` para no dividir. -/
def DatosRehabilitacion.cumpleElRequisitoEstructural (d : DatosRehabilitacion) : Bool :=
  2 * d.costeComputableEnElNumerador > d.costeTotalDelProyecto

/-- [LIVA 20.Uno.22.B).2.º] Base de la comparación del 25 por ciento: el precio de adquisición si la
edificación se adquirió en los dos años anteriores al inicio de las obras y, en otro caso, el valor de
mercado; de ambas magnitudes se descuenta la parte proporcional del suelo. -/
def DatosRehabilitacion.baseDeLaComparacionDelVeinticincoPorCiento
    (d : DatosRehabilitacion) : Centimos :=
  (if d.adquiridaEnLosDosAniosInmediatamenteAnterioresAlInicioDeLasObras then
      d.precioDeAdquisicionDeLaEdificacion
    else d.valorDeMercadoDeLaEdificacion) - d.parteProporcionalCorrespondienteAlSuelo

/-- [LIVA 20.Uno.22.B).2.º] El coste total de las obras excede del 25 por ciento de esa base. Se
compara `100 * costeTotal > 25 * base` para no dividir. -/
def DatosRehabilitacion.cumpleElRequisitoEconomico (d : DatosRehabilitacion) : Bool :=
  100 * d.costeTotalDelProyecto > 25 * d.baseDeLaComparacionDelVeinticincoPorCiento

/-- [LIVA 20.Uno.22.B)] Son obras de rehabilitación las que cumplen los dos requisitos. -/
def DatosRehabilitacion.esObraDeRehabilitacion (d : DatosRehabilitacion) : Bool :=
  d.cumpleElRequisitoEstructural && d.cumpleElRequisitoEconomico

example : DatosRehabilitacion.esObraDeRehabilitacion {} := by decide
example : ¬ DatosRehabilitacion.esObraDeRehabilitacion { costeDeConsolidacionOTratamientoEstructural := euros 50000 } := by
  decide
example : ¬ DatosRehabilitacion.esObraDeRehabilitacion { costeTotalDelProyecto := euros 400001 } := by
  decide
example : DatosRehabilitacion.esObraDeRehabilitacion
    { costeTotalDelProyecto := euros 400001, costeDeConsolidacionOTratamientoEstructural := euros 200001 } := by
  decide

/-- [LIVA 20.Uno.22.B)] El umbral del 50 por ciento es estricto: un proyecto de 200.000 euros con
100.000 euros de obras estructurales no es rehabilitación, y con un céntimo más sí. -/
theorem cincuentaPorCientoEstricto :
    ¬ DatosRehabilitacion.cumpleElRequisitoEstructural
        { costeTotalDelProyecto := euros 200000, costeDeConsolidacionOTratamientoEstructural := euros 100000,
          precioDeAdquisicionDeLaEdificacion := euros 200000, valorDeMercadoDeLaEdificacion := euros 200000,
          parteProporcionalCorrespondienteAlSuelo := 0 } ∧
      DatosRehabilitacion.cumpleElRequisitoEstructural
        { costeTotalDelProyecto := euros 200000, costeDeConsolidacionOTratamientoEstructural := euros 100000 + 1,
          precioDeAdquisicionDeLaEdificacion := euros 200000, valorDeMercadoDeLaEdificacion := euros 200000,
          parteProporcionalCorrespondienteAlSuelo := 0 } := by
  decide

/-- [LIVA 20.Uno.22.B).2.º] Con el precio de adquisición como base, el coste de las obras se compara
con el precio menos el suelo. -/
theorem baseEsElPrecioSiSeAdquirioEnLosDosAnios (d : DatosRehabilitacion)
    (h : d.adquiridaEnLosDosAniosInmediatamenteAnterioresAlInicioDeLasObras = true) :
    d.baseDeLaComparacionDelVeinticincoPorCiento =
      d.precioDeAdquisicionDeLaEdificacion - d.parteProporcionalCorrespondienteAlSuelo := by
  unfold DatosRehabilitacion.baseDeLaComparacionDelVeinticincoPorCiento
  rw [ite_eq_left h]

/-- [LIVA 20.Uno.22.B).2.º] Sin adquisición en los dos años anteriores, la base es el valor de mercado
menos el suelo. -/
theorem baseEsElValorDeMercadoEnOtroCaso (d : DatosRehabilitacion)
    (h : d.adquiridaEnLosDosAniosInmediatamenteAnterioresAlInicioDeLasObras = false) :
    d.baseDeLaComparacionDelVeinticincoPorCiento =
      d.valorDeMercadoDeLaEdificacion - d.parteProporcionalCorrespondienteAlSuelo := by
  unfold DatosRehabilitacion.baseDeLaComparacionDelVeinticincoPorCiento
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 20.Uno.22.B).2.º] El suelo se descuenta de la base: las mismas obras de 40.000 euros no
llegan al 25 por ciento de 250.000 euros, y sí lo superan cuando se descuentan 100.000 euros de suelo y
la base queda en 150.000. -/
theorem elSueloSeDescuenta :
    ¬ DatosRehabilitacion.cumpleElRequisitoEconomico
        { costeTotalDelProyecto := euros 40000, precioDeAdquisicionDeLaEdificacion := euros 250000,
          valorDeMercadoDeLaEdificacion := euros 250000,
          parteProporcionalCorrespondienteAlSuelo := 0 } ∧
      DatosRehabilitacion.cumpleElRequisitoEconomico
        { costeTotalDelProyecto := euros 40000, precioDeAdquisicionDeLaEdificacion := euros 250000,
          valorDeMercadoDeLaEdificacion := euros 250000,
          parteProporcionalCorrespondienteAlSuelo := euros 100000 } := by
  decide

/-- [LIVA 20.Uno.22.B)] Las obras conexas que consisten en mero acabado, ornato o mantenimiento no
computan para el umbral del 50 por ciento. -/
theorem obrasConexasDeOrnatoNoComputan (d : DatosRehabilitacion)
    (h : d.lasObrasConexasSonMeroAcabadoOrnatoOMantenimiento = true) :
    d.costeDeObrasConexasComputable = 0 := by
  unfold DatosRehabilitacion.costeDeObrasConexasComputable
  simp [h]

/-- [LIVA 20.Uno.22.B)] Las obras conexas de coste superior al de las de consolidación y análogas no
computan. -/
theorem obrasConexasMayoresNoComputan (d : DatosRehabilitacion)
    (h : d.costeDeConsolidacionOTratamientoEstructural + d.costeDeObrasAnalogas ≤ d.costeDeObrasConexas) :
    d.costeDeObrasConexasComputable = 0 := by
  unfold DatosRehabilitacion.costeDeObrasConexasComputable
  simp [Nat.not_lt.mpr h]

/-! ### Número 22.º: la entrega de la edificación -/

/-- [LIVA 20.Uno.22.A)] Datos de la entrega de una edificación. -/
structure DatosEntregaDeEdificacion where
  /-- La entrega la realiza el promotor. -/
  realizadaPorElPromotor : Bool := true
  /-- La construcción o rehabilitación de la edificación está terminada. -/
  laConstruccionORehabilitacionEstaTerminada : Bool := true
  /-- Años de utilización ininterrumpida del inmueble por su propietario o por titulares de derechos
  reales de goce o disfrute o en virtud de contratos de arrendamiento sin opción de compra. -/
  aniosDeUtilizacionIninterrumpida : Nat := 0
  /-- De esos años, los imputables a adquirentes en operaciones que se resolvieron, que no se computan. -/
  aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas : Nat := 0
  /-- El adquirente es quien utilizó la edificación durante el referido plazo. -/
  elAdquirenteEsQuienUtilizoLaEdificacion : Bool := false
  /-- La transmisión no está sujeta al impuesto por el número 1.º del art. 7. -/
  transmisionNoSujetaPorElNumeroUnoDelArticuloSiete : Bool := false
  /-- La entrega se efectúa en el ejercicio de la opción de compra inherente a un contrato de
  arrendamiento financiero (o de su compromiso). -/
  ejercicioDeLaOpcionDeCompraDeUnArrendamientoFinanciero : Bool := false
  /-- La entrega la realiza una empresa dedicada habitualmente a operaciones de arrendamiento
  financiero. -/
  empresaDedicadaHabitualmenteAOperacionesDeArrendamientoFinanciero : Bool := false
  /-- Duración del contrato de arrendamiento financiero, en años. -/
  duracionDelContratoDeArrendamientoFinancieroEnAnios : Nat := 10
  /-- La entrega se realiza para su rehabilitación por el adquirente. -/
  entregaParaSuRehabilitacionPorElAdquirente : Bool := false
  /-- Se cumplen los requisitos que reglamentariamente se establezcan para esa rehabilitación. -/
  cumpleLosRequisitosReglamentariosDeLaRehabilitacion : Bool := true
  /-- La edificación es objeto de demolición con carácter previo a una nueva promoción urbanística. -/
  edificacionObjetoDeDemolicionPreviaAUnaNuevaPromocionUrbanistica : Bool := false
  /-- La edificación es una vivienda unifamiliar. -/
  esViviendaUnifamiliar : Bool := true
  /-- Metros cuadrados de los terrenos urbanizados de carácter accesorio a la vivienda unifamiliar. -/
  metrosCuadradosDeTerrenosAccesoriosUrbanizados : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.22.A)] Años de utilización que se computan para impedir la consideración de primera
entrega: el precepto no computa los períodos de utilización de los adquirentes en los casos de
resolución de las operaciones. -/
def DatosEntregaDeEdificacion.aniosDeUtilizacionComputables
    (d : DatosEntregaDeEdificacion) : Nat :=
  d.aniosDeUtilizacionIninterrumpida - d.aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas

/-- [LIVA 20.Uno.22.A)] Se considera primera entrega la realizada por el promotor de una edificación
cuya construcción o rehabilitación está terminada, salvo que medie utilización ininterrumpida de dos
años o más por el propietario o por titulares de derechos de goce o arrendamiento sin opción de compra
—siempre que el adquirente no sea quien la utilizó—; las transmisiones no sujetas por el art. 7.1 no
son primera entrega. -/
def DatosEntregaDeEdificacion.esPrimeraEntrega (d : DatosEntregaDeEdificacion) : Bool :=
  d.realizadaPorElPromotor && d.laConstruccionORehabilitacionEstaTerminada &&
    !(2 ≤ d.aniosDeUtilizacionComputables && !d.elAdquirenteEsQuienUtilizoLaEdificacion) &&
      !d.transmisionNoSujetaPorElNumeroUnoDelArticuloSiete

/-- [LIVA 20.Uno.22.A)] Las tres entregas a las que no se aplica la exención de las segundas y
ulteriores entregas: la opción de compra del arrendamiento financiero de una empresa del sector con
contrato de al menos diez años, la entrega para rehabilitación por el adquirente y la entrega de una
edificación que se demuele para una nueva promoción urbanística. -/
def DatosEntregaDeEdificacion.excluidaDeLaExencion (d : DatosEntregaDeEdificacion) : Bool :=
  (d.ejercicioDeLaOpcionDeCompraDeUnArrendamientoFinanciero &&
      d.empresaDedicadaHabitualmenteAOperacionesDeArrendamientoFinanciero &&
        d.duracionDelContratoDeArrendamientoFinancieroEnAnios ≥ 10) ||
    (d.entregaParaSuRehabilitacionPorElAdquirente &&
      d.cumpleLosRequisitosReglamentariosDeLaRehabilitacion) ||
      d.edificacionObjetoDeDemolicionPreviaAUnaNuevaPromocionUrbanistica

/-- [LIVA 20.Uno.22.A)] En las viviendas unifamiliares los terrenos urbanizados de carácter accesorio
no pueden exceder de 5.000 metros cuadrados. -/
def DatosEntregaDeEdificacion.terrenosAccesoriosDentroDelLimite
    (d : DatosEntregaDeEdificacion) : Bool :=
  !d.esViviendaUnifamiliar || d.metrosCuadradosDeTerrenosAccesoriosUrbanizados ≤ 5000

/-- [LIVA 20.Uno.22.A)] Exentas las segundas y ulteriores entregas de edificaciones, incluidos los
terrenos en que se hallen enclavadas, cuando tengan lugar después de terminada su construcción o
rehabilitación, sin las tres operaciones excluidas y con el límite de los 5.000 metros cuadrados de
terrenos accesorios de las viviendas unifamiliares. -/
def exentaSegundaEntregaDeEdificacion (d : DatosEntregaDeEdificacion) : Bool :=
  !d.esPrimeraEntrega && !d.excluidaDeLaExencion && d.terrenosAccesoriosDentroDelLimite

/-- [LIVA 20.Uno.22.A)] Predicado de exención de las segundas y ulteriores entregas de edificaciones. -/
def ExentaSegundaEntregaDeEdificacion (d : DatosEntregaDeEdificacion) : Prop :=
  exentaSegundaEntregaDeEdificacion d = true

instance (d : DatosEntregaDeEdificacion) : Decidable (ExentaSegundaEntregaDeEdificacion d) :=
  inferInstanceAs (Decidable (_ = true))

example : ¬ ExentaSegundaEntregaDeEdificacion {} := by decide
example : ExentaSegundaEntregaDeEdificacion { realizadaPorElPromotor := false } := by decide
example : ExentaSegundaEntregaDeEdificacion { aniosDeUtilizacionIninterrumpida := 2 } := by decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 2, elAdquirenteEsQuienUtilizoLaEdificacion := true } := by
  decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 2, aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas := 2 } := by
  decide
example : ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas := 1 } := by
  decide
example : ExentaSegundaEntregaDeEdificacion
    { transmisionNoSujetaPorElNumeroUnoDelArticuloSiete := true } := by decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, ejercicioDeLaOpcionDeCompraDeUnArrendamientoFinanciero := true,
      empresaDedicadaHabitualmenteAOperacionesDeArrendamientoFinanciero := true } := by decide
example : ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, ejercicioDeLaOpcionDeCompraDeUnArrendamientoFinanciero := true,
      empresaDedicadaHabitualmenteAOperacionesDeArrendamientoFinanciero := true,
      duracionDelContratoDeArrendamientoFinancieroEnAnios := 8 } := by decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, entregaParaSuRehabilitacionPorElAdquirente := true } := by
  decide
example : ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, entregaParaSuRehabilitacionPorElAdquirente := true,
      cumpleLosRequisitosReglamentariosDeLaRehabilitacion := false } := by decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, edificacionObjetoDeDemolicionPreviaAUnaNuevaPromocionUrbanistica := true } := by
  decide
example : ¬ ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, esViviendaUnifamiliar := true,
      metrosCuadradosDeTerrenosAccesoriosUrbanizados := 5001 } := by decide
example : ExentaSegundaEntregaDeEdificacion
    { aniosDeUtilizacionIninterrumpida := 3, esViviendaUnifamiliar := true,
      metrosCuadradosDeTerrenosAccesoriosUrbanizados := 5000 } := by decide

/-- [LIVA 20.Uno.22.A)] Dos años de utilización ininterrumpida impiden considerar primera la entrega
del promotor: la entrega es una segunda entrega. -/
theorem dosAniosDeUtilizacionHacenSegundaEntrega (d : DatosEntregaDeEdificacion)
    (hp : d.realizadaPorElPromotor = true) (ht : d.laConstruccionORehabilitacionEstaTerminada = true)
    (hu : 2 ≤ d.aniosDeUtilizacionComputables)
    (ha : d.elAdquirenteEsQuienUtilizoLaEdificacion = false)
    (hs : d.transmisionNoSujetaPorElNumeroUnoDelArticuloSiete = false) :
    d.esPrimeraEntrega = false := by
  unfold DatosEntregaDeEdificacion.esPrimeraEntrega
  rw [hp, ht, ha, hs]
  simp [hu]

/-- [LIVA 20.Uno.22.A)] Una segunda entrega está exenta si no incurre en ninguna de las tres
exclusiones y si los terrenos accesorios de la vivienda unifamiliar no exceden del límite. -/
theorem segundaEntregaExenta (d : DatosEntregaDeEdificacion)
    (h1 : d.esPrimeraEntrega = false) (h2 : d.excluidaDeLaExencion = false)
    (h3 : d.terrenosAccesoriosDentroDelLimite = true) :
    ExentaSegundaEntregaDeEdificacion d := by
  unfold ExentaSegundaEntregaDeEdificacion exentaSegundaEntregaDeEdificacion
  rw [h1, h2, h3]
  rfl

/-- [LIVA 20.Uno.22.A)] Un año de utilización no basta: la entrega sigue siendo primera y no está
exenta. -/
theorem unAnioDeUtilizacionSigueSiendoPrimeraEntrega (d : DatosEntregaDeEdificacion)
    (hp : d.realizadaPorElPromotor = true) (ht : d.laConstruccionORehabilitacionEstaTerminada = true)
    (hu : d.aniosDeUtilizacionComputables = 1)
    (hs : d.transmisionNoSujetaPorElNumeroUnoDelArticuloSiete = false) :
    ¬ ExentaSegundaEntregaDeEdificacion d := by
  unfold ExentaSegundaEntregaDeEdificacion exentaSegundaEntregaDeEdificacion
  unfold DatosEntregaDeEdificacion.esPrimeraEntrega
  rw [hp, ht, hu, hs]
  simp

/-- [LIVA 20.Uno.22.A)] Si el adquirente es quien utilizó la edificación, la utilización de dos años no
impide la primera entrega: siguen siendo primera y no están exentas. -/
theorem adquirenteQueUtilizoNoDesplazaLaPrimeraEntrega (d : DatosEntregaDeEdificacion)
    (hp : d.realizadaPorElPromotor = true) (ht : d.laConstruccionORehabilitacionEstaTerminada = true)
    (ha : d.elAdquirenteEsQuienUtilizoLaEdificacion = true)
    (hs : d.transmisionNoSujetaPorElNumeroUnoDelArticuloSiete = false) :
    ¬ ExentaSegundaEntregaDeEdificacion d := by
  unfold ExentaSegundaEntregaDeEdificacion exentaSegundaEntregaDeEdificacion
  unfold DatosEntregaDeEdificacion.esPrimeraEntrega
  rw [hp, ht, ha, hs]
  simp

/-- [LIVA 20.Uno.22.A)] Los períodos de utilización de los adquirentes en operaciones resueltas no se
computan: tres años con uno imputable a una operación resuelta son dos computables. -/
theorem operacionesResueltasNoSeComputan :
    DatosEntregaDeEdificacion.aniosDeUtilizacionComputables
        { aniosDeUtilizacionIninterrumpida := 3, aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas := 1 } = 2 ∧
      DatosEntregaDeEdificacion.aniosDeUtilizacionComputables
        { aniosDeUtilizacionIninterrumpida := 2, aniosDeUtilizacionPorAdquirentesEnOperacionesResueltas := 2 } = 0 := by
  decide

/-- [LIVA 20.Uno.22.A).b)] La entrega para rehabilitación por el adquirente queda fuera de la exención
cuando se cumplen los requisitos reglamentarios. -/
theorem entregaParaRehabilitacionNoExenta (d : DatosEntregaDeEdificacion)
    (h : d.entregaParaSuRehabilitacionPorElAdquirente = true)
    (hr : d.cumpleLosRequisitosReglamentariosDeLaRehabilitacion = true) :
    ¬ ExentaSegundaEntregaDeEdificacion d := by
  unfold ExentaSegundaEntregaDeEdificacion exentaSegundaEntregaDeEdificacion
  unfold DatosEntregaDeEdificacion.excluidaDeLaExencion
  rw [h, hr]
  simp

/-- [LIVA 20.Uno.22.A).c)] La entrega de una edificación que se demuele para una nueva promoción
urbanística queda fuera de la exención. -/
theorem demolicionPreviaNoExenta (d : DatosEntregaDeEdificacion)
    (h : d.edificacionObjetoDeDemolicionPreviaAUnaNuevaPromocionUrbanistica = true) :
    ¬ ExentaSegundaEntregaDeEdificacion d := by
  unfold ExentaSegundaEntregaDeEdificacion exentaSegundaEntregaDeEdificacion
  unfold DatosEntregaDeEdificacion.excluidaDeLaExencion
  rw [h]
  simp

/-- [LIVA 20.Uno.22.A).a)] La entrega en ejercicio de la opción de compra de un arrendamiento
financiero de duración inferior a diez años no queda excluida y vuelve a la exención. -/
theorem arrendamientoFinancieroCortoNoExcluye (d : DatosEntregaDeEdificacion)
    (ho : d.ejercicioDeLaOpcionDeCompraDeUnArrendamientoFinanciero = true)
    (he : d.empresaDedicadaHabitualmenteAOperacionesDeArrendamientoFinanciero = true)
    (hd : ¬ 10 ≤ d.duracionDelContratoDeArrendamientoFinancieroEnAnios)
    (hr : d.entregaParaSuRehabilitacionPorElAdquirente = false)
    (hz : d.edificacionObjetoDeDemolicionPreviaAUnaNuevaPromocionUrbanistica = false) :
    d.excluidaDeLaExencion = false := by
  unfold DatosEntregaDeEdificacion.excluidaDeLaExencion
  rw [ho, he, hr, hz]
  simp [hd]

/-! ## Número 23.º: arrendamientos y derechos reales de goce -/

/-- [LIVA 20.Uno.23] Bienes sobre los que recaen el arrendamiento o el derecho real de goce. -/
inductive ObjetoDelArrendamiento where
  /-- Letra a): terrenos, incluidas las construcciones inmobiliarias de carácter agrario utilizadas
  para la explotación de una finca rústica. -/
  | terreno
  /-- Letra a): construcción inmobiliaria de carácter agrario utilizada para la explotación de una
  finca rústica. -/
  | construccionAgrariaDeUnaFincaRustica
  /-- Construcción inmobiliaria dedicada a actividades de ganadería independiente de la explotación
  del suelo, exceptuada de la letra a). -/
  | construccionGanaderiaIndependiente
  /-- Letra b): edificio o parte del mismo destinado exclusivamente a viviendas. -/
  | edificioOParteDestinadoExclusivamenteAViviendas
  /-- Letra b): edificio o parte del mismo destinado a su posterior arrendamiento por entidades
  gestoras de programas públicos de apoyo a la vivienda o por sociedades acogidas al régimen especial
  de entidades dedicadas al arrendamiento de viviendas. -/
  | edificioOParteParaSuPosteriorArrendamientoPorGestoraOSociedadEDAV
  /-- Letra b): garaje o anexo accesorio a la vivienda, arrendado conjuntamente con ella. -/
  | garajeOAnexoAccesorioALaVivienda
  /-- Letra b): muebles arrendados conjuntamente con la vivienda. -/
  | mueblesArrendadosConjuntamenteConLaVivienda
  /-- Letra g´): edificio o parte del mismo asimilado a vivienda por la Ley de Arrendamientos
  Urbanos. -/
  | edificioOParteAsimiladoAViviendaSegunLaLAU
  /-- Bien no comprendido en el precepto. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.23] ¿El bien es uno de los que el precepto comprende? -/
def ObjetoDelArrendamiento.incluido : ObjetoDelArrendamiento → Bool
  | .terreno => true
  | .construccionAgrariaDeUnaFincaRustica => true
  | .edificioOParteDestinadoExclusivamenteAViviendas => true
  | .edificioOParteParaSuPosteriorArrendamientoPorGestoraOSociedadEDAV => true
  | .garajeOAnexoAccesorioALaVivienda => true
  | .mueblesArrendadosConjuntamenteConLaVivienda => true
  | .construccionGanaderiaIndependiente => false
  | .edificioOParteAsimiladoAViviendaSegunLaLAU => false
  | .otro => false

/-- [LIVA 20.Uno.23.b)] Los garajes, anexos y muebles solo están exentos si se arriendan conjuntamente
con la vivienda. -/
def ObjetoDelArrendamiento.exigeArrendamientoConjuntoConLaVivienda :
    ObjetoDelArrendamiento → Bool
  | .garajeOAnexoAccesorioALaVivienda => true
  | .mueblesArrendadosConjuntamenteConLaVivienda => true
  | _ => false

/-- [LIVA 20.Uno.23] Datos del arrendamiento o de la constitución o transmisión de un derecho real de
goce o disfrute. -/
structure DatosArrendamiento where
  /-- Bien sobre el que recae la operación. -/
  objeto : ObjetoDelArrendamiento := .edificioOParteDestinadoExclusivamenteAViviendas
  /-- La operación es un arrendamiento que tiene la consideración de prestación de servicios conforme
  al art. 11. -/
  esArrendamientoComoPrestacionDeServicios : Bool := true
  /-- La operación es la constitución o transmisión de un derecho real de goce o disfrute. -/
  esConstitucionOTransmisionDeDerechoRealDeGoceODisfrute : Bool := false
  /-- El garaje, anexo o mueble se arrienda conjuntamente con la vivienda. -/
  arrendadoConjuntamenteConLaVivienda : Bool := false
  /-- Letra a´): el terreno se arrienda para estacionamiento de vehículos. -/
  destinadoAEstacionamientoDeVehiculos : Bool := false
  /-- Letra b´): el terreno se arrienda para depósito o almacenaje de bienes, mercancías o productos,
  o para instalar en él elementos de una actividad empresarial. -/
  destinadoADepositoOAlmacenajeOInstalacionDeElementosDeUnaActividadEmpresarial : Bool := false
  /-- Letra c´): el terreno se arrienda para exposiciones o para publicidad. -/
  destinadoAExposicionesOPublicidad : Bool := false
  /-- Letra d´): arrendamiento con opción de compra de terrenos o viviendas cuya entrega estuviese
  sujeta y no exenta al impuesto. -/
  conOpcionDeCompraCuyaEntregaEstaSujetaYNoExenta : Bool := false
  /-- Letra e´): arrendamiento de apartamento o vivienda amueblados. -/
  amueblado : Bool := false
  /-- Letra e´): el arrendador se obliga a prestar servicios complementarios propios de la industria
  hotelera (restaurante, limpieza, lavado de ropa u otros análogos). -/
  prestaServiciosComplementariosDeLaIndustriaHotelera : Bool := false
  /-- Letra e´): noches de duración a favor de un mismo arrendatario. -/
  nochesDeDuracionAFavorDeUnMismoArrendatario : Nat := 365
  /-- Letra e´): el arrendamiento se produce en el apartamento o vivienda en el que el arrendador tiene
  su residencia habitual. -/
  esLaResidenciaHabitualDelArrendador : Bool := false
  /-- Letra f´): el edificio o parte se arrienda para ser subarrendado. -/
  paraSerSubarrendado : Bool := false
  /-- Letra f´): el arrendamiento se realiza de acuerdo con la letra b), por una entidad gestora de
  programas públicos de apoyo a la vivienda o por una sociedad del régimen especial de entidades
  dedicadas al arrendamiento de viviendas. -/
  arrendatarioEsGestoraOSociedadEDAV : Bool := false
  /-- Letra j´): la operación es la constitución o transmisión de un derecho real de superficie. -/
  esDerechoRealDeSuperficie : Bool := false
  /-- Letra h´): el derecho real de goce recae sobre bienes de las letras a´), b´), c´), e´) y f´). -/
  derechoRealSobreBienDeLasLetrasExcluidas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.23] ¿El bien está incluido y, cuando lo exige el precepto, arrendado conjuntamente
con la vivienda? -/
def DatosArrendamiento.objetoIncluido (d : DatosArrendamiento) : Bool :=
  d.objeto.incluido &&
    (!d.objeto.exigeArrendamientoConjuntoConLaVivienda || d.arrendadoConjuntamenteConLaVivienda)

/-- [LIVA 20.Uno.23.a´) b´) c´)] Los arrendamientos de terrenos para estacionamiento de vehículos, para
depósito o almacenaje o para instalar elementos de una actividad empresarial y para exposiciones o
publicidad no están exentos. -/
def DatosArrendamiento.excluidoPorElDestinoDelTerreno (d : DatosArrendamiento) : Bool :=
  d.destinadoAEstacionamientoDeVehiculos ||
    d.destinadoADepositoOAlmacenajeOInstalacionDeElementosDeUnaActividadEmpresarial ||
      d.destinadoAExposicionesOPublicidad

/-- [LIVA 20.Uno.23.e´)] Los arrendamientos de apartamentos o viviendas amueblados no están exentos
cuando el arrendador presta servicios propios de la industria hotelera o cuando su duración a favor de
un mismo arrendatario no supera las 30 noches, salvo que se trate de la vivienda en la que el
arrendador tiene su residencia habitual. -/
def DatosArrendamiento.excluidoPorAmuebladoConServiciosHoteleros
    (d : DatosArrendamiento) : Bool :=
  d.amueblado &&
    (d.prestaServiciosComplementariosDeLaIndustriaHotelera ||
      (d.nochesDeDuracionAFavorDeUnMismoArrendatario ≤ 30 &&
        !d.esLaResidenciaHabitualDelArrendador))

/-- [LIVA 20.Uno.23] Exentos los arrendamientos que tengan la consideración de servicios y la
constitución y transmisión de derechos reales de goce o disfrute sobre terrenos, construcciones
agrarias de fincas rústicas, edificios destinados exclusivamente a viviendas o a su posterior
arrendamiento por gestoras o sociedades del régimen especial, con los garajes, anexos y muebles
arrendados conjuntamente, sin las exclusiones de las letras a´) a j´). -/
def exentaArrendamiento (d : DatosArrendamiento) : Bool :=
  (d.esArrendamientoComoPrestacionDeServicios ||
      d.esConstitucionOTransmisionDeDerechoRealDeGoceODisfrute) &&
    d.objetoIncluido &&
    !d.esDerechoRealDeSuperficie &&
    !d.derechoRealSobreBienDeLasLetrasExcluidas &&
    !d.excluidoPorElDestinoDelTerreno &&
    !d.conOpcionDeCompraCuyaEntregaEstaSujetaYNoExenta &&
    !d.excluidoPorAmuebladoConServiciosHoteleros &&
    !(d.paraSerSubarrendado && !d.arrendatarioEsGestoraOSociedadEDAV)

/-- [LIVA 20.Uno.23] Predicado de exención de los arrendamientos y derechos reales de goce. -/
def ExentaArrendamiento (d : DatosArrendamiento) : Prop := exentaArrendamiento d = true

instance (d : DatosArrendamiento) : Decidable (ExentaArrendamiento d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaArrendamiento {} := by decide
example : ExentaArrendamiento { objeto := .terreno } := by decide
example : ExentaArrendamiento { objeto := .construccionAgrariaDeUnaFincaRustica } := by decide
example : ExentaArrendamiento { objeto := .edificioOParteParaSuPosteriorArrendamientoPorGestoraOSociedadEDAV } := by
  decide
example : ExentaArrendamiento { esArrendamientoComoPrestacionDeServicios := false, esConstitucionOTransmisionDeDerechoRealDeGoceODisfrute := true } := by
  decide
example : ¬ ExentaArrendamiento { objeto := .otro } := by decide
example : ¬ ExentaArrendamiento { objeto := .construccionGanaderiaIndependiente } := by decide
example : ¬ ExentaArrendamiento { objeto := .edificioOParteAsimiladoAViviendaSegunLaLAU } := by decide
example : ¬ ExentaArrendamiento { objeto := .garajeOAnexoAccesorioALaVivienda } := by decide
example : ExentaArrendamiento { objeto := .garajeOAnexoAccesorioALaVivienda, arrendadoConjuntamenteConLaVivienda := true } := by
  decide
example : ExentaArrendamiento { objeto := .mueblesArrendadosConjuntamenteConLaVivienda, arrendadoConjuntamenteConLaVivienda := true } := by
  decide
example : ¬ ExentaArrendamiento { objeto := .terreno, destinadoAEstacionamientoDeVehiculos := true } := by
  decide
example : ¬ ExentaArrendamiento { objeto := .terreno, destinadoADepositoOAlmacenajeOInstalacionDeElementosDeUnaActividadEmpresarial := true } := by
  decide
example : ¬ ExentaArrendamiento { objeto := .terreno, destinadoAExposicionesOPublicidad := true } := by
  decide
example : ¬ ExentaArrendamiento { conOpcionDeCompraCuyaEntregaEstaSujetaYNoExenta := true } := by decide
example : ¬ ExentaArrendamiento { amueblado := true, prestaServiciosComplementariosDeLaIndustriaHotelera := true } := by
  decide
example : ¬ ExentaArrendamiento { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 30 } := by
  decide
example : ExentaArrendamiento { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 31 } := by
  decide
example : ExentaArrendamiento
    { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 30,
      esLaResidenciaHabitualDelArrendador := true } := by decide
example : ¬ ExentaArrendamiento
    { amueblado := true, prestaServiciosComplementariosDeLaIndustriaHotelera := true,
      esLaResidenciaHabitualDelArrendador := true } := by decide
example : ¬ ExentaArrendamiento { paraSerSubarrendado := true } := by decide
example : ExentaArrendamiento { paraSerSubarrendado := true, arrendatarioEsGestoraOSociedadEDAV := true } := by
  decide
example : ¬ ExentaArrendamiento { esDerechoRealDeSuperficie := true } := by decide
example : ¬ ExentaArrendamiento { derechoRealSobreBienDeLasLetrasExcluidas := true } := by decide

/-- [LIVA 20.Uno.23.e´)] Treinta noches a favor de un mismo arrendatario son el límite: con treinta la
exención no aplica y con treinta y una sí, salvo que sea la vivienda habitual del arrendador. -/
theorem treintaNochesSonElLimite :
    ¬ exentaArrendamiento { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 30 } ∧
      exentaArrendamiento { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 31 } := by
  decide

/-- [LIVA 20.Uno.23.e´)] La residencia habitual del arrendador exime el arrendamiento amueblado de
corta duración, pero no el que lleva aparejados servicios de la industria hotelera. -/
theorem residenciaHabitualDelArrendador :
    exentaArrendamiento
        { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 5,
          esLaResidenciaHabitualDelArrendador := true } ∧
      ¬ exentaArrendamiento
        { amueblado := true, nochesDeDuracionAFavorDeUnMismoArrendatario := 5,
          prestaServiciosComplementariosDeLaIndustriaHotelera := true,
          esLaResidenciaHabitualDelArrendador := true } := by
  decide

/-- [LIVA 20.Uno.23.b)] El garaje no está exento si se arrienda solo, y sí cuando se arrienda
conjuntamente con la vivienda. -/
theorem garajeSoloNoExento :
    ¬ exentaArrendamiento { objeto := .garajeOAnexoAccesorioALaVivienda } ∧
      exentaArrendamiento
        { objeto := .garajeOAnexoAccesorioALaVivienda, arrendadoConjuntamenteConLaVivienda := true } := by
  decide

/-- [LIVA 20.Uno.23.j´)] La constitución o transmisión de un derecho real de superficie no está exenta,
aunque recaiga sobre una vivienda. -/
theorem superficieNoExenta (d : DatosArrendamiento) (h : d.esDerechoRealDeSuperficie = true) :
    ¬ ExentaArrendamiento d := by
  unfold ExentaArrendamiento exentaArrendamiento
  rw [h]
  simp

/-- [LIVA 20.Uno.23.f´)] El arrendamiento para subarrendar no está exento, salvo el realizado de
acuerdo con la letra b) por una gestora o una sociedad del régimen especial. -/
theorem subarriendoNoExento (d : DatosArrendamiento)
    (h : d.paraSerSubarrendado = true) (hg : d.arrendatarioEsGestoraOSociedadEDAV = false) :
    ¬ ExentaArrendamiento d := by
  unfold ExentaArrendamiento exentaArrendamiento
  rw [h, hg]
  simp

/-- [LIVA 20.Uno.23] Basta con que la operación sea un arrendamiento que tenga la consideración de
prestación de servicios del art. 11: si el bien está incluido y no concurre ninguna de las exclusiones
de las letras a´) a j´), el arrendamiento está exento sin necesidad de constituir un derecho real. -/
theorem arrendamientoComoServicioExento (d : DatosArrendamiento)
    (ha : d.esArrendamientoComoPrestacionDeServicios = true)
    (hi : d.objetoIncluido = true) (h1 : d.esDerechoRealDeSuperficie = false)
    (h2 : d.derechoRealSobreBienDeLasLetrasExcluidas = false)
    (h3 : d.excluidoPorElDestinoDelTerreno = false)
    (h4 : d.conOpcionDeCompraCuyaEntregaEstaSujetaYNoExenta = false)
    (h5 : d.excluidoPorAmuebladoConServiciosHoteleros = false)
    (h6 : (d.paraSerSubarrendado && !d.arrendatarioEsGestoraOSociedadEDAV) = false) :
    ExentaArrendamiento d := by
  unfold ExentaArrendamiento exentaArrendamiento
  rw [ha, hi, h1, h2, h3, h4, h5, h6]
  rfl

/-! ## Números 24.º a 28.º: bienes sin derecho a deducción, derechos de autor y partidos políticos -/

/-- [LIVA 20.Uno.24] Datos de la entrega de bienes utilizados en operaciones exentas del artículo. -/
structure DatosBienUsadoEnOperacionesExentas where
  /-- El bien lo utilizó el transmitente en la realización de operaciones exentas de este artículo. -/
  utilizadoPorElTransmitenteEnOperacionesExentasDelArticulo : Bool := true
  /-- Al sujeto pasivo se le atribuyó el derecho a efectuar la deducción total o parcial del impuesto
  soportado al adquirir, afectar o importar los bienes o sus elementos componentes. -/
  seLeAtribuyoElDerechoALaDeduccionTotalOParcial : Bool := false
  /-- Utilizó los bienes o servicios adquiridos exclusivamente en la realización de operaciones exentas
  que no originan el derecho a la deducción. -/
  losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion : Bool := false
  /-- Fue de aplicación la regla de prorrata. -/
  fueDeAplicacionLaReglaDeProrrata : Bool := false
  /-- El bien es un bien de inversión y la entrega se realiza durante su período de regularización. -/
  bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion : Bool := false
  /-- Resultan procedentes las exenciones de los números 20.º y 22.º de este apartado. -/
  procedenLasExencionesDeLosNumerosVeinteOVeintidos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.24] Párrafo segundo: se considera que no se atribuyó el derecho a la deducción parcial
cuando los bienes se utilizaron exclusivamente en operaciones exentas que no originan derecho a la
deducción, aunque hubiera sido de aplicación la regla de prorrata. -/
def DatosBienUsadoEnOperacionesExentas.seLeAtribuyoElDerechoALaDeduccion
    (d : DatosBienUsadoEnOperacionesExentas) : Bool :=
  d.seLeAtribuyoElDerechoALaDeduccionTotalOParcial &&
    !d.losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion

/-- [LIVA 20.Uno.24] Exentas las entregas de bienes utilizados por el transmitente en operaciones
exentas de este artículo cuando no se le atribuyó el derecho a la deducción total o parcial, sin los
bienes de inversión en su período de regularización y sin los supuestos en que proceden las exenciones
de los números 20.º y 22.º. -/
def exentaEntregaDeBienUsadoEnOperacionesExentas
    (d : DatosBienUsadoEnOperacionesExentas) : Bool :=
  d.utilizadoPorElTransmitenteEnOperacionesExentasDelArticulo &&
    !d.seLeAtribuyoElDerechoALaDeduccion &&
    !d.bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion &&
    !d.procedenLasExencionesDeLosNumerosVeinteOVeintidos

/-- [LIVA 20.Uno.24] Predicado de exención de la entrega de bienes usados en operaciones exentas. -/
def ExentaEntregaDeBienUsadoEnOperacionesExentas
    (d : DatosBienUsadoEnOperacionesExentas) : Prop :=
  exentaEntregaDeBienUsadoEnOperacionesExentas d = true

instance (d : DatosBienUsadoEnOperacionesExentas) :
    Decidable (ExentaEntregaDeBienUsadoEnOperacionesExentas d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaEntregaDeBienUsadoEnOperacionesExentas {} := by decide
example : ¬ ExentaEntregaDeBienUsadoEnOperacionesExentas
    { seLeAtribuyoElDerechoALaDeduccionTotalOParcial := true } := by decide
example : ExentaEntregaDeBienUsadoEnOperacionesExentas
    { seLeAtribuyoElDerechoALaDeduccionTotalOParcial := true,
      losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion := true } := by
  decide
example : ¬ ExentaEntregaDeBienUsadoEnOperacionesExentas
    { bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion := true } := by decide
example : ¬ ExentaEntregaDeBienUsadoEnOperacionesExentas
    { procedenLasExencionesDeLosNumerosVeinteOVeintidos := true } := by decide
example : ¬ ExentaEntregaDeBienUsadoEnOperacionesExentas
    { utilizadoPorElTransmitenteEnOperacionesExentasDelArticulo := false } := by decide

/-- [LIVA 20.Uno.24] El párrafo segundo deshace la prorrata: si los bienes se utilizaron exclusivamente
en operaciones exentas que no originan derecho a la deducción, no se entiende atribuida la deducción
parcial y la entrega está exenta. -/
theorem utilizacionExclusivaEnOperacionesExentasDeshaceLaProrrata
    (d : DatosBienUsadoEnOperacionesExentas)
    (h : d.losUtilizoExclusivamenteEnOperacionesExentasQueNoOriginanDerechoALaDeduccion = true) :
    d.seLeAtribuyoElDerechoALaDeduccion = false := by
  unfold DatosBienUsadoEnOperacionesExentas.seLeAtribuyoElDerechoALaDeduccion
  rw [h]
  simp

/-- [LIVA 20.Uno.24] La eventual aplicación de la regla de prorrata es indiferente: la deducción que se
entiende atribuida no cambia al aplicarla. -/
theorem laProrrataNoAlteraLaDeduccionAtribuida (d : DatosBienUsadoEnOperacionesExentas) :
    d.seLeAtribuyoElDerechoALaDeduccion =
      { d with fueDeAplicacionLaReglaDeProrrata := true }.seLeAtribuyoElDerechoALaDeduccion :=
  rfl

/-- [LIVA 20.Uno.24.a)] Los bienes de inversión entregados durante su período de regularización no
están exentos por este número. -/
theorem bienDeInversionEnRegularizacionNoExento (d : DatosBienUsadoEnOperacionesExentas)
    (h : d.bienDeInversionEntregadoDuranteSuPeriodoDeRegularizacion = true) :
    ¬ ExentaEntregaDeBienUsadoEnOperacionesExentas d := by
  unfold ExentaEntregaDeBienUsadoEnOperacionesExentas exentaEntregaDeBienUsadoEnOperacionesExentas
  rw [h]
  simp

/-- [LIVA 20.Uno.25] Datos de la entrega de bienes cuya adquisición, afectación o importación determinó
la exclusión total del derecho a deducir de los arts. 95 y 96. -/
structure DatosBienConExclusionTotalDelDerechoADeducir where
  /-- La adquisición, afectación o importación del bien o de sus elementos componentes determinó la
  exclusión total del derecho a deducir en favor del transmitente (arts. 95 y 96). -/
  determinoLaExclusionTotalDelDerechoADeducir : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.25] Exentas las entregas de bienes cuya adquisición, afectación o importación o la de
sus elementos componentes hubiera determinado la exclusión total del derecho a deducir. -/
def exentaEntregaDeBienConExclusionTotalDelDerechoADeducir
    (d : DatosBienConExclusionTotalDelDerechoADeducir) : Bool :=
  d.determinoLaExclusionTotalDelDerechoADeducir

/-- [LIVA 20.Uno.25] Predicado de exención de la entrega de bienes con exclusión total. -/
def ExentaEntregaDeBienConExclusionTotalDelDerechoADeducir
    (d : DatosBienConExclusionTotalDelDerechoADeducir) : Prop :=
  exentaEntregaDeBienConExclusionTotalDelDerechoADeducir d = true

instance (d : DatosBienConExclusionTotalDelDerechoADeducir) :
    Decidable (ExentaEntregaDeBienConExclusionTotalDelDerechoADeducir d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaEntregaDeBienConExclusionTotalDelDerechoADeducir {} := by decide
example : ¬ ExentaEntregaDeBienConExclusionTotalDelDerechoADeducir
    { determinoLaExclusionTotalDelDerechoADeducir := false } := by decide

/-- [LIVA 20.Uno.26] Profesión del prestador de los servicios del número 26.º. -/
inductive ProfesionArtistica where
  /-- Artistas plásticos. -/
  | artistasPlasticos
  /-- Escritores. -/
  | escritores
  /-- Colaboradores literarios, gráficos y fotográficos de periódicos y revistas. -/
  | colaboradoresLiterariosGraficosYFotograficos
  /-- Compositores musicales. -/
  | compositoresMusicales
  /-- Autores de obras teatrales y de argumento, adaptación, guión y diálogos de obras audiovisuales. -/
  | autoresDeObrasTeatralesYDeArgumentoGuionYDialogos
  /-- Traductores y adaptadores. -/
  | traductoresYAdaptadores
  /-- Cualquier otra profesión. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.26] ¿La profesión está comprendida en el precepto? -/
def ProfesionArtistica.cubierta : ProfesionArtistica → Bool
  | .otra => false
  | _ => true

/-- [LIVA 20.Uno.26] Datos de los servicios profesionales del número 26.º. -/
structure DatosServicioProfesionalArtistico where
  /-- Profesión del prestador. -/
  profesion : ProfesionArtistica := .escritores
  /-- El servicio profesional es propio de esa profesión. -/
  esServicioProfesionalDeLaProfesion : Bool := true
  /-- La contraprestación consiste en derechos de autor. -/
  laContraprestacionConsisteEnDerechosDeAutor : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.26] Exentos los servicios profesionales, incluidos aquéllos cuya contraprestación
consista en derechos de autor, prestados por artistas plásticos, escritores, colaboradores literarios,
gráficos y fotográficos de periódicos y revistas, compositores musicales, autores de obras teatrales y
de argumento, adaptación, guión y diálogos de obras audiovisuales, traductores y adaptadores. -/
def exentaServicioProfesionalArtistico (d : DatosServicioProfesionalArtistico) : Bool :=
  d.profesion.cubierta && d.esServicioProfesionalDeLaProfesion

/-- [LIVA 20.Uno.26] Predicado de exención de los servicios profesionales artísticos. -/
def ExentaServicioProfesionalArtistico (d : DatosServicioProfesionalArtistico) : Prop :=
  exentaServicioProfesionalArtistico d = true

instance (d : DatosServicioProfesionalArtistico) : Decidable (ExentaServicioProfesionalArtistico d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaServicioProfesionalArtistico {} := by decide
example : ExentaServicioProfesionalArtistico
    { profesion := .autoresDeObrasTeatralesYDeArgumentoGuionYDialogos, laContraprestacionConsisteEnDerechosDeAutor := true } := by
  decide
example : ¬ ExentaServicioProfesionalArtistico { profesion := .otra } := by decide
example : ¬ ExentaServicioProfesionalArtistico { esServicioProfesionalDeLaProfesion := false } := by
  decide

/-- [LIVA 20.Uno.26] La contraprestación en derechos de autor no altera la exención: el precepto la
incluye expresamente. -/
theorem derechosDeAutorNoAlteranLaExencion (d : DatosServicioProfesionalArtistico) :
    exentaServicioProfesionalArtistico { d with laContraprestacionConsisteEnDerechosDeAutor := true } =
      exentaServicioProfesionalArtistico { d with laContraprestacionConsisteEnDerechosDeAutor := false } :=
  rfl

/-- [LIVA 20.Uno.28] Datos de las operaciones de los partidos políticos. -/
structure DatosOperacionDePartidoPolitico where
  /-- La operación la realiza un partido político. -/
  realizadaPorUnPartidoPolitico : Bool := true
  /-- Se realiza con motivo de manifestaciones destinadas a reportarle un apoyo financiero para el
  cumplimiento de su finalidad específica. -/
  conMotivoDeManifestacionesDeApoyoFinancieroParaSuFinalidadEspecifica : Bool := true
  /-- Las manifestaciones están organizadas en su exclusivo beneficio. -/
  organizadasEnSuExclusivoBeneficio : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Uno.28] Exentas las prestaciones de servicios y entregas de bienes realizadas por los
partidos políticos con motivo de manifestaciones destinadas a reportarles un apoyo financiero para el
cumplimiento de su finalidad específica y organizadas en su exclusivo beneficio. -/
def exentaOperacionDePartidoPolitico (d : DatosOperacionDePartidoPolitico) : Bool :=
  d.realizadaPorUnPartidoPolitico &&
    d.conMotivoDeManifestacionesDeApoyoFinancieroParaSuFinalidadEspecifica &&
      d.organizadasEnSuExclusivoBeneficio

/-- [LIVA 20.Uno.28] Predicado de exención de las operaciones de los partidos políticos. -/
def ExentaOperacionDePartidoPolitico (d : DatosOperacionDePartidoPolitico) : Prop :=
  exentaOperacionDePartidoPolitico d = true

instance (d : DatosOperacionDePartidoPolitico) : Decidable (ExentaOperacionDePartidoPolitico d) :=
  inferInstanceAs (Decidable (_ = true))

example : ExentaOperacionDePartidoPolitico {} := by decide
example : ¬ ExentaOperacionDePartidoPolitico { realizadaPorUnPartidoPolitico := false } := by decide
example : ¬ ExentaOperacionDePartidoPolitico
    { organizadasEnSuExclusivoBeneficio := false } := by decide
example : ¬ ExentaOperacionDePartidoPolitico
    { conMotivoDeManifestacionesDeApoyoFinancieroParaSuFinalidadEspecifica := false } := by decide

/-- [LIVA 20.Uno.28] Una operación de un partido político que no sea una manifestación de apoyo
financiero organizada en su exclusivo beneficio no está exenta. -/
theorem partidoSinManifestacionNoExento (d : DatosOperacionDePartidoPolitico)
    (h : d.conMotivoDeManifestacionesDeApoyoFinancieroParaSuFinalidadEspecifica = false) :
    ¬ ExentaOperacionDePartidoPolitico d := by
  unfold ExentaOperacionDePartidoPolitico exentaOperacionDePartidoPolitico
  rw [h]
  simp

/-! ## Apartado Dos: renuncia a las exenciones inmobiliarias -/

/-- [LIVA 20.Dos] Grado en que se atribuye el derecho a la deducción del impuesto soportado. -/
inductive GradoDeDeduccion where
  /-- Deducción total. -/
  | total
  /-- Deducción parcial. -/
  | parcial
  /-- Ninguna deducción. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIVA 20.Dos] El derecho a la deducción, total o parcial, habilita la renuncia. -/
def GradoDeDeduccion.permiteLaRenuncia : GradoDeDeduccion → Bool
  | .total => true
  | .parcial => true
  | .ninguna => false

/-- [LIVA 20.Dos] Datos de la renuncia a la exención. -/
structure DatosRenuncia where
  /-- Número del apartado Uno cuya exención se renuncia; solo 20.º y 22.º. -/
  numero : NumeroUno := .veinte
  /-- El adquirente es un sujeto pasivo que actúa en el ejercicio de sus actividades empresariales o
  profesionales. -/
  adquirenteEsSujetoPasivoEnEjercicioDeActividadesEmpresarialesOProfesionales : Bool := true
  /-- Derecho a efectuar la deducción total o parcial del impuesto soportado que se le atribuye al
  realizar la adquisición. -/
  deduccionAtribuidaAlRealizarLaAdquisicion : GradoDeDeduccion := .total
  /-- Destino previsible: los bienes adquiridos van a ser utilizados, total o parcialmente, en la
  realización de operaciones que originan el derecho a la deducción. -/
  destinoPrevisibleEnOperacionesQueOriginanDerechoADeduccion : GradoDeDeduccion := .ninguna
  deriving Repr, DecidableEq

/-- [LIVA 20.Dos] La renuncia procede cuando la exención es de los números 20.º o 22.º, el adquirente
es sujeto pasivo en el ejercicio de actividades empresariales o profesionales y se le atribuye el
derecho a la deducción total o parcial al adquirir o, subsidiariamente, por el destino previsible de
los bienes a operaciones que originan el derecho a la deducción. -/
def DatosRenuncia.procede (d : DatosRenuncia) : Bool :=
  d.numero.sujetoARenuncia &&
    d.adquirenteEsSujetoPasivoEnEjercicioDeActividadesEmpresarialesOProfesionales &&
      (d.deduccionAtribuidaAlRealizarLaAdquisicion.permiteLaRenuncia ||
        d.destinoPrevisibleEnOperacionesQueOriginanDerechoADeduccion.permiteLaRenuncia)

/-- [LIVA 20.Dos] Predicado de procedencia de la renuncia. -/
def ProcedeLaRenuncia (d : DatosRenuncia) : Prop := d.procede = true

instance (d : DatosRenuncia) : Decidable (ProcedeLaRenuncia d) :=
  inferInstanceAs (Decidable (_ = true))

example : ProcedeLaRenuncia {} := by decide
example : ProcedeLaRenuncia { numero := .veintidos } := by decide
example : ProcedeLaRenuncia { deduccionAtribuidaAlRealizarLaAdquisicion := .ninguna, destinoPrevisibleEnOperacionesQueOriginanDerechoADeduccion := .parcial } := by
  decide
example : ¬ ProcedeLaRenuncia { numero := .veintitres } := by decide
example : ¬ ProcedeLaRenuncia { numero := .veinte, deduccionAtribuidaAlRealizarLaAdquisicion := .ninguna } := by
  decide
example : ¬ ProcedeLaRenuncia
    { adquirenteEsSujetoPasivoEnEjercicioDeActividadesEmpresarialesOProfesionales := false } := by
  decide

/-- [LIVA 20.Dos] La renuncia solo alcanza a las exenciones de los números 20.º y 22.º: no cabe
renunciar a la de los arrendamientos del 23.º ni a ninguna otra. -/
theorem laRenunciaSoloAlcanzaAInmuebles (d : DatosRenuncia) (h : d.numero.sujetoARenuncia = false) :
    ¬ ProcedeLaRenuncia d := by
  unfold ProcedeLaRenuncia DatosRenuncia.procede
  rw [h]
  simp

/-- [LIVA 20.Dos] El destino previsible solo entra cuando la adquisición no atribuye por sí misma el
derecho a la deducción: quien lo tiene no necesita acudir a él, y quien no lo tiene ni lo prevé no puede
renunciar. -/
theorem destinoPrevisibleSoloSinDeduccionEnLaAdquisicion (d : DatosRenuncia)
    (h : d.deduccionAtribuidaAlRealizarLaAdquisicion = .ninguna)
    (hz : d.numero = .veinte)
    (hs : d.adquirenteEsSujetoPasivoEnEjercicioDeActividadesEmpresarialesOProfesionales = true) :
    d.procede = d.destinoPrevisibleEnOperacionesQueOriginanDerechoADeduccion.permiteLaRenuncia := by
  unfold DatosRenuncia.procede
  rw [hz, hs, h]
  simp [GradoDeDeduccion.permiteLaRenuncia, NumeroUno.sujetoARenuncia]

/-- [LIVA 20.Dos] La renuncia se realiza «en la forma y con los requisitos que se determinen
reglamentariamente»: si no se cumplen, no produce efecto. -/
def renunciaConLosRequisitosReglamentarios (cumpleLosRequisitosReglamentarios : Prop)
    [Decidable cumpleLosRequisitosReglamentarios] (efecto : Bool) : Bool :=
  if cumpleLosRequisitosReglamentarios then efecto else false

/-- [LIVA 20.Dos] Cumplidos los requisitos reglamentarios, la renuncia produce su efecto. -/
theorem renuncia_con_requisitos (efecto : Bool) :
    renunciaConLosRequisitosReglamentarios True efecto = efecto := ite_true efecto false

/-- [LIVA 20.Dos] Sin los requisitos reglamentarios la renuncia no produce efecto alguno. -/
theorem renuncia_sin_requisitos (efecto : Bool) :
    renunciaConLosRequisitosReglamentarios False efecto = false := ite_false efecto false

/-- [LIVA 20.Dos] Renuncia válida: la que procede por los números y la deducción del adquirente y
además cumple la forma reglamentaria. -/
def renunciaValida (d : DatosRenuncia) (cumpleLosRequisitosReglamentarios : Bool := true) : Bool :=
  d.procede && cumpleLosRequisitosReglamentarios

/-- [LIVA 20.Dos] Predicado de renuncia válida. -/
def RenunciaValida (d : DatosRenuncia) (cumpleLosRequisitosReglamentarios : Bool := true) : Prop :=
  renunciaValida d cumpleLosRequisitosReglamentarios = true

instance (d : DatosRenuncia) (c : Bool) : Decidable (RenunciaValida d c) :=
  inferInstanceAs (Decidable (_ = true))

example : RenunciaValida {} := by decide
example : ¬ RenunciaValida {} false := by decide
example : ¬ RenunciaValida { numero := .veintitres } := by decide

/-- [LIVA 20.Dos] Sin la forma reglamentaria la renuncia no es válida aunque concurran los requisitos
subjetivos y objetivos. -/
theorem sin_forma_no_hay_renuncia (d : DatosRenuncia) :
    renunciaValida d false = false := by
  unfold renunciaValida
  simp

/-- [LIVA 20.Dos] Con la renuncia la operación queda sujeta y no exenta: la exención renunciada deja de
aplicarse. Como la renuncia se hace «en la forma y con los requisitos que se determinen
reglamentariamente», sin ellos no hay renuncia y la operación sigue exenta. -/
def DatosRenuncia.quedaSujetaYNoExenta (d : DatosRenuncia)
    (cumpleLosRequisitosReglamentarios : Bool := true) : Bool :=
  renunciaValida d cumpleLosRequisitosReglamentarios

/-- [LIVA 84.Uno.2.º.e)] El adquirente pasa a ser sujeto pasivo en «las entregas exentas a que se
refieren los apartados 20.º y 22.º del artículo 20.Uno en las que el sujeto pasivo hubiera renunciado
a la exención»: la inversión exige la renuncia, y por tanto la forma reglamentaria, de modo que sin
los requisitos no se produce. -/
def DatosRenuncia.hayInversionDelSujetoPasivo (d : DatosRenuncia)
    (cumpleLosRequisitosReglamentarios : Bool := true) : Bool :=
  renunciaValida d cumpleLosRequisitosReglamentarios

example : ({} : DatosRenuncia).quedaSujetaYNoExenta = true := by decide
example : ({} : DatosRenuncia).hayInversionDelSujetoPasivo = true := by decide
/-- Sin la forma reglamentaria ni la operación queda sujeta y no exenta ni el adquirente pasa a ser
sujeto pasivo, aunque concurran el número renunciable y el derecho a la deducción. -/
example : ({} : DatosRenuncia).quedaSujetaYNoExenta false = false := by decide
example : ({} : DatosRenuncia).hayInversionDelSujetoPasivo false = false := by decide

/-- [LIVA 20.Dos] [LIVA 84.Uno.2.º.e)] Con el número renunciable, el adquirente sujeto pasivo en
ejercicio de actividades empresariales o profesionales y el derecho a la deducción total o parcial, la
operación deja de estar exenta y el adquirente pasa a ser sujeto pasivo; en cambio, la misma renuncia
sin la forma reglamentaria no produce la inversión. -/
theorem renunciaEInversionDelSujetoPasivo (d : DatosRenuncia)
    (hnumero : d.numero.sujetoARenuncia = true)
    (hpasivo : d.adquirenteEsSujetoPasivoEnEjercicioDeActividadesEmpresarialesOProfesionales = true)
    (hdeduccion : d.deduccionAtribuidaAlRealizarLaAdquisicion.permiteLaRenuncia = true) :
    d.quedaSujetaYNoExenta = true ∧ d.hayInversionDelSujetoPasivo = true ∧
      d.hayInversionDelSujetoPasivo false = false := by
  unfold DatosRenuncia.quedaSujetaYNoExenta DatosRenuncia.hayInversionDelSujetoPasivo renunciaValida
    DatosRenuncia.procede
  simp [hnumero, hpasivo, hdeduccion]

/-! ## Apartado Tres: entidades o establecimientos de carácter social -/

/-- [LIVA 20.Tres] Datos de una entidad o establecimiento a efectos de su carácter social. -/
structure DatosEntidadDeCaracterSocial where
  /-- Requisito 1.º: carece de finalidad lucrativa. -/
  careceDeFinalidadLucrativa : Bool := true
  /-- Requisito 1.º: dedica los beneficios eventualmente obtenidos al desarrollo de actividades exentas
  de idéntica naturaleza. -/
  dedicaLosBeneficiosAActividadesExentasDeIdenticaNaturaleza : Bool := true
  /-- Requisito 2.º: los cargos de presidente, patrono o representante legal son gratuitos. -/
  losCargosSonGratuitos : Bool := true
  /-- Requisito 2.º: los cargos carecen de interés en los resultados económicos de la explotación por sí
  mismos o a través de persona interpuesta. -/
  losCargosCarecenDeInteresEnLosResultadosEconomicos : Bool := true
  /-- Requisito 3.º: los socios, comuneros o partícipes y sus cónyuges o parientes consanguíneos hasta
  el segundo grado inclusive son destinatarios principales de las operaciones exentas o gozan de
  condiciones especiales en la prestación de los servicios. -/
  losSociosOSusFamiliaresSonDestinatariosPrincipalesOGozanDeCondicionesEspeciales : Bool := false
  /-- La entidad ha sido calificada como entidad o establecimiento privado de carácter social por la
  Administración tributaria. -/
  calificadaPorLaAdministracionTributaria : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 20.Tres.1.º] [LIVA 20.Tres.2.º] Los dos primeros requisitos: carecer de finalidad lucrativa
con destino de los beneficios a actividades exentas de idéntica naturaleza y gratuidad y desinterés de
los cargos. -/
def DatosEntidadDeCaracterSocial.cumpleLosRequisitosPrimeroYSegundo
    (d : DatosEntidadDeCaracterSocial) : Bool :=
  d.careceDeFinalidadLucrativa && d.dedicaLosBeneficiosAActividadesExentasDeIdenticaNaturaleza &&
    d.losCargosSonGratuitos && d.losCargosCarecenDeInteresEnLosResultadosEconomicos

/-- [LIVA 20.Tres.3.º] El tercer requisito no se aplica a las prestaciones de servicios de los números
8.º y 13.º del apartado Uno. -/
def DatosEntidadDeCaracterSocial.cumpleElRequisitoTercero
    (d : DatosEntidadDeCaracterSocial) (esPrestacionDeLosNumerosOchoOTrece : Bool := false) : Bool :=
  esPrestacionDeLosNumerosOchoOTrece ||
    !d.losSociosOSusFamiliaresSonDestinatariosPrincipalesOGozanDeCondicionesEspeciales

/-- [LIVA 20.Tres] Es entidad o establecimiento de carácter social la que cumple los tres requisitos,
sin el tercero cuando se trata de las prestaciones de los números 8.º y 13.º. La calificación de la
Administración no forma parte de los requisitos. -/
def esEntidadDeCaracterSocial (d : DatosEntidadDeCaracterSocial)
    (esPrestacionDeLosNumerosOchoOTrece : Bool := false) : Bool :=
  d.cumpleLosRequisitosPrimeroYSegundo && d.cumpleElRequisitoTercero esPrestacionDeLosNumerosOchoOTrece

/-- [LIVA 20.Tres] Predicado de entidad o establecimiento de carácter social. -/
def EsEntidadDeCaracterSocial (d : DatosEntidadDeCaracterSocial)
    (esPrestacionDeLosNumerosOchoOTrece : Bool := false) : Prop :=
  esEntidadDeCaracterSocial d esPrestacionDeLosNumerosOchoOTrece = true

instance (d : DatosEntidadDeCaracterSocial) (b : Bool) : Decidable (EsEntidadDeCaracterSocial d b) :=
  inferInstanceAs (Decidable (_ = true))

example : EsEntidadDeCaracterSocial {} := by decide
example : ¬ EsEntidadDeCaracterSocial { careceDeFinalidadLucrativa := false } := by decide
example : ¬ EsEntidadDeCaracterSocial { dedicaLosBeneficiosAActividadesExentasDeIdenticaNaturaleza := false } := by
  decide
example : ¬ EsEntidadDeCaracterSocial { losCargosSonGratuitos := false } := by decide
example : ¬ EsEntidadDeCaracterSocial { losCargosCarecenDeInteresEnLosResultadosEconomicos := false } := by
  decide
example : EsEntidadDeCaracterSocial
    { losSociosOSusFamiliaresSonDestinatariosPrincipalesOGozanDeCondicionesEspeciales := true } true := by
  decide
example : ¬ EsEntidadDeCaracterSocial
    { losSociosOSusFamiliaresSonDestinatariosPrincipalesOGozanDeCondicionesEspeciales := true } := by
  decide

/-- [LIVA 20.Tres] La calificación de la Administración tributaria no es constitutiva: la entidad que
cumple los requisitos es de carácter social y sus exenciones se aplican con independencia de que se
haya obtenido la calificación. -/
theorem laCalificacionNoEsConstitutiva (d : DatosEntidadDeCaracterSocial) (b : Bool) :
    esEntidadDeCaracterSocial { d with calificadaPorLaAdministracionTributaria := true } b =
      esEntidadDeCaracterSocial { d with calificadaPorLaAdministracionTributaria := false } b :=
  rfl

/-- [LIVA 20.Tres.3.º] El tercer requisito se exceptúa para las prestaciones de los números 8.º y 13.º:
la entidad cuyos socios son los destinatarios principales sigue siendo de carácter social en esos dos
casos y no en los demás. -/
theorem requisitoTerceroExceptuadoEnOchoYTrece (d : DatosEntidadDeCaracterSocial)
    (h : d.losSociosOSusFamiliaresSonDestinatariosPrincipalesOGozanDeCondicionesEspeciales = true)
    (h2 : d.cumpleLosRequisitosPrimeroYSegundo = true) :
    esEntidadDeCaracterSocial d true = true ∧ esEntidadDeCaracterSocial d false = false := by
  unfold esEntidadDeCaracterSocial DatosEntidadDeCaracterSocial.cumpleElRequisitoTercero
  rw [h2, h]
  simp

/-- [LIVA 20.Tres] La calificación, mientras subsistan las condiciones y requisitos que fundamentan la
exención, es vinculante para la Administración; si desaparecen, deja de ser eficaz. -/
structure CalificacionAdministrativa where
  /-- La entidad ha solicitado la calificación. -/
  solicitada : Bool := true
  /-- La Administración tributaria la ha concedido. -/
  concedida : Bool := true
  /-- Subsisten las condiciones y requisitos que fundamentan la exención. -/
  subsistenLasCondicionesYRequisitos : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 20.Tres] La calificación es eficaz si se ha concedido y subsisten las condiciones y
requisitos; su eficacia está subordinada en todo caso a esa subsistencia. -/
def CalificacionAdministrativa.esEficaz (c : CalificacionAdministrativa) : Bool :=
  c.concedida && c.subsistenLasCondicionesYRequisitos

/-- [LIVA 20.Tres] Predicado de calificación eficaz. -/
def CalificacionEficaz (c : CalificacionAdministrativa) : Prop := c.esEficaz = true

instance (c : CalificacionAdministrativa) : Decidable (CalificacionEficaz c) :=
  inferInstanceAs (Decidable (_ = true))

example : CalificacionEficaz {} := by decide
example : ¬ CalificacionEficaz { concedida := false } := by decide
example : ¬ CalificacionEficaz { subsistenLasCondicionesYRequisitos := false } := by decide

/-- [LIVA 20.Tres] La eficacia de la calificación se subordina a la subsistencia de los requisitos: si
desaparecen, la calificación concedida deja de ser eficaz. -/
theorem calificacionSinSubsistenciaNoEficaz (c : CalificacionAdministrativa)
    (h : c.subsistenLasCondicionesYRequisitos = false) : ¬ CalificacionEficaz c := by
  unfold CalificacionEficaz CalificacionAdministrativa.esEficaz
  rw [h]
  simp

/-! ## Agregador: la exención del art. 20 sobre las operaciones del apartado Uno -/

/-- [LIVA 20.Uno] Operación del apartado Uno con los datos que el precepto usa para su número. -/
inductive Operacion where
  /-- Número 1.º: servicio postal universal. -/
  | postal (datos : DatosPostalUniversal)
  /-- Número 2.º: hospitalización y asistencia sanitaria. -/
  | hospitalizacion (datos : DatosHospitalizacion)
  /-- Número 3.º: asistencia por profesionales médicos o sanitarios. -/
  | asistenciaProfesional (datos : DatosAsistenciaProfesional)
  /-- Número 4.º: elementos del cuerpo humano. -/
  | elementosDelCuerpoHumano (datos : DatosElementosDelCuerpoHumano)
  /-- Número 5.º: estomatólogos, odontólogos y protésicos dentales. -/
  | operacionDental (datos : DatosOperacionDental)
  /-- Número 6.º: servicios de uniones y agrupaciones a sus miembros. -/
  | agrupacionDeMiembros (datos : DatosAgrupacionDeMiembros)
  /-- Número 7.º: operaciones de la Seguridad Social. -/
  | seguridadSocial (datos : DatosSeguridadSocial)
  /-- Número 8.º: asistencia social. -/
  | asistenciaSocial (datos : DatosAsistenciaSocial)
  /-- Número 9.º: educación. -/
  | educacion (datos : DatosEducacion)
  /-- Número 10.º: clases a título particular. -/
  | clasesParticulares (datos : DatosClasesParticulares)
  /-- Número 11.º: cesiones de personal de entidades religiosas. -/
  | cesionDePersonal (datos : DatosCesionDePersonal)
  /-- Número 12.º: entidades sin finalidad lucrativa. -/
  | entidadSinFinalidadLucrativa (datos : DatosEntidadSinFinalidadLucrativa)
  /-- Número 13.º: servicios deportivos. -/
  | servicioDeportivo (datos : DatosServicioDeportivo)
  /-- Número 14.º: actividades culturales. -/
  | actividadCultural (datos : DatosActividadCultural)
  /-- Número 15.º: transporte de enfermos o heridos. -/
  | transporteDeEnfermos (datos : DatosTransporteDeEnfermos)
  /-- Número 16.º: seguros. -/
  | operacionDeSeguro (datos : DatosOperacionDeSeguro)
  /-- Número 17.º: sellos de Correos y efectos timbrados. -/
  | sellosYEfectosTimbrados (datos : DatosSellosYEfectosTimbrados)
  /-- Número 18.º: operaciones financieras. -/
  | operacionFinanciera (datos : DatosOperacionFinanciera)
  /-- Número 19.º: loterías, apuestas y juegos. -/
  | loteriasYApuestas (datos : DatosLoteriasYApuestas)
  /-- Número 20.º: terrenos rústicos y no edificables. -/
  | terreno (datos : DatosTerreno)
  /-- Número 22.º: segundas y ulteriores entregas de edificaciones. -/
  | segundaEntregaDeEdificacion (datos : DatosEntregaDeEdificacion)
  /-- Número 23.º: arrendamientos y derechos reales de goce. -/
  | arrendamiento (datos : DatosArrendamiento)
  /-- Número 24.º: bienes usados en operaciones exentas sin derecho a la deducción. -/
  | bienUsadoEnOperacionesExentas (datos : DatosBienUsadoEnOperacionesExentas)
  /-- Número 25.º: bienes con exclusión total del derecho a deducir. -/
  | bienConExclusionTotalDelDerechoADeducir (datos : DatosBienConExclusionTotalDelDerechoADeducir)
  /-- Número 26.º: servicios profesionales artísticos. -/
  | servicioProfesionalArtistico (datos : DatosServicioProfesionalArtistico)
  /-- Número 28.º: operaciones de los partidos políticos. -/
  | operacionDePartidoPolitico (datos : DatosOperacionDePartidoPolitico)

/-- [LIVA 20.Uno] Número del apartado Uno al que responde cada operación. -/
def Operacion.numero : Operacion → NumeroUno
  | .postal _ => .uno
  | .hospitalizacion _ => .dos
  | .asistenciaProfesional _ => .tres
  | .elementosDelCuerpoHumano _ => .cuatro
  | .operacionDental _ => .cinco
  | .agrupacionDeMiembros _ => .seis
  | .seguridadSocial _ => .siete
  | .asistenciaSocial _ => .ocho
  | .educacion _ => .nueve
  | .clasesParticulares _ => .diez
  | .cesionDePersonal _ => .once
  | .entidadSinFinalidadLucrativa _ => .doce
  | .servicioDeportivo _ => .trece
  | .actividadCultural _ => .catorce
  | .transporteDeEnfermos _ => .quince
  | .operacionDeSeguro _ => .dieciseis
  | .sellosYEfectosTimbrados _ => .diecisiete
  | .operacionFinanciera _ => .dieciocho
  | .loteriasYApuestas _ => .diecinueve
  | .terreno _ => .veinte
  | .segundaEntregaDeEdificacion _ => .veintidos
  | .arrendamiento _ => .veintitres
  | .bienUsadoEnOperacionesExentas _ => .veinticuatro
  | .bienConExclusionTotalDelDerechoADeducir _ => .veinticinco
  | .servicioProfesionalArtistico _ => .veintiseis
  | .operacionDePartidoPolitico _ => .veintiocho

/-- [LIVA 20.Uno] ¿Está exenta la operación de acuerdo con el número del apartado Uno que le
corresponde? -/
def Operacion.exenta (o : Operacion) (c : Criterios := {}) : Bool :=
  match o with
  | .postal d => exentaPostalUniversal d
  | .hospitalizacion d => exentaHospitalizacion d
  | .asistenciaProfesional d => exentaAsistenciaProfesional d
  | .elementosDelCuerpoHumano d => exentaElementosDelCuerpoHumano d
  | .operacionDental d => exentaOperacionDental d
  | .agrupacionDeMiembros d => exentaServiciosDeAgrupacion d c
  | .seguridadSocial d => exentaSeguridadSocial d
  | .asistenciaSocial d => exentaAsistenciaSocial d
  | .educacion d => exentaEducacion d c
  | .clasesParticulares d => exentaClasesParticulares d
  | .cesionDePersonal d => exentaCesionDePersonal d
  | .entidadSinFinalidadLucrativa d => exentaEntidadSinFinalidadLucrativa d
  | .servicioDeportivo d => exentaServicioDeportivo d
  | .actividadCultural d => exentaActividadCultural d
  | .transporteDeEnfermos d => exentaTransporteDeEnfermos d
  | .operacionDeSeguro d => exentaOperacionDeSeguro d
  | .sellosYEfectosTimbrados d => exentaSellosYEfectosTimbrados d
  | .operacionFinanciera d => exentaOperacionFinanciera d
  | .loteriasYApuestas d => exentaLoteriasYApuestas d c
  | .terreno d => exentaTerreno d
  | .segundaEntregaDeEdificacion d => exentaSegundaEntregaDeEdificacion d
  | .arrendamiento d => exentaArrendamiento d
  | .bienUsadoEnOperacionesExentas d => exentaEntregaDeBienUsadoEnOperacionesExentas d
  | .bienConExclusionTotalDelDerechoADeducir d =>
      exentaEntregaDeBienConExclusionTotalDelDerechoADeducir d
  | .servicioProfesionalArtistico d => exentaServicioProfesionalArtistico d
  | .operacionDePartidoPolitico d => exentaOperacionDePartidoPolitico d

/-- [LIVA 20.Uno] Predicado de exención de una operación del art. 20.Uno. -/
def Exenta (o : Operacion) (c : Criterios := {}) : Prop := o.exenta c = true

instance (o : Operacion) (c : Criterios) : Decidable (Exenta o c) :=
  inferInstanceAs (Decidable (_ = true))

example : Exenta (.postal {}) := by decide
example : Exenta (.terreno {}) := by decide
example : Exenta (.segundaEntregaDeEdificacion { aniosDeUtilizacionIninterrumpida := 3 }) := by decide
example : Exenta (.arrendamiento {}) := by decide
example : ¬ Exenta (.hospitalizacion { titularidad := .privadaEnOtroRegimen }) := by decide
example : ¬ Exenta (.terreno { condicion := .solarPorLaLeyDelSuelo }) := by decide
example : ¬ Exenta (.arrendamiento { objeto := .garajeOAnexoAccesorioALaVivienda }) := by decide

/-- [LIVA 20.Uno] El número de la operación y su exención son independientes: la misma operación se
evalúa con el predicado de su número. -/
theorem exenta_es_laDeSuNumero (o : Operacion) (c : Criterios) :
    o.exenta c = true ↔ Exenta o c := Iff.rfl

/-- [LIVA 20.Uno] Ninguna operación de los números 1.º a 19.º y 23.º a 28.º es renunciable: solo las de
los números 20.º y 22.º lo son, y son justamente las dos inmobiliarias. -/
theorem soloLasInmobiliariasSonRenunciables (o : Operacion) :
    o.numero.sujetoARenuncia = true ↔ (o.numero = .veinte ∨ o.numero = .veintidos) :=
  renuncia_solo_veinte_y_veintidos o.numero

/-- [LIVA 20.Uno.20] La entrega de un solar no edificable está exenta y es renunciable. -/
theorem terrenoExentoEsRenunciable :
    Exenta (.terreno { condicion := .solarPorLaLeyDelSuelo, destinadoExclusivamenteAParquesYJardinesPublicosOSuperficiesVialesDeUsoPublico := true }) ∧
      NumeroUno.veinte.sujetoARenuncia = true := by
  decide

/-- [LIVA 20.Dos] La renuncia convierte en sujetas y no exentas las entregas que, sin ella, estarían
exentas por los números 20.º y 22.º: la exención y la renuncia no se aplican a la vez. Cumplida la
forma reglamentaria —el valor por defecto de `cumpleLosRequisitosReglamentarios`—, la renuncia que
procede por sus condiciones sustantivas desplaza la exención. -/
theorem renunciaYExencionIncompatibles (d : DatosRenuncia) (h : ProcedeLaRenuncia d) :
    d.quedaSujetaYNoExenta = true := by
  unfold ProcedeLaRenuncia at h
  unfold DatosRenuncia.quedaSujetaYNoExenta renunciaValida
  rw [h]
  simp

end LeyEspanola.IVA.ExencionesInteriores
