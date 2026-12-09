import LeyEspanola.LGT.Tipos

/-!
# Reglamento general de desarrollo de la LGT en materia de revisión en vía administrativa
(Real Decreto 520/2005, de 13 de mayo)

Formaliza el Real Decreto 520/2005, de 13 de mayo, por el que se aprueba el Reglamento general de
desarrollo de la Ley 58/2003, de 17 de diciembre, General Tributaria, en materia de revisión en vía
administrativa (en adelante RGRV), sobre el texto consolidado de `fuentes/es/BOE-A-2005-8662.md`
(consolidación de 25/04/2023), que desarrolla el título V de la Ley 58/2003.

Se formaliza:

* los extremos del art. 2.1, la subsanación de diez días con archivo y solicitud tenida por no
  presentada ([RGRV 1.1], [RGRV 1.2], [RGRV 2.1], [RGRV 2.2]), la suspensión por procedimiento amistoso
  ([RGRV 2 bis]) y la acreditación de la representación con su plazo ([RGRV 3.1], [RGRV 3.2]);
* los cinco procedimientos especiales de revisión como una sola tabla de reglas: quién puede iniciarlos
  de oficio y a instancia del interesado, la audiencia de quince días, el plazo de remisión de la copia
  cotejada del expediente, el dictamen del Consejo de Estado y el informe jurídico que cada uno exige
  ([RGRV 4.1], [RGRV 4.2], [RGRV 5.1] a [RGRV 5.4], [RGRV 6.1] a [RGRV 6.3], [RGRV 7], [RGRV 8.1] a
  [RGRV 8.6], [RGRV 9.1], [RGRV 9.2], [RGRV 10.1] a [RGRV 10.3], [RGRV 11.1] a [RGRV 11.4], [RGRV 12],
  [RGRV 13.1] a [RGRV 13.3]);
* la devolución de ingresos indebidos: legitimados y beneficiarios con los cuatro requisitos del
  repercutido ([RGRV 14.1] a [RGRV 14.5]), las seis vías de reconocimiento ([RGRV 15.1]), el contenido
  del derecho con costas e intereses ([RGRV 16]), la iniciación y el medio de pago ([RGRV 17.1] a
  [RGRV 17.3]), la propuesta de resolución de diez días ([RGRV 18.1] a [RGRV 18.4]), el silencio
  desestimatorio de seis meses ([RGRV 19.1] a [RGRV 19.3]) y la ejecución inmediata ([RGRV 20]);
* el recurso de reposición: la simultaneidad con la vía económico-administrativa en los dos sentidos y
  la interrupción de los plazos de los demás recursos ([RGRV 21.1], [RGRV 21.2], [RGRV 22]), la
  necesidad de acompañar la garantía al interponer ([RGRV 23.1], [RGRV 23.2]), el examen del expediente
  ([RGRV 24]), la suspensión del art. 25 con sus supuestos, el alcance, la cobertura de la garantía, la
  falta de garantía, la subsanación y los efectos de la denegación ([RGRV 25.1] a [RGRV 25.12]), los
  interesados ([RGRV 26.1], [RGRV 26.2]) y la notificación ([RGRV 27]);
* las reclamaciones económico-administrativas: la cuantía del acto y sus reglas especiales, incluida
  la base imponible negativa y el desempate por la vía más gravosa ([RGRV 35.1], [RGRV 35.2],
  [RGRV 35.3]), el umbral de la alzada ordinaria con 150.000 y 1.800.000 euros y la cuantía
  indeterminada ([RGRV 36]), la acumulación ([RGRV 37.1], [RGRV 37.2]) y la personación de interesados
  ([RGRV 38]); la suspensión en vía económico-administrativa: sus supuestos y la sanción automática
  ([RGRV 39.1] a [RGRV 39.4]), la solicitud y su documentación ([RGRV 40.1], [RGRV 40.2]), la garantía
  y los meses del depósito ([RGRV 41.1] a [RGRV 41.3]), los efectos de la concesión y de la denegación
  ([RGRV 42.1], [RGRV 42.2]), la suspensión automática ([RGRV 43.1] a [RGRV 43.6]), la suspensión con
  otras garantías ([RGRV 44.1] a [RGRV 44.5]), los dos meses para formalizar la garantía y sus
  consecuencias ([RGRV 45]) y la suspensión por el tribunal ([RGRV 46.1] a [RGRV 46.4], [RGRV 47.1] a
  [RGRV 47.4]);
* las notificaciones: el destinatario y los órganos legitimados para los recursos extraordinarios, el
  medio electrónico obligatorio, los diez días del requerimiento sobre su revocación y la regla del
  último domicilio señalado con la notificación en papel ([RGRV 50.1], [RGRV 50.2], [RGRV 50.3]);
* las costas: temeridad y mala fe, la anulación del apartado 2 por la Sentencia del Tribunal Supremo de
  3 de junio de 2019, la improcedencia cuando se estiman total o parcialmente las pretensiones y la
  irrecurribilidad de la condena ([RGRV 51.1], [RGRV 51.2], [RGRV 51.3], [RGRV 51.4], [RGRV 51.5]);
* el procedimiento general y el abreviado: el mes del art. 235.3 y el silencio tras la anulación
  ([RGRV 52.1] a [RGRV 52.5]), la incompetencia territorial ([RGRV 53.1], [RGRV 53.2]), la
  subsanación ([RGRV 54]), los trámites para completar el expediente con su interrupción justificada
  ([RGRV 55.1] a [RGRV 55.6]), la personación del particular ([RGRV 56]), las pruebas y el tope de dos
  meses de los informes ajenos ([RGRV 57.1] a [RGRV 57.3]), los incidentes ([RGRV 58]), la cuestión
  prejudicial ([RGRV 58 bis.1], [RGRV 58 bis.2]), la extensión de la revisión ([RGRV 59]), el recurso
  de anulación ([RGRV 60.1] a [RGRV 60.4]), la alzada ordinaria con el mes de remisión y los dos meses
  de alegaciones y la unificación de doctrina con tres meses ([RGRV 61.1] a [RGRV 61.4]), la remisión del recurso extraordinario de revisión al procedimiento de
  primera instancia ([RGRV 62]), la legitimación de los centros directivos ([RGRV 63]), el umbral del
  abreviado de 6.000 y 72.000 euros ([RGRV 64]) y su régimen supletorio ([RGRV 65.1], [RGRV 65.2]);
* la ejecución de resoluciones: los propios términos, el mes de notificación y el mes de regularización
  de la obligación conexa ([RGRV 66.1], [RGRV 66.2]), la conservación de actos y la rectificación
  parcial ([RGRV 66.3]), la retroacción por vicio de forma ([RGRV 66.4]), la estimación total
  ([RGRV 66.5]), los efectos de la confirmación con el inicio del devengo de intereses ([RGRV 66.6]),
  la devolución de oficio de la garantía ([RGRV 66.7]) y los procedimientos especiales ([RGRV 66.8]);
  la reducción proporcional de garantías ([RGRV 67.1], [RGRV 67.2]), la aclaración ([RGRV 68]), la
  extensión de la resolución a actos idénticos ([RGRV 69.1] a [RGRV 69.3]), las resoluciones judiciales
  ([RGRV 70]) y la extensión de sentencias ([RGRV 71.1], [RGRV 71.2]);
* las disposiciones adicionales, transitorias y final: los órganos de las comunidades autónomas y de las
  entidades locales ([RGRV DA1]), la supletoriedad en aduanas y en ingresos no tributarios ([RGRV DA2]),
  la puesta a disposición del expediente electrónico y la copia en papel ([RGRV DA3]), la norma
  aplicable a las solicitudes de suspensión anteriores ([RGRV DT1]), el cómputo del plazo de la
  unificación de doctrina ([RGRV DT2]), los umbrales transitorios del abreviado de 2.000 y 24.000 euros
  ([RGRV DT3]) y la habilitación al Ministro ([RGRV DF]).

Simplificaciones:

* Los plazos se cuentan en días naturales y como un número natural desde un origen común, como el
  propio reglamento los fija; los que el reglamento expresa en meses se cuentan en meses.
  Caso: la audiencia del art. 5.3 se abre el día 1 y el interesado puede alegar hasta el día 15,
  ambos incluidos.
  Fuente: art. 5.3 RGRV (BOE-A-2005-8662): «se dará audiencia por un plazo de 15 días, contados a
  partir del día siguiente al de la notificación».
* Los importes van en céntimos de euro y las divisiones truncan, como en `LeyEspanola.LGT.Tipos`.
  Caso: 1.800.000 euros son 180.000.000 céntimos.
  Fuente: `LeyEspanola/LGT/Tipos.lean`, `Centimos` y `euros`.
* Los umbrales de cuantía se comparan en céntimos y se expresan con `euros`.
  Caso: el umbral de la alzada sobre bases, 1.800.000 euros, es `euros 1800000`.
  Fuente: art. 36 RGRV (BOE-A-2005-8662): «1.800.000 euros si se trata de reclamaciones contra bases
  o valoraciones».
* La diferencia entre lo solicitado y lo reconocido en la devolución, la compensación o la rectificación
  se calcula con resta truncada en cero, como el resto de importes del módulo.
  Caso: denegada una devolución de 1.000 € y reconocidos 1.200 €, la diferencia computable es 0 y la
  cuantía se reduce al importe a ingresar.
  Fuente: art. 35.1.a) RGRV (BOE-A-2005-8662): «la diferencia entre la devolución o compensación
  solicitada y la reconocida por la Administración».
* El reglamento contiene muchas reglas de atribución y de conducta sin dato variable —quién tramita,
  quién resuelve, qué se notifica, qué se conserva—, que se modelan como `def ... : Bool` con su
  teorema: el kernel comprueba que el módulo afirma ese sentido y no el contrario, pero no lo verifica
  contra nada, porque no hay dato que varíe; las reglas con dato (plazos, cuantías, supuestos de
  suspensión, efectos de la denegación y de la confirmación, trámites) son funciones decidibles sobre
  ese dato y sus teoremas cambian de resultado si cambia el modelo.
  Caso: `Tramite.plazoEnDias` y las tres comprobaciones sobre `todosLosTramites` fallan si se cambia un
  solo plazo, mientras que `seNotificaATodosLosInteresados = true` sólo fija el sentido del precepto.
  Fuente: arts. 26.2 y 27 RGRV (BOE-A-2005-8662), que no admiten más datos que la existencia de otros
  interesados.
* El cómputo de los plazos de meses de la Ley 58/2003 (art. 62.2, art. 235.3) no se reproduce: se
  modela la consecuencia que el reglamento anuda a su apertura, porque el cómputo está en la ley.
  Caso: la denegación de la suspensión abre el plazo del art. 62.2 y el reglamento no lo cuenta.
  Fuente: art. 25.10 RGRV (BOE-A-2005-8662): «con la notificación de su denegación se iniciará el
  plazo previsto en el artículo 62.2 de la Ley 58/2003».
* El interesado puede entender desestimada su solicitud de devolución por silencio transcurridos seis
  meses: se modela como umbral en meses, sin contar el día de la solicitud.
  Caso: presentada el mes 0, el silencio desestimatorio se produce al cumplirse el mes 6.
  Fuente: art. 19.3 RGRV (BOE-A-2005-8662): «transcurrido el plazo máximo de seis meses sin haberse
  notificado la resolución expresa».
* Los arts. 25.10, 42.2, 44.1 y 46.2 remiten al párrafo segundo del art. 161.2 de la Ley 58/2003, que
  excluye la suspensión y el nuevo plazo de ingreso cuando antes se denegó otra solicitud de la misma
  deuda. La circunstancia es un hecho del expediente que fija la ley, no un criterio de este reglamento, y
  se modela como campo de `CircunstanciaDel161_2` con sus cuatro condiciones, explicado en su docstring.
  Caso: quien ya vio denegado un aplazamiento de la misma deuda y no ingresó el nuevo plazo que se le
  abrió no obtiene suspensión cautelar ni plazo del art. 62.2 de la solicitud que después deniegue.
  Fuente: art. 161.2, párrafo 2.º, LGT (BOE-A-2003-23186), citado en los cuatro preceptos del reglamento:
  «salvo que concurra la circunstancia a la que se refiere el párrafo segundo del artículo 161.2 de esa
  ley» (arts. 44.1 y 46.2) y «sin perjuicio de lo dispuesto en el párrafo segundo del artículo 161.2 de
  esa ley» (arts. 25.10 y 42.2).

Interpretaciones:

* La garantía que cubre el recurso de reposición y además la vía económico-administrativa acumula los
  meses de intereses de las dos fases (un mes más seis, doce o veinticuatro meses) y no los sustituye.
  Caso: un depósito de dinero que se extiende al procedimiento abreviado cubre intereses de siete
  meses; el mismo depósito pedido ya en vía económico-administrativa, de seis.
  Fuente: art. 25.3 RGRV (BOE-A-2005-8662): «deberá cubrir además el plazo de seis meses si el
  procedimiento de la reclamación es el abreviado», frente al art. 41.1, que para la vía
  económico-administrativa fija sólo esos seis meses.
* El art. 35.1.b) manda tener por mayor importe, cuando la base imponible negativa regularizada y la
  deuda a ingresar determinan distinta vía o procedimiento, «aquél que supere la cuantía necesaria para
  el recurso de alzada y, en su defecto, aquél que supere la cuantía establecida para el procedimiento
  abreviado». Se lee como que el desempate se hace por la vía más gravosa y no por el importe mayor.
  Caso: con una base negativa regularizada de 50.000 euros y una deuda a ingresar de 10.000 euros la
  cuantía es 10.000 euros, porque la base no supera los 72.000 euros del abreviado y la deuda sí
  supera los 6.000, de modo que no entra en el abreviado.
  Fuente: art. 35.1.b) RGRV (BOE-A-2005-8662), párrafo 3.º: «aunque en términos absolutos sean
  inferiores».
* El art. 64 manda tramitar por el procedimiento abreviado las reclamaciones de cuantía «inferior a 6.000
  euros» y no dice qué suerte corre la de cuantía indeterminada. Se lee que va al procedimiento general,
  porque la cuantía indeterminada no es inferior a ningún umbral; lo confirma el art. 36, que la hace
  recurrible en alzada ordinaria «en todo caso», lectura que sólo tiene sentido si no queda abocada al
  abreviado, cuya resolución no admite alzada.
  Caso: una reclamación contra una sanción no pecuniaria, de cuantía indeterminada, se tramita por el
  procedimiento general; si fuera al abreviado, el «en todo caso» del art. 36 se referiría a una alzada
  que no cabría contra esa resolución.
  Fuente: art. 64 RGRV (BOE-A-2005-8662) y art. 36 RGRV (BOE-A-2005-8662): «Si el acto o actuación fuese
  de cuantía indeterminada, podrá interponerse recurso de alzada ordinario en todo caso».
* La falta de acreditación de la representación en los diez días del art. 3.2 produce la misma
  consecuencia que la falta de subsanación del art. 2.2 —archivo de las actuaciones y escrito tenido
  por no presentado—, porque el art. 3.2 es una norma especial de subsanación y no fija otra.
  Caso: un escrito de interposición firmado por un representante que no aporta el poder en plazo se
  archiva; sin esta lectura el escrito seguiría su curso sin representación acreditada.
  Fuente: art. 3.2 RGRV (BOE-A-2005-8662): «concederá un plazo de 10 días ... para realizar la
  aportación o subsanación del documento acreditativo de la representación», frente al art. 2.2, que
  anuda el archivo al requerimiento no atendido.
* El art. 35.1.b), párrafo 4.º, manda tener por mayor importe, cuando los importes comparados determinan
  «distinta vía de recurso o procedimiento», «aquél que supere la cuantía necesaria para el recurso de
  alzada y, en su defecto, aquél que supere la cuantía establecida para el procedimiento abreviado». Se
  lee que ese desempate rige también para el par del párrafo 3.º —base imponible negativa suprimida e
  importe del párrafo a)—, porque el párrafo 4.º habla de «los importes comparados» sin distinguir qué
  párrafo los enfrenta y el párrafo 3.º también compara una base con un importe de liquidación.
  Caso: suprimida una base imponible negativa de 1.000.000 € y denegada una devolución de 200.000 €, la
  cuantía es 200.000 € —el importe que supera el umbral de la alzada de las liquidaciones— y no
  1.000.000 €, que en términos absolutos es mayor pero no cruza el umbral de las bases; se comprueba en
  `importeDeLaBaseSuprimidaYDeDevolucion`.
  Fuente: art. 35.1.b) RGRV (BOE-A-2005-8662), párrafos 3.º y 4.º: «se atenderá al mayor de los dos
  importes siguientes, la base imponible negativa que ha sido suprimida, y el importe que resulte de la
  aplicación de lo establecido en el párrafo a)» y «aunque en términos absolutos sean inferiores».

Laguna:
* El reglamento fija el plazo de remisión de la copia cotejada del expediente en los procedimientos de
  lesividad ([RGRV 8.2]) y de revocación ([RGRV 11.2]) —diez días— y no lo fija en el de nulidad
  ([RGRV 5.2]), donde el órgano competente «solicitará al órgano que dictó el acto la remisión de una
  copia cotejada» sin plazo. Se modela con `none` en `plazoDeRemisionDelExpediente`.
  Caso: en una revisión de nulidad el órgano que dictó el acto no tiene plazo reglamentario para
  remitir el expediente; en una revocación tiene diez días.
  Fuente: arts. 5.2, 8.2 y 11.2 RGRV (BOE-A-2005-8662).

Fricción:
* «Garantía» no cubre lo mismo en los apartados del art. 25: el 25.1.a) la exige y el 25.5 anuda a su
  falta el archivo, pero el 25.1.b) suspende precisamente «sin necesidad de aportar garantía» y la
  sanción del 25.1 párrafo 2.º se suspende «sin necesidad de aportar garantías». El 25.5 se refiere a
  «la garantía a que se refiere el artículo 224.2», de modo que sólo alcanza al supuesto del 25.1.a); se
  modela así en `laSolicitudSinGarantiaProduceSuspension` y `seArchivaLaSolicitudSinGarantia`, y el
  art. 23.2 se lee en el mismo sentido en `hayQueAcompanarLaGarantiaAlInterponer`.
  Caso: quien pide la suspensión al interponer la reposición invocando un error aritmético no tiene que
  acompañar aval ni ningún otro documento de garantía, y su solicitud no se archiva por no llevarlo;
  quien la pide con la garantía del art. 224.2 y no la acompaña ve la solicitud tenida por no presentada.
  Fuente: art. 25.1.b), 25.1 párrafo 2.º, 25.5 y 23.2 RGRV (BOE-A-2005-8662): el 25.5 exige «la garantía
  a que se refiere el artículo 224.2 de la Ley 58/2003» y el 25.1.b) suspende «sin necesidad de aportar
  garantía».

No formalizado:
- [RGRV 28] no formalizado: organización y sedes de los tribunales económico-administrativos, que es
  una regla de planta orgánica sin consecuencia en los procedimientos que aquí se modelan.
- [RGRV 29] y [RGRV 30] no formalizados salvo las formas de funcionamiento y la regla de votación:
  composición del pleno y de las salas, nombramiento y cese de presidentes, vocales y secretarios,
  sustituciones, ponentes y funciones de dirección.
- [RGRV 31] no formalizado: sala especial del convenio con la comunidad autónoma.
- [RGRV 32] no formalizado: designación de los órganos unipersonales y reparto de materias.
- [RGRV 33] no formalizado: designación de los miembros de la Sala Especial para la Unificación de
  Doctrina.
- [RGRV 34] no formalizado en su contenido documental: el acta de cada sesión, su aprobación y su
  conservación correlativa.
- [RGRV 48] no formalizado: copias certificadas de extremos concretos del expediente, que es un
  derecho instrumental sin plazo propio.
- [RGRV 49] no formalizado: presentación con copia, desglose y devolución de documentos de prueba.
- [RGRV 50.2], párrafos segundo y cuarto, no formalizado: la conversión del domicilio designado en
  notificación electrónica y la advertencia de tenerla por mantenida si no se contesta, que es una
  regla de práctica de la notificación; el plazo de diez días del párrafo tercero sí se formaliza.
- [RGRV 72], [RGRV 73], [RGRV 74], [RGRV 75], [RGRV 76], [RGRV 77], [RGRV 78] y [RGRV 79] no
  formalizados: reembolso del coste de las garantías —alcance, garantías reembolsables, partidas del
  coste, órganos competentes, iniciación, tramitación con seis meses y silencio, y mandamiento de
  pago—, fuera de los bloques encomendados, aunque el art. 1.1 lo incluya en el ámbito del reglamento.
-/

namespace LeyEspanola.LGT.ReglamentoRevision

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 25.3: cuando el depósito de dinero extiende sus efectos a la vía económico-administrativa,
  ¿los meses de intereses que cubre se suman al mes del recurso de reposición o lo sustituyen? `true`
  = se suman (lectura adoptada, que es la que da contenido al «además» del precepto); `false` = los
  meses de la vía económico-administrativa sustituyen al mes del recurso.
  Caso: una garantía que se extiende al procedimiento abreviado cubre siete meses de intereses con
  `true` y seis con `false`.
  Fuente: art. 25.3 RGRV (BOE-A-2005-8662): «los intereses de demora serán los correspondientes a un
  mes si cubre sólo el recurso de reposición. Si extendiese sus efectos a la vía
  económico-administrativa, deberá cubrir además el plazo de seis meses». -/
  losMesesDelDepositoSeAcumulan : Bool := true
  /-- Art. 3.2: si el interesado no aporta el documento acreditativo de la representación en los diez
  días, ¿se aplica la consecuencia del art. 2.2, archivo y escrito tenido por no presentado? El art.
  3.2 fija el plazo y calla la consecuencia. `true` = se aplica (lectura adoptada); `false` = el
  defecto de representación no archiva el escrito.
  Caso: sin poder aportado en plazo, el escrito de interposición se archiva con `true` y sigue su curso
  con `false`.
  Fuente: art. 3.2 RGRV (BOE-A-2005-8662), que sólo concede el plazo, frente al art. 2.2, que anuda el
  archivo al requerimiento no atendido. -/
  elDefectoDeRepresentacionArchiva : Bool := true
  /-- Art. 35.1.b): cuando la base imponible negativa regularizada y la deuda a ingresar determinan
  «distinta vía de recurso o procedimiento», se tiene por mayor importe «aquél que supere la cuantía
  necesaria para el recurso de alzada y, en su defecto, aquél que supere la cuantía establecida para el
  procedimiento abreviado». `true` = el desempate se hace por la vía más gravosa, de modo que se toma
  el importe que queda fuera de la vía abreviada aunque en términos absolutos sea menor (lectura
  adoptada); `false` = se toma siempre el mayor de los dos importes.
  Caso: base negativa regularizada de 50.000 euros y deuda a ingresar de 10.000 euros: con `true` la
  cuantía es 10.000 euros —no entra en el abreviado, cuyo umbral para bases es 72.000 euros— y con
  `false` es 50.000 euros.
  Fuente: art. 35.1.b) RGRV (BOE-A-2005-8662), párrafo 3.º: «aunque en términos absolutos sean
  inferiores». -/
  elDesempateSeHacePorLaViaMasGravosa : Bool := true

/-! ## Tipos y lemas de apoyo -/

/-- [RGRV 25.1] Supuestos de suspensión del acto impugnado en el recurso de reposición: el art. 23.2 y
el art. 25.5 dependen de cuál concurra, de modo que el tipo se declara antes de las dos secciones. -/
inductive SupuestoDeSuspension where
  /-- [RGRV 25.1] Sin solicitud de suspensión. -/
  | sinSolicitud
  /-- [RGRV 25.1.a)] Con alguna de las garantías del art. 224.2 de la Ley 58/2003. -/
  | conGarantiaDel224_2
  /-- [RGRV 25.1.b)] Sin garantía, por apreciarse error aritmético, material o de hecho. -/
  | porErrorAritmeticoMaterialODeHecho
  /-- [RGRV 25.1] Sanción recurrida en reposición, suspendida automáticamente en periodo voluntario. -/
  | porSancionEnPeriodoVoluntario
  deriving Repr, DecidableEq

/-- [RGRV 25.1.a)] [RGRV 25.1.b)] [RGRV 25.1, párrafo 2.º] ¿Exige el supuesto aportar garantía para
obtener la suspensión? Sólo la letra a), que es la que la pide: el error se suspende «sin necesidad de
aportar garantía» y la sanción, «sin necesidad de aportar garantías». -/
def elSupuestoExigeGarantia : SupuestoDeSuspension → Bool
  | .sinSolicitud => false
  | .conGarantiaDel224_2 => true
  | .porErrorAritmeticoMaterialODeHecho => false
  | .porSancionEnPeriodoVoluntario => false

/-- [RGRV 25.1.a)] La letra a) es el único supuesto que exige garantía. -/
theorem solo_la_letra_a_exige_garantia :
    elSupuestoExigeGarantia .conGarantiaDel224_2 = true ∧
      elSupuestoExigeGarantia .porErrorAritmeticoMaterialODeHecho = false ∧
        elSupuestoExigeGarantia .porSancionEnPeriodoVoluntario = false := by
  refine ⟨rfl, rfl, rfl⟩

/-- [RGRV 25.10] [RGRV 42.2] [RGRV 44.1] [RGRV 45] [RGRV 46.2] [RGRV 66.6] Situación en que se
encuentra la deuda cuando se solicita la suspensión o se dicta la resolución. -/
inductive SituacionDeLaDeuda where
  /-- La deuda está en periodo voluntario de ingreso. -/
  | enPeriodoVoluntario
  /-- La deuda está en periodo ejecutivo. -/
  | enPeriodoEjecutivo
  deriving Repr, DecidableEq

/-- [RGRV 25.10] [RGRV 42.2] [RGRV 44.1] [RGRV 46.2] Circunstancia del párrafo segundo del art. 161.2 de
la Ley 58/2003: la solicitud de suspensión no impide el inicio del periodo ejecutivo cuando antes se
denegó, respecto de la misma deuda, otra solicitud de aplazamiento, fraccionamiento, compensación,
suspensión o pago en especie en periodo voluntario habiéndose abierto otro plazo de ingreso sin que se
hubiera producido el ingreso.

No es una bifurcación interpretativa del reglamento ni un criterio de este módulo: es un hecho del
expediente que la ley describe con cuatro condiciones, y los cuatro preceptos que remiten a él —el
25.10 y el 42.2 con un «sin perjuicio de lo dispuesto en», y el 44.1 y el 46.2 con un «salvo que
concurra»— le anudan la misma consecuencia, la de no suspender ni abrir el plazo del art. 62.2.
Interpretación: el párrafo segundo del art. 161.2 LGT es una norma de la ley y no del reglamento, así que
se recibe como dato del expediente en vez de reproducir su cómputo; se exige la concurrencia de sus
cuatro condiciones y no basta con que exista una denegación anterior.
Caso: a quien ya vio denegado un aplazamiento de la misma deuda en periodo voluntario, con nuevo plazo de
ingreso abierto e impagado, la solicitud de suspensión no le detiene la recaudación ni le abre otro plazo
del art. 62.2 si se la deniegan; a quien no tiene esa denegación previa, sí.
Fuente: art. 161.2, párrafo 2.º, LGT (BOE-A-2003-23186): «las solicitudes a las que se refiere el párrafo
anterior así como las solicitudes de suspensión y pago en especie no impedirán el inicio del periodo
ejecutivo cuando anteriormente se hubiera denegado, respecto de la misma deuda tributaria, otra solicitud
previa de aplazamiento, fraccionamiento, compensación, suspensión o pago en especie en periodo voluntario
habiéndose abierto otro plazo de ingreso sin que se hubiera producido el mismo». -/
structure CircunstanciaDel161_2 where
  /-- Se denegó antes otra solicitud de aplazamiento, fraccionamiento, compensación, suspensión o pago en
  especie. -/
  seDenegoOtraSolicitud : Bool := false
  /-- La solicitud denegada lo era respecto de la misma deuda tributaria. -/
  esLaMismaDeuda : Bool := false
  /-- Se abrió otro plazo de ingreso en periodo voluntario a raíz de aquella denegación. -/
  seAbrioOtroPlazoDeIngreso : Bool := false
  /-- En ese plazo abierto sí se produjo el ingreso, que es lo que excluye la circunstancia. -/
  seProdujoElIngreso : Bool := false
  deriving Repr, DecidableEq

/-- [RGRV 25.10] [RGRV 44.1] La circunstancia del párrafo segundo del art. 161.2 de la Ley 58/2003
concurre con sus cuatro condiciones: denegación anterior de otra solicitud sobre la misma deuda, nuevo
plazo de ingreso abierto e ingreso no realizado. -/
def CircunstanciaDel161_2.concurre (x : CircunstanciaDel161_2) : Bool :=
  x.seDenegoOtraSolicitud && x.esLaMismaDeuda && x.seAbrioOtroPlazoDeIngreso && !x.seProdujoElIngreso

/-- [RGRV 25.10] Las cuatro condiciones del art. 161.2 concurren en el caso tipificado. -/
theorem la_circunstancia_del_161_2_concurre :
    CircunstanciaDel161_2.concurre
      { seDenegoOtraSolicitud := true, esLaMismaDeuda := true, seAbrioOtroPlazoDeIngreso := true } =
      true := rfl

/-- [RGRV 25.10] Haber ingresado en el plazo abierto excluye la circunstancia del art. 161.2: la norma
sólo alcanza a quien no ingresó. -/
theorem haber_ingresado_excluye_la_circunstancia_del_161_2 :
    CircunstanciaDel161_2.concurre
      { seDenegoOtraSolicitud := true, esLaMismaDeuda := true, seAbrioOtroPlazoDeIngreso := true,
        seProdujoElIngreso := true } = false := rfl

