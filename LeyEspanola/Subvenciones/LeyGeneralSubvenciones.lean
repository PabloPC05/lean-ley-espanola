import LeyEspanola.Subvenciones.Tipos

/-!
# Ley 38/2003, General de Subvenciones, y Reglamento (UE) 2023/2831 *de minimis*

Formaliza los preceptos con regla comprobable de la **Ley 38/2003, de 17 de noviembre, General de
Subvenciones** (LGS), sobre el texto consolidado de `fuentes/es/BOE-A-2003-20977.md`
(BOE-A-2003-20977, consolidado a 03/10/2026), y, en sección aparte, las reglas cuantitativas del
**Reglamento (UE) 2023/2831, de 13 de diciembre de 2023, relativo a las ayudas *de minimis***, que
la LGS no menciona en ningún precepto.

Se formaliza:
* el concepto de subvención ([LGS 2.1]) y los supuestos que no lo son: aportaciones entre
  Administraciones públicas ([LGS 2.2]), cuotas de las entidades locales a las asociaciones de la
  disposición adicional quinta de la Ley 7/1985 ([LGS 2.3]) y las diez letras del apartado 4
  ([LGS 2.4]);
* el ámbito subjetivo ([LGS 3.1], [LGS 3.2], [LGS 3.4]) y las cuatro exclusiones del ámbito
  ([LGS 4]), el orden de fuentes ([LGS 5.1]) y la supletoriedad respecto del derecho de la Unión
  ([LGS 6], [LGS 7.1.b]);
* los principios de gestión ([LGS 8.3]) y los requisitos del otorgamiento: comunicación a la
  Comisión y compatibilidad con el mercado interior ([LGS 9.1]), bases reguladoras aprobadas y
  publicadas ([LGS 9.2], [LGS 9.3]) y los cinco requisitos del apartado 4 ([LGS 9.4]);
* la autorización del Consejo de Ministros para subvenciones de cuantía superior a doce millones de
  euros ([LGS 10.2]);
* la condición de beneficiario ([LGS 11]) y de entidad colaboradora ([LGS 12]);
* las prohibiciones para obtener la condición de beneficiario: las diez letras del apartado 2
  ([LGS 13.2]), las asociaciones del apartado 3 ([LGS 13.3]), la acreditación del cumplimiento de
  los plazos de pago de la Ley 3/2004 para subvenciones de importe superior a 30.000 euros
  ([LGS 13.3bis]) y la apreciación automática, el alcance máximo y la remisión del apartado 6
  ([LGS 13.4], [LGS 13.5], [LGS 13.6]);
* las nueve obligaciones del beneficiario ([LGS 14.1]) con las medidas de difusión ([LGS 18.4]);
* el contenido mínimo de las bases reguladoras ([LGS 17.3]) y la publicidad en la BDNS ([LGS 18.1],
  [LGS 18.2]);
* el límite del coste de la actividad subvencionada, aisladamente o en concurrencia con otras
  aportaciones ([LGS 19.3]), y el reintegro del exceso ([LGS 37.3]);
* los procedimientos de concesión ([LGS 22.1], [LGS 22.2], [LGS 22.3]), el plazo máximo de seis
  meses para resolver y notificar y el silencio desestimatorio ([LGS 25.4], [LGS 25.5]);
* la subcontratación: tope del 50 por ciento salvo previsión de las bases, prohibición de fraccionar,
  contrato escrito y autorización previa cuando la actividad concertada excede del 20 por ciento del
  importe de la subvención y éste es superior a 60.000 euros, y el régimen de las entidades
  vinculadas ([LGS 29.2], [LGS 29.3], [LGS 29.4], [LGS 29.7]);
* los gastos subvencionables: condiciones del apartado 1, gasto realizado del apartado 2, las tres
  ofertas del apartado 3, la afectación de los bienes inventariables durante cinco o dos años y sus
  excepciones ([LGS 31.4], [LGS 31.5]), los gastos excluidos ([LGS 31.7]) y el régimen de los
  tributos ([LGS 31.8]);
* la tasación pericial contradictoria: rige la del perito del beneficiario solo si la diferencia es
  inferior a 120.000 euros y al 10 por ciento del valor comprobado ([LGS 33.4]);
* el pago previa justificación y su denegación ([LGS 34.3], [LGS 34.5]) y la retención de pagos como
  medida cautelar ([LGS 35.1], [LGS 35.4]);
* la invalidez de la resolución de concesión ([LGS 36]), las nueve causas de reintegro
  ([LGS 37.1]) con el criterio de aproximación significativa ([LGS 37.2]), el interés de demora del
  interés legal incrementado en un 25 por ciento ([LGS 38.2]), la prescripción de cuatro años y su
  cómputo ([LGS 39.1], [LGS 39.2], [LGS 39.3]), los obligados al reintegro ([LGS 40]) y el plazo de
  doce meses con caducidad ([LGS 42.4]);
* el régimen sancionador: concepto de infracción ([LGS 52]), responsables ([LGS 53]), exenciones
  ([LGS 54]), concurrencia con el orden penal ([LGS 55]), los catálogos de infracciones leves,
  graves y muy graves ([LGS 56], [LGS 57], [LGS 58]), las multas fijas de 75 a 900 y de 150 a 6.000
  euros ([LGS 61.1], [LGS 61.2]), las multas proporcionales del tanto al doble y del doble al triple
  ([LGS 62.1], [LGS 63.1]), los umbrales de 30.000 euros y del 50 por ciento de las sanciones no
  pecuniarias ([LGS 62.2], [LGS 63.2]), los topes conjuntos ([LGS 60.4], [LGS 60.5]), los criterios
  de graduación ([LGS 60.1], [LGS 60.2]) y la prescripción de cuatro años ([LGS 65.1], [LGS 65.2]);
* además, el resto de reglas con contenido comprobable del mismo cuerpo legal: la subvención del consorcio
  ([LGS 5.2]), la vía de la responsabilidad financiera derivada ([LGS 7.2]), el plan estratégico de
  subvenciones ([LGS 8.1]), la colaboración recíproca como entidad colaboradora ([LGS 12.3]), la rendición de
  cuentas por la vía de la justificación ([LGS 14.2]), el régimen de compatibilidad, la modificación de la
  resolución y los rendimientos financieros ([LGS 19.2], [LGS 19.4], [LGS 19.5]), la desestimación expresa
  del resto de solicitudes ([LGS 25.3]), el instrumento de la concesión directa ([LGS 28.1]), la
  responsabilidad del beneficiario frente a la Administración ([LGS 29.5], [LGS 29.6]), las condiciones del
  gasto subvencionable ([LGS 31.1]) y del gasto realizado ([LGS 31.2]), la responsabilidad derivada de
  administradores, socios y causahabientes ([LGS 40.3], [LGS 40.4], [LGS 40.5]), las clases de sanción
  ([LGS 59.1]), el límite de los criterios de graduación ([LGS 60.3]), la publicidad de las sanciones
  ([LGS 63.3]) y la interrupción y la apreciación de la prescripción sancionadora ([LGS 65.3], [LGS 65.4]),
  junto con las tres reglas de las disposiciones adicionales vigésima sexta y vigésima séptima: la
  consideración de subvención de las entregas de las entidades estatales de derecho público que se rigen por
  el derecho privado ([LGS DA26.1]), la especialidad de los préstamos del CDTI y de las ayudas del ICEX a
  ferias internacionales y el tercio no reembolsable del préstamo ([LGS DA26.2]) y la exención de los
  Centros Tecnológicos de la autorización previa, del régimen de vinculadas y de las tres ofertas
  ([LGS DA27]);
* la sección **[Reglamento UE 2023/2831]**: umbral de 300.000 euros por única empresa en cualquier
  período móvil de tres años (art. 3.2), definición de única empresa (art. 2.2), prohibición de
  fraccionamiento —una ayuda que hace superar el umbral no puede acogerse ni por la parte que no
  exceda— (art. 3.7), exclusión de la producción primaria y de las ayudas a la exportación
  (art. 1.1), importe bruto equivalente de subvención (art. 4), acumulación (art. 5), conservación de
  registros durante diez años (art. 6.4) y período de aplicación del 1 de enero de 2024 al 31 de
  diciembre de 2030 (art. 7.1, art. 8).

Simplificaciones:
* Los importes se llevan en céntimos (`Centimos := Nat`) y los tipos en puntos básicos
  (`PuntosBasicos := Nat`); los porcentajes se truncan al céntimo inferior con
  `aplicarPuntosBasicos`. El interés de demora se lleva en centésimas de punto básico
  (`CentiPuntosBasicos`, 1 % = 10 000) porque el 4,0625 por ciento que la nota al art. 38.2 asigna a
  2023 no cabe en puntos básicos enteros.
  Caso: un interés legal del 3,25 por ciento da 40625 centésimas de punto básico, es decir 4,0625 por
  ciento, y no 4,06 por ciento.
  Fuente: nota editorial al art. 38.2 en `fuentes/es/BOE-A-2003-20977.md` («el interés de demora ...
  será el 4,0625 por ciento hasta el 31 de diciembre de 2023»).
* El art. 31.3 remite a «las cuantías establecidas en la Ley 30/2007 ... para el contrato menor» y el
  módulo no fija esas cifras: se reciben en la estructura `UmbralesContratoMenor`. Lo mismo ocurre
  con el nivel de cumplimiento de los plazos de pago del art. 13.3bis, que remite a la disposición
  final sexta, letra d), apartado segundo, de la Ley 18/2022, y que se pasa como parámetro
  `nivelExigido`.
  Caso: con umbrales de contrato menor de 40.000 euros en obras, un gasto de 38.000 euros no exige
  tres ofertas y uno de 41.000 sí; con la cifra que fije otra ley, la frontera se desplaza.
  Fuente: texto del art. 31.3 y del art. 13.3bis en `fuentes/es/BOE-A-2003-20977.md` (la remisión,
  no la cifra).
* Los plazos de la ley se miden en meses o años enteros, sin días; el art. 25.4 no da un cómputo en
  días. La excepción es el período móvil de *minimis*, que se lleva con fechas completas (día, mes y
  año) porque el Reglamento lo evalúa «de forma continua» y no por ejercicios.
  Caso: una convocatoria publicada el 1 de febrero de 2026 y resuelta el 1 de septiembre de 2026 queda
  fuera del plazo de seis meses; y 200.000 euros el 15/06/2024 con 150.000 euros el 10/01/2027 suman
  350.000 dentro de un mismo período de tres años, que la ventana de años naturales [2024, 2026] dejaría
  fuera.
  Fuente: texto del art. 25.4 («no podrá exceder de seis meses») y art. 3.2 con el considerando 11 del
  Reglamento (UE) 2023/2831 (https://eur-lex.europa.eu/eli/reg/2023/2831/oj).
* El procedimiento de control financiero ([LGS 44] a [LGS 51]) no se modela: sus reglas son de
  organización y de procedimiento y su efecto sobre el reintegro ya está en [LGS 37.1].
  Caso: un informe de control financiero desfavorable no cambia por sí mismo el cálculo de la cantidad a
  reintegrar; lo que la cambia es que de él resulte alguna causa del art. 37.1.
  Fuente: texto de los arts. 44 a 51 y del art. 37.1.e) en `fuentes/es/BOE-A-2003-20977.md`.
* La potestad reglamentaria y las habilitaciones ([LGS 64], [LGS DA20], [LGS DF3]) se registran sin
  regla ejecutable.
  Caso: un real decreto que actualice las cuantías del art. 13.3bis no altera el modelo hasta que se
  cambie la constante; el módulo toma las cifras del texto consolidado a 03/10/2026.
  Fuente: art. 20 de la Ley 50/1997 y arts. 64, DA20 y DF3 en `fuentes/es/BOE-A-2003-20977.md`.

Interpretaciones:
* El art. 38.2 dice «el interés legal del dinero incrementado en un 25 por ciento»; la lectura
  adoptada es la multiplicativa (×1,25), no la aditiva (+25 puntos porcentuales). La bifurcación
  queda en `Criterios.incrementoDelInteresLegalEsMultiplicativo`.
  Caso: con un interés legal del 3,25 por ciento, la lectura multiplicativa da 4,0625 por ciento
  —la cifra de la nota al art. 38.2 para 2023— y la aditiva, 28,25 por ciento.
  Fuente: nota editorial al art. 38.2 en `fuentes/es/BOE-A-2003-20977.md`, que fija el 4,0625 por
  ciento y solo cuadra con la lectura multiplicativa aplicada al interés legal del 3,25 por ciento.
* El art. 29.3 exige contrato escrito y autorización previa «cuando la actividad concertada con
  terceros exceda del 20 por ciento del importe de la subvención y dicho importe sea superior a
  60.000 euros». El módulo lee «dicho importe» como el de la subvención, que es el antecedente
  próximo; la otra lectura queda en `Criterios.importeDelArt29_3EsElDeLaSubvencion`.
  Caso: subvención de 100.000 euros de la que se subcontratan 30.000; con la lectura adoptada se
  exigen contrato escrito y autorización previa, y con la otra no, porque 30.000 no supera 60.000.
  Fuente: texto del art. 29.3 en `fuentes/es/BOE-A-2003-20977.md`.
* Los arts. 25.4 y 25.5 están en el capítulo II, «del procedimiento de concesión en régimen de
  concurrencia competitiva», y el capítulo III, de la concesión directa, no fija plazo ni silencio.
  El módulo aplica el silencio desestimatorio a la concesión directa, con la lectura contraria
  disponible en `Criterios.silencioDesestimatorioEnConcesionDirecta`.
  Caso: una subvención nominativa de 50.000 euros que no se notifica hasta los ocho meses: con la
  lectura adoptada se entiende desestimada, y con la otra no hay silencio que aplicar.
  Fuente: rúbricas de los capítulos II y III del título I y art. 28.3, que solo impone al real
  decreto un contenido mínimo, en `fuentes/es/BOE-A-2003-20977.md`.

* La sección del Reglamento (UE) 2023/2831 no se apoya en `fuentes/`, donde la ley española no lo
  menciona: sus cifras proceden del propio Reglamento, que se cita por su identificador ELI. La única
  empresa del art. 2.2 se modela con los vínculos como dato del grupo, sin reconstruir los porcentajes
  de participación de cada sociedad.
  Caso: dos sociedades del grupo con 100.000 y 50.000 euros acumulados y una tercera independiente con
  200.000: la única empresa acumula 250.000 y la independiente no computa.
  Fuente: Reglamento (UE) 2023/2831, arts. 2.2 y 3.2 (https://eur-lex.europa.eu/eli/reg/2023/2831/oj).
* El período móvil de tres años del art. 3.2 del Reglamento (UE) 2023/2831 se cuenta con la fecha completa
  de cada concesión, no por años naturales: el considerando 11 manda evaluarlo «de forma continua» y mirar
  «los tres años previos». El día del vencimiento entra en el período, conforme al cómputo de fecha a fecha
  de los plazos de años; la lectura contraria queda en `Criterios.elDiaDelAniversarioCuenta`.
  Caso: 200.000 euros el 15/06/2024 y 150.000 euros el 10/01/2027 suman 350.000 dentro del mismo período, y
  el 20/06/2027 —cinco días después del vencimiento— las deja fuera; con la ventana por años naturales
  [2024, 2026] la ayuda de 2027 tampoco computaría y las dos pasarían por debajo del umbral.
  Fuente: considerando 11 y art. 3.2 del Reglamento (UE) 2023/2831
  (https://eur-lex.europa.eu/eli/reg/2023/2831/oj) y art. 5.1 del Código Civil.

Fricción:
* El art. 3.2 somete a las entidades de derecho público que se rigen por el derecho privado solo a los
  principios de gestión y a la información del art. 20, pero la disposición adicional vigésima sexta
  declara que sus entregas dinerarias sin contraprestación tienen «siempre» la consideración de
  subvenciones. El módulo registra las dos reglas por separado y no las concilia.
  Caso: una entrega de 50.000 euros de una entidad estatal de derecho privado: por el art. 3.2 solo le
  alcanzan los principios de gestión; por la DA26.1 hay subvención y, con ella, el concepto del art. 2, de
  modo que `EsSubvencionPorLaDisposicionAdicionalVigesimaSexta` devuelve `true` aunque `EsSubvencion` diga
  lo contrario.
  Fuente: texto del art. 3.2 y de la disposición adicional vigésima sexta, apartado 1, en
  `fuentes/es/BOE-A-2003-20977.md`.
* El art. 29.2 mide el tope sobre «el importe de la actividad subvencionada» y el art. 29.3 mide el
  porcentaje del 20 por ciento sobre «el importe de la subvención». Son bases distintas.
  Caso: en una subvención de 100.000 euros para una actividad de 200.000, el 50 por ciento del art. 29.2
  llega a 100.000 euros y el 20 por ciento del art. 29.3 son 20.000 euros, de modo que una
  subcontratación de 60.000 está dentro del tope pero exige autorización previa.
  Fuente: texto de los apartados 2 y 3 del art. 29 en `fuentes/es/BOE-A-2003-20977.md`.

Duda:
* El art. 31.3 no dice qué umbral del contrato menor se aplica a los suministros, porque la LCSP los
  separa de los servicios y el precepto habla de «la obra, la prestación del servicio o la entrega
  del bien». El módulo usa el umbral de servicios y suministros.
  Caso: compra de equipos por 20.000 euros: entra en el umbral de suministros y no en el de obras.
  Fuente: texto del art. 31.3 en `fuentes/es/BOE-A-2003-20977.md`.

No formalizado:
- [LGS 1] no formalizado: declara el objeto de la ley sin regla comprobable.
- [LGS 3.3] no formalizado: remite a la disposición final primera, que es una habilitación
  competencial sin regla ejecutable.
- [LGS 10.1] no formalizado: atribuye la competencia a ministros y secretarios de Estado; es una
  regla de organización que el módulo no necesita para las reglas cuantitativas.
- [LGS 10.3] no formalizado: regla de desconcentración por real decreto, sin dato ejecutable.
- [LGS 10.4] no formalizado: remite a la legislación de régimen local.
- [LGS 13.7] no formalizado: enumera medios de prueba (testimonio judicial, certificados telemáticos,
  certificación administrativa, declaración responsable) sin efecto cuantitativo.
- [LGS 15] no formalizado: enumera las obligaciones de la entidad colaboradora; ninguna cambia el
  resultado de las reglas de concesión, reintegro o sanción que el módulo sí modela.
- [LGS 16] no formalizado: regula el contenido de los convenios con entidades colaboradoras; es
  contenido contractual sin umbral ni plazo propio.
- [LGS 17.1] no formalizado: atribuye a los ministros la aprobación de las bases por orden
  ministerial; es una regla de organización.
- [LGS 17.2] no formalizado: remite a las bases de ejecución del presupuesto y a la ordenanza local.
- [LGS 18.3] no formalizado en parte: se registra el deber de los beneficiarios de dar publicidad de las
  subvenciones percibidas, pero los términos y condiciones concretos remiten a la Ley 19/2013 de
  transparencia.
- [LGS 20] no formalizado en parte: se registra que la Base de Datos Nacional de Subvenciones es el sistema
  nacional de publicidad y que recibe las convocatorias y las resoluciones ([LGS 18.1], [LGS 18.2]); el resto
  de sus reglas son de suministro de información, sin umbral ni plazo que el módulo pueda comprobar.
- [LGS 21] no formalizado: remite a desarrollo reglamentario el régimen de garantías.
- [LGS 23] no formalizado: enumera el contenido de la convocatoria; es una lista de menciones.
- [LGS 24] no formalizado: regula la instrucción y el plazo de diez días de los informes; los
  trámites internos no cambian el resultado del procedimiento.
- [LGS 25.1] no formalizado: una vez aprobada la propuesta de resolución definitiva resuelve el órgano
  competente conforme al art. 89 de la Ley 30/1992; es una remisión de competencia y de trámite.
- [LGS 25.2] no formalizado: exige motivar la resolución y acreditar en el procedimiento sus fundamentos; es
  un deber de forma sin umbral.
- [LGS 26] no formalizado: remite a la Ley 30/1992 la práctica de la notificación.
- [LGS 27] no formalizado: permite la reformulación de la solicitud; no fija umbral ni plazo propio.
- [LGS 30.1] no formalizado en parte: la forma de la justificación remite al reglamento; el módulo solo
  registra que puede revestir la forma de cuenta justificativa, módulos o estados contables.
- [LGS 30.3] no formalizado: remite al reglamento la acreditación de gastos mediante facturas.
- [LGS 30.5] no formalizado: exige certificado de tasador independiente para inmuebles; es un
  requisito documental.
- [LGS 30.6] no formalizado: extiende la justificación a los miembros de las entidades del art. 11.
- [LGS 31.6] no formalizado: remite a las bases reguladoras las reglas de amortización.
- [LGS 31.9] no formalizado: remite a las normas de contabilidad la imputación de los costes
  indirectos, sin cifra.
- [LGS 32] no formalizado: regula la comprobación de la subvención, trámite sin umbral.
- [LGS 33] no formalizado en parte: de la comprobación de valores solo se formaliza el umbral del
  apartado 4 (120.000 euros y 10 por ciento); los medios de los apartados 1 y 3 y la suspensión del
  apartado 3 son trámites sin cifra propia.
- [LGS 34.1] no formalizado: remite a la Ley General Presupuestaria la aprobación del gasto.
- [LGS 34.2] no formalizado: la resolución de concesión conlleva el compromiso del gasto.
- [LGS 34.4] no formalizado en parte: se formaliza la prohibición del párrafo tercero de realizar pagos
  anticipados al beneficiario en situación concursal; los pagos a cuenta y el régimen de garantías remiten
  a la normativa reguladora de la subvención.
- [LGS 35.2] no formalizado: exige resolución motivada para la retención de pagos; es forma del acto.
- [LGS 35.3] no formalizado: indica cuándo procede en todo caso la suspensión; sin umbral.
- [LGS 36.3] no formalizado: remite a los arts. 102 y 103 de la Ley 30/1992 la revisión de oficio.
- [LGS 38.1] no formalizado: califica los créditos como ingresos de derecho público.
- [LGS 38.3] no formalizado: remite a la normativa comunitaria el destino de los reintegros.
- [LGS 38.4] no formalizado: atribuye carácter administrativo a los procedimientos de reintegro.
- [LGS 41] no formalizado: atribuye la competencia del reintegro al órgano concedente.
- [LGS 41.2] no formalizado: ejecuta los acuerdos de reintegro de los órganos de la Unión Europea.
- [LGS 41.3] no formalizado: atribuye el acuerdo de reintegro al órgano gestor nacional.
- [LGS 42.1] no formalizado: remite al título VI de la Ley 30/1992.
- [LGS 42.2] no formalizado: enumera las formas de iniciación del procedimiento de reintegro.
- [LGS 42.3] no formalizado: garantiza la audiencia del interesado.
- [LGS 42.5] no formalizado: la resolución pone fin a la vía administrativa.
- [LGS 43] no formalizado: el pronunciamiento del órgano gestor sobre la aplicación de los fondos se entiende
  sin perjuicio de las actuaciones de control financiero de la Intervención General; es una cláusula de
  concurrencia de controles, sin regla propia.
- [LGS 44] no formalizado: define el objeto y la competencia del control financiero.
- [LGS 45] no formalizado: regula el control de las ayudas financiadas con fondos europeos.
- [LGS 46] no formalizado en parte: el deber de colaboración se registra como condición de la actividad
  concertada ([LGS 29.6]) y su incumplimiento se tipifica en [LGS 56.h]; el régimen del deber en sí no
  tiene umbral.
- [LGS 47] no formalizado: enumera las facultades del personal controlador.
- [LGS 48] no formalizado: enumera los deberes del personal controlador.
- [LGS 49] no formalizado: regula el procedimiento de control financiero.
- [LGS 50] no formalizado: regula la documentación de las actuaciones de control.
- [LGS 51] no formalizado: regula los efectos de los informes de control; su consecuencia de reintegro
  ya está en [LGS 37.1].
- [LGS 57] no formalizado en parte: de las siete letras del catálogo de infracciones graves solo se
  formaliza el efecto sancionador común ([LGS 62.1]); las conductas se toman como dato.
- [LGS 58] no formalizado en parte: de las cinco letras del catálogo de infracciones muy graves solo
  se formalizan los efectos de [LGS 63.1] y la exención del párrafo segundo por reintegro sin
  requerimiento.
- [LGS 64] no formalizado: habilita al reglamento para introducir especificaciones y graduaciones.
- [LGS 66] no formalizado: atribuye la competencia para imponer sanciones.
- [LGS 67] no formalizado: regula el procedimiento sancionador y la audiencia.
- [LGS DA1] no formalizado: prevé un informe anual al Tribunal de Cuentas.
- [LGS DA2] no formalizado: regula la colaboración de la Intervención General con otras
  Administraciones públicas en el control financiero; es una regla de organización.
- [LGS DA3] no formalizado: atribuye el control financiero de la Seguridad Social a su Intervención
  General.
- [LGS DA4] no formalizado: permite recabar la colaboración de empresas privadas de auditoría para los
  controles financieros.
- [LGS DA5] no formalizado: remite a la legislación patrimonial las entregas gratuitas de bienes.
- [LGS DA6] no formalizado: remite a su normativa específica los créditos sin interés o con interés
  inferior al de mercado.
- [LGS DA7] no formalizado: equipara las entidades gestoras y servicios comunes de la Seguridad Social a
  los organismos autónomos.
- [LGS DA8] no formalizado: remite a su normativa específica el programa de cooperación económica del
  Estado a las inversiones de las entidades locales.
- [LGS DA9] no formalizado en parte: el apartado 1 remite los incentivos regionales a la Ley 50/1985 y el
  apartado 2 repite el plazo de seis meses del art. 25.4 para las ayudas a la minería; el apartado 3
  sustituye la autorización previa del art. 29.3 por una relación de contratos.
- [LGS DA10] no formalizado: remite al reglamento el régimen especial de los premios educativos,
  culturales y científicos.
- [LGS DA11] no formalizado: excluye del fin de la vía administrativa las resoluciones de reintegro del
  Instituto Nacional de Empleo.
- [LGS DA12] no formalizado: remite a la declaración de impacto ambiental las ayudas de aislamiento
  acústico.
- [LGS DA13] no formalizado: remite a su normativa los planes y programas sectoriales.
- [LGS DA14] no formalizado: precisa el ámbito subjetivo respecto de las entidades locales.
- [LGS DA15] no formalizado: remite al reglamento el régimen simplificado de justificación de las
  entidades públicas estatales sujetas a control financiero permanente.
- [LGS DA16] no formalizado: condiciona la actividad subvencional de las fundaciones del sector público a
  una autorización expresa y atribuye las potestades a la Administración que financia en mayor proporción.
- [LGS DA17] no formalizado: atribuye el control y la evaluación de los planes estratégicos a la
  Intervención General.
- [LGS DA18] no formalizado: remite a un real decreto las subvenciones de cooperación internacional.
- [LGS DA19] no formalizado: fija el régimen aplicable al Banco de España.
- [LGS DA20] no formalizado: autoriza al Consejo de Ministros a actualizar las cuantías por real
  decreto; las cifras del módulo son las del texto consolidado.
- [LGS DA21] no formalizado: sujeta la aplicación al régimen foral de Navarra.
- [LGS DA22] no formalizado: sujeta la aplicación en el País Vasco a su Estatuto de Autonomía y a la
  disposición adicional segunda de la Ley 7/1985.
- [LGS DA23] no formalizado: autoriza la cesión de datos tributarios o subvencionales a la Agencia Estatal de
  Administración Tributaria para la lucha contra el fraude fiscal.
- [LGS DA24] no formalizado: obliga al Ministerio de Justicia a proporcionar a la BDNS la información del
  Registro Central de Penados y de Medidas Cautelares.
- [LGS DA25] no formalizado: regula el Servicio Nacional de Coordinación Antifraude; es una regla de
  organización.

- [LGS DT1] no formalizado: ordena la adaptación de la normativa reguladora en un año.
- [LGS DT2] no formalizado: fija el régimen transitorio de los procedimientos en curso.
- [LGS DT3] no formalizado: fija el régimen de las convocatorias y subvenciones anteriores a la
  modificación de la Ley 40/2015.
- [LGS DT4] no formalizado: fija el plazo para establecer los requisitos de los Centros Tecnológicos.
- [LGS DD] no formalizado: deroga normas de igual o inferior rango; es una norma de derogación sin regla
  de la actividad subvencional.
- [LGS DF1] no formalizado: habilitación competencial y declaración de carácter básico de determinados
  preceptos.
- [LGS DF2] no formalizado: declara el carácter básico de las normas de desarrollo.
- [LGS DF3.1] no formalizado: ordena aprobar un reglamento general en el plazo de un año.
- [LGS DF3.2] no formalizado: la entrada en vigor a los tres meses de la publicación es un dato del
  texto, no una regla de la actividad subvencional.
-/

namespace LeyEspanola.Subvenciones.LeyGeneralSubvenciones

open LeyEspanola.Subvenciones

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 38.2: «el interés legal del dinero incrementado en un 25 por ciento», ¿se multiplica por
  1,25 (`true`, lectura adoptada) o se le suman 25 puntos porcentuales (`false`)?
  Caso: con un interés legal del 3,25 por ciento, la lectura multiplicativa da 4,0625 por ciento y la
  aditiva, 28,25 por ciento.
  Fuente: nota editorial al art. 38.2 en `fuentes/es/BOE-A-2003-20977.md`, que fija el interés de
  demora en el 4,0625 por ciento hasta el 31 de diciembre de 2023 según la disposición adicional 42.3
  de la Ley 31/2022; esa cifra solo cuadra con la lectura multiplicativa. -/
  incrementoDelInteresLegalEsMultiplicativo : Bool := true
  /-- Art. 29.3: «dicho importe» es el de la subvención (`true`, lectura adoptada, por ser el
  antecedente próximo) o el de la actividad concertada (`false`)?
  Caso: subvención de 100.000 euros de la que se subcontratan 30.000; con `true` se exigen contrato
  escrito y autorización previa, y con `false` no, porque 30.000 no supera 60.000.
  Fuente: texto del art. 29.3 en `fuentes/es/BOE-A-2003-20977.md`. -/
  importeDelArt29_3EsElDeLaSubvencion : Bool := true
  /-- Arts. 25.4 y 25.5: el plazo de seis meses y el silencio desestimatorio, que están en el capítulo
  de la concurrencia competitiva, ¿se aplican también a la concesión directa del art. 28?
  Caso: subvención nominativa de 50.000 euros notificada a los ocho meses; con `true` se entiende
  desestimada y con `false` no hay silencio que aplicar.
  Fuente: rúbricas de los capítulos II y III del título I y art. 28.3 en
  `fuentes/es/BOE-A-2003-20977.md`. -/
  silencioDesestimatorioEnConcesionDirecta : Bool := true
  /-- Reglamento (UE) 2023/2831, art. 3.2 y considerando 11: el período móvil de tres años se computa de
  fecha a fecha desde la concesión, ¿y el día del vencimiento entra en el período (`true`, lectura
  adoptada) o queda justo fuera (`false`)?
  Caso: 200.000 euros el 15/06/2024 y 150.000 euros el 15/06/2027; con `true` las dos suman 350.000 euros
  dentro del mismo período y la segunda no cabe, y con `false` la segunda queda fuera por un día y cabe.
  Fuente: art. 3.2 y considerando 11 del Reglamento (UE) 2023/2831
  (https://eur-lex.europa.eu/eli/reg/2023/2831/oj), que manda mirar «los tres años previos», y art. 5.1
  del Código Civil, que computa los plazos señalados por años «de fecha a fecha» y los hace vencer el día
  equivalente al inicial. -/
  elDiaDelAniversarioCuenta : Bool := true

/-! ## Unidades de tipo de interés -/

/-- Tipo de interés en centésimas de punto básico: 1 % = 10 000; 4,0625 % = 40 625. -/
abbrev CentiPuntosBasicos := Nat

/-- Convierte puntos porcentuales enteros a centésimas de punto básico. -/
def puntosPorcentuales (n : Nat) : CentiPuntosBasicos := n * 10000

/-- Convierte puntos básicos a centésimas de punto básico (1 pb = 100). -/
def aCentiPuntosBasicos (pb : PuntosBasicos) : CentiPuntosBasicos := pb * 100

example : puntosPorcentuales 3 = 30000 := by decide
example : aCentiPuntosBasicos 325 = 32500 := by decide

/-! ## Título preliminar: concepto y ámbito (arts. 1 a 7) -/

/-- [LGS 2.4] Supuestos que la ley declara que no tienen carácter de subvenciones. -/
inductive NoSubvencion where
  /-- [LGS 2.4.a] Prestaciones contributivas y no contributivas de la Seguridad Social. -/
  | prestacionesDeLaSeguridadSocial
  /-- [LGS 2.4.b] Pensiones asistenciales por ancianidad a españoles no residentes. -/
  | pensionesAsistencialesPorAncianidad
  /-- [LGS 2.4.c] Prestaciones asistenciales y subsidios asimilables a las no contributivas. -/
  | prestacionesAsistencialesAsimilables
  /-- [LGS 2.4.d] Prestaciones del síndrome tóxico y ayudas por hepatitis C de la Ley 14/2002. -/
  | sindromeToxicoYHepatitisC
  /-- [LGS 2.4.e] Clases pasivas, pensiones de guerra y prestaciones por actos de terrorismo. -/
  | clasesPasivasYPensionesDeGuerra
  /-- [LGS 2.4.f] Prestaciones reconocidas por el Fondo de Garantía Salarial. -/
  | fondoDeGarantiaSalarial
  /-- [LGS 2.4.g] Beneficios fiscales y beneficios en la cotización a la Seguridad Social. -/
  | beneficiosFiscalesYDeCotizacion
  /-- [LGS 2.4.h] Crédito oficial, salvo que se subvencionen los intereses u otras
  contraprestaciones. -/
  | creditoOficialSinSubvencionDeIntereses
  /-- [LGS 2.4.i] Ayudas a víctimas de violencia de género y de violencias sexuales. -/
  | ayudasAVictimasDeViolencia
  /-- [LGS 2.4.j] Ayudas de emergencia o urgencia social de los servicios sociales. -/
  | ayudasDeEmergenciaSocial
  deriving Repr, DecidableEq

/-- [LGS 3.1] [LGS 3.2] Sujetos que pueden otorgar subvenciones sometidas a la ley. -/
inductive SujetoOtorgante where
  /-- [LGS 3.1.a] La Administración General del Estado. -/
  | administracionGeneralDelEstado
  /-- [LGS 3.1.b] Las entidades que integran la Administración local. -/
  | entidadLocal
  /-- [LGS 3.1.c] La Administración de las comunidades autónomas. -/
  | comunidadAutonoma
  /-- [LGS 3.2] Organismo o entidad de derecho público vinculado, cuando ejerce potestades
  administrativas. -/
  | entidadDerechoPublicoConPotestades
  /-- [LGS 3.2] Entidad vinculada que se rige por el derecho privado: solo le alcanzan los principios
  de gestión y la información del art. 20. -/
  | entidadDerechoPublicoConDerechoPrivado
  deriving Repr, DecidableEq

/-- [LGS 3.1] [LGS 3.2] Alcance de la ley sobre cada sujeto otorgante. -/
def AlcanceDeLaLey : SujetoOtorgante → Bool
  | .administracionGeneralDelEstado => true
  | .entidadLocal => true
  | .comunidadAutonoma => true
  | .entidadDerechoPublicoConPotestades => true
  | .entidadDerechoPublicoConDerechoPrivado => false

/-- [LGS 3.2] La entidad de derecho privado solo queda sujeta a los principios de gestión y a la
información del art. 20, no al resto de la ley. -/
def SoloPrincipiosEInformacion : SujetoOtorgante → Bool
  | .entidadDerechoPublicoConDerechoPrivado => true
  | _ => false

example : AlcanceDeLaLey .comunidadAutonoma = true := by decide
example : AlcanceDeLaLey .entidadDerechoPublicoConDerechoPrivado = false := by decide
example : SoloPrincipiosEInformacion .entidadDerechoPublicoConDerechoPrivado = true := by decide
example : SoloPrincipiosEInformacion .administracionGeneralDelEstado = false := by decide

/-- [LGS 3.4] Subvenciones de otras Administraciones a las que la ley se aplica igualmente. -/
inductive SupuestoDeAplicacionDelArt3_4 where
  /-- [LGS 3.4.a] Subvenciones establecidas en materias cuya regulación plena o básica corresponda al
  Estado y cuya gestión sea competencia total o parcial de otras Administraciones públicas. -/
  | materiaDeRegulacionEstatalGestionadaPorOtrasAdministraciones
  /-- [LGS 3.4.b] Subvenciones en cuya tramitación intervengan órganos de la Administración General del
  Estado junto con otras Administraciones, en cuanto a las fases que corresponda gestionar a dichos
  órganos. -/
  | tramitacionConOrganosDeLaAdministracionGeneralDelEstado
  deriving Repr, DecidableEq

/-- [LGS 3.4] En los dos supuestos del apartado 4 la ley se aplica a la subvención. -/
def SeAplicaLaLey : SupuestoDeAplicacionDelArt3_4 → Bool
  | .materiaDeRegulacionEstatalGestionadaPorOtrasAdministraciones => true
  | .tramitacionConOrganosDeLaAdministracionGeneralDelEstado => true

example : SeAplicaLaLey .materiaDeRegulacionEstatalGestionadaPorOtrasAdministraciones = true := by decide
example : SeAplicaLaLey .tramitacionConOrganosDeLaAdministracionGeneralDelEstado = true := by decide

/-- [LGS 3.4] La ley alcanza a las subvenciones de otras Administraciones en los dos supuestos del
apartado 4, aunque el sujeto otorgante no sea uno de los del apartado 1. -/
theorem art3_4_extiende_la_ley (x : SupuestoDeAplicacionDelArt3_4) : SeAplicaLaLey x = true := by
  cases x <;> rfl

/-- [LGS 2.1] Datos de una entrega dineraria a efectos del concepto de subvención. -/
structure Entrega where
  /-- [LGS 2.1] Que la entrega sea dineraria. -/
  dineraria : Bool := true
  /-- [LGS 2.1] [LGS 3] Que la realice uno de los sujetos del art. 3. -/
  deSujetoDelArt3 : Bool := true
  /-- [LGS 2.1.a] Que se realice sin contraprestación directa de los beneficiarios. -/
  sinContraprestacionDirecta : Bool := true
  /-- [LGS 2.1.b] Que esté sujeta al cumplimiento de un objetivo, proyecto, actividad, comportamiento
  o situación. -/
  sujetaACumplimientoDeObjetivo : Bool := true
  /-- [LGS 2.1.c] Que el proyecto, acción, conducta o situación tenga por objeto el fomento de una
  actividad de utilidad pública o interés social o de promoción de una finalidad pública. -/
  fomentoDeUtilidadPublicaOInteresSocial : Bool := true
  /-- [LGS 2.2] [LGS 2.3] Que sea una aportación que la ley deja fuera del ámbito. -/
  aportacionFueraDelAmbito : Bool := false
  /-- [LGS 2.4] Supuesto que la ley excluye expresamente del concepto. -/
  supuestoExcluido : Option NoSubvencion := none
  deriving Repr, DecidableEq

/-- [LGS 2.1] Es subvención la disposición dineraria de un sujeto del art. 3, sin contraprestación
directa, sujeta al cumplimiento de un objetivo y dirigida al fomento de una actividad de utilidad
pública o interés social o de promoción de una finalidad pública, siempre que no sea una aportación
fuera del ámbito ([LGS 2.2], [LGS 2.3]) ni uno de los supuestos del apartado 4 ([LGS 2.4]). -/
def EsSubvencion (e : Entrega) : Bool :=
  e.dineraria && e.deSujetoDelArt3 && e.sinContraprestacionDirecta
    && e.sujetaACumplimientoDeObjetivo && e.fomentoDeUtilidadPublicaOInteresSocial
    && !e.aportacionFueraDelAmbito && e.supuestoExcluido.isNone

example : EsSubvencion {} = true := by decide
example : EsSubvencion { sinContraprestacionDirecta := false } = false := by decide
example : EsSubvencion { fomentoDeUtilidadPublicaOInteresSocial := false } = false := by decide
example : EsSubvencion { dineraria := false } = false := by decide
example : EsSubvencion { aportacionFueraDelAmbito := true } = false := by decide

/-- [LGS 2.1] Basta con que falte uno de los tres requisitos de las letras a), b) y c) para que la
entrega no sea subvención, sea cual sea el estado de los demás datos. -/
theorem falta_un_requisito_del_art2_1_no_hay_subvencion (e : Entrega)
    (h : e.sinContraprestacionDirecta = false ∨ e.sujetaACumplimientoDeObjetivo = false
      ∨ e.fomentoDeUtilidadPublicaOInteresSocial = false) : EsSubvencion e = false := by
  unfold EsSubvencion
  rcases h with h | h | h <;> simp [h]

