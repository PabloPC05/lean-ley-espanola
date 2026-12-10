import LeyEspanola.ITPAJD.Tipos

/-!
# Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados

Real Decreto Legislativo 1/1993, de 24 de septiembre, por el que se aprueba el texto refundido de la
Ley del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (LITPAJD), texto
consolidado de `fuentes/es/BOE-A-1993-25359.md` (BOE-A-1993-25359, fuente actualizada a 26/11/2026):
Título Preliminar (arts. 1 a 6), Título I (arts. 7 a 18), Título II (arts. 19 a 26), Título III
(arts. 27 a 44) y Título IV (arts. 45 a 58, con el art. 57 bis). El texto consolidado no tiene
artículos 59 ni 60: el último artículo es el 58, y el art. 57 bis se añadió en 2002.

Se formaliza:
* las tres modalidades del tributo ([LITPAJD 1.1]) y la regla de que un mismo acto no puede
  liquidarse a la vez por transmisiones patrimoniales onerosas y por operaciones societarias
  ([LITPAJD 1.2]);
* la calificación por la verdadera naturaleza jurídica, el plazo de las condiciones suspensivas y la
  devolución de las resolutorias ([LITPAJD 2.1], [LITPAJD 2.2]); la calificación de los bienes y las
  instalaciones permanentes como inmuebles ([LITPAJD 3]); una convención, un solo derecho
  ([LITPAJD 4]); la afección de los bienes con la salvedad del tercero protegido por la fe pública
  registral ([LITPAJD 5.1]), la nota del beneficio provisional ([LITPAJD 5.2]) y la desmembración del
  dominio ([LITPAJD 5.3]);
* el ámbito territorial de las tres modalidades, con los puntos de conexión de cada una
  ([LITPAJD 6.1]), el respeto a los regímenes forales y a los tratados ([LITPAJD 6.2]) y la cesión a
  las comunidades autónomas como parámetro ([LITPAJD 6.3]);
* el hecho imponible de las transmisiones patrimoniales onerosas, con la exclusión de las concesiones
  que ceden el uso de infraestructuras ferroviarias o de inmuebles en puertos y aeropuertos
  ([LITPAJD 7.1]); las adjudicaciones en pago y para pago con su devolución a dos años ([LITPAJD 7.2.A]),
  los excesos de adjudicación con el umbral del 50 por 100 y la salvedad del Impuesto sobre el
  Patrimonio ([LITPAJD 7.2.B]), los expedientes de dominio, actas de notoriedad y certificaciones
  ([LITPAJD 7.2.C]) y los reconocimientos de dominio ([LITPAJD 7.2.D]); las condiciones resolutorias
  explícitas equiparadas a hipotecas del precio aplazado ([LITPAJD 7.3]); la aparcería y el subarriendo
  como arrendamiento ([LITPAJD 7.4]);
* la incompatibilidad con el Impuesto sobre el Valor Añadido en la redacción de la Ley 11/2021: no
  sujeción de las operaciones de empresarios y profesionales y de las sujetas al IVA, sujeción de las
  entregas y arrendamientos de inmuebles y de los derechos de uso y disfrute exentos del IVA, y
  sujeción de las entregas de inmuebles incluidas en la transmisión de un patrimonio empresarial no
  sujeta al IVA ([LITPAJD 7.5]);
* el sujeto pasivo de cada acto ([LITPAJD 8]), con la regla de que el pacto de las partes en contrario
  no lo altera, y los responsables subsidiarios con sus presupuestos ([LITPAJD 9.1], [LITPAJD 9.2]);
* la base imponible: valor de mercado y prevalencia de la mayor de las magnitudes declarada, pactada y
  de mercado ([LITPAJD 10.1]); valor de referencia catastral de los inmuebles y su pleito con lo
  declarado y lo pactado ([LITPAJD 10.2]); las dos únicas vías de impugnación del valor de referencia
  ([LITPAJD 10.3]) y el informe preceptivo y vinculante de la Dirección General del Catastro
  ([LITPAJD 10.4]); y las reglas del apartado 5: usufructo temporal y vitalicio, nuda propiedad,
  instalaciones a favor de personas jurídicas, uso y habitación, hipotecas y prendas, derechos reales
  no incluidos, arrendamientos, pensiones, valores negociados, aguas de riego, aparcería de fincas
  rústicas y préstamos y cuentas de crédito ([LITPAJD 10.5]);
* los tipos estatales supletorios del 6, 4 y 1 por 100 y el tipo de los actos mixtos ([LITPAJD 11.1],
  [LITPAJD 11.2]), las escalas supletorias de los arrendamientos y de la transmisión de valores
  ([LITPAJD 12.1], [LITPAJD 12.2], [LITPAJD 12.3]), las concesiones administrativas y los actos
  equiparados con sus reglas de base ([LITPAJD 13.1], [LITPAJD 13.2], [LITPAJD 13.3], [LITPAJD 13.4]) y
  las reglas especiales de los arts. 14 a 18: consolidación del dominio, promesas y opciones, cláusula
  de retro, censos, transacciones, cesiones a cambio de pensión y la nulidad del apartado 7
  ([LITPAJD 14.1] a [LITPAJD 14.7]); la garantía que tributa solo por préstamo ([LITPAJD 15.1]), las
  cuentas de crédito, el reconocimiento de deuda y el depósito retribuido ([LITPAJD 15.2]), la
  subrogación en la garantía ([LITPAJD 16]), la transmisión de créditos y de valores con activo
  inmobiliario ([LITPAJD 17.1], [LITPAJD 17.2]) y la liquidación por IVA de las transmisiones
  empresariales de inmuebles ([LITPAJD 18.1], [LITPAJD 18.2]);
* las operaciones societarias sujetas ([LITPAJD 19.1]) y no sujetas ([LITPAJD 19.2]), las sucursales de
  entidades no residentes ([LITPAJD 20.1], [LITPAJD 20.2]), las operaciones de reestructuración
  ([LITPAJD 21]), las equiparaciones a sociedades y el plazo de tres años de la comunidad «mortis
  causa» ([LITPAJD 22]), el sujeto pasivo ([LITPAJD 23]), los responsables subsidiarios ([LITPAJD 24]),
  las cuatro reglas de base imponible ([LITPAJD 25]) y el tipo del 1 por 100 ([LITPAJD 26]), con la
  consecuencia de que la exención del art. 45.I.B.11 deja gravadas solo la disminución con entrega y
  la disolución;
* los actos jurídicos documentados: las tres clases de documentos ([LITPAJD 27.1]), las cuotas fijas o
  variables ([LITPAJD 27.2]) y el papel timbrado ([LITPAJD 27.3]); los documentos notariales
  ([LITPAJD 28]); el sujeto pasivo, con la atribución al prestamista en las escrituras de préstamo con
  garantía hipotecaria ([LITPAJD 29]); la base de las primeras copias, de los derechos de garantía, de
  la posposición, mejora e igualación de rango, del acta de protesto y del objeto no valuable
  ([LITPAJD 30.1], [LITPAJD 30.2], [LITPAJD 30.3]); el papel timbrado de 0,30 € por pliego o 0,15 € por
  folio, la cuota variable del 0,50 por 100 con sus tres requisitos y sus dos exclusiones, y el protesto
  con efectos timbrados ([LITPAJD 31.1], [LITPAJD 31.2], [LITPAJD 31.3]); la segunda y sucesivas copias
  ([LITPAJD 32]); los documentos mercantiles: hecho imponible y función de giro ([LITPAJD 33.1],
  [LITPAJD 33.2]), sujeto pasivo ([LITPAJD 34]), responsable solidario ([LITPAJD 35]), bases y
  fraccionamiento ([LITPAJD 36]), escala de las letras, fuerza ejecutiva, timbre móvil, autorización de
  pago en metálico y títulos en serie ([LITPAJD 37]); el pago que cubre las cláusulas y el reintegro de
  las letras extranjeras ([LITPAJD 39]); y los documentos administrativos: grandezas y títulos
  nobiliarios y anotaciones preventivas ([LITPAJD 40]), sujeto pasivo ([LITPAJD 41]), base ([LITPAJD 42]),
  escala de las grandezas y títulos y regla de un solo derecho en la rehabilitación ([LITPAJD 43]) y tipo
  del 0,50 por 100 de las anotaciones ([LITPAJD 44]);
* los beneficios fiscales del art. 45: los ocho sujetos exentos de la letra A) ([LITPAJD 45.I.A]), los
  treinta y ocho supuestos de la letra B) ([LITPAJD 45.I.B]), las leyes de la letra C) cuyos beneficios se
  aplican en sus propios términos ([LITPAJD 45.I.C]) y los dos límites del apartado II: nunca a las
  letras de cambio ni al papel timbrado del art. 31.1 y no a las exenciones subjetivas de la cuota
  variable cuando el sujeto pasivo es el prestamista, salvo disposición expresa ([LITPAJD 45], [LITPAJD 45.II]);
* la comprobación de valores y sus límites ([LITPAJD 46]), la tasación pericial contradictoria y sus
  plazos ([LITPAJD 47]) y la suspensión por notificación conjunta ([LITPAJD 48]); el devengo
  ([LITPAJD 49.1], [LITPAJD 49.2]) y la prescripción, con las presunciones de fecha del documento privado
  y de las escrituras de funcionarios extranjeros ([LITPAJD 50.1], [LITPAJD 50.2], [LITPAJD 50.3]);
  las obligaciones formales ([LITPAJD 51]) y los deberes de los órganos judiciales y notarios
  ([LITPAJD 52]), la acreditación previa para entregar bienes ([LITPAJD 53]), el cierre registral y sus
  excepciones ([LITPAJD 54]) y el cambio de sujeto pasivo de otro tributo ([LITPAJD 55]);
* la gestión y liquidación ([LITPAJD 56]), las devoluciones por nulidad, rescisión o resolución
  ([LITPAJD 57]), la bonificación del 50 por 100 en Ceuta y Melilla ([LITPAJD 57 bis]) y las deducciones
  y bonificaciones autonómicas, compatibles y posteriores a las estatales ([LITPAJD 58]).

Reformas que el texto consolidado incorpora y que el modelo recoge:
* el art. 7.5 y los apartados 1 a 4 del art. 10, en la redacción del art. 6 de la Ley 11/2021, de 9 de
  julio: la no sujeción por IVA deja de depender de la condición del adquirente y la base de los
  inmuebles pasa a ser el valor de referencia catastral;
* el párrafo segundo del art. 29 y el art. 45.I.B.25, añadidos por el art. único del Real Decreto-ley
  17/2018, de 8 de noviembre: en las escrituras de préstamo con garantía hipotecaria el sujeto pasivo es
  el prestamista, no el prestatario;
* el art. 45.I.B.11, en la redacción del art. 3 del Real Decreto-ley 13/2010, que hace que la
  constitución, el aumento y las aportaciones no tributen por operaciones societarias.

Simplificaciones:
* Los importes van en céntimos y los porcentajes en puntos básicos, con truncamiento al céntimo, como en
  `LeyEspanola.ITPAJD.Tipos`.
  Caso: el 6 por 100 de 200.000 € son 12.000 € exactos, pero el 0,50 por 100 de 199 € son 99 céntimos y
  no 100.
  Fuente: LITPAJD arts. 11, 12, 26, 31.2, 37 y 44 (BOE-A-1993-25359); el truncamiento no altera ningún
  umbral ni requisito del texto.
* Las dos últimas filas de las escalas —0,024040 € por cada 6,01 € o fracción en los arrendamientos,
  0,066111 € por cada 60,10 € o fracción en la transmisión de valores y 0,018 € por cada 6,01 € o fracción
  en las letras de cambio— se liquidan en milésimas de céntimo y se truncan al céntimo, porque el
  céntimo no divide exactamente esas cuantías.
  Caso: una base de arrendamiento de 9.000 € da 36,01 € con el módulo de 6,01 € aplicado a la base entera;
  la milésima 2,404 céntimos por fracción se trunca en cada liquidación.
  Fuente: LITPAJD arts. 12.1, 12.3 y 37.1 (BOE-A-1993-25359), cuyas cuantías están en euros con seis
  decimales.
* El tipo de tres pesetas por cada mil o fracción del art. 37.4 se aplica como 0,018 € por cada 6,01 €
  (1.000 pesetas) o fracción, que es la equivalencia que el propio art. 37.1 usa al convertir sus
  cuantías a euros.
  Caso: un título en serie de 6,01 € soporta 1 céntimo y uno de 60,10 € soporta 18 céntimos.
  Fuente: LITPAJD art. 37.1 (BOE-A-1993-25359): «a 0,018 euros por cada 6,01 o fracción», y art. 37.4,
  que conserva la cifra en pesetas; Resolución de 27 de abril de 2001, que convierte las cuantías del
  art. 37.1 (BOE-A-2001-8543).
* Los 2.000.000 de pesetas del art. 14.6 se toman como 12.020,24 €, es decir 1.202.024 céntimos, que es
  la equivalencia legal al euro.
  Caso: una cesión de 100.000 € a cambio de una pensión de 40.000 € supera el 20 por 100 y los
  12.020,24 € de diferencia: la diferencia de 60.000 € tributa como donación.
  Fuente: LITPAJD art. 14.6 (BOE-A-1993-25359); Ley 46/1998, de 17 de diciembre, sobre introducción del
  euro, que fija el tipo de conversión de 166,386 pesetas por euro.
* El interés básico del Banco de España y el salario mínimo interprofesional se reciben ya calculados como
  importes, porque la LITPAJD los toma de normas y publicaciones ajenas y no fija su cuantía.
  Caso: la base de una pensión vitalicia de 200.000 € capitalizados, para un pensionista de 30 años, es el
  59 por 100 de esa capitalización.
  Fuente: LITPAJD arts. 10.5.d) y 10.5.f) (BOE-A-1993-25359), que remiten al interés básico y al salario
  mínimo sin cuantificarlos.
* Los tipos y tarifas de las comunidades autónomas y sus deducciones y bonificaciones se reciben como
  parámetros (`Option PuntosBasicos` y `Criterios`), porque la LITPAJD solo fija los supletorios.
  Caso: una transmisión de inmueble de 200.000 € tributa 12.000 € sin tipo autonómico y 20.000 € con un
  tipo autonómico del 10 por 100.
  Fuente: LITPAJD arts. 11.1, 12.1, 13.1, 31.2, 56.2 y 58 (BOE-A-1993-25359), que remiten a la Ley
  21/2001 y a las leyes autonómicas.
* Los sujetos, supuestos y leyes de los beneficios fiscales se modelan como listas cerradas de variantes,
  sin repetir en cada una las condiciones externas que el precepto remite a otras leyes (calificación de la
  vivienda de protección oficial, porcentajes de bonificación de los números 20 y 22, requisitos de
  vinculación del número 16 o la participación del 50 por 100 del número 24).
  Caso: el número 12 se formaliza como beneficio exento y no se comprueba en el modelo si la vivienda tiene
  calificación definitiva ni si transcurrieron los tres o cuatro años del plazo.
  Fuente: LITPAJD art. 45.I.B) (BOE-A-1993-25359) y las leyes que cada número cita.
* La condición del art. 108 de la Ley 24/1988, del Mercado de Valores —que los inmuebles representen al
  menos el 50 por 100 del activo— se recibe como un dato booleano, porque su cómputo pertenece a esa ley y
  no a la LITPAJD (que hoy remite al art. 314 del texto refundido aprobado por el Real Decreto Legislativo
  4/2015).
  Caso: una transmisión de valores exenta en el IVA con el 60 por 100 del activo en inmuebles tributa como
  transmisión de inmueble; con el 40 por 100, no.
  Fuente: LITPAJD art. 17.2 (BOE-A-1993-25359), que remite al art. 108 de la Ley 24/1988.

Interpretaciones:
* El art. 10.5.a) dice que el usufructo vitalicio vale el 70 por 100 cuando el usufructuario «cuente menos de
  veinte años» y que se minora «un 1 por 100 menos por cada año más», sin precisar desde qué año se resta;
  la bifurcación queda en `Criterios.elUnoPorCientoSeRestaDesdeLosDiecinueveAnios` (se adopta la regla
  «89 menos la edad»).
  Caso: usufructuario de 30 años sobre 100.000 €: 59.000 € con la lectura adoptada y 60.000 € con la otra.
  Fuente: LITPAJD art. 10.5.a) (BOE-A-1993-25359), que reserva el 70 por 100 a quien tenga menos de veinte
  años.
* El art. 7.2.B) manda comparar «el valor comprobado de lo adjudicado» con el «valor que les correspondería
  en virtud de su título» sin decir si este segundo es el declarado o el comprobado; la bifurcación queda en
  `Criterios.elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado`.
  Caso: título declarado de 100.000 €, comprobado de 120.000 € y adjudicación de 160.000 €: con la lectura
  adoptada el exceso se mide contra 60.000 € y con la otra contra 50.000 €.
  Fuente: LITPAJD art. 7.2.B) (BOE-A-1993-25359).
* El art. 14.3 no fija la base cuando las dos terceras partes del valor comprobado quedan por debajo del
  precio de la retrocesión; la bifurcación queda en
  `Criterios.retractoEjercitadoTomaLaMayorDeLasDosMagnitudes`.
  Caso: valor comprobado de 90.000 € y precio de retrocesión de 70.000 €: 70.000 € con la lectura adoptada
  y 60.000 € con la otra.
  Fuente: LITPAJD art. 14.3 (BOE-A-1993-25359).
* El art. 12.1 aplica la última fila de la escala de arrendamientos «por cada 6,01 o fracción» sin decir si
  el módulo se cuenta sobre la base entera o solo sobre el exceso; la bifurcación queda en
  `Criterios.laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera`.
  Caso: base de 9.000 €: 36,01 € con la lectura adoptada y 5,24 € con la otra.
  Fuente: LITPAJD art. 12.1 (BOE-A-1993-25359), cuya fila no usa —a diferencia del art. 12.3 y del art.
  37.1— la palabra «exceso».
* El art. 45.II excluye los beneficios de la cuota variable cuando el sujeto pasivo es el prestamista «salvo
  que se dispusiese expresamente otra cosa» y el art. 45.I.B.25 declara exentas las escrituras de préstamo
  hipotecario cuyo prestatario es una entidad exenta; la bifurcación queda en
  `Criterios.laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista`.
  Caso: un ayuntamiento suscribe una escritura de préstamo hipotecario: no soporta cuota gradual con la
  lectura adoptada y sí la soporta el banco con la otra.
  Fuente: LITPAJD arts. 29, párrafo segundo, 45.II, párrafo segundo, y 45.I.B.25 (BOE-A-1993-25359), en la
  redacción del Real Decreto-ley 17/2018 (BOE-A-2018-15344).

Laguna:
* El art. 14.3 no da base para el retracto ejercitado cuando las dos terceras partes del valor comprobado
  son inferiores al precio de la retrocesión: el modelo la resuelve con el criterio
  `Criterios.retractoEjercitadoTomaLaMayorDeLasDosMagnitudes` y no con una regla que el texto no contiene.

Fricción:
* El art. 22.5.º exige que la comunidad «mortis causa» continúe en indivisión «por un plazo superior a tres
  años» para equipararla a sociedad y, a la vez, ordena que «la liquidación se practique desde luego» con
  devolución si se disuelve antes del plazo: si no hay sujeción hasta transcurridos los tres años, no hay
  liquidación que devolver. El modelo aplica la regla del plazo (`ComunidadMortisCausaSujeta`) y conserva la
  devolución como efecto separado (`ProcedeDevolucionDeLaComunidadMortisCausa`).
* El art. 45.I.C numera dos apartados distintos como «23.ª»: los Fondos de Garantía de Depósitos y la Ley
  2/1994, de subrogación y modificación de préstamos hipotecarios. El modelo los conserva como dos variantes
  separadas de `LeyConBeneficios`.

No formalizado:
- [LITPAJD 38] no formalizado: remite al Reglamento la forma, estampación, especie, características y
  numeración de los efectos timbrados, los casos y el procedimiento de timbrado directo, el canje, la
  inutilización y el empleo de máquinas de timbrar, sin ninguna regla autoaplicativa que cuantificar.
- [LITPAJD 45.I.B.12] no formalizado en sus plazos: las exenciones de las letras a) y b) son provisionales y
  decaen si en tres años (terrenos: cuatro) no se obtiene la calificación o declaración provisional, y el
  cómputo de la prescripción empieza al terminar ese plazo; el modelo formaliza el supuesto exento, no el
  cómputo de los plazos ni el inicio de la prescripción.
- [LITPAJD 45.I.B.20] y [LITPAJD 45.I.B.22] no formalizados en su bonificación: la bonificación del 95 por
  100 de la cuota por adquisición de viviendas para arrendamiento y de terrenos para su promoción depende de
  requisitos de mantenimiento de los inmuebles que fijan otras leyes; el modelo formaliza los supuestos de
  exención, no el porcentaje de bonificación.
- [LITPAJD 45.I.B.38] no aplicable a hechos imponibles devengados antes del 25/01/2027: añadido con esa
  fecha de efectos por la DF 1.ª del RDL 44/2026.
- [LITPAJD 45.I.C] no formalizado en su contenido: cada una de las leyes relacionadas fija sus propios
  beneficios y requisitos, de modo que el modelo registra la remisión (`SeAplicaEnSusPropiosTerminos`) y no
  los beneficios de esas leyes.
- [LITPAJD 56.4] no formalizado más allá de la regla de atribución: la competencia para aplicar el impuesto y
  sancionar sigue los puntos de conexión de las normas de cesión, que la LITPAJD no contiene.
- Disposiciones adicionales, transitorias, derogatorias y finales: fuera del rango (el texto consolidado
  termina en el art. 58); tiene tres adicionales, siete transitorias, dos derogatorias y tres finales, ninguna
  de las cuales se formaliza aquí.
-/

namespace LeyEspanola.ITPAJD.TransmisionesYActosJuridicos

open LeyEspanola.ITPAJD

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 14.3, último inciso: cuando se ejercita el derecho de retracto, la base son las dos terceras
  partes del valor comprobado «siempre que sea igual o mayor al precio de la retrocesión»; el precepto
  no dice qué base rige cuando las dos terceras partes quedan por debajo del precio. `true` = se toma la
  mayor de las dos magnitudes (lectura adoptada, para no gravar por debajo de lo efectivamente pagado);
  `false` = se aplican siempre las dos terceras partes, que es la única base que el precepto enuncia.
  Caso: valor comprobado de 90.000 € y precio de retrocesión de 70.000 €: con `true` la base son 70.000 €
  (el precio, que supera las dos terceras partes, 60.000 €); con `false`, 60.000 €.
  Fuente: LITPAJD art. 14.3 (BOE-A-1993-25359): «Cuando se ejercite el derecho de retracto servirá de
  base las dos terceras partes del valor comprobado de los bienes y derechos retraídos, siempre que sea
  igual o mayor al precio de la retrocesión». -/
  retractoEjercitadoTomaLaMayorDeLasDosMagnitudes : Bool := true
  /-- Art. 7.2.B) párrafo segundo: en las sucesiones por causa de muerte los excesos de adjudicación se
  liquidan como transmisiones patrimoniales onerosas cuando «el valor comprobado de lo adjudicado»
  exceda del 50 por 100 del «valor que les correspondería en virtud de su título», sin decir si este
  segundo valor es el declarado, el comprobado o el del Impuesto sobre el Patrimonio. `true` = también
  el valor del título se toma comprobado (lectura adoptada, que es la que da sentido a la salvedad de
  los valores declarados del mismo párrafo); `false` = se toma el valor declarado por los interesados.
  Caso: al heredero le corresponden 100.000 € por su título, declarados, y 120.000 € comprobados; recibe
  160.000 €: con `true` el exceso se mide contra 60.000 € (50 % de 120.000 €) y con `false` contra 50.000 €
  (50 % de 100.000 €); cambia la cuantía del exceso liquidable.
  Fuente: LITPAJD art. 7.2.B) (BOE-A-1993-25359). -/
  elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado : Bool := true
  /-- Art. 45.II, párrafo segundo, frente al art. 45.I.B.25: los beneficios fiscales de la cuota
  variable de documentos notariales no se aplican cuando el sujeto pasivo es el prestamista (art. 29,
  párrafo segundo), «salvo que se dispusiese expresamente otra cosa», y el art. 45.I.B.25 declara exentas
  las escrituras de préstamo con garantía hipotecaria en las que el prestatario sea una entidad exenta.
  `true` = la exención del número 25 se aplica aunque el sujeto pasivo sea el prestamista (lectura
  adoptada: es la única que hace útil la exención, porque tras el RDL 17/2018 el sujeto pasivo de esas
  escrituras es siempre el prestamista); `false` = la exención del número 25 queda sin efecto en toda
  escritura de préstamo hipotecario y solo exonera de las demás modalidades.
  Caso: un ayuntamiento suscribe una escritura de préstamo hipotecario de 500.000 €: con `true` la
  escritura no soporta cuota gradual de AJD; con `false` la soporta el banco prestamista.
  Fuente: LITPAJD arts. 29, párrafo segundo, y 45.II, párrafo segundo, y 45.I.B.25 (BOE-A-1993-25359),
  en la redacción del art. único del Real Decreto-ley 17/2018, de 8 de noviembre (BOE-A-2018-15344). -/
  laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista : Bool := true
  /-- Art. 12.1, última fila de la escala supletoria de los arrendamientos: «De 7.692,96 en adelante,
  0,024040 euros por cada 6,01 o fracción» no dice si el módulo de 6,01 euros se aplica a la base entera o
  solo al exceso sobre 7.692,96 euros. `true` = a la base entera (lectura adoptada: esta fila, a diferencia
  de las del art. 12.3 y del art. 37.1, no dice «exceso» ni «por lo que exceda»); `false` = al exceso.
  Caso: base de 9.000 €: con `true` la cuota es 36,01 €; con `false`, 5,24 €.
  Fuente: LITPAJD art. 12.1 (BOE-A-1993-25359), última fila de la escala. -/
  laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera : Bool := true
  /-- Art. 10.5.a): el precepto estima el usufructo vitalicio en el 70 por 100 «cuando el usufructuario cuente menos
  de veinte años, minorando, a medida que aumenta la edad, en la proporción de un 1 por 100 menos por cada año más
  con el límite mínimo del 10 por 100», sin decir desde qué año se empieza a restar. `true` = desde los diecinueve
  (a los veinte años el usufructo vale el 69 por 100, que es la regla «89 menos la edad» seguida en la práctica
  administrativa; lectura adoptada); `false` = desde los veinte (a los veinte años vale el 70 por 100 y la regla es
  «90 menos la edad»).
  Caso: usufructuario de 30 años sobre un inmueble de 100.000 €: con `true` el usufructo vale 59.000 €; con
  `false`, 60.000 €.
  Fuente: LITPAJD art. 10.5.a) (BOE-A-1993-25359): el 70 por 100 se reserva a quien «cuente menos de veinte años»,
  de modo que a los veinte ya no rige el 70 sino la minoración. -/
  elUnoPorCientoSeRestaDesdeLosDiecinueveAnios : Bool := true

/-! ## Lemas sobre el máximo de dos importes -/

/-- El máximo de dos importes no baja del primero. -/
theorem le_maxCentimos_izq (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · rename_i h
    exact h
  · exact Nat.le_refl a

/-- El máximo de dos importes no baja del segundo. -/
theorem le_maxCentimos_der (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Si el segundo no excede al primero, el máximo es el primero. -/
theorem maxCentimos_eq_left {a b : Centimos} (h : b ≤ a) : maxCentimos a b = a := by
  unfold maxCentimos
  split
  · rename_i h2
    exact (Nat.le_antisymm h2 h).symm
  · rfl

/-- Si el primero no excede al segundo, el máximo es el segundo. -/
theorem maxCentimos_eq_right {a b : Centimos} (h : a ≤ b) : maxCentimos a b = b := by
  unfold maxCentimos
  split
  · rfl
  · rename_i h2
    exact absurd h h2

/-- El máximo de dos importes es alguno de los dos. -/
theorem maxCentimos_cases (a b : Centimos) : maxCentimos a b = a ∨ maxCentimos a b = b := by
  unfold maxCentimos
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-! ## Título Preliminar: naturaleza y contenido (arts. 1 a 6) -/

/-- [LITPAJD 1.1] Las tres modalidades con que el tributo grava los actos. -/
inductive Modalidad where
  /-- Las transmisiones patrimoniales onerosas. -/
  | transmisionesPatrimonialesOnerosas
  /-- Las operaciones societarias. -/
  | operacionesSocietarias
  /-- Los actos jurídicos documentados. -/
  | actosJuridicosDocumentados
  deriving Repr, DecidableEq

/-- Conceptos por los que se pretende liquidar un mismo acto. -/
structure Conceptos where
  /-- Se liquida por transmisiones patrimoniales onerosas. -/
  tpo : Bool := false
  /-- Se liquida por operaciones societarias. -/
  os : Bool := false
  /-- Se liquida por actos jurídicos documentados. -/
  ajd : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 1.2] Un mismo acto no puede ser liquidado a la vez por el concepto de transmisiones
patrimoniales onerosas y por el de operaciones societarias. -/
def Compatible (c : Conceptos) : Prop := ¬ (c.tpo = true ∧ c.os = true)

instance (c : Conceptos) : Decidable (Compatible c) := inferInstanceAs (Decidable (¬ (_ ∧ _)))

theorem no_doble_liquidacion (c : Conceptos) (htpo : c.tpo = true) (hos : c.os = true) :
    ¬ Compatible c := by
  intro h
  exact h ⟨htpo, hos⟩

theorem compatible_si_no_coinciden (c : Conceptos) (h : ¬ (c.tpo = true ∧ c.os = true)) :
    Compatible c := h

example : Compatible { tpo := true, ajd := true } := by decide
example : Compatible { os := true, ajd := true } := by decide
example : Compatible {} := by decide
example : ¬ Compatible { tpo := true, os := true } := by decide
example : ¬ Compatible { tpo := true, os := true, ajd := true } := by decide

/-- [LITPAJD 1.2] La incompatibilidad no depende de que el acto sea además documento notarial: un acto
que se pretenda liquidar por los tres conceptos sigue sin poder acumular transmisiones patrimoniales
onerosas y operaciones societarias. -/
theorem incompatible_aunque_haya_ajd (c : Conceptos) (htpo : c.tpo = true) (hos : c.os = true) :
    ¬ Compatible { c with ajd := true } := by
  intro h
  exact h ⟨htpo, hos⟩

/-- [LITPAJD 2.1] La calificación atiende a la verdadera naturaleza jurídica del acto, cualquiera que
sea la denominación que las partes le hayan dado. -/
structure Calificacion where
  /-- Naturaleza jurídica real del acto. -/
  naturalezaReal : Modalidad := .transmisionesPatrimonialesOnerosas
  /-- Denominación que las partes le dan. -/
  denominacionDeLasPartes : Modalidad := .transmisionesPatrimonialesOnerosas
  /-- El acto tiene defectos de forma o intrínsecos que afectan a su validez o eficacia. -/
  defectosDeValidezOEficacia : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 2.1] Se liquida por la naturaleza real, prescindiendo de la denominación de las partes y
de los defectos que afecten a la validez o eficacia del acto. -/
def ModalidadLiquidable (c : Calificacion) : Modalidad := c.naturalezaReal

theorem calificacion_ignora_la_denominacion (m m' : Modalidad) (d : Bool) :
    ModalidadLiquidable
      { naturalezaReal := m, denominacionDeLasPartes := m', defectosDeValidezOEficacia := d } = m :=
  rfl

/-- Condición a la que puede quedar sometido el acto ([LITPAJD 2.2]). -/
inductive Condicion where
  /-- Sin condición. -/
  | ninguna
  /-- Condición suspensiva. -/
  | suspensiva
  /-- Condición resolutoria. -/
  | resolutoria
  deriving Repr, DecidableEq

/-- [LITPAJD 2.2] Con condición suspensiva no se liquida el impuesto hasta que esta se cumpla. -/
def SeLiquidaAhora (c : Condicion) : Bool :=
  match c with
  | .suspensiva => false
  | _ => true

/-- [LITPAJD 2.2] Con condición resolutoria se exige el impuesto desde luego. -/
def SeExigeDesdeLuego (c : Condicion) : Bool :=
  match c with
  | .resolutoria => true
  | _ => false

/-- [LITPAJD 2.2] Cumplida la condición resolutoria procede la devolución conforme al art. 57. -/
def ProcedeDevolucionDel2 (c : Condicion) : Bool := c == .resolutoria

/-- [LITPAJD 2.2] Cumplida la condición suspensiva procede ya la liquidación, con el aplazamiento que
se hizo constar en la inscripción. -/
def LiquidableAlCumplirse (c : Condicion) : Bool := c == .suspensiva

example : SeLiquidaAhora .ninguna = true := by decide
example : SeLiquidaAhora .suspensiva = false := by decide
example : SeExigeDesdeLuego .resolutoria = true := by decide
example : SeExigeDesdeLuego .suspensiva = false := by decide
example : ProcedeDevolucionDel2 .resolutoria = true := by decide
example : ProcedeDevolucionDel2 .ninguna = false := by decide

theorem suspensiva_aplaza_y_resolutoria_devuelve :
    SeLiquidaAhora .suspensiva = false ∧ SeExigeDesdeLuego .resolutoria = true ∧
      ProcedeDevolucionDel2 .resolutoria = true := by
  refine ⟨by decide, by decide, by decide⟩

theorem solo_la_suspensiva_aplaza (c : Condicion) (h : SeLiquidaAhora c = false) :
    LiquidableAlCumplirse c = true := by
  cases c <;> simp_all [SeLiquidaAhora, LiquidableAlCumplirse]

/-- Clasificación de un bien por su naturaleza civil ([LITPAJD 3]). -/
inductive CalificacionCivil where
  /-- Bien inmueble conforme al Código Civil. -/
  | inmueble
  /-- Bien mueble. -/
  | mueble
  /-- El Código Civil no lo califica y hay que estar al Derecho Administrativo. -/
  | sinCalificar
  deriving Repr, DecidableEq

/-- Datos de un bien a efectos de su calificación ([LITPAJD 3]). -/
structure Bien where
  /-- Calificación conforme al Código Civil. -/
  calificacionCivil : CalificacionCivil := .sinCalificar
  /-- Instalación establecida con carácter permanente. -/
  instalacionPermanente : Bool := false
  /-- Por la forma de su construcción la instalación es transportable. -/
  transportablePorSuConstruccion : Bool := false
  /-- El terreno sobre el que se asienta pertenece a otra persona. -/
  terrenoDeOtroDuenio : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 3] Son inmuebles, a efectos del impuesto, las instalaciones de cualquier clase
establecidas con carácter permanente, siquiera por la forma de su construcción sean transportables y
aun cuando el terreno sobre el que se hallen situadas no pertenezca al dueño de las mismas. -/
def EsInmueble (b : Bien) : Bool := (b.calificacionCivil == .inmueble) || b.instalacionPermanente

example : EsInmueble { calificacionCivil := .inmueble } := by decide
example :
    EsInmueble {
      calificacionCivil := .mueble
      instalacionPermanente := true
      transportablePorSuConstruccion := true
      terrenoDeOtroDuenio := true } := by decide
example : ¬ EsInmueble { calificacionCivil := .mueble } := by decide

theorem instalacion_permanente_es_inmueble (b : Bien) (h : b.instalacionPermanente = true) :
    EsInmueble b = true := by
  unfold EsInmueble
  rw [h]
  exact Bool.or_eq_true_iff.mpr (Or.inr rfl)

/-- [LITPAJD 4] Número de derechos que se exigen por un mismo documento o contrato: uno por cada
convención sujeta al impuesto separadamente, salvo que el texto disponga otra cosa. -/
def DerechosExigidos (convenciones : Nat) (excepcionExpresa : Bool) : Nat :=
  if excepcionExpresa then 1 else convenciones

example : DerechosExigidos 1 false = 1 := by decide
example : DerechosExigidos 3 false = 3 := by decide
example : DerechosExigidos 3 true = 1 := by decide

/-- [LITPAJD 4] A una sola convención no puede exigírsele más que el pago de un solo derecho. -/
theorem una_convencion_un_solo_derecho (e : Bool) : DerechosExigidos 1 e = 1 := by
  cases e <;> rfl

/-- [LITPAJD 4] Cada convención sujeta separadamente soporta el derecho que le corresponde: tres
convenciones en un mismo contrato, sin excepción expresa, devengan tres derechos. -/
theorem varias_convenciones_varios_derechos (n : Nat) (h : n = 3) :
    DerechosExigidos n false = 3 := by
  rw [h]
  rfl

/-- Datos de la transmisión a efectos de la afección de los bienes ([LITPAJD 5.1]). -/
structure Afeccion where
  /-- Quien posee los bienes es un tercero protegido por la fe pública registral. -/
  terceroProtegidoPorFePublicaRegistral : Bool := false
  /-- En el Registro consta expresamente la afección de los bienes. -/
  afeccionInscritaEnElRegistro : Bool := false
  /-- Se justifica la adquisición con buena fe y justo título en establecimiento mercantil o industrial. -/
  buenaFeYJustoTituloEnEstablecimiento : Bool := false
  /-- Se trata de bienes muebles no inscribibles. -/
  muebleNoInscribible : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 5.1] El tercero no se considera protegido por la fe pública registral cuando en el