/-- [RGRV 25.10] Una denegación anterior de una deuda distinta no activa la excepción del art. 161.2. -/
example :
    CircunstanciaDel161_2.concurre
      { seDenegoOtraSolicitud := true, esLaMismaDeuda := false, seAbrioOtroPlazoDeIngreso := true } =
      false := by
  decide

/-- [RGRV 44.1] [RGRV 46.2] ¿Suspende cautelarmente la presentación de la solicitud mientras se resuelve?
Sólo si la deuda está en periodo voluntario y no concurre la circunstancia del párrafo segundo del
art. 161.2 de la Ley 58/2003. Es la regla común de la suspensión con otras garantías del art. 44.1 y de la
que espera la decisión del tribunal sobre su admisión del art. 46.2. -/
def suspendeCautelarmenteEnVoluntario (x : CircunstanciaDel161_2) : SituacionDeLaDeuda → Bool
  | .enPeriodoVoluntario => !x.concurre
  | .enPeriodoEjecutivo => false

/-- [RGRV 25.6] [RGRV 25.7] [RGRV 25.8] Momento desde el que surte efectos la suspensión del acto
impugnado. -/
inductive MomentoDeLosEfectos where
  /-- La fecha de presentación de la solicitud. -/
  | fechaDeLaSolicitud
  /-- La notificación del acuerdo que reconoce la suspensión. -/
  | notificacionDelAcuerdo
  deriving Repr, DecidableEq

/-- [RGRV 25.3] [RGRV 41.1] Importe que debe cubrir la garantía: el del acto impugnado, los intereses
de demora que genere la suspensión y los recargos que procederían en caso de ejecución de la garantía. -/
def importeQueDebeCubrirLaGarantia (importeDelActo interesesDeLaSuspension recargos : Centimos) :
    Centimos :=
  importeDelActo + (interesesDeLaSuspension + recargos)

/-- [RGRV 25.3] La garantía cubre siempre, al menos, el importe del acto. -/
theorem la_garantia_cubre_el_importe_del_acto (i x r : Centimos) :
    i ≤ importeQueDebeCubrirLaGarantia i x r :=
  Nat.le_add_right i (x + r)

/-- [RGRV 25.3] Sin intereses ni recargos la garantía se limita al importe del acto. -/
theorem sin_intereses_ni_recargos_la_garantia_es_el_importe (i : Centimos) :
    importeQueDebeCubrirLaGarantia i 0 0 = i :=
  rfl

/-- [RGRV 25.3] Los intereses que genera la suspensión se suman al importe del acto. -/
example : importeQueDebeCubrirLaGarantia (euros 1000) (euros 50) (euros 100) = euros 1150 := by
  decide

/-- [RGRV 5.3] [RGRV 8.3] [RGRV 11.3] [RGRV 13.1] [RGRV 18.3] Términos del procedimiento que el
reglamento mide en días. -/
inductive Tramite where
  /-- [RGRV 2.2] Subsanación de la falta o aportación de los documentos preceptivos. -/
  | subsanacionDelEscrito
  /-- [RGRV 3.2] Aportación del documento acreditativo de la representación. -/
  | acreditacionDeLaRepresentacion
  /-- [RGRV 8.2] [RGRV 11.2] Remisión de la copia cotejada del expediente al órgano que tramita. -/
  | remisionDeLaCopiaDelExpediente
  /-- [RGRV 5.3] [RGRV 8.3] [RGRV 11.3] [RGRV 13.1] Audiencia en los procedimientos especiales. -/
  | audienciaEnLosProcedimientosEspeciales
  /-- [RGRV 18.3] Alegaciones a la propuesta de resolución de devolución de ingresos indebidos. -/
  | propuestaDeResolucionDeLaDevolucion
  /-- [RGRV 26.1] Alegaciones de los titulares de derechos que no comparecieron en el recurso. -/
  | alegacionesDeLosNuevosInteresados
  /-- [RGRV 26.2] [RGRV 59] Alegaciones sobre cuestiones no planteadas por los interesados. -/
  | alegacionesSobreCuestionesNoPlanteadas
  /-- [RGRV 38] Alegaciones sobre la condición de interesado en la vía económico-administrativa. -/
  | alegacionesSobreLaCondicionDeInteresado
  /-- [RGRV 42.1] Alegaciones sobre la modificación de la resolución de suspensión. -/
  | alegacionesSobreLaModificacionDeLaSuspension
  /-- [RGRV 52.3.a)] Manifestación de conformidad o disconformidad con la anulación. -/
  | conformidadConLaAnulacion
  /-- [RGRV 53.1] Alegaciones ante el tribunal destinatario de la reclamación. -/
  | alegacionesPorLaIncompetenciaTerritorial
  /-- [RGRV 57.3] Alegaciones tras las pruebas o informes practicados de oficio. -/
  | alegacionesTrasLasPruebasDeOficio
  /-- [RGRV 58] Planteamiento de las cuestiones incidentales. -/
  | cuestionesIncidentales
  /-- [RGRV 58 bis.1] Alegaciones sobre la oportunidad de la cuestión prejudicial. -/
  | alegacionesSobreLaCuestionPrejudicial
  /-- [RGRV 58 bis.1] Alegaciones complementarias sobre la cuestión prejudicial ya planteada. -/
  | alegacionesComplementariasDeLaCuestionPrejudicial
  /-- [RGRV 67.1] Cuantificación de la obligación para reducir proporcionalmente la garantía. -/
  | cuantificacionDeLaReduccionDeLaGarantia
  deriving Repr, DecidableEq

/-- [RGRV 2.2] [RGRV 3.2] [RGRV 5.3] [RGRV 8.2] [RGRV 11.2] [RGRV 13.1] [RGRV 18.3] [RGRV 26.1]
[RGRV 26.2] [RGRV 38] [RGRV 42.1] [RGRV 52.3.a)] [RGRV 53.1] [RGRV 57.3] [RGRV 58] [RGRV 58 bis.1]
[RGRV 67.1] Plazo en días de cada trámite. -/
def Tramite.plazoEnDias : Tramite → Nat
  | .subsanacionDelEscrito => 10
  | .acreditacionDeLaRepresentacion => 10
  | .remisionDeLaCopiaDelExpediente => 10
  | .audienciaEnLosProcedimientosEspeciales => 15
  | .propuestaDeResolucionDeLaDevolucion => 10
  | .alegacionesDeLosNuevosInteresados => 10
  | .alegacionesSobreCuestionesNoPlanteadas => 10
  | .alegacionesSobreLaCondicionDeInteresado => 10
  | .alegacionesSobreLaModificacionDeLaSuspension => 10
  | .conformidadConLaAnulacion => 15
  | .alegacionesPorLaIncompetenciaTerritorial => 15
  | .alegacionesTrasLasPruebasDeOficio => 10
  | .cuestionesIncidentales => 15
  | .alegacionesSobreLaCuestionPrejudicial => 15
  | .alegacionesComplementariasDeLaCuestionPrejudicial => 10
  | .cuantificacionDeLaReduccionDeLaGarantia => 15

/-- [RGRV 2.2] La subsanación del escrito dura diez días. -/
example : Tramite.subsanacionDelEscrito.plazoEnDias = 10 := by decide

/-- [RGRV 5.3] La audiencia de los procedimientos especiales dura quince días. -/
example : Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias = 15 := by decide

/-- [RGRV 2.2] [RGRV 3.2] El escrito defectuoso y la representación no acreditada tienen el mismo
plazo de diez días. -/
theorem subsanacion_y_representacion_comparten_plazo :
    Tramite.subsanacionDelEscrito.plazoEnDias =
      Tramite.acreditacionDeLaRepresentacion.plazoEnDias :=
  rfl

/-- [RGRV 5.3] [RGRV 2.2] La audiencia de los procedimientos especiales dura más que la subsanación. -/
theorem la_audiencia_dura_mas_que_la_subsanacion :
    Tramite.subsanacionDelEscrito.plazoEnDias <
      Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias := by
  decide

/-- [RGRV 2.2] [RGRV 3.2] [RGRV 8.2] [RGRV 11.2] [RGRV 5.3] [RGRV 18.3] [RGRV 26.1] [RGRV 26.2]
[RGRV 38] [RGRV 42.1] [RGRV 52.3.a)] [RGRV 53.1] [RGRV 57.3] [RGRV 58] [RGRV 58 bis.1] [RGRV 67.1] La
tabla completa de los trámites que el reglamento mide en días. -/
def todosLosTramites : List Tramite :=
  [.subsanacionDelEscrito, .acreditacionDeLaRepresentacion, .remisionDeLaCopiaDelExpediente,
    .audienciaEnLosProcedimientosEspeciales, .propuestaDeResolucionDeLaDevolucion,
    .alegacionesDeLosNuevosInteresados, .alegacionesSobreCuestionesNoPlanteadas,
    .alegacionesSobreLaCondicionDeInteresado, .alegacionesSobreLaModificacionDeLaSuspension,
    .conformidadConLaAnulacion, .alegacionesPorLaIncompetenciaTerritorial,
    .alegacionesTrasLasPruebasDeOficio, .cuestionesIncidentales,
    .alegacionesSobreLaCuestionPrejudicial, .alegacionesComplementariasDeLaCuestionPrejudicial,
    .cuantificacionDeLaReduccionDeLaGarantia]

/-- [RGRV 2.2] La tabla recoge los dieciséis trámites del reglamento. -/
theorem la_tabla_tiene_dieciseis_tramites : todosLosTramites.length = 16 := rfl

/-- [RGRV 5.3] [RGRV 52.3.a)] [RGRV 53.1] [RGRV 58] [RGRV 58 bis.1] [RGRV 67.1] Seis trámites duran
quince días: la audiencia de los procedimientos especiales, la conformidad con la anulación, la alegación
por incompetencia territorial, los incidentes, la alegación sobre la cuestión prejudicial y la
cuantificación de la reducción de garantía. -/
theorem hay_seis_tramites_de_quince_dias :
    (todosLosTramites.filter (fun t => t.plazoEnDias == 15)).length = 6 := by
  decide

/-- [RGRV 2.2] [RGRV 3.2] [RGRV 8.2] [RGRV 11.2] [RGRV 18.3] [RGRV 26.1] [RGRV 26.2] [RGRV 38]
[RGRV 42.1] [RGRV 57.3] [RGRV 58 bis.1] Los otros diez trámites duran diez días. -/
theorem los_otros_diez_tramites_duran_diez_dias :
    (todosLosTramites.filter (fun t => t.plazoEnDias == 10)).length = 10 := by
  decide

/-- [RGRV 2.2] La tabla no repite ningún trámite: cada uno aparece una sola vez. -/
theorem la_tabla_no_repite_tramites : todosLosTramites.Nodup := by
  decide

/-- [RGRV 2.2] No hay en el reglamento ningún trámite de días distinto de diez o de quince: los plazos en
días de este reglamento son esos dos. -/
theorem no_hay_plazos_en_dias_distintos :
    (todosLosTramites.filter (fun t => t.plazoEnDias != 10 && t.plazoEnDias != 15)).length = 0 := by
  decide

/-- [RGRV 25.3] [RGRV 41.1] Vía a la que se extiende la suspensión cuando la garantía es un depósito de
dinero. -/
inductive AlcanceEconomicoAdministrativo where
  /-- [RGRV 25.3] La garantía cubre sólo el recurso de reposición. -/
  | soloElRecursoDeReposicion
  /-- [RGRV 25.3] Se extiende al procedimiento abreviado. -/
  | abreviado
  /-- [RGRV 25.3] Se extiende al procedimiento general. -/
  | general
  /-- [RGRV 25.3] Se extiende hasta la resolución susceptible de recurso de alzada ordinario. -/
  | conAlzadaOrdinaria
  deriving Repr, DecidableEq

/-- [RGRV 25.3] Meses de intereses que cubre el depósito de dinero en el recurso de reposición: uno, y
además los seis meses del abreviado, el año del general o los dos años de la alzada cuando la
suspensión extiende sus efectos a la vía económico-administrativa. -/
def mesesDelDepositoEnElRecursoDeReposicion (c : Criterios) :
    AlcanceEconomicoAdministrativo → Nat
  | .soloElRecursoDeReposicion => 1
  | .abreviado => if c.losMesesDelDepositoSeAcumulan then 1 + 6 else 6
  | .general => if c.losMesesDelDepositoSeAcumulan then 1 + 12 else 12
  | .conAlzadaOrdinaria => if c.losMesesDelDepositoSeAcumulan then 1 + 24 else 24

/-- [RGRV 41.1] Meses de intereses que cubre el depósito de dinero cuando la suspensión se pide ya en
la vía económico-administrativa: seis meses en el abreviado, un año en el general y dos años si la
resolución es susceptible de alzada ordinaria. -/
def mesesDelDepositoEnLaViaEconomicoAdministrativa : AlcanceEconomicoAdministrativo → Nat
  | .soloElRecursoDeReposicion => 0
  | .abreviado => 6
  | .general => 12
  | .conAlzadaOrdinaria => 24

/-- [RGRV 25.3] El depósito del recurso de reposición cubre un mes aunque no se extienda a más vía. -/
example : mesesDelDepositoEnElRecursoDeReposicion {} .soloElRecursoDeReposicion = 1 := by decide

/-- [RGRV 25.3] Extendido al abreviado, el depósito del recurso cubre siete meses. -/
example : mesesDelDepositoEnElRecursoDeReposicion {} .abreviado = 7 := by decide

/-- [RGRV 41.1] Pedido en la vía económico-administrativa abreviada, el depósito cubre seis meses. -/
example : mesesDelDepositoEnLaViaEconomicoAdministrativa .abreviado = 6 := by decide

/-- [RGRV 25.3] El depósito del recurso de reposición cubre, en la lectura acumulativa adoptada, un mes
más que el mismo depósito pedido en la vía económico-administrativa. -/
theorem el_deposito_del_recurso_cubre_un_mes_mas (h : c.losMesesDelDepositoSeAcumulan = true)
    (a : AlcanceEconomicoAdministrativo) :
    mesesDelDepositoEnElRecursoDeReposicion c a =
      mesesDelDepositoEnLaViaEconomicoAdministrativa a + 1 := by
  cases a <;> simp [mesesDelDepositoEnElRecursoDeReposicion,
    mesesDelDepositoEnLaViaEconomicoAdministrativa, h]

/-- [RGRV 41.1] El depósito de la vía general cubre el doble que el del abreviado. -/
theorem el_deposito_del_general_duplica_el_del_abreviado :
    mesesDelDepositoEnLaViaEconomicoAdministrativa .general =
      2 * mesesDelDepositoEnLaViaEconomicoAdministrativa .abreviado := by
  decide

/-- [RGRV 25.3] [RGRV 41.1] Sin extensión a la vía económico-administrativa no hay meses que cubrir por
esa vía. -/
example : mesesDelDepositoEnLaViaEconomicoAdministrativa .soloElRecursoDeReposicion = 0 := by decide

/-! ## Título I — disposiciones generales (arts. 1 a 3) -/

/-- [RGRV 1.1] Materias que desarrolla el reglamento. -/
inductive MateriaDelReglamento where
  /-- [RGRV 1.1] La revisión en vía administrativa. -/
  | revisionEnViaAdministrativa
  /-- [RGRV 1.1] El reembolso del coste de las garantías aportadas para suspender un acto declarado
  improcedente. -/
  | reembolsoDelCosteDeLasGarantias
  deriving Repr, DecidableEq

/-- [RGRV 1.1] Las dos materias que el reglamento desarrolla. -/
def materiasDelReglamento : List MateriaDelReglamento :=
  [.revisionEnViaAdministrativa, .reembolsoDelCosteDeLasGarantias]

/-- [RGRV 1.1] El reglamento desarrolla dos materias, no sólo la revisión. -/
theorem hay_dos_materias : materiasDelReglamento.length = 2 := rfl

/-- [RGRV 1.1] El reembolso del coste de las garantías está entre las materias del reglamento. -/
theorem el_reembolso_esta_entre_las_materias :
    MateriaDelReglamento.reembolsoDelCosteDeLasGarantias ∈ materiasDelReglamento := by decide

/-- [RGRV 1.2] El reglamento se aplica en los términos que fija el art. 1 de la Ley 58/2003: el ámbito lo
determina la ley y el reglamento no lo fija por sí. -/
def elAmbitoLoFijaLaLey : Bool := true

/-- [RGRV 1.2] El reglamento no tiene ámbito propio: el ámbito es el de la ley. -/
theorem el_ambito_no_es_propio_del_reglamento : elAmbitoLoFijaLaLey = true := rfl

/-- [RGRV 2.1] Extremos que debe contener el escrito de iniciación de los procedimientos del
reglamento. La letra f) remite a «cualquier otro establecido en la normativa aplicable», que no es
comprobable y no se modela. -/
structure EscritoDeIniciacion where
  /-- [RGRV 2.1.a)] Nombre, identificación fiscal y domicilio, con identificación del representante. -/
  identificacionDelInteresado : Bool := false
  /-- [RGRV 2.1.b)] Órgano ante el que se formula el recurso, la reclamación o la solicitud. -/
  organoAnteElQueSeFormula : Bool := false
  /-- [RGRV 2.1.c)] Acto impugnado o actuación objeto del expediente, su fecha y la pretensión. -/
  actoImpugnadoYPretension : Bool := false
  /-- [RGRV 2.1.d)] Domicilio señalado a efectos de notificaciones. -/
  domicilioParaNotificaciones : Bool := false
  /-- [RGRV 2.1.e)] Lugar, fecha y firma del escrito. -/
  lugarFechaYFirma : Bool := false
  deriving Repr, DecidableEq

/-- [RGRV 2.1] El escrito reúne los extremos exigidos por las letras a) a e). -/
def EscritoDeIniciacion.estaCompleto (e : EscritoDeIniciacion) : Bool :=
  e.identificacionDelInteresado && e.organoAnteElQueSeFormula && e.actoImpugnadoYPretension &&
    e.domicilioParaNotificaciones && e.lugarFechaYFirma

/-- [RGRV 2.1] Un escrito con las cinco menciones está completo. -/
example : ({ identificacionDelInteresado := true, organoAnteElQueSeFormula := true, actoImpugnadoYPretension := true, domicilioParaNotificaciones := true, lugarFechaYFirma := true } :
      EscritoDeIniciacion).estaCompleto = true := by decide

/-- [RGRV 2.1.e)] Sin firma el escrito no reúne los extremos exigidos. -/
example : ({ identificacionDelInteresado := true, organoAnteElQueSeFormula := true, actoImpugnadoYPretension := true, domicilioParaNotificaciones := true, lugarFechaYFirma := false } :
      EscritoDeIniciacion).estaCompleto = false := by decide

/-- [RGRV 2.2] Días para subsanar la falta o acompañar los documentos preceptivos. -/
def diasParaSubsanar : Nat := Tramite.subsanacionDelEscrito.plazoEnDias

/-- [RGRV 2.2] Suerte del escrito de iniciación. -/
inductive SuerteDeLaSolicitud where
  /-- [RGRV 2.2] El requerimiento se atiende en plazo y el procedimiento sigue. -/
  | continua
  /-- [RGRV 2.2] El requerimiento no se atiende: archivo de las actuaciones y escrito tenido por no
  presentado. -/
  | seArchivaYSeTienePorNoPresentada
  deriving Repr, DecidableEq

/-- [RGRV 2.2] Atendido el requerimiento en plazo, el procedimiento sigue; no atendido, se archiva y
el escrito se tiene por no presentado. -/
def suerteDeLaSolicitud (subsanadaEnPlazo : Bool) : SuerteDeLaSolicitud :=
  if subsanadaEnPlazo then .continua else .seArchivaYSeTienePorNoPresentada

/-- [RGRV 2.2] El escrito no subsanado se tiene por no presentado. -/
theorem el_escrito_no_subsanado_se_tiene_por_no_presentado :
    suerteDeLaSolicitud false = .seArchivaYSeTienePorNoPresentada := rfl

/-- [RGRV 2.2] El escrito subsanado en plazo sigue su curso. -/
theorem el_escrito_subsanado_sigue : suerteDeLaSolicitud true = .continua := rfl

/-- [RGRV 2.2] La subsanación da diez días. -/
example : diasParaSubsanar = 10 := by decide

/-- [RGRV 2.2] La falta de atención al requerimiento no deja el escrito pendiente, sino archivado. -/
example : suerteDeLaSolicitud false = .seArchivaYSeTienePorNoPresentada := by decide

/-- [RGRV 2.2] Las normas especiales de subsanación del reglamento prevalecen sobre la general. -/
def laNormaEspecialDeSubsanacionPrevalece : Bool := true

/-- [RGRV 2.2] La subsanación general cede ante las reglas especiales del reglamento. -/
theorem la_subsanacion_general_cede : laNormaEspecialDeSubsanacionPrevalece = true := rfl

/-- [RGRV 2 bis] Efecto de la comunicación de la terminación del procedimiento amistoso. -/
inductive EfectoDeLaTerminacionDelProcedimientoAmistoso where
  /-- [RGRV 2 bis] Se alza la suspensión del procedimiento de revisión y se resuelve. -/
  | seAlzaLaSuspensionYSeResuelve
  deriving Repr, DecidableEq

/-- [RGRV 2 bis] La suspensión del procedimiento de revisión por procedimiento amistoso se alza con la
comunicación de su terminación. -/
def efectoDeLaTerminacionDelProcedimientoAmistoso :
    EfectoDeLaTerminacionDelProcedimientoAmistoso :=
  .seAlzaLaSuspensionYSeResuelve

/-- [RGRV 2 bis] La autoridad competente española comunica al órgano revisor la terminación del
procedimiento amistoso, con copia del acuerdo, a los efectos de alzar la suspensión. -/
def laAutoridadCompetenteComunicaLaTerminacion : Bool := true

/-- [RGRV 2 bis] El alzamiento de la suspensión va precedido de la comunicación de la terminación y de la
copia del acuerdo. -/
theorem el_alzamiento_exige_comunicacion :
    laAutoridadCompetenteComunicaLaTerminacion = true ∧
      efectoDeLaTerminacionDelProcedimientoAmistoso = .seAlzaLaSuspensionYSeResuelve := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 3.1] La representación debe acreditarse de forma bastante. -/
def laRepresentacionDebeSerBastante : Bool := true

/-- [RGRV 3.2] Días para aportar o subsanar el documento acreditativo de la representación. -/
def diasParaAcreditarLaRepresentacion : Nat := Tramite.acreditacionDeLaRepresentacion.plazoEnDias

/-- [RGRV 3.2] En el mismo plazo de diez días el interesado puede ratificar lo actuado por el
representante. -/
def sePuedeRatificarEnElMismoPlazo : Bool := true

/-- [RGRV 3.2] El plazo de representación es de diez días. -/
example : diasParaAcreditarLaRepresentacion = 10 := by decide

/-- [RGRV 3.2] Aportar el documento y ratificar lo actuado son dos facultades del mismo plazo. -/
theorem ratificar_cabe_en_el_plazo_de_representacion :
    sePuedeRatificarEnElMismoPlazo = true ∧ laRepresentacionDebeSerBastante = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 3.2] Consecuencia de no acreditar la representación en plazo, según la lectura adoptada. -/
def suerteDelEscritoSinRepresentacion (c : Criterios) : SuerteDeLaSolicitud :=
  if c.elDefectoDeRepresentacionArchiva then .seArchivaYSeTienePorNoPresentada else .continua

/-- [RGRV 3.2] Con la lectura adoptada, el escrito sin representación acreditada se archiva. -/
example : suerteDelEscritoSinRepresentacion {} = .seArchivaYSeTienePorNoPresentada := by decide

/-! ## Título II — procedimientos especiales de revisión (arts. 4 a 20) -/

/-- [RGRV 4] [RGRV 7] [RGRV 10] [RGRV 13] [RGRV 15.b)] Los cinco procedimientos especiales de revisión
del título II. -/
inductive ProcedimientoEspecial where
  /-- [RGRV 4] Revisión de actos nulos de pleno derecho. -/
  | nulidad
  /-- [RGRV 7] Declaración de lesividad de actos anulables. -/
  | lesividad
  /-- [RGRV 10] Revocación. -/
  | revocacion
  /-- [RGRV 13] Rectificación de errores. -/
  | rectificacionDeErrores
  /-- [RGRV 14] [RGRV 15] [RGRV 17] Devolución de ingresos indebidos. -/
  | devolucionDeIngresosIndebidos
  deriving Repr, DecidableEq

/-- [RGRV 4.1] [RGRV 7] [RGRV 10.1] [RGRV 13.1] [RGRV 17.1] ¿Puede iniciarse el procedimiento de
oficio? -/
def ProcedimientoEspecial.admiteIniciacionDeOficio : ProcedimientoEspecial → Bool
  | .nulidad => true
  | .lesividad => true
  | .revocacion => true
  | .rectificacionDeErrores => true
  | .devolucionDeIngresosIndebidos => true

/-- [RGRV 4.1] [RGRV 10.1] [RGRV 13.2] [RGRV 17.1] ¿Puede iniciarse a instancia del interesado? La
lesividad y la revocación se inician exclusivamente de oficio: en la revocación el escrito del
interesado sólo obliga a acusar recibo. -/
def ProcedimientoEspecial.admiteIniciacionAInstancia : ProcedimientoEspecial → Bool
  | .nulidad => true
  | .lesividad => false
  | .revocacion => false
  | .rectificacionDeErrores => true
  | .devolucionDeIngresosIndebidos => true

/-- [RGRV 7] La lesividad no puede instarla el interesado: sólo la Administración. -/
theorem la_lesividad_no_se_inicia_a_instancia :
    ProcedimientoEspecial.lesividad.admiteIniciacionAInstancia = false := rfl

/-- [RGRV 10.1] La revocación se inicia exclusivamente de oficio. -/
theorem la_revocacion_es_solo_de_oficio :
    ProcedimientoEspecial.revocacion.admiteIniciacionAInstancia = false := rfl

/-- [RGRV 4.1] La nulidad puede iniciarse de las dos formas. -/
theorem la_nulidad_se_inicia_de_las_dos_formas :
    ProcedimientoEspecial.nulidad.admiteIniciacionDeOficio = true ∧
      ProcedimientoEspecial.nulidad.admiteIniciacionAInstancia = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 6.2] La declaración de nulidad exige el dictamen favorable del Consejo de Estado u órgano
equivalente de la comunidad autónoma. -/
def laNulidadExigeDictamenFavorable : Bool := true

/-- [RGRV 6.2] Sin dictamen favorable no hay declaración de nulidad. -/
def sePuedeDeclararLaNulidad (dictamenFavorable : Bool) : Bool := dictamenFavorable

/-- [RGRV 6.2] El dictamen desfavorable impide declarar la nulidad. -/
theorem el_dictamen_desfavorable_impide_la_nulidad : sePuedeDeclararLaNulidad false = false := rfl

/-- [RGRV 6.2] El dictamen favorable permite declararla. -/
theorem el_dictamen_favorable_permite_la_nulidad : sePuedeDeclararLaNulidad true = true := rfl

/-- [RGRV 6.1] El dictamen se solicita en todo caso, aunque la resolución no vaya a declarar la
nulidad. -/
def elDictamenSeSolicitaSiempre : Bool := true

/-- [RGRV 6.1] El dictamen se pide siempre, pero sólo su sentido favorable habilita la declaración. -/
theorem el_dictamen_se_pide_aunque_desfavorable :
    elDictamenSeSolicitaSiempre = true ∧ sePuedeDeclararLaNulidad false = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 4.1] El inicio de oficio del procedimiento de nulidad se notifica al interesado. -/
def seNotificaElInicioDeOficio : Bool := true

/-- [RGRV 4.1] Nadie queda al margen de una revisión de nulidad abierta de oficio. -/
theorem el_inicio_de_oficio_se_notifica : seNotificaElInicioDeOficio = true := rfl

/-- [RGRV 5.1] [RGRV 8.1] [RGRV 11.1] El órgano competente para tramitar es el que establezca la norma de
organización específica. -/
def elOrganoQueTramitaLoFijaLaNormaDeOrganizacion : Bool := true

/-- [RGRV 5.2] El órgano que tramita pide al que dictó el acto copia cotejada del expediente e informe de
los antecedentes relevantes. -/
def sePideCopiaCotejadaYInformeDeAntecedentes : Bool := true

/-- [RGRV 5.4] [RGRV 8.4] [RGRV 11.4] Concluida la audiencia, el órgano que tramita formula la propuesta
de resolución. -/
def seFormulaLaPropuestaTrasLaAudiencia : Bool := true

/-- [RGRV 5.2] El expediente se pide con copia cotejada e informe, no basta con el acuerdo. -/
theorem la_tramitacion_requiere_expediente_e_informe :
    sePideCopiaCotejadaYInformeDeAntecedentes = true ∧
      seFormulaLaPropuestaTrasLaAudiencia = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 6.3] En el ámbito de competencias del Estado resuelve el Ministro de Economía y Hacienda, que
puede delegar. -/
def elMinistroResuelveLaNulidadYPuedeDelegar : Bool := true