/-- [LGS 2.4] Ninguno de los diez supuestos del apartado 4 tiene carácter de subvención. -/
theorem art2_4_excluye_todos_los_supuestos (n : NoSubvencion) :
    EsSubvencion { supuestoExcluido := some n } = false := by
  unfold EsSubvencion
  simp

/-- [LGS 2.2] Aportación dineraria entre Administraciones públicas. -/
structure AportacionEntreAdministraciones where
  /-- [LGS 2.2] Que la aportación resulte de una convocatoria pública. -/
  deConvocatoriaPublica : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 2.2] Las aportaciones dinerarias entre Administraciones públicas y entre agentes de una misma
Administración quedan fuera del ámbito de la ley, siempre que no resulten de una convocatoria
pública. -/
def AportacionQuedaFueraDelAmbito (a : AportacionEntreAdministraciones) : Bool :=
  !a.deConvocatoriaPublica

example : AportacionQuedaFueraDelAmbito {} = true := by decide
example : AportacionQuedaFueraDelAmbito { deConvocatoriaPublica := true } = false := by decide

/-- [LGS 2.2] La aportación entre Administraciones públicas solo entra en el ámbito de la ley cuando
resulta de una convocatoria pública. -/
theorem aportacion_publica_no_queda_fuera (a : AportacionEntreAdministraciones)
    (h : a.deConvocatoriaPublica = true) : AportacionQuedaFueraDelAmbito a = false := by
  unfold AportacionQuedaFueraDelAmbito
  simp [h]

/-- [LGS 2.3] Las cuotas, ordinarias o extraordinarias, que las entidades que integran la
Administración local satisfacen a las asociaciones de la disposición adicional quinta de la
Ley 7/1985 no están comprendidas en el ámbito de la ley. -/
def CuotaAAsociacionDeLaLey7_1985FueraDelAmbito : Bool := true

example : CuotaAAsociacionDeLaLey7_1985FueraDelAmbito = true := by decide

/-- [LGS 4] Supuestos excluidos del ámbito de la ley. -/
inductive ExclusionDelAmbito where
  /-- [LGS 4.a] Premios otorgados sin previa solicitud del beneficiario. -/
  | premioSinSolicitudPrevia
  /-- [LGS 4.b] Subvenciones de la Ley Orgánica 5/1985, del Régimen Electoral General. -/
  | subvencionElectoral
  /-- [LGS 4.c] Subvenciones de la Ley Orgánica 3/1987, de Financiación de los Partidos Políticos. -/
  | subvencionAFormacionesPoliticas
  /-- [LGS 4.d] Subvenciones a los grupos parlamentarios y a los grupos políticos de las
  corporaciones locales. -/
  | subvencionAGruposPoliticos
  deriving Repr, DecidableEq

/-- [LGS 4] Las cuatro letras del artículo excluyen la subvención del ámbito de la ley. -/
def ExcluidoDelAmbito : ExclusionDelAmbito → Bool
  | .premioSinSolicitudPrevia => true
  | .subvencionElectoral => true
  | .subvencionAFormacionesPoliticas => true
  | .subvencionAGruposPoliticos => true

/-- [LGS 4] Cualquiera de los cuatro supuestos queda fuera del ámbito de la ley. -/
theorem art4_excluye_los_cuatro_supuestos (x : ExclusionDelAmbito) : ExcluidoDelAmbito x = true := by
  cases x <;> rfl

/-- [LGS 5.1] Orden de fuentes aplicable a las subvenciones. -/
inductive NormaAplicable where
  /-- [LGS 5.1] Esta ley y sus disposiciones de desarrollo. -/
  | estaLeyYSuDesarrollo
  /-- [LGS 5.1] Las restantes normas de derecho administrativo. -/
  | derechoAdministrativo
  /-- [LGS 5.1] En su defecto, las normas de derecho privado. -/
  | derechoPrivado
  deriving Repr, DecidableEq

/-- [LGS 5.1] La ley y sus disposiciones de desarrollo se aplican antes que las restantes normas de
derecho administrativo, y estas antes que el derecho privado. -/
def OrdenDeFuentes : NormaAplicable → Nat
  | .estaLeyYSuDesarrollo => 1
  | .derechoAdministrativo => 2
  | .derechoPrivado => 3

example : OrdenDeFuentes .estaLeyYSuDesarrollo < OrdenDeFuentes .derechoAdministrativo := by decide
example : OrdenDeFuentes .derechoAdministrativo < OrdenDeFuentes .derechoPrivado := by decide

/-- [LGS 5.1] El derecho privado solo se aplica en defecto de norma administrativa. -/
theorem derecho_privado_solo_en_defecto : ∀ n : NormaAplicable, n ≠ .derechoPrivado →
    OrdenDeFuentes n < OrdenDeFuentes .derechoPrivado := by
  intro n h
  cases n <;> simp_all [OrdenDeFuentes]

/-- [LGS 6.1] [LGS 6.2] Las subvenciones financiadas con cargo a fondos de la Unión Europea se rigen
por las normas comunitarias y las nacionales de desarrollo o transposición, y los procedimientos de
esta ley son supletorios. -/
structure SubvencionConFondosDeLaUnion where
  /-- Que exista norma comunitaria aplicable. -/
  hayNormaComunitariaAplicable : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 6.1] [LGS 6.2] Norma que rige la subvención financiada con fondos europeos. -/
def NormaQueRigeLaSubvencionEuropea (s : SubvencionConFondosDeLaUnion) : Bool :=
  s.hayNormaComunitariaAplicable

/-- [LGS 6.2] Carácter supletorio de los procedimientos de concesión y control de esta ley respecto de
las normas de aplicación directa a las subvenciones financiadas con fondos de la Unión Europea. -/
def ProcedimientosDeLaLeySonSupletorios : Bool := true

example : NormaQueRigeLaSubvencionEuropea {} = true := by decide
example : ProcedimientosDeLaLeySonSupletorios = true := by decide

/-- [LGS 7.1] Vías por las que se determina la responsabilidad financiera derivada de la gestión de
fondos de la Unión Europea. -/
inductive ViaDeLaResponsabilidadFinanciera where
  /-- [LGS 7.1.a] Régimen anulado por sentencia. -/
  | regimenAnuladoDeLaLetraA
  /-- [LGS 7.1.b] Los trámites del título II de la ley. -/
  | tramitesDelTituloII
  deriving Repr, DecidableEq

/-- [LGS 7.1.b] Cuando no se aplica el régimen de la letra a) —anulada— la responsabilidad se
determina con arreglo a los trámites del título II, es decir, por el procedimiento de reintegro. -/
def ViaAplicableALaResponsabilidad : ViaDeLaResponsabilidadFinanciera := .tramitesDelTituloII

example : ViaAplicableALaResponsabilidad = .tramitesDelTituloII := by decide
/-- [LGS DA27] Requisitos que no se aplican a los beneficiarios de subvenciones que forman parte de los
órganos de gobierno de los Centros Tecnológicos de ámbito estatal o autonómico inscritos en el registro
correspondiente. -/
inductive RequisitoNoAplicableALosCentrosTecnologicos where
  /-- [LGS DA27] La autorización previa del art. 29.3.b). -/
  | autorizacionPreviaDelArt29_3_b
  /-- [LGS DA27] El régimen de las entidades vinculadas del art. 29.7.d). -/
  | regimenDeVinculadasDelArt29_7_d
  /-- [LGS DA27] Las tres ofertas del art. 31.3. -/
  | tresOfertasDelArt31_3
  deriving Repr, DecidableEq

/-- [LGS DA27] La exención alcanza a quien forma parte de los órganos de gobierno del Centro Tecnológico
inscrito y reúne los requisitos que establezca el Ministerio de Ciencia e Innovación. -/
def ExentoPorLaDisposicionAdicionalVigesimaSeptima (formaParteDeLosOrganosDeGobierno
    reuneLosRequisitosDelMinisterio : Bool) : Bool :=
  formaParteDeLosOrganosDeGobierno && reuneLosRequisitosDelMinisterio

/-- [LGS DA27] Al beneficiario exento no se le aplica ninguno de los tres requisitos: ni la autorización
previa del art. 29.3.b), ni el régimen de vinculadas del art. 29.7.d), ni las tres ofertas del art. 31.3. -/
def SeAplicaElRequisito (exento : Bool) : RequisitoNoAplicableALosCentrosTecnologicos → Bool
  | .autorizacionPreviaDelArt29_3_b => !exento
  | .regimenDeVinculadasDelArt29_7_d => !exento
  | .tresOfertasDelArt31_3 => !exento

example : ExentoPorLaDisposicionAdicionalVigesimaSeptima true true = true := by decide
example : ExentoPorLaDisposicionAdicionalVigesimaSeptima true false = false := by decide
example : SeAplicaElRequisito true .tresOfertasDelArt31_3 = false := by decide
example : SeAplicaElRequisito false .tresOfertasDelArt31_3 = true := by decide

/-- [LGS DA27] Los beneficiarios exentos lo quedan de los tres requisitos a la vez, no de uno solo. -/
theorem los_centros_tecnologicos_quedan_exentos_de_los_tres_requisitos
    (r : RequisitoNoAplicableALosCentrosTecnologicos) :
    SeAplicaElRequisito (ExentoPorLaDisposicionAdicionalVigesimaSeptima true true) r = false := by
  cases r <;> rfl

/-- [LGS DA27] Sin los dos requisitos acumulativos no hay exención: formar parte del órgano de gobierno no
basta si no se reúnen los requisitos del Ministerio. -/
theorem formar_parte_del_organo_no_basta_para_la_exencion :
    ExentoPorLaDisposicionAdicionalVigesimaSeptima true false = false := by decide

/-- [LGS 5.2] Subvención de un consorcio, mancomunidad u otra personificación pública creada por varias
Administraciones públicas, o derivada de un convenio entre ellas. -/
structure SubvencionDeConsorcio where
  /-- Que la otorgue una personificación pública creada por varias Administraciones o derive de un convenio
  entre ellas. -/
  dePersonificacionCreadaPorVariasAdministraciones : Bool := false
  /-- [LGS 5.2] Que el instrumento de creación o el convenio se ajuste a las disposiciones de la ley. -/
  elInstrumentoSeAjustaALaLey : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 5.2] La subvención del consorcio se rige por el instrumento jurídico de creación o por el convenio,
que en todo caso deben ajustarse a las disposiciones de la ley. -/
def RegidaPorSuInstrumentoDeCreacion (x : SubvencionDeConsorcio) : Bool :=
  x.dePersonificacionCreadaPorVariasAdministraciones && x.elInstrumentoSeAjustaALaLey

example : RegidaPorSuInstrumentoDeCreacion {} = false := by decide
example : RegidaPorSuInstrumentoDeCreacion
    { dePersonificacionCreadaPorVariasAdministraciones := true } = true := by decide

/-- [LGS 5.2] El convenio del consorcio no desplaza a la ley: si no se ajusta a sus disposiciones, la
subvención no queda amparada por su norma propia. -/
theorem el_convenio_del_consorcio_debe_ajustarse_a_la_ley (x : SubvencionDeConsorcio)
    (h : x.elInstrumentoSeAjustaALaLey = false) : RegidaPorSuInstrumentoDeCreacion x = false := by
  unfold RegidaPorSuInstrumentoDeCreacion
  simp [h]

/-- [LGS 7.2] La derivación de responsabilidad a sujetos distintos de los del apartado 1 se hace conforme a la
letra b) del apartado 1, es decir, por los trámites del título II. -/
def ViaDeLaResponsabilidadDerivadaDelArt7_2 : ViaDeLaResponsabilidadFinanciera :=
  .tramitesDelTituloII

example : ViaDeLaResponsabilidadDerivadaDelArt7_2 = .tramitesDelTituloII := by decide

/-- [LGS 7.2] Tanto la responsabilidad del apartado 1 como la derivada del apartado 2 se exigen por los
trámites del título II. -/
theorem la_responsabilidad_derivada_va_por_el_titulo_II :
    ViaDeLaResponsabilidadDerivadaDelArt7_2 = ViaAplicableALaResponsabilidad := by decide

/-- [LGS DA26.1] Las entregas dinerarias sin contraprestación que otorguen las entidades de derecho público del
sector público estatal que se rigen por el derecho privado tienen siempre la consideración de subvenciones,
sea cual sea el resultado del concepto del art. 2, y su concesión es ejercicio de potestades
administrativas. -/
def EsSubvencionPorLaDisposicionAdicionalVigesimaSexta
    (laOtorgaUnaEntidadEstatalDeDerechoPrivado : Bool) (e : Entrega) : Bool :=
  laOtorgaUnaEntidadEstatalDeDerechoPrivado || EsSubvencion e

example : EsSubvencionPorLaDisposicionAdicionalVigesimaSexta true {} = true := by decide
example : EsSubvencionPorLaDisposicionAdicionalVigesimaSexta false {} = true := by decide
example : EsSubvencionPorLaDisposicionAdicionalVigesimaSexta false
    { sinContraprestacionDirecta := false } = false := by decide

/-- [LGS DA26.1] La disposición adicional prevalece sobre el concepto del art. 2: aunque la entrega no cumpla
sus requisitos, si la otorga una entidad estatal de derecho privado es subvención. -/
theorem la_da26_prevalece_sobre_el_concepto_del_art2 (e : Entrega) :
    EsSubvencionPorLaDisposicionAdicionalVigesimaSexta true e = true := by
  unfold EsSubvencionPorLaDisposicionAdicionalVigesimaSexta
  simp

/-- [LGS DA26.2] Ayudas del sector público estatal que conservan sus especialidades conforme a la disposición
adicional cuarta de la Ley 40/2015. -/
inductive AyudaConEspecialidades where
  /-- [LGS DA26.2.a] Préstamo del Centro para el Desarrollo Tecnológico Industrial con una parte no
  reembolsable de hasta un tercio del importe del crédito. -/
  | prestamoDelCDTI
  /-- [LGS DA26.2.b] Ayuda del ICEX a la participación agrupada de empresas en ferias internacionales,
  misiones directas, jornadas técnicas, seminarios, congresos, convenciones o actividades análogas. -/
  | ayudaDelICEXAFeriasInternacionales
  deriving Repr, DecidableEq

/-- [LGS DA26.2.a] La parte no reembolsable del préstamo del CDTI no puede superar un tercio del importe del
crédito. -/
def RespetaLaFraccionNoReembolsableDelCDTI (importeDelCredito parteNoReembolsable : Centimos) : Bool :=
  parteNoReembolsable * 3 ≤ importeDelCredito

/-- [LGS DA26.2] Las ayudas del CDTI y del ICEX no previstas en las letras a) y b) se someten al régimen
general de la ley; las previstas conservan sus especialidades, si bien les siguen siendo de aplicación los
principios generales y de información de los arts. 8, 18 y 20 ([LGS 8.3], [LGS 18.1], [LGS 20.2]). -/
def SeSometeAlRegimenGeneral (ayuda : Option AyudaConEspecialidades) : Bool :=
  ayuda.isNone

example : RespetaLaFraccionNoReembolsableDelCDTI (euros 300000) (euros 100000) = true := by decide
example : RespetaLaFraccionNoReembolsableDelCDTI (euros 300000) (euros 100001) = false := by decide
example : SeSometeAlRegimenGeneral none = true := by decide
example : SeSometeAlRegimenGeneral (some .prestamoDelCDTI) = false := by decide

/-- [LGS DA26.2.a] Una parte no reembolsable de 100.001 euros sobre un crédito de 300.000 supera el tercio y
saca el préstamo de la especialidad de la letra a). -/
theorem el_tercio_del_credito_es_el_limite_del_CDTI :
    RespetaLaFraccionNoReembolsableDelCDTI (euros 300000) (euros 100000) = true ∧
      RespetaLaFraccionNoReembolsableDelCDTI (euros 300000) (euros 100001) = false := by decide

/-! ## Principios generales y requisitos del otorgamiento (arts. 8 a 10) -/

/-- [LGS 8.1] Datos del plan estratégico de subvenciones que debe concretarse con carácter previo. -/
structure PlanEstrategico where
  /-- [LGS 8.1] Que concrete los objetivos y efectos que se pretenden con la aplicación de la subvención. -/
  objetivosYEfectos : Bool := false
  /-- [LGS 8.1] Que concrete el plazo necesario para su consecución. -/
  plazoNecesarioParaSuConsecucion : Bool := false
  /-- [LGS 8.1] Que concrete los costes previsibles y sus fuentes de financiación. -/
  costesPrevisiblesYFuentesDeFinanciacion : Bool := false
  /-- [LGS 8.1] Que se supedite al cumplimiento de los objetivos de estabilidad presupuestaria. -/
  supeditadoALaEstabilidadPresupuestaria : Bool := false
  /-- [LGS 8.1, párrafo 2.º] Que las bases reguladoras lo referencien, o que se motive la necesidad de la
  subvención no prevista y su incidencia en el plan. -/
  lasBasesLoReferencianOMotivanLaExcepcion : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 8.1] El plan estratégico está completo cuando concreta los objetivos y efectos, el plazo, los costes
previsibles con sus fuentes de financiación, se supedita a la estabilidad presupuestaria y las bases lo
referencian o motivan la excepción. -/
def PlanEstrategicoCompleto (p : PlanEstrategico) : Bool :=
  p.objetivosYEfectos && p.plazoNecesarioParaSuConsecucion
    && p.costesPrevisiblesYFuentesDeFinanciacion && p.supeditadoALaEstabilidadPresupuestaria
    && p.lasBasesLoReferencianOMotivanLaExcepcion

example : PlanEstrategicoCompleto {} = false := by decide
example : PlanEstrategicoCompleto
    { objetivosYEfectos := true, plazoNecesarioParaSuConsecucion := true,
      costesPrevisiblesYFuentesDeFinanciacion := true, supeditadoALaEstabilidadPresupuestaria := true,
      lasBasesLoReferencianOMotivanLaExcepcion := true } = true := by decide
example : PlanEstrategicoCompleto
    { objetivosYEfectos := true, plazoNecesarioParaSuConsecucion := true,
      costesPrevisiblesYFuentesDeFinanciacion := true, supeditadoALaEstabilidadPresupuestaria := true,
      lasBasesLoReferencianOMotivanLaExcepcion := false } = false := by decide

/-- [LGS 8.1] Un plan sin costes previsibles ni fuentes de financiación no está completo aunque fije los
objetivos. -/
theorem sin_costes_ni_financiacion_no_hay_plan (p : PlanEstrategico)
    (h : p.costesPrevisiblesYFuentesDeFinanciacion = false) :
    PlanEstrategicoCompleto p = false := by
  unfold PlanEstrategicoCompleto
  simp [h]

/-- [LGS 8.1] Las bases reguladoras tienen que referenciar el plan o motivar por qué la subvención no estaba
prevista: sin esa referencia el plan no sirve al precepto. -/
theorem las_bases_deben_referenciar_el_plan (p : PlanEstrategico)
    (h : p.lasBasesLoReferencianOMotivanLaExcepcion = false) :
    PlanEstrategicoCompleto p = false := by
  unfold PlanEstrategicoCompleto
  simp [h]

/-- [LGS 8.3] Principios a los que se somete la gestión de las subvenciones. -/
inductive PrincipioDeGestion where
  /-- [LGS 8.3.a] Publicidad, transparencia, concurrencia, objetividad, igualdad y no
  discriminación. -/
  | publicidadTransparenciaConcurrenciaObjetividadIgualdad
  /-- [LGS 8.3.b] Eficacia en el cumplimiento de los objetivos fijados por la Administración
  otorgante. -/
  | eficacia
  /-- [LGS 8.3.c] Eficiencia en la asignación y utilización de los recursos públicos. -/
  | eficiencia
  deriving Repr, DecidableEq

/-- [LGS 8.3] Los tres principios del apartado 3 se aplican a toda la gestión. -/
def SeAplica : PrincipioDeGestion → Bool
  | .publicidadTransparenciaConcurrenciaObjetividadIgualdad => true
  | .eficacia => true
  | .eficiencia => true

theorem art8_3_los_tres_principios_se_aplican (p : PrincipioDeGestion) : SeAplica p = true := by
  cases p <;> rfl

/-- [LGS 8.2] Cuando los objetivos afectan al mercado, la orientación debe corregir fallos claramente
identificados y sus efectos deben ser mínimamente distorsionadores. -/
def AdmiteElPrincipioDeNoDistorsion (afectaAlMercado falloClaramenteIdentificado : Bool) : Bool :=
  !afectaAlMercado || falloClaramenteIdentificado

example : AdmiteElPrincipioDeNoDistorsion true true = true := by decide
example : AdmiteElPrincipioDeNoDistorsion true false = false := by decide
example : AdmiteElPrincipioDeNoDistorsion false false = true := by decide

/-- [LGS 9.1] Subvención sujeta a la comunicación prevista en los arts. 87 a 89 del Tratado. -/
structure AyudaComunicable where
  /-- Que deba comunicarse el proyecto a la Comisión. -/
  sujetaAComunicacion : Bool := false
  /-- Que la Comisión la haya considerado compatible con el mercado interior. -/
  declaradaCompatible : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 9.1] No se puede hacer efectiva una subvención comunicable en tanto no sea considerada
compatible con el mercado común. -/
def PuedeHacerseEfectiva (a : AyudaComunicable) : Bool :=
  !a.sujetaAComunicacion || a.declaradaCompatible

example : PuedeHacerseEfectiva { sujetaAComunicacion := true } = false := by decide
example : PuedeHacerseEfectiva { sujetaAComunicacion := true, declaradaCompatible := true } = true := by decide
example : PuedeHacerseEfectiva {} = true := by decide

/-- [LGS 9.1] Una subvención comunicable sin declaración de compatibilidad no puede hacerse
efectiva. -/
theorem ayuda_comunicable_sin_compatibilidad_no_se_hace_efectiva (a : AyudaComunicable)
    (h : a.sujetaAComunicacion = true) (hc : a.declaradaCompatible = false) :
    PuedeHacerseEfectiva a = false := by
  unfold PuedeHacerseEfectiva
  simp [h, hc]

/-- [LGS 9.2] [LGS 9.3] [LGS 9.4] Requisitos que deben cumplirse antes del otorgamiento. -/
structure RequisitosDeOtorgamiento where
  /-- [LGS 9.2] Que se hayan aprobado las normas que establezcan las bases reguladoras. -/
  basesReguladorasAprobadas : Bool := true
  /-- [LGS 9.3] Que las bases reguladoras se hayan publicado en el diario oficial correspondiente. -/
  basesReguladorasPublicadas : Bool := true
  /-- [LGS 9.4.a] Competencia del órgano administrativo concedente. -/
  competenciaDelOrganoConcedente : Bool := true
  /-- [LGS 9.4.b] Existencia de crédito adecuado y suficiente. -/
  creditoAdecuadoYSuficiente : Bool := true
  /-- [LGS 9.4.c] Tramitación del procedimiento de concesión conforme a las normas aplicables. -/
  tramitacionDelProcedimiento : Bool := true
  /-- [LGS 9.4.d] Fiscalización previa de los actos administrativos de contenido económico. -/
  fiscalizacionPrevia : Bool := true
  /-- [LGS 9.4.e] Aprobación del gasto por el órgano competente. -/
  aprobacionDelGasto : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 9.2] [LGS 9.3] [LGS 9.4] El otorgamiento exige los dos requisitos previos de los apartados 2
y 3 y los cinco del apartado 4. -/
def CumpleLosRequisitosDeOtorgamiento (r : RequisitosDeOtorgamiento) : Bool :=
  r.basesReguladorasAprobadas && r.basesReguladorasPublicadas && r.competenciaDelOrganoConcedente
    && r.creditoAdecuadoYSuficiente && r.tramitacionDelProcedimiento && r.fiscalizacionPrevia
    && r.aprobacionDelGasto

example : CumpleLosRequisitosDeOtorgamiento {} = true := by decide
example : CumpleLosRequisitosDeOtorgamiento { basesReguladorasPublicadas := false } = false := by decide
example : CumpleLosRequisitosDeOtorgamiento { creditoAdecuadoYSuficiente := false } = false := by decide
example : CumpleLosRequisitosDeOtorgamiento { fiscalizacionPrevia := false } = false := by decide

/-- [LGS 9.2] Sin bases reguladoras aprobadas no puede otorgarse la subvención. -/
theorem sin_bases_aprobadas_no_hay_otorgamiento (r : RequisitosDeOtorgamiento)
    (h : r.basesReguladorasAprobadas = false) : CumpleLosRequisitosDeOtorgamiento r = false := by
  unfold CumpleLosRequisitosDeOtorgamiento
  simp [h]

/-- [LGS 9.4.b] Sin crédito adecuado y suficiente no puede otorgarse la subvención. -/
theorem sin_credito_no_hay_otorgamiento (r : RequisitosDeOtorgamiento)
    (h : r.creditoAdecuadoYSuficiente = false) : CumpleLosRequisitosDeOtorgamiento r = false := by
  unfold CumpleLosRequisitosDeOtorgamiento
  simp [h]

/-- [LGS 10.2] Cuantía a partir de la cual la concesión estatal exige autorización previa del Consejo
de Ministros: más de doce millones de euros. -/
def umbralDeAutorizacionDelConsejoDeMinistros : Centimos := euros 12000000

/-- [LGS 10.2] Concesión de la Administración General del Estado. -/
structure ConcesionEstatal where
  /-- Importe de la subvención. -/
  importe : Centimos := 0
  /-- Que su normativa reguladora atribuya la autorización a la Comisión Delegada del Gobierno para
  Asuntos Económicos. -/
  laNormativaAtribuyeLaAutorizacionALaComisionDelegada : Bool := false
  /-- Que se haya obtenido la autorización del Consejo de Ministros. -/
  autorizadaPorElConsejoDeMinistros : Bool := false
  /-- Que se haya obtenido la autorización de la Comisión Delegada. -/
  autorizadaPorLaComisionDelegada : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 10.2] La concesión de subvenciones de cuantía superior a doce millones de euros requiere
autorización previa. -/
def RequiereAutorizacionPrevia (c : ConcesionEstatal) : Bool :=
  umbralDeAutorizacionDelConsejoDeMinistros < c.importe

/-- [LGS 10.2] La autorización la otorga el Consejo de Ministros o, si la normativa reguladora lo
establece, la Comisión Delegada del Gobierno para Asuntos Económicos. -/
def TieneLaAutorizacion (c : ConcesionEstatal) : Bool :=
  if c.laNormativaAtribuyeLaAutorizacionALaComisionDelegada then c.autorizadaPorLaComisionDelegada
  else c.autorizadaPorElConsejoDeMinistros

/-- [LGS 10.2] La concesión puede otorgarse si no requiere autorización o si ya la tiene. -/
def PuedeConcederse (c : ConcesionEstatal) : Bool :=
  !RequiereAutorizacionPrevia c || TieneLaAutorizacion c

example : RequiereAutorizacionPrevia { importe := euros 12000000 } = false := by decide
example : RequiereAutorizacionPrevia { importe := euros 12000001 } = true := by decide
example : PuedeConcederse { importe := euros 12000000 } = true := by decide
example : PuedeConcederse { importe := euros 15000000 } = false := by decide
example : PuedeConcederse { importe := euros 15000000, autorizadaPorElConsejoDeMinistros := true } = true := by decide
example : PuedeConcederse
    { importe := euros 15000000, laNormativaAtribuyeLaAutorizacionALaComisionDelegada := true,
      autorizadaPorLaComisionDelegada := true } = true := by decide

/-- [LGS 10.2] Doce millones de euros exactos no superan el umbral, porque el precepto exige cuantía
«superior», de modo que la concesión no necesita autorización previa. -/
theorem doce_millones_exactos_no_requieren_autorizacion :
    PuedeConcederse { importe := euros 12000000 } = true := by decide

/-- [LGS 10.2] Superado el umbral y sin autorización, la concesión no puede otorgarse. -/
theorem superado_el_umbral_sin_autorizacion_no_se_concede (c : ConcesionEstatal)
    (hi : umbralDeAutorizacionDelConsejoDeMinistros < c.importe)
    (ha : TieneLaAutorizacion c = false) : PuedeConcederse c = false := by
  unfold PuedeConcederse RequiereAutorizacionPrevia
  rw [decide_eq_true hi]
  simp [ha]

/-- [LGS 10.2] Si la normativa reguladora atribuye la autorización a la Comisión Delegada, no basta la
del Consejo de Ministros. -/
theorem la_comision_delegada_sustituye_al_consejo (c : ConcesionEstatal)
    (h : c.laNormativaAtribuyeLaAutorizacionALaComisionDelegada = true) :
    TieneLaAutorizacion c = c.autorizadaPorLaComisionDelegada := by
  unfold TieneLaAutorizacion
  rw [ite_eq_left h]

/-! ## Beneficiarios y entidades colaboradoras (arts. 11 y 12) -/

/-- [LGS 11.1] [LGS 11.2] [LGS 11.3] Clase de solicitante. -/
inductive ClaseDeSolicitante where
  /-- [LGS 11.1] Persona física o jurídica que realiza la actividad. -/
  | personaFisica
  /-- [LGS 11.2] Persona jurídica con miembros asociados que se comprometen a efectuar la actividad. -/
  | personaJuridica
  /-- [LGS 11.3] Agrupación de personas, comunidad de bienes o patrimonio separado sin personalidad
  jurídica. -/
  | agrupacionSinPersonalidadJuridica
  deriving Repr, DecidableEq

/-- [LGS 11] Datos del solicitante a efectos de la condición de beneficiario. -/
structure SolicitanteDeBeneficio where
  /-- [LGS 11.1] Clase de solicitante. -/
  clase : ClaseDeSolicitante := .personaFisica
  /-- [LGS 11.1] Que haya de realizar la actividad que fundamentó el otorgamiento o se encuentre en la
  situación que legitima la concesión. -/
  realizaLaActividadOEstaEnLaSituacion : Bool := true
  /-- [LGS 11.3] Que las bases reguladoras prevean expresamente el acceso de las agrupaciones sin
  personalidad jurídica. -/
  agrupacionPrevistaEnLasBases : Bool := false
  /-- [LGS 11.3, párrafo 2.º] Que consten los compromisos de ejecución y el importe de cada miembro y
  se haya nombrado representante o apoderado único. -/
  compromisosYRepresentanteUnico : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 11.1] [LGS 11.2] [LGS 11.3] Puede ser beneficiario quien realiza la actividad o está en la
situación legitimadora; la agrupación sin personalidad jurídica, además, solo si las bases lo prevén
y constan los compromisos de cada miembro y el representante único. -/
def PuedeSerBeneficiario (s : SolicitanteDeBeneficio) : Bool :=
  s.realizaLaActividadOEstaEnLaSituacion
    && (match s.clase with
        | .agrupacionSinPersonalidadJuridica =>
            s.agrupacionPrevistaEnLasBases && s.compromisosYRepresentanteUnico
        | _ => true)

example : PuedeSerBeneficiario {} = true := by decide
example : PuedeSerBeneficiario { realizaLaActividadOEstaEnLaSituacion := false } = false := by decide
example : PuedeSerBeneficiario { clase := .agrupacionSinPersonalidadJuridica } = false := by decide
example : PuedeSerBeneficiario
    { clase := .agrupacionSinPersonalidadJuridica, agrupacionPrevistaEnLasBases := true } = false := by decide
example : PuedeSerBeneficiario
    { clase := .agrupacionSinPersonalidadJuridica, agrupacionPrevistaEnLasBases := true,
      compromisosYRepresentanteUnico := true } = true := by decide
example : PuedeSerBeneficiario { agrupacionPrevistaEnLasBases := false } = true := by decide