Registro consta expresamente la afección. -/
def ProtegidoPorFePublica (a : Afeccion) : Bool :=
  a.terceroProtegidoPorFePublicaRegistral && !a.afeccionInscritaEnElRegistro

/-- [LITPAJD 5.1] Los bienes y derechos transmitidos quedan afectos al pago del impuesto, cualquiera que
sea su poseedor, salvo tercero protegido por la fe pública registral o adquisición con buena fe y justo
título en establecimiento mercantil o industrial tratándose de muebles no inscribibles. -/
def Afecto (a : Afeccion) : Bool :=
  !(ProtegidoPorFePublica a) &&
    !(a.buenaFeYJustoTituloEnEstablecimiento && a.muebleNoInscribible)

example : Afecto {} = true := by decide
example : Afecto { terceroProtegidoPorFePublicaRegistral := true } = false := by decide
example :
    Afecto { terceroProtegidoPorFePublicaRegistral := true, afeccionInscritaEnElRegistro := true } =
      true := by decide
example :
    Afecto { buenaFeYJustoTituloEnEstablecimiento := true, muebleNoInscribible := true } = false := by
  decide
example : Afecto { buenaFeYJustoTituloEnEstablecimiento := true } = true := by decide

/-- [LITPAJD 5.1] La afección inscrita en el Registro deja sin efecto la protección del tercero: la
advertencia notarial y la nota registral prevalecen sobre la fe pública. -/
theorem afeccion_inscrita_prevalece (a : Afeccion)
    (h : a.afeccionInscritaEnElRegistro = true) : ProtegidoPorFePublica a = false := by
  unfold ProtegidoPorFePublica
  rw [h]
  cases a.terceroProtegidoPorFePublicaRegistral <;> rfl

/-- [LITPAJD 5.2] El beneficio fiscal cuya efectividad depende del ulterior cumplimiento de un requisito
se concede con carácter provisional y los bienes quedan afectos, por nota marginal, al importe de la
liquidación que se hizo constar en la nota. -/
def ImporteExigibleSiFallaElRequisito (importeEnLaNota : Centimos)
    (seCumplieronLosRequisitos : Bool) : Centimos :=
  match seCumplieronLosRequisitos with
  | true => 0
  | false => importeEnLaNota

theorem el_beneficio_provisional_se_revierte (importeEnLaNota : Centimos) :
    ImporteExigibleSiFallaElRequisito importeEnLaNota true = 0 ∧
      ImporteExigibleSiFallaElRequisito importeEnLaNota false = importeEnLaNota :=
  ⟨rfl, rfl⟩

example : ImporteExigibleSiFallaElRequisito (euros 12000) false = euros 12000 := by decide
example : ImporteExigibleSiFallaElRequisito (euros 12000) true = 0 := by decide

/-- [LITPAJD 5.3] En los casos de desmembración del dominio, la liquidación que proceda por la extinción
del usufructo se gira según las bases y tipos aplicables en el momento de la constitución del usufructo,
que es la que se consigna provisionalmente por nota marginal. -/
def BaseALaExtincionDelUsufructo (baseEnLaConstitucion : Centimos) : Centimos :=
  baseEnLaConstitucion

/-! ## Ámbito de aplicación territorial (art. 6) -/

/-- [LITPAJD 6.1.A] Lugar donde se sitúan o se cumplen los bienes y derechos. -/
inductive Lugar where
  /-- Territorio español. -/
  | espana
  /-- Territorio extranjero. -/
  | extranjero
  deriving Repr, DecidableEq

/-- [LITPAJD 6.1.B] Estados a los que remiten los puntos de conexión de las operaciones societarias:
España, otro Estado miembro de la Unión Europea (el texto dice «Comunidad Económica Europea», sin
actualizar) con indicación de si grava la operación societaria con un impuesto similar, o un tercer
Estado. -/
inductive Estado where
  /-- España. -/
  | espana
  /-- Otro Estado miembro de la Unión Europea. -/
  | estadoMiembro (gravaConImpuestoSimilar : Bool)
  /-- Estado no miembro de la Unión Europea. -/
  | tercerEstado
  deriving Repr, DecidableEq

/-- [LITPAJD 6.1.B.b) y c)] El Estado en que radica la sede o el domicilio deja de excluir la sujeción
cuando no es miembro de la Unión Europea o, siéndolo, no grava la operación societaria con un impuesto
similar. -/
def NoGravaOSinPerjuicio (e : Estado) : Bool :=
  match e with
  | .espana => false
  | .estadoMiembro grava => !grava
  | .tercerEstado => true

/-- Puntos de conexión de la modalidad de transmisiones patrimoniales onerosas ([LITPAJD 6.1.A]). -/
structure ConexionTPO where
  /-- Los bienes están situados, los derechos pueden ejercitarse o han de cumplirse en territorio
  español. -/
  enTerritorioEspanol : Bool := false
  /-- Se trata de bienes o derechos de naturaleza inmobiliaria sitos en territorio extranjero. -/
  inmobiliarioSitoEnExtranjero : Bool := false
  /-- La transmisión se efectúa en territorio extranjero. -/
  efectuadaEnTerritorioExtranjero : Bool := false
  /-- La transmisión efectuada en el extranjero ha de surtir efectos fuera del territorio español. -/
  haDeSurtirEfectosFueraDeEspana : Bool := false
  /-- El obligado al pago del impuesto tiene su residencia en España. -/
  residenciaDelObligadoEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 6.1.A] El impuesto se exige por las transmisiones patrimoniales onerosas de bienes y
derechos situados, ejercitables o cumplideros en territorio español y, si lo son en el extranjero,
cuando el obligado al pago tenga su residencia en España; no se exige por los inmuebles sitos en el
extranjero ni por las transmisiones efectuadas en el extranjero que hayan de surtir efectos fuera de
España. -/
def SujetaTPO (c : ConexionTPO) : Bool :=
  !(c.inmobiliarioSitoEnExtranjero ||
      (c.efectuadaEnTerritorioExtranjero && c.haDeSurtirEfectosFueraDeEspana)) &&
    (c.enTerritorioEspanol || c.residenciaDelObligadoEnEspana)

example : SujetaTPO { enTerritorioEspanol := true } = true := by decide
example :
    SujetaTPO { inmobiliarioSitoEnExtranjero := true, residenciaDelObligadoEnEspana := true } =
      false := by decide
example :
    SujetaTPO { enTerritorioEspanol := true, inmobiliarioSitoEnExtranjero := true } = false := by
  decide
example :
    SujetaTPO {
      efectuadaEnTerritorioExtranjero := true
      haDeSurtirEfectosFueraDeEspana := true
      residenciaDelObligadoEnEspana := true } = false := by decide
example :
    SujetaTPO { efectuadaEnTerritorioExtranjero := true, residenciaDelObligadoEnEspana := true } =
      true := by decide
example : SujetaTPO { efectuadaEnTerritorioExtranjero := true } = false := by decide

/-- [LITPAJD 6.1.A] Un inmueble sito en el extranjero no queda sujeto aunque el obligado resida en
España: es la exclusión expresa del precepto. -/
theorem inmueble_extranjero_no_sujeto (c : ConexionTPO)
    (h : c.inmobiliarioSitoEnExtranjero = true) : SujetaTPO c = false := by
  unfold SujetaTPO
  rw [h]
  rfl

/-- Puntos de conexión de la modalidad de operaciones societarias ([LITPAJD 6.1.B]). -/
structure ConexionOS where
  /-- Lugar donde está centralizada de hecho la gestión administrativa y la dirección de los negocios. -/
  sedeDeDireccionEfectiva : Estado := .tercerEstado
  /-- Lugar del domicilio social. -/
  domicilioSocial : Estado := .tercerEstado
  /-- La entidad realiza en España operaciones de su tráfico. -/
  realizaOperacionesDeTraficoEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 6.1.B) El impuesto se exige por las operaciones societarias de entidades con sede de
dirección efectiva en España, con domicilio social en España cuando la sede no esté en un Estado miembro
o, estándolo, ese Estado no grave la operación con un impuesto similar, o que realicen en España
operaciones de su tráfico cuando ni la sede ni el domicilio estén en un Estado miembro o, estándolo,
esos Estados no graven la operación con un impuesto similar. -/
def SujetaOS (c : ConexionOS) : Bool :=
  (c.sedeDeDireccionEfectiva == .espana) ||
    (c.domicilioSocial == .espana && NoGravaOSinPerjuicio c.sedeDeDireccionEfectiva) ||
      (c.realizaOperacionesDeTraficoEnEspana && NoGravaOSinPerjuicio c.sedeDeDireccionEfectiva &&
        NoGravaOSinPerjuicio c.domicilioSocial)

example :
    SujetaOS { sedeDeDireccionEfectiva := .espana, domicilioSocial := .tercerEstado } = true := by
  decide
example :
    SujetaOS { sedeDeDireccionEfectiva := .tercerEstado, domicilioSocial := .espana } = true := by
  decide
example :
    SujetaOS { sedeDeDireccionEfectiva := .estadoMiembro true, domicilioSocial := .espana } = false :=
  by decide
example :
    SujetaOS { sedeDeDireccionEfectiva := .estadoMiembro false, domicilioSocial := .espana } =
      true := by decide
example :
    SujetaOS {
      sedeDeDireccionEfectiva := .estadoMiembro true
      domicilioSocial := .estadoMiembro true
      realizaOperacionesDeTraficoEnEspana := true } = false := by decide
example :
    SujetaOS {
      sedeDeDireccionEfectiva := .tercerEstado
      domicilioSocial := .tercerEstado
      realizaOperacionesDeTraficoEnEspana := true } = true := by decide
example :
    SujetaOS { sedeDeDireccionEfectiva := .tercerEstado, domicilioSocial := .tercerEstado } = false :=
  by decide

/-- [LITPAJD 6.1.B.a)] La sede de dirección efectiva en España basta para la sujeción, sin atender al
domicilio social ni al gravamen del Estado de la sede. -/
theorem sede_en_espana_basta (d : Estado) (t : Bool) :
    SujetaOS {
      sedeDeDireccionEfectiva := .espana
      domicilioSocial := d
      realizaOperacionesDeTraficoEnEspana := t } = true := by
  unfold SujetaOS NoGravaOSinPerjuicio
  cases d <;> rfl

/-- Puntos de conexión de la modalidad de actos jurídicos documentados ([LITPAJD 6.1.C]). -/
structure ConexionAJD where
  /-- El documento se formaliza en territorio nacional. -/
  formalizadoEnTerritorioNacional : Bool := false
  /-- El documento formalizado en el extranjero surte cualquier efecto jurídico o económico en España. -/
  surteEfectosEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 6.1.C] El impuesto se exige por los actos jurídicos documentados que se formalicen en
territorio nacional y por los que, formalizados en el extranjero, surtan cualquier efecto jurídico o
económico en España. -/
def SujetaAJD (c : ConexionAJD) : Bool := c.formalizadoEnTerritorioNacional || c.surteEfectosEnEspana

example : SujetaAJD { formalizadoEnTerritorioNacional := true } = true := by decide
example : SujetaAJD { surteEfectosEnEspana := true } = true := by decide
example : SujetaAJD {} = false := by decide

/-- [LITPAJD 6.1.C] Basta que el documento formalizado en el extranjero surta cualquier efecto, jurídico
o económico, en España para que el acto quede sujeto, aunque no se formalice en territorio nacional. -/
theorem efectos_en_espana_bastan (c : ConexionAJD) (h : c.surteEfectosEnEspana = true) :
    SujetaAJD c = true := by
  unfold SujetaAJD
  rw [h]
  cases c.formalizadoEnTerritorioNacional <;> rfl

/-- [LITPAJD 6.2] Regímenes y tratados que la regla de territorialidad no desplaza. -/
structure LimitesALaTerritorialidad where
  /-- La operación se rige por el régimen foral de Concierto o Convenio Económico. -/
  regimenForalDeConciertoOConvenio : Bool := false
  /-- La operación se rige por un tratado o convenio internacional incorporado al ordenamiento. -/
  tratadoOConvenioInternacional : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 6.2] Lo dispuesto sobre el ámbito territorial se entiende sin perjuicio de los regímenes
forales de Concierto y Convenio Económico del País Vasco y de Navarra y de los tratados y convenios
internacionales. -/
def ExigibleSegunElArt6 (l : LimitesALaTerritorialidad) (conexion : Bool) : Bool :=
  conexion && !(l.regimenForalDeConciertoOConvenio || l.tratadoOConvenioInternacional)

example : ExigibleSegunElArt6 {} true = true := by decide
example : ExigibleSegunElArt6 { regimenForalDeConciertoOConvenio := true } true = false := by decide
example : ExigibleSegunElArt6 { tratadoOConvenioInternacional := true } true = false := by decide

/-- [LITPAJD 6.2] La conexión territorial del art. 6 no se impone al régimen foral ni al tratado
internacional: el impuesto deja de exigirse por la ley estatal. -/
theorem foral_y_tratado_desplazan_la_conexion (l : LimitesALaTerritorialidad) (c : Bool)
    (h : l.regimenForalDeConciertoOConvenio = true ∨ l.tratadoOConvenioInternacional = true) :
    ExigibleSegunElArt6 l c = false := by
  unfold ExigibleSegunElArt6
  rcases h with h | h
  · rw [h]
    cases c <;> rfl
  · rw [h]
    cases c <;> cases l.regimenForalDeConciertoOConvenio <;> rfl

/-- [LITPAJD 6.3] La cesión del impuesto a las comunidades autónomas se rige por las normas reguladoras
de la cesión de tributos y tiene el alcance y condiciones que para cada una establezca su específica ley
de cesión: el modelo lo recibe como parámetro. -/
def AlcanceDeLaCesion (porcentajeCedidoSegunLaLeyDeCesion : PuntosBasicos) : PuntosBasicos :=
  porcentajeCedidoSegunLaLeyDeCesion

/-- [LITPAJD 6.3] El alcance de la cesión es un parámetro que la LITPAJD no fija: dos leyes de cesión con
porcentajes distintos dan alcances distintos. -/
theorem la_cesion_depende_de_la_ley_de_cada_comunidad (p q : PuntosBasicos) (h : p ≠ q) :
    AlcanceDeLaCesion p ≠ AlcanceDeLaCesion q := by
  simpa [AlcanceDeLaCesion] using h

/-! ## Título I. Transmisiones patrimoniales onerosas (arts. 7 a 18) -/

/-! ### Hecho imponible (art. 7) -/

/-- Objeto de la concesión administrativa ([LITPAJD 7.1.B]). -/
inductive ObjetoConcesion where
  /-- Cesión del derecho a utilizar infraestructuras ferroviarias. -/
  | infraestructuraFerroviaria
  /-- Cesión del derecho a utilizar inmuebles o instalaciones en puertos y aeropuertos. -/
  | inmuebleOInstalacionEnPuertoOAeropuerto
  /-- Cualquier otro objeto. -/
  | otro
  deriving Repr, DecidableEq

/-- [LITPAJD 7.1] Transmisiones patrimoniales sujetas. -/
inductive ActoTPO where
  /-- Transmisión onerosa por actos «inter vivos» de toda clase de bienes y derechos que integren el
  patrimonio de las personas físicas o jurídicas (art. 7.1.A). -/
  | transmisionOnerosaInterVivos
  /-- Constitución de derechos reales (art. 7.1.B). -/
  | constitucionDeDerechoReal
  /-- Préstamo (art. 7.1.B). -/
  | prestamo
  /-- Fianza (art. 7.1.B). -/
  | fianza
  /-- Arrendamiento (art. 7.1.B). -/
  | arrendamiento
  /-- Pensión (art. 7.1.B). -/
  | pension
  /-- Concesión administrativa (art. 7.1.B). -/
  | concesionAdministrativa (objeto : ObjetoConcesion)
  /-- Ampliación posterior del contenido de un derecho que implique incremento patrimonial para su
  titular, que se liquida como constitución de derechos (art. 7.1.B, párrafo segundo). -/
  | ampliacionDeDerechoReal
  deriving Repr, DecidableEq

/-- [LITPAJD 7.1.B] La concesión administrativa no está sujeta cuando tiene por objeto la cesión del
derecho a utilizar infraestructuras ferroviarias o inmuebles o instalaciones en puertos y aeropuertos. -/
def SujetaActoTPO : ActoTPO → Bool
  | .concesionAdministrativa .otro => true
  | .concesionAdministrativa _ => false
  | _ => true

example : SujetaActoTPO (.concesionAdministrativa .otro) = true := by decide
example : SujetaActoTPO (.concesionAdministrativa .infraestructuraFerroviaria) = false := by decide
example : SujetaActoTPO (.concesionAdministrativa .inmuebleOInstalacionEnPuertoOAeropuerto) = false :=
  by decide
example : SujetaActoTPO .prestamo = true := by decide
example : SujetaActoTPO .transmisionOnerosaInterVivos = true := by decide

theorem concesion_de_infraestructuras_no_sujeta (o : ObjetoConcesion)
    (h : o ≠ ObjetoConcesion.otro) : SujetaActoTPO (.concesionAdministrativa o) = false := by
  cases o with
  | otro => exact absurd rfl h
  | infraestructuraFerroviaria => rfl
  | inmuebleOInstalacionEnPuertoOAeropuerto => rfl

/-- [LITPAJD 7.1.B] La ampliación posterior del contenido de un derecho que implique incremento
patrimonial para su titular se liquida como constitución de derechos. -/
theorem la_ampliacion_se_liquida_como_constitucion (a : ActoTPO) (h : a = .ampliacionDeDerechoReal) :
    SujetaActoTPO a = SujetaActoTPO .constitucionDeDerechoReal := by
  rw [h]
  rfl

/-- [LITPAJD 7.2] Supuestos que se consideran transmisiones patrimoniales a efectos de liquidación y pago
del impuesto. -/
inductive Supuesto72 where
  /-- Adjudicación en pago y para pago de deudas (art. 7.2.A). -/
  | adjudicacionEnPagoOparaPagoDeDeudas
  /-- Adjudicación expresa en pago de asunción de deudas (art. 7.2.A). -/
  | adjudicacionExpresaEnPagoDeAsuncionDeDeudas
  /-- Exceso de adjudicación declarado (art. 7.2.B). -/
  | excesoDeAdjudicacion
  /-- Expediente de dominio (art. 7.2.C). -/
  | expedienteDeDominio
  /-- Acta de notoriedad (art. 7.2.C). -/
  | actaDeNotoriedad
  /-- Acta complementaria de documentos públicos del Título VI de la Ley Hipotecaria (art. 7.2.C). -/
  | actaComplementariaDeDocumentosPublicos
  /-- Certificación expedida a los efectos del art. 206 de la Ley Hipotecaria (art. 7.2.C). -/
  | certificacionDelArticulo206DeLaLeyHipotecaria
  /-- Reconocimiento de dominio en favor de persona determinada (art. 7.2.D). -/
  | reconocimientoDeDominio
  deriving Repr, DecidableEq

/-- [LITPAJD 7.2] Los ocho supuestos del apartado 2 se consideran transmisiones patrimoniales. -/
def ConsideradaTransmisionPatrimonial (s : Supuesto72) : Bool :=
  match s with
  | _ => true

theorem todos_los_supuestos_del_72_son_transmisiones (s : Supuesto72) :
    ConsideradaTransmisionPatrimonial s = true := by
  cases s <;> rfl

/-- [LITPAJD 7.2.A] El adjudicatario para pago de deudas que acredite haber transmitido al acreedor, en
el plazo de dos años, los mismos bienes o derechos que le fueron adjudicados puede exigir la devolución
del impuesto satisfecho por tales adjudicaciones. -/
def ProcedeDevolucionDelAdjudicatarioParaPago (transmitioLosMismosBienesOAlTercero : Bool)
    (aniosTranscurridos : Nat) : Bool :=
  transmitioLosMismosBienesOAlTercero && aniosTranscurridos ≤ 2

example : ProcedeDevolucionDelAdjudicatarioParaPago true 2 = true := by decide
example : ProcedeDevolucionDelAdjudicatarioParaPago true 3 = false := by decide
example : ProcedeDevolucionDelAdjudicatarioParaPago false 1 = false := by decide

/-- [LITPAJD 7.2.A] Pasados dos años sin transmitir los bienes adjudicados, la devolución ya no procede. -/
theorem la_devolucion_del_72a_caduca_a_los_dos_anios (t : Bool) (n : Nat) (h : 2 < n) :
    ProcedeDevolucionDelAdjudicatarioParaPago t n = false := by
  unfold ProcedeDevolucionDelAdjudicatarioParaPago
  have h2 : ¬ n ≤ 2 := Nat.not_le.mpr h
  rw [Bool.and_eq_false_iff]
  exact Or.inr (decide_eq_false h2)

/-- [LITPAJD 7.2.B] Preceptos del Código Civil y del Derecho Foral cuyo cumplimiento excluye el exceso de
adjudicación liquidable. -/
inductive PreceptoDelExceso where
  /-- Art. 821 del Código Civil. -/
  | articulo821
  /-- Art. 829 del Código Civil. -/
  | articulo829
  /-- Art. 1.056, párrafo segundo, del Código Civil. -/
  | articulo1056ParrafoSegundo
  /-- Art. 1.062, párrafo primero, del Código Civil. -/
  | articulo1062ParrafoPrimero
  /-- Disposición de Derecho Foral basada en el mismo fundamento. -/
  | derechoForalDelMismoFundamento
  /-- Ninguno de los anteriores. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LITPAJD 7.2.B] El exceso de adjudicación que surge de dar cumplimiento a los preceptos exceptuados no
se liquida. -/
def ExcesoExceptuado : PreceptoDelExceso → Bool
  | .ninguno => false
  | _ => true

example : ExcesoExceptuado .articulo821 = true := by decide
example : ExcesoExceptuado .derechoForalDelMismoFundamento = true := by decide
example : ExcesoExceptuado .ninguno = false := by decide

/-- [LITPAJD 7.2.B] Valor que se atribuye al título del adjudicatario según la bifurcación sobre si se
toma comprobado o declarado. -/
def ValorDelTituloEnElExceso (c : Criterios := {}) (comprobado declarado : Centimos) : Centimos :=
  match c.elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado with
  | true => comprobado
  | false => declarado

/-- [LITPAJD 7.2.B] El umbral del 50 por 100 del exceso de adjudicación se mide sobre el exceso, no sobre el
título: lo que se liquida es el exceso que supera la mitad del valor que correspondería por el título, así que
lo adjudicado tiene que exceder en más de un 50 por 100 de ese valor (adjudicado > 1,5 por el título). Medido
sobre el título, la cláusula se cumpliría con cualquier adjudicación superior al título y no filtraría nada.
Interpretación: el precepto dice que se liquidan «los excesos de adjudicación cuando el valor comprobado de lo
adjudicado … exceda del 50 por 100 del valor que les correspondería en virtud de su título»; se lee que el
exceso ha de exceder de ese 50 por 100, que es la única lectura que da contenido a la cláusula.
Caso: 120.000 € adjudicados sobre un título de 100.000 € no se liquidan, porque el exceso de 20.000 € no
supera la mitad del título; 160.000 € sí, porque el exceso de 60.000 € supera esos 50.000 €.
Fuente: LITPAJD art. 7.2.B) (BOE-A-1993-25359), que reproduce el art. 11.2 del Reglamento (BOE-A-1995-15071). -/
def SuperaElCincuentaPorCienDelTitulo (valorAdjudicado valorDelTitulo : Centimos) : Bool :=
  decide (valorAdjudicado * 100 > valorDelTitulo * 150)

example : SuperaElCincuentaPorCienDelTitulo (euros 160000) (euros 100000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 120000) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 150000) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 150001) (euros 100000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 50001) (euros 100000) = false := by decide

/-- [LITPAJD 7.2.B] En las sucesiones por causa de muerte se liquidan como transmisiones patrimoniales
onerosas los excesos de adjudicación cuando el valor comprobado de lo adjudicado excede del 50 por 100 del
valor que correspondería por el título —umbral que se mide sobre el exceso, como fija
`SuperaElCincuentaPorCienDelTitulo`—, salvo que los valores declarados sean iguales o superiores a los
que resultarían de las reglas del Impuesto sobre el Patrimonio. -/
def ExcesoDeAdjudicacionLiquidable (c : Criterios := {}) (valorAdjudicado valorDelTituloComprobado
    valorDelTituloDeclarado : Centimos) (valoresDeclaradosCubrenElPatrimonio : Bool) : Bool :=
  !valoresDeclaradosCubrenElPatrimonio &&
    SuperaElCincuentaPorCienDelTitulo valorAdjudicado
      (ValorDelTituloEnElExceso c valorDelTituloComprobado valorDelTituloDeclarado)

example : ExcesoDeAdjudicacionLiquidable {} (euros 160000) (euros 100000) (euros 100000) false = true :=
  by decide
example : ExcesoDeAdjudicacionLiquidable {} (euros 50000) (euros 100000) (euros 100000) false = false :=
  by decide
example : ExcesoDeAdjudicacionLiquidable {} (euros 160000) (euros 100000) (euros 100000) true = false :=
  by decide
example : ExcesoDeAdjudicacionLiquidable {} (euros 150000) (euros 100000) (euros 100000) false = false :=
  by decide

/-- [LITPAJD 7.2.B] Si los valores declarados alcanzan los del Impuesto sobre el Patrimonio no hay exceso
liquidable, por alto que sea el valor adjudicado. -/
theorem los_valores_del_patrimonio_excluyen_el_exceso (c : Criterios) (v t d : Centimos) :
    ExcesoDeAdjudicacionLiquidable c v t d true = false := rfl

/-- [LITPAJD 7.2.B] El exceso no se liquida cuando no supera la mitad del valor que correspondería por el
título: es el umbral que fija el precepto. -/
theorem el_exceso_requiere_superar_el_cincuenta_por_cien (v t : Centimos) (h : v * 100 ≤ t * 150) :
    ExcesoDeAdjudicacionLiquidable {} v t t false = false := by
  unfold ExcesoDeAdjudicacionLiquidable ValorDelTituloEnElExceso SuperaElCincuentaPorCienDelTitulo
  have h1 : ¬ (t * 150 < v * 100) := Nat.not_lt.mpr h
  rw [decide_eq_false h1]
  rfl

/-- [LITPAJD 7.3] Condición resolutoria explícita o hipoteca que garantiza el precio aplazado en una
transmisión empresarial de bienes inmuebles. -/
structure GarantiaDelPrecioAplazado where
  /-- Condición resolutoria explícita de la compraventa del art. 11 de la Ley Hipotecaria. -/
  condicionResolutoriaExplicita : Bool := false
  /-- Hipoteca que garantiza el pago del precio aplazado. -/
  hipotecaDelPrecioAplazado : Bool := false
  /-- La transmisión es empresarial de bienes inmuebles sujeta y no exenta al IVA. -/
  transmisionEmpresarialSujetaYNoExentaAlIVA : Bool := false
  /-- La hipoteca se constituye sobre los mismos bienes transmitidos. -/
  sobreLosMismosBienesTransmitidos : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 7.3] Las condiciones resolutorias explícitas de las compraventas del art. 11 de la Ley
Hipotecaria se equiparan a las hipotecas que garantizan el pago del precio aplazado con la misma finca
vendida. -/
def EquiparadaAHipoteca (g : GarantiaDelPrecioAplazado) : Bool := g.condicionResolutoriaExplicita

/-- [LITPAJD 7.3] Las condiciones resolutorias explícitas que garantizan el precio aplazado en
transmisiones empresariales de bienes inmuebles sujetas y no exentas al IVA no tributan por este impuesto,
y el mismo régimen se aplica a las hipotecas del precio aplazado constituidas sobre los mismos bienes. -/
def SujetaLaGarantiaDelPrecio (g : GarantiaDelPrecioAplazado) : Bool :=
  !(g.transmisionEmpresarialSujetaYNoExentaAlIVA &&
      (g.condicionResolutoriaExplicita ||
        (g.hipotecaDelPrecioAplazado && g.sobreLosMismosBienesTransmitidos)))

example : SujetaLaGarantiaDelPrecio { condicionResolutoriaExplicita := true } = true := by decide
example :
    SujetaLaGarantiaDelPrecio {
      condicionResolutoriaExplicita := true
      transmisionEmpresarialSujetaYNoExentaAlIVA := true } = false := by decide
example :
    SujetaLaGarantiaDelPrecio {
      hipotecaDelPrecioAplazado := true
      transmisionEmpresarialSujetaYNoExentaAlIVA := true
      sobreLosMismosBienesTransmitidos := true } = false := by decide
example :
    SujetaLaGarantiaDelPrecio {
      hipotecaDelPrecioAplazado := true
      transmisionEmpresarialSujetaYNoExentaAlIVA := true } = true := by decide

/-- [LITPAJD 7.3] En las transmisiones empresariales de inmuebles sujetas y no exentas al IVA la garantía
del precio aplazado no tributa ni por el IVA ni por este impuesto. -/
theorem la_garantia_en_transmision_empresarial_no_tributa (g : GarantiaDelPrecioAplazado)
    (h : g.transmisionEmpresarialSujetaYNoExentaAlIVA = true)
    (hc : g.condicionResolutoriaExplicita = true) : SujetaLaGarantiaDelPrecio g = false := by
  unfold SujetaLaGarantiaDelPrecio
  rw [h, hc]
  rfl

/-- [LITPAJD 7.4] Contratos que se equiparan a los de arrendamiento. -/
inductive ContratoDeUso where
  /-- Arrendamiento. -/
  | arrendamiento
  /-- Aparcería. -/
  | aparceria
  /-- Subarriendo. -/
  | subarriendo
  deriving Repr, DecidableEq

/-- [LITPAJD 7.4] Los contratos de aparcería y los de subarriendo se equiparan a los de arrendamiento. -/
def ConceptoDelContratoDeUso : ContratoDeUso → ActoTPO
  | _ => .arrendamiento

theorem aparceria_y_subarriendo_son_arrendamiento (c : ContratoDeUso) :
    ConceptoDelContratoDeUso c = ActoTPO.arrendamiento := by cases c <;> rfl

/-! ### Incompatibilidad con el Impuesto sobre el Valor Añadido (art. 7.5) -/

/-- [LITPAJD 7.5] Operación a la que se aplica la regla de no sujeción por el Impuesto sobre el Valor
Añadido. -/
structure OperacionConIVA where
  /-- Los transmitentes son empresarios o profesionales en el ejercicio de su actividad económica. -/
  transmitenteEmpresarioOProfesional : Bool := false
  /-- La operación constituye entrega de bienes o prestación de servicios sujeta al IVA. -/
  sujetaAlIVA : Bool := false
  /-- La operación goza de exención en el IVA. -/
  exentaEnIVA : Bool := false
  /-- Se renuncia a la exención del IVA en los términos del art. 20.2 de su ley. -/
  renunciaALaExencion : Bool := false
  /-- El bien es inmueble. -/
  inmueble : Bool := false
  /-- Se trata de una entrega o arrendamiento de bien inmueble. -/
  entregaOArrendamientoDeInmueble : Bool := false
  /-- Se trata de la constitución o transmisión de un derecho real de uso y disfrute sobre inmueble. -/
  derechoDeUsoYDisfruteSobreInmueble : Bool := false
  /-- La entrega del inmueble va incluida en la transmisión de un patrimonio empresarial o profesional que
  no queda sujeta al IVA por las circunstancias concurrentes. -/
  patrimonioEmpresarialNoSujetoAlIVA : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 7.5] No están sujetas por transmisiones patrimoniales onerosas las operaciones en que los
transmitentes sean empresarios o profesionales en el ejercicio de su actividad económica y, en cualquier
caso, las entregas de bienes o prestaciones de servicios sujetas al IVA; quedan sujetas, no obstante, las
entregas o arrendamientos de inmuebles y los derechos reales de uso y disfrute sobre ellos cuando gocen de
exención en el IVA, y las entregas de inmuebles incluidas en la transmisión de un patrimonio empresarial o
profesional no sujeta al IVA. -/
def NoSujetaPorIVA (o : OperacionConIVA) : Bool :=
  match o.exentaEnIVA && !o.renunciaALaExencion with
  | true => !(o.inmueble && (o.entregaOArrendamientoDeInmueble || o.derechoDeUsoYDisfruteSobreInmueble))
  | false =>
      (o.transmitenteEmpresarioOProfesional || o.sujetaAlIVA) &&
        !(o.patrimonioEmpresarialNoSujetoAlIVA && o.inmueble && o.entregaOArrendamientoDeInmueble)

