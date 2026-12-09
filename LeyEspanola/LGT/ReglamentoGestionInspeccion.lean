import LeyEspanola.LGT.Tipos

/-!
# Reglamento General de las actuaciones y los procedimientos de gestión e inspección tributaria

Formaliza el Real Decreto 1065/2007, de 27 de julio, por el que se aprueba el Reglamento General de
las actuaciones y los procedimientos de gestión e inspección tributaria y de desarrollo de las normas
comunes de los procedimientos de aplicación de los tributos (RGAT), sobre el texto consolidado
oficial de `fuentes/es/BOE-A-2007-15984.md` (consolidación de 07/10/2026), que desarrolla el título
III de la Ley 58/2003, de 17 de diciembre, General Tributaria. El reglamento numera hasta el art. 208,
con varios artículos bis y ter, además de las disposiciones adicionales, transitoria, derogatoria y
finales; se formalizan las reglas con plazo, cifra o consecuencia jurídica comprobable de los cinco
bloques del encargo: censos y número de identificación fiscal, obligaciones de información,
normas comunes de los procedimientos, procedimientos de gestión y procedimiento de inspección.

Se formaliza:

* Los censos tributarios: los doce censos y registros del art. 3 y cuáles de ellos se integran en el
  Censo de Empresarios, Profesionales y Retenedores y en el de Obligados Tributarios ([RGAT 3.1],
  [RGAT 3.2], [RGAT 3.3], [RGAT 3.4], [RGAT 3.5], [RGAT 3.6], [RGAT 3.7], [RGAT 3.8], [RGAT 3.9],
  [RGAT 3.10], [RGAT 3.11], [RGAT 3.12]), los cuatro datos mínimos de todo censo con el carácter
  condicional del domicilio en el extranjero ([RGAT 2.2]) y el volumen de operaciones del Registro de
  grandes empresas ([RGAT 3.5]).
* Las declaraciones censales: el alta previa al inicio de la actividad ([RGAT 9.4]), la modificación
  y la baja con su mes ([RGAT 10.4], [RGAT 11.2]), la baja por disolución desde la cancelación de los
  asientos ([RGAT 11.3]) y la baja por fallecimiento con seis meses ([RGAT 11.4]); el cambio de
  domicilio fiscal con un mes o con tres según el obligado esté censado o no, y la comunicación del no
  censado fuera de la declaración censal ([RGAT 17.1], [RGAT 17.2]); la solicitud del número dentro
  del mes siguiente a la constitución ([RGAT 23.2]).
* El número de identificación fiscal: la obligación de disponer de él y los medios de acreditación
  ([RGAT 18.1], [RGAT 18.2], [RGAT 18.3]); la composición y las letras iniciales L, K y M de los
  números que asigna la Administración a las personas físicas ([RGAT 19.2], [RGAT 20.2]) frente al
  número de las personas jurídicas, cuya composición el texto deja al Ministro ([RGAT 22.1]); la
  validez del número asignado hasta la comunicación del documento oficial, con el plazo de dos meses,
  y la prevalencia del documento ([RGAT 21.1], [RGAT 21.3]); los plazos de asignación, de audiencia
  para denegar, de aportación de la documentación pendiente y de requerimiento ([RGAT 24.1],
  [RGAT 24.3]); la revocación con sus siete causas, la audiencia de diez días, el efecto sobre el
  certificado de estar al corriente, la baja en los registros y la rehabilitación con silencio
  denegatorio ([RGAT 147.1] a [RGAT 147.8]).
* La utilización del número ante la Administración ([RGAT 26.1]), en los cuatro grupos de operaciones
  con trascendencia tributaria ([RGAT 27.1], [RGAT 27.2]) y en las cuentas y depósitos, con el importe
  inferior a 3.000 euros del cambio de moneda y los quince días ([RGAT 28.2], [RGAT 28.3]).
* La comprobación censal: las tres causas de baja cautelar ([RGAT 144.4]), el mes para iniciar la
  rectificación ([RGAT 145.1]), los diez días de alegaciones ([RGAT 145.3]) y los tres intentos de
  notificación durante más de un año ([RGAT 146.1]).
* La declaración anual de operaciones con terceras personas: los sujetos obligados y las entidades que
  incluyen sus adquisiciones al margen de la actividad ([RGAT 31.1], [RGAT 31.2], [RGAT 31.3]); la
  exclusión de quien no supera la cifra de 3.005,06 euros ni la de 300,51 euros del cobro por cuenta
  de terceros ([RGAT 32.c)]); el contenido con el mismo umbral y el de 300,51 euros de los pagos
  ([RGAT 33.1], [RGAT 33.3], [RGAT 33.4]); los 6.000 euros percibidos en metálico [RGAT 34.1.h)] y
  su traslado a la declaración del año siguiente ([RGAT 35.5]).
* Las declaraciones de bienes y derechos en el extranjero: el límite conjunto de 50.000 euros de las
  cuentas, que se aplica a los dos saldos [RGAT 42 bis.4.e)]; el de los valores, derechos, seguros y
  rentas [RGAT 42 ter.4.c)]; el de los inmuebles y derechos sobre inmuebles ([RGAT 54 bis.6.d)]) y
  el de las monedas virtuales [RGAT 42 quater.5.d)]; el plazo del 1 de enero al 31 de marzo
  ([RGAT 42 bis.5], [RGAT 42 ter.5], [RGAT 42 quater.6], [RGAT 54 bis.7]) y la obligación de volver a
  declarar solo por incremento superior a 20.000 euros o por extinción de la titularidad en el año.
* Las monedas virtuales: la obligación de quien custodia claves, sin umbral de importe ([RGAT 39
  bis.1]); los servicios que obligan y las exclusiones del asesoramiento y de la puesta en contacto
  ([RGAT 39 ter.1]) y las ofertas iniciales ([RGAT 39 ter.3]); la referencia de la información a la
  fecha del cese en la custodia ([RGAT 39 bis.3]).
* Los operadores de plataforma: la declaración del mes de enero ([RGAT 54 ter.6]), la declaración
  negativa del operador excluido ([RGAT 54 ter.2]) y el desglose trimestral de la contraprestación
  [RGAT 54 ter.4.b)] 5.º.
* Las normas comunes: los diez días de comparecencia tras la comunicación de inicio ([RGAT 87.4]) y
  de subsanación ([RGAT 89.1]); los diez días de la documentación anexa ([RGAT 88.7]); la ampliación
  de plazos con el límite de la mitad, la prohibición de una segunda ampliación, los tres requisitos y
  la concesión automática salvo denegación expresa en plazo ([RGAT 91.1], [RGAT 91.2], [RGAT 91.3],
  [RGAT 91.4]) y el aplazamiento de la comparecencia ([RGAT 91.5]); los plazos de audiencia y
  alegaciones de diez y de quince días ([RGAT 96], [RGAT 127.4], [RGAT 145.3], [RGAT 155.3],
  [RGAT 164.4], [RGAT 188.1], [RGAT 194.1]); la prescindibilidad de la audiencia y de la propuesta,
  la manifestación de no alegar y el cierre documental ([RGAT 96.2], [RGAT 96.3], [RGAT 96.4]); el
  cómputo con descuento de interrupciones y dilaciones ([RGAT 102.2]) y la continuación de las
  actuaciones posibles ([RGAT 102.7]); las seis letras del art. 103, con la letra a) desdoblada en
  peticiones a otros órganos (seis meses) y a otros Estados (doce), el tope independiente de doce meses
  de la letra b) y las letras c) a f) sin tope ([RGAT 103]); las nueve dilaciones sin tope
  ([RGAT 104]); las notificaciones en el domicilio, en apartado postal, por comparecencia y por medios
  electrónicos ([RGAT 114.1], [RGAT 114.2], [RGAT 114.3], [RGAT 114.4], [RGAT 115.1],
  [RGAT 115 bis.1]).
* Los procedimientos de gestión: la devolución iniciada a instancia del obligado, el reconocimiento sin
  más trámite, la terminación por inicio de comprobación, la prosecución de la comprobación pese al
  reconocimiento, el límite de la base de los intereses y el descuento de dilaciones ([RGAT 123],
  [RGAT 124.1], [RGAT 124.2], [RGAT 125.1], [RGAT 125.2], [RGAT 125.3], [RGAT 125.4]); la
  rectificación de autoliquidaciones con sus requisitos, la regla del motivo distinto de la
  liquidación provisional, los quince días, los seis meses con silencio desestimatorio, la prohibición
  de nueva liquidación y la terminación por inicio de comprobación ([RGAT 126.2], [RGAT 126.3],
  [RGAT 127.4], [RGAT 128.1], [RGAT 128.3], [RGAT 128.4]); la verificación de datos ([RGAT 155.2],
  [RGAT 155.3], [RGAT 156.1]); la comprobación de valores con la exclusión cuando el obligado se atuvo
  al valor comunicado o publicado, el medio de otras transmisiones del mismo bien y la tasación
  pericial contradictoria —promoción por motivos técnicos, quince días del perito de la
  Administración, diez días para designar perito, un mes de hoja de aprecio, un mes del perito
  tercero, las cinco formas de terminación, el valor que toma la liquidación en cada una y el mes de
  notificación con la exención de intereses— con los umbrales de 120.000 euros y del 10 por ciento de
  [LGT 135.2] ([RGAT 157.1], [RGAT 158.4], [RGAT 159.4], [RGAT 161.1], [RGAT 161.2], [RGAT 161.3],
  [RGAT 161.5], [RGAT 162.1], [RGAT 162.2], [RGAT 162.3], [RGAT 162.4], [RGAT 162.5]); la
  comprobación limitada en cuanto al lugar del examen de la contabilidad, la prescindibilidad de las
  alegaciones y la resolución única por obligación y ámbito ([RGAT 164.2], [RGAT 164.4],
  [RGAT 164.5]); el control de presentación con su caducidad de tres meses ([RGAT 153.1],
  [RGAT 153.5], [RGAT 153.6]).
* El procedimiento de inspección: la entrada y reconocimiento de lugares con el acuerdo de entrada, el
  consentimiento, la autorización judicial y la incorporación del acuerdo a la solicitud ([RGAT
  172.2], [RGAT 172.3], [RGAT 172.4], [RGAT 172.5]); los diez días de los requerimientos de
  comparecencia ([RGAT 180.3]); las medidas cautelares con sus cinco días de alegaciones y quince de
  ratificación ([RGAT 181.2], [RGAT 181.4], [RGAT 181.5]); los períodos de cortesía de al menos siete
  días y de sesenta en total ([RGAT 184.1], [RGAT 184.2]); el efecto interruptivo de la prescripción de
  las actuaciones posteriores al plazo máximo y su comunicación al obligado ([RGAT 184.3]); el acta de
  inspección y su irrecurabilidad ([RGAT 185.2], [RGAT 185.3], [RGAT 185.4]); el acta con acuerdo
  con la garantía del importe de la deuda y la sanción más el 20 por ciento de ambas, el
  desistimiento sin justificante y los diez días hábiles con liquidación tácita ([RGAT 186.5], [RGAT
  186.6], [RGAT 186.7]); el acta de conformidad con el mes, la liquidación tácita, la conformidad
  parcial y la irrevocabilidad ([RGAT 187.2], [RGAT 187.3], [RGAT 187.4]); el acta de disconformidad
  con sus quince días de alegaciones, de rectificación y de puesta de manifiesto ([RGAT 188.1],
  [RGAT 188.3], [RGAT 188.4]); el alcance general o parcial y las clases de liquidación ([RGAT
  178.2], [RGAT 178.3], [RGAT 190.1], [RGAT 190.2]);
  las formas de terminación ([RGAT 189.1], [RGAT 189.4], [RGAT 189.5]); el conflicto en
  la aplicación de la norma ([RGAT 194.1], [RGAT 194.2], [RGAT 194.6]); y los indicios de delito contra
  la Hacienda Pública con el tanto de culpa, la supresión de la audiencia, la abstención de liquidar y
  el plazo restante de seis meses ([RGAT 197 bis.1], [RGAT 197 bis.2], [RGAT 197 bis.3],
  [RGAT 197 ter.1], [RGAT 197 ter.2], [RGAT 197 ter.3]).
* La dispensa de garantía en el aplazamiento y fraccionamiento de las deudas que en su conjunto no
  excedan de 6.000 euros ([RGAT DA2.2]).

Simplificaciones:

* Los plazos en días y en meses se cuentan en días y meses completos, sin festivos ni cómputo de fecha
  a fecha (`diasDeAlegaciones`, `plazoAmpliado`, `diasComputablesDelProcedimiento`). El reglamento usa
  días y meses y su conversión no cambia ninguna regla de este módulo.
  Caso: una audiencia notificada el 30 de abril y no contestada hasta el 10 de mayo se cuenta aquí
  como diez días y está en plazo, sin mirar los festivos de mayo.
  Fuente: arts. 96, 127.4, 155.3, 164.4 y 188.1 RGAT, que fijan «10 días» y «15 días» sin más
  precisión, y art. 102.5 RGAT para el cómputo por días naturales de las interrupciones.
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en
  `LeyEspanola/LGT/Tipos.lean`; las cifras del texto con decimales se transcriben exactas (3.005,06 €
  = `300506`) y no se redondean.
  Caso: el umbral de la declaración de operaciones con terceras personas se comprueba al céntimo, de
  modo que 3.005,06 € no obliga y 3.005,07 € sí.
  Fuente: art. 33.1 RGAT («3.005,06 euros») y la convención de importes de
  `LeyEspanola/LGT/Tipos.lean` (Ley 46/1998, de 17 de diciembre, art. 11).
* La contabilidad, la documentación y los requerimientos se modelan como datos booleanos o listas
  finitas de sucesos, de modo que cada regla del reglamento se decide con `decide`; no se modela el
  contenido material de las declaraciones informativas, que la orden ministerial aprueba.
  Caso: si el obligado se atuvo al valor comunicado por la Administración se decide con un dato
  booleano, sin reconstruir la valoración catastral ni el dictamen del perito.
  Fuente: arts. 30.2 y 157.1 RGAT y las órdenes ministeriales que aprueban los modelos de los arts. 35,
  42 bis.5, 42 ter.5, 54 bis.7 y 54 ter.6.

Interpretaciones:

* El art. 32.c) excluye a los obligados «que no hayan realizado operaciones ... que hayan superado la
  cifra»: se lee que la exclusión se decide contraparte a contraparte y que basta una por encima del
  umbral para que la obligación exista, relacionando solo a las que lo superan (`algunTerceroSuperaElUmbral`).
  Caso: un autónomo con dos clientes de 500 € y de 4.000 € declara solo al segundo; con ninguno por
  encima de 3.005,06 € no presenta la declaración.
  Fuente: arts. 32.c) y 33.1 RGAT («todas aquellas personas o entidades ... con quienes hayan
  efectuado operaciones que en su conjunto ... hayan superado la cifra»).
* El art. 42 bis.4.e) exige, para que no haya obligación, que no superen el límite «los saldos a 31 de
  diciembre» y que «la misma circunstancia concurra en relación con los saldos medios»: se lee que
  superar cualquiera de los dos saldos conjuntos obliga a informar de todas las cuentas, mientras que
  en los demás bloques solo cuenta el valor a 31 de diciembre (`obligacionInicialDeInforme`).
  Caso: cuentas con 20.000 € a 31 de diciembre y 60.000 € de saldo medio del último trimestre obligan
  a informar; un inmueble de 40.000 € no, aunque su valor medio del año sea mayor.
  Fuente: arts. 42 bis.4.e) y 42 ter.4.c) RGAT.
* El art. 147.8 dice que la falta de resolución de la rehabilitación «determinará que la misma se
  entienda denegada»: se lee como silencio negativo automático, y no como un silencio que solo produce
  efectos si la Administración lo aprecia (`rehabilitacionEntendidaDenegada`).
  Caso: solicitada la rehabilitación el 1 de febrero y no resuelta hasta el 5 de mayo, la solicitud se
  entiende denegada y el interesado puede impugnar.
  Fuente: art. 147.8 RGAT y, para el régimen del silencio, el art. 104.3 de la Ley 58/2003, de 17 de
  diciembre, General Tributaria.
* El art. 161.1 exige que los motivos de oposición a la valoración «sólo se refieran a la
  cuantificación de sus elementos técnicos»: se lee que una oposición mixta, con motivos técnicos y
  jurídicos, no se entiende como promoción de la tasación pericial contradictoria
  (`Criterios.oposicionMixtaPromueveTPC`).
  Caso: el obligado alega que la vivienda tiene 90 m² y no 120, y además que no es suya: con la
  lectura adoptada no se promueve la tasación pericial contradictoria.
  Fuente: art. 161.1 RGAT y art. 135 de la Ley 58/2003, de 17 de diciembre, General Tributaria.
* El art. 197 bis.2 permite apreciar los indicios de delito «en cualquier momento, con independencia
  de que se hubiera dictado liquidación administrativa o, incluso, impuesto sanción», pero la
  anotación del texto consolidado declara anulado ese apartado en cuanto lo permite (STS de 25 de
  septiembre de 2019). Se modela la lectura vigente: dictada la liquidación o impuesta la sanción no
  procede pasar el tanto de culpa (`Criterios.indiciosDelitoTrasLiquidacionFirme`).
  Caso: inspección terminada con liquidación firme por el IRPF de 2022 y, después, indicios de delito
  sobre el mismo periodo: con la lectura adoptada no se remite el expediente al Ministerio Fiscal por
  esa vía.
  Fuente: art. 197 bis.2 RGAT y su anotación en el texto consolidado, con la Sentencia del Tribunal
  Supremo de 25 de septiembre de 2019 (`[Ref. BOE-A-2019-16422]`).
* El art. 91.4 concede la ampliación «por la mitad del plazo inicialmente fijado» sin decir cómo se
  redondea cuando el plazo tiene un número impar de días: se adopta el redondeo hacia arriba
  (`Criterios.mitadesHaciaArriba`), que no llega nunca a duplicar el plazo.
  Caso: un plazo de 11 días se amplía en 6 y queda en 17; con el redondeo hacia abajo quedaría en 16.
  Fuente: art. 91.1 y 91.4 RGAT («no exceda de la mitad de dichos plazos»).
* Los arts. 91.3 y 91.4 se leen conjuntamente: los tres requisitos del apartado 3 siguen siendo
  necesarios para que la ampliación se entienda concedida por silencio (`Criterios.ampliacionExigeRequisitos`), de modo que la denegación expresa no es la única forma de que no se conceda.
  Caso: solicitud presentada dos días antes del vencimiento, que el art. 91.3.a) prohíbe: con la
  lectura adoptada no hay ampliación aunque la Administración calle.
  Fuente: arts. 91.3 y 91.4 RGAT.
* El art. 128.4 dice que, transcurridos seis meses sin notificación, «la solicitud podrá entenderse
  desestimada»: se lee como silencio desestimatorio que opera por el solo transcurso del plazo
  (`Criterios.silencioRectificacionDesestimatorio`).
  Caso: solicitud de rectificación con devolución a favor presentada el 10 de enero y resuelta el 20 de
  julio: con la lectura adoptada la solicitud ya estaba desestimada y cabe impugnar.
  Fuente: art. 128.4 RGAT y art. 104.3 de la Ley 58/2003, de 17 de diciembre, General Tributaria.
* El art. 172.3 exige, para entrar en el domicilio constitucionalmente protegido, «el consentimiento
  del interesado o autorización judicial», y el acuerdo de entrada se incorpora a la solicitud de
  autorización: se lee que el acuerdo de entrada por sí solo no habilita la entrada en ese domicilio.
  Caso: el delegado dicta acuerdo de entrada y el obligado se opone sin autorización judicial: no
  procede la entrada.
  Fuente: art. 172.2 y 172.3 RGAT y art. 142.2 de la Ley 58/2003, de 17 de diciembre, General
  Tributaria.
* Los arts. 33.1 y 42 bis.4.e) usan fórmulas opuestas —«hayan superado» y «no superen»—: se leen como
  complementarias, de modo que el importe exactamente igual al umbral no obliga a declarar en ninguno
  de los dos casos (`superaUmbral`, `noSuperaUmbral`).
  Caso: 50.000 € justos de saldo en cuentas en el extranjero no obligan; 50.000,01 € sí.
  Fuente: arts. 33.1 y 42 bis.4.e) RGAT.
* El art. 184.2, párrafo tercero, concede la cortesía «por el periodo solicitado, hasta el límite de los
  60 días como máximo», sin decir qué ocurre cuando lo solicitado ya no cabe entero en lo que resta del
  tope conjunto del art. 184.1: se lee que se concede lo que resta hasta los 60 días y no que la
  solicitud se deniegue (`Criterios.cortesiaSeRecortaAlLimite`).
  Caso: con 7 y 30 días ya concedidos, una tercera solicitud de 30 días se concede recortada a 23; con
  la otra lectura se deniega y el obligado pierde esos 23 días.
  Fuente: arts. 184.1 y 184.2 RGAT («hasta el límite de los 60 días como máximo»).

Lagunas:

* El art. 42 bis.5 mide el incremento de 20.000 euros «respecto de los que determinaron la presentación
  de la última declaración», pero no dice qué ocurre si en un año intermedio no hubo obligación de
  declarar: el modelo compara con la última declaración presentada y deja fuera ese caso.
  Caso: cuentas declaradas con 60.000 €, año siguiente con 10.000 € (sin obligación), y tercer año con
  75.000 €: el modelo no decide si el incremento se mide sobre 60.000 o sobre 10.000.
  Fuente: art. 42 bis.5 RGAT.
* El art. 187.3 permite al órgano competente, dentro del mes, rectificar la propuesta y abrir quince
  días de alegaciones; el texto no dice si esa rectificación impide definitivamente la liquidación
  tácita ni qué ocurre si el nuevo plazo termina después del mes.
  Caso: acta de conformidad firmada el 1 de marzo, acuerdo de rectificación notificado el 25 de marzo y
  alegaciones presentadas el 10 de abril: el modelo no fija el efecto sobre la liquidación tácita.
  Fuente: art. 187.3 RGAT.

Fricción:

* El art. 147.1.c) cuenta los tres meses para iniciar la actividad económica desde la solicitud del
  número de identificación fiscal, mientras que el art. 24.3 cuenta seis meses desde la asignación del
  número provisional para aportar la documentación: dos relojes distintos sobre la misma sociedad.
  Caso: sociedad constituida en enero que pide el número el 10 de enero, lo obtiene el 20 de enero y no
  inicia actividad hasta mayo: los tres meses del art. 147.1.c) vencen en abril, antes de los seis
  meses del art. 24.3.
  Fuente: arts. 24.3 y 147.1.c) RGAT.
* El art. 153.6 fija tres meses de caducidad para el control de presentación de declaraciones, mientras
  que el art. 128.4 fija seis para la rectificación de autoliquidaciones: el modelo tiene por eso dos
  predicados de caducidad distintos y un teorema que los confronta.
  Caso: un control de presentación sin resolución a los cuatro meses ha caducado; una rectificación sin
  resolución a los cuatro meses, no.
  Fuente: arts. 128.4 y 153.6 RGAT.

No formalizado:

* [RGAT único] no formalizado: el artículo único del real decreto se limita a aprobar el reglamento que
  este módulo formaliza.
* [RGAT 1.1] [RGAT 1.2] [RGAT 1.3] no formalizado: delimita el ámbito material y supletorio del
  reglamento, sin plazo ni consecuencia que decidir.
* [RGAT 4] [RGAT 5] [RGAT 6] [RGAT 7] [RGAT 8] no formalizado: enumeran el contenido identificativo
  de cada censo (socios, cónyuges, hijos, establecimientos, actividad) sin regla propia distinta de la
  inclusión obligatoria de datos, que se formaliza por el mínimo del art. 2.2.
