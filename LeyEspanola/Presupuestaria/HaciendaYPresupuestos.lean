import LeyEspanola.Presupuestaria.Tipos

/-!
# Ley General Presupuestaria — Títulos I, II y III

Formalización de las reglas comprobables de los Títulos I, II y III de la **Ley 47/2003, de 26 de
noviembre, General Presupuestaria** (`fuentes/es/BOE-A-2003-21614.md`, texto consolidado a
24/12/2022). El texto se ha leído precepto a precepto en esa fuente.

Se formaliza:

Título I — la Hacienda Pública estatal (arts. 1-25)
* el concepto y la clasificación de los derechos, de naturaleza pública (tributos y potestades
  administrativas) o privada ([LGP 5.1], [LGP 5.2]);
* los límites a la disposición de esos derechos: enajenar, gravar y arrendar solo en los casos
  regulados por ley ([LGP 7.1]), exenciones, condonaciones, rebajas y moratorias solo en los casos y
  formas que determinen las leyes ([LGP 7.2]) y transacción o arbitraje solo mediante real decreto
  acordado en Consejo de Ministros, previa audiencia del Consejo de Estado en pleno ([LGP 7.3]);
* la preferencia de la Administración General del Estado sobre los organismos autónomos y la
  imputación a prorrata con las cuotas de la Seguridad Social ([LGP 9.2]);
* el alcance de la responsabilidad solidaria, hasta el valor de los bienes o derechos que se hubieran
  podido embargar o enajenar ([LGP 10.2]);
* la prescripción de los derechos a los **cuatro años**, salvo el plazo que establezcan las leyes
  reguladoras de los distintos recursos ([LGP 15.1]), con interrupción conforme a la Ley General
  Tributaria ([LGP 15.2]);
* la baja en contabilidad de los derechos económicos de baja cuantía ([LGP 16]);
* el interés de demora de las cantidades adeudadas a la Hacienda Pública, que es el interés legal
  fijado por la Ley de Presupuestos para cada ejercicio del período de cálculo ([LGP 17.1],
  [LGP 17.2]), prorrateado por días cuando el período es inferior al año natural;
* la exigibilidad de las obligaciones solo por ejecución presupuestaria, sentencia judicial firme u
  operaciones no presupuestarias legalmente autorizadas ([LGP 21.1]), el pago supeditado al
  cumplimiento o garantía del acreedor ([LGP 21.2]) y el anticipo máximo del **10 %** por operaciones
  preparatorias ([LGP 21.3]);
* la inembargabilidad de los bienes y derechos afectados ([LGP 23.1]) y el plazo de **tres meses**
  para la modificación presupuestaria que un pago judicial exija ([LGP 23.3]);
* el interés de demora a favor del acreedor cuando la Administración no paga dentro de los **tres
  meses** siguientes a la notificación y el acreedor reclama por escrito ([LGP 24]);
* la prescripción de las obligaciones del Estado a los **cuatro años**, salvo lo que establezcan
  leyes especiales ([LGP 25.1]).

Título II — los Presupuestos Generales del Estado (arts. 26-81)
* la anualidad del ejercicio, que coincide con el año natural ([LGP 34.1]), y la imputación de
  obligaciones de ejercicios anteriores, que exige norma con rango de ley fuera de los supuestos
  tasados ([LGP 34.2], [LGP 34.3], [LGP 34.4]);
* la remisión del proyecto a las Cortes antes del día 1 de octubre del año anterior ([LGP 37.1]);
* la **prórroga automática** de los presupuestos iniciales del ejercicio anterior si la ley no se
  aprueba antes del primer día del ejercicio, que no alcanza a los programas o actuaciones que
  terminan en el ejercicio prorrogado ni a las obligaciones que se extinguen en él ([LGP 38.1],
  [LGP 38.2]);
* la especialidad ([LGP 42]) y el carácter limitativo de los créditos ([LGP 46]);
* los **gastos plurianuales**: máximo **cuatro** ejercicios posteriores y porcentajes máximos del
  crédito inicial del **70 %**, **60 %**, **50 %** y **50 %** ([LGP 47.1], [LGP 47.2]), la
  **retención adicional del 10 %** del importe de adjudicación en los contratos de obra plurianual,
  que se aplica al ejercicio de fin del plazo contractual o al siguiente y computa dentro de esos
  porcentajes, y la exención de los porcentajes para la carga financiera de la Deuda y los
  arrendamientos de inmuebles, incluidos los contratos mixtos de arrendamiento y adquisición
  ([LGP 47.2]);
* el **Fondo de Contingencia**: sección dotada con el **2 %** del total de gastos para operaciones no
  financieras, excluidos los destinados a financiar a comunidades autónomas y entidades locales en
  aplicación de sus sistemas de financiación, y solo para necesidades inaplazables de carácter no
  discrecional, en los tres usos tasados y previo acuerdo del Consejo de Ministros ([LGP 50.1],
  [LGP 50.2]), con la exclusión de las modificaciones relativas al pago de la Deuda Pública y de las
  que afectan a los créditos destinados a financiar a comunidades autónomas y entidades locales por
  sus sistemas de financiación, cuya financiación no corre a cargo del Fondo ([LGP 59]);
* las cinco figuras de modificación de los créditos iniciales ([LGP 51]) y las **prohibiciones del
  art. 52**: nada desde operaciones financieras al resto de los créditos, de modo que las
  transferencias entre créditos para operaciones financieras sí caben, ni desde capital a corrientes,
  nada entre secciones distintas salvo la contratación centralizada, nada que minore créditos
  extraordinarios, suplementados o ampliados ni, en la Seguridad Social, créditos ampliables salvo
  para financiar otros ampliables ([LGP 52.1]), con los supuestos exceptuados del apartado 2, y nada
  que cree o aumente subvenciones nominativas, prohibición que rige aunque la transferencia esté
  exceptuada pero que cede si es conforme con la Ley General de Subvenciones o si se trata de
  subvenciones o aportaciones a otros entes del sector público ([LGP 52.3]);
* las generaciones de crédito y sus ingresos tasados ([LGP 53.2]), los créditos extraordinarios y
  suplementos y su financiación ([LGP 55.1], [LGP 55.2], [LGP 55.3]), las incorporaciones de
  remanentes ([LGP 58]) y los anticipos de Tesorería con el límite del **1 %** ([LGP 60.1]);
* las fases del procedimiento de gestión del gasto: aprobación, compromiso, reconocimiento de la
  obligación, ordenación del pago y pago material ([LGP 73.1]), con su orden;
* los pagos indebidos y el reintegro ([LGP 77.1], [LGP 77.2], [LGP 77.4]);
* los anticipos de caja fija y el límite del **7 %** del capítulo de gastos corrientes en bienes y
  servicios, con el 14 % de la Agencia Española de Cooperación Internacional y el 10 % de las
  indemnizaciones por razón del servicio del programa 222A ([LGP 78.3]);
* los pagos a justificar y el plazo de rendición de **tres meses**, ampliable a seis ([LGP 79.4]) y
  la aprobación o reparo de la cuenta en los **dos meses** siguientes ([LGP 79.6]).

Título III — relaciones financieras con otras administraciones (arts. 82-89)
* los principios de legalidad, dotación presupuestaria y anticipos de tesorería ([LGP 85]);
* la autorización del Consejo de Ministros cuando la distribución territorial supera los **doce
  millones de euros** ([LGP 86.2]) y el libramiento por cuartas o doceavas partes ([LGP 86.2]);
* el carácter ampliable de la participación de las entidades locales en tributos del Estado
  ([LGP 87.1], [LGP 89.1]);
* el reintegro de los saldos deudores de las liquidaciones definitivas en un período máximo de
  **tres años** mediante retenciones trimestrales del **25 %** de una entrega mensual ([LGP 88.3]).

Nota sobre el art. 17.2: el texto no añade ningún recargo al interés legal. El recargo del 25 %
sobre el interés legal es el art. 26.6 de la Ley 58/2003, General Tributaria, y el [LGP 17.3] deja
la materia tributaria a sus especialidades, de modo que ese recargo no forma parte de la regla
general de la LGP y no se modela aquí.

Simplificaciones:
* Los plazos se cuentan en la unidad que el texto emplea (años o meses) y no en días: la LGP habla
  de «cuatro años» y de «tres meses», y el cómputo de fecha a fecha corresponde al Código Civil y a
  la Ley General Tributaria, que no se formalizan aquí.
  Caso: un derecho cuyo dies a quo es el 31 de diciembre de 2019 prescribe el 31 de diciembre de
  2023 con el modelo, que cuenta cuatro años sin entrar en si el último día es hábil.
  Fuente: LGP arts. 15.2 y 25.2, que remiten la interrupción al ordenamiento civil y tributario.
* Los importes son céntimos enteros y los porcentajes se aplican truncando al céntimo inferior
  (`aplicarPorcentaje`), como en `Tipos`; los umbrales que la ley deja al Ministro o a la Ley de
  Presupuestos entran como parámetros, nunca como constantes inventadas. En un período inferior al
  año natural la truncación ocurre dos veces: al aplicar el tipo y al prorratear por días.
  Caso: el 70 % de 100 001 céntimos es 70 000 céntimos y no 70 000,7, y 194 días al 3,25 % sobre
  100 000 euros devengan 172 739 céntimos y no 172 739,72.
  Fuente: LGP art. 16 y art. 17.2 (cuantías y tipos que fija otro órgano).
* Los perceptores, créditos y anualidades se modelan como datos finitos: un compromiso plurianual se
  juzga por la lista ordenada de sus anualidades y una transferencia por sus campos.

Interpretaciones:
* [LGP 47.2] «El número de ejercicios a que pueden aplicarse los gastos no será superior a cuatro»
  se lee como cuatro ejercicios **posteriores** al de autorización, no como cuatro contando el
  corriente. Lo resuelve el propio apartado, que enumera los porcentajes «en el ejercicio inmediato
  siguiente», «en el segundo ejercicio» y «en los ejercicios tercero y cuarto»: son cuatro
  anualidades posteriores.
  Caso: un compromiso autorizado en 2025 con anualidades en 2026, 2027, 2028 y 2029 cabe; con una
  quinta anualidad en 2030 no cabe.
  Fuente: LGP art. 47.2, párrafo primero, que cuenta los ejercicios por su posición posterior.
* [LGP 52.1.a] «desde créditos para operaciones financieras al resto de los créditos» se lee como
  prohibición de pasar de operaciones financieras a créditos de otra naturaleza económica: el traspaso
  entre créditos para operaciones financieras no va «al resto de los créditos» y no está prohibido.
  Caso: una transferencia del capítulo 8 al capítulo 8 es válida; la misma transferencia del capítulo
  8 al capítulo 2 está prohibida.
  Fuente: LGP art. 52.1.a (BOE-A-2003-21614), que circunscribe la prohibición a las transferencias
  «al resto de los créditos».

Dudas:
* [LGP 47.2] El párrafo tercero dice «Estas limitaciones», en plural, y el modelo exime solo de los
  porcentajes (`exentoDeLosPorcentajes`), dejando sujeto el máximo de cuatro ejercicios del párrafo
  primero. La duda no cambia el resultado en los compromisos de Deuda y de arrendamiento que caben en
  cuatro anualidades y sí en uno que se extienda a diez.
  Caso: una carga financiera de la Deuda con diez anualidades solo es conforme si se lee que la
  exención alcanza también al número de ejercicios.
  Fuente: LGP art. 47.2, párrafos primero y tercero.

No formalizado:
* [LGP 1] no formalizado: define el objeto de la ley sin regla comprobable.
* [LGP 2] no formalizado: enumera qué entidades forman el sector público estatal; es una lista
  abierta que la ley amplía por remisión y sin consecuencia verificable propia.
* [LGP 3] no formalizado: divide el sector público en administrativo, empresarial y fundacional sin
  fijar una regla de decisión comprobable.
* [LGP 4] no formalizado: remite el régimen jurídico a las normas de desarrollo.
* [LGP 6] no formalizado: atribuye la administración de los derechos a departamentos y organismos y
  remite la garantía de los custodios privados al reglamento.
* [LGP 8] no formalizado: reconoce la legitimación para ejercitar acciones judiciales, sin plazo ni
  condición comprobable.
* [LGP 11] no formalizado: remite el nacimiento y la extinción de los derechos públicos a la Ley
  General Tributaria y al Reglamento General de Recaudación.
* [LGP 12] no formalizado: la fuerza ejecutiva de la providencia de apremio y la suspensión del
  procedimiento de apremio se remiten a la normativa tributaria y a la reglamentación propia.
* [LGP 13] no formalizado: el aplazamiento y fraccionamiento se remite al procedimiento
  reglamentario y las cuantías de garantía al Ministro de Hacienda.
* [LGP 14] no formalizado: la compensación de deudas se remite a los requisitos que se establezcan
  reglamentariamente.
* [LGP 15.3] no formalizado: la baja en cuentas de los derechos declarados prescritos, previo
  expediente, es un mandato contable sin condición comprobable.
* [LGP 15.4] no formalizado: las responsabilidades por la prescripción de créditos se remiten a la
  normativa reguladora de la responsabilidad contable.
* [LGP 17.3] no formalizado: la remisión a las especialidades tributarias deja el tipo fuera de la
  regla general, que es lo que se formaliza.
* [LGP 18] no formalizado: remite la gestión de los derechos de la Seguridad Social a la Ley General
  de la Seguridad Social.
* [LGP 19] no formalizado: la efectividad de los derechos de naturaleza privada se remite al derecho
  privado y los aplazamientos al Ministro de Hacienda; se formaliza la clasificación, no el cauce.
* [LGP 20] no formalizado: enumera las fuentes de las obligaciones (ley, negocios jurídicos y actos
  o hechos) sin una regla de decisión comprobable.
* [LGP 22] no formalizado: remite la extinción de las obligaciones al Código Civil y al resto del
  ordenamiento.
* [LGP 23.2] no formalizado: atribuye el cumplimiento de las resoluciones judiciales al órgano
  competente por razón de la materia, sin condición comprobable.
* [LGP 25.3] no formalizado: la baja en cuentas de las obligaciones prescritas es un mandato
  contable, igual que el del art. 15.3.
* [LGP 26] no formalizado: los principios de programación presupuestaria se remiten a la Ley
  Orgánica 2/2012 y no llevan umbral propio.
* [LGP 27] no formalizado: los principios de gestión (presupuesto limitativo, no afectación de
  recursos, importe íntegro) son criterios de actuación sin umbral ni plazo; la parte que sí es
  comprobable es la especialidad del art. 42 y el carácter limitativo del art. 46.
* [LGP 28] no formalizado: los escenarios plurianuales se remiten al objetivo de estabilidad de la
  Ley Orgánica 2/2012 y a la elaboración del Ministerio de Hacienda.
* [LGP 29] no formalizado: los programas plurianuales ministeriales son un mandato de contenido sin
  plazo ni cuantía.
* [LGP 30] no formalizado: los programas plurianuales de los centros gestores, igual que el art. 29.
* [LGP 31] no formalizado: la asignación presupuestaria y los objetivos se remiten a la Ley de
  Presupuestos de cada ejercicio.
* [LGP 32] no formalizado: define los Presupuestos Generales del Estado sin regla de decisión.
* [LGP 33] no formalizado: enumera el contenido y el alcance subjetivo del presupuesto; los estados
  de ingresos y gastos que exige no dan un predicado comprobable propio.
* [LGP 35] no formalizado: define crédito y programa presupuestario sin consecuencias verificables.
* [LGP 36] no formalizado: el procedimiento de elaboración se remite a la orden del Ministro de
  Hacienda; el plazo de remisión a las Cortes, que es lo comprobable, está en el art. 37.1.
* [LGP 37.2] no formalizado: enumera los documentos que acompañan al proyecto, sin condición
  comprobable.
* [LGP 38.3] no formalizado: la adaptación de la estructura orgánica del presupuesto prorrogado no
  fija cuantía ni plazo propio.
* [LGP 38.4] no formalizado: remite los criterios de aplicación al Consejo de Ministros.
* [LGP 39] no formalizado: remite la estructura presupuestaria al Ministerio de Hacienda.
* [LGP 40] no formalizado: describe la estructura de los estados de gastos sin umbral comprobable.
* [LGP 41] no formalizado: describe la estructura de los estados de ingresos, igual que el art. 40.
* [LGP 43] no formalizado: fija el nivel de especificación de los créditos sin un límite de gasto
  que comprobar; el nivel de especificación no cambia ningún resultado del modelo.
* [LGP 44] no formalizado: fija el nivel de especificación de los organismos autónomos y de la
  Seguridad Social, igual que el art. 43.
* [LGP 45] no formalizado: autoriza al Ministro de Hacienda a declarar no disponibles
  transferencias y a requerir disponibilidades líquidas, sin cuantía ni umbral propio.
* [LGP 47.3] no formalizado: autoriza al Gobierno a modificar los porcentajes en casos
  especialmente justificados, lo que deja excepcionada la regla del apartado 2.
* [LGP 47.4] no formalizado: la contabilización separada de los compromisos es un mandato contable.
* [LGP 47.5] no formalizado: remite a la Ley 38/2003 el régimen de las subvenciones con cargo a
  ejercicios futuros.
* [LGP 47.6] no formalizado: regula la tramitación anticipada de la contratación, cuyos efectos se
  someten a los mismos límites del apartado 2.
* [LGP 47 bis] no formalizado: la reprogramación y resolución de compromisos plurianuales se ordena
  por el procedimiento de las correspondientes normas, sin plazo propio.
* [LGP 48] no formalizado: el pago aplazado de inmuebles por más de seis millones de euros y el
  abono total de obras se remiten a las limitaciones porcentuales del art. 47, que es lo que se
  formaliza.
* [LGP 49] no formalizado: la anulación de pleno derecho de los créditos no afectados al fin del
  ejercicio se modela como presupuesto de las incorporaciones del art. 58.
* [LGP 50.2] no formalizado: el informe trimestral a las Cortes sobre la utilización del Fondo es un
  deber de información, sin umbral ni plazo comprobable en el modelo.
* [LGP 53.5] no formalizado: permite generar crédito con ingresos del último trimestre del ejercicio
  anterior, excepción que no cambia la validez de una generación en el propio ejercicio.
* [LGP 54] no formalizado: la condición de ampliable se remite a la relación taxativa del estado de
  gastos; el efecto, que el crédito se incrementa hasta el importe de las obligaciones, no es
  comprobable sin la Ley de Presupuestos.
* [LGP 56] no formalizado: los créditos extraordinarios de los organismos autónomos se financian con
  remanente de tesorería o mayores ingresos, cuantías que fija su presupuesto.
* [LGP 57] no formalizado: los créditos extraordinarios de la Seguridad Social se remiten a su
  remanente y a la competencia del Gobierno.
* [LGP 59] no formalizado en parte: queda fuera la modificación que no reduce la capacidad de
  financiación del Estado en el ejercicio, computada en la forma del art. 27 de la Ley Orgánica
  2/2012, para la que el modelo no tiene datos. La exclusión de las modificaciones relativas al pago
  de la Deuda Pública y de las que financian a comunidades autónomas y entidades locales por sus
  sistemas de financiación sí se formaliza, en `AplicacionDelFondo.exceptuadaPorElArt59`.
* [LGP 61] no formalizado: atribuye al Gobierno la competencia de modificar créditos en los casos
  que enumera, sin umbral ni plazo propio.
* [LGP 62] no formalizado: atribuye al Ministro de Hacienda las competencias de modificación, igual
  que el art. 61.
* [LGP 63] no formalizado: atribuye a los ministros las competencias de modificación, igual que el
  art. 62.
* [LGP 64] no formalizado: el presupuesto de las entidades públicas empresariales, sociedades
  mercantiles y fundaciones se remite a sus normas y a la Ley de Presupuestos.
* [LGP 65] no formalizado: el programa de actuación plurianual se remite al contenido que se
  determine reglamentariamente.
* [LGP 66] no formalizado: la tramitación de los presupuestos de esas entidades es un procedimiento
  interno sin plazo propio.
* [LGP 67] no formalizado: las modificaciones presupuestarias de esas entidades se remiten a su
  régimen específico.
* [LGP 68] no formalizado: los contratos-programa se remiten a la Ley de Presupuestos y a la Ley de
  Contratos del Sector Público.
* [LGP 69] no formalizado: los principios de funcionamiento de la gestión económico-financiera son
  criterios de actuación sin umbral.
* [LGP 70] no formalizado: el sistema de objetivos es un mandato de gestión sin plazo ni cuantía.
* [LGP 71] no formalizado: el balance de resultados y el informe de gestión se remiten al desarrollo
  reglamentario.
* [LGP 72] no formalizado: la evaluación de políticas de gasto no fija consecuencia comprobable.
* [LGP 74] no formalizado: distribuye las competencias de gestión entre ministros, presidentes de
  organismos autónomos y directores de la Seguridad Social; el umbral de doce millones para los
  convenios no cambia el régimen del gasto, solo quién lo autoriza.
* [LGP 75] no formalizado: atribuye la ordenación de pagos a la Dirección General del Tesoro y
  regula los pagos a través de intermediarios, sin condición comprobable.
* [LGP 76] no formalizado: el embargo de derechos de cobro frente a la Administración se contrae a
  la comunicación a la Dirección General del Tesoro y a los requisitos del acto de embargo.
* [LGP 77.3] no formalizado: remite los reintegros distintos de los pagos indebidos a los
  procedimientos de revisión de oficio de la Ley 30/1992.
* [LGP 78.1] no formalizado: las normas de los anticipos de caja fija se remiten al informe de la
  Intervención Delegada y al desarrollo reglamentario; el límite del apartado 3 es lo comprobable.
* [LGP 78.2] no formalizado: los fondos de maniobra de la Seguridad Social se remiten al Director
  General de la Tesorería General.
* [LGP 78.4] no formalizado: el límite del 3 % de los fondos de maniobra, elevable al 7 %, se cita
  sin formalizar por separado; se formaliza el de los anticipos de caja fija del apartado 3.