/-- [RGRV 5.3] [RGRV 8.3] [RGRV 11.3] [RGRV 13.1] [RGRV 18.3] Plazo de audiencia de cada procedimiento
especial: quince días en los cuatro primeros y diez en la devolución. -/
def ProcedimientoEspecial.plazoDeAudienciaEnDias : ProcedimientoEspecial → Nat
  | .nulidad => Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias
  | .lesividad => Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias
  | .revocacion => Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias
  | .rectificacionDeErrores => Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias
  | .devolucionDeIngresosIndebidos => Tramite.propuestaDeResolucionDeLaDevolucion.plazoEnDias

/-- [RGRV 8.3] La audiencia de la lesividad es de quince días. -/
example : ProcedimientoEspecial.lesividad.plazoDeAudienciaEnDias = 15 := by decide

/-- [RGRV 18.3] La audiencia de la devolución es de diez días. -/
example : ProcedimientoEspecial.devolucionDeIngresosIndebidos.plazoDeAudienciaEnDias = 10 := by decide

/-- [RGRV 18.3] La devolución de ingresos indebidos da a la propuesta de resolución menos plazo que la
audiencia de los demás procedimientos especiales. -/
theorem la_devolucion_da_menos_audiencia_que_la_lesividad :
    ProcedimientoEspecial.devolucionDeIngresosIndebidos.plazoDeAudienciaEnDias <
      ProcedimientoEspecial.lesividad.plazoDeAudienciaEnDias := by
  decide

/-- [RGRV 5.2] [RGRV 8.2] [RGRV 11.2] Plazo para que el órgano que dictó el acto remita la copia
cotejada del expediente. El art. 5.2 no lo fija. -/
def plazoDeRemisionDelExpediente : ProcedimientoEspecial → Option Nat
  | .nulidad => none
  | .lesividad => some Tramite.remisionDeLaCopiaDelExpediente.plazoEnDias
  | .revocacion => some Tramite.remisionDeLaCopiaDelExpediente.plazoEnDias
  | .rectificacionDeErrores => none
  | .devolucionDeIngresosIndebidos => none

/-- [RGRV 8.2] En la lesividad el expediente se remite en diez días. -/
example : plazoDeRemisionDelExpediente .lesividad = some 10 := by decide

/-- [RGRV 5.2] En la nulidad el reglamento no fija plazo de remisión del expediente. -/
example : plazoDeRemisionDelExpediente .nulidad = none := by decide

/-- [RGRV 8.2] [RGRV 11.2] Los dos procedimientos que fijan plazo de remisión lo fijan en el mismo
número de días. -/
theorem la_lesividad_y_la_revocacion_comparten_plazo_de_remision :
    plazoDeRemisionDelExpediente .lesividad = plazoDeRemisionDelExpediente .revocacion := rfl

/-- [RGRV 8.5] [RGRV 11.4] ¿Exige el procedimiento un informe del órgano con funciones de asesoramiento
jurídico sobre la procedencia de la lesividad o de la revocación? -/
def ProcedimientoEspecial.exigeInformeJuridico : ProcedimientoEspecial → Bool
  | .nulidad => false
  | .lesividad => true
  | .revocacion => true
  | .rectificacionDeErrores => false
  | .devolucionDeIngresosIndebidos => false

/-- [RGRV 8.5] La lesividad exige informe jurídico. -/
theorem la_lesividad_exige_informe_juridico :
    ProcedimientoEspecial.lesividad.exigeInformeJuridico = true := rfl

/-- [RGRV 11.4] La revocación exige informe jurídico. -/
theorem la_revocacion_exige_informe_juridico :
    ProcedimientoEspecial.revocacion.exigeInformeJuridico = true := rfl

/-- [RGRV 6.2] La nulidad no exige informe jurídico: exige dictamen del Consejo de Estado. -/
theorem la_nulidad_no_exige_informe_juridico :
    ProcedimientoEspecial.nulidad.exigeInformeJuridico = false := rfl

/-- [RGRV 7] El inicio del procedimiento de lesividad se notifica al interesado. -/
def seNotificaElInicioDeLaLesividad : Bool := true

/-- [RGRV 8.6] Recibido el informe jurídico, se remite copia cotejada del expediente completo al órgano
competente para resolver. -/
def seRemiteElExpedienteCompletoAlOrganoQueResuelve : Bool := true

/-- [RGRV 9.1] Declarada la lesividad, la resolución se remite al órgano encargado de la defensa en juicio
para impugnarla en vía contencioso-administrativa. -/
def laLesividadSeRemiteParaImpugnarlaEnLaJurisdiccion : Bool := true

/-- [RGRV 9.2] En el ámbito de la Administración General del Estado resuelve el Ministro de Economía y
Hacienda, que puede delegar. -/
def elMinistroResuelveLaLesividadYPuedeDelegar : Bool := true

/-- [RGRV 8.5] [RGRV 9.1] La lesividad no se declara para ejecutarla, sino para impugnarla ante la
jurisdicción: la declaración abre el proceso, no lo cierra. -/
theorem la_lesividad_abre_la_via_judicial :
    laLesividadSeRemiteParaImpugnarlaEnLaJurisdiccion = true ∧
      ProcedimientoEspecial.lesividad.exigeInformeJuridico = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 4.2] Supuestos del art. 217.3 de la Ley 58/2003 en que cabe inadmitir a trámite la solicitud
de revisión de nulidad: haber desestimado ya un recurso contra el mismo acto, o haber caducado la
acción. -/
inductive CausaDeInadmisionDeLaNulidad where
  /-- [RGRV 4.2] Ya se desestimó por el fondo un recurso o reclamación contra el acto. -/
  | yaSeDesestimoPorElFondo
  /-- [RGRV 4.2] La acción de nulidad ha caducado. -/
  | accionCaducada
  deriving Repr, DecidableEq

/-- [RGRV 4.1] [RGRV 4.2] Forma de iniciarse el procedimiento de revisión de nulidad. -/
inductive IniciativaDeLaNulidad where
  /-- [RGRV 4.1] De oficio, por acuerdo del órgano que dictó el acto o de su superior jerárquico. -/
  | deOficio
  /-- [RGRV 4.1] A instancia del interesado, con escrito dirigido al órgano que dictó el acto. -/
  | aInstanciaDelInteresado
  deriving Repr, DecidableEq

/-- [RGRV 4.2] El acuerdo de inadmisión es motivado. -/
def laInadmisionDeLaNulidadEsMotivada : Bool := true

/-- [RGRV 4.2] ¿Cabe inadmitir a trámite? Sólo la solicitud del interesado y sólo concurriendo una causa
de las del art. 217.3 de la Ley 58/2003; el inicio de oficio no se inadmite. -/
def cabeInadmisionATramite :
    IniciativaDeLaNulidad → Option CausaDeInadmisionDeLaNulidad → Bool
  | .deOficio, _ => false
  | .aInstanciaDelInteresado, some _ => true
  | .aInstanciaDelInteresado, none => false

/-- [RGRV 4.2] La solicitud con una causa del art. 217.3 cabe inadmitirla. -/
theorem la_solicitud_con_causa_cabe_inadmitirla :
    cabeInadmisionATramite .aInstanciaDelInteresado
      (some .yaSeDesestimoPorElFondo) = true := rfl

/-- [RGRV 4.2] La solicitud sin causa del art. 217.3 no se inadmite a trámite. -/
theorem la_solicitud_sin_causa_no_cabe_inadmitirla :
    cabeInadmisionATramite .aInstanciaDelInteresado none = false := rfl

/-- [RGRV 4.2] La inadmisión no alcanza al procedimiento iniciado de oficio, sea cual sea la causa: se
sigue de oficio. -/
theorem la_inadmision_solo_alcanza_a_las_solicitudes
    (causa : Option CausaDeInadmisionDeLaNulidad) :
    cabeInadmisionATramite .deOficio causa = false := by
  cases causa <;> rfl

/-- [RGRV 4.2] La inadmisión es motivada y no paraliza la revisión de oficio. -/
theorem la_inadmision_es_motivada_y_no_frena_la_de_oficio
    (causa : Option CausaDeInadmisionDeLaNulidad) :
    laInadmisionDeLaNulidadEsMotivada = true ∧
      cabeInadmisionATramite .deOficio causa = false := by
  refine ⟨rfl, ?_⟩
  cases causa <;> rfl

/-- [RGRV 10.3] ¿Es revocable el acto mientras pende la impugnación en vía económico-administrativa? -/
def esRevocablePendienteLaImpugnacion (hayResolucionOAcuerdoDeTerminacionDelTribunal : Bool) :
    Bool :=
  !hayResolucionOAcuerdoDeTerminacionDelTribunal

/-- [RGRV 10.3] Dictada la resolución del tribunal, el acto deja de ser revocable. -/
theorem la_resolucion_del_tribunal_cierra_la_revocacion :
    esRevocablePendienteLaImpugnacion true = false := rfl

/-- [RGRV 10.3] Mientras el tribunal no resuelve, la revocación sigue abierta. -/
theorem la_revocacion_sigue_abierta_mientras_no_hay_resolucion :
    esRevocablePendienteLaImpugnacion false = true := rfl

/-- [RGRV 10.3] Las resoluciones y acuerdos de terminación de los tribunales económico-administrativos
no son revocables. -/
def sonRevocablesLasResolucionesDelTribunal : Bool := false

/-- [RGRV 10.3] La resolución del tribunal y los actos a que se refiere quedan fuera de la revocación. -/
theorem las_resoluciones_del_tribunal_no_son_revocables :
    sonRevocablesLasResolucionesDelTribunal = false := rfl

/-- [RGRV 10.1] El escrito por el que el interesado promueve la revocación sólo obliga a la
Administración a acusar recibo. -/
def elEscritoDelInteresadoObligaAAcusarRecibo : Bool := true

/-- [RGRV 10.1] Promover la revocación no obliga a resolverla. -/
def elEscritoSobreLaRevocacionObligaAResolver : Bool := false

/-- [RGRV 10.1] El escrito del interesado se acusa recibo, pero no abre un procedimiento a su
instancia. -/
theorem el_escrito_de_revocacion_no_obliga_a_resolver :
    elEscritoDelInteresadoObligaAAcusarRecibo = true ∧
      elEscritoSobreLaRevocacionObligaAResolver = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 10.2] Papel que corresponde a un órgano en el inicio de la revocación. -/
inductive PapelEnLaRevocacion where
  /-- [RGRV 10.2] Acuerda el inicio: sólo el superior jerárquico del que dictó el acto. -/
  | acuerda
  /-- [RGRV 10.2] Sólo propone el inicio, de forma motivada: el autor del acto o cualquier otro órgano
  de la misma Administración pública. -/
  | propone
  deriving Repr, DecidableEq

/-- [RGRV 10.2] Acuerda el inicio el superior jerárquico del que dictó el acto; el autor del acto y los
demás órganos de la misma Administración sólo pueden proponerlo. -/
def papelEnLaRevocacion (esElSuperiorJerarquicoDelAutor : Bool) : PapelEnLaRevocacion :=
  if esElSuperiorJerarquicoDelAutor then .acuerda else .propone

/-- [RGRV 10.2] El superior jerárquico del autor acuerda el inicio. -/
theorem el_superior_acuerda_el_inicio : papelEnLaRevocacion true = .acuerda := rfl

/-- [RGRV 10.2] Quien no es el superior jerárquico del autor sólo propone el inicio, sea el propio autor o
cualquier otro órgano de la misma Administración. -/
theorem el_autor_y_los_demas_organos_solo_proponen :
    papelEnLaRevocacion false = .propone := rfl

/-- [RGRV 10.2] Ni el autor del acto ni otro órgano de la misma Administración acuerdan la revocación. -/
theorem el_autor_del_acto_no_acuerda_su_revocacion :
    papelEnLaRevocacion false ≠ .acuerda := by decide

/-- [RGRV 12] Órgano que resuelve la revocación en el ámbito del Estado. -/
inductive OrganoQueResuelveLaRevocacion where
  /-- [RGRV 12] El director general o el director del departamento de la Agencia Estatal de
  Administración Tributaria de que depende el órgano que dictó el acto. -/
  | directorGeneralODirectorDeDepartamento
  /-- [RGRV 12] El superior jerárquico inmediato, cuando el acto lo dictó un director general o un
  director de departamento. -/
  | superiorJerarquicoInmediato
  deriving Repr, DecidableEq

/-- [RGRV 12] Resuelve el director general o de departamento competente y, si el acto lo dictó uno de
ellos, su superior jerárquico inmediato. -/
def organoQueResuelveLaRevocacion (loDictoUnDirector : Bool) : OrganoQueResuelveLaRevocacion :=
  if loDictoUnDirector then .superiorJerarquicoInmediato else .directorGeneralODirectorDeDepartamento

/-- [RGRV 12] El director general que dictó el acto no resuelve su revocación: resuelve su superior. -/
theorem el_director_no_resuelve_la_revocacion_de_su_acto :
    organoQueResuelveLaRevocacion true = .superiorJerarquicoInmediato := rfl

/-- [RGRV 12] Fuera de ese caso resuelve el director general o de departamento competente. -/
theorem resuelve_el_director_competente :
    organoQueResuelveLaRevocacion false = .directorGeneralODirectorDeDepartamento := rfl

/-- [RGRV 13.1] Cuando la rectificación de errores se inicia de oficio y no beneficia al interesado, se
notifica la propuesta para alegar en quince días. -/
def diasParaAlegarSobreLaPropuestaDeRectificacion : Nat :=
  Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias

/-- [RGRV 13.1] La rectificación en beneficio de los interesados permite notificar directamente la
resolución. -/
def laRectificacionEnBeneficioPermiteResolverSinPropuesta : Bool := true

/-- [RGRV 13.2] Iniciada a instancia del interesado, la Administración puede resolver directamente si no
hay otros hechos, alegaciones ni pruebas que los suyos. -/
def sePuedeResolverDirectamente (hayOtrosHechos : Bool) : Bool := !hayOtrosHechos

/-- [RGRV 13.1] Sin beneficio para el interesado hay propuesta y quince días. -/
example : diasParaAlegarSobreLaPropuestaDeRectificacion = 15 := by decide

/-- [RGRV 13.2] Con hechos distintos de los alegados hay que notificar la propuesta. -/
theorem con_otros_hechos_hay_propuesta : sePuedeResolverDirectamente true = false := rfl

/-- [RGRV 13.2] Sin otros hechos se resuelve directamente. -/
theorem sin_otros_hechos_se_resuelve_directamente : sePuedeResolverDirectamente false = true := rfl

/-- [RGRV 13.1] [RGRV 13.2] La rectificación en beneficio permite resolver sin propuesta aunque el
procedimiento se haya iniciado de oficio. -/
theorem el_beneficio_ahorra_la_propuesta :
    laRectificacionEnBeneficioPermiteResolverSinPropuesta = true ∧
      sePuedeResolverDirectamente false = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 13.3] La ejecución de los actos puede suspenderse sin garantía cuando al dictarlos se pudo
incurrir en error aritmético, material o de hecho. -/
def seSuspendeSinGarantiaPorError : Bool := true

/-- [RGRV 13.3] La suspensión del art. 13.3 no exige garantía. -/
def laSuspensionPorErrorExigeGarantia : Bool := false

/-- [RGRV 13.3] Se suspende sin garantía por error aritmético, material o de hecho. -/
theorem la_suspension_por_error_no_exige_garantia :
    seSuspendeSinGarantiaPorError = true ∧ laSuspensionPorErrorExigeGarantia = false := by
  refine ⟨rfl, rfl⟩

/-! ### Devolución de ingresos indebidos (arts. 14 a 20) -/

/-- [RGRV 14.1] Personas y entidades legitimadas para instar la devolución de ingresos indebidos. -/
inductive LegitimadoParaSolicitar where
  /-- [RGRV 14.1.a)] El obligado tributario que ingresó lo indebido. -/
  | obligadoTributario
  /-- [RGRV 14.1.a)] El sujeto infractor que pagó una sanción indebida. -/
  | sujetoInfractor
  /-- [RGRV 14.1.a)] El sucesor de uno u otro. -/
  | sucesor
  /-- [RGRV 14.1.b)] Quien soportó la retención o el ingreso a cuenta repercutido. -/
  | quienSoportoLaRetencionOElIngresoACuenta
  /-- [RGRV 14.1.c)] Quien soportó la repercusión de un tributo. -/
  | quienSoportoLaRepercusion
  deriving Repr, DecidableEq

/-- [RGRV 14.1.a)] Los legitimados por haber realizado el ingreso indebido y sus sucesores. -/
def LegitimadoParaSolicitar.porElIngresoPropio : LegitimadoParaSolicitar → Bool
  | .obligadoTributario => true
  | .sujetoInfractor => true
  | .sucesor => true
  | _ => false

/-- [RGRV 14.1.b)] c)] Los legitimados por haber soportado la retención, el ingreso a cuenta o la
repercusión, que se añaden a los de la letra a). -/
def LegitimadoParaSolicitar.porHaberSoportado : LegitimadoParaSolicitar → Bool
  | .quienSoportoLaRetencionOElIngresoACuenta => true
  | .quienSoportoLaRepercusion => true
  | _ => false

/-- [RGRV 14.1] Todo legitimado lo es por una de las dos vías. -/
def LegitimadoParaSolicitar.estaLegitimado (l : LegitimadoParaSolicitar) : Bool :=
  l.porElIngresoPropio || l.porHaberSoportado

/-- [RGRV 14.1.b)] Quien soportó la retención puede solicitar la devolución sin haber ingresado él. -/
theorem el_que_soporto_la_retencion_esta_legitimado :
    LegitimadoParaSolicitar.quienSoportoLaRetencionOElIngresoACuenta.estaLegitimado = true := rfl

/-- [RGRV 14.1.c)] Quien soportó la repercusión también está legitimado. -/
theorem el_que_soporto_la_repercusion_esta_legitimado :
    LegitimadoParaSolicitar.quienSoportoLaRepercusion.estaLegitimado = true := rfl

/-- [RGRV 14.1.a)] El sucesor está legitimado por la letra a). -/
theorem el_sucesor_esta_legitimado :
    LegitimadoParaSolicitar.sucesor.porElIngresoPropio = true := rfl

/-- [RGRV 14.2.b)] No procede restitución a quien soportó la retención cuando su importe se dedujo en
una autoliquidación o se tuvo en cuenta en una liquidación o en una devolución. -/
def procedeLaRestitucionAlQueSoportoLaRetencion
    (fueDeducidoOTenidoEnCuenta : Bool) : Bool :=
  !fueDeducidoOTenidoEnCuenta

/-- [RGRV 14.2.b)] La retención deducida no se restituye. -/
theorem la_retencion_deducida_no_se_restituye :
    procedeLaRestitucionAlQueSoportoLaRetencion true = false := rfl

/-- [RGRV 14.2.b)] La retención no deducida se restituye a quien la soportó. -/
theorem la_retencion_no_deducida_se_restituye :
    procedeLaRestitucionAlQueSoportoLaRetencion false = true := rfl

/-- [RGRV 14.2.c)] Requisitos del art. 14.2.c) para que quien soportó la repercusión obtenga la
devolución. -/
structure RepercusionSoportada where
  /-- [RGRV 14.2.c)1.º] La repercusión se efectuó mediante factura cuando la normativa lo exige. -/
  repercutidoMedianteFactura : Bool := false
  /-- [RGRV 14.2.c)2.º] Las cuotas indebidamente repercutidas se ingresaron. -/
  cuotasIngresadas : Bool := false
  /-- [RGRV 14.2.c)3.º] Las cuotas no se devolvieron antes a nadie. -/
  noDevueltasAntes : Bool := false
  /-- [RGRV 14.2.c)4.º] Importe de la cuota indebidamente repercutida. -/
  importeDeLaCuota : Centimos := 0
  /-- [RGRV 14.2.c)4.º] Importe que resultó deducible para quien soportó la repercusión. -/
  importeDeducible : Centimos := 0
  deriving Repr, DecidableEq

/-- [RGRV 14.2.c)] Devolución a quien soportó la repercusión: cero si falta alguno de los tres
requisitos formales, y en otro caso la cuota menos el importe deducible, que es cero cuando la
deducción fue total. -/
def devolucionAlQueSoportoLaRepercusion (r : RepercusionSoportada) : Centimos :=
  if r.repercutidoMedianteFactura && r.cuotasIngresadas && r.noDevueltasAntes then
    r.importeDeLaCuota - r.importeDeducible
  else 0

/-- [RGRV 14.2.c)4.º] Con derecho a la deducción total no hay nada que devolver. -/
example : devolucionAlQueSoportoLaRepercusion
    { repercutidoMedianteFactura := true, cuotasIngresadas := true, noDevueltasAntes := true,
      importeDeLaCuota := euros 1000, importeDeducible := euros 1000 } = 0 := by decide

/-- [RGRV 14.2.c)4.º] Con deducción parcial la devolución se limita al importe no deducible. -/
example : devolucionAlQueSoportoLaRepercusion
    { repercutidoMedianteFactura := true, cuotasIngresadas := true, noDevueltasAntes := true,
      importeDeLaCuota := euros 1000, importeDeducible := euros 300 } = euros 700 := by decide

/-- [RGRV 14.2.c)1.º] Sin factura no procede la devolución al repercutido. -/
example : devolucionAlQueSoportoLaRepercusion
    { repercutidoMedianteFactura := false, cuotasIngresadas := true, noDevueltasAntes := true,
      importeDeLaCuota := euros 1000 } = 0 := by decide

/-- [RGRV 14.2.c)3.º] Devuelta antes la cuota, no se devuelve dos veces. -/
theorem la_cuota_ya_devuelta_no_se_devuelve :
    devolucionAlQueSoportoLaRepercusion
      { repercutidoMedianteFactura := true, cuotasIngresadas := true, noDevueltasAntes := false,
        importeDeLaCuota := euros 1000 } = 0 := rfl

/-- [RGRV 14.3] El que soportó la retención o la repercusión insta la rectificación de la
autoliquidación con la que se hizo el ingreso indebido. -/
def seInstaLaRectificacionDeLaAutoliquidacion : Bool := true

/-- [RGRV 14.4] La devolución se realiza directamente a quien soportó la retención o la repercusión. -/
def laDevolucionSeHaceDirectamenteAlQueSoporto : Bool := true

/-- [RGRV 14.5] Cuando el derecho corresponde a los sucesores, su determinación se rige por la
normativa específica. -/
def losSucesoresSeRigenPorSuNormativaEspecifica : Bool := true

/-- [RGRV 14.3] [RGRV 14.4] Quien soportó el ingreso indebido no es un tercero: insta la rectificación
y cobra directamente. -/
theorem el_que_soporto_rectifica_y_cobra :
    seInstaLaRectificacionDeLaAutoliquidacion = true ∧
      laDevolucionSeHaceDirectamenteAlQueSoporto = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 15.1] Vías en que puede reconocerse el derecho a la devolución de ingresos indebidos. -/
inductive ViaDeReconocimiento where
  /-- [RGRV 15.1.a)] El procedimiento para el reconocimiento del derecho del art. 221.1 de la Ley
  58/2003. -/
  | procedimientoDeReconocimiento
  /-- [RGRV 15.1.b)] Un procedimiento especial de revisión. -/
  | procedimientoEspecialDeRevision
  /-- [RGRV 15.1.c)] La resolución firme de un recurso, de una reclamación o judicial. -/
  | resolucionFirmeDeRecursoReclamacionOJudicial
  /-- [RGRV 15.1.d)] Un procedimiento de aplicación de los tributos. -/
  | procedimientoDeAplicacionDeLosTributos
  /-- [RGRV 15.1.e)] La rectificación de la autoliquidación a instancia del obligado. -/
  | rectificacionDeLaAutoliquidacion
  /-- [RGRV 15.1.f)] Cualquier otro procedimiento de la normativa tributaria. -/
  | otroProcedimientoDeLaNormativaTributaria
  deriving Repr, DecidableEq

/-- [RGRV 15.1] Las seis vías de reconocimiento del derecho. -/
def viasDeReconocimiento : List ViaDeReconocimiento :=
  [.procedimientoDeReconocimiento, .procedimientoEspecialDeRevision,
    .resolucionFirmeDeRecursoReclamacionOJudicial, .procedimientoDeAplicacionDeLosTributos,
    .rectificacionDeLaAutoliquidacion, .otroProcedimientoDeLaNormativaTributaria]

/-- [RGRV 15.1] Son seis vías. -/
theorem hay_seis_vias_de_reconocimiento : viasDeReconocimiento.length = 6 := rfl

/-- [RGRV 15.1.b)] La devolución puede reconocerse en un procedimiento especial de revisión. -/
theorem la_via_del_procedimiento_especial_esta_entre_las_vias :
    ViaDeReconocimiento.procedimientoEspecialDeRevision ∈ viasDeReconocimiento := by decide

/-- [RGRV 15.2] La devolución mediante efectos timbrados se regula por orden del Ministro. -/
def laDevolucionConEfectosTimbradosSeRegulaPorOrden : Bool := true

/-- [RGRV 16] [RGRV 16.b)] Las costas satisfechas se devuelven sólo cuando el ingreso indebido se hizo
durante el procedimiento de apremio. -/
def costasQueSeDevuelven (ingresoEnApremio : Bool) (costas : Centimos) : Centimos :=
  if ingresoEnApremio then costas else 0

/-- [RGRV 16] Cantidad a devolver por ingreso indebido: el importe ingresado, las costas del apremio y
el interés de demora. -/
def cantidadADevolver (ingresoEnApremio : Bool) (ingreso costas interes : Centimos) : Centimos :=
  ingreso + costasQueSeDevuelven ingresoEnApremio costas + interes

/-- [RGRV 16.a)] [RGRV 16.c)] Sin costas de apremio la devolución es el ingreso más el interés. -/
example : cantidadADevolver false (euros 1000) (euros 200) (euros 50) = euros 1050 := by decide

/-- [RGRV 16.b)] Con ingreso en el procedimiento de apremio se devuelven también las costas. -/
example : cantidadADevolver true (euros 1000) (euros 200) (euros 50) = euros 1250 := by decide

/-- [RGRV 16.b)] Las costas sólo se devuelven si el ingreso fue en el apremio. -/
theorem las_costas_no_se_devuelven_fuera_del_apremio :
    costasQueSeDevuelven false (euros 200) = 0 := rfl

/-- [RGRV 16.c)] El interés de demora se debe sin que el obligado lo solicite. -/
def elInteresSeDebeSinSolicitud : Bool := true

/-- [RGRV 16.c)] La devolución incluye el interés aunque no se haya pedido. -/
theorem la_devolucion_incluye_el_interes_no_pedido :
    elInteresSeDebeSinSolicitud = true ∧ cantidadADevolver false (euros 100) 0 (euros 10) =
      euros 110 := by
  refine ⟨rfl, by decide⟩

/-- [RGRV 17.2.b)] Medio por el que se practica la devolución. -/
inductive MedioDeDevolucion where
  /-- [RGRV 17.2.b)1.º] Transferencia bancaria. -/
  | transferencia
  /-- [RGRV 17.2.b)2.º] Cheque cruzado o nominativo. -/
  | cheque
  /-- [RGRV 17.2.b)] Cualquiera de los señalados por la Administración competente. -/
  | senaladoPorLaAdministracion
  deriving Repr, DecidableEq

/-- [RGRV 17.2.b)] El medio elegido por el beneficiario, y el cheque cuando no señala ninguno. -/
def medioDeDevolucion (elegido : Option MedioDeDevolucion) : MedioDeDevolucion :=
  elegido.getD .cheque

/-- [RGRV 17.2.b)] El silencio del beneficiario se resuelve con cheque. -/
theorem sin_medio_elegido_la_devolucion_se_hace_por_cheque :
    medioDeDevolucion none = .cheque := rfl

/-- [RGRV 17.2.b)] Si el beneficiario elige transferencia, se paga por transferencia. -/
example : medioDeDevolucion (some .transferencia) = .transferencia := by decide

/-- [RGRV 17.1] La devolución de ingresos indebidos puede iniciarse de oficio o a instancia. -/
theorem la_devolucion_se_inicia_de_las_dos_formas :
    ProcedimientoEspecial.devolucionDeIngresosIndebidos.admiteIniciacionDeOficio = true ∧
      ProcedimientoEspecial.devolucionDeIngresosIndebidos.admiteIniciacionAInstancia = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 17.3] Cuando los datos en poder de la Administración bastan, el procedimiento puede iniciarse
notificando la propuesta de resolución. -/
def sePuedeIniciarConLaPropuesta (datosSuficientes : Bool) : Bool := datosSuficientes

/-- [RGRV 17.3] Con datos suficientes se inicia notificando la propuesta. -/
theorem con_datos_suficientes_se_inicia_con_la_propuesta :
    sePuedeIniciarConLaPropuesta true = true := rfl

/-- [RGRV 17.3] Sin datos suficientes el procedimiento arranca con el acuerdo de inicio, no con la
propuesta. -/
theorem sin_datos_suficientes_hace_falta_el_acuerdo_de_inicio :
    sePuedeIniciarConLaPropuesta false = false := rfl

/-- [RGRV 18.1] El órgano competente comprueba el derecho a la devolución, la realidad del ingreso y su no
devolución posterior, la titularidad del derecho y la cuantía. -/
def seCompruebaElDerechoLaRealidadDelIngresoYLaTitularidad : Bool := true

/-- [RGRV 18.2] El órgano que tramita puede solicitar los informes que considere necesarios. -/
def sePuedenSolicitarInformesEnLaDevolucion : Bool := true

/-- [RGRV 18.4] Finalizadas las actuaciones, la propuesta de resolución se eleva al órgano competente para
resolver. -/
def laPropuestaSeElevaAlOrganoQueResuelve : Bool := true