* [RGAT 9.1] [RGAT 9.2] [RGAT 9.3] [RGAT 9 bis] [RGAT 9 ter] no formalizado: enumeran los fines de la
  declaración de alta y los datos que recoge (renuncias, opciones y regímenes del IVA y del IRPF) y las
  altas en los registros de operadores de plataforma; se formalizan sus plazos, no el catálogo de
  opciones.
* [RGAT 10 bis] [RGAT 10 ter] [RGAT 11 bis] [RGAT 11 ter] no formalizado: repiten para los registros de
  operadores de plataforma el mes de plazo ya formalizado en el art. 10.4 y en el art. 11.2.
* [RGAT 12] [RGAT 14] [RGAT 15] [RGAT 16] no formalizado: especialidades registrales del alta de
  entidades, exclusión de otras declaraciones censales, sustitución por el Documento Único Electrónico y
  gestión de las declaraciones: trámites de ventanilla sin plazo ni cifra propios.
* [RGAT 13] no formalizado: remite el modelo, lugar y plazo del alta al Ministro de Economía y Hacienda
  «salvo que el plazo esté establecido en este reglamento», que es lo que se formaliza.
* [RGAT 19.1] [RGAT 19.3] [RGAT 20.1] [RGAT 21.2] [RGAT 22.2] [RGAT 22.3] [RGAT 22.4] [RGAT 22.5]
  [RGAT 23.1] [RGAT 23.3] [RGAT 23.4] [RGAT 24.2] [RGAT 24.4] [RGAT 24.5] [RGAT 24.6] no formalizado:
  describen la composición del número, la identificación de menores, los establecimientos permanentes y
  las solicitudes por sectores o departamentos, sin plazo ni consecuencia que decidir más allá de lo
  formalizado.
* [RGAT 25] [RGAT 27.3] [RGAT 28.4] [RGAT 28.5] [RGAT 28.6] [RGAT 28.7] [RGAT 28.8] [RGAT 28.9] no
  formalizado: especialidades del número a efectos del IVA, constancia en matrices de cheques y
  excepciones de no residentes en cuentas y valores, que remiten a la normativa de cada tributo.
* [RGAT 29] no formalizado: obligación de llevar y conservar los libros registro remitida a la normativa
  de cada tributo, sin plazo propio.
* [RGAT 30] no formalizado: describe el marco de las obligaciones de información y la habilitación al
  Ministro para aprobar modelos y plazos.
* [RGAT 33.2] [RGAT 33.5] [RGAT 33.6] [RGAT 34.1.a) a g)] [RGAT 34.2] [RGAT 34.3] [RGAT 34.4] [RGAT
  35.1] [RGAT 35.2] [RGAT 35.3] [RGAT 35.4] no formalizado: enumeran operaciones excluidas y reglas de
  cumplimentación (desglose trimestral, claves de operación, arrendamientos exentos, criterios de
  imputación) sin cifra propia distinta de las umbrales ya formalizados.
* [RGAT 36] [RGAT 37] [RGAT 37 bis] [RGAT 38] [RGAT 38 bis] [RGAT 38 ter] [RGAT 39] [RGAT 39 quater]
  [RGAT 40] [RGAT 41] [RGAT 42] [RGAT 43] [RGAT 44] no formalizado: obligaciones de información sobre
  libros registro, cuentas, tarjetas, valores, seguros, cheques y deuda pública cuyos umbrales y
  contenidos fija la orden ministerial; no deciden ninguna regla del modelo.
* [RGAT 45] [RGAT 46] [RGAT 47] [RGAT 48] [RGAT 49] [RGAT 49 bis] [RGAT 49 ter] no formalizado:
  régimen de los mecanismos transfronterizos de planificación fiscal (señas distintivas, obligados,
  plazos y modificación del art. 46 por el Real Decreto 116/2024), que exige un módulo propio.
* [RGAT 50] [RGAT 51] [RGAT 52] [RGAT 53] [RGAT 54] no formalizado: obligaciones de informar sobre
  entidades, escrituras notariales, subvenciones agrarias, aportaciones a sistemas de previsión social y
  operaciones inmobiliarias, con contenidos fijados por orden ministerial.
* [RGAT 55] [RGAT 56] [RGAT 57] [RGAT 58] no formalizado: requerimientos individualizados de
  información y transmisión de datos con trascendencia tributaria, sin plazo ni cifra propios.
* [RGAT 59] [RGAT 60] [RGAT 61] no formalizado: atribución de competencias, derechos y deberes del
  personal y ejercicio de las facultades, de contenido organizativo.
* [RGAT 62] [RGAT 63] [RGAT 64] [RGAT 65] [RGAT 66] [RGAT 67] [RGAT 68] [RGAT 69] [RGAT 70] [RGAT 71]
  [RGAT 72] [RGAT 73] [RGAT 74] [RGAT 75] [RGAT 76] [RGAT 77] [RGAT 78] [RGAT 79] [RGAT 80] [RGAT 81]
  no formalizado: información y asistencia, consultas escritas, certificados tributarios y colaboración
  social; sus plazos son de la Ley 58/2003 o de las órdenes de desarrollo.
* [RGAT 82] [RGAT 83] [RGAT 84] [RGAT 85] [RGAT 86] no formalizado: utilización de medios electrónicos,
  actuación automatizada, aprobación de aplicaciones y equivalencia de soportes.
* [RGAT 88.1] [RGAT 88.2] [RGAT 88.3] [RGAT 88.4] [RGAT 88.5] [RGAT 88.6] no formalizado: contenido
  formal de la solicitud de iniciación y puesta a disposición de modelos, sin plazo propio.
* [RGAT 90] no formalizado: lugar y horario de las actuaciones, sin plazo ni cifra que decidir.
* [RGAT 92] [RGAT 93] [RGAT 94] [RGAT 95] [RGAT 97] [RGAT 98] [RGAT 99] [RGAT 100] [RGAT 101] no
  formalizado: aportación de documentación, conocimiento del estado del procedimiento, acceso a archivos,
  copias, comunicaciones, diligencias, informes y forma de la resolución.
* [RGAT 102.1] [RGAT 102.3] [RGAT 102.4] [RGAT 102.6] no formalizado: determinan el registro competente,
  la traslación de interrupciones al procedimiento de responsabilidad, la documentación exigida y el
  derecho a conocer el cómputo, sin regla propia distinta de las formalizadas en los apartados 2, 5 y 7.
* [RGAT 105] [RGAT 106] [RGAT 107] [RGAT 108] [RGAT 109] [RGAT 110] [RGAT 111] [RGAT 112] [RGAT 113] no
  formalizado: personas con las que se entienden las actuaciones, representación legal y voluntaria y
  domicilio fiscal, que remiten a los arts. 45 a 48 de la Ley 58/2003.
* [RGAT 115 ter] no formalizado: el precepto está suprimido en el texto consolidado.
* [RGAT 116] [RGAT 117] [RGAT 118] [RGAT 119] [RGAT 120] [RGAT 121] no formalizado: atribución de
  funciones de gestión, presentación de declaraciones y régimen de las complementarias y sustitutivas,
  ya formalizado en `LeyEspanola/LGT/GestionTributaria` sobre los arts. 119 a 122 de la Ley 58/2003.
* [RGAT 122] no formalizado: define las devoluciones derivadas de la normativa de cada tributo por
  remisión al art. 31 de la Ley 58/2003.
* [RGAT 129] [RGAT 130] no formalizado: especialidades de la rectificación de retenciones, ingresos a
  cuenta y cuotas soportadas y de la rectificación de declaraciones y comunicaciones de datos.
* [RGAT 131] [RGAT 132] no formalizado: ejecución de las devoluciones tributarias y su pago o
  compensación.
* [RGAT 133] [RGAT 134] [RGAT 135] [RGAT 136] [RGAT 137] no formalizado: procedimiento iniciado mediante
  declaración, especialidades aduaneras, caducidad y reconocimiento de beneficios fiscales rogados.
* [RGAT 138] [RGAT 139] [RGAT 140] [RGAT 141] [RGAT 142] [RGAT 143] no formalizado: sistema de cuenta
  corriente tributaria, con su propio procedimiento y saldo.
* [RGAT 146.2] [RGAT 148] [RGAT 149] [RGAT 150] [RGAT 151] [RGAT 152] no formalizado: comunicación de la
  rectificación de oficio y procedimiento de comprobación del domicilio fiscal.
* [RGAT 154] no formalizado: control de otras obligaciones formales, remitido a las normas que las
  establecen.
* [RGAT 160] [RGAT 163] no formalizado: examen de datos y reconocimiento personal del bien en la
  comprobación de valores y supuestos de inicio de la comprobación limitada, de contenido descriptivo.
* [RGAT 165] no formalizado: liquidación de intereses cuando la comprobación limitada arroja cantidad a
  devolver, por remisión a los arts. 31 y 32.2 de la Ley 58/2003.
* [RGAT 166] [RGAT 167] [RGAT 168] [RGAT 169] [RGAT 170] [RGAT 171] no formalizado: funciones de los
  órganos de inspección, colaboración entre órganos, personal inspector, planes de inspección y examen
  de la documentación; las funciones de la inspección ya se formalizan en
  `LeyEspanola/LGT/Inspeccion` sobre el art. 141 de la Ley 58/2003.
* [RGAT 173] [RGAT 174] [RGAT 175] [RGAT 176] [RGAT 177] [RGAT 179] no formalizado: obligación de
  atender, lugar de las actuaciones, normas generales de documentación, contenido de las actas,
  iniciación con personación y solicitud de inspección de alcance general.
* [RGAT 191] [RGAT 192] [RGAT 193] [RGAT 195] [RGAT 196] [RGAT 197] no formalizado: liquidación de
  intereses de demora, comprobación de obligaciones formales, estimación indirecta, régimen de
  consolidación fiscal, declaración de responsabilidad y otras actuaciones inspectoras.
* [RGAT 198] [RGAT 199] [RGAT 200] [RGAT 201] [RGAT 202] [RGAT 203] [RGAT 204] [RGAT 205] [RGAT 206]
  [RGAT 207] [RGAT 208] no formalizado: título VI del reglamento sobre asistencia mutua, que exige un
  módulo propio.
* [RGAT DA1] [RGAT DA2.1] [RGAT DT] [RGAT DD] [RGAT DF1] [RGAT DF2] [RGAT DF3] no formalizado:
  disposiciones de efectos transitorios, derogatorios y de entrada en vigor y modificación de otros
  reglamentos.
-/

namespace LeyEspanola.LGT.ReglamentoGestionInspeccion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 91: el apartado 4 concede la ampliación por la mitad «con la presentación en plazo de la
  solicitud, salvo que se notifique de forma expresa la denegación», pero el apartado 3 exige tres
  requisitos «para que la ampliación pueda otorgarse». `true` = los requisitos del apartado 3 siguen
  siendo necesarios y la denegación expresa no es la única salida (lectura adoptada); `false` = la
  ampliación se concede por el solo silencio de la Administración si la solicitud se presentó a tiempo.
  Caso: solicitud presentada dos días antes del vencimiento, que el art. 91.3.a) prohíbe: con `true`
  no hay ampliación aunque la Administración calle; con `false`, sí la hay.
  Fuente: arts. 91.3.a) y 91.4 RGAT (texto consolidado BOE-A-2007-15984). -/
  ampliacionExigeRequisitos : Bool := true
  /-- Art. 91.1: la ampliación «no exceda de la mitad de dichos plazos», sin decir cómo se redondea un
  plazo de número impar de días. `true` = la mitad se redondea hacia arriba (lectura adoptada);
  `false` = hacia abajo.
  Caso: un plazo de 11 días: con `true` se amplía en 6 y queda en 17; con `false` se amplía en 5 y
  queda en 16.
  Fuente: arts. 91.1 y 91.4 RGAT. -/
  mitadesHaciaArriba : Bool := true
  /-- Art. 128.4: transcurridos los seis meses sin notificación expresa «la solicitud podrá entenderse
  desestimada». `true` = el silencio desestimatorio opera por el solo transcurso del plazo (lectura
  adoptada); `false` = es potestativo y la Administración puede resolver después.
  Caso: solicitud de rectificación con devolución presentada el 10 de enero y resuelta el 20 de julio:
  con `true` la solicitud ya estaba desestimada y cabe impugnar; con `false` la resolución tardía sigue
  siendo válida.
  Fuente: art. 128.4 RGAT y art. 104.3 de la Ley 58/2003, de 17 de diciembre, General Tributaria. -/
  silencioRectificacionDesestimatorio : Bool := true
  /-- Art. 161.1: la tasación pericial contradictoria solo se entiende promovida «si los motivos de
  oposición a la valoración sólo se refieren a la cuantificación de sus elementos técnicos». `false` =
  la oposición mixta (técnica y jurídica) no la promueve (lectura adoptada); `true` = sí la promueve.
  Caso: el obligado alega que la vivienda tiene 90 m² y no 120, y además que no es suya: con `false` no
  se promueve la tasación pericial contradictoria.
  Fuente: art. 161.1 RGAT y art. 135 de la Ley 58/2003, de 17 de diciembre, General Tributaria. -/
  oposicionMixtaPromueveTPC : Bool := false
  /-- Art. 197 bis.2: la anotación del texto consolidado anula el apartado en cuanto permite pasar el
  tanto de culpa cuando ya se dictó liquidación administrativa o se impuso sanción (STS de 25 de
  septiembre de 2019). `false` = con liquidación o sanción previas no procede el tanto de culpa (lectura
  adoptada); `true` = se mantiene la redacción original del apartado.
  Caso: inspección terminada con liquidación firme por el IRPF de 2022 y, después, indicios de delito
  sobre el mismo periodo: con `false` no se remite el expediente al Ministerio Fiscal por esa vía.
  Fuente: art. 197 bis.2 RGAT y su anotación con la Sentencia del Tribunal Supremo de 25 de septiembre
  de 2019 (`[Ref. BOE-A-2019-16422]`). -/
  indiciosDelitoTrasLiquidacionFirme : Bool := false
  /-- Art. 135.2 de la Ley 58/2003, aplicado por los arts. 161 y 162 RGAT: la tasación del perito del
  obligado sirve de base si la diferencia con la del perito de la Administración «es igual o inferior a
  120.000 euros y al 10 por ciento de dicha tasación». `false` = basta superar uno de los dos umbrales
  para que haya perito tercero (lectura adoptada, la misma de
  `LeyEspanola/LGT/GestionTributaria`); `true` = hay que superar los dos.
  Caso: valor del perito de la Administración 500.000 € y del obligado 400.000 €: la diferencia es de
  100.000 € y del 20 por ciento de la tasación; con `false` hay perito tercero y con `true` prevalece el
  valor del perito del obligado.
  Fuente: art. 135.2 de la Ley 58/2003, de 17 de diciembre, General Tributaria, y arts. 161 y 162 RGAT. -/
  tercerPeritoSoloSiSuperaAmbosUmbrales : Bool := false
  /-- Art. 184.2, párrafo tercero: la solicitud que cumple los requisitos «se entenderá automáticamente
  concedida por el periodo solicitado, hasta el límite de los 60 días como máximo», sin decir qué pasa
  cuando lo solicitado ya no cabe entero en lo que resta del tope conjunto. `true` = se concede lo que
  resta hasta los 60 días (lectura adoptada); `false` = la solicitud que no cabe entera se deniega.
  Caso: con 7 y 30 días ya concedidos (37), una tercera solicitud de 30: con `true` se conceden 23
  días y con `false` ninguno.
  Fuente: arts. 184.1 y 184.2 RGAT (texto consolidado BOE-A-2007-15984). -/
  cortesiaSeRecortaAlLimite : Bool := true

/-! ## Umbrales, importes y plazos comunes -/

/-- [RGAT 32.c)] [RGAT 33.1] [RGAT 33.3] Cifra de 3.005,06 euros por contraparte y año natural. -/
def umbralOperacionesTercerasPersonas : Centimos := 300506

/-- [RGAT 32.c)] [RGAT 33.4] Cifra de 300,51 euros del cobro por cuenta de terceros. -/
def umbralCobroPorCuentaDeTerceros : Centimos := 30051

/-- [RGAT 34.1.h)] [RGAT 35.5] Importes percibidos en metálico: 6.000 euros. -/
def umbralPagosEnMetalico : Centimos := 600000

/-- [RGAT 42 bis.4.e)] [RGAT 42 ter.4.c)] [RGAT 42 quater.5.d)] [RGAT 54 bis.6.d)] Límite conjunto
de 50.000 euros por bloque de bienes y derechos en el extranjero. -/
def umbralBienesEnElExtranjero : Centimos := 5000000

/-- [RGAT 42 bis.5] [RGAT 42 ter.5] [RGAT 42 quater.6] [RGAT 54 bis.7] Incremento de 20.000 euros
que obliga a volver a declarar. -/
def umbralIncrementoBienesEnElExtranjero : Centimos := 2000000

/-- [RGAT 3.5] Volumen de operaciones del Registro de grandes empresas: 6.010.121,04 euros. -/
def umbralGrandesEmpresas : Centimos := 601012104

/-- [RGAT DA2.2] Deudas que en su conjunto no excedan de 6.000 euros quedan dispensadas de
garantía en el aplazamiento o fraccionamiento. -/
def umbralDeudaSinGarantiaAplazamiento : Centimos := 600000

/-- [RGAT 32.c)] [RGAT 33.1] «hayan superado la cifra»: el umbral se supera en sentido estricto, de
modo que el importe exactamente igual al umbral no obliga a relacionar a la contraparte. -/
def superaUmbral (importe umbral : Centimos) : Bool :=
  decide (umbral < importe)

/-- [RGAT 42 bis.4.e)] [RGAT 42 ter.4.c)] [RGAT 54 bis.6.d)] «no superen»: la obligación de
informar no existe cuando el importe conjunto es igual o inferior al límite. -/
def noSuperaUmbral (importe umbral : Centimos) : Bool :=
  decide (importe ≤ umbral)

theorem superaUmbral_iff (importe umbral : Centimos) :
    superaUmbral importe umbral = true ↔ umbral < importe := by
  unfold superaUmbral
  exact iff_of_eq decide_eq_true_eq

theorem noSuperaUmbral_iff (importe umbral : Centimos) :
    noSuperaUmbral importe umbral = true ↔ importe ≤ umbral := by
  unfold noSuperaUmbral
  exact iff_of_eq decide_eq_true_eq

theorem superaUmbral_irreflexivo (importe : Centimos) : superaUmbral importe importe = false := by
  unfold superaUmbral
  rw [decide_eq_false_iff_not]
  exact Nat.lt_irrefl importe

theorem superaUmbral_monotono {menor mayor umbral : Centimos} (h : superaUmbral menor umbral = true)
    (hm : menor ≤ mayor) : superaUmbral mayor umbral = true := by
  rw [superaUmbral_iff] at h ⊢
  exact Nat.lt_of_lt_of_le h hm

theorem superaUmbral_excluye_noSupera {importe umbral : Centimos}
    (h : superaUmbral importe umbral = true) : noSuperaUmbral importe umbral = false := by
  rw [superaUmbral_iff] at h
  unfold noSuperaUmbral
  rw [decide_eq_false_iff_not]
  exact Nat.not_le_of_lt h

example : superaUmbral (euros 3005 + 6) umbralOperacionesTercerasPersonas = false := by decide
example : superaUmbral (euros 3005 + 7) umbralOperacionesTercerasPersonas = true := by decide
example : superaUmbral (euros 3006) umbralOperacionesTercerasPersonas = true := by decide
example : superaUmbral (euros 3005) umbralOperacionesTercerasPersonas = false := by decide
example : noSuperaUmbral (euros 50000) umbralBienesEnElExtranjero = true := by decide
example : noSuperaUmbral (euros 50001) umbralBienesEnElExtranjero = false := by decide
example : superaUmbral (euros 20001) umbralIncrementoBienesEnElExtranjero = true := by decide
example : superaUmbral (euros 20000) umbralIncrementoBienesEnElExtranjero = false := by decide
example : umbralGrandesEmpresas = 601012104 := by decide
example : umbralCobroPorCuentaDeTerceros = 30051 := by decide
example : umbralPagosEnMetalico = 600000 := by decide

/-! ## Arts. 2 a 8. Los censos tributarios -/

/-- [RGAT 2.1] [RGAT 3] Censos y registros que integran los censos tributarios del ámbito de
competencias del Estado. -/
inductive CensoTributario where
  /-- [RGAT 3.1] Censo de Obligados Tributarios. -/
  | obligadosTributarios
  /-- [RGAT 3.2] Censo de Empresarios, Profesionales y Retenedores. -/
  | empresariosProfesionalesRetenedores
  /-- [RGAT 3.3] Registro de operadores intracomunitarios. -/
  | registroOperadoresIntracomunitarios
  /-- [RGAT 3.4] Registro de devolución mensual. -/
  | registroDevolucionMensual
  /-- [RGAT 3.5] Registro de grandes empresas. -/
  | registroGrandesEmpresas
  /-- [RGAT 3.6] Registro territorial de los impuestos especiales. -/
  | registroTerritorialImpuestosEspeciales
  /-- [RGAT 3.7] Registro de extractores de depósitos fiscales. -/
  | registroExtractoresDepositosFiscales
  /-- [RGAT 3.8] Registro territorial del Impuesto sobre Gases Fluorados de Efecto Invernadero. -/
  | registroTerritorialGasesFluorados
  /-- [RGAT 3.9] Registro territorial del Impuesto sobre los envases de plástico no reutilizables. -/
  | registroTerritorialEnvasesPlastico
  /-- [RGAT 3.10] Registro territorial del Impuesto sobre el depósito de residuos. -/
  | registroTerritorialDepositoResiduos
  /-- [RGAT 3.11] Registro de operadores de plataforma extranjeros no cualificados. -/
  | registroOperadoresPlataformaExtranjeros
  /-- [RGAT 3.12] Registro de otros operadores de plataforma obligados a comunicar información. -/
  | registroOtrosOperadoresPlataforma
  deriving Repr, DecidableEq

/-- [RGAT 3.2] [RGAT 3.3] [RGAT 3.4] [RGAT 3.5] [RGAT 3.7] Los registros que el reglamento declara
expresamente integrados en el Censo de Empresarios, Profesionales y Retenedores. -/
def parteDelCensoDeEmpresarios : CensoTributario → Bool
  | .empresariosProfesionalesRetenedores => true
  | .registroOperadoresIntracomunitarios => true
  | .registroDevolucionMensual => true
  | .registroGrandesEmpresas => true
  | .registroExtractoresDepositosFiscales => true
  | _ => false

/-- [RGAT 3.2] El Censo de Empresarios, Profesionales y Retenedores forma parte del Censo de
Obligados Tributarios, que es el censo de mayor extensión. -/
def parteDelCensoDeObligados : CensoTributario → Bool
  | .obligadosTributarios => true
  | c => parteDelCensoDeEmpresarios c

/-- [RGAT 3.2] Todo registro integrado en el Censo de Empresarios, Profesionales y Retenedores está
también en el Censo de Obligados Tributarios. -/
theorem parte_del_censo_de_empresarios_es_parte_del_de_obligados (c : CensoTributario)
    (h : parteDelCensoDeEmpresarios c = true) : parteDelCensoDeObligados c = true := by
  cases c <;> simp_all [parteDelCensoDeEmpresarios, parteDelCensoDeObligados]

/-- [RGAT 3.6] [RGAT 3.8] El registro territorial de los impuestos especiales y el de gases
fluorados no forman parte, según el texto, del Censo de Empresarios, Profesionales y Retenedores. -/
theorem registros_territoriales_no_integrados :
    parteDelCensoDeEmpresarios .registroTerritorialImpuestosEspeciales = false
      ∧ parteDelCensoDeEmpresarios .registroTerritorialGasesFluorados = false := by
  decide

