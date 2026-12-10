import LeyEspanola.Subvenciones.LeyGeneralSubvenciones

/-!
# Reglamento de la Ley General de Subvenciones (RD 887/2006)

Formaliza los preceptos con regla comprobable del **Real Decreto 887/2006, de 21 de julio, por el
que se aprueba el Reglamento de la Ley 38/2003, de 17 de noviembre, General de Subvenciones**
(RLGS), sobre el texto consolidado de `fuentes/es/BOE-A-2006-13371.md` (BOE-A-2006-13371,
consolidado a 30/06/2023). Donde el Reglamento remite a la Ley, el módulo importa
`LeyEspanola/Subvenciones/LeyGeneralSubvenciones.lean` y usa sus definiciones.

Se formaliza:
* las **garantías** del capítulo III del título preliminar: los supuestos en que las bases pueden
  exigirlas ([RLGS 43]), el régimen general y la exoneración por naturaleza, por importe inferior a
  3.000 euros y por el apartado 3 ([RLGS 42.1], [RLGS 42.2], [RLGS 42.3]), el plazo de cancelación
  de las garantías del procedimiento de selección de entidades colaboradoras ([RLGS 44]), el importe
  del pago a cuenta o anticipado con el recargo máximo del 20 por ciento ([RLGS 45], [RLGS 46]), la
  extensión a los intereses de demora ([RLGS 47]), las garantías de terceros con fianza solidaria y
  renuncia a la excusión ([RLGS 49]), la incautación y el apremio por la diferencia ([RLGS 51]), los
  plazos máximos de cancelación de tres y seis meses con su suspensión y el reembolso del coste de
  mantenimiento ([RLGS 52]), la garantía de las entidades colaboradoras ([RLGS 53.2], [RLGS 53.3]) y
  las formas, los efectos de la falta de constitución y los límites de las garantías de compromisos
  ([RLGS 54.1], [RLGS 54.4], [RLGS 54.5]);
* las **modalidades de justificación** del capítulo II del título II ([RLGS 69]): cuenta
  justificativa con aportación de justificantes de gasto ([RLGS 72], [RLGS 73]), con aportación de
  informe de auditor ([RLGS 74]), simplificada por debajo de 60.000 euros ([RLGS 75]) con la
  especialidad de las entidades públicas estatales ([RLGS 82]), acreditación por módulos
  ([RLGS 76], [RLGS 77], [RLGS 78], [RLGS 79]) y estados contables ([RLGS 80]);
* los **plazos de justificación**: la ampliación que no exceda de la mitad del plazo y que no
  perjudique a terceros ([RLGS 70.1]), el requerimiento improrrogable de quince días y la falta de
  justificación ([RLGS 70.3]), y la subsanación de defectos en diez días ([RLGS 71.2]);
* los **criterios de graduación del reintegro**: el cumplimiento de todos y cada uno de los
  objetivos con reintegro total o parcial según las bases ([RLGS 91.1]), la prohibición de compensar
  conceptos ([RLGS 91.2]), el reintegro proporcional del coste efectivo inferior al presupuestado
  ([RLGS 91.3], [RLGS 32.1]), el exceso de financiación ([RLGS 32.2], [RLGS 34]), el reintegro por
  incompatibilidad no renunciada ([RLGS 33.3]), los cuatro supuestos de justificación indebida y el
  reintegro gasto a gasto ([RLGS 92.2], [RLGS 92.3]) y la falta de medidas de difusión ([RLGS 31.3],
  [RLGS 93]);
* el **procedimiento de reintegro** ([RLGS 94] a [RLGS 101]): el contenido del acuerdo de inicio, el
  plazo de alegaciones de quince días y la interrupción de la prescripción ([RLGS 94]), el plazo de
  un mes para acordar el inicio tras el informe de la Intervención General y los efectos del
  transcurso ([RLGS 96]), el informe de reintegro en un mes ([RLGS 99]), la resolución sin informe
  cuando no hay alegaciones ([RLGS 98.1]), la opinión del órgano gestor cuando las hay ([RLGS 98.2])
  y el plazo máximo de doce meses con caducidad ([RLGS 101.1]);
* la pérdida del derecho al cobro por falta de justificación o por causa de reintegro ([RLGS 89.1]).

Simplificaciones:
* Los importes se llevan en céntimos (`Centimos := Nat`) y los porcentajes en puntos básicos
  (`PuntosBasicos := Nat`, 100 % = 10000), reutilizando `LeyEspanola.Subvenciones.Tipos`. Los
  porcentajes se truncan al céntimo inferior al aplicarse.
  Caso: un recargo de 2.000 puntos básicos sobre un anticipo de un millón de euros da exactamente
  200.000 euros, mientras que sobre 3 euros da 0,60 euros y el truncado deja 0 euros de recargo.
  Fuente: art. 46 y art. 42.2.b en `fuentes/es/BOE-A-2006-13371.md`; las unidades, en
  `LeyEspanola/Subvenciones/Tipos.lean`.
* Los plazos se miden en días o en meses enteros contados desde el hecho que los abre, sin calendario
  de días hábiles ni suspensión por festivos: el Reglamento fija los plazos pero no su cómputo, que
  remite a la Ley de régimen jurídico ([RLGS 70.2]).
  Caso: los quince días del requerimiento del art. 70.3 se cuentan aquí como quince días naturales,
  de modo que un requerimiento notificado el 1 de julio vence el 16 de julio y no el 22, que es lo
  que daría el cómputo de días hábiles de la Ley 39/2015.
  Fuente: art. 70.3 y art. 71.2 en `fuentes/es/BOE-A-2006-13371.md`; art. 30.2 de la Ley 39/2015,
  que declara hábiles los plazos señalados por días cuando la norma no dice otra cosa.
* Los criterios de graduación del reintegro que las bases reguladoras deben establecer
  ([LGS 17.3.n]) no se fijan en el módulo: el Reglamento se limita a remitirse a ellos
  ([RLGS 91.1]), de modo que el importe que resulta de aplicarlos entra como dato
  (`importeSegunLasBases`).
  Caso: con una subvención de 50.000 euros y unas bases que gradúan el incumplimiento en 30.000, el
  módulo reintegra 30.000; con otras bases que lo gradúan en 70.000, reintegra 50.000, porque el
  reintegro es total o parcial y no puede pasar del total percibido.
  Fuente: art. 91.1 del Reglamento y art. 17.3.n de la Ley 38/2003 en
  `fuentes/es/BOE-A-2003-20977.md`.
* El procedimiento de comprobación ([RLGS 84], [RLGS 85]) y el de control financiero no se modelan:
  son trámites sin cifra propia y su efecto sobre el reintegro ya está en el art. 92.2.
  Caso: que la comprobación formal del art. 84.2 se limite a la memoria, la relación de gastos y el
  detalle de otros ingresos no cambia el importe a reintegrar; lo cambia que aparezca un gasto de
  los del art. 92.2.
  Fuente: arts. 84 y 85 en `fuentes/es/BOE-A-2006-13371.md` y art. 92.2 del mismo texto.

Interpretaciones:
* El art. 70.2 remite las condiciones y el procedimiento de la ampliación al art. 49 de la Ley
  30/1992, derogada por la disposición derogatoria única de la Ley 39/2015. Se modela la regla
  material del art. 70.1 —mitad del plazo y ausencia de perjuicio a terceros— y se registra la
  remisión como dato, sin reproducir el procedimiento derogado.
  Caso: una ampliación concedida de oficio sin audiencia previa del beneficiario sigue respetando el
  art. 70.1 si no pasa de la mitad del plazo y no perjudica a terceros; la nulidad por el trámite
  omitido no la decide este módulo.
  Fuente: art. 70.2 en `fuentes/es/BOE-A-2006-13371.md` y disposición derogatoria única.2.a) de la
  Ley 39/2015, de 1 de octubre.
* El art. 52.2 fija dos plazos máximos de cancelación —tres meses desde el reintegro o la liquidación
  del anticipo y seis desde la entrada de la justificación— que pueden concurrir sobre la misma
  garantía. La lectura adoptada es que el acuerdo debe caber en ambos, es decir, rige el más breve;
  la otra lectura queda en `Criterios.prevaleceElPlazoMasBreveDeCancelacion`.
  Caso: anticipo justificado el 1 de febrero y reintegrado el 1 de abril; con la lectura adoptada la
  cancelación vence el 1 de julio y con la otra el 1 de agosto.
  Fuente: art. 52.1, art. 52.2 y art. 84 en `fuentes/es/BOE-A-2006-13371.md`.
* El art. 91.1 dice «reintegro total o parcial»; se lee que el importe no puede exceder de la
  subvención percibida, porque «parcial» lo acota por abajo y «total» por arriba.
  Caso: unas bases que gradúan el incumplimiento en 70.000 euros sobre una subvención de 50.000
  llevan a reintegrar 50.000 y no 70.000.
  Fuente: art. 91.1 en `fuentes/es/BOE-A-2006-13371.md` y art. 37.1 de la Ley 38/2003, que limita el
  reintegro a «las cantidades percibidas».
* El art. 91.3 abre el reintegro proporcional solo «en los casos previstos en el apartado 1 del
  artículo 32», es decir, cuando el importe de la subvención se calcula como porcentaje del coste
  final. Fuera de esos casos, con la aportación pública fijada como importe cierto del art. 32.2, la
  diferencia es de cuenta del beneficiario y solo se reintegra lo que rebase el coste total.
  Caso: subvención de 50.000 euros para un presupuesto de 100.000 ejecutado en 80.000: con la
  aportación calculada como porcentaje del coste final se reintegran 10.000, la quinta parte de la
  subvención; con la aportación fijada como importe cierto se reintegran 0, porque los 50.000 no
  rebasan los 80.000 ejecutados.
  Fuente: art. 91.3, art. 32.1 y art. 32.2 en `fuentes/es/BOE-A-2006-13371.md`.
* El art. 75.1 exige que el importe de la subvención sea «inferior a 60.000 euros». Se lee
  estrictamente: 60.000 euros no caben en la cuenta simplificada.
  Caso: una subvención de 60.000 euros exige cuenta justificativa ordinaria; una de 59.999,99 euros
  admite la simplificada si las bases lo prevén.
  Fuente: art. 75.1 en `fuentes/es/BOE-A-2006-13371.md`.
* El art. 42.2.b exime de garantía a los beneficiarios de subvenciones «inferiores a 3.000 euros»
  salvo los supuestos del apartado 3. Se lee que los 3.000 euros exactos no quedan exonerados y que
  el apartado 3 desplaza la exoneración por importe aunque las bases guarden silencio.
  Caso: una subvención de 2.500 euros a una sociedad domiciliada en el Reino Unido y sin
  establecimiento permanente en España exige garantía; la misma subvención a una sociedad española
  no la exige.
  Fuente: art. 42.2.b y art. 42.3 en `fuentes/es/BOE-A-2006-13371.md`.

Dudas:
* El art. 42.2 dice «salvo previsión expresa en contrario en las bases reguladoras» y la letra b)
  añade «salvo en los supuestos establecidos en el apartado 3». No aclara si esa segunda excepción
  alcanza también a las letras a), c) y d); el módulo la aplica solo a la letra b), que es donde
  está escrita, y por eso `ExoneradoPorSuNaturaleza` se calcula antes que el apartado 3.
  Caso: una fundación del sector público estatal con domicilio social en el extranjero queda
  exonerada por la letra a) y no por la letra b), de modo que el apartado 3 no la alcanza.
  Fuente: art. 42.2 y art. 42.3 en `fuentes/es/BOE-A-2006-13371.md`.
* El art. 72.2.d exceptúa la indicación de los criterios de reparto de los costes indirectos «en
  aquellos casos en que las bases reguladoras hayan previsto su compensación mediante un tanto
  alzado sin necesidad de justificación», y el art. 83.3 permite fijar una fracción de coste
  indirecto que no requiere justificación adicional. El módulo trata las dos reglas como una sola
  condición, pero el texto no dice si el tanto alzado del art. 72.2.d y la fracción del art. 83.3 son
  el mismo instrumento.
  Caso: unas bases que fijan una fracción del 10 por ciento de costes indirectos sin justificación
  adicional eximen de presentar los criterios de reparto; unas bases que solo fijan un tanto alzado
  por unidad de actividad, también.
  Fuente: art. 72.2.d y art. 83.3 en `fuentes/es/BOE-A-2006-13371.md`.

No formalizado:
- [RLGS 1] no formalizado: fija el objeto del reglamento y su sujeción a la Ley 38/2003.
- [RLGS 2] no formalizado: delimita el ámbito de aplicación sin regla con cifra.
- [RLGS 3] no formalizado: equipara las ayudas en especie a las subvenciones en dinero.
- [RLGS 4] no formalizado: remite a su normativa las subvenciones a intereses de operaciones de
  crédito.
- [RLGS 5] no formalizado: somete al reglamento las entregas de fundaciones y entes de derecho
  público que se rigen por el derecho privado.
- [RLGS 6] no formalizado: remite a la Ley las subvenciones de consorcios, mancomunidades y
  convenios.
- [RLGS 7] no formalizado: remite a la normativa comunitaria y a las normas de transposición las
  subvenciones financiadas con fondos de la Unión Europea.
- [RLGS 8] no formalizado: define la naturaleza y el objeto de la Junta Consultiva de Subvenciones.
- [RLGS 9] no formalizado: regula la composición y el funcionamiento de la Junta Consultiva; es una
  regla de organización.
- [RLGS 10] no formalizado: enuncia los principios directores de los planes estratégicos.
- [RLGS 11] no formalizado: delimita el ámbito de los planes estratégicos.
- [RLGS 12] no formalizado: enumera el contenido documental del plan estratégico.
- [RLGS 13] no formalizado: atribuye la competencia para aprobar los planes.
- [RLGS 14] no formalizado: regula el seguimiento de los planes estratégicos.
- [RLGS 15] no formalizado: fija los efectos del incumplimiento del plan; sin consecuencia
  ejecutable.
- [RLGS 16] no formalizado: remite a los arts. 107 y 108 del Tratado la comunicación a la Unión
  Europea.
- [RLGS 17] no formalizado: regula la delegación y la desconcentración de competencias.
- [RLGS 18] no formalizado: concreta la acreditación del cumplimiento de las obligaciones
  tributarias; es un trámite documental sin cifra propia.
- [RLGS 19] no formalizado: concreta la acreditación del cumplimiento con la Seguridad Social.
- [RLGS 20] no formalizado: concreta la acreditación de la residencia fiscal.
- [RLGS 21] no formalizado: concreta la acreditación de las obligaciones por reintegro.
- [RLGS 22] no formalizado: regula los certificados acreditativos y su vigencia.
- [RLGS 22bis] no formalizado: regula el informe de procedimientos acordados como medio de
  acreditación.
- [RLGS 23] no formalizado: fija los efectos de las certificaciones acreditativas.
- [RLGS 24] no formalizado: simplifica la acreditación mediante declaración responsable.
- [RLGS 25] no formalizado: concreta la acreditación del cumplimiento de obligaciones por reintegro.
- [RLGS 26] no formalizado: concreta la acreditación de las demás obligaciones del art. 13 de la Ley.
- [RLGS 27] no formalizado: regula la apreciación de la prohibición de obtener la condición de
  beneficiario.
- [RLGS 28] no formalizado: fija el alcance y la duración de la prohibición derivada de la resolución
  de contratos.
- [RLGS 29] no formalizado: regula los registros de solicitantes de subvenciones.
- [RLGS 30] no formalizado: remite la publicidad a la Base de Datos Nacional de Subvenciones.
- [RLGS 31.1] no formalizado en parte: se formaliza el efecto de reintegro y el requerimiento previo
  del apartado 3 ([RLGS 93]); el contenido de las medidas de difusión del apartado 2 es un mandato
  sin cifra.
- [RLGS 31.2] no formalizado: exige que las medidas de difusión se adecuen al objeto subvencionado en
  forma y duración, sin cifra ni consecuencia propia.
- [RLGS 31.4] no formalizado: declara la publicidad de la subvención independiente de la obligación
  de publicidad activa de la Ley 19/2013.
- [RLGS 32] no formalizado en parte: los apartados 1 y 2 son la base del reintegro proporcional
  ([RLGS 91.3]) y del exceso de financiación ([RLGS 34]); no se formaliza el cálculo del exceso de
  financiación pública cuando la aportación se fija como porcentaje del coste total.
- [RLGS 33.1] no formalizado: regula la comunicación de las subvenciones concurrentes; se formaliza
  el efecto de reintegro del apartado 3 ([RLGS 33.3]).
- [RLGS 33.2] no formalizado: ordena comunicar la nueva subvención a la entidad que otorgó la primera;
  es un deber de comunicación sin cifra.
- [RLGS 34] no formalizado en parte: se formaliza el reintegro del exceso y su reparto en proporción a
  lo concedido; no se formaliza el devengo de intereses, que ya está en la Ley.
- [RLGS 35] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019; el texto consolidado lo publica dentro de «Artículos 35 a 41 (Derogados)».
- [RLGS 36] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 37] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 38] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 39] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 40] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 41] no formalizado: derogado por la disposición derogatoria única.2.a) del Real Decreto
  130/2019.
- [RLGS 42.1] no formalizado en parte: se formaliza que las bases pueden imponer la garantía y que esa
  previsión expresa vence la exoneración; la forma concreta de la garantía se remite a la sección.
- [RLGS 48] no formalizado: remite las modalidades de constitución al Reglamento de la Caja General
  de Depósitos.
- [RLGS 50] no formalizado: atribuye el lugar de constitución a la Caja General de Depósitos y a las
  misiones diplomáticas; es una regla de organización.
- [RLGS 51.2] no formalizado: atribuye a la Caja General de Depósitos la ejecución material de la
  garantía.
- [RLGS 52.4] no formalizado en parte: se formaliza el derecho al reembolso del coste de mantenimiento
  cuando la garantía se prolonga por causas no imputables al interesado; el importe se acredita.
- [RLGS 53.1] no formalizado: remite al convenio o al contrato los medios de constitución y el
  procedimiento de cancelación de las garantías de las entidades colaboradoras.
- [RLGS 53.4] no formalizado: reenvía al art. 52.4 el efecto de la demora en cancelar y declara
  suspendido el plazo mientras se requiere para completar la justificación.
- [RLGS 53.5] no formalizado: sus dos límites se formalizan en `GarantiaMantenible` ([RLGS 54.5]),
  porque el art. 54.5 los repite con el mismo texto.
- [RLGS 54.2] no formalizado: enumera los momentos en que pueden exigirse las garantías de
  compromisos; es una regla de trámite.
- [RLGS 54.3] no formalizado: remite a las bases la forma de constitución, extensión, acreditación,
  cancelación y ejecución de las garantías de compromisos.
- [RLGS 70.2] no formalizado: remite el procedimiento de la ampliación al art. 49 de la Ley 30/1992,
  derogada; se registra la remisión sin reproducir el trámite.
- [RLGS 71.1] no formalizado: remite a las bases la estructura y el alcance de la justificación.
- [RLGS 74.4] no formalizado: impone al beneficiario poner los libros a disposición del auditor; es
  un deber de colaboración sin cifra.
- [RLGS 74.5] no formalizado: remite a las bases el contenido de la memoria económica abreviada.
- [RLGS 76.2] no formalizado: permite concretar los módulos e informes en cada convocatoria.
- [RLGS 80.2] no formalizado: permite pedir un informe complementario del auditor; es un contenido
  documental.
- [RLGS 81] no formalizado: permite la justificación telemática si las bases la admiten; es una regla
  de medios.
- [RLGS 82.2] no formalizado: regula la revisión por el control financiero permanente de una muestra
  de cuentas justificativas.
- [RLGS 82.3] no formalizado: ordena emitir informes separados cuando falta concordancia entre la
  cuenta y los registros; es una regla de trámite.