* [LGP 78.5] no formalizado: la justificación de la aplicación y situación de los fondos se remite
  al reglamento.
* [LGP 79.1] no formalizado: el carácter excepcional de los pagos a justificar se remite a la
  imposibilidad de aportar la documentación justificativa.
* [LGP 79.2] no formalizado: los pagos a justificar en localidad sin dependencia del ministerio se
  remiten a la autorización y designación del órgano competente.
* [LGP 79.3] no formalizado: el calendario de actuaciones y el reintegro de lo no invertido son
  obligaciones de forma; lo que tiene plazo es la rendición del apartado 4.
* [LGP 79.5] no formalizado: la responsabilidad por la custodia y el uso de los fondos se remite al
  título VII de la ley.
* [LGP 80] no formalizado: las fases de gestión del presupuesto de ingresos, reconocimiento y
  extinción del derecho, no llevan plazo ni umbral propio.
* [LGP 81] no formalizado: la devolución de ingresos indebidos integra el interés legal del dinero
  fijado en la Ley de Presupuestos, que es un parámetro, no una constante de la LGP.
* [LGP 82] no formalizado: las operaciones de tesorería con la Unión Europea se remiten a la
  autorización del Ministro de Economía y a la normativa de los fondos.
* [LGP 83] no formalizado: el reflejo de la cofinanciación europea en el presupuesto de gastos es un
  mandato de contenido sin umbral.
* [LGP 84] no formalizado: el reintegro de ayudas europeas se remite a la Ley General de Subvenciones
  y a la normativa comunitaria.
* [LGP 86.1] no formalizado: la distribución territorial por normas o convenios incorpora criterios
  objetivos que fija la Conferencia Sectorial, no la ley.
* [LGP 86.3] no formalizado: la periodicidad del FEADER se remite a la de los anticipos de tesorería
  del art. 82.
* [LGP 87.2] no formalizado: la cuantía y periodicidad de las entregas a cuenta las fija cada Ley de
  Presupuestos.
* [LGP 88.1] no formalizado: la efectividad íntegra de los saldos acreedores no tiene umbral ni
  plazo propio que formalizar.
* [LGP 88.2] no formalizado: la compensación de los saldos deudores con las entregas a cuenta
  siguientes no fija cuantía; la del apartado 3 sí y se modela.
* [LGP 89.2] no formalizado: la solicitud de la entidad y la justificación del beneficio fiscal se
  remiten al procedimiento que determine el Ministerio de Hacienda.
-/

namespace LeyEspanola.Presupuestaria.HaciendaYPresupuestos

open LeyEspanola.Presupuestaria

/-! ## Aritmética de apoyo -/

/-- Un porcentaje de como mucho el 100 % nunca supera el importe sobre el que se aplica. -/
theorem porcentaje_no_supera_el_importe (importe : Centimos) (p : Porcentaje) (h : p ≤ 100) :
    aplicarPorcentaje importe p ≤ importe := by
  unfold aplicarPorcentaje
  have h1 : importe * p ≤ importe * 100 := Nat.mul_le_mul_left importe h
  have h2 : importe * 100 / 100 = importe := by
    rw [Nat.mul_comm importe 100]
    exact Nat.mul_div_right importe (by decide)
  calc importe * p / 100 ≤ importe * 100 / 100 := Nat.div_le_div_right h1
    _ = importe := h2

/-- Dividir un producto por uno de sus factores nunca crece. -/
theorem producto_dividido_por_un_factor (n k : Centimos) : n * k / k ≤ n := by
  rcases Nat.eq_zero_or_pos k with hk | hk
  · rw [hk, Nat.mul_zero, Nat.div_zero]
    exact Nat.zero_le n
  · rw [Nat.mul_comm]
    exact Nat.le_of_eq (Nat.mul_div_right n hk)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LGP 24] El interés de demora del acreedor se devenga «desde que el acreedor, una vez
  transcurrido dicho plazo, reclame por escrito el cumplimiento de la obligación». `false` = desde
  la reclamación escrita (lectura adoptada por defecto); `true` = desde el vencimiento de los tres
  meses, con independencia de la fecha de la reclamación.
  Caso: la Administración reconoce la obligación el 10 de enero y no paga; el acreedor reclama por
  escrito el 1 de septiembre. Con `false` el interés corre desde el 1 de septiembre; con `true`,
  desde el 11 de abril.
  Fuente: LGP art. 24 (BOE-A-2003-21614), que sitúa el devengo en la reclamación escrita y no en el
  mero transcurso del plazo. -/
  interesDesdeElVencimientoDeLosTresMeses : Bool := false

/-! ## Título I. La Hacienda Pública estatal

### Concepto y clasificación de los derechos (art. 5)
-/

/-- Titular de un derecho de contenido económico a efectos del art. 5.1. -/
inductive Titular where
  /-- La Administración General del Estado. -/
  | administracionGeneralDelEstado
  /-- Un organismo autónomo. -/
  | organismoAutonomo
  /-- Cualquier otra entidad del sector público estatal. -/
  | otraEntidadDelSectorPublico
  deriving DecidableEq, Repr

/-- [LGP 5.1] La Hacienda Pública estatal está constituida por los derechos y obligaciones de
contenido económico cuya titularidad corresponde a la Administración General del Estado y a sus
organismos autónomos. -/
def IntegraLaHacienda : Titular → Prop
  | .administracionGeneralDelEstado => True
  | .organismoAutonomo => True
  | .otraEntidadDelSectorPublico => False

instance : DecidablePred IntegraLaHacienda := fun t => by
  cases t <;> simp only [IntegraLaHacienda] <;> infer_instance

example : IntegraLaHacienda .administracionGeneralDelEstado := by decide
example : IntegraLaHacienda .organismoAutonomo := by decide
/-- Un derecho de una sociedad mercantil estatal no integra la Hacienda Pública estatal
([LGP 5.1]). -/
example : ¬ IntegraLaHacienda .otraEntidadDelSectorPublico := by decide

/-- [LGP 5.2] Los derechos de la Hacienda Pública estatal se clasifican en de naturaleza pública y
de naturaleza privada. -/
inductive Naturaleza where
  /-- Tributos y demás derechos que derivan del ejercicio de potestades administrativas. -/
  | publica
  /-- Los demás. -/
  | privada
  deriving DecidableEq, Repr

/-- Un derecho de contenido económico de la Hacienda Pública estatal, con lo que el art. 5.2 mira
para clasificarlo. -/
structure Derecho where
  titular : Titular
  /-- Es un tributo. -/
  tributo : Bool := false
  /-- Deriva del ejercicio de potestades administrativas. -/
  potestadAdministrativa : Bool := false
  deriving Repr

/-- [LGP 5.2] Son derechos de naturaleza pública los tributos y los demás derechos de contenido
económico que deriven del ejercicio de potestades administrativas; los restantes son de naturaleza
privada. -/
def Derecho.naturaleza (d : Derecho) : Naturaleza :=
  if d.tributo || d.potestadAdministrativa then .publica else .privada

/-- Un tributo es un derecho de naturaleza pública ([LGP 5.2]). -/
example : ({ titular := .administracionGeneralDelEstado, tributo := true } : Derecho).naturaleza =
    .publica := by decide

/-- Una prestación patrimonial que deriva de una potestad administrativa también es de naturaleza
pública ([LGP 5.2]). -/
example : ({ titular := .organismoAutonomo, potestadAdministrativa := true } : Derecho).naturaleza =
    .publica := by decide

/-- El producto de un inmueble patrimonial que no deriva de una potestad administrativa es un
derecho de naturaleza privada ([LGP 5.2]). -/
example : ({ titular := .administracionGeneralDelEstado } : Derecho).naturaleza = .privada := by
  decide

/-- [LGP 5.2] La naturaleza pública exige tributo o potestad administrativa: no se alcanza por otra
vía. -/
theorem naturaleza_publica_exige_tributo_o_potestad (d : Derecho)
    (h : d.naturaleza = .publica) : d.tributo = true ∨ d.potestadAdministrativa = true := by
  have hor : (d.tributo || d.potestadAdministrativa) = true := by
    cases hb : (d.tributo || d.potestadAdministrativa) with
    | true => rfl
    | false =>
        unfold Derecho.naturaleza at h
        rw [hb] at h
        exact absurd h (by decide)
  exact (Bool.or_eq_true d.tributo d.potestadAdministrativa).mp hor

/-- [LGP 5.2] Sin tributo ni potestad administrativa el derecho es de naturaleza privada. -/
theorem naturaleza_privada_sin_potestad (d : Derecho) (h : d.tributo = false)
    (h2 : d.potestadAdministrativa = false) : d.naturaleza = .privada := by
  unfold Derecho.naturaleza
  rw [h, h2]
  exact ite_eq_right (by decide)

/-! ### Límites a la disposición de los derechos (art. 7)
-/

/-- [LGP 7] Actos sobre los derechos económicos de la Hacienda Pública estatal sujetos a límite. -/
inductive ActoDispositivo where
  /-- [LGP 7.1] Enajenar. -/
  | enajenar
  /-- [LGP 7.1] Gravar. -/
  | gravar
  /-- [LGP 7.1] Arrendar. -/
  | arrendar
  /-- [LGP 7.2] Conceder una exención. -/
  | exencion
  /-- [LGP 7.2] Conceder una condonación. -/
  | condonacion
  /-- [LGP 7.2] Conceder una rebaja. -/
  | rebaja
  /-- [LGP 7.2] Conceder una moratoria. -/
  | moratoria
  /-- [LGP 7.3] Transigir, judicial o extrajudicialmente. -/
  | transigir
  /-- [LGP 7.3] Someter a arbitraje las contiendas sobre los derechos. -/
  | arbitraje
  deriving DecidableEq, Repr

/-- Habilitación con la que se realiza un acto del art. 7. -/
inductive Habilitacion where
  /-- Ninguna: el acto está prohibido. -/
  | ninguna
  /-- Un caso regulado por las leyes ([LGP 7.1], [LGP 7.2]). -/
  | ley
  /-- [LGP 7.3] Real decreto acordado en Consejo de Ministros, previa audiencia del Consejo de
  Estado en pleno. -/
  | realDecretoEnConsejoDeMinistros
  deriving DecidableEq, Repr

/-- [LGP 7.1] [LGP 7.2] Enajenar, gravar, arrendar y conceder exenciones, condonaciones, rebajas o
moratorias exige ley habilitante. -/
def exigeLey : ActoDispositivo → Bool
  | .transigir | .arbitraje => false
  | _ => true

/-- [LGP 7.3] Transigir y someter a arbitraje exige real decreto acordado en Consejo de Ministros,
previa audiencia del Consejo de Estado en pleno. -/
def exigeRealDecreto : ActoDispositivo → Bool
  | .transigir | .arbitraje => true
  | _ => false

/-- [LGP 7] El acto es permisible con la habilitación dada. -/
def ActoDispositivo.permisible (a : ActoDispositivo) (h : Habilitacion) : Bool :=
  if exigeRealDecreto a then h == .realDecretoEnConsejoDeMinistros else h == .ley

example : ActoDispositivo.enajenar.permisible .ley = true := by decide
example : ActoDispositivo.moratoria.permisible .ley = true := by decide
example : ActoDispositivo.transigir.permisible .realDecretoEnConsejoDeMinistros = true := by decide
/-- Enajenar un derecho sin ley habilitante está prohibido ([LGP 7.1]). -/
example : ActoDispositivo.enajenar.permisible .ninguna = false := by decide
/-- Transigir sobre derechos de la Hacienda Pública estatal exige real decreto en Consejo de
Ministros: una ley no basta, porque el art. 7.3 impone esa forma ([LGP 7.3]). -/
example : ActoDispositivo.transigir.permisible .ley = false := by decide
/-- Someter a arbitraje tampoco se cubre con una ley ([LGP 7.3]). -/
example : ActoDispositivo.arbitraje.permisible .ley = false := by decide
/-- Una exención no se concede por real decreto sin ley habilitante ([LGP 7.2]). -/
example : ActoDispositivo.exencion.permisible .realDecretoEnConsejoDeMinistros = false := by decide

/-- [LGP 7.1] [LGP 7.2] Con ley solo pasan los actos que la exigen, y no la transacción ni el
arbitraje, que el apartado 3 reserva al real decreto en Consejo de Ministros. -/
theorem con_ley_solo_pasan_los_actos_que_la_exigen (a : ActoDispositivo) :
    a.permisible .ley = exigeLey a := by
  cases a <;> rfl

/-- [LGP 7.3] La transacción solo es posible mediante real decreto acordado en Consejo de
Ministros. -/
theorem transigir_exige_real_decreto (h : Habilitacion)
    (hp : ActoDispositivo.transigir.permisible h = true) : h = .realDecretoEnConsejoDeMinistros := by
  cases h with
  | ninguna => exact absurd hp (by decide)
  | ley => exact absurd hp (by decide)
  | realDecretoEnConsejoDeMinistros => rfl

/-! ### Concurrencia de créditos y prorrata (art. 9.2)
-/

/-- [LGP 9.2] Cuando los organismos autónomos concurren con la Administración General del Estado,
esta última tiene preferencia para el cobro de los créditos. -/
def prefiereAlOrganismoAutonomo : Titular → Titular → Prop
  | .administracionGeneralDelEstado, .organismoAutonomo => True
  | _, _ => False

instance : DecidableRel prefiereAlOrganismoAutonomo := fun a b => by
  cases a <;> cases b <;> simp only [prefiereAlOrganismoAutonomo] <;> infer_instance

example : prefiereAlOrganismoAutonomo .administracionGeneralDelEstado .organismoAutonomo := by
  decide
/-- La preferencia del art. 9.2 no funciona al revés. -/
example : ¬ prefiereAlOrganismoAutonomo .organismoAutonomo .administracionGeneralDelEstado := by
  decide

/-- [LGP 9.2] Cuando concurren créditos a favor de la Administración General del Estado con
créditos por cuotas de la Seguridad Social y conceptos de recaudación conjunta, se imputan a
prorrata de su respectivo importe. -/
def imputacionAGE (importeAGE importeSeguridadSocial recaudado : Centimos) : Centimos :=
  recaudado * importeAGE / (importeAGE + importeSeguridadSocial)

/-- Con un solo acreedor, la prorrata atribuye todo lo recaudado a su crédito ([LGP 9.2]). -/
theorem prorrata_con_un_solo_acreedor (importe recaudado : Centimos) (h : 0 < importe) :
    imputacionAGE importe 0 recaudado = recaudado := by
  unfold imputacionAGE
  rw [Nat.add_zero, Nat.mul_comm]
  exact Nat.mul_div_right recaudado h

/-- [LGP 9.2] La imputación a prorrata nunca entrega a la Administración General del Estado más de
lo recaudado. -/
theorem prorrata_no_excede_lo_recaudado (importeAGE importeSeguridadSocial recaudado : Centimos) :
    imputacionAGE importeAGE importeSeguridadSocial recaudado ≤ recaudado := by
  unfold imputacionAGE
  have h : recaudado * importeAGE ≤ recaudado * (importeAGE + importeSeguridadSocial) :=
    Nat.mul_le_mul_left recaudado (Nat.le_add_right importeAGE importeSeguridadSocial)
  exact Nat.le_trans (Nat.div_le_div_right h)
    (producto_dividido_por_un_factor recaudado (importeAGE + importeSeguridadSocial))

/-! ### Alcance de la responsabilidad solidaria (art. 10.2)
-/

/-- [LGP 10.2] Los responsables solidarios responden del pago de los derechos de naturaleza pública
pendientes hasta el importe del valor de los bienes o derechos que se hubieran podido embargar o
enajenar. -/
def responsabilidadSolidaria (deuda valorEmbargable : Centimos) : Centimos :=
  min deuda valorEmbargable

/-- La responsabilidad solidaria no excede la deuda ([LGP 10.2]). -/
theorem responsabilidad_no_excede_la_deuda (deuda valor : Centimos) :
    responsabilidadSolidaria deuda valor ≤ deuda :=
  Nat.min_le_left deuda valor

/-- La responsabilidad solidaria no excede el valor de los bienes embargables ([LGP 10.2]). -/
theorem responsabilidad_no_excede_el_valor (deuda valor : Centimos) :
    responsabilidadSolidaria deuda valor ≤ valor :=
  Nat.min_le_right deuda valor

example : responsabilidadSolidaria (euros 5000) (euros 3000) = euros 3000 := by decide
example : responsabilidadSolidaria (euros 5000) (euros 8000) = euros 5000 := by decide

/-! ### Prescripción de los derechos (art. 15)
-/

/-- [LGP 15.1] Plazo de prescripción de los derechos de la Hacienda Pública estatal: cuatro años. -/
def anyosDePrescripcionDeDerechos : Nat := 4

/-- [LGP 15.1] Los dos supuestos de prescripción de los derechos. -/
inductive SupuestoDePrescripcion where
  /-- [LGP 15.1.a] Derecho a reconocer o liquidar créditos a su favor, contado desde el día en que
  el derecho pudo ejercitarse. -/
  | reconocerOLiquidar
  /-- [LGP 15.1.b] Derecho al cobro de los créditos reconocidos o liquidados, contado desde su
  notificación o, si esta no fuera preceptiva, desde su vencimiento. -/
  | cobroDeCreditoReconocido
  deriving DecidableEq, Repr

/-- Cómputo de la prescripción de un derecho de la Hacienda Pública estatal. -/
structure PrescripcionDeDerecho where
  supuesto : SupuestoDePrescripcion
  /-- Años transcurridos desde el dies a quo; [LGP 15.2] la interrupción conforme a la Ley General
  Tributaria reinicia el cómputo, de modo que se cuenta desde el acto interruptivo. -/
  anyosDesdeElDiesAQuo : Nat
  /-- [LGP 15.1] Plazo que para ese recurso fija la ley que lo regula, ya que el precepto empieza
  «salvo lo establecido por las leyes reguladoras de los distintos recursos». `none` = rige el plazo
  general de cuatro años. -/
  plazoDeLeyEspecial : Option Nat := none
  deriving Repr

/-- [LGP 15.1] Plazo de prescripción que rige para el derecho: el que fije la ley reguladora del
recurso o, si no la hay, los cuatro años del precepto. -/
def PrescripcionDeDerecho.plazo (p : PrescripcionDeDerecho) : Nat :=
  p.plazoDeLeyEspecial.getD anyosDePrescripcionDeDerechos

/-- [LGP 15.1] El derecho de la Hacienda Pública estatal prescribe cuando transcurre su plazo: los
cuatro años generales o el que fije la ley especial del recurso. -/
def PrescripcionDeDerecho.haPrescrito (p : PrescripcionDeDerecho) : Prop :=
  p.plazo ≤ p.anyosDesdeElDiesAQuo

instance (p : PrescripcionDeDerecho) : Decidable p.haPrescrito := by
  unfold PrescripcionDeDerecho.haPrescrito
  infer_instance

/-- Derecho de un recurso cuya ley reguladora fija la prescripción en dos años. -/
def derechoConPlazoDeDosAnios : PrescripcionDeDerecho :=
  { supuesto := .reconocerOLiquidar, anyosDesdeElDiesAQuo := 2, plazoDeLeyEspecial := some 2 }

example : ({ supuesto := .reconocerOLiquidar, anyosDesdeElDiesAQuo := 4 } :
  PrescripcionDeDerecho).haPrescrito := by decide
example : ({ supuesto := .cobroDeCreditoReconocido, anyosDesdeElDiesAQuo := 7 } :
  PrescripcionDeDerecho).haPrescrito := by decide
/-- A los tres años el derecho todavía no ha prescrito ([LGP 15.1]). -/
example : ¬ ({ supuesto := .reconocerOLiquidar, anyosDesdeElDiesAQuo := 3 } :
  PrescripcionDeDerecho).haPrescrito := by decide
example : ¬ ({ supuesto := .cobroDeCreditoReconocido, anyosDesdeElDiesAQuo := 0 } :
  PrescripcionDeDerecho).haPrescrito := by decide
/-- Un recurso cuya ley reguladora fija dos años prescribe a los dos, no a los cuatro ([LGP 15.1]).
-/
example : derechoConPlazoDeDosAnios.haPrescrito := by decide
/-- El mismo derecho a los dos años, sin ley especial, todavía no ha prescrito ([LGP 15.1]). -/
example : ¬ ({ supuesto := .reconocerOLiquidar, anyosDesdeElDiesAQuo := 2 } :
  PrescripcionDeDerecho).haPrescrito := by decide

/-- [LGP 15.1] Sin ley especial que regule el recurso rige el plazo general de cuatro años. -/
theorem sin_ley_especial_rige_el_plazo_general (p : PrescripcionDeDerecho)
    (h : p.plazoDeLeyEspecial = none) : p.plazo = anyosDePrescripcionDeDerechos := by
  unfold PrescripcionDeDerecho.plazo
  rw [h]
  rfl

/-- [LGP 15.1] La ley reguladora de cada recurso desplaza al plazo general: con un plazo de `n` años
el derecho prescribe a los `n`. -/
theorem la_ley_especial_del_recurso_fija_el_plazo (p : PrescripcionDeDerecho) (n : Nat)
    (h : p.plazoDeLeyEspecial = some n) : p.haPrescrito ↔ n ≤ p.anyosDesdeElDiesAQuo := by
  unfold PrescripcionDeDerecho.haPrescrito PrescripcionDeDerecho.plazo
  rw [h]
  exact Iff.rfl

/-- [LGP 15.1] Sin ley especial, ningún derecho de la Hacienda Pública estatal prescribe antes de los
cuatro años. -/
theorem no_prescribe_antes_de_cuatro (p : PrescripcionDeDerecho)
    (hn : p.plazoDeLeyEspecial = none) (h : p.anyosDesdeElDiesAQuo ≤ 3) : ¬ p.haPrescrito := by
  show ¬ (p.plazo ≤ p.anyosDesdeElDiesAQuo)
  unfold PrescripcionDeDerecho.plazo
  rw [hn]
  show ¬ (anyosDePrescripcionDeDerechos ≤ p.anyosDesdeElDiesAQuo)
  unfold anyosDePrescripcionDeDerechos
  exact Nat.not_le_of_gt (Nat.lt_of_le_of_lt h (by decide))