/-- [LGS 11.3] Una agrupación sin personalidad jurídica no prevista en las bases no puede ser
beneficiaria, aunque realice la actividad. -/
theorem agrupacion_no_prevista_en_las_bases_no_es_beneficiaria (s : SolicitanteDeBeneficio)
    (hc : s.clase = .agrupacionSinPersonalidadJuridica)
    (hb : s.agrupacionPrevistaEnLasBases = false) : PuedeSerBeneficiario s = false := by
  unfold PuedeSerBeneficiario
  rw [hc]
  simp [hb]

/-- [LGS 11.2] Los miembros asociados solo son beneficiarios si las bases lo prevén; el módulo lo
registra con `agrupacionPrevistaEnLasBases` y no altera la condición del beneficiario principal. -/
theorem la_persona_juridica_depende_solo_de_realizar_la_actividad (s : SolicitanteDeBeneficio)
    (hc : s.clase = .personaJuridica) : PuedeSerBeneficiario s = s.realizaLaActividadOEstaEnLaSituacion := by
  unfold PuedeSerBeneficiario
  rw [hc]
  simp

/-- [LGS 12.2] Clases de entidad que pueden ser colaboradora. -/
inductive ClaseDeEntidadColaboradora where
  /-- [LGS 12.2] Organismos y demás entes públicos. -/
  | organismoOEntePublico
  /-- [LGS 12.2] Sociedades mercantiles participadas íntegra o mayoritariamente por las
  Administraciones públicas. -/
  | sociedadMercantilParticipada
  /-- [LGS 12.2] Asociaciones de la disposición adicional quinta de la Ley 7/1985. -/
  | asociacionDeLaLey7_1985
  /-- [LGS 12.2] Las demás personas jurídicas públicas o privadas. -/
  | otraPersonaJuridica
  deriving Repr, DecidableEq

/-- [LGS 12.2] Candidata a entidad colaboradora. -/
structure CandidataAEntidadColaboradora where
  /-- Clase de entidad. -/
  clase : ClaseDeEntidadColaboradora := .otraPersonaJuridica
  /-- [LGS 12.2] Que reúna las condiciones de solvencia y eficacia que se establezcan. -/
  reuneSolvenciaYEficacia : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 12.2] Pueden ser entidades colaboradoras los entes públicos, las sociedades participadas y
las asociaciones de la Ley 7/1985, y las demás personas jurídicas solo si reúnen las condiciones de
solvencia y eficacia. -/
def PuedeSerEntidadColaboradora (c : CandidataAEntidadColaboradora) : Bool :=
  match c.clase with
  | .otraPersonaJuridica => c.reuneSolvenciaYEficacia
  | _ => true

example : PuedeSerEntidadColaboradora {} = true := by decide
example : PuedeSerEntidadColaboradora { reuneSolvenciaYEficacia := false } = false := by decide
example : PuedeSerEntidadColaboradora
    { clase := .organismoOEntePublico, reuneSolvenciaYEficacia := false } = true := by decide

/-- [LGS 12.2] Sin solvencia y eficacia, una persona jurídica distinta de las enumeradas no puede ser
entidad colaboradora. -/
theorem otra_persona_juridica_sin_solvencia_no_colabora (c : CandidataAEntidadColaboradora)
    (hc : c.clase = .otraPersonaJuridica) (hs : c.reuneSolvenciaYEficacia = false) :
    PuedeSerEntidadColaboradora c = false := by
  unfold PuedeSerEntidadColaboradora
  rw [hc]
  simp [hs]

/-- [LGS 12.1] Los fondos entregados a la entidad colaboradora en ningún caso se consideran
integrantes de su patrimonio. -/
def LosFondosIntegranElPatrimonioDeLaEntidadColaboradora : Bool := false

example : LosFondosIntegranElPatrimonioDeLaEntidadColaboradora = false := by decide

/-- [LGS 12.3] Sujeto que actúa como entidad colaboradora de las subvenciones de otra Administración. -/
inductive SujetoColaborador where
  /-- La Administración General del Estado. -/
  | administracionGeneralDelEstado
  /-- La Administración de una comunidad autónoma. -/
  | comunidadAutonoma
  /-- Una corporación local. -/
  | corporacionLocal
  deriving Repr, DecidableEq

/-- [LGS 12.3] La colaboración recíproca es posible entre la Administración General del Estado —con sus
organismos públicos y demás entes que ajusten su actividad al derecho público— y las comunidades autónomas y
corporaciones locales, y no entre comunidades autónomas y corporaciones locales entre sí, que el precepto no
menciona.
Simplificación: los organismos públicos y entes de derecho público de cada Administración se agrupan con ella
en un solo constructor.
Caso: una corporación local como entidad colaboradora de una subvención de la Administración General del
Estado está amparada; una comunidad autónoma como colaboradora de una corporación local no lo está.
Fuente: texto del art. 12.3 en `fuentes/es/BOE-A-2003-20977.md`. -/
def AdmiteColaboracionReciproca (concedente colaboradora : SujetoColaborador) : Bool :=
  (concedente == .administracionGeneralDelEstado && colaboradora != .administracionGeneralDelEstado)
    || (concedente != .administracionGeneralDelEstado && colaboradora == .administracionGeneralDelEstado)

example : AdmiteColaboracionReciproca .administracionGeneralDelEstado .comunidadAutonoma = true := by decide
example : AdmiteColaboracionReciproca .corporacionLocal .administracionGeneralDelEstado = true := by decide
example : AdmiteColaboracionReciproca .comunidadAutonoma .corporacionLocal = false := by decide
example : AdmiteColaboracionReciproca .administracionGeneralDelEstado .administracionGeneralDelEstado =
    false := by decide

/-- [LGS 12.3] Una comunidad autónoma no puede ser entidad colaboradora de una corporación local: la
reciprocidad del precepto es solo con la Administración General del Estado. -/
theorem la_reciprocidad_es_solo_con_la_administracion_del_estado (x : SujetoColaborador) :
    AdmiteColaboracionReciproca .administracionGeneralDelEstado x = true →
      x ≠ .administracionGeneralDelEstado := by
  unfold AdmiteColaboracionReciproca
  cases x <;> decide

/-! ## Prohibiciones para ser beneficiario (art. 13) -/

/-- [LGS 13.2] Circunstancias que impiden obtener la condición de beneficiario o entidad colaboradora,
salvo que por la naturaleza de la subvención se exceptúe por su normativa reguladora. -/
inductive Prohibicion where
  /-- [LGS 13.2.a] Condena firme a la pena de pérdida de la posibilidad de obtener subvenciones o por
  delitos de prevaricación, cohecho, malversación, tráfico de influencias, fraudes y exacciones
  ilegales o delitos urbanísticos. -/
  | condenaPenalFirme
  /-- [LGS 13.2.b] Concurso voluntario solicitado, insolvencia, concurso sin convenio eficaz,
  intervención judicial o inhabilitación concursal vigente. -/
  | concursoOInsolvencia
  /-- [LGS 13.2.c] Resolución firme de un contrato con la Administración por causa imputable al
  contratista. -/
  | resolucionFirmeDeContrato
  /-- [LGS 13.2.d] Incurrir en los supuestos de la Ley 3/2015 de alto cargo, de la Ley 53/1984 de
  incompatibilidades o ser cargo electivo de la Ley Orgánica 5/1985. -/
  | altoCargoOIncompatibilidad
  /-- [LGS 13.2.e] No hallarse al corriente de las obligaciones tributarias o frente a la Seguridad
  Social. -/
  | noAlCorrienteTributarioOSeguridadSocial
  /-- [LGS 13.2.f] Tener la residencia fiscal en un país o territorio calificado como paraíso
  fiscal. -/
  | residenciaFiscalEnParaisoFiscal
  /-- [LGS 13.2.g] No hallarse al corriente de pago de obligaciones por reintegro de subvenciones. -/
  | noAlCorrienteDeReintegro
  /-- [LGS 13.2.h] Sanción firme con la pérdida de la posibilidad de obtener subvenciones. -/
  | sancionFirmeDePerdida
  /-- [LGS 13.2.i] Agrupación del art. 11.3 en la que concurre la prohibición en cualquiera de sus
  miembros. -/
  | agrupacionConMiembroProhibido
  /-- [LGS 13.2.j] Empresa de la que pueda presumirse que es continuación o que deriva, por
  transformación, fusión o sucesión, de otra en la que concurrieron las prohibiciones. -/
  | continuacionDeEmpresaProhibida
  deriving Repr, DecidableEq

/-- [LGS 13.3] Prohibiciones que en ningún caso admiten la excepción del art. 13.2. -/
inductive ProhibicionAbsoluta where
  /-- [LGS 13.3, párrafo 1.º] Asociación incursa en las causas de prohibición de los apartados 5 y 6
  del art. 4 de la Ley Orgánica 1/2002. -/
  | asociacionEnCausasDeLaLeyOrganica1_2002
  /-- [LGS 13.3, párrafo 2.º] Asociación con el procedimiento administrativo de inscripción suspendido
  por indicios racionales de ilicitud penal. -/
  | asociacionConInscripcionSuspendida
  deriving Repr, DecidableEq

/-- [LGS 13.3bis] Importe a partir del cual las personas con ánimo lucrativo sujetas a la Ley 3/2004
deben acreditar el cumplimiento de los plazos de pago: más de 30.000 euros. -/
def umbralDeAcreditacionDeLosPlazosDePago : Centimos := euros 30000

/-- [LGS 13.3bis] Plazo de acreditación: diez días hábiles desde la notificación de la propuesta de
resolución provisional, salvo que las bases reguladoras prevean otro plazo o momento. -/
def diasHabilesParaAcreditarLosPlazosDePago : Nat := 10

/-- [LGS 13.3bis, párrafo 3.º] Cuando se prescinde del trámite de audiencia, la acreditación se efectúa en
el plazo de diez días desde la notificación del requerimiento del órgano instructor previo a la propuesta
de resolución definitiva. -/
def diasParaAcreditarSinTramiteDeAudiencia : Nat := 10

/-- [LGS 13.3bis] Plazo de acreditación, en días, según se haya prescindido o no del trámite de audiencia. -/
def PlazoDeAcreditacionEnDias (sePrescindioDelTramiteDeAudiencia : Bool) : Nat :=
  if sePrescindioDelTramiteDeAudiencia then diasParaAcreditarSinTramiteDeAudiencia
  else diasHabilesParaAcreditarLosPlazosDePago

/-- [LGS 13.3bis, párrafo 1.º] Financiación del pago a los proveedores a efectos de la acreditación. -/
structure FinanciacionDePagos where
  /-- Que permita el cobro anticipado de la empresa proveedora. -/
  permiteElCobroAnticipadoDelProveedor : Bool := false
  /-- Que su coste corra a cargo del cliente. -/
  costeACargoDelCliente : Bool := false
  /-- Que exista posibilidad de recurso al proveedor en caso de impago. -/
  conRecursoAlProveedorEnCasoDeImpago : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 13.3bis, párrafo 1.º] La financiación que permite el cobro anticipado del proveedor se considera
válida para acreditar el cumplimiento de los plazos de pago siempre que su coste corra a cargo del cliente
y se haga sin posibilidad de recurso al proveedor en caso de impago. -/
def ValeComoAcreditacionDePagos (f : FinanciacionDePagos) : Bool :=
  !f.permiteElCobroAnticipadoDelProveedor
    || (f.costeACargoDelCliente && !f.conRecursoAlProveedorEnCasoDeImpago)

/-- [LGS 13.3bis] Cobro anticipado del proveedor con el coste a cargo del cliente y sin recurso. -/
def financiacionConCobroAnticipadoSinRecurso : FinanciacionDePagos :=
  { permiteElCobroAnticipadoDelProveedor := true, costeACargoDelCliente := true }

/-- [LGS 13.3bis] Cobro anticipado del proveedor con el coste a cargo del cliente y con recurso. -/
def financiacionConCobroAnticipadoConRecurso : FinanciacionDePagos :=
  { permiteElCobroAnticipadoDelProveedor := true, costeACargoDelCliente := true,
    conRecursoAlProveedorEnCasoDeImpago := true }

example : ValeComoAcreditacionDePagos {} = true := by decide
example : ValeComoAcreditacionDePagos financiacionConCobroAnticipadoSinRecurso = true := by decide
example : ValeComoAcreditacionDePagos financiacionConCobroAnticipadoConRecurso = false := by decide
example : diasParaAcreditarSinTramiteDeAudiencia = 10 := by decide

/-- [LGS 13.3bis, párrafo 1.º] El cobro anticipado con recurso al proveedor no acredita nada: el riesgo
tiene que quedar del lado del cliente. -/
theorem el_cobro_anticipado_con_recurso_no_acredita (f : FinanciacionDePagos)
    (ha : f.permiteElCobroAnticipadoDelProveedor = true)
    (hr : f.conRecursoAlProveedorEnCasoDeImpago = true) : ValeComoAcreditacionDePagos f = false := by
  unfold ValeComoAcreditacionDePagos
  simp [ha, hr]

/-- [LGS 13.3bis] Datos del cumplimiento del plazo de acreditación. -/
structure AcreditacionDeLosPagos where
  /-- [LGS 13.3bis] Días que las bases reguladoras dan para acreditar; `none` cuando no prevén otro plazo
  ni otro momento y rige el del apartado. El «otro momento» que las bases pueden fijar —desde cuándo
  corre el plazo— no se modela: solo se recibe el plazo en días. -/
  plazoDeLasBasesEnDias : Option Nat := none
  /-- [LGS 13.3bis] Que se haya prescindido del trámite de audiencia. -/
  sePrescindioDelTramiteDeAudiencia : Bool := false
  /-- Días transcurridos desde la notificación que abre el plazo. -/
  diasTranscurridos : Nat := 0
  deriving Repr, DecidableEq

/-- [LGS 13.3bis] Plazo aplicable, en días: el que fijen las bases reguladoras y, si no fijan ninguno, el
del apartado —diez días hábiles desde la propuesta de resolución provisional, o diez días desde el
requerimiento si se prescindió del trámite de audiencia—. -/
def PlazoAplicableDeAcreditacion (a : AcreditacionDeLosPagos) : Nat :=
  match a.plazoDeLasBasesEnDias with
  | some d => d
  | none => PlazoDeAcreditacionEnDias a.sePrescindioDelTramiteDeAudiencia

/-- [LGS 13.3bis] La acreditación está en plazo cuando se presenta dentro del plazo aplicable. -/
def AcreditacionEnPlazo (a : AcreditacionDeLosPagos) : Bool :=
  a.diasTranscurridos ≤ PlazoAplicableDeAcreditacion a

example : PlazoDeAcreditacionEnDias false = 10 := by decide
example : PlazoDeAcreditacionEnDias true = 10 := by decide
example : PlazoAplicableDeAcreditacion { diasTranscurridos := 11 } = 10 := by decide
example : PlazoAplicableDeAcreditacion { plazoDeLasBasesEnDias := some 20 } = 20 := by decide
example : AcreditacionEnPlazo { diasTranscurridos := 10 } = true := by decide
example : AcreditacionEnPlazo { diasTranscurridos := 11 } = false := by decide
example : AcreditacionEnPlazo { diasTranscurridos := 11, plazoDeLasBasesEnDias := some 20 } = true := by
  decide
example : AcreditacionEnPlazo { diasTranscurridos := 21, plazoDeLasBasesEnDias := some 20 } = false := by
  decide
example : AcreditacionEnPlazo { diasTranscurridos := 6, plazoDeLasBasesEnDias := some 5 } = false := by
  decide
example : AcreditacionEnPlazo { diasTranscurridos := 11, sePrescindioDelTramiteDeAudiencia := true } =
    false := by decide

/-- [LGS 13.3bis] Presentada la acreditación al undécimo día y sin previsión de las bases, está fuera de
plazo. -/
theorem la_acreditacion_al_undecimo_dia_esta_fuera_de_plazo :
    AcreditacionEnPlazo { diasTranscurridos := 11 } = false := by decide

/-- [LGS 13.3bis] Las bases desplazan el plazo del apartado en la medida en que lo fijen: si dan veinte
días, la acreditación presentada al undécimo está en plazo y la presentada al vigésimo primero no. -/
theorem las_bases_pueden_fijar_otro_plazo_de_acreditacion (a : AcreditacionDeLosPagos) (d : Nat)
    (hb : a.plazoDeLasBasesEnDias = some d) (h : a.diasTranscurridos ≤ d) :
    AcreditacionEnPlazo a = true := by
  unfold AcreditacionEnPlazo PlazoAplicableDeAcreditacion
  rw [hb]
  simpa using h

/-- [LGS 13.3bis] Y no lo desplazan más allá de los días que fijan: con veinte días en las bases, la
acreditación presentada al vigésimo primero está fuera de plazo. -/
theorem las_bases_no_amplian_el_plazo_mas_alla_de_sus_dias (a : AcreditacionDeLosPagos) (d : Nat)
    (hb : a.plazoDeLasBasesEnDias = some d) (h : d < a.diasTranscurridos) :
    AcreditacionEnPlazo a = false := by
  unfold AcreditacionEnPlazo PlazoAplicableDeAcreditacion
  rw [hb]
  simp [Nat.not_le_of_lt h]

/-- [LGS 13.3bis] Medios de acreditación del nivel de cumplimiento de los plazos de pago. -/
inductive MedioDeAcreditacion where
  /-- [LGS 13.3bis.a] Certificación del órgano de administración, para quien puede presentar cuenta de
  pérdidas y ganancias abreviada. -/
  | certificacionDelOrganoDeAdministracion
  /-- [LGS 13.3bis.b.1.º] Certificación de auditor inscrito en el Registro Oficial de Auditores de
  Cuentas. -/
  | certificacionDeAuditor
  /-- [LGS 13.3bis.b.2.º] Informe de procedimientos acordados por auditor inscrito en el Registro
  Oficial de Auditores de Cuentas. -/
  | informeDeProcedimientosAcordados
  /-- [LGS 13.3bis, párrafo 4.º] Justificante de haber solicitado el medio de acreditación, que se
  aporta después y en todo caso antes de la resolución de concesión. -/
  | justificanteDeHaberSolicitadoElMedio
  deriving Repr, DecidableEq

/-- [LGS 13.3bis] El justificante de haber solicitado el medio no acredita por sí solo el nivel de
cumplimiento: sirve para no perder el plazo, y el medio se aporta después. -/
def AcreditaPorSiSoloElNivelDeCumplimiento : MedioDeAcreditacion → Bool
  | .certificacionDelOrganoDeAdministracion => true
  | .certificacionDeAuditor => true
  | .informeDeProcedimientosAcordados => true
  | .justificanteDeHaberSolicitadoElMedio => false

example : AcreditaPorSiSoloElNivelDeCumplimiento .certificacionDeAuditor = true := by decide
example : AcreditaPorSiSoloElNivelDeCumplimiento .justificanteDeHaberSolicitadoElMedio = false := by decide

/-- [LGS 13.2] [LGS 13.3] [LGS 13.3bis] Situación del solicitante respecto de las prohibiciones. -/
structure SituacionDelSolicitante where
  /-- [LGS 13.2] Circunstancias del apartado 2 que concurren. -/
  prohibiciones : List Prohibicion := []
  /-- [LGS 13.3] Prohibiciones absolutas que concurren. -/
  prohibicionesAbsolutas : List ProhibicionAbsoluta := []
  /-- [LGS 13.2] Que la naturaleza de la subvención exceptúe la prohibición por su normativa
  reguladora. Solo alcanza a las circunstancias del apartado 2. -/
  excepcionPorNaturalezaDeLaSubvencion : Bool := false
  /-- [LGS 13.3bis] Importe de la subvención. -/
  importe : Centimos := 0
  /-- [LGS 13.3bis] Que sea persona física o jurídica con ánimo de lucro, distinta de una entidad de
  derecho público, sujeta a la Ley 3/2004. -/
  sujetoALaLey3_2004 : Bool := false
  /-- [LGS 13.3bis] Nivel de cumplimiento alcanzado de los plazos de pago, en puntos básicos. -/
  nivelDeCumplimiento : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LGS 13.3bis] La acreditación de los plazos de pago se exige a las personas con ánimo de lucro
sujetas a la Ley 3/2004 y distintas de las entidades de derecho público, cuando la subvención supera
los 30.000 euros. -/
def ExigeAcreditarLosPlazosDePago (s : SituacionDelSolicitante) : Bool :=
  umbralDeAcreditacionDeLosPlazosDePago < s.importe && s.sujetoALaLey3_2004

/-- [LGS 13.3bis, último párrafo] Se entiende cumplido el requisito cuando el nivel de cumplimiento de
los plazos de pago es igual o superior al porcentaje de la disposición final sexta, letra d), apartado
segundo, de la Ley 18/2022, que el módulo recibe como parámetro `nivelExigido`. -/
def CumpleElNivelDeLosPlazosDePago (nivelExigido : PuntosBasicos) (s : SituacionDelSolicitante) : Bool :=
  nivelExigido ≤ s.nivelDeCumplimiento

/-- [LGS 13.3bis] Concurre la prohibición cuando la acreditación es exigible y no se alcanza el nivel
de cumplimiento requerido. -/
def ConcurreLaProhibicionPorMorosidad (nivelExigido : PuntosBasicos)
    (s : SituacionDelSolicitante) : Bool :=
  ExigeAcreditarLosPlazosDePago s && !CumpleElNivelDeLosPlazosDePago nivelExigido s

/-- [LGS 13.2] [LGS 13.3] [LGS 13.3bis] Concurre una prohibición del apartado 2 —salvo la excepción
por naturaleza de la subvención—, del apartado 3 o del apartado 3 bis. -/
def ConcurreAlgunaProhibicion (nivelExigido : PuntosBasicos) (s : SituacionDelSolicitante) : Bool :=
  (!s.excepcionPorNaturalezaDeLaSubvencion && !s.prohibiciones.isEmpty)
    || !s.prohibicionesAbsolutas.isEmpty
    || ConcurreLaProhibicionPorMorosidad nivelExigido s

/-- [LGS 13.1] [LGS 13.2] [LGS 13.3] [LGS 13.3bis] Puede obtener la condición de beneficiario o
entidad colaboradora quien está en la situación que fundamenta la concesión y en quien no concurre
ninguna prohibición. -/
def PuedeObtenerLaCondicion (nivelExigido : PuntosBasicos) (s : SituacionDelSolicitante) : Bool :=
  !ConcurreAlgunaProhibicion nivelExigido s

example : ConcurreAlgunaProhibicion 0 {} = false := by decide
example : ConcurreAlgunaProhibicion 0 { prohibiciones := [.condenaPenalFirme] } = true := by decide
example : ConcurreAlgunaProhibicion 0
    { prohibiciones := [.condenaPenalFirme], excepcionPorNaturalezaDeLaSubvencion := true } = false := by decide
example : ConcurreAlgunaProhibicion 0
    { prohibicionesAbsolutas := [.asociacionConInscripcionSuspendida],
      excepcionPorNaturalezaDeLaSubvencion := true } = true := by decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 30000, sujetoALaLey3_2004 := true } = false := by decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 30001, sujetoALaLey3_2004 := true } = true := by decide
example : ExigeAcreditarLosPlazosDePago { importe := euros 30001, sujetoALaLey3_2004 := false } = false := by decide
example : ConcurreLaProhibicionPorMorosidad 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 4000 } = true := by decide
example : ConcurreLaProhibicionPorMorosidad 5000
    { importe := euros 50000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 5000 } = false := by decide
example : PuedeObtenerLaCondicion 0 {} = true := by decide
example : PuedeObtenerLaCondicion 0 { prohibiciones := [.noAlCorrienteTributarioOSeguridadSocial] } = false := by decide

/-- [LGS 13.3bis] Una subvención de 30.000 euros exactos no obliga a acreditar los plazos de pago,
porque el precepto exige importe «superior». -/
theorem treinta_mil_euros_exactos_no_exigen_acreditacion :
    ExigeAcreditarLosPlazosDePago { importe := euros 30000, sujetoALaLey3_2004 := true } = false := by
  decide

/-- [LGS 13.3bis] Exigida la acreditación y por debajo del nivel requerido, concurre la prohibición. -/
theorem por_debajo_del_nivel_exigido_concurre_la_prohibicion (nivelExigido : PuntosBasicos)
    (s : SituacionDelSolicitante) (h : ExigeAcreditarLosPlazosDePago s = true)
    (hn : s.nivelDeCumplimiento < nivelExigido) : PuedeObtenerLaCondicion nivelExigido s = false := by
  unfold PuedeObtenerLaCondicion ConcurreAlgunaProhibicion ConcurreLaProhibicionPorMorosidad
    CumpleElNivelDeLosPlazosDePago
  rw [h]
  simp [Nat.not_le_of_lt hn]

/-- [LGS 13.2] La excepción por naturaleza de la subvención no alcanza al apartado 3, que prohíbe en
todo caso la condición de beneficiario a las asociaciones incursas en las causas de la Ley Orgánica
1/2002. -/
theorem la_excepcion_no_alcanza_al_art13_3 (s : SituacionDelSolicitante)
    (hexc : s.excepcionPorNaturalezaDeLaSubvencion = true)
    (h13 : s.prohibiciones = [.noAlCorrienteTributarioOSeguridadSocial])
    (ha : s.prohibicionesAbsolutas = [.asociacionEnCausasDeLaLeyOrganica1_2002]) :
    ConcurreAlgunaProhibicion 0 s = true := by
  unfold ConcurreAlgunaProhibicion ConcurreLaProhibicionPorMorosidad ExigeAcreditarLosPlazosDePago
  rw [hexc, h13, ha]
  simp

/-- [LGS 13.4] [LGS 13.5] Apreciación automática de las prohibiciones. Las de la letra c) no lo son:
su apreciación y alcance se determinan conforme al art. 21 en relación con el art. 20.c) del texto
refundido de la Ley de Contratos de las Administraciones Públicas ([LGS 13.6]). -/
def SeApreciaDeFormaAutomatica : Prohibicion → Bool
  | .condenaPenalFirme => true
  | .concursoOInsolvencia => true
  | .resolucionFirmeDeContrato => false
  | .altoCargoOIncompatibilidad => true
  | .noAlCorrienteTributarioOSeguridadSocial => true
  | .residenciaFiscalEnParaisoFiscal => true
  | .noAlCorrienteDeReintegro => true
  | .sancionFirmeDePerdida => true
  | .agrupacionConMiembroProhibido => true
  | .continuacionDeEmpresaProhibida => true

example : SeApreciaDeFormaAutomatica .noAlCorrienteTributarioOSeguridadSocial = true := by decide
example : SeApreciaDeFormaAutomatica .resolucionFirmeDeContrato = false := by decide

/-- [LGS 13.6] La prohibición de la letra c) es la única que no se aprecia de forma automática: su
apreciación y alcance se determinan conforme al art. 21, en relación con el art. 20.c) del texto refundido
de la Ley de Contratos de las Administraciones Públicas. -/
theorem solo_la_letra_c_queda_fuera_de_la_apreciacion_automatica :
    SeApreciaDeFormaAutomatica .resolucionFirmeDeContrato = false := by decide

/-- [LGS 13.5] El alcance de la prohibición es el que determine la sentencia o resolución firme y, en
su defecto, no puede exceder de cinco años. -/
def AlcanceMaximoDeLaProhibicionEnAnios (derivaDeSentenciaOResolucionFirme : Bool) : Option Nat :=
  if derivaDeSentenciaOResolucionFirme then none else some 5

example : AlcanceMaximoDeLaProhibicionEnAnios true = none := by decide
example : AlcanceMaximoDeLaProhibicionEnAnios false = some 5 := by decide

/-- [LGS 13.5] Cuando la prohibición no deriva de sentencia firme, su alcance no puede exceder de cinco
años. -/
theorem prohibicion_sin_sentencia_no_excede_de_cinco_anios (anios : Nat)
    (h : AlcanceMaximoDeLaProhibicionEnAnios false = some anios) : anios ≤ 5 := by
  simp [AlcanceMaximoDeLaProhibicionEnAnios] at h
  exact Nat.le_of_eq h.symm

/-! ## Obligaciones del beneficiario y contenido de las bases (arts. 14, 17 y 18) -/

/-- [LGS 14.1] Obligaciones del beneficiario. -/
inductive Obligacion where
  /-- [LGS 14.1.a] Cumplir el objetivo, ejecutar el proyecto, realizar la actividad o adoptar el
  comportamiento que fundamenta la concesión. -/
  | cumplirElObjetivo
  /-- [LGS 14.1.b] Justificar ante el órgano concedente o la entidad colaboradora el cumplimiento de
  los requisitos y condiciones y la realización de la actividad. -/
  | justificar
  /-- [LGS 14.1.c] Someterse a las actuaciones de comprobación y de control financiero. -/
  | someterseAComprobacionYControl
  /-- [LGS 14.1.d] Comunicar la obtención de otras subvenciones, ayudas, ingresos o recursos, tan
  pronto como se conozca y en todo caso antes de la justificación. -/
  | comunicarOtrasSubvenciones
  /-- [LGS 14.1.e] Acreditar antes de la propuesta de resolución de concesión estar al corriente de
  las obligaciones tributarias y frente a la Seguridad Social. -/
  | acreditarCorrienteTributarioYSeguridadSocial
  /-- [LGS 14.1.f] Disponer de los libros contables, registros diligenciados y documentos auditados. -/
  | disponerDeLibrosYRegistros
  /-- [LGS 14.1.g] Conservar los documentos justificativos de la aplicación de los fondos. -/
  | conservarJustificantes
  /-- [LGS 14.1.h] Adoptar las medidas de difusión del art. 18.4. -/
  | adoptarMedidasDeDifusion
  /-- [LGS 14.1.i] Proceder al reintegro de los fondos percibidos en los supuestos del art. 37. -/
  | reintegrar
  deriving Repr, DecidableEq

/-- [LGS 14.1] Las nueve obligaciones del beneficiario. -/
def todasLasObligaciones : List Obligacion :=
  [.cumplirElObjetivo, .justificar, .someterseAComprobacionYControl, .comunicarOtrasSubvenciones,
   .acreditarCorrienteTributarioYSeguridadSocial, .disponerDeLibrosYRegistros, .conservarJustificantes,
   .adoptarMedidasDeDifusion, .reintegrar]

/-- [LGS 14.1] El beneficiario cumple cuando cumple las nueve obligaciones del apartado 1. -/
def CumpleTodasLasObligaciones (cumplidas : List Obligacion) : Bool :=
  todasLasObligaciones.all (fun o => cumplidas.contains o)

example : CumpleTodasLasObligaciones todasLasObligaciones = true := by decide
example : CumpleTodasLasObligaciones [] = false := by decide
example : CumpleTodasLasObligaciones
    [.cumplirElObjetivo, .justificar, .someterseAComprobacionYControl, .comunicarOtrasSubvenciones,
     .acreditarCorrienteTributarioYSeguridadSocial, .disponerDeLibrosYRegistros, .conservarJustificantes,
     .adoptarMedidasDeDifusion] = false := by decide

/-- [LGS 14.1] Incumplir una sola de las nueve obligaciones impide tener por cumplidas todas. -/
theorem falta_una_obligacion_no_se_cumplen_todas (cumplidas : List Obligacion) (o : Obligacion)
    (ho : todasLasObligaciones.contains o = true) (hc : cumplidas.contains o = false) :
    CumpleTodasLasObligaciones cumplidas = false := by
  unfold CumpleTodasLasObligaciones
  refine List.all_eq_false.mpr ⟨o, List.contains_iff_mem.mp ho, ?_⟩
  intro hcon
  rw [hc] at hcon
  exact Bool.noConfusion hcon

/-- [LGS 14.2] La rendición de cuentas del art. 34.3 de la Ley 7/1988 se instrumenta a través del
cumplimiento de la obligación de justificación del art. 14.1.b), no por una vía contable distinta. -/
def ObligacionQueInstrumentaLaRendicionDeCuentas : Obligacion := .justificar

example : ObligacionQueInstrumentaLaRendicionDeCuentas = .justificar := by decide

/-- [LGS 14.2] La rendición de cuentas al Tribunal de Cuentas se cumple justificando ante el órgano
concedente: es la misma obligación del art. 14.1.b). -/
theorem la_rendicion_de_cuentas_es_la_justificacion :
    todasLasObligaciones.contains ObligacionQueInstrumentaLaRendicionDeCuentas = true := by decide

/-- [LGS 18.4] Las medidas de difusión del carácter público de la financiación se adoptan en los
términos reglamentariamente establecidos. -/
def medidasDeDifusionExigidas : Bool := true

example : medidasDeDifusionExigidas = true := by decide

/-- [LGS 18.1] [LGS 18.2] [LGS 18.3] Medios de publicidad de las subvenciones. -/
inductive MedioDePublicidad where
  /-- [LGS 18.1] [LGS 18.2] La Base de Datos Nacional de Subvenciones, a la que las administraciones
  concedentes remiten las convocatorias y las resoluciones de concesión. -/
  | baseDeDatosNacionalDeSubvenciones
  /-- [LGS 18.1, redacción anterior] El diario oficial correspondiente. -/
  | diarioOficial
  /-- [LGS 18.3] La publicidad exigida por la Ley 19/2013 de transparencia. -/
  | publicidadDeLaLey19_2013
  /-- [LGS 18.4] La difusión del carácter público de la financiación por el beneficiario. -/
  | difusionDelCaracterPublico
  deriving Repr, DecidableEq

/-- [LGS 18.1] [LGS 18.2] La Base de Datos Nacional de Subvenciones opera como sistema nacional de
publicidad de las subvenciones. -/
def SistemaNacionalDePublicidad : MedioDePublicidad := .baseDeDatosNacionalDeSubvenciones

example : SistemaNacionalDePublicidad = .baseDeDatosNacionalDeSubvenciones := by decide

/-- [LGS 18.3] Los beneficiarios dan publicidad de las subvenciones percibidas en los términos de la
Ley 19/2013, además de la difusión del carácter público de la financiación del art. 18.4. -/
def ObligacionesDePublicidadDelBeneficiario : List MedioDePublicidad :=
  [.publicidadDeLaLey19_2013, .difusionDelCaracterPublico]

example : ObligacionesDePublicidadDelBeneficiario.contains .difusionDelCaracterPublico = true := by decide
example : ObligacionesDePublicidadDelBeneficiario.length = 2 := by decide

/-- [LGS 17.3] Contenido mínimo de las bases reguladoras. -/
inductive ExtremoDeLasBases where
  /-- [LGS 17.3.a] Definición del objeto de la subvención. -/
  | definicionDelObjeto
  /-- [LGS 17.3.b] Requisitos que deben reunir los beneficiarios y forma y plazo de presentación de
  las solicitudes. -/
  | requisitosYFormaDeSolicitud
  /-- [LGS 17.3.c] Condiciones de solvencia y eficacia de las personas jurídicas del art. 12.2. -/
  | condicionesDeSolvenciaYEficacia
  /-- [LGS 17.3.d] Procedimiento de concesión de la subvención. -/
  | procedimientoDeConcesion
  /-- [LGS 17.3.e] Criterios objetivos de otorgamiento y su ponderación. -/
  | criteriosObjetivosDeOtorgamiento
  /-- [LGS 17.3.f] Cuantía individualizada o criterios para su determinación. -/
  | cuantiaIndividualizada
  /-- [LGS 17.3.g] Órganos competentes y plazo de notificación de la resolución. -/
  | organosYPlazoDeNotificacion
  /-- [LGS 17.3.h] Libros y registros contables específicos. -/
  | librosYRegistrosContables
  /-- [LGS 17.3.i] Plazo y forma de justificación. -/
  | plazoYFormaDeJustificacion
  /-- [LGS 17.3.j] Medidas de garantía, medios de constitución y procedimiento de cancelación. -/
  | medidasDeGarantia
  /-- [LGS 17.3.k] Posibilidad de pagos anticipados y abonos a cuenta y su régimen de garantías. -/
  | pagosAnticipadosYAbonosACuenta
  /-- [LGS 17.3.l] Circunstancias que pueden dar lugar a la modificación de la resolución. -/
  | circunstanciasDeModificacion
  /-- [LGS 17.3.m] Compatibilidad o incompatibilidad con otras subvenciones, ayudas, ingresos o
  recursos. -/
  | compatibilidadConOtrasAportaciones
  /-- [LGS 17.3.n] Criterios de graduación de los posibles incumplimientos, que deben responder al
  principio de proporcionalidad. -/
  | criteriosDeGraduacionDeLosIncumplimientos
  deriving Repr, DecidableEq