/-- [RGRV 18.1] La Administración no reconoce la devolución sin comprobar ingreso, titularidad y
cuantía. -/
theorem la_devolucion_exige_comprobacion :
    seCompruebaElDerechoLaRealidadDelIngresoYLaTitularidad = true ∧
      laPropuestaSeElevaAlOrganoQueResuelve = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 18.3] Puede prescindirse de la propuesta cuando no se tienen en cuenta otros hechos o
alegaciones que los del obligado o cuando la cuantía propuesta iguala la solicitada. -/
def sePuedePrescindirDeLaPropuesta (hayOtrosHechos : Bool)
    (principalPropuesto principalSolicitado : Centimos) : Bool :=
  !hayOtrosHechos || principalPropuesto == principalSolicitado

/-- [RGRV 18.3] Sin otros hechos y con la misma cuantía se prescinde de la propuesta. -/
example : sePuedePrescindirDeLaPropuesta false (euros 1000) (euros 1000) = true := by decide

/-- [RGRV 18.3] Cuando se tienen en cuenta otros hechos y la cuantía propuesta es mayor que la
solicitada, hay propuesta y diez días para alegar. -/
example : sePuedePrescindirDeLaPropuesta true (euros 1200) (euros 1000) = false := by decide

/-- [RGRV 18.3] Con otros hechos, la coincidencia de cuantía permite prescindir de la propuesta: la
regla es alternativa y no acumulativa. -/
theorem con_otros_hechos_la_cuantia_igual_permite_prescindir :
    sePuedePrescindirDeLaPropuesta true (euros 1000) (euros 1000) = true := rfl

/-- [RGRV 19.1] En el ámbito de competencias del Estado resuelve el órgano de recaudación que determine la
norma de organización específica. -/
def elOrganoDeRecaudacionResuelveLaDevolucion : Bool := true

/-- [RGRV 19.1] La devolución la resuelve el órgano de recaudación, no el que tramitó. -/
theorem la_devolucion_la_resuelve_el_organo_de_recaudacion :
    elOrganoDeRecaudacionResuelveLaDevolucion = true := rfl

/-- [RGRV 19.2] Contenido de la resolución: reconocimiento del derecho, titular e importe. -/
structure ResolucionDeDevolucion where
  /-- [RGRV 19.2] Se reconoce el derecho a la devolución. -/
  reconoceElDerecho : Bool := false
  /-- [RGRV 19.2] Importe reconocido. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [RGRV 19.2] Reconocido el derecho, el importe que se devuelve es el de la resolución. -/
def importeQueSeDevuelve (r : ResolucionDeDevolucion) : Centimos :=
  if r.reconoceElDerecho then r.importe else 0

/-- [RGRV 19.2] Sin reconocimiento del derecho no hay cantidad que devolver. -/
theorem sin_reconocimiento_no_hay_devolucion :
    importeQueSeDevuelve { reconoceElDerecho := false, importe := euros 500 } = 0 := rfl

/-- [RGRV 19.2] Reconocido el derecho, se devuelve el importe resuelto. -/
example : importeQueSeDevuelve
    { reconoceElDerecho := true, importe := euros 500 } = euros 500 := by decide

/-- [RGRV 19.3] Meses tras los que el interesado puede entender desestimada su solicitud por silencio. -/
def mesesParaElSilencioDesestimatorio : Nat := 6

/-- [RGRV 19.3] Transcurridos los seis meses sin notificación expresa, la solicitud se entiende
desestimada. -/
def seEntiendeDesestimadaPorSilencio (mesesTranscurridos : Nat) : Bool :=
  mesesParaElSilencioDesestimatorio ≤ mesesTranscurridos

/-- [RGRV 19.3] El silencio desestimatorio se produce a los seis meses. -/
example : seEntiendeDesestimadaPorSilencio 6 = true := by decide

/-- [RGRV 19.3] A los cinco meses el silencio todavía no desestima. -/
example : seEntiendeDesestimadaPorSilencio 5 = false := by decide

/-- [RGRV 19.3] La solicitud de devolución no se entiende estimada por silencio en ningún caso. -/
theorem el_silencio_de_la_devolucion_nunca_estima (n : Nat) :
    seEntiendeDesestimadaPorSilencio n = true → mesesParaElSilencioDesestimatorio ≤ n := by
  unfold seEntiendeDesestimadaPorSilencio
  intro h
  exact of_decide_eq_true h

/-- [RGRV 20] Reconocido el derecho, la devolución se ejecuta inmediatamente. -/
def seEjecutaInmediatamenteLaDevolucion : Bool := true

/-- [RGRV 20] La devolución reconocida no espera a nueva solicitud. -/
def laDevolucionReconocidaExigeNuevaSolicitud : Bool := false

/-- [RGRV 20] Reconocido el derecho, la ejecución es inmediata y no requiere nueva solicitud. -/
theorem la_devolucion_es_inmediata :
    seEjecutaInmediatamenteLaDevolucion = true ∧
      laDevolucionReconocidaExigeNuevaSolicitud = false := by
  refine ⟨rfl, rfl⟩

/-! ## Título III — recurso de reposición (arts. 21 a 27) -/

/-- [RGRV 21.1] Resultado de la simultaneidad del recurso de reposición con la vía
económico-administrativa. -/
inductive ResultadoDeLaSimultaneidad where
  /-- [RGRV 21.1] No consta reclamación anterior sobre el mismo asunto: el recurso se admite. -/
  | seAdmiteElRecurso
  /-- [RGRV 21.1] Consta una reclamación anterior sobre el mismo asunto: se inadmite el recurso y se
  remite el expediente al tribunal. -/
  | seInadmiteElRecursoYSeRemiteAlTribunal
  deriving Repr, DecidableEq

/-- [RGRV 21.1] Constatada una reclamación anterior sobre el mismo asunto, el recurso se inadmite. -/
def resultadoDeLaSimultaneidad (hayReclamacionAnterior : Bool) : ResultadoDeLaSimultaneidad :=
  if hayReclamacionAnterior then .seInadmiteElRecursoYSeRemiteAlTribunal else .seAdmiteElRecurso

/-- [RGRV 21.1] Con reclamación anterior sobre el mismo asunto se inadmite el recurso. -/
theorem con_reclamacion_anterior_se_inadmite_el_recurso :
    resultadoDeLaSimultaneidad true = .seInadmiteElRecursoYSeRemiteAlTribunal := rfl

/-- [RGRV 21.1] Sin reclamación anterior el recurso se admite. -/
theorem sin_reclamacion_anterior_se_admite_el_recurso :
    resultadoDeLaSimultaneidad false = .seAdmiteElRecurso := rfl

/-- [RGRV 21.1] Al interponer el recurso el interesado hace constar que no ha impugnado el mismo acto en
la vía económico-administrativa. -/
def seHaceConstarLaNoImpugnacionEconomicoAdministrativa : Bool := true

/-- [RGRV 21.1] La constancia que exige el precepto no impide la inadmisión si después se acredita la
reclamación anterior. -/
theorem la_constancia_no_impide_la_inadmision :
    seHaceConstarLaNoImpugnacionEconomicoAdministrativa = true ∧
      resultadoDeLaSimultaneidad true = .seInadmiteElRecursoYSeRemiteAlTribunal := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 21.2] ¿Declara el tribunal inadmisible la reclamación? Sí cuando el acto fue impugnado antes en
reposición y el recurso no está resuelto expresamente ni puede entenderse desestimado por silencio. -/
def seInadmiteLaReclamacionPorLaReposicionPrevia (hayReposicionPrevia resueltaExpresamente
    puedeEntenderseDesestimadaPorSilencio : Bool) : Bool :=
  hayReposicionPrevia && !resueltaExpresamente && !puedeEntenderseDesestimadaPorSilencio

/-- [RGRV 21.2] Con reposición previa viva, la reclamación se inadmite. -/
example : seInadmiteLaReclamacionPorLaReposicionPrevia true false false = true := by decide

/-- [RGRV 21.2] Resuelta expresamente la reposición, la reclamación se admite. -/
theorem la_reposicion_resuelta_no_bloquea_la_reclamacion :
    seInadmiteLaReclamacionPorLaReposicionPrevia true true false = false := rfl

/-- [RGRV 21.2] La desestimación presunta de la reposición también levanta el bloqueo. -/
theorem la_desestimacion_presunta_levanta_el_bloqueo :
    seInadmiteLaReclamacionPorLaReposicionPrevia true false true = false := rfl

/-- [RGRV 21.2] Sin recurso de reposición previo no hay nada que bloquee. -/
theorem sin_reposicion_previa_se_admite_la_reclamacion :
    seInadmiteLaReclamacionPorLaReposicionPrevia false false false = false := rfl

/-- [RGRV 21.2] El órgano que dictó el acto remite copia del escrito del recurso y de la reclamación con
diligencia de la existencia del recurso. -/
def seRemiteCopiaConDiligenciaDeLaReposicion : Bool := true

/-- [RGRV 22] Momento desde el que vuelven a contarse los plazos de los demás recursos. -/
inductive ReinicioDeLosPlazos where
  /-- [RGRV 22] Desde el día siguiente a aquel en que el recurso pueda entenderse desestimado. -/
  | desdeLaDesestimacionPresunta
  /-- [RGRV 22] Desde el día siguiente a la notificación expresa de la resolución. -/
  | desdeLaNotificacionDeLaResolucion
  deriving Repr, DecidableEq

/-- [RGRV 22] La interposición interrumpe los plazos de los demás recursos. -/
def laInterposicionInterrumpeLosPlazos : Bool := true

/-- [RGRV 22] Con resolución expresa, los plazos vuelven a contarse desde su notificación; sin ella,
desde la desestimación presunta. -/
def reinicioDeLosPlazos (hayResolucionExpresa : Bool) : ReinicioDeLosPlazos :=
  if hayResolucionExpresa then .desdeLaNotificacionDeLaResolucion else .desdeLaDesestimacionPresunta

/-- [RGRV 22] La interposición interrumpe los plazos de los demás recursos. -/
theorem la_interposicion_interrumpe :
    laInterposicionInterrumpeLosPlazos = true := rfl

/-- [RGRV 22] Con resolución expresa, el plazo se recuenta desde la notificación. -/
theorem los_plazos_se_recuentan_desde_la_notificacion :
    reinicioDeLosPlazos true = .desdeLaNotificacionDeLaResolucion := rfl

/-- [RGRV 22] Sin resolución expresa, el plazo se recuenta desde la desestimación presunta. -/
example : reinicioDeLosPlazos false = .desdeLaDesestimacionPresunta := by decide

/-- [RGRV 23.1] El escrito de interposición incluye las alegaciones de hecho y de derecho y los
documentos que sirven de base a la pretensión. -/
def elEscritoIncluyeLasAlegaciones (alegacionesDeHechoYDeDerecho : Bool) : Bool :=
  alegacionesDeHechoYDeDerecho

/-- [RGRV 23.2] Si se pide la suspensión al tiempo de interponer el recurso, hay que acompañar el
documento en que se formaliza la garantía «constituida de entre las señaladas en el artículo 224.2». La
exigencia alcanza sólo al supuesto de la letra a) del art. 25.1: el error aritmético, material o de hecho
del 25.1.b) y la sanción del 25.1 se suspenden sin garantía, y en ellos no hay documento que acompañar. -/
def hayQueAcompanarLaGarantiaAlInterponer : SupuestoDeSuspension → Bool
  | .sinSolicitud => false
  | .conGarantiaDel224_2 => true
  | .porErrorAritmeticoMaterialODeHecho => false
  | .porSancionEnPeriodoVoluntario => false

/-- [RGRV 23.2] Pedir la suspensión con la garantía del art. 224.2 al interponer obliga a acompañar su
documento. -/
theorem pedir_la_suspension_con_garantia_exige_el_documento :
    hayQueAcompanarLaGarantiaAlInterponer .conGarantiaDel224_2 = true := rfl

/-- [RGRV 23.2] Sin petición de suspensión no hay garantía que acompañar. -/
theorem sin_peticion_de_suspension_no_hay_garantia :
    hayQueAcompanarLaGarantiaAlInterponer .sinSolicitud = false := rfl

/-- [RGRV 23.2] [RGRV 25.1.b)] La suspensión por error aritmético, material o de hecho no obliga a
acompañar el documento de la garantía del art. 224.2, que no se exige en ese supuesto. -/
theorem el_error_no_obliga_a_acompanar_garantia :
    hayQueAcompanarLaGarantiaAlInterponer .porErrorAritmeticoMaterialODeHecho = false := rfl

/-- [RGRV 23.2] [RGRV 25.1] La sanción recurrida se suspende sin garantía, de modo que tampoco hay
documento que acompañar al interponer. -/
theorem la_sancion_no_obliga_a_acompanar_garantia :
    hayQueAcompanarLaGarantiaAlInterponer .porSancionEnPeriodoVoluntario = false := rfl

/-- [RGRV 23.2] La garantía sólo se acompaña en el supuesto que la exige: el art. 23.2 no la impone en
los supuestos del art. 25.1 que suspenden sin ella. -/
theorem solo_se_acompana_garantia_donde_se_exige (s : SupuestoDeSuspension) :
    hayQueAcompanarLaGarantiaAlInterponer s = elSupuestoExigeGarantia s := by
  cases s <;> rfl

/-- [RGRV 23.1] Un escrito con alegaciones de hecho y de derecho sí las incluye. -/
example : elEscritoIncluyeLasAlegaciones true = true := by decide

/-- [RGRV 23.1] El escrito incompleto en sus alegaciones no reúne los requisitos del precepto. -/
example : elEscritoIncluyeLasAlegaciones false = false := by decide

/-- [RGRV 24] ¿Cabe examinar el expediente para formular las alegaciones del recurso? Sólo antes de
presentarlo. -/
def sePuedeExaminarElExpediente (yaSePresentoElRecurso : Bool) : Bool := !yaSePresentoElRecurso

/-- [RGRV 24] Presentado el recurso, ya no se examina el expediente para alegar. -/
theorem presentado_el_recurso_ya_no_se_examina : sePuedeExaminarElExpediente true = false := rfl

/-- [RGRV 24] Antes de presentarlo, el examen cabe. -/
theorem antes_de_presentar_se_examina : sePuedeExaminarElExpediente false = true := rfl

/-- [RGRV 24] Sólo se pone de manifiesto lo estrictamente relacionado con el acto impugnado o lo
expresamente solicitado. -/
def sePoneDeManifiestoLoRelacionadoConElActo : Bool := true

/-! ### Suspensión del acto impugnado en el recurso de reposición (art. 25) -/

/-- [RGRV 25.1] La mera interposición no suspende; suspende la solicitud con garantía, la solicitud por
error y la sanción. -/
def suspendeLaEjecucion : SupuestoDeSuspension → Bool
  | .sinSolicitud => false
  | .conGarantiaDel224_2 => true
  | .porErrorAritmeticoMaterialODeHecho => true
  | .porSancionEnPeriodoVoluntario => true

/-- [RGRV 25.1] La mera interposición del recurso no suspende la ejecución del acto. -/
theorem la_mera_interposicion_no_suspende : suspendeLaEjecucion .sinSolicitud = false := rfl

/-- [RGRV 25.1.a)] La garantía del art. 224.2 suspende. -/
theorem la_garantia_suspende : suspendeLaEjecucion .conGarantiaDel224_2 = true := rfl

/-- [RGRV 25.1.b)] El error aritmético, material o de hecho suspende sin garantía. -/
example : suspendeLaEjecucion .porErrorAritmeticoMaterialODeHecho = true := by decide

/-- [RGRV 25.1] La sanción recurrida queda suspendida en periodo voluntario. -/
theorem la_sancion_recurrida_queda_suspendida :
    suspendeLaEjecucion .porSancionEnPeriodoVoluntario = true := rfl

/-- [RGRV 25.1] ¿Se suspende automáticamente la sanción? No cuando se trata de responsabilidades por el
pago de sanciones tributarias del art. 42.2 de la Ley 58/2003. -/
def seSuspendeAutomaticamenteLaSancion (esSancion esResponsabilidadDel42_2 : Bool) : Bool :=
  esSancion && !esResponsabilidadDel42_2

/-- [RGRV 25.1] La sanción se suspende automáticamente. -/
theorem la_sancion_se_suspende_automaticamente :
    seSuspendeAutomaticamenteLaSancion true false = true := rfl

/-- [RGRV 25.1] La responsabilidad del art. 42.2 por el pago de sanciones no se suspende. -/
theorem la_responsabilidad_del_42_2_no_se_suspende :
    seSuspendeAutomaticamenteLaSancion true true = false := rfl

/-- [RGRV 25.1] Un acto que no es sanción no se suspende por esta vía. -/
example : seSuspendeAutomaticamenteLaSancion false false = false := by decide

/-- [RGRV 25.1] La suspensión no afecta a las actuaciones de recaudación ya producidas. -/
def laSuspensionAlcanzaLoYaRecaudado : Bool := false

/-- [RGRV 25.1] La suspensión no devuelve lo ya recaudado. -/
theorem la_suspension_no_retrotrae_la_recaudacion :
    laSuspensionAlcanzaLoYaRecaudado = false := rfl

/-- [RGRV 25.2] Alcance que puede darse a la suspensión solicitada con garantía. -/
inductive AlcanceDeLaSuspension where
  /-- [RGRV 25.2] Limitada al recurso de reposición. -/
  | soloElRecursoDeReposicion
  /-- [RGRV 25.2] Extendida a la vía económico-administrativa posterior. -/
  | tambienLaViaEconomicoAdministrativa
  /-- [RGRV 25.2] Extendida también a la vía contencioso-administrativa. -/
  | tambienLaViaContenciosoAdministrativa
  deriving Repr, DecidableEq

/-- [RGRV 25.2] La solicitud con garantía suspende el procedimiento de recaudación del acto recurrido. -/
def laSolicitudConGarantiaSuspendeLaRecaudacion : Bool := true

/-- [RGRV 25.2] La garantía que extiende sus efectos a la vía económico-administrativa los mantiene en
todas sus instancias. -/
def laGarantiaMantieneSusEfectosEnTodasLasInstancias : Bool := true

/-- [RGRV 25.2] La garantía extendida a la vía económico-administrativa no decae al cambiar de
instancia. -/
theorem la_garantia_extendida_llega_a_todas_las_instancias :
    laGarantiaMantieneSusEfectosEnTodasLasInstancias = true ∧
      laSolicitudConGarantiaSuspendeLaRecaudacion = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 25.3] Meses de intereses que cubre el depósito de dinero según el alcance de la suspensión. -/
def mesesDeInteresesDelDeposito (c : Criterios) : AlcanceEconomicoAdministrativo → Nat :=
  mesesDelDepositoEnElRecursoDeReposicion c

/-- [RGRV 25.3] El depósito del recurso de reposición cubre un mes de intereses. -/
example : mesesDeInteresesDelDeposito {} .soloElRecursoDeReposicion = 1 := by decide

/-- [RGRV 25.3] Extendido hasta la alzada ordinaria, el depósito cubre dos años y un mes. -/
example : mesesDeInteresesDelDeposito {} .conAlzadaOrdinaria = 25 := by decide

/-- [RGRV 25.3] El alcance de la suspensión prolonga la cobertura de intereses del depósito. -/
theorem el_alcance_prolonga_la_cobertura (h : c.losMesesDelDepositoSeAcumulan = true) :
    mesesDeInteresesDelDeposito c .soloElRecursoDeReposicion <
      mesesDeInteresesDelDeposito c .conAlzadaOrdinaria := by
  simp [mesesDeInteresesDelDeposito, mesesDelDepositoEnElRecursoDeReposicion, h]

/-- [RGRV 25.4] La solicitud se presenta ante el órgano que dictó el acto, que la tramita y resuelve. -/
def elOrganoQueDictoElActoTramitaLaSuspension : Bool := true

/-- [RGRV 25.5] Solicitud sin la garantía del art. 224.2: no surte efectos suspensivos y se tiene por no
presentada. El apartado se refiere a «la garantía a que se refiere el artículo 224.2», es decir al supuesto
de la letra a) del art. 25.1: en el error del 25.1.b) y en la sanción del 25.1 la falta de garantía no
impide la suspensión, porque esos supuestos suspenden precisamente sin ella. -/
def laSolicitudSinGarantiaProduceSuspension : SupuestoDeSuspension → Bool
  | .sinSolicitud => false
  | .conGarantiaDel224_2 => false
  | .porErrorAritmeticoMaterialODeHecho => true
  | .porSancionEnPeriodoVoluntario => true

/-- [RGRV 25.5] La solicitud sin la garantía exigible se archiva y se notifica al interesado, lo que sólo
ocurre en el supuesto que la exige. -/
def seArchivaLaSolicitudSinGarantia : SupuestoDeSuspension → Bool
  | .sinSolicitud => false
  | .conGarantiaDel224_2 => true
  | .porErrorAritmeticoMaterialODeHecho => false
  | .porSancionEnPeriodoVoluntario => false

/-- [RGRV 25.5] En el supuesto de garantía, no acompañarla deja la solicitud sin efectos suspensivos y
archivada. -/
theorem la_solicitud_sin_garantia_no_suspende :
    laSolicitudSinGarantiaProduceSuspension .conGarantiaDel224_2 = false ∧
      seArchivaLaSolicitudSinGarantia .conGarantiaDel224_2 = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 25.1.b)] [RGRV 25.5] La falta de garantía sólo archiva donde se exige: el error aritmético,
material o de hecho suspende sin garantía y su solicitud no se tiene por no presentada. -/
theorem el_error_suspende_sin_garantia_y_no_se_archiva :
    laSolicitudSinGarantiaProduceSuspension .porErrorAritmeticoMaterialODeHecho = true ∧
      seArchivaLaSolicitudSinGarantia .porErrorAritmeticoMaterialODeHecho = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 25.1] [RGRV 25.5] La sanción recurrida se suspende sin garantía y su solicitud no se archiva. -/
theorem la_sancion_suspende_sin_garantia_y_no_se_archiva :
    laSolicitudSinGarantiaProduceSuspension .porSancionEnPeriodoVoluntario = true ∧
      seArchivaLaSolicitudSinGarantia .porSancionEnPeriodoVoluntario = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 25.1] [RGRV 25.5] ¿Suspende la ejecución la solicitud, según el supuesto y según se haya
acompañado o no la garantía del art. 224.2? En el supuesto de la letra a) sólo suspende con la garantía
aportada, porque sin ella el art. 25.5 la tiene por no presentada y la archiva; en los demás el supuesto
suspende sin garantía. Así el 25.5 no contradice al 25.1.b) ni al párrafo 2.º del 25.1: la exigencia de
garantía no es general, sino sólo la de la letra a). -/
def suspendeLaEjecucionConLaGarantia (s : SupuestoDeSuspension) (garantiaAportada : Bool) : Bool :=
  if elSupuestoExigeGarantia s then garantiaAportada else suspendeLaEjecucion s

/-- [RGRV 25.1.a)] [RGRV 25.5] Pedida la suspensión con la garantía del art. 224.2 y no acompañada, no hay
suspensión: se tiene por no presentada. -/
theorem sin_la_garantia_del_224_2_no_hay_suspension :
    suspendeLaEjecucionConLaGarantia .conGarantiaDel224_2 false = false := rfl

/-- [RGRV 25.1.a)] Con la garantía del art. 224.2 aportada, la ejecución queda suspendida. -/
theorem con_la_garantia_del_224_2_hay_suspension :
    suspendeLaEjecucionConLaGarantia .conGarantiaDel224_2 true = true := rfl

/-- [RGRV 25.1.b)] [RGRV 25.5] La falta de garantía no impide la suspensión por error aritmético, material o
de hecho: el art. 25.5 sólo se refiere a la garantía del art. 224.2. -/
theorem el_error_suspende_aunque_no_se_aporte_garantia :
    suspendeLaEjecucionConLaGarantia .porErrorAritmeticoMaterialODeHecho false = true := rfl

/-- [RGRV 25.1] [RGRV 25.5] El art. 25.5 no contradice al 25.1: donde la falta de garantía archiva la
solicitud, la ejecución no queda suspendida, y donde la ejecución se suspende sin garantía no hay
requisito de garantía que incumplir. -/
theorem el_art_25_5_no_contradice_al_25_1 (s : SupuestoDeSuspension) :
    seArchivaLaSolicitudSinGarantia s = true → suspendeLaEjecucionConLaGarantia s false = false := by
  cases s <;> decide

/-- [RGRV 25.5] El archivo por falta de garantía presupone que la garantía era exigible: coincide con
`elSupuestoExigeGarantia`. -/
theorem solo_se_archiva_donde_la_garantia_es_exigible (s : SupuestoDeSuspension) :
    seArchivaLaSolicitudSinGarantia s = elSupuestoExigeGarantia s := by
  cases s <;> rfl

/-- [RGRV 25.6] Con garantía bastante, la suspensión se entiende acordada desde la fecha de la solicitud. -/
def suspendeDesdeLaSolicitud (garantiaBastante : Bool) : Bool := garantiaBastante

/-- [RGRV 25.6] Con garantía bastante hay suspensión desde la solicitud, sin esperar acuerdo expreso. -/
theorem con_garantia_bastante_hay_suspension_desde_la_solicitud :
    suspendeDesdeLaSolicitud true = true := rfl

/-- [RGRV 25.6] Sin garantía bastante no se entiende acordada. -/
theorem sin_garantia_bastante_no_hay_suspension :
    suspendeDesdeLaSolicitud false = false := rfl

/-- [RGRV 25.7] Resultado del requerimiento de subsanación de los defectos del documento de garantía. -/
inductive ResultadoDeLaSubsanacionDeLaGarantia where
  /-- [RGRV 25.7] Subsanados los defectos, la suspensión se acuerda con efectos desde la solicitud. -/
  | seAcuerdaLaSuspensionDesdeLaSolicitud
  /-- [RGRV 25.7] Contestado en plazo sin subsanar, la suspensión se deniega. -/
  | seDeniegaLaSuspension
  /-- [RGRV 2.2] [RGRV 25.7] No contestado el requerimiento, se archiva. -/
  | seArchivaPorNoSubsanar
  deriving Repr, DecidableEq

/-- [RGRV 25.7] Subsanados los defectos se acuerda la suspensión desde la solicitud; contestado el
requerimiento sin subsanar, se deniega; no contestado, se archiva. -/
def resultadoDeLaSubsanacionDeLaGarantia (contestadoEnPlazo subsanadosLosDefectos : Bool) :
    ResultadoDeLaSubsanacionDeLaGarantia :=
  if subsanadosLosDefectos then .seAcuerdaLaSuspensionDesdeLaSolicitud
  else if contestadoEnPlazo then .seDeniegaLaSuspension
  else .seArchivaPorNoSubsanar

/-- [RGRV 25.7] Subsanados los defectos, la suspensión se acuerda desde la solicitud. -/
theorem subsanados_los_defectos_se_acuerda_desde_la_solicitud :
    resultadoDeLaSubsanacionDeLaGarantia true true = .seAcuerdaLaSuspensionDesdeLaSolicitud := rfl

/-- [RGRV 25.7] Contestar en plazo sin subsanar lleva a la denegación, no al archivo. -/
theorem contestar_sin_subsanar_lleva_a_la_denegacion :
    resultadoDeLaSubsanacionDeLaGarantia true false = .seDeniegaLaSuspension := rfl

/-- [RGRV 25.7] El silencio ante el requerimiento archiva la solicitud. -/
example : resultadoDeLaSubsanacionDeLaGarantia false false = .seArchivaPorNoSubsanar := by decide

/-- [RGRV 25.8] Pedida la suspensión después de interponer, sus efectos se producen desde la presentación
de la solicitud. -/
def efectosDeLaSuspension : MomentoDeLosEfectos := .fechaDeLaSolicitud

/-- [RGRV 25.6] [RGRV 25.7] [RGRV 25.8] Cualquiera que sea el momento de la solicitud, la suspensión
surte efectos desde su presentación y no desde el acuerdo que la reconoce. -/
theorem la_suspension_surte_efectos_desde_la_solicitud :
    efectosDeLaSuspension = .fechaDeLaSolicitud ∧ suspendeDesdeLaSolicitud true = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 25.9] La garantía queda afecta al pago de la nueva cuota y de los intereses del art. 26.5 de la
Ley 58/2003 cuando la estimación es parcial y hay nueva liquidación. -/
def laGarantiaQuedaAfectaALaNuevaLiquidacion : Bool := true

/-- [RGRV 25.9] La garantía no se libera por la estimación parcial. -/
theorem la_garantia_sigue_afecta_a_la_nueva_liquidacion :
    laGarantiaQuedaAfectaALaNuevaLiquidacion = true := rfl

/-- [RGRV 25.10] Consecuencia de la denegación de la suspensión. -/
inductive ConsecuenciaDeLaDenegacion where
  /-- [RGRV 25.10] Se abre el plazo de ingreso del art. 62.2 de la Ley 58/2003. -/
  | seAbreElPlazoDeIngresoDel62_2
  /-- [RGRV 25.10] Procede iniciar el procedimiento de apremio del art. 167.1. -/
  | procedeElApremio
  deriving Repr, DecidableEq

/-- [RGRV 25.10] Denegada la suspensión, en periodo voluntario se abre el plazo de ingreso y en ejecutivo
procede el apremio. Si concurre la circunstancia del párrafo segundo del art. 161.2 de la Ley 58/2003, la
solicitud de suspensión no impidió el inicio del periodo ejecutivo y no hay plazo del art. 62.2 que abrir:
procede el apremio aunque la deuda estuviera en voluntario. -/
def consecuenciaDeLaDenegacion (x : CircunstanciaDel161_2 := {}) : SituacionDeLaDeuda →
    ConsecuenciaDeLaDenegacion
  | .enPeriodoVoluntario =>
    if x.concurre then .procedeElApremio else .seAbreElPlazoDeIngresoDel62_2
  | .enPeriodoEjecutivo => .procedeElApremio