/-- [LGP 15.1] El plazo no distingue los dos supuestos: reconocer o liquidar y cobrar el crédito ya
reconocido prescriben igual. -/
theorem el_plazo_no_distingue_supuestos (n : Nat) :
    ({ supuesto := .reconocerOLiquidar, anyosDesdeElDiesAQuo := n } :
      PrescripcionDeDerecho).haPrescrito ↔
      ({ supuesto := .cobroDeCreditoReconocido, anyosDesdeElDiesAQuo := n } :
        PrescripcionDeDerecho).haPrescrito :=
  Iff.rfl

/-! ### Derechos económicos de baja cuantía (art. 16)
-/

/-- [LGP 16] El Ministro de Hacienda puede disponer la no liquidación o la anulación y baja en
contabilidad de las liquidaciones de las que resulten deudas inferiores a la cuantía que fije como
insuficiente para la cobertura del coste que su exacción y recaudación representen. -/
structure LiquidacionDeBajaCuantia where
  /-- Importe de la deuda liquidada. -/
  importe : Centimos
  /-- Cuantía que el Ministro de Hacienda fija como insuficiente. -/
  cuantiaFijadaPorElMinistro : Centimos
  deriving Repr

/-- [LGP 16] Solo cabe la baja si la deuda queda por debajo de la cuantía fijada. -/
def LiquidacionDeBajaCuantia.puedeDarseDeBaja (l : LiquidacionDeBajaCuantia) : Prop :=
  l.importe < l.cuantiaFijadaPorElMinistro

instance (l : LiquidacionDeBajaCuantia) : Decidable l.puedeDarseDeBaja :=
  inferInstanceAs (Decidable (_ < _))

example : ({ importe := euros 10, cuantiaFijadaPorElMinistro := euros 20 } :
  LiquidacionDeBajaCuantia).puedeDarseDeBaja := by decide
/-- Una deuda de 30 euros no se da de baja con un umbral de 20 ([LGP 16]). -/
example : ¬ ({ importe := euros 30, cuantiaFijadaPorElMinistro := euros 20 } :
  LiquidacionDeBajaCuantia).puedeDarseDeBaja := by decide
example : ¬ ({ importe := euros 20, cuantiaFijadaPorElMinistro := euros 20 } :
  LiquidacionDeBajaCuantia).puedeDarseDeBaja := by decide

/-- [LGP 16] La baja exige que la deuda sea estrictamente inferior al umbral: la igualdad no basta. -/
theorem baja_cuantia_exige_importe_estrictamente_menor (l : LiquidacionDeBajaCuantia)
    (h : l.cuantiaFijadaPorElMinistro ≤ l.importe) : ¬ l.puedeDarseDeBaja :=
  Nat.not_lt_of_ge h

/-! ### Interés de demora de las cantidades adeudadas (art. 17)
-/

/-- [LGP 17.2] El interés de demora resulta de aplicar, para cada año o período de los que integren
el período de cálculo, el interés legal fijado en la Ley de Presupuestos para dichos ejercicios. El
tipo entra como parámetro: la LGP no lo fija. El apartado 2 no añade recargo alguno; el 25 % sobre
el interés legal es el art. 26.6 de la Ley 58/2003, General Tributaria, materia que el [LGP 17.3]
deja a sus especialidades. Aquí el período de cálculo son años enteros; los períodos inferiores al
año natural se modelan con `PeriodoDeCalculo`. -/
def interesDeDemora (importe : Centimos) (tiposLegales : List PuntosBasicos) : Centimos :=
  tiposLegales.foldl (fun acumulado tipo => acumulado + aplicarPuntosBasicos importe tipo) 0

/-- [LGP 17.2] Uno de los años o períodos que integran el período de cálculo del interés de demora:
el interés legal que la Ley de Presupuestos fija para esos ejercicios y los días que el período
aporta al cálculo. El apartado 2 habla de «cada año o periodo», de modo que un período inferior al
año natural no toma el tipo entero sino la parte proporcional a sus días, y el año sobre el que se
prorratea es el que corresponde al período (365 días, o 366 si es bisiesto). -/
structure PeriodoDeCalculo where
  /-- Interés legal fijado en la Ley de Presupuestos para esos ejercicios, en puntos básicos. -/
  tipo : PuntosBasicos
  /-- Días del período que entran en el cálculo. -/
  dias : Nat
  /-- Días del año al que pertenece el período: 365, o 366 si es bisiesto. -/
  diasDelAnio : Nat
  deriving DecidableEq, Repr

/-- [LGP 17.2] Lo que devenga un período del cálculo: el interés legal del ejercicio, en proporción a
los días del período sobre los del año. -/
def PeriodoDeCalculo.interes (p : PeriodoDeCalculo) (importe : Centimos) : Centimos :=
  aplicarPuntosBasicos importe p.tipo * p.dias / p.diasDelAnio

/-- Sumar acumulando desde cero y desde un valor previo solo difiere en ese valor. -/
theorem suma_con_acumulador {α : Type} (f : α → Centimos) (a : Centimos) (xs : List α) :
    xs.foldl (fun acumulado x => acumulado + f x) a =
      a + xs.foldl (fun acumulado x => acumulado + f x) 0 := by
  induction xs generalizing a with
  | nil => simp
  | cons x resto ih =>
      simp only [List.foldl_cons]
      rw [ih (a + f x), ih (0 + f x), Nat.zero_add, Nat.add_assoc]

/-- [LGP 17.2] Interés de demora del período de cálculo: lo que devenga cada año o período que lo
integra, sumado. -/
def interesDeDemoraEnPeriodos (importe : Centimos) : List PeriodoDeCalculo → Centimos
  | [] => 0
  | p :: periodos => p.interes importe + interesDeDemoraEnPeriodos importe periodos

/-- [LGP 17.2] Un año entero al interés legal del ejercicio, como período de cálculo. -/
def periodoDeUnAnio (tipo : PuntosBasicos) (diasDelAnio : Nat := 365) : PeriodoDeCalculo :=
  { tipo := tipo, dias := diasDelAnio, diasDelAnio := diasDelAnio }

/-- [LGP 17.2] El período de cálculo se compone período a período. -/
theorem interesDeDemoraEnPeriodos_cons (importe : Centimos) (p : PeriodoDeCalculo)
    (periodos : List PeriodoDeCalculo) :
    interesDeDemoraEnPeriodos importe (p :: periodos) =
      p.interes importe + interesDeDemoraEnPeriodos importe periodos := rfl

/-- [LGP 17.2] El interés de demora de ejercicios sucesivos también se compone año a año. -/
theorem interesDeDemora_cons (importe : Centimos) (tipo : PuntosBasicos)
    (tipos : List PuntosBasicos) :
    interesDeDemora importe (tipo :: tipos) =
      aplicarPuntosBasicos importe tipo + interesDeDemora importe tipos := by
  unfold interesDeDemora
  rw [List.foldl_cons, Nat.zero_add]
  exact suma_con_acumulador (fun t => aplicarPuntosBasicos importe t)
    (aplicarPuntosBasicos importe tipo) tipos

/-- [LGP 17.2] 194 días de un año de 365, al 3,25 % sobre 100 000 euros, devengan 1 727,39 euros. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 194, diasDelAnio := 365 }] = 172739 := by decide

/-- [LGP 17.2] Los mismos 194 días en un año bisiesto, prorrateados sobre 366, devengan menos. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 194, diasDelAnio := 366 }] = 172267 := by decide

/-- [LGP 17.2] Un período de un año entero devenga el interés legal íntegro del ejercicio. -/
example : interesDeDemoraEnPeriodos (euros 1000) [periodoDeUnAnio 1000] = euros 100 := by decide

/-- [LGP 17.2] La prorrata por días nunca da a un período más de lo que devenga el año entero: 194
días al 10 % de 1000 euros devuelven menos que los 100 euros del año. -/
example : interesDeDemoraEnPeriodos (euros 1000) [{ tipo := 1000, dias := 194, diasDelAnio := 365 }] <
    euros 100 := by decide

/-- [LGP 17.2] Un período parcial no devenga más que el interés legal íntegro del año. -/
theorem el_periodo_parcial_no_supera_el_interes_del_anio (p : PeriodoDeCalculo)
    (importe : Centimos) (h : p.dias ≤ p.diasDelAnio) :
    p.interes importe ≤ aplicarPuntosBasicos importe p.tipo := by
  unfold PeriodoDeCalculo.interes
  have hmul : aplicarPuntosBasicos importe p.tipo * p.dias ≤
      aplicarPuntosBasicos importe p.tipo * p.diasDelAnio := Nat.mul_le_mul_left _ h
  calc aplicarPuntosBasicos importe p.tipo * p.dias / p.diasDelAnio
      ≤ aplicarPuntosBasicos importe p.tipo * p.diasDelAnio / p.diasDelAnio :=
        Nat.div_le_div_right hmul
    _ ≤ aplicarPuntosBasicos importe p.tipo :=
        producto_dividido_por_un_factor _ _

/-- [LGP 17.2] Un período de cálculo hecho solo de años enteros devenga lo mismo que el interés
calculado año a año: la prorrata por días no altera el resultado cuando el período es el año. -/
theorem los_anios_enteros_devengan_lo_mismo (importe : Centimos) (tipos : List PuntosBasicos) :
    interesDeDemoraEnPeriodos importe (tipos.map periodoDeUnAnio) = interesDeDemora importe tipos := by
  induction tipos with
  | nil => rfl
  | cons tipo resto ih =>
      rw [List.map_cons, interesDeDemoraEnPeriodos_cons, interesDeDemora_cons, ih]
      congr 1
      unfold periodoDeUnAnio PeriodoDeCalculo.interes
      exact Nat.mul_div_left _ (by decide : 0 < 365)

/-- [LGP 17.1] Las cantidades adeudadas devengan interés de demora desde el día siguiente al de su
vencimiento. -/
def devengaInteresDesdeElVencimiento (diasDesdeElVencimiento : Nat) : Prop :=
  0 < diasDesdeElVencimiento

instance (d : Nat) : Decidable (devengaInteresDesdeElVencimiento d) :=
  inferInstanceAs (Decidable (0 < d))

/-- El día del vencimiento no devenga interés: corre desde el siguiente ([LGP 17.1]). -/
example : ¬ devengaInteresDesdeElVencimiento 0 := by decide
example : devengaInteresDesdeElVencimiento 1 := by decide

/-- Un ejercicio al 10 % sobre 1000 euros devenga 100 euros ([LGP 17.2]). -/
example : interesDeDemora (euros 1000) [1000] = euros 100 := by decide
/-- Dos ejercicios, al 10 % y al 5 %, devengan 150 euros sobre 1000 ([LGP 17.2]). -/
example : interesDeDemora (euros 1000) [1000, 500] = euros 150 := by decide
/-- Un tipo del 0 % no devenga nada ([LGP 17.2]). -/
example : interesDeDemora (euros 1000) [0, 0] = 0 := by decide

/-- [LGP 17.2] Sin ejercicios en el período de cálculo no hay interés. -/
theorem sin_periodo_no_hay_interes (importe : Centimos) : interesDeDemora importe [] = 0 := rfl

/-- [LGP 17.2] El interés se aplica a cada ejercicio del período, de modo que dos ejercicios al mismo
tipo devengan el doble que uno. -/
theorem el_interes_se_aplica_a_cada_ejercicio (importe : Centimos) (tipo : PuntosBasicos) :
    interesDeDemora importe [tipo, tipo] = 2 * interesDeDemora importe [tipo] := by
  unfold interesDeDemora
  simp only [List.foldl_cons, List.foldl_nil, Nat.zero_add]
  exact (Nat.two_mul _).symm