/-- [RGAT 2.2] Datos que necesariamente incluye cualquier censo tributario. -/
inductive DatoCensal where
  /-- [RGAT 2.2.a)] Nombre y apellidos o razón social o denominación completa y anagrama. -/
  | denominacion
  /-- [RGAT 2.2.b)] Número de identificación fiscal. -/
  | numeroDeIdentificacionFiscal
  /-- [RGAT 2.2.c)] Domicilio fiscal. -/
  | domicilioFiscal
  /-- [RGAT 2.2.d)] Domicilio en el extranjero, «en su caso». -/
  | domicilioEnElExtranjero
  deriving Repr, DecidableEq

/-- [RGAT 2.2] Los cuatro datos del apartado 2, de los que el cuarto solo procede cuando el obligado
tiene domicilio en el extranjero. -/
def datosCensalesNecesarios (tieneDomicilioEnElExtranjero : Bool) : List DatoCensal :=
  match tieneDomicilioEnElExtranjero with
  | true =>
    [.denominacion, .numeroDeIdentificacionFiscal, .domicilioFiscal, .domicilioEnElExtranjero]
  | false => [.denominacion, .numeroDeIdentificacionFiscal, .domicilioFiscal]

/-- [RGAT 2.2] Un censo es completo cuando recoge todos los datos que el apartado 2 exige para ese
obligado. -/
def censoCompleto (tieneDomicilioEnElExtranjero : Bool) (datos : List DatoCensal) : Bool :=
  (datosCensalesNecesarios tieneDomicilioEnElExtranjero).all (fun d => datos.contains d)

/-- [RGAT 2.2.d)] Con domicilio en el extranjero, un censo que no lo recoge está incompleto. -/
theorem censo_sin_domicilio_en_el_extranjero_es_incompleto :
    censoCompleto true [.denominacion, .numeroDeIdentificacionFiscal, .domicilioFiscal] = false := by
  decide

/-- [RGAT 2.2.d)] Sin domicilio en el extranjero bastan los tres datos restantes. -/
theorem censo_sin_domicilio_en_el_extranjero_es_completo :
    censoCompleto false [.domicilioFiscal, .numeroDeIdentificacionFiscal, .denominacion] = true := by
  decide

example : censoCompleto false [.denominacion, .numeroDeIdentificacionFiscal] = false := by decide
example : censoCompleto false [] = false := by decide

/-! ## Arts. 9 a 17. Las declaraciones censales y el domicilio fiscal -/

/-- [RGAT 9] [RGAT 10] [RGAT 11] Clases de declaración censal. -/
inductive ClaseDeclaracionCensal where
  /-- [RGAT 9] Declaración de alta. -/
  | alta
  /-- [RGAT 10] Declaración de modificación. -/
  | modificacion
  /-- [RGAT 11] Declaración de baja. -/
  | baja
  deriving Repr, DecidableEq

/-- [RGAT 9.4] [RGAT 10.4] [RGAT 11.2] [RGAT 11.3] [RGAT 11.4] [RGAT 17.1] [RGAT 17.2]
[RGAT 23.2] Supuestos de declaración censal a los que el reglamento asigna un plazo propio. -/
inductive SupuestoCensal where
  /-- [RGAT 9.4] Alta: con anterioridad al inicio de la actividad, sin plazo en meses. -/
  | altaAntesDeIniciarActividad
  /-- [RGAT 10.4] Modificación: un mes desde el hecho que la determina. -/
  | modificacion
  /-- [RGAT 11.2] Baja: un mes desde que se cumplen las condiciones. -/
  | baja
  /-- [RGAT 11.3] Baja por disolución: un mes desde la cancelación de los asientos. -/
  | bajaPorDisolucion
  /-- [RGAT 11.4] Baja por fallecimiento: seis meses desde el fallecimiento. -/
  | bajaPorFallecimiento
  /-- [RGAT 17.1] Cambio de domicilio fiscal de obligado censado: un mes. -/
  | cambioDomicilioCensado
  /-- [RGAT 17.2] Cambio de domicilio de persona física no censada: tres meses. -/
  | cambioDomicilioNoCensado
  /-- [RGAT 23.2] Solicitud de NIF de persona jurídica: dentro del mes siguiente a la constitución. -/
  | solicitudNIFPersonaJuridica
  deriving Repr, DecidableEq

/-- [RGAT 10.4] [RGAT 11.2] [RGAT 11.3] [RGAT 11.4] [RGAT 17.1] [RGAT 17.2] [RGAT 23.2] Plazo en
meses de cada supuesto; el alta no tiene plazo en meses porque ha de ser anterior al inicio. -/
def SupuestoCensal.plazoMeses : SupuestoCensal → Nat
  | .altaAntesDeIniciarActividad => 0
  | .modificacion => 1
  | .baja => 1
  | .bajaPorDisolucion => 1
  | .bajaPorFallecimiento => 6
  | .cambioDomicilioCensado => 1
  | .cambioDomicilioNoCensado => 3
  | .solicitudNIFPersonaJuridica => 1

/-- [RGAT 9] [RGAT 10] [RGAT 11] Clase de declaración censal de cada supuesto; el cambio de
domicilio de la persona física no censada se comunica en el modelo que se apruebe y no es
declaración censal. -/
def SupuestoCensal.clase : SupuestoCensal → Option ClaseDeclaracionCensal
  | .altaAntesDeIniciarActividad => some .alta
  | .modificacion => some .modificacion
  | .baja => some .baja
  | .bajaPorDisolucion => some .baja
  | .bajaPorFallecimiento => some .baja
  | .cambioDomicilioCensado => some .modificacion
  | .cambioDomicilioNoCensado => none
  | .solicitudNIFPersonaJuridica => some .alta

/-- [RGAT 10.4] [RGAT 11.2] [RGAT 17.1] [RGAT 17.2] Presentación de una declaración censal: el
supuesto, si se presentó antes del hecho y cuántos meses han pasado desde el hecho. -/
structure DeclaracionCensal where
  /-- Supuesto que obliga a declarar. -/
  supuesto : SupuestoCensal
  /-- Si la presentación fue anterior al hecho que la determina. -/
  antesDelHecho : Bool
  /-- Meses transcurridos desde el hecho que determina la presentación. -/
  mesesDesdeElHecho : Nat
  deriving Repr, DecidableEq

/-- [RGAT 9.4] [RGAT 10.4] [RGAT 11.2] [RGAT 11.4] [RGAT 17.1] [RGAT 17.2] La declaración censal
se presenta en plazo si es anterior al hecho (alta) o si no han pasado más meses que los del plazo
propio del supuesto. -/
def presentacionCensalEnPlazo (d : DeclaracionCensal) : Bool :=
  match d.supuesto with
  | .altaAntesDeIniciarActividad => d.antesDelHecho
  | s => decide (d.mesesDesdeElHecho ≤ s.plazoMeses)

/-- [RGAT 9.4] El alta presentada después del inicio de la actividad está fuera de plazo. -/
theorem alta_posterior_al_inicio_fuera_de_plazo (d : DeclaracionCensal)
    (h : d.supuesto = .altaAntesDeIniciarActividad) (h' : d.antesDelHecho = false) :
    presentacionCensalEnPlazo d = false := by
  simp [presentacionCensalEnPlazo, h, h']

/-- [RGAT 11.4] La baja por fallecimiento admite seis meses, más que la baja ordinaria. -/
theorem baja_por_fallecimiento_admite_mas_tiempo :
    SupuestoCensal.plazoMeses .baja < SupuestoCensal.plazoMeses .bajaPorFallecimiento := by
  decide

/-- [RGAT 17.1] [RGAT 17.2] La persona física no censada dispone de tres meses para comunicar el
cambio de domicilio, frente al mes de los obligados censados. -/
theorem cambio_de_domicilio_no_censado_admite_mas_tiempo :
    SupuestoCensal.plazoMeses .cambioDomicilioCensado
      < SupuestoCensal.plazoMeses .cambioDomicilioNoCensado := by
  decide

/-- [RGAT 17.2] El cambio de domicilio de la persona física no censada no se hace mediante
declaración censal. -/
theorem cambio_de_domicilio_no_censado_no_es_declaracion_censal :
    SupuestoCensal.clase .cambioDomicilioNoCensado = none := by
  decide

example : presentacionCensalEnPlazo ⟨.modificacion, false, 1⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.modificacion, false, 2⟩ = false := by decide
example : presentacionCensalEnPlazo ⟨.baja, false, 1⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.baja, false, 0⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.bajaPorFallecimiento, false, 6⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.bajaPorFallecimiento, false, 7⟩ = false := by decide
example : presentacionCensalEnPlazo ⟨.altaAntesDeIniciarActividad, true, 0⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.altaAntesDeIniciarActividad, false, 0⟩ = false := by decide
example : presentacionCensalEnPlazo ⟨.solicitudNIFPersonaJuridica, false, 1⟩ = true := by decide
example : presentacionCensalEnPlazo ⟨.solicitudNIFPersonaJuridica, false, 2⟩ = false := by decide

/-! ## Arts. 19 a 24 y 147. Asignación, validez y revocación del número de identificación fiscal -/

/-- [RGAT 19.1] [RGAT 19.2] [RGAT 20.1] [RGAT 20.2] [RGAT 22.1] Clases de número de identificación
fiscal según su origen. -/
inductive TipoDeNIF where
  /-- [RGAT 19.1] Documento nacional de identidad más carácter de verificación. -/
  | documentoNacionalDeIdentidad
  /-- [RGAT 20.1] Número de identidad de extranjero. -/
  | numeroDeIdentidadDeExtranjero
  /-- [RGAT 19.2] NIF asignado al español residente en el extranjero (letra inicial L). -/
  | asignadoEspanolResidenteEnElExtranjero
  /-- [RGAT 19.2] NIF asignado al español menor de catorce años (letra inicial K). -/
  | asignadoEspanolMenorDeCatorceAnios
  /-- [RGAT 20.2] NIF asignado al extranjero sin número de identidad de extranjero (letra M). -/
  | asignadoExtranjeroSinNumeroDeIdentidad
  /-- [RGAT 22.1] NIF de las personas jurídicas y entidades sin personalidad jurídica. -/
  | asignadoAPersonaJuridica
  deriving Repr, DecidableEq

/-- [RGAT 19.2] [RGAT 20.2] Letra inicial que indica la naturaleza del número. -/
def TipoDeNIF.letraInicial : TipoDeNIF → Option Char
  | .asignadoEspanolResidenteEnElExtranjero => some 'L'
  | .asignadoEspanolMenorDeCatorceAnios => some 'K'
  | .asignadoExtranjeroSinNumeroDeIdentidad => some 'M'
  | _ => none

/-- [RGAT 19.2] [RGAT 20.2] Los nueve caracteres de los números que asigna la Administración a las
personas físicas: letra inicial, siete caracteres alfanuméricos y carácter de verificación. La
composición del número de las personas jurídicas queda a lo que establezca el Ministro
([RGAT 22.1]). -/
def TipoDeNIF.caracteres : TipoDeNIF → Option Nat
  | .asignadoEspanolResidenteEnElExtranjero => some 9
  | .asignadoEspanolMenorDeCatorceAnios => some 9
  | .asignadoExtranjeroSinNumeroDeIdentidad => some 9
  | _ => none

/-- [RGAT 21.1] El número asignado directamente por la Administración a una persona física pierde
validez cuando obtiene el documento nacional de identidad o el número de identidad de extranjero. -/
def TipoDeNIF.cedeAnteElDocumentoOficial : TipoDeNIF → Bool
  | .asignadoEspanolResidenteEnElExtranjero => true
  | .asignadoEspanolMenorDeCatorceAnios => true
  | .asignadoExtranjeroSinNumeroDeIdentidad => true
  | _ => false

theorem letras_L_K_M : TipoDeNIF.letraInicial .asignadoEspanolResidenteEnElExtranjero = some 'L'
    ∧ TipoDeNIF.letraInicial .asignadoEspanolMenorDeCatorceAnios = some 'K'
    ∧ TipoDeNIF.letraInicial .asignadoExtranjeroSinNumeroDeIdentidad = some 'M' := by
  decide

theorem persona_juridica_sin_letra_ni_longitud_fijadas :
    TipoDeNIF.letraInicial .asignadoAPersonaJuridica = none
      ∧ TipoDeNIF.caracteres .asignadoAPersonaJuridica = none := by
  decide

/-- [RGAT 21.1] Plazo de dos meses para comunicar el documento oficial obtenido. -/
def plazoComunicacionDelDocumentoOficialMeses : Nat := 2

/-- [RGAT 21.1] Situación de quien dispone de un número asignado por la Administración y obtiene el
documento oficial. -/
structure SituacionDelNIF where
  /-- Tipo de número de que se dispone. -/
  tipo : TipoDeNIF
  /-- Si ya se ha obtenido el DNI o el número de identidad de extranjero. -/
  tieneDocumentoOficial : Bool
  /-- Si se ha comunicado el nuevo número a la Administración dentro de los dos meses. -/
  comunicadoEnPlazo : Bool
  deriving Repr, DecidableEq

/-- [RGAT 21.1] El número asignado por la Administración sigue surtiendo efectos hasta la fecha de
comunicación del nuevo; solo a partir de ahí decae. -/
def nifAsignadoSigueVigente (s : SituacionDelNIF) : Bool :=
  !(s.tipo.cedeAnteElDocumentoOficial) || !s.tieneDocumentoOficial || !s.comunicadoEnPlazo

/-- [RGAT 21.1] Mientras no haya documento oficial, el número asignado sigue vigente. -/
theorem sin_documento_oficial_el_nif_asignado_vige (s : SituacionDelNIF)
    (h : s.tieneDocumentoOficial = false) : nifAsignadoSigueVigente s = true := by
  simp [nifAsignadoSigueVigente, h]

/-- [RGAT 21.1] Obtenido y comunicado el documento oficial, el número asignado a una persona física
deja de estar vigente. -/
theorem con_documento_y_comunicado_el_nif_asignado_decae (s : SituacionDelNIF)
    (ht : s.tipo.cedeAnteElDocumentoOficial = true) (hd : s.tieneDocumentoOficial = true)
    (hc : s.comunicadoEnPlazo = true) : nifAsignadoSigueVigente s = false := by
  simp [nifAsignadoSigueVigente, ht, hd, hc]

/-- [RGAT 21.3] Si se detecta que se dispone a la vez de número asignado y de documento oficial,
prevalece el documento oficial. -/
def prevaleceElDocumentoOficial (tieneDocumentoOficial : Bool) : Bool :=
  tieneDocumentoOficial

/-- [RGAT 21.3] Prevaleciendo el documento oficial, subsiste el deber de comunicar el número válido
a todas las personas o entidades a las que deba constar. -/
def subsisteElDeberDeComunicarElNIFValido : Bool := true

/-- [RGAT 21.1] La comunicación del nuevo número se hace dentro de los dos meses. -/
def comunicacionDelDocumentoEnPlazo (meses : Nat) : Bool :=
  decide (meses ≤ plazoComunicacionDelDocumentoOficialMeses)

example : comunicacionDelDocumentoEnPlazo 2 = true := by decide
example : comunicacionDelDocumentoEnPlazo 3 = false := by decide
example : prevaleceElDocumentoOficial true = true := by decide
example : prevaleceElDocumentoOficial false = false := by decide

/-- [RGAT 24.1] Plazo para asignar el número de identificación fiscal: 10 días. -/
def diasAsignacionDelNIF : Nat := 10

/-- [RGAT 24.1] Plazo de audiencia previa a la denegación del número: 10 días. -/
def diasAudienciaDenegacionDelNIF : Nat := 10

/-- [RGAT 24.3] Plazo para aportar la documentación pendiente del número provisional: un mes. -/
def mesesAportacionDocumentacionPendiente : Nat := 1

/-- [RGAT 24.3] Plazo desde la asignación del número provisional tras el que cabe requerir: seis
meses. -/
def mesesAntesDeRequerirDocumentacion : Nat := 6

/-- [RGAT 24.3] Plazo del requerimiento de documentación pendiente: 10 días. -/
def diasRequerimientoDocumentacion : Nat := 10

/-- [RGAT 22.1] El número de las personas jurídicas es invariable salvo cambio de forma jurídica o
de nacionalidad. -/
def elNIFDeLaPersonaJuridicaEsInvariable (cambiaFormaJuridicaONacionalidad : Bool) : Bool :=
  !cambiaFormaJuridicaONacionalidad

/-- [RGAT 22.2] Cada establecimiento permanente con actividades claramente diferenciadas solicita
un número distinto. -/
def establecimientoPermanenteConNIFPropio (actividadesClaramenteDiferenciadas : Bool) : Bool :=
  actividadesClaramenteDiferenciadas

/-- [RGAT 147.1] Causas de revocación del número de identificación fiscal. -/
inductive CausaDeRevocacionDelNIF where
  /-- [RGAT 147.1.a)] Las causas de rectificación de oficio del art. 146.1.b), c) y d). -/
  | causaDeRectificacionDeOficio
  /-- [RGAT 147.1.b)] Haber comunicado el desarrollo de actividades económicas inexistentes. -/
  | actividadesEconomicasInexistentes
  /-- [RGAT 147.1.c)] No iniciar la actividad económica en los tres meses siguientes. -/
  | noInicioDeLaActividadEnTresMeses
  /-- [RGAT 147.1.d)] Un mismo capital para constituir una pluralidad de sociedades. -/
  | mismoCapitalParaVariasSociedades
  /-- [RGAT 147.1.e)] Comunicar un domicilio aparente o falso. -/
  | domicilioAparenteOFalso
  /-- [RGAT 147.1.f)] Incumplir durante cuatro ejercicios el depósito de las cuentas anuales. -/
  | cuentasAnualesNoDepositadas
  /-- [RGAT 147.1.g)] Baja cautelar de la disposición adicional vigésima quinta de la LGT. -/
  | bajaCautelarDeLaDisposicionAdicionalVigesimaQuinta
  deriving Repr, DecidableEq

/-- [RGAT 147.1] Basta que se acredite una causa para que la revocación sea posible. -/
def revocacionDelNIFProcede (causa : Option CausaDeRevocacionDelNIF) : Bool :=
  causa.isSome

/-- [RGAT 147.6] Las mismas causas habilitan para denegar el número antes de asignarlo. -/
def denegacionDelNIFProcede (causa : Option CausaDeRevocacionDelNIF) : Bool :=
  causa.isSome

/-- [RGAT 147.6] Denegación y revocación comparten presupuesto: lo que permite revocar permite
denegar. -/
theorem denegacion_y_revocacion_coinciden (causa : Option CausaDeRevocacionDelNIF) :
    denegacionDelNIFProcede causa = revocacionDelNIFProcede causa := rfl

/-- [RGAT 147.1.c)] Plazo de tres meses para iniciar la actividad económica. -/
def mesesParaIniciarLaActividad : Nat := 3

/-- [RGAT 147.1.f)] Cuatro ejercicios consecutivos sin depositar las cuentas anuales. -/
def ejerciciosSinDepositarCuentasAnuales : Nat := 4

/-- [RGAT 147.2] Audiencia previa al acuerdo de revocación: 10 días. -/
def diasAudienciaRevocacionDelNIF : Nat := 10

/-- [RGAT 147.5] La revocación impide emitir el certificado de estar al corriente. -/
def revocacionPermiteCertificadoDeCorriente : Bool := false

/-- [RGAT 147.7] La revocación determina la baja en los registros que se enumeran. -/
def revocacionDaDeBajaEnLosRegistros : Bool := true

/-- [RGAT 147.1.c)] La sociedad que no inicia la actividad en tres meses puede ver revocado su
número. -/
def noInicioDeActividadPermiteRevocar (mesesSinActividad : Nat) : Bool :=
  decide (mesesParaIniciarLaActividad < mesesSinActividad)

/-- [RGAT 147.1.f)] El incumplimiento del depósito de cuentas durante cuatro ejercicios permite
revocar; con tres, no. -/
def ejerciciosSinDepositoPermitenRevocar (ejercicios : Nat) : Bool :=
  decide (ejerciciosSinDepositarCuentasAnuales ≤ ejercicios)

/-- [RGAT 147.8] Plazo para resolver la solicitud de rehabilitación: tres meses. -/
def mesesRehabilitacionDelNIF : Nat := 3

/-- [RGAT 147.8] La falta de resolución expresa en tres meses determina que la rehabilitación se
entienda denegada. -/
def rehabilitacionEntendidaDenegada (mesesSinResolver : Nat) : Bool :=
  decide (mesesRehabilitacionDelNIF ≤ mesesSinResolver)

/-- [RGAT 147.8] El silencio de la rehabilitación nunca es estimatorio: el reglamento solo prevé que
se entienda denegada. -/
def rehabilitacionEntendidaEstimada (_mesesSinResolver : Nat) : Bool := false

/-- [RGAT 147.8] El silencio de la rehabilitación nunca estima la solicitud. -/
theorem rehabilitacion_nunca_estimada_por_silencio (meses : Nat) :
    rehabilitacionEntendidaEstimada meses = false := rfl

/-- [RGAT 147.8] A los tres meses la rehabilitación se entiende denegada, y a los dos no. -/
theorem rehabilitacion_denegada_desde_el_tercer_mes :
    rehabilitacionEntendidaDenegada 3 = true ∧ rehabilitacionEntendidaDenegada 2 = false := by
  decide

example : noInicioDeActividadPermiteRevocar 3 = false := by decide
example : noInicioDeActividadPermiteRevocar 4 = true := by decide
example : ejerciciosSinDepositoPermitenRevocar 4 = true := by decide
example : ejerciciosSinDepositoPermitenRevocar 3 = false := by decide
example : revocacionDelNIFProcede (some .domicilioAparenteOFalso) = true := by decide
example : revocacionDelNIFProcede none = false := by decide
example : revocacionPermiteCertificadoDeCorriente = false := by decide
example : revocacionDaDeBajaEnLosRegistros = true := by decide
example : elNIFDeLaPersonaJuridicaEsInvariable false = true := by decide
example : elNIFDeLaPersonaJuridicaEsInvariable true = false := by decide
example : establecimientoPermanenteConNIFPropio true = true := by decide
example : (TipoDeNIF.caracteres .asignadoEspanolMenorDeCatorceAnios) = some 9 := by decide

/-! ## Arts. 18 y 26 a 28. Obligación, acreditación y utilización del número de identificación fiscal -/

/-- [RGAT 18.1] Hay que disponer de número de identificación fiscal para las relaciones de naturaleza
o con trascendencia tributaria. -/
def obligadoADisponerDelNIF (relacionConTrascendenciaTributaria : Bool) : Bool :=
  relacionConTrascendenciaTributaria

/-- [RGAT 18.2] Medios de acreditación del número por su titular. -/
inductive MedioDeAcreditacionDelNIF where
  /-- [RGAT 18.2] Documento expedido por la Administración tributaria para su constancia. -/
  | documentoDeLaAdministracionTributaria
  /-- [RGAT 18.2] Documento nacional de identidad. -/
  | documentoNacionalDeIdentidad
  /-- [RGAT 18.2] Documento oficial en que se asigna el número personal de identificación de
  extranjero. -/
  | documentoDeIdentidadDeExtranjero
  deriving Repr, DecidableEq

/-- [RGAT 18.2] Cualquiera de los tres documentos acredita el número. -/
def acreditaElNIF (_m : MedioDeAcreditacionDelNIF) : Bool := true