/-- [LGS 17.3] Los catorce extremos que las bases reguladoras deben concretar como mínimo. -/
def extremosMinimosDeLasBases : List ExtremoDeLasBases :=
  [.definicionDelObjeto, .requisitosYFormaDeSolicitud, .condicionesDeSolvenciaYEficacia,
   .procedimientoDeConcesion, .criteriosObjetivosDeOtorgamiento, .cuantiaIndividualizada,
   .organosYPlazoDeNotificacion, .librosYRegistrosContables, .plazoYFormaDeJustificacion,
   .medidasDeGarantia, .pagosAnticipadosYAbonosACuenta, .circunstanciasDeModificacion,
   .compatibilidadConOtrasAportaciones, .criteriosDeGraduacionDeLosIncumplimientos]

/-- [LGS 17.3] Las bases están completas cuando concretan los catorce extremos del apartado 3. -/
def BasesCompletas (extremos : List ExtremoDeLasBases) : Bool :=
  extremosMinimosDeLasBases.all (fun e => extremos.contains e)

example : BasesCompletas extremosMinimosDeLasBases = true := by decide
example : BasesCompletas [.definicionDelObjeto] = false := by decide
example : BasesCompletas (extremosMinimosDeLasBases.filter (· != .criteriosDeGraduacionDeLosIncumplimientos)) =
    false := by decide

/-- [LGS 17.3.n] Sin los criterios de graduación de los incumplimientos las bases no están completas,
porque el precepto los exige como mínimo y con sujeción al principio de proporcionalidad. -/
theorem sin_criterios_de_graduacion_las_bases_estan_incompletas
    (extremos : List ExtremoDeLasBases)
    (h : extremos.contains .criteriosDeGraduacionDeLosIncumplimientos = false) :
    BasesCompletas extremos = false := by
  unfold BasesCompletas
  refine List.all_eq_false.mpr ⟨.criteriosDeGraduacionDeLosIncumplimientos, by decide, ?_⟩
  intro hcon
  rw [h] at hcon
  exact Bool.noConfusion hcon

/-! ## Financiación de la actividad y límite del coste (art. 19) -/

/-- [LGS 19.1] [LGS 19.3] Datos de la financiación de la actividad subvencionada. -/
structure Financiacion where
  /-- [LGS 19.1] Fondos propios que la normativa reguladora exige aportar, si los exige. -/
  financiacionPropiaExigida : Centimos := 0
  /-- [LGS 19.1] Fondos propios efectivamente aportados y acreditados. -/
  financiacionPropiaAportada : Centimos := 0
  /-- [LGS 19.3] Importe de esta subvención. -/
  importe : Centimos := 0
  /-- [LGS 19.3] Importe de las demás subvenciones, ayudas, ingresos o recursos percibidos para la
  misma finalidad. -/
  otrasAportaciones : Centimos := 0
  /-- [LGS 19.3] Coste de la actividad subvencionada. -/
  costeDeLaActividad : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGS 19.3] Importe total de las subvenciones, ayudas, ingresos y recursos que financian la
actividad. -/
def ImporteTotalDeLasAportaciones (f : Financiacion) : Centimos := f.importe + f.otrasAportaciones

/-- [LGS 19.3] El importe de las subvenciones no puede superar, aisladamente ni en concurrencia con
otras subvenciones, ayudas, ingresos o recursos, el coste de la actividad subvencionada. -/
def RespetaElLimiteDelCoste (f : Financiacion) : Bool :=
  ImporteTotalDeLasAportaciones f ≤ f.costeDeLaActividad

/-- [LGS 19.3] Exceso del importe total sobre el coste de la actividad, que es lo que procede
reintegrar ([LGS 37.3]). -/
def ExcesoSobreElCoste (f : Financiacion) : Centimos :=
  ImporteTotalDeLasAportaciones f - f.costeDeLaActividad

example : RespetaElLimiteDelCoste { importe := euros 8000, costeDeLaActividad := euros 10000 } = true := by decide
example : RespetaElLimiteDelCoste { importe := euros 10000, costeDeLaActividad := euros 8000 } = false := by decide
example : RespetaElLimiteDelCoste { importe := euros 10000, costeDeLaActividad := euros 10000 } = true := by decide
example : ExcesoSobreElCoste { importe := euros 10000, costeDeLaActividad := euros 8000 } = euros 2000 := by decide
example : ExcesoSobreElCoste { importe := euros 8000, costeDeLaActividad := euros 10000 } = 0 := by decide

/-- [LGS 19.3] La subvención sola, sin otras aportaciones, ya no puede superar el coste: la ley lo
prohíbe «aisladamente», no solo en concurrencia. -/
theorem la_subvencion_sola_no_puede_superar_el_coste (f : Financiacion)
    (ho : f.otrasAportaciones = 0) (hi : f.costeDeLaActividad < f.importe) :
    RespetaElLimiteDelCoste f = false := by
  unfold RespetaElLimiteDelCoste ImporteTotalDeLasAportaciones
  rw [ho, Nat.add_zero]
  simp [Nat.not_le_of_lt hi]

/-- [LGS 19.3] Actividad de 10.000 euros financiada con una sola subvención de 6.000. -/
def actividadConSubvencionDeSeisMil : Financiacion :=
  { importe := euros 6000, costeDeLaActividad := euros 10000 }

/-- [LGS 19.3] La misma actividad de 10.000 euros financiada con 6.000 de esta subvención y otros
6.000 de una aportación concurrente. -/
def actividadConSubvencionYConcurrencia : Financiacion :=
  { importe := euros 6000, otrasAportaciones := euros 6000, costeDeLaActividad := euros 10000 }

/-- [LGS 19.3] En concurrencia, dos aportaciones que por separado caben en el coste lo superan juntas
y la regla las rechaza. -/
theorem la_concurrencia_de_aportaciones_tambien_esta_limitada :
    RespetaElLimiteDelCoste actividadConSubvencionDeSeisMil = true ∧
      RespetaElLimiteDelCoste actividadConSubvencionYConcurrencia = false := by decide

/-- [LGS 19.3] [LGS 37.3] Si el importe total supera el coste, el exceso es positivo y procede el
reintegro de ese exceso. -/
theorem el_exceso_es_positivo_cuando_se_supera_el_coste (f : Financiacion)
    (h : RespetaElLimiteDelCoste f = false) : 0 < ExcesoSobreElCoste f := by
  unfold RespetaElLimiteDelCoste at h
  unfold ExcesoSobreElCoste
  exact Nat.sub_pos_of_lt (Nat.lt_of_not_le (of_decide_eq_false h))

/-- [LGS 19.3] Respetado el límite, el exceso a reintegrar es cero. -/
theorem sin_exceso_no_hay_nada_que_reintegrar (f : Financiacion)
    (h : RespetaElLimiteDelCoste f = true) : ExcesoSobreElCoste f = 0 := by
  unfold RespetaElLimiteDelCoste at h
  unfold ExcesoSobreElCoste
  exact Nat.sub_eq_zero_of_le (of_decide_eq_true h)

/-- [LGS 19.1] La aportación de fondos propios exigida debe estar acreditada en los términos del
art. 30. -/
def AcreditaLaFinanciacionPropia (f : Financiacion) : Bool :=
  f.financiacionPropiaExigida ≤ f.financiacionPropiaAportada

example : AcreditaLaFinanciacionPropia
    { financiacionPropiaExigida := euros 2000, financiacionPropiaAportada := euros 2000 } = true := by
  decide
example : AcreditaLaFinanciacionPropia
    { financiacionPropiaExigida := euros 2000, financiacionPropiaAportada := euros 1999 } = false := by
  decide

/-- [LGS 19.2] Régimen de compatibilidad o incompatibilidad para la percepción de otras subvenciones,
ayudas, ingresos o recursos para la misma finalidad. -/
inductive RegimenDeCompatibilidad where
  /-- Las aportaciones concurrentes están permitidas hasta el coste de la actividad. -/
  | compatible
  /-- Las aportaciones concurrentes están prohibidas. -/
  | incompatible
  /-- Solo están permitidas en los casos que fije la normativa reguladora. -/
  | compatibleEnLosCasosPrevistos
  deriving Repr, DecidableEq

/-- [LGS 19.2] [LGS 19.3] Aun declarada compatible la subvención, el importe conjunto no puede superar el
coste de la actividad: la compatibilidad no levanta el tope del apartado 3. En el régimen de compatibilidad
condicionada hace falta además que concurra uno de los casos previstos en la normativa reguladora. -/
def AdmiteLaAportacionConcurrente (r : RegimenDeCompatibilidad) (concurreUnCasoPrevisto : Bool)
    (f : Financiacion) : Bool :=
  (match r with
    | .incompatible => false
    | .compatible => true
    | .compatibleEnLosCasosPrevistos => concurreUnCasoPrevisto)
    && RespetaElLimiteDelCoste f

example : AdmiteLaAportacionConcurrente .compatible false
    { importe := euros 6000, otrasAportaciones := euros 3000, costeDeLaActividad := euros 10000 } = true := by
  decide
example : AdmiteLaAportacionConcurrente .incompatible true
    { importe := euros 6000, otrasAportaciones := euros 3000, costeDeLaActividad := euros 10000 } = false := by
  decide
example : AdmiteLaAportacionConcurrente .compatibleEnLosCasosPrevistos false
    { importe := euros 6000, otrasAportaciones := euros 3000, costeDeLaActividad := euros 10000 } = false := by
  decide
example : AdmiteLaAportacionConcurrente .compatibleEnLosCasosPrevistos true
    { importe := euros 6000, otrasAportaciones := euros 3000, costeDeLaActividad := euros 10000 } = true := by
  decide
example : AdmiteLaAportacionConcurrente .compatible false
    { importe := euros 6000, otrasAportaciones := euros 6000, costeDeLaActividad := euros 10000 } = false := by
  decide

/-- [LGS 19.2] [LGS 19.3] Declarar compatible una subvención no permite superar el coste de la actividad. -/
theorem la_compatibilidad_no_levanta_el_tope_del_coste (b : Bool) (f : Financiacion)
    (h : RespetaElLimiteDelCoste f = false) :
    AdmiteLaAportacionConcurrente .compatible b f = false := by
  unfold AdmiteLaAportacionConcurrente
  simp [h]

/-- [LGS 19.2] El régimen de compatibilidad condicionada no ampara la aportación concurrente si no concurre
ninguno de los casos previstos. -/
theorem la_compatibilidad_condicionada_exige_el_caso_previsto :
    AdmiteLaAportacionConcurrente .compatibleEnLosCasosPrevistos false
        { importe := euros 6000, otrasAportaciones := euros 3000, costeDeLaActividad := euros 10000 } =
      false := by
  decide

/-- [LGS 19.4] Toda alteración de las condiciones tenidas en cuenta para la concesión, y en todo caso la
obtención concurrente de aportaciones fuera de los casos permitidos, puede dar lugar a la modificación de la
resolución de concesión. -/
def ProcedeLaModificacionDeLaResolucion (alteracionDeLasCondiciones
    obtencionConcurrenteFueraDeLosCasosPermitidos : Bool) : Bool :=
  alteracionDeLasCondiciones || obtencionConcurrenteFueraDeLosCasosPermitidos

example : ProcedeLaModificacionDeLaResolucion false false = false := by decide
example : ProcedeLaModificacionDeLaResolucion true false = true := by decide
example : ProcedeLaModificacionDeLaResolucion false true = true := by decide

/-- [LGS 19.4] La obtención concurrente de aportaciones fuera de los casos permitidos basta por sí sola para
abrir la modificación de la resolución. -/
theorem la_obtencion_concurrente_ilegal_abre_la_modificacion :
    ProcedeLaModificacionDeLaResolucion false true = true := by decide

/-- [LGS 19.5] Los rendimientos financieros de los fondos librados incrementan el importe de la subvención y
se aplican a la actividad subvencionada, salvo que las bases dispongan otra cosa por razones motivadas. -/
def ImporteConLosRendimientosFinancieros (importe rendimientos : Centimos)
    (lasBasesDisponenOtraCosa : Bool) : Centimos :=
  if lasBasesDisponenOtraCosa then importe else importe + rendimientos

example : ImporteConLosRendimientosFinancieros (euros 10000) (euros 250) false = euros 10250 := by decide
example : ImporteConLosRendimientosFinancieros (euros 10000) (euros 250) true = euros 10000 := by decide

/-- [LGS 19.5] A falta de previsión motivada de las bases, los rendimientos financieros incrementan de verdad
el importe de la subvención: no se quedan en el órgano concedente. -/
theorem los_rendimientos_incrementan_la_subvencion (importe rendimientos : Centimos)
    (hr : 0 < rendimientos) :
    importe < ImporteConLosRendimientosFinancieros importe rendimientos false := by
  unfold ImporteConLosRendimientosFinancieros
  rw [ite_eq_right (by simp)]
  exact Nat.lt_add_of_pos_right hr

/-- [LGS 19.5] Cuando las bases disponen otra cosa por razones motivadas, los rendimientos no incrementan el
importe. -/
theorem las_bases_pueden_excluir_los_rendimientos (importe rendimientos : Centimos) :
    ImporteConLosRendimientosFinancieros importe rendimientos true = importe := by
  unfold ImporteConLosRendimientosFinancieros
  rw [ite_eq_left rfl]

/-- [LGS 19.1] Sin acreditar la financiación propia exigida no se cumple el apartado 1, aunque sobre
financiación. -/
theorem financiacion_propia_insuficiente_no_se_acredita (f : Financiacion)
    (h : f.financiacionPropiaAportada < f.financiacionPropiaExigida) :
    AcreditaLaFinanciacionPropia f = false := by
  unfold AcreditaLaFinanciacionPropia
  simp [Nat.not_le_of_gt h]
/-! ## Procedimientos de concesión y resolución (arts. 22 a 28) -/

/-- [LGS 22.1] [LGS 22.2] Procedimientos de concesión de subvenciones. -/
inductive ProcedimientoDeConcesion where
  /-- [LGS 22.1] Concurrencia competitiva, que es el procedimiento ordinario. -/
  | concurrenciaCompetitiva
  /-- [LGS 22.2.a] Concesión directa de las subvenciones previstas nominativamente en los
  presupuestos. -/
  | directaNominativa
  /-- [LGS 22.2.b] Concesión directa de las subvenciones cuyo otorgamiento o cuantía venga impuesto a
  la Administración por una norma de rango legal. -/
  | directaLegal
  /-- [LGS 22.2.c] Concesión directa, con carácter excepcional, por razones de interés público,
  social, económico o humanitario u otras que dificulten su convocatoria pública. -/
  | directaExcepcional
  deriving Repr, DecidableEq

/-- [LGS 22.1] El procedimiento ordinario es el de concurrencia competitiva. -/
def EsElProcedimientoOrdinario : ProcedimientoDeConcesion → Bool
  | .concurrenciaCompetitiva => true
  | .directaNominativa => false
  | .directaLegal => false
  | .directaExcepcional => false

/-- [LGS 22.2] La concesión directa solo cabe en los tres supuestos de las letras a), b) y c). -/
def AdmiteConcesionDirecta : ProcedimientoDeConcesion → Bool
  | .concurrenciaCompetitiva => false
  | .directaNominativa => true
  | .directaLegal => true
  | .directaExcepcional => true

/-- [LGS 22.1] La concurrencia competitiva compara las solicitudes presentadas y establece una
prelación con los criterios de las bases y de la convocatoria. -/
def ExigeComparacionDeSolicitudes : ProcedimientoDeConcesion → Bool
  | .concurrenciaCompetitiva => true
  | .directaNominativa => false
  | .directaLegal => false
  | .directaExcepcional => false

example : EsElProcedimientoOrdinario .concurrenciaCompetitiva = true := by decide
example : EsElProcedimientoOrdinario .directaNominativa = false := by decide
example : AdmiteConcesionDirecta .concurrenciaCompetitiva = false := by decide
example : ExigeComparacionDeSolicitudes .directaExcepcional = false := by decide

/-- [LGS 22.2] El procedimiento ordinario y la concesión directa son categorías excluyentes: el
ordinario no es concesión directa y los tres supuestos del apartado 2 no son el procedimiento
ordinario. -/
theorem lo_ordinario_no_es_concesion_directa (p : ProcedimientoDeConcesion) :
    EsElProcedimientoOrdinario p = true → AdmiteConcesionDirecta p = false := by
  cases p <;> decide

/-- [LGS 22.3] No pueden otorgarse subvenciones por cuantía superior a la determinada en la
convocatoria. -/
def RespetaLaCuantiaDeLaConvocatoria (importeDeLaConvocatoria importeConcedido : Centimos) : Bool :=
  importeConcedido ≤ importeDeLaConvocatoria

example : RespetaLaCuantiaDeLaConvocatoria (euros 100000) (euros 100000) = true := by decide
example : RespetaLaCuantiaDeLaConvocatoria (euros 100000) (euros 100001) = false := by decide

/-- [LGS 22.3] La convocatoria marca un techo: conceder exactamente su cuantía es posible y superarla
no. -/
theorem no_se_puede_conceder_mas_que_la_convocatoria (importeDeLaConvocatoria : Centimos) :
    RespetaLaCuantiaDeLaConvocatoria importeDeLaConvocatoria importeDeLaConvocatoria = true := by
  unfold RespetaLaCuantiaDeLaConvocatoria
  simp

/-- [LGS 28.3] Contenido mínimo del real decreto que regula las subvenciones de concesión directa por
razones excepcionales. -/
inductive ExtremoDelRealDecretoDeConcesionDirecta where
  /-- [LGS 28.3.a] Objeto, con indicación del carácter singular, las razones que acreditan el interés
  público, social, económico o humanitario y las que justifican la dificultad de la convocatoria. -/
  | objetoYCaracterSingular
  /-- [LGS 28.3.b] Régimen jurídico aplicable. -/
  | regimenJuridico
  /-- [LGS 28.3.c] Beneficiarios y modalidades de ayuda. -/
  | beneficiariosYModalidadesDeAyuda
  /-- [LGS 28.3.d] Procedimiento de concesión y régimen de justificación. -/
  | procedimientoYJustificacion
  deriving Repr, DecidableEq

/-- [LGS 28.2] [LGS 28.3] Los cuatro extremos que el real decreto debe contener como mínimo. -/
def extremosMinimosDelRealDecreto : List ExtremoDelRealDecretoDeConcesionDirecta :=
  [.objetoYCaracterSingular, .regimenJuridico, .beneficiariosYModalidadesDeAyuda,
   .procedimientoYJustificacion]

/-- [LGS 28.3] El real decreto está completo cuando contiene los cuatro extremos del apartado 3. -/
def RealDecretoCompleto (extremos : List ExtremoDelRealDecretoDeConcesionDirecta) : Bool :=
  extremosMinimosDelRealDecreto.all (fun e => extremos.contains e)

example : RealDecretoCompleto extremosMinimosDelRealDecreto = true := by decide
example : RealDecretoCompleto [.regimenJuridico] = false := by decide

/-- [LGS 28.3.a] Sin el objeto y el carácter singular de la subvención el real decreto no está
completo, porque es el extremo que justifica la excepción a la convocatoria pública. -/
theorem sin_objeto_el_real_decreto_esta_incompleto
    (extremos : List ExtremoDelRealDecretoDeConcesionDirecta)
    (h : extremos.contains .objetoYCaracterSingular = false) :
    RealDecretoCompleto extremos = false := by
  unfold RealDecretoCompleto
  refine List.all_eq_false.mpr ⟨.objetoYCaracterSingular, by decide, ?_⟩
  intro hcon
  rw [h] at hcon
  exact Bool.noConfusion hcon

/-- [LGS 28.1] Instrumento por el que se canaliza la concesión directa. -/
inductive InstrumentoDeLaConcesionDirecta where
  /-- [LGS 28.1] El convenio, que es el instrumento habitual de las subvenciones previstas nominativamente
  en los presupuestos del Estado o de las corporaciones locales. -/
  | convenio
  /-- [LGS 28.1] La resolución de concesión. -/
  | resolucionDeConcesion
  deriving Repr, DecidableEq

/-- [LGS 28.1] El convenio es el instrumento habitual para canalizar las subvenciones previstas
nominativamente en los presupuestos; en los demás supuestos de concesión directa lo es la resolución. -/
def InstrumentoHabitualDeLaConcesionDirecta : ProcedimientoDeConcesion → InstrumentoDeLaConcesionDirecta
  | .directaNominativa => .convenio
  | .directaExcepcional => .resolucionDeConcesion
  | .directaLegal => .resolucionDeConcesion
  | .concurrenciaCompetitiva => .resolucionDeConcesion

example : InstrumentoHabitualDeLaConcesionDirecta .directaNominativa = .convenio := by decide
example : InstrumentoHabitualDeLaConcesionDirecta .directaExcepcional = .resolucionDeConcesion := by decide

/-- [LGS 28.1] Solo la subvención nominativa se canaliza habitualmente por convenio; la excepcional del
art. 22.2.c) se rige por su real decreto y se resuelve. -/
theorem solo_la_nominativa_va_por_convenio :
    InstrumentoHabitualDeLaConcesionDirecta .directaNominativa = .convenio ∧
      InstrumentoHabitualDeLaConcesionDirecta .directaExcepcional = .resolucionDeConcesion := by decide

/-- [LGS 25.4] Plazo máximo general para resolver y notificar la resolución del procedimiento de
concesión: seis meses. -/
def plazoMaximoDeResolucionEnMeses : Nat := 6

/-- [LGS 25.4] [LGS 25.5] Tramitación del procedimiento de concesión. -/
structure TramitacionDeLaConcesion where
  /-- Procedimiento seguido. -/
  procedimiento : ProcedimientoDeConcesion := .concurrenciaCompetitiva
  /-- [LGS 25.4] Plazo mayor que, en su caso, fije una norma con rango de ley. -/
  plazoMayorFijadoPorLey : Option Nat := none
  /-- [LGS 25.4] Plazo mayor previsto en la normativa de la Unión Europea. -/
  plazoMayorDelDerechoDeLaUnion : Option Nat := none
  /-- Meses transcurridos desde la publicación de la convocatoria o desde la fecha en que se pospuso
  su eficacia. -/
  mesesTranscurridos : Nat := 0
  /-- Que se haya resuelto y notificado la resolución. -/
  resueltaYNotificada : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 25.4] Plazo máximo aplicable: seis meses, salvo que una norma con rango de ley establezca un
plazo mayor o así venga previsto en la normativa de la Unión Europea. -/
def PlazoMaximoEnMeses (t : TramitacionDeLaConcesion) : Nat :=
  max plazoMaximoDeResolucionEnMeses
    (max (t.plazoMayorFijadoPorLey.getD 0) (t.plazoMayorDelDerechoDeLaUnion.getD 0))

/-- [LGS 25.5] El silencio desestimatorio se aplica a la concurrencia competitiva y, según el criterio
`silencioDesestimatorioEnConcesionDirecta`, también a la concesión directa. -/
def SeAplicaElSilencioDesestimatorio (c : Criterios) (p : ProcedimientoDeConcesion) : Bool :=
  p == .concurrenciaCompetitiva || c.silencioDesestimatorioEnConcesionDirecta

/-- [LGS 25.5] Vencido el plazo máximo sin haberse notificado la resolución, los interesados pueden
entender desestimada por silencio administrativo la solicitud de concesión. -/
def EntendidaDesestimada (c : Criterios) (t : TramitacionDeLaConcesion) : Bool :=
  SeAplicaElSilencioDesestimatorio c t.procedimiento && !t.resueltaYNotificada
    && PlazoMaximoEnMeses t < t.mesesTranscurridos

example : PlazoMaximoEnMeses {} = 6 := by decide
example : PlazoMaximoEnMeses { plazoMayorFijadoPorLey := some 9 } = 9 := by decide
example : PlazoMaximoEnMeses { plazoMayorDelDerechoDeLaUnion := some 12 } = 12 := by decide
example : PlazoMaximoEnMeses { plazoMayorFijadoPorLey := some 3 } = 6 := by decide
example : EntendidaDesestimada {} { mesesTranscurridos := 6 } = false := by decide
example : EntendidaDesestimada {} { mesesTranscurridos := 7 } = true := by decide
example : EntendidaDesestimada {} { mesesTranscurridos := 7, resueltaYNotificada := true } = false := by decide
example : EntendidaDesestimada {} { procedimiento := .directaNominativa, mesesTranscurridos := 7 } = true := by
  decide
example : EntendidaDesestimada { silencioDesestimatorioEnConcesionDirecta := false }
    { procedimiento := .directaNominativa, mesesTranscurridos := 7 } = false := by decide

/-- [LGS 25.4] [LGS 25.5] Notificada la resolución dentro del plazo, no hay silencio que apreciar. -/
theorem notificada_en_plazo_no_hay_silencio (c : Criterios) (t : TramitacionDeLaConcesion)
    (h : t.resueltaYNotificada = true) : EntendidaDesestimada c t = false := by
  unfold EntendidaDesestimada
  simp [h]

/-- [LGS 25.5] En la concurrencia competitiva el silencio desestimatorio se aplica siempre, cualquiera
que sea el criterio sobre la concesión directa. -/
theorem el_silencio_se_aplica_a_la_concurrencia (c : Criterios) :
    SeAplicaElSilencioDesestimatorio c .concurrenciaCompetitiva = true := rfl

/-- [LGS 25.4] [LGS 25.5] En la concurrencia competitiva, siete meses sin notificar dejan la solicitud
desestimada por silencio. -/
theorem siete_meses_sin_notificar_desestiman_la_solicitud (c : Criterios) :
    EntendidaDesestimada c { mesesTranscurridos := 7 } = true := by
  unfold EntendidaDesestimada
  rw [el_silencio_se_aplica_a_la_concurrencia c]
  decide

/-- [LGS 25.4] Un plazo mayor fijado por ley desplaza el de seis meses: con nueve meses, siete no
agotan el plazo y no hay silencio. -/
theorem el_plazo_legal_mayor_evita_el_silencio (c : Criterios) :
    EntendidaDesestimada c { plazoMayorFijadoPorLey := some 9, mesesTranscurridos := 7 } = false := by
  unfold EntendidaDesestimada
  rw [el_silencio_se_aplica_a_la_concurrencia c]
  decide

/-- [LGS 25.3] La resolución hace constar de manera expresa la desestimación del resto de las solicitudes
cuando concede la subvención a unos solicitantes y hay otros. -/
def ResolucionBienFormada (concedeAlgunSolicitante hayOtrasSolicitudes
    desestimaExpresamenteElResto : Bool) : Bool :=
  !(concedeAlgunSolicitante && hayOtrasSolicitudes) || desestimaExpresamenteElResto

example : ResolucionBienFormada true true true = true := by decide
example : ResolucionBienFormada true true false = false := by decide
example : ResolucionBienFormada true false false = true := by decide

/-- [LGS 25.3] La resolución que concede a unos y no desestima expresamente el resto de las solicitudes está
mal formada. -/
theorem la_resolucion_debe_desestimar_el_resto :
    ResolucionBienFormada true true false = false := by decide

/-! ## Subcontratación (art. 29) -/

/-- [LGS 29.2] Tope de subcontratación cuando las bases reguladoras no fijan otro porcentaje: el 50 por
ciento del importe de la actividad subvencionada. -/
def topeDeSubcontratacionPorDefecto : PuntosBasicos := 5000

/-- [LGS 29.3] Porcentaje del importe de la subvención que, superado, exige contrato escrito y
autorización previa: el 20 por ciento. -/
def porcentajeQueExigeAutorizacionPrevia : PuntosBasicos := 2000

/-- [LGS 29.3] Importe de la subvención por encima del cual se exigen contrato escrito y autorización
previa: más de 60.000 euros. -/
def importeQueExigeAutorizacionPrevia : Centimos := euros 60000

/-- [LGS 29.1] [LGS 29.2] [LGS 29.3] [LGS 29.4] Datos de la actividad subcontratada. -/
structure Subcontratacion where
  /-- [LGS 29.2] Importe de la actividad subvencionada, que es la base del porcentaje del apartado
  2. -/
  importeDeLaActividadSubvencionada : Centimos := 0
  /-- [LGS 29.3] Importe de la subvención, que es la base del porcentaje del apartado 3. -/
  importeDeLaSubvencion : Centimos := 0
  /-- Importe de la actividad concertada con terceros. -/
  importeConcertado : Centimos := 0
  /-- [LGS 29.2] Porcentaje que, en su caso, fijan las bases reguladoras. -/
  porcentajeDeLasBases : Option PuntosBasicos := none
  /-- [LGS 29.2] Que la normativa reguladora de la subvención prevea la subcontratación. -/
  previstaEnLaNormativaReguladora : Bool := true
  /-- [LGS 29.2, párrafo 2.º] Que la actividad concertada aumente el coste sin aportar valor añadido al
  contenido de la subvención. -/
  aumentaElCosteSinValorAniadido : Bool := false
  /-- [LGS 29.3.a] Que el contrato se celebre por escrito. -/
  contratoPorEscrito : Bool := false
  /-- [LGS 29.3.b] Que la celebración se autorice previamente por la entidad concedente. -/
  autorizadaPreviamentePorLaEntidadConcedente : Bool := false
  /-- [LGS 29.4] Que el contrato se haya fraccionado para eludir los requisitos del apartado 3. -/
  fraccionadaParaEludirLosRequisitos : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 29.2] Porcentaje máximo de subcontratación aplicable: el de las bases o, en su defecto, el
50 por ciento. -/
def TopeDeSubcontratacion (s : Subcontratacion) : PuntosBasicos :=
  s.porcentajeDeLasBases.getD topeDeSubcontratacionPorDefecto

/-- [LGS 29.2] La actividad concertada está dentro del tope cuando no excede el porcentaje aplicable
del importe de la actividad subvencionada. -/
def DentroDelTope (s : Subcontratacion) : Bool :=
  s.importeConcertado * 10000 ≤ s.importeDeLaActividadSubvencionada * TopeDeSubcontratacion s

/-- [LGS 29.3] La actividad concertada excede del 20 por ciento del importe de la subvención. -/
def ExcedeElPorcentajeDelVeinte (s : Subcontratacion) : Bool :=
  porcentajeQueExigeAutorizacionPrevia * s.importeDeLaSubvencion < s.importeConcertado * 10000

/-- [LGS 29.3, «dicho importe»] Importe al que se refiere el umbral de 60.000 euros: el de la
subvención o el de la actividad concertada, según el criterio del módulo. -/
def ImporteDeReferenciaDelArt29_3 (c : Criterios) (s : Subcontratacion) : Centimos :=
  if c.importeDelArt29_3EsElDeLaSubvencion then s.importeDeLaSubvencion else s.importeConcertado

/-- [LGS 29.3] Se exigen contrato escrito y autorización previa cuando la actividad concertada excede
del 20 por ciento del importe de la subvención y ese importe supera los 60.000 euros. -/
def ExigeAutorizacionPrevia (c : Criterios) (s : Subcontratacion) : Bool :=
  ExcedeElPorcentajeDelVeinte s
    && importeQueExigeAutorizacionPrevia < ImporteDeReferenciaDelArt29_3 c s

/-- [LGS 29.2] [LGS 29.3] [LGS 29.4] La subcontratación es posible si la prevé la normativa
reguladora, no aumenta el coste sin valor añadido, no se ha fraccionado el contrato y, cuando se
exigen, constan el contrato escrito y la autorización previa. -/
def SubcontratacionPermitida (c : Criterios) (s : Subcontratacion) : Bool :=
  s.previstaEnLaNormativaReguladora && !s.aumentaElCosteSinValorAniadido
    && !s.fraccionadaParaEludirLosRequisitos && DentroDelTope s
    && (!ExigeAutorizacionPrevia c s || (s.contratoPorEscrito && s.autorizadaPreviamentePorLaEntidadConcedente))

/-- [LGS 29.2] Actividad de 100.000 euros subvencionada con 100.000, de la que se subcontratan 40.000
sin que las bases fijen porcentaje. -/
def subcontratacionDelCuarentaPorCiento : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 100000, importeDeLaSubvencion := euros 100000,
    importeConcertado := euros 40000 }

/-- [LGS 29.2] Actividad de 100.000 euros subvencionada con 100.000, de la que se subcontratan 60.000. -/
def subcontratacionDelSesentaPorCiento : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 100000, importeDeLaSubvencion := euros 100000,
    importeConcertado := euros 60000 }

/-- [LGS 29.3] Subvención de 50.000 euros de la que se subcontratan 20.000: se supera el 20 por ciento
pero el importe de la subvención no llega a 60.000 euros. -/
def subcontratacionBajoElUmbralDeSesentaMil : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 50000, importeDeLaSubvencion := euros 50000,
    importeConcertado := euros 20000 }

/-- [LGS 29.2] La subcontratación del 60 por ciento con bases que fijan el tope en el 70 por ciento y con
contrato escrito y autorización previa. -/
def subcontratacionDelSesentaPorCientoAutorizada : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 100000, importeDeLaSubvencion := euros 100000,
    importeConcertado := euros 60000, porcentajeDeLasBases := some 7000, contratoPorEscrito := true,
    autorizadaPreviamentePorLaEntidadConcedente := true }

/-- [LGS 29.3] La subcontratación del 40 por ciento con contrato escrito y autorización previa. -/
def subcontratacionDelCuarentaPorCientoAutorizada : Subcontratacion :=
  { importeDeLaActividadSubvencionada := euros 100000, importeDeLaSubvencion := euros 100000,
    importeConcertado := euros 40000, contratoPorEscrito := true,
    autorizadaPreviamentePorLaEntidadConcedente := true }

example : TopeDeSubcontratacion {} = 5000 := by decide
example : TopeDeSubcontratacion { porcentajeDeLasBases := some 7000 } = 7000 := by decide
example : DentroDelTope subcontratacionDelCuarentaPorCiento = true := by decide
example : DentroDelTope subcontratacionDelSesentaPorCiento = false := by decide
example : DentroDelTope { subcontratacionDelSesentaPorCiento with porcentajeDeLasBases := some 7000 } = true := by
  decide
example : ExcedeElPorcentajeDelVeinte subcontratacionDelCuarentaPorCiento = true := by decide
example : ExcedeElPorcentajeDelVeinte { importeDeLaSubvencion := euros 100000, importeConcertado := euros 20000 } =
    false := by decide
example : ExigeAutorizacionPrevia {} subcontratacionDelCuarentaPorCiento = true := by decide
example : ExigeAutorizacionPrevia {} subcontratacionBajoElUmbralDeSesentaMil = false := by decide
example : ExigeAutorizacionPrevia { importeDelArt29_3EsElDeLaSubvencion := false }
    subcontratacionDelCuarentaPorCiento = false := by decide
example : SubcontratacionPermitida {} subcontratacionDelSesentaPorCiento = false := by decide
example : SubcontratacionPermitida {} subcontratacionDelSesentaPorCientoAutorizada = true := by decide
example : SubcontratacionPermitida {} subcontratacionDelCuarentaPorCiento = false := by decide
example : SubcontratacionPermitida {} subcontratacionDelCuarentaPorCientoAutorizada = true := by decide
example : SubcontratacionPermitida {}
    { subcontratacionDelSesentaPorCiento with porcentajeDeLasBases := some 7000 } = false := by decide

/-- [LGS 29.2] Sin previsión en las bases, el tope es el 50 por ciento: subcontratar el 60 por ciento
de la actividad subvencionada no está permitido. -/
theorem el_sesenta_por_ciento_supera_el_tope_por_defecto :
    DentroDelTope subcontratacionDelSesentaPorCiento = false := by decide

/-- [LGS 29.2] Las bases pueden fijar un porcentaje distinto del 50 por ciento y entonces ese es el
tope aplicable. -/
theorem las_bases_pueden_ampliar_el_tope (s : Subcontratacion) (pb : PuntosBasicos)
    (h : s.porcentajeDeLasBases = some pb) : TopeDeSubcontratacion s = pb := by
  unfold TopeDeSubcontratacion
  rw [h]
  rfl

/-- [LGS 29.4] Un contrato fraccionado para eludir los requisitos del apartado 3 impide la
subcontratación aunque respete el tope y esté documentado. -/
theorem el_fraccionamiento_impide_subcontratar (c : Criterios) (s : Subcontratacion)
    (h : s.fraccionadaParaEludirLosRequisitos = true) : SubcontratacionPermitida c s = false := by
  unfold SubcontratacionPermitida
  simp [h]