/-- [RGRV 25.10] En periodo voluntario la denegación abre el plazo del art. 62.2. -/
theorem la_denegacion_en_voluntario_abre_el_plazo :
    consecuenciaDeLaDenegacion {} .enPeriodoVoluntario = .seAbreElPlazoDeIngresoDel62_2 := rfl

/-- [RGRV 25.10] En periodo ejecutivo la denegación lleva al apremio. -/
example : consecuenciaDeLaDenegacion {} .enPeriodoEjecutivo = .procedeElApremio := by decide

/-- [RGRV 25.10] Con la circunstancia del párrafo segundo del art. 161.2 de la Ley 58/2003 no se abre el
plazo del art. 62.2 ni aunque la deuda estuviera en periodo voluntario: procede el apremio. -/
theorem la_denegacion_con_la_circunstancia_del_161_2_lleva_al_apremio :
    consecuenciaDeLaDenegacion
        { seDenegoOtraSolicitud := true, esLaMismaDeuda := true,
          seAbrioOtroPlazoDeIngreso := true } .enPeriodoVoluntario =
      .procedeElApremio := by
  decide

/-- [RGRV 25.11] Las resoluciones denegatorias de la suspensión son reclamables en vía
económico-administrativa ante el tribunal que resolvería la impugnación del acto. -/
def laDenegacionDeLaSuspensionEsReclamable : Bool := true

/-- [RGRV 25.11] La denegación no cierra la vía. -/
theorem la_denegacion_es_reclamable : laDenegacionDeLaSuspensionEsReclamable = true := rfl

/-- [RGRV 25.12] Los casos de suspensión regulados en una norma específica se rigen por ella. -/
def laNormaEspecificaDeSuspensionPrevalece : Bool := true

/-- [RGRV 25.12] La regla especial de suspensión desplaza a la general. -/
theorem la_norma_especifica_desplaza_la_general :
    laNormaEspecificaDeSuspensionPrevalece = true := rfl

/-- [RGRV 26.1] Días para que los titulares de derechos que no comparecieron formulen alegaciones. -/
def diasParaAlegarLosNuevosInteresados : Nat :=
  Tramite.alegacionesDeLosNuevosInteresados.plazoEnDias

/-- [RGRV 26.2] Días para alegar sobre las cuestiones no planteadas que el órgano quiera examinar. -/
def diasParaAlegarSobreCuestionesNoPlanteadas : Nat :=
  Tramite.alegacionesSobreCuestionesNoPlanteadas.plazoEnDias

/-- [RGRV 26.1] [RGRV 26.2] Los dos trámites de alegaciones del art. 26 duran diez días. -/
theorem los_dos_tramites_del_art_26_duran_diez_dias :
    diasParaAlegarLosNuevosInteresados = diasParaAlegarSobreCuestionesNoPlanteadas := rfl

/-- [RGRV 26.1] Los nuevos interesados tienen diez días para alegar. -/
example : diasParaAlegarLosNuevosInteresados = 10 := by decide

/-- [RGRV 27] La resolución expresa se notifica al recurrente y a los demás interesados. -/
def seNotificaATodosLosInteresados : Bool := true

/-- [RGRV 27] La notificación no se limita al recurrente. -/
theorem se_notifica_a_los_demas_interesados : seNotificaATodosLosInteresados = true := rfl

/-! ## Título IV — reclamaciones económico-administrativas (arts. 28 a 65) -/

/-! ### Organización y funcionamiento de los tribunales (arts. 28 a 34) -/

/-- [RGRV 29.1] [RGRV 30.1] Formas de funcionamiento de los tribunales económico-administrativos. -/
inductive FormaDeFuncionamiento where
  /-- [RGRV 29.1] En pleno. -/
  | pleno
  /-- [RGRV 29.1] En salas. -/
  | salas
  /-- [RGRV 29.1] De forma unipersonal. -/
  | organoUnipersonal
  deriving Repr, DecidableEq

/-- [RGRV 29.1] [RGRV 30.1] Las tres formas de funcionamiento. -/
def formasDeFuncionamiento : List FormaDeFuncionamiento :=
  [.pleno, .salas, .organoUnipersonal]

/-- [RGRV 29.1] El tribunal funciona de tres formas. -/
theorem hay_tres_formas_de_funcionamiento : formasDeFuncionamiento.length = 3 := rfl

/-- [RGRV 29.8] [RGRV 30.11] Los acuerdos se adoptan por mayoría entre los asistentes, con voto de
calidad del presidente en caso de empate. -/
def seAdoptaPorMayoriaDeLosAsistentes : Bool := true

/-- [RGRV 29.8] [RGRV 30.11] En caso de empate decide el voto de calidad del presidente. -/
def hayVotoDeCalidadDelPresidente (hayEmpate : Bool) : Bool := hayEmpate

/-- [RGRV 29.8] [RGRV 30.11] Horas para formular por escrito el voto particular. -/
def horasParaElVotoParticular : Nat := 48

/-- [RGRV 29.8] [RGRV 30.11] Ninguno de los asistentes puede abstenerse de votar. -/
def cabeAbstenerseDeVotar : Bool := false

/-- [RGRV 29.8] [RGRV 30.11] El voto particular se incorpora al expediente y se menciona en la
resolución. -/
def elVotoParticularSeMencionaEnLaResolucion : Bool := true

/-- [RGRV 29.8] El voto particular se formula en dos días. -/
example : horasParaElVotoParticular = 48 := by decide

/-- [RGRV 29.8] Ningún asistente puede abstenerse: el acuerdo es siempre de la mayoría. -/
theorem no_cabe_abstenerse : cabeAbstenerseDeVotar = false := rfl

/-- [RGRV 29.8] Con empate decide el presidente. -/
theorem en_empate_decide_el_presidente : hayVotoDeCalidadDelPresidente true = true := rfl

/-- [RGRV 29.8] Sin empate no hay voto de calidad que aplicar. -/
theorem sin_empate_no_hay_voto_de_calidad : hayVotoDeCalidadDelPresidente false = false := rfl

/-- [RGRV 29.8] [RGRV 30.11] El acuerdo es de la mayoría, el disidente vota aparte y el empate lo
resuelve el presidente. -/
theorem la_mayoria_decide_y_el_empate_el_presidente :
    seAdoptaPorMayoriaDeLosAsistentes = true ∧ hayVotoDeCalidadDelPresidente true = true ∧
      elVotoParticularSeMencionaEnLaResolucion = true := by
  refine ⟨rfl, rfl, rfl⟩

/-! #### Cuantía de la reclamación (art. 35) -/

/-- [RGRV 35.1] Cuantía de la reclamación económico-administrativa: el importe del acto o la cuantía
indeterminada. -/
structure Cuantia where
  /-- [RGRV 35.1] Importe del acto o de la actuación objeto de la reclamación. -/
  importe : Centimos := 0
  /-- [RGRV 35.1] La reclamación es de cuantía indeterminada. -/
  indeterminada : Bool := false
  deriving Repr, DecidableEq

/-- [RGRV 35.1] Cuantía determinada de un importe. -/
def cuantiaDe (importe : Centimos) : Cuantia := { importe := importe }

/-- [RGRV 35.1] Los actos que no contengan cuantificación económica y las sanciones no pecuniarias son de
cuantía indeterminada. -/
def cuantiaIndeterminada : Cuantia := { indeterminada := true }

/-- [RGRV 35.1] Si se impugna una base imponible o un acto de valoración sin liquidación, la cuantía es
el importe de aquéllos. -/
def cuantiaDeLaBaseOValoracion (base : Centimos) : Cuantia := cuantiaDe base

/-- [RGRV 35.1.a)] [RGRV 35.1.f)] Minoración o denegación de una devolución, compensación o rectificación:
la diferencia entre lo solicitado y lo reconocido, más el importe que resulte a ingresar. Si la solicitud
no permitiera concretar la cantidad —lo que el art. 35.1.f) llama así cuando la reclamación se dirige
contra la resolución de un procedimiento iniciado por solicitud de devolución de ingresos indebidos, de
rectificación de autoliquidación o de compensación—, la reclamación es de cuantía indeterminada. -/
def cuantiaDeLaMinoracion (sePermiteConcretarLaCantidad : Bool) (solicitado reconocido aIngresar :
    Centimos) : Cuantia :=
  if sePermiteConcretarLaCantidad then cuantiaDe (solicitado - reconocido + aIngresar)
  else cuantiaIndeterminada

/-- [RGRV 35.1.c)] Reclamación contra una diligencia de embargo: el importe por el que se sigue la
ejecución. -/
def cuantiaDeLaDiligenciaDeEmbargo (importeDeLaEjecucion : Centimos) : Cuantia :=
  cuantiaDe importeDeLaEjecucion

/-- [RGRV 35.1.d)] Reclamación contra un acuerdo de derivación de responsabilidad: el importe objeto de
derivación. -/
def cuantiaDeLaDerivacion (importeDerivado : Centimos) : Cuantia := cuantiaDe importeDerivado

/-- [RGRV 35.1.e)] Reclamación contra una sanción: su importe con anterioridad a las reducciones. -/
def cuantiaDeLaSancion (importeConReducciones reducciones : Centimos) : Cuantia :=
  cuantiaDe (importeConReducciones + reducciones)

/-- [RGRV 35.1.g)] Reclamación sobre componentes de la deuda tributaria del art. 58 de la Ley 58/2003: el
componente o la suma de los componentes impugnados. -/
def cuantiaDeLosComponentes (componentesImpugnados : List Centimos) : Cuantia :=
  cuantiaDe (componentesImpugnados.foldr (fun a b => a + b) 0)

/-- [RGRV 35.1] El acto sin cuantificación económica es de cuantía indeterminada. -/
theorem el_acto_sin_cuantificacion_es_indeterminado :
    cuantiaIndeterminada.indeterminada = true := rfl

/-- [RGRV 35.1.a)] Denegada una devolución de 1.000 € y reconocidos 400 €, la cuantía es 600 €. -/
example : cuantiaDeLaMinoracion true (euros 1000) (euros 400) 0 = cuantiaDe (euros 600) := by decide

/-- [RGRV 35.1.a)] Si además resulta un importe a ingresar de 100 €, la cuantía es 700 €. -/
example : cuantiaDeLaMinoracion true (euros 1000) (euros 400) (euros 100) = cuantiaDe (euros 700) := by
  decide

/-- [RGRV 35.1.f)] Si la solicitud no permite concretar la cantidad, la reclamación es de cuantía
indeterminada y no de la diferencia entre lo pedido y lo reconocido. -/
example : cuantiaDeLaMinoracion false (euros 1000) (euros 400) (euros 100) = cuantiaIndeterminada := by
  decide

/-- [RGRV 35.1.f)] La rama de la cuantía indeterminada del art. 35.1.f) no es un importe: marca la
reclamación como indeterminada, lo que decide el procedimiento y la alzada (arts. 36 y 64). -/
theorem la_minoracion_sin_cantidad_concreta_es_indeterminada :
    (cuantiaDeLaMinoracion false (euros 1000) (euros 400) (euros 100)).indeterminada = true := by
  decide

/-- [RGRV 35.1.e)] Una sanción de 800 € reducida en 200 € se cuantifica en 800 €, no en 600 €. -/
example : cuantiaDeLaSancion (euros 600) (euros 200) = cuantiaDe (euros 800) := by decide

/-- [RGRV 35.1.g)] Dos componentes impugnados de 100 € y 250 € dan una cuantía de 350 €. -/
example : cuantiaDeLosComponentes [euros 100, euros 250] = cuantiaDe (euros 350) := by decide

/-- [RGRV 36] Umbral de cuantía del recurso de alzada ordinario: 150.000 euros, y 1.800.000 euros si se
trata de reclamaciones contra bases o valoraciones. -/
def umbralDeLaAlzada (esBaseOValoracion : Bool) : Centimos :=
  if esBaseOValoracion then euros 1800000 else euros 150000

/-- [RGRV 64] [RGRV 35.1.b)] Umbral de cuantía del procedimiento abreviado: 6.000 euros, y 72.000 euros si
se trata de reclamaciones contra bases o valoraciones. -/
def umbralDelAbreviado (esBaseOValoracion : Bool) : Centimos :=
  if esBaseOValoracion then euros 72000 else euros 6000

/-- [RGRV 35.1.b)] ¿Supera el importe, por su propia vía, la cuantía necesaria para el recurso de alzada
ordinario? -/
def cruzaElUmbralDeLaAlzada (importe : Centimos) (esBaseOValoracion : Bool) : Bool :=
  umbralDeLaAlzada esBaseOValoracion < importe

/-- [RGRV 35.1.b)] ¿Entra el importe, por su propia vía, en el procedimiento abreviado? -/
def entraEnElAbreviado (importe : Centimos) (esBaseOValoracion : Bool) : Bool :=
  importe < umbralDelAbreviado esBaseOValoracion

/-- [RGRV 35.1.b)] Cuando el acto exige además una deuda a ingresar, se atiende al mayor de la base
imponible negativa regularizada y de la deuda, salvo que los importes comparados determinen distinta vía
de recurso o procedimiento, en cuyo caso se tiene por mayor el que deja la reclamación fuera de la vía
más gravosa. -/
def importeDeLaBaseNegativaYDeLaDeuda (c : Criterios) (baseRegularizada deudaAIngresar : Centimos) :
    Centimos :=
  if c.elDesempateSeHacePorLaViaMasGravosa = false then
    maxCentimos baseRegularizada deudaAIngresar
  else if cruzaElUmbralDeLaAlzada baseRegularizada true ≠
      cruzaElUmbralDeLaAlzada deudaAIngresar false then
    if cruzaElUmbralDeLaAlzada baseRegularizada true then baseRegularizada else deudaAIngresar
  else if entraEnElAbreviado baseRegularizada true ≠ entraEnElAbreviado deudaAIngresar false then
    if entraEnElAbreviado baseRegularizada true then deudaAIngresar else baseRegularizada
  else maxCentimos baseRegularizada deudaAIngresar

/-- [RGRV 35.1.b)] Una base negativa de 1.000.000 € y una deuda de 200.000 €: se toma la deuda, que cruza
el umbral de la alzada de las liquidaciones, y no la base, que no cruza el de las bases. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 1000000) (euros 200000) = euros 200000 := by
  decide

/-- [RGRV 35.1.b)] Una base negativa de 50.000 € y una deuda de 10.000 €: se toma la deuda, que queda
fuera del abreviado, aunque en términos absolutos sea menor. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 50000) (euros 10000) = euros 10000 := by decide

/-- [RGRV 35.1.b)] Con el criterio contrario, los mismos importes se resuelven por el mayor: 50.000 €. -/
example : importeDeLaBaseNegativaYDeLaDeuda { elDesempateSeHacePorLaViaMasGravosa := false }
    (euros 50000) (euros 10000) = euros 50000 := by
  decide

/-- [RGRV 35.1.b)] Con el criterio contrario, una base de 1.000.000 € y una deuda de 200.000 € se
resuelven por la base, aunque quede fuera de la alzada: es la diferencia con la lectura adoptada. -/
example : importeDeLaBaseNegativaYDeLaDeuda { elDesempateSeHacePorLaViaMasGravosa := false }
    (euros 1000000) (euros 200000) = euros 1000000 := by
  decide

/-- [RGRV 35.1.b)] Si las dos magnitudes caen en la misma vía, se toma la de mayor importe. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 100000) (euros 20000) = euros 100000 := by
  decide

/-- [RGRV 35.1.b)] Cuando ninguna de las dos cruza el umbral de la alzada y una queda fuera del
abreviado, la cuantía se determina por esta última, aunque sea menor. -/
theorem el_desempate_premia_la_via_mas_gravosa :
    importeDeLaBaseNegativaYDeLaDeuda {} (euros 50000) (euros 10000) < euros 50000 := by
  decide

/-- [RGRV 35.1.b)] Si además de la base imponible negativa declarada se solicitó una devolución, se
compara la base negativa suprimida con el importe del párrafo a) y se toma el mayor de los dos; como el
par es el de una base y un importe de liquidación, el desempate por la vía más gravosa del párrafo 4.º
también rige aquí: es la interpretación registrada en el bloque `Interpretaciones` del módulo, con su
`Caso:` y su `Fuente:`, y la que aplica `elDesempateSeHacePorLaViaMasGravosa`. -/
def importeDeLaBaseSuprimidaYDeLaDevolucion (c : Criterios) (baseSuprimida importeDelParrafoA :
    Centimos) : Centimos :=
  importeDeLaBaseNegativaYDeLaDeuda c baseSuprimida importeDelParrafoA

/-- [RGRV 35.1.b)] Suprimida una base de 80.000 € y denegada una devolución cuya diferencia más lo que
resulta a ingresar son 20.000 €, la cuantía es 80.000 €. -/
example : importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 80000) (euros 20000) = euros 80000 := by
  decide

/-- [RGRV 35.1.b)] Si la devolución denegada supera a la base suprimida, manda la devolución. -/
theorem la_devolucion_denegada_puede_superar_a_la_base :
    importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 20000) (euros 80000) = euros 80000 := by
  decide

/-- [RGRV 35.1.b)] Con el desempate por la vía, una base de 1.000.000 € y una devolución de 200.000 € se
resuelven por la devolución, aunque sea menor: el párrafo final rige también para este par. -/
example : importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 1000000) (euros 200000) = euros 200000 := by
  decide

/-- [RGRV 35.2] Varias deudas, bases, valoraciones o actos de otra naturaleza en un mismo acto: la cuantía
es la del mayor importe, sin sumarlos. -/
def cuantiaDeVariosActos (importes : List Centimos) : Cuantia :=
  if importes.isEmpty then cuantiaIndeterminada
  else cuantiaDe (importes.foldr maxCentimos 0)

/-- [RGRV 35.2] Con dos deudas de 1.000 € y 2.000 € la cuantía es 2.000 €, no 3.000 €. -/
theorem la_cuantia_de_varias_deudas_es_la_mayor :
    cuantiaDeVariosActos [euros 1000, euros 2000] = cuantiaDe (euros 2000) := by decide

/-- [RGRV 35.2] La cuantía de varias deudas no es la suma de todas ellas. -/
theorem la_cuantia_no_suma_las_deudas :
    cuantiaDeVariosActos [euros 1000, euros 2000] ≠ cuantiaDe (euros 3000) := by decide

/-- [RGRV 35.2] Un acto con varios pronunciamientos del que sólo alguno contiene cuantificación económica
es de cuantía indeterminada; si todos la contienen, vale el mayor importe. -/
def cuantiaDeActoConVariosPronunciamientos (todosConCuantificacion : Bool) (mayor : Centimos) : Cuantia :=
  if todosConCuantificacion then cuantiaDe mayor else cuantiaIndeterminada

/-- [RGRV 35.2] Con un pronunciamiento sin cuantificación, la reclamación es indeterminada. -/
theorem el_acto_con_un_pronunciamiento_sin_cuantia_es_indeterminado :
    cuantiaDeActoConVariosPronunciamientos false (euros 5000) = cuantiaIndeterminada := rfl

/-- [RGRV 35.2] Si todos los pronunciamientos son económicos, vale el mayor. -/
example : cuantiaDeActoConVariosPronunciamientos true (euros 5000) = cuantiaDe (euros 5000) := by
  decide

/-- [RGRV 35.3] En las reclamaciones sobre actuaciones u omisiones de los particulares se atiende a la
pretensión del reclamante. -/
def cuantiaDeLaActuacionDelParticular (pretension : Centimos) : Cuantia := cuantiaDe pretension

/-- [RGRV 35.3] La cuantía de la actuación del particular es su pretensión. -/
example : cuantiaDeLaActuacionDelParticular (euros 800) = cuantiaDe (euros 800) := by decide

/-- [RGRV 35.1.c)] La diligencia de embargo se cuantifica por el importe de la ejecución. -/
example : cuantiaDeLaDiligenciaDeEmbargo (euros 3000) = cuantiaDe (euros 3000) := by decide

/-! #### Recurso de alzada ordinaria (art. 36) y acumulación (art. 37) -/

/-- [RGRV 36] ¿Cabe recurso de alzada ordinario? En todo caso si la cuantía es indeterminada; si no,
cuando supera los 150.000 euros, o los 1.800.000 si se impugnan bases o valoraciones. -/
def cabeAlzadaOrdinaria (c : Cuantia) (esBaseOValoracion : Bool) : Bool :=
  if c.indeterminada then true else umbralDeLaAlzada esBaseOValoracion < c.importe

/-- [RGRV 36] La cuantía indeterminada admite siempre la alzada ordinaria. -/
theorem la_cuantia_indeterminada_admite_siempre_alzada (b : Bool) :
    cabeAlzadaOrdinaria cuantiaIndeterminada b = true := by
  unfold cabeAlzadaOrdinaria cuantiaIndeterminada
  simp

/-- [RGRV 35.1.f)] [RGRV 36] La reclamación contra la resolución de un procedimiento iniciado por solicitud
cuya cantidad no se puede concretar es de cuantía indeterminada y, por eso, admite alzada ordinaria en todo
caso: la rama del art. 35.1.f) cambia la vía, no sólo el importe. -/
theorem la_cuantia_del_35_1_f_admite_alzada_en_todo_caso :
    cabeAlzadaOrdinaria (cuantiaDeLaMinoracion false (euros 1000) (euros 400) 0) false = true := by
  decide

/-- [RGRV 36] Una liquidación de 150.000 € exactos no admite alzada: el precepto exige superar la
cuantía. -/
example : cabeAlzadaOrdinaria (cuantiaDe (euros 150000)) false = false := by decide

/-- [RGRV 36] Una liquidación de 150.001 € sí la admite. -/
example : cabeAlzadaOrdinaria (cuantiaDe (euros 150001)) false = true := by decide

/-- [RGRV 36] Una base de 1.800.000 € exactos no admite alzada. -/
example : cabeAlzadaOrdinaria (cuantiaDe (euros 1800000)) true = false := by decide

/-- [RGRV 36] Una base de 1.800.001 € sí la admite. -/
example : cabeAlzadaOrdinaria (cuantiaDe (euros 1800001)) true = true := by decide

/-- [RGRV 36] El umbral de las bases es doce veces el de las liquidaciones. -/
theorem el_umbral_de_las_bases_es_doce_veces_el_de_las_liquidaciones :
    umbralDeLaAlzada true = 12 * umbralDeLaAlzada false := by
  decide

/-- [RGRV 36] Una base de 200.000 € supera el umbral de las liquidaciones pero no el de las bases: no hay
alzada por razón de la cuantía. -/
theorem una_base_de_doscientos_mil_no_alcanza_su_umbral :
    cabeAlzadaOrdinaria (cuantiaDe (euros 200000)) true = false ∧
      cabeAlzadaOrdinaria (cuantiaDe (euros 200000)) false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRV 37.1] ¿Puede el tribunal acordar la acumulación? En cualquier momento previo a la terminación. -/
def sePuedeAcordarLaAcumulacion (terminadaLaReclamacion : Bool) : Bool := !terminadaLaReclamacion

/-- [RGRV 37.1] La acumulación no retrotrae las actuaciones ya producidas o iniciadas. -/
def laAcumulacionRetrotraeLasActuaciones : Bool := false

/-- [RGRV 37.1] Terminada la reclamación, ya no se acumula. -/
theorem terminada_la_reclamacion_no_hay_acumulacion :
    sePuedeAcordarLaAcumulacion true = false := rfl

/-- [RGRV 37.1] Antes de terminar, sí. -/
theorem antes_de_terminar_cabe_acumular : sePuedeAcordarLaAcumulacion false = true := rfl

/-- [RGRV 37.1] La acumulación no devuelve el procedimiento a sus inicios. -/
theorem la_acumulacion_no_retrotrae : laAcumulacionRetrotraeLasActuaciones = false := rfl

/-- [RGRV 37.2] Denegada o dejada sin efecto la acumulación, cada reclamación sigue sin nuevo escrito de
interposición ni ratificación. -/
def exigeNuevoEscritoTrasLaAcumulacion : Bool := false

/-- [RGRV 37.2] Cada reclamación sigue con una copia cotejada de lo actuado. -/
def seConsignaCopiaCotejadaEnCadaNuevoExpediente : Bool := true

/-- [RGRV 37.2] La acumulación denegada no obliga a reinterponer la reclamación. -/
theorem la_acumulacion_denegada_no_obliga_a_reinterponer :
    exigeNuevoEscritoTrasLaAcumulacion = false ∧ seConsignaCopiaCotejadaEnCadaNuevoExpediente = true := by
  refine ⟨rfl, rfl⟩

/-! #### Interesados (art. 38) -/

/-- [RGRV 38] Días del plazo común de alegaciones sobre la condición de interesado. -/
def diasParaAlegarSobreLaCondicionDeInteresado : Nat :=
  Tramite.alegacionesSobreLaCondicionDeInteresado.plazoEnDias

/-- [RGRV 38] Los diez días de alegaciones se abren en pieza separada. -/
def seAbrePiezaSeparadaDeInteresados : Bool := true

/-- [RGRV 38] La resolución sobre la condición de interesado es recurrible en vía
contencioso-administrativa. -/
def laResolucionSobreLaCondicionDeInteresadoEsRecurrible : Bool := true

/-- [RGRV 38] El plazo común de alegaciones es de diez días. -/
example : diasParaAlegarSobreLaCondicionDeInteresado = 10 := by decide

/-- [RGRV 38] La pieza separada se abre con plazo común y su resolución es recurrible. -/
theorem la_pieza_separada_se_abre_con_plazo_comun :
    seAbrePiezaSeparadaDeInteresados = true ∧
      laResolucionSobreLaCondicionDeInteresadoEsRecurrible = true := by
  refine ⟨rfl, rfl⟩

/-! #### Suspensión de la ejecución en la vía económico-administrativa (arts. 39 a 47) -/

/-- [RGRV 39.2] [RGRV 39.3] Supuestos de suspensión de la ejecución del acto en la vía
económico-administrativa. -/
inductive SupuestoDeSuspensionEconomicoAdministrativa where
  /-- [RGRV 39.1] Sin solicitud de suspensión. -/
  | sinSolicitud
  /-- [RGRV 39.2.a)] Con las garantías de los apartados 2 y 3 del art. 233 de la Ley 58/2003. -/
  | conGarantiaDel233
  /-- [RGRV 39.2.b)] Con dispensa total o parcial, por perjuicios de imposible o difícil reparación. -/
  | conDispensaPorPerjuicios
  /-- [RGRV 39.2.c)] Sin garantía, por error aritmético, material o de hecho. -/
  | porErrorAritmeticoMaterialODeHecho
  /-- [RGRV 39.2.d)] Acto que no tiene por objeto una deuda ni cantidad líquida, con perjuicios. -/
  | actoSinDeudaConPerjuicios
  /-- [RGRV 39.3] Sanción reclamada, suspendida automáticamente en periodo voluntario. -/
  | porSancionEnPeriodoVoluntario
  deriving Repr, DecidableEq

/-- [RGRV 39.2] [RGRV 39.3] Todos los supuestos del art. 39.2 y el de la sanción suspenden; sin solicitud
no hay suspensión. -/
def suspendeEnLaViaEconomicoAdministrativa : SupuestoDeSuspensionEconomicoAdministrativa → Bool
  | .sinSolicitud => false
  | .conGarantiaDel233 => true
  | .conDispensaPorPerjuicios => true
  | .porErrorAritmeticoMaterialODeHecho => true
  | .actoSinDeudaConPerjuicios => true
  | .porSancionEnPeriodoVoluntario => true

/-- [RGRV 39.1] La mera interposición de la reclamación no suspende la ejecución. -/
theorem la_mera_reclamacion_no_suspende :
    suspendeEnLaViaEconomicoAdministrativa .sinSolicitud = false := rfl

/-- [RGRV 39.2.a)] La garantía del art. 233 suspende. -/
theorem la_garantia_del_233_suspende :
    suspendeEnLaViaEconomicoAdministrativa .conGarantiaDel233 = true := rfl

/-- [RGRV 39.2.b)] La dispensa por perjuicios suspende. -/
example : suspendeEnLaViaEconomicoAdministrativa .conDispensaPorPerjuicios = true := by decide

/-- [RGRV 39.1] La reclamación sólo suspende por sí sola si el acto ya estaba suspendido por una
reposición previa cuyos efectos alcanzan la vía económico-administrativa. -/
def suspendeLaMeraInterposicion (haySuspensionPreviaExtendida : Bool) : Bool :=
  haySuspensionPreviaExtendida

/-- [RGRV 39.1] Sin suspensión previa de la reposición, la reclamación no suspende. -/
theorem sin_suspension_previa_la_reclamacion_no_suspende :
    suspendeLaMeraInterposicion false = false := rfl

/-- [RGRV 39.1] La suspensión acordada en la reposición se prolonga en la reclamación. -/
theorem la_suspension_de_la_reposicion_se_prolonga :
    suspendeLaMeraInterposicion true = true := rfl

/-- [RGRV 39.4] Los casos de suspensión de norma específica se rigen por ella, sin intervención del
tribunal. -/
def laNormaEspecificaSeAplicaSinIntervencionDelTribunal : Bool := true

/-- [RGRV 40.1] La solicitud de suspensión no vinculada a una reclamación anterior o simultánea carece de
eficacia, sin necesidad de acuerdo expreso de inadmisión. -/
def laSolicitudSinReclamacionCareceDeEficacia : Bool := true