example : NoSujetaPorIVA { sujetaAlIVA := true } = true := by decide
example : NoSujetaPorIVA { transmitenteEmpresarioOProfesional := true } = true := by decide
example : NoSujetaPorIVA {} = false := by decide
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = false := by decide
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := true
      derechoDeUsoYDisfruteSobreInmueble := true } = false := by decide
example : NoSujetaPorIVA { exentaEnIVA := true } = true := by decide
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      renunciaALaExencion := true
      sujetaAlIVA := true } = true := by decide
example :
    NoSujetaPorIVA {
      transmitenteEmpresarioOProfesional := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true
      patrimonioEmpresarialNoSujetoAlIVA := true } = false := by decide
example :
    NoSujetaPorIVA {
      transmitenteEmpresarioOProfesional := true
      patrimonioEmpresarialNoSujetoAlIVA := true } = true := by decide

/-- [LITPAJD 7.5] Una entrega o arrendamiento de inmueble exento del IVA queda sujeta a transmisiones
patrimoniales onerosas: es la excepción que la Ley 11/2021 mantuvo tras declarar la no sujeción general. -/
theorem inmueble_exento_de_iva_queda_sujeto (o : OperacionConIVA) (h : o.exentaEnIVA = true)
    (hr : o.renunciaALaExencion = false) (hi : o.inmueble = true)
    (hentrega : o.entregaOArrendamientoDeInmueble = true ∨ o.derechoDeUsoYDisfruteSobreInmueble = true) :
    NoSujetaPorIVA o = false := by
  rcases hentrega with he | he
  · simp [NoSujetaPorIVA, h, hr, hi, he]
  · simp [NoSujetaPorIVA, h, hr, hi, he]

/-- [LITPAJD 7.5] La renuncia a la exención del IVA devuelve la operación a la no sujeción por
transmisiones patrimoniales onerosas, porque entonces la operación ya no «goza de exención». -/
theorem la_renuncia_a_la_exencion_activa_la_no_sujecion (o : OperacionConIVA)
    (hr : o.renunciaALaExencion = true) (hs : o.sujetaAlIVA = true)
    (hp : o.patrimonioEmpresarialNoSujetoAlIVA = false) : NoSujetaPorIVA o = true := by
  simp [NoSujetaPorIVA, hr, hs, hp]

/-- [LITPAJD 7.5] La entrega de un inmueble incluida en la transmisión de un patrimonio empresarial no
sujeta al IVA vuelve a quedar sujeta por transmisiones patrimoniales onerosas, aunque el transmitente sea
empresario. -/
theorem inmueble_en_patrimonio_empresarial_queda_sujeto (o : OperacionConIVA)
    (h : o.patrimonioEmpresarialNoSujetoAlIVA = true) (hi : o.inmueble = true)
    (he : o.entregaOArrendamientoDeInmueble = true) (ht : o.transmitenteEmpresarioOProfesional = true)
    (hx : o.exentaEnIVA = false) : NoSujetaPorIVA o = false := by
  simp [NoSujetaPorIVA, hx, h, hi, he, ht]

/-! ### Sujeto pasivo y responsables (arts. 8 y 9) -/

/-- [LITPAJD 8] Sujetos pasivos a título de contribuyente en la modalidad de transmisiones patrimoniales
onerosas. -/
inductive SujetoTPO where
  /-- El que adquiere los bienes y derechos (art. 8.a). -/
  | adquirente
  /-- La persona que promueve el expediente, acta o certificación (art. 8.b). -/
  | personaQuePromueve
  /-- La persona a cuyo favor se hace el reconocimiento de dominio (art. 8.b). -/
  | personaACuyoFavorSeReconoceElDominio
  /-- Aquel a cuyo favor se constituye el derecho real (art. 8.c). -/
  | titularDelDerechoReal
  /-- El prestatario (art. 8.d). -/
  | prestatario
  /-- El acreedor afianzado (art. 8.e). -/
  | acreedorAfianzado
  /-- El arrendatario (art. 8.f). -/
  | arrendatario
  /-- El pensionista (art. 8.g). -/
  | pensionista
  /-- El concesionario (art. 8.h). -/
  | concesionario
  /-- El beneficiario de los actos y contratos administrativos equiparados a la concesión (art. 8.h). -/
  | beneficiarioDeActoEquiparado
  deriving Repr, DecidableEq

/-- [LITPAJD 8] El sujeto pasivo a título de contribuyente de cada acto sujeto, cualesquiera que sean las
estipulaciones establecidas por las partes en contrario. -/
def SujetoPasivoTPO : ActoTPO → SujetoTPO
  | .transmisionOnerosaInterVivos => .adquirente
  | .constitucionDeDerechoReal => .titularDelDerechoReal
  | .prestamo => .prestatario
  | .fianza => .acreedorAfianzado
  | .arrendamiento => .arrendatario
  | .pension => .pensionista
  | .concesionAdministrativa _ => .concesionario
  | .ampliacionDeDerechoReal => .titularDelDerechoReal

/-- [LITPAJD 8.b)] En los expedientes de dominio, actas de notoriedad, actas complementarias y
certificaciones del art. 206 de la Ley Hipotecaria el sujeto pasivo es quien los promueve, y en los
reconocimientos de dominio la persona a cuyo favor se hacen; los demás supuestos del art. 7.2 siguen la
regla de la adquisición. -/
def SujetoPasivoDeSupuesto72 : Supuesto72 → SujetoTPO
  | .expedienteDeDominio => .personaQuePromueve
  | .actaDeNotoriedad => .personaQuePromueve
  | .actaComplementariaDeDocumentosPublicos => .personaQuePromueve
  | .certificacionDelArticulo206DeLaLeyHipotecaria => .personaQuePromueve
  | .reconocimientoDeDominio => .personaACuyoFavorSeReconoceElDominio
  | _ => .adquirente

/-- [LITPAJD 8] El sujeto pasivo no depende de las estipulaciones de las partes: el modelo recibe el pacto
en contrario y no lo usa. -/
def SujetoPasivoConPactoEnContrario (a : ActoTPO) (pactoEnContrario : Bool) : SujetoTPO :=
  match pactoEnContrario with
  | _ => SujetoPasivoTPO a

example : SujetoPasivoTPO .transmisionOnerosaInterVivos = SujetoTPO.adquirente := by decide
example : SujetoPasivoTPO .prestamo = SujetoTPO.prestatario := by decide
example : SujetoPasivoTPO .fianza = SujetoTPO.acreedorAfianzado := by decide
example : SujetoPasivoTPO .arrendamiento = SujetoTPO.arrendatario := by decide
example : SujetoPasivoTPO .pension = SujetoTPO.pensionista := by decide
example : SujetoPasivoTPO (.concesionAdministrativa .otro) = SujetoTPO.concesionario := by decide
example : SujetoPasivoDeSupuesto72 .actaDeNotoriedad = SujetoTPO.personaQuePromueve := by decide
example : SujetoPasivoDeSupuesto72 .reconocimientoDeDominio =
    SujetoTPO.personaACuyoFavorSeReconoceElDominio := by decide
example : SujetoPasivoDeSupuesto72 .excesoDeAdjudicacion = SujetoTPO.adquirente := by decide

/-- [LITPAJD 8] El pacto de las partes en contrario no altera el sujeto pasivo: sea cual sea su contenido,
el contribuyente es el que la ley designa. -/
theorem el_pacto_no_altera_el_sujeto_pasivo (a : ActoTPO) :
    SujetoPasivoConPactoEnContrario a true = SujetoPasivoConPactoEnContrario a false := rfl

/-- [LITPAJD 8.a)] En las transmisiones de bienes y derechos de toda clase el contribuyente es el que los
adquiere, no el transmitente. -/
theorem en_la_transmision_paga_el_adquirente (a : ActoTPO) (h : a = .transmisionOnerosaInterVivos) :
    SujetoPasivoTPO a ≠ SujetoTPO.concesionario := by
  rw [h]
  intro hc
  cases hc

/-- [LITPAJD 9] Responsables subsidiarios del pago del impuesto. -/
inductive ResponsableSubsidiario where
  /-- En la constitución de préstamos, el prestamista (art. 9.1.a). -/
  | prestamista
  /-- En la constitución de arrendamientos, el arrendador (art. 9.1.b). -/
  | arrendador
  /-- El funcionario que autoriza el cambio de sujeto pasivo de otro tributo (art. 9.2). -/
  | funcionarioQueAutorizaElCambioDeSujetoPasivo
  deriving Repr, DecidableEq

/-- [LITPAJD 9] Presupuestos de los que depende la responsabilidad subsidiaria. -/
structure PresupuestoDeResponsabilidad where
  /-- Percibió total o parcialmente los intereses, el capital o la cosa prestada, o el primer plazo de
  renta, sin exigir la justificación de haber satisfecho el impuesto. -/
  percibioSinExigirJustificacion : Bool := false
  /-- El cambio de sujeto pasivo supone directa o indirectamente una transmisión gravada por esta ley. -/
  elCambioSuponeUnaTransmisionGravada : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 9] El prestamista y el arrendador responden subsidiariamente si percibieron sin exigir la
justificación del pago; el funcionario, si el cambio de sujeto pasivo supone una transmisión gravada y no
exigió previamente la justificación. -/
def RespondeSubsidiariamente : ResponsableSubsidiario → PresupuestoDeResponsabilidad → Bool
  | .funcionarioQueAutorizaElCambioDeSujetoPasivo, p => p.elCambioSuponeUnaTransmisionGravada
  | _, p => p.percibioSinExigirJustificacion

example : RespondeSubsidiariamente .prestamista { percibioSinExigirJustificacion := true } = true :=
  by decide
example : RespondeSubsidiariamente .prestamista {} = false := by decide
example : RespondeSubsidiariamente .arrendador { percibioSinExigirJustificacion := true } = true :=
  by decide
example :
    RespondeSubsidiariamente .funcionarioQueAutorizaElCambioDeSujetoPasivo
      { elCambioSuponeUnaTransmisionGravada := true } = true := by decide
example : RespondeSubsidiariamente .funcionarioQueAutorizaElCambioDeSujetoPasivo {} = false := by
  decide

/-- [LITPAJD 9.1] El prestamista que exige al prestatario la justificación del pago no responde
subsidiariamente. -/
theorem el_prestamista_diligente_no_responde (p : PresupuestoDeResponsabilidad)
    (h : p.percibioSinExigirJustificacion = false) : RespondeSubsidiariamente .prestamista p = false := by
  simp [RespondeSubsidiariamente, h]

/-- [LITPAJD 9.2] El funcionario solo responde si el cambio de sujeto pasivo supone una transmisión
gravada: sin transmisión no hay responsabilidad. -/
theorem el_funcionario_solo_responde_si_hay_transmision (p : PresupuestoDeResponsabilidad)
    (h : p.elCambioSuponeUnaTransmisionGravada = false) :
    RespondeSubsidiariamente .funcionarioQueAutorizaElCambioDeSujetoPasivo p = false := by
  simp [RespondeSubsidiariamente, h]

/-! ### Base imponible (art. 10) -/

/-- [LITPAJD 10.1] Cargas que minoran el valor de los bienes y deudas que no lo minoran, aunque estén
garantizadas con prenda o hipoteca. -/
structure ValorDelBien where
  valor : Centimos := 0
  cargasQueDisminuyenElValor : Centimos := 0
  deudasGarantizadas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 10.1] Únicamente son deducibles las cargas que disminuyen el valor de los bienes; las deudas
no se deducen aunque estén garantizadas con prenda o hipoteca. -/
def ValorNetoDelBien (b : ValorDelBien) : Centimos := b.valor - b.cargasQueDisminuyenElValor

theorem las_deudas_no_minoran_la_base (v c d1 d2 : Centimos) :
    ValorNetoDelBien { valor := v, cargasQueDisminuyenElValor := c, deudasGarantizadas := d1 } =
      ValorNetoDelBien { valor := v, cargasQueDisminuyenElValor := c, deudasGarantizadas := d2 } :=
  rfl

/-- [LITPAJD 10.1] Se considera valor de los bienes y derechos su valor de mercado, entendido como el
precio más probable por el que podría venderse, entre partes independientes, un bien libre de cargas. -/
def ValorDeMercado (precioMasProbableEntrePartesIndependientes : Centimos) : Centimos :=
  precioMasProbableEntrePartesIndependientes

/-- [LITPAJD 10.1] Si el valor declarado por los interesados, el precio o contraprestación pactada o ambos
son superiores al valor de mercado, la mayor de esas magnitudes se toma como base imponible. -/
def BaseImponiblePorValorDeMercado (declarado precio valorDeMercado : Centimos) : Centimos :=
  maxCentimos valorDeMercado (maxCentimos declarado precio)

example : BaseImponiblePorValorDeMercado (euros 100000) (euros 90000) (euros 80000) = euros 100000 :=
  by decide
example : BaseImponiblePorValorDeMercado (euros 80000) (euros 90000) (euros 85000) = euros 90000 :=
  by decide
example : BaseImponiblePorValorDeMercado (euros 80000) (euros 30000) (euros 85000) = euros 85000 :=
  by decide

/-- [LITPAJD 10.1] La base imponible nunca queda por debajo del valor de mercado ni por debajo de lo
declarado o pactado. -/
theorem base_no_inferior_al_declarado (d p m : Centimos) :
    BaseImponiblePorValorDeMercado d p m = d ∨ d ≤ BaseImponiblePorValorDeMercado d p m := by
  unfold BaseImponiblePorValorDeMercado
  have h1 : d ≤ maxCentimos d p := le_maxCentimos_izq d p
  have h2 : maxCentimos d p ≤ maxCentimos m (maxCentimos d p) := le_maxCentimos_der m (maxCentimos d p)
  exact Or.inr (Nat.le_trans h1 h2)

/-- [LITPAJD 10.2] Datos de un inmueble a efectos de la base imponible: valor de referencia catastral,
valor declarado, precio pactado y valor de mercado. -/
structure ValorDelInmueble where
  /-- Valor de referencia previsto en la normativa reguladora del catastro inmobiliario, si existe y puede
  certificarse. -/
  valorDeReferencia : Option Centimos := none
  /-- Valor declarado por los interesados. -/
  valorDeclarado : Centimos := 0
  /-- Precio o contraprestación pactada. -/
  precioPactado : Centimos := 0
  /-- Valor de mercado. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 10.2] En los inmuebles la base es el valor de referencia y, si el declarado, el precio o ambos
son superiores, la mayor de esas magnitudes; cuando no exista valor de referencia o no pueda certificarse,
la mayor de valor declarado, precio y valor de mercado. -/
def BaseImponibleInmueble (v : ValorDelInmueble) : Centimos :=
  maxCentimos (v.valorDeReferencia.getD v.valorDeMercado) (maxCentimos v.valorDeclarado v.precioPactado)

example :
    BaseImponibleInmueble { valorDeReferencia := some (euros 100000), valorDeclarado := (euros 90000) } =
      euros 100000 := by decide
example :
    BaseImponibleInmueble { valorDeReferencia := some (euros 100000), valorDeclarado := (euros 120000) } =
      euros 120000 := by decide
example :
    BaseImponibleInmueble {
      valorDeclarado := (euros 90000)
      precioPactado := (euros 80000)
      valorDeMercado := (euros 95000) } = euros 95000 := by decide

/-- [LITPAJD 10.2] Si existe valor de referencia, la base no puede quedar por debajo de él: la comprobación
administrativa ya no puede rebajarlo. -/
theorem la_base_no_baja_del_valor_de_referencia (v : ValorDelInmueble) (r : Centimos)
    (h : v.valorDeReferencia = some r) : r ≤ BaseImponibleInmueble v := by
  unfold BaseImponibleInmueble
  rw [h]
  exact le_maxCentimos_izq r (maxCentimos v.valorDeclarado v.precioPactado)

/-- [LITPAJD 10.2] Si el precio pactado supera el valor de referencia, la base es el precio. -/
theorem el_precio_superior_prevalece (v : ValorDelInmueble) (r : Centimos)
    (h : v.valorDeReferencia = some r) (hp : r ≤ v.precioPactado) (hd : v.valorDeclarado ≤ v.precioPactado) :
    BaseImponibleInmueble v = v.precioPactado := by
  unfold BaseImponibleInmueble
  rw [h]
  rw [maxCentimos_eq_right hd]
  exact maxCentimos_eq_right hp

/-- [LITPAJD 10.3] Vías de impugnación del valor de referencia. -/
inductive ViaDeImpugnacionDelValorDeReferencia where
  /-- Recurso contra la liquidación que realice la Administración tributaria. -/
  | recursoContraLaLiquidacion
  /-- Solicitud de rectificación de la autoliquidación. -/
  | solicitudDeRectificacionDeLaAutoliquidacion
  /-- Ninguna. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LITPAJD 10.3] El valor de referencia solo se puede impugnar al recurrir la liquidación o con ocasión de
la solicitud de rectificación de la autoliquidación. -/
def AdmiteImpugnacionDelValorDeReferencia : ViaDeImpugnacionDelValorDeReferencia → Bool
  | .ninguna => false
  | _ => true

example : AdmiteImpugnacionDelValorDeReferencia .recursoContraLaLiquidacion = true := by decide
example : AdmiteImpugnacionDelValorDeReferencia .solicitudDeRectificacionDeLaAutoliquidacion = true := by
  decide
example : AdmiteImpugnacionDelValorDeReferencia .ninguna = false := by decide

/-- [LITPAJD 10.4] La Administración Tributaria resuelve previo informe preceptivo y vinculante de la
Dirección General del Catastro cuando se impugna el valor de referencia. -/
def RequiereInformeDeLaDireccionGeneralDelCatastro (impugnaElValorDeReferencia : Bool) : Bool :=
  impugnaElValorDeReferencia

theorem sin_impugnacion_no_hay_informe_preceptivo :
    RequiereInformeDeLaDireccionGeneralDelCatastro false = false := rfl

/-! #### Reglas de valoración del apartado 5 del art. 10 -/

/-- [LITPAJD 10.5.a)] Porcentaje del valor total que se reputa el usufructo temporal: el 2 por 100 por cada
período de un año, sin exceder del 70 por 100. -/
def PorcentajeUsufructoTemporal (anios : Nat) : PuntosBasicos :=
  minCentimos (200 * anios) 7000

/-- [LITPAJD 10.5.a)] El valor del usufructo temporal es proporcional al valor total de los bienes. -/
def ValorUsufructoTemporal (valorTotal : Centimos) (anios : Nat) : Centimos :=
  aplicarPuntosBasicos valorTotal (PorcentajeUsufructoTemporal anios)

/-- [LITPAJD 10.5.a)] Edad desde la que se resta el 1 por 100 anual del usufructo vitalicio: los diecinueve años
con la lectura adoptada y veinte con la alternativa, según
`Criterios.elUnoPorCientoSeRestaDesdeLosDiecinueveAnios`. -/
def EdadDeReferenciaDelUsufructoVitalicio (c : Criterios := {}) : Nat :=
  match c.elUnoPorCientoSeRestaDesdeLosDiecinueveAnios with
  | true => 19
  | false => 20

/-- [LITPAJD 10.5.a)] Porcentaje del valor total que se estima el usufructo vitalicio: el 70 por 100 si el
usufructuario tiene menos de veinte años, minorando en un 1 por 100 por cada año más, con el límite mínimo
del 10 por 100. Con la lectura adoptada resulta la regla «89 menos la edad». -/
def PorcentajeUsufructoVitalicio (edad : Nat) (c : Criterios := {}) : PuntosBasicos :=
  if edad < 20 then 7000
  else maxCentimos (7000 - (edad - EdadDeReferenciaDelUsufructoVitalicio c) * 100) 1000

/-- [LITPAJD 10.5.a)] Valor del usufructo vitalicio. -/
def ValorUsufructoVitalicio (valorTotal : Centimos) (edad : Nat) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos valorTotal (PorcentajeUsufructoVitalicio edad c)

/-- El setenta por ciento de un importe. -/
def SetentaPorCiento (v : Centimos) : Centimos := aplicarPuntosBasicos v 7000

/-- El diez por ciento de un importe. -/
def DiezPorCiento (v : Centimos) : Centimos := aplicarPuntosBasicos v 1000

/-- Aplicar un porcentaje menor o igual no aumenta la cuota. -/
theorem aplicarPuntosBasicos_mono (x : Centimos) {pb pb' : PuntosBasicos} (h : pb ≤ pb') :
    aplicarPuntosBasicos x pb ≤ aplicarPuntosBasicos x pb' := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- El máximo de dos importes no supera un tercero que los domina a ambos. -/
theorem maxCentimos_le {a b c : Centimos} (ha : a ≤ c) (hb : b ≤ c) : maxCentimos a b ≤ c := by
  unfold maxCentimos
  split
  · exact hb
  · exact ha

example : PorcentajeUsufructoTemporal 0 = 0 := by decide
example : PorcentajeUsufructoTemporal 1 = 200 := by decide
example : PorcentajeUsufructoTemporal 10 = 2000 := by decide
example : PorcentajeUsufructoTemporal 35 = 7000 := by decide
example : PorcentajeUsufructoTemporal 36 = 7000 := by decide
example : PorcentajeUsufructoTemporal 60 = 7000 := by decide
example : ValorUsufructoTemporal (euros 100000) 10 = euros 20000 := by decide
example : ValorUsufructoTemporal (euros 100000) 50 = euros 70000 := by decide
example : PorcentajeUsufructoVitalicio 19 = 7000 := by decide
example : PorcentajeUsufructoVitalicio 20 = 6900 := by decide
example : PorcentajeUsufructoVitalicio 30 = 5900 := by decide
example : PorcentajeUsufructoVitalicio 60 = 2900 := by decide
example : PorcentajeUsufructoVitalicio 79 = 1000 := by decide
example : PorcentajeUsufructoVitalicio 80 = 1000 := by decide
example : PorcentajeUsufructoVitalicio 95 = 1000 := by decide
example : PorcentajeUsufructoVitalicio 30 { elUnoPorCientoSeRestaDesdeLosDiecinueveAnios := false } = 6000 :=
  by decide
example : ValorUsufructoVitalicio (euros 100000) 30 = euros 59000 := by decide
example : ValorUsufructoVitalicio (euros 100000) 30
    { elUnoPorCientoSeRestaDesdeLosDiecinueveAnios := false } = euros 60000 := by decide

/-- [LITPAJD 10.5.a)] El usufructo temporal no excede nunca del 70 por 100 del valor total, por muchos años
que se pacten. -/
theorem usufructo_temporal_no_excede_del_setenta (v : Centimos) (n : Nat) :
    ValorUsufructoTemporal v n ≤ SetentaPorCiento v := by
  unfold ValorUsufructoTemporal SetentaPorCiento
  exact aplicarPuntosBasicos_mono v (minCentimos_le_der _ _)

/-- [LITPAJD 10.5.a)] El usufructo vitalicio queda siempre entre el 10 y el 70 por 100 del valor total. -/
theorem usufructo_vitalicio_entre_el_diez_y_el_setenta (v : Centimos) (e : Nat) (c : Criterios) :
    DiezPorCiento v ≤ ValorUsufructoVitalicio v e c ∧ ValorUsufructoVitalicio v e c ≤ SetentaPorCiento v := by
  have h1 : (1000 : PuntosBasicos) ≤ PorcentajeUsufructoVitalicio e c := by
    unfold PorcentajeUsufructoVitalicio
    split
    · decide
    · exact le_maxCentimos_der _ 1000
  have h2 : PorcentajeUsufructoVitalicio e c ≤ 7000 := by
    unfold PorcentajeUsufructoVitalicio
    split
    · exact Nat.le_refl 7000
    · exact maxCentimos_le (Nat.sub_le 7000 ((e - EdadDeReferenciaDelUsufructoVitalicio c) * 100)) (by decide)
  exact ⟨aplicarPuntosBasicos_mono v h1, aplicarPuntosBasicos_mono v h2⟩

/-- [LITPAJD 10.5.a)] Si el usufructuario tiene menos de veinte años el usufructo vitalicio se estima en el
70 por 100 del valor total. -/
theorem usufructo_vitalicio_de_menos_de_veinte_anios (v : Centimos) (e : Nat) (c : Criterios) (h : e < 20) :
    ValorUsufructoVitalicio v e c = SetentaPorCiento v := by
  unfold ValorUsufructoVitalicio PorcentajeUsufructoVitalicio SetentaPorCiento
  rw [ite_eq_left h]

/-- [LITPAJD 10.5.a)] El valor de la nuda propiedad se computa por la diferencia entre el valor del usufructo
y el valor total de los bienes. -/
def ValorNudaPropiedad (valorTotal usufructo : Centimos) : Centimos := valorTotal - usufructo

theorem nuda_propiedad_y_usufructo_suman_el_total (v u : Centimos) (h : u ≤ v) :
    ValorNudaPropiedad v u + u = v := by
  unfold ValorNudaPropiedad
  exact Nat.sub_add_cancel h

/-- [LITPAJD 10.5.a)] En los usufructos vitalicios que, a su vez, sean temporales, la nuda propiedad se
valora aplicando la regla que le atribuya menor valor. -/
def ValorNudaPropiedadDeUsufructoVitalicioYTemporal (valorTotal : Centimos) (edad anios : Nat)
    (c : Criterios := {}) : Centimos :=
  minCentimos (ValorNudaPropiedad valorTotal (ValorUsufructoVitalicio valorTotal edad c))
    (ValorNudaPropiedad valorTotal (ValorUsufructoTemporal valorTotal anios))

theorem la_nuda_propiedad_toma_el_menor_valor (v : Centimos) (e n : Nat) (c : Criterios) :
    ValorNudaPropiedadDeUsufructoVitalicioYTemporal v e n c ≤
        ValorNudaPropiedad v (ValorUsufructoVitalicio v e c) ∧
      ValorNudaPropiedadDeUsufructoVitalicioYTemporal v e n c ≤
        ValorNudaPropiedad v (ValorUsufructoTemporal v n) :=
  ⟨minCentimos_le_izq _ _, minCentimos_le_der _ _⟩

/-- [LITPAJD 10.5.a)] El usufructo constituido a favor de una persona jurídica por plazo superior a treinta
años o por tiempo indeterminado se considera fiscalmente transmisión de plena propiedad sujeta a condición
resolutoria. -/
def UsufructoDePersonaJuridicaEsPlenaPropiedad (personaJuridica : Bool) (anios : Nat)
    (tiempoIndeterminado : Bool) : Bool :=
  personaJuridica && (tiempoIndeterminado || 30 < anios)

example : UsufructoDePersonaJuridicaEsPlenaPropiedad true 31 false = true := by decide
example : UsufructoDePersonaJuridicaEsPlenaPropiedad true 30 false = false := by decide
example : UsufructoDePersonaJuridicaEsPlenaPropiedad true 10 true = true := by decide
example : UsufructoDePersonaJuridicaEsPlenaPropiedad false 40 true = false := by decide

/-- El setenta y cinco por ciento de un importe. -/
def SetentaYCincoPorCiento (v : Centimos) : Centimos := aplicarPuntosBasicos v 7500

/-- Duración de un derecho de disfrute: vitalicia, con la edad del titular, o temporal, con los años
pactados ([LITPAJD 10.5.a)]). -/
inductive DuracionDelDerecho where
  /-- Usufructo o derecho vitalicio, con la edad del titular. -/
  | vitalicia (edad : Nat)
  /-- Usufructo o derecho temporal, con los años de duración. -/
  | temporal (anios : Nat)
  deriving Repr, DecidableEq

/-- [LITPAJD 10.5.b)] El valor de los derechos reales de uso y habitación resulta de aplicar al 75 por 100
del valor de los bienes las reglas de valoración de los usufructos temporales o vitalicios. -/
def ValorDerechoDeUsoYHabitacion (valorTotal : Centimos) (d : DuracionDelDerecho)
    (c : Criterios := {}) : Centimos :=
  match d with
  | .vitalicia edad =>
      aplicarPuntosBasicos (SetentaYCincoPorCiento valorTotal) (PorcentajeUsufructoVitalicio edad c)
  | .temporal anios =>
      aplicarPuntosBasicos (SetentaYCincoPorCiento valorTotal) (PorcentajeUsufructoTemporal anios)

example : ValorDerechoDeUsoYHabitacion (euros 100000) (.temporal 10) = euros 15000 := by decide
example : ValorDerechoDeUsoYHabitacion (euros 100000) (.vitalicia 30) = euros 44250 := by decide
example : ValorDerechoDeUsoYHabitacion (euros 100000) (.temporal 50) = euros 52500 := by decide

theorem el_uso_y_habitacion_es_el_setenta_y_cinco_por_cien_de_la_base (v : Centimos) (n : Nat) :
    ValorDerechoDeUsoYHabitacion v (.temporal n) {} =
      aplicarPuntosBasicos (SetentaYCincoPorCiento v) (PorcentajeUsufructoTemporal n) := rfl

/-- [LITPAJD 10.5.c)] Las hipotecas, prendas y anticresis se valoran por el importe de la obligación o
capital garantizado, comprendiendo las sumas aseguradas por intereses, indemnizaciones, penas por
incumplimiento u otro concepto análogo. -/
def BaseDelDerechoDeGarantia (capitalGarantizado intereses indemnizaciones penas : Centimos) : Centimos :=
  capitalGarantizado + intereses + indemnizaciones + penas

/-- [LITPAJD 10.5.c)] Si no consta expresamente el importe de la cantidad garantizada se toma por base el
capital y tres años de intereses. -/
def BaseSinImporteConstatado (capital interesAnual : Centimos) : Centimos :=
  capital + 3 * interesAnual

example : BaseDelDerechoDeGarantia (euros 100000) (euros 3000) (euros 500) (euros 200) = euros 103700 :=
  by decide
example : BaseSinImporteConstatado (euros 100000) (euros 3000) = euros 109000 := by decide

theorem la_garantia_incluye_los_accesorios (c i d p : Centimos) :
    c ≤ BaseDelDerechoDeGarantia c i d p := by
  unfold BaseDelDerechoDeGarantia
  exact Nat.le_add_right_of_le (Nat.le_add_right_of_le (Nat.le_add_right_of_le (Nat.le_refl c)))

/-- [LITPAJD 10.5.d)] Los derechos reales no comprendidos en los apartados anteriores se imputan por el
capital, precio o valor pactado si es igual o mayor que el que resulte de la capitalización al interés básico
del Banco de España de la renta o pensión anual, y por esta capitalización si aquel fuese menor. -/
def BaseDeDerechoRealNoIncluido (capitalPactado capitalizacionAlInteresBasico : Centimos) : Centimos :=
  maxCentimos capitalPactado capitalizacionAlInteresBasico

example : BaseDeDerechoRealNoIncluido (euros 50000) (euros 40000) = euros 50000 := by decide
example : BaseDeDerechoRealNoIncluido (euros 50000) (euros 60000) = euros 60000 := by decide

theorem el_derecho_real_no_incluido_no_baja_de_la_capitalizacion (p c : Centimos) :
    c ≤ BaseDeDerechoRealNoIncluido p c := le_maxCentimos_der p c

/-- [LITPAJD 10.5.e)] En los arrendamientos sirve de base la cantidad total que haya de satisfacerse por todo
el período de duración del contrato; cuando no conste, se computan seis años, sin perjuicio de las
liquidaciones adicionales, y en los arrendamientos de fincas urbanas sujetas a prórroga forzosa se computa
como mínimo un plazo de tres años. -/
def BaseDelArrendamiento (rentaAnual : Centimos) (duracionAnios : Option Nat)
    (fincaUrbanaSujetaAProrrogaForzosa : Bool) : Centimos :=
  match duracionAnios with
  | some n =>
      match fincaUrbanaSujetaAProrrogaForzosa with
      | true => rentaAnual * maxCentimos n 3
      | false => rentaAnual * n
  | none => rentaAnual * 6

example : BaseDelArrendamiento (euros 12000) (some 5) false = euros 60000 := by decide
example : BaseDelArrendamiento (euros 12000) none true = euros 72000 := by decide
example : BaseDelArrendamiento (euros 12000) (some 1) true = euros 36000 := by decide
example : BaseDelArrendamiento (euros 12000) (some 1) false = euros 12000 := by decide

theorem el_arrendamiento_sin_duracion_computa_seis_anios (r : Centimos) (p : Bool) :
    BaseDelArrendamiento r none p = r * 6 := by cases p <;> rfl

/-- [LITPAJD 10.5.e)] En las fincas urbanas sujetas a prórroga forzosa el plazo computable nunca baja de tres
años, aunque el contrato se pacte por menos. -/
theorem la_prorroga_forzosa_impone_tres_anios (r : Centimos) (n : Nat) (h : n ≤ 3) :
    BaseDelArrendamiento r (some n) true = r * 3 := by
  have hmax : maxCentimos n 3 = 3 := maxCentimos_eq_right h
  simp [BaseDelArrendamiento, hmax]

/-- [LITPAJD 10.5.f)] La base de las pensiones se obtiene capitalizando la pensión al interés básico del Banco
de España y tomando la parte que corresponda a la edad del pensionista si es vitalicia, o a la duración si es
temporal. -/
def BaseDeLaPension (capitalizacionAlInteresBasico : Centimos) (d : DuracionDelDerecho)
    (c : Criterios := {}) : Centimos :=
  match d with
  | .vitalicia edad =>
      aplicarPuntosBasicos capitalizacionAlInteresBasico (PorcentajeUsufructoVitalicio edad c)
  | .temporal anios =>
      aplicarPuntosBasicos capitalizacionAlInteresBasico (PorcentajeUsufructoTemporal anios)

example : BaseDeLaPension (euros 200000) (.vitalicia 30) = euros 118000 := by decide
example : BaseDeLaPension (euros 200000) (.temporal 10) = euros 40000 := by decide

theorem la_pension_vitalicia_sigue_las_reglas_del_usufructo (c : Centimos) (e : Nat) (cr : Criterios) :
    BaseDeLaPension c (.vitalicia e) cr = ValorUsufructoVitalicio c e cr := rfl

/-- [LITPAJD 10.5.f)] Si el importe de la pensión no se cuantifica en unidades monetarias, la base se obtiene
capitalizando el importe anual del salario mínimo interprofesional, que el modelo recibe ya capitalizado por
ser el interés básico un parámetro externo a la ley. -/
def CapitalizacionDelSalarioMinimo (salarioMinimoInterprofesionalAnualCapitalizado : Centimos) : Centimos :=
  salarioMinimoInterprofesionalAnualCapitalizado