- [RLGS 83.1] no formalizado: considera pagado el gasto con la cesión del derecho de cobro o la
  entrega de un efecto mercantil garantizado.
- [RLGS 84] no formalizado: regula el método y el alcance de la comprobación de la justificación.
- [RLGS 85] no formalizado: ordena elaborar un plan anual de actuación para comprobar la realización
  de la actividad.
- [RLGS 86] no formalizado: permite aceptar la justificación con alteraciones no esenciales de las
  condiciones, sin daño a terceros.
- [RLGS 87] no formalizado: regula la designación del perito tercero de la tasación pericial
  contradictoria; su regla cuantitativa ya está en la Ley ([LGS 33.4]).
- [RLGS 88] no formalizado: regula la forma del pago y la certificación del órgano de seguimiento.
- [RLGS 89.2] no formalizado: remite el procedimiento de declaración de la pérdida del derecho al
  cobro al art. 42 de la Ley.
- [RLGS 90] no formalizado: regula la devolución a iniciativa del perceptor y el interés de demora
  aplicable.
- [RLGS 95] no formalizado: permite extinguir las deudas de las fundaciones y organismos del sector
  público estatal por deducción en libramientos o compensación; es una regla de gestión de tesorería.
- [RLGS 97] no formalizado: regula el trámite de alegaciones tras el informe de control financiero y
  los hechos que no se admiten después.
- [RLGS 100.2] no formalizado: remite la discrepancia del órgano gestor con el informe de reintegro
  al art. 155 de la Ley 47/2003.
- [RLGS 101.2] no formalizado: ordena dar traslado de la resolución a la Intervención General; es un
  trámite de comunicación.
- [RLGS 101.3] no formalizado: permite al órgano controlador requerir información sobre el estado de
  los expedientes.
- [RLGS 102] no formalizado: remite el procedimiento sancionador a la Ley y a la Ley 30/1992.
- [RLGS 103] no formalizado: regula la tramitación del procedimiento sancionador a propuesta de la
  Intervención General.
- [RLGS DA1] no formalizado: somete los convenios de financiación con sociedades mercantiles y
  fundaciones del sector público estatal a la Ley 38/2003.
- [RLGS DA2] no formalizado: remite los créditos concedidos sin interés o con interés inferior al de
  mercado a su normativa específica.
- [RLGS DA3] no formalizado: regula los pagos de subvenciones financiadas con fondos europeos
  agrícolas.
- [RLGS DA4] no formalizado: ordena comunicar a la Base de Datos Nacional de Subvenciones otras
  ayudas comunitarias.
- [RLGS DA5] no formalizado: ordena comunicar a la Base de Datos Nacional de Subvenciones otras
  ayudas nacionales.
- [RLGS DA6] no formalizado: crea el registro de auditores en la Junta Consultiva de Subvenciones.
- [RLGS DA7] no formalizado: regula el control de los Fondos Europeos.
- [RLGS DA8] no formalizado: regula los controles de la Agencia Estatal de Administración Tributaria
  sobre ayudas de la Unión Europea.
- [RLGS DA9] no formalizado: remite la justificación de las subvenciones de la Administración General
  del Estado a comunidades autónomas y entidades locales a sus reglas de control.
- [RLGS DA10] no formalizado: fija el régimen especial de las subvenciones a formaciones políticas.
- [RLGS DA11] no formalizado: atribuye el control financiero de las subvenciones de la Seguridad
  Social a su Intervención General.
- [RLGS DA12] no formalizado: fija el régimen de garantías en las subvenciones de investigación,
  desarrollo e innovación tecnológica.
- [RLGS DA13] no formalizado: regula la designación de asesores o peritos para verificar la
  inversión.
- [RLGS DT1] no formalizado: ordena la adaptación de los planes estratégicos.
- [RLGS DT2] no formalizado: exonera transitoriamente de certificación el cumplimiento de las
  obligaciones tributarias y con la Seguridad Social.
- [RLGS DT3] no formalizado: fija la aplicación del régimen de la Base de Datos Nacional de
  Subvenciones en la Administración del Estado.
- [RLGS DT4] no formalizado: fija la aplicación de ese régimen en las comunidades autónomas.
- [RLGS DT5] no formalizado: fija la aplicación de ese régimen en las entidades locales.
- [RLGS DF1] no formalizado: declara qué preceptos tienen carácter básico.
- [RLGS DF2] no formalizado: habilita el desarrollo normativo del reglamento.
- [RD DD] no formalizado: deroga el Real Decreto 2225/1993 y otras normas de igual o inferior rango.
- [RD DF] no formalizado: fija la entrada en vigor del Real Decreto el día siguiente al de su
  publicación.
-/

namespace LeyEspanola.Subvenciones.ReglamentoSubvenciones

open LeyEspanola.Subvenciones

/-! ## Remisiones a la Ley General de Subvenciones -/

/-- [LGS 37.1] Causa de reintegro del art. 37.1 de la Ley, tal como la formaliza
`LeyEspanola/Subvenciones/LeyGeneralSubvenciones.lean`. -/
abbrev CausaDeReintegro := LeyEspanola.Subvenciones.LeyGeneralSubvenciones.CausaDeReintegro

/-- [LGS 39] Cómputo de la prescripción del reintegro del art. 39 de la Ley, formalizado en
`LeyEspanola/Subvenciones/LeyGeneralSubvenciones.lean`. -/
abbrev ComputoDeLaPrescripcion :=
  LeyEspanola.Subvenciones.LeyGeneralSubvenciones.ComputoDeLaPrescripcion

/-- [LGS 42.4] Plazo máximo para resolver y notificar el procedimiento de reintegro: doce meses desde
el acuerdo de iniciación. -/
abbrev plazoMaximoDelProcedimientoDeReintegroEnMeses : Nat :=
  LeyEspanola.Subvenciones.LeyGeneralSubvenciones.plazoMaximoDelProcedimientoDeReintegroEnMeses

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [RLGS 70.1] «Una ampliación del plazo ... que no exceda de la mitad de mismo»: cuando el plazo
  tiene un número impar de días, la mitad no es entera. ¿Se concede el día que resulta de redondear
  al alza (`true`) o solo los días que quedan por debajo de la mitad (`false`, lectura adoptada,
  porque es la única que en ningún caso excede)?
  Caso: con un plazo de justificación de 5 días, la lectura al alza permite 3 días de ampliación y la
  adoptada, 2.
  Fuente: art. 70.1 en `fuentes/es/BOE-A-2006-13371.md`; art. 32.1 de la Ley 39/2015, que impone la
  misma regla de ampliación limitada a la mitad con el mismo silencio sobre el redondeo. -/
  laMitadDelPlazoSeRedondeaAlAlza : Bool := false
  /-- [RLGS 52.2] Los dos plazos máximos de cancelación de la garantía —tres meses desde el reintegro
  o la liquidación del anticipo y seis desde que tuvo entrada la justificación— pueden concurrir
  sobre la misma garantía. ¿Rige el más breve, porque el acuerdo debe caber en ambos (`true`, lectura
  adoptada), o el de seis meses, leído como plazo general una vez presentada la justificación
  (`false`)?
  Caso: anticipo justificado el 1 de febrero y reintegrado el 1 de abril: con la lectura adoptada la
  cancelación vence el 1 de julio y con la otra, el 1 de agosto.
  Fuente: art. 52.1 y art. 52.2 en `fuentes/es/BOE-A-2006-13371.md`. -/
  prevaleceElPlazoMasBreveDeCancelacion : Bool := true

/-! ## Garantías: exoneración y régimen general (arts. 42 a 54) -/

/-- [RLGS 42.2.b] Importe por debajo del cual el beneficiario queda exonerado de constituir garantía:
3.000 euros. -/
def umbralDeExoneracionDeGarantia : Centimos := euros 3000

/-- [RLGS 42.2] Clases de beneficiario que el apartado 2 exonera por su naturaleza. -/
inductive ClaseDeBeneficiario where
  /-- [RLGS 42.2.a] Las Administraciones Públicas, sus organismos vinculados o dependientes, las
  sociedades mercantiles estatales y las fundaciones del sector público estatal, y sus análogas de
  las comunidades autónomas y de las entidades locales. -/
  | administracionesPublicasYEquivalentes
  /-- [RLGS 42.2.c] Las entidades que por ley estén exentas de presentar cauciones, fianzas o
  depósitos ante las Administraciones Públicas o sus organismos y entidades. -/
  | entidadExentaPorLeyDeCauciones
  /-- [RLGS 42.2.d] Las entidades no lucrativas, y sus federaciones, confederaciones o agrupaciones,
  que desarrollen proyectos o programas de acción social y cooperación internacional. -/
  | entidadNoLucrativaDeAccionSocial
  /-- Cualquier otro beneficiario: solo se exonera por el importe del art. 42.2.b. -/
  | otroBeneficiario
  deriving Repr, DecidableEq

/-- [RLGS 42] Datos de la exigencia de garantía a un beneficiario. -/
structure ExigenciaDeGarantia where
  /-- [RLGS 42.1] Que las bases reguladoras impongan la garantía. -/
  lasBasesImponenGarantia : Bool := false
  /-- [RLGS 42.2] Clase del beneficiario. -/
  clase : ClaseDeBeneficiario := .otroBeneficiario
  /-- [RLGS 42.2.b] Importe de la subvención concedida. -/
  importe : Centimos := 0
  /-- [RLGS 42.3] Que el domicilio esté radicado fuera del territorio nacional. -/
  domicilioFueraDelTerritorioNacional : Bool := false
  /-- [RLGS 42.3] Que carezca de establecimiento permanente en el territorio nacional. -/
  sinEstablecimientoPermanente : Bool := false
  /-- [RLGS 42.3] Que tenga el carácter de órgano consultivo de la Administración española. -/
  esOrganoConsultivo : Bool := false
  /-- [RLGS 42.3] Que las bases excluyan la obligación de garantizar de ese apartado. -/
  lasBasesExcluyenLaGarantiaDelApartado3 : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 42.3] Beneficiario sujeto al apartado 3: domicilio fuera del territorio nacional, sin
establecimiento permanente en él y sin el carácter de órgano consultivo; obligado a garantizar salvo
que las bases establezcan lo contrario. -/
def EsSujetoDelApartado3 (e : ExigenciaDeGarantia) : Bool :=
  e.domicilioFueraDelTerritorioNacional && e.sinEstablecimientoPermanente
    && !e.esOrganoConsultivo && !e.lasBasesExcluyenLaGarantiaDelApartado3

/-- [RLGS 42.2] Exoneración que no depende del importe: la que las letras a), c) y d) conceden por la
naturaleza del beneficiario. -/
def ExoneradoPorSuNaturaleza (e : ExigenciaDeGarantia) : Bool :=
  match e.clase with
  | .administracionesPublicasYEquivalentes => true
  | .entidadExentaPorLeyDeCauciones => true
  | .entidadNoLucrativaDeAccionSocial => true
  | .otroBeneficiario => false

/-- [RLGS 42.1] [RLGS 42.2] [RLGS 42.3] Queda exonerado de constituir garantía el beneficiario al que
las bases no se la imponen expresamente y que, o bien pertenece a una clase exonerada por su
naturaleza (letras a, c y d del apartado 2), o bien percibe menos de 3.000 euros (letra b) sin ser
sujeto del apartado 3: la excepción de ese apartado está escrita dentro de la letra b) y solo la
desplaza a ella. -/
def ExoneradoDeGarantia (e : ExigenciaDeGarantia) : Bool :=
  !e.lasBasesImponenGarantia
    && (ExoneradoPorSuNaturaleza e
      || (!EsSujetoDelApartado3 e && e.importe < umbralDeExoneracionDeGarantia))

example : ExoneradoDeGarantia {} = true := by decide
example : ExoneradoDeGarantia { importe := euros 2999 } = true := by decide
example : ExoneradoDeGarantia { importe := euros 3000 } = false := by decide
example : ExoneradoDeGarantia { clase := .entidadNoLucrativaDeAccionSocial, importe := euros 900000 } =
  true := by decide
example : ExoneradoDeGarantia { importe := euros 2000, lasBasesImponenGarantia := true } = false := by
  decide
example : ExoneradoDeGarantia
    { importe := euros 2000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true } = false := by decide
example : ExoneradoDeGarantia
    { importe := euros 2000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true, esOrganoConsultivo := true } = true := by decide
example : ExoneradoDeGarantia
    { importe := euros 2000, domicilioFueraDelTerritorioNacional := true,
      sinEstablecimientoPermanente := true,
      lasBasesExcluyenLaGarantiaDelApartado3 := true } = true := by decide
example : ExoneradoDeGarantia
    { clase := .administracionesPublicasYEquivalentes, importe := euros 1000,
      domicilioFueraDelTerritorioNacional := true, sinEstablecimientoPermanente := true } = true := by
  decide

/-- [RLGS 42.2.b] Los 3.000 euros exactos no quedan exonerados: el precepto exige un importe
«inferior». -/
theorem tres_mil_euros_exactos_no_se_exoneran :
    ExoneradoDeGarantia { importe := euros 3000 } = false := by decide

/-- [RLGS 42.2.b] 2.999,99 euros sí quedan exonerados: la frontera es la igualdad. -/
theorem dos_mil_novecientos_noventa_y_nueve_euros_y_noventa_y_nueve_centimos_se_exoneran :
    ExoneradoDeGarantia { importe := 299999 } = true := by decide

/-- [RLGS 42.1] Si las bases imponen la garantía, no hay exoneración: la previsión expresa en
contrario vence a la regla general. -/
theorem las_bases_pueden_imponer_la_garantia_a_cualquiera (e : ExigenciaDeGarantia)
    (h : e.lasBasesImponenGarantia = true) : ExoneradoDeGarantia e = false := by
  unfold ExoneradoDeGarantia
  simp [h]

/-- [RLGS 42.3] [RLGS 42.2.b] El beneficiario domiciliado fuera del territorio nacional y sin
establecimiento permanente garantiza aunque la subvención no llegue a 3.000 euros: la excepción del
apartado 3 desplaza a la letra b) del apartado 2. -/
theorem el_domiciliado_fuera_garantiza_aunque_cobre_menos_de_tres_mil (e : ExigenciaDeGarantia)
    (h : EsSujetoDelApartado3 e = true) (hb : e.lasBasesImponenGarantia = false)
    (hn : ExoneradoPorSuNaturaleza e = false) : ExoneradoDeGarantia e = false := by
  unfold ExoneradoDeGarantia
  simp [h, hb, hn]

/-- [RLGS 42.2.a] La Administración no se exonera por el importe sino por su naturaleza: cualquier
cantidad la deja fuera de la garantía. -/
theorem la_administracion_no_garantiza_por_razon_del_importe (i : Centimos) :
    ExoneradoDeGarantia { clase := .administracionesPublicasYEquivalentes, importe := i } = true := by
  unfold ExoneradoDeGarantia ExoneradoPorSuNaturaleza EsSujetoDelApartado3
  simp

/-- [RLGS 42.2.c] [RLGS 42.2.d] Las entidades exentas de cauciones por ley y las no lucrativas de
acción social se comportan como la Administración: el importe no las alcanza. -/
theorem la_entidad_exenta_y_la_no_lucrativa_tampoco_garantizan :
    ExoneradoDeGarantia { clase := .entidadExentaPorLeyDeCauciones, importe := euros 500000 } = true ∧
      ExoneradoDeGarantia { clase := .entidadNoLucrativaDeAccionSocial, importe := euros 500000 } =
        true := by decide

/-- [RLGS 42.3] El órgano consultivo de la Administración española no es sujeto del apartado 3, de
modo que vuelve a la exoneración por importe. -/
theorem el_organo_consultivo_no_es_sujeto_del_apartado3 (e : ExigenciaDeGarantia)
    (hd : e.domicilioFueraDelTerritorioNacional = true)
    (hs : e.sinEstablecimientoPermanente = true) (ho : e.esOrganoConsultivo = true) :
    EsSujetoDelApartado3 e = false := by
  unfold EsSujetoDelApartado3
  simp [hd, hs, ho]

/-! ## Supuestos y plazos de las garantías (arts. 43, 44, 47 y 51) -/

/-- [RLGS 43] Supuestos en los que las bases reguladoras pueden exigir garantías. -/
inductive SupuestoDeGarantia where
  /-- [RLGS 43.1] En los procedimientos de selección de entidades colaboradoras. -/
  | seleccionDeEntidadesColaboradoras
  /-- [RLGS 43.2] Cuando se prevea la posibilidad de realizar pagos a cuenta o anticipados. -/
  | pagosACuentaOAnticipados
  /-- [RLGS 43.3] Cuando se considere necesario para asegurar el cumplimiento de los compromisos
  asumidos por beneficiarios y entidades colaboradoras. -/
  | aseguramientoDeLosCompromisos
  deriving Repr, DecidableEq

/-- [RLGS 43] Los tres supuestos del precepto, que son los únicos en que cabe exigir garantía. -/
def supuestosDeGarantia : List SupuestoDeGarantia :=
  [.seleccionDeEntidadesColaboradoras, .pagosACuentaOAnticipados, .aseguramientoDeLosCompromisos]

/-- [RLGS 43] Cabe exigir garantía en un supuesto cuando está entre los tres del precepto. -/
def CabeExigirGarantia (s : SupuestoDeGarantia) : Bool :=
  match s with
  | .seleccionDeEntidadesColaboradoras => true
  | .pagosACuentaOAnticipados => true
  | .aseguramientoDeLosCompromisos => true

example : CabeExigirGarantia .pagosACuentaOAnticipados = true := by decide
example : supuestosDeGarantia.length = 3 := by decide

/-- [RLGS 43] El precepto admite tres supuestos, ni uno más. -/
theorem art43_admite_tres_supuestos : supuestosDeGarantia.length = 3 := by decide

/-- [RLGS 43] Los tres supuestos del precepto admiten garantía: el régimen de garantías no nace de
una cifra, sino de la previsión de las bases en cualquiera de ellos. -/
theorem los_tres_supuestos_admiten_garantia :
    CabeExigirGarantia .seleccionDeEntidadesColaboradoras = true
      ∧ CabeExigirGarantia .pagosACuentaOAnticipados = true
      ∧ CabeExigirGarantia .aseguramientoDeLosCompromisos = true := by decide

/-- [RLGS 44] Plazo para cancelar la garantía provisional del procedimiento de selección de entidades
colaboradoras: quince días desde la finalización del procedimiento. -/
def diasParaCancelarLaGarantiaDeSeleccion : Nat := 15

/-- [RLGS 44] Datos de la cancelación de la garantía de selección. -/
structure CancelacionDeLaGarantiaDeSeleccion where
  /-- Días transcurridos desde la finalización del procedimiento de selección. -/
  diasDesdeLaFinalizacion : Nat := 0
  /-- [RLGS 44] Que la garantía corresponda a la entidad seleccionada y se retenga hasta formalizar la
  colaboración. -/
  seRetieneHastaFormalizarLaColaboracion : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 44] La autoridad debe acordar la cancelación dentro de los quince días siguientes a la
finalización del procedimiento, salvo que retenga la garantía de la entidad seleccionada. -/
def ProcedeLaCancelacionDeLaGarantiaDeSeleccion (c : CancelacionDeLaGarantiaDeSeleccion) : Bool :=
  !c.seRetieneHastaFormalizarLaColaboracion
    && diasParaCancelarLaGarantiaDeSeleccion ≤ c.diasDesdeLaFinalizacion

example : ProcedeLaCancelacionDeLaGarantiaDeSeleccion { diasDesdeLaFinalizacion := 15 } = true := by
  decide
example : ProcedeLaCancelacionDeLaGarantiaDeSeleccion { diasDesdeLaFinalizacion := 14 } = false := by
  decide