/-- [RGAT 18.3] La acreditación del número no exime de otros códigos o claves de identificación de la
normativa de cada tributo. -/
def eximeDeOtrosCodigosDeIdentificacion : Bool := false

/-- [RGAT 18.2] Los tres documentos del apartado 2 acreditan el número. -/
theorem los_tres_documentos_acreditan_el_nif :
    acreditaElNIF .documentoDeLaAdministracionTributaria = true
      ∧ acreditaElNIF .documentoNacionalDeIdentidad = true
      ∧ acreditaElNIF .documentoDeIdentidadDeExtranjero = true := by decide

/-- [RGAT 26.1] Plazo tras el que puede tenerse por no presentada la declaración sin número: 10 días. -/
def diasParaAcreditarLaSolicitudDelNIF : Nat := 10

/-- [RGAT 26.1] Transcurridos los diez días sin acreditar la solicitud, cabe tener por no presentada
la declaración, previa resolución que así lo declare. -/
def seTienePorNoPresentada (dias : Nat) (resolucionQueLoDeclara : Bool) : Bool :=
  decide (diasParaAcreditarLaSolicitudDelNIF ≤ dias) && resolucionQueLoDeclara

/-- [RGAT 26.1] A los diez días, y con resolución, la declaración se tiene por no presentada. -/
theorem sin_nif_se_tiene_por_no_presentada :
    seTienePorNoPresentada 10 true = true ∧ seTienePorNoPresentada 9 true = false
      ∧ seTienePorNoPresentada 10 false = false := by decide

/-- [RGAT 27.1] Los obligados incluyen su número en todos los documentos de naturaleza o con
trascendencia tributaria que expidan. -/
def debeIncluirSuNIF (documentoConTrascendenciaTributaria : Bool) : Bool :=
  documentoConTrascendenciaTributaria

/-- [RGAT 27.2] Operaciones con trascendencia tributaria en las que hay que incluir o comunicar el
número. -/
inductive OperacionQueExigeNIF where
  /-- [RGAT 27.2.a)] Percepción o pago de rendimientos del trabajo o del capital mobiliario. -/
  | rendimientosDelTrabajoODelCapital
  /-- [RGAT 27.2.b)] Adquisición o transmisión de valores representados por títulos o anotaciones en
  cuenta. -/
  | valoresRepresentadosPorTitulosOAnotaciones
  /-- [RGAT 27.2.c)] Actos o contratos ante notario con trascendencia tributaria. -/
  | actosOContratosAnteNotario
  /-- [RGAT 27.2.d)] Contratación de seguros o de operaciones financieras. -/
  | segurosYOperacionesFinancieras
  deriving Repr, DecidableEq

/-- [RGAT 27.2] En las cuatro operaciones hay que incluir o comunicar el número. -/
def exigeComunicarElNIF (_o : OperacionQueExigeNIF) : Bool := true

/-- [RGAT 27.2.c)] Incumplida la obligación ante notario, el notario presenta la declaración
informativa del art. 51. -/
def elNotarioPresentaLaDeclaracionInformativa (seIncumplioLaObligacion : Bool) : Bool :=
  seIncumplioLaObligacion

/-- [RGAT 27.2] Las cuatro operaciones del apartado 2 exigen el número. -/
theorem las_cuatro_operaciones_exigen_el_nif :
    exigeComunicarElNIF .rendimientosDelTrabajoODelCapital = true
      ∧ exigeComunicarElNIF .valoresRepresentadosPorTitulosOAnotaciones = true
      ∧ exigeComunicarElNIF .actosOContratosAnteNotario = true
      ∧ exigeComunicarElNIF .segurosYOperacionesFinancieras = true := by decide

/-- [RGAT 28.2] Importe inferior a 3.000 euros exento de comunicar el número a la entidad de crédito
en el cambio de moneda y la compra de cheques de viaje. -/
def umbralCambioDeMonedaSinNIF : Centimos := 300000

/-- [RGAT 28.2] «por importe inferior a 3.000 euros»: el límite se rebasa en el importe exacto. -/
def esInferiorAlUmbral (importe umbral : Centimos) : Bool :=
  decide (importe < umbral)

/-- [RGAT 28.2] La exención de comunicar el número exige la condición de no residente acreditada y un
importe inferior a 3.000 euros. -/
def eximeComunicarElNIFALaEntidadDeCredito (acreditaNoResidencia : Bool) (importe : Centimos) : Bool :=
  acreditaNoResidencia && esInferiorAlUmbral importe umbralCambioDeMonedaSinNIF

/-- [RGAT 28.2] El cambio de moneda por 3.000 euros justos ya exige el número; por 2.999,99 euros no. -/
theorem frontera_del_cambio_de_moneda_sin_nif :
    eximeComunicarElNIFALaEntidadDeCredito true (euros 3000) = false
      ∧ eximeComunicarElNIFALaEntidadDeCredito true (euros 3000 - 1) = true := by decide

/-- [RGAT 28.2] Sin acreditar la no residencia no hay exención, sea cual sea el importe. -/
theorem sin_no_residencia_no_hay_exencion :
    eximeComunicarElNIFALaEntidadDeCredito false (euros 100) = false := by decide

/-- [RGAT 28.3] Plazo para comunicar el número de la cuenta abierta sin acreditarlo: 15 días. -/
def diasParaComunicarElNIFDeLaCuentaODeposito : Nat := 15

/-- [RGAT 28.3] Hasta que se aporta el número no puede realizarse ningún movimiento. -/
def cabeMovimientoSinAportarElNIF : Bool := false

/-- [RGAT 28.3] El número se comunica en quince días y sin él no hay movimientos. -/
theorem la_cuenta_sin_nif_no_admite_movimientos :
    diasParaComunicarElNIFDeLaCuentaODeposito = 15 ∧ cabeMovimientoSinAportarElNIF = false := by decide

example : obligadoADisponerDelNIF true = true := by decide
example : eximeDeOtrosCodigosDeIdentificacion = false := by decide
example : debeIncluirSuNIF false = false := by decide
example : elNotarioPresentaLaDeclaracionInformativa true = true := by decide

/-! ## Arts. 144 a 146. Comprobación y rectificación censal -/

/-- [RGAT 144.4] Supuestos de baja cautelar en los registros. -/
inductive SupuestoDeBajaCautelar where
  /-- [RGAT 144.4.a)] Inexistencia de la actividad o del objeto social declarado. -/
  | inexistenciaDeLaActividad
  /-- [RGAT 144.4.b)] Obligado desconocido en la notificación de una actuación. -/
  | obligadoDesconocido
  /-- [RGAT 144.4.c)] Posible intervención en operaciones de comercio exterior. -/
  | operacionesDeComercioExterior
  deriving Repr, DecidableEq

/-- [RGAT 144.4] Cualquiera de los tres supuestos permite acordar la baja cautelar. -/
def bajaCautelarProcede (s : Option SupuestoDeBajaCautelar) : Bool := s.isSome

/-- [RGAT 144.4] La baja cautelar no exime de las obligaciones tributarias pendientes. -/
def bajaCautelarEximeDeLasObligacionesPendientes : Bool := false

/-- [RGAT 145.1] Plazo para iniciar la rectificación censal tras una baja cautelar: un mes. -/
def mesesParaIniciarLaRectificacionCensal : Nat := 1

/-- [RGAT 145.1] La falta de inicio del procedimiento en el mes determina el levantamiento de la
medida cautelar. -/
def faltaDeInicioEnElMesLevantaLaCautelar (meses : Nat) : Bool :=
  decide (mesesParaIniciarLaRectificacionCensal < meses)

/-- [RGAT 145.3] Plazo de alegaciones de la rectificación censal: 10 días. -/
def diasAlegacionesRectificacionCensal : Nat := 10

/-- [RGAT 146.1.d)] Intentos de notificación infructuosos que habilitan la rectificación de oficio:
tres, durante más de un año. -/
def intentosDeNotificacionParaRectificarDeOficio : Nat := 3

/-- [RGAT 146.1.d)] Periodos impositivos con deudas dadas de baja por insolvencia: tres. -/
def periodosImpositivosPorInsolvencia : Nat := 3

/-- [RGAT 146.1.d)] Alcanzados los tres intentos y el año, cabe la baja de oficio en los registros. -/
def rectificacionDeOficioPorNotificacionesImposibles (intentos : Nat) (anioSuperado : Bool) : Bool :=
  decide (intentosDeNotificacionParaRectificarDeOficio ≤ intentos) && anioSuperado

theorem rectificacion_de_oficio_con_tres_intentos_y_un_anio :
    rectificacionDeOficioPorNotificacionesImposibles 3 true = true := by decide

theorem rectificacion_de_oficio_no_basta_con_dos_intentos :
    rectificacionDeOficioPorNotificacionesImposibles 2 true = false := by decide

example : faltaDeInicioEnElMesLevantaLaCautelar 1 = false := by decide
example : faltaDeInicioEnElMesLevantaLaCautelar 2 = true := by decide
example : bajaCautelarProcede (some .obligadoDesconocido) = true := by decide
example : bajaCautelarEximeDeLasObligacionesPendientes = false := by decide

/-! ## Arts. 30 a 54 ter. Las obligaciones de información -/

/-- [RGAT 31.1] [RGAT 31.2] Sujetos obligados a presentar la declaración anual de operaciones con
terceras personas. -/
structure SujetoDel347 where
  /-- [RGAT 31.1] Desarrolla actividades empresariales o profesionales. -/
  desarrollaActividadesEmpresarialesOProfesionales : Bool
  /-- [RGAT 31.1] Entidad de propiedad horizontal o establecimiento privado de carácter social. -/
  esEntidadDePropiedadHorizontalOSocial : Bool
  /-- [RGAT 31.2] Entidad integrada en una Administración pública. -/
  esEntidadIntegradaEnUnaAdministracionPublica : Bool
  /-- [RGAT 31.3] Sociedad, asociación o colegio que cobra honorarios por cuenta de sus miembros. -/
  cobraHonorariosPorCuentaDeSusMiembros : Bool
  deriving Repr, DecidableEq

/-- [RGAT 31.1] La obligación alcanza a quien desarrolla actividades empresariales o profesionales. -/
def obligadoALaDeclaracionAnual347 (s : SujetoDel347) : Bool :=
  s.desarrollaActividadesEmpresarialesOProfesionales

/-- [RGAT 31.1] [RGAT 31.2] Las entidades de propiedad horizontal, las de carácter social y las
integradas en una Administración pública incluyen también las adquisiciones al margen de la
actividad empresarial. -/
def debeIncluirLasAdquisicionesAlMargenDeLaActividad (s : SujetoDel347) : Bool :=
  s.desarrollaActividadesEmpresarialesOProfesionales
    || s.esEntidadDePropiedadHorizontalOSocial || s.esEntidadIntegradaEnUnaAdministracionPublica

/-- [RGAT 31.3] Quien cobra honorarios por cuenta de sus miembros incluye esos rendimientos. -/
def debeIncluirElCobroPorCuentaDeTerceros (s : SujetoDel347) : Bool :=
  s.cobraHonorariosPorCuentaDeSusMiembros

/-- [RGAT 31.1] [RGAT 32.c)] La entidad de propiedad horizontal declara aunque no realice actividades
empresariales, porque su obligación no depende de esa condición. -/
theorem la_comunidad_de_vecinos_declara_sin_actividad :
    obligadoALaDeclaracionAnual347 ⟨false, true, false, false⟩ = false
      ∧ debeIncluirLasAdquisicionesAlMargenDeLaActividad ⟨false, true, false, false⟩ = true := by
  decide

/-- [RGAT 31.3] El cobro por cuenta de los socios obliga a incluirlo aunque el sujeto no desarrolle
actividades empresariales. -/
theorem el_cobro_por_cuenta_de_los_socios_se_incluye :
    debeIncluirElCobroPorCuentaDeTerceros ⟨false, false, false, true⟩ = true := by decide

/-- [RGAT 33.1] [RGAT 33.3] La contraparte de la declaración anual de operaciones con terceras
personas ha de relacionarse en la declaración cuando el conjunto de operaciones del año natural
supera la cifra de 3.005,06 euros. -/
def debeRelacionarseEnEl347 (importeAnual : Centimos) : Bool :=
  superaUmbral importeAnual umbralOperacionesTercerasPersonas

/-- [RGAT 33.4] Los pagos a que se refiere el art. 31.3 se relacionan a partir de 300,51 euros. -/
def debeRelacionarseElCobroPorCuentaDeTerceros (importeAnual : Centimos) : Bool :=
  superaUmbral importeAnual umbralCobroPorCuentaDeTerceros

/-- [RGAT 34.1.h)] Se hacen constar los importes superiores a 6.000 euros percibidos en metálico de
cada contraparte. -/
def debeHacerseConstarElMetalico (importeEnMetalico : Centimos) : Bool :=
  superaUmbral importeEnMetalico umbralPagosEnMetalico

/-- [RGAT 35.5] El importe en metálico que no pudo incluirse en la declaración del año de la
operación se incluye en la del año en que se cobró o en que se alcanzó el umbral. -/
def metalicoEnLaDeclaracionDelAnioPosterior (percibidoDespuesDePresentar : Bool)
    (alcanzoElUmbralDespues : Bool) : Bool :=
  percibidoDespuesDePresentar || alcanzoElUmbralDespues

theorem metalico_percibido_mas_tarde_va_al_anio_siguiente :
    metalicoEnLaDeclaracionDelAnioPosterior true false = true := by decide

theorem metalico_del_mismo_anio_no_se_traslada :
    metalicoEnLaDeclaracionDelAnioPosterior false false = false := by decide

/-- [RGAT 33.1] Superado el umbral en la declaración de operaciones con terceras personas, el
metalico del mismo año no se traslada aunque no supere los 6.000 euros. -/
theorem metalico_y_operaciones_son_umbrales_distintos :
    debeHacerseConstarElMetalico (euros 6000) = false
      ∧ debeRelacionarseEnEl347 (euros 6000) = true := by decide

/-- [RGAT 32.c)] La obligación de declarar existe cuando alguna contraparte del año natural supera la
cifra; con todas por debajo del umbral, el obligado queda excluido. -/
def algunTerceroSuperaElUmbral (importes : List Centimos) : Bool :=
  importes.any debeRelacionarseEnEl347

theorem sin_terceros_por_encima_no_hay_obligacion :
    algunTerceroSuperaElUmbral [300506, 0, 30051] = false := by decide

theorem con_un_tercero_por_encima_hay_obligacion :
    algunTerceroSuperaElUmbral [300506, 300507] = true := by decide

/-- [RGAT 42 bis] [RGAT 42 ter] [RGAT 54 bis] [RGAT 42 quater] Bloques de bienes y derechos en el
extranjero, cada uno con su propio límite conjunto de 50.000 euros. -/
inductive BloqueEnElExtranjero where
  /-- [RGAT 42 bis] Cuentas en entidades financieras situadas en el extranjero. -/
  | cuentas
  /-- [RGAT 42 ter] Valores, derechos, seguros y rentas depositados o gestionados en el extranjero. -/
  | valoresDerechosSegurosYRentas
  /-- [RGAT 54 bis] Bienes inmuebles y derechos sobre bienes inmuebles situados en el extranjero. -/
  | inmueblesYDerechosSobreInmuebles
  /-- [RGAT 42 quater] Monedas virtuales situadas en el extranjero. -/
  | monedasVirtuales
  deriving Repr, DecidableEq

/-- [RGAT 42 bis.4.e)] [RGAT 42 ter.4.c)] [RGAT 42 quater.5.d)] [RGAT 54 bis.6.d)] Datos de un
bloque: el valor a 31 de diciembre y, en las cuentas, también el saldo medio del último trimestre. -/
structure DatosDelBloque where
  /-- Bloque de bienes o derechos. -/
  bloque : BloqueEnElExtranjero
  /-- Valor del bloque a 31 de diciembre. -/
  valor : Centimos
  /-- Saldo medio del último trimestre; solo se computa en las cuentas [RGAT 42 bis.4.e)]. -/
  saldoMedio : Centimos
  deriving Repr, DecidableEq

/-- [RGAT 42 bis.4.e)] En las cuentas la obligación nace si supera el límite cualquiera de los dos
saldos conjuntos; en los demás bloques basta el valor a 31 de diciembre. -/
def obligacionInicialDeInforme (d : DatosDelBloque) : Bool :=
  match d.bloque with
  | .cuentas =>
    !(noSuperaUmbral d.valor umbralBienesEnElExtranjero
        && noSuperaUmbral d.saldoMedio umbralBienesEnElExtranjero)
  | _ => superaUmbral d.valor umbralBienesEnElExtranjero

/-- [RGAT 42 bis.5] [RGAT 42 ter.5] [RGAT 42 quater.6] [RGAT 54 bis.7] En los años sucesivos solo se
declara por incremento superior a 20.000 euros o cuando se extinguió la titularidad en el año. -/
def obligacionSucesivaDeInforme (incremento : Centimos) (titularidadExtinguidaEnElAnio : Bool) : Bool :=
  superaUmbral incremento umbralIncrementoBienesEnElExtranjero || titularidadExtinguidaEnElAnio

/-- [RGAT 42 bis.4.e)] En las cuentas basta superar el límite por el saldo medio para que haya que
informar de todas las cuentas. -/
theorem cuentas_por_el_saldo_medio_obligan :
    obligacionInicialDeInforme ⟨.cuentas, 0, 5000001⟩ = true := by decide

/-- [RGAT 42 bis.4.e)] Las cuentas con los dos saldos conjuntos en el límite exacto de 50.000 euros
no obligan a informar. -/
theorem cuentas_en_el_limite_exacto_no_obligan :
    obligacionInicialDeInforme ⟨.cuentas, 5000000, 5000000⟩ = false := by decide

/-- [RGAT 42 ter.4.c)] [RGAT 54 bis.6.d)] [RGAT 42 quater.5.d)] En los demás bloques el saldo medio no
se computa: el límite se aplica al valor a 31 de diciembre. -/
theorem en_los_demas_bloques_no_cuenta_el_saldo_medio :
    obligacionInicialDeInforme ⟨.inmueblesYDerechosSobreInmuebles, 5000000, 9000000⟩ = false := by decide

/-- [RGAT 42 ter.4.c)] Un valor de 50.000 euros justos no obliga y uno más sí. -/
theorem frontera_del_bloque_de_valores :
    obligacionInicialDeInforme ⟨.valoresDerechosSegurosYRentas, 5000000, 0⟩ = false
      ∧ obligacionInicialDeInforme ⟨.valoresDerechosSegurosYRentas, 5000001, 0⟩ = true := by decide

/-- [RGAT 42 bis.5] El incremento de 20.000 euros justos no obliga a volver a declarar. -/
theorem incremento_en_el_limite_exacto_no_obliga :
    obligacionSucesivaDeInforme 2000000 false = false := by decide

/-- [RGAT 42 bis.5] El incremento de 20.000 euros y un céntimo obliga a volver a declarar. -/
theorem incremento_superior_obliga :
    obligacionSucesivaDeInforme 2000001 false = true := by decide

/-- [RGAT 42 bis.5] Aunque no haya incremento, la extinción de la titularidad en el año obliga a
declarar. -/
theorem titularidad_extinguida_obliga_sin_incremento :
    obligacionSucesivaDeInforme 0 true = true := by decide

/-- [RGAT 42 bis.5] [RGAT 42 ter.5] [RGAT 42 quater.6] [RGAT 54 bis.7] Plazo de presentación del
modelo 720: del 1 de enero al 31 de marzo del año siguiente. -/
def dentroDelPlazoDeInformeAnual (mes dia : Nat) : Bool :=
  decide (1 ≤ mes) && decide (mes ≤ 3) && decide (1 ≤ dia) && decide (dia ≤ 31)

example : dentroDelPlazoDeInformeAnual 1 1 = true := by decide
example : dentroDelPlazoDeInformeAnual 3 31 = true := by decide
example : dentroDelPlazoDeInformeAnual 4 1 = false := by decide
example : dentroDelPlazoDeInformeAnual 12 31 = false := by decide
example : dentroDelPlazoDeInformeAnual 3 32 = false := by decide
example : dentroDelPlazoDeInformeAnual 0 15 = false := by decide

/-- [RGAT 42 bis.5] El plazo es el primer trimestre: marzo está dentro y abril fuera. -/
theorem el_plazo_termina_en_marzo :
    dentroDelPlazoDeInformeAnual 3 31 = true ∧ dentroDelPlazoDeInformeAnual 4 1 = false := by decide

/-- [RGAT 39 bis.1] Obligados a informar sobre saldos en monedas virtuales: quienes prestan servicios
de salvaguarda de claves criptográficas privadas, sin umbral de importe. -/
def obligacionDeInformeDeSaldosEnMonedas (prestaServiciosDeCustodia : Bool) : Bool :=
  prestaServiciosDeCustodia

/-- [RGAT 39 ter.1] Supuestos en que existe obligación de informar sobre operaciones con monedas
virtuales. -/
structure ServiciosConMonedas where
  /-- Cambio entre monedas virtuales y moneda fiduciaria o entre monedas virtuales. -/
  cambio : Bool
  /-- Intermediación en la realización de esas operaciones. -/
  intermediacion : Bool
  /-- Salvaguarda de claves criptográficas privadas en nombre de terceros. -/
  custodiaDeClaves : Bool
  /-- Ofertas iniciales de nuevas monedas virtuales. -/
  ofertaInicial : Bool
  /-- Actividad limitada a asesorar, poner en contacto o atender órdenes de cobro y pago. -/
  soloAsesoramientoOPuestaEnContacto : Bool
  deriving Repr, DecidableEq

/-- [RGAT 39 ter.1] La obligación alcanza a los cuatro servicios, salvo que la actividad se limite al
asesoramiento, la puesta en contacto o la simple atención de órdenes. -/
def obligacionDeInformeDeOperacionesConMonedas (s : ServiciosConMonedas) : Bool :=
  !s.soloAsesoramientoOPuestaEnContacto
    && (s.cambio || s.intermediacion || s.custodiaDeClaves || s.ofertaInicial)

/-- [RGAT 39 ter.1] El mero asesoramiento sobre monedas virtuales no obliga a informar. -/
theorem solo_asesorar_no_obliga_a_informar :
    obligacionDeInformeDeOperacionesConMonedas
      ⟨true, true, true, true, true⟩ = false := by decide

/-- [RGAT 39 ter.3] La oferta inicial de nuevas monedas virtuales obliga por sí sola. -/
theorem oferta_inicial_obliga :
    obligacionDeInformeDeOperacionesConMonedas ⟨false, false, false, true, false⟩ = true := by decide

/-- [RGAT 39 bis.1] Frente al modelo del art. 42 quater, el art. 39 bis obliga a informar de la
totalidad de las monedas custodiadas sin umbral de importe. -/
theorem el_39bis_no_tiene_umbral_y_el_42quater_si :
    obligacionDeInformeDeSaldosEnMonedas true = true
      ∧ obligacionInicialDeInforme ⟨.monedasVirtuales, 100, 0⟩ = false := by decide

/-- [RGAT 54 ter.6] La declaración de los operadores de plataforma se presenta durante el mes de
enero del año siguiente. -/
def dentroDelPlazoDeLosOperadoresDePlataforma (mes : Nat) : Bool :=
  mes == 1

theorem los_operadores_de_plataforma_declaran_en_enero :
    dentroDelPlazoDeLosOperadoresDePlataforma 1 = true
      ∧ dentroDelPlazoDeLosOperadoresDePlataforma 2 = false := by decide

/-- [RGAT 54 ter.2] El operador de plataforma excluido presenta anualmente una declaración negativa
comunicando su condición. -/
def elOperadorExcluidoPresentaDeclaracionNegativa : Bool := true