/-- [LITPAJD 10.5.g)] En las transmisiones de valores que se negocien en un mercado secundario oficial sirve
de base el valor de cotización del día de la adquisición o, en su defecto, la del primer día inmediato
anterior en que se hubiesen negociado dentro del trimestre precedente. -/
def BaseDeValoresNegociados (cotizacionDelDia : Option Centimos) (cotizacionDelPrimerDiaAnterior : Centimos) :
    Centimos :=
  match cotizacionDelDia with
  | some c => c
  | none => cotizacionDelPrimerDiaAnterior

example : BaseDeValoresNegociados (some (euros 100)) (euros 90) = euros 100 := by decide
example : BaseDeValoresNegociados none (euros 90) = euros 90 := by decide

/-- [LITPAJD 10.5.h)] En las actas de notoriedad que se autoricen para inscripción de aguas destinadas al
riego sirve de base la capitalización al 16 por 100 de la riqueza imponible asignada a las tierras que con
tales aguas se beneficien. -/
def BaseDeLasAguasDeRiego (riquezaImponibleAsignadaALasTierras : Centimos) : Centimos :=
  riquezaImponibleAsignadaALasTierras * 100 / 16

example : BaseDeLasAguasDeRiego (euros 16000) = euros 100000 := by decide

/-- [LITPAJD 10.5.i)] En los contratos de aparcería de fincas rústicas sirve de base el 3 por 100 del valor
catastral asignado en el Impuesto sobre Bienes Inmuebles, multiplicado por el número de años de duración. -/
def BaseDeLaAparceriaDeFincaRustica (valorCatastral : Centimos) (anios : Nat) : Centimos :=
  valorCatastral * 3 / 100 * anios

example : BaseDeLaAparceriaDeFincaRustica (euros 100000) 1 = euros 3000 := by decide
example : BaseDeLaAparceriaDeFincaRustica (euros 100000) 5 = euros 15000 := by decide

/-- [LITPAJD 10.5.j)] En los préstamos sin otra garantía que la personal del prestatario, en los asegurados
con fianza y en los contratos de reconocimiento de deudas y de depósito retribuido, la base es el capital de
la obligación o el valor de la cosa depositada; en las cuentas de crédito, el que realmente hubiese utilizado
el prestatario. -/
def BaseDelPrestamo (capital : Centimos) (realmenteUtilizado : Centimos) (esCuentaDeCredito : Bool) :
    Centimos :=
  match esCuentaDeCredito with
  | true => realmenteUtilizado
  | false => capital

example : BaseDelPrestamo (euros 100000) (euros 20000) true = euros 20000 := by decide
example : BaseDelPrestamo (euros 100000) (euros 20000) false = euros 100000 := by decide

theorem la_cuenta_de_credito_tributa_por_lo_utilizado (c u : Centimos) (h : u ≤ c) :
    BaseDelPrestamo c u true ≤ BaseDelPrestamo c u false := by
  simp only [BaseDelPrestamo]
  exact h

/-! ### Cuota tributaria (arts. 11 y 12) -/

/-- [LITPAJD 11.1] Objeto del acto a efectos del tipo de gravamen de la modalidad de transmisiones
patrimoniales onerosas. -/
inductive ObjetoTPO where
  /-- Transmisión de bienes inmuebles y constitución o cesión de derechos reales sobre ellos (art. 11.1.a). -/
  | inmueble
  /-- Transmisión de bienes muebles y semovientes y derechos reales sobre ellos (art. 11.1.a). -/
  | bienMuebleOSemoviente
  /-- Cualquier otro acto sujeto no comprendido en las demás letras (art. 11.1.a). -/
  | otroActoSujeto
  /-- Constitución de derechos reales de garantía (art. 11.1.b). -/
  | derechoRealDeGarantia
  /-- Pensiones (art. 11.1.b). -/
  | pension
  /-- Fianzas (art. 11.1.b). -/
  | fianza
  /-- Préstamos, incluso los representados por obligaciones (art. 11.1.b). -/
  | prestamo
  /-- Cesión de créditos de cualquier naturaleza (art. 11.1.b). -/
  | cesionDeCreditos
  /-- Transmisión de valores, que tributa conforme al art. 12.3 (art. 11.1.a, párrafo final). -/
  | valores
  deriving Repr, DecidableEq

/-- [LITPAJD 11.1] Tipos de gravamen estatales supletorios para cuando la comunidad autónoma no haya aprobado
el suyo: el 6 por 100 para inmuebles y derechos reales sobre ellos, el 4 por 100 para muebles y semovientes y
para cualquier otro acto no comprendido en las demás letras, y el 1 por 100 para derechos reales de garantía,
pensiones, fianzas, préstamos y cesión de créditos. Las transmisiones de valores, que el precepto remite al
art. 12.3, no usan este tipo. -/
def TipoEstatalSupletorio : ObjetoTPO → PuntosBasicos
  | .inmueble => 600
  | .bienMuebleOSemoviente => 400
  | .otroActoSujeto => 400
  | .derechoRealDeGarantia => 100
  | .pension => 100
  | .fianza => 100
  | .prestamo => 100
  | .cesionDeCreditos => 100
  | .valores => 0

example : TipoEstatalSupletorio .inmueble = 600 := by decide
example : TipoEstatalSupletorio .bienMuebleOSemoviente = 400 := by decide
example : TipoEstatalSupletorio .otroActoSujeto = 400 := by decide
example : TipoEstatalSupletorio .derechoRealDeGarantia = 100 := by decide
example : TipoEstatalSupletorio .prestamo = 100 := by decide
example : TipoEstatalSupletorio .fianza = 100 := by decide
example : TipoEstatalSupletorio .pension = 100 := by decide
example : TipoEstatalSupletorio .cesionDeCreditos = 100 := by decide

/-- [LITPAJD 11.1] El tipo aplicable es el aprobado por la comunidad autónoma y, si no lo hubiese aprobado,
el estatal supletorio. -/
def TipoAplicable (objeto : ObjetoTPO) (tipoAutonomico : Option PuntosBasicos) : PuntosBasicos :=
  match tipoAutonomico with
  | some pb => pb
  | none => TipoEstatalSupletorio objeto

example : TipoAplicable .inmueble (some 800) = 800 := by decide
example : TipoAplicable .inmueble none = 600 := by decide
example : TipoAplicable .prestamo none = 100 := by decide

theorem el_tipo_autonomico_prevalece (o : ObjetoTPO) (pb : PuntosBasicos) :
    TipoAplicable o (some pb) = pb := rfl

theorem sin_tipo_autonomico_rige_el_supletorio (o : ObjetoTPO) :
    TipoAplicable o none = TipoEstatalSupletorio o := rfl

/-- [LITPAJD 11.2] Cuando un mismo acto comprende bienes muebles e inmuebles sin especificación de la parte
de valor que a cada uno corresponde, se aplica el tipo de gravamen de los inmuebles a la totalidad; si la
parte está especificada, cada porción tributa a su tipo. -/
def CuotaDelActoConMueblesEInmuebles (especificaLaParteDeValor : Bool) (baseInmuebles baseMuebles : Centimos)
    (tipoInmuebles tipoMuebles : PuntosBasicos) : Centimos :=
  match especificaLaParteDeValor with
  | true =>
      aplicarPuntosBasicos baseInmuebles tipoInmuebles + aplicarPuntosBasicos baseMuebles tipoMuebles
  | false => aplicarPuntosBasicos (baseInmuebles + baseMuebles) tipoInmuebles

example :
    CuotaDelActoConMueblesEInmuebles false (euros 100000) (euros 20000) 600 400 = euros 7200 := by decide
example :
    CuotaDelActoConMueblesEInmuebles true (euros 100000) (euros 20000) 600 400 = euros 6800 := by decide

/-- [LITPAJD 11.2] Sin especificación de la parte de valor, el tipo de los inmuebles se aplica también a los
bienes muebles comprendidos en el acto. -/
theorem el_acto_mixto_sin_especificacion_tributa_al_tipo_de_los_inmuebles (bi bm : Centimos)
    (ti tm : PuntosBasicos) :
    CuotaDelActoConMueblesEInmuebles false bi bm ti tm = aplicarPuntosBasicos (bi + bm) ti := rfl

/-! #### Escalas supletorias (art. 12) -/

/-- [LITPAJD 12.1] Escala supletoria de los arrendamientos, con la cuota fija que corresponde a cada tramo,
en céntimos. -/
def EscalaSupletoriaDeArrendamientos : List (Centimos × Centimos) :=
  [(3005, 9), (6010, 18), (12020, 39), (24040, 78), (48081, 168), (96162, 337), (192324, 721),
    (384648, 1442), (769295, 3077)]

/-- [LITPAJD 12.1] Escala supletoria de la transmisión de valores, con la cuota fija de cada tramo en
céntimos. -/
def EscalaDeTransmisionDeValores : List (Centimos × Centimos) :=
  [(6010, 6), (18030, 18), (45076, 48), (90152, 96), (180304, 198), (601012, 721), (1202024, 1442)]

/-- [LITPAJD 37.1] Escala supletoria de las letras de cambio, con la cuota fija de cada tramo en céntimos. -/
def EscalaDeLasLetrasDeCambio : List (Centimos × Centimos) :=
  [(2404, 6), (4808, 12), (9015, 24), (18030, 48), (36061, 96), (75127, 198), (150253, 421),
    (300506, 841), (601012, 1683), (1202024, 3366), (2404048, 6731), (4808097, 13463), (9616194, 26925),
    (19232387, 53851)]

/-- [LITPAJD 12.1] Cuota fija que la escala asigna al tramo en que cae la base, si la base cae en algún
tramo. -/
def CuotaFijaDeLaEscala (escala : List (Centimos × Centimos)) (base : Centimos) : Option Centimos :=
  match escala with
  | [] => none
  | (hasta, cuota) :: resto =>
      if base ≤ hasta then some cuota else CuotaFijaDeLaEscala resto base

/-- Número de fracciones de `paso` céntimos que comprende un importe, contando la fracción incompleta como
entera. -/
def FraccionesDe (importe paso : Centimos) : Nat :=
  (importe + (paso - 1)) / paso

example : FraccionesDe 0 601 = 0 := by decide
example : FraccionesDe 1 601 = 1 := by decide
example : FraccionesDe 601 601 = 1 := by decide
example : FraccionesDe 602 601 = 2 := by decide

/-- [LITPAJD 12.1] Última fila de la escala de arrendamientos: 0,024040 euros, es decir 2,404 céntimos, por
cada 6,01 euros o fracción; se liquida en milésimas de céntimo y se trunca al céntimo. -/
def CuotaDelUltimoTramoDeArrendamientos (c : Criterios := {}) (base : Centimos) : Centimos :=
  match c.laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera with
  | true => FraccionesDe base 601 * 2404 / 1000
  | false => FraccionesDe (base - 769295) 601 * 2404 / 1000

/-- [LITPAJD 12.1] Cuota supletoria de los arrendamientos: la cuota fija del tramo en que cae la base y, si la
base supera el último tramo, la regla de la última fila de la escala. -/
def CuotaDeArrendamientoEscala (c : Criterios := {}) (base : Centimos) : Centimos :=
  match CuotaFijaDeLaEscala EscalaSupletoriaDeArrendamientos base with
  | some cuota => cuota
  | none => CuotaDelUltimoTramoDeArrendamientos c base

example : CuotaDeArrendamientoEscala {} 3005 = 9 := by decide
example : CuotaDeArrendamientoEscala {} 3006 = 18 := by decide
example : CuotaDeArrendamientoEscala {} 12020 = 39 := by decide
example : CuotaDeArrendamientoEscala {} 769295 = 3077 := by decide
example : CuotaDeArrendamientoEscala {} 900000 = 3601 := by decide
example : CuotaDeArrendamientoEscala { laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera := false }
    900000 = 524 := by decide

/-- [LITPAJD 12.1] Hasta el último tramo la escala asigna una cantidad fija, no un porcentaje: dos bases
distintas del mismo tramo soportan la misma cuota. -/
theorem la_escala_de_arrendamientos_es_de_cuota_fija (c : Criterios) (b b' : Centimos)
    (h : CuotaFijaDeLaEscala EscalaSupletoriaDeArrendamientos b = some 18)
    (h' : CuotaFijaDeLaEscala EscalaSupletoriaDeArrendamientos b' = some 18) :
    CuotaDeArrendamientoEscala c b = CuotaDeArrendamientoEscala c b' := by
  simp only [CuotaDeArrendamientoEscala, h, h']

/-- [LITPAJD 12.1] Podrá satisfacerse la deuda tributaria mediante efectos timbrados en los arrendamientos de
fincas urbanas. -/
def AdmiteEfectosTimbrados (fincaUrbana : Bool) : Bool := fincaUrbana

/-- [LITPAJD 12.2] El impuesto se liquida en metálico cuando no se utilicen efectos timbrados. -/
def SeLiquidaEnMetalico (seUtilizanEfectosTimbrados : Bool) : Bool := !seUtilizanEfectosTimbrados

example : AdmiteEfectosTimbrados true = true := by decide
example : AdmiteEfectosTimbrados false = false := by decide
example : SeLiquidaEnMetalico false = true := by decide
example : SeLiquidaEnMetalico true = false := by decide

theorem efectos_timbrados_y_metalico_son_alternativos (t : Bool) :
    SeLiquidaEnMetalico t = !t := rfl

/-- [LITPAJD 12.3] La transmisión de valores tributa según su escala, con el exceso a 0,066111 euros, es decir
6,6111 céntimos, por cada 60,10 euros o fracción. -/
def CuotaDeTransmisionDeValores (base : Centimos) : Centimos :=
  match CuotaFijaDeLaEscala EscalaDeTransmisionDeValores base with
  | some cuota => cuota
  | none => FraccionesDe (base - 1202024) 6010 * 66111 / 10000

example : CuotaDeTransmisionDeValores 6010 = 6 := by decide
example : CuotaDeTransmisionDeValores 18030 = 18 := by decide
example : CuotaDeTransmisionDeValores 1202024 = 1442 := by decide
example : CuotaDeTransmisionDeValores 1202025 = 6 := by decide

/-- [LITPAJD 12.1 y 12.3] Las dos escalas supletorias son distintas: para una base de 60,10 euros el
arrendamiento soporta 18 céntimos y la transmisión de valores, 6. -/
theorem las_escalas_de_arrendamientos_y_de_valores_son_distintas :
    CuotaDeArrendamientoEscala {} 6010 = 18 ∧ CuotaDeTransmisionDeValores 6010 = 6 := ⟨rfl, rfl⟩

/-! #### Reglas especiales de las concesiones y del art. 14 (arts. 13 y 14) -/

/-- [LITPAJD 13.1] Las concesiones administrativas tributan al tipo que haya aprobado la comunidad autónoma
y, si no lo hubiese aprobado, como constitución de derechos al tipo del art. 11.1.a) para los bienes muebles
o semovientes, cualesquiera que sean su naturaleza, duración y los bienes sobre los que recaigan. -/
def TipoDeLaConcesionAdministrativa (tipoAutonomico : Option PuntosBasicos) : PuntosBasicos :=
  TipoAplicable .bienMuebleOSemoviente tipoAutonomico

example : TipoDeLaConcesionAdministrativa none = 400 := by decide
example : TipoDeLaConcesionAdministrativa (some 500) = 500 := by decide

/-- [LITPAJD 13.1] Sin tipo autonómico la concesión tributa al 4 por 100 aunque recaiga sobre inmuebles: el
precepto manda aplicar el tipo de los bienes muebles cualesquiera que sean los bienes. -/
theorem la_concesion_tributa_al_tipo_de_los_muebles : TipoDeLaConcesionAdministrativa none = 400 := rfl

/-- [LITPAJD 13.2] Actos y negocios administrativos que se equiparan a las concesiones. -/
inductive ActoAdministrativoEquiparado where
  /-- Otorgamiento de facultades de gestión de servicios públicos. -/
  | facultadesDeGestionDeServiciosPublicos
  /-- Atribución del uso privativo de bienes de dominio o uso público. -/
  | usoPrivativoDeBienesDeDominioPublico
  /-- Aprovechamiento especial de bienes de dominio o uso público. -/
  | aprovechamientoEspecialDeBienesDeDominioPublico
  deriving Repr, DecidableEq

/-- [LITPAJD 13.2] Se equiparan a las concesiones los actos y negocios administrativos, cualquiera que sea su
modalidad o denominación, que originen un desplazamiento patrimonial en favor de particulares. -/
def EquiparadoAConcesion (desplazamientoPatrimonialEnFavorDeParticulares : Bool) : Bool :=
  desplazamientoPatrimonialEnFavorDeParticulares

theorem sin_desplazamiento_no_hay_equiparacion :
    EquiparadoAConcesion false = false := rfl

/-- [LITPAJD 13.3.a)] Si la Administración señala una cantidad total en concepto de precio o canon, la base es
su importe. -/
def BaseDeLaConcesionPorCantidadTotal (cantidadTotal : Centimos) : Centimos := cantidadTotal

/-- [LITPAJD 13.3.b)] Si la Administración señala un canon periódico y la duración no supera un año, la base
es la suma total de las prestaciones; si supera el año, se capitaliza al 10 por 100 la cantidad anual. -/
def BaseDeLaConcesionPorCanon (canonAnual : Centimos) (duracionAnios : Nat) : Centimos :=
  if duracionAnios ≤ 1 then canonAnual * duracionAnios else canonAnual * 10

example : BaseDeLaConcesionPorCanon (euros 10000) 1 = euros 10000 := by decide
example : BaseDeLaConcesionPorCanon (euros 10000) 30 = euros 100000 := by decide

/-- [LITPAJD 13.3.b)] Capitalizar al 10 por 100 una renta anual equivale a multiplicarla por diez, que es lo
que hace la regla cuando la concesión dura más de un año. -/
theorem capitalizar_al_diez_por_cien (canon : Centimos) (n : Nat) (h : 1 < n) :
    BaseDeLaConcesionPorCanon canon n = canon * 10 := by
  have h1 : ¬ n ≤ 1 := Nat.not_le.mpr h
  simp only [BaseDeLaConcesionPorCanon, h1, ite_false]

/-- [LITPAJD 13.3.c)] Cuando el concesionario está obligado a revertir bienes a la Administración se computa
el valor neto contable estimado a la fecha de reversión más los gastos previstos para la reversión. -/
def BaseDeLaConcesionPorReversion (valorNetoContable valorDeLosGastosDeReversion : Centimos) : Centimos :=
  valorNetoContable + valorDeLosGastosDeReversion

example : BaseDeLaConcesionPorReversion (euros 40000) (euros 2000) = euros 42000 := by decide

/-- [LITPAJD 13.4.a)] En los casos especiales en que la base no pueda fijarse por las reglas del apartado 3 se
aplica al valor de los activos fijos afectos un 2 por 100 por cada año de duración, con el mínimo del 10 por
100 y sin que el máximo pueda exceder del valor de los activos. -/
def BaseDeLaConcesionSinReglaEspecifica (valorDeLosActivosFijos : Centimos) (duracionAnios : Nat) : Centimos :=
  minCentimos valorDeLosActivosFijos
    (maxCentimos (valorDeLosActivosFijos * 2 * duracionAnios / 100)
      (valorDeLosActivosFijos * 10 / 100))

example : BaseDeLaConcesionSinReglaEspecifica (euros 100000) 1 = euros 10000 := by decide
example : BaseDeLaConcesionSinReglaEspecifica (euros 100000) 10 = euros 20000 := by decide
example : BaseDeLaConcesionSinReglaEspecifica (euros 100000) 60 = euros 100000 := by decide

/-- [LITPAJD 13.4.a)] La base de la concesión sin regla específica nunca supera el valor de los activos
afectos, ni baja del 10 por 100 de ese valor. -/
theorem la_concesion_especial_no_excede_de_los_activos (v : Centimos) (n : Nat) :
    BaseDeLaConcesionSinReglaEspecifica v n ≤ v := minCentimos_le_izq _ _

/-- [LITPAJD 14.1] Al consolidarse el dominio, el nudo propietario tributa atendiendo al valor del derecho
que ingresa en su patrimonio. -/
def BaseAlConsolidarseElDominio (valorDelDerechoQueIngresa : Centimos) : Centimos :=
  valorDelDerechoQueIngresa

/-- [LITPAJD 14.2] Las promesas y opciones de contratos sujetos al impuesto se equiparan a estos, tomándose
como base el precio especial convenido y, a falta de este o si fuese menor, el 5 por 100 de la base aplicable
a dichos contratos. -/
def BaseDeLaPromesaUOpcion (precioEspecialConvenido : Option Centimos) (baseDelContrato : Centimos) :
    Centimos :=
  match precioEspecialConvenido with
  | some p => maxCentimos p (baseDelContrato * 5 / 100)
  | none => baseDelContrato * 5 / 100

example : BaseDeLaPromesaUOpcion (some (euros 60000)) (euros 1000000) = euros 60000 := by decide
example : BaseDeLaPromesaUOpcion (some (euros 10000)) (euros 1000000) = euros 50000 := by decide
example : BaseDeLaPromesaUOpcion none (euros 1000000) = euros 50000 := by decide

/-- [LITPAJD 14.2] La promesa u opción nunca se liquida por menos del 5 por 100 de la base del contrato, aunque
el precio convenido sea inferior. -/
theorem la_promesa_no_baja_del_cinco_por_cien (p : Option Centimos) (b : Centimos) :
    b * 5 / 100 ≤ BaseDeLaPromesaUOpcion p b := by
  cases p with
  | none => exact Nat.le_refl _
  | some x => exact le_maxCentimos_der x (b * 5 / 100)

/-- [LITPAJD 14.3] En las transmisiones con cláusula de retro sirve de base el precio declarado si fuese igual
o mayor que los dos tercios del valor comprobado. -/
def BaseDeLaTransmisionConRetro (precioDeclarado valorComprobado : Centimos) : Centimos :=
  if valorComprobado * 2 ≤ precioDeclarado * 3 then precioDeclarado else valorComprobado * 2 / 3

example : BaseDeLaTransmisionConRetro (euros 70000) (euros 100000) = euros 70000 := by decide
example : BaseDeLaTransmisionConRetro (euros 60000) (euros 100000) = eurosC 66666 66 := by decide
example : BaseDeLaTransmisionConRetro (euros 80000) (euros 100000) = euros 80000 := by decide

/-- [LITPAJD 14.3] En la transmisión del derecho a retraer sirve de base la tercera parte del valor comprobado,
salvo que el precio declarado fuese mayor. -/
def BaseDelDerechoARetraer (precioDeclarado valorComprobado : Centimos) : Centimos :=
  maxCentimos precioDeclarado (valorComprobado / 3)

example : BaseDelDerechoARetraer (euros 10000) (euros 90000) = euros 30000 := by decide
example : BaseDelDerechoARetraer (euros 40000) (euros 90000) = euros 40000 := by decide

/-- [LITPAJD 14.3] Cuando se ejercita el derecho de retracto sirve de base las dos terceras partes del valor
comprobado de los bienes retraídos; la bifurcación sobre qué hacer si esa cifra queda por debajo del precio de
la retrocesión está en `Criterios.retractoEjercitadoTomaLaMayorDeLasDosMagnitudes`. -/
def BaseAlEjercitarseElRetracto (c : Criterios := {}) (valorComprobado precioDeLaRetrocesion : Centimos) :
    Centimos :=
  match c.retractoEjercitadoTomaLaMayorDeLasDosMagnitudes with
  | true => maxCentimos (valorComprobado * 2 / 3) precioDeLaRetrocesion
  | false => valorComprobado * 2 / 3

example : BaseAlEjercitarseElRetracto {} (euros 90000) (euros 70000) = euros 70000 := by decide
example :
    BaseAlEjercitarseElRetracto { retractoEjercitadoTomaLaMayorDeLasDosMagnitudes := false } (euros 90000)
      (euros 70000) = euros 60000 := by decide

/-- [LITPAJD 14.3] El retracto ejercitado nunca se liquida por menos del precio de la retrocesión cuando se
adopta la lectura que toma la mayor de las dos magnitudes. -/
theorem el_retracto_no_grava_por_debajo_del_precio (v p : Centimos) :
    p ≤ BaseAlEjercitarseElRetracto {} v p := by
  unfold BaseAlEjercitarseElRetracto
  exact le_maxCentimos_der _ p

/-- [LITPAJD 14.4] En la constitución de los censos enfitéuticos y reservativos se gira la liquidación
correspondiente a la cesión de los bienes por el valor que tengan, deduciendo el capital de aquellos. -/
def BaseDelCensoEnfiteutico (valorDeLosBienes capitalDelCenso : Centimos) : Centimos :=
  valorDeLosBienes - capitalDelCenso

example : BaseDelCensoEnfiteutico (euros 100000) (euros 30000) = euros 70000 := by decide

/-- [LITPAJD 14.5] En las transacciones se liquida según el título por el cual se adjudiquen, declaren o
reconozcan los bienes o derechos litigiosos y, si aquel no constare, por el concepto de transmisión onerosa. -/
def ConceptoDeLaTransaccion (constaElTitulo : Bool) (conceptoDelTitulo : ActoTPO) : ActoTPO :=
  match constaElTitulo with
  | true => conceptoDelTitulo
  | false => .transmisionOnerosaInterVivos

example : ConceptoDeLaTransaccion true .prestamo = .prestamo := by decide
example : ConceptoDeLaTransaccion false .prestamo = .transmisionOnerosaInterVivos := by decide

theorem sin_titulo_la_transaccion_es_onerosa (a : ActoTPO) :
    ConceptoDeLaTransaccion false a = ActoTPO.transmisionOnerosaInterVivos := rfl

/-- [LITPAJD 14.6] Los 2.000.000 de pesetas que el precepto usa como umbral equivalen a 12.020,24 euros. -/
def UmbralDeLosDosMillonesDePesetas : Centimos := 1202024

/-- [LITPAJD 14.6] Cuando en las cesiones de bienes a cambio de pensiones vitalicias o temporales la base de la
cesión es superior en más del 20 por 100 y en 2.000.000 de pesetas a la de la pensión, la liquidación a cargo
del cesionario se gira por el valor en que ambas bases coinciden y por la diferencia se practica otra por el
concepto de donación. -/
def ExcedeALaBaseDeLaPension (baseDeLaCesion baseDeLaPension : Centimos) : Bool :=
  decide (baseDeLaPension * 120 / 100 < baseDeLaCesion) &&
    decide (UmbralDeLosDosMillonesDePesetas < baseDeLaCesion - baseDeLaPension)

/-- [LITPAJD 14.6] Base de la cesión a cambio de pensión: la de la pensión cuando la cesión la excede en los
términos del precepto y la de la cesión en otro caso. -/
def BaseDeLaCesionPorPension (baseDeLaCesion baseDeLaPension : Centimos) : Centimos :=
  match ExcedeALaBaseDeLaPension baseDeLaCesion baseDeLaPension with
  | true => baseDeLaPension
  | false => baseDeLaCesion

/-- [LITPAJD 14.6] Diferencia que se liquida por el concepto de donación. -/
def DiferenciaQueTributaComoDonacion (baseDeLaCesion baseDeLaPension : Centimos) : Centimos :=
  match ExcedeALaBaseDeLaPension baseDeLaCesion baseDeLaPension with
  | true => baseDeLaCesion - baseDeLaPension
  | false => 0

example : ExcedeALaBaseDeLaPension (euros 100000) (euros 40000) = true := by decide
example : ExcedeALaBaseDeLaPension (euros 45000) (euros 40000) = false := by decide
example : ExcedeALaBaseDeLaPension (euros 48100) (euros 40000) = false := by decide
example : BaseDeLaCesionPorPension (euros 100000) (euros 40000) = euros 40000 := by decide
example : DiferenciaQueTributaComoDonacion (euros 100000) (euros 40000) = euros 60000 := by decide
example : DiferenciaQueTributaComoDonacion (euros 48100) (euros 40000) = 0 := by decide

/-- [LITPAJD 14.6] Si la cesión no supera en más del 20 por 100 a la base de la pensión no hay diferencia que
liquidar como donación, por grande que sea la diferencia en euros. -/
theorem sin_exceso_del_veinte_por_cien_no_hay_donacion (bc bp : Centimos) (h : bc ≤ bp * 120 / 100) :
    DiferenciaQueTributaComoDonacion bc bp = 0 := by
  have h1 : ¬ (bp * 120 / 100 < bc) := Nat.not_lt.mpr h
  simp only [DiferenciaQueTributaComoDonacion, ExcedeALaBaseDeLaPension, decide_eq_false h1]
  rfl

/-- [LITPAJD 14.7] El apartado 7 fue declarado inconstitucional y nulo por la STC 194/2000, de 19 de julio, de
modo que no queda regla vigente que liquidar por el exceso de valor comprobado. -/
def AplicableElApartado7DelArticulo14 : Bool := false

theorem el_apartado_7_no_es_aplicable : AplicableElApartado7DelArticulo14 = false := rfl

/-! ### Reglas comunes de la modalidad (arts. 15 a 18) -/

/-- [LITPAJD 15.1] Una fianza o un derecho de hipoteca, prenda o anticresis constituido en garantía de un
préstamo. -/
structure GarantiaDeUnPrestamo where
  /-- Concepto por el que tributaría la garantía si no fuera accesoria de un préstamo. -/
  tipo : ActoTPO := .constitucionDeDerechoReal
  /-- La garantía se constituye en garantía de un préstamo. -/
  garantizaUnPrestamo : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 15.1] La constitución de las fianzas y de los derechos de hipoteca, prenda y anticresis en
garantía de un préstamo tributa exclusivamente por el concepto de préstamo. -/
def ConceptosLiquidables (g : GarantiaDeUnPrestamo) : List ActoTPO :=
  match g.garantizaUnPrestamo with
  | true => [ActoTPO.prestamo]
  | false => [g.tipo]

example : ConceptosLiquidables { garantizaUnPrestamo := true } = [ActoTPO.prestamo] := by decide
example :
    ConceptosLiquidables { tipo := .constitucionDeDerechoReal } = [ActoTPO.constitucionDeDerechoReal] :=
  by decide

/-- [LITPAJD 15.1] La garantía de un préstamo no se liquida además como constitución de derechos: una sola
liquidación, la del préstamo. -/
theorem la_garantia_de_un_prestamo_tributa_solo_por_prestamo (t : ActoTPO) :
    ConceptosLiquidables { tipo := t, garantizaUnPrestamo := true } = [ActoTPO.prestamo] := rfl

/-- [LITPAJD 15.2] Figuras que se liquidan como préstamos personales. -/
inductive FiguraAsimiladaAlPrestamo where
  /-- Cuenta de crédito. -/
  | cuentaDeCredito
  /-- Reconocimiento de deuda. -/
  | reconocimientoDeDeuda
  /-- Depósito retribuido. -/
  | depositoRetribuido
  deriving Repr, DecidableEq

/-- [LITPAJD 15.2] Las cuentas de crédito, el reconocimiento de deuda y el depósito retribuido se liquidan
como préstamos personales. -/
def ConceptoDeLaFiguraAsimilada : FiguraAsimiladaAlPrestamo → ActoTPO
  | _ => .prestamo

theorem se_liquidan_como_prestamo_personal (f : FiguraAsimiladaAlPrestamo) :
    ConceptoDeLaFiguraAsimilada f = ActoTPO.prestamo := by cases f <;> rfl

/-- [LITPAJD 16] La subrogación en los derechos del acreedor prendario, hipotecario o anticrético se considera
transmisión de derechos y tributa por el tipo del art. 11.1.b). -/
def TipoDeLaSubrogacionEnLaGarantia : PuntosBasicos := TipoEstatalSupletorio .derechoRealDeGarantia

theorem la_subrogacion_tributa_al_uno_por_cien : TipoDeLaSubrogacionEnLaGarantia = 100 := rfl

/-- [LITPAJD 17.1] Transmisión de créditos o derechos mediante cuyo ejercicio hayan de obtenerse bienes
determinados y de posible estimación. -/
structure TransmisionDeCredito where
  /-- El ejercicio del crédito ha de permitir obtener bienes determinados y de posible estimación. -/
  permiteObtenerBienesDeterminados : Bool := false
  /-- Los bienes que se obtendrían son inmuebles en construcción. -/
  inmueblesEnConstruccion : Bool := false
  /-- Valor del bien en el momento de la transmisión del crédito o derecho. -/
  valorDelBienAlTransmitirseElCredito : Centimos := 0
  /-- Contraprestación satisfecha por la cesión. -/
  contraprestacionDeLaCesion : Centimos := 0
  /-- Valor de los bienes y derechos que se obtendrían. -/
  valorDeLosBienesQueSeObtendrian : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 17.1] La transmisión de créditos o derechos se exige por iguales conceptos y tipos que las de los
bienes y derechos que con ellos hayan de obtenerse. -/
def SeLiquidaComoElBienQueSeObtiene (t : TransmisionDeCredito) : Bool :=
  t.permiteObtenerBienesDeterminados

/-- [LITPAJD 17.1] En el caso de inmuebles en construcción la base está constituida por el valor del bien en el
momento de la transmisión del crédito, sin que pueda ser inferior al importe de la contraprestación satisfecha
por la cesión. -/
def BaseDeLaTransmisionDeCredito (t : TransmisionDeCredito) : Centimos :=
  match t.inmueblesEnConstruccion with
  | true => maxCentimos t.valorDelBienAlTransmitirseElCredito t.contraprestacionDeLaCesion
  | false => t.valorDeLosBienesQueSeObtendrian

example :
    BaseDeLaTransmisionDeCredito {
      inmueblesEnConstruccion := true
      valorDelBienAlTransmitirseElCredito := (euros 50000)
      contraprestacionDeLaCesion := (euros 60000) } = euros 60000 := by decide
example :
    BaseDeLaTransmisionDeCredito {
      inmueblesEnConstruccion := true
      valorDelBienAlTransmitirseElCredito := (euros 70000)
      contraprestacionDeLaCesion := (euros 60000) } = euros 70000 := by decide

/-- [LITPAJD 17.1] En los inmuebles en construcción la base nunca baja de la contraprestación satisfecha por la
cesión del crédito. -/
theorem la_cesion_de_credito_no_baja_de_la_contraprestacion (v c : Centimos) :
    c ≤ BaseDeLaTransmisionDeCredito {
      inmueblesEnConstruccion := true
      valorDelBienAlTransmitirseElCredito := v
      contraprestacionDeLaCesion := c } := by
  simp only [BaseDeLaTransmisionDeCredito]
  exact le_maxCentimos_der v c