/-- [RGRV 40.1] No hace falta acuerdo expreso de inadmisión para que la solicitud desconectada no
produzca efectos. -/
def exigeAcuerdoExpresoDeInadmision : Bool := false

/-- [RGRV 40.1] La solicitud desconectada no produce efectos y no necesita acuerdo de inadmisión. -/
theorem la_solicitud_desconectada_no_produce_efectos :
    laSolicitudSinReclamacionCareceDeEficacia = true ∧ exigeAcuerdoExpresoDeInadmision = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 40.2] Documentos que deben acompañar necesariamente a la solicitud de suspensión. -/
inductive DocumentoDeLaSolicitud where
  /-- [RGRV 40.2.a)] El documento en que se formaliza la garantía ofrecida para la suspensión
  automática. -/
  | formalizacionDeLaGarantia
  /-- [RGRV 40.2.b)] La justificación de la imposibilidad de aportar las garantías del art. 233.2 y la
  valoración pericial de las ofrecidas. -/
  | justificacionDeLaImposibilidadYValoracion
  /-- [RGRV 40.2.c)] La acreditación de los perjuicios de difícil o imposible reparación. -/
  | acreditacionDeLosPerjuicios
  /-- [RGRV 40.2.d)] La justificación del error aritmético, material o de hecho. -/
  | justificacionDelError
  deriving Repr, DecidableEq

/-- [RGRV 40.2] La solicitud se presenta en escrito independiente y con copia de la reclamación. -/
def sePresentaEnEscritoIndependienteConCopia : Bool := true

/-- [RGRV 40.2] Las cuatro documentaciones del apartado 2 se aportan según el supuesto. -/
theorem hay_cuatro_documentos_posibles :
    ([DocumentoDeLaSolicitud.formalizacionDeLaGarantia,
        .justificacionDeLaImposibilidadYValoracion, .acreditacionDeLosPerjuicios,
        .justificacionDelError].length) = 4 := rfl

/-- [RGRV 41.1] Meses de intereses que cubre el depósito de dinero en la vía económico-administrativa:
seis en el abreviado, un año en el general y dos años si la resolución admite alzada ordinaria. -/
def mesesDeInteresesDelDepositoEnLaViaEconomicoAdministrativa : AlcanceEconomicoAdministrativo → Nat :=
  mesesDelDepositoEnLaViaEconomicoAdministrativa

/-- [RGRV 41.1] En el procedimiento abreviado el depósito cubre seis meses. -/
example : mesesDeInteresesDelDepositoEnLaViaEconomicoAdministrativa .abreviado = 6 := by decide

/-- [RGRV 41.1] Si la resolución admite alzada ordinaria, el depósito cubre dos años. -/
example : mesesDeInteresesDelDepositoEnLaViaEconomicoAdministrativa .conAlzadaOrdinaria = 24 := by
  decide

/-- [RGRV 41.1] La misma cobertura de intereses que la garantía del recurso de reposición, sin el mes
propio de ese recurso. -/
theorem la_cobertura_de_intereses_escala_con_el_procedimiento :
    mesesDeInteresesDelDepositoEnLaViaEconomicoAdministrativa .abreviado <
      mesesDeInteresesDelDepositoEnLaViaEconomicoAdministrativa .general := by
  decide

/-- [RGRV 41.1] Las garantías quedan a disposición del órgano de recaudación del acto reclamado. -/
def lasGarantiasQuedanADisposicionDelOrganoDeRecaudacion : Bool := true

/-- [RGRV 41.2] Estimada parcialmente la reclamación y dictada nueva liquidación, la garantía queda afecta
a la nueva cuota y a sus intereses. -/
def laGarantiaGarantizaLaNuevaLiquidacionYLasDevolucionesConexas : Bool := true

/-- [RGRV 41.2] En las obligaciones tributarias conexas la garantía cubre también lo que deba
reintegrarse. -/
def laGarantiaCubreLoQueDebaReintegrarse (hayObligacionConexa : Bool) : Bool := hayObligacionConexa

/-- [RGRV 41.2] La garantía de la suspensión cubre lo que deba reintegrarse por la estimación. -/
theorem la_garantia_cubre_el_reintegro_conexo :
    laGarantiaCubreLoQueDebaReintegrarse true = true := rfl

/-- [RGRV 41.3] Acordada antes una medida cautelar del art. 81.4 de la Ley 58/2003, el órgano que dictó el
acto comunica al que decide la suspensión su fecha de caducidad. -/
def seComunicaLaMedidaCautelarPrevia : Bool := true

/-- [RGRV 42.1] La suspensión concedida tiene efectos desde la fecha de la solicitud. -/
def laSuspensionConcedidaSurteEfectosDesdeLaSolicitud : Bool := true

/-- [RGRV 42.1] Si se modifica la resolución de suspensión, se notifica para alegar en diez días. -/
def diasParaAlegarSobreLaModificacionDeLaSuspension : Nat :=
  Tramite.alegacionesSobreLaModificacionDeLaSuspension.plazoEnDias

/-- [RGRV 42.1] Contra la resolución de modificación cabe incidente, y su resolución no es recurrible. -/
def laResolucionDelIncidenteDeSuspensionEsRecurrible : Bool := false

/-- [RGRV 42.1] La modificación de la suspensión da diez días para alegar. -/
example : diasParaAlegarSobreLaModificacionDeLaSuspension = 10 := by decide

/-- [RGRV 42.1] La suspensión concedida no espera al acuerdo: surte efectos desde la solicitud. -/
theorem la_suspension_concedida_es_retroactiva_a_la_solicitud :
    laSuspensionConcedidaSurteEfectosDesdeLaSolicitud = true ∧
      efectosDeLaSuspension = .fechaDeLaSolicitud := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 42.2] Denegada la suspensión, en periodo voluntario se abre el plazo del art. 62.2 y en ejecutivo
procede el apremio, igual que en el recurso de reposición, con la misma salvedad del párrafo segundo del
art. 161.2 de la Ley 58/2003. -/
theorem la_denegacion_en_la_via_economica_produce_los_mismos_efectos :
    consecuenciaDeLaDenegacion {} .enPeriodoVoluntario = .seAbreElPlazoDeIngresoDel62_2 ∧
      consecuenciaDeLaDenegacion {} .enPeriodoEjecutivo = .procedeElApremio := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 43.1] La solicitud de suspensión automática con las garantías del art. 233.2 suspende el
procedimiento de recaudación del acto reclamado. -/
def laSuspensionAutomaticaSuspendeLaRecaudacion : Bool := true

/-- [RGRV 43.3] Si la solicitud no acompaña el documento de la garantía, no surte efectos suspensivos y se
tiene por no presentada. -/
def laSolicitudSinElDocumentoDeGarantiaSuspende (acompanaElDocumento : Bool) : Bool :=
  acompanaElDocumento

/-- [RGRV 43.3] Sin el documento de la garantía no hay suspensión automática. -/
theorem sin_documento_de_garantia_no_hay_suspension_automatica :
    laSolicitudSinElDocumentoDeGarantiaSuspende false = false := rfl

/-- [RGRV 43.3] Con el documento de la garantía la solicitud surte efectos suspensivos. -/
theorem con_el_documento_de_la_garantia_la_solicitud_surte_efecto :
    laSolicitudSinElDocumentoDeGarantiaSuspende true = true := rfl

/-- [RGRV 43.5] Contra la denegación cabe incidente en la reclamación, y su resolución no es recurrible. -/
def laDenegacionDeLaSuspensionAutomaticaAdmiteIncidente : Bool := true

/-- [RGRV 43.6] Trámite que corresponde a la solicitud de suspensión. -/
inductive TramiteDeLaSolicitudDeSuspension where
  /-- [RGRV 43] Suspensión automática con las garantías del art. 233.2. -/
  | suspensionAutomatica
  /-- [RGRV 44] Suspensión con prestación de otras garantías. -/
  | otrasGarantias
  /-- [RGRV 46] Suspensión por el tribunal económico-administrativo. -/
  | porElTribunal
  deriving Repr, DecidableEq

/-- [RGRV 39.2] [RGRV 43.6] Motivo en que se funda la solicitud de suspensión en la vía
económico-administrativa. -/
inductive MotivoDeLaSolicitud where
  /-- [RGRV 43] Con las garantías del art. 233.2 de la Ley 58/2003. -/
  | garantiaDel233_2
  /-- [RGRV 44] Con otras garantías distintas de las del art. 233.2. -/
  | otrasGarantias
  /-- [RGRV 39.2.b)] [RGRV 46] Con dispensa total o parcial, por perjuicios de imposible o difícil
  reparación. -/
  | dispensaPorPerjuicios
  /-- [RGRV 39.2.c)] [RGRV 46] Por error aritmético, material o de hecho. -/
  | errorAritmeticoMaterialODeHecho
  deriving Repr, DecidableEq

/-- [RGRV 43.6] La garantía del art. 233.2 lleva al trámite automático; las demás garantías, a la
subsección de otras garantías; y la dispensa por perjuicios o el error, al tribunal, que es el
competente para tramitarlas y resolverlas. -/
def tramiteDeLaSolicitud : MotivoDeLaSolicitud → TramiteDeLaSolicitudDeSuspension
  | .garantiaDel233_2 => .suspensionAutomatica
  | .otrasGarantias => .otrasGarantias
  | .dispensaPorPerjuicios => .porElTribunal
  | .errorAritmeticoMaterialODeHecho => .porElTribunal

/-- [RGRV 43.6] La garantía del art. 233.2 lleva al trámite automático. -/
theorem la_garantia_del_233_2_lleva_al_tramite_automatico :
    tramiteDeLaSolicitud .garantiaDel233_2 = .suspensionAutomatica := rfl

/-- [RGRV 43.6] Una garantía distinta de las del art. 233.2 lleva al trámite de otras garantías. -/
theorem la_garantia_no_prevista_lleva_a_otras_garantias :
    tramiteDeLaSolicitud .otrasGarantias = .otrasGarantias := rfl

/-- [RGRV 46.1] La dispensa por perjuicios la tramita y resuelve el tribunal, no el órgano de
recaudación. -/
theorem la_dispensa_por_perjuicios_va_al_tribunal :
    tramiteDeLaSolicitud .dispensaPorPerjuicios = .porElTribunal := rfl

/-- [RGRV 46.1] La solicitud fundada en error aritmético, material o de hecho también va al tribunal. -/
theorem el_error_aritmetico_va_al_tribunal :
    tramiteDeLaSolicitud .errorAritmeticoMaterialODeHecho = .porElTribunal := rfl

/-- [RGRV 44.2] Las otras garantías no pasan por el tribunal: las tramita y resuelve el órgano de
recaudación. -/
theorem las_otras_garantias_no_van_al_tribunal :
    tramiteDeLaSolicitud .otrasGarantias ≠ .porElTribunal := by decide

/-- [RGRV 44.1] ¿Suspende cautelarmente la solicitud con otras garantías mientras se resuelve? -/
def suspendeCautelarmenteMientrasSeResuelve (x : CircunstanciaDel161_2) : SituacionDeLaDeuda → Bool :=
  suspendeCautelarmenteEnVoluntario x

/-- [RGRV 44.1] En periodo voluntario la solicitud con otras garantías suspende cautelarmente. -/
theorem con_otras_garantias_en_voluntario_hay_suspension_cautelar :
    suspendeCautelarmenteMientrasSeResuelve {} .enPeriodoVoluntario = true := rfl

/-- [RGRV 44.1] En periodo ejecutivo la solicitud no detiene las actuaciones de la Administración. -/
theorem en_ejecutivo_la_solicitud_no_detiene_las_actuaciones :
    suspendeCautelarmenteMientrasSeResuelve {} .enPeriodoEjecutivo = false := rfl

/-- [RGRV 44.1] La salvedad del párrafo segundo del art. 161.2 de la Ley 58/2003 deja sin efecto la
suspensión cautelar aunque la deuda esté en periodo voluntario. -/
theorem la_circunstancia_del_161_2_excluye_la_suspension_cautelar :
    suspendeCautelarmenteMientrasSeResuelve
        { seDenegoOtraSolicitud := true, esLaMismaDeuda := true, seAbrioOtroPlazoDeIngreso := true }
        .enPeriodoVoluntario = false := by
  decide

/-- [RGRV 44.1] [RGRV 46.2] Concedida la suspensión, se anulan las actuaciones posteriores a la solicitud:
lo dice el art. 44.1 para las otras garantías y lo repite el art. 46.2 para la suspensión que tramita el
tribunal. -/
def seAnulanLasActuacionesPosterioresALaSolicitud (concedida : Bool) : Bool := concedida

/-- [RGRV 44.1] [RGRV 46.2] Concedida la suspensión, lo actuado después de pedirla no vale. -/
theorem concedida_la_suspension_se_anula_lo_posterior :
    seAnulanLasActuacionesPosterioresALaSolicitud true = true := rfl

/-- [RGRV 44.1] [RGRV 46.2] Denegada la suspensión no hay nada que anular: las actuaciones posteriores se
mantienen. -/
theorem denegada_la_suspension_no_se_anula_lo_posterior :
    seAnulanLasActuacionesPosterioresALaSolicitud false = false := rfl

/-- [RGRV 44.4] Subsanados los defectos en plazo, la suspensión produce efectos desde la solicitud. -/
def produceEfectosDesdeLaSolicitud (subsanadosEnPlazo : Bool) : Bool := subsanadosEnPlazo

/-- [RGRV 44.4] La resolución que otorga la suspensión detalla la garantía que debe constituirse y el
plazo para hacerlo. -/
def laResolucionDetallaLaGarantiaYSuPlazo : Bool := true

/-- [RGRV 44.4] Subsanar en plazo conserva los efectos desde la solicitud. -/
theorem subsanar_en_plazo_conserva_los_efectos :
    produceEfectosDesdeLaSolicitud true = true ∧ laResolucionDetallaLaGarantiaYSuPlazo = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 44.4] Sin subsanar en plazo no hay efectos desde la solicitud. -/
theorem sin_subsanacion_no_hay_efectos_desde_la_solicitud :
    produceEfectosDesdeLaSolicitud false = false := rfl

/-- [RGRV 44.5] Contra la denegación cabe incidente en la reclamación. -/
def laDenegacionDeLasOtrasGarantiasAdmiteIncidente : Bool := true

/-- [RGRV 45] Meses para constituir la garantía ofrecida desde la notificación del acuerdo de concesión. -/
def mesesParaFormalizarLaGarantia : Nat := 2

/-- [RGRV 45] ¿Es eficaz la concesión antes de formalizar la garantía? La eficacia está condicionada a la
formalización. -/
def laConcesionEsEficazSinFormalizar : Bool := false

/-- [RGRV 45] Consecuencias de no formalizar la garantía en el plazo de dos meses. -/
inductive ConsecuenciaDeNoFormalizarLaGarantia where
  /-- [RGRV 45.a)] Se inicia el periodo ejecutivo el día siguiente al fin del plazo, con recargo. -/
  | seIniciaElPeriodoEjecutivoAlDiaSiguiente
  /-- [RGRV 45.b)] Debe iniciarse el procedimiento de apremio. -/
  | debeIniciarseElApremio
  deriving Repr, DecidableEq

/-- [RGRV 45] Sin formalizar la garantía, en periodo voluntario se abre el ejecutivo y en ejecutivo se
inicia el apremio. -/
def consecuenciaDeNoFormalizarLaGarantia :
    SituacionDeLaDeuda → ConsecuenciaDeNoFormalizarLaGarantia
  | .enPeriodoVoluntario => .seIniciaElPeriodoEjecutivoAlDiaSiguiente
  | .enPeriodoEjecutivo => .debeIniciarseElApremio

/-- [RGRV 45] La garantía se formaliza en dos meses. -/
example : mesesParaFormalizarLaGarantia = 2 := by decide

/-- [RGRV 45] Sin formalizar la garantía, la concesión no es eficaz. -/
theorem sin_formalizar_la_concesion_no_es_eficaz : laConcesionEsEficazSinFormalizar = false := rfl

/-- [RGRV 45.a)] No formalizar en voluntario abre el periodo ejecutivo con recargo. -/
theorem no_formalizar_en_voluntario_abre_el_ejecutivo :
    consecuenciaDeNoFormalizarLaGarantia .enPeriodoVoluntario =
      .seIniciaElPeriodoEjecutivoAlDiaSiguiente := rfl

/-- [RGRV 45.b)] No formalizar en ejecutivo lleva al apremio. -/
example : consecuenciaDeNoFormalizarLaGarantia .enPeriodoEjecutivo = .debeIniciarseElApremio := by
  decide

/-- [RGRV 46.1] El tribunal que conoce de la reclamación tramita y resuelve las peticiones de dispensa
total o parcial de garantías y las fundadas en error aritmético, material o de hecho. -/
def elTribunalResuelveLaDispensaYElError : Bool := true

/-- [RGRV 46.2] ¿Suspende la presentación de la solicitud mientras el tribunal decide sobre su admisión?
Sólo en periodo voluntario y si no concurre la circunstancia del párrafo segundo del art. 161.2 de la Ley
58/2003, que el apartado exceptúa expresamente. -/
def suspendeMientrasSeDecideLaAdmision (x : CircunstanciaDel161_2) : SituacionDeLaDeuda → Bool :=
  suspendeCautelarmenteEnVoluntario x

/-- [RGRV 46.2] En periodo voluntario la presentación al tribunal suspende cautelarmente. -/
theorem la_presentacion_al_tribunal_suspende_cautelarmente :
    suspendeMientrasSeDecideLaAdmision {} .enPeriodoVoluntario = true := rfl

/-- [RGRV 46.2] En periodo ejecutivo la presentación no suspende mientras se decide la admisión. -/
theorem en_ejecutivo_no_hay_suspension_cautelar :
    suspendeMientrasSeDecideLaAdmision {} .enPeriodoEjecutivo = false := rfl

/-- [RGRV 46.2] Con la circunstancia del párrafo segundo del art. 161.2 de la Ley 58/2003 la presentación
no suspende cautelarmente ni en periodo voluntario. -/
theorem la_circunstancia_del_161_2_excluye_la_suspension_ante_el_tribunal :
    suspendeMientrasSeDecideLaAdmision
        { seDenegoOtraSolicitud := true, esLaMismaDeuda := true, seAbrioOtroPlazoDeIngreso := true }
        .enPeriodoVoluntario = false := by
  decide

/-- [RGRV 44.1] [RGRV 46.2] Las dos suspensiones cautelares del reglamento tienen la misma regla para todo
supuesto y toda situación de la deuda. -/
theorem la_suspension_cautelar_es_la_misma_en_todo_supuesto (x : CircunstanciaDel161_2)
    (s : SituacionDeLaDeuda) :
    suspendeCautelarmenteMientrasSeResuelve x s = suspendeMientrasSeDecideLaAdmision x s := rfl

/-- [RGRV 46.4] ¿Se inadmite a trámite la solicitud? Cuando de la documentación no se deducen indicios de
los perjuicios ni del error. -/
def seInadmiteLaSolicitudDeSuspension (hayIndicios : Bool) : Bool := !hayIndicios

/-- [RGRV 46.4] Sin indicios de perjuicios ni de error, la solicitud se inadmite. -/
theorem sin_indicios_se_inadmite_la_solicitud :
    seInadmiteLaSolicitudDeSuspension false = true := rfl

/-- [RGRV 46.4] La admisión a trámite produce efectos suspensivos desde la presentación de la solicitud
sólo «si la deuda se encontrara en periodo voluntario en el momento de su presentación»: en periodo
ejecutivo la admisión no suspende nada con efecto retroactivo, y las actuaciones posteriores a la
solicitud sólo se anulan cuando la suspensión se concede (art. 46.2). -/
def laAdmisionProduceEfectosDesdeLaPresentacion (enPeriodoVoluntarioAlPresentar : Bool) : Bool :=
  enPeriodoVoluntarioAlPresentar

/-- [RGRV 46.4] Admisión con la deuda en periodo voluntario: los efectos suspensivos se retrotraen a la
presentación de la solicitud. -/
theorem la_admision_retrotrae_los_efectos_en_voluntario :
    laAdmisionProduceEfectosDesdeLaPresentacion true = true := rfl

/-- [RGRV 46.4] Admisión con la deuda en periodo ejecutivo: no hay efectos suspensivos desde la
presentación, aunque la solicitud se admita a trámite. -/
theorem en_ejecutivo_la_admision_no_retrotrae_los_efectos :
    laAdmisionProduceEfectosDesdeLaPresentacion false = false := rfl

/-- [RGRV 46.4] El art. 46.4 somete la retroacción a la misma condición que la suspensión cautelar del
46.2: la deuda en periodo voluntario al presentar. -/
theorem la_admision_exige_la_misma_condicion_que_la_suspension_cautelar
    (enPeriodoVoluntarioAlPresentar : Bool) :
    laAdmisionProduceEfectosDesdeLaPresentacion enPeriodoVoluntarioAlPresentar =
      (if enPeriodoVoluntarioAlPresentar then suspendeMientrasSeDecideLaAdmision {}
        .enPeriodoVoluntario else suspendeMientrasSeDecideLaAdmision {} .enPeriodoEjecutivo) := by
  cases enPeriodoVoluntarioAlPresentar <;> rfl

/-- [RGRV 46.4] La inadmisión supone tener la solicitud por no presentada. -/
def laInadmitidaSeTienePorNoPresentada : Bool := true

/-- [RGRV 46.4] El acuerdo de inadmisión no puede recurrirse en vía administrativa. -/
def elAcuerdoDeInadmisionEsRecurribleEnViaAdministrativa : Bool := false

/-- [RGRV 46.4] La inadmisión deja la solicitud sin efectos: se tiene por no presentada. -/
theorem la_inadmision_deja_la_solicitud_sin_efectos :
    laInadmitidaSeTienePorNoPresentada = true := rfl

/-- [RGRV 46.4] El acuerdo de inadmisión no admite recurso en vía administrativa. -/
theorem la_inadmision_no_admite_recurso_administrativo :
    elAcuerdoDeInadmisionEsRecurribleEnViaAdministrativa = false := rfl

/-- [RGRV 47.1] El tribunal puede pedir al órgano de recaudación informe sobre la suficiencia jurídica y
económica de las garantías ofrecidas. -/
def sePuedePedirInformeSobreLasGarantias : Bool := true

/-- [RGRV 47.2] En la dispensa parcial, el acuerdo especifica las garantías que deben constituirse. -/
def laDispensaParcialEspecificaLasGarantias : Bool := true

/-- [RGRV 47.3] Contra la denegación de la suspensión por el tribunal cabe recurso
contencioso-administrativo. -/
def laDenegacionDelTribunalSeImpugnaEnLaJurisdiccion : Bool := true

/-- [RGRV 47.3] La denegación del tribunal no es definitiva en vía administrativa. -/
theorem la_denegacion_del_tribunal_abre_la_jurisdiccion :
    laDenegacionDelTribunalSeImpugnaEnLaJurisdiccion = true := rfl

/-- [RGRV 47.4] La garantía parcial se constituye ante el órgano competente para la recaudación y se rige
por el régimen del art. 45. -/
def laGarantiaParcialSeRigePorElArt45 : Bool := true

/-! #### Normas comunes del procedimiento general: notificaciones y costas (arts. 48 a 51) -/

/-- [RGRV 50.1] Los tribunales notifican sus resoluciones a los interesados y a los órganos legitimados
para interponer el recurso de alzada ordinario, el extraordinario de alzada para la unificación de
criterio y el extraordinario para la unificación de doctrina. -/
def seNotificaTambienALosOrganosLegitimados : Bool := true

/-- [RGRV 50.2] La notificación se practica por el medio señalado por el interesado y es electrónica cuando
existe obligación de relacionarse así con la Administración. -/
def laNotificacionEsElectronicaSiHayObligacion (hayObligacionDeRelacionElectronica : Bool) : Bool :=
  hayObligacionDeRelacionElectronica

/-- [RGRV 50.2] Días del requerimiento para expresar si se revoca la elección de la notificación
electrónica en favor de un domicilio. -/
def diasParaManifestarSobreLaRevocacionDelMedioElectronico : Nat := 10

/-- [RGRV 50.3] Cuando el expediente recoge varios domicilios señalados, se toma el último señalado a
efectos de notificaciones. -/
def elUltimoDomicilioSenalado (designados : List Nat) : Option Nat :=
  designados.getLast?

/-- [RGRV 50.3] La notificación en papel se practica por correo certificado o por funcionario con
diligencia de constancia de hechos. -/
def seNotificaEnPapelPorCorreoOFuncionario : Bool := true

/-- [RGRV 50.3] Con dos domicilios señalados se notifica en el segundo. -/
example : elUltimoDomicilioSenalado [1, 2] = some 2 := by decide

/-- [RGRV 50.3] Sin domicilio señalado no hay domicilio que tomar del expediente. -/
example : elUltimoDomicilioSenalado [] = none := by decide

/-- [RGRV 50.3] El domicilio que vale es el último, no el primero. -/
theorem se_notifica_en_el_ultimo_domicilio_senalado :
    elUltimoDomicilioSenalado [1, 2] ≠ some 1 := by decide

/-- [RGRV 50.2] El requerimiento sobre el medio electrónico da diez días. -/
example : diasParaManifestarSobreLaRevocacionDelMedioElectronico = 10 := by decide

/-- [RGRV 50.2] Con obligación de relacionarse electrónicamente, la notificación es electrónica. -/
theorem la_notificacion_electronica_es_obligatoria_si_lo_es_la_relacion :
    laNotificacionEsElectronicaSiHayObligacion true = true := rfl

/-- [RGRV 50.2] Sin esa obligación, la notificación sigue el medio señalado por el interesado. -/
theorem sin_obligacion_no_se_impone_la_notificacion_electronica :
    laNotificacionEsElectronicaSiHayObligacion false = false := rfl

/-- [RGRV 51.1] Conducta de la reclamación o del recurso que permite imponer las costas. -/
inductive ConductaProcesal where
  /-- [RGRV 51.1] Ni temeridad ni mala fe. -/
  | sinTemeridadNiMalaFe
  /-- [RGRV 51.1] Temeridad: la reclamación carece manifiestamente de fundamento. -/
  | temeridadPorFaltaManifiestaDeFundamento
  /-- [RGRV 51.1] Mala fe: peticiones o incidentes con abuso de derecho o fraude procedimental. -/
  | malaFePorAbusoOFraudeProcedimental
  /-- [RGRV 51.1] Finalidad exclusivamente dilatoria. -/
  | finalidadExclusivamenteDilatoria
  deriving Repr, DecidableEq

/-- [RGRV 51.1] ¿Hay temeridad o mala fe? -/
def ConductaProcesal.hayTemeridadOMalaFe : ConductaProcesal → Bool
  | .sinTemeridadNiMalaFe => false
  | .temeridadPorFaltaManifiestaDeFundamento => true
  | .malaFePorAbusoOFraudeProcedimental => true
  | .finalidadExclusivamenteDilatoria => true

/-- [RGRV 51.1] La apreciación de la temeridad o de la mala fe debe estar motivada. -/
def laApreciacionDebeEstarMotivada : Bool := true

/-- [RGRV 51.1] La finalidad exclusivamente dilatoria es mala fe. -/
theorem la_finalidad_dilatoria_es_mala_fe :
    ConductaProcesal.finalidadExclusivamenteDilatoria.hayTemeridadOMalaFe = true := rfl

/-- [RGRV 51.1] Sin temeridad ni mala fe no hay condena. -/
theorem sin_temeridad_ni_mala_fe_no_hay_costas :
    ConductaProcesal.sinTemeridadNiMalaFe.hayTemeridadOMalaFe = false := rfl

/-- [RGRV 51.1] Apreciar la temeridad o la mala fe es una potestad del órgano económico-administrativo
(«podrá apreciar»), que además debe motivarla. -/
def laApreciacionDeLaTemeridadEsPotestativa : Bool := true

/-- [RGRV 51.4] La condena exige que se aprecie temeridad o mala fe, que se acuerde exigir las costas y
que las pretensiones no hayan sido estimadas total o parcialmente. La apreciación no impone por sí sola
la condena: el art. 51.3 presupone un acuerdo de exigencia. -/
def procedeLaCondenaEnCostas (seApreciaTemeridadOMalaFe seAcuerdaExigirlas
    pretensionesEstimadasTotalOParcialmente : Bool) : Bool :=
  seApreciaTemeridadOMalaFe && seAcuerdaExigirlas && !pretensionesEstimadasTotalOParcialmente

/-- [RGRV 51.1] La apreciación es potestativa y debe motivarse. -/
theorem la_temeridad_se_aprecia_y_se_motiva :
    laApreciacionDeLaTemeridadEsPotestativa = true ∧ laApreciacionDebeEstarMotivada = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 51.4] Aunque se aprecie temeridad y se acuerde exigirlas, la estimación parcial impide imponer
costas. -/
theorem la_estimacion_parcial_impide_las_costas :
    procedeLaCondenaEnCostas true true true = false := rfl

/-- [RGRV 51.1] [RGRV 51.4] Con temeridad apreciada, acuerdo de exigencia y desestimación, sí hay costas. -/
example : procedeLaCondenaEnCostas true true false = true := by decide

/-- [RGRV 51.1] Apreciada la temeridad, la condena no se impone sin el acuerdo de exigirla. -/
theorem la_apreciacion_no_impone_por_si_sola_las_costas :
    procedeLaCondenaEnCostas true false false = false := rfl