/-- [LGS 29.2, párrafo 2.º] La actividad concertada que aumenta el coste sin aportar valor añadido no
puede subcontratarse. -/
theorem sin_valor_aniadido_no_hay_subcontratacion (c : Criterios) (s : Subcontratacion)
    (h : s.aumentaElCosteSinValorAniadido = true) : SubcontratacionPermitida c s = false := by
  unfold SubcontratacionPermitida
  simp [h]

/-- [LGS 29.3] Superados el 20 por ciento del importe de la subvención y los 60.000 euros, la
subcontratación sin contrato escrito y sin autorización previa no es válida. -/
theorem superado_el_veinte_por_ciento_sin_autorizacion_no_hay_subcontratacion
    (c : Criterios) (s : Subcontratacion)
    (he : ExigeAutorizacionPrevia c s = true)
    (hesc : s.contratoPorEscrito = false ∨ s.autorizadaPreviamentePorLaEntidadConcedente = false) :
    SubcontratacionPermitida c s = false := by
  unfold SubcontratacionPermitida
  rw [he]
  rcases hesc with h | h <;> simp [h]

/-- [LGS 29.7] Destinatarios con los que el beneficiario no puede concertar la actividad. -/
inductive DestinatarioDeLaSubcontratacion where
  /-- [LGS 29.7.a] Personas o entidades incursas en alguna de las prohibiciones del art. 13. -/
  | incursoEnLasProhibicionesDelArt13
  /-- [LGS 29.7.b] Personas o entidades que hayan percibido otras subvenciones para la misma
  actividad. -/
  | perceptorDeOtrasSubvencionesParaLaActividad
  /-- [LGS 29.7.c] Intermediarios o asesores cuyos pagos se definan como un porcentaje del coste total
  de la operación, con el dato de si ese pago está justificado con referencia al valor de mercado del
  trabajo realizado o de los servicios prestados. -/
  | intermediarioConPagoPorcentual (justificadoPorValorDeMercado : Bool)
  /-- [LGS 29.7.d] Personas o entidades vinculadas con el beneficiario. -/
  | entidadVinculadaConElBeneficiario
  /-- [LGS 29.7.e] Solicitantes de la misma convocatoria que no obtuvieron subvención. -/
  | solicitanteSinSubvencionEnLaMismaConvocatoria
  deriving Repr, DecidableEq

/-- [LGS 29.7.d] Requisitos para concertar con una entidad vinculada. -/
structure EntidadVinculada where
  /-- [LGS 29.7.d.1.ª] Que se obtenga la previa autorización expresa del órgano concedente. -/
  autorizacionExpresaDelOrganoConcedente : Bool := false
  /-- Importe subvencionable de la actividad concertada. -/
  importeSubvencionable : Centimos := 0
  /-- [LGS 29.7.d.2.ª] Coste incurrido por la entidad vinculada, acreditado en la justificación. -/
  costeIncurridoPorLaVinculada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGS 29.7.d] La vinculada solo admite la concertación con autorización expresa previa y sin que el
importe subvencionable exceda del coste incurrido por ella. -/
def CumpleLosRequisitosDeVinculada (v : EntidadVinculada) : Bool :=
  v.autorizacionExpresaDelOrganoConcedente && v.importeSubvencionable ≤ v.costeIncurridoPorLaVinculada

/-- [LGS 29.7] La concertación está prohibida con los destinatarios de las letras a), b) y e), con el
intermediario o asesor de la letra c) cuyo pago porcentual no esté justificado con referencia al valor de
mercado y con la entidad vinculada que no cumpla los dos requisitos de la letra d). -/
def ConcertacionProhibida (d : DestinatarioDeLaSubcontratacion) (v : EntidadVinculada) : Bool :=
  match d with
  | .incursoEnLasProhibicionesDelArt13 => true
  | .perceptorDeOtrasSubvencionesParaLaActividad => true
  | .intermediarioConPagoPorcentual justificadoPorValorDeMercado => !justificadoPorValorDeMercado
  | .entidadVinculadaConElBeneficiario => !CumpleLosRequisitosDeVinculada v
  | .solicitanteSinSubvencionEnLaMismaConvocatoria => true

example : CumpleLosRequisitosDeVinculada
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = false := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := false, importeSubvencionable := euros 5000,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .entidadVinculadaConElBeneficiario
    { autorizacionExpresaDelOrganoConcedente := true, importeSubvencionable := euros 5001,
      costeIncurridoPorLaVinculada := euros 5000 } = true := by decide
example : ConcertacionProhibida .solicitanteSinSubvencionEnLaMismaConvocatoria {} = true := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual false) {} = true := by decide
example : ConcertacionProhibida (.intermediarioConPagoPorcentual true) {} = false := by decide

/-- [LGS 29.7.c] El pago porcentual a un intermediario o asesor no impide por sí solo concertar: si está
justificado con referencia al valor de mercado del trabajo realizado o de los servicios prestados, la
prohibición no se aplica. -/
theorem el_pago_porcentual_justificado_por_el_valor_de_mercado_no_prohibe (v : EntidadVinculada) :
    ConcertacionProhibida (.intermediarioConPagoPorcentual true) v = false := by
  rfl

/-- [LGS 29.7.c] La prohibición del intermediario con pago porcentual depende solo de si ese pago está
justificado con referencia al valor de mercado: sin justificación prohíbe y con ella no. -/
theorem la_justificacion_por_el_valor_de_mercado_decide_la_prohibicion (j : Bool)
    (v : EntidadVinculada) : ConcertacionProhibida (.intermediarioConPagoPorcentual j) v = !j := by
  cases j <;> rfl

/-- [LGS 29.7.d] La autorización del órgano concedente, sola, no basta para contratar con una entidad
vinculada: el importe subvencionable tampoco puede exceder del coste incurrido por ella. -/
theorem la_autorizacion_sola_no_basta_para_la_vinculada (v : EntidadVinculada)
    (ha : v.autorizacionExpresaDelOrganoConcedente = true)
    (hc : v.costeIncurridoPorLaVinculada < v.importeSubvencionable) :
    ConcertacionProhibida .entidadVinculadaConElBeneficiario v = true := by
  unfold ConcertacionProhibida CumpleLosRequisitosDeVinculada
  rw [ha]
  simp [Nat.not_le_of_lt hc]

/-- [LGS 29.5] Frente a la Administración responde de la actividad subvencionada el beneficiario, que asume
la total responsabilidad de su ejecución. -/
inductive SujetoQueRespondeFrenteALaAdministracion where
  /-- El beneficiario. -/
  | beneficiario
  /-- El contratista con el que se ha concertado la actividad. -/
  | contratista
  deriving Repr, DecidableEq

/-- [LGS 29.5] Los contratistas quedan obligados solo ante el beneficiario; frente a la Administración responde
el beneficiario. -/
def RespondeFrenteALaAdministracion : SujetoQueRespondeFrenteALaAdministracion → Bool
  | .beneficiario => true
  | .contratista => false

example : RespondeFrenteALaAdministracion .beneficiario = true := by decide
example : RespondeFrenteALaAdministracion .contratista = false := by decide

/-- [LGS 29.5] El contratista no responde frente a la Administración de la ejecución de la actividad
subvencionada: solo está obligado ante el beneficiario. -/
theorem el_contratista_no_responde_frente_a_la_administracion :
    RespondeFrenteALaAdministracion .contratista = false := by decide

/-- [LGS 29.6] El beneficiario responde de que en la ejecución concertada se respeten los límites de
naturaleza y cuantía de los gastos subvencionables, y el contratista queda sujeto al deber de colaboración
del art. 46 para permitir la verificación. -/
def CumpleLosLimitesDeLaActividadConcertada (respetaLaNaturalezaYLaCuantia
    elContratistaColabora : Bool) : Bool :=
  respetaLaNaturalezaYLaCuantia && elContratistaColabora

example : CumpleLosLimitesDeLaActividadConcertada true true = true := by decide
example : CumpleLosLimitesDeLaActividadConcertada false true = false := by decide
example : CumpleLosLimitesDeLaActividadConcertada true false = false := by decide

/-- [LGS 29.6] [LGS 46] Si el contratista no colabora no se pueden verificar los límites y la concertación
incumple el apartado 6, aunque se hayan respetado la naturaleza y la cuantía. -/
theorem sin_colaboracion_del_contratista_no_hay_verificacion :
    CumpleLosLimitesDeLaActividadConcertada true false = false := by decide

/-! ## Justificación y gastos subvencionables (arts. 30 y 31) -/

/-- [LGS 30.2] Plazo máximo de rendición de la cuenta justificativa a falta de previsión de las bases:
tres meses desde la finalización del plazo para realizar la actividad. -/
def plazoDeRendicionDeLaCuentaJustificativaEnMeses : Nat := 3

/-- [LGS 30.1] [LGS 30.2] [LGS 30.4] Datos de la justificación de la subvención. -/
structure Justificacion where
  /-- [LGS 30.2] Que las bases reguladoras fijen la forma y el plazo de rendición. -/
  lasBasesFijanFormaYPlazo : Bool := false
  /-- Meses transcurridos desde la finalización del plazo para realizar la actividad. -/
  mesesDesdeElFinDeLaActividad : Nat := 0
  /-- Que se haya rendido la cuenta justificativa. -/
  cuentaRendida : Bool := true
  /-- [LGS 30.4] Que la actividad se haya financiado además con fondos propios u otras subvenciones o
  recursos. -/
  hayOtrasFuentesDeFinanciacion : Bool := false
  /-- [LGS 30.4] Que se acrediten el importe, la procedencia y la aplicación de esas otras fuentes. -/
  acreditadasLasOtrasFuentes : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 30.2] La justificación está en plazo cuando se rinde dentro del que fijan las bases y, a falta
de previsión, dentro de los tres meses siguientes al fin de la actividad. -/
def JustificacionEnPlazo (j : Justificacion) : Bool :=
  if j.lasBasesFijanFormaYPlazo then j.cuentaRendida
  else j.cuentaRendida && j.mesesDesdeElFinDeLaActividad ≤ plazoDeRendicionDeLaCuentaJustificativaEnMeses

/-- [LGS 30.4] Cuando la actividad se financia también con fondos propios u otras subvenciones o
recursos, debe acreditarse su importe, procedencia y aplicación. -/
def AcreditaLasOtrasFuentes (j : Justificacion) : Bool :=
  !j.hayOtrasFuentesDeFinanciacion || j.acreditadasLasOtrasFuentes

/-- [LGS 30.1] [LGS 30.2] [LGS 30.4] La justificación es correcta cuando se rinde en plazo y, si hay
otras fuentes, se acreditan. -/
def JustificacionCorrecta (j : Justificacion) : Bool :=
  JustificacionEnPlazo j && AcreditaLasOtrasFuentes j

/-- [LGS 30.7] Las subvenciones concedidas por la concurrencia de una situación en el perceptor no
requieren otra justificación que la acreditación de esa situación antes de la concesión. -/
def ExigeJustificacionDeLaAplicacion (concedidaPorConcurrenciaDeSituacion : Bool) : Bool :=
  !concedidaPorConcurrenciaDeSituacion

example : JustificacionEnPlazo {} = true := by decide
example : JustificacionEnPlazo { mesesDesdeElFinDeLaActividad := 3 } = true := by decide
example : JustificacionEnPlazo { mesesDesdeElFinDeLaActividad := 4 } = false := by decide
example : JustificacionEnPlazo { lasBasesFijanFormaYPlazo := true, mesesDesdeElFinDeLaActividad := 40 } = true := by
  decide
example : JustificacionCorrecta { hayOtrasFuentesDeFinanciacion := true } = false := by decide
example : JustificacionCorrecta
    { hayOtrasFuentesDeFinanciacion := true, acreditadasLasOtrasFuentes := true } = true := by decide
example : ExigeJustificacionDeLaAplicacion true = false := by decide
example : ExigeJustificacionDeLaAplicacion false = true := by decide

/-- [LGS 30.2] Rendida a los cuatro meses y sin previsión en las bases, la cuenta está fuera del plazo
de tres meses. -/
theorem la_cuenta_rendida_al_cuarto_mes_esta_fuera_de_plazo :
    JustificacionEnPlazo { mesesDesdeElFinDeLaActividad := 4 } = false := by decide

/-- [LGS 30.2] Si las bases fijan otra cosa, el plazo de tres meses no se aplica. -/
theorem las_bases_pueden_ampliar_el_plazo_de_justificacion (j : Justificacion)
    (h : j.lasBasesFijanFormaYPlazo = true) : JustificacionEnPlazo j = j.cuentaRendida := by
  unfold JustificacionEnPlazo
  rw [ite_eq_left h]

/-- [LGS 30.2] A falta de previsión de las bases, la cuenta rendida en el mes cuarto incumple el plazo
y habilita el reintegro del art. 37.1.c). -/
theorem justificacion_tardia_no_esta_en_plazo (j : Justificacion)
    (hb : j.lasBasesFijanFormaYPlazo = false)
    (hm : plazoDeRendicionDeLaCuentaJustificativaEnMeses < j.mesesDesdeElFinDeLaActividad) :
    JustificacionEnPlazo j = false := by
  unfold JustificacionEnPlazo
  rw [ite_eq_right (by simp [hb])]
  simp [Nat.not_le_of_lt hm]

/-! ## Gastos subvencionables (art. 31) -/

/-- [LGS 31.1] Datos de un gasto a efectos del apartado 1. -/
structure GastoSubvencionable where
  /-- [LGS 31.1] Que responda de manera indubitada a la naturaleza de la actividad subvencionada. -/
  respondeALaNaturalezaDeLaActividad : Bool := true
  /-- [LGS 31.1] Que resulte estrictamente necesario. -/
  estrictamenteNecesario : Bool := true
  /-- [LGS 31.1] Que se realice en el plazo establecido por las bases reguladoras. -/
  realizadoEnElPlazoDeLasBases : Bool := true
  /-- [LGS 31.1] Que su coste de adquisición no sea superior al valor de mercado. -/
  costeNoSuperiorAlValorDeMercado : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 31.1] Es gasto subvencionable el que responde de manera indubitada a la naturaleza de la actividad
subvencionada, resulta estrictamente necesario, se realiza en el plazo de las bases y no supera el valor de
mercado. -/
def EsGastoSubvencionable (g : GastoSubvencionable) : Bool :=
  g.respondeALaNaturalezaDeLaActividad && g.estrictamenteNecesario && g.realizadoEnElPlazoDeLasBases
    && g.costeNoSuperiorAlValorDeMercado

example : EsGastoSubvencionable {} = true := by decide
example : EsGastoSubvencionable { estrictamenteNecesario := false } = false := by decide
example : EsGastoSubvencionable { costeNoSuperiorAlValorDeMercado := false } = false := by decide
example : EsGastoSubvencionable { respondeALaNaturalezaDeLaActividad := false } = false := by decide

/-- [LGS 31.1] Un gasto que supera el valor de mercado no es subvencionable aunque sea necesario y esté en
plazo. -/
theorem sobre_el_valor_de_mercado_no_hay_gasto_subvencionable (g : GastoSubvencionable)
    (h : g.costeNoSuperiorAlValorDeMercado = false) : EsGastoSubvencionable g = false := by
  unfold EsGastoSubvencionable
  simp [h]

/-- [LGS 31.1] Cuando las bases no establecen un plazo concreto, el gasto debe realizarse antes de que
finalice el año natural en que se concedió la subvención. -/
def RealizadoAntesDelFinDelAnioDeLaConcesion (anioDeLaConcesion anioDelGasto : Nat) : Bool :=
  anioDelGasto ≤ anioDeLaConcesion

example : RealizadoAntesDelFinDelAnioDeLaConcesion 2026 2026 = true := by decide
example : RealizadoAntesDelFinDelAnioDeLaConcesion 2026 2027 = false := by decide

/-- [LGS 31.1] Sin plazo en las bases, un gasto del ejercicio siguiente al de la concesión queda fuera del
plazo y no es subvencionable. -/
theorem el_gasto_del_anio_siguiente_queda_fuera (anio : Nat) :
    RealizadoAntesDelFinDelAnioDeLaConcesion anio (anio + 1) = false := by
  unfold RealizadoAntesDelFinDelAnioDeLaConcesion
  simp

/-- [LGS 31.2] Datos del gasto realizado a efectos del apartado 2. -/
structure GastoRealizado where
  /-- [LGS 31.2] Que las bases reguladoras dispongan expresamente otra cosa. -/
  lasBasesDisponenOtraCosa : Bool := false
  /-- [LGS 31.2] Que el gasto se haya pagado efectivamente antes de la finalización del período de
  justificación. -/
  pagadoAntesDelFinDelPeriodoDeJustificacion : Bool := true
  /-- [LGS 31.2] Que el beneficiario sea una empresa. -/
  beneficiarioEsEmpresa : Bool := false
  /-- [LGS 31.2] Que el gasto se haya abonado en los plazos de la normativa sectorial o, en su defecto, de la
  Ley 3/2004 de morosidad. -/
  abonadoEnLosPlazosDePagoDeLaLey3_2004 : Bool := true
  deriving Repr, DecidableEq

/-- [LGS 31.2] Salvo disposición expresa en contrario de las bases, se considera gasto realizado el
efectivamente pagado antes de la finalización del período de justificación y, cuando el beneficiario es una
empresa, además abonado dentro de los plazos de la normativa sectorial o de la Ley 3/2004. -/
def EsGastoRealizado (g : GastoRealizado) : Bool :=
  g.lasBasesDisponenOtraCosa
    || (g.pagadoAntesDelFinDelPeriodoDeJustificacion
          && (!g.beneficiarioEsEmpresa || g.abonadoEnLosPlazosDePagoDeLaLey3_2004))

example : EsGastoRealizado {} = true := by decide
example : EsGastoRealizado { pagadoAntesDelFinDelPeriodoDeJustificacion := false } = false := by decide
example : EsGastoRealizado { pagadoAntesDelFinDelPeriodoDeJustificacion := false, lasBasesDisponenOtraCosa := true } =
    true := by decide
example : EsGastoRealizado { beneficiarioEsEmpresa := true } = true := by decide
example : EsGastoRealizado { beneficiarioEsEmpresa := true, abonadoEnLosPlazosDePagoDeLaLey3_2004 := false } =
    false := by decide
example : EsGastoRealizado { abonadoEnLosPlazosDePagoDeLaLey3_2004 := false } = true := by decide

/-- [LGS 31.2] Sin pago efectivo antes del fin del período de justificación no hay gasto realizado, salvo que
las bases dispongan otra cosa. -/
theorem sin_pago_no_hay_gasto_realizado (g : GastoRealizado)
    (hb : g.lasBasesDisponenOtraCosa = false)
    (hp : g.pagadoAntesDelFinDelPeriodoDeJustificacion = false) : EsGastoRealizado g = false := by
  unfold EsGastoRealizado
  simp [hb, hp]

/-- [LGS 31.2] La empresa que paga fuera de los plazos de la Ley 3/2004 no tiene gasto realizado, aunque haya
pagado antes del fin del período de justificación. -/
theorem la_empresa_que_paga_tarde_no_tiene_gasto_realizado (g : GastoRealizado)
    (hb : g.lasBasesDisponenOtraCosa = false) (he : g.beneficiarioEsEmpresa = true)
    (hm : g.abonadoEnLosPlazosDePagoDeLaLey3_2004 = false) : EsGastoRealizado g = false := by
  unfold EsGastoRealizado
  simp [hb, he, hm]

/-- [LGS 31.3] Umbrales del contrato menor a los que remite el art. 31.3. El precepto remite a la
Ley 30/2007 y el módulo no fija la cifra: la recibe como parámetro para no inventar un importe que el
texto no da. -/
structure UmbralesContratoMenor where
  /-- Umbral del contrato menor de obras. -/
  obras : Centimos
  /-- Umbral del contrato menor de servicios y de suministros. -/
  servicios : Centimos
  deriving Repr, DecidableEq

/-- [LGS 31.3] Clase de gasto subvencionable a efectos del umbral del contrato menor. -/
inductive ClaseDeGasto where
  /-- Obra. -/
  | obra
  /-- Prestación de servicio. -/
  | servicio
  /-- Entrega de bien. -/
  | suministro
  deriving Repr, DecidableEq

/-- [LGS 31.3] Umbral del contrato menor aplicable a cada clase de gasto. La «entrega del bien» se
equipara a la prestación del servicio, que es el criterio que la LCSP da a los suministros.
Duda: el art. 31.3 no separa los suministros de los servicios.
Caso: compra de equipos por 20.000 euros: entra por el umbral de servicios y no por el de obras.
Fuente: texto del art. 31.3 en `fuentes/es/BOE-A-2003-20977.md`. -/
def UmbralAplicable (u : UmbralesContratoMenor) : ClaseDeGasto → Centimos
  | .obra => u.obras
  | .servicio => u.servicios
  | .suministro => u.servicios

/-- [LGS 31.3] Número mínimo de ofertas de diferentes proveedores: tres. -/
def ofertasMinimas : Nat := 3

/-- [LGS 31.1] [LGS 31.3] Gasto subvencionable a efectos de la regla de las tres ofertas. -/
structure GastoConOfertas where
  /-- [LGS 31.1] Importe del gasto. -/
  importe : Centimos := 0
  /-- [LGS 31.3] Clase de gasto. -/
  clase : ClaseDeGasto := .servicio
  /-- [LGS 31.3] Que exista en el mercado un número suficiente de entidades que puedan realizarlo,
  prestarlo o suministrarlo. -/
  existeMercadoSuficiente : Bool := true
  /-- [LGS 31.3] Que el gasto se haya realizado con anterioridad a la subvención. -/
  gastoAnteriorALaSubvencion : Bool := false
  /-- Ofertas de diferentes proveedores solicitadas. -/
  ofertasSolicitadas : Nat := 0
  /-- [LGS 31.3] Que la oferta elegida sea la propuesta económicamente más ventajosa. -/
  elegidaLaMasVentajosa : Bool := true
  /-- [LGS 31.3] Que la elección se justifique en una memoria cuando no recae en la propuesta
  económica más ventajosa. -/
  memoriaQueJustificaLaEleccion : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 31.3] La regla de las tres ofertas se aplica cuando el gasto supera el umbral del contrato
menor y no concurre ninguna de las dos excepciones del precepto. -/
def ExigeTresOfertas (u : UmbralesContratoMenor) (g : GastoConOfertas) : Bool :=
  UmbralAplicable u g.clase < g.importe && g.existeMercadoSuficiente && !g.gastoAnteriorALaSubvencion

/-- [LGS 31.3] El gasto cumple la regla cuando no la exige o cuando se han pedido al menos tres
ofertas de diferentes proveedores y, si la elegida no es la más ventajosa, se justifica en una
memoria. -/
def CumpleLaReglaDeLasTresOfertas (u : UmbralesContratoMenor) (g : GastoConOfertas) : Bool :=
  !ExigeTresOfertas u g
    || (ofertasMinimas ≤ g.ofertasSolicitadas
          && (g.elegidaLaMasVentajosa || g.memoriaQueJustificaLaEleccion))

/-- Umbrales de prueba: el módulo no fija las cifras del contrato menor de la LCSP a las que remite el
art. 31.3, de modo que los ejemplos usan estos valores. -/
def umbralesDePrueba : UmbralesContratoMenor := { obras := euros 50000, servicios := euros 18000 }

example : UmbralAplicable umbralesDePrueba .obra = euros 50000 := by decide
example : UmbralAplicable umbralesDePrueba .suministro = euros 18000 := by decide
example : ExigeTresOfertas umbralesDePrueba { importe := euros 18000, clase := .servicio } = false := by decide
example : ExigeTresOfertas umbralesDePrueba { importe := euros 18001, clase := .servicio } = true := by decide
example : ExigeTresOfertas umbralesDePrueba { importe := euros 40000, clase := .obra } = false := by decide
example : ExigeTresOfertas umbralesDePrueba { importe := euros 55000, clase := .obra } = true := by decide
example : ExigeTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, existeMercadoSuficiente := false } = false := by decide
example : ExigeTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, gastoAnteriorALaSubvencion := true } = false := by decide
example : CumpleLaReglaDeLasTresOfertas umbralesDePrueba
    { importe := euros 18000, clase := .servicio, ofertasSolicitadas := 0 } = true := by decide
example : CumpleLaReglaDeLasTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, ofertasSolicitadas := 2 } = false := by decide
example : CumpleLaReglaDeLasTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, ofertasSolicitadas := 3 } = true := by decide
example : CumpleLaReglaDeLasTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, ofertasSolicitadas := 3, elegidaLaMasVentajosa := false } = false := by
  decide
example : CumpleLaReglaDeLasTresOfertas umbralesDePrueba
    { importe := euros 55000, clase := .obra, ofertasSolicitadas := 3, elegidaLaMasVentajosa := false,
      memoriaQueJustificaLaEleccion := true } = true := by decide

/-- [LGS 31.3] Un gasto que no supera el umbral del contrato menor no obliga a pedir tres ofertas, sea
cual sea el número pedido. -/
theorem bajo_el_umbral_no_se_exigen_tres_ofertas (u : UmbralesContratoMenor) (g : GastoConOfertas)
    (h : g.importe ≤ UmbralAplicable u g.clase) : CumpleLaReglaDeLasTresOfertas u g = true := by
  unfold CumpleLaReglaDeLasTresOfertas ExigeTresOfertas
  have hnot : ¬ UmbralAplicable u g.clase < g.importe := Nat.not_lt_of_le h
  simp [hnot]

/-- [LGS 31.3] Dos ofertas de diferentes proveedores no llegan al mínimo de tres. -/
theorem dos_ofertas_no_bastan (u : UmbralesContratoMenor) (g : GastoConOfertas)
    (he : ExigeTresOfertas u g = true) (h : g.ofertasSolicitadas = 2) :
    CumpleLaReglaDeLasTresOfertas u g = false := by
  unfold CumpleLaReglaDeLasTresOfertas
  rw [he, h]
  simp [ofertasMinimas]

/-- [LGS 31.3] Elegir la oferta que no es la más ventajosa sin memoria que lo justifique incumple la
regla aunque se hayan pedido tres ofertas. -/
theorem sin_memoria_no_basta_la_oferta_mas_cara (u : UmbralesContratoMenor) (g : GastoConOfertas)
    (he : ExigeTresOfertas u g = true) (h3 : ofertasMinimas ≤ g.ofertasSolicitadas)
    (hv : g.elegidaLaMasVentajosa = false) (hm : g.memoriaQueJustificaLaEleccion = false) :
    CumpleLaReglaDeLasTresOfertas u g = false := by
  unfold CumpleLaReglaDeLasTresOfertas
  rw [he]
  simp [h3, hv, hm]

/-- [LGS 31.4.a] Período mínimo durante el que el beneficiario debe destinar los bienes inventariables
al fin de la subvención: cinco años si son inscribibles en un registro público y dos para el resto. -/
def PeriodoMinimoDeDestinoEnAnios (inscribibleEnRegistroPublico : Bool) : Nat :=
  if inscribibleEnRegistroPublico then 5 else 2

/-- [LGS 31.4.a] [LGS 31.4.b] [LGS 31.5] Destino de un bien inventariable adquirido con la
subvención. -/
structure DestinoDelBien where
  /-- [LGS 31.4.a] Que el bien sea inscribible en un registro público. -/
  inscribibleEnRegistroPublico : Bool := false
  /-- Años durante los que se ha destinado el bien al fin de la subvención. -/
  aniosDestinadoAlFin : Nat := 0
  /-- [LGS 31.4.b] Que se haya enajenado o gravado el bien, lo que produce el incumplimiento en todo
  caso. -/
  enajenadoOGravado : Bool := false
  /-- [LGS 31.5.a] [LGS 31.5.b] Que la sustitución, el cambio de destino, la enajenación o el gravamen
  hayan sido autorizados por la Administración concedente. -/
  autorizadoPorLaAdministracionConcedente : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 31.4.b] [LGS 31.5] Se incumple la obligación de destino cuando el bien se enajena o grava, o
no se destina al fin durante el período mínimo, salvo que la sustitución, el cambio de destino, la
enajenación o el gravamen estén autorizados. -/
def IncumpleElDestino (d : DestinoDelBien) : Bool :=
  (d.enajenadoOGravado
      || PeriodoMinimoDeDestinoEnAnios d.inscribibleEnRegistroPublico > d.aniosDestinadoAlFin)
    && !d.autorizadoPorLaAdministracionConcedente

/-- [LGS 31.4.a] Un bien de prueba inscribible en registro público, destinado tres años. -/
def bienInscribibleTresAnios : DestinoDelBien :=
  { inscribibleEnRegistroPublico := true, aniosDestinadoAlFin := 3 }

/-- [LGS 31.4.a] Un bien de prueba no inscribible, destinado tres años. -/
def bienNoInscribibleTresAnios : DestinoDelBien := { aniosDestinadoAlFin := 3 }

example : PeriodoMinimoDeDestinoEnAnios true = 5 := by decide
example : PeriodoMinimoDeDestinoEnAnios false = 2 := by decide
example : IncumpleElDestino bienInscribibleTresAnios = true := by decide
example : IncumpleElDestino bienNoInscribibleTresAnios = false := by decide
example : IncumpleElDestino { bienInscribibleTresAnios with aniosDestinadoAlFin := 5 } = false := by decide
example : IncumpleElDestino { bienNoInscribibleTresAnios with aniosDestinadoAlFin := 1 } = true := by decide
example : IncumpleElDestino { bienInscribibleTresAnios with autorizadoPorLaAdministracionConcedente := true } =
    false := by decide
example : IncumpleElDestino
    { inscribibleEnRegistroPublico := true, aniosDestinadoAlFin := 4, enajenadoOGravado := true } = true := by
  decide
example : IncumpleElDestino
    { inscribibleEnRegistroPublico := true, aniosDestinadoAlFin := 4, enajenadoOGravado := true,
      autorizadoPorLaAdministracionConcedente := true } = false := by decide

/-- [LGS 31.4.a] El bien inscribible exige cinco años de destino: a los tres años la obligación está
incumplida y el art. 31.4.b) lo hace causa de reintegro. -/
theorem el_bien_inscribible_exige_cinco_anios : IncumpleElDestino bienInscribibleTresAnios = true := by
  decide

/-- [LGS 31.5] La enajenación o el gravamen autorizado por la Administración concedente no incumple la
obligación de destino. -/
theorem la_autorizacion_salva_la_enajenacion (d : DestinoDelBien)
    (h : d.autorizadoPorLaAdministracionConcedente = true) : IncumpleElDestino d = false := by
  unfold IncumpleElDestino
  simp [h]

/-- [LGS 31.7] Gastos que en ningún caso son subvencionables. -/
inductive GastoExcluido where
  /-- [LGS 31.7, párrafo 2.º.a] Intereses deudores de las cuentas bancarias. -/
  | interesesDeudoresDeCuentasBancarias
  /-- [LGS 31.7, párrafo 2.º.b] Intereses, recargos y sanciones administrativas y penales. -/
  | interesesRecargosYSanciones
  /-- [LGS 31.7, párrafo 2.º.c] Gastos de procedimientos judiciales. -/
  | gastosDeProcedimientosJudiciales
  deriving Repr, DecidableEq

/-- [LGS 31.7] Los tres gastos del párrafo segundo no son subvencionables en ningún caso, aunque las
bases los prevean. -/
def EsSubvencionableElGastoExcluido : GastoExcluido → Bool
  | .interesesDeudoresDeCuentasBancarias => false
  | .interesesRecargosYSanciones => false
  | .gastosDeProcedimientosJudiciales => false

example : EsSubvencionableElGastoExcluido .interesesRecargosYSanciones = false := by decide
example : EsSubvencionableElGastoExcluido .gastosDeProcedimientosJudiciales = false := by decide

/-- [LGS 31.7] Ninguno de los tres gastos del párrafo segundo es subvencionable, ni siquiera cuando las
bases los prevén entre los gastos financieros o de asesoría del párrafo primero. -/
theorem los_gastos_excluidos_nunca_son_subvencionables (g : GastoExcluido) :
    EsSubvencionableElGastoExcluido g = false := by
  cases g <;> rfl

/-- [LGS 31.8] Tributo a efectos del art. 31.8. -/
structure Tributo where
  /-- [LGS 31.8] Que el beneficiario lo abone efectivamente. -/
  abonadoEfectivamente : Bool := true
  /-- [LGS 31.8] Que sea un impuesto indirecto susceptible de recuperación o compensación. -/
  indirectoSusceptibleDeRecuperacion : Bool := false
  /-- [LGS 31.8] Que sea un impuesto personal sobre la renta. -/
  personalSobreLaRenta : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 31.8] Los tributos son gasto subvencionable cuando el beneficiario los abona efectivamente,
salvo los impuestos indirectos recuperables o compensables y los impuestos personales sobre la
renta. -/
def TributoSubvencionable (t : Tributo) : Bool :=
  t.abonadoEfectivamente && !t.indirectoSusceptibleDeRecuperacion && !t.personalSobreLaRenta

example : TributoSubvencionable {} = true := by decide
example : TributoSubvencionable { abonadoEfectivamente := false } = false := by decide
example : TributoSubvencionable { indirectoSusceptibleDeRecuperacion := true } = false := by decide
example : TributoSubvencionable { personalSobreLaRenta := true } = false := by decide

/-- [LGS 31.8] Un IVA soportado y recuperable no es gasto subvencionable, aunque se haya abonado. -/
theorem el_impuesto_indirecto_recuperable_no_es_subvencionable (t : Tributo)
    (h : t.indirectoSusceptibleDeRecuperacion = true) : TributoSubvencionable t = false := by
  unfold TributoSubvencionable
  simp [h]

/-- [LGS 31.8] Un tributo no abonado efectivamente no es subvencionable. -/
theorem el_tributo_no_abonado_no_es_subvencionable (t : Tributo)
    (h : t.abonadoEfectivamente = false) : TributoSubvencionable t = false := by
  unfold TributoSubvencionable
  simp [h]

/-! ## Comprobación de valores (art. 33) -/

/-- [LGS 33.4] Importe de la diferencia entre el valor comprobado por la Administración y la tasación del
perito del beneficiario a partir del cual hace falta un perito tercero: 120.000 euros. -/
def umbralDeLaDiferenciaDeTasacion : Centimos := euros 120000

/-- [LGS 33.4] Porcentaje del valor comprobado por la Administración al que debe ser inferior la
diferencia de tasación: el 10 por ciento. -/
def porcentajeDeLaDiferenciaDeTasacion : PuntosBasicos := 1000

/-- [LGS 33.4] Datos de la tasación pericial contradictoria. -/
structure TasacionContradictoria where
  /-- Valor comprobado por la Administración. -/
  valorComprobadoPorLaAdministracion : Centimos := 0
  /-- Tasación practicada por el perito del beneficiario. -/
  tasacionDelPeritoDelBeneficiario : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGS 33.4] Diferencia, en valor absoluto, entre el valor comprobado y la tasación del perito del
beneficiario. -/
def DiferenciaDeTasacion (t : TasacionContradictoria) : Centimos :=
  maxCentimos (t.valorComprobadoPorLaAdministracion - t.tasacionDelPeritoDelBeneficiario)
    (t.tasacionDelPeritoDelBeneficiario - t.valorComprobadoPorLaAdministracion)

/-- [LGS 33.4] Rige la tasación del perito del beneficiario cuando la diferencia es inferior a 120.000
euros **y** inferior al 10 por ciento del valor comprobado; en caso contrario debe designarse un perito
tercero cuya valoración sirve de base. -/
def RigeLaTasacionDelPeritoDelBeneficiario (t : TasacionContradictoria) : Bool :=
  DiferenciaDeTasacion t < umbralDeLaDiferenciaDeTasacion
    && DiferenciaDeTasacion t * 10000
        < t.valorComprobadoPorLaAdministracion * porcentajeDeLaDiferenciaDeTasacion

/-- [LGS 33.4] Tasación de 950.000 sobre un valor comprobado de 1.000.000: diferencia de 50.000 euros. -/
def tasacionConDiferenciaDeCincuentaMil : TasacionContradictoria :=
  { valorComprobadoPorLaAdministracion := euros 1000000,
    tasacionDelPeritoDelBeneficiario := euros 950000 }