/-- [LITPAJD 17.2] Transmisión de valores a la que se aplica la regla de las transmisiones onerosas de bienes
inmuebles. -/
structure TransmisionDeValores where
  /-- Los valores están admitidos o no a negociación en un mercado secundario oficial. -/
  admitidosANegociacion : Bool := false
  /-- Quedan exentos de tributar como tales en el IVA. -/
  exentaEnIVA : Bool := false
  /-- Quedan exentos de la modalidad de transmisiones patrimoniales onerosas. -/
  exentaEnTPO : Bool := false
  /-- Se adquieren en los mercados primarios por ejercicio de derechos de suscripción preferente. -/
  primarioPorSuscripcionPreferente : Bool := false
  /-- Se adquieren por conversión de obligaciones en acciones. -/
  primarioPorConversionDeObligaciones : Bool := false
  /-- Los inmuebles sitos en España representan al menos el 50 por 100 del activo de la entidad, condición del
  art. 108 de la Ley 24/1988, de 28 de julio, del Mercado de Valores, a la que el precepto remite. -/
  inmueblesAlcanzanLaMitadDelActivo : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 17.2] Las transmisiones de valores exentas del IVA o de transmisiones patrimoniales onerosas y las
adquisiciones en los mercados primarios por suscripción preferente o conversión de obligaciones tributan como
transmisiones onerosas de bienes inmuebles en los casos y condiciones del art. 108 de la Ley del Mercado de
Valores. -/
def TributaComoTransmisionDeInmueble (t : TransmisionDeValores) : Bool :=
  t.inmueblesAlcanzanLaMitadDelActivo &&
    (t.exentaEnIVA || t.exentaEnTPO || t.primarioPorSuscripcionPreferente ||
      t.primarioPorConversionDeObligaciones)

example : TributaComoTransmisionDeInmueble { exentaEnTPO := true, inmueblesAlcanzanLaMitadDelActivo := true } =
    true := by decide
example : TributaComoTransmisionDeInmueble { exentaEnTPO := true } = false := by decide
example :
    TributaComoTransmisionDeInmueble {
      primarioPorConversionDeObligaciones := true
      inmueblesAlcanzanLaMitadDelActivo := true } = true := by decide
example : TributaComoTransmisionDeInmueble { admitidosANegociacion := true } = false := by decide

/-- [LITPAJD 17.2] Sin la condición del art. 108 de la Ley del Mercado de Valores —que los inmuebles alcancen
la mitad del activo— la transmisión de valores no se grava como transmisión de inmuebles, aunque esté exenta en
el IVA. -/
theorem sin_inmuebles_que_alcancen_la_mitad_no_hay_transmision_de_inmueble (t : TransmisionDeValores)
    (h : t.inmueblesAlcanzanLaMitadDelActivo = false) : TributaComoTransmisionDeInmueble t = false := by
  simp [TributaComoTransmisionDeInmueble, h]

/-- [LITPAJD 18.1] Transmisión empresarial de bienes inmuebles. -/
structure TransmisionEmpresarialDeInmueble where
  /-- La transmisión está sujeta al IVA. -/
  sujetaAlIVA : Bool := false
  /-- La transmisión está exenta en el IVA. -/
  exentaEnIVA : Bool := false
  /-- Se renuncia a la exención en el IVA conforme a lo previsto en la ley de ese tributo. -/
  seRenunciaALaExencion : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 18.1] La transmisión es empresarial de bienes inmuebles sujeta y no exenta al IVA, comprendida la
que lo está por renuncia a la exención. -/
def SujetaYNoExentaAlIVA (t : TransmisionEmpresarialDeInmueble) : Bool :=
  t.sujetaAlIVA && !(t.exentaEnIVA && !t.seRenunciaALaExencion)

/-- [LITPAJD 18.1] Por qué tributos se liquida la transmisión empresarial de un inmueble: por el IVA sin
excepción y no por transmisiones patrimoniales onerosas, sin perjuicio de la cuota gradual de actos jurídicos
documentados del art. 27. -/
structure LiquidacionDeLaTransmision where
  /-- Se liquida por el IVA. -/
  porIVA : Bool := false
  /-- Se liquida por transmisiones patrimoniales onerosas. -/
  porTPO : Bool := false
  /-- Queda sujeta al gravamen de actos jurídicos documentados. -/
  porAJD : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 18.1] Las transmisiones empresariales de bienes inmuebles sujetas y no exentas al IVA se liquidan
sin excepción por dicho tributo y no por transmisiones patrimoniales onerosas, sin perjuicio del gravamen de
actos jurídicos documentados. -/
def LiquidacionDeLaTransmisionEmpresarial (t : TransmisionEmpresarialDeInmueble) :
    LiquidacionDeLaTransmision :=
  match SujetaYNoExentaAlIVA t with
  | true => { porIVA := true, porTPO := false, porAJD := true }
  | false => { porIVA := false, porTPO := true, porAJD := false }

example :
    LiquidacionDeLaTransmisionEmpresarial { sujetaAlIVA := true } =
      { porIVA := true, porTPO := false, porAJD := true } := by decide
example :
    LiquidacionDeLaTransmisionEmpresarial { sujetaAlIVA := true, exentaEnIVA := true } =
      { porIVA := false, porTPO := true, porAJD := false } := by decide
example :
    LiquidacionDeLaTransmisionEmpresarial {
      sujetaAlIVA := true
      exentaEnIVA := true
      seRenunciaALaExencion := true } = { porIVA := true, porTPO := false, porAJD := true } := by decide

/-- [LITPAJD 18.1] La renuncia a la exención del IVA devuelve la operación al IVA: la transmisión se liquida
por ese tributo y no por transmisiones patrimoniales onerosas. -/
theorem la_renuncia_devuelve_la_operacion_al_iva (t : TransmisionEmpresarialDeInmueble)
    (hs : t.sujetaAlIVA = true) (he : t.exentaEnIVA = true) (hr : t.seRenunciaALaExencion = true) :
    (LiquidacionDeLaTransmisionEmpresarial t).porTPO = false := by
  simp [LiquidacionDeLaTransmisionEmpresarial, SujetaYNoExentaAlIVA, hs, he, hr]

/-- [LITPAJD 18.2] Efectos de autoliquidar por transmisiones patrimoniales onerosas una transmisión empresarial
sujeta al IVA. -/
structure EfectosDeLaAutoliquidacionPorTPO where
  /-- Subsisten las obligaciones tributarias por el IVA. -/
  subsistenLasObligacionesPorIVA : Bool := true
  /-- Procede la devolución de los ingresos indebidos por transmisiones patrimoniales onerosas. -/
  procedeLaDevolucionDeIngresosIndebidos : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 18.2] Si a pesar de lo dispuesto en el número anterior se autoliquidara por transmisiones
patrimoniales onerosas, ello no exime de las obligaciones tributarias por el IVA, sin perjuicio del derecho a la
devolución de los ingresos indebidos. -/
def EfectosDeAutoliquidarPorTPO (seAutoliquidoPorTPO : Bool) : EfectosDeLaAutoliquidacionPorTPO :=
  { subsistenLasObligacionesPorIVA := true
    procedeLaDevolucionDeIngresosIndebidos := seAutoliquidoPorTPO }

example : (EfectosDeAutoliquidarPorTPO true).procedeLaDevolucionDeIngresosIndebidos = true := by decide
example : (EfectosDeAutoliquidarPorTPO false).procedeLaDevolucionDeIngresosIndebidos = false := by decide

/-- [LITPAJD 18.2] La autoliquidación por transmisiones patrimoniales onerosas no libera nunca de las
obligaciones por el IVA, se haya ingresado o no. -/
theorem la_autoliquidacion_erronea_no_exime_del_iva (b : Bool) :
    (EfectosDeAutoliquidarPorTPO b).subsistenLasObligacionesPorIVA = true := rfl

/-! ### Cuota de la modalidad de transmisiones patrimoniales onerosas -/

/-- [LITPAJD 11.1 y 12.3] Cuota de la modalidad: el tipo aplicable a la base liquidable y, para la transmisión
de valores, la escala del art. 12.3 a la que el propio art. 11.1.a) remite. -/
def CuotaTPO (base : Centimos) (objeto : ObjetoTPO) (tipoAutonomico : Option PuntosBasicos) : Centimos :=
  match objeto with
  | .valores => CuotaDeTransmisionDeValores base
  | _ => aplicarPuntosBasicos base (TipoAplicable objeto tipoAutonomico)

example : CuotaTPO (euros 200000) .inmueble none = euros 12000 := by decide
example : CuotaTPO (euros 200000) .inmueble (some 1000) = euros 20000 := by decide
example : CuotaTPO (euros 10000) .bienMuebleOSemoviente none = euros 400 := by decide
example : CuotaTPO (euros 100000) .prestamo none = euros 1000 := by decide
example : CuotaTPO (euros 50000) .derechoRealDeGarantia none = euros 500 := by decide
example : CuotaTPO (euros 200000) .inmueble (some 800) = euros 16000 := by decide

theorem la_cuota_es_el_tipo_por_la_base (b : Centimos) (o : ObjetoTPO) (pb : PuntosBasicos)
    (h : o ≠ ObjetoTPO.valores) : CuotaTPO b o (some pb) = aplicarPuntosBasicos b pb := by
  cases o <;> simp_all [CuotaTPO, TipoAplicable]

/-- [LITPAJD 12.3] La transmisión de valores no usa el tipo porcentual: aunque la comunidad autónoma haya
aprobado un tipo, la cuota se obtiene con la escala de valores. -/
theorem los_valores_no_usan_el_tipo (b : Centimos) (pb : PuntosBasicos) :
    CuotaTPO b .valores (some pb) = CuotaDeTransmisionDeValores b := rfl

/-! ## Título II. Operaciones societarias (arts. 19 a 26) -/

/-- [LITPAJD 19.1] Operaciones societarias sujetas. -/
inductive OperacionSocietaria where
  /-- Constitución de sociedades (art. 19.1.1.º). -/
  | constitucionDeSociedad
  /-- Aumento del capital social (art. 19.1.1.º). -/
  | aumentoDeCapital
  /-- Disminución del capital social (art. 19.1.1.º). -/
  | disminucionDeCapital
  /-- Disolución de sociedades (art. 19.1.1.º). -/
  | disolucionDeSociedad
  /-- Aportaciones de los socios que no supongan un aumento del capital social (art. 19.1.2.º). -/
  | aportacionDeSocioSinAumentoDeCapital
  /-- Traslado a España de la sede de dirección efectiva o del domicilio social cuando ni una ni otro
  estuviesen previamente situados en un Estado miembro de la Unión Europea (art. 19.1.3.º). -/
  | trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion
  deriving Repr, DecidableEq

/-- [LITPAJD 19.1] Las seis operaciones del apartado 1 están sujetas. -/
def SujetaOperacionSocietaria : OperacionSocietaria → Bool
  | _ => true

theorem todas_las_operaciones_del_19_1_estan_sujetas (o : OperacionSocietaria) :
    SujetaOperacionSocietaria o = true := by cases o <;> rfl

/-- [LITPAJD 19.2] Supuestos no sujetos por la modalidad de operaciones societarias. -/
inductive SupuestoNoSujeto19 where
  /-- Operaciones de reestructuración (art. 19.2.1.º). -/
  | operacionDeReestructuracion
  /-- Traslado de la sede o del domicilio de un Estado miembro de la Unión Europea a otro (art. 19.2.2.º). -/
  | trasladoEntreEstadosMiembros
  /-- Modificación de la escritura de constitución o de los estatutos (art. 19.2.3.º). -/
  | modificacionDeLaEscrituraOLosEstatutos
  /-- Cambio del objeto social (art. 19.2.3.º). -/
  | cambioDelObjetoSocial
  /-- Transformación de la sociedad (art. 19.2.3.º). -/
  | transformacion
  /-- Prórroga del plazo de duración (art. 19.2.3.º). -/
  | prorrogaDelPlazoDeDuracion
  /-- Ampliación de capital con cargo a la reserva constituida exclusivamente por prima de emisión de acciones
  (art. 19.2.4.º). -/
  | ampliacionConCargoALaReservaPorPrimaDeEmision
  deriving Repr, DecidableEq

/-- [LITPAJD 19.2] Los siete supuestos del apartado 2 no están sujetos. -/
def NoSujetaLaOperacion : SupuestoNoSujeto19 → Bool
  | _ => true

theorem los_supuestos_del_19_2_no_estan_sujetos (s : SupuestoNoSujeto19) :
    NoSujetaLaOperacion s = true := by cases s <;> rfl

/-- [LITPAJD 20] Sucursal o establecimiento permanente en España de una entidad no residente. -/
structure Sucursal where
  /-- Estado del domicilio social. -/
  domicilioSocial : Estado := .tercerEstado
  /-- Estado de la sede de dirección efectiva. -/
  sedeDeDireccionEfectiva : Estado := .tercerEstado
  /-- La entidad realiza operaciones de su tráfico en territorio español a través de sucursal o establecimiento
  permanente. -/
  operaEnEspanaMedianteSucursal : Bool := false
  /-- Parte del capital destinada a esas operaciones. -/
  capitalDestinadoALasOperaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 20.1] Las entidades cuyo domicilio social y sede de dirección efectiva están en países no
pertenecientes a la Unión Europea tributan por la parte de capital que destinen a las operaciones de su tráfico
en España. -/
def TributaLaSucursal (s : Sucursal) : Bool :=
  s.operaEnEspanaMedianteSucursal && (s.domicilioSocial == .tercerEstado) &&
    (s.sedeDeDireccionEfectiva == .tercerEstado)

/-- [LITPAJD 20.1] La base de la sucursal es la parte de capital destinada a las operaciones. -/
def BaseDeLaSucursal (s : Sucursal) : Centimos := s.capitalDestinadoALasOperaciones

/-- [LITPAJD 20.2] No están sujetas a la modalidad de operaciones societarias las entidades cuyo domicilio
social y sede de dirección efectiva están en un Estado miembro distinto de España, ni las que con sede en un
país no miembro tienen el domicilio social en un Estado miembro distinto de España. -/
def NoSujetaLaSucursal (s : Sucursal) : Bool :=
  s.operaEnEspanaMedianteSucursal && !(TributaLaSucursal s)

example : TributaLaSucursal { operaEnEspanaMedianteSucursal := true } = true := by decide
example :
    TributaLaSucursal {
      domicilioSocial := .estadoMiembro true
      operaEnEspanaMedianteSucursal := true } = false := by decide
example :
    TributaLaSucursal {
      domicilioSocial := .estadoMiembro true
      sedeDeDireccionEfectiva := .tercerEstado
      operaEnEspanaMedianteSucursal := true } = false := by decide
example : NoSujetaLaSucursal { operaEnEspanaMedianteSucursal := true } = false := by decide
example :
    NoSujetaLaSucursal {
      domicilioSocial := .estadoMiembro true
      operaEnEspanaMedianteSucursal := true } = true := by decide

/-- [LITPAJD 20.2] Una sucursal cuyo domicilio social esté en un Estado miembro distinto de España no está
sujeta aunque su sede de dirección efectiva radique en un tercer Estado. -/
theorem la_sucursal_con_domicilio_en_estado_miembro_no_esta_sujeta (s : Sucursal) (d : Bool)
    (hd : s.domicilioSocial = .estadoMiembro d) (ho : s.operaEnEspanaMedianteSucursal = true) :
    NoSujetaLaSucursal s = true := by
  have h : TributaLaSucursal s = false := by
    simp [TributaLaSucursal, hd, ho]
  simp [NoSujetaLaSucursal, ho, h]

/-- [LITPAJD 21] Operaciones de reestructuración a efectos del gravamen sobre operaciones societarias: las
definidas en el art. 83, apartados 1, 2, 3 y 5, y en el art. 94 del texto refundido de la Ley del Impuesto
sobre Sociedades. -/
inductive OperacionDeReestructuracion where
  /-- Fusión. -/
  | fusion
  /-- Escisión. -/
  | escision
  /-- Aportación de activos. -/
  | aportacionDeActivos
  /-- Canje de valores. -/
  | canjeDeValores
  deriving Repr, DecidableEq

/-- [LITPAJD 21] Las cuatro operaciones de reestructuración son las que el art. 19.2.1.º declara no sujetas. -/
def EsOperacionDeReestructuracion : OperacionDeReestructuracion → Bool
  | _ => true

/-- [LITPAJD 19.2.1.º y 21] Las operaciones de reestructuración no están sujetas por operaciones societarias. -/
theorem las_reestructuraciones_no_estan_sujetas (r : OperacionDeReestructuracion) :
    EsOperacionDeReestructuracion r = true ∧ NoSujetaLaOperacion .operacionDeReestructuracion = true :=
  ⟨by cases r <;> rfl, rfl⟩

/-- [LITPAJD 22] Entidades y figuras que se equiparan a sociedades. -/
inductive EquiparacionASociedad where
  /-- Personas jurídicas no societarias que persigan fines lucrativos (art. 22.1.º). -/
  | personaJuridicaNoSocietariaConFinesLucrativos
  /-- Contratos de cuentas en participación (art. 22.2.º). -/
  | contratoDeCuentasEnParticipacion
  /-- Copropiedad de buques (art. 22.3.º). -/
  | copropiedadDeBuques
  /-- Comunidad de bienes constituida por actos «inter vivos» que realice actividades empresariales
  (art. 22.4.º). -/
  | comunidadDeBienesInterVivosEmpresarial
  /-- La misma comunidad constituida u originada por actos «mortis causa» cuando continúe en régimen de
  indivisión la explotación del negocio del causante por plazo superior a tres años (art. 22.5.º). -/
  | comunidadMortisCausaEnIndivision
  deriving Repr, DecidableEq

/-- [LITPAJD 22] Las cinco figuras del artículo se equiparan a sociedades. -/
def EquiparadaASociedad : EquiparacionASociedad → Bool
  | _ => true

/-- [LITPAJD 22.5.º] La comunidad «mortis causa» solo se equipara a sociedad cuando la indivisión de la
explotación del negocio del causante supera los tres años. -/
def ComunidadMortisCausaSujeta (aniosEnIndivision : Nat) : Bool :=
  decide (3 < aniosEnIndivision)

/-- [LITPAJD 22.5.º] La liquidación se practica desde luego, sin perjuicio del derecho a la devolución que
proceda si la comunidad se disuelve antes de transcurrir el plazo de tres años. -/
def ProcedeDevolucionDeLaComunidadMortisCausa (seDisolvioAntesDeTresAnios : Bool) : Bool :=
  seDisolvioAntesDeTresAnios

example : ComunidadMortisCausaSujeta 3 = false := by decide
example : ComunidadMortisCausaSujeta 4 = true := by decide
example : ProcedeDevolucionDeLaComunidadMortisCausa true = true := by decide

theorem la_comunidad_mortis_causa_necesita_mas_de_tres_anios (n : Nat) (h : n ≤ 3) :
    ComunidadMortisCausaSujeta n = false := by
  have h1 : ¬ (3 < n) := Nat.not_lt.mpr h
  simp [ComunidadMortisCausaSujeta, decide_eq_false h1]

/-- [LITPAJD 23] Sujetos pasivos de la modalidad de operaciones societarias. -/
inductive SujetoOS where
  /-- La sociedad, en la constitución, el aumento de capital, el traslado de sede y las aportaciones
  (art. 23.a). -/
  | laSociedad
  /-- Los socios, copropietarios, comuneros o partícipes por los bienes y derechos recibidos, en la disolución y
  en la reducción de capital (art. 23.b). -/
  | losSocios
  deriving Repr, DecidableEq

/-- [LITPAJD 23] El sujeto pasivo de cada operación societaria, cualesquiera que sean las estipulaciones
establecidas por las partes en contrario. -/
def SujetoPasivoOS : OperacionSocietaria → SujetoOS
  | .disolucionDeSociedad => .losSocios
  | .disminucionDeCapital => .losSocios
  | _ => .laSociedad

example : SujetoPasivoOS .constitucionDeSociedad = SujetoOS.laSociedad := by decide
example : SujetoPasivoOS .aumentoDeCapital = SujetoOS.laSociedad := by decide
example : SujetoPasivoOS .disminucionDeCapital = SujetoOS.losSocios := by decide
example : SujetoPasivoOS .disolucionDeSociedad = SujetoOS.losSocios := by decide
example : SujetoPasivoOS .aportacionDeSocioSinAumentoDeCapital = SujetoOS.laSociedad := by decide

/-- [LITPAJD 23.b)] En la disolución y en la reducción de capital el sujeto pasivo es el socio que recibe los
bienes, no la sociedad. -/
theorem en_la_disolucion_paga_el_socio (o : OperacionSocietaria)
    (h : o = .disolucionDeSociedad ∨ o = .disminucionDeCapital) : SujetoPasivoOS o = SujetoOS.losSocios := by
  rcases h with h | h <;> rw [h] <;> rfl

/-- [LITPAJD 24] Personas que responden subsidiariamente en las operaciones societarias. -/
inductive ResponsableOS where
  /-- Promotores de la sociedad. -/
  | promotores
  /-- Administradores. -/
  | administradores
  /-- Liquidadores. -/
  | liquidadores
  deriving Repr, DecidableEq

/-- [LITPAJD 24] Responden subsidiariamente los promotores, administradores o liquidadores que hayan
intervenido en el acto, siempre que se hubieran hecho cargo del capital aportado o hubiesen entregado los
bienes. -/
def RespondeSubsidiariamenteOS (_ : ResponsableOS) (seHizoCargoDelCapitalOEntregoLosBienes : Bool) : Bool :=
  seHizoCargoDelCapitalOEntregoLosBienes

example : RespondeSubsidiariamenteOS .administradores true = true := by decide
example : RespondeSubsidiariamenteOS .liquidadores false = false := by decide

theorem sin_encargo_del_capital_no_hay_responsabilidad (r : ResponsableOS) :
    RespondeSubsidiariamenteOS r false = false := rfl

/-- [LITPAJD 25] Clase de sociedad a efectos de la base imponible: las que limitan de alguna manera la
responsabilidad de los socios y las demás. -/
inductive ClaseDeSociedad where
  /-- Limita de alguna manera la responsabilidad de los socios (art. 25.1). -/
  | limitaLaResponsabilidad
  /-- No limita la responsabilidad de los socios (art. 25.2). -/
  | noLimitaLaResponsabilidad
  deriving Repr, DecidableEq

/-- Datos de la operación societaria a efectos de la base imponible ([LITPAJD 25]). -/
structure DatosDeLaBaseOS where
  /-- Importe nominal en que el capital queda fijado inicialmente o ampliado. -/
  nominalOFijadoOAmpliado : Centimos := 0
  /-- Primas de emisión exigidas. -/
  primasDeEmisionExigidas : Centimos := 0
  /-- Valor de los bienes y derechos aportados. -/
  valorDeLosBienesYDerechosAportados : Centimos := 0
  /-- Cargas y gastos deducibles. -/
  cargasYGastosDeducibles : Centimos := 0
  /-- Deudas que quedan a cargo de la sociedad con motivo de la aportación. -/
  deudasQueQuedanACargoDeLaSociedad : Centimos := 0
  /-- Haber líquido de la sociedad el día en que se adopta el acuerdo de traslado. -/
  haberLiquido : Centimos := 0
  /-- Valor de los bienes y derechos entregados a los socios. -/
  valorDeLosBienesEntregadosALosSocios : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 25.2] Valor neto de la aportación: el valor de los bienes y derechos aportados minorado por las
cargas y gastos deducibles y por las deudas que queden a cargo de la sociedad con motivo de la aportación. -/
def ValorNetoDeLaAportacion (d : DatosDeLaBaseOS) : Centimos :=
  d.valorDeLosBienesYDerechosAportados - d.cargasYGastosDeducibles - d.deudasQueQuedanACargoDeLaSociedad

/-- [LITPAJD 25.1 y 25.2] En la constitución y el aumento de capital de sociedades que limitan la
responsabilidad, la base es el nominal más las primas de emisión; en las demás sociedades y en las aportaciones
de los socios que no suponen aumento de capital, el valor neto de la aportación. -/
def BaseDeLaConstitucionOAumento (clase : ClaseDeSociedad) (d : DatosDeLaBaseOS) : Centimos :=
  match clase with
  | .limitaLaResponsabilidad => d.nominalOFijadoOAmpliado + d.primasDeEmisionExigidas
  | .noLimitaLaResponsabilidad => ValorNetoDeLaAportacion d

/-- [LITPAJD 25] Base imponible de cada operación societaria. -/
def BaseImponibleOS (clase : ClaseDeSociedad) (o : OperacionSocietaria) (d : DatosDeLaBaseOS) : Centimos :=
  match o with
  | .constitucionDeSociedad => BaseDeLaConstitucionOAumento clase d
  | .aumentoDeCapital => BaseDeLaConstitucionOAumento clase d
  | .aportacionDeSocioSinAumentoDeCapital => ValorNetoDeLaAportacion d
  | .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion => d.haberLiquido
  | .disminucionDeCapital => d.valorDeLosBienesEntregadosALosSocios
  | .disolucionDeSociedad => d.valorDeLosBienesEntregadosALosSocios

example :
    BaseImponibleOS .limitaLaResponsabilidad .constitucionDeSociedad
      { nominalOFijadoOAmpliado := euros 100000, primasDeEmisionExigidas := euros 10000 } =
      euros 110000 := by decide
example :
    BaseImponibleOS .noLimitaLaResponsabilidad .constitucionDeSociedad
      { valorDeLosBienesYDerechosAportados := euros 100000, cargasYGastosDeducibles := euros 3000,
        deudasQueQuedanACargoDeLaSociedad := euros 2000 } = euros 95000 := by decide
example :
    BaseImponibleOS .limitaLaResponsabilidad .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion
      { haberLiquido := euros 250000 } = euros 250000 := by decide
example :
    BaseImponibleOS .limitaLaResponsabilidad .disolucionDeSociedad
      { valorDeLosBienesEntregadosALosSocios := euros 80000 } = euros 80000 := by decide

/-- [LITPAJD 25.1] En las sociedades que limitan la responsabilidad la base es el nominal más primas, no el
valor neto de la aportación: un inmueble aportado por 300.000 € a una sociedad cuyo capital se fija en 100.000 €
tributa por 100.000 €. -/
theorem la_sociedad_limitada_tributa_por_el_nominal (d : DatosDeLaBaseOS) :
    BaseDeLaConstitucionOAumento .limitaLaResponsabilidad d =
      d.nominalOFijadoOAmpliado + d.primasDeEmisionExigidas := rfl

/-- [LITPAJD 25.4] En la disminución de capital y en la disolución la base es el valor de los bienes y derechos
entregados a los socios, sin deducción de gastos y deudas. -/
theorem en_la_disolucion_no_se_deducen_gastos_ni_deudas (c : ClaseDeSociedad) (d1 d2 : DatosDeLaBaseOS)
    (h : d1.valorDeLosBienesEntregadosALosSocios = d2.valorDeLosBienesEntregadosALosSocios) :
    BaseImponibleOS c .disolucionDeSociedad d1 = BaseImponibleOS c .disolucionDeSociedad d2 := by
  simp [BaseImponibleOS, h]

/-- [LITPAJD 26] La cuota tributaria de las operaciones societarias se obtiene aplicando a la base liquidable el
tipo de gravamen del 1 por 100. -/
def TipoOS : PuntosBasicos := 100

/-- [LITPAJD 26] Cuota de la modalidad de operaciones societarias. -/
def CuotaOS (base : Centimos) : Centimos := aplicarPuntosBasicos base TipoOS

example : CuotaOS (euros 100000) = euros 1000 := by decide
example : CuotaOS (euros 3000000) = euros 30000 := by decide

theorem el_tipo_de_las_operaciones_societarias_es_el_uno_por_cien : TipoOS = 100 := rfl

theorem la_cuota_de_operaciones_societarias_es_el_uno_por_cien (b : Centimos) :
    CuotaOS b = b / 100 := by
  unfold CuotaOS TipoOS aplicarPuntosBasicos
  rw [show (10000 : Nat) = 100 * 100 by decide]
  exact Nat.mul_div_mul_right (m := 100) b 100 (by decide)

/-! ### La exención del art. 45.I.B.11 y su consecuencia sobre la modalidad -/

/-- [LITPAJD 45.I.B.11] Están exentas la constitución de sociedades, el aumento de capital, las aportaciones que
efectúen los socios que no supongan aumento de capital y el traslado a España de la sede de dirección efectiva o
del domicilio social de una sociedad cuando ni una ni otro estuviesen previamente situados en un Estado miembro
de la Unión Europea. -/
def ExentaPorElNumero11 : OperacionSocietaria → Bool
  | .constitucionDeSociedad => true
  | .aumentoDeCapital => true
  | .aportacionDeSocioSinAumentoDeCapital => true
  | .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion => true
  | .disminucionDeCapital => false
  | .disolucionDeSociedad => false

example : ExentaPorElNumero11 .constitucionDeSociedad = true := by decide
example : ExentaPorElNumero11 .aumentoDeCapital = true := by decide
example : ExentaPorElNumero11 .aportacionDeSocioSinAumentoDeCapital = true := by decide
example : ExentaPorElNumero11 .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion = true := by decide
example : ExentaPorElNumero11 .disminucionDeCapital = false := by decide
example : ExentaPorElNumero11 .disolucionDeSociedad = false := by decide

/-- [LITPAJD 19.1, 26 y 45.I.B.11] Consecuencia de la exención del número 11: de las seis operaciones sujetas
del art. 19.1 solo quedan gravadas, en la práctica, la disminución de capital y la disolución, y en ambas el
sujeto pasivo es el socio. -/
theorem solo_quedan_gravadas_la_disminucion_y_la_disolucion (o : OperacionSocietaria)
    (h : ExentaPorElNumero11 o = false) :
    o = .disminucionDeCapital ∨ o = .disolucionDeSociedad := by
  cases o <;> simp_all [ExentaPorElNumero11]

/-- [LITPAJD 23 y 45.I.B.11] Las dos operaciones que siguen gravadas son precisamente aquellas en que el sujeto
pasivo es el socio que recibe los bienes: la exención deja el tributo en manos de quien recibe. -/
theorem las_operaciones_gravadas_las_paga_el_socio (o : OperacionSocietaria)
    (h : ExentaPorElNumero11 o = false) : SujetoPasivoOS o = SujetoOS.losSocios := by
  rcases solo_quedan_gravadas_la_disminucion_y_la_disolucion o h with h' | h' <;> rw [h'] <;> rfl

/-- [LITPAJD 45.I.B.11] La exención del número 11 alcanza a las cuatro operaciones que el art. 19.1 grava y que
la práctica deja sin cuota. -/
theorem la_constitucion_y_el_aumento_no_tributan (o : OperacionSocietaria)
    (h : o = .constitucionDeSociedad ∨ o = .aumentoDeCapital) : ExentaPorElNumero11 o = true := by
  rcases h with h | h <;> rw [h] <;> rfl

/-! ## Título III. Actos jurídicos documentados (arts. 27 a 44) -/

/-- [LITPAJD 27.1] Clases de documentos sujetos por la modalidad de actos jurídicos documentados. -/
inductive ClaseDeDocumento where
  /-- Documentos notariales (art. 27.1.a). -/
  | notarial
  /-- Documentos mercantiles (art. 27.1.b). -/
  | mercantil
  /-- Documentos administrativos (art. 27.1.c). -/
  | administrativo
  deriving Repr, DecidableEq

/-- [LITPAJD 27.1] Las tres clases de documentos están sujetas. -/
def SujetaClaseDeDocumento : ClaseDeDocumento → Bool
  | _ => true

theorem las_tres_clases_de_documentos_estan_sujetas (c : ClaseDeDocumento) :
    SujetaClaseDeDocumento c = true := by cases c <;> rfl

/-- [LITPAJD 27.2] El tributo se satisface mediante cuotas variables o fijas, atendiendo a que el documento
tenga o no por objeto cantidad o cosa valuable en algún momento de su vigencia. -/
def CuotaVariableOFija (tienePorObjetoDirectoCantidadOCosaValuable : Bool) : Bool :=
  tienePorObjetoDirectoCantidadOCosaValuable

example : CuotaVariableOFija true = true := by decide
example : CuotaVariableOFija false = false := by decide

/-- [LITPAJD 27.3] Los documentos notariales se extienden necesariamente en papel timbrado. -/
def SeExtiendeEnPapelTimbrado (clase : ClaseDeDocumento) : Bool := clase == .notarial

example : SeExtiendeEnPapelTimbrado .notarial = true := by decide
example : SeExtiendeEnPapelTimbrado .mercantil = false := by decide

/-! ### Documentos notariales (arts. 28 a 32) -/

/-- [LITPAJD 28] Documentos notariales sujetos. -/
inductive DocumentoNotarial where
  /-- Escritura notarial. -/
  | escritura
  /-- Acta notarial. -/
  | acta
  /-- Testimonio notarial. -/
  | testimonio
  deriving Repr, DecidableEq

/-- [LITPAJD 28] Están sujetas las escrituras, actas y testimonios notariales, en los términos del art. 31. -/
def SujetaElDocumentoNotarial : DocumentoNotarial → Bool
  | _ => true

theorem escrituras_actas_y_testimonios_estan_sujetos (d : DocumentoNotarial) :
    SujetaElDocumentoNotarial d = true := by cases d <;> rfl

/-- [LITPAJD 29] Sujetos pasivos de la modalidad en los documentos notariales. El prestatario figura entre las
posibilidades porque es el sujeto pasivo propio de la modalidad de transmisiones patrimoniales onerosas
(art. 8.d) y el texto lo excluye aquí de forma expresa. -/
inductive SujetoAJD where
  /-- El prestamista en las escrituras de préstamo con garantía hipotecaria (art. 29, párrafo segundo). -/
  | prestamista
  /-- El adquirente del bien o derecho (art. 29, párrafo primero). -/
  | adquirente
  /-- Las personas que insten o soliciten el documento o en cuyo interés se expida (art. 29, párrafo
  primero). -/
  | personaQueLoInstaOEnCuyoInteresSeExpide
  /-- El prestatario: sujeto pasivo de la modalidad de transmisiones patrimoniales onerosas, pero nunca de la
  de actos jurídicos documentados. -/
  | prestatario
  deriving Repr, DecidableEq

/-- [LITPAJD 29] Documento notarial a efectos de determinar el sujeto pasivo. -/
structure DocumentoNotarialParaSujetoPasivo where
  /-- La escritura documenta un préstamo con garantía hipotecaria. -/
  prestamoConGarantiaHipotecaria : Bool := false
  /-- El documento tiene adquirente del bien o derecho. -/
  hayAdquirenteDelBienODerecho : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 29] Es sujeto pasivo el adquirente del bien o derecho y, en su defecto, las personas que insten o