/-- [LGP 17.2] Cuanto mayor es el interés legal de la Ley de Presupuestos, mayor es el interés de
demora sobre la misma cantidad. -/
theorem el_interes_crece_con_el_tipo (importe : Centimos) (tipo tipo' : PuntosBasicos)
    (h : tipo ≤ tipo') : aplicarPuntosBasicos importe tipo ≤ aplicarPuntosBasicos importe tipo' := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-! ### Exigibilidad de las obligaciones (art. 21)
-/

/-- [LGP 21.1] Fuentes de las que puede resultar exigible una obligación de la Hacienda Pública
estatal. -/
inductive FuenteDeExigibilidad where
  /-- La ejecución de los presupuestos, conforme a la ley. -/
  | ejecucionDeLosPresupuestos
  /-- Una sentencia judicial firme. -/
  | sentenciaJudicialFirme
  /-- Operaciones no presupuestarias legalmente autorizadas. -/
  | operacionesNoPresupuestariasAutorizadas
  /-- Ninguna de las anteriores. -/
  | ninguna
  deriving DecidableEq, Repr

/-- [LGP 21.1] Las obligaciones de la Hacienda Pública estatal solo son exigibles cuando resulten de
la ejecución de los presupuestos, de sentencia judicial firme o de operaciones no presupuestarias
legalmente autorizadas. -/
def EsExigible : FuenteDeExigibilidad → Prop
  | .ninguna => False
  | _ => True

instance : DecidablePred EsExigible := fun f => by
  cases f <;> simp only [EsExigible] <;> infer_instance

example : EsExigible .ejecucionDeLosPresupuestos := by decide
example : EsExigible .sentenciaJudicialFirme := by decide
example : EsExigible .operacionesNoPresupuestariasAutorizadas := by decide
/-- Una deuda sin ejecución presupuestaria, sentencia firme ni operación autorizada no es exigible
([LGP 21.1]). -/
example : ¬ EsExigible .ninguna := by decide

/-- Obligación de la Hacienda Pública estatal con causa de prestaciones o servicios (arts. 21.1 y
21.2). -/
structure ObligacionDeLaHacienda where
  fuente : FuenteDeExigibilidad
  /-- [LGP 21.2] La obligación tiene por causa prestaciones o servicios. -/
  causaPrestacionOServicio : Bool := false
  /-- [LGP 21.2] El acreedor ha cumplido o garantizado su correlativa obligación. -/
  cumplidaOGarantizada : Bool := false
  deriving Repr

/-- [LGP 21.1] [LGP 21.2] La obligación es pagadera si es exigible y, teniendo por causa
prestaciones o servicios, el acreedor ha cumplido o garantizado lo suyo. -/
def ObligacionDeLaHacienda.puedePagarse (o : ObligacionDeLaHacienda) : Prop :=
  EsExigible o.fuente ∧ (o.causaPrestacionOServicio = false ∨ o.cumplidaOGarantizada = true)

instance (o : ObligacionDeLaHacienda) : Decidable o.puedePagarse :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Obligación reconocida por sentencia judicial firme, sin causa de prestación ni servicio. -/
def obligacionPorSentencia : ObligacionDeLaHacienda := { fuente := .sentenciaJudicialFirme }

/-- Obligación por prestación de servicios ya cumplida con cargo al presupuesto. -/
def obligacionCumplida : ObligacionDeLaHacienda :=
  { fuente := .ejecucionDeLosPresupuestos, causaPrestacionOServicio := true,
    cumplidaOGarantizada := true }

/-- Obligación por prestación de servicios pendiente de cumplir y sin garantizar. -/
def obligacionSinCumplir : ObligacionDeLaHacienda :=
  { fuente := .ejecucionDeLosPresupuestos, causaPrestacionOServicio := true }

/-- Obligación sin ninguna fuente de exigibilidad, aunque el acreedor haya cumplido. -/
def obligacionSinFuente : ObligacionDeLaHacienda :=
  { fuente := .ninguna, cumplidaOGarantizada := true }

example : obligacionPorSentencia.puedePagarse := by decide
example : obligacionCumplida.puedePagarse := by decide
/-- Con causa de prestación y sin cumplir ni garantizar, no se paga aunque haya crédito
([LGP 21.2]). -/
example : ¬ obligacionSinCumplir.puedePagarse := by decide
/-- Sin fuente de exigibilidad no se paga ni cumpliendo el acreedor ([LGP 21.1]). -/
example : ¬ obligacionSinFuente.puedePagarse := by decide

/-- [LGP 21.2] Si la obligación tiene por causa prestaciones o servicios, no puede efectuarse el pago
si el acreedor no ha cumplido o garantizado su correlativa obligación. -/
theorem no_se_paga_sin_cumplir_ni_garantizar (o : ObligacionDeLaHacienda)
    (hcausa : o.causaPrestacionOServicio = true) (hcumplir : o.cumplidaOGarantizada = false) :
    ¬ o.puedePagarse := by
  intro hp
  rcases hp.2 with h | h
  · rw [hcausa] at h
    exact Bool.noConfusion h
  · rw [hcumplir] at h
    exact Bool.noConfusion h

/-- [LGP 21.1] Sin fuente de exigibilidad la obligación no es pagadera en ningún caso. -/
theorem sin_fuente_no_se_paga (o : ObligacionDeLaHacienda) (h : o.fuente = .ninguna) :
    ¬ o.puedePagarse := by
  intro hp
  unfold ObligacionDeLaHacienda.puedePagarse at hp
  rw [h] at hp
  exact hp.1

/-- [LGP 21.3] Anticipo máximo por las operaciones preparatorias: el 10 % de la cantidad total a
percibir. -/
def anticipoMaximoPorOperacionesPreparatorias (cantidadTotal : Centimos) : Centimos :=
  aplicarPorcentaje cantidadTotal 10

/-- Anticipo librado en virtud de un convenio de colaboración o encomienda de gestión
([LGP 21.3]). -/
structure AnticipoDeConvenio where
  /-- Cantidad total a percibir por el acreedor. -/
  cantidadTotal : Centimos
  /-- Anticipo librado por las operaciones preparatorias. -/
  anticipo : Centimos
  /-- Se ha prestado garantía por los pagos anticipados. -/
  garantia : Bool := false
  /-- El acreedor es una entidad del sector público estatal, supuesto en que no se exige garantía.
  -/
  acreedorDelSectorPublicoEstatal : Bool := false
  deriving Repr

/-- [LGP 21.3] El anticipo es admisible si no supera el 10 % de la cantidad total y, salvo que el
acreedor sea una entidad del sector público estatal, está garantizado. -/
def AnticipoDeConvenio.esAdmisible (a : AnticipoDeConvenio) : Prop :=
  a.anticipo ≤ anticipoMaximoPorOperacionesPreparatorias a.cantidadTotal ∧
    (a.garantia = true ∨ a.acreedorDelSectorPublicoEstatal = true)

instance (a : AnticipoDeConvenio) : Decidable a.esAdmisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Anticipo del 10 % debidamente garantizado. -/
def anticipoGarantizado : AnticipoDeConvenio :=
  { cantidadTotal := euros 100000, anticipo := euros 10000, garantia := true }

/-- Anticipo del 10 % a una entidad del sector público estatal, que no exige garantía. -/
def anticipoAEntidadPublica : AnticipoDeConvenio :=
  { cantidadTotal := euros 100000, anticipo := euros 10000,
    acreedorDelSectorPublicoEstatal := true }

/-- Anticipo del 11 %: supera el límite del art. 21.3 aunque esté garantizado. -/
def anticipoDelOncePorCiento : AnticipoDeConvenio :=
  { cantidadTotal := euros 100000, anticipo := euros 11000, garantia := true }

/-- Anticipo del 10 % sin garantía y a un acreedor que no es entidad del sector público estatal. -/
def anticipoSinGarantia : AnticipoDeConvenio :=
  { cantidadTotal := euros 100000, anticipo := euros 10000 }

example : anticipoGarantizado.esAdmisible := by decide
/-- Una entidad del sector público estatal no necesita garantía ([LGP 21.3]). -/
example : anticipoAEntidadPublica.esAdmisible := by decide
/-- Un anticipo del 11 % no es admisible aunque esté garantizado ([LGP 21.3]). -/
example : ¬ anticipoDelOncePorCiento.esAdmisible := by decide
/-- Sin garantía y sin ser entidad del sector público estatal, un anticipo del 10 % no es admisible
([LGP 21.3]). -/
example : ¬ anticipoSinGarantia.esAdmisible := by decide

/-- [LGP 21.3] El límite del 10 % es un techo: ningún anticipo superior es admisible, tenga la
garantía que tenga. -/
theorem el_anticipo_no_pasa_del_diez_por_ciento (a : AnticipoDeConvenio)
    (h : anticipoMaximoPorOperacionesPreparatorias a.cantidadTotal < a.anticipo) :
    ¬ a.esAdmisible :=
  fun ha => Nat.not_le_of_gt h ha.1

/-- [LGP 21.3] El anticipo máximo nunca supera la cantidad total a percibir. -/
theorem el_anticipo_maximo_cabe_en_la_cantidad_total (total : Centimos) :
    anticipoMaximoPorOperacionesPreparatorias total ≤ total := by
  unfold anticipoMaximoPorOperacionesPreparatorias
  exact porcentaje_no_supera_el_importe total 10 (by decide)

/-! ### Inembargabilidad de los bienes y derechos (art. 23)
-/

/-- [LGP 23.1] Situación de los bienes y derechos patrimoniales a efectos de embargo. -/
inductive SituacionDelBien where
  /-- Materialmente afectado a un servicio público o a una función pública. -/
  | afectadoAServicioOFuncionPublica
  /-- Sus rendimientos o el producto de su enajenación están legalmente afectados a fines
  diversos. -/
  | rendimientosAfectadosAOtrosFines
  /-- Valores o títulos representativos del capital de sociedades estatales que ejecutan políticas
  públicas o prestan servicios de interés económico general. -/
  | valoresDeSociedadesEstatales
  /-- Sin afectación: bien patrimonial libre. -/
  | patrimonioLibre
  deriving DecidableEq, Repr

/-- [LGP 23.1] Ningún tribunal ni autoridad administrativa puede dictar providencia de embargo ni
despachar mandamiento de ejecución contra los bienes y derechos comprendidos en los tres primeros
supuestos. -/
def EsEmbargable : SituacionDelBien → Prop
  | .patrimonioLibre => True
  | _ => False

instance : DecidablePred EsEmbargable := fun s => by
  cases s <;> simp only [EsEmbargable] <;> infer_instance

example : EsEmbargable .patrimonioLibre := by decide
/-- Un inmueble afectado a un servicio público no es embargable ([LGP 23.1]). -/
example : ¬ EsEmbargable .afectadoAServicioOFuncionPublica := by decide
example : ¬ EsEmbargable .rendimientosAfectadosAOtrosFines := by decide
example : ¬ EsEmbargable .valoresDeSociedadesEstatales := by decide

/-- [LGP 23.1] La inembargabilidad alcanza a todo bien afectado, sea cual sea la afectación. -/
theorem bien_afectado_no_se_embarga (s : SituacionDelBien) (h : s ≠ .patrimonioLibre) :
    ¬ EsEmbargable s := by
  cases s with
  | patrimonioLibre => exact absurd rfl h
  | afectadoAServicioOFuncionPublica => decide
  | rendimientosAfectadosAOtrosFines => decide
  | valoresDeSociedadesEstatales => decide

/-- [LGP 23.3] Si para el pago es necesaria una modificación presupuestaria, el procedimiento debe
concluirse dentro de los tres meses siguientes al día de la notificación de la resolución judicial.
-/
def modificacionEnPlazo (mesesDesdeLaNotificacion : Nat) : Prop :=
  mesesDesdeLaNotificacion ≤ 3

instance (m : Nat) : Decidable (modificacionEnPlazo m) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : modificacionEnPlazo 3 := by decide
example : modificacionEnPlazo 0 := by decide
/-- A los cuatro meses el procedimiento de modificación está fuera de plazo ([LGP 23.3]). -/
example : ¬ modificacionEnPlazo 4 := by decide

/-- [LGP 23.3] El plazo de la modificación presupuestaria es de tres meses. -/
theorem la_modificacion_tiene_tres_meses (m : Nat) (h : 3 < m) : ¬ modificacionEnPlazo m :=
  Nat.not_le_of_gt h

/-! ### Interés de demora a favor del acreedor (art. 24)
-/

/-- [LGP 24] Materias con legislación específica, a las que no se aplica la regla general. -/
inductive MateriaDelAcreedor where
  /-- La regla general del art. 24. -/
  | general
  /-- En materia tributaria se aplica su legislación específica. -/
  | tributaria
  /-- En materia de contratación administrativa se aplica su legislación específica. -/
  | contratacionAdministrativa
  /-- En materia de expropiación forzosa se aplica su legislación específica. -/
  | expropiacionForzosa
  deriving DecidableEq, Repr

/-- Acreedor de la Hacienda Pública estatal que reclama el interés del art. 24. -/
structure AcreedorDeLaHacienda where
  materia : MateriaDelAcreedor := .general
  /-- La Administración pagó dentro de los tres meses siguientes a la notificación de la resolución
  judicial o del reconocimiento de la obligación. -/
  pagoDentroDeLosTresMeses : Bool := true
  /-- Meses transcurridos desde esa notificación hasta la reclamación escrita del acreedor. -/
  mesesHastaLaReclamacionEscrita : Nat := 0
  deriving Repr

/-- [LGP 24] El acreedor devenga interés de demora si la Administración no paga dentro de los tres
meses siguientes a la notificación, si el acreedor reclama por escrito una vez transcurrido ese
plazo y si la materia no tiene legislación específica. -/
def AcreedorDeLaHacienda.devengaInteres (a : AcreedorDeLaHacienda) : Prop :=
  a.materia = .general ∧ a.pagoDentroDeLosTresMeses = false ∧
    3 < a.mesesHastaLaReclamacionEscrita

instance (a : AcreedorDeLaHacienda) : Decidable a.devengaInteres :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Acreedor general cuya obligación sigue impagada y que reclama por escrito al cuarto mes. -/
def acreedorImpagado : AcreedorDeLaHacienda :=
  { materia := .general, pagoDentroDeLosTresMeses := false, mesesHastaLaReclamacionEscrita := 4 }

/-- Acreedor general pagado dentro de los tres meses que, aun así, reclama al sexto. -/
def acreedorPagadoEnPlazo : AcreedorDeLaHacienda :=
  { materia := .general, pagoDentroDeLosTresMeses := true, mesesHastaLaReclamacionEscrita := 6 }

/-- Acreedor general que reclama por escrito justo al vencer los tres meses. -/
def acreedorQueReclamaAlTercerMes : AcreedorDeLaHacienda :=
  { materia := .general, pagoDentroDeLosTresMeses := false, mesesHastaLaReclamacionEscrita := 3 }

/-- Acreedor tributario impagado: rige su legislación específica. -/
def acreedorTributario : AcreedorDeLaHacienda :=
  { materia := .tributaria, pagoDentroDeLosTresMeses := false, mesesHastaLaReclamacionEscrita := 6 }

/-- Acreedor expropiatorio impagado: rige su legislación específica. -/
def acreedorExpropiatorio : AcreedorDeLaHacienda :=
  { materia := .expropiacionForzosa, pagoDentroDeLosTresMeses := false,
    mesesHastaLaReclamacionEscrita := 6 }

/-- Impagada la obligación y reclamada por escrito al cuarto mes, el acreedor devenga interés
([LGP 24]). -/
example : acreedorImpagado.devengaInteres := by decide
/-- Pagada dentro de los tres meses, no hay interés aunque el acreedor reclame después
([LGP 24]). -/
example : ¬ acreedorPagadoEnPlazo.devengaInteres := by decide
/-- Reclamada justo al vencer los tres meses, todavía no hay interés ([LGP 24]). -/
example : ¬ acreedorQueReclamaAlTercerMes.devengaInteres := by decide
/-- En materia tributaria rige su legislación específica ([LGP 24]). -/
example : ¬ acreedorTributario.devengaInteres := by decide
/-- En expropiación forzosa, también ([LGP 24]). -/
example : ¬ acreedorExpropiatorio.devengaInteres := by decide

/-- [LGP 24] El interés a favor del acreedor exige que la Administración haya incumplido el plazo de
tres meses. -/
theorem sin_impago_no_hay_interes_del_acreedor (a : AcreedorDeLaHacienda)
    (h : a.pagoDentroDeLosTresMeses = true) : ¬ a.devengaInteres := by
  intro hi
  unfold AcreedorDeLaHacienda.devengaInteres at hi
  rw [h] at hi
  exact Bool.noConfusion hi.2.1

/-- [LGP 24] Las materias con legislación específica quedan fuera de la regla general. -/
theorem materia_especifica_no_devenga (a : AcreedorDeLaHacienda) (h : a.materia ≠ .general) :
    ¬ a.devengaInteres := by
  intro hi
  unfold AcreedorDeLaHacienda.devengaInteres at hi
  exact h hi.1

/-- [LGP 24] Meses, contados desde la notificación, a partir de los cuales corre el interés. Con el
criterio por defecto corre desde la reclamación escrita; con el alternativo, desde el vencimiento de
los tres meses. -/
def AcreedorDeLaHacienda.mesesHastaElDevengo (a : AcreedorDeLaHacienda) (c : Criterios := {}) :
    Nat :=
  if c.interesDesdeElVencimientoDeLosTresMeses then 3 else a.mesesHastaLaReclamacionEscrita

/-- Con el criterio alternativo el interés corre desde el vencimiento de los tres meses, reclame
cuando reclame el acreedor ([LGP 24]). -/
theorem el_criterio_adelanta_el_devengo (a : AcreedorDeLaHacienda) :
    a.mesesHastaElDevengo { interesDesdeElVencimientoDeLosTresMeses := true } = 3 :=
  ite_eq_left rfl

/-- Con el criterio por defecto el interés corre desde la reclamación escrita ([LGP 24]). -/
theorem el_criterio_por_defecto_sigue_la_reclamacion (a : AcreedorDeLaHacienda) :
    a.mesesHastaElDevengo { interesDesdeElVencimientoDeLosTresMeses := false } =
      a.mesesHastaLaReclamacionEscrita :=
  ite_eq_right (by decide)

/-! ### Prescripción de las obligaciones (art. 25)
-/

/-- [LGP 25.1] Plazo de prescripción de las obligaciones a cargo de la Hacienda Pública estatal:
cuatro años. -/
def anyosDePrescripcionDeObligaciones : Nat := 4

/-- [LGP 25.1] Los dos supuestos de prescripción de las obligaciones. -/
inductive SupuestoDePrescripcionDeObligacion where
  /-- [LGP 25.1.a] Derecho al reconocimiento o liquidación de una obligación no solicitada con la
  presentación de los documentos justificativos. -/
  | reconocimientoOLiquidacion
  /-- [LGP 25.1.b] Derecho a exigir el pago de las obligaciones ya reconocidas o liquidadas no
  reclamado por los acreedores legítimos o sus derechohabientes. -/
  | exigirElPago
  deriving DecidableEq, Repr

/-- Cómputo de la prescripción de una obligación de la Hacienda Pública estatal. -/
structure PrescripcionDeObligacion where
  supuesto : SupuestoDePrescripcionDeObligacion
  /-- Años transcurridos desde la conclusión del servicio o prestación, desde que el derecho pudo
  ejercitarse o desde la notificación del reconocimiento o liquidación; [LGP 25.2] la interrupción
  conforme al Código Civil reinicia el cómputo. -/
  anyosDesdeElDiesAQuo : Nat
  /-- [LGP 25.1] Plazo que para esa obligación fija una ley especial, ya que el apartado empieza
  «salvo lo establecido por leyes especiales». `none` = rige el plazo general de cuatro años. -/
  plazoDeLeyEspecial : Option Nat := none
  deriving Repr

/-- [LGP 25.1] Plazo de prescripción que rige para la obligación: el que fije la ley especial o, si
no la hay, los cuatro años del precepto. -/
def PrescripcionDeObligacion.plazo (p : PrescripcionDeObligacion) : Nat :=
  p.plazoDeLeyEspecial.getD anyosDePrescripcionDeObligaciones

/-- [LGP 25.1] La obligación de la Hacienda Pública estatal prescribe cuando transcurre su plazo: los
cuatro años generales o el que fije la ley especial. -/
def PrescripcionDeObligacion.haPrescrito (p : PrescripcionDeObligacion) : Prop :=
  p.plazo ≤ p.anyosDesdeElDiesAQuo

instance (p : PrescripcionDeObligacion) : Decidable p.haPrescrito := by
  unfold PrescripcionDeObligacion.haPrescrito
  infer_instance

/-- Obligación sujeta a una ley especial que fija la prescripción en diez años. -/
def obligacionConPlazoDeDiezAnios : PrescripcionDeObligacion :=
  { supuesto := .exigirElPago, anyosDesdeElDiesAQuo := 10, plazoDeLeyEspecial := some 10 }

/-- La misma obligación, con nueve años transcurridos de un plazo especial de diez. -/
def obligacionConPlazoDeDiezAniosANueve : PrescripcionDeObligacion :=
  { supuesto := .exigirElPago, anyosDesdeElDiesAQuo := 9, plazoDeLeyEspecial := some 10 }

example : ({ supuesto := .reconocimientoOLiquidacion, anyosDesdeElDiesAQuo := 4 } :
  PrescripcionDeObligacion).haPrescrito := by decide
example : ({ supuesto := .exigirElPago, anyosDesdeElDiesAQuo := 9 } :
  PrescripcionDeObligacion).haPrescrito := by decide
example : ¬ ({ supuesto := .exigirElPago, anyosDesdeElDiesAQuo := 1 } :
  PrescripcionDeObligacion).haPrescrito := by decide
/-- Una ley especial que fija diez años desplaza el plazo general de cuatro ([LGP 25.1]). -/
example : obligacionConPlazoDeDiezAnios.haPrescrito := by decide
/-- Con nueve años de un plazo especial de diez, la obligación todavía no ha prescrito ([LGP 25.1]).
-/
example : ¬ obligacionConPlazoDeDiezAniosANueve.haPrescrito := by decide

/-- [LGP 25.1] Sin ley especial rige el plazo general de cuatro años. -/
theorem sin_ley_especial_rige_el_plazo_general_de_la_obligacion (p : PrescripcionDeObligacion)
    (h : p.plazoDeLeyEspecial = none) : p.plazo = anyosDePrescripcionDeObligaciones := by
  unfold PrescripcionDeObligacion.plazo
  rw [h]
  rfl

/-- [LGP 25.1] La ley especial desplaza al plazo general: con un plazo de `n` años la obligación
prescribe a los `n`. -/
theorem la_ley_especial_de_la_obligacion_fija_el_plazo (p : PrescripcionDeObligacion) (n : Nat)
    (h : p.plazoDeLeyEspecial = some n) : p.haPrescrito ↔ n ≤ p.anyosDesdeElDiesAQuo := by
  unfold PrescripcionDeObligacion.haPrescrito PrescripcionDeObligacion.plazo
  rw [h]
  exact Iff.rfl

/-- [LGP 25.1] Sin ley especial, la obligación no prescribe antes de los cuatro años. -/
theorem la_obligacion_no_prescribe_antes_de_cuatro (p : PrescripcionDeObligacion)
    (hn : p.plazoDeLeyEspecial = none) (h : p.anyosDesdeElDiesAQuo ≤ 3) : ¬ p.haPrescrito := by
  show ¬ (p.plazo ≤ p.anyosDesdeElDiesAQuo)
  unfold PrescripcionDeObligacion.plazo
  rw [hn]
  show ¬ (anyosDePrescripcionDeObligaciones ≤ p.anyosDesdeElDiesAQuo)
  unfold anyosDePrescripcionDeObligaciones
  exact Nat.not_le_of_gt (Nat.lt_of_le_of_lt h (by decide))

/-- [LGP 15.1] [LGP 25.1] Los derechos de la Hacienda Pública y las obligaciones a su cargo
prescriben con el mismo plazo de cuatro años. -/
theorem derechos_y_obligaciones_prescriben_igual :
    anyosDePrescripcionDeDerechos = anyosDePrescripcionDeObligaciones := rfl

/-! ## Título II. Los Presupuestos Generales del Estado

### Anualidad del ejercicio e imputación de obligaciones (art. 34)
-/

/-- [LGP 34.1] El ejercicio presupuestario coincide con el año natural. -/
def ejercicioCoincideConElAnioNatural : Bool := true

example : ejercicioCoincideConElAnioNatural = true := by decide

/-- [LGP 34] Supuesto de imputación al presupuesto corriente de una obligación de un ejercicio
anterior. -/
inductive SupuestoDeImputacion where
  /-- [LGP 34.2] Atrasos a favor del personal que percibe sus retribuciones con cargo a los
  Presupuestos Generales del Estado. -/
  | atrasosDelPersonal
  /-- [LGP 34.2] Obligaciones que tengan su origen en resoluciones judiciales. -/
  | resolucionJudicial
  /-- [LGP 34.3] Obligaciones contraídas en ejercicios anteriores para las que se anuló crédito en
  el ejercicio de procedencia. -/
  | creditoAnuladoEnElEjercicioDeProcedencia
  /-- [LGP 34.3] Obligaciones pendientes de ejercicios anteriores con un crédito específico dotado
  para cubrirlas. -/
  | creditoEspecificoDotado
  /-- [LGP 34.4] Cualquier otro caso. -/
  | ningunoDeLosAnteriores
  deriving DecidableEq, Repr

/-- [LGP 34.2] [LGP 34.3] Los cuatro primeros supuestos se imputan a los créditos del presupuesto
vigente sin más; [LGP 34.4] el resto exige una norma con rango de ley que lo autorice. -/
def ExigeNormaConRangoDeLey : SupuestoDeImputacion → Prop
  | .ningunoDeLosAnteriores => True
  | _ => False

instance : DecidablePred ExigeNormaConRangoDeLey := fun s => by
  cases s <;> simp only [ExigeNormaConRangoDeLey] <;> infer_instance

example : ExigeNormaConRangoDeLey .ningunoDeLosAnteriores := by decide
/-- Los atrasos del personal se imputan sin necesidad de una ley ([LGP 34.2]). -/
example : ¬ ExigeNormaConRangoDeLey .atrasosDelPersonal := by decide
example : ¬ ExigeNormaConRangoDeLey .creditoEspecificoDotado := by decide

/-- [LGP 34.4] Una obligación de un ejercicio anterior fuera de los supuestos tasados exige norma con
rango de ley: no basta el acuerdo del órgano gestor. -/
theorem imputacion_fuera_de_supuesto_exige_ley (s : SupuestoDeImputacion)
    (h : ExigeNormaConRangoDeLey s) : s = .ningunoDeLosAnteriores := by
  cases s <;> first | rfl | exact absurd h (by decide)

/-! ### Remisión del proyecto a las Cortes (art. 37.1)
-/

/-- [LGP 37.1] El proyecto de Ley de Presupuestos Generales del Estado se remite a las Cortes
Generales antes del día 1 de octubre del año anterior al que se refiera. Se modela el mes de
remisión, de 1 a 12. -/
def remisionALasCortesEnPlazo (mes : Nat) : Prop :=
  1 ≤ mes ∧ mes ≤ 9

instance (m : Nat) : Decidable (remisionALasCortesEnPlazo m) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : remisionALasCortesEnPlazo 9 := by decide
example : remisionALasCortesEnPlazo 1 := by decide
/-- Remitido en octubre se incumple el plazo del art. 37.1. -/
example : ¬ remisionALasCortesEnPlazo 10 := by decide

/-- [LGP 37.1] El proyecto debe estar en las Cortes antes de octubre: el día 1 de octubre ya no
sirve. -/
theorem la_remision_es_antes_de_octubre (m : Nat) (h : 10 ≤ m) : ¬ remisionALasCortesEnPlazo m := by
  intro hp
  exact Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : 9 < 10) h) hp.2

/-! ### Prórroga de los presupuestos (art. 38)
-/

/-- Un crédito del presupuesto inicial del ejercicio anterior, con lo que el art. 38.2 mira para
decidir si la prórroga lo alcanza. -/
structure Credito where
  importe : Centimos := 0
  /-- [LGP 38.2] Corresponde a un programa o actuación que termina en el ejercicio cuyos
  presupuestos se prorrogan. -/
  programaQueTerminaEnElEjercicio : Bool := false
  /-- [LGP 38.2] Corresponde a obligaciones que se extinguen en ese mismo ejercicio. -/
  obligacionQueSeExtingueEnElEjercicio : Bool := false
  deriving Repr

/-- [LGP 38.2] La prórroga no afecta a los créditos para programas o actuaciones que terminen en el
ejercicio cuyos presupuestos se prorrogan ni a las obligaciones que se extingan en el mismo. -/
def Credito.seProrroga (c : Credito) : Prop :=
  c.programaQueTerminaEnElEjercicio = false ∧ c.obligacionQueSeExtingueEnElEjercicio = false

instance (c : Credito) : Decidable c.seProrroga :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGP 38.1] Si la ley de presupuestos no se aprueba antes del primer día del ejercicio, se
consideran automáticamente prorrogados los presupuestos iniciales del ejercicio anterior hasta la
aprobación y publicación de los nuevos. El crédito vigente es el del ejercicio anterior si la
prórroga lo alcanza, y ninguno si el art. 38.2 lo excluye. -/
def creditoVigente (hayLeyNueva : Bool) (creditoDelEjercicioNuevo : Centimos) (c : Credito) :
    Centimos :=
  if hayLeyNueva then creditoDelEjercicioNuevo else if c.seProrroga then c.importe else 0

/-- Crédito prorrogable de 120 euros del presupuesto inicial del ejercicio anterior. -/
def creditoProrrogable : Credito := { importe := euros 120 }

/-- Crédito de un programa que termina en el ejercicio cuyos presupuestos se prorrogan. -/
def creditoDeProgramaQueTermina : Credito :=
  { importe := euros 120, programaQueTerminaEnElEjercicio := true }

/-- Crédito de obligaciones que se extinguen en el ejercicio cuyos presupuestos se prorrogan. -/
def creditoDeObligacionQueSeExtingue : Credito :=
  { importe := euros 120, obligacionQueSeExtingueEnElEjercicio := true }

/-- Sin ley aprobada el 1 de enero, el crédito del ejercicio anterior se prorroga ([LGP 38.1]). -/
example : creditoVigente false 0 creditoProrrogable = euros 120 := by decide
/-- Aprobada la ley, rige el crédito nuevo y no el prorrogado ([LGP 38.1]). -/
example : creditoVigente true (euros 200) creditoProrrogable = euros 200 := by decide
/-- El crédito de un programa que termina en el ejercicio prorrogado no se prorroga ([LGP 38.2]). -/
example : creditoVigente false 0 creditoDeProgramaQueTermina = 0 := by decide
/-- Tampoco el de una obligación que se extingue en ese ejercicio ([LGP 38.2]). -/
example : creditoVigente false 0 creditoDeObligacionQueSeExtingue = 0 := by decide

/-- [LGP 38.2] La prórroga no alcanza a un programa que termina en el ejercicio prorrogado, aunque no
haya ley nueva. -/
theorem la_prorroga_no_alcanza_al_programa_que_termina :
    ¬ creditoDeProgramaQueTermina.seProrroga := by decide

/-- [LGP 38.1] Sin ley nueva, un crédito prorrogable conserva su importe. -/
theorem sin_ley_nueva_se_conserva_el_credito (c : Credito) (h : c.seProrroga) :
    creditoVigente false 0 c = c.importe := by
  unfold creditoVigente
  rw [ite_eq_right (by decide : ¬ (false = true))]
  exact ite_eq_left h

/-- [LGP 38.2] El crédito de una obligación que se extingue en el ejercicio se queda sin dotación si
no hay ley nueva. -/
theorem la_obligacion_que_se_extingue_no_se_prorroga (c : Credito)
    (h : c.obligacionQueSeExtingueEnElEjercicio = true) : creditoVigente false 0 c = 0 := by
  unfold creditoVigente
  rw [ite_eq_right (by decide : ¬ (false = true))]
  apply ite_eq_right
  intro hs
  unfold Credito.seProrroga at hs
  rw [h] at hs
  exact Bool.noConfusion hs.2