/-- [LGS 33.4] Tasación de 450.000 sobre un valor comprobado de 500.000: diferencia de 50.000 euros, que
es exactamente el 10 por ciento. -/
def tasacionConDiferenciaDelDiezPorCiento : TasacionContradictoria :=
  { valorComprobadoPorLaAdministracion := euros 500000,
    tasacionDelPeritoDelBeneficiario := euros 450000 }

example : DiferenciaDeTasacion tasacionConDiferenciaDeCincuentaMil = euros 50000 := by decide
example : DiferenciaDeTasacion
    { valorComprobadoPorLaAdministracion := euros 950000,
      tasacionDelPeritoDelBeneficiario := euros 1000000 } = euros 50000 := by decide
example : RigeLaTasacionDelPeritoDelBeneficiario tasacionConDiferenciaDeCincuentaMil = true := by decide
example : RigeLaTasacionDelPeritoDelBeneficiario
    { valorComprobadoPorLaAdministracion := euros 1000000,
      tasacionDelPeritoDelBeneficiario := euros 880000 } = false := by decide
example : RigeLaTasacionDelPeritoDelBeneficiario tasacionConDiferenciaDelDiezPorCiento = false := by
  decide

/-- [LGS 33.4] Las dos condiciones son necesarias: con 50.000 euros de diferencia sobre un valor
comprobado de 500.000, la diferencia no llega a 120.000 pero sí al 10 por ciento, y hace falta el perito
tercero. -/
theorem el_perito_tercero_hace_falta_si_falla_una_condicion :
    RigeLaTasacionDelPeritoDelBeneficiario tasacionConDiferenciaDeCincuentaMil = true ∧
      RigeLaTasacionDelPeritoDelBeneficiario tasacionConDiferenciaDelDiezPorCiento = false := by
  decide

/-- [LGS 33.4] Con un valor comprobado de un millón de euros el 10 por ciento son 100.000 euros, que es la
condición que muerde antes que el umbral de 120.000: una diferencia de 99.999 rige y una de 100.000 no. -/
theorem con_un_millon_rige_el_diez_por_ciento :
    RigeLaTasacionDelPeritoDelBeneficiario
        { valorComprobadoPorLaAdministracion := euros 1000000,
          tasacionDelPeritoDelBeneficiario := euros 900001 } = true ∧
      RigeLaTasacionDelPeritoDelBeneficiario
        { valorComprobadoPorLaAdministracion := euros 1000000,
          tasacionDelPeritoDelBeneficiario := euros 900000 } = false := by decide

/-- [LGS 33.4] Con un valor comprobado de dos millones de euros muerde el umbral de 120.000 euros: una
diferencia de 119.999 rige y una de 120.000 exactos ya no es «inferior» y obliga al perito tercero. -/
theorem con_dos_millones_rige_el_umbral_de_ciento_veinte_mil :
    RigeLaTasacionDelPeritoDelBeneficiario
        { valorComprobadoPorLaAdministracion := euros 2000000,
          tasacionDelPeritoDelBeneficiario := euros 1880001 } = true ∧
      RigeLaTasacionDelPeritoDelBeneficiario
        { valorComprobadoPorLaAdministracion := euros 2000000,
          tasacionDelPeritoDelBeneficiario := euros 1880000 } = false := by decide

/-! ## Aprobación del gasto, pago y retención de pagos (arts. 34 y 35) -/

/-- [LGS 34.3] [LGS 34.5] Datos del pago de la subvención. -/
structure PagoDeLaSubvencion where
  /-- [LGS 34.3] Que esté justificada la realización de la actividad, proyecto u objetivo. -/
  justificadaLaActividad : Bool := false
  /-- [LGS 34.5] Que el beneficiario esté al corriente de las obligaciones tributarias y frente a la
  Seguridad Social. -/
  alCorrienteTributarioYSeguridadSocial : Bool := true
  /-- [LGS 34.5] Que sea deudor por resolución de procedencia de reintegro. -/
  deudorPorResolucionDeReintegro : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 34.3] [LGS 34.5] El pago se realiza previa justificación y no procede mientras el beneficiario
no esté al corriente de sus obligaciones tributarias y frente a la Seguridad Social o sea deudor por
resolución de procedencia de reintegro. -/
def ProcedeElPago (p : PagoDeLaSubvencion) : Bool :=
  p.justificadaLaActividad && p.alCorrienteTributarioYSeguridadSocial && !p.deudorPorResolucionDeReintegro

/-- [LGS 34.3] La falta de justificación o la concurrencia de una causa del art. 37 produce la pérdida
del derecho al cobro total o parcial de la subvención. -/
def ConservaElDerechoAlCobro (sinJustificacionOConCausaDeReintegro : Bool) : Bool :=
  !sinJustificacionOConCausaDeReintegro

example : ProcedeElPago {} = false := by decide
example : ProcedeElPago { justificadaLaActividad := true } = true := by decide
example : ProcedeElPago { justificadaLaActividad := true, deudorPorResolucionDeReintegro := true } = false := by
  decide
example : ProcedeElPago
    { justificadaLaActividad := true, alCorrienteTributarioYSeguridadSocial := false } = false := by decide
example : ConservaElDerechoAlCobro false = true := by decide
example : ConservaElDerechoAlCobro true = false := by decide

/-- [LGS 34.3] Sin justificación no se paga y se pierde el derecho al cobro. -/
theorem sin_justificacion_no_hay_pago (p : PagoDeLaSubvencion)
    (h : p.justificadaLaActividad = false) : ProcedeElPago p = false := by
  unfold ProcedeElPago
  simp [h]

/-- [LGS 34.5] Estar al corriente es condición del pago: ser deudor por resolución de procedencia de
reintegro lo impide aunque la actividad esté justificada. -/
theorem el_deudor_por_reintegro_no_cobra (p : PagoDeLaSubvencion)
    (h : p.deudorPorResolucionDeReintegro = true) : ProcedeElPago p = false := by
  unfold ProcedeElPago
  simp [h]

/-- [LGS 34.4, párrafo 3.º] En ningún caso pueden realizarse pagos anticipados al beneficiario en quien
concurra la situación concursal del art. 13.2.b). -/
def AdmitePagoAnticipado (concurreLaSituacionConcursalDelArt13_2_b : Bool) : Bool :=
  !concurreLaSituacionConcursalDelArt13_2_b

example : AdmitePagoAnticipado false = true := by decide
example : AdmitePagoAnticipado true = false := by decide

/-- [LGS 34.4, párrafo 3.º] [LGS 13.2.b] El concursado no puede recibir pagos anticipados, aunque la
actividad esté justificada y esté al corriente de sus obligaciones. -/
theorem el_concursado_no_recibe_pagos_anticipados :
    AdmitePagoAnticipado true = false ∧
      ProcedeElPago { justificadaLaActividad := true } = true := by decide

/-- [LGS 35.1] Retención de pagos acordada como medida cautelar al iniciarse el procedimiento de
reintegro. -/
structure RetencionDePagos where
  /-- [LGS 35.1] Que se haya acordado el inicio del procedimiento de reintegro. -/
  iniciadoElProcedimientoDeReintegro : Bool := false
  /-- Importe de los libramientos pendientes de abono. -/
  importePendienteDeAbono : Centimos := 0
  /-- [LGS 35.1] Importe fijado en la propuesta o resolución de inicio del expediente de reintegro. -/
  importeDeLaPropuestaOResolucionDeInicio : Centimos := 0
  /-- [LGS 35.1] Intereses de demora devengados hasta ese momento. -/
  interesesDeDemoraDevengados : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGS 35.1] La suspensión de libramientos no puede superar el importe de la propuesta o resolución
de inicio del expediente de reintegro con los intereses de demora devengados. -/
def RetencionDentroDelLimite (r : RetencionDePagos) : Bool :=
  r.importePendienteDeAbono
    ≤ r.importeDeLaPropuestaOResolucionDeInicio + r.interesesDeDemoraDevengados

/-- [LGS 35.1] [LGS 35.4.b] La retención procede con el procedimiento de reintegro iniciado y dentro
del límite de importe. -/
def ProcedeLaRetencion (r : RetencionDePagos) : Bool :=
  r.iniciadoElProcedimientoDeReintegro && RetencionDentroDelLimite r

/-- [LGS 35.4.c] La retención se levanta cuando desaparecen las circunstancias que la originaron o
cuando el interesado la sustituye por una garantía que se considere suficiente. -/
def ProcedeLevantarLaRetencion (desaparecenLasCircunstancias garantiaSuficiente : Bool) : Bool :=
  desaparecenLasCircunstancias || garantiaSuficiente

example : RetencionDentroDelLimite
    { importePendienteDeAbono := euros 5000, importeDeLaPropuestaOResolucionDeInicio := euros 4000,
      interesesDeDemoraDevengados := euros 1000 } = true := by decide
example : RetencionDentroDelLimite
    { importePendienteDeAbono := euros 5001, importeDeLaPropuestaOResolucionDeInicio := euros 4000,
      interesesDeDemoraDevengados := euros 1000 } = false := by decide
example : ProcedeLaRetencion
    { iniciadoElProcedimientoDeReintegro := true, importePendienteDeAbono := euros 5000,
      importeDeLaPropuestaOResolucionDeInicio := euros 5000 } = true := by decide
example : ProcedeLaRetencion
    { iniciadoElProcedimientoDeReintegro := false, importePendienteDeAbono := euros 5000,
      importeDeLaPropuestaOResolucionDeInicio := euros 5000 } = false := by decide
example : ProcedeLevantarLaRetencion false true = true := by decide
example : ProcedeLevantarLaRetencion false false = false := by decide

/-- [LGS 35.1] Sin el procedimiento de reintegro iniciado no hay medida cautelar de retención. -/
theorem sin_procedimiento_de_reintegro_no_hay_retencion (r : RetencionDePagos)
    (h : r.iniciadoElProcedimientoDeReintegro = false) : ProcedeLaRetencion r = false := by
  unfold ProcedeLaRetencion
  simp [h]

/-- [LGS 35.1] El límite de la retención comprende los intereses de demora devengados: sin ellos,
5.000 euros no cabrían en una propuesta de inicio de 4.000. -/
theorem los_intereses_amplian_el_limite :
    RetencionDentroDelLimite
        { importePendienteDeAbono := euros 5000, importeDeLaPropuestaOResolucionDeInicio := euros 4000 } =
      false ∧
      RetencionDentroDelLimite
        { importePendienteDeAbono := euros 5000, importeDeLaPropuestaOResolucionDeInicio := euros 4000,
          interesesDeDemoraDevengados := euros 1000 } = true := by decide
/-! ## Reintegro: invalidez, causas e interés de demora (arts. 36 a 38) -/

/-- [LGS 36.1] Causas de nulidad de la resolución de concesión. -/
inductive CausaDeNulidad where
  /-- [LGS 36.1.a] Las indicadas en el art. 62.1 de la Ley 30/1992. -/
  | causasDelArt62_1DeLaLey30_1992
  /-- [LGS 36.1.b] La carencia o insuficiencia de crédito. -/
  | carenciaOInsuficienciaDeCredito
  deriving Repr, DecidableEq

/-- [LGS 36.2] Son causas de anulabilidad las demás infracciones del ordenamiento jurídico y, en
especial, de las reglas de esta ley. -/
inductive CausaDeAnulabilidad where
  /-- [LGS 36.2] Infracción del ordenamiento jurídico. -/
  | infraccionDelOrdenamientoJuridico
  deriving Repr, DecidableEq

/-- [LGS 36.4] La declaración judicial o administrativa de nulidad o anulación lleva consigo la
obligación de devolver las cantidades percibidas. -/
def ObligaADevolverLasCantidades : Bool := true

/-- [LGS 36.5] No procede la revisión de oficio del acto de concesión cuando concurre alguna de las
causas de reintegro del art. 37. -/
def ProcedeLaRevisionDeOficio (concurreAlgunaCausaDeReintegro : Bool) : Bool :=
  !concurreAlgunaCausaDeReintegro

example : ObligaADevolverLasCantidades = true := by decide
example : ProcedeLaRevisionDeOficio false = true := by decide
example : ProcedeLaRevisionDeOficio true = false := by decide

/-- [LGS 36.5] Concurriendo una causa de reintegro no se revisa de oficio el acto de concesión: se
exige el reintegro por el procedimiento del art. 42. -/
theorem con_causa_de_reintegro_no_hay_revision_de_oficio (h : Bool)
    (hc : h = true) : ProcedeLaRevisionDeOficio h = false := by
  unfold ProcedeLaRevisionDeOficio
  simp [hc]

/-- [LGS 37.1] Causas de reintegro de las cantidades percibidas y del interés de demora. -/
inductive CausaDeReintegro where
  /-- [LGS 37.1.a] Obtención de la subvención falseando las condiciones requeridas u ocultando las que
  lo hubieran impedido. -/
  | falseamientoDeLasCondiciones
  /-- [LGS 37.1.b] Incumplimiento total o parcial del objetivo, de la actividad o del proyecto, o no
  adopción del comportamiento. -/
  | incumplimientoDelObjetivo
  /-- [LGS 37.1.c] Incumplimiento de la obligación de justificación o justificación insuficiente, en
  los términos del art. 30 ([LGS 30.8]). -/
  | faltaOInsuficienciaDeJustificacion
  /-- [LGS 37.1.d] Incumplimiento de la obligación de adoptar las medidas de difusión del art. 18.4. -/
  | faltaDeMedidasDeDifusion
  /-- [LGS 37.1.e] Resistencia, excusa, obstrucción o negativa a las actuaciones de comprobación y
  control financiero, o incumplimiento de las obligaciones contables, registrales o de conservación. -/
  | resistenciaALasActuacionesDeControl
  /-- [LGS 37.1.f] Incumplimiento de las obligaciones y compromisos que afectan al modo de conseguir
  los objetivos. -/
  | incumplimientoDeLasObligacionesEsenciales
  /-- [LGS 37.1.g] Incumplimiento de las demás obligaciones y compromisos cuando de ello se deriva la
  imposibilidad de verificar el empleo de los fondos. -/
  | incumplimientoQueImpideVerificar
  /-- [LGS 37.1.h] Decisión de la Unión Europea, adoptada conforme a los arts. 87 a 89 del Tratado, de
  la que se derive la necesidad de reintegro. -/
  | decisionDeLaUnionEuropea
  /-- [LGS 37.1.i] Los demás supuestos previstos en la normativa reguladora de la subvención. -/
  | otrasDeLaNormativaReguladora
  deriving Repr, DecidableEq

/-- [LGS 37.1] Procede el reintegro cuando concurre alguna de las causas del apartado 1. -/
def ProcedeElReintegro (causas : List CausaDeReintegro) : Bool :=
  !causas.isEmpty

example : ProcedeElReintegro [] = false := by decide
example : ProcedeElReintegro [.incumplimientoDelObjetivo] = true := by decide
example : ProcedeElReintegro [.decisionDeLaUnionEuropea] = true := by decide

/-- [LGS 37.1] Sin una causa del apartado 1 no hay reintegro. -/
theorem sin_causa_del_art37_1_no_hay_reintegro (causas : List CausaDeReintegro)
    (h : causas = []) : ProcedeElReintegro causas = false := by
  unfold ProcedeElReintegro
  rw [h]
  simp

/-- [LGS 37.2] Cumplimiento que se aproxima de modo significativo al total. -/
structure CumplimientoAproximado where
  /-- [LGS 37.2] Que el cumplimiento se aproxime de modo significativo al cumplimiento total. -/
  seAproximaDeModoSignificativo : Bool := false
  /-- [LGS 37.2] Que se acredite una actuación inequívocamente tendente a la satisfacción de los
  compromisos. -/
  actuacionInequivocamenteTendente : Bool := false
  /-- [LGS 37.2] [LGS 17.3.n] Porcentaje del importe percibido que resulta de aplicar los criterios de
  graduación de las bases, en puntos básicos. -/
  porcentajeSegunLosCriteriosDeGraduacion : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LGS 37.2] Los criterios de graduación del art. 17.3.n solo se aplican cuando concurren las dos
condiciones del apartado 2. -/
def AplicaCriteriosDeGraduacion (c : CumplimientoAproximado) : Bool :=
  c.seAproximaDeModoSignificativo && c.actuacionInequivocamenteTendente

/-- [LGS 37.2] Cantidad a reintegrar: el importe total percibido, salvo que concurran las dos
condiciones, en cuyo caso se aplican los criterios del art. 17.3.n. -/
def CantidadAReintegrar (importePercibido : Centimos) (c : CumplimientoAproximado) : Centimos :=
  if AplicaCriteriosDeGraduacion c then
    aplicarPuntosBasicos importePercibido c.porcentajeSegunLosCriteriosDeGraduacion
  else importePercibido

example : AplicaCriteriosDeGraduacion { seAproximaDeModoSignificativo := true } = false := by decide
example : AplicaCriteriosDeGraduacion
    { seAproximaDeModoSignificativo := true, actuacionInequivocamenteTendente := true } = true := by decide
example : CantidadAReintegrar (euros 10000) {} = euros 10000 := by decide
example : CantidadAReintegrar (euros 10000)
    { seAproximaDeModoSignificativo := true, actuacionInequivocamenteTendente := true,
      porcentajeSegunLosCriteriosDeGraduacion := 4000 } = euros 4000 := by decide

/-- [LGS 37.2] Sin cumplimiento aproximado y actuación inequívoca se reintegra el importe total. -/
theorem sin_aproximacion_significativa_se_reintegra_todo (importe : Centimos)
    (c : CumplimientoAproximado) (h : AplicaCriteriosDeGraduacion c = false) :
    CantidadAReintegrar importe c = importe := by
  unfold CantidadAReintegrar
  rw [ite_eq_right (by simp [h])]

/-- [LGS 37.2] Aproximarse al cumplimiento sin acreditar la actuación inequívoca no basta para reducir
la cantidad a reintegrar. -/
theorem la_aproximacion_sin_actuacion_inequivoca_no_reduce_el_reintegro
    (importe : Centimos) (c : CumplimientoAproximado)
    (h : c.actuacionInequivocamenteTendente = false) : CantidadAReintegrar importe c = importe := by
  unfold CantidadAReintegrar AplicaCriteriosDeGraduacion
  simp [h]

/-- [LGS 37.3] En el supuesto del art. 19.3 procede el reintegro del exceso sobre el coste de la
actividad subvencionada, con el interés de demora correspondiente. -/
def ReintegroDelExcesoSobreElCoste (f : Financiacion) : Centimos := ExcesoSobreElCoste f

/-- [LGS 19.3] La actividad de prueba cuesta 8.000 euros y recibe 10.000 de subvención. -/
def actividadSobrefinanciada : Financiacion :=
  { importe := euros 10000, costeDeLaActividad := euros 8000 }

example : ReintegroDelExcesoSobreElCoste actividadSobrefinanciada = euros 2000 := by decide
example : ReintegroDelExcesoSobreElCoste { importe := euros 5000, costeDeLaActividad := euros 8000 } = 0 := by
  decide

/-- [LGS 37.3] Sobrefinanciada la actividad, el reintegro alcanza exactamente el exceso y no el total de
la subvención. -/
theorem el_reintegro_del_art37_3_alcanza_solo_el_exceso :
    ReintegroDelExcesoSobreElCoste actividadSobrefinanciada = euros 2000 := by decide

/-- [LGS 38.2] Incremento del interés legal del dinero: un 25 por ciento. -/
def incrementoDelInteresDeDemora : Nat := 25

/-- [LGS 38.2] Interés de demora aplicable en materia de subvenciones: el interés legal del dinero
incrementado en un 25 por ciento, salvo que la Ley de Presupuestos Generales del Estado establezca otro
diferente. Se expresa en centésimas de punto básico y se trunca al entero inferior.
Interpretación: el incremento se lee como multiplicación por 1,25 y no como suma de 25 puntos, según
`Criterios.incrementoDelInteresLegalEsMultiplicativo`.
Caso: con un interés legal del 3,25 por ciento el resultado es el 4,0625 por ciento, que es la cifra de
la nota al precepto para 2023; con la lectura aditiva sería el 28,25 por ciento.
Fuente: nota editorial al art. 38.2 en `fuentes/es/BOE-A-2003-20977.md`. -/
def InteresDeDemoraEnCentiPuntosBasicos (c : Criterios) (interesLegal : CentiPuntosBasicos)
    (tipoDeLaLeyDePresupuestos : Option CentiPuntosBasicos) : CentiPuntosBasicos :=
  match tipoDeLaLeyDePresupuestos with
  | some pb => pb
  | none =>
      if c.incrementoDelInteresLegalEsMultiplicativo then
        interesLegal * (100 + incrementoDelInteresDeDemora) / 100
      else interesLegal + puntosPorcentuales incrementoDelInteresDeDemora

example : InteresDeDemoraEnCentiPuntosBasicos {} 32500 none = 40625 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos {} 30000 none = 37500 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos { incrementoDelInteresLegalEsMultiplicativo := false } 32500 none =
    282500 := by decide
example : InteresDeDemoraEnCentiPuntosBasicos {} 32500 (some 37500) = 37500 := by decide
example : aCentiPuntosBasicos 406 ≠ 40625 := by decide

/-- [LGS 38.2] Con un interés legal del 3,25 por ciento y la lectura multiplicativa, el interés de
demora es el 4,0625 por ciento, que es la cifra que la nota al precepto asigna a 2023. -/
theorem el_interes_de_demora_del_tres_y_veinticinco_por_ciento :
    InteresDeDemoraEnCentiPuntosBasicos {} 32500 none = 40625 := by decide

/-- [LGS 38.2] La lectura aditiva del incremento daría el 28,25 por ciento con el mismo interés legal
del 3,25 por ciento, veinticinco puntos más y no un cuarto más. -/
theorem la_lectura_aditiva_no_es_la_del_precepto :
    InteresDeDemoraEnCentiPuntosBasicos { incrementoDelInteresLegalEsMultiplicativo := false } 32500 none
      = 282500 := by decide

/-- [LGS 38.2] El tipo de la Ley de Presupuestos Generales del Estado desplaza al incrementado. -/
theorem la_ley_de_presupuestos_desplaza_el_incremento (c : Criterios)
    (interesLegal tipoDeLaLeyDePresupuestos : CentiPuntosBasicos) :
    InteresDeDemoraEnCentiPuntosBasicos c interesLegal (some tipoDeLaLeyDePresupuestos) =
      tipoDeLaLeyDePresupuestos := rfl

/-- [LGS 38.2] El interés de demora no es inferior al interés legal del dinero. -/
theorem el_interes_de_demora_no_es_inferior_al_legal (interesLegal : CentiPuntosBasicos) :
    interesLegal ≤ InteresDeDemoraEnCentiPuntosBasicos {} interesLegal none := by
  unfold InteresDeDemoraEnCentiPuntosBasicos
  simp only [incrementoDelInteresDeDemora]
  show interesLegal ≤ interesLegal * (100 + 25) / 100
  rw [Nat.le_div_iff_mul_le (by decide : 0 < 100)]
  exact Nat.mul_le_mul_left interesLegal (by decide : 100 ≤ 100 + 25)

/-! ## Prescripción, obligados y procedimiento de reintegro (arts. 39 a 43) -/

/-- [LGS 39.1] Plazo de prescripción del derecho de la Administración a reconocer o liquidar el
reintegro: cuatro años. -/
def plazoDePrescripcionDelReintegroEnAnios : Nat := 4

/-- [LGS 39.2] Momento desde el que se computa el plazo de prescripción. -/
inductive DiesAQuo where
  /-- [LGS 39.2.a] El vencimiento del plazo para presentar la justificación. -/
  | vencimientoDelPlazoParaJustificar
  /-- [LGS 39.2.b] La fecha de la concesión, en el supuesto del art. 30.7. -/
  | fechaDeLaConcesion
  /-- [LGS 39.2.c] El vencimiento del período durante el que debían cumplirse o mantenerse las
  condiciones u obligaciones. -/
  | vencimientoDelPeriodoDeCondiciones
  deriving Repr, DecidableEq

/-- [LGS 39.2] [LGS 39.3] Datos del cómputo de la prescripción. -/
structure ComputoDeLaPrescripcion where
  /-- [LGS 30.7] [LGS 39.2.b] Que la subvención se concediera por la concurrencia de una situación en
  el perceptor y no requiera justificación posterior. -/
  concedidaPorConcurrenciaDeSituacion : Bool := false
  /-- [LGS 39.2.c] Que se hayan establecido condiciones u obligaciones que deban mantenerse durante un
  período determinado. -/
  condicionesQueDebenMantenerseDuranteUnPeriodo : Bool := false
  /-- Años transcurridos hasta la acción de la Administración. -/
  aniosHastaLaAccionDeLaAdministracion : Nat := 0
  /-- [LGS 39.3] Que se haya producido alguna causa de interrupción del cómputo. -/
  interrumpida : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 39.2] Orden de los hitos del cómputo: la concesión en el supuesto del art. 30.7, el vencimiento
del período de condiciones cuando las hay, y en los demás casos el vencimiento del plazo para
justificar. -/
def InicioDelComputo (p : ComputoDeLaPrescripcion) : DiesAQuo :=
  if p.concedidaPorConcurrenciaDeSituacion then .fechaDeLaConcesion
  else if p.condicionesQueDebenMantenerseDuranteUnPeriodo then .vencimientoDelPeriodoDeCondiciones
  else .vencimientoDelPlazoParaJustificar

/-- [LGS 39.1] [LGS 39.3] El derecho a liquidar el reintegro ha prescrito cuando han transcurrido los
cuatro años sin interrupción. -/
def Prescrito (p : ComputoDeLaPrescripcion) : Bool :=
  !p.interrumpida
    && plazoDePrescripcionDelReintegroEnAnios ≤ p.aniosHastaLaAccionDeLaAdministracion

example : InicioDelComputo {} = .vencimientoDelPlazoParaJustificar := by decide
example : InicioDelComputo { concedidaPorConcurrenciaDeSituacion := true } = .fechaDeLaConcesion := by
  decide
example : InicioDelComputo { condicionesQueDebenMantenerseDuranteUnPeriodo := true } =
    .vencimientoDelPeriodoDeCondiciones := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 3 } = false := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 4 } = true := by decide
example : Prescrito { aniosHastaLaAccionDeLaAdministracion := 4, interrumpida := true } = false := by decide

/-- [LGS 39.1] A los cuatro años, sin interrupción, el derecho a liquidar el reintegro ha prescrito. -/
theorem a_los_cuatro_anios_prescribe_el_reintegro :
    Prescrito { aniosHastaLaAccionDeLaAdministracion := 4 } = true := by decide

/-- [LGS 39.1] A los tres años y once meses el plazo no ha vencido. -/
theorem a_los_tres_anios_no_ha_prescrito :
    Prescrito { aniosHastaLaAccionDeLaAdministracion := 3 } = false := by decide

/-- [LGS 39.3] La interrupción del cómputo impide la prescripción aunque hayan pasado los cuatro años. -/
theorem la_interrupcion_impide_la_prescripcion (p : ComputoDeLaPrescripcion)
    (h : p.interrumpida = true) : Prescrito p = false := by
  unfold Prescrito
  simp [h]

/-- [LGS 39.2.c] Con condiciones que deben mantenerse durante un período, el cómputo arranca del
vencimiento de ese período y no del plazo para justificar. -/
theorem el_computo_arranca_del_vencimiento_del_periodo (p : ComputoDeLaPrescripcion)
    (hc : p.concedidaPorConcurrenciaDeSituacion = false)
    (h : p.condicionesQueDebenMantenerseDuranteUnPeriodo = true) :
    InicioDelComputo p = .vencimientoDelPeriodoDeCondiciones := by
  unfold InicioDelComputo
  rw [ite_eq_right (by simp [hc]), ite_eq_left h]

/-- [LGS 39.2.b] En el supuesto del art. 30.7 el plazo se computa desde la concesión, no desde el
vencimiento de una justificación que no se exige. -/
theorem la_concesion_adelanta_el_computo (p : ComputoDeLaPrescripcion)
    (h : p.concedidaPorConcurrenciaDeSituacion = true) :
    InicioDelComputo p = .fechaDeLaConcesion := by
  unfold InicioDelComputo
  rw [ite_eq_left h]

/-- [LGS 40] Obligados al reintegro. -/
inductive ObligadoAlReintegro where
  /-- [LGS 40.1] El beneficiario. -/
  | beneficiario
  /-- [LGS 40.1] La entidad colaboradora. -/
  | entidadColaboradora
  /-- [LGS 40.2] Los miembros asociados de las entidades del art. 11.2 y del segundo párrafo del
  art. 11.3. -/
  | miembroDeLaEntidadDelArt11
  deriving Repr, DecidableEq

/-- [LGS 40.1] El beneficiario y la entidad colaboradora responden del reintegro de la totalidad o
parte de las cantidades percibidas más los intereses de demora. -/
def RespondeConCaracterPrincipal : ObligadoAlReintegro → Bool
  | .beneficiario => true
  | .entidadColaboradora => true
  | .miembroDeLaEntidadDelArt11 => false

/-- [LGS 40.2] Los miembros de las entidades del art. 11 responden solidariamente del reintegro en
relación con las actividades que se comprometieron a efectuar. -/
def RespondeSolidariamente : ObligadoAlReintegro → Bool
  | .beneficiario => false
  | .entidadColaboradora => false
  | .miembroDeLaEntidadDelArt11 => true

example : RespondeSolidariamente .miembroDeLaEntidadDelArt11 = true := by decide
example : RespondeConCaracterPrincipal .miembroDeLaEntidadDelArt11 = false := by decide
example : RespondeConCaracterPrincipal .entidadColaboradora = true := by decide

/-- [LGS 40.2] El miembro de la entidad del art. 11 no responde con carácter principal: su
responsabilidad es solidaria y limitada a las actividades que se comprometió a efectuar. -/
theorem el_miembro_responde_solo_solidariamente :
    RespondeSolidariamente .miembroDeLaEntidadDelArt11 = true ∧
      RespondeConCaracterPrincipal .miembroDeLaEntidadDelArt11 = false := by decide

/-- [LGS 40.3] [LGS 40.5] [LGS 69] Tipo de responsabilidad de los sujetos que responden junto al obligado
principal. -/
inductive TipoDeResponsabilidad where
  /-- [LGS 40.2] [LGS 40.4] [LGS 69.1] [LGS 69.3] [LGS 69.4] Responsabilidad solidaria. -/
  | solidaria
  /-- [LGS 40.3] [LGS 69.2] Responsabilidad subsidiaria. -/
  | subsidiaria
  /-- [LGS 40.5] La que fije el derecho civil común, foral o especial aplicable a la sucesión: el precepto
  transmite la obligación al causahabiente sin calificarla. -/
  | laQueFijeElDerechoSucesorio
  deriving Repr, DecidableEq

/-- [LGS 40.3] [LGS 40.4] [LGS 40.5] Sujetos que responden de la obligación de reintegro sin ser
beneficiarios ni entidades colaboradoras. -/
inductive ResponsableDerivadoDelReintegro where
  /-- [LGS 40.3] Administrador de sociedad mercantil o representante legal que no realizó los actos
  necesarios, adoptó acuerdos que hicieron posible el incumplimiento o lo consintió. -/
  | administradorQueNoActuo
  /-- [LGS 40.3, párrafo 2.º] Representante legal que haya cesado en sus actividades. -/
  | representanteLegalQueCeso
  /-- [LGS 40.4] Socio o partícipe de sociedad disuelta y liquidada. -/
  | socioDeSociedadDisuelta
  /-- [LGS 40.5] Causahabiente del obligado al reintegro fallecido. -/
  | causahabienteDelFallecido
  deriving Repr, DecidableEq

/-- [LGS 40.3] [LGS 40.4] [LGS 40.5] Los administradores y el representante legal que cesó responden
subsidiariamente y los socios de la sociedad disuelta, solidariamente; el causahabiente queda sujeto a la
obligación que transmita el derecho sucesorio, que el precepto no califica. -/
def ResponsabilidadDelTercero : ResponsableDerivadoDelReintegro → TipoDeResponsabilidad
  | .administradorQueNoActuo => .subsidiaria
  | .representanteLegalQueCeso => .subsidiaria
  | .socioDeSociedadDisuelta => .solidaria
  | .causahabienteDelFallecido => .laQueFijeElDerechoSucesorio

/-- [LGS 40.4] El socio de la sociedad disuelta responde hasta el límite del valor de la cuota de liquidación
que se le hubiera adjudicado. -/
def ReintegroACargoDelSocio (cantidadPendiente cuotaDeLiquidacion : Centimos) : Centimos :=
  minCentimos cantidadPendiente cuotaDeLiquidacion

example : ResponsabilidadDelTercero .administradorQueNoActuo = .subsidiaria := by decide
example : ResponsabilidadDelTercero .socioDeSociedadDisuelta = .solidaria := by decide
example : ResponsabilidadDelTercero .causahabienteDelFallecido = .laQueFijeElDerechoSucesorio := by decide
example : ReintegroACargoDelSocio (euros 10000) (euros 4000) = euros 4000 := by decide
example : ReintegroACargoDelSocio (euros 3000) (euros 4000) = euros 3000 := by decide

/-- [LGS 40.3] [LGS 40.4] El administrador no responde solidariamente y el socio no responde
subsidiariamente: el tipo lo fija el precepto. -/
theorem administrador_subsidiario_y_socio_solidario :
    ResponsabilidadDelTercero .administradorQueNoActuo ≠ ResponsabilidadDelTercero .socioDeSociedadDisuelta := by
  decide

/-- [LGS 40.5] El causahabiente del obligado fallecido no responde ni solidaria ni subsidiariamente por
ministerio de la ley: la obligación se transmite con el régimen que fije el derecho sucesorio. -/
theorem el_causahabiente_no_tiene_responsabilidad_tasada :
    ResponsabilidadDelTercero .causahabienteDelFallecido ≠ .solidaria ∧
      ResponsabilidadDelTercero .causahabienteDelFallecido ≠ .subsidiaria := by decide

/-- [LGS 40.4] [LGS 39.1] El socio de la sociedad disuelta no responde por más de su cuota de liquidación,
sea cual sea la cantidad pendiente de restitución. -/
theorem el_socio_no_responde_por_mas_de_la_cuota_de_liquidacion (cantidadPendiente
    cuotaDeLiquidacion : Centimos) :
    ReintegroACargoDelSocio cantidadPendiente cuotaDeLiquidacion ≤ cuotaDeLiquidacion := by
  unfold ReintegroACargoDelSocio
  exact minCentimos_le_der cantidadPendiente cuotaDeLiquidacion

/-- [LGS 40.1] La obligación de reintegrar es independiente de las sanciones que resulten exigibles. -/
def ElReintegroEsIndependienteDeLaSancion : Bool := true

example : ElReintegroEsIndependienteDeLaSancion = true := by decide

/-- [LGS 42.4] Plazo máximo para resolver y notificar el procedimiento de reintegro: doce meses desde
el acuerdo de iniciación. -/
def plazoMaximoDelProcedimientoDeReintegroEnMeses : Nat := 12

/-- [LGS 42.4] Datos del procedimiento de reintegro. -/
structure ProcedimientoDeReintegro where
  /-- Meses transcurridos desde el acuerdo de iniciación. -/
  mesesTranscurridos : Nat := 0
  /-- Que se haya notificado resolución expresa. -/
  resueltaYNotificada : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 42.4] Transcurrido el plazo de doce meses sin resolución expresa notificada se produce la
caducidad del procedimiento. -/
def Caducado (p : ProcedimientoDeReintegro) : Bool :=
  !p.resueltaYNotificada && plazoMaximoDelProcedimientoDeReintegroEnMeses < p.mesesTranscurridos

/-- [LGS 42.4] La caducidad no interrumpe la prescripción por las actuaciones realizadas hasta la
finalización del plazo. -/
def LaCaducidadInterrumpeLaPrescripcion : Bool := false

example : Caducado { mesesTranscurridos := 12 } = false := by decide
example : Caducado { mesesTranscurridos := 13 } = true := by decide
example : Caducado { mesesTranscurridos := 13, resueltaYNotificada := true } = false := by decide
example : LaCaducidadInterrumpeLaPrescripcion = false := by decide