/-- [RGRV 51.4] La desestimación íntegra con mala fe apreciada y costas acordadas lleva costas. -/
theorem la_desestimacion_integral_con_mala_fe_lleva_costas :
    procedeLaCondenaEnCostas
      (ConductaProcesal.malaFePorAbusoOFraudeProcedimental.hayTemeridadOMalaFe) true false = true := rfl

/-- [RGRV 51.4] Sin temeridad ni mala fe no se imponen costas aunque se desestime todo. -/
theorem sin_temeridad_no_hay_costas_aunque_se_desestime :
    procedeLaCondenaEnCostas
      (ConductaProcesal.sinTemeridadNiMalaFe.hayTemeridadOMalaFe) true false = false := rfl

/-- [RGRV 51.2] El apartado que cuantificaba las costas por orden del Ministro está anulado por la
Sentencia del Tribunal Supremo de 3 de junio de 2019: hoy el reglamento no fija la cuantía. -/
def laCuantiaDeLasCostasEstaFijadaEnElReglamento : Bool := false

/-- [RGRV 51.2] No hay cuantificación reglamentaria vigente de las costas. -/
theorem la_cuantia_de_las_costas_no_esta_en_el_reglamento :
    laCuantiaDeLasCostasEstaFijadaEnElReglamento = false := rfl

/-- [RGRV 51.3] Acordada la exigencia de las costas, se concede el plazo del art. 62.2 de la Ley 58/2003
y, transcurrido sin pago, se exaccionan por el procedimiento de apremio. -/
def seExaccionanLasCostasPorElProcedimientoDeApremio (transcurridoElPlazoSinPago : Bool) : Bool :=
  transcurridoElPlazoSinPago

/-- [RGRV 51.3] Las costas impagadas se cobran por el procedimiento de apremio. -/
theorem las_costas_impagadas_van_al_apremio :
    seExaccionanLasCostasPorElProcedimientoDeApremio true = true := rfl

/-- [RGRV 51.3] Las costas satisfechas en el plazo del art. 62.2 no van al apremio. -/
theorem las_costas_pagadas_en_plazo_no_van_al_apremio :
    seExaccionanLasCostasPorElProcedimientoDeApremio false = false := rfl

/-- [RGRV 51.5] Contra la condena en costas no cabe recurso administrativo alguno. -/
def laCondenaEnCostasAdmiteRecursoAdministrativo : Bool := false

/-- [RGRV 51.5] La condena sólo se revisa junto con la alzada que proceda. -/
def seRevisaConLaAlzada (procedeAlzada : Bool) : Bool := procedeAlzada

/-- [RGRV 51.5] La condena no se recurre sola, pero se revisa con la alzada. -/
theorem la_condena_se_revisa_pero_no_se_recurre :
    laCondenaEnCostasAdmiteRecursoAdministrativo = false ∧ seRevisaConLaAlzada true = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 51.5] Sin alzada no hay cauce para revisar la condena. -/
theorem sin_alzada_la_condena_no_se_revisa : seRevisaConLaAlzada false = false := rfl

/-! #### Procedimiento en única o primera instancia (arts. 52 a 60) -/

/-- [RGRV 52.1] Mes del art. 235.3 de la Ley 58/2003 para remitir el expediente al tribunal, contado
desde que la reclamación tuvo entrada en el registro del órgano que dictó el acto. -/
def mesesParaRemitirElExpediente : Nat := 1

/-- [RGRV 52.1] El plazo del mes se cuenta desde la entrada de la reclamación en el registro del órgano
administrativo. -/
def elPlazoDelMesSeCuentaDesdeLaEntradaEnElRegistroDelOrgano : Bool := true

/-- [RGRV 52.1] El expediente se remite en un mes. -/
example : mesesParaRemitirElExpediente = 1 := by decide

/-- [RGRV 52.1] El mes no se cuenta desde la notificación, sino desde la entrada en el registro. -/
theorem el_mes_se_cuenta_desde_el_registro :
    elPlazoDelMesSeCuentaDesdeLaEntradaEnElRegistroDelOrgano = true ∧
      mesesParaRemitirElExpediente = 1 := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 52.2] Actuación del órgano que dictó el acto cuando observa que la reclamación es extemporánea. -/
inductive ActuacionAnteLaExtemporaneidad where
  /-- [RGRV 52.2] Se abstiene de realizar actuación alguna y da traslado inmediato del escrito y del
  expediente al tribunal competente. -/
  | seAbstieneYDaTrasladoInmediato
  /-- [RGRV 52.2] No observada la extemporaneidad, sigue la tramitación ordinaria de remisión. -/
  | sigueLaTramitacionOrdinaria
  deriving Repr, DecidableEq

/-- [RGRV 52.2] Observada la extemporaneidad, el órgano se abstiene y da traslado inmediato al tribunal. -/
def actuacionAnteLaExtemporaneidad (observaExtemporaneidad : Bool) :
    ActuacionAnteLaExtemporaneidad :=
  if observaExtemporaneidad then .seAbstieneYDaTrasladoInmediato else .sigueLaTramitacionOrdinaria

/-- [RGRV 52.2] Observada la extemporaneidad, el órgano se abstiene y traslada. -/
theorem la_extemporaneidad_obliga_a_abstenerse :
    actuacionAnteLaExtemporaneidad true = .seAbstieneYDaTrasladoInmediato := rfl

/-- [RGRV 52.2] Sin extemporaneidad observada, la tramitación sigue su curso. -/
theorem sin_extemporaneidad_sigue_la_tramitacion :
    actuacionAnteLaExtemporaneidad false = .sigueLaTramitacionOrdinaria := rfl

/-- [RGRV 52.3.a)] Efecto del silencio del interesado requerido tras la anulación del acto impugnado sin
dictar otro en su sustitución. -/
inductive EfectoDelSilencioTrasLaAnulacion where
  /-- [RGRV 52.3.a)] Manifestada la disconformidad, el tribunal prosigue con la reclamación. -/
  | seProsigueLaTramitacion
  /-- [RGRV 52.3.a)] Sin manifestación en plazo, se le tiene por desistido y se archiva. -/
  | seTienePorDesistidoYSeArchiva
  deriving Repr, DecidableEq

/-- [RGRV 52.3.a)] Sin manifestación en el plazo de quince días, el interesado se tiene por desistido. -/
def efectoDelSilencioTrasLaAnulacion (seManifiestaEnPlazo : Bool) : EfectoDelSilencioTrasLaAnulacion :=
  if seManifiestaEnPlazo then .seProsigueLaTramitacion else .seTienePorDesistidoYSeArchiva

/-- [RGRV 52.3.a)] Días para manifestar la conformidad o disconformidad con la anulación. -/
def diasParaManifestarSobreLaAnulacion : Nat := Tramite.conformidadConLaAnulacion.plazoEnDias

/-- [RGRV 52.3.a)] La anulación da quince días para manifestarse. -/
example : diasParaManifestarSobreLaAnulacion = 15 := by decide

/-- [RGRV 52.3.a)] El silencio no prosigue la reclamación: la tiene por desistida. -/
theorem el_silencio_tras_la_anulacion_desiste :
    efectoDelSilencioTrasLaAnulacion false = .seTienePorDesistidoYSeArchiva := rfl

/-- [RGRV 52.3.a)] La disconformidad expresa prosigue la tramitación. -/
theorem la_disconformidad_prosigue_la_tramitacion :
    efectoDelSilencioTrasLaAnulacion true = .seProsigueLaTramitacion := rfl

/-- [RGRV 52.3.b)] y c)] Dictado un acto sustitutorio o anulado parcialmente el acto, la reclamación
impugna también el acuerdo de anulación y el acto subsistente, salvo desistimiento expreso. -/
def laReclamacionImpugnaLaAnulacionYElActoSubsistente : Bool := true

/-- [RGRV 52.3.b)] La suspensión del acto anulado se mantiene sobre el nuevo acto si subsisten las
circunstancias. -/
def laSuspensionSeMantieneSiSubsistenLasCircunstancias (subsistenLasCircunstancias : Bool) : Bool :=
  subsistenLasCircunstancias

/-- [RGRV 52.3.b)] y c)] Hay derecho a la reducción proporcional de las garantías aportadas. -/
def hayDerechoALaReduccionProporcionalDeLaGarantia : Bool := true

/-- [RGRV 52.3.b)] Sustituido el acto, la suspensión pasa al nuevo si nada cambió. -/
theorem la_suspension_pasa_al_acto_sustitutorio :
    laSuspensionSeMantieneSiSubsistenLasCircunstancias true = true := rfl

/-- [RGRV 52.3.b)] Sin las circunstancias que la motivaron, la suspensión no se traslada. -/
theorem sin_las_circunstancias_no_hay_traslado_de_la_suspension :
    laSuspensionSeMantieneSiSubsistenLasCircunstancias false = false := rfl

/-- [RGRV 52.4] Los actos sustitutorios no son objeto de recurso de reposición ni de reclamación
independiente. -/
def elActoSustitutorioAdmiteRecursoIndependiente : Bool := false

/-- [RGRV 52.4] Los actos anulados total o parcialmente determinan la cuantía de la reclamación. -/
def losActosAnuladosDeterminanLaCuantia : Bool := true

/-- [RGRV 52.4] El acto sustitutorio se discute en la reclamación contra el acto inicial y los actos
anulados fijan la cuantía. -/
theorem el_sustitutorio_no_se_recurre_aparte :
    elActoSustitutorioAdmiteRecursoIndependiente = false ∧ losActosAnuladosDeterminanLaCuantia = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 52.5] Sin expediente en plazo, el tribunal lo reclama y puede continuar con los antecedentes que
conoce y los que aporte el interesado. -/
def elTribunalPuedeContinuarSinElExpediente : Bool := true

/-- [RGRV 52.5] La falta de expediente no paraliza la reclamación. -/
theorem la_falta_de_expediente_no_paraliza :
    elTribunalPuedeContinuarSinElExpediente = true := rfl

/-- [RGRV 53.1] Quién decide la competencia cuando los dos tribunales regionales declinan conocer. -/
inductive QuienDecideLaCompetencia where
  /-- [RGRV 53.1] Decide y envía las actuaciones el Tribunal Económico-administrativo Central. -/
  | elTribunalCentral
  /-- [RGRV 53.1] El tribunal destinatario acepta la competencia. -/
  | elTribunalDestinatario
  deriving Repr, DecidableEq

/-- [RGRV 53.1] Si el tribunal destinatario también declina, decide el Tribunal Central. -/
def quienDecideLaCompetencia (tambienDeclinaElDestinatario : Bool) : QuienDecideLaCompetencia :=
  if tambienDeclinaElDestinatario then .elTribunalCentral else .elTribunalDestinatario

/-- [RGRV 53.1] Días para alegar ante el tribunal destinatario de la reclamación. -/
def diasParaAlegarPorLaIncompetencia : Nat :=
  Tramite.alegacionesPorLaIncompetenciaTerritorial.plazoEnDias

/-- [RGRV 53.1] El conflicto entre dos tribunales regionales lo resuelve el Tribunal Central. -/
theorem el_conflicto_entre_regionales_lo_resuelve_el_central :
    quienDecideLaCompetencia true = .elTribunalCentral := rfl

/-- [RGRV 53.1] Si el destinatario acepta, no hay conflicto que elevar. -/
example : quienDecideLaCompetencia false = .elTribunalDestinatario := by decide

/-- [RGRV 53.1] La remisión por incompetencia da quince días para alegar. -/
example : diasParaAlegarPorLaIncompetencia = 15 := by decide

/-- [RGRV 53.2] El tribunal finalmente competente informa al órgano que dictó el acto impugnado. -/
def seInformaAlOrganoQueDictoElActo : Bool := true

/-- [RGRV 53.2] Quien dictó el acto conoce el tribunal que tramita la reclamación. -/
theorem el_organo_conoce_el_tribunal_competente : seInformaAlOrganoQueDictoElActo = true := rfl

/-- [RGRV 54] Si el escrito de interposición no cumple el art. 2, se subsana con su apartado 2. -/
def seSubsanaElEscritoDeInterposicionConElArt2_2 : Bool := true

/-- [RGRV 54] La subsanación de la reclamación sigue la regla general. -/
theorem la_reclamacion_se_subsana_con_la_regla_general :
    seSubsanaElEscritoDeInterposicionConElArt2_2 = true ∧ diasParaSubsanar = 10 := by
  refine ⟨rfl, by decide⟩

/-- [RGRV 55.1] El tribunal puede pedir que se complete el expediente de oficio o a petición de cualquier
interesado. -/
def sePuedeCompletarElExpedienteDeOficioOAInstancia : Bool := true

/-- [RGRV 55.1] Completar el expediente no exige petición de parte. -/
theorem el_expediente_se_completa_tambien_de_oficio :
    sePuedeCompletarElExpedienteDeOficioOAInstancia = true := rfl

/-- [RGRV 55.2] Número de veces que el interesado puede pedir que se complete el expediente. -/
def numeroDeSolicitudesDeCompletitud : Nat := 1

/-- [RGRV 55.2] La petición de completar el expediente suspende el trámite de alegaciones. -/
def laPeticionSuspendeElPlazoDeAlegaciones : Bool := true

/-- [RGRV 55.3] Denegada la petición, el plazo de alegaciones se reanuda por el tiempo que quedaba. -/
def laDenegacionReanudaElPlazoPorElTiempoQueQuedaba : Bool := true

/-- [RGRV 55.4] Aceptada la petición, recibidos los antecedentes se concede un nuevo plazo de
alegaciones. -/
def laAceptacionConcedeNuevoPlazoDeAlegaciones : Bool := true

/-- [RGRV 55.5] El periodo entre la suspensión del trámite y su reanudación es interrupción justificada a
los efectos del art. 104.2 de la Ley 58/2003. -/
def elPeriodoEsInterrupcionJustificada : Bool := true

/-- [RGRV 55.6] Estas reglas no se aplican a las reclamaciones contra actuaciones u omisiones de los
particulares. -/
def seAplicaALasActuacionesDeParticulares : Bool := false

/-- [RGRV 55.2] Completar el expediente se pide una sola vez. -/
example : numeroDeSolicitudesDeCompletitud = 1 := by decide

/-- [RGRV 55.2] [RGRV 55.5] La petición suspende el plazo y ese tiempo es interrupción justificada. -/
theorem la_peticion_suspende_y_justifica :
    laPeticionSuspendeElPlazoDeAlegaciones = true ∧ elPeriodoEsInterrupcionJustificada = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 55.6] El trámite de completitud no rige frente a los particulares. -/
theorem el_tramite_no_rige_frente_a_los_particulares :
    seAplicaALasActuacionesDeParticulares = false := rfl

/-- [RGRV 56] Mes para que se persone la persona o entidad cuya actuación u omisión es objeto de la
reclamación. -/
def mesesParaPersonarseElParticular : Nat := 1

/-- [RGRV 56] La personación tardía del particular no perjudica al reclamante ni reabre trámites. -/
def laPersonacionTardiaPerjudicaAlReclamante : Bool := false

/-- [RGRV 56] El particular se persona en un mes. -/
example : mesesParaPersonarseElParticular = 1 := by decide

/-- [RGRV 56] Personarse tarde no reabre lo ya concluido. -/
theorem la_personacion_tardia_no_reabre_tramites :
    laPersonacionTardiaPerjudicaAlReclamante = false := rfl

/-- [RGRV 57.3] Días para alegar tras las pruebas o informes practicados de oficio. -/
def diasParaAlegarTrasLasPruebasDeOficio : Nat := Tramite.alegacionesTrasLasPruebasDeOficio.plazoEnDias

/-- [RGRV 57.3] Tope en meses de los periodos no incluidos en el cómputo del plazo para resolver por
esperar informes de otros órganos. -/
def mesesMaximosNoComputadosPorInformesAjenos : Nat := 2

/-- [RGRV 57.1] El tribunal puede denegar pruebas referidas a hechos irrelevantes para las pretensiones. -/
def sePuedenDenegarLasPruebasIrrelevantes : Bool := true

/-- [RGRV 57.1] Las resoluciones sobre pruebas son meros actos de trámite. -/
def laResolucionSobrePruebasEsActoDeTramite : Bool := true

/-- [RGRV 57.3] La espera de informes ajenos no descuenta más de dos meses. -/
example : mesesMaximosNoComputadosPorInformesAjenos = 2 := by decide

/-- [RGRV 57.3] Tras las pruebas de oficio hay diez días para alegar. -/
example : diasParaAlegarTrasLasPruebasDeOficio = 10 := by decide

/-- [RGRV 57.1] La denegación de pruebas no se recurre aparte: es acto de trámite. -/
theorem la_denegacion_de_pruebas_es_acto_de_tramite :
    laResolucionSobrePruebasEsActoDeTramite = true ∧ sePuedenDenegarLasPruebasIrrelevantes = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 58] Días para plantear las cuestiones incidentales desde que se tiene constancia del hecho que
las motiva. -/
def diasParaPlantearIncidentes : Nat := Tramite.cuestionesIncidentales.plazoEnDias

/-- [RGRV 58] Los incidentes se plantean en quince días. -/
example : diasParaPlantearIncidentes = 15 := by decide

/-- [RGRV 58 bis.1] Días para alegar sobre la oportunidad de plantear la cuestión prejudicial. -/
def diasParaAlegarSobreLaCuestionPrejudicial : Nat :=
  Tramite.alegacionesSobreLaCuestionPrejudicial.plazoEnDias

/-- [RGRV 58 bis.1] Días para alegar sobre la reformulación o el desistimiento de la cuestión prejudicial
ya planteada. -/
def diasParaAlegacionesComplementarias : Nat :=
  Tramite.alegacionesComplementariasDeLaCuestionPrejudicial.plazoEnDias

/-- [RGRV 58 bis.2] Planteada la cuestión prejudicial, se suspende el procedimiento
económico-administrativo y se notifica al reclamante y al órgano autor del acto. -/
def laCuestionPrejudicialSuspendeElProcedimiento : Bool := true

/-- [RGRV 58 bis.2] Días de alegaciones antes de acordar la suspensión de otros procedimientos
económico-administrativos que dependen de la misma cuestión prejudicial. -/
def diasParaAlegarAntesDeSuspenderOtrosProcedimientos : Nat := 15

/-- [RGRV 58 bis.2] La suspensión de otros procedimientos se acuerda previo trámite de quince días. -/
example : diasParaAlegarAntesDeSuspenderOtrosProcedimientos = 15 := by decide

/-- [RGRV 58 bis.2] ¿Se suspende otro procedimiento económico-administrativo por la cuestión prejudicial?
Sólo puede acordarse la suspensión previo trámite de alegaciones y respecto de los procedimientos que
necesitan conocer su resultado. -/
def seSuspendeElOtroProcedimiento (seAcuerdaLaSuspension necesitaConocerLaCuestion : Bool) : Bool :=
  seAcuerdaLaSuspension && necesitaConocerLaCuestion

/-- [RGRV 58 bis.2] El otro procedimiento que no depende de la cuestión no se suspende. -/
theorem el_otro_procedimiento_ajeno_no_se_suspende :
    seSuspendeElOtroProcedimiento true false = false := rfl

/-- [RGRV 58 bis.2] La suspensión es facultativa: sin acuerdo no hay suspensión aunque el otro
procedimiento dependa de la cuestión. -/
theorem la_suspension_de_los_otros_procedimientos_es_facultativa :
    seSuspendeElOtroProcedimiento false true = false := rfl

/-- [RGRV 58 bis.2] Acordada y dependiente la cuestión, se suspende, previo trámite de alegaciones. -/
theorem el_otro_procedimiento_dependiente_se_suspende :
    seSuspendeElOtroProcedimiento true true = true ∧
      diasParaAlegarAntesDeSuspenderOtrosProcedimientos =
        Tramite.alegacionesSobreLaCuestionPrejudicial.plazoEnDias := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 58 bis.3] La resolución de la cuestión prejudicial se entiende recibida con la publicación en el
Diario Oficial de la Unión Europea de la versión en castellano de la sentencia. -/
def seEntiendeRecibidaConLaPublicacionEnElDoe : Bool := true

/-- [RGRV 58 bis.1] La cuestión prejudicial da quince días para alegar sobre su oportunidad. -/
example : diasParaAlegarSobreLaCuestionPrejudicial = 15 := by decide

/-- [RGRV 58 bis.1] Las alegaciones complementarias dan diez días. -/
example : diasParaAlegacionesComplementarias = 10 := by decide

/-- [RGRV 58 bis.1] Las dos fases de la cuestión prejudicial tienen plazos distintos. -/
theorem las_dos_fases_de_la_cuestion_prejudicial :
    diasParaAlegacionesComplementarias < diasParaAlegarSobreLaCuestionPrejudicial := by
  decide

/-- [RGRV 59] Días para alegar sobre las cuestiones no planteadas que el órgano quiera examinar: los
mismos diez días del art. 26.2. -/
theorem el_art_59_reitera_el_plazo_del_art_26 :
    diasParaAlegarSobreCuestionesNoPlanteadas = 10 := by decide

/-- [RGRV 60.1] La competencia para resolver el recurso de anulación corresponde al órgano del tribunal que
dictó el acuerdo o resolución recurrida. -/
def elRecursoDeAnulacionLoResuelveElMismoOrgano : Bool := true

/-- [RGRV 60.2] Momento desde el que se cuenta el plazo de la alzada cuando se resuelve el recurso de
anulación. -/
inductive InicioDelPlazoDeLaAlzada where
  /-- [RGRV 60.2] Desde la notificación de la resolución del recurso de anulación. -/
  | desdeLaNotificacionDelAnulacion
  /-- [RGRV 60.2] Desde la notificación de la resolución de la reclamación, si no hay anulación. -/
  | desdeLaNotificacionDeLaReclamacion
  deriving Repr, DecidableEq

/-- [RGRV 60.2] Resuelto el recurso de anulación, el plazo de la alzada se cuenta desde su notificación. -/
def inicioDelPlazoDeLaAlzada (hayResolucionDelAnulacion : Bool) : InicioDelPlazoDeLaAlzada :=
  if hayResolucionDelAnulacion then .desdeLaNotificacionDelAnulacion
  else .desdeLaNotificacionDeLaReclamacion

/-- [RGRV 60.3] El recurso de anulación extemporáneo no causa efecto alguno sobre el plazo de la
alzada. -/
def elAnulacionExtemporaneoAfectaALaAlzada : Bool := false

/-- [RGRV 60.4] La resolución del anulación sólo se impugna en el mismo recurso que proceda contra la
resolución de la reclamación, salvo que se dicte fuera de plazo. -/
def laResolucionDelAnulacionSeImpugnaDeFormaIndependiente (dictadaFueraDePlazo : Bool) : Bool :=
  dictadaFueraDePlazo

/-- [RGRV 60.2] Resuelto el anulación, la alzada se cuenta desde su notificación. -/
theorem la_alzada_se_cuenta_desde_la_notificacion_del_anulacion :
    inicioDelPlazoDeLaAlzada true = .desdeLaNotificacionDelAnulacion := rfl

/-- [RGRV 60.3] Interponer el anulación fuera de plazo no alarga el plazo de la alzada. -/
theorem el_anulacion_extemporaneo_no_alarga_la_alzada :
    elAnulacionExtemporaneoAfectaALaAlzada = false := rfl

/-- [RGRV 60.4] Dictada fuera de plazo, la resolución del anulación se impugna de forma independiente. -/
theorem el_anulacion_fuera_de_plazo_se_impugna_aparte :
    laResolucionDelAnulacionSeImpugnaDeFormaIndependiente true = true := rfl

/-- [RGRV 60.4] Dictada en plazo, la resolución del anulación se impugna en el mismo recurso que la de
la reclamación. -/
theorem el_anulacion_en_plazo_no_se_impugna_aparte :
    laResolucionDelAnulacionSeImpugnaDeFormaIndependiente false = false := rfl

/-! #### Recursos en vía económico-administrativa (arts. 61 a 63) -/

/-- [RGRV 61.1] Mes para que el tribunal que dictó la resolución la remita con los expedientes al Tribunal
Económico-administrativo Central. -/
def mesesParaRemitirLaAlzadaAlCentral : Nat := 1

/-- [RGRV 61.1] Mes para que el legitimado no personado formule alegaciones ante el tribunal. -/
def mesesParaAlegarElNoPersonado : Nat := 1

/-- [RGRV 61.1] Mes para el traslado al reclamante en primera instancia y a los demás personados. -/
def mesesParaElTrasladoAlReclamante : Nat := 1

/-- [RGRV 61.4] Meses para interponer el recurso extraordinario para la unificación de doctrina. -/
def mesesParaLaUnificacionDeDoctrina : Nat := 3

/-- [RGRV 61.1] La alzada se remite al Tribunal Central en un mes. -/
example : mesesParaRemitirLaAlzadaAlCentral = 1 := by decide

/-- [RGRV 61.1] El no personado y el traslado al reclamante tienen cada uno un mes. -/
theorem los_dos_traslados_de_la_alzada_duran_un_mes :
    mesesParaAlegarElNoPersonado = mesesParaElTrasladoAlReclamante := rfl

/-- [RGRV 61.4] La unificación de doctrina triplica el plazo de la alzada. -/
theorem la_unificacion_de_doctrina_triplica_el_plazo_de_la_alzada :
    mesesParaLaUnificacionDeDoctrina = 3 * mesesParaRemitirLaAlzadaAlCentral := by
  decide

/-- [RGRV 61.2] La solicitud de suspensión que acompaña a la alzada de los órganos se acompaña de un
informe sobre los indicios de que el cobro se frustraría. -/
def laAlzadaDeLosOrganosPideSuspensionConInformeDeIndicios : Bool := true

/-- [RGRV 61.2] La alzada de los órganos puede suspender la resolución impugnada. -/
theorem la_alzada_de_los_organos_puede_suspender :
    laAlzadaDeLosOrganosPideSuspensionConInformeDeIndicios = true := rfl

/-- [RGRV 61.3] El recurso extraordinario de alzada para la unificación de criterio se rige por el
apartado 1. -/
def laUnificacionDeCriterioSeRigePorElApartado1 : Bool := true

/-- [RGRV 61.3] La unificación de criterio comparte la tramitación de la alzada. -/
theorem la_unificacion_de_criterio_comparte_tramitacion :
    laUnificacionDeCriterioSeRigePorElApartado1 = true ∧ mesesParaRemitirLaAlzadaAlCentral = 1 := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 62] El recurso extraordinario de revisión se rige por el procedimiento en única o primera
instancia en lo no previsto por el art. 244 de la Ley 58/2003. -/
def elRecursoExtraordinarioDeRevisionSigueLaPrimeraInstancia : Bool := true

/-- [RGRV 62] La revisión extraordinaria no tiene procedimiento propio. -/
theorem la_revision_extraordinaria_no_tiene_procedimiento_propio :
    elRecursoExtraordinarioDeRevisionSigueLaPrimeraInstancia = true := rfl

/-- [RGRV 63] Centros directivos legitimados para interponer los recursos en materias de su competencia. -/
inductive CentroDirectivoLegitimado where
  /-- [RGRV 63] El Director General del Tesoro y Política Financiera. -/
  | delTesoroYPoliticaFinanciera
  /-- [RGRV 63] El Director General de Costes de Personal y Pensiones Públicas. -/
  | deCostesDePersonalYPensionesPublicas
  /-- [RGRV 63] El Director del Departamento de Recaudación de la Agencia Estatal de Administración
  Tributaria. -/
  | deRecaudacionDeLaAgencia
  deriving Repr, DecidableEq

/-- [RGRV 63] Los tres centros directivos legitimados. -/
def centrosDirectivosLegitimados : List CentroDirectivoLegitimado :=
  [.delTesoroYPoliticaFinanciera, .deCostesDePersonalYPensionesPublicas, .deRecaudacionDeLaAgencia]

/-- [RGRV 63] Son tres los centros directivos legitimados. -/
theorem hay_tres_centros_directivos_legitimados : centrosDirectivosLegitimados.length = 3 := rfl

/-- [RGRV 63] El Director del Departamento de Recaudación está legitimado. -/
theorem recaudacion_esta_legitimada :
    CentroDirectivoLegitimado.deRecaudacionDeLaAgencia ∈ centrosDirectivosLegitimados := by decide

/-! #### Procedimiento abreviado (arts. 64 y 65) -/

/-- [RGRV 64] ¿Se tramita por el procedimiento abreviado? Cuando la cuantía sea inferior a 6.000 euros, o a
72.000 si se trata de reclamaciones contra bases o valoraciones. La cuantía indeterminada no es inferior a
ningún umbral y va al procedimiento general. -/
def seTramitaPorElProcedimientoAbreviado (c : Cuantia) (esBaseOValoracion : Bool) : Bool :=
  if c.indeterminada then false else entraEnElAbreviado c.importe esBaseOValoracion

/-- [RGRV 64] Una reclamación de 5.999 € va al procedimiento abreviado. -/
example : seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 5999)) false = true := by decide

/-- [RGRV 64] Una reclamación de 6.000 € exactos va al procedimiento general. -/
example : seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 6000)) false = false := by decide

/-- [RGRV 64] Una base de 71.999 € va al abreviado y una de 72.000 €, no. -/
example : seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 71999)) true = true ∧
    seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 72000)) true = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRV 64] Las reclamaciones de cuantía indeterminada van al procedimiento general. -/
theorem las_reclamaciones_indeterminadas_van_al_procedimiento_general (b : Bool) :
    seTramitaPorElProcedimientoAbreviado cuantiaIndeterminada b = false := by
  unfold seTramitaPorElProcedimientoAbreviado cuantiaIndeterminada
  simp