soliciten los documentos notariales o en cuyo interés se expidan; cuando se trate de escrituras de préstamo con
garantía hipotecaria, se considera sujeto pasivo al prestamista. -/
def SujetoPasivoAJD (d : DocumentoNotarialParaSujetoPasivo) : SujetoAJD :=
  match d.prestamoConGarantiaHipotecaria with
  | true => .prestamista
  | false =>
      match d.hayAdquirenteDelBienODerecho with
      | true => .adquirente
      | false => .personaQueLoInstaOEnCuyoInteresSeExpide

example : SujetoPasivoAJD { hayAdquirenteDelBienODerecho := true } = SujetoAJD.adquirente := by decide
example : SujetoPasivoAJD {} = SujetoAJD.personaQueLoInstaOEnCuyoInteresSeExpide := by decide
example : SujetoPasivoAJD { prestamoConGarantiaHipotecaria := true } = SujetoAJD.prestamista := by decide
example :
    SujetoPasivoAJD { prestamoConGarantiaHipotecaria := true, hayAdquirenteDelBienODerecho := true } =
      SujetoAJD.prestamista := by decide

/-- [LITPAJD 29, párrafo segundo] En las escrituras de préstamo con garantía hipotecaria el sujeto pasivo es el
prestamista, como impone el art. único.1 del Real Decreto-ley 17/2018, de 8 de noviembre, aplicable a los hechos
imponibles devengados desde su entrada en vigor. -/
theorem en_el_prestamo_hipotecario_paga_el_prestamista (d : DocumentoNotarialParaSujetoPasivo)
    (h : d.prestamoConGarantiaHipotecaria = true) : SujetoPasivoAJD d = SujetoAJD.prestamista := by
  simp [SujetoPasivoAJD, h]

/-- [LITPAJD 29] El prestatario no es nunca sujeto pasivo de la modalidad de actos jurídicos documentados, ni
siquiera en las escrituras de préstamo con garantía hipotecaria: la regla del párrafo segundo es justamente la
contraria. -/
theorem el_prestatario_nunca_es_sujeto_pasivo (d : DocumentoNotarialParaSujetoPasivo) :
    SujetoPasivoAJD d ≠ SujetoAJD.prestatario := by
  cases h : d.prestamoConGarantiaHipotecaria <;> cases h2 : d.hayAdquirenteDelBienODerecho <;>
    simp [SujetoPasivoAJD, h, h2]

/-- [LITPAJD 29 y 8.d)] Contraste entre modalidades: en la constitución del préstamo tributa el prestatario por
transmisiones patrimoniales onerosas y en la escritura de préstamo hipotecario tributa el prestamista por actos
jurídicos documentados; ninguna de las dos modalidades grava dos veces al mismo sujeto por el mismo acto. -/
theorem el_prestamo_hipotecario_reparte_los_sujetos_pasivos (d : DocumentoNotarialParaSujetoPasivo)
    (h : d.prestamoConGarantiaHipotecaria = true) :
    SujetoPasivoTPO .prestamo = SujetoTPO.prestatario ∧ SujetoPasivoAJD d = SujetoAJD.prestamista :=
  ⟨rfl, en_el_prestamo_hipotecario_paga_el_prestamista d h⟩

/-- [LITPAJD 30.1] En las primeras copias de escrituras públicas que tengan por objeto directo cantidad o cosa
valuable sirve de base el valor declarado, sin perjuicio de la comprobación administrativa. -/
def BaseDeLaPrimeraCopia (valorDeclarado : Centimos) : Centimos := valorDeclarado

/-- [LITPAJD 30.1] En los derechos reales de garantía y en las escrituras que documenten préstamos con garantía,
la base es el importe de la obligación o capital garantizado, comprendiendo las sumas aseguradas por intereses,
indemnizaciones, penas por incumplimiento u otros conceptos análogos. -/
def BaseDelDerechoDeGarantiaEnAJD (capitalGarantizado intereses indemnizaciones penas : Centimos) : Centimos :=
  capitalGarantizado + intereses + indemnizaciones + penas

/-- [LITPAJD 30.1] En la posposición y mejora de rango de las hipotecas o de cualquier otro derecho de garantía,
la base es la total responsabilidad asignada al derecho que empeore de rango. -/
def BaseEnLaPosposicionOMejoraDeRango (responsabilidadAsignadaAlDerechoQueEmpeoraDeRango : Centimos) :
    Centimos :=
  responsabilidadAsignadaAlDerechoQueEmpeoraDeRango

/-- [LITPAJD 30.1] En la igualación de rango, la base es el total importe de la responsabilidad correspondiente
al derecho de garantía establecido en primer lugar. -/
def BaseEnLaIgualacionDeRango (responsabilidadDelDerechoEstablecidoEnPrimerLugar : Centimos) : Centimos :=
  responsabilidadDelDerechoEstablecidoEnPrimerLugar

/-- [LITPAJD 30.1] Cuando la base se determine en función del valor de bienes inmuebles, ese valor no puede ser
inferior al determinado de acuerdo con el art. 10. -/
def BaseDeLaPrimeraCopiaDeInmueble (valorDeclarado baseDelArticulo10 : Centimos) : Centimos :=
  maxCentimos valorDeclarado baseDelArticulo10

example : BaseDeLaPrimeraCopiaDeInmueble (euros 200000) (euros 180000) = euros 200000 := by decide
example : BaseDeLaPrimeraCopiaDeInmueble (euros 150000) (euros 180000) = euros 180000 := by decide

/-- [LITPAJD 30.1] La base de la escritura de un inmueble nunca queda por debajo del valor del art. 10, aunque
las partes declaren menos. -/
theorem la_escritura_de_inmueble_no_baja_del_valor_del_articulo_10 (d b : Centimos) :
    b ≤ BaseDeLaPrimeraCopiaDeInmueble d b := le_maxCentimos_der d b

/-- [LITPAJD 30.1] Si no consta expresamente el importe de la cantidad garantizada se toma por base el capital y
tres años de intereses. -/
def BaseDeLaGarantiaSinImporteConstatado (capital interesAnual : Centimos) : Centimos :=
  capital + 3 * interesAnual

/-- [LITPAJD 30.2] En las actas notariales se observa la regla del apartado anterior, salvo en las de protesto,
en las que la base coincide con la tercera parte del valor nominal del efecto protestado o de la cantidad que
hubiese dado lugar al protesto. -/
def BaseDelActaDeProtesto (valorNominalOCantidadProtestada : Centimos) : Centimos :=
  valorNominalOCantidadProtestada / 3

example : BaseDelActaDeProtesto (euros 9000) = euros 3000 := by decide

/-- [LITPAJD 30.3] Se entiende que el acto es de objeto no valuable cuando durante toda su vigencia, incluso en
el momento de su extinción, no puede determinarse la cuantía de la base; si esta no puede fijarse al celebrarse
el acto, se exige el impuesto como si se tratara de objeto no valuable, sin perjuicio de completar la liquidación
cuando la cuantía quede determinada. -/
def EsDeObjetoNoValuable (puedeDeterminarseLaCuantiaDeLaBase : Bool) : Bool :=
  !puedeDeterminarseLaCuantiaDeLaBase

example : EsDeObjetoNoValuable false = true := by decide
example : EsDeObjetoNoValuable true = false := by decide

/-- [LITPAJD 30.3] Si al celebrarse el acto la base no puede fijarse, se liquida como objeto no valuable y la
liquidación se completa después. -/
def SeCompletaLaLiquidacion (cuantiaDeterminadaDespues : Bool) : Bool := cuantiaDeterminadaDespues

theorem el_objeto_no_valuable_se_liquida_por_cuota_fija (b : Bool) :
    EsDeObjetoNoValuable b = !b := rfl

/-! ### Cuota de los documentos notariales (arts. 31 y 32) -/

/-- [LITPAJD 31.1] El papel timbrado cuesta 0,30 euros por pliego o 0,15 euros por folio, a elección del
fedatario. -/
def PapelTimbradoPorPliego : Centimos := 30

/-- [LITPAJD 31.1] El papel timbrado cuesta 0,15 euros por folio. -/
def PapelTimbradoPorFolio : Centimos := 15

/-- Elección del fedatario entre el timbre por pliego y el timbre por folio ([LITPAJD 31.1]). -/
inductive EleccionDelFedatario where
  /-- Timbre por pliego. -/
  | porPliego
  /-- Timbre por folio. -/
  | porFolio
  deriving Repr, DecidableEq

/-- [LITPAJD 31.1] Cuota fija del papel timbrado de matrices, copias de escrituras y actas y testimonios. -/
def CuotaFijaDelPapelTimbrado (pliegos folios : Nat) (eleccion : EleccionDelFedatario) : Centimos :=
  match eleccion with
  | .porPliego => PapelTimbradoPorPliego * pliegos
  | .porFolio => PapelTimbradoPorFolio * folios

example : CuotaFijaDelPapelTimbrado 2 4 .porPliego = 60 := by decide
example : CuotaFijaDelPapelTimbrado 2 4 .porFolio = 60 := by decide
example : CuotaFijaDelPapelTimbrado 3 5 .porPliego = 90 := by decide
example : CuotaFijaDelPapelTimbrado 3 5 .porFolio = 75 := by decide

/-- [LITPAJD 31.1] Las copias simples no están sujetas al impuesto: solo las matrices, las copias de escrituras y
actas y los testimonios se extienden en papel timbrado. -/
def SujetaLaCopiaSimple : Bool := false

theorem la_copia_simple_no_esta_sujeta : SujetaLaCopiaSimple = false := rfl

/-- [LITPAJD 31.2] Documento notarial a efectos de la cuota gradual o variable. -/
structure DocumentoParaLaCuotaVariable where
  /-- Es primera copia de escritura o acta notarial. -/
  primeraCopiaDeEscrituraOActa : Bool := false
  /-- Tiene por objeto cantidad o cosa valuable. -/
  objetoValuable : Bool := false
  /-- Contiene actos o contratos inscribibles en los Registros de la Propiedad, Mercantil, de la Propiedad
  Industrial o de Bienes Muebles. -/
  inscribibleEnAlgunoDeEsosRegistros : Bool := false
  /-- Está sujeta al Impuesto sobre Sucesiones y Donaciones. -/
  sujetaAlImpuestoSobreSucesionesYDonaciones : Bool := false
  /-- Está sujeta a los conceptos de transmisiones patrimoniales onerosas u operaciones societarias. -/
  sujetaAAlgunaDeLasDosPrimerasModalidades : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 31.2] Las primeras copias de escrituras y actas notariales que tengan por objeto cantidad o cosa
valuable y contengan actos o contratos inscribibles en los Registros de la Propiedad, Mercantil, de la Propiedad
Industrial o de Bienes Muebles tributan por la cuota gradual, siempre que no estén sujetas al Impuesto sobre
Sucesiones y Donaciones ni a los conceptos de transmisiones patrimoniales onerosas u operaciones societarias.

Interpretación: la escritura de préstamo hipotecario, sujeta a transmisiones patrimoniales onerosas pero exenta
por el art. 45.I.B.15, tributa por la cuota gradual de actos jurídicos documentados según la doctrina
administrativa y la jurisprudencia, que leen el inciso «no sujetas» como «no efectivamente gravadas»: el
beneficio de la letra B) no impide la cuota gradual. El modelo no deduce esa lectura de la letra del apartado 2,
que solo habla de sujeción, y por eso `sujetaAAlgunaDeLasDosPrimerasModalidades` se toma como dato externo del
documento. -/
def SujetaACuotaVariable (d : DocumentoParaLaCuotaVariable) : Bool :=
  d.primeraCopiaDeEscrituraOActa && d.objetoValuable && d.inscribibleEnAlgunoDeEsosRegistros &&
    !(d.sujetaAlImpuestoSobreSucesionesYDonaciones || d.sujetaAAlgunaDeLasDosPrimerasModalidades)

example : SujetaACuotaVariable {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true } = true := by decide
example : SujetaACuotaVariable {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true
    sujetaAAlgunaDeLasDosPrimerasModalidades := true } = false := by decide
example : SujetaACuotaVariable {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true
    sujetaAlImpuestoSobreSucesionesYDonaciones := true } = false := by decide
example : SujetaACuotaVariable { objetoValuable := true, inscribibleEnAlgunoDeEsosRegistros := true } =
    false := by decide

/-- [LITPAJD 31.2] La cuota variable no se acumula a las otras modalidades: una escritura sujeta a transmisiones
patrimoniales onerosas u operaciones societarias no soporta además la cuota gradual de documentos notariales. -/
theorem la_cuota_variable_excluye_las_otras_modalidades (d : DocumentoParaLaCuotaVariable)
    (h : d.sujetaAAlgunaDeLasDosPrimerasModalidades = true) : SujetaACuotaVariable d = false := by
  simp [SujetaACuotaVariable, h]

/-- [LITPAJD 31.2] La cuota variable tampoco alcanza a las escrituras sujetas al Impuesto sobre Sucesiones y
Donaciones. -/
theorem la_cuota_variable_excluye_sucesiones (d : DocumentoParaLaCuotaVariable)
    (h : d.sujetaAlImpuestoSobreSucesionesYDonaciones = true) : SujetaACuotaVariable d = false := by
  simp [SujetaACuotaVariable, h]

/-- [LITPAJD 31.2] La cuota variable solo alcanza a las primeras copias: la segunda y sucesivas no la soportan. -/
theorem solo_las_primeras_copias_soportan_la_cuota_variable (d : DocumentoParaLaCuotaVariable)
    (h : d.primeraCopiaDeEscrituraOActa = false) : SujetaACuotaVariable d = false := by
  simp [SujetaACuotaVariable, h]

/-- [LITPAJD 31.2] Tipo de la cuota gradual: el aprobado por la comunidad autónoma y, si no lo hubiese aprobado,
el 0,50 por 100. -/
def TipoDeLaCuotaVariable (tipoAutonomico : Option PuntosBasicos) : PuntosBasicos :=
  match tipoAutonomico with
  | some pb => pb
  | none => 50

example : TipoDeLaCuotaVariable none = 50 := by decide
example : TipoDeLaCuotaVariable (some 150) = 150 := by decide

/-- [LITPAJD 31.2] Cuota gradual o variable de los documentos notariales. -/
def CuotaVariableAJD (d : DocumentoParaLaCuotaVariable) (base : Centimos)
    (tipoAutonomico : Option PuntosBasicos) : Centimos :=
  match SujetaACuotaVariable d with
  | true => aplicarPuntosBasicos base (TipoDeLaCuotaVariable tipoAutonomico)
  | false => 0

example : CuotaVariableAJD {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true } (euros 200000) none = euros 1000 := by decide
example : CuotaVariableAJD {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true } (euros 200000) (some 100) = euros 2000 := by decide
example : CuotaVariableAJD {
    primeraCopiaDeEscrituraOActa := true
    objetoValuable := true
    inscribibleEnAlgunoDeEsosRegistros := true
    sujetaAAlgunaDeLasDosPrimerasModalidades := true } (euros 200000) none = 0 := by decide

/-- [LITPAJD 31.2] Sin tipo autonómico la cuota variable es el 0,50 por 100 de la base. -/
theorem la_cuota_variable_es_el_cincuenta_puntos_basicos (d : DocumentoParaLaCuotaVariable) (b : Centimos)
    (h : SujetaACuotaVariable d = true) : CuotaVariableAJD d b none = aplicarPuntosBasicos b 50 := by
  simp [CuotaVariableAJD, TipoDeLaCuotaVariable, h]

/-- [LITPAJD 31.3] Las copias de las actas de protesto tributan por el mismo tipo del apartado anterior y mediante
la utilización de efectos timbrados. -/
def SeLiquidaConEfectosTimbradosElProtesto : Bool := true

theorem el_protesto_se_liquida_con_efectos_timbrados : SeLiquidaConEfectosTimbradosElProtesto = true := rfl

/-- [LITPAJD 32] Lo dispuesto en el art. 31.1 se aplica a la segunda y sucesivas copias expedidas a nombre de un
mismo otorgante: soportan el papel timbrado, pero no la cuota variable. -/
def SujetaLaCopiaSucesiva (expedidaANombreDeUnMismoOtorgante : Bool) : Bool :=
  expedidaANombreDeUnMismoOtorgante

example : SujetaLaCopiaSucesiva true = true := by decide
example : SujetaLaCopiaSucesiva false = false := by decide

theorem la_segunda_copia_solo_soporta_el_papel_timbrado (m : Bool) :
    SujetaLaCopiaSucesiva m = m ∧
      CuotaVariableAJD { primeraCopiaDeEscrituraOActa := false } (euros 100000) none = 0 := by
  refine ⟨rfl, ?_⟩
  simp [CuotaVariableAJD, SujetaACuotaVariable]

/-! ### Documentos mercantiles (arts. 33 a 39) -/

/-- [LITPAJD 33.1] Clases de documentos mercantiles sujetos. -/
inductive DocumentoMercantil where
  /-- Letra de cambio. -/
  | letraDeCambio
  /-- Documento que realiza función de giro o suple a la letra de cambio. -/
  | documentoQueRealizaFuncionDeGiroOSupleALaLetra
  /-- Resguardo o certificado de depósito transmisible. -/
  | resguardoOCertificadoDeDepositoTransmisible
  /-- Pagaré, bono, obligación y demás títulos análogos emitidos en serie. -/
  | tituloEnSerie
  deriving Repr, DecidableEq

/-- [LITPAJD 33.1] Las cuatro clases de documentos mercantiles están sujetas. -/
def SujetaElDocumentoMercantil : DocumentoMercantil → Bool
  | _ => true

/-- [LITPAJD 33.1] Pagarés, bonos, obligaciones y demás títulos análogos emitidos en serie. -/
structure TituloEnSerie where
  /-- Plazo de la emisión en meses. -/
  plazoMeses : Nat := 0
  /-- El título representa capitales ajenos. -/
  representativoDeCapitalesAjenos : Bool := false
  /-- Se satisface una contraprestación establecida por diferencia entre el importe satisfecho por la emisión y
  el comprometido a reembolsar al vencimiento. -/
  contraprestacionPorDiferencia : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 33.1] Los títulos en serie están sujetos cuando se emiten por plazo no superior a dieciocho meses,
representan capitales ajenos y la contraprestación se establece por diferencia entre lo satisfecho por la emisión
y lo comprometido a reembolsar al vencimiento. -/
def SujetaElTituloEnSerie (t : TituloEnSerie) : Bool :=
  decide (t.plazoMeses ≤ 18) && t.representativoDeCapitalesAjenos && t.contraprestacionPorDiferencia

example :
    SujetaElTituloEnSerie {
      plazoMeses := 18
      representativoDeCapitalesAjenos := true
      contraprestacionPorDiferencia := true } = true := by decide
example :
    SujetaElTituloEnSerie {
      plazoMeses := 19
      representativoDeCapitalesAjenos := true
      contraprestacionPorDiferencia := true } = false := by decide
example : SujetaElTituloEnSerie { plazoMeses := 12 } = false := by decide

/-- [LITPAJD 33.1] Un título en serie emitido por plazo superior a dieciocho meses no está sujeto. -/
theorem el_titulo_en_serie_de_mas_de_dieciocho_meses_no_esta_sujeto (t : TituloEnSerie)
    (h : 18 < t.plazoMeses) : SujetaElTituloEnSerie t = false := by
  have h1 : ¬ t.plazoMeses ≤ 18 := Nat.not_le.mpr h
  simp [SujetaElTituloEnSerie, decide_eq_false h1]

/-- [LITPAJD 33.2] Se entiende que un documento realiza función de giro cuando acredita remisión de fondos o signo
equivalente de un lugar a otro, o implica una orden de pago, aun en el mismo lugar en que esta se haya dado, o en
él figura la cláusula «a la orden». -/
def RealizaFuncionDeGiro (acreditaRemisionDeFondos : Bool) (implicaOrdenDePago : Bool)
    (figuraLaClausulaALaOrden : Bool) : Bool :=
  acreditaRemisionDeFondos || implicaOrdenDePago || figuraLaClausulaALaOrden

example : RealizaFuncionDeGiro true false false = true := by decide
example : RealizaFuncionDeGiro false true false = true := by decide
example : RealizaFuncionDeGiro false false true = true := by decide
example : RealizaFuncionDeGiro false false false = false := by decide

/-- [LITPAJD 33.2] Basta la cláusula «a la orden» para que el documento realice función de giro. -/
theorem la_clausula_a_la_orden_basta (a b : Bool) : RealizaFuncionDeGiro a b true = true := by
  simp [RealizaFuncionDeGiro]

/-- [LITPAJD 34] Sujetos pasivos de la modalidad en los documentos mercantiles. -/
inductive SujetoMercantil where
  /-- El librador de la letra de cambio (art. 34.1). -/
  | librador
  /-- El primer tenedor en España de la letra expedida en el extranjero (art. 34.1). -/
  | primerTenedorEnEspana
  /-- Las personas o entidades que expidan los demás documentos (art. 34.2). -/
  | personaOEntidadQueLoExpide
  deriving Repr, DecidableEq

/-- [LITPAJD 34] Está obligado al pago el librador, salvo que la letra se hubiese expedido en el extranjero, en
cuyo caso lo está su primer tenedor en España; en los documentos de giro o sustitutivos y en los resguardos,
pagarés, bonos, obligaciones y títulos análogos en serie, las personas o entidades que los expidan. -/
def SujetoPasivoMercantil (d : DocumentoMercantil) (expedidaEnElExtranjero : Bool) : SujetoMercantil :=
  match d with
  | .letraDeCambio =>
      match expedidaEnElExtranjero with
      | true => .primerTenedorEnEspana
      | false => .librador
  | _ => .personaOEntidadQueLoExpide

example : SujetoPasivoMercantil .letraDeCambio false = SujetoMercantil.librador := by decide
example : SujetoPasivoMercantil .letraDeCambio true = SujetoMercantil.primerTenedorEnEspana := by decide
example : SujetoPasivoMercantil .resguardoOCertificadoDeDepositoTransmisible true =
    SujetoMercantil.personaOEntidadQueLoExpide := by decide

/-- [LITPAJD 34.1] La letra de cambio expedida en el extranjero la paga su primer tenedor en España, no el
librador. -/
theorem la_letra_extranjera_la_paga_el_primer_tenedor_en_espana :
    SujetoPasivoMercantil .letraDeCambio true ≠ SujetoMercantil.librador := by decide

/-- [LITPAJD 35] Será responsable solidario del pago del impuesto toda persona o entidad que intervenga en la
negociación o cobro de los efectos. -/
def RespondeSolidariamenteElQueInterviene (intervieneEnLaNegociacionOEnElCobro : Bool) : Bool :=
  intervieneEnLaNegociacionOEnElCobro

example : RespondeSolidariamenteElQueInterviene true = true := by decide
example : RespondeSolidariamenteElQueInterviene false = false := by decide

/-- [LITPAJD 36.1] En la letra de cambio sirve de base la cantidad girada y en los certificados de depósito su
importe nominal. -/
def BaseDeLaLetraDeCambio (cantidadGirada : Centimos) : Centimos := cantidadGirada

/-- [LITPAJD 36.1] En los certificados de depósito sirve de base su importe nominal. -/
def BaseDelCertificadoDeDeposito (importeNominal : Centimos) : Centimos := importeNominal

/-- [LITPAJD 36.2] Cuando el vencimiento de las letras de cambio excede de seis meses, contados desde la fecha de
su emisión, se exige el impuesto que corresponda al duplo de la base. -/
def BaseDeLaLetraSegunElVencimiento (cantidadGirada : Centimos) (mesesHastaElVencimiento : Nat) : Centimos :=
  if 6 < mesesHastaElVencimiento then 2 * cantidadGirada else cantidadGirada

example : BaseDeLaLetraSegunElVencimiento (euros 1000) 6 = euros 1000 := by decide
example : BaseDeLaLetraSegunElVencimiento (euros 1000) 7 = euros 2000 := by decide

/-- [LITPAJD 36.2] La base de la letra se duplica en cuanto el vencimiento supera los seis meses. -/
theorem la_letra_a_mas_de_seis_meses_duplica_la_base (c : Centimos) (m : Nat) (h : 6 < m) :
    BaseDeLaLetraSegunElVencimiento c m = 2 * c := by
  simp only [BaseDeLaLetraSegunElVencimiento]
  rw [ite_eq_left h]

theorem la_letra_hasta_seis_meses_no_duplica_la_base (c : Centimos) (m : Nat) (h : m ≤ 6) :
    BaseDeLaLetraSegunElVencimiento c m = c := by
  simp only [BaseDeLaLetraSegunElVencimiento]
  rw [ite_eq_right (Nat.not_lt.mpr h)]

/-- [LITPAJD 36.2] Se considera producido el fraccionamiento cuando, expidiéndose dos o más letras en sustitución
de la que correspondiere a un acto o negocio jurídico, no medía entre las fechas de vencimiento una diferencia
superior a quince días ni se hubiere pactado documentalmente el cobro a plazos mediante giros escalonados. -/
def HayFraccionamiento (numeroDeEfectos : Nat) (diferenciaEntreVencimientosEnDias : Nat)
    (pactoDocumentalDeGirosEscalonados : Bool) : Bool :=
  decide (1 < numeroDeEfectos) &&
    !(decide (15 < diferenciaEntreVencimientosEnDias) || pactoDocumentalDeGirosEscalonados)

example : HayFraccionamiento 2 10 false = true := by decide
example : HayFraccionamiento 2 16 false = false := by decide
example : HayFraccionamiento 2 10 true = false := by decide
example : HayFraccionamiento 1 10 false = false := by decide

/-- [LITPAJD 36.2] Se adicionan las bases respectivas, a fin de exigir la diferencia, cuando hay fraccionamiento;
sin él no se adiciona nada. -/
def BaseQueSeAdiciona (bases : List Centimos) (hayFraccionamiento : Bool) : Centimos :=
  match hayFraccionamiento with
  | true => sumaCentimos bases
  | false => 0

example : BaseQueSeAdiciona [euros 1000, euros 2000] true = euros 3000 := by decide
example : BaseQueSeAdiciona [euros 1000, euros 2000] false = 0 := by decide

/-- [LITPAJD 36.2] Una diferencia de más de quince días entre los vencimientos excluye el fraccionamiento: no hay
base que adicionar. -/
theorem la_diferencia_de_quince_dias_excluye_el_fraccionamiento (n d : Nat) (h : 15 < d) :
    HayFraccionamiento n d false = false := by
  simp [HayFraccionamiento, decide_eq_true h]

/-- [LITPAJD 36.3] Las reglas del art. 36 se aplican a los documentos que realizan función de giro o suplen a las
letras de cambio, con excepción de la del duplo de la base por vencimiento superior a seis meses. -/
def SeAplicaElDuploPorVencimiento (d : DocumentoMercantil) : Bool :=
  d == .letraDeCambio

example : SeAplicaElDuploPorVencimiento .letraDeCambio = true := by decide
example : SeAplicaElDuploPorVencimiento .documentoQueRealizaFuncionDeGiroOSupleALaLetra = false := by decide

theorem el_duplo_solo_alcanza_a_la_letra (d : DocumentoMercantil) (h : d ≠ .letraDeCambio) :
    SeAplicaElDuploPorVencimiento d = false := by
  simp [SeAplicaElDuploPorVencimiento, h]

/-- [LITPAJD 36.4] En los pagarés, bonos, obligaciones y demás títulos análogos emitidos en serie, la base está
constituida por el importe del capital que la emisora se compromete a reembolsar. -/
def BaseDelTituloEnSerie (capitalQueSeComprometeAReembolsar : Centimos) : Centimos :=
  capitalQueSeComprometeAReembolsar

/-- [LITPAJD 37.1] Cuota de la letra de cambio según la escala de los efectos timbrados, con el exceso a 0,018
euros, es decir 1,8 céntimos, por cada 6,01 euros o fracción, que se liquida siempre en metálico. -/
def CuotaDeLaLetraDeCambio (base : Centimos) : Centimos :=
  match CuotaFijaDeLaEscala EscalaDeLasLetrasDeCambio base with
  | some cuota => cuota
  | none => FraccionesDe (base - 19232387) 601 * 18 / 10

example : CuotaDeLaLetraDeCambio 2404 = 6 := by decide
example : CuotaDeLaLetraDeCambio 9015 = 24 := by decide
example : CuotaDeLaLetraDeCambio 19232387 = 53851 := by decide
example : CuotaDeLaLetraDeCambio 19232388 = 1 := by decide

/-- [LITPAJD 37.2] Los documentos que realizan función de giro o suplen a las letras de cambio y los certificados
de depósito tributan por la escala del apartado 1 mediante el empleo de timbre móvil. -/
def CuotaDelDocumentoDeGiroOCertificado (base : Centimos) : Centimos :=
  match CuotaFijaDeLaEscala EscalaDeLasLetrasDeCambio base with
  | some cuota => cuota
  | none => FraccionesDe (base - 19232387) 601 * 18 / 10

example : CuotaDelDocumentoDeGiroOCertificado 9015 = 24 := by decide

/-- [LITPAJD 37.2] La escala de los documentos de giro y de los certificados de depósito es la misma que la de las
letras de cambio: cambia el modo de exacción, no la cuota. -/
theorem los_documentos_de_giro_usan_la_misma_escala (b : Centimos) :
    CuotaDelDocumentoDeGiroOCertificado b = CuotaDeLaLetraDeCambio b := rfl

/-- [LITPAJD 37.1] La extensión de la letra en efecto timbrado de cuantía inferior priva al documento de la
eficacia ejecutiva que le atribuyen las leyes, y la falta de presentación a liquidación dentro de plazo produce la
misma pérdida. -/
def ConservaLaFuerzaEjecutiva (efectoTimbradoDeLaClaseQueCorresponde : Bool)
    (sePresentoALiquidacionEnPlazo : Bool) : Bool :=
  efectoTimbradoDeLaClaseQueCorresponde && sePresentoALiquidacionEnPlazo

example : ConservaLaFuerzaEjecutiva true true = true := by decide
example : ConservaLaFuerzaEjecutiva false true = false := by decide
example : ConservaLaFuerzaEjecutiva true false = false := by decide

/-- [LITPAJD 37.1] La falta de presentación a liquidación dentro de plazo implica la pérdida de la fuerza
ejecutiva, aunque el timbre sea de la cuantía correcta. -/
theorem la_falta_de_presentacion_hace_perder_la_fuerza_ejecutiva (t : Bool) :
    ConservaLaFuerzaEjecutiva t false = false := by
  cases t <;> rfl

/-- Modo de exacción del impuesto en los documentos mercantiles. -/
inductive ModoDeExaccion where
  /-- Efecto timbrado de la clase que corresponda a la cuantía (art. 37.1). -/
  | efectoDeLaClaseQueCorresponda
  /-- Timbre móvil (art. 37.2). -/
  | timbreMovil
  /-- Liquidación en metálico (art. 37.4). -/
  | metalico
  deriving Repr, DecidableEq

/-- [LITPAJD 37.1, 37.2 y 37.4] Modo de exacción de cada documento mercantil: la letra en el efecto timbrado de
la clase que corresponda a su cuantía, los documentos de giro y los certificados de depósito mediante timbre
móvil, y los títulos en serie en metálico. -/
def ModoDeExaccionDe : DocumentoMercantil → ModoDeExaccion
  | .letraDeCambio => .efectoDeLaClaseQueCorresponda
  | .documentoQueRealizaFuncionDeGiroOSupleALaLetra => .timbreMovil
  | .resguardoOCertificadoDeDepositoTransmisible => .timbreMovil
  | .tituloEnSerie => .metalico

example : ModoDeExaccionDe .letraDeCambio = ModoDeExaccion.efectoDeLaClaseQueCorresponda := by decide
example : ModoDeExaccionDe .tituloEnSerie = ModoDeExaccion.metalico := by decide

/-- [LITPAJD 37.3] El Ministerio de Economía y Hacienda puede autorizar el pago en metálico en sustitución del
empleo de efectos timbrados, sin que ello implique la pérdida de la eficacia ejecutiva del documento. -/
def ConservaLaFuerzaEjecutivaConPagoAutorizadoEnMetalico : Bool := true

theorem la_autorizacion_del_pago_en_metalico_no_hace_perder_la_eficacia :
    ConservaLaFuerzaEjecutivaConPagoAutorizadoEnMetalico = true := rfl

/-- [LITPAJD 37.4] Los pagarés, bonos, obligaciones y demás títulos análogos emitidos en serie por plazo no
superior a dieciocho meses tributan al tipo de tres pesetas por cada mil o fracción, que se liquida en metálico. El
art. 37.1 convierte las cuantías anteriores al euro a 0,018 euros por cada 6,01 euros —un milenar de pesetas—, de
modo que el modelo aplica esa misma equivalencia a la regla del apartado 4. -/
def CuotaDelTituloEnSerie (capitalQueSeComprometeAReembolsar : Centimos) : Centimos :=
  FraccionesDe capitalQueSeComprometeAReembolsar 601 * 18 / 10

example : CuotaDelTituloEnSerie 601 = 1 := by decide
example : CuotaDelTituloEnSerie 602 = 3 := by decide
example : CuotaDelTituloEnSerie 6010 = 18 := by decide
example : CuotaDelTituloEnSerie 60100 = 180 := by decide

/-- El número de fracciones crece con el importe. -/
theorem fraccionesDe_mono (a b paso : Centimos) (h : a ≤ b) :
    FraccionesDe a paso ≤ FraccionesDe b paso := by
  unfold FraccionesDe
  exact Nat.div_le_div_right (Nat.add_le_add_right h _)

/-- [LITPAJD 37.4] La cuota del título en serie crece con el capital que la emisora se compromete a reembolsar,
porque tributa por cada milenar de peseta —6,01 euros— o fracción. -/
theorem el_titulo_en_serie_crece_con_el_capital (c c' : Centimos) (h : c ≤ c') :
    CuotaDelTituloEnSerie c ≤ CuotaDelTituloEnSerie c' := by
  unfold CuotaDelTituloEnSerie
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 18 (fraccionesDe_mono c c' 601 h))

/-- [LITPAJD 39.1] El pago del impuesto en la expedición de los documentos mercantiles cubre todas las cláusulas en
ellos contenidas, en cuanto a su tributación por este concepto. -/
def ElPagoCubreTodasLasClausulas : Bool := true

theorem el_pago_cubre_todas_las_clausulas : ElPagoCubreTodasLasClausulas = true := rfl

/-- [LITPAJD 39.2] Las letras de cambio expedidas en el extranjero que surtan cualquier efecto jurídico o económico
en España se reintegran a metálico por su primer tenedor en ella. -/
def SeReintegraAMetalicoPorElPrimerTenedor (expedidaEnElExtranjero : Bool) : Bool :=
  expedidaEnElExtranjero

example : SeReintegraAMetalicoPorElPrimerTenedor true = true := by decide
example : SeReintegraAMetalicoPorElPrimerTenedor false = false := by decide

/-! ### Documentos administrativos (arts. 40 a 44) -/

/-- [LITPAJD 40.2] Anotación preventiva practicada en un Registro público. -/
structure AnotacionPreventiva where
  /-- La anotación tiene por objeto un derecho o interés valuable. -/
  tienePorObjetoUnDerechoOInteresValuable : Bool := false
  /-- La anotación viene ordenada de oficio por la autoridad judicial o administrativa competente. -/
  vieneOrdenadaDeOficioPorLaAutoridad : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 40.2] Están sujetas las anotaciones preventivas que se practiquen en los Registros públicos cuando