/-- [LGS 42.4] Al mes trece sin resolución notificada el procedimiento de reintegro ha caducado. -/
theorem a_los_trece_meses_caduca_el_procedimiento :
    Caducado { mesesTranscurridos := 13 } = true := by decide

/-- [LGS 42.4] Notificada en plazo la resolución, no hay caducidad. -/
theorem notificada_en_plazo_no_hay_caducidad (p : ProcedimientoDeReintegro)
    (h : p.resueltaYNotificada = true) : Caducado p = false := by
  unfold Caducado
  simp [h]

/-- [LGS 42.4] La caducidad no interrumpe la prescripción, de modo que el plazo de cuatro años del
art. 39 sigue corriendo mientras se continúan las actuaciones. -/
theorem la_caducidad_no_interrumpe_la_prescripcion (p : ComputoDeLaPrescripcion)
    (h : p.interrumpida = false) (ha : plazoDePrescripcionDelReintegroEnAnios ≤
      p.aniosHastaLaAccionDeLaAdministracion) : Prescrito p = true := by
  unfold Prescrito
  rw [h]
  simp [ha]

/-! ## Infracciones administrativas (arts. 52 a 58) -/

/-- [LGS 52] Las infracciones en materia de subvenciones son sancionables incluso a título de simple
negligencia. -/
def SeSancionaLaSimpleNegligencia : Bool := true

/-- [LGS 53] Sujetos responsables de las infracciones en materia de subvenciones. -/
inductive ResponsableDeLaInfraccion where
  /-- [LGS 53.a] El beneficiario y los miembros de las entidades del art. 11. -/
  | beneficiario
  /-- [LGS 53.a] Los miembros de las entidades del art. 11.2 y del segundo párrafo del art. 11.3. -/
  | miembroDeLaEntidadDelArt11
  /-- [LGS 53.b] La entidad colaboradora. -/
  | entidadColaboradora
  /-- [LGS 53.c] El representante legal de los beneficiarios que carezcan de capacidad de obrar. -/
  | representanteLegalDeBeneficiarioSinCapacidad
  /-- [LGS 53.d] Las personas o entidades obligadas a prestar colaboración conforme al art. 46. -/
  | obligadoAPrestarColaboracion
  deriving Repr, DecidableEq

/-- [LGS 54] Supuestos de exención de responsabilidad por infracción administrativa. -/
inductive ExencionDeResponsabilidad where
  /-- [LGS 54.a] Que la acción u omisión se realice por quien carece de capacidad de obrar. -/
  | carenciaDeCapacidadDeObrar
  /-- [LGS 54.b] Que concurra fuerza mayor. -/
  | fuerzaMayor
  /-- [LGS 54.c] Que la conducta derive de una decisión colectiva. -/
  | decisionColectiva
  deriving Repr, DecidableEq

/-- [LGS 54] La exención por decisión colectiva solo alcanza a quien salvó su voto o no asistió a la
reunión en que se tomó aquélla; la carencia de capacidad de obrar y la fuerza mayor eximen siempre. -/
def EximeDeResponsabilidad (e : ExencionDeResponsabilidad) (salvoSuVotoONoAsistio : Bool) : Bool :=
  match e with
  | .carenciaDeCapacidadDeObrar => true
  | .fuerzaMayor => true
  | .decisionColectiva => salvoSuVotoONoAsistio

example : EximeDeResponsabilidad .fuerzaMayor false = true := by decide
example : EximeDeResponsabilidad .decisionColectiva true = true := by decide
example : EximeDeResponsabilidad .decisionColectiva false = false := by decide

/-- [LGS 54.c] Quien votó a favor de la decisión colectiva no queda exento: la exención alcanza solo a
quien salvó su voto o no asistió. -/
theorem quien_voto_a_favor_no_queda_exento :
    EximeDeResponsabilidad .decisionColectiva false = false := by decide

/-- [LGS 55] Situación de la conducta ante el orden jurisdiccional penal. -/
inductive SituacionPenal where
  /-- [LGS 55.1] Procedimiento penal en curso sin sentencia firme. -/
  | tramitacionPenalEnCurso
  /-- [LGS 55.2] Condena impuesta por la autoridad judicial. -/
  | condenaPenal
  /-- [LGS 55.3] Los tribunales no estimaron la existencia de delito. -/
  | noSeAprecioDelito
  deriving Repr, DecidableEq

/-- [LGS 55.1] [LGS 55.2] [LGS 55.3] Solo se impone sanción administrativa cuando no se apreció
delito: la pena excluye la sanción y, mientras no haya sentencia firme, la Administración se
abstiene. -/
def ProcedeLaSancionAdministrativa : SituacionPenal → Bool
  | .tramitacionPenalEnCurso => false
  | .condenaPenal => false
  | .noSeAprecioDelito => true

example : ProcedeLaSancionAdministrativa .condenaPenal = false := by decide
example : ProcedeLaSancionAdministrativa .noSeAprecioDelito = true := by decide

/-- [LGS 55.2] La pena impuesta por la autoridad judicial excluye la imposición de sanción
administrativa. -/
theorem la_pena_excluye_la_sancion_administrativa :
    ProcedeLaSancionAdministrativa .condenaPenal = false := by decide

/-- [LGS 56] Catálogo de infracciones leves. -/
inductive InfraccionLeve where
  /-- [LGS 56.a] Presentación fuera de plazo de las cuentas justificativas. -/
  | cuentasJustificativasFueraDePlazo
  /-- [LGS 56.b] Presentación de cuentas justificativas inexactas o incompletas. -/
  | cuentasInexactasOIncompletas
  /-- [LGS 56.c] Incumplimiento de obligaciones formales no previstas expresamente en el resto del
  artículo. -/
  | incumplimientoDeObligacionesFormales
  /-- [LGS 56.d] Incumplimiento de obligaciones de índole contable o registral. -/
  | incumplimientoContableORegistral
  /-- [LGS 56.e] Incumplimiento de las obligaciones de conservación de justificantes. -/
  | faltaDeConservacionDeJustificantes
  /-- [LGS 56.f] Incumplimiento por la entidad colaboradora de las obligaciones del art. 15. -/
  | incumplimientoDeLaEntidadColaboradora
  /-- [LGS 56.g] Resistencia, obstrucción, excusa o negativa a las actuaciones de control financiero. -/
  | resistenciaAlControlFinanciero
  /-- [LGS 56.h] Incumplimiento de la obligación de colaboración del art. 46. -/
  | incumplimientoDeLaObligacionDeColaboracion
  /-- [LGS 56.i] Demás conductas tipificadas como leves por la normativa de la Unión Europea. -/
  | otrasDeLaNormativaDeLaUnion
  deriving Repr, DecidableEq

/-- [LGS 57] Catálogo de infracciones graves. -/
inductive InfraccionGrave where
  /-- [LGS 57.a] Incumplimiento de la obligación de comunicar la obtención de otras subvenciones del
  art. 14.1.d). -/
  | faltaDeComunicacionDeOtrasSubvenciones
  /-- [LGS 57.b] Incumplimiento de las condiciones alterando sustancialmente los fines. -/
  | alteracionSustancialDeLosFines
  /-- [LGS 57.c] Falta de justificación del empleo de los fondos transcurrido el plazo. -/
  | faltaDeJustificacionDelEmpleo
  /-- [LGS 57.d] Obtención de la condición de entidad colaboradora falseando los requisitos. -/
  | obtencionDeLaCondicionFalseandoRequisitos
  /-- [LGS 57.e] Incumplimiento por la entidad colaboradora de la obligación de verificar. -/
  | faltaDeVerificacionDeLaEntidadColaboradora
  /-- [LGS 57.f] Falta de suministro de información a la Base de Datos Nacional de Subvenciones. -/
  | faltaDeSuministroDeInformacionALaBDNS
  /-- [LGS 57.g] Demás conductas tipificadas como graves por la normativa de la Unión Europea. -/
  | otrasDeLaNormativaDeLaUnion
  deriving Repr, DecidableEq

/-- [LGS 58] Catálogo de infracciones muy graves. -/
inductive InfraccionMuyGrave where
  /-- [LGS 58.a] Obtención de una subvención falseando las condiciones u ocultando las que la hubiesen
  impedido o limitado. -/
  | obtencionFalseandoLasCondiciones
  /-- [LGS 58.b] No aplicación, en todo o en parte, de las cantidades a los fines de la subvención. -/
  | noAplicacionDeLasCantidades
  /-- [LGS 58.c] Resistencia, excusa, obstrucción o negativa a las actuaciones de control cuando de
  ello se deriva la imposibilidad de verificar el empleo de los fondos. -/
  | resistenciaAlControlQueImpideVerificar
  /-- [LGS 58.d] Falta de entrega por la entidad colaboradora de los fondos a los beneficiarios. -/
  | faltaDeEntregaDeFondosPorLaEntidadColaboradora
  /-- [LGS 58.e] Demás conductas tipificadas como muy graves por la normativa de la Unión Europea. -/
  | otrasDeLaNormativaDeLaUnion
  deriving Repr, DecidableEq

/-- [LGS 56] [LGS 57] [LGS 58] Gravedad de una infracción. -/
inductive Gravedad where
  /-- [LGS 56] Infracción leve. -/
  | leve
  /-- [LGS 57] Infracción grave. -/
  | grave
  /-- [LGS 58] Infracción muy grave. -/
  | muyGrave
  deriving Repr, DecidableEq

/-- [LGS 56] Una infracción leve se sanciona con multa fija. -/
def GravedadDeLaInfraccionLeve : Gravedad := .leve

/-- [LGS 57] Una infracción grave se sanciona con multa proporcional del tanto al doble. -/
def GravedadDeLaInfraccionGrave : Gravedad := .grave

/-- [LGS 58] Una infracción muy grave se sanciona con multa proporcional del doble al triple. -/
def GravedadDeLaInfraccionMuyGrave : Gravedad := .muyGrave

example : GravedadDeLaInfraccionLeve = .leve := by decide
example : GravedadDeLaInfraccionMuyGrave = .muyGrave := by decide

/-! ## Sanciones (arts. 59 a 63) -/

/-- Rango de una multa, con importe mínimo y máximo. -/
structure RangoDeMulta where
  /-- Importe mínimo. -/
  minimo : Centimos := 0
  /-- Importe máximo. -/
  maximo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGS 59.1] Clases de sanción. -/
inductive ClaseDeSancion where
  /-- [LGS 59.1] [LGS 59.2] Sanción pecuniaria, fija o proporcional. -/
  | pecuniaria
  /-- [LGS 59.3] Sanción no pecuniaria. -/
  | noPecuniaria
  deriving Repr, DecidableEq

/-- [LGS 59.1] [LGS 59.3] Las infracciones se sancionan con sanciones pecuniarias y, cuando proceda, también
no pecuniarias; las no pecuniarias solo caben en infracciones graves o muy graves. -/
def ClasesDeSancionAplicables : Gravedad → List ClaseDeSancion
  | .leve => [.pecuniaria]
  | .grave => [.pecuniaria, .noPecuniaria]
  | .muyGrave => [.pecuniaria, .noPecuniaria]

example : ClasesDeSancionAplicables .leve = [.pecuniaria] := by decide
example : ClasesDeSancionAplicables .muyGrave = [.pecuniaria, .noPecuniaria] := by decide

/-- [LGS 59.1] [LGS 59.3] Una infracción leve solo admite sanción pecuniaria: las no pecuniarias no están
previstas para ella. -/
theorem la_infraccion_leve_solo_admite_multa :
    ClasesDeSancionAplicables .leve = [.pecuniaria] := by decide

/-- [LGS 59.2] La multa fija está comprendida entre 75 y 6.000 euros. -/
def rangoDeLaMultaFija : RangoDeMulta := { minimo := euros 75, maximo := euros 6000 }

/-- [LGS 61.1] Cada infracción leve se sanciona con multa de 75 a 900 euros. -/
def rangoDeLaMultaLeveOrdinaria : RangoDeMulta := { minimo := euros 75, maximo := euros 900 }

/-- [LGS 61.2] Las infracciones leves del apartado 2 se sancionan con multa de 150 a 6.000 euros. -/
def rangoDeLaMultaLeveAgravada : RangoDeMulta := { minimo := euros 150, maximo := euros 6000 }

/-- [LGS 61.1] [LGS 61.2] Infracciones leves que el apartado 2 sanciona con la multa agravada de 150 a
6.000 euros. La correspondencia entre los dos catálogos es: las letras a) a d) del art. 61.2 con los
cuatro incumplimientos contables o registrales del art. 56.d), la letra e) con la resistencia al control
del art. 56.g), la letra f) con el incumplimiento de la entidad colaboradora del art. 56.f) y la letra g)
con el de la obligación de colaboración del art. 56.h).
Simplificación: los cuatro incumplimientos del art. 56.d) se modelan con un solo constructor.
Caso: presentar las cuentas justificativas fuera de plazo ([LGS 56.a]) se sanciona con 75 a 900 euros, y
omitir una operación en la contabilidad, con 150 a 6.000.
Fuente: texto de los arts. 56 y 61 en `fuentes/es/BOE-A-2003-20977.md`. -/
def multaLeveAgravada : InfraccionLeve → Bool
  | .cuentasJustificativasFueraDePlazo => false
  | .cuentasInexactasOIncompletas => false
  | .incumplimientoDeObligacionesFormales => false
  | .incumplimientoContableORegistral => true
  | .faltaDeConservacionDeJustificantes => false
  | .incumplimientoDeLaEntidadColaboradora => true
  | .resistenciaAlControlFinanciero => true
  | .incumplimientoDeLaObligacionDeColaboracion => true
  | .otrasDeLaNormativaDeLaUnion => false

/-- [LGS 61.1] [LGS 61.2] Rango de la multa de una infracción leve: el de 150 a 6.000 euros para las
letras del apartado 2 y el de 75 a 900 euros para las demás. -/
def RangoDeLaMultaLeve (i : InfraccionLeve) : RangoDeMulta :=
  if multaLeveAgravada i then rangoDeLaMultaLeveAgravada else rangoDeLaMultaLeveOrdinaria

example : RangoDeLaMultaLeve .cuentasJustificativasFueraDePlazo = rangoDeLaMultaLeveOrdinaria := by decide
example : RangoDeLaMultaLeve .incumplimientoContableORegistral = rangoDeLaMultaLeveAgravada := by decide
example : rangoDeLaMultaLeveOrdinaria.minimo = euros 75 := by decide
example : rangoDeLaMultaLeveOrdinaria.maximo = euros 900 := by decide
example : rangoDeLaMultaLeveAgravada.minimo = euros 150 := by decide
example : rangoDeLaMultaLeveAgravada.maximo = euros 6000 := by decide
example : rangoDeLaMultaFija.maximo = euros 6000 := by decide

/-- [LGS 61.1] La multa ordinaria de las infracciones leves nunca supera los 900 euros. -/
theorem la_multa_leve_ordinaria_no_supera_900_euros :
    rangoDeLaMultaLeveOrdinaria.maximo = euros 900 := by decide

/-- [LGS 61.2] El incumplimiento contable o registral se castiga con la multa agravada, cuyo mínimo de
150 euros es el doble que el de la ordinaria. -/
theorem el_incumplimiento_contable_lleva_la_multa_agravada :
    RangoDeLaMultaLeve .incumplimientoContableORegistral = rangoDeLaMultaLeveAgravada ∧
      rangoDeLaMultaLeveOrdinaria.minimo * 2 = rangoDeLaMultaLeveAgravada.minimo := by decide

/-- [LGS 59.2] La multa proporcional puede ir del tanto al triple de la cantidad indebidamente obtenida,
aplicada o no justificada: es el envoltorio de los rangos de las infracciones graves y muy graves. -/
def rangoDeLaMultaProporcionalDelArt59_2 : RangoDeMulta := { minimo := 10000, maximo := 30000 }

/-- [LGS 59.2] [LGS 62.1] [LGS 63.1] Rango de la multa proporcional según la gravedad, en puntos básicos
de la cantidad indebidamente obtenida, aplicada o no justificada. -/
def RangoDeLaMultaProporcional : Gravedad → RangoDeMulta
  | .leve => { minimo := 0, maximo := 0 }
  | .grave => { minimo := 10000, maximo := 20000 }
  | .muyGrave => { minimo := 20000, maximo := 30000 }

/-- [LGS 59.2] [LGS 62.1] [LGS 63.1] Importe máximo de la multa proporcional. -/
def MultaProporcionalMaxima (g : Gravedad) (importeIndebido : Centimos) : Centimos :=
  aplicarPuntosBasicos importeIndebido (RangoDeLaMultaProporcional g).maximo

/-- [LGS 59.2] [LGS 62.1] [LGS 63.1] Importe mínimo de la multa proporcional. -/
def MultaProporcionalMinima (g : Gravedad) (importeIndebido : Centimos) : Centimos :=
  aplicarPuntosBasicos importeIndebido (RangoDeLaMultaProporcional g).minimo

theorem aplicarPuntosBasicos_cero (i : Centimos) : aplicarPuntosBasicos i 0 = 0 := by
  unfold aplicarPuntosBasicos
  simp

theorem aplicarPuntosBasicos_10000 (i : Centimos) : aplicarPuntosBasicos i 10000 = i := by
  unfold aplicarPuntosBasicos
  exact Nat.mul_div_cancel i (by decide)

theorem aplicarPuntosBasicos_20000 (i : Centimos) : aplicarPuntosBasicos i 20000 = i * 2 := by
  unfold aplicarPuntosBasicos
  rw [show (20000 : Nat) = 2 * 10000 by decide, ← Nat.mul_assoc]
  exact Nat.mul_div_cancel (i * 2) (by decide)

theorem aplicarPuntosBasicos_30000 (i : Centimos) : aplicarPuntosBasicos i 30000 = i * 3 := by
  unfold aplicarPuntosBasicos
  rw [show (30000 : Nat) = 3 * 10000 by decide, ← Nat.mul_assoc]
  exact Nat.mul_div_cancel (i * 3) (by decide)

example : RangoDeLaMultaProporcional .grave = { minimo := 10000, maximo := 20000 } := by decide
example : RangoDeLaMultaProporcional .muyGrave = { minimo := 20000, maximo := 30000 } := by decide
example : MultaProporcionalMaxima .grave (euros 1000) = euros 2000 := by decide
example : MultaProporcionalMaxima .muyGrave (euros 1000) = euros 3000 := by decide
example : MultaProporcionalMinima .grave (euros 1000) = euros 1000 := by decide
example : MultaProporcionalMinima .muyGrave (euros 1000) = euros 2000 := by decide
example : MultaProporcionalMaxima .leve (euros 1000) = 0 := by decide
example : rangoDeLaMultaProporcionalDelArt59_2 = { minimo := 10000, maximo := 30000 } := by decide

/-- [LGS 59.2] [LGS 62.1] [LGS 63.1] Los rangos de las infracciones graves y muy graves caben dentro del
envoltorio del art. 59.2: del tanto al triple. -/
theorem los_rangos_caben_en_el_envoltorio_del_art59_2 :
    rangoDeLaMultaProporcionalDelArt59_2.minimo = (RangoDeLaMultaProporcional .grave).minimo ∧
      rangoDeLaMultaProporcionalDelArt59_2.maximo = (RangoDeLaMultaProporcional .muyGrave).maximo ∧
      (RangoDeLaMultaProporcional .grave).maximo = (RangoDeLaMultaProporcional .muyGrave).minimo := by
  decide

/-- [LGS 62.1] La multa de la infracción grave es del tanto al doble: su máximo es el doble de la
cantidad indebidamente obtenida. -/
theorem la_multa_grave_llega_al_doble (importeIndebido : Centimos) :
    MultaProporcionalMaxima .grave importeIndebido = importeIndebido * 2 := by
  unfold MultaProporcionalMaxima RangoDeLaMultaProporcional
  exact aplicarPuntosBasicos_20000 importeIndebido

/-- [LGS 63.1] La multa de la infracción muy grave es del doble al triple: su máximo es el triple de la
cantidad indebidamente obtenida. -/
theorem la_multa_muy_grave_llega_al_triple (importeIndebido : Centimos) :
    MultaProporcionalMaxima .muyGrave importeIndebido = importeIndebido * 3 := by
  unfold MultaProporcionalMaxima RangoDeLaMultaProporcional
  exact aplicarPuntosBasicos_30000 importeIndebido

/-- [LGS 62.1] [LGS 63.1] La multa mínima de la infracción muy grave es el doble de la cantidad
indebidamente obtenida. -/
theorem la_multa_muy_grave_arranca_en_el_doble (importeIndebido : Centimos) :
    MultaProporcionalMinima .muyGrave importeIndebido = importeIndebido * 2 := by
  unfold MultaProporcionalMinima RangoDeLaMultaProporcional
  exact aplicarPuntosBasicos_20000 importeIndebido

/-- [LGS 62.1] [LGS 63.1] La multa mínima de la infracción grave es el tanto de la cantidad
indebidamente obtenida. -/
theorem la_multa_grave_arranca_en_el_tanto (importeIndebido : Centimos) :
    MultaProporcionalMinima .grave importeIndebido = importeIndebido := by
  unfold MultaProporcionalMinima RangoDeLaMultaProporcional
  exact aplicarPuntosBasicos_10000 importeIndebido

/-- [LGS 62.1] [LGS 63.1] Con un importe indebido positivo, la multa muy grave siempre supera a la
grave, porque el doble es mayor que el tanto. -/
theorem la_multa_muy_grave_supera_a_la_grave (importeIndebido : Centimos)
    (h : 0 < importeIndebido) : MultaProporcionalMaxima .grave importeIndebido
      < MultaProporcionalMaxima .muyGrave importeIndebido := by
  rw [la_multa_grave_llega_al_doble, la_multa_muy_grave_llega_al_triple,
    Nat.mul_comm importeIndebido 2, Nat.mul_comm importeIndebido 3]
  exact Nat.mul_lt_mul_of_pos_right (by decide : 2 < 3) h

/-- [LGS 62.2] [LGS 63.2] Importe del perjuicio a partir del cual pueden imponerse las sanciones no
pecuniarias accesorias: más de 30.000 euros. -/
def umbralDelPerjuicioParaLasSancionesNoPecuniarias : Centimos := euros 30000

/-- [LGS 62.2] Porcentaje del perjuicio económico sobre la subvención concedida que, superado, habilita
las sanciones no pecuniarias de las infracciones graves: el 50 por ciento. -/
def porcentajeDelPerjuicioDelArt62_2 : PuntosBasicos := 5000

/-- [LGS 62.2] Duración máxima de las sanciones no pecuniarias de las infracciones graves: tres años. -/
def duracionMaximaGraveEnAnios : Nat := 3

/-- [LGS 63.2] Duración máxima de las sanciones no pecuniarias de las infracciones muy graves: cinco
años. -/
def duracionMaximaMuyGraveEnAnios : Nat := 5

/-- [LGS 62.2] [LGS 63.2] Datos de las sanciones no pecuniarias accesorias. -/
structure SancionNoPecuniaria where
  /-- Gravedad de la infracción. -/
  gravedad : Gravedad := .grave
  /-- Importe del perjuicio económico correspondiente a la infracción. -/
  importeDelPerjuicio : Centimos := 0
  /-- [LGS 62.2] Importe de la subvención concedida o de las cantidades recibidas. -/
  importeDeLaSubvencionConcedida : Centimos := 0
  /-- [LGS 62.2] [LGS 63.2] Que concurra alguna de las circunstancias de los párrafos b) y c) del
  art. 60.1. -/
  concurreCircunstanciaDeLosParrafosBYC : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 59.3] [LGS 62.2] [LGS 63.2] Las sanciones no pecuniarias accesorias solo caben en infracciones
graves o muy graves, exigen que el perjuicio exceda de 30.000 euros y que concurra alguna circunstancia de
los párrafos b) y c) del art. 60.1; en las graves, además, el perjuicio debe representar más del 50 por
ciento de la subvención concedida. -/
def ProcedeLaSancionNoPecuniaria (s : SancionNoPecuniaria) : Bool :=
  umbralDelPerjuicioParaLasSancionesNoPecuniarias < s.importeDelPerjuicio
    && s.concurreCircunstanciaDeLosParrafosBYC
    && (match s.gravedad with
        | .leve => false
        | .grave =>
            s.importeDeLaSubvencionConcedida * porcentajeDelPerjuicioDelArt62_2
              < s.importeDelPerjuicio * 10000
        | .muyGrave => true)

/-- [LGS 62.2] [LGS 63.2] Duración máxima de las sanciones no pecuniarias según la gravedad. -/
def DuracionMaximaEnAnios : Gravedad → Nat
  | .leve => 0
  | .grave => duracionMaximaGraveEnAnios
  | .muyGrave => duracionMaximaMuyGraveEnAnios

/-- [LGS 62.2] Perjuicio de 40.000 euros sobre una subvención de 60.000: más del 50 por ciento. -/
def sancionAccesoriaGrave : SancionNoPecuniaria :=
  { gravedad := .grave, importeDelPerjuicio := euros 40000,
    importeDeLaSubvencionConcedida := euros 60000,
    concurreCircunstanciaDeLosParrafosBYC := true }

/-- [LGS 62.2] Perjuicio de 40.000 euros sobre una subvención de 100.000: no llega al 50 por ciento. -/
def sancionAccesoriaGraveBajoElCincuenta : SancionNoPecuniaria :=
  { gravedad := .grave, importeDelPerjuicio := euros 40000,
    importeDeLaSubvencionConcedida := euros 100000,
    concurreCircunstanciaDeLosParrafosBYC := true }

example : ProcedeLaSancionNoPecuniaria sancionAccesoriaGrave = true := by decide
example : ProcedeLaSancionNoPecuniaria sancionAccesoriaGraveBajoElCincuenta = false := by decide
example : ProcedeLaSancionNoPecuniaria { sancionAccesoriaGraveBajoElCincuenta with gravedad := .muyGrave } =
    true := by decide
example : ProcedeLaSancionNoPecuniaria { sancionAccesoriaGrave with importeDelPerjuicio := euros 30000 } =
    false := by decide
example : ProcedeLaSancionNoPecuniaria
    { sancionAccesoriaGrave with concurreCircunstanciaDeLosParrafosBYC := false } = false := by decide
example : DuracionMaximaEnAnios .grave = 3 := by decide
example : DuracionMaximaEnAnios .muyGrave = 5 := by decide

/-- [LGS 62.2] [LGS 63.2] Treinta mil euros exactos de perjuicio no bastan: el precepto exige que
«exceda» de 30.000 euros. -/
theorem treinta_mil_euros_de_perjuicio_no_bastan :
    ProcedeLaSancionNoPecuniaria { sancionAccesoriaGrave with importeDelPerjuicio := euros 30000 } =
      false := by decide

/-- [LGS 62.2] En las infracciones graves el perjuicio tiene que superar además el 50 por ciento de la
subvención concedida, cosa que no ocurre con 40.000 sobre 100.000. -/
theorem el_perjuicio_grave_exige_mas_de_la_mitad :
    ProcedeLaSancionNoPecuniaria sancionAccesoriaGrave = true ∧
      ProcedeLaSancionNoPecuniaria sancionAccesoriaGraveBajoElCincuenta = false := by decide

/-- [LGS 63.2] En las infracciones muy graves el art. 63.2 no exige el 50 por ciento: basta que el
perjuicio exceda de 30.000 euros. -/
theorem la_muy_grave_no_exige_el_cincuenta_por_ciento :
    ProcedeLaSancionNoPecuniaria { sancionAccesoriaGraveBajoElCincuenta with gravedad := .muyGrave } =
      true := by decide

/-- [LGS 62.3] Multa por incumplir la obligación de suministro de información a la Base de Datos
Nacional de Subvenciones: 3.000 euros, previo apercibimiento. -/
def multaPorNoSuministrarInformacionALaBDNS : Centimos := euros 3000

/-- [LGS 62.3] La multa por no suministrar información puede reiterarse mensualmente hasta que se
cumpla la obligación. -/
def LaMultaDeLaBDNSSeReiteraMensualmente : Bool := true

example : multaPorNoSuministrarInformacionALaBDNS = euros 3000 := by decide
example : LaMultaDeLaBDNSSeReiteraMensualmente = true := by decide

/-- [LGS 63.1, párrafo 2.º] Infracciones muy graves que no se sancionan si el infractor reintegra las
cantidades y los intereses de demora sin previo requerimiento: las letras b) y d) del art. 58. -/
def ExentaSiHayReintegroSinRequerimiento : InfraccionMuyGrave → Bool
  | .obtencionFalseandoLasCondiciones => false
  | .noAplicacionDeLasCantidades => true
  | .resistenciaAlControlQueImpideVerificar => false
  | .faltaDeEntregaDeFondosPorLaEntidadColaboradora => true
  | .otrasDeLaNormativaDeLaUnion => false

/-- [LGS 63.1, párrafo 2.º] Procede la sanción salvo que la infracción esté exenta y el infractor haya
reintegrado sin requerimiento previo. -/
def ProcedeLaSancionMuyGrave (i : InfraccionMuyGrave) (reintegroSinRequerimiento : Bool) : Bool :=
  !(ExentaSiHayReintegroSinRequerimiento i && reintegroSinRequerimiento)

example : ProcedeLaSancionMuyGrave .noAplicacionDeLasCantidades true = false := by decide
example : ProcedeLaSancionMuyGrave .noAplicacionDeLasCantidades false = true := by decide
example : ProcedeLaSancionMuyGrave .resistenciaAlControlQueImpideVerificar true = true := by decide

/-- [LGS 63.1, párrafo 2.º] El reintegro sin requerimiento solo exime en las letras b) y d) del
art. 58: la resistencia al control que impide verificar sigue sancionándose. -/
theorem el_reintegro_sin_requerimiento_no_exime_la_resistencia :
    ProcedeLaSancionMuyGrave .noAplicacionDeLasCantidades true = false ∧
      ProcedeLaSancionMuyGrave .resistenciaAlControlQueImpideVerificar true = true := by decide

/-! ## Graduación, topes y prescripción (arts. 60 y 65) -/

/-- [LGS 63.3] El órgano competente puede acordar la publicidad en la Base de Datos Nacional de Subvenciones
de las sanciones impuestas por infracciones muy graves. -/
def AdmitePublicidadEnLaBDNS : Gravedad → Bool
  | .leve => false
  | .grave => false
  | .muyGrave => true

example : AdmitePublicidadEnLaBDNS .muyGrave = true := by decide
example : AdmitePublicidadEnLaBDNS .grave = false := by decide

/-- [LGS 63.3] La publicidad de la sanción se prevé para las infracciones muy graves y no para las graves ni
las leves. -/
theorem solo_la_muy_grave_admite_publicidad :
    AdmitePublicidadEnLaBDNS .muyGrave = true ∧ AdmitePublicidadEnLaBDNS .grave = false := by decide

/-- [LGS 60.1] Circunstancias de graduación de las sanciones. -/
inductive CircunstanciaDeGraduacion where
  /-- [LGS 60.1.a] Comisión repetida de infracciones en materia de subvenciones. -/
  | comisionRepetida
  /-- [LGS 60.1.b] Resistencia, negativa u obstrucción a las actuaciones de control. -/
  | resistenciaNegativaUObstruccion
  /-- [LGS 60.1.c] Utilización de medios fraudulentos. -/
  | mediosFraudulentos
  /-- [LGS 60.1.d] Ocultación a la Administración de los datos necesarios. -/
  | ocultacion
  /-- [LGS 60.1.e] Retraso en el cumplimiento de las obligaciones formales. -/
  | retrasoEnElCumplimiento
  deriving Repr, DecidableEq

/-- [LGS 60.1] Incremento de la sanción mínima, en puntos porcentuales. -/
structure IncrementoDeLaSancion where
  /-- Incremento mínimo, en puntos. -/
  minimo : Nat := 0
  /-- Incremento máximo, en puntos. -/
  maximo : Nat := 0
  deriving Repr, DecidableEq

/-- [LGS 60.1] [LGS 60.2] Incremento de la sanción mínima que corresponde a cada circunstancia en las
infracciones graves y muy graves. El retraso del párrafo e) no tiene incremento porque solo gradúa las
leves. -/
def IncrementoAplicable : CircunstanciaDeGraduacion → Option IncrementoDeLaSancion
  | .comisionRepetida => some { minimo := 10, maximo := 75 }
  | .resistenciaNegativaUObstruccion => some { minimo := 10, maximo := 75 }
  | .mediosFraudulentos => some { minimo := 20, maximo := 100 }
  | .ocultacion => some { minimo := 10, maximo := 50 }
  | .retrasoEnElCumplimiento => none

/-- [LGS 60.2] El criterio del párrafo e) se emplea exclusivamente para graduar las sanciones por
infracciones leves. -/
def GradiaSoloLasLeves : CircunstanciaDeGraduacion → Bool
  | .retrasoEnElCumplimiento => true
  | _ => false

/-- [LGS 60.1.a] Años dentro de los cuales la sanción firme anterior produce la reincidencia: cuatro. -/
def aniosDeLaReincidencia : Nat := 4

example : IncrementoAplicable .mediosFraudulentos = some { minimo := 20, maximo := 100 } := by decide
example : IncrementoAplicable .retrasoEnElCumplimiento = none := by decide
example : GradiaSoloLasLeves .retrasoEnElCumplimiento = true := by decide
example : GradiaSoloLasLeves .mediosFraudulentos = false := by decide
example : aniosDeLaReincidencia = 4 := by decide

/-- [LGS 60.2] El retraso no incrementa la sanción de una infracción grave ni muy grave. -/
theorem el_retraso_no_gradua_las_graves :
    IncrementoAplicable .retrasoEnElCumplimiento = none ∧ GradiaSoloLasLeves .retrasoEnElCumplimiento = true := by
  decide

/-- [LGS 60.1.c] Los medios fraudulentos son la circunstancia que más incrementa la sanción mínima:
hasta cien puntos, frente a los setenta y cinco de la reincidencia. -/
theorem los_medios_fraudulentos_incrementan_mas :
    (IncrementoAplicable .comisionRepetida).map IncrementoDeLaSancion.maximo = some 75 ∧
      (IncrementoAplicable .mediosFraudulentos).map IncrementoDeLaSancion.maximo = some 100 := by decide

/-- [LGS 60.3] Un criterio de graduación no puede agravar la infracción cuando está contenido en la
descripción de la conducta infractora o forma parte del propio ilícito administrativo. -/
def PuedeAgravarLaSancion (estaDescritoEnElTipo formaParteDelIlícito : Bool) : Bool :=
  !(estaDescritoEnElTipo || formaParteDelIlícito)

example : PuedeAgravarLaSancion false false = true := by decide
example : PuedeAgravarLaSancion true false = false := by decide
example : PuedeAgravarLaSancion false true = false := by decide

/-- [LGS 60.3] La resistencia al control no puede agravar la infracción del art. 58.c), porque forma parte
del propio tipo: agravarla sería castigar dos veces la misma conducta. -/
theorem la_conducta_ya_tipada_no_agrava :
    PuedeAgravarLaSancion true true = false := by decide

/-- [LGS 60.4] El importe de las sanciones leves impuestas a un mismo infractor por cada subvención no
excede en su conjunto del importe de la subvención inicialmente concedida. -/
def TopeConjuntoDeLasSancionesLeves (importeDeLaSubvencionConcedida : Centimos) : Centimos :=
  importeDeLaSubvencionConcedida

/-- [LGS 60.5] El importe de las sanciones graves y muy graves impuestas a un mismo infractor por cada
subvención no excede en su conjunto del triple de la cantidad indebidamente obtenida, aplicada o no
justificada. -/
def TopeConjuntoDeLasSancionesGraves (importeIndebido : Centimos) : Centimos :=
  aplicarPuntosBasicos importeIndebido 30000

example : TopeConjuntoDeLasSancionesLeves (euros 10000) = euros 10000 := by decide
example : TopeConjuntoDeLasSancionesGraves (euros 10000) = euros 30000 := by decide

/-- [LGS 60.4] [LGS 60.5] El tope conjunto de las sanciones leves es el importe de la subvención, y el
de las graves y muy graves, su triple. -/
theorem el_tope_de_las_graves_es_el_triple_del_de_las_leves (importe : Centimos) :
    TopeConjuntoDeLasSancionesGraves importe = TopeConjuntoDeLasSancionesLeves importe * 3 := by
  unfold TopeConjuntoDeLasSancionesGraves TopeConjuntoDeLasSancionesLeves
  exact aplicarPuntosBasicos_30000 importe