example : ProcedeLaCancelacionDeLaGarantiaDeSeleccion
    { diasDesdeLaFinalizacion := 15, seRetieneHastaFormalizarLaColaboracion := true } = false := by
  decide

/-- [RLGS 44] A los quince días del fin del procedimiento la garantía provisional debe estar
cancelada. -/
theorem la_garantia_de_seleccion_se_cancela_a_los_quince_dias :
    ProcedeLaCancelacionDeLaGarantiaDeSeleccion { diasDesdeLaFinalizacion := 15 } = true := by decide

/-- [RLGS 44] La garantía de la entidad seleccionada no se cancela aunque venza el plazo: se retiene
hasta formalizar la colaboración. -/
theorem la_garantia_de_la_entidad_seleccionada_no_se_cancela (c : CancelacionDeLaGarantiaDeSeleccion)
    (h : c.seRetieneHastaFormalizarLaColaboracion = true) :
    ProcedeLaCancelacionDeLaGarantiaDeSeleccion c = false := by
  unfold ProcedeLaCancelacionDeLaGarantiaDeSeleccion
  simp [h]

/-- [RLGS 47] La garantía responde de las cantidades abonadas a cuenta o anticipadas y de los
intereses de demora. -/
def RespondeDeLosInteresesDeDemora : Bool := true

/-- [RLGS 47] Responsabilidad cubierta por la garantía: la cantidad anticipada más los intereses de
demora. -/
def responsabilidadCubiertaPorLaGarantia (cantidadAnticipada interesesDeDemora : Centimos) : Centimos :=
  cantidadAnticipada + interesesDeDemora

example : responsabilidadCubiertaPorLaGarantia (euros 10000) (euros 250) = euros 10250 := by decide
example : RespondeDeLosInteresesDeDemora = true := by decide

/-- [RLGS 47] La garantía de un anticipo de 10.000 euros responde de 10.000 más 250 de intereses de
demora: 10.250 y no 10.000. -/
theorem la_garantia_cubre_los_intereses_de_demora :
    responsabilidadCubiertaPorLaGarantia (euros 10000) (euros 250) = euros 10250 := by decide

/-- [RLGS 51.1] La incautación se solicita una vez acordado el reintegro y transcurrido el plazo del
ingreso en periodo voluntario. -/
def SeSolicitaLaIncautacion (reintegroAcordado periodoVoluntarioTranscurrido : Bool) : Bool :=
  reintegroAcordado && periodoVoluntarioTranscurrido

/-- [RLGS 51.3] Cuando la garantía no basta para satisfacer la responsabilidad, la diferencia se cobra
por el procedimiento de apremio. -/
def SeCobraLaDiferenciaPorApremio (garantia responsabilidad : Centimos) : Bool :=
  garantia < responsabilidad

example : SeSolicitaLaIncautacion true true = true := by decide
example : SeSolicitaLaIncautacion true false = false := by decide
example : SeCobraLaDiferenciaPorApremio (euros 8000) (euros 10000) = true := by decide
example : SeCobraLaDiferenciaPorApremio (euros 10000) (euros 10000) = false := by decide

/-- [RLGS 51.1] Sin el transcurso del periodo voluntario no se incauta la garantía. -/
theorem sin_periodo_voluntario_no_se_incauta (r : Bool) :
    SeSolicitaLaIncautacion r false = false := by cases r <;> decide

/-- [RLGS 51.3] Una garantía de 8.000 euros que responde de 10.000 deja 2.000 a cobrar por apremio;
otra de 10.000 no deja diferencia. -/
theorem la_garantia_insuficiente_deja_diferencia :
    SeCobraLaDiferenciaPorApremio (euros 8000) (euros 10000) = true
      ∧ SeCobraLaDiferenciaPorApremio (euros 10000) (euros 10000) = false := by decide

/-! ## Importe de las garantías de pagos a cuenta o anticipados (arts. 45 y 46) -/

/-- [RLGS 46] Porcentaje máximo en que la garantía puede exceder del pago a cuenta o anticipado: 20 por
ciento. -/
def porcentajeMaximoDeLaGarantia : PuntosBasicos := 2000

/-- [RLGS 45] [RLGS 46] Datos de la garantía de un pago a cuenta o anticipado. -/
structure GarantiaDePagoAnticipado where
  /-- Cantidad del pago a cuenta o anticipado. -/
  cantidad : Centimos := 0
  /-- [RLGS 46] Porcentaje de recargo que fijan las bases, en puntos básicos. -/
  porcentajeDeRecargo : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [RLGS 46] El porcentaje de recargo no puede superar el 20 por ciento de la cantidad. -/
def RecargoAdmisible (g : GarantiaDePagoAnticipado) : Bool :=
  g.porcentajeDeRecargo ≤ porcentajeMaximoDeLaGarantia

/-- [RLGS 46] Importe de la garantía: la cantidad del pago a cuenta o anticipado más el recargo. -/
def importeDeLaGarantia (g : GarantiaDePagoAnticipado) : Centimos :=
  g.cantidad + aplicarPuntosBasicos g.cantidad g.porcentajeDeRecargo

/-- [RLGS 46] Importe máximo admisible de la garantía: la cantidad más el 20 por ciento. -/
def importeMaximoDeLaGarantia (g : GarantiaDePagoAnticipado) : Centimos :=
  g.cantidad + aplicarPuntosBasicos g.cantidad porcentajeMaximoDeLaGarantia

example : RecargoAdmisible { porcentajeDeRecargo := 2000 } = true := by decide
example : RecargoAdmisible { porcentajeDeRecargo := 2001 } = false := by decide
example : importeDeLaGarantia { cantidad := euros 10000 } = euros 10000 := by decide
example : importeDeLaGarantia { cantidad := euros 10000, porcentajeDeRecargo := 2000 } = euros 12000 := by
  decide
example : importeMaximoDeLaGarantia { cantidad := euros 10000 } = euros 12000 := by decide

/-- [RLGS 46] El recargo del 20 por ciento cabe y el del 20,01 por ciento no. -/
theorem el_tope_del_recargo_es_el_veinte_por_ciento :
    RecargoAdmisible { porcentajeDeRecargo := 2000 } = true
      ∧ RecargoAdmisible { porcentajeDeRecargo := 2001 } = false := by decide

/-- [RLGS 46] Con un anticipo de un millón de euros y el recargo máximo, la garantía es de 1.200.000
euros. -/
theorem la_garantia_del_anticipo_de_un_millon_con_el_recargo_maximo :
    importeDeLaGarantia
        { cantidad := euros 1000000, porcentajeDeRecargo := porcentajeMaximoDeLaGarantia } =
      euros 1200000 := by decide

/-- [RLGS 46] Sin recargo, la garantía es exactamente la cantidad anticipada. -/
theorem sin_recargo_la_garantia_es_la_cantidad (g : GarantiaDePagoAnticipado)
    (h : g.porcentajeDeRecargo = 0) : importeDeLaGarantia g = g.cantidad := by
  unfold importeDeLaGarantia
  rw [h]
  simp [aplicarPuntosBasicos]

/-- [RLGS 46] La garantía nunca es inferior a la cantidad anticipada, sea cual sea el recargo. -/
theorem la_garantia_cubre_la_cantidad_anticipada (g : GarantiaDePagoAnticipado) :
    g.cantidad ≤ importeDeLaGarantia g := by
  unfold importeDeLaGarantia
  exact Nat.le_add_right g.cantidad _

/-! ## Garantías prestadas por terceros (art. 49) -/

/-- [RLGS 49.1] Solo son admisibles las garantías de terceros si el fiador se obliga con carácter
solidario y renuncia expresamente al derecho de excusión. -/
def GarantiaDeTerceroAdmisible (fianzaSolidaria renunciaAlDerechoDeExcusion : Bool) : Bool :=
  fianzaSolidaria && renunciaAlDerechoDeExcusion

example : GarantiaDeTerceroAdmisible true true = true := by decide
example : GarantiaDeTerceroAdmisible true false = false := by decide
example : GarantiaDeTerceroAdmisible false true = false := by decide

/-- [RLGS 49.1] Una fianza solidaria sin renuncia a la excusión no es admisible: el fiador podría
obligar al acreedor a dirigirse primero contra el beneficiario. -/
theorem sin_renuncia_a_la_excusion_no_hay_garantia (s : Bool) :
    GarantiaDeTerceroAdmisible s false = false := by cases s <;> decide

/-- [RLGS 49.1] La admisibilidad exige las dos condiciones a la vez. -/
theorem la_garantia_del_tercero_exige_las_dos_condiciones :
    GarantiaDeTerceroAdmisible true true = true
      ∧ GarantiaDeTerceroAdmisible false true = false := by decide

/-! ## Cancelación de las garantías (art. 52) -/

/-- [RLGS 52.2.a] Plazo máximo para cancelar la garantía desde el reintegro o la liquidación del
anticipo: tres meses. -/
def mesesParaCancelarTrasElReintegro : Nat := 3

/-- [RLGS 52.2.b] Plazo máximo para cancelar la garantía desde que tuvo entrada la justificación: seis
meses. -/
def mesesParaCancelarDesdeLaJustificacion : Nat := 6

/-- [RLGS 52] Datos de la cancelación de una garantía de pago anticipado. -/
structure CancelacionDeLaGarantia where
  /-- [RLGS 52.1.a] [RLGS 52.2.a] Que se haya reintegrado o liquidado el anticipo. -/
  reintegradoElAnticipo : Bool := false
  /-- [RLGS 52.1.b] [RLGS 52.2.b] Que haya entrada la justificación y la Administración no se haya
  pronunciado sobre su adecuación o haya iniciado procedimiento de reintegro. -/
  justificacionSinPronunciamiento : Bool := false
  /-- Meses transcurridos desde el hecho que abre el plazo. -/
  mesesTranscurridos : Nat := 0
  /-- [RLGS 52.3] Que se hayan realizado requerimientos o solicitado aclaraciones sobre la
  justificación. -/
  suspendidoPorRequerimiento : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 52.2] Plazo máximo de cancelación aplicable: el que corresponda al hecho que la abre y, si
concurren los dos, el que decida `Criterios.prevaleceElPlazoMasBreveDeCancelacion`. -/
def mesesMaximosParaCancelar (g : CancelacionDeLaGarantia) (c : Criterios := {}) : Option Nat :=
  let porReintegro : Option Nat :=
    if g.reintegradoElAnticipo then some mesesParaCancelarTrasElReintegro else none
  let porJustificacion : Option Nat :=
    if g.justificacionSinPronunciamiento then some mesesParaCancelarDesdeLaJustificacion else none
  match porReintegro, porJustificacion with
  | some a, some b =>
      some (if c.prevaleceElPlazoMasBreveDeCancelacion then (if a ≤ b then a else b)
        else (if a ≤ b then b else a))
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- [RLGS 52.1] [RLGS 52.2] [RLGS 52.3] Procede acordar la cancelación cuando ha vencido el plazo
máximo aplicable y no está suspendido por un requerimiento. -/
def ProcedeLaCancelacion (g : CancelacionDeLaGarantia) (c : Criterios := {}) : Bool :=
  match mesesMaximosParaCancelar g c with
  | some m => !g.suspendidoPorRequerimiento && m ≤ g.mesesTranscurridos
  | none => false

example : ProcedeLaCancelacion {} = false := by decide
example : ProcedeLaCancelacion { reintegradoElAnticipo := true, mesesTranscurridos := 2 } = false := by
  decide
example : ProcedeLaCancelacion { reintegradoElAnticipo := true, mesesTranscurridos := 3 } = true := by
  decide
example : ProcedeLaCancelacion
    { justificacionSinPronunciamiento := true, mesesTranscurridos := 5 } = false := by decide
example : ProcedeLaCancelacion
    { justificacionSinPronunciamiento := true, mesesTranscurridos := 6 } = true := by decide
example : ProcedeLaCancelacion
    { reintegradoElAnticipo := true, justificacionSinPronunciamiento := true,
      mesesTranscurridos := 3 } = true := by decide
example : ProcedeLaCancelacion
    { reintegradoElAnticipo := true, justificacionSinPronunciamiento := true,
      mesesTranscurridos := 3 } { prevaleceElPlazoMasBreveDeCancelacion := false } = false := by decide
example : ProcedeLaCancelacion
    { reintegradoElAnticipo := true, mesesTranscurridos := 4 }
    { prevaleceElPlazoMasBreveDeCancelacion := false } = true := by decide

/-- [RLGS 52.2] Reintegrado el anticipo, la garantía se cancela dentro de los tres meses siguientes. -/
theorem la_cancelacion_se_acuerda_a_los_tres_meses_del_reintegro :
    ProcedeLaCancelacion { reintegradoElAnticipo := true, mesesTranscurridos := 3 } = true := by decide

/-- [RLGS 52.2.b] Presentada la justificación sin pronunciamiento, el plazo es de seis meses y a los
cinco todavía no ha vencido. -/
theorem la_justificacion_sin_pronunciamiento_da_seis_meses :
    ProcedeLaCancelacion { justificacionSinPronunciamiento := true, mesesTranscurridos := 5 } = false
      ∧ ProcedeLaCancelacion
        { justificacionSinPronunciamiento := true, mesesTranscurridos := 6 } = true := by decide

/-- [RLGS 52.2] Sin reintegro ni presentación de la justificación no corre ningún plazo de
cancelación. -/
theorem sin_hecho_que_abra_el_plazo_no_hay_cancelacion (c : Criterios) (g : CancelacionDeLaGarantia)
    (hr : g.reintegradoElAnticipo = false) (hj : g.justificacionSinPronunciamiento = false) :
    ProcedeLaCancelacion g c = false := by
  unfold ProcedeLaCancelacion mesesMaximosParaCancelar
  simp [hr, hj]

/-- [RLGS 52.3] Los requerimientos o aclaraciones suspenden el plazo y, mientras dure la suspensión, no
procede cancelar. -/
theorem la_suspension_detiene_la_cancelacion (g : CancelacionDeLaGarantia)
    (h : g.suspendidoPorRequerimiento = true) : ProcedeLaCancelacion g = false := by
  unfold ProcedeLaCancelacion
  split <;> simp [h]

/-- [RLGS 52.4] La Administración reembolsa el coste del mantenimiento de la garantía cuando se
extiende más allá de los plazos previstos por causas no imputables al interesado. -/
def SeReembolsaElCosteDeMantenimiento (causasNoImputablesAlInteresado : Bool) : Bool :=
  causasNoImputablesAlInteresado

example : SeReembolsaElCosteDeMantenimiento true = true := by decide
example : SeReembolsaElCosteDeMantenimiento false = false := by decide

/-- [RLGS 52.4] La demora imputable al interesado no da derecho al reembolso del coste de la
garantía. -/
theorem la_demora_imputable_al_interesado_no_se_reembolsa :
    SeReembolsaElCosteDeMantenimiento false = false := by decide

/-! ## Garantías de las entidades colaboradoras (art. 53) -/

/-- [RLGS 53.2] Meses durante los que la garantía de la entidad colaboradora cubre los intereses de
demora: seis después de la finalización del plazo de justificación. -/
def mesesDeCoberturaDeLaEntidadColaboradora : Nat := 6

/-- [RLGS 53.2] La garantía de la entidad colaboradora cubre los intereses de demora hasta seis meses
después de la finalización del plazo de justificación. -/
def CubreLosInteresesDeDemora (mesesDesdeElFinDelPlazoDeJustificacion : Nat) : Bool :=
  mesesDesdeElFinDelPlazoDeJustificacion ≤ mesesDeCoberturaDeLaEntidadColaboradora

/-- [RLGS 53.2] [RLGS 53.3] Datos de la garantía de la entidad colaboradora. -/
structure GarantiaDeEntidadColaboradora where
  /-- Fondos públicos recibidos. -/
  fondosPublicosRecibidos : Centimos := 0
  /-- [RLGS 53.2] Que las bases hayan exceptuado la garantía. -/
  lasBasesLaExceptuan : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 53.2] Importe de la garantía: la totalidad de los fondos públicos recibidos, salvo que las
bases la hayan exceptuado. -/
def importeDeLaGarantiaDeLaEntidadColaboradora (g : GarantiaDeEntidadColaboradora) : Centimos :=
  if g.lasBasesLaExceptuan then 0 else g.fondosPublicosRecibidos

example : importeDeLaGarantiaDeLaEntidadColaboradora { fondosPublicosRecibidos := euros 50000 } =
  euros 50000 := by decide
example : importeDeLaGarantiaDeLaEntidadColaboradora
    { fondosPublicosRecibidos := euros 50000, lasBasesLaExceptuan := true } = 0 := by decide

/-- [RLGS 53.2] La entidad colaboradora que recibe 50.000 euros de fondos públicos garantiza esos
50.000, no una parte. -/
theorem la_entidad_colaboradora_garantiza_todos_los_fondos :
    importeDeLaGarantiaDeLaEntidadColaboradora { fondosPublicosRecibidos := euros 50000 } =
      euros 50000 := by decide

example : CubreLosInteresesDeDemora 6 = true := by decide
example : CubreLosInteresesDeDemora 7 = false := by decide

/-- [RLGS 53.2] A los seis meses de la finalización del plazo de justificación la garantía sigue
cubriendo los intereses de demora; a los siete, ya no. -/
theorem la_cobertura_de_intereses_dura_seis_meses :
    CubreLosInteresesDeDemora 6 = true ∧ CubreLosInteresesDeDemora 7 = false := by decide

/-- [RLGS 53.2] Si las bases exceptúan la garantía, no hay importe que constituir. -/
theorem la_excepcion_de_las_bases_deja_la_garantia_en_cero (g : GarantiaDeEntidadColaboradora)
    (h : g.lasBasesLaExceptuan = true) : importeDeLaGarantiaDeLaEntidadColaboradora g = 0 := by
  unfold importeDeLaGarantiaDeLaEntidadColaboradora
  rw [ite_eq_left h]

/-! ## Garantías de compromisos y efectos de su falta (art. 54) -/

/-- [RLGS 54.1] Formas que pueden adoptar las garantías de compromisos de los beneficiarios. -/
inductive FormaDeGarantiaDeCompromisos where
  /-- [RLGS 54.3] Las previstas para las garantías de pagos a cuenta o anticipados. -/
  | lasDelPagoAnticipado
  /-- [RLGS 54.1] Hipoteca. -/
  | hipoteca
  /-- [RLGS 54.1] Prenda. -/
  | prenda
  deriving Repr, DecidableEq

/-- [RLGS 54.1] Formas admitidas de la garantía de compromisos: las del pago anticipado, la hipoteca
y la prenda. -/
def formasDeGarantiaDeCompromisos : List FormaDeGarantiaDeCompromisos :=
  [.lasDelPagoAnticipado, .hipoteca, .prenda]

example : formasDeGarantiaDeCompromisos.length = 3 := by decide

/-- [RLGS 54.1] La garantía de compromisos puede adoptar tres formas: las del pago anticipado, la
hipoteca y la prenda. -/
theorem las_formas_de_la_garantia_de_compromisos_son_tres :
    formasDeGarantiaDeCompromisos.length = 3 := by decide

/-- [RLGS 54.4.b] Plazo para atender el requerimiento de acreditación de la garantía: quince días. -/
def diasParaAcreditarLaGarantia : Nat := 15

/-- [RLGS 54.1] El precepto añade dos formas a las de los pagos anticipados: hipoteca y prenda. -/
inductive FormaAnadidaPorElArt54 where
  /-- [RLGS 54.1] Hipoteca. -/
  | hipoteca
  /-- [RLGS 54.1] Prenda. -/
  | prenda
  deriving Repr, DecidableEq

/-- [RLGS 54.1] Las dos formas que el precepto añade son la hipoteca y la prenda. -/
def formasAnadidasPorElArt54 : List FormaAnadidaPorElArt54 := [.hipoteca, .prenda]