/-! ### Especialidad y limitación de los créditos (arts. 42 y 46)
-/

/-- Un gasto con cargo a un crédito presupuestario. -/
structure Gasto where
  /-- Finalidad a la que se destina el gasto. -/
  finalidad : Nat
  /-- Finalidad específica para la que se autorizó el crédito. -/
  finalidadDelCredito : Nat
  importe : Centimos
  creditoAutorizado : Centimos
  deriving Repr

/-- [LGP 42] Los créditos para gastos se destinan exclusivamente a la finalidad específica para la
que fueron autorizados o a la que resulte de las modificaciones aprobadas conforme a la ley. -/
def Gasto.respetaLaEspecialidad (g : Gasto) : Prop :=
  g.finalidad = g.finalidadDelCredito

instance (g : Gasto) : Decidable g.respetaLaEspecialidad :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGP 46] Los créditos son limitativos: no pueden adquirirse compromisos ni obligaciones por
cuantía superior al importe de los créditos autorizados. -/
def Gasto.cabeEnElCredito (g : Gasto) : Prop :=
  g.importe ≤ g.creditoAutorizado

instance (g : Gasto) : Decidable g.cabeEnElCredito :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGP 42] [LGP 46] El gasto es válido si respeta la especialidad del crédito y no excede su
importe. -/
def Gasto.esValido (g : Gasto) : Prop :=
  g.respetaLaEspecialidad ∧ g.cabeEnElCredito

instance (g : Gasto) : Decidable g.esValido :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Gasto de 100 euros con cargo al crédito de 100 euros autorizado para esa misma finalidad. -/
def gastoConforme : Gasto :=
  { finalidad := 1, finalidadDelCredito := 1, importe := euros 100, creditoAutorizado := euros 100 }

/-- Gasto destinado a una finalidad distinta de la autorizada. -/
def gastoDeOtraFinalidad : Gasto :=
  { finalidad := 2, finalidadDelCredito := 1, importe := euros 100, creditoAutorizado := euros 100 }

/-- Gasto de 101 euros con un crédito de 100. -/
def gastoQueExcedeElCredito : Gasto :=
  { finalidad := 1, finalidadDelCredito := 1, importe := euros 101, creditoAutorizado := euros 100 }

example : gastoConforme.esValido := by decide
/-- Gastar en una finalidad distinta de la autorizada rompe la especialidad ([LGP 42]). -/
example : ¬ gastoDeOtraFinalidad.esValido := by decide
/-- Un gasto que supera el crédito autorizado rompe el carácter limitativo ([LGP 46]). -/
example : ¬ gastoQueExcedeElCredito.esValido := by decide

/-- [LGP 46] Ningún acto que exceda el crédito autorizado es válido: es nulo de pleno derecho. -/
theorem el_gasto_no_puede_exceder_el_credito (g : Gasto) (h : g.creditoAutorizado < g.importe) :
    ¬ g.esValido :=
  fun hv => Nat.not_le_of_gt h hv.2

/-- [LGP 42] Ningún gasto con otra finalidad es válido. -/
theorem el_gasto_no_puede_cambiar_de_finalidad (g : Gasto)
    (h : g.finalidad ≠ g.finalidadDelCredito) : ¬ g.esValido :=
  fun hv => h hv.1

/-! ### Compromisos de gasto de carácter plurianual (art. 47)
-/

/-- [LGP 47.2] El número de ejercicios a que pueden aplicarse los gastos no será superior a cuatro. -/
def anualidadesMaximas : Nat := 4

/-- [LGP 47.2] Porcentaje máximo del crédito inicial imputable a cada uno de los ejercicios
posteriores: 70 % al inmediato siguiente, 60 % al segundo y 50 % a los ejercicios tercero y
cuarto. -/
def porcentajeMaximoPlurianual : Nat → Porcentaje
  | 1 => 70
  | 2 => 60
  | 3 => 50
  | 4 => 50
  | _ => 0

/-- [LGP 47.1] [LGP 47.2] Compromiso de gasto de carácter plurianual. -/
structure CompromisoPlurianual where
  /-- Crédito inicial a que corresponde la operación. -/
  creditoInicial : Centimos
  /-- Importes imputados a los ejercicios posteriores, en orden. -/
  anualidades : List Centimos
  /-- [LGP 47.1] La ejecución se inicia en el propio ejercicio. -/
  seIniciaEnElEjercicio : Bool := true
  /-- [LGP 47.2] El compromiso deriva de la carga financiera de la Deuda o de un arrendamiento de
  inmueble, incluidos los contratos mixtos de arrendamiento y adquisición: el párrafo tercero
  exceptúa esos compromisos de las limitaciones del apartado. El modelo lo aplica a los porcentajes
  (`respetaLosPorcentajes`) y deja sujeto el número de ejercicios, como se explica en «Dudas». -/
  exentoDeLosPorcentajes : Bool := false
  deriving Repr

/-- Comprueba, ejercicio a ejercicio posterior, que el importe imputado no excede el porcentaje
máximo del crédito inicial ([LGP 47.2]). -/
def anualidadesCaben (creditoInicial : Centimos) : List Centimos → Nat → Bool
  | [], _ => true
  | importe :: resto, n =>
      (importe ≤ aplicarPorcentaje creditoInicial (porcentajeMaximoPlurianual n)) &&
        anualidadesCaben creditoInicial resto (n + 1)

/-- [LGP 47.2] El compromiso no se extiende a más de cuatro ejercicios posteriores. -/
def CompromisoPlurianual.respetaElNumeroDeEjercicios (p : CompromisoPlurianual) : Prop :=
  p.anualidades.length ≤ anualidadesMaximas

instance (p : CompromisoPlurianual) : Decidable p.respetaElNumeroDeEjercicios :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGP 47.2] Cada anualidad posterior cabe en el porcentaje máximo que le corresponde. El párrafo
tercero exceptúa de estos porcentajes los compromisos derivados de la carga financiera de la Deuda y
de los arrendamientos de inmuebles, incluidos los contratos mixtos de arrendamiento y adquisición. -/
def CompromisoPlurianual.respetaLosPorcentajes (p : CompromisoPlurianual) : Prop :=
  p.exentoDeLosPorcentajes = true ∨ anualidadesCaben p.creditoInicial p.anualidades 1 = true

instance (p : CompromisoPlurianual) : Decidable p.respetaLosPorcentajes :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 47.1] [LGP 47.2] El compromiso plurianual es conforme si su ejecución se inicia en el
propio ejercicio, no pasa de cuatro anualidades posteriores y cada una respeta su porcentaje o el
compromiso está exento de ellos. -/
def CompromisoPlurianual.esConforme (p : CompromisoPlurianual) : Prop :=
  p.seIniciaEnElEjercicio = true ∧ p.respetaElNumeroDeEjercicios ∧ p.respetaLosPorcentajes

instance (p : CompromisoPlurianual) : Decidable p.esConforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Compromiso de cuatro anualidades con los porcentajes máximos del art. 47.2. -/
def plurianualEnElLimite : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 70000, euros 60000, euros 50000, euros 50000] }

/-- Compromiso cuya primera anualidad es del 71 %. -/
def plurianualPrimeraExcesiva : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 71000] }

/-- Compromiso cuya segunda anualidad es del 61 %. -/
def plurianualSegundaExcesiva : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000, euros 61000] }

/-- Compromiso cuya tercera anualidad es del 51 %. -/
def plurianualTerceraExcesiva : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 1000, euros 1000, euros 51000] }

/-- Compromiso con cinco anualidades posteriores. -/
def plurianualDeCincoEjercicios : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 1000, euros 1000, euros 1000, euros 1000, euros 1000] }

/-- Compromiso que se agota en el propio ejercicio. -/
def plurianualSinAnualidades : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [] }

/-- Carga financiera de la Deuda cuya primera anualidad es del 71 %, por encima del máximo. -/
def plurianualDeLaDeuda : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 71000], exentoDeLosPorcentajes := true }

/-- Arrendamiento de inmueble cuya primera anualidad es del 91 %, muy por encima del máximo. -/
def plurianualDeArrendamientoDeInmueble : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 91000], exentoDeLosPorcentajes := true }

/-- Carga financiera de la Deuda con cinco anualidades posteriores. -/
def plurianualDeLaDeudaDeCincoEjercicios : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 1000, euros 1000, euros 1000, euros 1000, euros 1000],
    exentoDeLosPorcentajes := true }

/-- Un compromiso de cuatro anualidades con los porcentajes máximos del art. 47.2 es conforme. -/
example : plurianualEnElLimite.esConforme := by decide
/-- Una primera anualidad del 71 % supera el máximo del art. 47.2. -/
example : ¬ plurianualPrimeraExcesiva.esConforme := by decide
/-- Una segunda anualidad del 61 % supera el máximo del art. 47.2. -/
example : ¬ plurianualSegundaExcesiva.esConforme := by decide
/-- Una tercera anualidad del 51 % supera el máximo del art. 47.2. -/
example : ¬ plurianualTerceraExcesiva.esConforme := by decide
/-- Una quinta anualidad excede el número máximo de ejercicios del art. 47.2. -/
example : ¬ plurianualDeCincoEjercicios.esConforme := by decide
/-- Sin anualidades posteriores el compromiso es conforme: se agota en el propio ejercicio. -/
example : plurianualSinAnualidades.esConforme := by decide
/-- La carga financiera de la Deuda no está sujeta a los porcentajes: su primera anualidad del 71 %
no lo hace disconforme ([LGP 47.2]). -/
example : plurianualDeLaDeuda.esConforme := by decide
/-- Los arrendamientos de inmuebles tampoco, ni al 91 % ([LGP 47.2]). -/
example : plurianualDeArrendamientoDeInmueble.esConforme := by decide
/-- La exención del párrafo tercero no alarga el número de ejercicios: cinco anualidades de la carga
financiera de la Deuda siguen sin caber en el art. 47.2. -/
example : ¬ plurianualDeLaDeudaDeCincoEjercicios.esConforme := by decide

/-- [LGP 47.2] La exención es lo que salva el exceso: un compromiso que rebasa los porcentajes solo es
conforme si deriva de la carga financiera de la Deuda o de un arrendamiento de inmueble. -/
theorem la_exencion_del_parrafo_tercero_salva_el_exceso (p : CompromisoPlurianual)
    (h : anualidadesCaben p.creditoInicial p.anualidades 1 = false)
    (hini : p.seIniciaEnElEjercicio = true) (hn : p.respetaElNumeroDeEjercicios) :
    p.esConforme ↔ p.exentoDeLosPorcentajes = true := by
  unfold CompromisoPlurianual.esConforme CompromisoPlurianual.respetaLosPorcentajes
  rw [h]
  constructor
  · rintro ⟨-, -, he | hc⟩
    · exact he
    · exact Bool.noConfusion hc
  · intro he
    exact ⟨hini, hn, Or.inl he⟩

/-- [LGP 47.2] Ningún compromiso con más de cuatro anualidades posteriores es conforme. -/
theorem el_quinto_ejercicio_queda_fuera (p : CompromisoPlurianual)
    (h : anualidadesMaximas < p.anualidades.length) : ¬ p.esConforme :=
  fun hc => Nat.not_le_of_gt h hc.2.1

/-- [LGP 47.2] El porcentaje del quinto ejercicio es cero: no hay gasto plurianual admisible más
allá del cuarto. -/
theorem el_quinto_ejercicio_no_admite_gasto (importe : Centimos) :
    aplicarPorcentaje importe (porcentajeMaximoPlurianual 5) = 0 := by
  unfold aplicarPorcentaje porcentajeMaximoPlurianual
  exact Nat.zero_div 100

/-- [LGP 47.2] Los porcentajes de las anualidades posteriores son 70, 60, 50 y 50. -/
theorem los_porcentajes_son_decrecientes :
    porcentajeMaximoPlurianual 1 = 70 ∧ porcentajeMaximoPlurianual 2 = 60 ∧
      porcentajeMaximoPlurianual 3 = 50 ∧ porcentajeMaximoPlurianual 4 = 50 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- [LGP 47.2] La primera anualidad no pasa del 70 %, de modo que nunca supera el crédito inicial. -/
theorem la_primera_anualidad_no_pasa_del_setenta (credito anualidad : Centimos)
    (h : anualidad ≤ aplicarPorcentaje credito 70) : anualidad ≤ credito :=
  Nat.le_trans h (porcentaje_no_supera_el_importe credito 70 (by decide))

/-- [LGP 47.2] La segunda anualidad no pasa del 60 %, de modo que nunca supera el crédito inicial. -/
theorem la_segunda_anualidad_no_pasa_del_sesenta (credito anualidad : Centimos)
    (h : anualidad ≤ aplicarPorcentaje credito 60) : anualidad ≤ credito :=
  Nat.le_trans h (porcentaje_no_supera_el_importe credito 60 (by decide))

/-! ### Retención adicional en los contratos de obra plurianual (art. 47.2)

El párrafo segundo del apartado 2 impone, en los contratos de obra de carácter plurianual y salvo los
realizados bajo la modalidad de abono total del precio, una retención adicional de crédito del **10 %**
del importe de adjudicación en el momento en que esta se realice. La retención se aplica al ejercicio
en que finalice el plazo fijado en el contrato para la terminación de la obra o al siguiente, según el
momento en que se prevea realizar el pago de la certificación final, y computa **dentro** de los
porcentajes del artículo: no se suma a ellos.
-/

/-- [LGP 47.2] Retención adicional de crédito en los contratos de obra de carácter plurianual: el
10 % del importe de adjudicación. -/
def porcentajeRetencionAdicionalDeObra : Porcentaje := 10

/-- [LGP 47.2] Contrato de obra de carácter plurianual, con lo que el párrafo segundo mira para la
retención adicional. -/
structure ObraPlurianual where
  /-- Importe de adjudicación del contrato. -/
  importeDeAdjudicacion : Centimos
  /-- Se celebra bajo la modalidad de abono total del precio, la única que el párrafo segundo
  exceptúa. -/
  abonoTotalDelPrecio : Bool := false
  deriving Repr

/-- [LGP 47.2] Retención adicional de crédito que se practica al adjudicar el contrato: el 10 % del
importe de adjudicación, y ninguna bajo la modalidad de abono total del precio. -/
def ObraPlurianual.retencionAdicional (o : ObraPlurianual) : Centimos :=
  if o.abonoTotalDelPrecio then 0
  else aplicarPorcentaje o.importeDeAdjudicacion porcentajeRetencionAdicionalDeObra

/-- [LGP 47.2] Ejercicio al que se aplica la retención: el del fin del plazo contractual para la
terminación de la obra o el siguiente, según el momento en que se prevea realizar el pago de la
certificación final. Los ejercicios se representan por su año. -/
def ejercicioDeLaRetencion (anioDeFinDelPlazo : Nat)
    (pagoDeLaCertificacionFinalEnElSiguiente : Bool) : Nat :=
  if pagoDeLaCertificacionFinalEnElSiguiente then anioDeFinDelPlazo + 1 else anioDeFinDelPlazo

/-- [LGP 47.2] La retención computa dentro del porcentaje del ejercicio: lo imputado más lo retenido
no puede exceder el máximo que corresponde a esa anualidad. -/
def anualidadConRetencionCabe (creditoInicial importe retencion : Centimos) (n : Nat) : Prop :=
  importe + retencion ≤ aplicarPorcentaje creditoInicial (porcentajeMaximoPlurianual n)

instance (c i r : Centimos) (n : Nat) : Decidable (anualidadConRetencionCabe c i r n) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Obra adjudicada en un millón de euros, sin abono total del precio. -/
def obraPlurianual : ObraPlurianual := { importeDeAdjudicacion := euros 1000000 }

/-- La misma obra bajo la modalidad de abono total del precio. -/
def obraConAbonoTotalDelPrecio : ObraPlurianual :=
  { importeDeAdjudicacion := euros 1000000, abonoTotalDelPrecio := true }

/-- Una obra de un millón de euros retiene 100 000 euros ([LGP 47.2]). -/
example : obraPlurianual.retencionAdicional = euros 100000 := by decide
/-- Bajo la modalidad de abono total del precio no hay retención ([LGP 47.2]). -/
example : obraConAbonoTotalDelPrecio.retencionAdicional = 0 := by decide
/-- Si el pago de la certificación final se prevé en el ejercicio siguiente al de fin de plazo, la
retención se aplica a ese ejercicio siguiente ([LGP 47.2]). -/
example : ejercicioDeLaRetencion 2027 true = 2028 := by decide
/-- Si se prevé en el propio ejercicio de fin de plazo, la retención se aplica a él ([LGP 47.2]). -/
example : ejercicioDeLaRetencion 2027 false = 2027 := by decide
/-- 60 000 euros imputados más 10 000 de retención caben justo en el 70 % de 100 000 ([LGP 47.2]). -/
example : anualidadConRetencionCabe (euros 100000) (euros 60000) (euros 10000) 1 := by decide
/-- 65 000 más 10 000 ya no caben en ese 70 %: la retención computa dentro del porcentaje, no aparte
([LGP 47.2]). -/
example : ¬ anualidadConRetencionCabe (euros 100000) (euros 65000) (euros 10000) 1 := by decide

/-- [LGP 47.2] La retención es del 10 % y nunca alcanza el importe de adjudicación. -/
theorem la_retencion_no_alcanza_el_importe_de_adjudicacion (o : ObraPlurianual) :
    o.retencionAdicional ≤ o.importeDeAdjudicacion := by
  unfold ObraPlurianual.retencionAdicional
  split
  · exact Nat.zero_le _
  · exact porcentaje_no_supera_el_importe o.importeDeAdjudicacion 10 (by decide)

/-- [LGP 47.2] La retención cae en el ejercicio de fin del plazo contractual o en el siguiente, y en
ningún otro. -/
theorem la_retencion_cae_en_el_anio_de_fin_o_en_el_siguiente (anio : Nat) (siguiente : Bool) :
    ejercicioDeLaRetencion anio siguiente = anio ∨
      ejercicioDeLaRetencion anio siguiente = anio + 1 := by
  unfold ejercicioDeLaRetencion
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- [LGP 47.2] La retención computa dentro del porcentaje y no amplía el crédito disponible para el
ejercicio. -/
theorem la_retencion_no_amplia_el_porcentaje (creditoInicial importe retencion : Centimos) (n : Nat)
    (h : anualidadConRetencionCabe creditoInicial importe retencion n) :
    importe ≤ aplicarPorcentaje creditoInicial (porcentajeMaximoPlurianual n) :=
  Nat.le_trans (Nat.le_add_right importe retencion) h

/-! ### Fondo de Contingencia de ejecución presupuestaria (art. 50)
-/

/-- [LGP 50.1] El Fondo de Contingencia se dota con el 2 % del total de gastos para operaciones no
financieras. Que se consigne en una sección presupuestaria independiente bajo la rúbrica «Fondo de
Contingencia de ejecución presupuestaria» es una exigencia de forma, que no cambia la cuantía. -/
def porcentajeFondoDeContingencia : Porcentaje := 2

/-- [LGP 50.1] Dotación del Fondo: el 2 % de los gastos para operaciones no financieras, excluidos
los destinados a financiar a las comunidades autónomas y entidades locales en aplicación de sus
respectivos sistemas de financiación. -/
def dotacionDelFondoDeContingencia (gastosNoFinancieros excluidosSistemasDeFinanciacion : Centimos) :
    Centimos :=
  aplicarPorcentaje (gastosNoFinancieros - excluidosSistemasDeFinanciacion)
    porcentajeFondoDeContingencia

/-- [LGP 50.1] Usos que el Fondo puede financiar. -/
inductive UsoDelFondo where
  /-- Las ampliaciones de crédito reguladas en el art. 54. -/
  | ampliacionDeCredito
  /-- Los créditos extraordinarios y suplementos de crédito del art. 55. -/
  | creditoExtraordinarioOSuplemento
  /-- Las incorporaciones de crédito del art. 58. -/
  | incorporacionDeCredito
  /-- Cualquier otra modificación. -/
  | otroUso
  deriving DecidableEq, Repr

/-- [LGP 50.1] El Fondo únicamente financia las tres modificaciones tasadas. -/
def ElFondoPuedeFinanciar : UsoDelFondo → Prop
  | .otroUso => False
  | _ => True

instance : DecidablePred ElFondoPuedeFinanciar := fun u => by
  cases u <;> simp only [ElFondoPuedeFinanciar] <;> infer_instance

example : ElFondoPuedeFinanciar .ampliacionDeCredito := by decide
example : ElFondoPuedeFinanciar .incorporacionDeCredito := by decide
/-- El Fondo no financia una transferencia de crédito ([LGP 50.1]). -/
example : ¬ ElFondoPuedeFinanciar .otroUso := by decide

/-- Aplicación del Fondo de Contingencia ([LGP 50.1], [LGP 50.2], [LGP 59]). -/
structure AplicacionDelFondo where
  uso : UsoDelFondo
  /-- La necesidad es inaplazable y de carácter no discrecional. -/
  inaplazableYNoDiscrecional : Bool := false
  /-- Acuerdo del Consejo de Ministros, a propuesta del Ministro de Hacienda, previo a la
  autorización de la modificación de crédito. -/
  acuerdoDelConsejoDeMinistros : Bool := false
  /-- [LGP 59] La modificación se refiere al pago de la Deuda Pública o afecta a los créditos
  destinados a financiar a las comunidades autónomas y entidades locales en aplicación de sus
  respectivos sistemas de financiación. -/
  exceptuadaPorElArt59 : Bool := false
  /-- [LGP 59] Es uno de los créditos extraordinarios o suplementos de crédito a que se refiere el
  artículo 58.c), que el art. 59 saca expresamente de la exclusión. -/
  creditoExtraordinarioDelArt58c : Bool := false
  deriving Repr