/-- [RGAT 54 ter.2] La declaración negativa del operador excluido es anual y no admite dispensa. -/
example : elOperadorExcluidoPresentaDeclaracionNegativa = true := by decide

/-- [RGAT 54 ter.4.b)] 5.º La contraprestación se comunica por trimestres del período de referencia. -/
def trimestresDelPeriodoDeReferencia : Nat := 4

/-- [RGAT 54 ter.4.b)] 5.º El período de referencia se desglosa en cuatro trimestres. -/
example : trimestresDelPeriodoDeReferencia = 4 := by decide

/-- [RGAT 39 bis.3] Cuando la custodia cesa antes del 31 de diciembre, la información se refiere a la
fecha en que cesó. -/
def laInformacionSeRefiereALaFechaDeCese (ceseAntesDelTreintaYUno : Bool) : Bool :=
  ceseAntesDelTreintaYUno

example : laInformacionSeRefiereALaFechaDeCese true = true := by decide
example : debeHacerseConstarElMetalico (euros 6000 + 1) = true := by decide
example : debeHacerseConstarElMetalico (euros 6000) = false := by decide
example : debeRelacionarseEnEl347 (euros 3005 + 6) = false := by decide
example : debeRelacionarseEnEl347 (euros 3005 + 7) = true := by decide
example : debeRelacionarseElCobroPorCuentaDeTerceros (euros 300 + 51) = false := by decide
example : debeRelacionarseElCobroPorCuentaDeTerceros (euros 300 + 52) = true := by decide

/-! ## Arts. 87 a 96. Iniciación, tramitación y trámites de audiencia -/

/-- [RGAT 87.4] Plazo mínimo para comparecer y alegar tras la comunicación de inicio: 10 días. -/
def diasMinimosComparecenciaTrasElInicio : Nat := 10

/-- [RGAT 89.1] [RGAT 89.2] Plazo de subsanación: 10 días. -/
def diasSubsanacion : Nat := 10

/-- [RGAT 88.7] Plazo para aportar la documentación anexa que no se pudo presentar telemáticamente:
10 días desde la presentación. -/
def diasAportacionDocumentacionAnexa : Nat := 10

/-- [RGAT 91.3.a)] La ampliación ha de solicitarse con anterioridad a los tres días previos a la
finalización del plazo. -/
def diasPreviosQueImpidenSolicitarLaAmpliacion : Nat := 3

/-- [RGAT 91.5] Plazo para pedir el aplazamiento de la comparecencia: tres días desde la notificación
del requerimiento. -/
def diasParaSolicitarAplazamiento : Nat := 3

/-- [RGAT 91] Solicitud de ampliación del plazo de un trámite. -/
structure SolicitudDeAmpliacion where
  /-- Días del plazo que se pretende ampliar. -/
  diasDelPlazo : Nat
  /-- Si se pidió con la antelación del art. 91.3.a). -/
  solicitadaConAntelacion : Bool
  /-- Si se justifica la concurrencia de circunstancias que lo aconsejan. -/
  justificada : Bool
  /-- Si perjudica derechos de terceros. -/
  perjudicaDerechosDeTerceros : Bool
  /-- Ampliaciones ya concedidas sobre el mismo plazo. -/
  ampliacionesPrevias : Nat
  /-- Si se notificó la denegación antes de la finalización del plazo. -/
  denegacionNotificadaEnPlazo : Bool
  deriving Repr, DecidableEq

/-- [RGAT 91.1] La ampliación no puede exceder de la mitad del plazo inicial. -/
def mitadDelPlazo (c : Criterios) (dias : Nat) : Nat :=
  match c.mitadesHaciaArriba with
  | true => (dias + 1) / 2
  | false => dias / 2

/-- [RGAT 91.3] Requisitos materiales de la ampliación. -/
def requisitosDeLaAmpliacion (a : SolicitudDeAmpliacion) : Bool :=
  a.solicitadaConAntelacion && a.justificada && !a.perjudicaDerechosDeTerceros

/-- [RGAT 91.2] [RGAT 91.3] [RGAT 91.4] La ampliación se concede si no hay otra anterior, no se
denegó expresamente en plazo y concurren los requisitos del apartado 3. -/
def ampliacionProcede (a : SolicitudDeAmpliacion) (c : Criterios := {}) : Bool :=
  (a.ampliacionesPrevias == 0) && !a.denegacionNotificadaEnPlazo
    && (match c.ampliacionExigeRequisitos with
        | true => requisitosDeLaAmpliacion a
        | false => a.solicitadaConAntelacion)

/-- [RGAT 91.1] [RGAT 91.4] Plazo resultante de la ampliación: el inicial más la mitad. -/
def plazoAmpliado (a : SolicitudDeAmpliacion) (c : Criterios := {}) : Nat :=
  a.diasDelPlazo + mitadDelPlazo c a.diasDelPlazo

/-- [RGAT 91.1] La mitad redondeada hacia arriba no supera el plazo inicial. -/
theorem mitad_del_plazo_no_supera_el_plazo (dias : Nat) : (dias + 1) / 2 ≤ dias :=
  Nat.lt_succ_iff.mp (Nat.div_lt_self (Nat.succ_pos dias) (by decide : 1 < 2))

/-- [RGAT 91.1] La mitad del plazo, con cualquiera de las dos lecturas, no supera el plazo inicial. -/
theorem mitadDelPlazo_no_supera (c : Criterios) (dias : Nat) : mitadDelPlazo c dias ≤ dias := by
  unfold mitadDelPlazo
  split
  · exact mitad_del_plazo_no_supera_el_plazo dias
  · exact Nat.div_le_self dias 2

/-- [RGAT 91.1] El plazo ampliado no excede del doble del inicial: la ampliación es, como máximo, la
mitad. -/
theorem plazoAmpliado_no_excede_el_doble (a : SolicitudDeAmpliacion) (c : Criterios) :
    plazoAmpliado a c ≤ 2 * a.diasDelPlazo := by
  unfold plazoAmpliado
  rw [Nat.two_mul]
  exact Nat.add_le_add_left (mitadDelPlazo_no_supera c a.diasDelPlazo) a.diasDelPlazo

/-- [RGAT 91.2] No se concede más de una ampliación del mismo plazo. -/
theorem una_sola_ampliacion (a : SolicitudDeAmpliacion) (c : Criterios)
    (h : a.ampliacionesPrevias = 1) : ampliacionProcede a c = false := by
  simp [ampliacionProcede, h]

/-- [RGAT 91.4] La denegación notificada antes de la finalización del plazo impide la concesión
automática. -/
theorem denegacion_expresa_impide_la_ampliacion (a : SolicitudDeAmpliacion) (c : Criterios)
    (h : a.denegacionNotificadaEnPlazo = true) : ampliacionProcede a c = false := by
  simp [ampliacionProcede, h]

/-- [RGAT 91.3.a)] La solicitud tardía no permite ampliar cuando se exigen los requisitos. -/
theorem solicitud_sin_antelacion_no_amplia (a : SolicitudDeAmpliacion) (c : Criterios)
    (hc : c.ampliacionExigeRequisitos = true) (h : a.solicitadaConAntelacion = false) :
    ampliacionProcede a c = false := by
  simp [ampliacionProcede, requisitosDeLaAmpliacion, hc, h]

/-- [RGAT 91.3.c)] Si la ampliación perjudica derechos de terceros no procede cuando se exigen los
requisitos. -/
theorem ampliacion_que_perjudica_a_terceros_no_procede (a : SolicitudDeAmpliacion) (c : Criterios)
    (hc : c.ampliacionExigeRequisitos = true) (h : a.perjudicaDerechosDeTerceros = true) :
    ampliacionProcede a c = false := by
  simp [ampliacionProcede, requisitosDeLaAmpliacion, hc, h]

/-- [RGAT 91.3] [RGAT 91.4] Con los requisitos cumplidos y sin denegación expresa, la ampliación se
entiende concedida. -/
theorem ampliacion_con_requisitos_se_entiende_concedida (a : SolicitudDeAmpliacion) (c : Criterios)
    (hc : c.ampliacionExigeRequisitos = true) (h : requisitosDeLaAmpliacion a = true)
    (hprev : a.ampliacionesPrevias = 0) (hden : a.denegacionNotificadaEnPlazo = false) :
    ampliacionProcede a c = true := by
  simp [ampliacionProcede, hc, h, hprev, hden]

example : mitadDelPlazo {} 10 = 5 := by decide
example : mitadDelPlazo {} 11 = 6 := by decide
example : mitadDelPlazo { mitadesHaciaArriba := false } 11 = 5 := by decide
example : plazoAmpliado ⟨10, true, true, false, 0, false⟩ = 15 := by decide
example : ampliacionProcede ⟨10, true, true, false, 0, false⟩ = true := by decide
example : ampliacionProcede ⟨10, true, true, false, 1, false⟩ = false := by decide
example : ampliacionProcede ⟨10, true, true, false, 0, true⟩ = false := by decide
example : ampliacionProcede ⟨10, false, true, false, 0, false⟩ = false := by decide
example : ampliacionProcede ⟨10, true, false, false, 0, false⟩ = false := by decide
example : ampliacionProcede ⟨10, true, true, true, 0, false⟩ = false := by decide

/-! ## Arts. 96 a 104. Audiencia, cómputo del plazo y dilaciones -/

/-- [RGAT 96] [RGAT 127.4] [RGAT 145.3] [RGAT 155.3] [RGAT 164.4] [RGAT 188.1] Trámites de audiencia
y de alegaciones con plazo propio fijado en el reglamento. -/
inductive TramiteDeAlegaciones where
  /-- [RGAT 155.3] Audiencia de la verificación de datos: 10 días. -/
  | verificacionDeDatos
  /-- [RGAT 164.4] Alegaciones de la comprobación limitada: 10 días. -/
  | comprobacionLimitada
  /-- [RGAT 145.3] Alegaciones de la rectificación censal: 10 días. -/
  | rectificacionCensal
  /-- [RGAT 127.4] Alegaciones de la rectificación de autoliquidaciones: 15 días. -/
  | rectificacionDeAutoliquidaciones
  /-- [RGAT 188.1] Alegaciones del acta de disconformidad: 15 días. -/
  | actaDeDisconformidad
  /-- [RGAT 188.3] Alegaciones al acuerdo de rectificación de la propuesta: 15 días. -/
  | rectificacionDeLaPropuestaDelActa
  /-- [RGAT 194.1] Alegaciones del conflicto en la aplicación de la norma: 15 días. -/
  | conflictoEnLaAplicacionDeLaNorma
  deriving Repr, DecidableEq

/-- [RGAT 96] [RGAT 127.4] [RGAT 145.3] [RGAT 155.3] [RGAT 164.4] [RGAT 188.1] [RGAT 194.1] Días de
alegaciones de cada trámite. -/
def diasDeAlegaciones : TramiteDeAlegaciones → Nat
  | .verificacionDeDatos => 10
  | .comprobacionLimitada => 10
  | .rectificacionCensal => 10
  | .rectificacionDeAutoliquidaciones => 15
  | .actaDeDisconformidad => 15
  | .rectificacionDeLaPropuestaDelActa => 15
  | .conflictoEnLaAplicacionDeLaNorma => 15

/-- [RGAT 96] [RGAT 127.4] Los plazos de alegaciones del reglamento son de 10 o de 15 días. -/
theorem los_plazos_de_alegaciones_son_de_diez_o_de_quince (t : TramiteDeAlegaciones) :
    10 ≤ diasDeAlegaciones t ∧ diasDeAlegaciones t ≤ 15 := by
  cases t <;> decide

/-- [RGAT 155.3] [RGAT 127.4] La audiencia de la verificación de datos es más corta que la de la
rectificación de autoliquidaciones. -/
theorem la_verificacion_tiene_menos_alegaciones_que_la_rectificacion :
    diasDeAlegaciones .verificacionDeDatos < diasDeAlegaciones .rectificacionDeAutoliquidaciones := by
  decide

/-- [RGAT 96.2] Si el obligado manifiesta antes del vencimiento que no va a alegar, el trámite se
entiende realizado. -/
def manifiestaQueNoAlegara : Bool := true

/-- [RGAT 96.3] Cabe prescindir de la audiencia cuando no figuran en el procedimiento ni se tienen en
cuenta otros hechos, alegaciones o pruebas que los del interesado. -/
def cabePrescindirDeLaAudiencia (soloHechosDelInteresado : Bool) : Bool :=
  soloHechosDelInteresado

/-- [RGAT 96.3] Prescindido el plazo de alegaciones, se prescinde también de la notificación de la
propuesta. -/
def prescindidaLaAudienciaSePrescindeDeLaPropuesta (soloHechosDelInteresado : Bool) : Bool :=
  soloHechosDelInteresado

/-- [RGAT 96.4] Realizada la audiencia no cabe aportar más documentación acreditativa salvo
imposibilidad demostrada. -/
def cabeNuevaDocumentacionTrasLaAudiencia (demuestraImposibilidad : Bool) : Bool :=
  demuestraImposibilidad

/-- [RGAT 102.2] Los períodos de interrupción justificada y las dilaciones no imputables no se
computan en el plazo de resolución. -/
def diasComputablesDelProcedimiento (diasTotales diasInterrumpidos diasDilatados : Nat) : Nat :=
  diasTotales - diasInterrumpidos - diasDilatados

/-- [RGAT 102.2] El plazo computable nunca excede del plazo total transcurrido. -/
theorem diasComputables_no_exceden_los_transcurridos (total interrumpidos dilatados : Nat) :
    diasComputablesDelProcedimiento total interrumpidos dilatados ≤ total :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [RGAT 102.7] La interrupción y la dilación no impiden las actuaciones que puedan desarrollarse. -/
def laInterrupcionImpideLasActuaciones : Bool := false

/-- [RGAT 103] Causas de los períodos de interrupción justificada. -/
inductive CausaDeInterrupcionJustificada where
  /-- [RGAT 103.a)] Petición de datos, informes, dictámenes, valoraciones o documentos a otros
  órganos de la misma o de otras Administraciones. -/
  | peticionAOtroOrgano
  /-- [RGAT 103.a)] Solicitud formulada a otro Estado, con el tope de doce meses del segundo inciso de
  la letra a) («Cuando se trate de solicitudes formuladas a otros Estados, este plazo será de 12
  meses»), y no la petición de la letra b), que exige que derive de la asistencia mutua. -/
  | peticionAOtroEstado
  /-- [RGAT 103.b)] Petición derivada de información recibida en el marco de la asistencia mutua. -/
  | asistenciaMutua
  /-- [RGAT 103.c)] Remisión del expediente al Ministerio Fiscal o a la jurisdicción penal. -/
  | indiciosDeDelitoContraLaHaciendaPublica
  /-- [RGAT 103.d)] Actuaciones judiciales penales de las que depende la obligación tributaria. -/
  | actuacionesJudicialesPenales
  /-- [RGAT 103.e)] Fuerza mayor. -/
  | fuerzaMayor
  /-- [RGAT 103.f)] Conflicto de competencias ante las Juntas Arbitrales. -/
  | conflictoDeCompetencias
  deriving Repr, DecidableEq

/-- [RGAT 103.a)] [RGAT 103.b)] Tope en meses de la interrupción; las causas de las letras c) a f) no
tienen tope en el texto. -/
def topeDeInterrupcionMeses : CausaDeInterrupcionJustificada → Option Nat
  | .peticionAOtroOrgano => some 6
  | .peticionAOtroEstado => some 12
  | .asistenciaMutua => some 12
  | _ => none

/-- [RGAT 103] Meses de interrupción que se descuentan del plazo, con el tope de cada causa. -/
def mesesDeInterrupcionComputables (causa : CausaDeInterrupcionJustificada) (meses : Nat) : Nat :=
  match topeDeInterrupcionMeses causa with
  | some tope => Nat.min meses tope
  | none => meses

/-- [RGAT 103.a)] La interrupción por peticiones internas no supera nunca los seis meses. -/
theorem interrupcion_interna_no_supera_seis_meses (meses : Nat) :
    mesesDeInterrupcionComputables .peticionAOtroOrgano meses ≤ 6 := by
  unfold mesesDeInterrupcionComputables
  simp only [topeDeInterrupcionMeses]
  exact Nat.min_le_right meses 6

/-- [RGAT 103.a)] La interrupción por una solicitud formulada a otro Estado no supera nunca los doce
meses del segundo inciso de la letra a). -/
theorem interrupcion_de_otro_estado_no_supera_doce_meses (meses : Nat) :
    mesesDeInterrupcionComputables .peticionAOtroEstado meses ≤ 12 := by
  unfold mesesDeInterrupcionComputables
  simp only [topeDeInterrupcionMeses]
  exact Nat.min_le_right meses 12

/-- [RGAT 103.b)] El tope de la asistencia mutua es independiente del de las peticiones internas:
ambos se acumulan en un mismo procedimiento. -/
theorem los_dos_topes_del_103_son_independientes (internos externos : Nat) :
    mesesDeInterrupcionComputables .peticionAOtroOrgano internos
        + mesesDeInterrupcionComputables .asistenciaMutua externos
      ≤ 18 := by
  have h1 := interrupcion_interna_no_supera_seis_meses internos
  have h2 : mesesDeInterrupcionComputables .asistenciaMutua externos ≤ 12 := by
    unfold mesesDeInterrupcionComputables
    simp only [topeDeInterrupcionMeses]
    exact Nat.min_le_right externos 12
  exact Nat.add_le_add h1 h2

/-- [RGAT 103.c)] La interrupción por indicios de delito no tiene tope en meses. -/
theorem interrupcion_por_indicios_de_delito_sin_tope (meses : Nat) :
    mesesDeInterrupcionComputables .indiciosDeDelitoContraLaHaciendaPublica meses = meses := by
  unfold mesesDeInterrupcionComputables
  simp only [topeDeInterrupcionMeses]

/-- [RGAT 104] Causas de dilación por causa no imputable a la Administración. -/
inductive CausaDeDilacion where
  /-- [RGAT 104.a)] Documentos requeridos no atendidos hasta su cumplimentación. -/
  | documentosRequeridosNoAtendidos
  /-- [RGAT 104.b)] Nuevos documentos y pruebas aportados tras el trámite de audiencia. -/
  | documentosAportadosTrasLaAudiencia
  /-- [RGAT 104.c)] Ampliación de plazo o aplazamiento concedidos. -/
  | ampliacionOAplazamientoConcedidos
  /-- [RGAT 104.d)] Paralización del procedimiento a instancia del obligado. -/
  | paralizacionPorElObligado
  /-- [RGAT 104.e)] Retraso en la notificación de la propuesta tras un intento. -/
  | retrasoEnLaNotificacionDeLaPropuesta
  /-- [RGAT 104.f)] Declaraciones o solicitudes complementarias o sustitutivas. -/
  | declaracionesComplementariasOSustitutivas
  /-- [RGAT 104.g)] Falta de presentación de la declaración informativa de libros registro. -/
  | librosRegistroNoPresentados
  /-- [RGAT 104.h)] Retraso en la notificación por la disposición adicional tercera del
  Real Decreto 1363/2010. -/
  | retrasoPorLaDisposicionAdicionalTercera
  /-- [RGAT 104.i)] Libros registro del IVA no llevados en la sede electrónica. -/
  | librosRegistroNoLlevadosEnLaSedeElectronica
  deriving Repr, DecidableEq

/-- [RGAT 104] A diferencia del art. 103, el art. 104 no fija tope en meses a ninguna dilación. -/
def topeDeDilacionMeses : CausaDeDilacion → Option Nat
  | _ => none

/-- [RGAT 104] Ninguna de las nueve dilaciones del art. 104 tiene tope legal en meses. -/
theorem ninguna_dilacion_tiene_tope (c : CausaDeDilacion) : topeDeDilacionMeses c = none := by
  cases c <;> rfl

/-- [RGAT 104] La dilación no imputable sí se descuenta del cómputo. -/
def mesesDeDilacionComputables (c : CausaDeDilacion) (meses : Nat) : Nat :=
  match topeDeDilacionMeses c with
  | some tope => Nat.min meses tope
  | none => meses

/-- [RGAT 104] Descontar una dilación equivale a descontar todos los meses transcurridos. -/
theorem la_dilacion_se_descuenta_entera (c : CausaDeDilacion) (meses : Nat) :
    mesesDeDilacionComputables c meses = meses := by
  unfold mesesDeDilacionComputables
  rw [ninguna_dilacion_tiene_tope c]

/-- [RGAT 104.d)] La paralización por el obligado permite, previa advertencia, declarar la caducidad. -/
def laParalizacionPermiteDeclararLaCaducidad : Bool := true

/-- [RGAT 103] [RGAT 104] La interrupción justificada está tasada y acotada; la dilación, tasada y sin
tope: el contraste de los dos artículos. -/
theorem interrupciones_acotadas_y_dilaciones_sin_tope :
    (∀ m, mesesDeInterrupcionComputables .peticionAOtroOrgano m ≤ 6)
      ∧ (∀ (c : CausaDeDilacion) m, mesesDeDilacionComputables c m = m) :=
  ⟨interrupcion_interna_no_supera_seis_meses, la_dilacion_se_descuenta_entera⟩

example : diasDeAlegaciones .verificacionDeDatos = 10 := by decide
example : diasDeAlegaciones .actaDeDisconformidad = 15 := by decide
example : diasComputablesDelProcedimiento 100 10 20 = 70 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 10 = 6 := by decide
example : mesesDeInterrupcionComputables .peticionAOtroOrgano 4 = 4 := by decide
example : mesesDeInterrupcionComputables .asistenciaMutua 12 = 12 := by decide
example : cabePrescindirDeLaAudiencia true = true := by decide
example : cabePrescindirDeLaAudiencia false = false := by decide
example : cabeNuevaDocumentacionTrasLaAudiencia false = false := by decide

/-! ## Arts. 114 y 115. Las notificaciones -/

/-- [RGAT 114.1] Intentos de notificación en el domicilio antes de acudir a la comparecencia: dos. -/
def intentosDeNotificacionEnElDomicilio : Nat := 2

/-- [RGAT 114.2] Plazo tras el que se entiende practicada la notificación en apartado postal: 10 días
naturales desde el depósito. -/
def diasNotificacionEnApartadoPostal : Nat := 10

/-- [RGAT 115.1] Plazo para comparecer tras la publicación del anuncio: 15 días naturales. -/
def diasComparecenciaTrasElAnuncio : Nat := 15

/-- [RGAT 114] [RGAT 115] Medios de práctica de las notificaciones. -/
inductive MedioDeNotificacion where
  /-- [RGAT 114.1] Entrega en el domicilio o lugar designado. -/
  | enElDomicilio
  /-- [RGAT 114.2] Apartado postal. -/
  | enApartadoPostal
  /-- [RGAT 115] Comparecencia tras la publicación del anuncio. -/
  | porComparecencia
  /-- [RGAT 115 bis.1] Medios electrónicos, con el régimen de las normas administrativas generales. -/
  | porMediosElectronicos
  deriving Repr, DecidableEq

/-- [RGAT 114.2] La notificación en apartado postal se entiende practicada por el transcurso de los
días, sin necesidad de recepción. -/
def notificacionEnApartadoPostalPracticada (dias : Nat) : Bool :=
  decide (diasNotificacionEnApartadoPostal ≤ dias)

/-- [RGAT 114.2] En los procedimientos iniciados a instancia del interesado el apartado postal exige
que el interesado lo haya señalado como preferente. -/
def apartadoPostalRequiereDesignacionPrevia (iniciadoAInstanciaDelInteresado : Bool) : Bool :=
  iniciadoAInstanciaDelInteresado