example : formasAnadidasPorElArt54.length = 2 := by decide

/-- [RLGS 54.4.b] La acreditación de la garantía llega en plazo si se hace dentro de los quince días
del requerimiento. -/
def SeAcreditaLaGarantiaEnPlazo (diasEmpleados : Nat) : Bool := diasEmpleados ≤ diasParaAcreditarLaGarantia

/-- [RLGS 54.4] Consecuencia de la falta de constitución y acreditación de la garantía exigida por las
bases. -/
inductive ConsecuenciaDeLaFaltaDeGarantia where
  /-- [RLGS 54.4.a] Desestimación de la solicitud si la acreditación se configuró como requisito para
  acceder a la condición de beneficiario. -/
  | desestimacionDeLaSolicitud
  /-- [RLGS 54.4.b] Retención del pago de la subvención hasta que se acredite la constitución. -/
  | retencionDelPago
  /-- [RLGS 54.4.b] Pérdida definitiva del derecho al cobro si el requerimiento no se atiende en
  quince días. -/
  | perdidaDelDerechoAlCobro
  deriving Repr, DecidableEq

/-- [RLGS 54.4] Consecuencia que produce la falta de garantía según sea requisito de la condición de
beneficiario y según se atienda o no el requerimiento. -/
def ConsecuenciaDeLaFalta (esRequisitoParaSerBeneficiario : Bool)
    (requerimientoAtendido : Bool) : ConsecuenciaDeLaFaltaDeGarantia :=
  if esRequisitoParaSerBeneficiario then .desestimacionDeLaSolicitud
  else if requerimientoAtendido then .retencionDelPago
  else .perdidaDelDerechoAlCobro

example : ConsecuenciaDeLaFalta true true = .desestimacionDeLaSolicitud := by decide
example : ConsecuenciaDeLaFalta false true = .retencionDelPago := by decide
example : ConsecuenciaDeLaFalta false false = .perdidaDelDerechoAlCobro := by decide

example : SeAcreditaLaGarantiaEnPlazo 15 = true := by decide
example : SeAcreditaLaGarantiaEnPlazo 16 = false := by decide

/-- [RLGS 54.4.b] Acreditada la garantía el día dieciséis, el requerimiento de quince días ha vencido. -/
theorem la_acreditacion_el_dia_dieciseis_llega_tarde :
    SeAcreditaLaGarantiaEnPlazo 16 = false := by decide

/-- [RLGS 54.4.a] Si la garantía era requisito para ser beneficiario, la falta de acreditación
desestima la solicitud sin necesidad de requerimiento. -/
theorem la_falta_de_garantia_desestima_la_solicitud (r : Bool) :
    ConsecuenciaDeLaFalta true r = .desestimacionDeLaSolicitud := by cases r <;> rfl

/-- [RLGS 54.4.b] Atendido el requerimiento, la consecuencia se queda en la retención del pago. -/
theorem atender_el_requerimiento_deja_la_retencion :
    ConsecuenciaDeLaFalta false true = .retencionDelPago := by decide

/-- [RLGS 54.4.b] [RLGS 54.5] Límites de las garantías que se mantienen más allá del plazo de
justificación: no pueden mantenerse cumplidos los compromisos ni exceder de lo que habría que
reintegrar. -/
def GarantiaMantenible (compromisosCumplidosPlenamente : Bool)
    (garantia importeQueHabriaQueReintegrar : Centimos) : Bool :=
  !compromisosCumplidosPlenamente && garantia ≤ importeQueHabriaQueReintegrar

example : GarantiaMantenible false (euros 10000) (euros 15000) = true := by decide
example : GarantiaMantenible false (euros 15000) (euros 10000) = false := by decide
example : GarantiaMantenible true (euros 10000) (euros 15000) = false := by decide

/-- [RLGS 54.5.a] Cumplidos plenamente los compromisos, la garantía no puede mantenerse. -/
theorem cumplidos_los_compromisos_la_garantia_no_se_mantiene
    (garantia importeQueHabriaQueReintegrar : Centimos) :
    GarantiaMantenible true garantia importeQueHabriaQueReintegrar = false := by
  unfold GarantiaMantenible
  simp

/-- [RLGS 54.5.b] La garantía mantenida no puede exceder de la cantidad que habría que reintegrar. -/
theorem la_garantia_no_excede_de_lo_reintegrable (garantia importeQueHabriaQueReintegrar : Centimos)
    (h : GarantiaMantenible false garantia importeQueHabriaQueReintegrar = true) :
    garantia ≤ importeQueHabriaQueReintegrar := by
  by_cases hle : garantia ≤ importeQueHabriaQueReintegrar
  · exact hle
  · simp [GarantiaMantenible, hle] at h

/-! ## Modalidades de justificación (art. 69) -/

/-- [RLGS 69.1] Formas de la cuenta justificativa de la Sección 2.ª del capítulo II. -/
inductive FormaDeCuentaJustificativa where
  /-- [RLGS 72] [RLGS 73] Cuenta justificativa con aportación de justificantes de gasto. -/
  | conJustificantesDeGasto
  /-- [RLGS 74] Cuenta justificativa con aportación de informe de auditor. -/
  | conInformeDeAuditor
  /-- [RLGS 75] Cuenta justificativa simplificada. -/
  | simplificada
  deriving Repr, DecidableEq

/-- [RLGS 69] Modalidades de justificación de la subvención. -/
inductive ModalidadDeJustificacion where
  /-- [RLGS 69.1] Cuenta justificativa, en una de las formas de la Sección 2.ª. -/
  | cuentaJustificativa (forma : FormaDeCuentaJustificativa)
  /-- [RLGS 69.2] Acreditación por módulos. -/
  | modulos
  /-- [RLGS 69.3] Presentación de estados contables. -/
  | estadosContables
  deriving Repr, DecidableEq

/-- [RLGS 69.1] Es cuenta justificativa toda modalidad que reviste una de las tres formas. -/
def EsCuentaJustificativa : ModalidadDeJustificacion → Bool
  | .cuentaJustificativa _ => true
  | .modulos => false
  | .estadosContables => false

/-- [RLGS 69] Las cinco modalidades del precepto: la cuenta justificativa en sus tres formas, los
módulos y los estados contables. -/
def modalidadesDeJustificacion : List ModalidadDeJustificacion :=
  [.cuentaJustificativa .conJustificantesDeGasto, .cuentaJustificativa .conInformeDeAuditor,
    .cuentaJustificativa .simplificada, .modulos, .estadosContables]

/-- [RLGS 69.1] Las tres formas de la cuenta justificativa. -/
def formasDeLaCuentaJustificativa : List FormaDeCuentaJustificativa :=
  [.conJustificantesDeGasto, .conInformeDeAuditor, .simplificada]

example : EsCuentaJustificativa (.cuentaJustificativa .simplificada) = true := by decide
example : EsCuentaJustificativa .modulos = false := by decide
example : EsCuentaJustificativa .estadosContables = false := by decide
example : (modalidadesDeJustificacion.filter EsCuentaJustificativa).length = 3 := by decide
example : formasDeLaCuentaJustificativa.length = 3 := by decide

/-- [RLGS 69.1] La cuenta justificativa admite exactamente tres formas. -/
theorem la_cuenta_justificativa_admite_tres_formas : formasDeLaCuentaJustificativa.length = 3 := by
  decide

/-- [RLGS 69.2] [RLGS 69.3] Ni los módulos ni los estados contables son cuenta justificativa. -/
theorem los_modulos_y_los_estados_contables_no_son_cuenta_justificativa :
    EsCuentaJustificativa .modulos = false ∧ EsCuentaJustificativa .estadosContables = false := by
  decide

/-- [RLGS 69] De las cinco modalidades del precepto, tres son cuenta justificativa y dos no. -/
theorem tres_de_las_cinco_modalidades_son_cuenta_justificativa :
    (modalidadesDeJustificacion.filter EsCuentaJustificativa).length = 3
      ∧ (modalidadesDeJustificacion.filter (fun m => !EsCuentaJustificativa m)).length = 2 := by
  decide

/-! ## Cuenta justificativa con aportación de justificantes de gasto (arts. 72 y 73) -/

/-- [RLGS 72] Documentación de la cuenta justificativa del art. 72. -/
structure CuentaJustificativa where
  /-- [RLGS 72.1] Memoria de actuación justificativa del cumplimiento de las condiciones. -/
  memoriaDeActuacion : Bool := false
  /-- [RLGS 72.2.a] Relación clasificada de los gastos e inversiones de la actividad. -/
  relacionClasificadaDeGastos : Bool := false
  /-- [RLGS 72.2.b] Facturas o documentos de valor probatorio equivalente. -/
  facturasODocumentosEquivalentes : Bool := false
  /-- [RLGS 72.2.c] Certificado de tasador independiente, exigible solo en la adquisición de bienes
  inmuebles. -/
  certificadoDeTasadorIndependiente : Bool := false
  /-- [RLGS 72.2.d] [RLGS 83.3] Criterios de reparto de los costes generales o indirectos. -/
  criteriosDeRepartoDeCostesIndirectos : Bool := false
  /-- [RLGS 72.2.e] Relación detallada de otros ingresos o subvenciones. -/
  relacionDeOtrosIngresos : Bool := false
  /-- [RLGS 72.2.f] Los tres presupuestos del art. 31.3 de la Ley, exigibles solo cuando el gasto
  obliga a pedir tres ofertas. -/
  losTresPresupuestos : Bool := false
  /-- [RLGS 72.2.g] Carta de pago de reintegro, exigible solo si hay remanentes no aplicados. -/
  cartaDePagoDeReintegro : Bool := false
  /-- Que la actividad subvencionada comprenda la adquisición de bienes inmuebles. -/
  adquiereBienesInmuebles : Bool := false
  /-- [LGS 31.3] Que el gasto obligue a solicitar tres ofertas. -/
  sujetoALasTresOfertas : Bool := false
  /-- Que existan remanentes no aplicados que devolver. -/
  hayRemanentesNoAplicados : Bool := false
  /-- [RLGS 72.2.d] [RLGS 83.3] Que las bases prevean la compensación de los costes indirectos
  mediante un tanto alzado o una fracción sin justificación adicional. -/
  costesIndirectosATantoAlzado : Bool := false
  /-- [RLGS 72.3] Que las bases determinen otro contenido por razón del objeto o de la naturaleza de
  la subvención. -/
  lasBasesDeterminanOtroContenido : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 72.2.c] Exige certificado de tasador independiente la cuenta que justifica la adquisición de
bienes inmuebles. -/
def ExigeCertificadoDeTasador (c : CuentaJustificativa) : Bool := c.adquiereBienesInmuebles

/-- [RLGS 72.2.d] Exige criterios de reparto de costes indirectos la cuenta en que esos costes no se
compensan mediante un tanto alzado sin justificación. -/
def ExigeCriteriosDeReparto (c : CuentaJustificativa) : Bool := !c.costesIndirectosATantoAlzado

/-- [RLGS 72.2.f] Exige los tres presupuestos del art. 31.3 de la Ley la cuenta cuyo gasto está sujeto
a las tres ofertas. -/
def ExigeLosTresPresupuestos (c : CuentaJustificativa) : Bool := c.sujetoALasTresOfertas

/-- [RLGS 72.2.g] Exige carta de pago de reintegro la cuenta con remanentes no aplicados. -/
def ExigeCartaDePago (c : CuentaJustificativa) : Bool := c.hayRemanentesNoAplicados

/-- [RLGS 72.3] El contenido del art. 72 se aplica salvo que las bases determinen otro por razón del
objeto o de la naturaleza de la subvención. -/
def SeAplicaElContenidoDelArt72 (c : CuentaJustificativa) : Bool := !c.lasBasesDeterminanOtroContenido

/-- [RLGS 72] La cuenta justificativa está completa cuando presenta toda la documentación que le es
exigible. -/
def CuentaJustificativaCompleta (c : CuentaJustificativa) : Bool :=
  c.memoriaDeActuacion && c.relacionClasificadaDeGastos && c.facturasODocumentosEquivalentes
    && (!ExigeCertificadoDeTasador c || c.certificadoDeTasadorIndependiente)
    && (!ExigeCriteriosDeReparto c || c.criteriosDeRepartoDeCostesIndirectos)
    && c.relacionDeOtrosIngresos
    && (!ExigeLosTresPresupuestos c || c.losTresPresupuestos)
    && (!ExigeCartaDePago c || c.cartaDePagoDeReintegro)

/-- [RLGS 72] [RLGS 72.3] Documentación exigible a la cuenta justificativa: el contenido del precepto
salvo que las bases lo sustituyan por otro. -/
def CuentaJustificativaAdecuada (c : CuentaJustificativa) : Bool :=
  !SeAplicaElContenidoDelArt72 c || CuentaJustificativaCompleta c

/-- Cuenta con toda la documentación del art. 72 y sin ningún supuesto condicional activado. -/
def cuentaCompleta : CuentaJustificativa :=
  { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
    facturasODocumentosEquivalentes := true, relacionDeOtrosIngresos := true,
    criteriosDeRepartoDeCostesIndirectos := true }

example : CuentaJustificativaCompleta cuentaCompleta = true := by decide
example : CuentaJustificativaCompleta {} = false := by decide
example : CuentaJustificativaCompleta { cuentaCompleta with relacionDeOtrosIngresos := false } = false :=
  by decide
example : CuentaJustificativaAdecuada { cuentaCompleta with lasBasesDeterminanOtroContenido := true } =
  true := by decide

/-- [RLGS 72.1] Sin memoria de actuación no hay cuenta justificativa completa, aunque estén los
justificantes: el precepto la exige en primer lugar. -/
theorem sin_memoria_de_actuacion_no_hay_cuenta_completa (c : CuentaJustificativa)
    (h : c.memoriaDeActuacion = false) : CuentaJustificativaCompleta c = false := by
  unfold CuentaJustificativaCompleta
  simp [h]

/-- [RLGS 72.2.c] La adquisición de bienes inmuebles obliga al certificado de tasador independiente. -/
theorem la_adquisicion_de_inmuebles_exige_tasador (c : CuentaJustificativa)
    (h : c.adquiereBienesInmuebles = true) (hc : c.certificadoDeTasadorIndependiente = false) :
    CuentaJustificativaCompleta c = false := by
  unfold CuentaJustificativaCompleta ExigeCertificadoDeTasador
  simp [h, hc]

/-- [RLGS 72.3] Si las bases determinan otro contenido, la cuenta no se mide por la lista del art. 72. -/
theorem las_bases_pueden_sustituir_el_contenido_de_la_cuenta (c : CuentaJustificativa)
    (h : c.lasBasesDeterminanOtroContenido = true) : CuentaJustificativaAdecuada c = true := by
  unfold CuentaJustificativaAdecuada SeAplicaElContenidoDelArt72
  simp [h]

/-- [RLGS 72.2.d] Las bases que compensan los costes indirectos con un tanto alzado eximen de
presentar los criterios de reparto. -/
theorem el_tanto_alzado_exime_de_los_criterios_de_reparto (c : CuentaJustificativa)
    (h : c.costesIndirectosATantoAlzado = true) : ExigeCriteriosDeReparto c = false := by
  unfold ExigeCriteriosDeReparto
  simp [h]

/-- [RLGS 73.1] Forma admisible de un justificante de gasto: el original o, si las bases lo admiten,
la fotocopia compulsada. -/
def JustificanteAdmisible (esOriginal fotocopiaCompulsada lasBasesAdmitenFotocopiaCompulsada : Bool) :
    Bool :=
  esOriginal || (fotocopiaCompulsada && lasBasesAdmitenFotocopiaCompulsada)

example : JustificanteAdmisible true false false = true := by decide
example : JustificanteAdmisible false true true = true := by decide
example : JustificanteAdmisible false true false = false := by decide
example : JustificanteAdmisible false false true = false := by decide

/-- [RLGS 73.1] La fotocopia compulsada no sirve si las bases no la han admitido. -/
theorem sin_prevision_de_las_bases_la_fotocopia_no_justifica :
    JustificanteAdmisible false true false = false := by decide

/-- [RLGS 73.2] El estampillado de los justificantes originales procede cuando las bases lo establecen. -/
def SeEstampillanLosJustificantes (lasBasesLoEstablecen : Bool) : Bool := lasBasesLoEstablecen

/-- [RLGS 73.2] Cuando el importe se imputa solo en parte a la subvención, la estampilla indica la
cuantía exacta afectada. -/
def EstampillaConLaCuantiaExacta (imputacionParcial indicaLaCuantiaExacta : Bool) : Bool :=
  !imputacionParcial || indicaLaCuantiaExacta

example : EstampillaConLaCuantiaExacta true false = false := by decide
example : EstampillaConLaCuantiaExacta true true = true := by decide
example : EstampillaConLaCuantiaExacta false false = true := by decide

/-- [RLGS 73.2] Con imputación parcial, la estampilla sin la cuantía exacta incumple el precepto. -/
theorem la_imputacion_parcial_exige_la_cuantia_exacta :
    EstampillaConLaCuantiaExacta true false = false := by decide

/-! ## Gastos subvencionables y costes indirectos (art. 83) -/

/-- [RLGS 83.2] Valor de referencia del gasto cuando no se aportaron las ofertas o la adjudicación no
recayó, sin justificación adecuada, en la más favorable: el menor entre el declarado por el
beneficiario y el resultante de la tasación pericial. -/
def valorDeReferenciaDelGasto (declaradoPorElBeneficiario resultadoDeLaTasacion : Centimos) : Centimos :=
  minCentimos declaradoPorElBeneficiario resultadoDeLaTasacion

/-- [RLGS 83.3] La fracción de coste indirecto que fijan las bases no requiere justificación
adicional. -/
def RequiereJustificacionAdicionalElCosteIndirecto (lasBasesFijanLaFraccion : Bool) : Bool :=
  !lasBasesFijanLaFraccion

example : valorDeReferenciaDelGasto (euros 12000) (euros 9000) = euros 9000 := by decide
example : valorDeReferenciaDelGasto (euros 12000) (euros 15000) = euros 12000 := by decide
example : RequiereJustificacionAdicionalElCosteIndirecto true = false := by decide
example : RequiereJustificacionAdicionalElCosteIndirecto false = true := by decide

/-- [RLGS 83.2] Ni la declaración del beneficiario ni la tasación elevan la subvención por encima del
menor de los dos valores. -/
theorem la_subvencion_no_pasa_del_menor_valor (declarado tasado : Centimos) :
    valorDeReferenciaDelGasto declarado tasado ≤ declarado
      ∧ valorDeReferenciaDelGasto declarado tasado ≤ tasado := by
  unfold valorDeReferenciaDelGasto
  exact ⟨minCentimos_le_izq declarado tasado, minCentimos_le_der declarado tasado⟩

/-- [RLGS 83.3] Sin fracción prevista en las bases, el coste indirecto necesita justificación
adicional. -/
theorem sin_fraccion_el_coste_indirecto_se_justifica :
    RequiereJustificacionAdicionalElCosteIndirecto false = true := by decide

/-! ## Cuenta justificativa con aportación de informe de auditor (art. 74) -/