/-- [LGP 59] La modificación queda excluida de la financiación por el Fondo: las relativas al pago de
la Deuda Pública y las que afectan a los créditos de los sistemas de financiación de comunidades
autónomas y entidades locales no se financian con cargo a él, salvo que sean uno de los créditos
extraordinarios o suplementos de crédito del art. 58.c). -/
def AplicacionDelFondo.estaExcluidaPorElArt59 (a : AplicacionDelFondo) : Bool :=
  a.exceptuadaPorElArt59 && !a.creditoExtraordinarioDelArt58c

/-- [LGP 50.1] [LGP 50.2] [LGP 59] La aplicación del Fondo es admisible si cubre un uso tasado,
atiende a necesidades inaplazables de carácter no discrecional, se aprueba por acuerdo del Consejo de
Ministros previo a la modificación y la modificación no queda excluida de la financiación por el
Fondo. -/
def AplicacionDelFondo.esAdmisible (a : AplicacionDelFondo) : Prop :=
  ElFondoPuedeFinanciar a.uso ∧ a.inaplazableYNoDiscrecional = true ∧
    a.acuerdoDelConsejoDeMinistros = true ∧ a.estaExcluidaPorElArt59 = false

instance (a : AplicacionDelFondo) : Decidable a.esAdmisible :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Aplicación del Fondo a una ampliación de crédito inaplazable, acordada por el Consejo de
Ministros. -/
def fondoBienAplicado : AplicacionDelFondo :=
  { uso := .ampliacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true }

/-- Aplicación del Fondo a una necesidad que deriva de una decisión discrecional. -/
def fondoParaGastoDiscrecional : AplicacionDelFondo :=
  { uso := .ampliacionDeCredito, inaplazableYNoDiscrecional := false,
    acuerdoDelConsejoDeMinistros := true }

/-- Aplicación del Fondo sin acuerdo del Consejo de Ministros. -/
def fondoSinAcuerdo : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true }

/-- Aplicación del Fondo a un uso no tasado. -/
def fondoParaOtroUso : AplicacionDelFondo :=
  { uso := .otroUso, inaplazableYNoDiscrecional := true, acuerdoDelConsejoDeMinistros := true }

/-- [LGP 59] Suplemento de crédito para el pago de la Deuda Pública, que no se financia con el Fondo.
-/
def fondoParaLaDeudaPublica : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true }

/-- [LGP 59] Modificación que financia a comunidades autónomas y entidades locales por sus sistemas
de financiación, que tampoco se financia con el Fondo. -/
def fondoParaLosSistemasDeFinanciacion : AplicacionDelFondo :=
  { uso := .incorporacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true }

/-- [LGP 59] El mismo suplemento para la Deuda, siendo uno de los créditos del art. 58.c). -/
def fondoParaLaDeudaPublicaDelArt58c : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true,
    creditoExtraordinarioDelArt58c := true }

example : fondoBienAplicado.esAdmisible := by decide
/-- En ningún caso el Fondo cubre gastos derivados de decisiones discrecionales ([LGP 50.1]). -/
example : ¬ fondoParaGastoDiscrecional.esAdmisible := by decide
/-- Sin acuerdo del Consejo de Ministros no hay aplicación del Fondo ([LGP 50.2]). -/
example : ¬ fondoSinAcuerdo.esAdmisible := by decide
/-- El Fondo no se aplica a un uso no tasado ([LGP 50.1]). -/
example : ¬ fondoParaOtroUso.esAdmisible := by decide
/-- Un suplemento para el pago de la Deuda Pública no se financia con el Fondo ([LGP 59]). -/
example : ¬ fondoParaLaDeudaPublica.esAdmisible := by decide
/-- Tampoco la modificación que financia a comunidades autónomas y entidades locales por sus
sistemas de financiación ([LGP 59]). -/
example : ¬ fondoParaLosSistemasDeFinanciacion.esAdmisible := by decide
/-- Pero el crédito extraordinario del art. 58.c) vuelve al Fondo, que es la excepción del art. 59
([LGP 59]). -/
example : fondoParaLaDeudaPublicaDelArt58c.esAdmisible := by decide

/-- [LGP 50.1] En ningún caso se utiliza el Fondo para financiar modificaciones destinadas a dar
cobertura a gastos o actuaciones que deriven de decisiones discrecionales de la Administración. -/
theorem el_fondo_no_cubre_decisiones_discrecionales (a : AplicacionDelFondo)
    (h : a.inaplazableYNoDiscrecional = false) : ¬ a.esAdmisible := by
  intro ha
  unfold AplicacionDelFondo.esAdmisible at ha
  rw [h] at ha
  exact Bool.noConfusion ha.2.1

/-- [LGP 50.1] El Fondo solo financia las tres modificaciones tasadas. -/
theorem el_fondo_no_financia_otros_usos (a : AplicacionDelFondo) (h : a.uso = .otroUso) :
    ¬ a.esAdmisible := by
  intro ha
  unfold AplicacionDelFondo.esAdmisible at ha
  rw [h] at ha
  exact ha.1

/-- [LGP 50.2] La aplicación del Fondo exige acuerdo del Consejo de Ministros previo a la
autorización de la modificación de crédito. -/
theorem el_fondo_exige_acuerdo_del_consejo (a : AplicacionDelFondo)
    (h : a.acuerdoDelConsejoDeMinistros = false) : ¬ a.esAdmisible := by
  intro ha
  unfold AplicacionDelFondo.esAdmisible at ha
  rw [h] at ha
  exact Bool.noConfusion ha.2.2.1

/-- [LGP 59] Las modificaciones relativas al pago de la Deuda Pública y las que financian a las
comunidades autónomas y entidades locales por sus sistemas de financiación no se financian con cargo
al Fondo, salvo que sean uno de los créditos extraordinarios o suplementos de crédito del art. 58.c).
-/
theorem el_art59_excluye_del_fondo (a : AplicacionDelFondo)
    (h : a.estaExcluidaPorElArt59 = true) : ¬ a.esAdmisible := by
  intro ha
  unfold AplicacionDelFondo.esAdmisible at ha
  rw [h] at ha
  exact Bool.noConfusion ha.2.2.2

/-- [LGP 59] El crédito extraordinario o suplemento de crédito del art. 58.c) queda fuera de la
exclusión y vuelve a financiarse con el Fondo. -/
theorem el_art58c_sale_de_la_exclusion (a : AplicacionDelFondo)
    (h : a.creditoExtraordinarioDelArt58c = true) : a.estaExcluidaPorElArt59 = false := by
  unfold AplicacionDelFondo.estaExcluidaPorElArt59
  rw [h]
  cases a.exceptuadaPorElArt59 <;> rfl

/-- [LGP 50.1] El Fondo no pasa del 2 % de los gastos no financieros computables. -/
theorem el_fondo_no_pasa_del_dos_por_ciento (base : Centimos) :
    aplicarPorcentaje base porcentajeFondoDeContingencia ≤ base :=
  porcentaje_no_supera_el_importe base 2 (by decide)

/-- [LGP 50.1] Lo excluido de la base es parte de los gastos no financieros: la financiación de las
comunidades autónomas y entidades locales nunca excede lo que se excluye de ella. -/
theorem lo_excluido_cabe_en_los_gastos (gastos excluidos : Centimos) (h : excluidos ≤ gastos) :
    gastos - excluidos + excluidos = gastos :=
  Nat.sub_add_cancel h

/-- [LGP 50.1] Si se excluye toda la base, no hay dotación. -/
theorem sin_base_no_hay_fondo (gastos : Centimos) :
    dotacionDelFondoDeContingencia gastos gastos = 0 := by
  unfold dotacionDelFondoDeContingencia
  rw [Nat.sub_self]
  rfl

/-- [LGP 50.1] Excluir los créditos de los sistemas de financiación de comunidades autónomas y
entidades locales reduce la dotación del Fondo. -/
theorem excluir_los_sistemas_de_financiacion_reduce_el_fondo (gastos excluidos : Centimos) :
    dotacionDelFondoDeContingencia gastos excluidos ≤ dotacionDelFondoDeContingencia gastos 0 := by
  unfold dotacionDelFondoDeContingencia
  rw [Nat.sub_zero]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 2 (Nat.sub_le gastos excluidos))

/-! ### Figuras de modificación de los créditos iniciales (art. 51)
-/

/-- [LGP 51] Las cinco figuras por las que puede modificarse la cuantía y finalidad de los créditos
contenidos en los presupuestos de gastos durante el ejercicio. -/
inductive FiguraDeModificacion where
  /-- [LGP 51.a] Transferencias. -/
  | transferencia
  /-- [LGP 51.b] Generaciones. -/
  | generacion
  /-- [LGP 51.c] Ampliaciones. -/
  | ampliacion
  /-- [LGP 51.d] Créditos extraordinarios y suplementos de crédito. -/
  | creditoExtraordinarioOSuplemento
  /-- [LGP 51.e] Incorporaciones. -/
  | incorporacion
  deriving DecidableEq, Repr

/-- [LGP 51] La ley tasa las cinco figuras del artículo, en el orden en que las enumera. -/
def figurasDelArt51 : List FiguraDeModificacion :=
  [.transferencia, .generacion, .ampliacion, .creditoExtraordinarioOSuplemento, .incorporacion]

/-- [LGP 51] Son cinco figuras: fuera de ellas no se modifican los créditos iniciales. -/
theorem hay_cinco_figuras : figurasDelArt51.length = 5 := rfl

/-- Una modificación de créditos propuesta. -/
structure ModificacionPropuesta where
  /-- Figura del art. 51 en que encaja; `none` si no encaja en ninguna. -/
  figura : Option FiguraDeModificacion := none
  deriving Repr

/-- [LGP 51] La modificación solo cabe si encaja en una de las cinco figuras tasadas. -/
def ModificacionPropuesta.cabeEnLaLey (m : ModificacionPropuesta) : Prop :=
  m.figura.isSome = true

instance (m : ModificacionPropuesta) : Decidable m.cabeEnLaLey :=
  inferInstanceAs (Decidable (_ = true))

example : ({ figura := some .transferencia } : ModificacionPropuesta).cabeEnLaLey := by decide
/-- Una modificación que no encaja en ninguna figura del art. 51 no cabe en la ley. -/
example : ¬ ({ figura := none } : ModificacionPropuesta).cabeEnLaLey := by decide

/-- [LGP 51] Sin figura tasada no hay modificación de los créditos iniciales. -/
theorem sin_figura_tasada_no_hay_modificacion (m : ModificacionPropuesta) (h : m.figura = none) :
    ¬ m.cabeEnLaLey := by
  intro hc
  unfold ModificacionPropuesta.cabeEnLaLey at hc
  rw [h] at hc
  exact Bool.noConfusion hc

/-! ### Transferencias de crédito (art. 52)
-/

/-- Naturaleza económica de un crédito ([LGP 52.1.a]). -/
inductive NaturalezaEconomica where
  /-- Operaciones corrientes. -/
  | operacionesCorrientes
  /-- Operaciones de capital. -/
  | operacionesDeCapital
  /-- Operaciones financieras. -/
  | operacionesFinancieras
  deriving DecidableEq, Repr

/-- Transferencia de crédito, con lo que el art. 52 mira para admitirla o prohibirla. -/
structure Transferencia where
  origen : NaturalezaEconomica
  destino : NaturalezaEconomica
  seccionOrigen : Nat
  seccionDestino : Nat
  /-- [LGP 52.1.b] Los créditos pertenecen al programa de contratación centralizada. -/
  contratacionCentralizada : Bool := false
  /-- [LGP 52.2] Se realiza como consecuencia de una reorganización administrativa o de un traspaso
  de competencias a comunidades autónomas. -/
  reorganizacionOTraspaso : Bool := false
  /-- [LGP 52.2] Se deriva de convenios o acuerdos de colaboración entre departamentos ministeriales,
  órganos del Estado con secciones diferenciadas u organismos autónomos. -/
  convenioDeColaboracion : Bool := false
  /-- [LGP 52.2] Se efectúa para dar cumplimiento a la Ley del Patrimonio Histórico Español. -/
  patrimonioHistorico : Bool := false
  /-- [LGP 52.2] Se realiza desde el programa de imprevistos. -/
  desdeElProgramaDeImprevistos : Bool := false
  /-- [LGP 52.1.c] El crédito de origen es extraordinario o se ha suplementado o ampliado en el
  ejercicio. -/
  origenExtraordinarioOSuplementado : Bool := false
  /-- [LGP 52.1.c] Concurre la excepción del párrafo segundo: créditos ampliables de las entidades
  del sistema de la Seguridad Social o sección 06 Deuda Pública. -/
  excepcionDelApartado1c : Bool := false
  /-- [LGP 52.1.d] En el ámbito de la Seguridad Social, el crédito minorado es ampliable. -/
  seguridadSocialYAmpliable : Bool := false
  /-- [LGP 52.1.d] La transferencia financia otro crédito ampliable. -/
  financiaOtroAmpliable : Bool := false
  /-- [LGP 52.3] La transferencia crea o aumenta un crédito destinado a subvenciones nominativas. -/
  subvencionNominativa : Bool := false
  /-- [LGP 52.3] La subvención es conforme con la Ley General de Subvenciones o se trata de
  subvenciones o aportaciones a otros entes del sector público. -/
  conformeConLaLeyDeSubvenciones : Bool := false
  deriving Repr

/-- [LGP 52.1.a] No pueden realizarse desde créditos para operaciones financieras al resto de los
créditos, ni desde créditos para operaciones de capital a créditos para operaciones corrientes. El
traspaso entre créditos para operaciones financieras no va «al resto de los créditos» y no está
prohibido. -/
def Transferencia.respetaLaNaturalezaEconomica (t : Transferencia) : Prop :=
  ¬ (t.origen = .operacionesFinancieras ∧ t.destino ≠ .operacionesFinancieras) ∧
    ¬ (t.origen = .operacionesDeCapital ∧ t.destino = .operacionesCorrientes)

instance (t : Transferencia) : Decidable t.respetaLaNaturalezaEconomica :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGP 52.1.b] No pueden realizarse entre créditos de distintas secciones presupuestarias, salvo
que se trate de créditos del programa de contratación centralizada. -/
def Transferencia.respetaLasSecciones (t : Transferencia) : Prop :=
  t.seccionOrigen = t.seccionDestino ∨ t.contratacionCentralizada = true

instance (t : Transferencia) : Decidable t.respetaLasSecciones :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 52.1.c] No minoran créditos extraordinarios ni créditos que se hayan suplementado o
ampliado en el ejercicio, salvo la excepción del párrafo segundo. -/
def Transferencia.noMinoraExtraordinarios (t : Transferencia) : Prop :=
  t.origenExtraordinarioOSuplementado = false ∨ t.excepcionDelApartado1c = true

instance (t : Transferencia) : Decidable t.noMinoraExtraordinarios :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 52.1.d] En el ámbito de las entidades del sistema de la Seguridad Social no pueden minorarse
créditos ampliables salvo para financiar otros créditos ampliables. -/
def Transferencia.respetaLosAmpliables (t : Transferencia) : Prop :=
  t.seguridadSocialYAmpliable = false ∨ t.financiaOtroAmpliable = true

instance (t : Transferencia) : Decidable t.respetaLosAmpliables :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 52.3] En ningún caso las transferencias pueden crear créditos destinados a subvenciones
nominativas o aumentar los ya existentes, salvo que sean conformes con la Ley General de
Subvenciones o se trate de subvenciones o aportaciones a otros entes del sector público. -/
def Transferencia.respetaLasSubvencionesNominativas (t : Transferencia) : Prop :=
  t.subvencionNominativa = false ∨ t.conformeConLaLeyDeSubvenciones = true

instance (t : Transferencia) : Decidable t.respetaLasSubvencionesNominativas :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGP 52.2] Supuestos exceptuados de las restricciones del apartado 1: reorganización
administrativa o traspaso de competencias, convenios o acuerdos de colaboración, cumplimiento de la
Ley del Patrimonio Histórico Español y transferencias desde el programa de imprevistos. -/
def Transferencia.estaExceptuada (t : Transferencia) : Prop :=
  t.reorganizacionOTraspaso = true ∨ t.convenioDeColaboracion = true ∨
    t.patrimonioHistorico = true ∨ t.desdeElProgramaDeImprevistos = true

instance (t : Transferencia) : Decidable t.estaExceptuada :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

/-- [LGP 52.1] [LGP 52.2] [LGP 52.3] La transferencia es válida si respeta las cuatro restricciones
del apartado 1 o está en un supuesto exceptuado del apartado 2 y, en todo caso, no incurre en la
prohibición del apartado 3. -/
def Transferencia.esValida (t : Transferencia) : Prop :=
  (t.estaExceptuada ∨ (t.respetaLaNaturalezaEconomica ∧ t.respetaLasSecciones ∧
      t.noMinoraExtraordinarios ∧ t.respetaLosAmpliables)) ∧
    t.respetaLasSubvencionesNominativas

instance (t : Transferencia) : Decidable t.esValida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Transferencia de capital a capital dentro de la misma sección. -/
def transferenciaCapitalACapital : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesDeCapital,
    seccionOrigen := 12, seccionDestino := 12 }

/-- Transferencia entre créditos para operaciones financieras, del capítulo 8 al capítulo 8. -/
def transferenciaEntreFinancieras : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 12 }

/-- Transferencia desde operaciones financieras a operaciones corrientes. -/
def transferenciaDesdeFinancieras : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12 }

/-- Transferencia de operaciones de capital a operaciones corrientes. -/
def transferenciaCapitalACorriente : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12 }

/-- Transferencia corriente entre dos secciones distintas. -/
def transferenciaEntreSecciones : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13 }

/-- La misma transferencia, con créditos del programa de contratación centralizada. -/
def transferenciaDeContratacionCentralizada : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13, contratacionCentralizada := true }

/-- Transferencia que minora un crédito suplementado en el ejercicio. -/
def transferenciaQueMinoraSuplementado : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, origenExtraordinarioOSuplementado := true }

/-- Reorganización administrativa que traspasa créditos financieros a corrientes entre secciones. -/
def transferenciaPorReorganizacion : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13, reorganizacionOTraspaso := true }

/-- Reorganización administrativa que crea además una subvención nominativa. -/
def transferenciaPorReorganizacionConSubvencion : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13, reorganizacionOTraspaso := true,
    subvencionNominativa := true }

/-- Una transferencia de capital a capital dentro de la misma sección es válida ([LGP 52.1]). -/
example : transferenciaCapitalACapital.esValida := by decide
/-- Una transferencia entre créditos para operaciones financieras es válida: el art. 52.1.a solo
prohíbe las que van al resto de los créditos ([LGP 52.1.a]). -/
example : transferenciaEntreFinancieras.esValida := by decide
/-- Una transferencia desde operaciones financieras al resto está prohibida ([LGP 52.1.a]). -/
example : ¬ transferenciaDesdeFinancieras.esValida := by decide
/-- Una transferencia de capital a corriente está prohibida ([LGP 52.1.a]). -/
example : ¬ transferenciaCapitalACorriente.esValida := by decide
/-- Entre secciones distintas está prohibida ([LGP 52.1.b]). -/
example : ¬ transferenciaEntreSecciones.esValida := by decide
/-- Salvo que sean créditos del programa de contratación centralizada ([LGP 52.1.b]). -/
example : transferenciaDeContratacionCentralizada.esValida := by decide
/-- Minorar un crédito suplementado en el ejercicio está prohibido ([LGP 52.1.c]). -/
example : ¬ transferenciaQueMinoraSuplementado.esValida := by decide
/-- Una reorganización administrativa levanta las restricciones del apartado 1 ([LGP 52.2]). -/
example : transferenciaPorReorganizacion.esValida := by decide
/-- Pero no la prohibición del apartado 3, que rige en todo caso ([LGP 52.3]). -/
example : ¬ transferenciaPorReorganizacionConSubvencion.esValida := by decide

/-- [LGP 52.1.a] Una transferencia desde operaciones financieras al resto de los créditos no respeta
la naturaleza económica. -/
theorem desde_operaciones_financieras_no_respeta (t : Transferencia)
    (ho : t.origen = .operacionesFinancieras) (hd : t.destino ≠ .operacionesFinancieras) :
    ¬ t.respetaLaNaturalezaEconomica :=
  fun hr => hr.1 ⟨ho, hd⟩

/-- [LGP 52.1.a] Entre créditos para operaciones financieras sí se respeta la naturaleza económica:
la prohibición alcanza solo a las que van al resto de los créditos. -/
theorem entre_operaciones_financieras_respeta (t : Transferencia)
    (ho : t.origen = .operacionesFinancieras) (hd : t.destino = .operacionesFinancieras) :
    t.respetaLaNaturalezaEconomica := by
  refine ⟨?_, ?_⟩
  · rintro ⟨-, h2⟩
    exact h2 hd
  · rintro ⟨h1, h2⟩
    rw [ho] at h1
    exact absurd h1 (by decide)

/-- [LGP 52.1.a] Una transferencia de capital a corriente nunca respeta la naturaleza económica. -/
theorem de_capital_a_corriente_prohibida (t : Transferencia)
    (ho : t.origen = .operacionesDeCapital) (hd : t.destino = .operacionesCorrientes) :
    ¬ t.respetaLaNaturalezaEconomica :=
  fun hr => hr.2 ⟨ho, hd⟩

/-- [LGP 52.1.b] Sin contratación centralizada, dos secciones distintas no admiten transferencia. -/
theorem entre_secciones_distintas_prohibida (t : Transferencia)
    (h : t.seccionOrigen ≠ t.seccionDestino) (hc : t.contratacionCentralizada = false) :
    ¬ t.respetaLasSecciones := by
  intro hr
  rcases hr with hs | hcc
  · exact h hs
  · rw [hc] at hcc
    exact Bool.noConfusion hcc

/-- [LGP 52.2] La reorganización administrativa levanta las restricciones del apartado 1. -/
theorem la_reorganizacion_levanta_las_restricciones (t : Transferencia)
    (h : t.reorganizacionOTraspaso = true) (hs : t.respetaLasSubvencionesNominativas) :
    t.esValida :=
  ⟨Or.inl (Or.inl h), hs⟩