/-- [RGAT 114.2] A los 10 días la notificación está practicada y a los 9 no. -/
theorem apartado_postal_frontera :
    notificacionEnApartadoPostalPracticada 10 = true
      ∧ notificacionEnApartadoPostalPracticada 9 = false := by decide

/-- [RGAT 114.1] El aviso de llegada en el casillero es meramente informativo. -/
def elAvisoDeLlegadaTieneEfectosNotificadores : Bool := false

/-- [RGAT 114.3] La notificación al fallecido o extinguido, referida a la resolución, vale como
intento a los solos efectos del plazo máximo, sin perjuicio de notificar a los sucesores. -/
def valeElIntentoDeNotificacionAlFallecido (seRefiereALaResolucion : Bool) : Bool :=
  seRefiereALaResolucion

/-- [RGAT 114.4] Las notificaciones practicadas en otro Estado al amparo de la asistencia mutua son
válidas si se acreditan en el expediente. -/
def notificacionEnOtroEstadoEsValida (acreditadaEnElExpediente : Bool) : Bool :=
  acreditadaEnElExpediente

/-- [RGAT 115 bis.1] El régimen de la notificación electrónica es el de las normas administrativas
generales; el reglamento solo añade especialidades. -/
def laNotificacionElectronicaSigueElRegimenAdministrativoGeneral : Bool := true

example : intentosDeNotificacionEnElDomicilio = 2 := by decide
example : diasComparecenciaTrasElAnuncio = 15 := by decide
example : apartadoPostalRequiereDesignacionPrevia true = true := by decide
example : valeElIntentoDeNotificacionAlFallecido false = false := by decide
example : notificacionEnOtroEstadoEsValida true = true := by decide

/-! ## Arts. 122 a 125. El procedimiento de devolución -/

/-- [RGAT 123] Formas de iniciación del procedimiento de devolución, todas a instancia del obligado. -/
inductive InicioDeLaDevolucion where
  /-- [RGAT 123] Autoliquidación de la que resulta una cantidad a devolver. -/
  | autoliquidacion
  /-- [RGAT 123] Solicitud. -/
  | solicitud
  /-- [RGAT 123] comunicación de datos. -/
  | comunicacionDeDatos
  deriving Repr, DecidableEq

/-- [RGAT 124.1] Recibida la declaración, la Administración examina la documentación y la contrasta
con los datos que obren en su poder. -/
def seExaminaYContrastaLaDocumentacion : Bool := true

/-- [RGAT 124.1] Si la autoliquidación, solicitud o comunicación es formalmente correcta, se reconoce
la devolución sin más trámite. -/
def reconocimientoSinMasTramite (formalmenteCorrecta : Bool) : Bool :=
  formalmenteCorrecta

/-- [RGAT 124.2] Con defecto formal, error aritmético, discrepancia o circunstancias que lo justifiquen
puede abrirse verificación de datos, comprobación limitada o inspección. -/
def cabeAbrirComprobacion (defectoErrorODiscrepancia : Bool) : Bool :=
  defectoErrorODiscrepancia

/-- [RGAT 125] Formas de terminación del procedimiento de devolución. -/
inductive TerminacionDeLaDevolucion where
  /-- [RGAT 125.1] Acuerdo de reconocimiento de la devolución. -/
  | reconocimiento
  /-- [RGAT 125.3] Notificación del inicio de una verificación de datos. -/
  | porVerificacionDeDatos
  /-- [RGAT 125.3] Notificación del inicio de una comprobación limitada. -/
  | porComprobacionLimitada
  /-- [RGAT 125.3] Notificación del inicio de un procedimiento de inspección. -/
  | porInspeccion
  /-- [RGAT 125] Terminación por caducidad. -/
  | porCaducidad
  deriving Repr, DecidableEq

/-- [RGAT 125.3] El procedimiento de devolución termina con la notificación del inicio de un
procedimiento de comprobación o investigación. -/
def terminaPorInicioDeComprobacion : TerminacionDeLaDevolucion → Bool
  | .porVerificacionDeDatos => true
  | .porComprobacionLimitada => true
  | .porInspeccion => true
  | _ => false

/-- [RGAT 125.1] El reconocimiento de la devolución no impide la comprobación posterior de la
obligación tributaria. -/
def elReconocimientoImpideLaComprobacionPosterior : Bool := false

/-- [RGAT 125.1] Reconocida la devolución, la comprobación posterior sigue siendo posible. -/
example : elReconocimientoImpideLaComprobacionPosterior = false := by decide

/-- [RGAT 125.2] La base de los intereses de demora tiene como límite el importe de la devolución
solicitada. -/
def baseDeLosInteresesDeLaDevolucion (importe : Centimos) : Centimos := importe

/-- [RGAT 125.2] Los intereses se calculan sobre la devolución solicitada, no sobre más. -/
example : baseDeLosInteresesDeLaDevolucion (euros 1200) = euros 1200 := by decide

/-- [RGAT 125.4] Cuando la devolución se acuerda en verificación de datos o comprobación limitada no
se computan las dilaciones del art. 104; en inspección, ni los días del art. 150.4 LGT ni las
extensiones del art. 150.5 LGT. -/
def diasQueNoSeComputanParaLosIntereses : TerminacionDeLaDevolucion → Bool
  | .porVerificacionDeDatos => true
  | .porComprobacionLimitada => true
  | .porInspeccion => true
  | _ => false

example : terminaPorInicioDeComprobacion .porVerificacionDeDatos = true := by decide
example : terminaPorInicioDeComprobacion .reconocimiento = false := by decide
example : terminaPorInicioDeComprobacion .porCaducidad = false := by decide
example : reconocimientoSinMasTramite true = true := by decide
example : reconocimientoSinMasTramite false = false := by decide

/-! ## Arts. 126 a 130. La rectificación de autoliquidaciones -/

/-- [RGAT 126.2] [RGAT 126.3] Situación en la que se pide la rectificación de una autoliquidación. -/
structure SupuestoDeRectificacion where
  /-- [RGAT 126.2] La autoliquidación ya se presentó. -/
  autoliquidacionPresentada : Bool
  /-- [RGAT 126.2] La Administración practicó liquidación definitiva. -/
  liquidacionDefinitivaPracticada : Bool
  /-- [RGAT 126.2] El derecho a liquidar o a la devolución ya prescribió. -/
  plazoDePrescripcionAgotado : Bool
  /-- [RGAT 126.2] Se está tramitando una comprobación que incluye la obligación. -/
  comprobacionEnCurso : Bool
  /-- [RGAT 126.3] Se practicó liquidación provisional. -/
  liquidacionProvisionalPracticada : Bool
  /-- [RGAT 126.3] La rectificación afecta a elementos no regularizados en la provisional. -/
  motivoDistintoDelDeLaProvisional : Bool
  deriving Repr, DecidableEq

/-- [RGAT 126.2] La solicitud solo cabe una vez presentada la autoliquidación, antes de la
liquidación definitiva o de la prescripción y sin comprobación en curso sobre la misma obligación. -/
def rectificacionProcede (s : SupuestoDeRectificacion) : Bool :=
  s.autoliquidacionPresentada && !s.liquidacionDefinitivaPracticada && !s.plazoDePrescripcionAgotado
    && !s.comprobacionEnCurso

/-- [RGAT 126.3] Practicada liquidación provisional, solo cabe rectificar por consideración o motivo
distinto del regularizado. -/
def rectificacionAdmisible (s : SupuestoDeRectificacion) : Bool :=
  rectificacionProcede s
    && (!s.liquidacionProvisionalPracticada || s.motivoDistintoDelDeLaProvisional)

/-- [RGAT 126.2] Con una comprobación en curso sobre la misma obligación no cabe pedir la
rectificación. -/
theorem con_comprobacion_en_curso_no_se_rectifica (s : SupuestoDeRectificacion)
    (h : s.comprobacionEnCurso = true) : rectificacionAdmisible s = false := by
  simp [rectificacionAdmisible, rectificacionProcede, h]

/-- [RGAT 126.2] Practicada la liquidación definitiva no cabe la rectificación. -/
theorem con_liquidacion_definitiva_no_se_rectifica (s : SupuestoDeRectificacion)
    (h : s.liquidacionDefinitivaPracticada = true) : rectificacionAdmisible s = false := by
  simp [rectificacionAdmisible, rectificacionProcede, h]

/-- [RGAT 126.3] Practicada liquidación provisional por el mismo motivo, la rectificación no procede;
por motivo distinto, sí. -/
theorem provisional_por_el_mismo_motivo_no_admite_rectificacion :
    rectificacionAdmisible
        ⟨true, false, false, false, true, false⟩ = false
      ∧ rectificacionAdmisible ⟨true, false, false, false, true, true⟩ = true := by
  decide

/-- [RGAT 127.4] Sin liquidación provisional previa, la rectificación procede con la sola autoliquidación
presentada. -/
theorem sin_provisional_basta_la_autoliquidacion :
    rectificacionAdmisible ⟨true, false, false, false, false, false⟩ = true := by
  decide

/-- [RGAT 127.4] Plazo de alegaciones de la rectificación de autoliquidaciones: 15 días. -/
def diasAlegacionesRectificacionDeAutoliquidaciones : Nat := 15

/-- [RGAT 127.4] Cuando la rectificación que se acuerde coincide con la solicitada se notifica la
liquidación sin más trámite. -/
def seNotificaSinMasTramite (laRectificacionCoincideConLaSolicitada : Bool) : Bool :=
  laRectificacionCoincideConLaSolicitada

/-- [RGAT 128.4] Plazo máximo para notificar la resolución de la rectificación: seis meses. -/
def mesesParaResolverLaRectificacion : Nat := 6

/-- [RGAT 128.4] Transcurridos los seis meses sin notificación expresa, la solicitud puede entenderse
desestimada; el criterio decide si el silencio desestimatorio opera siempre o solo si la
Administración lo aprecia. -/
def rectificacionEntendidaDesestimada (c : Criterios) (meses : Nat) : Bool :=
  match c.silencioRectificacionDesestimatorio with
  | true => decide (mesesParaResolverLaRectificacion ≤ meses)
  | false => false

/-- [RGAT 128.4] El silencio de la rectificación nunca es estimatorio. -/
def rectificacionEntendidaEstimada (_c : Criterios) (_meses : Nat) : Bool := false

/-- [RGAT 128.4] El silencio de la rectificación no puede a la vez estimar y desestimar. -/
theorem el_silencio_no_estima_la_rectificacion (c : Criterios) (meses : Nat) :
    rectificacionEntendidaEstimada c meses = false := rfl

/-- [RGAT 128.4] A los seis meses exactos la solicitud se entiende desestimada y a los cinco no. -/
theorem rectificacion_desestimada_desde_el_sexto_mes :
    rectificacionEntendidaDesestimada {} 6 = true
      ∧ rectificacionEntendidaDesestimada {} 5 = false := by decide

/-- [RGAT 128.1] Acordada la rectificación, la Administración no puede practicar nueva liquidación
sobre su objeto salvo nuevos hechos o circunstancias. -/
def nuevaLiquidacionTrasLaRectificacion (nuevosHechosYCircunstancias : Bool) : Bool :=
  nuevosHechosYCircunstancias

/-- [RGAT 128.1] Sin hechos nuevos, la rectificación cierra la puerta a una nueva liquidación. -/
theorem sin_hechos_nuevos_no_hay_nueva_liquidacion :
    nuevaLiquidacionTrasLaRectificacion false = false := by decide

/-- [RGAT 128.3] Iniciada una comprobación que incluya la obligación, el procedimiento de rectificación
termina con la notificación de su inicio. -/
def laComprobacionTerminaLaRectificacion (incluyeLaMismaObligacion : Bool) : Bool :=
  incluyeLaMismaObligacion

example : diasAlegacionesRectificacionDeAutoliquidaciones = 15 := by decide
example : mesesParaResolverLaRectificacion = 6 := by decide
example : rectificacionEntendidaDesestimada { silencioRectificacionDesestimatorio := false } 12 = false := by decide
example : seNotificaSinMasTramite true = true := by decide

/-! ## Arts. 155 y 156. La verificación de datos -/

/-- [RGAT 155.3] Plazo de alegaciones de la verificación de datos: 10 días. -/
def diasAlegacionesVerificacionDeDatos : Nat := 10

/-- [RGAT 155.2] Antes de abrir el plazo de alegaciones la Administración puede ampliar o reducir
motivadamente el alcance de las actuaciones. -/
def cabeAmpliarOReducirElAlcanceDeLaVerificacion : Bool := true

/-- [RGAT 156.1] Si el obligado subsana, aclara o justifica la discrepancia, basta la diligencia y no
hace falta resolución expresa. -/
def terminaPorDiligenciaSinResolucion (subsanaLaDiscrepancia : Bool) : Bool :=
  subsanaLaDiscrepancia

example : diasAlegacionesVerificacionDeDatos = 10 := by decide
example : diasAlegacionesVerificacionDeDatos < diasAlegacionesRectificacionDeAutoliquidaciones := by decide

/-! ## Arts. 157 a 162. La comprobación de valores y la tasación pericial contradictoria -/

/-- [RGAT 157.1] El obligado declaró conforme al valor comunicado por la Administración o a los
valores publicados. -/
structure ValorDeclarado where
  /-- [RGAT 157.1.a)] Declaró el valor que le comunicó la Administración. -/
  segunValorComunicado : Bool
  /-- [RGAT 157.1.b)] Declaró los valores publicados por la Administración actuante. -/
  segunValorPublicado : Bool
  deriving Repr, DecidableEq

/-- [RGAT 157.1] No procede comprobar el valor cuando el obligado se atuvo al valor comunicado o a los
valores publicados. -/
def comprobacionDeValoresProcede (v : ValorDeclarado) : Bool :=
  !(v.segunValorComunicado || v.segunValorPublicado)

/-- [RGAT 157.1] Declarar por el valor comunicado impide la comprobación de valores. -/
theorem con_valor_comunicado_no_se_comprueba :
    comprobacionDeValoresProcede ⟨true, false⟩ = false := by decide

/-- [RGAT 157.1] Declarar por valores propios deja abierta la comprobación de valores. -/
theorem con_valor_propio_cabe_comprobar :
    comprobacionDeValoresProcede ⟨false, false⟩ = true := by decide

/-- [RGAT 158.4] Plazo de un año para atender a otras transmisiones del mismo bien: 365 días. -/
def diasDeOtrasTransmisionesParaValorar : Nat := 365

/-- [RGAT 158.4] La comprobación por otras transmisiones del mismo bien se limita al año siguiente al
devengo. -/
def otrasTransmisionesSirvenParaValorar (diasDesdeElDevengo : Nat) : Bool :=
  decide (diasDesdeElDevengo ≤ diasDeOtrasTransmisionesParaValorar)

/-- [RGAT 159.4] La tasación pericial contradictoria puede promoverse cualquiera que sea el
procedimiento en que se realice la comprobación de valores. -/
def laTPCCabeEnCualquierProcedimiento (_p : Bool) : Bool := true

/-- [RGAT 161.1] Plazo del perito de la Administración para formular la hoja de aprecio: 15 días. -/
def diasHojaDeAprecioDelPeritoDeLaAdministracion : Nat := 15

/-- [RGAT 161.2] Plazo del obligado para designar perito: 10 días. -/
def diasParaDesignarPerito : Nat := 10

/-- [RGAT 161.3] Plazo del perito del obligado para formular su hoja de aprecio: un mes. -/
def mesesHojaDeAprecioDelPeritoDelObligado : Nat := 1

/-- [RGAT 161.5] Plazo del perito tercero para confirmar o realizar la valoración: un mes. -/
def mesesDictamenDelPeritoTercero : Nat := 1

/-- [RGAT 162.5] Plazo para notificar la liquidación una vez terminada la tasación: un mes. -/
def mesesNotificacionDeLaLiquidacionDeLaTPC : Nat := 1

/-- [LGT 135.2] [RGAT 161] [RGAT 162] Diferencia de 120.000 euros que, junto con el 10 por ciento de
la tasación, decide la designación de perito tercero. -/
def umbralDiferenciaDelPeritoTercero : Centimos := 12000000

/-- [LGT 135.2] [RGAT 161] [RGAT 162] Diez por ciento de la tasación del perito de la Administración. -/
def porcentajeDiferenciaDelPeritoTercero : PuntosBasicos := 1000

/-- [RGAT 161.1] Motivos de oposición a la valoración que deciden si se promueve la tasación pericial
contradictoria. -/
inductive MotivoDeOposicion where
  /-- [RGAT 161.1] Solo elementos técnicos de la cuantificación. -/
  | soloElementosTecnicos
  /-- [RGAT 161.1] Elementos técnicos y además cuestiones jurídicas. -/
  | elementosTecnicosYJuridicos
  /-- [RGAT 161.1] Solo cuestiones jurídicas. -/
  | soloCuestionesJuridicas
  deriving Repr, DecidableEq

/-- [RGAT 161.1] Se entiende promovida la tasación pericial contradictoria cuando los motivos se
refieren solo a elementos técnicos, salvo que el obligado manifieste que impugna el acto. -/
def seEntiendePromovidaLaTPC (motivo : MotivoDeOposicion) (manifiestaQueSoloImpugnaElActo : Bool)
    (c : Criterios := {}) : Bool :=
  !manifiestaQueSoloImpugnaElActo
    && (match motivo with
        | .soloElementosTecnicos => true
        | .soloCuestionesJuridicas => false
        | .elementosTecnicosYJuridicos => c.oposicionMixtaPromueveTPC)

/-- [RGAT 161.1] El motivo exclusivamente técnico promueve la tasación pericial contradictoria. -/
theorem motivo_tecnico_promueve_la_tpc :
    seEntiendePromovidaLaTPC .soloElementosTecnicos false = true := by decide

/-- [RGAT 161.1] El motivo exclusivamente jurídico no la promueve. -/
theorem motivo_juridico_no_promueve_la_tpc :
    seEntiendePromovidaLaTPC .soloCuestionesJuridicas false = false := by decide

/-- [RGAT 161.1] La oposición mixta no se entiende como promoción de la tasación pericial
contradictoria con la lectura adoptada, y sí con la alternativa. -/
theorem la_oposicion_mixta_depende_de_la_lectura :
    seEntiendePromovidaLaTPC .elementosTecnicosYJuridicos false = false
      ∧ seEntiendePromovidaLaTPC .elementosTecnicosYJuridicos false
          { oposicionMixtaPromueveTPC := true } = true := by decide

/-- [RGAT 161.1] La manifestación expresa de impugnar el acto excluye la tasación pericial
contradictoria aunque el motivo sea técnico. -/
theorem la_impugnacion_expresa_excluye_la_tpc :
    seEntiendePromovidaLaTPC .soloElementosTecnicos true = false := by decide

/-- [RGAT 161.2] Transcurridos los 10 días sin designar perito, se entiende desistida la tasación. -/
def desistePorNoDesignarPerito (dias : Nat) : Bool :=
  decide (diasParaDesignarPerito ≤ dias)

/-- [RGAT 161.2] [RGAT 161.3] [RGAT 162.4] El desistimiento impide promover una nueva tasación sobre
los mismos bienes. -/
def cabeNuevaTPCTrasDesistir : Bool := false

/-- [RGAT 161.2] El desistimiento tácito se produce al vencer los diez días, no antes. -/
theorem desistimiento_tacito_a_los_diez_dias :
    desistePorNoDesignarPerito 10 = true ∧ desistePorNoDesignarPerito 9 = false := by decide

/-- [RGAT 161.2] Desistida la tasación no cabe promover otra sobre los mismos bienes. -/
example : cabeNuevaTPCTrasDesistir = false := by decide

/-- [RGAT 162.1] Formas de terminación de la tasación pericial contradictoria. -/
inductive FormaDeTerminacionDeLaTPC where
  /-- [RGAT 162.1.a)] Entrega de la valoración del perito tercero. -/
  | entregaDelDictamenDelPeritoTercero
  /-- [RGAT 162.1.b)] Desistimiento del obligado. -/
  | desistimientoDelObligado
  /-- [RGAT 162.1.c)] No ser necesaria la designación del perito tercero. -/
  | noEsNecesarioElPeritoTercero
  /-- [RGAT 162.1.d)] Falta del depósito de honorarios. -/
  | faltaDelDepositoDeHonorarios
  /-- [RGAT 162.1.e)] Caducidad. -/
  | caducidad
  deriving Repr, DecidableEq

/-- [RGAT 162.2] [RGAT 162.3] [RGAT 162.4] Valor que toma la liquidación según la forma de
terminación. -/
inductive ValorDeLaLiquidacion where
  /-- [RGAT 162.1.a)] El valor que resulte de la tasación del perito tercero. -/
  | elDelPeritoTercero
  /-- [RGAT 162.4] El valor comprobado que sirvió de base a la liquidación inicial. -/
  | elValorComprobadoInicial
  /-- [RGAT 162.2] El valor del perito del obligado. -/
  | elDelPeritoDelObligado
  /-- [RGAT 162.3] El que corresponda conforme al art. 135.3 LGT. -/
  | elQueCorrespondaSegunEl135_3
  deriving Repr, DecidableEq

/-- [RGAT 162] Valor que toma la liquidación en cada forma de terminación. -/
def valorQueTomaLaLiquidacion : FormaDeTerminacionDeLaTPC → ValorDeLaLiquidacion
  | .entregaDelDictamenDelPeritoTercero => .elDelPeritoTercero
  | .desistimientoDelObligado => .elValorComprobadoInicial
  | .noEsNecesarioElPeritoTercero => .elDelPeritoDelObligado
  | .faltaDelDepositoDeHonorarios => .elQueCorrespondaSegunEl135_3
  | .caducidad => .elValorComprobadoInicial

/-- [RGAT 162.2] Cuando no es necesario el perito tercero, la liquidación toma el valor del perito del
obligado. -/
theorem sin_tercer_perito_se_toma_el_valor_del_obligado :
    valorQueTomaLaLiquidacion .noEsNecesarioElPeritoTercero = .elDelPeritoDelObligado := rfl

/-- [RGAT 162.4] La caducidad deja la liquidación en el valor comprobado inicial, igual que el
desistimiento. -/
theorem caducidad_y_desistimiento_comparten_valor :
    valorQueTomaLaLiquidacion .caducidad = valorQueTomaLaLiquidacion .desistimientoDelObligado := rfl

/-- [RGAT 162.5] El incumplimiento del mes para notificar la liquidación determina que no se exijan
intereses de demora desde ese momento. -/
def noSeExigenInteresesDesdeElIncumplimiento (mesesSinNotificar : Nat) : Bool :=
  decide (mesesNotificacionDeLaLiquidacionDeLaTPC < mesesSinNotificar)

/-- [RGAT 162.5] Notificada en el mes, se exigen intereses; notificada después, no desde el
incumplimiento. -/
theorem intereses_de_la_tpc_segun_el_plazo :
    noSeExigenInteresesDesdeElIncumplimiento 1 = false
      ∧ noSeExigenInteresesDesdeElIncumplimiento 2 = true := by decide

/-- [LGT 135.2] Diferencia absoluta entre la tasación del perito de la Administración y la del
obligado. -/
def diferenciaDeTasaciones (valorAdministracion valorObligado : Centimos) : Centimos :=
  maxCentimos (valorAdministracion - valorObligado) (valorObligado - valorAdministracion)

/-- [LGT 135.2] La diferencia no rebasa el umbral de 120.000 euros. -/
def superaElUmbralDeImporte (diferencia : Centimos) : Bool :=
  superaUmbral diferencia umbralDiferenciaDelPeritoTercero

/-- [LGT 135.2] La diferencia rebasa el 10 por ciento de la tasación de la Administración. -/
def superaElUmbralDePorcentaje (valorAdministracion diferencia : Centimos) : Bool :=
  superaUmbral diferencia (aplicarPB valorAdministracion porcentajeDiferenciaDelPeritoTercero)