/-- [RGRV 36] [RGRV 64] Ninguna reclamación que se tramite por el abreviado admite recurso de alzada
ordinario: los umbrales son excluyentes. -/
theorem el_abreviado_no_admite_alzada_ordinaria (c : Cuantia) (b : Bool) :
    seTramitaPorElProcedimientoAbreviado c b = true → cabeAlzadaOrdinaria c b = false := by
  unfold seTramitaPorElProcedimientoAbreviado cabeAlzadaOrdinaria entraEnElAbreviado
    umbralDelAbreviado umbralDeLaAlzada
  cases b <;> by_cases h : c.indeterminada = true
  · simp [h]
  · simp [h]
    intro hlt
    exact Nat.le_trans (Nat.le_of_lt hlt) (by decide)
  · simp [h]
  · simp [h]
    intro hlt
    exact Nat.le_trans (Nat.le_of_lt hlt) (by decide)

/-- [RGRV 36] [RGRV 64] El umbral de la alzada es veinticinco veces el del abreviado, tanto para las
liquidaciones como para las bases y valoraciones. -/
theorem la_alzada_empieza_donde_acaba_el_abreviado (b : Bool) :
    umbralDeLaAlzada b = 25 * umbralDelAbreviado b := by
  cases b <;> decide

/-- [RGRV 64] La cuantía de 3.000 € entra en el abreviado y no llega a la alzada por ninguna de las dos
vías. -/
theorem tres_mil_euros_van_al_abreviado :
    seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 3000)) false = true ∧
      cabeAlzadaOrdinaria (cuantiaDe (euros 3000)) false = false := by
  refine ⟨by decide, by decide⟩

/-- [RGRV 65.1] El escrito del procedimiento abreviado que no cumple el art. 246.1.a) de la Ley 58/2003 se
subsana con el art. 2.2. -/
def seSubsanaElEscritoDelAbreviado : Bool := true

/-- [RGRV 65.2] En las cuestiones no reguladas se aplica lo establecido para el procedimiento general. -/
def seAplicaElProcedimientoGeneralEnLoSNoPrevisto : Bool := true

/-- [RGRV 65.2] El presidente o el secretario pueden dictar los acuerdos de los arts. 236.6, 238.2 y 239.4
de la Ley 58/2003 aunque no sean el órgano competente. -/
def elPresidenteYElSecretarioPuedenDictarLosAcuerdos (noSonElOrganoCompetente : Bool) : Bool :=
  noSonElOrganoCompetente

/-- [RGRV 65.2] Si el presidente o el secretario son el órgano competente del abreviado, dictan el
acuerdo por su propia competencia y no por esta habilitación. -/
theorem el_organo_competente_dicta_sus_propios_acuerdos :
    elPresidenteYElSecretarioPuedenDictarLosAcuerdos false = false := rfl

/-- [RGRV 65.1] [RGRV 65.2] El abreviado se completa con la regla general de subsanación y con el
procedimiento general. -/
theorem el_abreviado_se_completa_con_el_general :
    seSubsanaElEscritoDelAbreviado = true ∧
      seAplicaElProcedimientoGeneralEnLoSNoPrevisto = true ∧
        elPresidenteYElSecretarioPuedenDictarLosAcuerdos true = true := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## Título V — ejecución de resoluciones (arts. 66 a 79) -/

/-- [RGRV 66.1] ¿Se ejecuta el acto resolutorio en sus propios términos? Salvo que se hubiera acordado la
suspensión y esta se mantuviera en otras instancias. -/
def seEjecutaEnSusPropiosTerminos (seMantieneLaSuspension : Bool) : Bool := !seMantieneLaSuspension

/-- [RGRV 66.1] La interposición de la alzada por órganos de la Administración no impide la ejecución. -/
def laAlzadaDeLosOrganosImpideLaEjecucion : Bool := false

/-- [RGRV 66.1] Sin suspensión vigente, la resolución se ejecuta. -/
theorem sin_suspension_vigente_se_ejecuta : seEjecutaEnSusPropiosTerminos false = true := rfl

/-- [RGRV 66.1] Con la suspensión mantenida, no se ejecuta. -/
theorem con_suspension_mantenida_no_se_ejecuta : seEjecutaEnSusPropiosTerminos true = false := rfl

/-- [RGRV 66.1] La alzada de los órganos no suspende por sí sola la ejecución. -/
theorem la_alzada_de_los_organos_no_impide_ejecutar :
    laAlzadaDeLosOrganosImpideLaEjecucion = false := rfl

/-- [RGRV 66.2] Mes para notificar los actos resultantes de la ejecución desde que la resolución entra en
el registro del órgano competente para ejecutarla. -/
def mesesParaNotificarLosActosDeEjecucion : Nat := 1

/-- [RGRV 66.2] Mes para regularizar de oficio o a instancia de parte la obligación conexa. -/
def mesesParaRegularizarLaObligacionConexa : Nat := 1

/-- [RGRV 66.2] Los actos de ejecución no forman parte del procedimiento en que se originó el acto
impugnado. -/
def losActosDeEjecucionFormanParteDelProcedimientoDeOrigen : Bool := false

/-- [RGRV 66.2] Los dos plazos de un mes de la ejecución. -/
theorem la_ejecucion_tiene_dos_plazos_de_un_mes :
    mesesParaNotificarLosActosDeEjecucion = mesesParaRegularizarLaObligacionConexa := rfl

/-- [RGRV 66.2] La ejecución abre un procedimiento distinto del de origen. -/
theorem la_ejecucion_es_un_procedimiento_distinto :
    losActosDeEjecucionFormanParteDelProcedimientoDeOrigen = false := rfl

/-- [RGRV 66.3] Anulado total o parcialmente el acto, se conservan los actos y trámites no afectados por
la causa de anulación. -/
def seConservanLosActosNoAfectados : Bool := true

/-- [RGRV 66.3] Anuladas las liquidaciones, se exigen intereses de demora sobre la nueva liquidación. -/
def seExigenInteresesSobreLaNuevaLiquidacion : Bool := true

/-- [RGRV 66.3] Si la resolución parcialmente estimatoria deja inalterada la cuota, la cantidad a ingresar
o la sanción, se ejecuta reformando parcialmente el acto impugnado. -/
def seRectificaParcialmenteElActo (dejaInalteradaLaCuota : Bool) : Bool := dejaInalteradaLaCuota

/-- [RGRV 66.3] Cuando el importe del acto recurrido se ingresó total o parcialmente, procede la
compensación del art. 73.1 de la Ley 58/2003. -/
def procedeLaCompensacionDelArt73_1 (seIngresoTotalOParcialmente : Bool) : Bool :=
  seIngresoTotalOParcialmente

/-- [RGRV 66.3] La anulación parcial conserva lo no afectado. -/
theorem la_anulacion_parcial_conserva_lo_no_afectado :
    seConservanLosActosNoAfectados = true ∧ seExigenInteresesSobreLaNuevaLiquidacion = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 66.3] Con la cuota inalterada se rectifica el acto en lugar de sustituirlo. -/
theorem con_la_cuota_inalterada_se_rectifica_el_acto :
    seRectificaParcialmenteElActo true = true ∧ seRectificaParcialmenteElActo false = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 66.3] Sin ingreso previo del acto no hay cantidad que compensar. -/
theorem sin_ingreso_previo_no_hay_compensacion :
    procedeLaCompensacionDelArt73_1 false = false := rfl

/-- [RGRV 66.4] ¿Ordena la resolución la retroacción de las actuaciones? Cuando hay vicio de forma y no se
estima procedente resolver sobre el fondo. -/
def seOrdenaLaRetroaccion (hayVicioDeForma noSeResuelveElFondo : Bool) : Bool :=
  hayVicioDeForma && noSeResuelveElFondo

/-- [RGRV 66.4] Con vicio de forma y sin resolver el fondo se retrotraen las actuaciones. -/
theorem con_vicio_de_forma_sin_fondo_hay_retroaccion :
    seOrdenaLaRetroaccion true true = true := rfl

/-- [RGRV 66.4] Resuelto el fondo, no hay retroacción. -/
theorem resuelto_el_fondo_no_hay_retroaccion : seOrdenaLaRetroaccion true false = false := rfl

/-- [RGRV 66.4] [RGRV 66.5] Anulados los actos, se devuelven las garantías o las cantidades indebidamente
ingresadas con los intereses de demora. -/
def seDevuelvenGarantiasYCantidadesConIntereses : Bool := true

/-- [RGRV 66.5] Estimado totalmente el recurso sin necesidad de nuevo acto, se anulan todos los actos que
traigan causa del anulado. -/
def laEstimacionTotalAnulaLosActosDerivados (estimacionTotalSinNuevoActo : Bool) : Bool :=
  estimacionTotalSinNuevoActo

/-- [RGRV 66.5] La estimación total sin nuevo acto anula lo que trae causa del acto anulado. -/
theorem la_estimacion_total_anula_lo_derivado :
    laEstimacionTotalAnulaLosActosDerivados true = true := rfl

/-- [RGRV 66.5] La estimación parcial, que exige nuevo acto, no anula por sí sola lo derivado. -/
theorem la_estimacion_parcial_no_anula_lo_derivado :
    laEstimacionTotalAnulaLosActosDerivados false = false := rfl

/-- [RGRV 66.6] Efecto de la notificación de la resolución que confirma el acto impugnado. -/
inductive ConsecuenciaDeLaConfirmacion where
  /-- [RGRV 66.6] Se abre el plazo de ingreso del art. 62.2 de la Ley 58/2003. -/
  | seAbreElPlazoDeIngresoDel62_2
  /-- [RGRV 66.6] Continúa el procedimiento de apremio ya iniciado. -/
  | continuaElApremio
  /-- [RGRV 66.6] Se inicia el procedimiento de apremio. -/
  | iniciaElApremio
  deriving Repr, DecidableEq

/-- [RGRV 66.6] Confirmado el acto: en periodo voluntario se abre el plazo del art. 62.2; en ejecutivo,
continúa el apremio si la providencia se notificó antes de la suspensión y se inicia si no. -/
def consecuenciaDeLaConfirmacion (p : SituacionDeLaDeuda)
    (providenciaNotificadaAntesDeLaSuspension : Bool) : ConsecuenciaDeLaConfirmacion :=
  match p with
  | .enPeriodoVoluntario => .seAbreElPlazoDeIngresoDel62_2
  | .enPeriodoEjecutivo =>
    if providenciaNotificadaAntesDeLaSuspension then .continuaElApremio else .iniciaElApremio

/-- [RGRV 66.6] Confirmado el acto suspendido en voluntario, se abre el plazo de ingreso. -/
theorem la_confirmacion_en_voluntario_abre_el_plazo :
    consecuenciaDeLaConfirmacion .enPeriodoVoluntario true = .seAbreElPlazoDeIngresoDel62_2 := rfl

/-- [RGRV 66.6] Con la providencia ya notificada, el apremio continúa. -/
example : consecuenciaDeLaConfirmacion .enPeriodoEjecutivo true = .continuaElApremio := by decide

/-- [RGRV 66.6] Sin providencia notificada antes de la suspensión, el apremio se inicia. -/
example : consecuenciaDeLaConfirmacion .enPeriodoEjecutivo false = .iniciaElApremio := by decide

/-- [RGRV 66.6.a)] Inicio del devengo de intereses durante la suspensión acordada en periodo voluntario: el
día siguiente al vencimiento del plazo de ingreso en periodo voluntario. -/
def inicioDelDevengoEnPeriodoVoluntario (vencimientoDelPlazoVoluntario : Nat) : Nat :=
  vencimientoDelPlazoVoluntario + 1

/-- [RGRV 66.6.b)] Inicio del devengo durante la suspensión acordada en periodo ejecutivo: la fecha en que
surtió efecto la suspensión. -/
def inicioDelDevengoEnPeriodoEjecutivo (efectoDeLaSuspension : Nat) : Nat :=
  efectoDeLaSuspension

/-- [RGRV 66.6.a)] [RGRV 66.6.b)] Días de intereses entre el inicio del devengo y su fin. -/
def diasDeIntereses (inicio fin : Nat) : Nat :=
  fin - inicio

/-- [RGRV 66.6.a)] En voluntario el devengo empieza al día siguiente del vencimiento. -/
theorem el_devengo_en_voluntario_empieza_al_dia_siguiente (v : Nat) :
    inicioDelDevengoEnPeriodoVoluntario v = v + 1 := rfl

/-- [RGRV 66.6.b)] En ejecutivo el devengo empieza el mismo día en que surtió efecto la suspensión. -/
theorem el_devengo_en_ejecutivo_empieza_el_mismo_dia (e : Nat) :
    inicioDelDevengoEnPeriodoEjecutivo e = e := rfl

/-- [RGRV 66.6.a)] En voluntario el vencimiento del plazo no devenga interés: el devengo empieza al día
siguiente, de modo que el día del vencimiento queda fuera. -/
theorem el_devengo_en_voluntario_no_empieza_el_dia_del_vencimiento (v : Nat) :
    inicioDelDevengoEnPeriodoVoluntario v ≠ v := by
  unfold inicioDelDevengoEnPeriodoVoluntario
  exact Nat.succ_ne_self v

/-- [RGRV 66.6.a)] [RGRV 66.6.b)] Si la suspensión surtió efecto antes o el mismo día del vencimiento del
plazo voluntario, el devengo en ejecutivo empieza antes que el de voluntario. -/
theorem el_devengo_en_ejecutivo_empieza_antes (v e : Nat) (h : e ≤ v) :
    inicioDelDevengoEnPeriodoEjecutivo e < inicioDelDevengoEnPeriodoVoluntario v := by
  unfold inicioDelDevengoEnPeriodoEjecutivo inicioDelDevengoEnPeriodoVoluntario
  exact Nat.lt_succ_of_le h

/-- [RGRV 66.6.a)] Del 20 al 30 de un mismo mes hay diez días de intereses. -/
example : diasDeIntereses 20 30 = 10 := by decide

/-- [RGRV 66.7] Comprobada la procedencia, el órgano competente devuelve la garantía de oficio, sin
necesidad de solicitud. -/
def laGarantiaSeDevuelveDeOficio : Bool := true

/-- [RGRV 66.7] La devolución de la garantía no exige solicitud del interesado. -/
def laDevolucionDeLaGarantiaExigeSolicitud : Bool := false

/-- [RGRV 66.7] La garantía se devuelve sin petición previa. -/
theorem la_garantia_se_devuelve_sin_solicitud :
    laGarantiaSeDevuelveDeOficio = true ∧ laDevolucionDeLaGarantiaExigeSolicitud = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 66.8] Los acuerdos de los procedimientos especiales de revisión se ejecutan con las mismas
reglas. -/
def losProcedimientosEspecialesSeEjecutanIgual : Bool := true

/-- [RGRV 66.8] La ejecución no distingue entre revisión especial y recurso o reclamación. -/
theorem la_ejecucion_es_comun_a_toda_la_revision :
    losProcedimientosEspecialesSeEjecutanIgual = true ∧ seEjecutaEnSusPropiosTerminos false = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 67.1] ¿Procede la reducción proporcional de la garantía? En la estimación parcial cuya
resolución no pueda ejecutarse conforme al párrafo primero del art. 66.1 —porque la suspensión se
mantiene en otras instancias—, si el interesado lo solicita y siempre que la resolución no sea de las
que el art. 241.3 de la Ley 58/2003 excluye de la reducción. El primer inciso del precepto habla de
«recurso o reclamación» y el segundo sólo de «reclamación»; el modelo no distingue entre recurso y
reclamación a estos efectos. -/
def procedeLaReduccionProporcional (estimacionParcial solicitadaPorElInteresado
    laSuspensionSeMantieneEnOtrasInstancias laResolucionNoEsEjecutableConformeAl241_3 : Bool) : Bool :=
  estimacionParcial && solicitadaPorElInteresado && laSuspensionSeMantieneEnOtrasInstancias &&
    !laResolucionNoEsEjecutableConformeAl241_3

/-- [RGRV 67.1] Días para que el órgano competente cuantifique la obligación subsistente. -/
def diasParaCuantificarLaReduccion : Nat :=
  Tramite.cuantificacionDeLaReduccionDeLaGarantia.plazoEnDias

/-- [RGRV 67.1] La garantía anterior sigue afecta al pago de lo subsistente hasta que se formalice la
nueva. -/
def laGarantiaAnteriorSigueAfectaHastaLaNuevaFormalizacion : Bool := true

/-- [RGRV 67.1] Sin estimación parcial no hay reducción. -/
theorem sin_estimacion_parcial_no_hay_reduccion :
    procedeLaReduccionProporcional false true true false = false := rfl

/-- [RGRV 67.1] Con estimación parcial, la reducción exige solicitud. -/
theorem la_reduccion_exige_solicitud :
    procedeLaReduccionProporcional true false true false = false := rfl

/-- [RGRV 66.1] [RGRV 67.1] Si la resolución se ejecuta en sus propios términos no hay reducción: el
precepto la reserva a los casos en que la suspensión se mantiene en otras instancias. -/
theorem si_la_resolucion_se_ejecuta_no_hay_reduccion :
    procedeLaReduccionProporcional true true false false = false := rfl

/-- [RGRV 67.1] Con estimación parcial, solicitud y resolución no ejecutable, la reducción procede. -/
example : procedeLaReduccionProporcional true true true false = true := by decide

/-- [RGRV 67.1] Si la resolución no puede ejecutarse conforme al art. 241.3 de la Ley 58/2003, no hay
reducción aunque haya estimación parcial, solicitud y suspensión mantenida. -/
theorem la_resolucion_del_241_3_excluye_la_reduccion :
    procedeLaReduccionProporcional true true true true = false := rfl

/-- [RGRV 67.1] La cuantificación de la reducción se hace en quince días. -/
example : diasParaCuantificarLaReduccion = 15 := by decide

/-- [RGRV 67.2] Son competentes para la sustitución de la garantía los órganos que acordaron la
suspensión. -/
def sustituyeLaGarantiaElOrganoQueAcordoLaSuspension : Bool := true

/-- [RGRV 67.2] La reducción no la tramita un órgano distinto del que suspendió. -/
theorem la_reduccion_la_tramita_el_organo_de_la_suspension :
    sustituyeLaGarantiaElOrganoQueAcordoLaSuspension = true := rfl

/-- [RGRV 68] Los órganos que ejecutan las resoluciones económico-administrativas pueden pedir al tribunal
una aclaración. -/
def sePuedePedirAclaracionAlTribunal : Bool := true

/-- [RGRV 68] La aclaración evita ejecutar la resolución en un sentido equivocado. -/
theorem la_aclaracion_cabe_antes_de_ejecutar : sePuedePedirAclaracionAlTribunal = true := rfl

/-- [RGRV 69.1] ¿Se extiende la resolución a otros actos? Cuando son en todo idénticos a los reclamados y
no son firmes en vía administrativa. -/
def seExtiendeLaResolucion (sonIdenticos noSonFirmes : Bool) : Bool :=
  sonIdenticos && noSonFirmes

/-- [RGRV 69.2] Mes para que el interesado presente los documentos de los actos idénticos. -/
def mesesParaPresentarLosActosIdenticos : Nat := 1

/-- [RGRV 69.3] El acuerdo de ejecución relaciona todos los actos a los que la resolución extiende sus
efectos. -/
def elAcuerdoDeEjecucionRelacionaLosActos : Bool := true

/-- [RGRV 69.1] Un acto idéntico ya firme no recibe la extensión. -/
theorem el_acto_firme_no_recibe_la_extension :
    seExtiendeLaResolucion true false = false := rfl

/-- [RGRV 69.1] Un acto idéntico y no firme sí la recibe. -/
example : seExtiendeLaResolucion true true = true := by decide


/-- [RGRV 69.2] Los documentos de los actos idénticos se presentan en un mes. -/
example : mesesParaPresentarLosActosIdenticos = 1 := by decide

/-- [RGRV 70] La ejecución de las resoluciones judiciales se rige por la normativa de la jurisdicción
contencioso-administrativa y, en lo no opuesto, por la sección 1.ª del capítulo. -/
def laEjecucionDeSentenciasSeRigePorLaJurisdiccion : Bool := true

/-- [RGRV 70] En lo que no se oponga, la sección 1.ª se aplica también a las sentencias. -/
def seAplicaLaSeccionPrimeraEnLoSNoOpuesto : Bool := true

/-- [RGRV 70] La resolución judicial no se ejecuta con las solas reglas del reglamento. -/
theorem la_sentencia_se_ejecuta_con_la_ley_de_la_jurisdiccion :
    laEjecucionDeSentenciasSeRigePorLaJurisdiccion = true ∧
      seAplicaLaSeccionPrimeraEnLoSNoOpuesto = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 71.1] La Administración tributaria atiende los requerimientos del art. 110 de la Ley 29/1998, de
13 de julio. -/
def laAdministracionAtiendeLosRequerimientosDel110Ljca : Bool := true

/-- [RGRV 71.2] ¿Son competentes los tribunales económico-administrativos para atender esos requerimientos?
Sólo cuando la sentencia firme anuló el acuerdo o la resolución por defecto en la tramitación del
procedimiento económico-administrativo. -/
def losTribunalesAtiendenLosRequerimientos (seAnuloPorDefectoDeTramitacion : Bool) : Bool :=
  seAnuloPorDefectoDeTramitacion

/-- [RGRV 71.2] Una sentencia que anuló por defecto de tramitación se extiende por el tribunal. -/
theorem la_extension_por_defecto_de_tramitacion_es_del_tribunal :
    losTribunalesAtiendenLosRequerimientos true = true := rfl

/-- [RGRV 71.2] La anulación por otra razón no se extiende por el tribunal. -/
theorem la_anulacion_por_otra_razon_no_es_del_tribunal :
    losTribunalesAtiendenLosRequerimientos false = false := rfl

/-! ## Disposiciones adicionales, transitorias y final -/

/-- [RGRV DA1] Los órganos de las comunidades autónomas, de las Ciudades de Ceuta y Melilla y de las
entidades locales se determinan conforme a su normativa específica. -/
def losOrganosDeLasComunidadesSeRigenPorSuNormativa : Bool := true

/-- [RGRV DA1] El reglamento no fija quién resuelve en las comunidades autónomas. -/
theorem el_reglamento_no_fija_los_organos_autonomicos :
    losOrganosDeLasComunidadesSeRigenPorSuNormativa = true := rfl

/-- [RGRV DA2.1] Las devoluciones de ingresos indebidos de deuda aduanera se rigen por los reglamentos
comunitarios, y este reglamento sólo es supletorio cuando lo permita el ordenamiento jurídico
comunitario. -/
def elReglamentoEsSupletorioEnLaDeudaAduanera (loPermiteElOrdenamientoComunitario : Bool) : Bool :=
  loPermiteElOrdenamientoComunitario

/-- [RGRV DA2.2] Las reglas de devolución de ingresos indebidos se aplican como supletorias a los ingresos
de naturaleza pública distintos de los tributos. -/
def elReglamentoEsSupletorioEnLosIngresosNoTributarios : Bool := true

/-- [RGRV DA2.1] Si el ordenamiento comunitario no lo permite, el reglamento no es supletorio en aduanas. -/
theorem sin_permiso_comunitario_no_hay_supletoriedad_en_aduanas :
    elReglamentoEsSupletorioEnLaDeudaAduanera false = false := rfl

/-- [RGRV DA2] La supletoriedad no hace del reglamento la norma principal: en la deuda aduanera cede ante
el ordenamiento comunitario y en los ingresos no tributarios se aplica como supletoria. -/
theorem el_reglamento_es_supletorio_fuera_de_los_tributos :
    elReglamentoEsSupletorioEnLaDeudaAduanera true = true ∧
      elReglamentoEsSupletorioEnLosIngresosNoTributarios = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV DA3.1] El Ministro de Economía y Hacienda dicta las normas de uso de medios electrónicos,
informáticos y telemáticos en las reclamaciones. -/
def elMinistroDictaLasNormasDeMediosElectronicos : Bool := true

/-- [RGRV DA3.2] ¿Puede sustituirse la remisión de expedientes por la puesta a disposición del expediente
electrónico? Cuando reúna las condiciones exigidas para su admisión. -/
def seSustituyeLaRemisionPorLaPuestaADisposicion (cumpleLasCondiciones : Bool) : Bool :=
  cumpleLasCondiciones

/-- [RGRV DA3.2] En ese caso el reclamante tiene derecho a copia en papel. -/
def elReclamanteTieneDerechoACopiaEnPapel : Bool := true

/-- [RGRV DA3.2] El expediente electrónico sustituye a la remisión y no priva de la copia en papel. -/
theorem el_expediente_electronico_no_priva_de_la_copia :
    seSustituyeLaRemisionPorLaPuestaADisposicion true = true ∧
      elReclamanteTieneDerechoACopiaEnPapel = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV DA3.2] Sin las condiciones de admisión no se sustituye la remisión del expediente. -/
theorem sin_las_condiciones_no_se_sustituye_la_remision :
    seSustituyeLaRemisionPorLaPuestaADisposicion false = false := rfl

/-- [RGRV DT1] Las solicitudes de suspensión presentadas antes de la entrada en vigor se tramitan conforme a
la normativa vigente al presentarse. -/
def seRigePorLaNormativaDelMomentoDeLaPresentacion : Bool := true

/-- [RGRV DT1] La norma aplicable es la del momento de la solicitud. -/
theorem la_suspension_previa_se_rige_por_la_norma_anterior :
    seRigePorLaNormativaDelMomentoDeLaPresentacion = true := rfl

/-- [RGRV DT2] El plazo de tres meses de la unificación de doctrina se cuenta, para las resoluciones
notificadas desde la entrada en vigor de la Ley 58/2003 hasta la entrada en vigor del reglamento, desde
esa entrada en vigor del reglamento. -/
def elPlazoDeLaUnificacionSeCuentaDesdeLaEntradaEnVigor : Bool := true

/-- [RGRV DT2] ¿Alcanza la disposición transitoria a las resoluciones notificadas antes de la entrada en
vigor de la Ley 58/2003? No: el cómputo se abre para las notificadas desde esa entrada en vigor. -/
def laTransitoriaAlcanzaAResolucionesAnterioresALaLey : Bool := false

/-- [RGRV DT2] El plazo no se abre para las resoluciones anteriores a la ley. -/
theorem la_transitoria_no_alcanza_a_las_resoluciones_anteriores :
    laTransitoriaAlcanzaAResolucionesAnterioresALaLey = false := rfl

/-- [RGRV DT2] El plazo sigue siendo el del art. 61.4. -/
theorem la_transitoria_no_cambia_el_plazo :
    elPlazoDeLaUnificacionSeCuentaDesdeLaEntradaEnVigor = true ∧
      mesesParaLaUnificacionDeDoctrina = 3 := by
  refine ⟨rfl, rfl⟩

/-- [RGRV DT3] Hasta el 30 de abril de 2006 el procedimiento abreviado se aplica por debajo de 2.000 euros,
o 24.000 si se trata de bases o valoraciones. -/
def umbralTransitorioDelAbreviado (esBaseOValoracion : Bool) : Centimos :=
  if esBaseOValoracion then euros 24000 else euros 2000

/-- [RGRV DT3] El umbral transitorio de 2006 es un tercio del vigente. -/
theorem el_umbral_transitorio_es_un_tercio_del_vigente (b : Bool) :
    3 * umbralTransitorioDelAbreviado b = umbralDelAbreviado b := by
  cases b <;> decide

/-- [RGRV DT3] En 2006 el abreviado alcanzaba 2.000 euros y hoy alcanza 6.000. -/
example : umbralTransitorioDelAbreviado false = euros 2000 ∧
    umbralDelAbreviado false = euros 6000 := by
  refine ⟨by decide, by decide⟩

/-- [RGRV DF] Se autoriza al Ministro de Economía y Hacienda para dictar las disposiciones de desarrollo y
ejecución del reglamento. -/
def elMinistroPuedeDictarDisposicionesDeDesarrollo : Bool := true

/-- [RGRV DF] La habilitación alcanza al desarrollo y a la ejecución. -/
theorem la_habilitacion_alcanza_al_desarrollo :
    elMinistroPuedeDictarDisposicionesDeDesarrollo = true ∧
      elMinistroDictaLasNormasDeMediosElectronicos = true := by
  refine ⟨rfl, rfl⟩

/-! ## Propuestas para el núcleo -/

/-!
`importeQueDebeCubrirLaGarantia` —y con él el importe del acto más los intereses de la suspensión y los
recargos de la ejecución— es vocabulario común a este reglamento (arts. 25.3 y 41.1) y a la Ley 58/2003
(arts. 26, 27 y 233), y la suma de una lista de importes que aquí se escribe con `List.foldr` repite la
`sumaCentimos` de `LeyEspanola.LGT.ReglamentoRecaudacion`. Convendría moverlos a `LeyEspanola/Nucleo/`
junto a `Centimos`, `PuntosBasicos`, `maxCentimos` y `aplicarPB`, de los que dependen, para que
`LeyEspanola.LGT.ReglamentoRecaudacion` —que ya propone lo mismo para `sumaCentimos` e `interesDemora`—,
`LeyEspanola.LGT.RevisionYReposicion` y este módulo compartan una sola definición. Los umbrales
`umbralDeLaAlzada` y `umbralDelAbreviado`, en cambio, son de este reglamento: la ley fija las mismas
cifras en sus arts. 229 y 245, pero aquí se modelan tal como el reglamento las repite. No he movido nada
porque el encargo de este módulo es sólo su fichero.
-/

end LeyEspanola.LGT.ReglamentoRevision