/-- [LGP 52.3] La prohibición de crear o aumentar subvenciones nominativas no admite la excepción del
apartado 2 —rige «en ningún caso»—, aunque sí cede en los dos supuestos que el propio apartado 3
exceptúa. -/
theorem la_subvencion_nominativa_no_admite_excepcion (t : Transferencia)
    (hn : t.subvencionNominativa = true) (hnc : t.conformeConLaLeyDeSubvenciones = false) :
    ¬ t.esValida := by
  intro hv
  unfold Transferencia.esValida at hv
  rcases hv.2 with h | h
  · rw [hn] at h
    exact Bool.noConfusion h
  · rw [hnc] at h
    exact Bool.noConfusion h

/-! ### Generaciones de crédito (art. 53)
-/

/-- [LGP 53.2] Ingresos realizados en el propio ejercicio que pueden dar lugar a generaciones de
crédito. -/
inductive IngresoGenerable where
  /-- [LGP 53.2.a] Aportación del Estado a los organismos autónomos o a las entidades con presupuesto
  limitativo, o de estos al Estado u otros, para financiar conjuntamente gastos comprendidos en sus
  fines. -/
  | aportacionParaFinanciarConjuntamente
  /-- [LGP 53.2.b] Ventas de bienes y prestación de servicios. -/
  | ventaDeBienesYPrestacionDeServicios
  /-- [LGP 53.2.c] Enajenaciones de inmovilizado. -/
  | enajenacionDeInmovilizado
  /-- [LGP 53.2.d] Reembolsos de préstamos. -/
  | reembolsoDePrestamos
  /-- [LGP 53.2.e] Ingresos legalmente afectados a la realización de actuaciones determinadas. -/
  | ingresosLegalmenteAfectados
  /-- [LGP 53.2.f] Ingresos por reintegros de pagos indebidos realizados con cargo a créditos del
  presupuesto corriente. -/
  | reintegroDePagosIndebidos
  /-- Cualquier otro ingreso. -/
  | otroIngreso
  deriving DecidableEq, Repr

/-- [LGP 53.2] Solo los ingresos de las letras a) a f) dan lugar a generaciones. -/
def PermiteGeneracion : IngresoGenerable → Prop
  | .otroIngreso => False
  | _ => True

instance : DecidablePred PermiteGeneracion := fun i => by
  cases i <;> simp only [PermiteGeneracion] <;> infer_instance

example : PermiteGeneracion .ventaDeBienesYPrestacionDeServicios := by decide
example : PermiteGeneracion .reintegroDePagosIndebidos := by decide
/-- Un ingreso no tasado no genera crédito ([LGP 53.2]). -/
example : ¬ PermiteGeneracion .otroIngreso := by decide

/-- Generación de crédito ([LGP 53.2], [LGP 53.3], [LGP 53.4]). -/
structure Generacion where
  ingreso : IngresoGenerable
  /-- [LGP 53.3] El ingreso se ha realizado; en los organismos autónomos y la Seguridad Social basta
  el reconocimiento del derecho o el compromiso firme de aportación. -/
  ingresoRealizadoOReconocidoElDerecho : Bool := false
  /-- [LGP 53.4] El crédito incrementado cubre gastos de la misma naturaleza que los que originaron
  el ingreso. -/
  mismaNaturalezaEconomica : Bool := true
  deriving Repr

/-- [LGP 53.2] [LGP 53.3] [LGP 53.4] La generación es válida si el ingreso está tasado, ya se ha
realizado o reconocido y el crédito incrementado es de la misma naturaleza económica. -/
def Generacion.esValida (g : Generacion) : Prop :=
  PermiteGeneracion g.ingreso ∧ g.ingresoRealizadoOReconocidoElDerecho = true ∧
    g.mismaNaturalezaEconomica = true

instance (g : Generacion) : Decidable g.esValida :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Generación por reembolso de préstamos ya realizado. -/
def generacionPorReembolso : Generacion :=
  { ingreso := .reembolsoDePrestamos, ingresoRealizadoOReconocidoElDerecho := true }

/-- Generación por reembolso de préstamos todavía no ingresado. -/
def generacionSinIngreso : Generacion := { ingreso := .reembolsoDePrestamos }

/-- Generación por un ingreso no tasado. -/
def generacionPorIngresoNoTasado : Generacion :=
  { ingreso := .otroIngreso, ingresoRealizadoOReconocidoElDerecho := true }

/-- Generación por venta de bienes imputada a un crédito de otra naturaleza económica. -/
def generacionDeOtraNaturaleza : Generacion :=
  { ingreso := .ventaDeBienesYPrestacionDeServicios,
    ingresoRealizadoOReconocidoElDerecho := true, mismaNaturalezaEconomica := false }

example : generacionPorReembolso.esValida := by decide
/-- Sin el ingreso realizado no hay generación ([LGP 53.3]). -/
example : ¬ generacionSinIngreso.esValida := by decide
/-- Un ingreso no tasado no genera crédito aunque se haya realizado ([LGP 53.2]). -/
example : ¬ generacionPorIngresoNoTasado.esValida := by decide
/-- La generación por venta de bienes exige un crédito de la misma naturaleza ([LGP 53.4]). -/
example : ¬ generacionDeOtraNaturaleza.esValida := by decide

/-- [LGP 53.3] La generación exige que se haya efectuado el ingreso que la justifica. -/
theorem sin_ingreso_no_hay_generacion (g : Generacion)
    (h : g.ingresoRealizadoOReconocidoElDerecho = false) : ¬ g.esValida := by
  intro hv
  unfold Generacion.esValida at hv
  rw [h] at hv
  exact Bool.noConfusion hv.2.1

/-- [LGP 53.2] Un ingreso no tasado no da lugar a generación de crédito. -/
theorem el_ingreso_no_tasado_no_genera (g : Generacion) (h : g.ingreso = .otroIngreso) :
    ¬ g.esValida := by
  intro hv
  unfold Generacion.esValida at hv
  rw [h] at hv
  exact hv.1

/-! ### Créditos extraordinarios y suplementos de crédito (art. 55)
-/

/-- [LGP 55.1] Vía de financiación de un crédito extraordinario o suplemento de crédito. -/
inductive FinanciacionDeCredito where
  /-- [LGP 55.1.a] Baja en los créditos del Fondo de Contingencia. -/
  | bajaEnElFondoDeContingencia
  /-- [LGP 55.1.a] Baja en otros créditos no financieros. -/
  | bajaEnOtrosCreditosNoFinancieros
  /-- [LGP 55.1.b] Deuda Pública. -/
  | deudaPublica
  /-- [LGP 55.1.b] Baja en otros créditos de la misma naturaleza. -/
  | bajaEnOtrosCreditosFinancieros
  deriving DecidableEq, Repr

/-- [LGP 55.1] Si la necesidad surge en operaciones no financieras del presupuesto se financia con
baja en el Fondo de Contingencia o en otros créditos no financieros; si surge en operaciones
financieras, con Deuda Pública o con baja en otros créditos de la misma naturaleza. -/
def financiacionAdmisible (n : NaturalezaEconomica) : FinanciacionDeCredito → Prop
  | .bajaEnElFondoDeContingencia =>
      match n with
      | .operacionesFinancieras => False
      | _ => True
  | .bajaEnOtrosCreditosNoFinancieros =>
      match n with
      | .operacionesFinancieras => False
      | _ => True
  | .deudaPublica =>
      match n with
      | .operacionesFinancieras => True
      | _ => False
  | .bajaEnOtrosCreditosFinancieros =>
      match n with
      | .operacionesFinancieras => True
      | _ => False

instance (n : NaturalezaEconomica) (f : FinanciacionDeCredito) :
    Decidable (financiacionAdmisible n f) := by
  cases n <;> cases f <;> simp only [financiacionAdmisible] <;> infer_instance

example : financiacionAdmisible .operacionesCorrientes .bajaEnElFondoDeContingencia := by decide
example : financiacionAdmisible .operacionesFinancieras .deudaPublica := by decide
/-- Un gasto corriente no se financia con Deuda Pública ([LGP 55.1.a]). -/
example : ¬ financiacionAdmisible .operacionesCorrientes .deudaPublica := by decide
/-- Una operación financiera no se financia con baja en créditos no financieros ([LGP 55.1.b]). -/
example : ¬ financiacionAdmisible .operacionesFinancieras .bajaEnOtrosCreditosNoFinancieros := by
  decide

/-- Crédito extraordinario o suplemento de crédito del Estado ([LGP 55.2], [LGP 55.3]). -/
structure CreditoExtraordinario where
  necesidad : NaturalezaEconomica
  financiacion : FinanciacionDeCredito
  /-- Atiende obligaciones de ejercicios anteriores. -/
  deEjerciciosAnteriores : Bool := false
  /-- En el ejercicio de procedencia se anuló crédito. -/
  seAnuloCreditoEnElEjercicioDeProcedencia : Bool := false
  deriving Repr

/-- [LGP 55.2] [LGP 55.3] Exige proyecto de ley a las Cortes: los que afectan a operaciones
financieras, los que se financian con baja en otros créditos y los que atienden obligaciones de
ejercicios anteriores sin que se anulara crédito en el de procedencia. El resto, financiado con el
Fondo de Contingencia, lo autoriza el Consejo de Ministros. -/
def CreditoExtraordinario.exigeProyectoDeLey (c : CreditoExtraordinario) : Prop :=
  c.necesidad = .operacionesFinancieras ∨ c.financiacion = .deudaPublica ∨
    c.financiacion = .bajaEnOtrosCreditosFinancieros ∨
      c.financiacion = .bajaEnOtrosCreditosNoFinancieros ∨
        (c.deEjerciciosAnteriores = true ∧ c.seAnuloCreditoEnElEjercicioDeProcedencia = false)

instance (c : CreditoExtraordinario) : Decidable c.exigeProyectoDeLey :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _ ∨ _))

/-- Crédito extraordinario corriente financiado con el Fondo de Contingencia. -/
def extraordinarioConFondo : CreditoExtraordinario :=
  { necesidad := .operacionesCorrientes, financiacion := .bajaEnElFondoDeContingencia }

/-- Crédito extraordinario corriente financiado con baja en otros créditos no financieros. -/
def extraordinarioConBajaEnOtrosCreditos : CreditoExtraordinario :=
  { necesidad := .operacionesCorrientes, financiacion := .bajaEnOtrosCreditosNoFinancieros }

/-- Crédito extraordinario para obligaciones de ejercicios anteriores sin crédito anulado. -/
def extraordinarioDeEjerciciosAnteriores : CreditoExtraordinario :=
  { necesidad := .operacionesCorrientes, financiacion := .bajaEnElFondoDeContingencia,
    deEjerciciosAnteriores := true }

/-- El mismo crédito, con crédito anulado en el ejercicio de procedencia. -/
def extraordinarioDeEjerciciosAnterioresConAnulacion : CreditoExtraordinario :=
  { necesidad := .operacionesCorrientes, financiacion := .bajaEnElFondoDeContingencia,
    deEjerciciosAnteriores := true, seAnuloCreditoEnElEjercicioDeProcedencia := true }

/-- Crédito extraordinario que afecta a operaciones financieras del presupuesto. -/
def extraordinarioFinanciero : CreditoExtraordinario :=
  { necesidad := .operacionesFinancieras, financiacion := .deudaPublica }

/-- Financiado con el Fondo de Contingencia para obligaciones del propio ejercicio, basta el acuerdo
del Consejo de Ministros ([LGP 55.3]). -/
example : ¬ extraordinarioConFondo.exigeProyectoDeLey := by decide
/-- Con baja en otros créditos hace falta proyecto de ley ([LGP 55.2.b]). -/
example : extraordinarioConBajaEnOtrosCreditos.exigeProyectoDeLey := by decide
/-- Obligaciones de ejercicios anteriores sin crédito anulado: proyecto de ley aunque se financien con
el Fondo ([LGP 55.2.a]). -/
example : extraordinarioDeEjerciciosAnteriores.exigeProyectoDeLey := by decide
/-- Si se anuló crédito en el ejercicio de procedencia, el Consejo de Ministros puede autorizarlo
([LGP 55.3]). -/
example : ¬ extraordinarioDeEjerciciosAnterioresConAnulacion.exigeProyectoDeLey := by decide
/-- Un crédito extraordinario que afecta a operaciones financieras exige ley ([LGP 55.2.c]). -/
example : extraordinarioFinanciero.exigeProyectoDeLey := by decide

/-- [LGP 55.1] La Deuda Pública solo financia necesidades que surjan en operaciones financieras. -/
theorem la_deuda_publica_solo_financia_operaciones_financieras (n : NaturalezaEconomica)
    (h : n ≠ .operacionesFinancieras) : ¬ financiacionAdmisible n .deudaPublica := by
  cases n with
  | operacionesCorrientes => decide
  | operacionesDeCapital => decide
  | operacionesFinancieras => exact absurd rfl h

/-- [LGP 55.2.c] Todo crédito extraordinario que afecte a operaciones financieras exige proyecto de
ley. -/
theorem las_operaciones_financieras_exigen_ley (c : CreditoExtraordinario)
    (h : c.necesidad = .operacionesFinancieras) : c.exigeProyectoDeLey :=
  Or.inl h

/-- [LGP 55.2.b] Financiar con baja en otros créditos no financieros exige proyecto de ley. -/
theorem la_baja_en_otros_creditos_exige_ley (c : CreditoExtraordinario)
    (h : c.financiacion = .bajaEnOtrosCreditosNoFinancieros) : c.exigeProyectoDeLey :=
  Or.inr (Or.inr (Or.inr (Or.inl h)))

/-! ### Incorporaciones de crédito (art. 58)
-/

/-- [LGP 58] Remanentes de crédito del ejercicio anterior que pueden incorporarse a los créditos de un
ejercicio. -/
inductive SupuestoDeIncorporacion where
  /-- [LGP 58.a] Cuando así lo disponga una norma de rango legal. -/
  | normaConRangoLegal
  /-- [LGP 58.b] Los procedentes de las generaciones del art. 53.2 en sus párrafos a) y e). -/
  | generacionPorAportacionOIngresosAfectados
  /-- [LGP 58.c] Los derivados de retenciones para financiar créditos extraordinarios o suplementos
  cuyo pago se anticipó y cuyas leyes quedaron pendientes al final del ejercicio. -/
  | retencionesParaCreditosExtraordinarios
  /-- [LGP 58.d] Los que resulten de créditos extraordinarios y suplementos concedidos por norma con
  rango de ley en el último mes del ejercicio anterior. -/
  | creditosExtraordinariosDelUltimoMes
  /-- Cualquier otro remanente. -/
  | fueraDeSupuesto
  deriving DecidableEq, Repr

/-- [LGP 58] No obstante la anulación de los créditos no afectados del art. 49, los remanentes se
incorporan solo en los cuatro supuestos tasados. -/
def SePuedeIncorporar : SupuestoDeIncorporacion → Prop
  | .fueraDeSupuesto => False
  | _ => True

instance : DecidablePred SePuedeIncorporar := fun s => by
  cases s <;> simp only [SePuedeIncorporar] <;> infer_instance

example : SePuedeIncorporar .normaConRangoLegal := by decide
example : SePuedeIncorporar .creditosExtraordinariosDelUltimoMes := by decide
/-- Un remanente de crédito corriente no afectado se anula y no se incorpora ([LGP 49.2],
[LGP 58]). -/
example : ¬ SePuedeIncorporar .fueraDeSupuesto := by decide

/-- [LGP 58] Fuera de los cuatro supuestos tasados el remanente no se incorpora. -/
theorem el_remanente_no_tasado_no_se_incorpora (s : SupuestoDeIncorporacion)
    (h : SePuedeIncorporar s) : s ≠ .fueraDeSupuesto := by
  intro hs
  rw [hs] at h
  exact h

/-! ### Anticipos de Tesorería (art. 60.1)
-/

/-- [LGP 60.1] Límite máximo de los anticipos de Tesorería en cada ejercicio: el 1 % de los créditos
autorizados al Estado por la Ley de Presupuestos Generales del Estado. -/
def porcentajeAnticiposDeTesoreria : Porcentaje := 1

/-- [LGP 60.1] Límite máximo de los anticipos de Tesorería en el ejercicio. -/
def limiteAnticiposDeTesoreria (creditosAutorizados : Centimos) : Centimos :=
  aplicarPorcentaje creditosAutorizados porcentajeAnticiposDeTesoreria

/-- [LGP 60.1] Los anticipos de Tesorería concedidos en el ejercicio no superan el 1 % de los
créditos autorizados. -/
def anticiposDeTesoreriaDentroDelLimite (creditosAutorizados anticipos : Centimos) : Prop :=
  anticipos ≤ limiteAnticiposDeTesoreria creditosAutorizados

instance (c a : Centimos) : Decidable (anticiposDeTesoreriaDentroDelLimite c a) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : anticiposDeTesoreriaDentroDelLimite (euros 100000) (euros 1000) := by decide
/-- Un anticipo del 2 % de los créditos autorizados excede el límite del art. 60.1. -/
example : ¬ anticiposDeTesoreriaDentroDelLimite (euros 100000) (euros 2000) := by decide

/-- [LGP 60.1] Los anticipos de Tesorería nunca exceden los créditos autorizados al Estado. -/
theorem los_anticipos_de_tesoreria_caben_en_los_creditos (creditos : Centimos) :
    limiteAnticiposDeTesoreria creditos ≤ creditos := by
  unfold limiteAnticiposDeTesoreria porcentajeAnticiposDeTesoreria
  exact porcentaje_no_supera_el_importe creditos 1 (by decide)

/-! ### Fases del procedimiento de gestión del gasto (art. 73)
-/

/-- [LGP 73.1] Fases del procedimiento de la gestión de los gastos. -/
inductive Fase where
  /-- [LGP 73.2] Aprobación del gasto: autoriza la realización del gasto reservando el crédito. -/
  | aprobacion
  /-- [LGP 73.3] Compromiso de gasto: acto con relevancia jurídica frente a terceros. -/
  | compromiso
  /-- [LGP 73.4] Reconocimiento de la obligación: declara la existencia de un crédito exigible. -/
  | reconocimientoDeLaObligacion
  /-- [LGP 73.1.d] Ordenación del pago. -/
  | ordenacionDelPago
  /-- [LGP 73.1.e] Pago material. -/
  | pagoMaterial
  deriving DecidableEq, Repr

/-- [LGP 73.1] Orden de las fases del procedimiento. -/
def Fase.orden : Fase → Nat
  | .aprobacion => 1
  | .compromiso => 2
  | .reconocimientoDeLaObligacion => 3
  | .ordenacionDelPago => 4
  | .pagoMaterial => 5

/-- [LGP 73.1] Recorre la secuencia comprobando que ninguna fase precede a la anterior. -/
def fasesEnOrdenDesde : Nat → List Fase → Bool
  | _, [] => true
  | anterior, f :: resto => (anterior ≤ f.orden) && fasesEnOrdenDesde f.orden resto

/-- [LGP 73.1] Una secuencia de fases respeta el orden del apartado 1 si ninguna va antes que la que
la precede. No exige recorrer todas: [LGP 73.7] permite acumular en un solo acto las fases precisas
cuando la naturaleza de la operación o gasto lo determine. -/
def fasesEnOrden : List Fase → Bool
  | [] => true
  | f :: resto => fasesEnOrdenDesde f.orden resto

/-- La secuencia completa A-D-O-P respeta el orden del art. 73.1. -/
example : fasesEnOrden [.aprobacion, .compromiso, .reconocimientoDeLaObligacion,
    .ordenacionDelPago, .pagoMaterial] = true := by decide
/-- Comprometer antes de aprobar invierte el orden del art. 73.1. -/
example : fasesEnOrden [.compromiso, .aprobacion] = false := by decide
/-- Reconocer la obligación sin compromiso previo invierte el orden del art. 73.1. -/
example : fasesEnOrden [.aprobacion, .reconocimientoDeLaObligacion, .compromiso] = false := by decide
/-- Ordenar el pago antes de reconocer la obligación invierte el orden del art. 73.1. -/
example : fasesEnOrden [.aprobacion, .ordenacionDelPago, .reconocimientoDeLaObligacion] = false :=
  by decide
/-- [LGP 73.7] Cuando la naturaleza de la operación lo determine se acumulan en un solo acto las fases
precisas: no hace falta recorrer las intermedias, basta con no invertir el orden. -/
example : fasesEnOrden [.aprobacion, .ordenacionDelPago] = true := by decide

/-- [LGP 73.1] El compromiso es posterior a la aprobación. -/
theorem el_compromiso_va_despues_de_la_aprobacion :
    Fase.aprobacion.orden < Fase.compromiso.orden := by decide

/-- [LGP 73.1] El reconocimiento de la obligación va después del compromiso: no se reconoce una
obligación sin compromiso previo. -/
theorem el_reconocimiento_va_despues_del_compromiso :
    Fase.compromiso.orden < Fase.reconocimientoDeLaObligacion.orden := by decide

/-- [LGP 73.1] Una secuencia que empieza por el compromiso no respeta el orden del apartado 1. -/
theorem sin_aprobacion_no_hay_orden : fasesEnOrden [.compromiso, .aprobacion] = false := by decide

/-- [LGP 73.7] La acumulación de fases no autoriza a invertir su orden: saltarse el compromiso y
reconocer la obligación antes de él sigue sin respetar el art. 73.1. -/
theorem acumular_fases_no_permite_invertirlas :
    fasesEnOrden [.aprobacion, .reconocimientoDeLaObligacion, .compromiso] = false := by decide

/-! ### Pagos indebidos y reintegros (art. 77)
-/

/-- [LGP 77.1] Un pago con cargo a la Hacienda Pública estatal. -/
structure Pago where
  importePagado : Centimos
  /-- Importe consignado en el acto o documento que reconoció el derecho del acreedor. -/
  importeReconocido : Centimos
  /-- Concurre derecho de cobro frente a la Administración respecto de ese pago. -/
  tieneDerechoDeCobro : Bool := true
  /-- El pago se realizó por error material, aritmético o de hecho. -/
  errorMaterialAritmeticoODeHecho : Bool := false
  deriving Repr