/-- [LGT 135.2] [RGAT 161] [RGAT 162] Procede perito tercero cuando la diferencia supera el umbral de
importe o el del 10 por ciento; con el criterio alternativo, solo cuando supera los dos. -/
def hayPeritoTercero (valorAdministracion valorObligado : Centimos) (c : Criterios := {}) : Bool :=
  match c.tercerPeritoSoloSiSuperaAmbosUmbrales with
  | true =>
    superaElUmbralDeImporte (diferenciaDeTasaciones valorAdministracion valorObligado)
      && superaElUmbralDePorcentaje valorAdministracion
          (diferenciaDeTasaciones valorAdministracion valorObligado)
  | false =>
    superaElUmbralDeImporte (diferenciaDeTasaciones valorAdministracion valorObligado)
      || superaElUmbralDePorcentaje valorAdministracion
          (diferenciaDeTasaciones valorAdministracion valorObligado)

/-- [LGT 135.2] Una diferencia de 120.000 euros justos no supera el umbral de importe: sin rebasar
tampoco el 10 por ciento, no hay perito tercero. -/
theorem diferencia_de_120000_euros_no_da_tercer_perito :
    hayPeritoTercero (euros 2000000) (euros 1880000) = false := by decide

/-- [LGT 135.2] Un céntimo más de diferencia, con el 10 por ciento fuera de juego, ya da perito
tercero. -/
theorem diferencia_de_120000_euros_y_un_centimo_da_tercer_perito :
    hayPeritoTercero (euros 2000000) (euros 1880000 - 1) = true := by decide

/-- [LGT 135.2] El 10 por ciento exacto de la tasación de la Administración no da perito tercero. -/
theorem diez_por_ciento_exacto_no_da_tercer_perito :
    hayPeritoTercero (euros 300000) (euros 270000) = false := by decide

/-- [LGT 135.2] Rebasar en un céntimo el 10 por ciento de la tasación da perito tercero aunque la
diferencia no llegue a 120.000 euros. -/
theorem rebasar_el_diez_por_ciento_da_tercer_perito :
    hayPeritoTercero (euros 300000) (euros 270000 - 1) = true := by decide

/-- [LGT 135.2] La lectura conjuntiva y la disyuntiva solo discrepan cuando se supera uno de los dos
umbrales: con 100.000 euros de diferencia sobre una tasación de 500.000 euros. -/
theorem la_lectura_de_los_umbrales_cambia_el_resultado :
    hayPeritoTercero (euros 500000) (euros 400000) = true
      ∧ hayPeritoTercero (euros 500000) (euros 400000)
          { tercerPeritoSoloSiSuperaAmbosUmbrales := true } = false := by decide

/-- [LGT 135.2] Ningún importe supera un umbral negativo o nulo. -/
theorem superaUmbral_cero (umbral : Centimos) : superaUmbral 0 umbral = false := by
  rw [Bool.eq_false_iff]
  intro h
  exact absurd ((superaUmbral_iff 0 umbral).mp h) (Nat.not_lt_zero umbral)

/-- [LGT 135.2] Una diferencia nula nunca da perito tercero, sea cual sea la lectura. -/
theorem sin_diferencia_no_hay_tercer_perito (valor : Centimos) (c : Criterios) :
    hayPeritoTercero valor valor c = false := by
  have hd : diferenciaDeTasaciones valor valor = 0 := by
    unfold diferenciaDeTasaciones
    simp [maxCentimos]
  unfold hayPeritoTercero
  rw [hd]
  split <;>
    simp [superaElUmbralDeImporte, superaElUmbralDePorcentaje, superaUmbral_cero]

example : diasHojaDeAprecioDelPeritoDeLaAdministracion = 15 := by decide
example : diasParaDesignarPerito = 10 := by decide
example : valorQueTomaLaLiquidacion .entregaDelDictamenDelPeritoTercero = .elDelPeritoTercero := by decide
example : otrasTransmisionesSirvenParaValorar 365 = true := by decide
example : otrasTransmisionesSirvenParaValorar 366 = false := by decide

/-! ## Arts. 163 a 165. La comprobación limitada -/

/-- [RGAT 164.4] Plazo de alegaciones de la comprobación limitada: 10 días. -/
def diasAlegacionesComprobacionLimitada : Nat := 10

/-- [RGAT 164.4] Cabe prescindir de las alegaciones cuando la resolución manifiesta que no procede
regularizar. -/
def cabePrescindirDeLasAlegacionesSiNoSeRegulariza (noProcedeRegularizar : Bool) : Bool :=
  noProcedeRegularizar

/-- [RGAT 164.4] Con resolución que no regulariza, el trámite de alegaciones puede omitirse. -/
theorem sin_regularizacion_no_hace_falta_alegar :
    cabePrescindirDeLasAlegacionesSiNoSeRegulariza true = true := by decide

/-- [RGAT 164.5] Por cada obligación y todo el ámbito temporal se dicta una única resolución. -/
def resolucionesPorObligacionYAmbito : Nat := 1

/-- [RGAT 164.5] El ámbito temporal comprobado se resuelve en una sola resolución. -/
example : resolucionesPorObligacionYAmbito = 1 := by decide

/-- [RGAT 164.2] Lugar del examen de la contabilidad: donde legalmente deban hallarse los libros, con
las excepciones de la conformidad previa y de las copias obtenidas. -/
def lugarDelExamenDeLaContabilidad (conformidadPrevia : Bool) (hayCopias : Bool) : Bool :=
  conformidadPrevia || hayCopias

/-- [RGAT 164.2] La conformidad del obligado permite examinar la contabilidad fuera del lugar legal. -/
theorem la_conformidad_desplaza_el_examen : lugarDelExamenDeLaContabilidad true false = true := by decide

/-- [RGAT 164.2] Sin conformidad ni copias, la contabilidad se examina en el lugar legal. -/
theorem sin_conformidad_ni_copias_el_examen_es_en_el_lugar_legal :
    lugarDelExamenDeLaContabilidad false false = false := by decide

/-! ## Art. 153. El control de presentación de declaraciones -/

/-- [RGAT 153.1] Supuestos en los que la Administración controla la presentación de declaraciones. -/
inductive SupuestoDeControlDePresentacion where
  /-- [RGAT 153.1.a)] Por la situación censal del obligado. -/
  | porLaSituacionCensal
  /-- [RGAT 153.1.b)] Por la presentación de otras declaraciones del propio obligado. -/
  | porOtrasDeclaracionesDelObligado
  /-- [RGAT 153.1.c)] Por información de terceras personas. -/
  | porInformacionDeTerceros
  /-- [RGAT 153.1.d)] En el curso de otras actuaciones o procedimientos. -/
  | enOtrasActuaciones
  deriving Repr, DecidableEq

/-- [RGAT 153.6.d)] Plazo tras el que caduca el control de presentación: tres meses. -/
def mesesDeCaducidadDelControlDePresentacion : Nat := 3

/-- [RGAT 153.6.d)] Transcurridos tres meses sin resolución expresa, el procedimiento caduca. -/
def controlDePresentacionCaducado (meses : Nat) : Bool :=
  decide (mesesDeCaducidadDelControlDePresentacion ≤ meses)

/-- [RGAT 153.6.d)] El control caduca a los tres meses, antes que la rectificación de autoliquidaciones
con sus seis. -/
theorem el_control_caduca_antes_que_la_rectificacion :
    controlDePresentacionCaducado 3 = true ∧ controlDePresentacionCaducado 2 = false
      ∧ mesesDeCaducidadDelControlDePresentacion < mesesParaResolverLaRectificacion := by
  decide

/-- [RGAT 153.5] No atendido el requerimiento o con discrepancias, puede iniciarse comprobación o
investigación. -/
def iniciaComprobacion (requerimientoInatendidoODiscrepancia : Bool) : Bool :=
  requerimientoInatendidoODiscrepancia

example : diasAlegacionesComprobacionLimitada = 10 := by decide
example : iniciaComprobacion true = true := by decide
example : iniciaComprobacion false = false := by decide

/-! ## Arts. 172 y 173. Entrada y reconocimiento de lugares -/

/-- [RGAT 172.2] [RGAT 172.3] [RGAT 172.5] Circunstancias de la entrada y reconocimiento de los
lugares a que se refiere el art. 142.2 LGT. -/
structure EntradaEnLugar where
  /-- [RGAT 172.3] El lugar es el domicilio constitucionalmente protegido del obligado. -/
  domicilioConstitucionalmenteProtegido : Bool
  /-- [RGAT 172.3] El interesado consiente la entrada. -/
  consentimientoDelInteresado : Bool
  /-- [RGAT 172.3] Hay autorización judicial. -/
  autorizacionJudicial : Bool
  /-- [RGAT 172.2] Se ha dictado el acuerdo de entrada del órgano competente. -/
  acuerdoDeEntrada : Bool
  /-- [RGAT 172.3] El acuerdo de entrada se ha incorporado a la solicitud de autorización judicial. -/
  acuerdoIncorporadoALaSolicitud : Bool
  /-- [RGAT 172.2] El obligado o el custodio se opone a la entrada. -/
  seOponeALaEntrada : Bool
  deriving Repr, DecidableEq

/-- [RGAT 172.2] [RGAT 172.3] La entrada procede: en el domicilio protegido, con consentimiento no
revocado o con autorización judicial que incorpore el acuerdo de entrada; en los demás lugares, sin
oposición o con acuerdo de entrada si hay oposición. -/
def entradaProcede (e : EntradaEnLugar) : Bool :=
  match e.domicilioConstitucionalmenteProtegido with
  | true =>
    (e.consentimientoDelInteresado && !e.seOponeALaEntrada)
      || (e.autorizacionJudicial && e.acuerdoIncorporadoALaSolicitud)
  | false => !e.seOponeALaEntrada || e.acuerdoDeEntrada

/-- [RGAT 172.2] En los lugares no protegidos, sin oposición no hace falta acuerdo de entrada. -/
theorem sin_oposicion_no_hace_falta_acuerdo_de_entrada :
    entradaProcede ⟨false, false, false, false, false, false⟩ = true := by decide

/-- [RGAT 172.2] Con oposición en un lugar no protegido, sin acuerdo de entrada no se puede entrar. -/
theorem con_oposicion_sin_acuerdo_no_se_entra :
    entradaProcede ⟨false, false, false, false, false, true⟩ = false := by decide

/-- [RGAT 172.2] Con oposición y acuerdo de entrada, la entrada procede. -/
theorem con_oposicion_y_acuerdo_se_entra :
    entradaProcede ⟨false, false, false, true, false, true⟩ = true := by decide

/-- [RGAT 172.3] En el domicilio constitucionalmente protegido basta el consentimiento del interesado. -/
theorem en_el_domicilio_basta_el_consentimiento :
    entradaProcede ⟨true, true, false, false, false, false⟩ = true := by decide

/-- [RGAT 172.3] En el domicilio protegido el acuerdo de entrada no sustituye al consentimiento ni a la
autorización judicial. -/
theorem el_acuerdo_de_entrada_no_basta_en_el_domicilio :
    entradaProcede ⟨true, false, false, true, false, true⟩ = false := by decide

/-- [RGAT 172.3] En el domicilio protegido, la autorización judicial sin el acuerdo de entrada
incorporado a la solicitud no habilita la entrada. -/
theorem la_autorizacion_sin_acuerdo_incorporado_no_basta :
    entradaProcede ⟨true, false, true, true, false, true⟩ = false := by decide

/-- [RGAT 172.3] En el domicilio protegido, la autorización judicial con el acuerdo incorporado sí
habilita la entrada, aunque el obligado se oponga. -/
theorem la_autorizacion_con_acuerdo_incorporado_habilita :
    entradaProcede ⟨true, false, true, true, true, true⟩ = true := by decide

/-- [RGAT 172.3] Revocado el consentimiento, el consentimiento ya no habilita la permanencia. -/
theorem el_consentimiento_revocado_no_habilita :
    entradaProcede ⟨true, true, false, false, false, true⟩ = false := by decide

/-- [RGAT 172.5] Revocado el consentimiento, cabe adoptar las medidas cautelares del art. 146 LGT antes
de terminar las actuaciones. -/
def laRevocacionDelConsentimientoPermiteMedidasCautelares : Bool := true

/-- [RGAT 172.5] La conformidad se entiende prestada cuando se ejecutan los actos necesarios para que
las actuaciones se lleven a cabo. -/
def seEntiendePrestadaLaConformidad (ejecutaLosActosNecesarios : Bool) : Bool :=
  ejecutaLosActosNecesarios

/-- [RGAT 172.4] Tras la entrada autorizada judicialmente se comunica al órgano jurisdiccional el
resultado. -/
def seComunicaElResultadoAlJuzgado : Bool := true

example : seEntiendePrestadaLaConformidad true = true := by decide
example : seEntiendePrestadaLaConformidad false = false := by decide

/-! ## Arts. 180 a 184. Tramitación, medidas cautelares y duración -/

/-- [RGAT 180.3] Plazo mínimo de los requerimientos de comparecencia no realizados en presencia del
obligado: 10 días. -/
def diasMinimosDeLosRequerimientosDeComparecencia : Nat := 10

/-- [RGAT 180.3] Realizadas las actuaciones en presencia del obligado, cabe fijar la reanudación para
el día hábil siguiente. -/
def laReanudacionPuedeSerElDiaHabilSiguiente (enPresenciaDelObligado : Bool) : Bool :=
  enPresenciaDelObligado

/-- [RGAT 181.2] Medidas cautelares del procedimiento inspector. -/
inductive MedidaCautelar where
  /-- [RGAT 181.2] Precinto de libros, registros, equipos o elementos de prueba. -/
  | precinto
  /-- [RGAT 181.2] Depósito bajo custodia. -/
  | deposito
  /-- [RGAT 181.2] Incautación de elementos de prueba muebles. -/
  | incautacion
  deriving Repr, DecidableEq

/-- [RGAT 181.5] Plazo improrrogable para alegar contra la medida cautelar: cinco días. -/
def diasAlegacionesContraLaMedidaCautelar : Nat := 5

/-- [RGAT 181.5] Plazo para ratificar, modificar o levantar la medida cautelar: 15 días desde su
adopción. -/
def diasParaRatificarLaMedidaCautelar : Nat := 15

/-- [RGAT 181.5] El acuerdo sobre la medida cautelar no es recurrible en vía económico-administrativa. -/
def elAcuerdoSobreLaMedidaCautelarEsRecurrible : Bool := false

/-- [RGAT 181.4] La medida se documenta en diligencia con el inventario de los bienes afectados. -/
def laMedidaCautelarSeDocumentaEnDiligencia : Bool := true

/-- [RGAT 182.1] Las actuaciones en las oficinas públicas pueden desarrollarse fuera del horario
oficial cuando lo requieran las circunstancias o medie el consentimiento del obligado. -/
def actuacionesFueraDelHorarioEnOficinas (consentimientoDelObligado : Bool)
    (loRequierenLasCircunstancias : Bool) : Bool :=
  consentimientoDelObligado || loRequierenLasCircunstancias

/-- [RGAT 182.2] En los locales del obligado las actuaciones fuera de la jornada exigen su
consentimiento o, sin él, la autorización previa del órgano competente por la necesidad de evitar que
desaparezcan o se alteren elementos de prueba. -/
def actuacionesFueraDeLaJornadaEnLosLocales (consentimientoDelObligado : Bool)
    (autorizacionDelOrgano : Bool) (necesarioPorRiesgoDeLaPrueba : Bool) : Bool :=
  consentimientoDelObligado || (autorizacionDelOrgano && necesarioPorRiesgoDeLaPrueba)

/-- [RGAT 182.2] Sin consentimiento ni autorización motivada no hay actuaciones fuera de la jornada
en los locales del obligado. -/
theorem sin_consentimiento_ni_autorizacion_no_hay_actuaciones_fuera_de_jornada :
    actuacionesFueraDeLaJornadaEnLosLocales false false false = false
      ∧ actuacionesFueraDeLaJornadaEnLosLocales false true false = false := by
  decide

/-- [RGAT 182.2] El consentimiento del obligado basta para actuar fuera de la jornada. -/
theorem el_consentimiento_basta_para_actuar_fuera_de_jornada :
    actuacionesFueraDeLaJornadaEnLosLocales true false false = true := by decide

/-- [RGAT 182.2] La autorización del órgano competente habilita la actuación fuera de jornada cuando
la exige el riesgo para las pruebas. -/
theorem la_autorizacion_habilita_fuera_de_jornada :
    actuacionesFueraDeLaJornadaEnLosLocales false true true = true := by decide

/-- [RGAT 182.2] El obligado puede exigir copia de la autorización. -/
def puedeExigirseCopiaDeLaAutorizacion : Bool := true

example : actuacionesFueraDelHorarioEnOficinas false true = true := by decide
example : actuacionesFueraDelHorarioEnOficinas false false = false := by decide

/-- [RGAT 184.1] Duración mínima de cada período de cortesía: siete días naturales. -/
def diasMinimosPorPeriodoDeCortesia : Nat := 7

/-- [RGAT 184.1] Duración máxima del conjunto de períodos de cortesía: 60 días naturales. -/
def diasMaximosDeCortesiaEnElProcedimiento : Nat := 60

/-- [RGAT 184.2.a)] El período de cortesía se pide con anterioridad a los siete días naturales previos
a su inicio. -/
def diasNaturalesDeAntelacionDeLaCortesia : Nat := 7

/-- [RGAT 184.1] [RGAT 184.2] Período de cortesía solicitado por el obligado. -/
structure PeriodoDeCortesia where
  /-- [RGAT 184.1] Días naturales del período, que no pueden bajar de siete. -/
  dias : Nat
  /-- [RGAT 184.2.a)] Si se pidió con la antelación exigida. -/
  solicitadoConAntelacion : Bool
  /-- [RGAT 184.2.b)] Si se justifican las circunstancias que lo aconsejan. -/
  justificado : Bool
  /-- [RGAT 184.2.c)] Si se aprecia que no perjudica el desarrollo de las actuaciones. -/
  noPerjudicaElDesarrollo : Bool
  /-- [RGAT 184.2] Si la Administración notificó de forma expresa la denegación antes de que se inicie el
  período, que es la única salida de la concesión automática. -/
  denegacionNotificadaAntesDelInicio : Bool := false
  deriving Repr, DecidableEq

/-- [RGAT 184.2] Los tres requisitos del período de cortesía, sin el de duración. -/
def cortesiaBienSolicitada (p : PeriodoDeCortesia) : Bool :=
  p.solicitadoConAntelacion && p.justificado && p.noPerjudicaElDesarrollo

/-- [RGAT 184.1] [RGAT 184.2] El período de cortesía procede con los tres requisitos y al menos siete
días naturales. -/
def periodoDeCortesiaProcede (p : PeriodoDeCortesia) : Bool :=
  cortesiaBienSolicitada p && decide (diasMinimosPorPeriodoDeCortesia ≤ p.dias)

/-- [RGAT 184.1] Todo período de cortesía concedido dura al menos siete días naturales. -/
theorem la_cortesia_concedida_dura_al_menos_siete_dias (p : PeriodoDeCortesia)
    (h : periodoDeCortesiaProcede p = true) : diasMinimosPorPeriodoDeCortesia ≤ p.dias := by
  unfold periodoDeCortesiaProcede at h
  rw [Bool.and_eq_true] at h
  exact decide_eq_true_eq.mp h.2

/-- [RGAT 184.2.a)] Sin la antelación exigida, el período de cortesía no procede. -/
theorem cortesia_sin_antelacion_no_procede (p : PeriodoDeCortesia)
    (h : p.solicitadoConAntelacion = false) : periodoDeCortesiaProcede p = false := by
  simp [periodoDeCortesiaProcede, cortesiaBienSolicitada, h]

/-- [RGAT 184.1] Días de cortesía ya consumidos en el procedimiento. -/
def diasDeCortesiaAcumulados (periodos : List PeriodoDeCortesia) : Nat :=
  (periodos.map PeriodoDeCortesia.dias).sum

/-- [RGAT 184.1] Un período más cabe cuando lo acumulado no supera los 60 días naturales. -/
def cabeLaCortesia (periodos : List PeriodoDeCortesia) : Bool :=
  decide (diasDeCortesiaAcumulados periodos ≤ diasMaximosDeCortesiaEnElProcedimiento)

/-- [RGAT 184.1] Los períodos de cortesía admitidos nunca acumulan más de 60 días naturales. -/
theorem la_cortesia_no_supera_sesenta_dias (periodos : List PeriodoDeCortesia)
    (h : cabeLaCortesia periodos = true) :
    diasDeCortesiaAcumulados periodos ≤ diasMaximosDeCortesiaEnElProcedimiento := by
  unfold cabeLaCortesia at h
  exact decide_eq_true_eq.mp h

/-- [RGAT 184.1] Nueve períodos de siete días son 63 y no caben: el tope de 60 es un máximo del
conjunto y no se reinicia. -/
theorem nueve_periodos_de_siete_dias_no_caben :
    cabeLaCortesia (List.replicate 9 ⟨7, true, true, true, false⟩) = false := by decide

/-- [RGAT 184.1] Ocho períodos de siete días son 56 y caben. -/
theorem ocho_periodos_de_siete_dias_caben :
    cabeLaCortesia (List.replicate 8 ⟨7, true, true, true, false⟩) = true := by decide

/-- [RGAT 184.2] Días efectivamente concedidos de un período de cortesía: ninguno si la denegación se
notificó de forma expresa antes de su inicio, los solicitados si caben enteros en el tope de 60 días
naturales del procedimiento y, si no caben, lo que resta hasta ese tope bajo
`Criterios.cortesiaSeRecortaAlLimite`. -/
def diasDeCortesiaConcedidos (periodos : List PeriodoDeCortesia) (p : PeriodoDeCortesia)
    (c : Criterios := {}) : Nat :=
  if p.denegacionNotificadaAntesDelInicio then 0
  else if cabeLaCortesia (periodos ++ [p]) then p.dias
  else if c.cortesiaSeRecortaAlLimite then
    Nat.min p.dias (diasMaximosDeCortesiaEnElProcedimiento - diasDeCortesiaAcumulados periodos)
  else 0

/-- [RGAT 184.2] La denegación notificada de forma expresa antes del inicio deja el período en cero días,
aunque cumpla los tres requisitos. -/
theorem la_denegacion_expresa_anula_la_cortesia (periodos : List PeriodoDeCortesia)
    (p : PeriodoDeCortesia) (c : Criterios)
    (h : p.denegacionNotificadaAntesDelInicio = true) :
    diasDeCortesiaConcedidos periodos p c = 0 := by
  simp [diasDeCortesiaConcedidos, h]

/-- [RGAT 184.2] Cuando el período no cabe entero en el tope de 60 días, los días concedidos son los que
restan hasta el tope, y ninguno si no se adopta esa lectura. -/
theorem la_cortesia_se_recorta_hasta_el_tope (periodos : List PeriodoDeCortesia)
    (p : PeriodoDeCortesia) (c : Criterios)
    (hden : p.denegacionNotificadaAntesDelInicio = false)
    (hc : cabeLaCortesia (periodos ++ [p]) = false) :
    diasDeCortesiaConcedidos periodos p c
      = if c.cortesiaSeRecortaAlLimite then
          Nat.min p.dias
            (diasMaximosDeCortesiaEnElProcedimiento - diasDeCortesiaAcumulados periodos)
        else 0 := by
  simp [diasDeCortesiaConcedidos, hden, hc]