/-- [RLGS 74] Datos de la cuenta justificativa con informe de auditor. -/
structure CuentaConInformeDeAuditor where
  /-- [RLGS 74.1] Que las bases prevean la reducción de la memoria económica. -/
  lasBasesPrevenLaReduccion : Bool := false
  /-- [RLGS 74.1.a] Que el auditor esté inscrito como ejerciente en el Registro Oficial de Auditores
  de Cuentas. -/
  auditorInscritoEnElRoac : Bool := false
  /-- [RLGS 74.1.b] Que la revisión se haga con el alcance de las bases y sujeta a las normas de
  actuación y supervisión. -/
  revisionConElAlcanceDeLasBases : Bool := false
  /-- [RLGS 74.1.c] Que la cuenta incorpore la memoria de actuaciones del art. 72.1. -/
  memoriaDeActuaciones : Bool := false
  /-- [RLGS 74.1.c] Que la cuenta incorpore una memoria económica abreviada. -/
  memoriaEconomicaAbreviada : Bool := false
  /-- [RLGS 74.2] Que el beneficiario esté obligado a auditar sus cuentas anuales. -/
  obligadoAAuditarSusCuentasAnuales : Bool := false
  /-- [RLGS 74.2] Que las bases prevean el nombramiento de otro auditor. -/
  lasBasesPrevenOtroAuditor : Bool := false
  /-- [RLGS 74.3] Que las bases prevean el nombramiento del auditor por el órgano concedente. -/
  lasBasesPrevenNombramientoPorElOrganoConcedente : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 74.1] Cabe reducir la memoria económica cuando las bases lo prevén, el auditor está
inscrito en el ROAC, revisa con el alcance de las bases y la cuenta lleva memoria de actuaciones y
memoria económica abreviada. -/
def AdmiteLaReduccionDeLaMemoriaEconomica (c : CuentaConInformeDeAuditor) : Bool :=
  c.lasBasesPrevenLaReduccion && c.auditorInscritoEnElRoac && c.revisionConElAlcanceDeLasBases
    && c.memoriaDeActuaciones && c.memoriaEconomicaAbreviada

/-- [RLGS 74.2] [RLGS 74.3] Quién revisa la cuenta justificativa. -/
inductive DesignacionDelAuditor where
  /-- [RLGS 74.2] El mismo auditor que audita las cuentas anuales. -/
  | elMismoAuditorDeLasCuentasAnuales
  /-- [RLGS 74.2] Otro auditor nombrado por las bases. -/
  | otroAuditorNombradoPorLasBases
  /-- [RLGS 74.3] El designado por el propio beneficiario. -/
  | designadoPorElBeneficiario
  /-- [RLGS 74.3] El nombrado por el órgano concedente. -/
  | nombradoPorElOrganoConcedente
  deriving Repr, DecidableEq

/-- [RLGS 74.2] [RLGS 74.3] Designación del auditor: si el beneficiario está obligado a auditar sus
cuentas anuales, revisa el mismo auditor salvo que las bases prevean otro; si no lo está, lo designa
él salvo que las bases atribuyan el nombramiento al órgano concedente. -/
def QuienRevisaLaCuenta (c : CuentaConInformeDeAuditor) : DesignacionDelAuditor :=
  if !c.obligadoAAuditarSusCuentasAnuales then
    if c.lasBasesPrevenNombramientoPorElOrganoConcedente then .nombradoPorElOrganoConcedente
    else .designadoPorElBeneficiario
  else if c.lasBasesPrevenOtroAuditor then .otroAuditorNombradoPorLasBases
  else .elMismoAuditorDeLasCuentasAnuales

/-- Cuenta con informe de auditor que cumple todos los requisitos del art. 74.1. -/
def cuentaConAuditorCompleta : CuentaConInformeDeAuditor :=
  { lasBasesPrevenLaReduccion := true, auditorInscritoEnElRoac := true,
    revisionConElAlcanceDeLasBases := true, memoriaDeActuaciones := true,
    memoriaEconomicaAbreviada := true }

example : AdmiteLaReduccionDeLaMemoriaEconomica cuentaConAuditorCompleta = true := by decide
example : AdmiteLaReduccionDeLaMemoriaEconomica {} = false := by decide
example : AdmiteLaReduccionDeLaMemoriaEconomica
    { cuentaConAuditorCompleta with auditorInscritoEnElRoac := false } = false := by decide
example : QuienRevisaLaCuenta { obligadoAAuditarSusCuentasAnuales := true } =
  .elMismoAuditorDeLasCuentasAnuales := by decide
example : QuienRevisaLaCuenta
    { obligadoAAuditarSusCuentasAnuales := true, lasBasesPrevenOtroAuditor := true } =
      .otroAuditorNombradoPorLasBases := by decide
example : QuienRevisaLaCuenta {} = .designadoPorElBeneficiario := by decide
example : QuienRevisaLaCuenta { lasBasesPrevenNombramientoPorElOrganoConcedente := true } =
  .nombradoPorElOrganoConcedente := by decide

/-- [RLGS 74.1.a] Sin auditor inscrito en el ROAC no hay reducción de la memoria económica. -/
theorem sin_auditor_inscrito_no_hay_reduccion (c : CuentaConInformeDeAuditor)
    (h : c.auditorInscritoEnElRoac = false) : AdmiteLaReduccionDeLaMemoriaEconomica c = false := by
  unfold AdmiteLaReduccionDeLaMemoriaEconomica
  simp [h]

/-- [RLGS 74.2] El beneficiario obligado a auditar sus cuentas anuales revisa la cuenta con el mismo
auditor, salvo previsión de las bases. -/
theorem el_mismo_auditor_revisa_a_quien_audita_sus_cuentas (c : CuentaConInformeDeAuditor)
    (ho : c.obligadoAAuditarSusCuentasAnuales = true) (hb : c.lasBasesPrevenOtroAuditor = false) :
    QuienRevisaLaCuenta c = .elMismoAuditorDeLasCuentasAnuales := by
  unfold QuienRevisaLaCuenta
  rw [ite_eq_right (by simp [ho]), ite_eq_right (by simp [hb])]

/-- [RLGS 74.3] Si el beneficiario no está obligado a auditar sus cuentas, designa él al auditor
salvo que las bases lo atribuyan al órgano concedente. -/
theorem el_beneficiario_no_obligado_designa_al_auditor (c : CuentaConInformeDeAuditor)
    (ho : c.obligadoAAuditarSusCuentasAnuales = false)
    (hb : c.lasBasesPrevenNombramientoPorElOrganoConcedente = false) :
    QuienRevisaLaCuenta c = .designadoPorElBeneficiario := by
  unfold QuienRevisaLaCuenta
  rw [ite_eq_left (by simp [ho]), ite_eq_right (by simp [hb])]

/-- [RLGS 74.6] Datos de la revisión de una actividad o proyecto que se ejecuta en el extranjero. -/
structure RevisionEnElExtranjero where
  /-- Que en el país exista un régimen de habilitación para el ejercicio de la auditoría. -/
  existeRegimenDeHabilitacion : Bool := false
  /-- Que el auditor local lo designe el órgano concedente con criterios técnicos. -/
  designadoPorElOrganoConcedenteConCriteriosTecnicos : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 74.6] La revisión la hace un auditor ejerciente en el país donde se ejecuta la actividad; a
falta de régimen de habilitación, un auditor establecido allí designado por el órgano concedente con
criterios técnicos. -/
def AdmiteLaRevisionLocal (r : RevisionEnElExtranjero) : Bool :=
  r.existeRegimenDeHabilitacion || r.designadoPorElOrganoConcedenteConCriteriosTecnicos

example : AdmiteLaRevisionLocal { existeRegimenDeHabilitacion := true } = true := by decide
example : AdmiteLaRevisionLocal { designadoPorElOrganoConcedenteConCriteriosTecnicos := true } = true :=
  by decide
example : AdmiteLaRevisionLocal {} = false := by decide

/-- [RLGS 74.6] Sin régimen de habilitación en el país, la revisión exige que el órgano concedente
designe al auditor con criterios técnicos. -/
theorem sin_habilitacion_en_el_pais_hace_falta_la_designacion (r : RevisionEnElExtranjero)
    (h : r.existeRegimenDeHabilitacion = false)
    (hd : r.designadoPorElOrganoConcedenteConCriteriosTecnicos = false) :
    AdmiteLaRevisionLocal r = false := by
  unfold AdmiteLaRevisionLocal
  simp [h, hd]

/-! ## Cuenta justificativa simplificada (art. 75) y entidades públicas estatales (art. 82) -/

/-- [RLGS 75.1] Importe por debajo del cual cabe la cuenta justificativa simplificada: 60.000 euros. -/
def umbralDeLaCuentaSimplificada : Centimos := euros 60000

/-- [RLGS 75.1] [RLGS 82.1] Datos para decidir si cabe la cuenta simplificada. -/
structure PresupuestosDeLaSimplificada where
  /-- Importe de la subvención concedida. -/
  importe : Centimos := 0
  /-- [RLGS 75.1] Que las bases la hayan previsto. -/
  lasBasesLaPreven : Bool := false
  /-- [RLGS 82.1.a] Que el perceptor sea un organismo o ente del sector público estatal sometido a
  control financiero permanente de la Intervención General de la Administración del Estado. -/
  entidadPublicaEstatalConControlFinancieroPermanente : Bool := false
  /-- [RLGS 82.1] Que la subvención la conceda otra entidad perteneciente a ese mismo sector público
  estatal. -/
  elConcedenteEsDelSectorPublicoEstatal : Bool := false
  /-- [RLGS 82.1] Que las bases contengan un precepto en contra. Sin él la simplificada opera por
  defecto en esta vía, al revés que en la del art. 75.1. -/
  lasBasesLoExcluyen : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 75.1] La vía común: importe inferior a 60.000 euros y previsión en las bases. -/
def CabePorElArt75 (p : PresupuestosDeLaSimplificada) : Bool :=
  p.importe < umbralDeLaCuentaSimplificada && p.lasBasesLaPreven

/-- [RLGS 82.1] La vía de las entidades públicas estatales: un organismo o ente del sector público
estatal que percibe de otra entidad de ese mismo sector una subvención justifica por la simplificada
sin el tope de 60.000 euros y sin previsión en las bases, porque opera «salvo precepto en contra». La
letra b) —que la modalidad revista la forma de cuenta justificativa del art. 69.1— se cumple por
construcción: la simplificada es una de sus tres formas. -/
def CabePorElArt82 (p : PresupuestosDeLaSimplificada) : Bool :=
  p.entidadPublicaEstatalConControlFinancieroPermanente
    && p.elConcedenteEsDelSectorPublicoEstatal && !p.lasBasesLoExcluyen

/-- [RLGS 75.1] [RLGS 82.1] Cabe la cuenta simplificada por la vía común del art. 75.1 —importe
inferior a 60.000 euros previsto en las bases— o por la especialidad del art. 82.1 —entidad del
sector público estatal con control financiero permanente, sin tope y salvo precepto en contra—. -/
def CabeLaCuentaSimplificada (p : PresupuestosDeLaSimplificada) : Bool :=
  CabePorElArt75 p || CabePorElArt82 p

/-- [RLGS 75.2] Información de la cuenta justificativa simplificada. -/
structure CuentaSimplificada where
  /-- [RLGS 75.2.a] Memoria de actuación justificativa del cumplimiento de las condiciones. -/
  memoriaDeActuacion : Bool := false
  /-- [RLGS 75.2.b] Relación clasificada de los gastos e inversiones. -/
  relacionClasificadaDeGastos : Bool := false
  /-- [RLGS 75.2.c] Detalle de otros ingresos o subvenciones. -/
  detalleDeOtrosIngresos : Bool := false
  /-- [RLGS 75.2.d] Carta de pago de reintegro, exigible solo si hay remanentes no aplicados. -/
  cartaDePagoDeReintegro : Bool := false
  /-- Que existan remanentes no aplicados. -/
  hayRemanentesNoAplicados : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 75.2] La cuenta simplificada está completa cuando lleva la memoria, la relación de gastos,
el detalle de otros ingresos y, si hay remanentes, la carta de pago. -/
def CuentaSimplificadaCompleta (c : CuentaSimplificada) : Bool :=
  c.memoriaDeActuacion && c.relacionClasificadaDeGastos && c.detalleDeOtrosIngresos
    && (!c.hayRemanentesNoAplicados || c.cartaDePagoDeReintegro)

/-- [RLGS 75.3] La comprobación de la cuenta simplificada se hace por muestreo de los justificantes. -/
def SeCompruebaPorMuestreo : Bool := true

/-- [RLGS 75.3] El órgano concedente puede requerir la remisión de los justificantes seleccionados. -/
def PuedeRequerirLosJustificantesSeleccionados (seleccionadosPorLaMuestra : Bool) : Bool :=
  seleccionadosPorLaMuestra

example : CabeLaCuentaSimplificada { importe := 5999999, lasBasesLaPreven := true } = true := by decide
example : CabeLaCuentaSimplificada { importe := euros 60000, lasBasesLaPreven := true } = false := by
  decide
example : CabeLaCuentaSimplificada { importe := euros 59000 } = false := by decide
example : CabeLaCuentaSimplificada
    { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true,
      elConcedenteEsDelSectorPublicoEstatal := true } = true := by decide
example : CabeLaCuentaSimplificada
    { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true } = false :=
  by decide
example : CabeLaCuentaSimplificada
    { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true,
      elConcedenteEsDelSectorPublicoEstatal := true, lasBasesLoExcluyen := true } = false := by decide
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
      detalleDeOtrosIngresos := true } = true := by decide
example : CuentaSimplificadaCompleta
    { memoriaDeActuacion := true, relacionClasificadaDeGastos := true,
      detalleDeOtrosIngresos := true, hayRemanentesNoAplicados := true } = false := by decide

/-- [RLGS 75.1] Los 60.000 euros exactos no caben en la cuenta simplificada. -/
theorem sesenta_mil_euros_exactos_no_caben_en_la_simplificada :
    CabeLaCuentaSimplificada { importe := euros 60000, lasBasesLaPreven := true } = false := by decide

/-- [RLGS 75.1] Sin previsión de las bases no cabe la simplificada por la vía del art. 75.1, ni
siquiera con 3.000 euros. -/
theorem sin_prevision_de_las_bases_no_hay_simplificada_por_el_art_75
    (p : PresupuestosDeLaSimplificada) (h : p.lasBasesLaPreven = false) :
    CabePorElArt75 p = false := by
  unfold CabePorElArt75
  simp [h]

/-- [RLGS 82.1] El art. 82.1 se abre con «salvo precepto en contra contenido en las bases»: el
silencio de las bases no cierra la vía estatal, que es lo contrario que pide el art. 75.1. Un
organismo del sector público estatal con control financiero permanente que percibe 500.000 euros de
otra entidad del sector tiene la simplificada aunque las bases callen. -/
theorem bases_en_silencio_no_cierran_la_via_de_las_entidades_estatales :
    CabeLaCuentaSimplificada
        { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true,
          elConcedenteEsDelSectorPublicoEstatal := true } = true := by decide

/-- [RLGS 82.1] La subvención ha de venir «de otra entidad perteneciente a este mismo sector»: la que
concede una Comunidad Autónoma no abre el art. 82.1, de modo que los 500.000 euros percibidos por un
organismo estatal vuelven al tope del art. 75.1 y no admiten la simplificada. -/
theorem la_subvencion_de_una_comunidad_autonoma_no_abre_el_art_82 :
    CabeLaCuentaSimplificada
        { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true } =
      false := by decide

/-- [RLGS 82.1] Un precepto en contra en las bases cierra la vía estatal, aunque el perceptor sea un
organismo con control financiero permanente y la subvención venga del mismo sector. -/
theorem el_precepto_en_contra_de_las_bases_cierra_la_via_estatal :
    CabeLaCuentaSimplificada
        { importe := euros 500000, entidadPublicaEstatalConControlFinancieroPermanente := true,
          elConcedenteEsDelSectorPublicoEstatal := true, lasBasesLoExcluyen := true } = false := by
  decide

/-- [RLGS 82.1] La entidad pública estatal con control financiero permanente queda fuera del tope de
60.000 euros sin necesidad de que las bases la prevean: basta que no contengan un precepto en
contra. -/
theorem la_entidad_publica_estatal_no_tiene_tope (p : PresupuestosDeLaSimplificada)
    (h : p.entidadPublicaEstatalConControlFinancieroPermanente = true)
    (hc : p.elConcedenteEsDelSectorPublicoEstatal = true)
    (he : p.lasBasesLoExcluyen = false) : CabeLaCuentaSimplificada p = true := by
  unfold CabeLaCuentaSimplificada CabePorElArt75 CabePorElArt82
  simp [h, hc, he]

/-- [RLGS 75.2] Con remanentes no aplicados y sin carta de pago, la cuenta simplificada está
incompleta. -/
theorem sin_carta_de_pago_la_simplificada_esta_incompleta (c : CuentaSimplificada)
    (h : c.hayRemanentesNoAplicados = true) (hc : c.cartaDePagoDeReintegro = false) :
    CuentaSimplificadaCompleta c = false := by
  unfold CuentaSimplificadaCompleta
  simp [h, hc]

/-! ## Justificación por módulos (arts. 76 a 79) -/

/-- [RLGS 76.1] Requisitos para el régimen de módulos. -/
structure RequisitosDeLosModulos where
  /-- [RLGS 76.1.a] Que la actividad o los recursos sean medibles en unidades físicas. -/
  medibleEnUnidadesFisicas : Bool := false
  /-- [RLGS 76.1.b] Que exista evidencia o referencia del valor de mercado. -/
  existeEvidenciaDeValorDeMercado : Bool := false
  /-- [RLGS 76.1.c] Que el importe unitario se determine sobre un informe técnico motivado con valores
  medios de mercado. -/
  informeTecnicoMotivado : Bool := false
  /-- [RLGS 77.1] Que la cuantía se proyecte a lo largo de más de un ejercicio presupuestario. -/
  plurianual : Bool := false
  /-- [RLGS 77.1] Que las bases indiquen la forma de actualización de los módulos plurianuales. -/
  lasBasesIndicanLaFormaDeActualizacion : Bool := true
  /-- [RLGS 77.2] Que se haya revisado el módulo tras una modificación sobrevenida de las condiciones
  económicas, financieras o técnicas. -/
  revisadoTrasModificacionSobrevenida : Bool := true
  /-- [RLGS 77.2] Que haya habido tal modificación sobrevenida. -/
  hayModificacionSobrevenida : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 76.1] Cabe el régimen de módulos cuando la actividad es medible en unidades físicas, hay
evidencia del valor de mercado y el importe unitario se determina sobre informe técnico motivado. -/
def CabeElRegimenDeModulos (r : RequisitosDeLosModulos) : Bool :=
  r.medibleEnUnidadesFisicas && r.existeEvidenciaDeValorDeMercado && r.informeTecnicoMotivado

/-- [RLGS 77.1] [RLGS 77.2] Los módulos están regularizados cuando, además de caber, tienen prevista
su actualización si son plurianuales y se revisan si cambian las condiciones. -/
def ModulosRegularizados (r : RequisitosDeLosModulos) : Bool :=
  CabeElRegimenDeModulos r
    && (!r.plurianual || r.lasBasesIndicanLaFormaDeActualizacion)
    && (!r.hayModificacionSobrevenida || r.revisadoTrasModificacionSobrevenida)

/-- [RLGS 76.1.c] Importe del módulo: parte fija más parte variable según el nivel de actividad. -/
def importeDelModulo (parteFija parteVariablePorUnidad : Centimos) (unidades : Nat) : Centimos :=
  parteFija + unidades * parteVariablePorUnidad

/-- [RLGS 78.2.b] Cuantía de la subvención calculada sobre los módulos: suma de los módulos por sus
unidades. -/
def cuantiaSobreLosModulos (importesUnitarios : List Centimos) (unidades : List Nat) : Centimos :=
  sumaCentimos (importesUnitarios.zipWith (fun importe unidad => importe * unidad) unidades)

/-- [RLGS 78] Documentación de la justificación por módulos. -/
structure JustificacionPorModulos where
  /-- [RLGS 78.1] Memoria de actuación justificativa del cumplimiento de las condiciones. -/
  memoriaDeActuacion : Bool := false
  /-- [RLGS 78.2.a] Acreditación o, en su defecto, declaración del número de unidades físicas. -/
  unidadesFisicasAcreditadasODeclaradas : Bool := false
  /-- [RLGS 78.2.b] Cuantía de la subvención calculada sobre los módulos. -/
  cuantiaCalculadaSobreLosModulos : Bool := false
  /-- [RLGS 78.2.c] Detalle de otros ingresos o subvenciones. -/
  detalleDeOtrosIngresos : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 78] La justificación por módulos está completa cuando presenta la memoria de actuación y la