/-- [LGS 65.1] Plazo de prescripción de las infracciones: cuatro años desde el día en que se cometió. -/
def plazoDePrescripcionDeLasInfraccionesEnAnios : Nat := 4

/-- [LGS 65.2] Plazo de prescripción de las sanciones: cuatro años desde el día siguiente a aquel en que
adquirió firmeza la resolución. -/
def plazoDePrescripcionDeLasSancionesEnAnios : Nat := 4

/-- [LGS 65.1] [LGS 65.2] [LGS 65.3] Datos del cómputo de la prescripción sancionadora. -/
structure ComputoDeLaPrescripcionSancionadora where
  /-- [LGS 65.1] Años transcurridos desde la comisión de la infracción. -/
  aniosDesdeLaComision : Nat := 0
  /-- [LGS 65.2] Años transcurridos desde la firmeza de la resolución sancionadora. -/
  aniosDesdeLaFirmezaDeLaSancion : Nat := 0
  /-- [LGS 65.3] Que concurra una causa de interrupción del art. 132 de la Ley 30/1992; mientras concurra, el
  plazo no corre. -/
  concurreCausaDeInterrupcionDelArt132 : Bool := false
  deriving Repr, DecidableEq

/-- [LGS 65.1] [LGS 65.3] La infracción ha prescrito cuando han transcurrido cuatro años desde su comisión
sin que concurra una causa de interrupción del art. 132 de la Ley 30/1992. -/
def InfraccionPrescrita (p : ComputoDeLaPrescripcionSancionadora) : Bool :=
  !p.concurreCausaDeInterrupcionDelArt132
    && plazoDePrescripcionDeLasInfraccionesEnAnios ≤ p.aniosDesdeLaComision

/-- [LGS 65.2] [LGS 65.3] La sanción ha prescrito cuando han transcurrido cuatro años desde el día siguiente
al de la firmeza de la resolución que la impuso, sin interrupción. -/
def SancionPrescrita (p : ComputoDeLaPrescripcionSancionadora) : Bool :=
  !p.concurreCausaDeInterrupcionDelArt132
    && plazoDePrescripcionDeLasSancionesEnAnios ≤ p.aniosDesdeLaFirmezaDeLaSancion

/-- [LGS 65.4] La prescripción se aplica de oficio: la petición del interesado no es condición para apreciarla,
sin perjuicio de que pueda solicitarla. -/
def SeApreciaLaPrescripcion (laPideElInteresado : Bool) : Bool :=
  !laPideElInteresado || laPideElInteresado

example : InfraccionPrescrita { aniosDesdeLaComision := 3 } = false := by decide
example : InfraccionPrescrita { aniosDesdeLaComision := 4 } = true := by decide
example : InfraccionPrescrita { aniosDesdeLaComision := 4, concurreCausaDeInterrupcionDelArt132 := true } =
    false := by decide
example : SancionPrescrita { aniosDesdeLaFirmezaDeLaSancion := 3 } = false := by decide
example : SancionPrescrita { aniosDesdeLaFirmezaDeLaSancion := 4 } = true := by decide
example : SeApreciaLaPrescripcion true = true := by decide
example : SeApreciaLaPrescripcion false = true := by decide

/-- [LGS 65.1] [LGS 65.2] Los dos plazos son de cuatro años. -/
theorem infracciones_y_sanciones_prescriben_en_cuatro_anios :
    plazoDePrescripcionDeLasInfraccionesEnAnios = 4 ∧
      plazoDePrescripcionDeLasSancionesEnAnios = 4 := by decide

/-- [LGS 65.2] La sanción prescrita no se ejecuta, aunque la infracción no lo estuviera. -/
theorem la_sancion_prescribe_aunque_no_la_infraccion (p : ComputoDeLaPrescripcionSancionadora)
    (hi : p.aniosDesdeLaComision < plazoDePrescripcionDeLasInfraccionesEnAnios)
    (hs : plazoDePrescripcionDeLasSancionesEnAnios ≤ p.aniosDesdeLaFirmezaDeLaSancion)
    (hint : p.concurreCausaDeInterrupcionDelArt132 = false) :
    InfraccionPrescrita p = false ∧ SancionPrescrita p = true := by
  unfold InfraccionPrescrita SancionPrescrita
  refine ⟨?_, by simp [hint, hs]⟩
  simp [Nat.not_le_of_lt hi]

/-- [LGS 65.3] La interrupción del cómputo impide declarar prescritas la infracción y la sanción aunque hayan
transcurrido los cuatro años. -/
theorem la_interrupcion_evita_la_prescripcion (p : ComputoDeLaPrescripcionSancionadora)
    (h : p.concurreCausaDeInterrupcionDelArt132 = true) :
    InfraccionPrescrita p = false ∧ SancionPrescrita p = false := by
  unfold InfraccionPrescrita SancionPrescrita
  simp [h]

/-- [LGS 65.4] La prescripción se aprecia igual si la pide el interesado o si no la pide: el precepto la
impone de oficio. -/
theorem la_prescripcion_se_aprecia_de_oficio (b : Bool) : SeApreciaLaPrescripcion b = true := by
  cases b <;> rfl

/-! ## Extinción de la responsabilidad y sujetos responsables (arts. 68 y 69) -/

/-- [LGS 68] Causas de extinción de la responsabilidad derivada de la comisión de infracciones. -/
inductive CausaDeExtincion where
  /-- [LGS 68] Pago o cumplimiento de la sanción. -/
  | pagoOCumplimientoDeLaSancion
  /-- [LGS 68] Prescripción. -/
  | prescripcion
  /-- [LGS 68] Fallecimiento. -/
  | fallecimiento
  deriving Repr, DecidableEq

/-- [LGS 68] Las tres causas de extinción extinguen la responsabilidad. -/
def ExtingueLaResponsabilidad : CausaDeExtincion → Bool
  | .pagoOCumplimientoDeLaSancion => true
  | .prescripcion => true
  | .fallecimiento => true

example : ExtingueLaResponsabilidad .prescripcion = true := by decide
example : ExtingueLaResponsabilidad .fallecimiento = true := by decide

/-- [LGS 68] El fallecimiento extingue la responsabilidad, igual que el pago de la sanción y la
prescripción. -/
theorem el_fallecimiento_extingue_la_responsabilidad (c : CausaDeExtincion) :
    ExtingueLaResponsabilidad c = true := by
  cases c <;> rfl

/-- [LGS 69.1] Los miembros, partícipes o cotitulares de las comunidades de bienes y demás unidades
económicas del art. 11.3 responden solidariamente en proporción a sus participaciones. -/
def ResponsabilidadDeLosMiembrosDeLaEntidad : TipoDeResponsabilidad := .solidaria

/-- [LGS 69.2] Los administradores de las sociedades mercantiles y quienes ostentan la representación
legal de otras personas jurídicas responden subsidiariamente. -/
def ResponsabilidadDeLosAdministradores : TipoDeResponsabilidad := .subsidiaria

example : ResponsabilidadDeLosMiembrosDeLaEntidad = .solidaria := by decide
example : ResponsabilidadDeLosAdministradores = .subsidiaria := by decide

/-- [LGS 69.1] [LGS 69.2] Miembros y administradores no responden igual: los primeros solidariamente y
los segundos subsidiariamente. -/
theorem miembros_y_administradores_no_responden_igual :
    ResponsabilidadDeLosMiembrosDeLaEntidad ≠ ResponsabilidadDeLosAdministradores := by decide

/-- [LGS 69.3] En las sociedades disueltas y liquidadas con responsabilidad limitada, las sanciones
pendientes se transmiten a los socios hasta el límite del valor de la cuota de liquidación. -/
def SancionTransmitidaALosSocios (sancionPendiente cuotaDeLiquidacion : Centimos) : Centimos :=
  minCentimos sancionPendiente cuotaDeLiquidacion

example : SancionTransmitidaALosSocios (euros 10000) (euros 4000) = euros 4000 := by decide
example : SancionTransmitidaALosSocios (euros 3000) (euros 4000) = euros 3000 := by decide

/-- [LGS 69.3] Con responsabilidad limitada, el socio no responde por más del valor de su cuota de
liquidación. -/
theorem el_socio_no_responde_por_mas_de_su_cuota (sancionPendiente cuotaDeLiquidacion : Centimos) :
    SancionTransmitidaALosSocios sancionPendiente cuotaDeLiquidacion ≤ cuotaDeLiquidacion := by
  unfold SancionTransmitidaALosSocios
  exact minCentimos_le_der sancionPendiente cuotaDeLiquidacion
/-! ## Reglamento (UE) 2023/2831 — ayudas *de minimis*

Sección independiente de la Ley 38/2003, que no menciona las ayudas *de minimis* en ningún precepto:
aquí se formalizan las reglas cuantitativas del Reglamento (UE) 2023/2831, de 13 de diciembre de 2023,
relativo a la aplicación de los artículos 107 y 108 del Tratado a las ayudas *de minimis*
(https://eur-lex.europa.eu/eli/reg/2023/2831/oj), en vigor desde el 1 de enero de 2024. Todas las
declaraciones de esta sección se etiquetan `[Reglamento UE 2023/2831]`; el Reglamento no está en
`fuentes/` y las cifras proceden de su propio texto, no de la ley española.

No formalizado:
- [Reglamento UE 2023/2831, art. 3.3 a 3.6] no formalizado: exigen que la ayuda no se fraccione en
  varios regímenes y que el cálculo no dependa de la forma de la ayuda; el umbral del art. 3.2 y la regla
  del art. 3.7 ya recogen el efecto cuantitativo.
- [Reglamento UE 2023/2831, art. 4.3 a 4.6] no formalizado: regulan el descuento de las ayudas abonadas
  en varios plazos y el cálculo de las ayudas en forma de préstamo o de capital; el tipo de actualización
  lo fija la Comisión y el módulo no lo inventa.
- [Reglamento UE 2023/2831, art. 6.1 a 6.3] no formalizado: imponen al Estado miembro el registro y la
  comunicación de las ayudas; el plazo de conservación del apartado 4 sí se formaliza.
- [Reglamento UE 2023/2831, art. 8.2] no formalizado: régimen transitorio de las ayudas concedidas antes
  de la entrada en vigor, que el art. 7.1 ya resuelve con la fecha de aplicación.
-/

/-- [Reglamento UE 2023/2831, art. 3.2] Umbral de las ayudas *de minimis* por única empresa: 300.000
euros en cualquier período móvil de tres años. -/
def umbralDeMinimis : Centimos := euros 300000

/-- [Reglamento UE 2023/2831, art. 3.2] Longitud del período móvil: tres años. -/
def periodoMovilDeMinimisEnAnios : Nat := 3

/-- [Reglamento UE 2023/2831, art. 7.1] [art. 8] Ejercicio desde el que se aplica el Reglamento: 2024. -/
def anioDeInicioDeAplicacionDeMinimis : Nat := 2024

/-- [Reglamento UE 2023/2831, art. 7.1] [art. 8] Último ejercicio de aplicación del Reglamento: 2030. -/
def anioDeFinDeAplicacionDeMinimis : Nat := 2030

/-- [Reglamento UE 2023/2831, art. 7.1] [art. 8] El Reglamento se aplica a las ayudas concedidas del 1
de enero de 2024 al 31 de diciembre de 2030. -/
def EstaEnVigorElReglamento (anio : Nat) : Bool :=
  anioDeInicioDeAplicacionDeMinimis ≤ anio && anio ≤ anioDeFinDeAplicacionDeMinimis

example : EstaEnVigorElReglamento 2023 = false := by decide
example : EstaEnVigorElReglamento 2024 = true := by decide
example : EstaEnVigorElReglamento 2030 = true := by decide
example : EstaEnVigorElReglamento 2031 = false := by decide

/-- [Reglamento UE 2023/2831, art. 7.1] Una ayuda concedida en 2023 no puede acogerse a este Reglamento,
que empieza a aplicarse el 1 de enero de 2024. -/
theorem el_reglamento_no_cubre_las_ayudas_de_2023 :
    EstaEnVigorElReglamento 2023 = false := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] Fecha de concesión de una ayuda: día, mes y año. El período móvil
de tres años se cuenta de fecha a fecha (considerando 11: «el período de tres años ... debe evaluarse de
forma continua»), así que el ejercicio no basta para saber qué ayudas coinciden en el mismo período. -/
structure Fecha where
  /-- Día del mes. -/
  dia : Nat := 1
  /-- Mes del año. -/
  mes : Nat := 1
  /-- Año. -/
  anio : Nat := 2024
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 3.2] Fecha del día, mes y año indicados. -/
def fecha (dia mes anio : Nat) : Fecha := { dia := dia, mes := mes, anio := anio }

/-- [Reglamento UE 2023/2831, art. 3.2] Orden cronológico de dos fechas: primero el año, después el mes y
por último el día. -/
def Fecha.AnteriorOIgualQue (a b : Fecha) : Bool :=
  decide (a.anio < b.anio ∨
    (a.anio = b.anio ∧ (a.mes < b.mes ∨ (a.mes = b.mes ∧ a.dia ≤ b.dia))))

/-- [Reglamento UE 2023/2831, art. 3.2] Orden cronológico estricto: la primera fecha es anterior a la
segunda. -/
def Fecha.AnteriorQue (a b : Fecha) : Bool :=
  decide (a.anio < b.anio ∨
    (a.anio = b.anio ∧ (a.mes < b.mes ∨ (a.mes = b.mes ∧ a.dia < b.dia))))

example : Fecha.AnteriorOIgualQue (fecha 15 6 2024) (fecha 10 1 2027) = true := by decide
example : Fecha.AnteriorOIgualQue (fecha 10 1 2027) (fecha 15 6 2024) = false := by decide
example : Fecha.AnteriorQue (fecha 15 6 2027) (fecha 16 6 2027) = true := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] Toda fecha es anterior o igual a sí misma: el período que abre una
ayuda incluye el día de su concesión. -/
theorem Fecha.anteriorOIgualQue_mismaFecha (f : Fecha) : Fecha.AnteriorOIgualQue f f = true := by
  unfold Fecha.AnteriorOIgualQue
  simp

/-- [Reglamento UE 2023/2831, art. 3.2] Una ayuda *de minimis* concedida en una fecha, con su importe en
equivalente bruto de subvención. -/
structure AyudaDeMinimis where
  /-- Fecha exacta de la concesión. -/
  fecha : Fecha := {}
  /-- Importe concedido, en equivalente bruto de subvención. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 3.2] Ayuda concedida el día, mes y año indicados. -/
def ayudaEl (dia mes anio : Nat) (importe : Centimos) : AyudaDeMinimis :=
  { fecha := fecha dia mes anio, importe := importe }

/-- [Reglamento UE 2023/2831, art. 3.2] Vencimiento del período de tres años que abre `f`: el mismo día y
mes, tres años después.
Caso: si el período arranca el 29/02/2024, el vencimiento sale un 29/02/2027 que no existe en el
calendario; como la comparación va por día, mes y año, el único día que cambiaría es ese y no puede haber
ninguna ayuda concedida en él, de modo que el resultado coincide con el que daría vencer el plazo el último
día de febrero.
Fuente: art. 5.1 del Código Civil («cuando en el mes de vencimiento no hubiera día equivalente al inicial
del cómputo, se entenderá que el plazo expira el último día del mes») y art. 3.2 del Reglamento (UE)
2023/2831. -/
def Fecha.VencimientoDelPeriodoMovil (f : Fecha) : Fecha :=
  { f with anio := f.anio + periodoMovilDeMinimisEnAnios }

/-- [Reglamento UE 2023/2831, art. 3.2] [Considerando 11] `fin` cae en el período móvil de tres años que
abre `inicio`: el período arranca el día de la concesión y vence el mismo día y mes tres años después, de
modo que es continuo y no coincide con los años naturales.

Interpretación: el día del vencimiento queda dentro del período (`elDiaDelAniversarioCuenta = true`,
lectura adoptada) o justo fuera (`false`).
Caso: 200.000 euros el 15/06/2024 y 150.000 euros el 15/06/2027; con `true` las dos suman 350.000 euros
dentro del mismo período y la segunda no cabe, y con `false` la segunda queda fuera por un día y cabe.
Fuente: art. 3.2 y considerando 11 del Reglamento (UE) 2023/2831
(https://eur-lex.europa.eu/eli/reg/2023/2831/oj), que manda tener en cuenta «el importe total de las
ayudas ... concedidas en los tres años previos», y art. 5.1 del Código Civil, que computa los plazos
señalados por años «de fecha a fecha» y los hace vencer el día equivalente al inicial. -/
def DentroDelPeriodoMovil (c : Criterios) (inicio fin : Fecha) : Bool :=
  Fecha.AnteriorOIgualQue inicio fin &&
    (if c.elDiaDelAniversarioCuenta then
      Fecha.AnteriorOIgualQue fin inicio.VencimientoDelPeriodoMovil
    else Fecha.AnteriorQue fin inicio.VencimientoDelPeriodoMovil)

/-- [Reglamento UE 2023/2831, art. 3.2] El día en que se abre un período de tres años no es posterior a su
vencimiento. -/
theorem Fecha.anteriorOIgualQue_suVencimiento (f : Fecha) :
    Fecha.AnteriorOIgualQue f f.VencimientoDelPeriodoMovil = true := by
  unfold Fecha.AnteriorOIgualQue Fecha.VencimientoDelPeriodoMovil periodoMovilDeMinimisEnAnios
  simp

/-- [Reglamento UE 2023/2831, art. 3.2] El vencimiento de un período de tres años es posterior a su inicio,
con la lectura estricta del último día. -/
theorem Fecha.anteriorQue_elVencimiento (f : Fecha) :
    Fecha.AnteriorQue f f.VencimientoDelPeriodoMovil = true := by
  unfold Fecha.AnteriorQue Fecha.VencimientoDelPeriodoMovil periodoMovilDeMinimisEnAnios
  simp

/-- [Reglamento UE 2023/2831, art. 3.2] Toda ayuda cae en el período de tres años que ella misma abre, con
cualquiera de las dos lecturas del día del vencimiento: ninguna ventana deja fuera su propia ayuda. -/
theorem toda_ayuda_cae_en_el_periodo_que_abre (c : Criterios) (f : Fecha) :
    DentroDelPeriodoMovil c f f = true := by
  unfold DentroDelPeriodoMovil
  rw [Fecha.anteriorOIgualQue_mismaFecha f, Bool.true_and]
  cases hc : c.elDiaDelAniversarioCuenta with
  | true => simpa [hc] using Fecha.anteriorOIgualQue_suVencimiento f
  | false => simpa [hc] using Fecha.anteriorQue_elVencimiento f

/-- [Reglamento UE 2023/2831, art. 3.2] Importe acumulado de las ayudas concedidas en el período móvil de
tres años que abre `inicio`. -/
def AcumuladoEnLaVentana (c : Criterios) (ayudas : List AyudaDeMinimis) (inicio : Fecha) : Centimos :=
  sumaCentimos
    ((ayudas.filter (fun a => DentroDelPeriodoMovil c inicio a.fecha)).map AyudaDeMinimis.importe)

/-- [Reglamento UE 2023/2831, art. 3.2] Fechas en las que se concede alguna ayuda. Basta con mirar las
ventanas que arrancan en una de ellas: si una ventana contiene ayudas, desplazar su inicio hasta la fecha
de la primera que contiene no pierde ninguna y adelanta el vencimiento, de modo que la ventana de suma
máxima siempre arranca en una fecha con ayuda. -/
def fechasConAyuda (ayudas : List AyudaDeMinimis) : List Fecha :=
  (ayudas.map AyudaDeMinimis.fecha).eraseDups

/-- [Reglamento UE 2023/2831, art. 3.2] Las ayudas respetan el umbral cuando, en cualquier período móvil
de tres años, la suma de las concedidas no supera los 300.000 euros. -/
def RespetaElUmbralDeMinimis (c : Criterios := {}) (ayudas : List AyudaDeMinimis) : Bool :=
  (fechasConAyuda ayudas).all (fun f => AcumuladoEnLaVentana c ayudas f ≤ umbralDeMinimis)

example : AcumuladoEnLaVentana {} [ayudaEl 15 6 2024 (euros 200000)] (fecha 15 6 2024) =
    euros 200000 := by decide
example : AcumuladoEnLaVentana {} [ayudaEl 15 6 2024 (euros 200000), ayudaEl 10 1 2027 (euros 150000)]
    (fecha 15 6 2024) = euros 350000 := by decide
example : AcumuladoEnLaVentana {} [ayudaEl 15 6 2024 (euros 200000), ayudaEl 10 1 2027 (euros 150000)]
    (fecha 10 1 2027) = euros 150000 := by decide
example : AcumuladoEnLaVentana {} [ayudaEl 15 6 2024 (euros 200000), ayudaEl 20 6 2027 (euros 150000)]
    (fecha 15 6 2024) = euros 200000 := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 15 6 2024 (euros 300000)] = true := by decide
example : RespetaElUmbralDeMinimis {} [ayudaEl 15 6 2024 (euros 300001)] = false := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 10 1 2027 (euros 150000)] = false := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 10 1 2027 (euros 100000)] = true := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 20 6 2027 (euros 150000)] = true := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 150000)] = false := by decide
example : RespetaElUmbralDeMinimis { elDiaDelAniversarioCuenta := false }
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 150000)] = true := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 100000), ayudaEl 16 6 2025 (euros 100000),
      ayudaEl 17 6 2026 (euros 100001)] = false := by decide
example : RespetaElUmbralDeMinimis {}
    [ayudaEl 15 6 2024 (euros 200000), ayudaEl 16 6 2027 (euros 200000)] = true := by decide

/-- [Reglamento UE 2023/2831, art. 3.7] Una ayuda que sumada a las anteriores hace superar los 300.000
euros en cualquier período móvil de tres años no puede acogerse al Reglamento, ni siquiera por la parte
que no excede del umbral. -/
def AyudaAdmisibleComoMinimis (c : Criterios := {}) (previas : List AyudaDeMinimis)
    (nueva : AyudaDeMinimis) : Bool :=
  RespetaElUmbralDeMinimis c (nueva :: previas)

example : AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 200000)]
    (ayudaEl 10 1 2026 (euros 100000)) = true := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 200000)]
    (ayudaEl 10 1 2026 (euros 100001)) = false := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 250000)]
    (ayudaEl 10 1 2026 (euros 100000)) = false := by decide
example : AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 250000)]
    (ayudaEl 20 6 2027 (euros 100000)) = true := by decide

/-- [Reglamento UE 2023/2831, art. 3.7] El umbral no se prorratea: 250.000 euros ya concedidos más
100.000 nuevos no caben, aunque 50.000 de los nuevos sí cabrían; la parte que no excede tampoco puede
acogerse al Reglamento. -/
theorem la_parte_que_no_excede_tampoco_se_ampara :
    AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 250000)]
        (ayudaEl 10 1 2026 (euros 100000)) = false ∧
      AyudaAdmisibleComoMinimis {} [ayudaEl 15 6 2024 (euros 250000)]
        (ayudaEl 10 1 2026 (euros 50000)) = true := by
  decide

/-- [Reglamento UE 2023/2831, art. 3.2] [Considerando 11] La ventana es móvil y continua: las mismas dos
ayudas no caben si la segunda cae dentro de los tres años que abre la primera, aunque quede en un ejercicio
posterior al tercero contado por años naturales, y sí caben si cae después del vencimiento. -/
theorem la_ventana_es_movil :
    RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 10 1 2027 (euros 150000)] = false ∧
      RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 20 6 2027 (euros 150000)] = true := by
  decide

/-- [Reglamento UE 2023/2831, art. 3.2] [Considerando 11] El período no se cierra con el año natural: el
que abre el 15/06/2024 alcanza el 15/06/2027 y el día siguiente ya queda fuera. -/
theorem el_periodo_movil_no_coincide_con_el_anio_natural :
    DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 10 1 2027) = true ∧
      DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 15 6 2027) = true ∧
      DentroDelPeriodoMovil {} (fecha 15 6 2024) (fecha 16 6 2027) = false := by
  decide

/-- [Reglamento UE 2023/2831, art. 3.2] La lectura del día del vencimiento cambia el resultado: dos ayudas
de 200.000 y 150.000 euros separadas exactamente tres años no caben si ese día cuenta y caben si no cuenta.
-/
theorem el_dia_del_vencimiento_decide_el_encaje :
    RespetaElUmbralDeMinimis {}
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 150000)] = false ∧
      RespetaElUmbralDeMinimis { elDiaDelAniversarioCuenta := false }
        [ayudaEl 15 6 2024 (euros 200000), ayudaEl 15 6 2027 (euros 150000)] = true := by
  decide

/-- [Reglamento UE 2023/2831, art. 2.2] Clases de relación por las que dos empresas forman una «única
empresa»: las de participación en el capital o en los derechos de voto, las de control del órgano de
administración, gestión o supervisión y las de influencia dominante.
Simplificación: el módulo no reproduce la enumeración cerrada del art. 2.2 —el Reglamento no está en
`fuentes/`— y trata el vínculo como un dato del grupo, de modo que la lista de clases no se usa para decidir
si existe unidad, sino solo para saber que existe.
Caso: dos sociedades del grupo con 100.000 y 50.000 euros acumulados y una tercera sin vínculo con 200.000:
la única empresa acumula 250.000 y la tercera no computa.
Fuente: Reglamento (UE) 2023/2831, art. 2.2 (https://eur-lex.europa.eu/eli/reg/2023/2831/oj). -/
inductive ClaseDeVinculo where
  /-- Relación de participación en el capital o en los derechos de voto. -/
  | participacion
  /-- Relación de control del órgano de administración, gestión o supervisión. -/
  | controlDelOrganoDeAdministracion
  /-- Relación de influencia dominante. -/
  | influenciaDominante
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 2.2] Empresa distinta del beneficiario que puede formar parte de la
misma única empresa. -/
structure EmpresaDelGrupo where
  /-- Ayudas *de minimis* acumuladas por esa empresa en el período móvil. -/
  importeAcumulado : Centimos := 0
  /-- Vínculo del art. 2.2 con el beneficiario, si existe. -/
  vinculo : Option ClaseDeVinculo := none
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 2.2] Acumulado de la «única empresa»: el del beneficiario más el de
todas las empresas unidas a él por alguno de los vínculos del art. 2.2. -/
def AcumuladoDeLaUnicaEmpresa (acumuladoDelBeneficiario : Centimos)
    (grupo : List EmpresaDelGrupo) : Centimos :=
  acumuladoDelBeneficiario
    + sumaCentimos ((grupo.filter (fun e => e.vinculo.isSome)).map EmpresaDelGrupo.importeAcumulado)

/-- [Reglamento UE 2023/2831, art. 3.2] Una ayuda nueva cabe en el umbral de la única empresa cuando el
acumulado del grupo más su importe no supera los 300.000 euros. -/
def CabeEnElUmbralDeLaUnicaEmpresa (acumuladoDelBeneficiario : Centimos)
    (grupo : List EmpresaDelGrupo) (nueva : Centimos) : Bool :=
  AcumuladoDeLaUnicaEmpresa acumuladoDelBeneficiario grupo + nueva ≤ umbralDeMinimis

/-- [Reglamento UE 2023/2831, art. 2.2] Grupo de prueba: dos empresas vinculadas, con 100.000 y 50.000
euros acumulados, y una tercera independiente con 200.000. -/
def grupoDePrueba : List EmpresaDelGrupo :=
  [{ importeAcumulado := euros 100000, vinculo := some .participacion },
   { importeAcumulado := euros 50000, vinculo := some .influenciaDominante },
   { importeAcumulado := euros 200000, vinculo := none }]

example : AcumuladoDeLaUnicaEmpresa (euros 100000) [] = euros 100000 := by decide
example : AcumuladoDeLaUnicaEmpresa (euros 100000) grupoDePrueba = euros 250000 := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 100000) grupoDePrueba (euros 50000) = true := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 100000) grupoDePrueba (euros 50001) = false := by decide
example : CabeEnElUmbralDeLaUnicaEmpresa (euros 100000) [] (euros 200000) = true := by decide

/-- [Reglamento UE 2023/2831, art. 2.2] La empresa independiente de 200.000 euros no computa: la única
empresa acumula 250.000 y no 450.000. -/
theorem la_empresa_independiente_no_computa :
    AcumuladoDeLaUnicaEmpresa (euros 100000) grupoDePrueba = euros 250000 := by decide

/-- [Reglamento UE 2023/2831, art. 2.2] [art. 3.2] Agrupar empresas como única empresa nunca amplía el
margen: el acumulado del grupo es al menos el del beneficiario solo. -/
theorem la_unica_empresa_nunca_amplia_el_margen (x : Centimos) (grupo : List EmpresaDelGrupo) :
    x ≤ AcumuladoDeLaUnicaEmpresa x grupo := by
  unfold AcumuladoDeLaUnicaEmpresa
  exact Nat.le_add_right x _

/-- [Reglamento UE 2023/2831, art. 2.2] [art. 3.2] Los 200.000 euros acumulados por el beneficiario y
100.000 nuevos caben en el umbral, pero no si además hay 50.000 en una empresa vinculada. -/
theorem el_vinculo_reduce_el_margen :
    CabeEnElUmbralDeLaUnicaEmpresa (euros 200000) [] (euros 100000) = true ∧
      CabeEnElUmbralDeLaUnicaEmpresa (euros 200000)
        [{ importeAcumulado := euros 50000, vinculo := some .participacion }]
        (euros 100000) = false := by
  decide

/-- [Reglamento UE 2023/2831, art. 1.1] Actividades y destinos a los que no se aplica el Reglamento. -/
inductive ActividadExcluida where
  /-- [Reglamento UE 2023/2831, art. 1.1.a] Producción primaria de productos agrícolas. -/
  | produccionPrimariaDeProductosAgricolas
  /-- [Reglamento UE 2023/2831, art. 1.1.b] Pesca y acuicultura. -/
  | pescaYAcuicultura
  /-- [Reglamento UE 2023/2831, art. 1.1.c] Ayudas a la exportación. -/
  | ayudaALaExportacion
  /-- [Reglamento UE 2023/2831, art. 1.1.d] Ayudas condicionadas a la utilización de productos
  nacionales en lugar de importados. -/
  | ayudaCondicionadaAUtilizarProductosNacionales
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 1.1] El Reglamento cubre la ayuda solo si no se destina a ninguna de
las actividades o finalidades excluidas. -/
def CubiertaPorElReglamento : Option ActividadExcluida → Bool
  | none => true
  | some _ => false

example : CubiertaPorElReglamento none = true := by decide
example : CubiertaPorElReglamento (some .pescaYAcuicultura) = false := by decide

/-- [Reglamento UE 2023/2831, art. 1.1] Cualquiera de las cuatro exclusiones deja la ayuda fuera del
Reglamento. -/
theorem art1_1_excluye_las_cuatro_actividades (a : ActividadExcluida) :
    CubiertaPorElReglamento (some a) = false := by
  cases a <;> rfl

/-- [Reglamento UE 2023/2831, art. 4.1] [art. 4.2] Ayuda expresada en equivalente bruto de subvención. -/
structure AyudaEnEquivalenteBruto where
  /-- Importe bruto concedido. -/
  importeBrutoConcedido : Centimos := 0
  /-- Deducciones fiscales o de otra índole aplicadas por el beneficiario. -/
  deduccionesAplicadasPorElBeneficiario : Centimos := 0
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 4.1] [art. 4.2] El importe que computa contra el umbral es el bruto
concedido: no se restan los impuestos ni otras cargas que el beneficiario haya podido deducirse. -/
def ImporteComputableContraElUmbral (a : AyudaEnEquivalenteBruto) : Centimos :=
  a.importeBrutoConcedido

example : ImporteComputableContraElUmbral
    { importeBrutoConcedido := euros 100000, deduccionesAplicadasPorElBeneficiario := euros 40000 } =
    euros 100000 := by decide

/-- [Reglamento UE 2023/2831, art. 4.1] Las deducciones fiscales del beneficiario no reducen el importe
computable: el umbral se mide en equivalente bruto de subvención. -/
theorem las_deducciones_no_reducen_el_importe_computable (a : AyudaEnEquivalenteBruto) :
    ImporteComputableContraElUmbral a = a.importeBrutoConcedido := rfl

/-- [Reglamento UE 2023/2831, art. 5.1] Datos de la acumulación con otras ayudas. -/
structure AcumulacionDeAyudas where
  /-- Ayudas *de minimis* acumuladas en el período móvil. -/
  ayudasDeMinimisAcumuladas : Centimos := 0
  /-- Otras ayudas de Estado para los mismos costes subvencionables. -/
  otrasAyudasParaLosMismosCostes : Centimos := 0
  /-- Coste subvencionable de la actividad. -/
  costeSubvencionable : Centimos := 0
  /-- Intensidad máxima de ayuda aplicable a esos costes, en puntos básicos. -/
  intensidadMaximaAplicable : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [Reglamento UE 2023/2831, art. 5.1] La acumulación es admisible cuando las ayudas *de minimis* no
superan por sí solas el umbral y el conjunto de las ayudas para los mismos costes subvencionables no
supera la intensidad máxima aplicable. -/
def CumpleLaAcumulacion (a : AcumulacionDeAyudas) : Bool :=
  a.ayudasDeMinimisAcumuladas ≤ umbralDeMinimis
    && a.ayudasDeMinimisAcumuladas + a.otrasAyudasParaLosMismosCostes
        ≤ aplicarPuntosBasicos a.costeSubvencionable a.intensidadMaximaAplicable

/-- [Reglamento UE 2023/2831, art. 5.1] Acumulación de prueba con coste de 200.000 euros al 100 por
ciento de intensidad. -/
def acumulacionAlCienPorCiento (minimis otras : Centimos) : AcumulacionDeAyudas :=
  { ayudasDeMinimisAcumuladas := minimis, otrasAyudasParaLosMismosCostes := otras,
    costeSubvencionable := euros 200000, intensidadMaximaAplicable := 10000 }

example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 50000)) = true := by decide
example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 150000)) = false := by
  decide
example : CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 300001) 0) = false := by decide

/-- [Reglamento UE 2023/2831, art. 5.1] Caber en el umbral *de minimis* no basta para la acumulación: con
100.000 euros *de minimis* y 150.000 de otra ayuda para los mismos costes de 200.000, se supera el 100
por ciento de intensidad. -/
theorem caber_en_minimis_no_basta_para_la_acumulacion :
    CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 50000)) = true ∧
      CumpleLaAcumulacion (acumulacionAlCienPorCiento (euros 100000) (euros 150000)) = false := by
  decide

/-- [Reglamento UE 2023/2831, art. 6.4] Plazo de conservación de los registros de las ayudas *de minimis*
concedidas: diez años desde la fecha de concesión. -/
def aniosDeConservacionDeLosRegistrosDeMinimis : Nat := 10

example : aniosDeConservacionDeLosRegistrosDeMinimis = 10 := by decide

/-- [Reglamento UE 2023/2831, art. 6.4] El plazo de conservación de registros *de minimis* es mayor que
el de prescripción del reintegro de la ley española ([LGS 39.1]). -/
theorem el_registro_de_minimis_se_conserva_mas_que_la_prescripcion_del_reintegro :
    plazoDePrescripcionDelReintegroEnAnios < aniosDeConservacionDeLosRegistrosDeMinimis := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] [LGS 19.3] Caber en el umbral *de minimis* no autoriza a superar
el coste de la actividad subvencionada: los dos límites se aplican acumulativamente. -/
theorem caber_en_minimis_no_levanta_el_limite_del_coste :
    CabeEnElUmbralDeLaUnicaEmpresa 0 [] (euros 100000) = true ∧
      RespetaElLimiteDelCoste { importe := euros 100000, costeDeLaActividad := euros 80000 } =
        false := by
  decide

/-- [Reglamento UE 2023/2831, art. 3.2] [LGS 19.3] Las dos reglas cuantitativas que el módulo formaliza son
distintas e independientes: 300.000 euros por única empresa y período móvil de tres años frente al coste
de la actividad subvencionada, que no tiene umbral fijo. -/
theorem los_dos_limites_son_distintos :
    umbralDeMinimis = euros 300000 ∧ periodoMovilDeMinimisEnAnios = 3 := by decide

end LeyEspanola.Subvenciones.LeyGeneralSubvenciones