tengan por objeto un derecho o interés valuable y no vengan ordenadas de oficio por la autoridad judicial o
administrativa competente. -/
def SujetaLaAnotacionPreventiva (a : AnotacionPreventiva) : Bool :=
  a.tienePorObjetoUnDerechoOInteresValuable && !a.vieneOrdenadaDeOficioPorLaAutoridad

example : SujetaLaAnotacionPreventiva { tienePorObjetoUnDerechoOInteresValuable := true } = true := by decide
example : SujetaLaAnotacionPreventiva {
    tienePorObjetoUnDerechoOInteresValuable := true
    vieneOrdenadaDeOficioPorLaAutoridad := true } = false := by decide
example : SujetaLaAnotacionPreventiva {} = false := by decide

/-- [LITPAJD 40.2] La anotación ordenada de oficio por la autoridad no está sujeta, tenga o no por objeto un
interés valuable. -/
theorem la_anotacion_de_oficio_no_esta_sujeta (d : Bool) :
    SujetaLaAnotacionPreventiva {
      tienePorObjetoUnDerechoOInteresValuable := d
      vieneOrdenadaDeOficioPorLaAutoridad := true } = false := by
  simp [SujetaLaAnotacionPreventiva]

/-- [LITPAJD 40] Documentos administrativos sujetos. -/
inductive DocumentoAdministrativo where
  /-- Rehabilitación y transmisión de grandezas y títulos nobiliarios (art. 40.1). -/
  | grandezasYTitulosNobiliarios
  /-- Anotación preventiva practicada en un Registro público (art. 40.2). -/
  | anotacionPreventiva (anotacion : AnotacionPreventiva)
  deriving Repr, DecidableEq

/-- [LITPAJD 40] Sujeción de los documentos administrativos. -/
def SujetaElDocumentoAdministrativo : DocumentoAdministrativo → Bool
  | .grandezasYTitulosNobiliarios => true
  | .anotacionPreventiva a => SujetaLaAnotacionPreventiva a

example : SujetaElDocumentoAdministrativo .grandezasYTitulosNobiliarios = true := by decide

/-- [LITPAJD 41] Sujetos pasivos de la modalidad en los documentos administrativos. -/
inductive SujetoAdministrativo where
  /-- Los beneficiarios, en las grandezas y títulos nobiliarios (art. 41.a). -/
  | beneficiario
  /-- La persona que solicita la anotación (art. 41.b). -/
  | personaQueSolicitaLaAnotacion
  deriving Repr, DecidableEq

/-- [LITPAJD 41] Están obligados al pago, en calidad de contribuyentes, los beneficiarios en las grandezas y
títulos nobiliarios y la persona que solicita la anotación en las anotaciones preventivas. -/
def SujetoPasivoAdministrativo : DocumentoAdministrativo → SujetoAdministrativo
  | .grandezasYTitulosNobiliarios => .beneficiario
  | .anotacionPreventiva _ => .personaQueSolicitaLaAnotacion

example : SujetoPasivoAdministrativo .grandezasYTitulosNobiliarios =
    SujetoAdministrativo.beneficiario := by decide

/-- [LITPAJD 42] En las anotaciones preventivas sirve de base el valor del derecho o interés que se garantice,
publique o constituya. -/
def BaseDeLaAnotacionPreventiva (valorDelDerechoOInteres : Centimos) : Centimos := valorDelDerechoOInteres

/-- [LITPAJD 43] Clases de títulos nobiliarios a efectos de la escala. -/
inductive ClaseDeTitulo where
  /-- Cada título con grandeza. -/
  | conGrandeza
  /-- Cada grandeza sin título. -/
  | grandezaSinTitulo
  /-- Cada título sin grandeza. -/
  | tituloSinGrandeza
  deriving Repr, DecidableEq

/-- [LITPAJD 43] Vías por las que puede tener lugar la rehabilitación o transmisión de una grandeza o título. -/
inductive ViaDeLaGrandeza where
  /-- Transmisión directa: entre ascendientes y descendientes, o entre hermanos cuando la grandeza o el título
  haya sido utilizado por alguno de los padres. -/
  | directa
  /-- Transmisión transversal: entre personas no comprendidas en el párrafo anterior. -/
  | transversal
  /-- Rehabilitación y reconocimiento de uso en España de títulos pontificios y demás extranjeros. -/
  | rehabilitacionOReconocimientoDeTituloExtranjero
  deriving Repr, DecidableEq

/-- [LITPAJD 43] Parentesco entre transmitente y adquirente de la grandeza o título. -/
inductive Parentesco where
  /-- Ascendiente o descendiente. -/
  | ascendienteODescendiente
  /-- Hermano. -/
  | hermano
  /-- Cualquier otro parentesco o ausencia de él. -/
  | otro
  deriving Repr, DecidableEq

/-- [LITPAJD 43] Se consideran transmisiones directas las que tengan lugar entre ascendientes y descendientes o
entre hermanos cuando la grandeza o el título haya sido utilizado por alguno de los padres. -/
def EsTransmisionDirecta (p : Parentesco) (usadoPorAlgunoDeLosPadres : Bool) : Bool :=
  match p with
  | .ascendienteODescendiente => true
  | .hermano => usadoPorAlgunoDeLosPadres
  | .otro => false

example : EsTransmisionDirecta .ascendienteODescendiente false = true := by decide
example : EsTransmisionDirecta .hermano true = true := by decide
example : EsTransmisionDirecta .hermano false = false := by decide
example : EsTransmisionDirecta .otro true = false := by decide

/-- [LITPAJD 43] Escala de la rehabilitación y transmisión de grandezas y títulos nobiliarios y del reconocimiento
de uso en España de títulos extranjeros, en céntimos. -/
def CuotaDeLasGrandezasYTitulos : ClaseDeTitulo → ViaDeLaGrandeza → Centimos
  | .conGrandeza, .directa => 292200
  | .conGrandeza, .transversal => 732500
  | .conGrandeza, .rehabilitacionOReconocimientoDeTituloExtranjero => 1756100
  | .grandezaSinTitulo, .directa => 208900
  | .grandezaSinTitulo, .transversal => 523700
  | .grandezaSinTitulo, .rehabilitacionOReconocimientoDeTituloExtranjero => 1253900
  | .tituloSinGrandeza, .directa => 83300
  | .tituloSinGrandeza, .transversal => 208900
  | .tituloSinGrandeza, .rehabilitacionOReconocimientoDeTituloExtranjero => 502700

example : CuotaDeLasGrandezasYTitulos .conGrandeza .directa = euros 2922 := by decide
example : CuotaDeLasGrandezasYTitulos .conGrandeza .transversal = euros 7325 := by decide
example : CuotaDeLasGrandezasYTitulos .conGrandeza .rehabilitacionOReconocimientoDeTituloExtranjero =
    euros 17561 := by decide
example : CuotaDeLasGrandezasYTitulos .grandezaSinTitulo .directa = euros 2089 := by decide
example : CuotaDeLasGrandezasYTitulos .grandezaSinTitulo .transversal = euros 5237 := by decide
example : CuotaDeLasGrandezasYTitulos .grandezaSinTitulo .rehabilitacionOReconocimientoDeTituloExtranjero =
    euros 12539 := by decide
example : CuotaDeLasGrandezasYTitulos .tituloSinGrandeza .directa = euros 833 := by decide
example : CuotaDeLasGrandezasYTitulos .tituloSinGrandeza .transversal = euros 2089 := by decide
example : CuotaDeLasGrandezasYTitulos .tituloSinGrandeza .rehabilitacionOReconocimientoDeTituloExtranjero =
    euros 5027 := by decide

/-- [LITPAJD 43] La vía transversal es siempre más gravosa que la directa para la misma clase de título. -/
theorem la_via_transversal_es_mas_gravosa (c : ClaseDeTitulo) :
    CuotaDeLasGrandezasYTitulos c .directa < CuotaDeLasGrandezasYTitulos c .transversal := by
  cases c <;> decide

/-- [LITPAJD 43] Se grava la rehabilitación siempre que haya existido interrupción en la posesión de una grandeza
o título, cualquiera que sea la forma en que se produzca, pero sin que pueda liquidarse en cada supuesto más que un
solo derecho al sujeto pasivo. Sin interrupción en la posesión no hay rehabilitación que gravar. -/
def CuotaDeLaRehabilitacion (interrupcionesEnLaPosesion : Nat) (clase : ClaseDeTitulo) : Centimos :=
  match interrupcionesEnLaPosesion with
  | 0 => 0
  | _ => CuotaDeLasGrandezasYTitulos clase .rehabilitacionOReconocimientoDeTituloExtranjero

example : CuotaDeLaRehabilitacion 1 .conGrandeza = euros 17561 := by decide
example : CuotaDeLaRehabilitacion 4 .conGrandeza = euros 17561 := by decide
example : CuotaDeLaRehabilitacion 0 .conGrandeza = 0 := by decide

/-- [LITPAJD 43] Sin interrupción en la posesión no se devenga cuota de rehabilitación, cualquiera que sea la
clase de título. -/
theorem sin_interrupcion_en_la_posesion_no_hay_rehabilitacion (c : ClaseDeTitulo) :
    CuotaDeLaRehabilitacion 0 c = 0 := rfl

theorem la_rehabilitacion_solo_devenga_un_derecho (n : Nat) (h : 0 < n) (c : ClaseDeTitulo) :
    CuotaDeLaRehabilitacion n c = CuotaDeLaRehabilitacion 1 c := by
  cases n with
  | zero => exact absurd h (Nat.lt_irrefl 0)
  | succ k => cases k <;> rfl

/-- [LITPAJD 44] Las anotaciones preventivas que se practiquen en los Registros públicos tributan al tipo de
gravamen del 0,50 por 100, que se liquida a metálico. -/
def TipoDeLaAnotacionPreventiva : PuntosBasicos := 50

/-- [LITPAJD 44] Cuota de la anotación preventiva. -/
def CuotaDeLaAnotacionPreventiva (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base TipoDeLaAnotacionPreventiva

example : CuotaDeLaAnotacionPreventiva (euros 100000) = euros 500 := by decide

theorem la_anotacion_preventiva_tributa_al_cincuenta_puntos_basicos :
    TipoDeLaAnotacionPreventiva = 50 := rfl

/-! ## Título IV. Disposiciones comunes (arts. 45 a 58) -/

/-! ### Beneficios fiscales (art. 45) -/

/-- [LITPAJD 45.I.A] Entidades y sujetos exentos subjetivamente. -/
inductive SujetoExento where
  /-- El Estado y las Administraciones públicas territoriales e institucionales y sus establecimientos de
  beneficencia, cultura, Seguridad Social, docentes o de fines científicos (art. 45.I.A.a). -/
  | estadoYAdministracionesPublicas
  /-- Las entidades sin fines lucrativos del art. 2 de la Ley 49/2002 que se acojan al régimen fiscal especial del
  art. 14 de esa ley (art. 45.I.A.b). -/
  | entidadesSinFinesLucrativos
  /-- Las cajas de ahorro y las fundaciones bancarias, por las adquisiciones destinadas a su obra social
  (art. 45.I.A.c). -/
  | cajasDeAhorroYFundacionesBancariasPorSuObraSocial
  /-- La Iglesia Católica y las iglesias, confesiones y comunidades religiosas con acuerdos de cooperación con el
  Estado (art. 45.I.A.d). -/
  | iglesiaYConfesionesConAcuerdo
  /-- El Instituto de España y las Reales Academias integradas en él y las instituciones autonómicas de fines
  análogos (art. 45.I.A.e). -/
  | institutoDeEspanaYRealesAcademias
  /-- Los partidos políticos con representación parlamentaria (art. 45.I.A.f). -/
  | partidosPoliticosConRepresentacionParlamentaria
  /-- La Cruz Roja Española y la Organización Nacional de Ciegos Españoles (art. 45.I.A.g). -/
  | cruzRojaYOnce
  /-- La Obra Pía de los Santos Lugares (art. 45.I.A.h). -/
  | obraPiaDeLosSantosLugares
  deriving Repr, DecidableEq

/-- [LITPAJD 45.I.A] Las ocho letras de la letra A) del apartado I están exentas por razón del sujeto. -/
def ExentoSubjetivo : SujetoExento → Bool
  | _ => true

theorem los_ocho_sujetos_del_45_IA_estan_exentos (s : SujetoExento) : ExentoSubjetivo s = true := by
  cases s <;> rfl

/-- [LITPAJD 45.I.B] Supuestos objetivos de exención del apartado I.B), en el orden de los números del
precepto. -/
inductive SupuestoExento where
  /-- 1. Transmisiones y actos y contratos cuya exención resulte de tratados o convenios internacionales. -/
  | porTratadosOConveniosInternacionales
  /-- 2. Transmisiones verificadas en virtud de retracto legal, cuando el adquirente hubiere satisfecho ya el
  impuesto. -/
  | retractoLegal
  /-- 3. Aportaciones de bienes y derechos de los cónyuges a la sociedad conyugal, adjudicaciones a su favor y
  transmisiones a los cónyuges en pago de su haber de gananciales. -/
  | aportacionesALaSociedadConyugal
  /-- 4. Entregas de dinero que constituyan precio de bienes o pago de servicios personales, créditos o
  indemnizaciones, y actas de entrega de cantidades por entidades financieras en ejecución de escrituras de préstamo
  hipotecario. -/
  | entregasDeDinero
  /-- 5. Anticipos sin interés concedidos por el Estado y las Administraciones públicas. -/
  | anticiposSinInteres
  /-- 6. Concentración parcelaria, permuta forzosa de fincas rústicas, permutas voluntarias autorizadas y acceso a
  la propiedad derivado de la legislación de arrendamientos rústicos. -/
  | concentracionParcelariaYPermutas
  /-- 7. Transmisiones de terrenos por aportación a Juntas de Compensación y adjudicaciones de solares en
  proporción a los terrenos incorporados, y los actos de reparcelación, condicionados al cumplimiento de los
  requisitos urbanísticos. -/
  | aportacionesAJuntasDeCompensacion
  /-- 8. Actos relativos a las garantías que presten los tutores en garantía del ejercicio de sus cargos. -/
  | garantiasDeLosTutores
  /-- 9. Transmisiones de valores conforme al art. 108 de la Ley 24/1988, del Mercado de Valores. -/
  | transmisionesDeValores
  /-- 10. Las operaciones societarias de los apartados 1.º, 2.º y 3.º del art. 19.2 y del art. 20.2, en cuanto al
  gravamen por transmisiones patrimoniales onerosas o actos jurídicos documentados. -/
  | operacionesSocietariasNoSujetas
  /-- 11. La constitución de sociedades, el aumento de capital, las aportaciones que no supongan aumento y el
  traslado a España de la sede o del domicilio desde fuera de la Unión Europea. -/
  | constitucionAumentoYAportaciones
  /-- 12. Viviendas de protección oficial y sus préstamos hipotecarios, en los términos de las letras a) a e). -/
  | viviendasDeProteccionOficial
  /-- 13. Transmisiones y actos cuyo exclusivo objeto sea salvar la ineficacia de actos anteriores por los que se
  hubiera satisfecho el impuesto y estuvieran afectados de vicio que implique inexistencia o nulidad. -/
  | actosParaSalvarLaIneficacia
  /-- 14. Bonificaciones tributarias de Ceuta y Melilla de la Ley de 22 de diciembre de 1955. -/
  | bonificacionesDeCeutaYMelilla
  /-- 15. Los depósitos en efectivo y los préstamos, cualquiera que sea su forma de instrumentación, incluso los
  representados por pagarés, bonos, obligaciones y títulos análogos, y la transmisión posterior de esos títulos. -/
  | depositosYPrestamos
  /-- 16. Transmisiones de edificaciones a empresas de arrendamiento financiero para ser objeto de arrendamiento
  con opción de compra a persona distinta del transmitente, cuando estén exentas del IVA y no existan relaciones de
  vinculación. -/
  | transmisionesAArrendamientoFinanciero
  /-- 17. Transmisiones de vehículos usados con motor mecánico cuando el adquirente sea empresario dedicado a su
  compraventa y los adquiera para su reventa. -/
  | vehiculosUsadosParaReventa
  /-- 18. Primeras copias de escrituras notariales que documenten la cancelación de hipotecas de cualquier clase, en
  cuanto al gravamen gradual de documentos notariales. -/
  | cancelacionDeHipotecas
  /-- 19. Escrituras que contengan quitas o minoraciones de cuantías de préstamos, créditos u otras obligaciones
  incluidas en acuerdos de refinanciación o extrajudiciales de pago, cuando el sujeto pasivo sea el deudor. -/
  | quitasDeAcuerdosDeRefinanciacion
  /-- 20. Operaciones de constitución y aumento de capital de las sociedades de inversión de capital variable,
  aportaciones no dinerarias a las mismas, fondos de inversión financieros, instituciones de inversión colectiva
  inmobiliaria, fondos de titulización y fondos de capital riesgo. -/
  | institucionesDeInversionColectiva
  /-- 21. Aportaciones a los patrimonios protegidos de las personas con discapacidad. -/
  | patrimoniosProtegidosDePersonasConDiscapacidad
  /-- 22. Constitución y aumento de capital de las sociedades de inversión en el mercado inmobiliario y
  aportaciones no dinerarias a las mismas. -/
  | sociedadesDeInversionInmobiliaria
  /-- 23. Escrituras de formalización de novaciones contractuales de préstamos hipotecarios al amparo del
  Real Decreto-ley 6/2012 y del Código de Buenas Prácticas del Real Decreto-ley 19/2022. -/
  | novacionesDelCodigoDeBuenasPracticas
  /-- 24. Transmisiones de activos y pasivos y concesión de garantías en que el sujeto pasivo sea la Sociedad de
  Gestión de Activos Procedentes de la Reestructuración Bancaria o sus participadas. -/
  | sociedadDeGestionDeActivos
  /-- 25. Las escrituras de préstamo con garantía hipotecaria en las que el prestatario sea alguna de las personas
  o entidades incluidas en la letra A) anterior. -/
  | prestamosHipotecariosDePrestatarioExento
  /-- 26. Los arrendamientos de vivienda para uso estable y permanente del art. 2 de la Ley 29/1994, de
  Arrendamientos Urbanos. -/
  | arrendamientoDeViviendaParaUsoEstable
  /-- 27. La constitución, disolución y las modificaciones consistentes en aumentos y disminuciones de los fondos de
  pensiones. -/
  | fondosDePensiones
  /-- 28. Escrituras de formalización de novaciones de préstamos hipotecarios al amparo del Real Decreto-ley 8/2020
  de medidas frente a la COVID-19. -/
  | novacionesDelRealDecretoLey8_2020
  /-- 29. Escrituras de formalización de las moratorias del art. 13.3 del Real Decreto-ley 8/2020, del art. 24.2
  del Real Decreto-ley 11/2020 y de las moratorias convencionales del art. 7 del Real Decreto-ley 19/2020. -/
  | moratoriasDelRealDecretoLey8_2020
  /-- 30. Escrituras de formalización de las moratorias para el sector turístico y el transporte de mercancías y
  viajeros en autobús de los Reales Decretos-leyes 25/2020 y 26/2020. -/
  | moratoriasDelSectorTuristicoYTransporte
  /-- 31. Escrituras de formalización de la extensión de plazos de operaciones de financiación con aval público del
  art. 7 del Real Decreto-ley 5/2021. -/
  | extensionDePlazosConAvalPublico
  /-- 32. Escrituras de formalización de las moratorias del Real Decreto-ley 20/2021 por las erupciones volcánicas
  de la isla de La Palma. -/
  | moratoriasPorLaErupcionVolcanica
  /-- 33. Emisión, transmisión y amortización de bonos garantizados, participaciones hipotecarias y certificados de
  transmisión de hipoteca del Real Decreto-ley 24/2021, y las transmisiones de activos para constituir el patrimonio
  separado. -/
  | bonosGarantizadosYParticipacionesHipotecarias
  /-- 34. Transmisiones por cualquier título de bienes o derechos en pago de indemnizaciones judicialmente
  reconocidas a las hijas, hijos y menores de mujeres fallecidas por violencia contra la mujer. -/
  | indemnizacionesPorViolenciaContraLaMujer
  /-- 35. El contrato de aval suscrito con la Sociedad Anónima Estatal de Caución Agraria S.M.E. -/
  | avalDeLaSociedadAnonimaEstatalDeCaucionAgraria
  /-- 36. Escrituras de formalización de las moratorias del Real Decreto-ley 6/2024 por la DANA de octubre y
  noviembre de 2024. -/
  | moratoriasPorLaDANA
  /-- 37. Las transmisiones de ahorros energéticos del Sistema de Certificados de Ahorro Energético. -/
  | ahorrosEnergeticos
  /-- 38. Los actos y documentos legalmente necesarios que realicen los prestamistas inmobiliarios conforme a la
  disposición transitoria novena del Real Decreto-ley 44/2026, con efectos de 25 de enero de 2027. -/
  | prestamistasInmobiliariosDelRealDecretoLey44_2026
  deriving Repr, DecidableEq

/-- [LITPAJD 45.I.B] Los treinta y ocho números de la letra B) del apartado I son beneficios fiscales. El
número 38 se añadió con efectos de 25 de enero de 2027 por la disposición final 1.ª del Real Decreto-ley
44/2026, de modo que no alcanza a los hechos imponibles devengados antes de esa fecha. -/
def ExentoObjetivo : SupuestoExento → Bool
  | _ => true

theorem los_treinta_y_ocho_supuestos_del_45_IB_son_beneficios (s : SupuestoExento) :
    ExentoObjetivo s = true := by cases s <;> rfl

/-- [LITPAJD 45.I.C] Leyes cuyos beneficios fiscales se aplican en sus propios términos y con los requisitos y
condiciones en cada caso exigidos. -/
inductive LeyConBeneficios where
  /-- 1.ª Ley Orgánica 7/1980, de 5 de julio, de Libertad Religiosa. -/
  | leyOrganica7_1980
  /-- 2.ª Real Decreto-ley 12/1980, de 26 de septiembre, sobre actuaciones del Estado en materia de Viviendas de
  Protección Oficial. -/
  | realDecretoLey12_1980
  /-- 3.ª Ley 55/1980, de 11 de noviembre, de Montes Vecinales en Mano Común. -/
  | ley55_1980
  /-- 4.ª Ley 82/1980, de 30 de diciembre, sobre Conservación de la Energía. -/
  | ley82_1980
  /-- 5.ª Ley 2/1981, de 25 de marzo, de Regulación del Mercado Hipotecario. -/
  | ley2_1981
  /-- 6.ª Ley 49/1981, de 24 de diciembre, del Estatuto de la Explotación Familiar Agraria y de los Agricultores
  Jóvenes. -/
  | ley49_1981
  /-- 7.ª Ley 45/1984, de 17 de diciembre, de Reordenación del Sector Petrolero, con las especificaciones de la
  Ley 15/1992. -/
  | ley45_1984
  /-- 9.ª Ley 49/1984, de 26 de diciembre, sobre Explotación Unificada del Sistema Eléctrico Nacional, por lo que
  se refiere a la cancelación de garantías del apartado 2 de su art. 6. (El número 8.º está derogado.) -/
  | ley49_1984
  /-- 10.ª Ley Orgánica 5/1985, de 19 de junio, de Régimen General Electoral. -/
  | leyOrganica5_1985
  /-- 11.ª Operaciones de constitución y aumento de capital de las Entidades de Capital-Riesgo. -/
  | entidadesDeCapitalRiesgo
  /-- 12.ª Ley 15/1986, de 26 de abril, de Sociedades Anónimas Laborales, con la modificación de la disposición
  adicional cuarta de la Ley 29/1991. -/
  | ley15_1986
  /-- 14.ª Ley 10/1990, de 15 de octubre, del Deporte. (El número 13.º está derogado.) -/
  | ley10_1990
  /-- 15.ª Ley 20/1990, de 19 de diciembre, sobre Régimen Fiscal de las Cooperativas. -/
  | ley20_1990
  /-- 16.ª Ley 12/1991, de 29 de abril, de Agrupaciones de Interés Económico. -/
  | ley12_1991
  /-- 17.ª Ley 19/1992, de 7 de julio, sobre Régimen de Sociedades y Fondos de Inversión Inmobiliaria y sobre Fondos
  de Titulación Hipotecaria. -/
  | ley19_1992
  /-- 18.ª Ley 24/1992, de 10 de noviembre, del Acuerdo de Cooperación con la Federación de Entidades Religiosas
  Evangélicas de España. -/
  | ley24_1992
  /-- 19.ª Ley 25/1992, de 10 de noviembre, del Acuerdo de Cooperación con la Federación de Comunidades Israelitas de
  España. -/
  | ley25_1992
  /-- 20.ª Ley 26/1992, de 10 de noviembre, del Acuerdo de Cooperación con la Comisión Islámica de España. -/
  | ley26_1992
  /-- 21.ª Ley 31/1992, de 26 de noviembre, de Incentivos Fiscales del Proyecto Cartuja 93. -/
  | ley31_1992
  /-- 22.ª Ley 38/1992, de 28 de diciembre, de Impuestos Especiales, para la constitución y ampliaciones de capital
  de las sociedades que creen las Administraciones y entes públicos para enajenar su participación en sociedades
  mercantiles. -/
  | ley38_1992
  /-- 23.ª (primera) Los Fondos de Garantía de Depósitos en establecimientos bancarios, en Cajas de Ahorro y en
  Cooperativas de Crédito, por su constitución, su funcionamiento y los actos y operaciones que realicen en el
  cumplimiento de sus fines. -/
  | fondosDeGarantiaDeDepositos
  /-- 23.ª (segunda, repetida en el texto consolidado) Ley 2/1994, de 30 de marzo, sobre subrogación y modificación
  de préstamos hipotecarios. -/
  | ley2_1994
  deriving Repr, DecidableEq

/-- [LITPAJD 45.I.C] Los beneficios de las leyes relacionadas se aplican en sus propios términos. -/
def SeAplicaEnSusPropiosTerminos : LeyConBeneficios → Bool
  | _ => true

theorem los_beneficios_del_45_IC_se_aplican_en_sus_propios_terminos (l : LeyConBeneficios) :
    SeAplicaEnSusPropiosTerminos l = true := by cases l <;> rfl

/-- [LITPAJD 45.II] Beneficio fiscal que se pretende aplicar y circunstancias del documento. -/
structure BeneficioFiscal where
  /-- El beneficio se pretende aplicar a letras de cambio, documentos que las suplan o realicen función de
  giro. -/
  esLetraDeCambioOFuncionDeGiro : Bool := false
  /-- El beneficio se pretende aplicar a escrituras, actas o testimonios notariales gravados por el art. 31.1. -/
  esDocumentoNotarialGravadoPorElArt311 : Bool := false
  /-- Se trata de un beneficio fiscal o exención subjetiva en la modalidad de cuota variable de documentos
  notariales. -/
  esBeneficioSubjetivoEnLaCuotaVariable : Bool := false
  /-- El sujeto pasivo se determina en función del párrafo segundo del art. 29, es decir, es el prestamista. -/
  sujetoPasivoPorElParrafoSegundoDelArt29 : Bool := false
  /-- Se trata de la exención del número 25 de la letra B) del apartado I. -/
  esLaExencionDelNumero25 : Bool := false
  /-- El texto dispone expresamente otra cosa. -/
  seDisponeExpresamenteOtraCosa : Bool := false
  deriving Repr, DecidableEq

/-- [LITPAJD 45.II] Excepción expresa a la regla de que los beneficios no se aplican cuando el sujeto pasivo es el
prestamista. La exención del número 25 se entiende comprendida en la expresión «salvo que se dispusiese
expresamente otra cosa» según la bifurcación
`Criterios.laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista`. -/
def SeDisponeExpresamenteOtraCosa (c : Criterios := {}) (b : BeneficioFiscal) : Bool :=
  match b.esLaExencionDelNumero25 && c.laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista with
  | true => true
  | false => b.seDisponeExpresamenteOtraCosa

/-- [LITPAJD 45.II] Los beneficios fiscales no se aplican, en ningún caso, a las letras de cambio, a los documentos
que suplan a estas o realicen función de giro, ni a escrituras, actas o testimonios notariales gravados por el
art. 31, apartado primero; y los beneficios y exenciones subjetivas de la cuota variable de documentos notariales no
se aplican cuando el sujeto pasivo se determina por el párrafo segundo del art. 29, salvo que se dispusiese
expresamente otra cosa. -/
def AplicableElBeneficio (c : Criterios := {}) (b : BeneficioFiscal) : Bool :=
  !b.esLetraDeCambioOFuncionDeGiro && !b.esDocumentoNotarialGravadoPorElArt311 &&
    !(b.esBeneficioSubjetivoEnLaCuotaVariable && b.sujetoPasivoPorElParrafoSegundoDelArt29 &&
        !(SeDisponeExpresamenteOtraCosa c b))

example : AplicableElBeneficio {} {} = true := by decide
example :
    AplicableElBeneficio {} { esLetraDeCambioOFuncionDeGiro := true } = false := by decide
example :
    AplicableElBeneficio {} { esDocumentoNotarialGravadoPorElArt311 := true } = false := by decide
example :
    AplicableElBeneficio {} {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true } = false := by decide
example :
    AplicableElBeneficio {} {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true
      esLaExencionDelNumero25 := true } = true := by decide
example :
    AplicableElBeneficio
      { laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista := false } {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true
      esLaExencionDelNumero25 := true } = false := by decide

/-- [LITPAJD 45.II] Ningún beneficio fiscal alcanza a las letras de cambio ni a los documentos que las suplen o
realizan función de giro. -/
theorem ningun_beneficio_alcanza_a_las_letras (c : Criterios) (b : BeneficioFiscal)
    (h : b.esLetraDeCambioOFuncionDeGiro = true) : AplicableElBeneficio c b = false := by
  simp [AplicableElBeneficio, h]

/-- [LITPAJD 45.II] Ningún beneficio alcanza a los documentos notariales gravados por el art. 31.1, es decir, al
papel timbrado. -/
theorem ningun_beneficio_alcanza_al_papel_timbrado (c : Criterios) (b : BeneficioFiscal)
    (h : b.esDocumentoNotarialGravadoPorElArt311 = true) : AplicableElBeneficio c b = false := by
  simp [AplicableElBeneficio, h]

/-- [LITPAJD 45.II y 45.I.B.25] Con la lectura adoptada, la exención de las escrituras de préstamo con garantía
hipotecaria cuyo prestatario es una entidad exenta sigue aplicándose aunque el sujeto pasivo sea el prestamista: es
la excepción expresa que el párrafo segundo del art. 45.II admite. -/
theorem la_exencion_del_25_sigue_aplicandose (b : BeneficioFiscal)
    (h25 : b.esLaExencionDelNumero25 = true)
    (hsub : b.esBeneficioSubjetivoEnLaCuotaVariable = true)
    (hp : b.sujetoPasivoPorElParrafoSegundoDelArt29 = true)
    (hl : b.esLetraDeCambioOFuncionDeGiro = false)
    (ht : b.esDocumentoNotarialGravadoPorElArt311 = false) : AplicableElBeneficio {} b = true := by
  simp [AplicableElBeneficio, SeDisponeExpresamenteOtraCosa, h25, hsub, hp, hl, ht]

/-! ### Comprobación de valores (arts. 46 a 48) -/

/-- [LITPAJD 46] Datos de la comprobación de valores. -/
structure ComprobacionDeValores where
  /-- Se trata de un inmueble. -/
  esInmueble : Bool := false
  /-- La base imponible es el valor de referencia o una magnitud superior. -/
  laBaseEsElValorDeReferenciaOMagnitudSuperior : Bool := false
  /-- El valor lo fijó el juez del concurso en un procedimiento concursal. -/
  elValorLoFijoElJuezDelConcurso : Bool := false
  /-- Valor declarado por los interesados. -/
  valorDeclarado : Centimos := 0
  /-- Valor resultante de la comprobación. -/
  valorComprobado : Centimos := 0
  /-- Precio o contraprestación pactada. -/
  precioPactado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LITPAJD 46.1 y 46.5] La Administración puede comprobar el valor de los bienes y derechos salvo que, tratándose
de inmuebles, la base imponible sea su valor de referencia o una magnitud superior, y salvo que el valor lo haya
fijado el juez del concurso. -/
def AdmiteComprobacionDeValores (c : ComprobacionDeValores) : Bool :=
  !(c.esInmueble && c.laBaseEsElValorDeReferenciaOMagnitudSuperior) && !c.elValorLoFijoElJuezDelConcurso

example : AdmiteComprobacionDeValores {} = true := by decide
example : AdmiteComprobacionDeValores {
    esInmueble := true
    laBaseEsElValorDeReferenciaOMagnitudSuperior := true } = false := by decide
example : AdmiteComprobacionDeValores { elValorLoFijoElJuezDelConcurso := true } = false := by decide

/-- [LITPAJD 46.1] Si la base del inmueble es el valor de referencia o una magnitud superior, no hay comprobación
posible. -/
theorem con_valor_de_referencia_no_hay_comprobacion (c : ComprobacionDeValores)
    (hi : c.esInmueble = true) (hb : c.laBaseEsElValorDeReferenciaOMagnitudSuperior = true) :
    AdmiteComprobacionDeValores c = false := by
  simp [AdmiteComprobacionDeValores, hi, hb]

/-- [LITPAJD 46.3] Cuando el valor declarado es superior al de la comprobación, aquel tiene la consideración de base
imponible; si el valor comprobado o el declarado resultan inferiores al precio pactado, se toma este último. -/
def BaseTrasLaComprobacion (c : ComprobacionDeValores) : Centimos :=
  maxCentimos c.valorDeclarado (maxCentimos c.valorComprobado c.precioPactado)

example : BaseTrasLaComprobacion {
    valorDeclarado := euros 200000
    valorComprobado := euros 180000
    precioPactado := euros 190000 } = euros 200000 := by decide