memoria económica con los tres extremos del apartado 2. -/
def JustificacionPorModulosCompleta (j : JustificacionPorModulos) : Bool :=
  j.memoriaDeActuacion && j.unidadesFisicasAcreditadasODeclaradas && j.cuantiaCalculadaSobreLosModulos
    && j.detalleDeOtrosIngresos

/-- [RLGS 79] Los beneficiarios en régimen de módulos están dispensados de presentar libros, registros
y documentos de trascendencia contable o mercantil, salvo previsión expresa en contrario de las
bases. -/
def DispensadoDeLibrosYRegistros (lasBasesPrevenLoContrario : Bool) : Bool :=
  !lasBasesPrevenLoContrario

example : CabeElRegimenDeModulos
    { medibleEnUnidadesFisicas := true, existeEvidenciaDeValorDeMercado := true,
      informeTecnicoMotivado := true } = true := by decide
example : CabeElRegimenDeModulos { medibleEnUnidadesFisicas := true } = false := by decide
example : ModulosRegularizados
    { medibleEnUnidadesFisicas := true, existeEvidenciaDeValorDeMercado := true,
      informeTecnicoMotivado := true, plurianual := true } = true := by decide
example : ModulosRegularizados
    { medibleEnUnidadesFisicas := true, existeEvidenciaDeValorDeMercado := true,
      informeTecnicoMotivado := true, plurianual := true,
      lasBasesIndicanLaFormaDeActualizacion := false } = false := by decide
example : ModulosRegularizados
    { medibleEnUnidadesFisicas := true, existeEvidenciaDeValorDeMercado := true,
      informeTecnicoMotivado := true, hayModificacionSobrevenida := true,
      revisadoTrasModificacionSobrevenida := false } = false := by decide
example : importeDelModulo (euros 1000) (euros 200) 5 = euros 2000 := by decide
example : cuantiaSobreLosModulos [euros 1000, euros 200] [5, 0] = euros 5000 := by decide
example : JustificacionPorModulosCompleta
    { memoriaDeActuacion := true, unidadesFisicasAcreditadasODeclaradas := true,
      cuantiaCalculadaSobreLosModulos := true, detalleDeOtrosIngresos := true } = true := by decide
example : DispensadoDeLibrosYRegistros false = true := by decide
example : DispensadoDeLibrosYRegistros true = false := by decide

/-- [RLGS 76.1.a] Sin unidades físicas medibles no hay régimen de módulos. -/
theorem sin_unidades_fisicas_no_hay_modulos (r : RequisitosDeLosModulos)
    (h : r.medibleEnUnidadesFisicas = false) : CabeElRegimenDeModulos r = false := by
  unfold CabeElRegimenDeModulos
  simp [h]

/-- [RLGS 76.1.b] Sin evidencia del valor de mercado tampoco: el módulo no puede ser un precio
inventado. -/
theorem sin_valor_de_mercado_no_hay_modulos (r : RequisitosDeLosModulos)
    (h : r.existeEvidenciaDeValorDeMercado = false) : CabeElRegimenDeModulos r = false := by
  unfold CabeElRegimenDeModulos
  simp [h]

/-- [RLGS 77.1] Los módulos plurianuales sin forma de actualización no están regularizados. -/
theorem el_modulo_plurianual_necesita_forma_de_actualizacion (r : RequisitosDeLosModulos)
    (hp : r.plurianual = true) (ha : r.lasBasesIndicanLaFormaDeActualizacion = false) :
    ModulosRegularizados r = false := by
  unfold ModulosRegularizados
  simp [hp, ha]

/-- [RLGS 77.2] La modificación sobrevenida sin revisión del módulo deja el régimen sin regularizar. -/
theorem la_modificacion_sobrevenida_exige_revision (r : RequisitosDeLosModulos)
    (hm : r.hayModificacionSobrevenida = true) (hr : r.revisadoTrasModificacionSobrevenida = false) :
    ModulosRegularizados r = false := by
  unfold ModulosRegularizados
  simp [hm, hr]

/-- [RLGS 76.1.c] El importe del módulo crece con las unidades: con parte fija de 1.000 euros y parte
variable de 200, dos unidades dan 1.400 y cinco, 2.000. -/
theorem el_modulo_crece_con_las_unidades :
    importeDelModulo (euros 1000) (euros 200) 2 = euros 1400
      ∧ importeDelModulo (euros 1000) (euros 200) 5 = euros 2000 := by decide

/-- [RLGS 78.2.b] La cuantía sobre módulos de dos líneas de 1.000 euros por 3 unidades y 500 euros por
2 unidades es de 4.000 euros. -/
theorem la_cuantia_por_modulos_suma_las_lineas :
    cuantiaSobreLosModulos [euros 1000, euros 500] [3, 2] = euros 4000 := by decide

/-- [RLGS 79] La dispensa de libros y registros cede ante la previsión expresa de las bases. -/
theorem las_bases_pueden_exigir_los_libros : DispensadoDeLibrosYRegistros true = false := by decide

/-! ## Justificación mediante estados contables (art. 80) -/

/-- [RLGS 80] Datos de la justificación mediante estados contables. -/
structure JustificacionPorEstadosContables where
  /-- [RLGS 80] Que las bases la prevean. -/
  lasBasesLaPreven : Bool := false
  /-- [RLGS 80.1.a] Que la información necesaria se deduzca directamente de los estados financieros de
  obligada preparación. -/
  seDeduceDeLosEstadosFinancieros : Bool := false
  /-- [RLGS 80.1.b] Que la información contable haya sido auditada conforme al ordenamiento del
  beneficiario. -/
  informacionContableAuditada : Bool := false
  /-- [RLGS 80.3] Que el alcance de la auditoría se considere suficiente. -/
  alcanceDeLaAuditoriaSuficiente : Bool := true
  /-- [RLGS 80.3] Que las bases fijen el alcance adicional cuando no lo sea. -/
  lasBasesFijanElAlcanceAdicional : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 80.1] Cabe justificar con estados contables cuando las bases lo prevén, la información se
deduce de los estados financieros y la contabilidad está auditada. -/
def CabeLaJustificacionPorEstadosContables (e : JustificacionPorEstadosContables) : Bool :=
  e.lasBasesLaPreven && e.seDeduceDeLosEstadosFinancieros && e.informacionContableAuditada

/-- [RLGS 80.3] Cuando el alcance de la auditoría no se considera suficiente, hace falta el alcance
adicional de la revisión. -/
def ExigeAlcanceAdicional (e : JustificacionPorEstadosContables) : Bool :=
  !e.alcanceDeLaAuditoriaSuficiente

/-- [RLGS 80.3] El alcance adicional está previsto cuando las bases lo fijan. -/
def AlcanceAdicionalPrevisto (e : JustificacionPorEstadosContables) : Bool :=
  e.lasBasesFijanElAlcanceAdicional

/-- [RLGS 80.3] La retribución adicional del auditor puede ser gasto subvencionable cuando las bases lo
establecen y hasta el límite que fijen. -/
def EsSubvencionableLaRetribucionAdicional (lasBasesLoEstablecen : Bool) : Bool := lasBasesLoEstablecen

example : CabeLaJustificacionPorEstadosContables
    { lasBasesLaPreven := true, seDeduceDeLosEstadosFinancieros := true,
      informacionContableAuditada := true } = true := by decide
example : CabeLaJustificacionPorEstadosContables
    { lasBasesLaPreven := true, seDeduceDeLosEstadosFinancieros := true } = false := by decide
example : ExigeAlcanceAdicional {} = false := by decide
example : ExigeAlcanceAdicional { alcanceDeLaAuditoriaSuficiente := false } = true := by decide

/-- [RLGS 80.1.b] Sin auditoría de la información contable no cabe la justificación por estados
contables. -/
theorem sin_auditoria_no_hay_estados_contables (e : JustificacionPorEstadosContables)
    (h : e.informacionContableAuditada = false) :
    CabeLaJustificacionPorEstadosContables e = false := by
  unfold CabeLaJustificacionPorEstadosContables
  simp [h]

/-- [RLGS 80.3] Si el alcance no basta, hace falta el alcance adicional de las bases. -/
theorem el_alcance_insuficiente_exige_alcance_adicional (e : JustificacionPorEstadosContables)
    (h : e.alcanceDeLaAuditoriaSuficiente = false) :
    ExigeAlcanceAdicional e = true := by
  unfold ExigeAlcanceAdicional
  simp [h]

/-- [RLGS 80.3] Cuando el alcance es suficiente no hace falta alcance adicional. -/
theorem con_alcance_suficiente_no_hace_falta_mas (e : JustificacionPorEstadosContables)
    (h : e.alcanceDeLaAuditoriaSuficiente = true) : ExigeAlcanceAdicional e = false := by
  unfold ExigeAlcanceAdicional
  simp [h]

/-! ## Plazos de justificación, ampliación y subsanación (arts. 70 y 71) -/

/-- [RLGS 70.1] Ampliación máxima del plazo de justificación: la mitad del plazo establecido. -/
def diasDeAmpliacionMaxima (plazoEstablecidoEnDias : Nat) (c : Criterios := {}) : Nat :=
  if c.laMitadDelPlazoSeRedondeaAlAlza then (plazoEstablecidoEnDias + 1) / 2
  else plazoEstablecidoEnDias / 2

/-- [RLGS 70.1] Datos de la ampliación del plazo de justificación. -/
structure AmpliacionDelPlazo where
  /-- Días del plazo establecido para justificar. -/
  plazoEstablecidoEnDias : Nat := 0
  /-- Días de ampliación concedidos. -/
  diasDeAmpliacion : Nat := 0
  /-- [RLGS 70.1] Que las bases reguladoras contengan un precepto en contra. -/
  lasBasesLoProhiben : Bool := false
  /-- [RLGS 70.1] Que la ampliación perjudique derechos de tercero. -/
  perjudicaDerechosDeTercero : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 70.1] Procede la ampliación cuando las bases no la prohiben, no perjudica derechos de tercero
y no excede de la mitad del plazo establecido. -/
def ProcedeLaAmpliacion (a : AmpliacionDelPlazo) (c : Criterios := {}) : Bool :=
  !a.lasBasesLoProhiben && !a.perjudicaDerechosDeTercero
    && a.diasDeAmpliacion ≤ diasDeAmpliacionMaxima a.plazoEstablecidoEnDias c

/-- [RLGS 70.1] Plazo total de justificación con la ampliación concedida. -/
def plazoTotalDeJustificacion (a : AmpliacionDelPlazo) : Nat :=
  a.plazoEstablecidoEnDias + a.diasDeAmpliacion

/-- [RLGS 70.3] Plazo improrrogable del requerimiento para presentar la justificación: quince días. -/
def diasDelRequerimientoDeJustificacion : Nat := 15

/-- [RLGS 70.3] [RLGS 92.1] Situación de la justificación transcurrido el plazo. -/
structure JustificacionFueraDePlazo where
  /-- [RLGS 70.3] Que se haya presentado dentro del plazo establecido. -/
  presentadaEnElPlazoEstablecido : Bool := false
  /-- [RLGS 70.3] Que el órgano concedente haya requerido al beneficiario. -/
  requeridoPorElOrgano : Bool := false
  /-- [RLGS 70.3] Que se haya presentado dentro del plazo adicional de quince días. -/
  presentadaEnElPlazoAdicional : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 70.3] [RLGS 92.1] Procede el reintegro cuando, requerido el beneficiario, no presenta la
justificación en el plazo adicional de quince días. -/
def ProcedeElReintegroPorFaltaDeJustificacion (j : JustificacionFueraDePlazo) : Bool :=
  !j.presentadaEnElPlazoEstablecido && j.requeridoPorElOrgano && !j.presentadaEnElPlazoAdicional

/-- [RLGS 70.3] La presentación en el plazo adicional no exime de las sanciones que correspondan. -/
def PresentarseEnElPlazoAdicionalEximeDeSancion : Bool := false

/-- [RLGS 70.3] El plazo adicional del requerimiento es improrrogable: a los quince días se está en
plazo y a los dieciséis ya no. -/
def SePresentaDentroDelPlazoAdicional (diasEmpleados : Nat) : Bool :=
  diasEmpleados ≤ diasDelRequerimientoDeJustificacion

/-- [RLGS 71.2] Plazo para corregir los defectos subsanables de la justificación: diez días. -/
def diasParaCorregirLosDefectos : Nat := 10

/-- [RLGS 71.2] Datos de la subsanación de defectos de la justificación. -/
structure SubsanacionDeDefectos where
  /-- [RLGS 71.2] Que el órgano competente aprecie un defecto subsanable. -/
  apreciaDefectoSubsanable : Bool := false
  /-- [RLGS 71.2] Que el beneficiario haya corregido el defecto. -/
  corregidoElDefecto : Bool := false
  /-- Días empleados en corregir. -/
  diasEmpleadosEnCorregir : Nat := 0
  deriving Repr, DecidableEq

/-- [RLGS 71.2] La corrección es tempestiva cuando se hace dentro de los diez días. -/
def SubsanacionEnPlazo (s : SubsanacionDeDefectos) : Bool :=
  s.corregidoElDefecto && s.diasEmpleadosEnCorregir ≤ diasParaCorregirLosDefectos

/-- [RLGS 71.2] La justificación queda subsanada cuando no hay defecto apreciado o cuando se corrige en
plazo. -/
def JustificacionSubsanada (s : SubsanacionDeDefectos) : Bool :=
  !s.apreciaDefectoSubsanable || SubsanacionEnPlazo s

example : diasDeAmpliacionMaxima 60 = 30 := by decide
example : diasDeAmpliacionMaxima 5 = 2 := by decide
example : diasDeAmpliacionMaxima 5 { laMitadDelPlazoSeRedondeaAlAlza := true } = 3 := by decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = true := by
  decide
example : ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 31 } = false := by
  decide
example : ProcedeLaAmpliacion
    { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30, perjudicaDerechosDeTercero := true } =
      false := by decide
example : plazoTotalDeJustificacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = 90 := by
  decide
example : ProcedeElReintegroPorFaltaDeJustificacion { requeridoPorElOrgano := true } = true := by decide
example : ProcedeElReintegroPorFaltaDeJustificacion
    { requeridoPorElOrgano := true, presentadaEnElPlazoAdicional := true } = false := by decide
example : ProcedeElReintegroPorFaltaDeJustificacion
    { requeridoPorElOrgano := true, presentadaEnElPlazoEstablecido := true } = false := by decide
example : SubsanacionEnPlazo { corregidoElDefecto := true, diasEmpleadosEnCorregir := 10 } = true := by
  decide
example : SubsanacionEnPlazo { corregidoElDefecto := true, diasEmpleadosEnCorregir := 11 } = false := by
  decide
example : JustificacionSubsanada {} = true := by decide
example : JustificacionSubsanada { apreciaDefectoSubsanable := true } = false := by decide

/-- [RLGS 70.1] La ampliación concedida nunca pasa de la mitad del plazo: si procede, los días
concedidos caben en el máximo. -/
theorem la_ampliacion_no_excede_de_la_mitad (a : AmpliacionDelPlazo) (c : Criterios)
    (h : ProcedeLaAmpliacion a c = true) :
    a.diasDeAmpliacion ≤ diasDeAmpliacionMaxima a.plazoEstablecidoEnDias c := by
  by_cases hle : a.diasDeAmpliacion ≤ diasDeAmpliacionMaxima a.plazoEstablecidoEnDias c
  · exact hle
  · simp [ProcedeLaAmpliacion, hle] at h

/-- [RLGS 70.1] Con un plazo de 60 días, 30 de ampliación proceden y 31 no. -/
theorem la_mitad_de_sesenta_dias_es_treinta :
    ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 30 } = true
      ∧ ProcedeLaAmpliacion { plazoEstablecidoEnDias := 60, diasDeAmpliacion := 31 } = false := by
  decide

/-- [RLGS 70.1] Una ampliación que perjudica derechos de tercero no procede aunque quepa en la mitad
del plazo. -/
theorem la_ampliacion_que_perjudica_a_terceros_no_procede (a : AmpliacionDelPlazo) (c : Criterios)
    (h : a.perjudicaDerechosDeTercero = true) : ProcedeLaAmpliacion a c = false := by
  unfold ProcedeLaAmpliacion
  simp [h]

/-- [RLGS 70.1] Un precepto en contra de las bases impide la ampliación. -/
theorem el_precepto_en_contra_de_las_bases_impide_ampliar (a : AmpliacionDelPlazo) (c : Criterios)
    (h : a.lasBasesLoProhiben = true) : ProcedeLaAmpliacion a c = false := by
  unfold ProcedeLaAmpliacion
  simp [h]

/-- [RLGS 70.1] Sin días de ampliación, el plazo total es el establecido. -/
theorem sin_ampliacion_el_plazo_no_crece (a : AmpliacionDelPlazo) (h : a.diasDeAmpliacion = 0) :
    plazoTotalDeJustificacion a = a.plazoEstablecidoEnDias := by
  unfold plazoTotalDeJustificacion
  rw [h]
  exact Nat.add_zero _

/-- [RLGS 70.3] [RLGS 92.1] Sin el requerimiento previo no procede el reintegro por falta de
justificación, aunque no se haya presentado nada en plazo. -/
theorem sin_requerimiento_no_hay_reintegro_por_falta_de_justificacion
    (j : JustificacionFueraDePlazo) (hp : j.presentadaEnElPlazoEstablecido = false)
    (hr : j.requeridoPorElOrgano = false) : ProcedeElReintegroPorFaltaDeJustificacion j = false := by
  unfold ProcedeElReintegroPorFaltaDeJustificacion
  simp [hp, hr]

/-- [RLGS 70.3] Presentada la justificación en el plazo adicional, no procede el reintegro por falta de
justificación, aunque la presentación tardía no libre de sanción. -/
theorem la_presentacion_en_el_plazo_adicional_evita_el_reintegro (j : JustificacionFueraDePlazo)
    (h : j.presentadaEnElPlazoAdicional = true) :
    ProcedeElReintegroPorFaltaDeJustificacion j = false := by
  unfold ProcedeElReintegroPorFaltaDeJustificacion
  simp [h]

/-- [RLGS 70.3] La presentación en el plazo adicional no exime de las sanciones de la Ley. -/
theorem presentarse_en_el_plazo_adicional_no_evita_la_sancion :
    PresentarseEnElPlazoAdicionalEximeDeSancion = false := by decide

example : SePresentaDentroDelPlazoAdicional 15 = true := by decide
example : SePresentaDentroDelPlazoAdicional 16 = false := by decide

/-- [RLGS 70.3] El plazo adicional del requerimiento es de quince días y no admite prórroga: el día
dieciséis la justificación ya no está en plazo. -/
theorem el_plazo_adicional_del_requerimiento_es_improrrogable :
    SePresentaDentroDelPlazoAdicional 15 = true
      ∧ SePresentaDentroDelPlazoAdicional 16 = false := by decide

/-- [RLGS 71.2] El plazo para corregir los defectos subsanables es de diez días. -/
theorem el_plazo_de_subsanacion_es_de_diez_dias : diasParaCorregirLosDefectos = 10 := by decide

/-- [RLGS 71.2] Un defecto apreciado y no corregido deja la justificación sin subsanar. -/
theorem un_defecto_no_corregido_deja_la_justificacion_sin_subsanar (s : SubsanacionDeDefectos)
    (h : s.apreciaDefectoSubsanable = true) (hc : s.corregidoElDefecto = false) :
    JustificacionSubsanada s = false := by
  unfold JustificacionSubsanada SubsanacionEnPlazo
  simp [h, hc]