/-- [LGP 77.1] Es pago indebido el que se realiza por error material, aritmético o de hecho, en favor
de persona en quien no concurra derecho alguno de cobro frente a la Administración con respecto a
dicho pago o en cuantía que excede de la consignada en el acto o documento que reconoció el derecho
del acreedor. -/
def Pago.esIndebido (p : Pago) : Prop :=
  p.errorMaterialAritmeticoODeHecho = true ∧
    (p.tieneDerechoDeCobro = false ∨ p.importeReconocido < p.importePagado)

instance (p : Pago) : Decidable p.esIndebido :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGP 77.2] El perceptor de un pago indebido queda obligado a su restitución: todo lo percibido si
no tenía derecho de cobro, y el exceso si se pagó de más. -/
def Pago.cuantiaARestituir (p : Pago) : Centimos :=
  if p.esIndebido then
    if p.tieneDerechoDeCobro then p.importePagado - p.importeReconocido else p.importePagado
  else 0

/-- Pago por error aritmético de 1200 euros sobre un derecho reconocido de 1000. -/
def pagoIndebidoPorExceso : Pago :=
  { importePagado := euros 1200, importeReconocido := euros 1000,
    errorMaterialAritmeticoODeHecho := true }

/-- Pago por error a quien carece de derecho de cobro. -/
def pagoIndebidoSinDerecho : Pago :=
  { importePagado := euros 1200, importeReconocido := euros 1000, tieneDerechoDeCobro := false,
    errorMaterialAritmeticoODeHecho := true }

/-- Pago correcto de lo reconocido. -/
def pagoCorrecto : Pago := { importePagado := euros 1000, importeReconocido := euros 1000 }

/-- Exceso de pago sin error material, aritmético ni de hecho. -/
def excesoDePagoSinError : Pago :=
  { importePagado := euros 1200, importeReconocido := euros 1000 }

/-- Un pago por error aritmético que excede lo reconocido se restituye en el exceso ([LGP 77.1],
[LGP 77.2]). -/
example : pagoIndebidoPorExceso.cuantiaARestituir = euros 200 := by decide
/-- Sin derecho de cobro se restituye todo lo percibido ([LGP 77.2]). -/
example : pagoIndebidoSinDerecho.cuantiaARestituir = euros 1200 := by decide
/-- Un pago correcto no se restituye ([LGP 77.1]). -/
example : pagoCorrecto.cuantiaARestituir = 0 := by decide
/-- El exceso sin error material, aritmético ni de hecho no es pago indebido ([LGP 77.1]). -/
example : excesoDePagoSinError.cuantiaARestituir = 0 := by decide

/-- [LGP 77.1] Sin error material, aritmético o de hecho no hay pago indebido del art. 77.1. -/
theorem sin_error_no_hay_pago_indebido (p : Pago)
    (h : p.errorMaterialAritmeticoODeHecho = false) : ¬ p.esIndebido := by
  intro hi
  unfold Pago.esIndebido at hi
  rw [h] at hi
  exact Bool.noConfusion hi.1

/-- [LGP 77.2] Pagado de más a quien tenía derecho, se restituye exactamente el exceso. -/
theorem el_pago_indebido_se_restituye_en_el_exceso (p : Pago) (hi : p.esIndebido)
    (hd : p.tieneDerechoDeCobro = true) :
    p.cuantiaARestituir = p.importePagado - p.importeReconocido := by
  unfold Pago.cuantiaARestituir
  rw [ite_eq_left hi, ite_eq_left hd]

/-- [LGP 77.2] Sin derecho de cobro se restituye la totalidad de lo percibido. -/
theorem sin_derecho_de_cobro_se_restituye_todo (p : Pago) (hi : p.esIndebido)
    (hd : p.tieneDerechoDeCobro = false) : p.cuantiaARestituir = p.importePagado := by
  unfold Pago.cuantiaARestituir
  rw [ite_eq_left hi]
  exact ite_eq_right (by rw [hd]; exact Bool.false_ne_true)

/-- [LGP 77.2] Un pago que no es indebido no se restituye. -/
theorem el_pago_correcto_no_se_restituye (p : Pago) (h : ¬ p.esIndebido) :
    p.cuantiaARestituir = 0 := by
  unfold Pago.cuantiaARestituir
  exact ite_eq_right h

/-! ### Anticipos de caja fija (art. 78)
-/

/-- [LGP 78.3] Ámbito cuyo porcentaje limita la cuantía global de los anticipos de caja fija. -/
inductive AmbitoDeAnticipos where
  /-- El límite general de cada ministerio u organismo autónomo. -/
  | general
  /-- La Agencia Española de Cooperación Internacional. -/
  | agenciaDeCooperacionInternacional
  /-- Las indemnizaciones por razón del servicio del artículo 23 del programa 222A «Seguridad
  ciudadana» del Ministerio del Interior. -/
  | indemnizacionesPorRazonDelServicioDelInterior
  deriving DecidableEq, Repr

/-- [LGP 78.3] Porcentaje máximo de los anticipos de caja fija sobre el capítulo destinado a gastos
corrientes en bienes y servicios: el 7 % general, el 14 % de la Agencia Española de Cooperación
Internacional y el 10 % de las indemnizaciones por razón del servicio del programa 222A. -/
def porcentajeAnticiposDeCajaFija : AmbitoDeAnticipos → Porcentaje
  | .general => 7
  | .agenciaDeCooperacionInternacional => 14
  | .indemnizacionesPorRazonDelServicioDelInterior => 10

/-- [LGP 78.3] Límite de la cuantía global de los anticipos de caja fija. La base es el capítulo
destinado a gastos corrientes en bienes y servicios del presupuesto vigente en cada momento; para el
incremento del 10 % del Ministerio del Interior la ley toma los créditos del artículo 23,
«indemnizaciones por razón del servicio», del programa 222A, de modo que en ese ámbito el parámetro
son esos créditos y no el capítulo entero. -/
def limiteAnticiposDeCajaFija (ambito : AmbitoDeAnticipos) (creditosDelCapitulo : Centimos) :
    Centimos :=
  aplicarPorcentaje creditosDelCapitulo (porcentajeAnticiposDeCajaFija ambito)

/-- [LGP 78.3] La cuantía global de los anticipos de caja fija no supera el porcentaje que corresponde
al ámbito. -/
def anticiposDeCajaFijaAdmisibles (ambito : AmbitoDeAnticipos) (creditosDelCapitulo anticipos :
    Centimos) : Prop :=
  anticipos ≤ limiteAnticiposDeCajaFija ambito creditosDelCapitulo

instance (a : AmbitoDeAnticipos) (c x : Centimos) :
    Decidable (anticiposDeCajaFijaAdmisibles a c x) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : anticiposDeCajaFijaAdmisibles .general (euros 100000) (euros 7000) := by decide
/-- Un 8 % supera el límite general del art. 78.3. -/
example : ¬ anticiposDeCajaFijaAdmisibles .general (euros 100000) (euros 8000) := by decide
/-- La Agencia Española de Cooperación Internacional puede llegar al 14 % ([LGP 78.3]). -/
example : anticiposDeCajaFijaAdmisibles .agenciaDeCooperacionInternacional (euros 100000)
    (euros 14000) := by decide
/-- Las indemnizaciones por razón del servicio del programa 222A, al 10 % ([LGP 78.3]). -/
example : anticiposDeCajaFijaAdmisibles .indemnizacionesPorRazonDelServicioDelInterior
    (euros 100000) (euros 10000) := by decide
/-- Y no al 11 % ([LGP 78.3]). -/
example : ¬ anticiposDeCajaFijaAdmisibles .indemnizacionesPorRazonDelServicioDelInterior
    (euros 100000) (euros 11000) := by decide

/-- [LGP 78.3] El límite general del 7 % es el más bajo de los tres. -/
theorem el_limite_general_es_el_mas_bajo (creditos : Centimos) :
    limiteAnticiposDeCajaFija .general creditos ≤
        limiteAnticiposDeCajaFija .agenciaDeCooperacionInternacional creditos ∧
      limiteAnticiposDeCajaFija .general creditos ≤
        limiteAnticiposDeCajaFija .indemnizacionesPorRazonDelServicioDelInterior creditos := by
  unfold limiteAnticiposDeCajaFija porcentajeAnticiposDeCajaFija
  exact ⟨Nat.div_le_div_right (Nat.mul_le_mul_left creditos (by decide)),
    Nat.div_le_div_right (Nat.mul_le_mul_left creditos (by decide))⟩

/-- [LGP 78.3] Los anticipos de caja fija nunca exceden el capítulo sobre el que se calculan. -/
theorem los_anticipos_de_caja_fija_caben_en_el_capitulo : ∀ (ambito : AmbitoDeAnticipos)
    (creditos : Centimos), limiteAnticiposDeCajaFija ambito creditos ≤ creditos
  | .general, creditos => porcentaje_no_supera_el_importe creditos 7 (by decide)
  | .agenciaDeCooperacionInternacional, creditos =>
      porcentaje_no_supera_el_importe creditos 14 (by decide)
  | .indemnizacionesPorRazonDelServicioDelInterior, creditos =>
      porcentaje_no_supera_el_importe creditos 10 (by decide)

/-! ### Pagos a justificar (art. 79)
-/

/-- [LGP 79.4] Clase de pago a justificar, a efectos del plazo de rendición de la cuenta. -/
inductive ClaseDePagoAJustificar where
  /-- Los pagos a justificar en general. -/
  | general
  /-- Los correspondientes a pagos de expropiaciones. -/
  | expropiacion
  /-- Los correspondientes a pagos en el extranjero. -/
  | enElExtranjero
  deriving DecidableEq, Repr

/-- [LGP 79.4] Plazo de rendición de las cuentas justificativas: tres meses, y seis para los pagos de
expropiaciones y los pagos en el extranjero. -/
def plazoDeRendicion : ClaseDePagoAJustificar → Nat
  | .general => 3
  | .expropiacion => 6
  | .enElExtranjero => 6

/-- [LGP 79.4] Plazo ampliado excepcionalmente por el Ministro: seis meses y doce respectivamente. -/
def plazoDeRendicionAmpliado : ClaseDePagoAJustificar → Nat
  | .general => 6
  | .expropiacion => 12
  | .enElExtranjero => 12

/-- [LGP 79.4] La cuenta se rinde en plazo si no se supera el plazo que corresponde, ampliado o no. -/
def rendicionEnPlazo (clase : ClaseDePagoAJustificar) (meses : Nat) (ampliado : Bool := false) :
    Prop :=
  meses ≤ (if ampliado then plazoDeRendicionAmpliado clase else plazoDeRendicion clase)

instance (c : ClaseDePagoAJustificar) (m : Nat) (a : Bool) :
    Decidable (rendicionEnPlazo c m a) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : rendicionEnPlazo .general 3 := by decide
/-- A los cuatro meses la cuenta de un pago a justificar general está fuera de plazo
([LGP 79.4]). -/
example : ¬ rendicionEnPlazo .general 4 := by decide
/-- Los pagos de expropiaciones tienen seis meses ([LGP 79.4]). -/
example : rendicionEnPlazo .expropiacion 6 := by decide
/-- Y los del extranjero, también seis ([LGP 79.4]). -/
example : rendicionEnPlazo .enElExtranjero 6 := by decide
/-- La ampliación ministerial lleva el plazo general a seis meses ([LGP 79.4]). -/
example : rendicionEnPlazo .general 6 true := by decide
/-- Y no a siete ([LGP 79.4]). -/
example : ¬ rendicionEnPlazo .general 7 true := by decide

/-- [LGP 79.6] Aprobación o reparo de la cuenta por la autoridad competente en los dos meses
siguientes a la fecha de aportación de los documentos justificativos. -/
def aprobacionDeLaCuentaEnPlazo (mesesDesdeLaAportacion : Nat) : Prop :=
  mesesDesdeLaAportacion ≤ 2

instance (m : Nat) : Decidable (aprobacionDeLaCuentaEnPlazo m) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : aprobacionDeLaCuentaEnPlazo 2 := by decide
/-- A los tres meses se incumple el plazo de aprobación o reparo ([LGP 79.6]). -/
example : ¬ aprobacionDeLaCuentaEnPlazo 3 := by decide

/-- [LGP 79.4] El plazo general de rendición es de tres meses. -/
theorem el_plazo_general_de_rendicion_es_de_tres_meses : plazoDeRendicion .general = 3 := rfl

/-- [LGP 79.4] La ampliación excepcional duplica el plazo de rendición. -/
theorem la_ampliacion_duplica_el_plazo (c : ClaseDePagoAJustificar) :
    plazoDeRendicionAmpliado c = 2 * plazoDeRendicion c := by
  cases c <;> rfl

/-- [LGP 79.4] La ampliación solo puede alargar el plazo, nunca acortarlo. -/
theorem la_ampliacion_no_acorta_el_plazo (c : ClaseDePagoAJustificar) :
    plazoDeRendicion c ≤ plazoDeRendicionAmpliado c := by
  cases c <;> decide

/-- [LGP 79.6] Pasados los dos meses, la cuenta está fuera de plazo de aprobación o reparo. -/
theorem la_cuenta_se_aprueba_en_dos_meses (m : Nat) (h : 2 < m) :
    ¬ aprobacionDeLaCuentaEnPlazo m :=
  Nat.not_le_of_gt h

/-! ## Título III. Relaciones financieras con otras administraciones

### Principios generales (art. 85)
-/

/-- [LGP 85] Principios generales de las relaciones financieras derivadas de la aplicación del sistema
de financiación de las comunidades autónomas. -/
inductive PrincipioDeFinanciacion where
  /-- [LGP 85.1] Legalidad: las reglas de cálculo y gestión financiera están en norma con rango de
  ley. -/
  | legalidad
  /-- [LGP 85.2] Dotación presupuestaria: los Presupuestos Generales del Estado contienen los
  créditos necesarios para las transferencias del sistema de financiación. -/
  | dotacionPresupuestaria
  /-- [LGP 85.3] Concesión de anticipos de tesorería a cuenta de los recursos que se deban
  transferir. -/
  | anticiposDeTesoreria
  deriving DecidableEq, Repr

/-- [LGP 85] Los tres principios generales del artículo, en su orden. -/
def principiosDelArt85 : List PrincipioDeFinanciacion :=
  [.legalidad, .dotacionPresupuestaria, .anticiposDeTesoreria]

/-- [LGP 85] Son tres principios. -/
theorem hay_tres_principios : principiosDelArt85.length = 3 := rfl

/-- [LGP 85.3] Los anticipos de tesorería a las comunidades autónomas han de ser reembolsados en el
ejercicio, salvo en los casos y con las condiciones que prevea una norma con rango de ley. -/
def anticipoReembolsableEnElEjercicio (hayNormaConRangoDeLey : Bool) : Prop :=
  hayNormaConRangoDeLey = false

instance (h : Bool) : Decidable (anticipoReembolsableEnElEjercicio h) :=
  inferInstanceAs (Decidable (_ = false))

example : anticipoReembolsableEnElEjercicio false := by decide
/-- Con una norma con rango de ley que lo prevea, el anticipo puede no reembolsarse en el ejercicio
([LGP 85.3]). -/
example : ¬ anticipoReembolsableEnElEjercicio true := by decide

/-- [LGP 85.3] El reembolso en el ejercicio solo se exceptúa por norma con rango de ley. -/
theorem el_anticipo_se_reembolsa_salvo_ley (h : Bool)
    (hh : anticipoReembolsableEnElEjercicio h) : h = false := hh

/-! ### Distribución territorial de créditos (art. 86.2)
-/

/-- [LGP 86.2] Umbral por encima del cual la distribución territorial de créditos a las comunidades
autónomas exige autorización previa del Consejo de Ministros: doce millones de euros. -/
def umbralAutorizacionDelConsejo : Centimos := euros 12000000

/-- [LGP 86.2] Cuando el importe total a distribuir fuera superior a doce millones de euros, debe
recabarse, con carácter previo a la convocatoria de la Conferencia Sectorial, la autorización del
Consejo de Ministros. -/
def exigeAutorizacionDelConsejo (importeTotalADistribuir : Centimos) : Prop :=
  umbralAutorizacionDelConsejo < importeTotalADistribuir

instance (i : Centimos) : Decidable (exigeAutorizacionDelConsejo i) :=
  inferInstanceAs (Decidable (_ < _))

example : exigeAutorizacionDelConsejo (euros 13000000) := by decide
/-- Doce millones exactos no superan el umbral del art. 86.2. -/
example : ¬ exigeAutorizacionDelConsejo (euros 12000000) := by decide
example : ¬ exigeAutorizacionDelConsejo (euros 1000000) := by decide

/-- [LGP 86.2] Partes en que se libran los créditos que corresponda gestionar a cada comunidad
autónoma: por cuartas partes en la segunda quincena natural de cada trimestre, y por doceavas partes
al comienzo del mes cuando la finalidad son prestaciones de carácter personal o social. -/
def partesDelLibramiento (prestacionesDeCaracterPersonalOSocial : Bool) : Nat :=
  if prestacionesDeCaracterPersonalOSocial then 12 else 4

example : partesDelLibramiento false = 4 := by decide
example : partesDelLibramiento true = 12 := by decide

/-- [LGP 86.2] Las prestaciones de carácter personal o social se libran por doceavas partes; el resto,
por cuartas: el triple de libramientos. -/
theorem las_prestaciones_se_libran_por_doceavas :
    partesDelLibramiento true = 3 * partesDelLibramiento false := by decide

/-- [LGP 86.2] La autorización del Consejo de Ministros solo hace falta por encima del umbral. -/
theorem bajo_el_umbral_no_hace_falta_autorizacion (i : Centimos)
    (h : i ≤ umbralAutorizacionDelConsejo) : ¬ exigeAutorizacionDelConsejo i :=
  Nat.not_lt_of_ge h

/-! ### Participación en tributos del Estado y liquidaciones definitivas (arts. 87, 88 y 89)
-/

/-- [LGP 87.1] [LGP 89.1] Carácter ampliable de los créditos para hacer efectivas las liquidaciones
definitivas de la participación de las corporaciones locales en tributos del Estado y de los
destinados a compensar beneficios fiscales. -/
def esAmpliableLaParticipacionEnTributos : Bool := true

example : esAmpliableLaParticipacionEnTributos = true := by decide

/-- [LGP 87.1] [LGP 89.1] El crédito ampliable se incrementa hasta el importe de las obligaciones a
reconocer, sin el límite del crédito inicial. -/
def creditoAmpliado (creditoInicial obligacionesAReconocer : Centimos) : Centimos :=
  max creditoInicial obligacionesAReconocer

example : creditoAmpliado (euros 100) (euros 300) = euros 300 := by decide
/-- El carácter ampliable no reduce el crédito cuando las obligaciones son menores ([LGP 87.1]). -/
example : creditoAmpliado (euros 100) (euros 30) = euros 100 := by decide

/-- [LGP 87.1] El crédito ampliable nunca queda por debajo de las obligaciones a reconocer. -/
theorem el_credito_ampliable_cubre_las_obligaciones (inicial obligaciones : Centimos) :
    obligaciones ≤ creditoAmpliado inicial obligaciones :=
  Nat.le_max_right inicial obligaciones

/-- [LGP 87.1] El crédito ampliable tampoco queda por debajo del crédito inicial. -/
theorem el_credito_ampliable_no_minora_el_inicial (inicial obligaciones : Centimos) :
    inicial ≤ creditoAmpliado inicial obligaciones :=
  Nat.le_max_left inicial obligaciones

/-- [LGP 88.3] Los saldos deudores resultantes de las liquidaciones definitivas, por excesos en las
entregas a cuenta, se reintegran en un período máximo de tres años mediante retenciones trimestrales
equivalentes al 25 % de una entrega mensual. -/
def anyosMaximosDeReintegro : Nat := 3

/-- [LGP 88.3] Retención trimestral equivalente al 25 % de una entrega mensual. -/
def retencionTrimestral (entregaMensual : Centimos) : Centimos :=
  aplicarPorcentaje entregaMensual 25

/-- [LGP 88.3] Retenciones por año: cuatro, una por trimestre. -/
def retencionesPorAnio : Nat := 4

/-- [LGP 88.3] Reintegro que se obtiene en un año con el criterio de retenciones trimestrales. -/
def reintegroAnual (entregaMensual : Centimos) : Centimos :=
  retencionesPorAnio * retencionTrimestral entregaMensual

/-- [LGP 88.3] El saldo deudor se reintegra en un período máximo de tres años. -/
def reintegroEnPlazo (anyos : Nat) : Prop :=
  anyos ≤ anyosMaximosDeReintegro

instance (a : Nat) : Decidable (reintegroEnPlazo a) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : reintegroEnPlazo 3 := by decide
/-- A los cuatro años se excede el período máximo del art. 88.3. -/
example : ¬ reintegroEnPlazo 4 := by decide

/-- Con una entrega mensual de 100 000 euros, la retención trimestral es de 25 000 ([LGP 88.3]). -/
example : retencionTrimestral (euros 100000) = euros 25000 := by decide
/-- Y el reintegro anual, de 100 000 ([LGP 88.3]). -/
example : reintegroAnual (euros 100000) = euros 100000 := by decide

/-- [LGP 88.3] La retención trimestral nunca excede la entrega mensual sobre la que se calcula. -/
theorem la_retencion_no_pasa_de_la_cuarta_parte (entregaMensual : Centimos) :
    retencionTrimestral entregaMensual ≤ entregaMensual := by
  unfold retencionTrimestral
  exact porcentaje_no_supera_el_importe entregaMensual 25 (by decide)

/-- [LGP 88.3] El período de reintegro es de tres años como máximo. -/
theorem el_reintegro_no_pasa_de_tres_anyos (anyos : Nat) (h : 3 < anyos) :
    ¬ reintegroEnPlazo anyos :=
  Nat.not_le_of_gt h

end LeyEspanola.Presupuestaria.HaciendaYPresupuestos