/-- [RGAT 184.2] Con 7 y 30 días ya concedidos, una tercera solicitud de 30 días se concede recortada a
los 23 días que restan hasta el tope de 60. -/
theorem la_tercera_solicitud_se_recorta_a_veintitres :
    diasDeCortesiaConcedidos [⟨7, true, true, true, false⟩, ⟨30, true, true, true, false⟩]
        ⟨30, true, true, true, false⟩ = 23 := by decide

/-- [RGAT 184.3] Las actuaciones con conocimiento formal del obligado posteriores al plazo máximo de
duración del procedimiento interrumpen la prescripción de la totalidad de las obligaciones y periodos
a los que se refiere el procedimiento, no solo de la obligación comprobada. -/
def interrumpeLaPrescripcionTrasElPlazoMaximo : Bool := true

/-- [RGAT 184.3] Si la superación del plazo máximo se constata durante el procedimiento, se comunica
formalmente al obligado indicándole las obligaciones y periodos por los que se continúa. -/
def seComunicaLaSuperacionDelPlazoMaximo (seConstataDuranteElProcedimiento : Bool) : Bool :=
  seConstataDuranteElProcedimiento

/-- [RGAT 184.3] La comunicación de la superación del plazo solo procede cuando se constata durante el
procedimiento, y la actuación posterior al plazo máximo interrumpe siempre la prescripción. -/
theorem la_superacion_constatada_se_comunica :
    seComunicaLaSuperacionDelPlazoMaximo true = true
      ∧ seComunicaLaSuperacionDelPlazoMaximo false = false
      ∧ interrumpeLaPrescripcionTrasElPlazoMaximo = true := by decide

/-- [RGAT 183] El trámite de audiencia previo a las actas se rige por el art. 96. -/
def elTramiteDeAudienciaPrevioALasActasSigueEl96 : Bool := true

example : diasAlegacionesContraLaMedidaCautelar = 5 := by decide
example : diasParaRatificarLaMedidaCautelar = 15 := by decide
example : periodoDeCortesiaProcede ⟨7, true, true, true, false⟩ = true := by decide
example : periodoDeCortesiaProcede ⟨6, true, true, true, false⟩ = false := by decide
example : periodoDeCortesiaProcede ⟨7, true, true, false, false⟩ = false := by decide
example : diasDeCortesiaAcumulados [⟨7, true, true, true, false⟩, ⟨30, true, true, true, false⟩]
    = 37 := by decide
example : cabeLaCortesia [⟨7, true, true, true, false⟩, ⟨30, true, true, true, false⟩] = true :=
  by decide
example : cabeLaCortesia [⟨7, true, true, true, false⟩, ⟨54, true, true, true, false⟩] = false :=
  by decide
example : diasDeCortesiaConcedidos [] ⟨30, true, true, true, true⟩ = 0 := by decide
example : diasDeCortesiaConcedidos [⟨7, true, true, true, false⟩, ⟨30, true, true, true, false⟩]
    ⟨30, true, true, true, false⟩ { cortesiaSeRecortaAlLimite := false } = 0 := by decide
example : laReanudacionPuedeSerElDiaHabilSiguiente false = false := by decide

/-! ## Arts. 185 a 188. Las actas de inspección -/

/-- [RGAT 185.2] Si el obligado no comparece, no puede firmar o se niega, el acta se firma solo por el
funcionario. -/
def elActaSeFirmaSoloPorElFuncionario (noCompareceONoFirma : Bool) : Bool :=
  noCompareceONoFirma

/-- [RGAT 185.2] Sin comparecencia o con negativa a suscribir, se formaliza acta de disconformidad. -/
def seFormalizaActaDeDisconformidad (noCompareceONoFirma : Bool) : Bool :=
  noCompareceONoFirma

/-- [RGAT 185.2] Compareciendo y negándose a suscribir, se tiene por rechazada la notificación a los
efectos del art. 111 LGT. -/
def seTienePorRechazadaLaNotificacion (compareceYSeNiega : Bool) : Bool :=
  compareceYSeNiega

/-- [RGAT 185.2] Sin comparecencia, el cómputo del plazo del procedimiento inspector se suspende desde
el intento de notificación del acta hasta que se consiga efectuar la notificación. -/
def suspendeElPlazoInspectorLaNotificacionDelActa (noComparece : Bool) : Bool :=
  noComparece

/-- [RGAT 185.2] El plazo del procedimiento inspector queda suspendido con el acta intentada y no
notificada, y no lo está cuando el acta se entiende notificada por la firma. -/
theorem el_acta_no_notificada_suspende_el_plazo :
    suspendeElPlazoInspectorLaNotificacionDelActa true = true
      ∧ suspendeElPlazoInspectorLaNotificacionDelActa false = false := by decide

/-- [RGAT 185.3] En los supuestos de solidaridad y de sucesores, la firma de un acta con acuerdo o de
conformidad exige la aceptación de todos los comparecidos. -/
def exigeLaAceptacionDeTodosLosComparecidos (_hayVariosObligados : Bool) : Bool := true

/-- [RGAT 185.4] Las actas no son recurribles: solo lo son las liquidaciones que de ellas resulten. -/
def elActaEsRecurrible : Bool := false

/-- [RGAT 185.2] Con negativa a suscribir no hay conformidad posible: el acta es de disconformidad. -/
theorem la_negativa_a_firmar_lleva_a_la_disconformidad :
    seFormalizaActaDeDisconformidad true = true
      ∧ seFormalizaActaDeDisconformidad false = false := by decide

/-- [RGAT 185.4] El acta de inspección no se impugna: se impugna la liquidación. -/
example : elActaEsRecurrible = false := by decide

/-- [RGAT 186.5.b)] [RGAT 186.7] Depósito o garantía del acta con acuerdo: cubre la deuda, la sanción y
el 20 por ciento de ambas. -/
def importeDeLaGarantiaDelActaConAcuerdo (deuda sancion : Centimos) : Centimos :=
  deuda + sancion + aplicarPorcentaje (deuda + sancion) 20

/-- [RGAT 186.5.a)] [RGAT 186.5.b)] La garantía cubre siempre, al menos, la deuda y la sanción que
cubre el depósito. -/
theorem la_garantia_cubre_el_deposito (deuda sancion : Centimos) :
    deuda + sancion ≤ importeDeLaGarantiaDelActaConAcuerdo deuda sancion := by
  unfold importeDeLaGarantiaDelActaConAcuerdo
  exact Nat.le_add_right (deuda + sancion) (aplicarPorcentaje (deuda + sancion) 20)

/-- [RGAT 186.5.b)] Una deuda de 1.000 euros y una sanción de 500 exigen garantía de 1.800 euros. -/
theorem garantia_de_mil_y_quinientos : importeDeLaGarantiaDelActaConAcuerdo (euros 1000) (euros 500)
    = euros 1800 := by decide

/-- [RGAT 186.6] Sin justificante del depósito o garantía en el momento de la firma se entiende
desistida el acta con acuerdo. -/
def seDesisteDelActaConAcuerdo (aportaElJustificante : Bool) : Bool :=
  !aportaElJustificante

/-- [RGAT 186.7] Plazo para notificar la liquidación que rectifique errores materiales del acta con
acuerdo: diez días hábiles. -/
def diasHabilesDelActaConAcuerdo : Nat := 10

/-- [RGAT 186.7] Notificada la liquidación en los diez días hábiles, no hay liquidación tácita. -/
def hayLiquidacionTacitaDelActaConAcuerdo (diasSinNotificar : Nat) : Bool :=
  decide (diasHabilesDelActaConAcuerdo ≤ diasSinNotificar)

/-- [RGAT 186.7] Al décimo día hábil sin notificación la liquidación se entiende dictada; al noveno,
no. -/
theorem liquidacion_tacita_del_acta_con_acuerdo :
    hayLiquidacionTacitaDelActaConAcuerdo 10 = true
      ∧ hayLiquidacionTacitaDelActaConAcuerdo 9 = false := by decide

/-- [RGAT 186.7] Sin justificante no hay acta con acuerdo. -/
theorem sin_justificante_no_hay_acta_con_acuerdo :
    seDesisteDelActaConAcuerdo false = true := by decide

/-- [RGAT 187.3] Plazo del órgano competente para liquidar tras el acta de conformidad: un mes desde
el día siguiente al del acta. -/
def mesesParaLiquidarElActaDeConformidad : Nat := 1

/-- [RGAT 187.3] Transcurrido el mes sin notificar el acuerdo, la liquidación se entiende dictada y
notificada el día siguiente conforme a la propuesta del acta. -/
def liquidacionTacitaDelActaDeConformidad (meses : Nat) : Bool :=
  decide (mesesParaLiquidarElActaDeConformidad ≤ meses)

/-- [RGAT 187.3] Al mes el acta de conformidad produce liquidación tácita; a los cero meses no. -/
theorem conformidad_tacita_al_mes :
    liquidacionTacitaDelActaDeConformidad 1 = true
      ∧ liquidacionTacitaDelActaDeConformidad 0 = false := by decide

/-- [RGAT 187.3.b)] El acuerdo de rectificación abre quince días de alegaciones. -/
def diasAlegacionesTrasElAcuerdoDeRectificacion : Nat := 15

/-- [RGAT 187.4] El obligado no puede revocar la conformidad, sin perjuicio de recurrir la liquidación. -/
def elObligadoPuedeRevocarLaConformidad : Bool := false

/-- [RGAT 187.2.a)] Con conformidad parcial y sin cantidad a devolver se formalizan dos actas
relacionadas: una de conformidad y otra de disconformidad. -/
def actasDeLaConformidadParcial (resultaCantidadADevolver : Bool) : Nat :=
  match resultaCantidadADevolver with
  | true => 1
  | false => 2

/-- [RGAT 187.2] La conformidad parcial sin devolución da dos actas; con devolución, un acta única de
disconformidad. -/
theorem actas_de_la_conformidad_parcial :
    actasDeLaConformidadParcial false = 2 ∧ actasDeLaConformidadParcial true = 1 := by decide

/-- [RGAT 188.1] Plazo de alegaciones del acta de disconformidad: 15 días desde el día siguiente a la
negativa, la firma o la notificación. -/
def diasAlegacionesDelActaDeDisconformidad : Nat := 15

/-- [RGAT 188.4.b)] Plazo para la puesta de manifiesto tras completar el expediente: 15 días. -/
def diasPuestaDeManifiestoTrasCompletarElExpediente : Nat := 15

/-- [RGAT 188.1] [RGAT 127.4] Los quince días del acta de disconformidad coinciden con los de la
rectificación de autoliquidaciones y superan los diez de la verificación de datos. -/
theorem los_quince_dias_del_acta :
    diasAlegacionesDelActaDeDisconformidad
        = diasAlegacionesRectificacionDeAutoliquidaciones
      ∧ diasDeAlegaciones .verificacionDeDatos < diasAlegacionesDelActaDeDisconformidad := by
  decide

/-- [RGAT 188.3] El acuerdo de rectificación de la propuesta por cuestiones no alegadas abre quince días
para alegar y manifestar conformidad o disconformidad. -/
def seConcedeNuevoPlazoSiLaRectificacionAfectaACuestionesNoAlegadas
    (afectaACuestionesNoAlegadas : Bool) :
    Bool :=
  afectaACuestionesNoAlegadas

example : elActaEsRecurrible = false := by decide
example : seDesisteDelActaConAcuerdo true = false := by decide
example : elObligadoPuedeRevocarLaConformidad = false := by decide
example : diasAlegacionesDelActaDeDisconformidad = 15 := by decide

/-! ## Arts. 178 a 190. Alcance y clases de liquidación -/

/-- [RGAT 178.2] [RGAT 178.3] Alcance de las actuaciones inspectoras. -/
inductive AlcanceDeLasActuaciones where
  /-- [RGAT 178.2] Alcance general, que es el que rige salvo indicación en contra. -/
  | general
  /-- [RGAT 178.3] Alcance parcial. -/
  | parcial
  deriving Repr, DecidableEq

/-- [RGAT 178.2] Las actuaciones son generales salvo que la comunicación de inicio o el acuerdo
indiquen otra cosa. -/
def alcanceDeLasActuaciones (seIndicaAlcanceParcial : Bool) : AlcanceDeLasActuaciones :=
  match seIndicaAlcanceParcial with
  | true => .parcial
  | false => .general

/-- [RGAT 178.2] Sin indicación en contra, la inspección es de alcance general. -/
theorem sin_indicacion_el_alcance_es_general :
    alcanceDeLasActuaciones false = .general := rfl

/-- [RGAT 190.1] Carácter de las liquidaciones derivadas de las actas. -/
inductive ClaseDeLiquidacion where
  /-- [RGAT 190.1] Liquidación definitiva. -/
  | definitiva
  /-- [RGAT 190.1] Liquidación provisional. -/
  | provisional
  deriving Repr, DecidableEq

/-- [RGAT 190.1] Las liquidaciones de actuaciones parciales son siempre provisionales; las de alcance
general son definitivas salvo en los supuestos de los apartados 2 a 4. -/
def claseDeLiquidacion (alcance : AlcanceDeLasActuaciones) (concurreSupuestoDeProvisionalidad : Bool) :
    ClaseDeLiquidacion :=
  match alcance, concurreSupuestoDeProvisionalidad with
  | .parcial, _ => .provisional
  | .general, true => .provisional
  | .general, false => .definitiva

/-- [RGAT 190.1] Una actuación de alcance parcial produce siempre liquidación provisional, concurra o
no el supuesto de provisionalidad. -/
theorem la_actuacion_parcial_es_siempre_provisional (concurre : Bool) :
    claseDeLiquidacion .parcial concurre = .provisional := by
  cases concurre <;> rfl

/-- [RGAT 190.1] La actuación de alcance general sin supuesto de provisionalidad produce liquidación
definitiva. -/
theorem la_actuacion_general_sin_supuesto_es_definitiva :
    claseDeLiquidacion .general false = .definitiva := rfl

/-- [RGAT 190.2.a)] La comprobación de una obligación que depende de otra no comprobada obliga a
liquidar con carácter provisional. -/
def haySupuestoDeProvisionalidad (elementoDependeDeOtraObligacionNoComprobada : Bool) : Bool :=
  elementoDependeDeOtraObligacionNoComprobada

/-- [RGAT 189] Formas de terminación del procedimiento inspector. -/
inductive FormaDeTerminacionDeLaInspeccion where
  /-- [RGAT 189.1] Liquidación del órgano competente para liquidar. -/
  | liquidacion
  /-- [RGAT 189.1] Acto de alteración catastral. -/
  | actoDeAlteracionCatastral
  /-- [RGAT 189.4] Acuerdo cuando no procede formalizar acta. -/
  | acuerdoSinActa
  /-- [RGAT 189.5] Diligencia o informe en la comprobación de obligaciones formales. -/
  | diligenciaOInforme
  deriving Repr, DecidableEq

/-- [RGAT 189.4] Cuando no procede formalizar acta, el procedimiento termina por acuerdo del órgano
competente para liquidar a propuesta del que realizó las actuaciones, con informe. -/
def terminaPorAcuerdoSinActa (noProcedeFormalizarActa : Bool) : Bool :=
  noProcedeFormalizarActa

/-- [RGAT 189.5] La comprobación de obligaciones formales termina por diligencia o informe. -/
def laComprobacionDeObligacionesFormalesTerminaPorDiligencia : Bool := true

example : claseDeLiquidacion .general true = .provisional := by decide
example : claseDeLiquidacion .parcial false = .provisional := by decide
example : haySupuestoDeProvisionalidad true = true := by decide

/-! ## Arts. 194, 197 bis y 197 ter. Conflicto en la aplicación de la norma e indicios de delito -/

/-- [RGAT 194.1] Plazo de alegaciones del conflicto en la aplicación de la norma: 15 días. -/
def diasAlegacionesDelConflictoDeNorma : Nat := 15

/-- [RGAT 194.2] La remisión a la Comisión consultiva suspende el cómputo del plazo del procedimiento
inspector. -/
def laRemisionALaComisionConsultivaSuspendeElPlazo : Bool := true

/-- [RGAT 194.6] Los informes de la Comisión consultiva se publican trimestralmente. -/
def publicacionesAnualesDeLaComisionConsultiva : Nat := 4

/-- [RGAT 194.6] Cuatro publicaciones al año equivalen a una trimestral. -/
example : publicacionesAnualesDeLaComisionConsultiva = 4 := by decide

/-- [RGAT 197 bis.2] Situación en la que se aprecian indicios de delito contra la Hacienda Pública. -/
structure IndiciosDeDelito where
  /-- [RGAT 197 bis.2] Ya se había dictado liquidación administrativa. -/
  liquidacionAdministrativaDictada : Bool
  /-- [RGAT 197 bis.2] Ya se había impuesto sanción. -/
  sancionImpuesta : Bool
  /-- [RGAT 197 bis.1] La apreciación se produce en el seno de un procedimiento inspector. -/
  enElSenoDeUnProcedimientoInspector : Bool
  deriving Repr, DecidableEq

/-- [RGAT 197 bis.1] [RGAT 197 bis.3] Con indicios de delito se pasa el tanto de culpa a la
jurisdicción o al Ministerio Fiscal. La anotación del texto consolidado (STS de 25 de septiembre de
2019) anula el apartado 2 en cuanto permite hacerlo cuando ya hay liquidación o sanción: con la
lectura adoptada el tanto de culpa no procede en ese caso. -/
def procedePasarElTantoDeCulpa (i : IndiciosDeDelito) (c : Criterios := {}) : Bool :=
  match c.indiciosDelitoTrasLiquidacionFirme with
  | true => true
  | false => !(i.liquidacionAdministrativaDictada || i.sancionImpuesta)

/-- [RGAT 197 bis.2] Con la lectura adoptada, dictada la liquidación administrativa no procede pasar el
tanto de culpa; con la alternativa, sí. -/
theorem el_tanto_de_culpa_tras_la_liquidacion :
    procedePasarElTantoDeCulpa ⟨true, false, true⟩ = false
      ∧ procedePasarElTantoDeCulpa ⟨true, false, true⟩
          { indiciosDelitoTrasLiquidacionFirme := true } = true := by decide

/-- [RGAT 197 bis.2] Impuesta la sanción tampoco procede el tanto de culpa con la lectura adoptada. -/
theorem el_tanto_de_culpa_tras_la_sancion :
    procedePasarElTantoDeCulpa ⟨false, true, true⟩ = false := by decide

/-- [RGAT 197 bis.1] Sin liquidación ni sanción previas, el tanto de culpa procede siempre. -/
theorem el_tanto_de_culpa_sin_liquidacion_previa :
    procedePasarElTantoDeCulpa ⟨false, false, true⟩ = true := by decide

/-- [RGAT 197 ter.1] Concurrencia de los supuestos del art. 251.1 LGT en que la Administración se
abstiene de practicar la liquidación vinculada a delito. -/
def seAbstieneDeLiquidar (concurreSupuestoDel251_1 : Bool) : Bool :=
  concurreSupuestoDel251_1

/-- [RGAT 197 ter.1] La liquidación vinculada a delito no se practica cuando concurre el supuesto del
art. 251.1 LGT. -/
def sePracticaLaLiquidacionVinculadaADelito (concurreSupuestoDel251_1 : Bool) : Bool :=
  !concurreSupuestoDel251_1

/-- [RGAT 197 ter.2.a)] Cuando se abstiene de liquidar, no se concede trámite de audiencia ni de
alegaciones. -/
def seConcedeTramiteDeAudiencia (concurreSupuestoDel251_1 : Bool) : Bool :=
  !concurreSupuestoDel251_1

/-- [RGAT 197 ter.1] [RGAT 197 ter.2.a)] Abstenerse de liquidar y no conceder audiencia son la misma
decisión: los dos predicados coinciden. -/
theorem abstenerse_es_no_oir :
    (∀ b, sePracticaLaLiquidacionVinculadaADelito b = seConcedeTramiteDeAudiencia b)
      ∧ sePracticaLaLiquidacionVinculadaADelito true = false := by
  refine ⟨fun b => rfl, ?_⟩
  decide

/-- [RGAT 197 ter.2.c)] [RGAT 197 ter.3] Plazo de seis meses desde la recepción del expediente cuando el
que resta del art. 150.1 LGT es menor. -/
def mesesMinimosTrasLaDevolucionDelExpediente : Nat := 6

/-- [RGAT 197 ter.3] Plazo restante del procedimiento inspector tras la devolución del expediente. -/
def plazoTrasLaDevolucionDelExpediente (mesesRestantes : Nat) : Nat :=
  Nat.max mesesRestantes mesesMinimosTrasLaDevolucionDelExpediente

/-- [RGAT 197 ter.3] El plazo tras la devolución nunca baja de seis meses. -/
theorem el_plazo_tras_la_devolucion_nunca_baja_de_seis (mesesRestantes : Nat) :
    mesesMinimosTrasLaDevolucionDelExpediente ≤ plazoTrasLaDevolucionDelExpediente mesesRestantes :=
  Nat.le_max_right mesesRestantes mesesMinimosTrasLaDevolucionDelExpediente

/-- [RGAT 197 ter.3] El plazo tras la devolución respeta el que restaba si era mayor. -/
theorem el_plazo_tras_la_devolucion_respeta_el_restante (mesesRestantes : Nat) :
    mesesRestantes ≤ plazoTrasLaDevolucionDelExpediente mesesRestantes :=
  Nat.le_max_left mesesRestantes mesesMinimosTrasLaDevolucionDelExpediente

/-- [RGAT 197 ter.3] Con dos meses restantes el procedimiento dispone de seis; con nueve, de nueve. -/
theorem frontera_del_plazo_tras_la_devolucion :
    plazoTrasLaDevolucionDelExpediente 2 = 6 ∧ plazoTrasLaDevolucionDelExpediente 9 = 9 := by decide

/-- [RGAT 197 bis.3] Cuando la jurisdicción no aprecia delito, la Administración continúa con arreglo a
los hechos probados, sin poder impugnarlos. -/
def sePuedenImpugnarLosHechosProbadosEnLaResolucionJudicial : Bool := false

/-- [RGAT 197 bis.3] Los hechos probados en la resolución judicial vinculan a la Administración. -/
example : sePuedenImpugnarLosHechosProbadosEnLaResolucionJudicial = false := by decide

example : diasAlegacionesDelConflictoDeNorma = 15 := by decide
example : seAbstieneDeLiquidar true = true := by decide
example : sePracticaLaLiquidacionVinculadaADelito false = true := by decide

/-! ## Disposición adicional segunda. Dispensa de garantía en el aplazamiento -/

/-- [RGAT DA2.2] Quedan dispensadas de aportar garantía las deudas que en su conjunto no excedan de
6.000 euros, acumulando las de la propia solicitud y las pendientes del mismo deudor. -/
def dispensaDeGarantiaPorImporte (importeConjunto : Centimos) : Bool :=
  noSuperaUmbral importeConjunto umbralDeudaSinGarantiaAplazamiento

/-- [RGAT DA2.2] En el límite exacto de 6.000 euros la dispensa alcanza; en 6.000,01 euros no. -/
theorem frontera_de_la_dispensa_de_garantia :
    dispensaDeGarantiaPorImporte (euros 6000) = true
      ∧ dispensaDeGarantiaPorImporte (euros 6000 + 1) = false := by decide

/-- [RGAT DA2.2] La acumulación retira la dispensa: una deuda de 4.000 euros se dispensa y dos deudas
de 4.000 euros del mismo deudor ya no. -/
theorem la_acumulacion_retira_la_dispensa :
    dispensaDeGarantiaPorImporte (euros 4000) = true
      ∧ dispensaDeGarantiaPorImporte (euros 4000 + euros 4000) = false := by decide

end LeyEspanola.LGT.ReglamentoGestionInspeccion