/-- [RLGS 71.2] Corregido el día once, la subsanación llega tarde: el plazo es de diez días. -/
theorem la_correccion_el_dia_once_llega_tarde :
    SubsanacionEnPlazo { corregidoElDefecto := true, diasEmpleadosEnCorregir := 11 } = false := by
  decide

/-! ## Reintegro: criterios de graduación (art. 91) -/

/-- [RLGS 91.1] Objetivos, actividades y proyectos comprometidos y efectivamente cumplidos. -/
structure ObjetivosDeLaSubvencion where
  /-- Número de objetivos, actividades o proyectos comprometidos. -/
  comprometidos : Nat := 0
  /-- Número de los cumplidos. -/
  cumplidos : Nat := 0
  deriving Repr, DecidableEq

/-- [RLGS 91.1] Hay incumplimiento cuando no se han cumplido todos y cada uno de los objetivos. -/
def HayIncumplimiento (o : ObjetivosDeLaSubvencion) : Bool := o.cumplidos < o.comprometidos

/-- [RLGS 91.1] Importe del reintegro: el que fijan los criterios de graduación de las bases, sin pasar
de la subvención percibida, porque el reintegro es total o parcial. -/
def importeDelReintegroPorIncumplimiento (subvencionPercibida importeSegunLasBases : Centimos) :
    Centimos :=
  minCentimos subvencionPercibida importeSegunLasBases

example : HayIncumplimiento { comprometidos := 3, cumplidos := 3 } = false := by decide
example : HayIncumplimiento { comprometidos := 3, cumplidos := 2 } = true := by decide
example : importeDelReintegroPorIncumplimiento (euros 50000) (euros 30000) = euros 30000 := by decide
example : importeDelReintegroPorIncumplimiento (euros 50000) (euros 70000) = euros 50000 := by decide

/-- [RLGS 91.1] Cumplidos tres de cuatro objetivos hay incumplimiento: el precepto exige cumplir todos
y cada uno. -/
theorem cumplir_tres_de_cuatro_objetivos_es_incumplir :
    HayIncumplimiento { comprometidos := 4, cumplidos := 3 } = true := by decide

/-- [RLGS 91.1] El reintegro nunca excede de la subvención percibida, aunque las bases gradúen el
incumplimiento por encima. -/
theorem el_reintegro_no_excede_de_la_subvencion (subvencionPercibida importeSegunLasBases : Centimos) :
    importeDelReintegroPorIncumplimiento subvencionPercibida importeSegunLasBases ≤
      subvencionPercibida := by
  unfold importeDelReintegroPorIncumplimiento
  exact minCentimos_le_izq subvencionPercibida importeSegunLasBases

/-- [RLGS 91.2] Distribución de la subvención entre conceptos de distinta naturaleza. -/
structure DistribucionPorConceptos where
  /-- Importes concedidos para cada concepto. -/
  concedidos : List Centimos := []
  /-- Importes ejecutados en cada concepto, en el mismo orden. -/
  ejecutados : List Centimos := []
  /-- [RLGS 91.2] Que las bases o la resolución de concesión admitan la compensación. -/
  seAdmiteLaCompensacion : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 91.2] Importe ejecutado que computa: el de cada concepto hasta lo concedido en él, salvo que
se admita la compensación, en cuyo caso computa todo lo ejecutado. -/
def importeEjecutadoComputable (d : DistribucionPorConceptos) : Centimos :=
  if d.seAdmiteLaCompensacion then sumaCentimos d.ejecutados
  else sumaCentimos (d.concedidos.zipWith (fun concedido ejecutado => minCentimos concedido ejecutado)
    d.ejecutados)

example : importeEjecutadoComputable
    { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30] } = euros 130 := by decide
example : importeEjecutadoComputable
    { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30],
      seAdmiteLaCompensacion := true } = euros 150 := by decide
example : importeEjecutadoComputable {} = 0 := by decide

/-- [RLGS 91.2] Sin compensación, el exceso de un concepto no cubre el defecto de otro: con 100 y 50
concedidos y 120 y 30 ejecutados computan 130, no 150. -/
theorem sin_compensacion_el_exceso_no_cubre_el_defecto :
    importeEjecutadoComputable
        { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30] } = euros 130
      ∧ importeEjecutadoComputable
        { concedidos := [euros 100, euros 50], ejecutados := [euros 120, euros 30],
          seAdmiteLaCompensacion := true } = euros 150 := by decide

/-- [RLGS 91.2] Si las bases no prevén la compensación, cada concepto computa por lo concedido. -/
theorem sin_compensacion_manda_lo_concedido (d : DistribucionPorConceptos)
    (h : d.seAdmiteLaCompensacion = false) :
    importeEjecutadoComputable d =
      sumaCentimos (d.concedidos.zipWith (fun concedido ejecutado => minCentimos concedido ejecutado)
        d.ejecutados) := by
  unfold importeEjecutadoComputable
  rw [ite_eq_right (by simp [h])]

/-- [RLGS 91.3] [RLGS 32.1] La cuenta del reintegro proporcional del art. 91.3 en los casos del
art. 32.1: la parte de la subvención que corresponde al coste no ejecutado. El art. 91.3 la abre solo
cuando la subvención se calcula como porcentaje del coste final, de modo que el predicado que decide
qué se reintegra es `reintegroPorDesviacionDelCoste`. -/
def importeProporcionalAlCosteEfectivo (subvencion costePresupuestado costeEfectivo : Centimos) :
    Centimos :=
  if costePresupuestado ≤ costeEfectivo then 0
  else subvencion * (costePresupuestado - costeEfectivo) / costePresupuestado

example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 100000) = 0 := by
  decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 80000) = euros 10000 :=
  by decide
example : importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) 0 = euros 50000 := by decide

/-- [RLGS 91.3] Ejecutado todo el presupuesto, no hay reintegro proporcional. -/
theorem sin_desviacion_no_hay_reintegro_proporcional (subvencion presupuestado : Centimos) :
    importeProporcionalAlCosteEfectivo subvencion presupuestado presupuestado = 0 := by
  unfold importeProporcionalAlCosteEfectivo
  simp

/-- [RLGS 91.3] Con un presupuesto de 100.000 ejecutado en 80.000, una subvención de 50.000 calculada
como porcentaje del coste final se reintegra en 10.000: la quinta parte del coste no ejecutado. -/
theorem la_desviacion_del_veinte_por_ciento_reintegra_la_quinta_parte :
    importeProporcionalAlCosteEfectivo (euros 50000) (euros 100000) (euros 80000) = euros 10000 := by
  decide

/-- [RLGS 32.2] Cuando la aportación pública se fijó como importe cierto, se reintegra solo lo que
rebase el coste total de la actividad. -/
def excesoAReintegrar (financiacionPublica costeTotal : Centimos) : Centimos :=
  restarTruncado financiacionPublica costeTotal

example : excesoAReintegrar (euros 50000) (euros 45000) = euros 5000 := by decide
example : excesoAReintegrar (euros 50000) (euros 60000) = 0 := by decide

/-- [RLGS 32.2] Si el coste total alcanza la financiación pública, no hay exceso que reintegrar. -/
theorem sin_exceso_no_hay_reintegro (f c : Centimos) (h : f ≤ c) : excesoAReintegrar f c = 0 := by
  unfold excesoAReintegrar restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [RLGS 91.3] [RLGS 32.1] [RLGS 32.2] Reintegro por desviación del coste: el proporcional del
art. 91.3 en los casos que abre el art. 32.1 —subvención calculada como porcentaje del coste
final— y, con la aportación fijada como importe cierto, solo el exceso sobre el coste total del
art. 32.2. -/
def reintegroPorDesviacionDelCoste (seCalculaComoPorcentajeDelCosteFinal : Bool)
    (subvencion costePresupuestado costeEfectivo : Centimos) : Centimos :=
  if seCalculaComoPorcentajeDelCosteFinal then
    importeProporcionalAlCosteEfectivo subvencion costePresupuestado costeEfectivo
  else excesoAReintegrar subvencion costeEfectivo

example : reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 80000) =
    euros 10000 := by decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 80000) = 0 := by
  decide
example : reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 100000) = 0 := by
  decide
example : reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 40000) =
    euros 10000 := by decide

/-- [RLGS 91.3] Con la aportación fijada como importe cierto, el art. 91.3 no abre el reintegro
proporcional: 50.000 euros para un presupuesto de 100.000 ejecutado en 80.000 reintegran 0 y no
10.000, porque la diferencia es de cuenta del beneficiario (art. 32.2). -/
theorem con_importe_cierto_la_desviacion_no_reintegra_proporcional :
    reintegroPorDesviacionDelCoste false (euros 50000) (euros 100000) (euros 80000) = 0 := by decide

/-- [RLGS 91.3] Con la aportación calculada como porcentaje del coste final sí hay reintegro
proporcional: los mismos 50.000 euros sobre un presupuesto de 100.000 ejecutado en 80.000 reintegran
10.000. -/
theorem con_porcentaje_del_coste_la_desviacion_reintegra_la_quinta_parte :
    reintegroPorDesviacionDelCoste true (euros 50000) (euros 100000) (euros 80000) = euros 10000 := by
  decide

/-- [RLGS 33.3] Procede exigir el reintegro cuando el beneficiario percibe otra subvención incompatible
sin renunciar a la primera. -/
def ProcedeElReintegroPorIncompatibilidad (percibioOtraIncompatible renuncioALaPrimera : Bool) : Bool :=
  percibioOtraIncompatible && !renuncioALaPrimera

/-- [RLGS 34] Cuota del exceso que corresponde a cada entidad concedente, en proporción a lo que
concedió. -/
def cuotaDelExceso (exceso concedidoPorLaEntidad totalConcedido : Centimos) : Centimos :=
  if totalConcedido = 0 then 0 else exceso * concedidoPorLaEntidad / totalConcedido

/-- [RLGS 34] Cuando el exceso lo advierte la Administración, exige el reintegro del importe total del
exceso hasta el límite de la subvención que ella otorgó. -/
def excesoQueExigeLaAdministracion (exceso subvencionOtorgada : Centimos) : Centimos :=
  minCentimos exceso subvencionOtorgada

example : ProcedeElReintegroPorIncompatibilidad true false = true := by decide
example : ProcedeElReintegroPorIncompatibilidad true true = false := by decide
example : cuotaDelExceso (euros 1000) (euros 30000) (euros 60000) = euros 500 := by decide
example : cuotaDelExceso (euros 1000) 0 0 = 0 := by decide
example : excesoQueExigeLaAdministracion (euros 40000) (euros 30000) = euros 30000 := by decide

/-- [RLGS 33.3] Haber renunciado a la subvención incompatible excluye el reintegro del apartado 3. -/
theorem con_renuncia_no_hay_reintegro_por_incompatibilidad (p : Bool) :
    ProcedeElReintegroPorIncompatibilidad p true = false := by cases p <;> decide

/-- [RLGS 34] La cuota del exceso es proporcional a lo concedido: con 30.000 de 60.000 y un exceso de
100.000, la cuota es 50.000 y no 100.000. -/
theorem la_cuota_del_exceso_es_proporcional :
    cuotaDelExceso (euros 100000) (euros 30000) (euros 60000) = euros 50000 := by decide

/-- [RLGS 34] El exceso que exige la Administración se limita a la subvención que ella otorgó. -/
theorem la_administracion_solo_exige_hasta_su_subvencion (e s : Centimos) :
    excesoQueExigeLaAdministracion e s ≤ s := by
  unfold excesoQueExigeLaAdministracion
  exact minCentimos_le_der e s

/-! ## Justificación indebida (art. 92) -/

/-- [RLGS 92.2] Supuestos en que se entiende incumplida la obligación de justificar. -/
inductive SupuestoDeJustificacionIndebida where
  /-- [RLGS 92.2] Gastos que no responden a la actividad subvencionada. -/
  | noRespondeALaActividad
  /-- [RLGS 92.2] Gastos que no supusieron un coste susceptible de subvención. -/
  | noEsCosteSusceptibleDeSubvencion
  /-- [RLGS 92.2] Gastos ya financiados por otras subvenciones o recursos. -/
  | yaFinanciadoPorOtrasSubvenciones
  /-- [RLGS 92.2] Gastos justificados con documentos que no reflejan la realidad de las operaciones. -/
  | documentoQueNoReflejaLaRealidad
  deriving Repr, DecidableEq

/-- [RLGS 92.2] Los cuatro supuestos del precepto. -/
def supuestosDeJustificacionIndebida : List SupuestoDeJustificacionIndebida :=
  [.noRespondeALaActividad, .noEsCosteSusceptibleDeSubvencion, .yaFinanciadoPorOtrasSubvenciones,
    .documentoQueNoReflejaLaRealidad]

/-- [RLGS 92.2] Un gasto de la justificación con los datos del apartado 2. -/
structure GastoEnLaJustificacion where
  /-- [RLGS 92.2] Que responda a la actividad subvencionada. -/
  respondeALaActividad : Bool := true
  /-- [RLGS 92.2] Que sea un coste susceptible de subvención. -/
  esCosteSusceptibleDeSubvencion : Bool := true
  /-- [RLGS 92.2] Que no esté ya financiado por otras subvenciones o recursos. -/
  financiadoPorOtrasSubvenciones : Bool := false
  /-- [RLGS 92.2] Que el documento refleje la realidad de la operación. -/
  elDocumentoReflejaLaRealidad : Bool := true
  /-- Importe de la subvención correspondiente al gasto. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [RLGS 92.2] La justificación del gasto es indebida en cualquiera de los cuatro supuestos. -/
def JustificacionIndebida (g : GastoEnLaJustificacion) : Bool :=
  !g.respondeALaActividad || !g.esCosteSusceptibleDeSubvencion || g.financiadoPorOtrasSubvenciones
    || !g.elDocumentoReflejaLaRealidad

/-- [RLGS 92.3] Importe a reintegrar: la subvención correspondiente a cada gasto indebidamente
justificado. -/
def importeAReintegrarPorLaJustificacion (gastos : List GastoEnLaJustificacion) : Centimos :=
  sumaCentimos ((gastos.filter JustificacionIndebida).map (fun g => g.importe))

example : JustificacionIndebida {} = false := by decide
example : JustificacionIndebida { financiadoPorOtrasSubvenciones := true } = true := by decide
example : JustificacionIndebida { elDocumentoReflejaLaRealidad := false } = true := by decide
example : supuestosDeJustificacionIndebida.length = 4 := by decide
example : importeAReintegrarPorLaJustificacion
    [{ importe := euros 1000 }, { importe := euros 2000, financiadoPorOtrasSubvenciones := true }] =
  euros 2000 := by decide
example : importeAReintegrarPorLaJustificacion
    [{ importe := euros 1000 }, { importe := euros 2000 }] = 0 := by decide

/-- [RLGS 92.2] El precepto enumera cuatro supuestos de justificación indebida. -/
theorem art92_2_enumera_cuatro_supuestos : supuestosDeJustificacionIndebida.length = 4 := by decide

/-- [RLGS 92.3] Solo se reintegra el gasto indebidamente justificado: de 1.000 y 2.000 euros, si el
segundo está ya financiado por otra subvención, se reintegran 2.000. -/
theorem solo_se_reintegra_el_gasto_indebido :
    importeAReintegrarPorLaJustificacion
        [{ importe := euros 1000 },
          { importe := euros 2000, financiadoPorOtrasSubvenciones := true }] = euros 2000 := by decide

/-- [RLGS 92.2] Un gasto que no responde a la actividad subvencionada hace indebida su justificación. -/
theorem el_gasto_ajeno_a_la_actividad_es_indebido (g : GastoEnLaJustificacion)
    (h : g.respondeALaActividad = false) : JustificacionIndebida g = true := by
  unfold JustificacionIndebida
  simp [h]

/-- [RLGS 92.2] Un gasto ya financiado por otras subvenciones o recursos también es justificación
indebida. -/
theorem el_gasto_ya_financiado_es_indebido (g : GastoEnLaJustificacion)
    (h : g.financiadoPorOtrasSubvenciones = true) : JustificacionIndebida g = true := by
  unfold JustificacionIndebida
  simp [h]

/-! ## Medidas de difusión y reintegro (arts. 31.3 y 93) -/

/-- [RLGS 31.3.a] [RLGS 31.3.b] Plazo máximo para adoptar las medidas de difusión o las alternativas
que proponga la Administración: quince días. -/
def diasParaAdoptarLasMedidasDeDifusion : Nat := 15

/-- [RLGS 31.3.a] [RLGS 31.3.b] Las medidas de difusión se adoptan en plazo si se adoptan dentro de
los quince días del requerimiento. -/
def SeAdoptanLasMedidasDeDifusionEnPlazo (diasEmpleados : Nat) : Bool :=
  diasEmpleados ≤ diasParaAdoptarLasMedidasDeDifusion

/-- [RLGS 31.3] [RLGS 93] Datos de las medidas de difusión de la financiación pública. -/
structure MedidasDeDifusion where
  /-- [RLGS 31.1] Que el beneficiario adopte las medidas establecidas en las bases. -/
  adoptaLasMedidasDeLasBases : Bool := false
  /-- [RLGS 31.3.b] Que adopte las medidas alternativas propuestas por el órgano concedente. -/
  adoptaLasMedidasAlternativas : Bool := false
  /-- [RLGS 31.3.a] Que el órgano concedente haya requerido al beneficiario. -/
  requeridoPorElOrgano : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 93] Procede el reintegro cuando el beneficiario no adopta las medidas de las bases ni las
alternativas propuestas por la Administración. -/
def ProcedeElReintegroPorFaltaDeDifusion (m : MedidasDeDifusion) : Bool :=
  !m.adoptaLasMedidasDeLasBases && !m.adoptaLasMedidasAlternativas

/-- [RLGS 31.3.a] No puede acordarse el reintegro sin haber requerido antes al beneficiario para que
adopte las medidas de difusión. -/
def SePuedeAcordarElReintegroPorDifusion (requerimientoCumplido : Bool) : Bool :=
  requerimientoCumplido

example : ProcedeElReintegroPorFaltaDeDifusion {} = true := by decide
example : ProcedeElReintegroPorFaltaDeDifusion { adoptaLasMedidasDeLasBases := true } = false := by decide
example : ProcedeElReintegroPorFaltaDeDifusion { adoptaLasMedidasAlternativas := true } = false := by
  decide
example : SePuedeAcordarElReintegroPorDifusion false = false := by decide

example : SeAdoptanLasMedidasDeDifusionEnPlazo 15 = true := by decide
example : SeAdoptanLasMedidasDeDifusionEnPlazo 16 = false := by decide

/-- [RLGS 93] Basta con adoptar una de las dos clases de medidas para que no proceda el reintegro. -/
theorem basta_una_de_las_dos_clases_de_medidas :
    ProcedeElReintegroPorFaltaDeDifusion { adoptaLasMedidasDeLasBases := true } = false
      ∧ ProcedeElReintegroPorFaltaDeDifusion { adoptaLasMedidasAlternativas := true } = false := by
  decide

/-- [RLGS 31.3.a] Sin el requerimiento previo no puede acordarse el reintegro por falta de difusión. -/
theorem sin_requerimiento_no_se_acuerda_el_reintegro_por_difusion (requerido : Bool)
    (h : requerido = false) : SePuedeAcordarElReintegroPorDifusion requerido = false := by
  unfold SePuedeAcordarElReintegroPorDifusion
  exact h

/-- [RLGS 93] Quien no ha adoptado ninguna de las dos clases de medidas sí incurre en el reintegro. -/
theorem sin_medidas_de_difusion_procede_el_reintegro :
    ProcedeElReintegroPorFaltaDeDifusion {} = true := by decide