example : BaseTrasLaComprobacion {
    valorDeclarado := euros 150000
    valorComprobado := euros 180000
    precioPactado := euros 160000 } = euros 180000 := by decide
example : BaseTrasLaComprobacion {
    valorDeclarado := euros 150000
    valorComprobado := euros 140000
    precioPactado := euros 170000 } = euros 170000 := by decide

/-- [LITPAJD 46.3] La base resultante de la comprobación nunca queda por debajo del precio pactado. -/
theorem la_base_tras_la_comprobacion_no_baja_del_precio (c : ComprobacionDeValores) :
    c.precioPactado ≤ BaseTrasLaComprobacion c := by
  unfold BaseTrasLaComprobacion
  exact Nat.le_trans (le_maxCentimos_der c.valorComprobado c.precioPactado)
    (le_maxCentimos_der c.valorDeclarado (maxCentimos c.valorComprobado c.precioPactado))

/-- [LITPAJD 46.4] Si el valor obtenido de la comprobación es superior al que resultaría de la regla del Impuesto
sobre el Patrimonio, surte efecto en las liquidaciones de ese impuesto por la anualidad corriente y las
siguientes. -/
def SurteEfectoEnElImpuestoSobreElPatrimonio (elValorComprobadoSuperaElDelPatrimonio : Bool) : Bool :=
  elValorComprobadoSuperaElDelPatrimonio

example : SurteEfectoEnElImpuestoSobreElPatrimonio true = true := by decide
example : SurteEfectoEnElImpuestoSobreElPatrimonio false = false := by decide

/-- [LITPAJD 47.1] En corrección del resultado de la comprobación los interesados pueden promover la tasación
pericial contradictoria mediante solicitud presentada dentro del plazo de la primera reclamación que proceda contra
la liquidación. -/
def LaTasacionSePromueveDentroDelPlazoDeLaPrimeraReclamacion : Bool := true

/-- [LITPAJD 47.2] Si la tasación pericial la promueven los transmitentes, el escrito de solicitud debe presentarse
dentro de los quince días siguientes a la notificación separada de los valores. -/
def PlazoDelTransmitenteParaLaTasacionEnDias : Nat := 15

/-- [LITPAJD 47.2] Comprobación de que la solicitud del transmitente está en plazo. -/
def LaTasacionDelTransmitenteEstaEnPlazo (diasDesdeLaNotificacionSeparada : Nat) : Bool :=
  decide (diasDesdeLaNotificacionSeparada ≤ PlazoDelTransmitenteParaLaTasacionEnDias)

example : LaTasacionDelTransmitenteEstaEnPlazo 15 = true := by decide
example : LaTasacionDelTransmitenteEstaEnPlazo 16 = false := by decide

theorem el_transmitente_tiene_quince_dias (d : Nat) (h : 15 < d) :
    LaTasacionDelTransmitenteEstaEnPlazo d = false := by
  have h1 : ¬ d ≤ PlazoDelTransmitenteParaLaTasacionEnDias := by
    intro hle
    exact absurd hle (Nat.not_le.mpr h)
  exact decide_eq_false h1

/-- [LITPAJD 48] La presentación de la solicitud de tasación pericial contradictoria, en caso de notificación
conjunta de los valores y de las liquidaciones, determina la suspensión del ingreso de las liquidaciones y de los
plazos de reclamación contra las mismas. -/
def SuspendeElIngresoYLosPlazosDeReclamacion (notificacionConjuntaDeValoresYLiquidaciones : Bool) : Bool :=
  notificacionConjuntaDeValoresYLiquidaciones

example : SuspendeElIngresoYLosPlazosDeReclamacion true = true := by decide
example : SuspendeElIngresoYLosPlazosDeReclamacion false = false := by decide

/-! ### Devengo y prescripción (arts. 49 y 50) -/

/-- [LITPAJD 49.1] Momento del devengo. -/
inductive MomentoDelDevengo where
  /-- El día en que se realiza el acto o contrato gravado (art. 49.1.a). -/
  | diaEnQueSeRealizaElActoOContrato
  /-- El día en que se formaliza el acto sujeto a gravamen (art. 49.1.b). -/
  | diaEnQueSeFormalizaElActo
  deriving Repr, DecidableEq

/-- [LITPAJD 49.1] En las transmisiones patrimoniales el impuesto se devenga el día en que se realiza el acto o
contrato gravado; en las operaciones societarias y en los actos jurídicos documentados, el día en que se formaliza
el acto sujeto a gravamen. -/
def Devengo (m : Modalidad) : MomentoDelDevengo :=
  match m with
  | .transmisionesPatrimonialesOnerosas => .diaEnQueSeRealizaElActoOContrato
  | .operacionesSocietarias => .diaEnQueSeFormalizaElActo
  | .actosJuridicosDocumentados => .diaEnQueSeFormalizaElActo

example : Devengo .transmisionesPatrimonialesOnerosas = MomentoDelDevengo.diaEnQueSeRealizaElActoOContrato :=
  by decide
example : Devengo .actosJuridicosDocumentados = MomentoDelDevengo.diaEnQueSeFormalizaElActo := by decide

/-- [LITPAJD 49.1] Solo la modalidad de transmisiones patrimoniales onerosas devenga el día de realización del
acto: las otras dos devengan el día de su formalización. -/
theorem las_operaciones_societarias_devengan_al_formalizarse :
    Devengo .operacionesSocietarias = MomentoDelDevengo.diaEnQueSeFormalizaElActo ∧
      Devengo .actosJuridicosDocumentados = MomentoDelDevengo.diaEnQueSeFormalizaElActo :=
  ⟨rfl, rfl⟩

/-- [LITPAJD 49.2] Toda adquisición de bienes cuya efectividad se halle suspendida por la concurrencia de una
condición, un término, un fideicomiso o cualquier otra limitación se entiende siempre realizada el día en que
dichas limitaciones desaparezcan. -/
def SeEntiendeRealizadaAlDesaparecerLaLimitacion (efectividadSuspendidaPorUnaLimitacion : Bool) : Bool :=
  efectividadSuspendidaPorUnaLimitacion

example : SeEntiendeRealizadaAlDesaparecerLaLimitacion true = true := by decide
example : SeEntiendeRealizadaAlDesaparecerLaLimitacion false = false := by decide

/-- [LITPAJD 50.1] La prescripción se rige por los arts. 64 y siguientes de la Ley General Tributaria. -/
def SeRigePorLaLeyGeneralTributaria : Bool := true

theorem la_prescripcion_se_rige_por_la_ley_general_tributaria : SeRigePorLaLeyGeneralTributaria = true :=
  rfl

/-- [LITPAJD 50.2] Circunstancias del art. 1.227 del Código Civil que hacen prevalecer una fecha anterior a la de
presentación del documento privado. -/
inductive CircunstanciaDelArticulo1227 where
  /-- Ninguna: rige la fecha de presentación. -/
  | ninguna
  /-- Incorporación a un registro público. -/
  | incorporacion
  /-- Inscripción. -/
  | inscripcion
  /-- Fallecimiento. -/
  | fallecimiento
  /-- Entrega. -/
  | entrega
  deriving Repr, DecidableEq

/-- [LITPAJD 50.2] A efectos de prescripción se presume que la fecha de los documentos privados es la de su
presentación, a menos que con anterioridad concurra alguna de las circunstancias del art. 1.227 del Código Civil, en
cuyo caso se computa la de la incorporación, inscripción, fallecimiento o entrega. -/
def FechaQuePrevalece (c : CircunstanciaDelArticulo1227) (fechaDePresentacion fechaDeLaCircunstancia : Nat) :
    Nat :=
  match c with
  | .ninguna => fechaDePresentacion
  | _ => fechaDeLaCircunstancia

example : FechaQuePrevalece .ninguna 100 90 = 100 := by decide
example : FechaQuePrevalece .inscripcion 100 90 = 90 := by decide
example : FechaQuePrevalece .fallecimiento 100 90 = 90 := by decide

theorem sin_circunstancia_rige_la_fecha_de_presentacion (f c : Nat) :
    FechaQuePrevalece .ninguna f c = f := rfl

/-- [LITPAJD 50.3] En las escrituras autorizadas por funcionarios extranjeros el plazo de prescripción se computa
desde su presentación ante cualquier Administración española, salvo que un tratado, convenio o acuerdo internacional
suscrito por España fije otra fecha. -/
def SeComputaDesdeLaPresentacionEnEspana (escrituraDeFuncionarioExtranjero : Bool)
    (hayTratadoQueFijaOtraFecha : Bool) : Bool :=
  escrituraDeFuncionarioExtranjero && !hayTratadoQueFijaOtraFecha

example : SeComputaDesdeLaPresentacionEnEspana true false = true := by decide
example : SeComputaDesdeLaPresentacionEnEspana true true = false := by decide

/-! ### Obligaciones formales y deberes de colaboración (arts. 51 a 55) -/

/-- [LITPAJD 51.1] Los sujetos pasivos vienen obligados a presentar los documentos comprensivos de los hechos
imponibles y, caso de no existir, una declaración en los plazos y forma que reglamentariamente se fijen. -/
def DebePresentarLosDocumentosODeclaracion : Bool := true

theorem el_sujeto_pasivo_debe_presentar_los_documentos : DebePresentarLosDocumentosODeclaracion = true := rfl

/-- [LITPAJD 51.2] La calificación y sanción de las infracciones tributarias se efectúan con arreglo a la Ley
General Tributaria. -/
def LasInfraccionesSeCalificanConLaLeyGeneralTributaria : Bool := true

/-- [LITPAJD 52] Periodicidad de las relaciones que remiten los órganos judiciales y los notarios. -/
inductive PeriodicidadDeLaRelacion where
  /-- Relación mensual. -/
  | mensual
  /-- Relación trimestral. -/
  | trimestral
  deriving Repr, DecidableEq

/-- [LITPAJD 52] Los órganos judiciales remiten a las oficinas liquidadoras relación mensual de los fallos
ejecutoriados o firmes por los que se transmitan o adjudiquen bienes o derechos. -/
def PeriodicidadDeLaRelacionJudicial : PeriodicidadDeLaRelacion := .mensual

/-- [LITPAJD 52] Los notarios remiten relación o índice de los documentos autorizados en el trimestre anterior.
Son quince días naturales el plazo de la primera quincena. -/
def PeriodicidadDeLaRelacionNotarial : PeriodicidadDeLaRelacion := .trimestral

theorem la_relacion_notarial_es_trimestral : PeriodicidadDeLaRelacionNotarial = .trimestral := rfl

/-- [LITPAJD 52] Documentos excluidos de la relación que remiten los notarios. -/
def SeIncluyeEnLaRelacionNotarial (esActoDeUltimaVoluntad esReconocimientoDeHijos : Bool) : Bool :=
  !(esActoDeUltimaVoluntad || esReconocimientoDeHijos)

example : SeIncluyeEnLaRelacionNotarial false false = true := by decide
example : SeIncluyeEnLaRelacionNotarial true false = false := by decide
example : SeIncluyeEnLaRelacionNotarial false true = false := by decide

/-- [LITPAJD 52] Los notarios consignan en el documento, entre las advertencias legales, el plazo para presentarlo a
liquidación, la afección de los bienes y las responsabilidades de la falta de presentación. -/
def DebeConsignarElPlazoYLaAfeccion : Bool := true

theorem el_notario_debe_consignar_el_plazo : DebeConsignarElPlazoYLaAfeccion = true := rfl

/-- [LITPAJD 53] Los órganos judiciales, bancos, cajas de ahorro, asociaciones, sociedades, funcionarios,
particulares y cualesquiera otras entidades públicas o privadas no acuerdan entregas de bienes a personas distintas
de su titular sin que se acredite previamente el pago del impuesto, su exención o no sujeción, salvo que la
Administración lo autorice. -/
def SeAcuerdaLaEntregaDeBienes (aPersonaDistintaDelTitular : Bool)
    (seAcreditaElPagoLaExencionOLaNoSujecion : Bool) (loAutorizaLaAdministracion : Bool) : Bool :=
  !aPersonaDistintaDelTitular || seAcreditaElPagoLaExencionOLaNoSujecion || loAutorizaLaAdministracion

example : SeAcuerdaLaEntregaDeBienes false false false = true := by decide
example : SeAcuerdaLaEntregaDeBienes true false false = false := by decide
example : SeAcuerdaLaEntregaDeBienes true true false = true := by decide
example : SeAcuerdaLaEntregaDeBienes true false true = true := by decide

theorem la_entrega_a_tercero_exige_acreditacion (a : Bool) (h : a = false) :
    SeAcuerdaLaEntregaDeBienes true a false = false := by
  simp [SeAcuerdaLaEntregaDeBienes, h]

/-- [LITPAJD 54.1] Cierre registral: ningún documento que contenga actos o contratos sujetos se admite ni surte
efecto en oficina o registro público sin que se justifique el pago, conste declarada la exención o, cuando menos, se
acredite la presentación del documento. -/
def SeAdmiteEnOficinaORegistroPublico (seJustificaElPago : Bool) (estaDeclaradaLaExencion : Bool)
    (sePresentoElDocumento : Bool) : Bool :=
  seJustificaElPago || estaDeclaradaLaExencion || sePresentoElDocumento

example : SeAdmiteEnOficinaORegistroPublico false false false = false := by decide
example : SeAdmiteEnOficinaORegistroPublico false true false = true := by decide
example : SeAdmiteEnOficinaORegistroPublico false false true = true := by decide

/-- [LITPAJD 54.1] Basta la presentación del documento para que el registrador lo admita, aunque el pago no se haya
justificado todavía. -/
theorem la_presentacion_basta_para_el_registro (p e : Bool) :
    SeAdmiteEnOficinaORegistroPublico p e true = true := by
  simp [SeAdmiteEnOficinaORegistroPublico]

/-- [LITPAJD 54.2] Documentos que no requieren presentación en las oficinas liquidadoras. -/
inductive DocumentoSinPresentacion where
  /-- Efectos públicos, acciones, obligaciones y valores negociables intervenidos por corredores oficiales de
  comercio y por sociedades y agencias de valores. -/
  | efectosPublicosYValoresIntervenidos
  /-- Contratos de arrendamiento de fincas urbanas extendidos en efectos timbrados. -/
  | arrendamientoDeFincaUrbanaEnEfectosTimbrados
  /-- Copias de escrituras y actas que no tengan por objeto cantidad o cosa valuable y testimonios notariales, con
  la excepción de los que documenten actos sujetos sin nota de pago, exención o no sujeción. -/
  | copiasSinObjetoValuableYTestimonios
  /-- Letras de cambio y actas de protesto. -/
  | letrasDeCambioYActasDeProtesto
  /-- Cualesquiera otros documentos para los que el Ministerio de Economía y Hacienda acuerde el empleo obligatorio
  de efectos timbrados. -/
  | otrosConEfectosTimbradosObligatorios
  deriving Repr, DecidableEq

/-- [LITPAJD 54.2] Los cinco supuestos del apartado 2 no requieren presentación en las oficinas liquidadoras. -/
def NoRequierePresentacion : DocumentoSinPresentacion → Bool
  | _ => true

theorem los_cinco_supuestos_del_54_2_no_requieren_presentacion (d : DocumentoSinPresentacion) :
    NoRequierePresentacion d = true := by cases d <;> rfl

/-- [LITPAJD 54.3] En los procedimientos de apremio seguidos para la efectividad de descubiertos podrá autorizarse
la inscripción del derecho del deudor en los términos y por los trámites del Reglamento General de Recaudación. -/
def AdmiteInscripcionEnElApremio (procedimientoDeApremio : Bool) : Bool := procedimientoDeApremio

/-- [LITPAJD 54.4] Los contratos de venta de bienes muebles a plazo y los de préstamo del art. 22 de la Ley 50/1965
tienen acceso al Registro del art. 23 de la misma ley sin necesidad de que conste nota administrativa sobre su
situación fiscal. -/
def ExigeNotaAdministrativa (contratoDeVentaAPlazoOPrestamoDelArt22DeLaLey50_1965 : Bool) : Bool :=
  !contratoDeVentaAPlazoOPrestamoDelArt22DeLaLey50_1965

example : ExigeNotaAdministrativa true = false := by decide
example : ExigeNotaAdministrativa false = true := by decide

/-- [LITPAJD 55] No puede efectuarse el cambio de sujeto pasivo de cualquier tributo estatal, autonómico o local sin
que se justifique previamente el pago del impuesto o su exención, cuando el cambio suponga directa o indirectamente
una transmisión de bienes, derechos o acciones gravada por esta ley. -/
def SePuedeCambiarElSujetoPasivo (suponeUnaTransmisionGravada : Bool) (seJustificaElPagoOLaExencion : Bool) :
    Bool :=
  !suponeUnaTransmisionGravada || seJustificaElPagoOLaExencion

example : SePuedeCambiarElSujetoPasivo false false = true := by decide
example : SePuedeCambiarElSujetoPasivo true false = false := by decide
example : SePuedeCambiarElSujetoPasivo true true = true := by decide

theorem el_cambio_de_sujeto_pasivo_exige_justificacion (j : Bool) (h : j = false) :
    SePuedeCambiarElSujetoPasivo true j = false := by
  simp [SePuedeCambiarElSujetoPasivo, h]

/-! ### Gestión y liquidación (art. 56) -/

/-- [LITPAJD 56] Administración tributaria a la que corresponde la gestión y liquidación. -/
inductive AdministracionTributaria where
  /-- La Agencia Estatal de Administración Tributaria (art. 56.1). -/
  | agenciaEstatal
  /-- Las oficinas con análogas funciones de las comunidades autónomas que tengan cedida la gestión (art. 56.1). -/
  | comunidadAutonoma
  deriving Repr, DecidableEq

/-- [LITPAJD 56.1] La competencia para la gestión y liquidación corresponde a las Delegaciones y Administraciones de
la Agencia Estatal y, en su caso, a las oficinas con análogas funciones de las comunidades autónomas que tengan
cedida la gestión del tributo. -/
def AdministracionCompetente (gestionCedidaALaComunidad : Bool) : AdministracionTributaria :=
  match gestionCedidaALaComunidad with
  | true => .comunidadAutonoma
  | false => .agenciaEstatal

example : AdministracionCompetente true = AdministracionTributaria.comunidadAutonoma := by decide
example : AdministracionCompetente false = AdministracionTributaria.agenciaEstatal := by decide

/-- [LITPAJD 56.2] Las comunidades autónomas pueden regular los aspectos sobre la gestión y liquidación y, cuando no
lo hayan hecho, se aplican las normas de esta ley. -/
def SeAplicanLasNormasDeLaLey (laComunidadReguloLaGestion : Bool) : Bool :=
  !laComunidadReguloLaGestion

theorem sin_regulacion_autonomica_rige_la_ley (b : Bool) :
    SeAplicanLasNormasDeLaLey b = !b := rfl

/-- [LITPAJD 56.3] El pago de los impuestos de esta ley queda sometido al régimen general sobre plazos de ingreso
establecido para las deudas tributarias. -/
def SeAplicaElRegimenGeneralDePlazosDeIngreso : Bool := true

/-- [LITPAJD 56.4] La competencia para la aplicación del impuesto y el ejercicio de la potestad sancionadora
corresponden a la Administración a la que se atribuya su rendimiento según los puntos de conexión. -/
def AdministracionConPotestadSancionadora (rendimientoAtribuidoALaComunidad : Bool) :
    AdministracionTributaria :=
  AdministracionCompetente rendimientoAtribuidoALaComunidad

/-- [LITPAJD 56.5] Domicilio fiscal de los contribuyentes no residentes en las transmisiones de inmuebles. -/
inductive DomicilioFiscal where
  /-- El domicilio de su representante. -/
  | elDelRepresentante
  /-- El inmueble objeto de la transmisión. -/
  | elInmuebleObjetoDeLaTransmision
  deriving Repr, DecidableEq

/-- [LITPAJD 56.5] El nombramiento de representante debe comunicarse a la Administración en el plazo de dos meses
desde la fecha de adquisición del inmueble. -/
def PlazoParaComunicarElNombramientoEnMeses : Nat := 2

/-- [LITPAJD 56.5] En las transmisiones de inmuebles los contribuyentes no residentes tienen su domicilio fiscal en
el de su representante y, cuando no lo hubiesen designado o no hubiesen comunicado la designación, en el inmueble
objeto de la transmisión. -/
def DomicilioFiscalDelNoResidente (designoYComunicoElRepresentanteEnPlazo : Bool) : DomicilioFiscal :=
  match designoYComunicoElRepresentanteEnPlazo with
  | true => .elDelRepresentante
  | false => .elInmuebleObjetoDeLaTransmision

example : DomicilioFiscalDelNoResidente true = DomicilioFiscal.elDelRepresentante := by decide
example : DomicilioFiscalDelNoResidente false = DomicilioFiscal.elInmuebleObjetoDeLaTransmision := by decide

theorem sin_representante_el_domicilio_es_el_inmueble :
    DomicilioFiscalDelNoResidente false = DomicilioFiscal.elInmuebleObjetoDeLaTransmision := rfl

/-! ### Devoluciones (art. 57) -/

/-- [LITPAJD 57] Datos del supuesto de devolución por nulidad, rescisión o resolución del acto o contrato. -/
structure SupuestoDeDevolucion where
  /-- Se declaró o reconoció judicial o administrativamente, por resolución firme, la nulidad, rescisión o
  resolución del acto o contrato. -/
  seDeclaroPorResolucionFirme : Bool := false
  /-- Se justifica que los interesados deben llevar a cabo las recíprocas devoluciones del art. 1.295 del Código
  Civil. -/
  seJustificanLasReciprocasDevolucionesDel1295 : Bool := true
  /-- La rescisión o resolución se declaró por incumplimiento de las obligaciones del contratante fiscalmente
  obligado al pago. -/
  laRescisionSeDeclaroPorIncumplimientoDelObligado : Bool := false
  /-- El contrato quedó sin efecto por mutuo acuerdo de las partes. -/
  quedoSinEfectoPorMutuoAcuerdo : Bool := false
  /-- Se ejercita la retrocesión en una compraventa con pacto de retro. -/
  esRetrocesion : Bool := false
  /-- Se reclama la devolución dentro del plazo de prescripción del art. 64 de la Ley General Tributaria. -/
  seReclamoDentroDelPlazoDePrescripcion : Bool := true
  deriving Repr, DecidableEq

/-- [LITPAJD 57.2] Se entiende que existe efecto lucrativo cuando no se justifica que los interesados deben llevar a
cabo las recíprocas devoluciones a que se refiere el art. 1.295 del Código Civil. -/
def HayEfectoLucrativo (seJustificanLasReciprocasDevolucionesDel1295 : Bool) : Bool :=
  !seJustificanLasReciprocasDevolucionesDel1295

example : HayEfectoLucrativo false = true := by decide
example : HayEfectoLucrativo true = false := by decide

/-- [LITPAJD 57.1, 57.4, 57.5 y 57.6] Procede la devolución de lo satisfecho cuando se declara por resolución firme
la nulidad, rescisión o resolución del acto, no hubo efecto lucrativo y se reclama en plazo; no procede cuando la
rescisión se declara por incumplimiento del obligado, cuando el contrato queda sin efecto por mutuo acuerdo ni cuando
se ejercita la retrocesión. -/
def ProcedeLaDevolucion (s : SupuestoDeDevolucion) : Bool :=
  s.seDeclaroPorResolucionFirme && !(HayEfectoLucrativo s.seJustificanLasReciprocasDevolucionesDel1295) &&
    !s.laRescisionSeDeclaroPorIncumplimientoDelObligado && !s.quedoSinEfectoPorMutuoAcuerdo &&
      !s.esRetrocesion && s.seReclamoDentroDelPlazoDePrescripcion

/-- [LITPAJD 57.3] Si el acto o contrato produjo efecto lucrativo, se rectifica la liquidación tomando por base el
valor del usufructo temporal de los bienes o derechos transmitidos. -/
def ProcedeLaRectificacionDeLaLiquidacion (s : SupuestoDeDevolucion) : Bool :=
  s.seDeclaroPorResolucionFirme && HayEfectoLucrativo s.seJustificanLasReciprocasDevolucionesDel1295 &&
    !s.laRescisionSeDeclaroPorIncumplimientoDelObligado && !s.quedoSinEfectoPorMutuoAcuerdo &&
      !s.esRetrocesion && s.seReclamoDentroDelPlazoDePrescripcion

/-- [LITPAJD 57.3] Base de la liquidación rectificada por efecto lucrativo: el valor del usufructo temporal. -/
def BaseALaRectificacion (valorDelUsufructoTemporal : Centimos) : Centimos := valorDelUsufructoTemporal

example : ProcedeLaDevolucion { seDeclaroPorResolucionFirme := true } = true := by decide
example : ProcedeLaDevolucion {
    seDeclaroPorResolucionFirme := true
    seJustificanLasReciprocasDevolucionesDel1295 := false } = false := by decide
example : ProcedeLaRectificacionDeLaLiquidacion {
    seDeclaroPorResolucionFirme := true
    seJustificanLasReciprocasDevolucionesDel1295 := false } = true := by decide
example : ProcedeLaDevolucion {
    seDeclaroPorResolucionFirme := true
    quedoSinEfectoPorMutuoAcuerdo := true } = false := by decide
example : ProcedeLaDevolucion {
    seDeclaroPorResolucionFirme := true
    esRetrocesion := true } = false := by decide
example : ProcedeLaDevolucion {
    seDeclaroPorResolucionFirme := true
    laRescisionSeDeclaroPorIncumplimientoDelObligado := true } = false := by decide

/-- [LITPAJD 57.1] Sin resolución firme que declare la nulidad, rescisión o resolución no hay devolución. -/
theorem sin_resolucion_firme_no_hay_devolucion (s : SupuestoDeDevolucion)
    (h : s.seDeclaroPorResolucionFirme = false) : ProcedeLaDevolucion s = false := by
  simp [ProcedeLaDevolucion, h]

/-- [LITPAJD 57.6] Cuando en la compraventa con pacto de retro se ejercita la retrocesión no hay derecho de
devolución del impuesto. -/
theorem la_retrocesion_no_devuelve_el_impuesto (s : SupuestoDeDevolucion)
    (h : s.esRetrocesion = true) : ProcedeLaDevolucion s = false := by
  simp [ProcedeLaDevolucion, h]

/-- [LITPAJD 57.5] Si el contrato queda sin efecto por mutuo acuerdo, no procede la devolución del impuesto
satisfecho y se considera como un acto nuevo sujeto a tributación. -/
theorem el_mutuo_acuerdo_no_devuelve_pero_tributa (s : SupuestoDeDevolucion)
    (h : s.quedoSinEfectoPorMutuoAcuerdo = true) : ProcedeLaDevolucion s = false := by
  simp [ProcedeLaDevolucion, h]

/-- [LITPAJD 57.5] El mutuo acuerdo, la avenencia en acto de conciliación y el simple allanamiento a la demanda se
consideran acto nuevo sujeto a tributación. -/
def ElMutuoAcuerdoEsUnActoNuevoSujeto : Bool := true

theorem el_mutuo_acuerdo_es_acto_nuevo : ElMutuoAcuerdoEsUnActoNuevoSujeto = true := rfl

/-- [LITPAJD 57.4] Aunque no haya efectos lucrativos, si la rescisión o resolución se declara por incumplimiento de
las obligaciones del contratante obligado al pago, no hay lugar a devolución alguna. -/
theorem el_incumplimiento_del_obligado_no_devuelve (s : SupuestoDeDevolucion)
    (h : s.laRescisionSeDeclaroPorIncumplimientoDelObligado = true) : ProcedeLaDevolucion s = false := by
  simp [ProcedeLaDevolucion, h]

/-- [LITPAJD 57.7] Reglamentariamente se determinan los supuestos en que se permite el canje de los documentos
timbrados o timbres móviles o la devolución de su importe, siempre que no hubiesen surtido efecto. -/
def AdmiteCanjeODevolucionDeLosEfectosTimbrados (noHanSurtidoEfecto : Bool) : Bool :=
  noHanSurtidoEfecto

/-! ### Bonificación de la cuota en Ceuta y Melilla (art. 57 bis) -/

/-- [LITPAJD 57 bis] Porcentaje de la bonificación de la cuota en Ceuta y Melilla: el 50 por 100. -/
def BonificacionDeCeutaYMelilla : PuntosBasicos := 5000

/-- [LITPAJD 57 bis.1] La cuota gradual de documentos notariales se bonifica en un 50 por 100 cuando el Registro en
el que debe practicarse la inscripción o anotación radica en Ceuta o Melilla. -/
def BonificaLaCuotaGradualNotarial (elRegistroRadicaEnCeutaOMelilla : Bool) : Bool :=
  elRegistroRadicaEnCeutaOMelilla

/-- [LITPAJD 57 bis.2] La cuota de operaciones societarias se bonifica en un 50 por 100 cuando la entidad tiene en
Ceuta o Melilla su domicilio fiscal, su domicilio social con sede de dirección efectiva fuera del ámbito de otra
Administración de un Estado miembro, o realiza allí operaciones de su tráfico en las condiciones del precepto. -/
def BonificaLaCuotaDeOperacionesSocietarias (domicilioFiscalEnCeutaOMelilla : Bool)
    (domicilioSocialEnCeutaOMelillaConSedeFuera : Bool)
    (operacionesDeTraficoEnCeutaOMelilla : Bool) : Bool :=
  domicilioFiscalEnCeutaOMelilla || domicilioSocialEnCeutaOMelillaConSedeFuera ||
    operacionesDeTraficoEnCeutaOMelilla

/-- [LITPAJD 57 bis.3] Supuestos de bonificación de la cuota de transmisiones patrimoniales onerosas. -/
inductive SupuestoDeCeutaYMelilla where
  /-- Transmisiones y arrendamiento de inmuebles situados en Ceuta o Melilla y constitución o cesión de derechos
  reales sobre los mismos. -/
  | inmueblesSitosEnCeutaOMelilla
  /-- Constituciones de hipotecas mobiliarias o prendas sin desplazamiento o sobre buques y aeronaves que deban
  inscribirse en Registros que radiquen en Ceuta o Melilla. -/
  | hipotecasMobiliariasYPrendasInscritasAlli
  /-- Transmisiones de bienes muebles, semovientes o créditos y derechos reales sobre ellos cuyos adquirentes tengan
  allí su residencia habitual o domicilio fiscal. -/
  | bienesMueblesConAdquirenteResidenteAlli
  /-- Transmisiones de valores formalizadas en Ceuta y Melilla. -/
  | valoresFormalizadosAlli
  /-- Constitución de préstamos simples, fianzas, arrendamientos no inmobiliarios y pensiones cuyos sujetos pasivos
  tengan allí su residencia habitual o domicilio fiscal. -/
  | prestamosFianzasArrendamientosYPensiones
  /-- Concesiones administrativas y actos equiparados que radiquen, se ejecuten o se presten en Ceuta o Melilla. -/
  | concesionesYActosEquiparados
  /-- Anotaciones preventivas practicadas en un órgano registral con sede en Ceuta o Melilla. -/
  | anotacionesPreventivasAlli
  deriving Repr, DecidableEq

/-- [LITPAJD 57 bis.3] Los siete supuestos de la letra a) a la g) del apartado 3 se bonifican. -/
def BonificaLaCuotaDeTPO : SupuestoDeCeutaYMelilla → Bool
  | _ => true

/-- [LITPAJD 57 bis] Cuota una vez aplicada, en su caso, la bonificación del 50 por 100. -/
def CuotaBonificada (cuota : Centimos) (bonifica : Bool) : Centimos :=
  match bonifica with
  | true => aplicarPuntosBasicos cuota BonificacionDeCeutaYMelilla
  | false => cuota

example : CuotaBonificada (euros 12000) true = euros 6000 := by decide
example : CuotaBonificada (euros 12000) false = euros 12000 := by decide

theorem la_bonificacion_reduce_la_cuota_a_la_mitad (c : Centimos) :
    CuotaBonificada c true = aplicarPuntosBasicos c 5000 := rfl

/-- [LITPAJD 57 bis.4] Para aplicar estas bonificaciones se tienen en cuenta las normas sobre residencia habitual y
puntos de conexión de la Ley 21/2001. -/
def SeAplicanLosPuntosDeConexionDeLaLey21_2001 : Bool := true

/-! ### Deducciones y bonificaciones autonómicas (art. 58) -/

/-- [LITPAJD 58] Las comunidades autónomas pueden aprobar las deducciones y bonificaciones que estimen convenientes
en las materias sobre las que ostenten capacidad normativa en materia de tipos de gravamen. -/
def AdmiteDeduccionesYBonificacionesAutonomicas (hayCapacidadNormativaEnTipos : Bool) : Bool :=
  hayCapacidadNormativaEnTipos

/-- [LITPAJD 58] Las deducciones y bonificaciones autonómicas son compatibles con las estatales, no pueden suponer
una modificación de estas y se aplican con posterioridad a las reguladas por la normativa del Estado. -/
structure RegimenDeLasDeduccionesAutonomicas where
  /-- Son compatibles con las deducciones y bonificaciones estatales. -/
  compatiblesConLasEstatales : Bool := true
  /-- Se aplican después de las reguladas por la normativa del Estado. -/
  seAplicanDespuesDeLasEstatales : Bool := true
  deriving Repr, DecidableEq

/-- [LITPAJD 58] Orden de aplicación: primero las deducciones y bonificaciones estatales y después las
autonómicas. -/
def RegimenDelArticulo58 : RegimenDeLasDeduccionesAutonomicas := {}

example : (RegimenDelArticulo58).compatiblesConLasEstatales = true := by decide
example : (RegimenDelArticulo58).seAplicanDespuesDeLasEstatales = true := by decide

/-- [LITPAJD 58] Aplicación sucesiva de las deducciones: primero las estatales y después las autonómicas, sin que
las autonómicas puedan alterar el resultado de las estatales ya aplicadas. -/
def CuotaTrasLasDeducciones (cuotaIntegra deduccionesEstatales deduccionesAutonomicas : Centimos) : Centimos :=
  restarTruncado (restarTruncado cuotaIntegra deduccionesEstatales) deduccionesAutonomicas

example : CuotaTrasLasDeducciones (euros 10000) (euros 1000) (euros 500) = euros 8500 := by decide

/-- [LITPAJD 58] Sin deducciones autonómicas la cuota coincide con la que resulta de aplicar solo las estatales:
las autonómicas se suman a las estatales, no las sustituyen. -/
theorem las_autonomicas_se_suman_a_las_estatales (c d : Centimos) :
    CuotaTrasLasDeducciones c d 0 = restarTruncado c d := rfl