/-! ## Pérdida del derecho al cobro (art. 89) -/

/-- [RLGS 89.1] La pérdida del derecho al cobro, total o parcial, procede por falta de justificación o
por concurrir alguna causa del art. 37 de la Ley. -/
def ProcedeLaPerdidaDelDerechoAlCobro (faltaDeJustificacion : Bool)
    (causas : List CausaDeReintegro) : Bool :=
  faltaDeJustificacion || !causas.isEmpty

example : ProcedeLaPerdidaDelDerechoAlCobro true [] = true := by decide
example : ProcedeLaPerdidaDelDerechoAlCobro false [.incumplimientoDelObjetivo] = true := by decide
example : ProcedeLaPerdidaDelDerechoAlCobro false [] = false := by decide

/-- [RLGS 89.1] Sin falta de justificación ni causa de reintegro no hay pérdida del derecho al cobro. -/
theorem sin_falta_ni_causa_no_se_pierde_el_derecho :
    ProcedeLaPerdidaDelDerechoAlCobro false [] = false := by decide

/-- [RLGS 89.1] Cualquier causa del art. 37 de la Ley hace perder el derecho al cobro. -/
theorem cualquier_causa_del_art37_hace_perder_el_derecho (c : CausaDeReintegro) :
    ProcedeLaPerdidaDelDerechoAlCobro false [c] = true := by
  unfold ProcedeLaPerdidaDelDerechoAlCobro
  simp

/-- [RLGS 89.1] La falta de justificación basta por sí sola para la pérdida del derecho al cobro. -/
theorem la_falta_de_justificacion_basta_para_perder_el_derecho (causas : List CausaDeReintegro) :
    ProcedeLaPerdidaDelDerechoAlCobro true causas = true := by
  unfold ProcedeLaPerdidaDelDerechoAlCobro
  simp

/-! ## Procedimiento de reintegro: reglas generales (art. 94) -/

/-- [RLGS 94.1] [RLGS 94.4] Datos del acuerdo de inicio y de la resolución del procedimiento de
reintegro. -/
structure AcuerdoDeInicioDelReintegro where
  /-- [RLGS 94.1] [RLGS 94.4] Causa que determina el inicio, de las previstas en el art. 37 de la
  Ley. -/
  causa : Option CausaDeReintegro := none
  /-- [RLGS 94.1] [RLGS 94.4] Número de obligaciones incumplidas que se identifican. -/
  obligacionesIncumplidas : Nat := 0
  /-- [RLGS 94.1] [RLGS 94.4] Importe de la subvención afectado. -/
  importeAfectado : Centimos := 0
  /-- [RLGS 94.4] Liquidación de los intereses de demora. -/
  liquidacionDeIntereses : Centimos := 0
  /-- [RLGS 94.4] Que se identifique al obligado al reintegro. -/
  obligadoIdentificado : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 94.1] El acuerdo de inicio indica la causa, las obligaciones incumplidas y el importe de la
subvención afectado. -/
def AcuerdoDeInicioCompleto (a : AcuerdoDeInicioDelReintegro) : Bool :=
  a.causa.isSome && 0 < a.obligacionesIncumplidas && 0 < a.importeAfectado

/-- [RLGS 94.4] La resolución identifica al obligado, las obligaciones incumplidas, la causa del
art. 37 de la Ley y el importe a reintegrar con los intereses de demora. -/
def ResolucionCompleta (a : AcuerdoDeInicioDelReintegro) : Bool :=
  a.obligadoIdentificado && a.causa.isSome && 0 < a.obligacionesIncumplidas && 0 < a.importeAfectado

/-- [RLGS 94.2] Plazo para alegar desde la notificación del acuerdo de inicio: quince días. -/
def diasDeAlegacionesEnElReintegro : Nat := 15

/-- [RLGS 94.3] El inicio del procedimiento interrumpe el plazo de prescripción de la Ley. -/
def ElInicioInterrumpeLaPrescripcion : Bool := true

/-- [RLGS 94.3] [LGS 39.3] Cómputo de la prescripción tras el acuerdo de inicio: interrumpido y
reiniciado. -/
def computoTrasElInicio (p : ComputoDeLaPrescripcion) : ComputoDeLaPrescripcion :=
  { p with interrumpida := true, aniosHastaLaAccionDeLaAdministracion := 0 }

/-- [RLGS 94.2] Alegaciones dentro de plazo: los días empleados no pasan de quince. -/
def AlegacionesEnPlazo (diasEmpleados : Nat) : Bool := diasEmpleados ≤ diasDeAlegacionesEnElReintegro

example : AcuerdoDeInicioCompleto {} = false := by decide
example : AcuerdoDeInicioCompleto
    { causa := some .incumplimientoDelObjetivo, obligacionesIncumplidas := 1,
      importeAfectado := euros 1000 } = true := by decide
example : AcuerdoDeInicioCompleto
    { obligacionesIncumplidas := 1, importeAfectado := euros 1000 } = false := by decide
example : ResolucionCompleta
    { causa := some .faltaOInsuficienciaDeJustificacion, obligacionesIncumplidas := 2,
      importeAfectado := euros 5000, obligadoIdentificado := true } = true := by decide
example : AlegacionesEnPlazo 15 = true := by decide
example : AlegacionesEnPlazo 16 = false := by decide
example : ElInicioInterrumpeLaPrescripcion = true := by decide

/-- [RLGS 94.1] Sin causa del art. 37 de la Ley el acuerdo de inicio está incompleto. -/
theorem sin_causa_no_hay_acuerdo_de_inicio_completo (a : AcuerdoDeInicioDelReintegro)
    (h : a.causa = none) : AcuerdoDeInicioCompleto a = false := by
  unfold AcuerdoDeInicioCompleto
  simp [h]

/-- [RLGS 94.1] Un acuerdo que no concreta el importe afectado no sirve: el precepto lo exige. -/
theorem sin_importe_afectado_no_hay_acuerdo_completo (a : AcuerdoDeInicioDelReintegro)
    (h : a.importeAfectado = 0) : AcuerdoDeInicioCompleto a = false := by
  unfold AcuerdoDeInicioCompleto
  simp [h]

/-- [RLGS 94.4] Sin identificar al obligado al reintegro la resolución está incompleta. -/
theorem sin_obligado_identificado_no_hay_resolucion_completa (a : AcuerdoDeInicioDelReintegro)
    (h : a.obligadoIdentificado = false) : ResolucionCompleta a = false := by
  unfold ResolucionCompleta
  simp [h]

/-- [RLGS 94.3] [LGS 39] Iniciado el procedimiento, la prescripción está interrumpida y el derecho a
liquidar el reintegro no ha prescrito. -/
theorem el_inicio_interrumpe_la_prescripcion (p : ComputoDeLaPrescripcion) :
    LeyEspanola.Subvenciones.LeyGeneralSubvenciones.Prescrito (computoTrasElInicio p) = false := by
  simp [LeyEspanola.Subvenciones.LeyGeneralSubvenciones.Prescrito, computoTrasElInicio]

/-- [RLGS 94.2] A los dieciséis días la alegación llega fuera del plazo de quince. -/
theorem la_alegacion_el_dia_dieciseis_llega_tarde : AlegacionesEnPlazo 16 = false := by decide

/-! ## Procedimiento de reintegro a propuesta de la Intervención General (art. 96) -/

/-- [RLGS 96.2] [LGS 51] Plazo para acordar el inicio tras recibir el informe de la Intervención
General: un mes. -/
def mesesParaAcordarElInicioTrasElInforme : Nat := 1

/-- [RLGS 96] Datos del informe de control financiero que propone el inicio del reintegro. -/
structure InformeDeLaIntervencion where
  /-- Que el informe proponga el inicio del procedimiento de reintegro. -/
  proponeElInicio : Bool := false
  /-- Que se haya acordado el inicio del procedimiento. -/
  iniciadoElProcedimiento : Bool := false
  /-- Meses transcurridos desde la recepción del informe. -/
  mesesDesdeLaRecepcion : Nat := 0
  /-- [RLGS 96.1] Que el órgano gestor haya manifestado su discrepancia con la incoación. -/
  sePlanteoDiscrepancia : Bool := false
  /-- Que se hubieran adoptado medidas cautelares en el control financiero. -/
  medidasCautelaresAdoptadas : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 96.2] El acuerdo de inicio se adopta dentro del mes siguiente a la recepción del informe. -/
def SeIniciaEnPlazo (i : InformeDeLaIntervencion) : Bool :=
  i.iniciadoElProcedimiento && i.mesesDesdeLaRecepcion ≤ mesesParaAcordarElInicioTrasElInforme

/-- [RLGS 96.4] Transcurre el mes sin iniciar el procedimiento ni plantear la discrepancia. -/
def TranscurreElMesSinIniciar (i : InformeDeLaIntervencion) : Bool :=
  i.proponeElInicio && !i.sePlanteoDiscrepancia && !i.iniciadoElProcedimiento

/-- [RLGS 96.4] Efectos del transcurso del mes sin iniciar el procedimiento ni discrepar. -/
inductive EfectoDelTranscursoDelMes where
  /-- [RLGS 96.4.a] Quedan automáticamente levantadas las medidas cautelares adoptadas. -/
  | seLevantanLasMedidasCautelares
  /-- [RLGS 96.4.b] No se considera interrumpida la prescripción por las actuaciones de control. -/
  | noSeConsideraInterrumpidaLaPrescripcion
  /-- [RLGS 96.4.c] Subsiste la obligación de iniciar el procedimiento de reintegro. -/
  | subsisteLaObligacionDeIniciar
  deriving Repr, DecidableEq

/-- [RLGS 96.4] Los tres efectos del transcurso del mes. -/
def efectosDelTranscursoDelMes : List EfectoDelTranscursoDelMes :=
  [.seLevantanLasMedidasCautelares, .noSeConsideraInterrumpidaLaPrescripcion,
    .subsisteLaObligacionDeIniciar]

/-- [RLGS 96.4.c] El transcurso del mes no libera al órgano gestor de iniciar el procedimiento. -/
def ElOrganoGestorQuedaLiberado : Bool := false

example : SeIniciaEnPlazo { iniciadoElProcedimiento := true } = true := by decide
example : SeIniciaEnPlazo { iniciadoElProcedimiento := true, mesesDesdeLaRecepcion := 2 } = false := by
  decide
example : SeIniciaEnPlazo { mesesDesdeLaRecepcion := 0 } = false := by decide
example : TranscurreElMesSinIniciar { proponeElInicio := true } = true := by decide
example : TranscurreElMesSinIniciar { proponeElInicio := true, iniciadoElProcedimiento := true } = false :=
  by decide
example : TranscurreElMesSinIniciar
    { proponeElInicio := true, sePlanteoDiscrepancia := true } = false := by decide
example : efectosDelTranscursoDelMes.length = 3 := by decide
example : ElOrganoGestorQuedaLiberado = false := by decide

/-- [RLGS 96.2] Iniciado el procedimiento al segundo mes, el acuerdo llega fuera del plazo de un mes. -/
theorem el_inicio_al_segundo_mes_llega_tarde :
    SeIniciaEnPlazo { iniciadoElProcedimiento := true, mesesDesdeLaRecepcion := 2 } = false := by decide

/-- [RLGS 96.4] Planteada la discrepancia, no se produce el efecto del transcurso del mes. -/
theorem la_discrepancia_evita_el_efecto_del_transcurso (i : InformeDeLaIntervencion)
    (h : i.sePlanteoDiscrepancia = true) : TranscurreElMesSinIniciar i = false := by
  unfold TranscurreElMesSinIniciar
  simp [h]

/-- [RLGS 96.4] Iniciado el procedimiento no hay transcurso que aplicar. -/
theorem iniciado_el_procedimiento_no_hay_transcurso (i : InformeDeLaIntervencion)
    (h : i.iniciadoElProcedimiento = true) : TranscurreElMesSinIniciar i = false := by
  unfold TranscurreElMesSinIniciar
  simp [h]

/-- [RLGS 96.4] [RLGS 96.4.c] El transcurso del mes produce tres efectos y no libera al órgano gestor
de iniciar el procedimiento. -/
theorem el_transcurso_del_mes_no_libera_al_organo_gestor :
    efectosDelTranscursoDelMes.length = 3 ∧ ElOrganoGestorQuedaLiberado = false := by decide

/-! ## Alegaciones, informe y resolución (arts. 97 a 101) -/

/-- [RLGS 98.1] Presentadas alegaciones, hace falta el informe de reintegro; sin ellas, el órgano
competente puede resolver sin más trámite. -/
def ExigeElInformeDeReintegro (sePresentaronAlegaciones : Bool) : Bool := sePresentaronAlegaciones

/-- [RLGS 98.2] Datos de la opinión que el órgano gestor debe expresar cuando se presentan
alegaciones. -/
structure OpinionDelOrganoGestor where
  /-- [RLGS 98.2] Que exprese su opinión. -/
  expresaSuOpinion : Bool := false
  /-- [RLGS 98.2] Que indique el importe que considera exigible de reintegro. -/
  indicaElImporteExigible : Bool := false
  /-- [RLGS 98.2] Que su parecer se separe del importe inicialmente exigido. -/
  seSeparaDelImporteInicial : Bool := false
  /-- [RLGS 98.2] Que señale las causas de la separación. -/
  senalaLasCausasDeLaSeparacion : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 98.2] La opinión está completa cuando expresa el parecer del órgano gestor, indica el
importe exigible y, si se separa del inicialmente exigido, señala las causas. -/
def LaOpinionDelOrganoGestorEsCompleta (o : OpinionDelOrganoGestor) : Bool :=
  o.expresaSuOpinion && o.indicaElImporteExigible
    && (!o.seSeparaDelImporteInicial || o.senalaLasCausasDeLaSeparacion)

example : LaOpinionDelOrganoGestorEsCompleta { expresaSuOpinion := true, indicaElImporteExigible := true } =
  true := by decide
example : LaOpinionDelOrganoGestorEsCompleta
    { expresaSuOpinion := true, indicaElImporteExigible := true, seSeparaDelImporteInicial := true } =
      false := by decide
example : LaOpinionDelOrganoGestorEsCompleta
    { expresaSuOpinion := true, indicaElImporteExigible := true, seSeparaDelImporteInicial := true,
      senalaLasCausasDeLaSeparacion := true } = true := by decide

/-- [RLGS 98.2] Separarse del importe inicialmente exigido sin señalar las causas deja la opinión
incompleta. -/
theorem separarse_sin_motivar_deja_la_opinion_incompleta (o : OpinionDelOrganoGestor)
    (hs : o.seSeparaDelImporteInicial = true) (hc : o.senalaLasCausasDeLaSeparacion = false) :
    LaOpinionDelOrganoGestorEsCompleta o = false := by
  unfold LaOpinionDelOrganoGestorEsCompleta
  simp [hs, hc]

/-- [RLGS 98.2] Sin indicar el importe exigible no hay opinión completa, porque es lo que el precepto
pide expresar. -/
theorem sin_importe_exigible_no_hay_opinion_completa (o : OpinionDelOrganoGestor)
    (h : o.indicaElImporteExigible = false) : LaOpinionDelOrganoGestorEsCompleta o = false := by
  unfold LaOpinionDelOrganoGestorEsCompleta
  simp [h]

/-- [RLGS 99.2] Plazo del informe de reintegro: un mes desde la recepción completa de la
documentación. -/
def mesesDelInformeDeReintegro : Nat := 1

/-- [RLGS 99.2] Datos del informe de reintegro. -/
structure InformeDeReintegro where
  /-- Meses transcurridos desde la recepción completa de la documentación. -/
  mesesDesdeLaRecepcionCompleta : Nat := 0
  /-- [RLGS 99.2] Que el informe concrete el importe de reintegro a exigir. -/
  concretaElImporteAExigir : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 99.2] El informe de reintegro es tempestivo dentro del mes siguiente. -/
def InformeDeReintegroEnPlazo (i : InformeDeReintegro) : Bool :=
  i.mesesDesdeLaRecepcionCompleta ≤ mesesDelInformeDeReintegro

/-- [RLGS 100.1] La propuesta de resolución traslada el contenido del informe de reintegro. -/
def LaPropuestaTrasladaElInforme (laPropuestaRecogeElInforme : Bool) : Bool := laPropuestaRecogeElInforme

/-- [RLGS 101.1] [LGS 42.4] Tramitación del procedimiento de reintegro a efectos del plazo máximo de
doce meses. -/
structure TramitacionDelReintegro where
  /-- Meses transcurridos desde el acuerdo de iniciación. -/
  mesesDesdeElAcuerdoDeInicio : Nat := 0
  /-- Que se haya notificado resolución expresa. -/
  resueltaYNotificada : Bool := false
  deriving Repr, DecidableEq

/-- [RLGS 101.1] [LGS 42.4] Transcurridos los doce meses sin resolución expresa notificada, el
procedimiento ha caducado. -/
def Caducado (t : TramitacionDelReintegro) : Bool :=
  !t.resueltaYNotificada
    && plazoMaximoDelProcedimientoDeReintegroEnMeses < t.mesesDesdeElAcuerdoDeInicio

example : ExigeElInformeDeReintegro true = true := by decide
example : ExigeElInformeDeReintegro false = false := by decide
example : InformeDeReintegroEnPlazo { mesesDesdeLaRecepcionCompleta := 1 } = true := by decide
example : InformeDeReintegroEnPlazo { mesesDesdeLaRecepcionCompleta := 2 } = false := by decide
example : LaPropuestaTrasladaElInforme true = true := by decide
example : Caducado { mesesDesdeElAcuerdoDeInicio := 12 } = false := by decide
example : Caducado { mesesDesdeElAcuerdoDeInicio := 13 } = true := by decide
example : Caducado { mesesDesdeElAcuerdoDeInicio := 13, resueltaYNotificada := true } = false := by decide

/-- [RLGS 101.1] [LGS 42.4] El plazo máximo del procedimiento de reintegro es de doce meses. -/
theorem el_plazo_del_procedimiento_es_de_doce_meses :
    plazoMaximoDelProcedimientoDeReintegroEnMeses = 12 := by decide

/-- [RLGS 101.1] Notificada la resolución dentro de los doce meses, no hay caducidad. -/
theorem notificada_en_plazo_no_hay_caducidad (t : TramitacionDelReintegro)
    (h : t.resueltaYNotificada = true) : Caducado t = false := by
  unfold Caducado
  simp [h]

/-- [RLGS 101.1] Al mes trece sin resolución notificada el procedimiento de reintegro ha caducado. -/
theorem a_los_trece_meses_caduca_el_procedimiento :
    Caducado { mesesDesdeElAcuerdoDeInicio := 13 } = true := by decide

/-- [RLGS 101.1] A los doce meses justos el procedimiento todavía no ha caducado: el plazo se agota al
vencer el mes duodécimo. -/
theorem a_los_doce_meses_no_ha_caducado :
    Caducado { mesesDesdeElAcuerdoDeInicio := 12 } = false := by decide

/-- [RLGS 99.2] El informe de reintegro emitido al segundo mes incumple el plazo de un mes. -/
theorem el_informe_al_segundo_mes_incumple_el_plazo :
    InformeDeReintegroEnPlazo { mesesDesdeLaRecepcionCompleta := 2 } = false := by decide

/-- [RLGS 98.1] Con alegaciones presentadas no se puede resolver sin el informe de reintegro. -/
theorem con_alegaciones_hace_falta_el_informe : ExigeElInformeDeReintegro true = true := by decide

/-- [RLGS 98.1] Sin alegaciones, el órgano competente puede resolver sin más trámite. -/
theorem sin_alegaciones_se_resuelve_sin_informe : ExigeElInformeDeReintegro false = false := by decide

end LeyEspanola.Subvenciones.ReglamentoSubvenciones
