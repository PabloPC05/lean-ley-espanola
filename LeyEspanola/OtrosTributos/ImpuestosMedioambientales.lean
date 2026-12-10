import LeyEspanola.OtrosTributos.Tipos

/-! # Impuestos medioambientales

Se formalizan los tributos de finalidad ambiental y energética de tres leyes estatales, sobre el
  texto consolidado de `fuentes/`:

* **Ley 7/2022, de 8 de abril, de residuos y suelos contaminados para una economía circular** (en
  las citas, [L7/2022]): `fuentes/es/BOE-A-2022-5809.md`, Título VII (arts. 67 a 97), con el
  impuesto especial sobre los envases de plástico no reutilizables (capítulo I, arts. 67 a 83) y el
  impuesto sobre el depósito de residuos en vertederos, la incineración y la coincineración de
  residuos (capítulo II, arts. 84 a 97).
* **Ley 15/2012, de 27 de diciembre, de medidas fiscales para la sostenibilidad energética** (en las
  citas, [L15/2012]): `fuentes/es/BOE-A-2012-15649.md`, arts. 1 a 27 —impuesto sobre el valor de la
  producción de la energía eléctrica e impuestos sobre la producción de combustible nuclear gastado
  y residuos radiactivos y sobre el almacenamiento de combustible nuclear gastado y residuos
  radiactivos en instalaciones centralizadas— y art. 29, que añade a la Ley de Aguas el canon por
  utilización de las aguas continentales para la producción de energía eléctrica.
* **Ley 16/2013, de 29 de octubre** (en las citas, [L16/2013]): `fuentes/es/BOE-A-2013-11331.md`,
  art. 5, que regula el impuesto sobre los gases fluorados de efecto invernadero.

## Se formaliza

Envases de plástico no reutilizables:
* el ámbito objetivo del art. 68: envases no reutilizables que contengan plástico, con la exclusión
  de los que forman parte integrante de un producto durante toda su vida útil, productos plásticos
  semielaborados y productos que permiten el cierre, la comercialización o la presentación de
  envases no reutilizables ([L7/2022 68.1], [L7/2022 68.3]);
* los cuatro hechos imponibles del art. 72, con la introducción irregular y su acreditación
  ([L7/2022 72.1], [L7/2022 72.2]);
* las cuatro letras de no sujeción del art. 73 y a qué hechos imponibles alcanza cada una
  ([L7/2022 73]);
* las siete letras de exención del art. 75, la declaración previa que exigen las letras a) y g) y el
  umbral de 5 kilogramos al mes de la letra f) ([L7/2022 75]);
* el devengo del art. 74 en sus cuatro supuestos, la presunción de la diferencia en menos de
  existencias —que no crea un devengo propio— y el adelanto por pago anticipado o por factura
  ([L7/2022 74.1] a [L7/2022 74.4]);
* los contribuyentes del art. 76, con el desplazamiento de la obligación de pago cuando no se
  justifica el destino que dio derecho a la exención ([L7/2022 76.1] a [L7/2022 76.3]);
* la base imponible en kilogramos de plástico no reciclado —total menos reciclado certificado— y la
  base reducida a lo incorporado después de un devengo anterior ([L7/2022 77.1], [L7/2022 77.2]);
* el tipo de 0,45 euros por kilogramo y la cuota íntegra ([L7/2022 78], [L7/2022 79]);
* las deducciones de los arts. 80.1 y 80.2, la compensación del exceso en cuatro años y la
  devolución del saldo del último periodo ([L7/2022 80.3], [L7/2022 80.4]);
* las siete letras de devolución del art. 81, distinguiendo importadores y adquirentes no
  contribuyentes ([L7/2022 81.1], [L7/2022 81.2]);
* la gestión del art. 82: periodo de liquidación trimestral o mensual, registro territorial,
  contabilidad y libro registro, representante de los no establecidos, plazo de treinta días
  naturales y contenido de la factura y del certificado ([L7/2022 82.1] a [L7/2022 82.9]);
* las cinco infracciones del art. 83.2, su calificación de graves y sus cinco sanciones —multa fija,
  proporcional con mínimo e incremento por comisión repetida y multa por factura— ([L7/2022 83.2],
  [L7/2022 83.3]).

Depósito de residuos en vertederos, incineración y coincineración:
* el hecho imponible del art. 88 en vertedero, instalación de incineración e instalación de
  coincineración ([L7/2022 88]);
* las seis exenciones del art. 89 ([L7/2022 89]);
* el devengo del art. 90 y los sujetos pasivos del art. 91, con el sustituto que es gestor distinto
  de quien realiza el hecho imponible ([L7/2022 90], [L7/2022 91]);
* la base imponible del art. 92 en toneladas métricas con tres decimales —que el módulo lleva a
  kilogramos sin redondeo—, por cada instalación y con estimación indirecta ([L7/2022 92]);
* las veintiuna cuantías del art. 93.1 —diecinueve líneas de tipo y los dos tipos de la fracción
  inerte—, la regla de la fracción inerte superior al 75 por ciento, el tipo cero de la
  coincineración y el incremento autonómico del art. 93.2 ([L7/2022 93.1], [L7/2022 93.2]);
* la repercusión del art. 94 y sus dos excepciones ([L7/2022 94]);
* la gestión del art. 95: autoliquidación trimestral en los treinta primeros días naturales del mes
  posterior, registro fechado, notificación de la clasificación D10 o R01 y pesaje homologado
  ([L7/2022 95.2] a [L7/2022 95.7]);
* la infracción del art. 96 y la distribución de la recaudación del art. 97 ([L7/2022 96],
  [L7/2022 97]).

Impuesto sobre el valor de la producción de la energía eléctrica:
* el hecho imponible y la producción en barras de central ([L15/2012 4.1], [L15/2012 4.2]);
* los contribuyentes ([L15/2012 5]);
* la base imponible por instalación, con el valor de mercado en las operaciones vinculadas
  ([L15/2012 6.1], [L15/2012 6.2]);
* el periodo impositivo, el devengo, el tipo por tramos y la cuota íntegra ([L15/2012 7],
  [L15/2012 8], [L15/2012 9]);
* la autoliquidación de noviembre, los cuatro pagos fraccionados, el umbral de 500.000 euros, la
  elevación al año, el inicio de actividad, la fijación provisional del valor de la producción y la
  dispensa cuando el tipo es cero ([L15/2012 10.1] a [L15/2012 10.6]).

Impuestos sobre el combustible nuclear gastado y los residuos radiactivos:
* los hechos imponibles del art. 15, con la extracción que no vuelve a gravarse ([L15/2012 15.1],
  [L15/2012 15.2]);
* contribuyentes y responsables solidarios ([L15/2012 16]);
* las bases de los arts. 17 y 18, con la media de las cuatro paradas de recarga en el cese
  definitivo ([L15/2012 17], [L15/2012 18]);
* los tipos de los arts. 17 bis y 18 bis y sus cuotas ([L15/2012 17bis], [L15/2012 18bis]);
* los periodos, devengos y liquidaciones de los arts. 17 ter, 17 quáter, 18 ter y 18 quáter, con los
  pagos fraccionados de junio y diciembre ([L15/2012 17ter], [L15/2012 17quater], [L15/2012 18ter],
  [L15/2012 18quater]);
* el almacenamiento en instalaciones centralizadas: hecho imponible y definiciones, exención,
  contribuyentes, base imponible por diferencias y por volumen introducido, base liquidable con el
  coeficiente K, tipos, periodo, devengo y liquidación ([L15/2012 19] a [L15/2012 26]).

Canon por utilización de las aguas continentales:
* la sujeción, el devengo con el otorgamiento y el mantenimiento anual de la concesión, los
  contribuyentes y la base ([L15/2012 29.1] a [L15/2012 29.4]);
* el tipo del 22 por ciento, la exención de los aprovechamientos de la Administración, la reducción
  del 90 por ciento por potencia y bombeo, y el reparto del 2 y el 98 por ciento ([L15/2012 29.5] a
  [L15/2012 29.8]).

Gases fluorados de efecto invernadero:
* el ámbito objetivo, con hidrofluorocarburos, perfluorocarburos, hexafluoruro de azufre y mezclas
  ([L16/2013 5.2]);
* el hecho imponible, también cuando los gases están incorporados en productos, equipos o aparatos
  ([L16/2013 5.6.1], [L16/2013 5.6.2]);
* las tres letras de no sujeción del art. 5.7, con el umbral de PCA de 150 ([L16/2013 5.7]);
* las seis exenciones del art. 5.8.1 y la acreditación del destino efectivo ([L16/2013 5.8]);
* los cinco devengos del art. 5.9, incluido el del almacenista y la presunción de la diferencia en
  menos de existencias ([L16/2013 5.9]);
* los contribuyentes y demás obligados tributarios ([L16/2013 5.10]);
* la base imponible en kilogramos y las dieciocho presunciones de cantidad por aparato o producto
  ([L16/2013 5.11]);
* el tipo en función del PCA con el tope de 100 euros por kilogramo, el tipo presunto cuando el PCA
  es desconocido y la cuota íntegra ([L16/2013 5.12], [L16/2013 5.13]);
* deducciones, compensación en cuatro años y devoluciones ([L16/2013 5.14], [L16/2013 5.15]);
* la gestión del art. 5.16, las cuatro infracciones del art. 5.17 con sus multas, la comunicación de
  existencias y el régimen sancionador de 2022, y los dos regímenes especiales temporales
  ([L16/2013 5.16] a [L16/2013 5.20]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`): el 22 por ciento es 2200 y el 0,015 euros por punto de PCA, 1,5 céntimos. Las
  cuotas se truncan al céntimo porque ninguna de las tres leyes fija regla de redondeo.
  Caso: 1.000 kilogramos de plástico no reciclado al tipo de 0,45 euros por kilogramo dan 450 euros
  exactos, y 6.000 metros cúbicos de residuos de baja y media actividad en instalación centralizada
  dan 60.000.000 de euros, sin resto.
  Fuente: [L7/2022 78], [L15/2012 17bis], [L15/2012 18bis], [L15/2012 24];
  `LeyEspanola/OtrosTributos/Tipos.lean` (`aplicarPuntosBasicos`).
* El peso se lleva a gramos y el volumen a metros cúbicos enteros, y los tipos por tonelada métrica
  se aplican convirtiendo la tonelada en 1.000 kilogramos; así el art. 92.1 —toneladas métricas «con
  expresión de tres decimales»— resulta exacto, porque la tercera decimal de una tonelada es un
  kilogramo.
  Caso: 1,001 toneladas de residuos municipales en vertedero de no peligrosos son 1.001 kilogramos y
  devengan 40,04 euros, sin ninguna cifra que redondear.
  Fuente: [L7/2022 92.1], [L7/2022 93.1.a.1.º].
* Los supuestos de no sujeción y las exenciones se modelan como hechos que constan en la operación
  (campos booleanos del producto o de la entrega), no como pruebas que haya que aportar; lo que el
  módulo comprueba es a qué hechos imponibles alcanza cada beneficio y qué declaraciones exige.
  Caso: la exención de los envases para medicamentos ([L7/2022 75.a]) alcanza a la fabricación, a la
  importación y a la adquisición intracomunitaria y exige declaración previa del adquirente,
  mientras que la de los envases importados que no superan 5 kilogramos al mes ([L7/2022 75.f]) no
  alcanza a la fabricación y no exige declaración.
  Fuente: [L7/2022 75.a], [L7/2022 75.f], [L16/2013 5.8.2].
* Los devengos se modelan por el hecho que los determina y no por fechas completas: el de la
  fabricación es la primera entrega o el cobro anticipado y el de la adquisición intracomunitaria,
  el día 15 del mes siguiente a la expedición, adelantado a la fecha de la factura si se expide
  antes.
  Caso: una adquisición intracomunitaria expedida el 3 de marzo y facturada el 9 devenga el 9 de
  marzo; facturada el 20, devenga el 15 de marzo.
  Fuente: [L7/2022 74.1], [L7/2022 74.3], [L16/2013 5.9.1], [L16/2013 5.9.3].
* Los plazos que la ley remite a una orden ministerial o a un desarrollo reglamentario no se
  inventan: el módulo formaliza los periodos de liquidación —trimestral, mensual o anual— y deja el
  día de vencimiento como parámetro cuando la ley no lo fija.
  Caso: el módulo dice que el impuesto sobre los envases se liquida por trimestres naturales y que
  el de residuos se autoliquida en los treinta primeros días naturales del mes posterior al
  trimestre, y no dice en qué día vence la autoliquidación del impuesto sobre los gases fluorados.
  Fuente: [L7/2022 82.1], [L7/2022 95.2], [L16/2013 5.16.1], [L16/2013 5.16.2].
* El coeficiente K de reducción de la base liquidable del almacenamiento centralizado
  ([L15/2012 23]) y los factores de reducción de volumen se publican como imagen en el «Boletín
  Oficial del Estado», de modo que el módulo recibe K como coeficiente en milésimas y comprueba lo
  que el texto dice de él: que reduce.
  Caso: con K de 0,5 y una base imponible de 1.000 metros cúbicos, la base liquidable es de 500
  metros cúbicos y la cuota de 5.000.000 de euros.
  Fuente: [L15/2012 23.1], [L15/2012 23.2], [L15/2012 24.1.c].
* La estimación indirecta de la base de los residuos ([L7/2022 92.3]) se modela como una
  determinación alternativa de la misma magnitud, sin reproducir el levantamiento topográfico ni la
  caracterización del residuo, que son medios de prueba.
  Caso: una instalación sin datos de pesaje declara la base por estimación directa y la
  Administración la determina por estimación indirecta; el módulo distingue las dos determinaciones
  y no cambia la cuota con el método.
  Fuente: [L7/2022 92.3].

## Interpretaciones

* El art. 8 de la Ley 15/2012, en el texto consolidado, fija el tipo del 3,5 por ciento con efectos
  de 1 de enero de 2027 y vigencia hasta el 31 de diciembre de 2027, y el 0 por ciento con efectos
  de 1 de enero de 2028 y vigencia indefinida; el tipo anterior a 2027 no consta ya en el texto
  porque la reforma lo sustituyó con efectos de 2027. El módulo lo recibe como parámetro de
  `Criterios`, con el 7 por ciento por defecto, que es el tipo del art. 8 en su redacción original.
  Caso: una instalación con 1.000.000 de euros de base devenga 35.000 euros en 2027, nada desde 2028
  y 70.000 euros en 2026.
  Fuente: [L15/2012 8] y su nota de modificación («Se modifica, con efectos de 1 de enero de 2027,
  por el art. 15 del Real Decreto-ley 18/2026»), en `fuentes/es/BOE-A-2012-15649.md`.
* El art. 83.3.b) de la Ley 7/2022 incrementa en el 25 por ciento «la sanción que corresponda
  conforme a lo señalado en esta letra b)», que incluye el mínimo de 1.000 euros. La bifurcación
  sobre si el incremento se aplica después del mínimo —lectura adoptada— o antes de él queda en
  `Criterios.incrementoSobreElMinimo`.
  Caso: una certificación falsa que habría permitido dejar de ingresar 1.000 euros: con la lectura
  adoptada la sanción es de 1.250 euros y con la otra, de 1.000 euros, porque el 62,5 por ciento de
  1.000 no llega al mínimo.
  Fuente: [L7/2022 83.3.b], donde el incremento se refiere a «la sanción que corresponda» y no al
  porcentaje del 50 por ciento.
* El art. 75.f) de la Ley 7/2022 exime la importación o adquisición intracomunitaria de envases
  «siempre que el peso total del plástico no reciclado contenido en dichos envases objeto de la
  importación o adquisición intracomunitaria no exceda de 5 kilogramos en un mes». La bifurcación
  sobre si el mes se computa por operación o de forma acumulada —lectura adoptada— queda en
  `Criterios.umbralMensualAcumulado`.
  Caso: dos importaciones de 3 kilogramos en el mismo mes: con la lectura acumulada la segunda no
  está exenta, porque el mes suma 6 kilogramos; con la otra, las dos lo están.
  Fuente: [L7/2022 75.f], que mide el límite «en un mes».
* El art. 93.1.a).3.º.2.º de la Ley 7/2022 grava «la parte del residuo inerte» a 3 euros por
  tonelada y «el resto» a 15 cuando el componente inerte supera el 75 por ciento; el texto no dice
  si esa fracción se mide en peso. El módulo la mide en peso y reparte los kilogramos de la entrega
  entre la fracción inerte y el resto.
  Caso: 1.000 kilogramos de residuos eximidos de tratamiento previo con 800 kilogramos de componente
  inerte devengan 5,40 euros —0,80 toneladas a 3 euros y 0,20 a 15— y no los 15 euros del tipo
  general.
  Fuente: [L7/2022 93.1.a.3.º.2.º], donde las dos cuantías se aplican a partes del mismo residuo.
* El art. 22.1.a) y b) de la Ley 15/2012 toma como base «la diferencia» entre lo almacenado al final
  y al inicio del periodo: si la diferencia es negativa no hay base imponible, porque el precepto
  solo grava el incremento del almacenamiento.
  Caso: una instalación que pasa de 100 a 90 kilogramos de metal pesado almacenado tiene base cero y
  no una base negativa.
  Fuente: [L15/2012 22.1.a], [L15/2012 22.1.b].
* El art. 5.12 de la Ley 16/2013 fija el tipo en el resultado de aplicar el coeficiente 0,015 al PCA
  «con el límite máximo de 100 euros por kilogramo»: con un PCA de 6.667 el producto es de 100,005
  euros, que truncado al céntimo da exactamente los 100 euros del tope, y desde un PCA de 6.668 el
  tope acota el resultado.
  Caso: un gas con PCA 6.666 se grava a 99,99 euros por kilogramo, otro con PCA 6.667 a 100 euros y
  otro con PCA 10.000 también a 100 euros, sin superar nunca el tope.
  Fuente: [L16/2013 5.12].
* El art. 29 de la Ley 15/2012 añade a la Ley de Aguas un art. 112 bis cuyo apartado 5 fija el tipo
  del canon en el 22 por ciento. El texto consolidado de la Ley de Aguas no está en `fuentes/` y las
  reformas posteriores del precepto no constan aquí, de modo que el módulo formaliza la cifra que
  figura en el texto disponible.
  Caso: una instalación de 100 MW con 1.000.000 de euros de valor de la energía devenga 220.000
  euros de canon, y 22.000 euros si su potencia es de 50 MW.
  Fuente: [L15/2012 29.5], [L15/2012 29.7].
* El art. 71.1.c) de la Ley 7/2022 y el art. 5.5.1.f) de la Ley 16/2013 definen la importación por
  referencia al territorio aduanero de la Unión, sin enumerar qué territorios quedan fuera de él. El
  módulo toma Canarias, Ceuta y Melilla como territorios no comprendidos en el territorio aduanero
  y, con ello, explica por qué el precepto dedica un número propio a la entrada en Canarias y otro a
  la entrada en Ceuta y Melilla.
  Caso: lo que entra en la Península desde Canarias es importación y lo que entra en Canarias desde
  la Península no lo es.
  Fuente: [L7/2022 71.1.a], que excluye Canarias, Ceuta y Melilla del territorio de aplicación a
  efectos de la adquisición intracomunitaria, y [L7/2022 71.1.c.2.º] y [L7/2022 71.1.c.3.º], que les
  dedican números propios.

## No formalizado

- [L7/2022 67.2] no formalizado: declara la finalidad de fomento de la prevención y del reciclado,
  sin regla comprobable.
- [L7/2022 68.2] no formalizado: remite a la definición de plástico del art. 2.u) de la propia ley,
  que queda fuera del Título VII formalizado aquí.
- [L7/2022 70] no formalizado: cláusula de prevalencia de los tratados y convenios internacionales
  incorporados conforme al art. 96 de la Constitución; no fija una regla propia del tributo.
- [L7/2022 71.2] no formalizado: remite a la normativa de la Unión Europea y estatal sobre los
  productos del ámbito objetivo, sin regla propia.
- [L7/2022 77.3] no formalizado: remite a la norma UNE-EN 15343:2008 y a la acreditación de las
  entidades certificadoras, que son requisitos técnicos y no una regla del tributo; el módulo trata
  la certificación como un dato de la base ([L7/2022 77.1]).
- [L7/2022 84.2] no formalizado: declara la finalidad de fomento de la prevención, sin regla
  comprobable.
- [L7/2022 86] no formalizado: cláusula de prevalencia de los tratados y convenios internacionales.
- [L7/2022 87.2] no formalizado: remite a la normativa sectorial de residuos, sin regla propia.
- [L7/2022 83.1] y [L7/2022 96.1] no formalizado: remiten en bloque a la Ley 58/2003, General
  Tributaria, para la calificación y sanción de las infracciones distintas de las tipificadas en el
  propio precepto; lo tipificado se formaliza ([L7/2022 83.2], [L7/2022 96.2]).
- [L7/2022 83.4] y [L7/2022 96.2] no formalizado en su remisión: la graduación del art. 188 de la
  Ley 58/2003 se aplica a las sanciones de este módulo y no se reproduce.
- [L15/2012 1], [L15/2012 12] no formalizado en su calificación: describen la naturaleza directa y
  real de los tributos, sin consecuencia comprobable distinta de las que se formalizan.
- [L15/2012 3], [L15/2012 14] no formalizado: cláusula de prevalencia de los tratados y convenios
  internacionales.
- [L15/2012 4.3] no formalizado: remite a la normativa del sector eléctrico estatal para los
  conceptos con sustantividad propia.
- [L15/2012 11], [L15/2012 16bis], [L15/2012 27] no formalizado: remiten en bloque a la Ley 58/2003,
  General Tributaria, sin tipificar infracción ni sanción propia.
- [L15/2012 28] no formalizado: modifica la Ley 38/1992, de Impuestos Especiales, cuyo texto
  consolidado no está en `fuentes/`; las modificaciones se formalizan, en su caso, en el módulo de
  impuestos especiales.
- [L15/2012 29.8] no formalizado en su párrafo final: atribuye la gestión y recaudación al Organismo
  de cuenca o a la Agencia Estatal de Administración Tributaria por convenio y las obligaciones de
  suministro de información, que son reglas organizativas; el reparto del 2 y el 98 por ciento sí se
  formaliza ([L15/2012 29.8]).
- [L16/2013 5.1] no formalizado en su calificación: describe la naturaleza indirecta del tributo.
- [L16/2013 5.4] no formalizado: cláusula de prevalencia de los tratados y convenios
  internacionales.
- [L16/2013 5.5.2] no formalizado: remite a la normativa de la Unión Europea y estatal sobre gases
  fluorados para los conceptos con sustantividad propia.
- [L16/2013 5.17.1] no formalizado: remite a la Ley 58/2003 para las infracciones distintas de las
  tipificadas.
- [L16/2013 5.17.4] no formalizado en su remisión: la graduación del art. 188 de la Ley 58/2003 se
  aplica a las sanciones de este módulo y no se reproduce.
- [L16/2013 5.21] no formalizado: habilita a la Ley de Presupuestos Generales del Estado para
  modificar tipos, supuestos de no sujeción, exenciones, deducciones y devoluciones, sin regla
  verificable.
- [L7/2022 71.1.d], [L7/2022 87.1.e] y [L16/2013 5.5.8] no formalizados: definen la oficina gestora
  como el órgano competente según la estructura orgánica de la Agencia Estatal de Administración
  Tributaria, sin regla del tributo.
- [L7/2022 95.1] no formalizado: atribuye la competencia de gestión, liquidación, recaudación e
  inspección a la Agencia Estatal de Administración Tributaria o a las oficinas de las comunidades
  autónomas, que es una regla organizativa.
- [L7/2022 82.2], [L7/2022 95.3], [L16/2013 5.16.2] no formalizados: remiten a una orden de la
  persona titular del Ministerio de Hacienda los modelos, plazos y condiciones de las
  autoliquidaciones; el módulo formaliza el periodo de liquidación y deja el plazo como parámetro
  (ver «Simplificaciones»). -/

namespace LeyEspanola.OtrosTributos.ImpuestosMedioambientales

open LeyEspanola.OtrosTributos

/-! ## Magnitudes y unidades -/

/-- Gramos de plástico o de gas: unidad en la que el módulo lleva las bases imponibles que la ley
  expresa en kilogramos, para no perder los decimales. -/
abbrev Gramos := Nat

/-- Kilogramos: unidad de la base del impuesto sobre el depósito de residuos, que el art. 92.1 fija
  en toneladas métricas con tres decimales. -/
abbrev Kilogramos := Nat

/-- Metros cúbicos: unidad de las bases de los impuestos nucleares sobre residuos radiactivos. -/
abbrev MetrosCubicos := Nat

/-- Tipo por tonelada métrica, en céntimos de euro. -/
abbrev CentimosPorTonelada := Nat

/-- Tipo por kilogramo, en céntimos de euro. -/
abbrev CentimosPorKilogramo := Nat

/-- Tipo por metro cúbico, en céntimos de euro. -/
abbrev CentimosPorMetroCubico := Nat

/-- La aplicación de un porcentaje en puntos básicos no disminuye al crecer el porcentaje. -/
theorem aplicarPuntosBasicos_mono_en_el_porcentaje (importe : Centimos) {p q : PuntosBasicos}
    (h : p ≤ q) : aplicarPuntosBasicos importe p ≤ aplicarPuntosBasicos importe q :=
  Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- Un porcentaje inferior al 100 por ciento no aumenta el importe. -/
theorem aplicarPuntosBasicos_no_aumenta_el_importe (importe : Centimos) {p : PuntosBasicos}
    (h : p ≤ 10000) : aplicarPuntosBasicos importe p ≤ importe := by
  unfold aplicarPuntosBasicos
  rw [Nat.mul_comm importe p]
  exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right importe h)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [L15/2012 8] Tipo del impuesto sobre el valor de la producción de la energía eléctrica para
  los periodos impositivos anteriores a 2027, en puntos básicos. El texto consolidado solo fija el
  3,5 por ciento para 2027 y el 0 por ciento desde 2028, porque la reforma de 2026 sustituyó la
  redacción anterior con efectos de 1 de enero de 2027. Se adopta el 7 por ciento de la redacción
  original.
  Caso: una base de 1.000.000 de euros devenga 70.000 euros en 2026 con el valor por defecto y 0
  euros si el parámetro se fija en 0.
  Fuente: BOE-A-2012-15649, art. 8 y su nota de modificación («Se modifica, con efectos de 1 de
  enero de 2027, por el art. 15 del Real Decreto-ley 18/2026»). -/
  tipoIVPEEAnteriorA2027 : PuntosBasicos := 700
  /-- [L7/2022 83.3.b] Momento en que se aplica el incremento del 25 por ciento por comisión
  repetida de la infracción de certificación falsa o incorrecta. `true` = después de aplicar el
  mínimo de 1.000 euros, de modo que el incremento eleva la sanción ya mínima (lectura adoptada);
  `false` = sobre el porcentaje del 50 por ciento, de modo que el mínimo sigue acotando el
  resultado.
  Caso: una certificación falsa que habría permitido dejar de ingresar 1.000 euros: con `true` la
  sanción es de 1.250 euros y con `false`, de 1.000.
  Fuente: BOE-A-2022-5809, art. 83.3.b), donde el incremento recae sobre «la sanción que corresponda
  conforme a lo señalado en esta letra b)» y no sobre el porcentaje. -/
  incrementoSobreElMinimo : Bool := true
  /-- [L7/2022 75.f] Cómputo del límite de 5 kilogramos de plástico no reciclado al mes en la
  importación o adquisición intracomunitaria de envases. `true` = el límite se computa sobre el
  total del mes, acumulando las operaciones (lectura adoptada); `false` = se computa operación a
  operación.
  Caso: dos importaciones de 3 kilogramos en el mismo mes: con `true` la segunda no está exenta
  porque el mes suma 6 kilogramos y con `false` las dos lo están.
  Fuente: BOE-A-2022-5809, art. 75.f), que mide el límite «en un mes». -/
  umbralMensualAcumulado : Bool := true

/-! ## Territorio de aplicación -/

/-- Territorios con régimen tributario propio a los que las tres leyes remiten. -/
inductive Territorio where
  /-- Territorio en el que rige la ley estatal sin régimen foral. -/
  | regimenComun
  /-- Territorios Históricos del País Vasco (Concierto Económico, Ley 12/2002). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico, Ley 28/1990). -/
  | navarra
  deriving Repr, DecidableEq

/-- [L7/2022 69.1] [L7/2022 85.1] [L15/2012 2.1] [L15/2012 13.1] [L16/2013 5.3.1] Los cinco tributos
  se aplican en todo el territorio español. -/
def SeAplicaEn (_t : Territorio) : Bool := true

/-- [L7/2022 69.2] [L7/2022 85.2] [L15/2012 2.2] [L15/2012 13.2] [L16/2013 5.3.2] La aplicación en
  todo el territorio se entiende sin perjuicio de los regímenes tributarios forales de concierto y
  convenio económico en vigor. -/
def TieneRegimenForal : Territorio → Bool
  | .regimenComun => false
  | .paisVasco => true
  | .navarra => true

theorem los_cinco_tributos_se_aplican_en_todo_el_territorio :
    [Territorio.regimenComun, .paisVasco, .navarra].all SeAplicaEn = true := by
  decide

theorem los_forales_son_paisVasco_y_navarra :
    [Territorio.paisVasco, .navarra].all TieneRegimenForal = true ∧
      TieneRegimenForal .regimenComun = false := by
  decide

/-! ## Operaciones transfronterizas de los impuestos sobre envases y sobre gases ([L7/2022 71],
  [L16/2013 5.5]) -/

/-- Lugares que las definiciones de adquisición intracomunitaria, importación y territorio tercero
  distinguen. -/
inductive Zona where
  /-- Territorio de aplicación del impuesto en la Península y las islas Baleares. -/
  | peninsulaYBaleares
  /-- Canarias, que forma parte del territorio español pero no del territorio de aplicación a
  efectos de las adquisiciones intracomunitarias ni del territorio aduanero de la Unión. -/
  | canarias
  /-- Ceuta y Melilla, con el mismo régimen que Canarias en estas definiciones. -/
  | ceutaYMelilla
  /-- Otro Estado miembro de la Unión Europea, fuera del territorio de aplicación del impuesto. -/
  | otroEstadoMiembro
  /-- Territorio de la unión aduanera que no forma parte del territorio de aplicación del impuesto.
  -/
  | restoUnionAduanera
  /-- Territorio no comprendido en el territorio aduanero de la Unión. -/
  | territoriosTerceros
  deriving Repr, DecidableEq

/-- [L7/2022 69.1] [L7/2022 85.1] [L16/2013 5.3.1] El impuesto se aplica en todo el territorio
  español, Canarias, Ceuta y Melilla incluidas. -/
def EnElTerritorioEspanol : Zona → Bool
  | .peninsulaYBaleares => true
  | .canarias => true
  | .ceutaYMelilla => true
  | _ => false

/-- [L7/2022 71.1.a] [L16/2013 5.5.1.a] La zona es territorio de aplicación a efectos de la
  adquisición intracomunitaria: el territorio español excepto Canarias, Ceuta y Melilla. -/
def EnElTerritorioDeAplicacionDeLasAdquisiciones : Zona → Bool
  | .peninsulaYBaleares => true
  | _ => false

/-- [L7/2022 71.1.c.1.º] Canarias, Ceuta y Melilla quedan fuera del territorio aduanero de la Unión,
  como los territorios terceros. -/
def FueraDelTerritorioAduaneroDeLaUnion : Zona → Bool
  | .territoriosTerceros => true
  | .canarias => true
  | .ceutaYMelilla => true
  | _ => false

/-- [L7/2022 71.1.c.2.º] Otros Estados miembros y resto de la unión aduanera están en el territorio
  aduanero de la Unión pero fuera del territorio de aplicación del impuesto. -/
def EnLaUnionAduaneraFueraDelTerritorioDeAplicacion : Zona → Bool
  | .otroEstadoMiembro => true
  | .restoUnionAduanera => true
  | _ => false

/-- [L7/2022 71.1.a] [L16/2013 5.5.1.a] Es adquisición intracomunitaria la obtención del poder de
  disposición sobre los productos expedidos o transportados al territorio de aplicación desde otro
  Estado miembro. -/
def EsAdquisicionIntracomunitaria (origen destino : Zona) : Bool :=
  origen == .otroEstadoMiembro && EnElTerritorioDeAplicacionDeLasAdquisiciones destino

/-- [L7/2022 71.1.c] [L16/2013 5.5.1.f] Es importación la entrada en el territorio de aplicación
  distinto de Ceuta y Melilla desde territorios no comprendidos en el territorio aduanero de la
  Unión (número 1.º) y la entrada en Canarias —número 2.º— o en Ceuta y Melilla —número 3.º— desde
  territorios aduaneros que no forman parte del territorio de aplicación del impuesto. La Península
  y Baleares quedan fuera de los números 2.º y 3.º porque forman parte de ese territorio de
  aplicación. -/
def EsImportacion (origen destino : Zona) : Bool :=
  match destino with
  | .peninsulaYBaleares => FueraDelTerritorioAduaneroDeLaUnion origen
  | .canarias | .ceutaYMelilla =>
    (FueraDelTerritorioAduaneroDeLaUnion origen && !(origen == .canarias)) ||
      EnLaUnionAduaneraFueraDelTerritorioDeAplicacion origen
  | _ => false

/-- [L7/2022 71.1.a] [L16/2013 5.5.1.m] Es territorio tercero el no comprendido en el ámbito
  territorial de aplicación del impuesto. -/
def EsTerritorioTercero (z : Zona) : Bool := !EnElTerritorioEspanol z

example : EsAdquisicionIntracomunitaria .otroEstadoMiembro .peninsulaYBaleares = true := by decide
example : EsAdquisicionIntracomunitaria .otroEstadoMiembro .canarias = false := by decide
example : EsAdquisicionIntracomunitaria .canarias .peninsulaYBaleares = false := by decide
example : EsAdquisicionIntracomunitaria .restoUnionAduanera .peninsulaYBaleares = false := by decide
example : EsImportacion .otroEstadoMiembro .peninsulaYBaleares = false := by decide
example : EsImportacion .territoriosTerceros .peninsulaYBaleares = true := by decide
example : EsImportacion .canarias .peninsulaYBaleares = true := by decide
example : EsImportacion .ceutaYMelilla .peninsulaYBaleares = true := by decide
example : EsImportacion .otroEstadoMiembro .canarias = true := by decide
example : EsImportacion .restoUnionAduanera .canarias = true := by decide
example : EsImportacion .territoriosTerceros .canarias = true := by decide
example : EsImportacion .ceutaYMelilla .canarias = true := by decide
example : EsImportacion .otroEstadoMiembro .ceutaYMelilla = true := by decide
example : EsImportacion .territoriosTerceros .ceutaYMelilla = true := by decide
example : EsImportacion .canarias .ceutaYMelilla = false := by decide
example : EsImportacion .peninsulaYBaleares .ceutaYMelilla = false := by decide
example : EsImportacion .peninsulaYBaleares .canarias = false := by decide
example : EsImportacion .canarias .canarias = false := by decide
example : EsTerritorioTercero .territoriosTerceros = true := by decide
example : EsTerritorioTercero .canarias = false := by decide

/-- [L7/2022 71.1.a] [L7/2022 71.1.c] Las dos vías de entrada son incompatibles: una operación no es
  a la vez adquisición intracomunitaria e importación. -/
theorem las_dos_vias_de_entrada_son_incompatibles (origen destino : Zona) :
    ¬ (EsAdquisicionIntracomunitaria origen destino = true ∧ EsImportacion origen destino = true) := by
  cases origen <;> cases destino <;> decide

/-- [L7/2022 71.1.a] La expedición desde Canarias a la Península no es adquisición intracomunitaria:
  no viene de otro Estado miembro. -/
theorem desde_canarias_no_hay_adquisicion_intracomunitaria (destino : Zona) :
    EsAdquisicionIntracomunitaria .canarias destino = false := by
  cases destino <;> rfl

/-- [L7/2022 71.1.c.1.º] Lo que entra en la Península desde Canarias, Ceuta, Melilla o un territorio
  tercero es importación, porque sale de un territorio no comprendido en el territorio aduanero de
  la Unión. -/
theorem lo_que_sale_del_territorio_aduanero_es_importacion (origen : Zona)
    (h : FueraDelTerritorioAduaneroDeLaUnion origen = true) :
    EsImportacion origen .peninsulaYBaleares = true := by
  unfold EsImportacion
  rw [h]

/-- [L7/2022 71.1.c.2.º] Lo que entra en Canarias desde Canarias no es importación: no hay entrada.
-/
theorem nada_entra_en_canarias_desde_canarias : EsImportacion .canarias .canarias = false := by
  decide

/-- [L7/2022 71.1.c] La Península y Baleares forman parte del territorio de aplicación con Canarias,
  Ceuta y Melilla, de modo que la expedición entre ellas no es importación. -/
theorem la_peninsula_no_importa_desde_canarias_ni_desde_ceuta :
    EsImportacion .peninsulaYBaleares .canarias = false ∧
      EsImportacion .peninsulaYBaleares .ceutaYMelilla = false := by
  decide

/-! ## Envases de plástico: ámbito objetivo ([L7/2022 68]) -/

/-- [L7/2022 68.1] Clases de producto del ámbito objetivo del impuesto sobre los envases de plástico
  no reutilizables. -/
inductive ClaseDeProducto where
  /-- [L7/2022 68.1.a] Envase no reutilizable que contiene plástico. -/
  | envase
  /-- [L7/2022 68.1.b] Producto plástico semielaborado destinado a la obtención de esos envases. -/
  | semielaborado
  /-- [L7/2022 68.1.c] Producto que contiene plástico destinado a permitir el cierre, la
  comercialización o la presentación de envases no reutilizables. -/
  | cierreComercializacionPresentacion
  deriving Repr, DecidableEq

/-- [L7/2022 68.1] [L7/2022 71.1.e] Producto sobre el que se plantea si está en el ámbito objetivo.
-/
structure Producto where
  /-- Clase del producto. -/
  clase : ClaseDeProducto := .envase
  /-- [L7/2022 68.1.a] El envase contiene plástico, también si lo contiene de forma parcial. -/
  contienePlastico : Bool := true
  /-- [L7/2022 68.1.a] El envase no ha sido concebido, diseñado y comercializado para realizar
  múltiples circuitos o rotaciones ni para ser rellenado o reutilizado con el mismo fin. -/
  noReutilizable : Bool := true
  /-- [L7/2022 68.1.a] El artículo forma parte integrante de un producto, es necesario para
  contenerlo, sustentarlo o preservarlo durante toda su vida útil y todos sus elementos se usan,
  consumen o eliminan conjuntamente con él. -/
  parteIntegranteDelProductoFinal : Bool := false
  /-- [L7/2022 68.1.b] El semielaborado se destina a obtener envases del ámbito objetivo. -/
  destinadoAEnvasesNoReutilizables : Bool := true
  /-- [L7/2022 68.1.c] El producto se destina a permitir el cierre, la comercialización o la
  presentación de envases no reutilizables. -/
  destinadoACierreDeEnvasesNoReutilizables : Bool := true
  deriving Repr, DecidableEq

/-- [L7/2022 68.1] Está en el ámbito objetivo el envase no reutilizable que contiene plástico y no
  es parte integrante del producto final, el semielaborado destinado a esos envases y el producto
  destinado a su cierre, comercialización o presentación. -/
def EnElAmbitoObjetivo (p : Producto) : Bool :=
  match p.clase with
  | .envase =>
    p.contienePlastico && p.noReutilizable && !p.parteIntegranteDelProductoFinal
  | .semielaborado => p.destinadoAEnvasesNoReutilizables
  | .cierreComercializacionPresentacion =>
    p.contienePlastico && p.destinadoACierreDeEnvasesNoReutilizables

/-- [L7/2022 68.3] Cuando el producto está compuesto de más de un material y contiene plástico, se
  grava solo por la cantidad de plástico que contenga: la parte no plástica no entra en la base. -/
def FraccionGravableDeUnProductoCompuesto (gramosDePlasticoNoReciclado gramosDelProducto : Gramos) :
    Gramos :=
  min gramosDePlasticoNoReciclado gramosDelProducto

/-- [L7/2022 68.1.a] Envase no reutilizable que contiene plástico: el producto típico del impuesto.
-/
def envaseDePlastico : Producto := {}

/-- [L7/2022 68.1.a] Envase reutilizable, que no está en el ámbito objetivo. -/
def envaseReutilizable : Producto := { noReutilizable := false }

/-- [L7/2022 68.1.a] Envase que no contiene plástico. -/
def envaseSinPlastico : Producto := { contienePlastico := false }

/-- [L7/2022 68.1.a] Envase que forma parte integrante del producto durante toda su vida útil. -/
def envaseParteIntegrante : Producto := { parteIntegranteDelProductoFinal := true }

/-- [L7/2022 68.1.b] Producto plástico semielaborado destinado a obtener envases no reutilizables.
-/
def semielaboradoParaEnvases : Producto := { clase := .semielaborado }

/-- [L7/2022 68.1.b] Semielaborado que no se destina a obtener envases del ámbito objetivo. -/
def semielaboradoParaOtroUso : Producto :=
  { clase := .semielaborado, destinadoAEnvasesNoReutilizables := false }

/-- [L7/2022 68.1.c] Producto que permite el cierre, la comercialización o la presentación de
  envases no reutilizables. -/
def cierreDeEnvase : Producto := { clase := .cierreComercializacionPresentacion }

/-- [L7/2022 68.1.c] Producto que no se destina al cierre de envases no reutilizables. -/
def cierreParaOtroUso : Producto :=
  { clase := .cierreComercializacionPresentacion, destinadoACierreDeEnvasesNoReutilizables := false }

example : EnElAmbitoObjetivo envaseDePlastico = true := by decide
example : EnElAmbitoObjetivo envaseReutilizable = false := by decide
example : EnElAmbitoObjetivo envaseSinPlastico = false := by decide
example : EnElAmbitoObjetivo envaseParteIntegrante = false := by decide
example : EnElAmbitoObjetivo semielaboradoParaEnvases = true := by decide
example : EnElAmbitoObjetivo semielaboradoParaOtroUso = false := by decide
example : EnElAmbitoObjetivo cierreDeEnvase = true := by decide
example : EnElAmbitoObjetivo cierreParaOtroUso = false := by decide

/-- [L7/2022 68.1.a] El envase que forma parte integrante del producto durante toda su vida útil
  queda fuera del ámbito objetivo. -/
theorem el_envase_parte_integrante_no_esta_en_el_ambito :
    EnElAmbitoObjetivo envaseParteIntegrante = false := by
  decide

/-- [L7/2022 68.3] La fracción gravable de un producto compuesto nunca excede el peso de plástico ni
  el del propio producto. -/
theorem la_fraccion_gravable_no_excede_el_peso (gramosDePlastico gramosDelProducto : Gramos) :
    FraccionGravableDeUnProductoCompuesto gramosDePlastico gramosDelProducto ≤ gramosDePlastico :=
  Nat.min_le_left _ _

/-! ## Envases de plástico: hecho imponible ([L7/2022 72]) -/

/-- [L7/2022 72] Hechos imponibles del impuesto sobre los envases de plástico no reutilizables. -/
inductive HechoImponible where
  /-- [L7/2022 72.1] Fabricación de los productos del ámbito objetivo. -/
  | fabricacion
  /-- [L7/2022 72.1] Importación de los productos del ámbito objetivo. -/
  | importacion
  /-- [L7/2022 72.1] Adquisición intracomunitaria de los productos del ámbito objetivo. -/
  | adquisicionIntracomunitaria
  /-- [L7/2022 72.2] Introducción irregular en el territorio de aplicación. -/
  | introduccionIrregular
  deriving Repr, DecidableEq

/-- [L7/2022 72.2] Hay introducción irregular cuando quien posee, comercializa, transporta o utiliza
  los productos no acredita haber realizado su fabricación, importación o adquisición
  intracomunitaria, ni justifica que los adquirió en el territorio español. -/
def HayIntroduccionIrregular (acreditaFabricacionImportacionOAIC justificaAdquisicionEnEspana : Bool) :
    Bool :=
  !acreditaFabricacionImportacionOAIC && !justificaAdquisicionEnEspana

example : HayIntroduccionIrregular false false = true := by decide
example : HayIntroduccionIrregular true false = false := by decide
example : HayIntroduccionIrregular false true = false := by decide

/-- [L7/2022 71.1.b] No es fabricación la elaboración de envases a partir, exclusivamente, de los
  productos sujetos del art. 68.1.b) y c) o de estos y otros productos que no contengan plástico:
  solo vuelve a haber fabricación si se incorpora plástico nuevo. -/
def HayFabricacionDeEnvases (seElaboraAPartirDeProductosYaSujetos incorporaPlasticoNuevo : Bool) : Bool :=
  !(seElaboraAPartirDeProductosYaSujetos && !incorporaPlasticoNuevo)

example : HayFabricacionDeEnvases true false = false := by decide
example : HayFabricacionDeEnvases true true = true := by decide
example : HayFabricacionDeEnvases false false = true := by decide

/-- [L7/2022 71.1.b] La elaboración de envases a partir de productos ya sujetos no es fabricación,
  salvo que incorpore plástico nuevo: en ese caso vuelve a devengarse el impuesto por lo incorporado
  ([L7/2022 77.1]). -/
theorem la_elaboracion_con_plastico_nuevo_es_fabricacion :
    HayFabricacionDeEnvases true false = false ∧ HayFabricacionDeEnvases true true = true := by
  decide

/-- [L7/2022 72.1] [L7/2022 72.2] La operación está sujeta si el producto está en el ámbito objetivo
  y concurre alguno de los cuatro hechos imponibles, con la introducción irregular cuando la
  acreditación falta. -/
def SujetaAlImpuestoDeEnvases (p : Producto) (hecho : HechoImponible)
    (acreditaProcedencia : Bool) : Bool :=
  EnElAmbitoObjetivo p &&
    match hecho with
    | .introduccionIrregular => HayIntroduccionIrregular acreditaProcedencia false
    | _ => true

example : SujetaAlImpuestoDeEnvases envaseDePlastico .fabricacion true = true := by decide
example : SujetaAlImpuestoDeEnvases envaseDePlastico .introduccionIrregular true = false := by decide
example : SujetaAlImpuestoDeEnvases envaseDePlastico .introduccionIrregular false = true := by decide
example : SujetaAlImpuestoDeEnvases envaseReutilizable .fabricacion true = false := by decide

/-- [L7/2022 72.1] La fabricación, la importación y la adquisición intracomunitaria no dependen de
  la acreditación que exige la introducción irregular. -/
theorem las_tres_vias_ordinarias_no_dependen_de_la_acreditacion (p : Producto) (h : HechoImponible)
    (hno : h ≠ .introduccionIrregular) :
    SujetaAlImpuestoDeEnvases p h true = EnElAmbitoObjetivo p := by
  cases h with
  | introduccionIrregular => exact (hno rfl).elim
  | fabricacion =>
    unfold SujetaAlImpuestoDeEnvases
    cases EnElAmbitoObjetivo p <;> rfl
  | importacion =>
    unfold SujetaAlImpuestoDeEnvases
    cases EnElAmbitoObjetivo p <;> rfl
  | adquisicionIntracomunitaria =>
    unfold SujetaAlImpuestoDeEnvases
    cases EnElAmbitoObjetivo p <;> rfl

/-- [L7/2022 72.2] Sin acreditación, la tenencia de un producto del ámbito objetivo está sujeta como
  introducción irregular. -/
theorem sin_acreditacion_hay_introduccion_irregular (p : Producto)
    (h : EnElAmbitoObjetivo p = true) :
    SujetaAlImpuestoDeEnvases p .introduccionIrregular false = true := by
  unfold SujetaAlImpuestoDeEnvases HayIntroduccionIrregular
  rw [h]
  rfl

/-! ## Envases de plástico: supuestos de no sujeción ([L7/2022 73]) -/

/-- [L7/2022 73] Causas de no sujeción del impuesto sobre los envases. -/
inductive CausaDeNoSujecion where
  /-- [L7/2022 73.a] Los productos han dejado de ser adecuados para su utilización o han sido
  destruidos antes del devengo, con prueba ante la Agencia Estatal de Administración Tributaria. -/
  | inutilidadODestruccionAntesDelDevengo
  /-- [L7/2022 73.b] Los productos se destinan a ser enviados directamente fuera del territorio de
  aplicación, con acreditación de la salida efectiva. -/
  | envioDirectoFueraDelTerritorio
  /-- [L7/2022 73.c] Pinturas, tintas, lacas y adhesivos concebidos para incorporarse a los
  productos del ámbito objetivo. -/
  | pinturasTintasLacasYAdhesivos
  /-- [L7/2022 73.d] Productos que, pudiendo desempeñar funciones de contención, protección y
  manipulación, no están diseñados para entregarse conjuntamente con las mercancías. -/
  | noDisenadoParaEntregarseConLasMercancias
  deriving Repr, DecidableEq

/-- [L7/2022 73] Alcance de cada causa de no sujeción: las letras a) y b) solo cubren la fabricación
  y las letras c) y d) la fabricación, la importación y la adquisición intracomunitaria. La
  introducción irregular no queda cubierta por ninguna. -/
def CausaAplica (causa : CausaDeNoSujecion) : HechoImponible → Bool
  | .fabricacion => true
  | .importacion =>
    match causa with
    | .pinturasTintasLacasYAdhesivos => true
    | .noDisenadoParaEntregarseConLasMercancias => true
    | _ => false
  | .adquisicionIntracomunitaria =>
    match causa with
    | .pinturasTintasLacasYAdhesivos => true
    | .noDisenadoParaEntregarseConLasMercancias => true
    | _ => false
  | .introduccionIrregular => false

example : CausaAplica .inutilidadODestruccionAntesDelDevengo .fabricacion = true := by decide
example : CausaAplica .inutilidadODestruccionAntesDelDevengo .importacion = false := by decide
example : CausaAplica .envioDirectoFueraDelTerritorio .adquisicionIntracomunitaria = false := by decide
example : CausaAplica .pinturasTintasLacasYAdhesivos .adquisicionIntracomunitaria = true := by decide
example : CausaAplica .noDisenadoParaEntregarseConLasMercancias .importacion = true := by decide

/-- [L7/2022 73] La introducción irregular nunca está no sujeta: las cuatro causas del art. 73 se
  refieren a la fabricación, la importación o la adquisición intracomunitaria. -/
theorem la_introduccion_irregular_nunca_esta_no_sujeta (causa : CausaDeNoSujecion) :
    CausaAplica causa .introduccionIrregular = false := by
  cases causa <;> rfl

/-- [L7/2022 73.a] [L7/2022 73.b] Las causas de la inutilidad y del envío directo fuera del
  territorio solo alcanzan a la fabricación. -/
theorem las_causas_de_fabricacion_no_alcanzan_a_la_importacion :
    CausaAplica .inutilidadODestruccionAntesDelDevengo .importacion = false ∧
      CausaAplica .envioDirectoFueraDelTerritorio .importacion = false := by
  decide

/-- [L7/2022 73] La no sujeción exige que el producto esté en el ámbito objetivo y que la causa
  alcance al hecho imponible realizado. -/
def NoSujeta (p : Producto) (hecho : HechoImponible) (causa : CausaDeNoSujecion) : Bool :=
  EnElAmbitoObjetivo p && CausaAplica causa hecho

example : NoSujeta {} .fabricacion .envioDirectoFueraDelTerritorio = true := by decide
example : NoSujeta {} .importacion .envioDirectoFueraDelTerritorio = false := by decide
example : NoSujeta { noReutilizable := false } .fabricacion .envioDirectoFueraDelTerritorio = false := by
  decide

/-- [L7/2022 73] Un producto no sujeto por una causa sigue estando sujeto si el hecho imponible
  queda fuera del alcance de esa causa. -/
theorem la_misma_causa_no_cubre_dos_hechos (p : Producto) (h : EnElAmbitoObjetivo p = true) :
    NoSujeta p .importacion .inutilidadODestruccionAntesDelDevengo = false := by
  unfold NoSujeta
  rw [h]
  rfl

/-! ## Envases de plástico: exenciones ([L7/2022 75]) -/

/-- [L7/2022 75] Exenciones del impuesto sobre los envases de plástico no reutilizables. -/
inductive Exencion where
  /-- [L7/2022 75.a] Envases, semielaborados y productos de cierre destinados a medicamentos,
  productos sanitarios, alimentos para usos médicos especiales, preparados para lactantes de uso
  hospitalario o residuos peligrosos de origen sanitario. -/
  | usosSanitarios
  /-- [L7/2022 75.b] Importación o adquisición intracomunitaria de envases que se introducen
  prestando esas mismas funciones sanitarias. -/
  | envasesImportadosParaUsosSanitarios
  /-- [L7/2022 75.c] Rollos de plástico empleados en las pacas o balas para ensilado de forrajes o
  cereales de uso agrícola o ganadero. -/
  | rollosParaForrajes
  /-- [L7/2022 75.d] Adquisición intracomunitaria reenviada fuera del territorio de aplicación antes
  de terminar el plazo de la autoliquidación. -/
  | adquisicionReenviadaFueraDelTerritorio
  /-- [L7/2022 75.e] Adquisición intracomunitaria que deja de ser adecuada para su utilización o es
  destruida antes de terminar el plazo de la autoliquidación. -/
  | adquisicionInutilizadaODestruida
  /-- [L7/2022 75.f] Importación o adquisición intracomunitaria de envases cuyo plástico no
  reciclado no excede de 5 kilogramos en un mes. -/
  | hastaCincoKilogramosAlMes
  /-- [L7/2022 75.g] Semielaborados y productos de cierre que no se van a destinar a envases del
  ámbito objetivo. -/
  | semielaboradosYCierresParaOtroUso
  deriving Repr, DecidableEq

/-- [L7/2022 75] Hechos imponibles a los que alcanza cada exención. Las letras a), c) y g) cubren la
  fabricación, la importación y la adquisición intracomunitaria; la letra b) la importación y la
  adquisición intracomunitaria; las letras d) y e) solo la adquisición intracomunitaria; y la letra
  f) la importación y la adquisición intracomunitaria. Ninguna alcanza a la introducción irregular.
-/
def ExencionAplica (e : Exencion) : HechoImponible → Bool
  | .introduccionIrregular => false
  | .adquisicionIntracomunitaria => true
  | .fabricacion =>
    match e with
    | .usosSanitarios => true
    | .envasesImportadosParaUsosSanitarios => false
    | .rollosParaForrajes => true
    | .adquisicionReenviadaFueraDelTerritorio => false
    | .adquisicionInutilizadaODestruida => false
    | .hastaCincoKilogramosAlMes => false
    | .semielaboradosYCierresParaOtroUso => true
  | .importacion =>
    match e with
    | .usosSanitarios => true
    | .envasesImportadosParaUsosSanitarios => true
    | .rollosParaForrajes => true
    | .adquisicionReenviadaFueraDelTerritorio => false
    | .adquisicionInutilizadaODestruida => false
    | .hastaCincoKilogramosAlMes => true
    | .semielaboradosYCierresParaOtroUso => true

/-- [L7/2022 75.a] [L7/2022 75.g] Exenciones que exigen recabar del adquirente una declaración
  previa manifestando el destino y conservarla durante el plazo de prescripción del art. 66 de la
  Ley 58/2003. -/
def ExencionExigeDeclaracionPrevia : Exencion → Bool
  | .usosSanitarios => true
  | .semielaboradosYCierresParaOtroUso => true
  | _ => false

/-- [L7/2022 75.a] [L7/2022 75.g] Exenciones cuya efectividad se condiciona a que se acredite el
  destino efectivo de los productos. -/
def ExencionExigeAcreditarElDestino : Exencion → Bool
  | .usosSanitarios => true
  | .semielaboradosYCierresParaOtroUso => true
  | _ => false

/-- [L7/2022 75.d] [L7/2022 75.e] Exenciones cuyo hecho —la salida efectiva o la inutilidad— debe
  probarse ante la Agencia Estatal de Administración Tributaria. -/
def ExencionExigeProbarLaSalidaOLaInutilidad : Exencion → Bool
  | .adquisicionReenviadaFueraDelTerritorio => true
  | .adquisicionInutilizadaODestruida => true
  | _ => false

example : ExencionAplica .usosSanitarios .fabricacion = true := by decide
example : ExencionAplica .usosSanitarios .adquisicionIntracomunitaria = true := by decide
example : ExencionAplica .usosSanitarios .introduccionIrregular = false := by decide
example : ExencionAplica .envasesImportadosParaUsosSanitarios .fabricacion = false := by decide
example : ExencionAplica .envasesImportadosParaUsosSanitarios .importacion = true := by decide
example : ExencionAplica .rollosParaForrajes .fabricacion = true := by decide
example : ExencionAplica .adquisicionReenviadaFueraDelTerritorio .fabricacion = false := by decide
example : ExencionAplica .adquisicionReenviadaFueraDelTerritorio .importacion = false := by decide
example : ExencionAplica .adquisicionInutilizadaODestruida .adquisicionIntracomunitaria = true := by decide
example : ExencionAplica .hastaCincoKilogramosAlMes .fabricacion = false := by decide
example : ExencionAplica .hastaCincoKilogramosAlMes .adquisicionIntracomunitaria = true := by decide
example : ExencionAplica .semielaboradosYCierresParaOtroUso .introduccionIrregular = false := by decide
example : ExencionExigeDeclaracionPrevia .usosSanitarios = true := by decide
example : ExencionExigeDeclaracionPrevia .rollosParaForrajes = false := by decide
example : ExencionExigeProbarLaSalidaOLaInutilidad .adquisicionInutilizadaODestruida = true := by decide
example : ExencionExigeProbarLaSalidaOLaInutilidad .usosSanitarios = false := by decide

/-- [L7/2022 75.f] Umbral de plástico no reciclado de la exención de la letra f): 5 kilogramos. -/
def umbralDeLaExencionDeEnvases : Gramos := 5000

/-- [L7/2022 75.f] El peso del plástico no reciclado no excede de 5 kilogramos en el mes. -/
def NoExcedeElUmbralDeCincoKilogramos (gramosDelMes : Gramos) : Bool :=
  gramosDelMes ≤ umbralDeLaExencionDeEnvases

/-- [L7/2022 75] La exención se aplica al hecho imponible y, en la letra f), solo si el plástico no
  reciclado no excede del umbral mensual. -/
def Exenta (e : Exencion) (hecho : HechoImponible) (gramosDelMes : Gramos) : Bool :=
  ExencionAplica e hecho &&
    match e with
    | .hastaCincoKilogramosAlMes => NoExcedeElUmbralDeCincoKilogramos gramosDelMes
    | _ => true

example : Exenta .hastaCincoKilogramosAlMes .importacion 5000 = true := by decide
example : Exenta .hastaCincoKilogramosAlMes .importacion 5001 = false := by decide
example : Exenta .hastaCincoKilogramosAlMes .importacion 0 = true := by decide
example : Exenta .usosSanitarios .fabricacion 0 = true := by decide

/-- [L7/2022 75.f] El límite de 5 kilogramos es exacto: 5.000 gramos están exentos y 5.001 no. -/
theorem el_umbral_de_cinco_kilogramos_es_exacto :
    NoExcedeElUmbralDeCincoKilogramos 5000 = true ∧
      NoExcedeElUmbralDeCincoKilogramos 5001 = false := by
  decide

/-- [L7/2022 75.f] La exención de los 5 kilogramos no alcanza a la fabricación: la letra f) se
  refiere solo a la importación y a la adquisición intracomunitaria. -/
theorem la_exencion_de_cinco_kilogramos_no_alcanza_a_la_fabricacion (gramos : Gramos) :
    Exenta .hastaCincoKilogramosAlMes .fabricacion gramos = false := by
  unfold Exenta
  rw [show ExencionAplica .hastaCincoKilogramosAlMes (HechoImponible.fabricacion) = false from rfl]
  rfl

/-- [L7/2022 75] Ninguna exención alcanza a la introducción irregular. -/
theorem las_exenciones_no_alcanzan_a_la_introduccion_irregular (e : Exencion) (gramos : Gramos) :
    Exenta e .introduccionIrregular gramos = false := by
  unfold Exenta
  cases e <;> rfl

/-- [L7/2022 75.a] [L7/2022 75.g] Solo las exenciones sanitarias y las de semielaborados y cierres
  para otro uso exigen declaración previa del adquirente. -/
theorem solo_dos_exenciones_exigen_declaracion_previa (e : Exencion)
    (h : ExencionExigeDeclaracionPrevia e = true) :
    e = .usosSanitarios ∨ e = .semielaboradosYCierresParaOtroUso := by
  cases e with
  | usosSanitarios => exact Or.inl rfl
  | envasesImportadosParaUsosSanitarios => exact absurd h (by decide)
  | rollosParaForrajes => exact absurd h (by decide)
  | adquisicionReenviadaFueraDelTerritorio => exact absurd h (by decide)
  | adquisicionInutilizadaODestruida => exact absurd h (by decide)
  | hastaCincoKilogramosAlMes => exact absurd h (by decide)
  | semielaboradosYCierresParaOtroUso => exact Or.inr rfl

/-- [L7/2022 75.f] Cómputo del umbral mensual de la letra f) según el criterio adoptado: sobre el
  total del mes o sobre cada operación. -/
def umbralDeCincoKilogramosCumplido (gramosDeLaOperacion gramosDelMes : Gramos) (c : Criterios := {}) :
    Bool :=
  match c.umbralMensualAcumulado with
  | true => NoExcedeElUmbralDeCincoKilogramos gramosDelMes
  | false => NoExcedeElUmbralDeCincoKilogramos gramosDeLaOperacion

example : umbralDeCincoKilogramosCumplido 3000 6000 = false := by decide
example : umbralDeCincoKilogramosCumplido 3000 6000 { umbralMensualAcumulado := false } = true := by decide
example : umbralDeCincoKilogramosCumplido 3000 3000 = true := by decide

/-- [L7/2022 75.f] Con el cómputo acumulado, dos importaciones de 3 kilogramos en el mismo mes dejan
  fuera de la exención la segunda: el mes suma 6 kilogramos. -/
theorem el_segundo_envio_de_tres_kilogramos_no_esta_exento :
    umbralDeCincoKilogramosCumplido 3000 6000 = false ∧
      umbralDeCincoKilogramosCumplido 3000 6000 { umbralMensualAcumulado := false } = true := by
  decide

/-! ## Envases de plástico: devengo ([L7/2022 74]) -/

/-- [L7/2022 74] Hechos que determinan el devengo del impuesto sobre los envases. -/
inductive MomentoDeDevengo where
  /-- [L7/2022 74.1] Primera entrega o puesta a disposición de los productos fabricados. -/
  | primeraEntregaOPuestaADisposicion
  /-- [L7/2022 74.1] Cobro total o parcial anticipado, por los importes efectivamente percibidos. -/
  | cobroAnticipado
  /-- [L7/2022 74.2] Momento en que habría tenido lugar el devengo de los derechos de importación.
  -/
  | devengoDeLosDerechosDeImportacion
  /-- [L7/2022 74.3] Día 15 del mes siguiente al inicio de la expedición en la adquisición
  intracomunitaria. -/
  | diaQuinceDelMesSiguiente
  /-- [L7/2022 74.3] Fecha de expedición de la factura anterior a ese día 15. -/
  | fechaDeLaFactura
  /-- [L7/2022 74.4] Momento de la introducción irregular. -/
  | introduccionIrregular
  deriving Repr, DecidableEq

/-- [L7/2022 74.1] Se presume, salvo prueba en contrario, que la diferencia en menos de existencias
  de productos fabricados se debe a que han sido entregados o puestos a disposición por el
  fabricante. La presunción no crea un devengo propio —el art. 74.1 solo presume la entrega, a
  diferencia del art. 5.9.1 de la Ley 16/2013, que sí devenga en el descubrimiento— y deja el hecho
  imponible en la primera entrega o puesta a disposición. -/
def DiferenciaEnMenosPresumeEntrega (pruebaEnContrario : Bool) : Bool := !pruebaEnContrario

example : DiferenciaEnMenosPresumeEntrega false = true := by decide
example : DiferenciaEnMenosPresumeEntrega true = false := by decide

/-- [L7/2022 74] El devengo se produce, en cada supuesto, por el hecho que el precepto señala: la
  primera entrega o el cobro anticipado en la fabricación, el devengo de los derechos de importación
  en la importación, el día 15 del mes siguiente o la factura anterior en la adquisición
  intracomunitaria y la introducción irregular en el art. 72.2. -/
def Devengo (hecho : HechoImponible) (pagoAnticipado facturaAnteriorAlDiaQuince : Bool) : MomentoDeDevengo :=
  match hecho with
  | .fabricacion =>
    match pagoAnticipado with
    | true => .cobroAnticipado
    | false => .primeraEntregaOPuestaADisposicion
  | .importacion => .devengoDeLosDerechosDeImportacion
  | .adquisicionIntracomunitaria =>
    match facturaAnteriorAlDiaQuince with
    | true => .fechaDeLaFactura
    | false => .diaQuinceDelMesSiguiente
  | .introduccionIrregular => .introduccionIrregular

example : Devengo .fabricacion false false = .primeraEntregaOPuestaADisposicion := by decide
example : Devengo .fabricacion true false = .cobroAnticipado := by decide
example : Devengo .importacion false false = .devengoDeLosDerechosDeImportacion := by decide
example : Devengo .adquisicionIntracomunitaria false false = .diaQuinceDelMesSiguiente := by decide
example : Devengo .adquisicionIntracomunitaria false true = .fechaDeLaFactura := by decide
example : Devengo .introduccionIrregular false false = .introduccionIrregular := by decide

/-- [L7/2022 74.1] Con una diferencia en menos de existencias y sin prueba en contrario, el hecho
  imponible se imputa a la primera entrega o puesta a disposición del fabricante: el art. 74.1 solo
  presume la entrega y no añade un momento de devengo por el descubrimiento. -/
example : DiferenciaEnMenosPresumeEntrega false = true ∧
    Devengo .fabricacion false false = .primeraEntregaOPuestaADisposicion := by
  decide

/-- [L7/2022 74.1] Si hay pago anticipado, el impuesto se devenga en el cobro y no en la entrega. -/
theorem el_pago_anticipado_adelanta_el_devengo (factura : Bool) :
    Devengo .fabricacion true factura = .cobroAnticipado := by
  cases factura <;> rfl

/-- [L7/2022 74.3] La adquisición intracomunitaria devenga el día 15 del mes siguiente al inicio de
  la expedición, salvo que la factura se expida antes, en cuyo caso devenga en la fecha de la
  factura. -/
theorem la_factura_anterior_adelanta_el_devengo_de_la_adquisicion :
    Devengo .adquisicionIntracomunitaria false true = .fechaDeLaFactura ∧
      Devengo .adquisicionIntracomunitaria false false = .diaQuinceDelMesSiguiente := by
  decide

/-- [L7/2022 74.3] Día del mes en que se devenga la adquisición intracomunitaria: el de la factura
  si se expide antes del día 15 y, en otro caso, el 15. -/
def diaDeDevengoDeLaAdquisicion (diaDeLaFactura : Nat) : Nat :=
  min diaDeLaFactura 15

example : diaDeDevengoDeLaAdquisicion 3 = 3 := by decide
example : diaDeDevengoDeLaAdquisicion 14 = 14 := by decide
example : diaDeDevengoDeLaAdquisicion 15 = 15 := by decide
example : diaDeDevengoDeLaAdquisicion 16 = 15 := by decide
example : diaDeDevengoDeLaAdquisicion 31 = 15 := by decide

/-- [L7/2022 74.3] El devengo de la adquisición intracomunitaria nunca es posterior al día 15. -/
theorem el_devengo_no_es_posterior_al_dia_quince (diaDeLaFactura : Nat) :
    diaDeDevengoDeLaAdquisicion diaDeLaFactura ≤ 15 :=
  Nat.min_le_right _ _

/-- [L7/2022 74.3] Una factura expedida antes del día 15 devenga en su propia fecha. -/
theorem la_factura_anterior_devenga_en_su_fecha (diaDeLaFactura : Nat) (h : diaDeLaFactura ≤ 15) :
    diaDeDevengoDeLaAdquisicion diaDeLaFactura = diaDeLaFactura :=
  Nat.min_eq_left h

/-! ## Envases de plástico: contribuyentes ([L7/2022 76]) -/

/-- [L7/2022 76] Obligado al pago del impuesto sobre los envases. -/
inductive ObligadoAlPago where
  /-- [L7/2022 76.1] Quien realiza la fabricación, la importación o la adquisición intracomunitaria.
  -/
  | quienRealizaElHechoImponible
  /-- [L7/2022 76.2] En la introducción irregular, quien posee, comercializa, transporta o utiliza
  los productos. -/
  | quienPoseeComercializaTransportaOUtiliza
  /-- [L7/2022 76.3] En las irregularidades de la exención por destino, el contribuyente que hizo la
  primera entrega mientras no justifique la recepción. -/
  | contribuyenteQueHizoLaPrimeraEntrega
  /-- [L7/2022 76.3] A partir de la recepción justificada, el adquirente facultado para recibir los
  productos. -/
  | adquirenteFacultadoParaRecibirlos
  deriving Repr, DecidableEq

/-- [L7/2022 76.1] [L7/2022 76.2] [L7/2022 76.3] Quién es contribuyente en cada supuesto. -/
def Contribuyente (hecho : HechoImponible) (recepcionJustificada : Bool) : ObligadoAlPago :=
  match hecho with
  | .introduccionIrregular => .quienPoseeComercializaTransportaOUtiliza
  | _ =>
    match recepcionJustificada with
    | true => .adquirenteFacultadoParaRecibirlos
    | false => .contribuyenteQueHizoLaPrimeraEntrega

example : Contribuyente .fabricacion false = .contribuyenteQueHizoLaPrimeraEntrega := by decide
example : Contribuyente .fabricacion true = .adquirenteFacultadoParaRecibirlos := by decide
example : Contribuyente .introduccionIrregular false =
    .quienPoseeComercializaTransportaOUtiliza := by decide
example : Contribuyente .introduccionIrregular true =
    .quienPoseeComercializaTransportaOUtiliza := by decide

/-- [L7/2022 76.2] En la introducción irregular el contribuyente es quien posee, comercializa,
  transporta o utiliza los productos, no quien los fabricó. -/
theorem en_la_introduccion_irregular_paga_quien_posee (recepcionJustificada : Bool) :
    Contribuyente .introduccionIrregular recepcionJustificada =
      .quienPoseeComercializaTransportaOUtiliza := by
  cases recepcionJustificada <;> rfl

/-- [L7/2022 76.3] La obligación de pago solo pasa al adquirente cuando se justifica la recepción de
  los productos. -/
theorem sin_recepcion_justificada_paga_el_contribuyente (hecho : HechoImponible)
    (h : hecho ≠ .introduccionIrregular) :
    Contribuyente hecho false = .contribuyenteQueHizoLaPrimeraEntrega := by
  cases hecho with
  | introduccionIrregular => exact (h rfl).elim
  | fabricacion => rfl
  | importacion => rfl
  | adquisicionIntracomunitaria => rfl

/-! ## Envases de plástico: base imponible, tipo y cuota ([L7/2022 77], [L7/2022 78], [L7/2022 79])
-/

/-- [L7/2022 77.2] [L7/2022 77.3] Solo computa como reciclado el plástico cuya cantidad está
  certificada por una entidad acreditada; sin esa certificación, todo el plástico es no reciclado.
-/
def gramosDePlasticoRecicladoComputables (gramosCertificados : Gramos) (certificacionAcreditada : Bool) :
    Gramos :=
  match certificacionAcreditada with
  | true => gramosCertificados
  | false => 0

/-- [L7/2022 77.1] [L7/2022 77.2] La base imponible, en gramos, es el plástico no reciclado
  contenido en los productos: el plástico total menos el reciclado computable. -/
def baseImponibleEnvases (gramosDePlastico gramosCertificados : Gramos)
    (certificacionAcreditada : Bool) : Gramos :=
  gramosDePlastico - gramosDePlasticoRecicladoComputables gramosCertificados certificacionAcreditada

/-- [L7/2022 77.1] Cuando a productos por los que ya se devengó el impuesto se incorporan elementos
  de plástico, la base del producto pasa a ser la anterior más lo incorporado. -/
def baseConLaIncorporacionPosterior (gramosDelProducto gramosIncorporados : Gramos) : Gramos :=
  gramosDelProducto + gramosIncorporados

example : baseImponibleEnvases 1000 0 true = 1000 := by decide
example : baseImponibleEnvases 1000 400 true = 600 := by decide
example : baseImponibleEnvases 1000 400 false = 1000 := by decide
example : baseImponibleEnvases 1000 1000 true = 0 := by decide
example : baseImponibleEnvases 1000 1200 true = 0 := by decide

/-- [L7/2022 77.1] La base no excede el plástico contenido en el producto. -/
theorem la_base_no_excede_el_plastico (gramosDePlastico gramosCertificados : Gramos)
    (certificacionAcreditada : Bool) :
    baseImponibleEnvases gramosDePlastico gramosCertificados certificacionAcreditada ≤ gramosDePlastico :=
  Nat.sub_le _ _

/-- [L7/2022 77.2] [L7/2022 77.3] Sin certificación acreditada no hay plástico reciclado y la base
  es todo el plástico del producto. -/
theorem sin_certificacion_la_base_es_todo_el_plastico (gramosDePlastico gramosCertificados : Gramos) :
    baseImponibleEnvases gramosDePlastico gramosCertificados false = gramosDePlastico := by
  unfold baseImponibleEnvases gramosDePlasticoRecicladoComputables
  rw [Nat.sub_zero]

/-- [L7/2022 77.2] Con certificación acreditada, el plástico reciclado se descuenta del total y la
  base es la diferencia. -/
theorem el_reciclado_certificado_se_descuenta (gramosDePlastico gramosCertificados : Gramos) :
    baseImponibleEnvases gramosDePlastico gramosCertificados true =
      gramosDePlastico - gramosCertificados := by
  unfold baseImponibleEnvases gramosDePlasticoRecicladoComputables
  rfl

/-- [L7/2022 77.1] La base del producto al que después se incorporan elementos de plástico solo se
  grava por lo incorporado, no otra vez por el producto ya gravado. -/
theorem la_incorporacion_posterior_solo_grava_lo_incorporado (gramosDelProducto gramosIncorporados :
    Gramos) :
    baseConLaIncorporacionPosterior gramosDelProducto gramosIncorporados - gramosDelProducto =
      gramosIncorporados :=
  Nat.add_sub_cancel_left _ _

/-- [L7/2022 78] Tipo impositivo del impuesto sobre los envases: 0,45 euros por kilogramo, expresado
  en céntimos por kilogramo. -/
def tipoEnvases : CentimosPorKilogramo := 45

theorem el_tipo_es_cuarenta_y_cinco_centimos_por_kilogramo : tipoEnvases = 45 := rfl

/-- [L7/2022 79] La cuota íntegra es la cantidad resultante de aplicar a la base imponible el tipo
  del art. 78, convirtiendo los gramos de la base en kilogramos. -/
def cuotaEnvases (gramos : Gramos) : Centimos :=
  gramos * tipoEnvases / 1000

theorem la_cuota_de_base_cero : cuotaEnvases 0 = 0 := by decide

/-- [L7/2022 79] La cuota íntegra crece con la base imponible. -/
theorem la_cuota_de_envases_es_monotona {a b : Gramos} (h : a ≤ b) : cuotaEnvases a ≤ cuotaEnvases b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right tipoEnvases h)

/-- [L7/2022 78] La cuota nunca supera el producto de la base por el tipo: el reparto trunca al
  céntimo. -/
theorem la_cuota_no_supera_el_producto_de_la_base_por_el_tipo (gramos : Gramos) :
    cuotaEnvases gramos * 1000 ≤ gramos * tipoEnvases :=
  Nat.div_mul_le_self _ _

example : cuotaEnvases 1000 = 45 := by decide
example : cuotaEnvases 2000 = 90 := by decide
example : cuotaEnvases 1000000 = 45000 := by decide
example : cuotaEnvases 22 = 0 := by decide
example : cuotaEnvases 23 = 1 := by decide

/-! ## Envases de plástico: deducciones ([L7/2022 80]) -/

/-- [L7/2022 80.1] [L7/2022 80.2] Deducciones de las cuotas devengadas del impuesto sobre los
  envases. -/
inductive Deduccion where
  /-- [L7/2022 80.1.a] Productos adquiridos y enviados fuera del territorio de aplicación. -/
  | envioFueraDelTerritorioTrasLaAdquisicion
  /-- [L7/2022 80.1.b] Productos que dejan de ser adecuados o son destruidos antes de la primera
  entrega. -/
  | inutilidadODestruccionAntesDeLaPrimeraEntrega
  /-- [L7/2022 80.1.c] Productos devueltos para su destrucción o reincorporación al proceso de
  fabricación, previo reintegro de su importe. -/
  | devolucionParaDestruccionOReincorporacion
  /-- [L7/2022 80.2] Productos fabricados y devueltos al fabricante para su destrucción o
  reincorporación, tras la primera entrega y previo reintegro. -/
  | devolucionAlFabricanteTrasLaPrimeraEntrega
  deriving Repr, DecidableEq

/-- [L7/2022 80.1] Las tres deducciones del apartado 1 se reservan a quien realiza adquisiciones
  intracomunitarias; la del apartado 2, a quien fabrica. -/
def DeduccionAplica (d : Deduccion) : HechoImponible → Bool
  | .adquisicionIntracomunitaria =>
    match d with
    | .devolucionAlFabricanteTrasLaPrimeraEntrega => false
    | _ => true
  | .fabricacion =>
    match d with
    | .devolucionAlFabricanteTrasLaPrimeraEntrega => true
    | _ => false
  | _ => false

example : DeduccionAplica .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria = true := by
  decide
example : DeduccionAplica .envioFueraDelTerritorioTrasLaAdquisicion .fabricacion = false := by decide
example : DeduccionAplica .devolucionAlFabricanteTrasLaPrimeraEntrega .fabricacion = true := by decide
example : DeduccionAplica .devolucionAlFabricanteTrasLaPrimeraEntrega .adquisicionIntracomunitaria =
    false := by decide
example : DeduccionAplica .devolucionParaDestruccionOReincorporacion .importacion = false := by decide

/-- [L7/2022 80.1] [L7/2022 80.2] La deducción exige que el hecho pueda probarse ante la Agencia
  Estatal de Administración Tributaria y que se acredite el pago del impuesto. -/
structure RequisitosDeLaDeduccion where
  /-- [L7/2022 80.1] [L7/2022 80.2] La existencia de los hechos puede probarse por cualquier medio
  admisible en derecho. -/
  pruebaDelHecho : Bool := false
  /-- [L7/2022 80.1] [L7/2022 80.2] Se acredita el pago del impuesto con el documento justificativo.
  -/
  pagoAcreditado : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 80.1] [L7/2022 80.2] La deducción procede con el hecho imponible y los dos requisitos.
-/
def DeduccionProcede (d : Deduccion) (hecho : HechoImponible) (r : RequisitosDeLaDeduccion) : Bool :=
  DeduccionAplica d hecho && r.pruebaDelHecho && r.pagoAcreditado

example : DeduccionProcede .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria
    { pruebaDelHecho := true, pagoAcreditado := true } = true := by decide
example : DeduccionProcede .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria
    { pruebaDelHecho := true } = false := by decide

/-- [L7/2022 80.1] [L7/2022 80.2] La deducción exige el hecho imponible adecuado, la prueba del
  hecho y el pago acreditado: sin cualquiera de los tres no procede. -/
theorem la_deduccion_exige_prueba_y_pago (d : Deduccion) (hecho : HechoImponible)
    (r : RequisitosDeLaDeduccion) (h : DeduccionProcede d hecho r = true) :
    r.pruebaDelHecho = true ∧ r.pagoAcreditado = true := by
  unfold DeduccionProcede at h
  rw [Bool.and_eq_true_iff, Bool.and_eq_true_iff] at h
  exact ⟨h.1.2, h.2⟩

/-- [L7/2022 80.2] Solo el fabricante puede deducir la devolución de los productos que él fabricó.
-/
theorem solo_el_fabricante_deduce_la_devolucion_a_la_fabrica (hecho : HechoImponible)
    (h : hecho ≠ .fabricacion) : DeduccionAplica .devolucionAlFabricanteTrasLaPrimeraEntrega hecho = false := by
  cases hecho with
  | fabricacion => exact (h rfl).elim
  | importacion => rfl
  | adquisicionIntracomunitaria => rfl
  | introduccionIrregular => rfl

/-- [L7/2022 80.3] El exceso de deducciones sobre las cuotas devengadas es compensable. -/
def excesoDeDeducciones (deducciones cuotasDevengadas : Centimos) : Centimos :=
  deducciones - cuotasDevengadas

/-- [L7/2022 80.3] Años durante los que puede compensarse el exceso: cuatro desde la finalización
  del periodo en que se produjo. -/
def aniosParaCompensarElExceso : Nat := 4

/-- [L7/2022 80.3] El exceso puede compensarse en las autoliquidaciones posteriores siempre que no
  hayan transcurrido cuatro años. -/
def CompensableEnPlazo (aniosTranscurridos : Nat) : Prop :=
  aniosTranscurridos ≤ aniosParaCompensarElExceso

instance (aniosTranscurridos : Nat) : Decidable (CompensableEnPlazo aniosTranscurridos) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : CompensableEnPlazo 4 := by decide
example : ¬ CompensableEnPlazo 5 := by decide

theorem la_compensacion_del_exceso_tiene_cuatro_anios (aniosTranscurridos : Nat)
    (h : CompensableEnPlazo aniosTranscurridos) : aniosTranscurridos ≤ 4 := h

/-- [L7/2022 80.3] El exceso compensable no excede las deducciones del periodo. -/
theorem el_exceso_no_excede_las_deducciones (deducciones cuotasDevengadas : Centimos) :
    excesoDeDeducciones deducciones cuotasDevengadas ≤ deducciones :=
  Nat.sub_le _ _

/-- [L7/2022 80.4] Hay saldo a favor cuando las deducciones superan las cuotas devengadas del último
  periodo de liquidación del año natural. -/
def haySaldoAFavor (deducciones cuotasDevengadas : Centimos) : Bool :=
  decide (cuotasDevengadas < deducciones)

example : haySaldoAFavor (euros 5000) (euros 4000) = true := by decide
example : haySaldoAFavor (euros 4000) (euros 4000) = false := by decide
example : haySaldoAFavor (euros 3000) (euros 4000) = false := by decide

/-- [L7/2022 80.4] Hay saldo a favor exactamente cuando las deducciones superan las cuotas
  devengadas. -/
theorem hay_saldo_a_favor_si_y_solo_si (deducciones cuotasDevengadas : Centimos) :
    haySaldoAFavor deducciones cuotasDevengadas = true ↔ cuotasDevengadas < deducciones :=
  decide_eq_true_iff

/-- [L7/2022 80.4] Si las deducciones no superan las cuotas devengadas no hay saldo a favor que
  devolver. -/
theorem sin_exceso_no_hay_saldo_a_favor (deducciones cuotasDevengadas : Centimos)
    (h : deducciones ≤ cuotasDevengadas) : haySaldoAFavor deducciones cuotasDevengadas = false :=
  decide_eq_false_iff_not.mpr (Nat.not_lt_of_le h)

/-! ## Envases de plástico: devoluciones ([L7/2022 81]) -/

/-- [L7/2022 81.1] Causas de devolución del impuesto pagado. -/
inductive Devolucion where
  /-- [L7/2022 81.1.a] Importadores de productos enviados fuera del territorio de aplicación. -/
  | importadorQueReenviaFueraDelTerritorio
  /-- [L7/2022 81.1.b] Importadores de productos que dejan de ser adecuados o son destruidos antes
  de la primera entrega. -/
  | importadorDeProductosInutilizados
  /-- [L7/2022 81.1.c] Importadores de productos devueltos para su destrucción o reincorporación,
  previo reintegro. -/
  | importadorDeProductosDevueltos
  /-- [L7/2022 81.1.d] Adquirentes no contribuyentes que acreditan el envío fuera del territorio. -/
  | adquirenteNoContribuyenteQueReenviaFueraDelTerritorio
  /-- [L7/2022 81.1.e] Adquirentes no contribuyentes que acreditan el destino sanitario. -/
  | adquirenteNoContribuyenteConDestinoSanitario
  /-- [L7/2022 81.1.f] Adquirentes no contribuyentes que acreditan que los productos pueden
  reutilizarse. -/
  | adquirenteNoContribuyenteQueAcreditaLaReutilizacion
  /-- [L7/2022 81.1.g] Adquirentes no contribuyentes de semielaborados y cierres no destinados a
  envases del ámbito objetivo. -/
  | adquirenteNoContribuyenteDeSemielaboradosOCierresParaOtroUso
  deriving Repr, DecidableEq

/-- [L7/2022 81.1] Las tres primeras letras son devoluciones del importador y las cuatro últimas, de
  adquirentes que no ostentan la condición de contribuyentes. -/
def EsDelImportador : Devolucion → Bool
  | .importadorQueReenviaFueraDelTerritorio => true
  | .importadorDeProductosInutilizados => true
  | .importadorDeProductosDevueltos => true
  | _ => false

example : EsDelImportador .importadorDeProductosDevueltos = true := by decide
example : EsDelImportador .adquirenteNoContribuyenteConDestinoSanitario = false := by decide

/-- [L7/2022 81.1] Solicitud de devolución: causa, condición de importador y de contribuyente,
  prueba de los hechos y acreditación del pago. -/
structure SolicitudDeDevolucion where
  /-- Causa de la devolución. -/
  causa : Devolucion := .importadorQueReenviaFueraDelTerritorio
  /-- [L7/2022 81.1.a] [L7/2022 81.1.b] [L7/2022 81.1.c] El solicitante es el importador de los
  productos. -/
  esImportador : Bool := false
  /-- [L7/2022 81.1.d] [L7/2022 81.1.e] [L7/2022 81.1.f] [L7/2022 81.1.g] El solicitante es
  contribuyente del impuesto. -/
  esContribuyente : Bool := false
  /-- [L7/2022 81.2] La existencia de los hechos se prueba por cualquier medio admisible en derecho.
  -/
  hechosProbados : Bool := false
  /-- [L7/2022 81.2] Se acredita el pago del impuesto. -/
  pagoAcreditado : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 81.1] [L7/2022 81.2] La devolución procede con la condición subjetiva de la causa y los
  dos requisitos del apartado 2. -/
def ProcedeLaDevolucion (s : SolicitudDeDevolucion) : Bool :=
  s.hechosProbados && s.pagoAcreditado &&
    match EsDelImportador s.causa with
    | true => s.esImportador
    | false => !s.esContribuyente

/-- [L7/2022 81.1.a] Solicitud del importador que reenvía los productos fuera del territorio. -/
def solicitudDelImportador : SolicitudDeDevolucion :=
  { causa := .importadorQueReenviaFueraDelTerritorio, esImportador := true, hechosProbados := true,
    pagoAcreditado := true }

/-- [L7/2022 81.1.e] Solicitud del adquirente no contribuyente con destino sanitario. -/
def solicitudDelAdquirente : SolicitudDeDevolucion :=
  { causa := .adquirenteNoContribuyenteConDestinoSanitario, hechosProbados := true,
    pagoAcreditado := true }

example : ProcedeLaDevolucion solicitudDelImportador = true := by decide
example : ProcedeLaDevolucion { solicitudDelAdquirente with esContribuyente := true } = false := by decide
example : ProcedeLaDevolucion solicitudDelAdquirente = true := by decide
example : ProcedeLaDevolucion { solicitudDelImportador with pagoAcreditado := false } = false := by decide

/-- [L7/2022 81.1.d] [L7/2022 81.1.e] [L7/2022 81.1.f] [L7/2022 81.1.g] Las devoluciones de los
  adquirentes exigen que no ostenten la condición de contribuyentes. -/
theorem la_devolucion_del_adquirente_exige_no_ser_contribuyente (causa : Devolucion)
    (h : EsDelImportador causa = false) :
    ProcedeLaDevolucion
      { causa := causa, esContribuyente := true, hechosProbados := true, pagoAcreditado := true } =
        false := by
  unfold ProcedeLaDevolucion
  rw [h]
  rfl

/-- [L7/2022 81.2] Sin probar los hechos y acreditar el pago no procede ninguna devolución. -/
theorem la_devolucion_exige_prueba_y_pago (s : SolicitudDeDevolucion)
    (h : ProcedeLaDevolucion s = true) : s.hechosProbados = true := by
  unfold ProcedeLaDevolucion at h
  rw [Bool.and_eq_true_iff, Bool.and_eq_true_iff] at h
  exact h.1.1

/-- [L7/2022 81.1.f] La devolución por reutilización exige que los productos hayan resultado sujetos
  por haber sido concebidos como no reutilizables y que se acredite que pueden reutilizarse. -/
def ProcedeLaDevolucionPorReutilizacion (sujetoPorNoReutilizable acreditaQueSeReutiliza : Bool) : Bool :=
  sujetoPorNoReutilizable && acreditaQueSeReutiliza

example : ProcedeLaDevolucionPorReutilizacion true true = true := by decide
example : ProcedeLaDevolucionPorReutilizacion true false = false := by decide
example : ProcedeLaDevolucionPorReutilizacion false true = false := by decide

/-! ## Envases de plástico: normas generales de gestión ([L7/2022 82]) -/

/-- [L7/2022 82.1] Periodo de liquidación del impuesto sobre los envases. -/
inductive PeriodoDeLiquidacion where
  /-- [L7/2022 82.1] Trimestre natural, regla general. -/
  | trimestral
  /-- [L7/2022 82.1] Mes natural, para los contribuyentes con periodo de liquidación mensual en el
  Impuesto sobre el Valor Añadido. -/
  | mensual
  deriving Repr, DecidableEq

/-- [L7/2022 82.1] El periodo de liquidación es el trimestre natural, salvo que el del Impuesto
  sobre el Valor Añadido sea mensual, en cuyo caso también lo es el de este impuesto. -/
def periodoDeLiquidacionDeEnvases (periodoMensualDeIva : Bool) : PeriodoDeLiquidacion :=
  match periodoMensualDeIva with
  | true => .mensual
  | false => .trimestral

/-- [L7/2022 82.1] Número de periodos de liquidación al año. -/
def periodosAlAnio : PeriodoDeLiquidacion → Nat
  | .trimestral => 4
  | .mensual => 12

example : periodoDeLiquidacionDeEnvases false = .trimestral := by decide
example : periodoDeLiquidacionDeEnvases true = .mensual := by decide
example : periodosAlAnio (periodoDeLiquidacionDeEnvases false) = 4 := by decide
example : periodosAlAnio (periodoDeLiquidacionDeEnvases true) = 12 := by decide

/-- [L7/2022 82.1] El periodo es trimestral salvo el caso del Impuesto sobre el Valor Añadido
  mensual: hay cuatro periodos de liquidación al año o doce, nunca otro número. -/
theorem los_periodos_son_cuatro_o_doce (periodoMensualDeIva : Bool) :
    periodosAlAnio (periodoDeLiquidacionDeEnvases periodoMensualDeIva) = 4 ∨
      periodosAlAnio (periodoDeLiquidacionDeEnvases periodoMensualDeIva) = 12 := by
  cases periodoMensualDeIva with
  | false => exact Or.inl rfl
  | true => exact Or.inr rfl

/-- [L7/2022 82] Obligaciones formales y registrales del impuesto sobre los envases. -/
inductive ObligacionDeEnvases where
  /-- [L7/2022 82.3] Inscripción en el Registro territorial antes del inicio de la actividad. -/
  | inscripcionEnElRegistroTerritorial
  /-- [L7/2022 82.7] El representante de los contribuyentes no establecidos también se inscribe. -/
  | inscripcionDelRepresentante
  /-- [L7/2022 82.4] Contabilidad de los productos y de las materias primas, en soporte informático.
  -/
  | contabilidadDeLosProductos
  /-- [L7/2022 82.5] Libro registro de existencias de las adquisiciones intracomunitarias. -/
  | libroRegistroDeExistencias
  /-- [L7/2022 82.6] Consignación del plástico no reciclado importado en la declaración aduanera. -/
  | consignacionEnLaDeclaracionAduanera
  /-- [L7/2022 82.7] Nombramiento de representante por los contribuyentes no establecidos. -/
  | nombramientoDeRepresentante
  /-- [L7/2022 82.9.a] Repercusión y consignación de datos en la primera venta o entrega. -/
  | repercusionEnLaPrimeraVenta
  /-- [L7/2022 82.9.b] Certificado o factura con los datos del impuesto a petición del adquirente.
  -/
  | certificadoAPeticionDelAdquirente
  deriving Repr, DecidableEq

/-- [L7/2022 82] Las ocho obligaciones nominadas del art. 82. -/
def obligacionesDeEnvases : List ObligacionDeEnvases :=
  [.inscripcionEnElRegistroTerritorial, .inscripcionDelRepresentante, .contabilidadDeLosProductos,
   .libroRegistroDeExistencias, .consignacionEnLaDeclaracionAduanera, .nombramientoDeRepresentante,
   .repercusionEnLaPrimeraVenta, .certificadoAPeticionDelAdquirente]

/-- [L7/2022 82] Cumplimiento de las obligaciones nominadas. -/
def CumpleLasObligacionesDeEnvases (cumplidas : List ObligacionDeEnvases) : Bool :=
  obligacionesDeEnvases.all (fun o => cumplidas.elem o)

theorem las_obligaciones_de_envases_son_ocho : obligacionesDeEnvases.length = 8 := by decide

example : CumpleLasObligacionesDeEnvases obligacionesDeEnvases = true := by decide
example : ¬ (CumpleLasObligacionesDeEnvases [] = true) := by decide

/-- [L7/2022 82.8] Plazo para inscribirse en el Registro territorial: treinta días naturales desde
  la entrada en vigor de la orden reguladora. -/
def diasNaturalesParaInscribirse : Nat := 30

theorem el_plazo_de_inscripcion_es_de_treinta_dias : diasNaturalesParaInscribirse = 30 := rfl

/-- [L7/2022 82.6] En las importaciones se consigna en la declaración aduanera la cantidad de
  plástico no reciclado, en kilogramos, y si resulta aplicable la exención del art. 75.f). -/
structure DeclaracionAduanera where
  /-- Kilogramos de plástico no reciclado importado. -/
  kilogramosDePlasticoNoReciclado : Kilogramos := 0
  /-- La importación se acoge a la exención de los 5 kilogramos. -/
  exencionDeCincoKilogramos : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 82.6] Datos que deben consignarse en la declaración aduanera de importación. -/
def datosQueExigeLaDeclaracionAduanera (_d : DeclaracionAduanera) : Bool := true

example : datosQueExigeLaDeclaracionAduanera { kilogramosDePlasticoNoReciclado := 3 } = true := by decide

/-- [L7/2022 82.9] Datos que la factura o el certificado deben consignar. -/
inductive DatoDeLaFactura where
  /-- [L7/2022 82.9.a.1.º] Importe de las cuotas devengadas. -/
  | importeDeLasCuotasDevengadas
  /-- [L7/2022 82.9.b.1.º] Importe del impuesto satisfecho por los productos. -/
  | importeDelImpuestoSatisfecho
  /-- [L7/2022 82.9.a.2.º] [L7/2022 82.9.b.2.º] Cantidad de plástico no reciclado, en kilogramos. -/
  | kilogramosDePlasticoNoReciclado
  /-- [L7/2022 82.9.a.3.º] Artículo en virtud del cual la venta o entrega resulta exenta. -/
  | articuloDeLaExencion
  deriving Repr, DecidableEq

/-- [L7/2022 82.9] Hay obligación de consignar en la primera venta o entrega tras la fabricación y,
  en los demás supuestos, solo previa solicitud del adquirente y si no se expide factura
  simplificada con el contenido del art. 7.1 del Reglamento de facturación. -/
def hayObligacionDeConsignar (primeraVenta solicitudDelAdquirente facturaSimplificadaDelReglamento :
    Bool) : Bool :=
  primeraVenta || (solicitudDelAdquirente && !facturaSimplificadaDelReglamento)

/-- [L7/2022 82.9] Datos exigidos en cada caso. -/
def datosQueDebeConsignar (primeraVenta solicitudDelAdquirente facturaSimplificadaDelReglamento exenta :
    Bool) : List DatoDeLaFactura :=
  match primeraVenta with
  | true =>
    match exenta with
    | true => [.importeDeLasCuotasDevengadas, .kilogramosDePlasticoNoReciclado, .articuloDeLaExencion]
    | false => [.importeDeLasCuotasDevengadas, .kilogramosDePlasticoNoReciclado]
  | false =>
    match hayObligacionDeConsignar primeraVenta solicitudDelAdquirente facturaSimplificadaDelReglamento with
    | false => []
    | true =>
      match exenta with
      | true => [.articuloDeLaExencion, .kilogramosDePlasticoNoReciclado]
      | false => [.importeDelImpuestoSatisfecho, .kilogramosDePlasticoNoReciclado]

example : datosQueDebeConsignar true false true true =
    [.importeDeLasCuotasDevengadas, .kilogramosDePlasticoNoReciclado, .articuloDeLaExencion] := by decide
example : datosQueDebeConsignar true false true false =
    [.importeDeLasCuotasDevengadas, .kilogramosDePlasticoNoReciclado] := by decide
example : datosQueDebeConsignar false false false false = [] := by decide
example : datosQueDebeConsignar false true false false =
    [.importeDelImpuestoSatisfecho, .kilogramosDePlasticoNoReciclado] := by decide
example : datosQueDebeConsignar false true true false = [] := by decide
example : datosQueDebeConsignar false true false true =
    [.articuloDeLaExencion, .kilogramosDePlasticoNoReciclado] := by decide

/-- [L7/2022 82.9.a] En la primera venta tras la fabricación se consigna siempre el plástico no
  reciclado, haya o no solicitud del adquirente. -/
theorem en_la_primera_venta_siempre_se_consigna_el_plastico (solicitud facturaSimplificada exenta : Bool) :
    (datosQueDebeConsignar true solicitud facturaSimplificada exenta).elem
      .kilogramosDePlasticoNoReciclado = true := by
  cases solicitud <;> cases facturaSimplificada <;> cases exenta <;> rfl

/-- [L7/2022 82.9.b] Sin solicitud del adquirente no hay obligación de consignar nada en los
  supuestos distintos de la primera venta. -/
theorem sin_solicitud_no_se_consigna_nada (facturaSimplificada exenta : Bool) :
    datosQueDebeConsignar false false facturaSimplificada exenta = [] := by
  cases facturaSimplificada <;> cases exenta <;> rfl

/-- [L7/2022 82.9.b] La factura simplificada con el contenido del Reglamento de facturación exime de
  consignar los datos, aunque el adquirente los solicite. -/
theorem la_factura_simplificada_exime (exenta : Bool) :
    datosQueDebeConsignar false true true exenta = [] := by
  cases exenta <;> rfl

/-! ## Envases de plástico: infracciones y sanciones ([L7/2022 83]) -/

/-- [L7/2022 83.2] Infracciones tributarias tipificadas en el impuesto sobre los envases. -/
inductive InfraccionDeEnvases where
  /-- [L7/2022 83.2.a] Falta de inscripción en el Registro territorial. -/
  | faltaDeInscripcion
  /-- [L7/2022 83.2.b] Falta de nombramiento de representante por los contribuyentes no
  establecidos. -/
  | faltaDeRepresentante
  /-- [L7/2022 83.2.c] Certificación falsa o incorrecta del plástico reciclado por la entidad
  acreditada. -/
  | certificacionFalsaOIncorrecta
  /-- [L7/2022 83.2.d] Disfrute indebido de las exenciones del art. 75.a) y g) por no ser el destino
  efectivo el consignado. -/
  | disfruteIndebidoDeLaExencion
  /-- [L7/2022 83.2.e] Consignación incorrecta en la factura o en el certificado de los datos del
  art. 82.9. -/
  | consignacionIncorrectaEnLaFactura
  deriving Repr, DecidableEq

/-- [L7/2022 83.3] Las cinco infracciones del art. 83.2 son graves. -/
def EsGraveLaInfraccionDeEnvases (_i : InfraccionDeEnvases) : Bool := true

theorem las_cinco_infracciones_de_envases_son_graves (i : InfraccionDeEnvases) :
    EsGraveLaInfraccionDeEnvases i = true := by
  cases i <;> rfl

/-- [L7/2022 83.3.a] Multa pecuniaria fija de 1.000 euros por la falta de inscripción y por la falta
  de nombramiento de representante. -/
def multaFijaDeEnvases : Centimos := euros 1000

/-- [L7/2022 83.3.b] Hay comisión repetida cuando el infractor fue sancionado por resolución firme
  en vía administrativa por la misma conducta en los dos años anteriores. -/
def HayComisionRepetida (aniosDesdeLaSancionFirme : Nat) (mismaConducta : Bool) : Bool :=
  mismaConducta && aniosDesdeLaSancionFirme ≤ 2

example : HayComisionRepetida 2 true = true := by decide
example : HayComisionRepetida 3 true = false := by decide
example : HayComisionRepetida 0 false = false := by decide

/-- [L7/2022 83.3.b] Sanción por la certificación falsa o incorrecta: el 50 por ciento de las cuotas
  que se hubiesen podido dejar de ingresar, con un mínimo de 1.000 euros, incrementada en el 25 por
  ciento si hay comisión repetida. La bifurcación sobre el momento del incremento queda en
  `Criterios`. -/
def sancionPorCertificacion (cuotasQueSeDejarianDeIngresar : Centimos) (comisionRepetida : Bool)
    (c : Criterios := {}) : Centimos :=
  match comisionRepetida with
  | false => max (euros 1000) (aplicarPuntosBasicos cuotasQueSeDejarianDeIngresar 5000)
  | true =>
    match c.incrementoSobreElMinimo with
    | true =>
      max (euros 1000) (aplicarPuntosBasicos cuotasQueSeDejarianDeIngresar 5000) +
        aplicarPuntosBasicos
          (max (euros 1000) (aplicarPuntosBasicos cuotasQueSeDejarianDeIngresar 5000)) 2500
    | false => max (euros 1000) (aplicarPuntosBasicos cuotasQueSeDejarianDeIngresar 6250)

/-- [L7/2022 83.3.b] Sanción por el disfrute indebido de las exenciones del art. 75.a) y g): el 150
  por ciento del beneficio fiscal indebidamente disfrutado, con un mínimo de 1.000 euros. -/
def sancionPorDisfruteIndebido (beneficioFiscalIndebido : Centimos) : Centimos :=
  max (euros 1000) (aplicarPuntosBasicos beneficioFiscalIndebido 15000)

/-- [L7/2022 83.3.d] Multa de 75 euros por cada factura o certificado con consignación incorrecta.
-/
def multaPorFacturaDeEnvases : Centimos := euros 75

/-- [L7/2022 83.3.d] Multa total por las facturas o certificados mal consignados. -/
def multaPorConsignacionIncorrecta (numeroDeFacturasOCertificados : Nat) : Centimos :=
  numeroDeFacturasOCertificados * multaPorFacturaDeEnvases

example : sancionPorCertificacion (euros 100000) false = euros 50000 := by decide
example : sancionPorCertificacion (euros 100000) true = euros 62500 := by decide
example : sancionPorCertificacion (euros 100000) true { incrementoSobreElMinimo := false } =
    euros 62500 := by decide
example : sancionPorCertificacion (euros 100) false = euros 1000 := by decide
example : sancionPorCertificacion (euros 100) true = euros 1250 := by decide
example : sancionPorCertificacion (euros 100) true { incrementoSobreElMinimo := false } = euros 1000 := by
  decide
example : sancionPorDisfruteIndebido (euros 1000) = euros 1500 := by decide
example : sancionPorDisfruteIndebido (euros 10) = euros 1000 := by decide
example : multaPorConsignacionIncorrecta 3 = euros 225 := by decide
example : multaPorConsignacionIncorrecta 0 = 0 := by decide

/-- [L7/2022 83.3.b] [L7/2022 83.3.c] Las dos sanciones proporcionales tienen un mínimo de 1.000
  euros. -/
theorem las_sanciones_proporcionales_tienen_el_minimo_de_mil_euros
    (cuotasQueSeDejarianDeIngresar beneficioFiscalIndebido : Centimos) :
    euros 1000 ≤ sancionPorCertificacion cuotasQueSeDejarianDeIngresar false ∧
      euros 1000 ≤ sancionPorDisfruteIndebido beneficioFiscalIndebido :=
  ⟨Nat.le_max_left _ _, Nat.le_max_left _ _⟩

/-- [L7/2022 83.3.b] El 25 por ciento de comisión repetida nunca reduce la sanción del art. 83.3.b),
  con ninguna de las dos lecturas del criterio. -/
theorem el_incremento_por_comision_repetida_sube_la_sancion (cuotasQueSeDejarianDeIngresar : Centimos)
    (c : Criterios) :
    sancionPorCertificacion cuotasQueSeDejarianDeIngresar false c ≤
      sancionPorCertificacion cuotasQueSeDejarianDeIngresar true c := by
  unfold sancionPorCertificacion
  cases h : c.incrementoSobreElMinimo <;> dsimp only
  · exact Nat.max_le.mpr
      ⟨Nat.le_max_left _ _, Nat.le_trans (aplicarPuntosBasicos_mono_en_el_porcentaje _ (by decide))
        (Nat.le_max_right _ _)⟩
  · exact Nat.le_add_right _ _

/-- [L7/2022 83.3.d] La multa por consignación incorrecta crece con el número de facturas. -/
theorem la_multa_por_factura_crece_con_el_numero_de_facturas {a b : Nat} (h : a ≤ b) :
    multaPorConsignacionIncorrecta a ≤ multaPorConsignacionIncorrecta b :=
  Nat.mul_le_mul_right _ h

/-- [L7/2022 83.3.d] Una factura mal consignada se multa con 75 euros y ninguna con más de esa cifra
  por factura. -/
theorem la_multa_es_de_setenta_y_cinco_euros_por_factura :
    multaPorConsignacionIncorrecta 1 = euros 75 := by decide

/-! ## Depósito de residuos: instalaciones, hecho imponible y exenciones ([L7/2022 87],
  [L7/2022 88], [L7/2022 89]) -/

/-- [L7/2022 88] [L7/2022 87.1.j] Instalaciones en las que se realiza el hecho imponible del
  impuesto sobre el depósito de residuos. -/
inductive Instalacion where
  /-- [L7/2022 93.1.a] Vertedero de residuos no peligrosos. -/
  | vertederoDeNoPeligrosos
  /-- [L7/2022 93.1.b] Vertedero de residuos peligrosos. -/
  | vertederoDePeligrosos
  /-- [L7/2022 93.1.c] Vertedero de residuos inertes. -/
  | vertederoDeInertes
  /-- [L7/2022 93.1.d] [L7/2022 87.1.c] Instalación de incineración de residuos municipales
  codificada como operación D10. -/
  | incineracionD10
  /-- [L7/2022 93.1.e] [L7/2022 87.1.d] Instalación de incineración de residuos municipales
  codificada como operación R01. -/
  | incineracionR01
  /-- [L7/2022 93.1.f] Otras instalaciones de incineración de residuos. -/
  | otraIncineracion
  /-- [L7/2022 93.1.g] [L7/2022 87.1.a] Instalación de coincineración de residuos. -/
  | coincineracion
  deriving Repr, DecidableEq

/-- [L7/2022 88] Formas de entrega de residuos que constituyen el hecho imponible. -/
inductive FormaDeEntrega where
  /-- [L7/2022 88.a] Entrega para su eliminación en vertedero autorizado. -/
  | eliminacionEnVertedero
  /-- [L7/2022 88.b] Entrega para su eliminación o valorización energética en instalación de
  incineración. -/
  | eliminacionOValorizacionEnergeticaEnIncineracion
  /-- [L7/2022 88.c] Entrega para su eliminación o valorización energética en instalación de
  coincineración. -/
  | eliminacionOValorizacionEnergeticaEnCoincineracion
  deriving Repr, DecidableEq

/-- [L7/2022 87.1.j] Son vertederos el vertedero de no peligrosos, el de peligrosos y el de inertes.
-/
def EsVertedero : Instalacion → Bool
  | .vertederoDeNoPeligrosos => true
  | .vertederoDePeligrosos => true
  | .vertederoDeInertes => true
  | _ => false

/-- [L7/2022 88] Forma de entrega propia de cada instalación. -/
def FormaDeEntregaDeLaInstalacion : Instalacion → FormaDeEntrega
  | .vertederoDeNoPeligrosos => .eliminacionEnVertedero
  | .vertederoDePeligrosos => .eliminacionEnVertedero
  | .vertederoDeInertes => .eliminacionEnVertedero
  | .incineracionD10 => .eliminacionOValorizacionEnergeticaEnIncineracion
  | .incineracionR01 => .eliminacionOValorizacionEnergeticaEnIncineracion
  | .otraIncineracion => .eliminacionOValorizacionEnergeticaEnIncineracion
  | .coincineracion => .eliminacionOValorizacionEnergeticaEnCoincineracion

/-- [L7/2022 87.1.g] [L7/2022 88] Residuos a los que se refiere el hecho imponible, en los términos
  del art. 2.al) de la ley y con las exclusiones de sus arts. 3.2 y 3.3. -/
def EsResiduo (estaEnElAmbitoDelArt2Al : Bool) : Bool :=
  estaEnElAmbitoDelArt2Al

example : EsResiduo true = true := by decide
example : EsResiduo false = false := by decide

/-- [L7/2022 88] La entrega de residuos en la instalación realiza el hecho imponible: solo el
  vertedero, la incineración y la coincineración autorizados del territorio de aplicación. -/
def RealizaElHechoImponibleDeResiduos (_i : Instalacion) : Bool := true

example : EsVertedero .vertederoDeInertes = true := by decide
example : EsVertedero .incineracionD10 = false := by decide
example : EsVertedero .coincineracion = false := by decide
example : FormaDeEntregaDeLaInstalacion .coincineracion =
    .eliminacionOValorizacionEnergeticaEnCoincineracion := by decide
example : FormaDeEntregaDeLaInstalacion .vertederoDePeligrosos = .eliminacionEnVertedero := by decide

/-- [L7/2022 88] Cada instalación tiene una de las tres formas de entrega del precepto y esa entrega
  realiza el hecho imponible; la coincineración está sujeta aunque su tipo sea cero
  ([L7/2022 93.1.g]). -/
theorem toda_instalacion_tiene_una_forma_de_entrega_sujeta (i : Instalacion) :
    RealizaElHechoImponibleDeResiduos i = true ∧
      (FormaDeEntregaDeLaInstalacion i = .eliminacionEnVertedero ∨
        FormaDeEntregaDeLaInstalacion i = .eliminacionOValorizacionEnergeticaEnIncineracion ∨
        FormaDeEntregaDeLaInstalacion i = .eliminacionOValorizacionEnergeticaEnCoincineracion) := by
  cases i <;> decide

/-- [L7/2022 89] Exenciones del impuesto sobre el depósito de residuos. -/
inductive ExencionDeResiduos where
  /-- [L7/2022 89.a] Entrega ordenada por las autoridades públicas en situaciones de fuerza mayor,
  extrema necesidad o catástrofe. -/
  | fuerzaMayorExtremaNecesidadOCatastrofe
  /-- [L7/2022 89.a] Entrega de decomisos de bienes a destruir. -/
  | decomisoDeBienesADestruir
  /-- [L7/2022 89.b] Residuos que proceden de operaciones sujetas que tributaron efectivamente. -/
  | residuosQueYaTributaronEfectivamente
  /-- [L7/2022 89.c] Residuos para los que existe obligación legal de eliminación en estas
  instalaciones. -/
  | obligacionLegalDeEliminacionEnEstasInstalaciones
  /-- [L7/2022 89.d] Entrega en vertedero, por las administraciones, de residuos de descontaminación
  de suelos declarados de interés general por ley. -/
  | descontaminacionDeSuelosDeInteresGeneral
  /-- [L7/2022 89.e] Entrega en vertedero de residuos inertes adecuados para obras de restauración,
  acondicionamiento o relleno realizadas en el mismo vertedero. -/
  | inertesParaRestauracionEnElMismoVertedero
  /-- [L7/2022 89.f] Residuos de operaciones de valorización distintas de los rechazos de residuos
  municipales, procedentes de instalaciones que no hacen tratamiento intermedio. -/
  | residuosDeValorizacionNoIntermedia
  deriving Repr, DecidableEq

/-- [L7/2022 89] Circunstancias que la entrega debe reunir para que la exención sea efectiva. -/
structure CircunstanciasDeLaEntrega where
  /-- [L7/2022 89.a] La entrega la ordena una autoridad pública. -/
  ordenadaPorAutoridadPublica : Bool := false
  /-- [L7/2022 89.a] Concurre fuerza mayor, extrema necesidad o catástrofe. -/
  fuerzaMayorExtremaNecesidadOCatastrofe : Bool := false
  /-- [L7/2022 89.a] Se trata de un decomiso de bienes a destruir. -/
  decomisoDeBienesADestruir : Bool := false
  /-- [L7/2022 89.b] Los residuos proceden de operaciones sujetas que tributaron efectivamente. -/
  tributaronEfectivamente : Bool := false
  /-- [L7/2022 89.c] Existe obligación legal de eliminación en estas instalaciones. -/
  obligacionLegalDeEliminacion : Bool := false
  /-- [L7/2022 89.d] La Administración actúa subsidiariamente en una descontaminación declarada de
  interés general por ley. -/
  descontaminacionDeInteresGeneral : Bool := false
  /-- [L7/2022 89.e] Los inertes se destinan a obras de restauración en el mismo vertedero. -/
  inertesParaRestauracionEnElMismoVertedero : Bool := false
  /-- [L7/2022 89.f] Los residuos proceden de valorización no intermedia y no son rechazos de
  residuos municipales. -/
  deValorizacionNoIntermediaYNoEsRechazoMunicipal : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 89] Las letras d) y e) solo alcanzan a la entrega en vertedero; las demás, a cualquier
  instalación. -/
def ExencionDeResiduosAlcanzaLaInstalacion (e : ExencionDeResiduos) (i : Instalacion) : Bool :=
  match e with
  | .descontaminacionDeSuelosDeInteresGeneral => EsVertedero i
  | .inertesParaRestauracionEnElMismoVertedero => EsVertedero i
  | _ => true

/-- [L7/2022 89] La exención es efectiva cuando alcanza a la instalación y concurren las
  circunstancias que cada letra exige. -/
def ExentaLaEntregaDeResiduos (e : ExencionDeResiduos) (i : Instalacion) (c : CircunstanciasDeLaEntrega) :
    Bool :=
  ExencionDeResiduosAlcanzaLaInstalacion e i &&
    match e with
    | .fuerzaMayorExtremaNecesidadOCatastrofe =>
      c.ordenadaPorAutoridadPublica && c.fuerzaMayorExtremaNecesidadOCatastrofe
    | .decomisoDeBienesADestruir => c.decomisoDeBienesADestruir
    | .residuosQueYaTributaronEfectivamente => c.tributaronEfectivamente
    | .obligacionLegalDeEliminacionEnEstasInstalaciones => c.obligacionLegalDeEliminacion
    | .descontaminacionDeSuelosDeInteresGeneral => c.descontaminacionDeInteresGeneral
    | .inertesParaRestauracionEnElMismoVertedero => c.inertesParaRestauracionEnElMismoVertedero
    | .residuosDeValorizacionNoIntermedia => c.deValorizacionNoIntermediaYNoEsRechazoMunicipal

example : ExentaLaEntregaDeResiduos .descontaminacionDeSuelosDeInteresGeneral .vertederoDeInertes
    { descontaminacionDeInteresGeneral := true } = true := by decide
example : ExentaLaEntregaDeResiduos .descontaminacionDeSuelosDeInteresGeneral .incineracionD10
    { descontaminacionDeInteresGeneral := true } = false := by decide
example : ExentaLaEntregaDeResiduos .inertesParaRestauracionEnElMismoVertedero .coincineracion
    { inertesParaRestauracionEnElMismoVertedero := true } = false := by decide
example : ExentaLaEntregaDeResiduos .fuerzaMayorExtremaNecesidadOCatastrofe .vertederoDePeligrosos
    { fuerzaMayorExtremaNecesidadOCatastrofe := true } = false := by decide
example : ExentaLaEntregaDeResiduos .fuerzaMayorExtremaNecesidadOCatastrofe .vertederoDePeligrosos
    { ordenadaPorAutoridadPublica := true, fuerzaMayorExtremaNecesidadOCatastrofe := true } = true := by
  decide
example : ExentaLaEntregaDeResiduos .residuosQueYaTributaronEfectivamente .coincineracion
    { tributaronEfectivamente := true } = true := by decide
example : ExentaLaEntregaDeResiduos .residuosDeValorizacionNoIntermedia .incineracionR01
    { deValorizacionNoIntermediaYNoEsRechazoMunicipal := true } = true := by decide

/-- [L7/2022 89.d] [L7/2022 89.e] Las exenciones de la descontaminación de suelos y de los inertes
  para restauración solo alcanzan a la entrega en vertedero. -/
theorem las_exenciones_de_vertedero_no_alcanzan_a_la_incineracion :
    ExencionDeResiduosAlcanzaLaInstalacion .descontaminacionDeSuelosDeInteresGeneral .incineracionD10 =
        false ∧
      ExencionDeResiduosAlcanzaLaInstalacion .inertesParaRestauracionEnElMismoVertedero
        .coincineracion = false := by
  decide

/-- [L7/2022 89.a] La exención de la fuerza mayor se condiciona a que la entrega la ordene una
  autoridad pública: sin orden no hay exención, aunque concurra la catástrofe. -/
theorem la_fuerza_mayor_exige_orden_de_la_autoridad_publica (i : Instalacion) :
    ExentaLaEntregaDeResiduos .fuerzaMayorExtremaNecesidadOCatastrofe i
        { fuerzaMayorExtremaNecesidadOCatastrofe := true } = false := by
  unfold ExentaLaEntregaDeResiduos ExencionDeResiduosAlcanzaLaInstalacion
  cases i <;> rfl

/-- [L7/2022 89.b] La exención de los residuos que ya tributaron efectivamente alcanza a las tres
  formas de entrega: evita gravar dos veces el mismo residuo. -/
theorem los_residuos_que_ya_tributaron_estan_exentos_en_todas_las_instalaciones (i : Instalacion) :
    ExentaLaEntregaDeResiduos .residuosQueYaTributaronEfectivamente i
      { tributaronEfectivamente := true } = true := by
  unfold ExentaLaEntregaDeResiduos ExencionDeResiduosAlcanzaLaInstalacion
  cases i <;> rfl

/-! ## Depósito de residuos: devengo y sujetos pasivos ([L7/2022 90], [L7/2022 91]) -/

/-- [L7/2022 90] Momentos del devengo del impuesto sobre el depósito de residuos. -/
inductive DevengoDeResiduos where
  /-- [L7/2022 90] El depósito de los residuos en el vertedero. -/
  | depositoEnElVertedero
  /-- [L7/2022 90] La incineración o la coincineración de los residuos en la instalación. -/
  | incineracionOCoincineracion
  deriving Repr, DecidableEq

/-- [L7/2022 90] El impuesto se devenga cuando se realiza el depósito en el vertedero, la
  incineración o la coincineración; no con la entrega ni con la facturación. -/
def DevengoDeLaEntrega : Instalacion → DevengoDeResiduos
  | .vertederoDeNoPeligrosos => .depositoEnElVertedero
  | .vertederoDePeligrosos => .depositoEnElVertedero
  | .vertederoDeInertes => .depositoEnElVertedero
  | _ => .incineracionOCoincineracion

example : DevengoDeLaEntrega .vertederoDeInertes = .depositoEnElVertedero := by decide
example : DevengoDeLaEntrega .incineracionD10 = .incineracionOCoincineracion := by decide
example : DevengoDeLaEntrega .coincineracion = .incineracionOCoincineracion := by decide

/-- [L7/2022 90] El devengo es el depósito en el vertedero o la incineración o coincineración, nunca
  la entrega en la instalación ni la facturación. -/
theorem el_devengo_es_el_deposito_o_el_tratamiento (i : Instalacion) :
    DevengoDeLaEntrega i = .depositoEnElVertedero ∨
      DevengoDeLaEntrega i = .incineracionOCoincineracion := by
  cases i <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- [L7/2022 91] Sujeto pasivo del impuesto sobre el depósito de residuos. -/
inductive SujetoPasivoDeResiduos where
  /-- [L7/2022 91.1] Contribuyente que realiza el hecho imponible. -/
  | contribuyente
  /-- [L7/2022 91.2] Gestor de la instalación como sustituto del contribuyente. -/
  | sustitutoGestor
  deriving Repr, DecidableEq

/-- [L7/2022 91.2] El gestor solo es sustituto cuando es distinto de quien realiza el hecho
  imponible; si coinciden, la única posición es la de contribuyente. -/
def SujetoPasivoQueIngresa (gestorDistintoDeQuienRealizaElHecho : Bool) : List SujetoPasivoDeResiduos :=
  match gestorDistintoDeQuienRealizaElHecho with
  | true => [.contribuyente, .sustitutoGestor]
  | false => [.contribuyente]

example : SujetoPasivoQueIngresa false = [.contribuyente] := by decide
example : SujetoPasivoQueIngresa true = [.contribuyente, .sustitutoGestor] := by decide

/-- [L7/2022 91.2] Sin gestor distinto no hay sustitución: el que realiza el hecho imponible es el
  único sujeto pasivo. -/
theorem sin_gestor_distinto_no_hay_sustituto :
    (SujetoPasivoQueIngresa false).elem .sustitutoGestor = false := by
  decide

/-- [L7/2022 91.1] [L7/2022 91.2] Todo supuesto tiene contribuyente, y el sustituto solo se añade
  cuando el gestor es distinto. -/
theorem siempre_hay_contribuyente (gestorDistinto : Bool) :
    (SujetoPasivoQueIngresa gestorDistinto).elem .contribuyente = true := by
  cases gestorDistinto <;> decide

/-! ## Depósito de residuos: base imponible ([L7/2022 92]) -/

/-- [L7/2022 92.1] Una tonelada métrica son 1.000 kilogramos exactos, que es la unidad en la que el
  módulo lleva la base. -/
def kgDeUnaTonelada : Kilogramos := 1000

theorem la_tonelada_son_mil_kilogramos : kgDeUnaTonelada = 1000 := rfl

/-- [L7/2022 92.1] Peso de los residuos depositados, incinerados o coincinerados, en toneladas
  métricas con expresión de tres decimales. -/
structure PesoEnToneladas where
  /-- Milésimas de tonelada métrica. -/
  milesimasDeTonelada : Nat := 0
  deriving Repr, DecidableEq

/-- [L7/2022 92.1] La tercera decimal de una tonelada métrica es un kilogramo, de modo que la base
  se lleva a kilogramos sin redondear nada. -/
def PesoEnToneladas.kilogramos (p : PesoEnToneladas) : Kilogramos :=
  p.milesimasDeTonelada

/-- [L7/2022 92.2] La base imponible se determina por cada instalación en la que se realiza el hecho
  imponible. -/
def baseImponiblePorInstalacion (pesosDeLasEntregas : List PesoEnToneladas) : Kilogramos :=
  (pesosDeLasEntregas.map PesoEnToneladas.kilogramos).sum

/-- [L7/2022 92.3] Determinación de la base imponible. -/
inductive DeterminacionDeLaBaseDeResiduos where
  /-- [L7/2022 92.3] Estimación directa, a partir del peso de los residuos. -/
  | estimacionDirecta
  /-- [L7/2022 92.3] Estimación indirecta, cuando la Administración no puede determinarla por
  estimación directa. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [L7/2022 92.3] La estimación indirecta se aplica solo cuando falla la directa. -/
def DeterminacionAplicable (puedeDeterminarsePorEstimacionDirecta : Bool) :
    DeterminacionDeLaBaseDeResiduos :=
  match puedeDeterminarsePorEstimacionDirecta with
  | true => .estimacionDirecta
  | false => .estimacionIndirecta

example : DeterminacionAplicable true = .estimacionDirecta := by decide
example : DeterminacionAplicable false = .estimacionIndirecta := by decide

example : PesoEnToneladas.kilogramos { milesimasDeTonelada := 1000 } = 1000 := by decide
example : PesoEnToneladas.kilogramos { milesimasDeTonelada := 1001 } = 1001 := by decide
example : PesoEnToneladas.kilogramos { milesimasDeTonelada := 0 } = 0 := by decide
example : baseImponiblePorInstalacion
    [{ milesimasDeTonelada := 1001 }, { milesimasDeTonelada := 999 }] = 2000 := by decide

/-- [L7/2022 92.3] La estimación indirecta solo procede cuando falla la directa. -/
theorem la_estimacion_indirecta_solo_si_falla_la_directa :
    DeterminacionAplicable true = .estimacionDirecta ∧
      DeterminacionAplicable false = .estimacionIndirecta := by
  decide

/-! ## Depósito de residuos: tipos impositivos y cuota íntegra ([L7/2022 93]) -/

/-- [L7/2022 93.1] Clases de residuo que el art. 93.1 distingue. -/
inductive ClaseDeResiduo where
  /-- [L7/2022 87.1.i] Residuos municipales. -/
  | municipales
  /-- [L7/2022 87.1.f] Rechazos de residuos municipales. -/
  | rechazosDeMunicipales
  /-- Residuos distintos de los municipales y de sus rechazos. -/
  | distintosDeLosMunicipales
  /-- [L7/2022 87.1.h] Residuos inertes. -/
  | inertes
  deriving Repr, DecidableEq

/-- [L7/2022 93.1] Líneas de tipo del art. 93.1, una por cuantía. -/
inductive Linea where
  /-- [L7/2022 93.1.a.1.º] Residuos municipales en vertedero de no peligrosos: 40 euros por
  tonelada. -/
  | municipalesEnVertederoNoPeligroso
  /-- [L7/2022 93.1.a.2.º] Rechazos de municipales en vertedero de no peligrosos: 30 euros. -/
  | rechazosEnVertederoNoPeligroso
  /-- [L7/2022 93.1.a.3.º.1.º] Otros residuos eximidos de tratamiento previo en vertedero de no
  peligrosos: 15 euros. -/
  | eximidosEnVertederoNoPeligroso
  /-- [L7/2022 93.1.a.4.º.1.º] Otro tipo de residuos en vertedero de no peligrosos: 10 euros. -/
  | otrosEnVertederoNoPeligroso
  /-- [L7/2022 93.1.b.1.º] Residuos eximidos de tratamiento previo en vertedero de peligrosos: 8
  euros. -/
  | eximidosEnVertederoPeligroso
  /-- [L7/2022 93.1.b.2.º] Otro tipo de residuos en vertedero de peligrosos: 5 euros. -/
  | otrosEnVertederoPeligroso
  /-- [L7/2022 93.1.c.1.º] Residuos eximidos de tratamiento previo en vertedero de inertes: 3 euros.
  -/
  | eximidosEnVertederoInerte
  /-- [L7/2022 93.1.c.2.º] Otro tipo de residuos en vertedero de inertes: 1,5 euros. -/
  | otrosEnVertederoInerte
  /-- [L7/2022 93.1.d.1.º] Residuos municipales en incineración D10: 20 euros. -/
  | municipalesEnD10
  /-- [L7/2022 93.1.d.2.º] Rechazos de municipales en incineración D10: 15 euros. -/
  | rechazosEnD10
  /-- [L7/2022 93.1.d.3.º] Residuos distintos en incineración D10: 7 euros. -/
  | distintosEnD10
  /-- [L7/2022 93.1.e.1.º] Residuos municipales en incineración R01: 15 euros. -/
  | municipalesEnR01
  /-- [L7/2022 93.1.e.2.º] Rechazos de municipales en incineración R01: 10 euros. -/
  | rechazosEnR01
  /-- [L7/2022 93.1.e.3.º] Residuos distintos en incineración R01: 4 euros. -/
  | distintosEnR01
  /-- [L7/2022 93.1.f.1.º] Residuos municipales en otras instalaciones de incineración: 20 euros. -/
  | municipalesEnOtraIncineracion
  /-- [L7/2022 93.1.f.2.º] Rechazos de municipales en otras instalaciones de incineración: 15 euros.
  -/
  | rechazosEnOtraIncineracion
  /-- [L7/2022 93.1.f.3.º] Residuos distintos no sometidos a las operaciones de tratamiento R02 a
  R09, R12, D08, D09, D13 y D14: 5 euros. -/
  | distintosSinTratamientoEnOtraIncineracion
  /-- [L7/2022 93.1.f.4.º] Otro tipo de residuos en otras instalaciones de incineración: 3 euros. -/
  | otrosEnOtraIncineracion
  /-- [L7/2022 93.1.g] Residuos coincinerados: 0 euros. -/
  | coincinerados
  deriving Repr, DecidableEq

/-- [L7/2022 93.1] Tipo impositivo de cada línea, en céntimos de euro por tonelada métrica. -/
def tipoDeResiduos : Linea → CentimosPorTonelada
  | .municipalesEnVertederoNoPeligroso => 4000
  | .rechazosEnVertederoNoPeligroso => 3000
  | .eximidosEnVertederoNoPeligroso => 1500
  | .otrosEnVertederoNoPeligroso => 1000
  | .eximidosEnVertederoPeligroso => 800
  | .otrosEnVertederoPeligroso => 500
  | .eximidosEnVertederoInerte => 300
  | .otrosEnVertederoInerte => 150
  | .municipalesEnD10 => 2000
  | .rechazosEnD10 => 1500
  | .distintosEnD10 => 700
  | .municipalesEnR01 => 1500
  | .rechazosEnR01 => 1000
  | .distintosEnR01 => 400
  | .municipalesEnOtraIncineracion => 2000
  | .rechazosEnOtraIncineracion => 1500
  | .distintosSinTratamientoEnOtraIncineracion => 500
  | .otrosEnOtraIncineracion => 300
  | .coincinerados => 0

/-- [L7/2022 93.1.a.3.º.2.º] [L7/2022 93.1.a.4.º.2.º] Tipo de la fracción inerte cuando su
  componente supera el 75 por ciento: 3 euros en la línea de los eximidos y 1,5 euros en la del
  resto de residuos. -/
def tipoDeLaFraccionInerte : Linea → CentimosPorTonelada
  | .eximidosEnVertederoNoPeligroso => 300
  | .otrosEnVertederoNoPeligroso => 150
  | _ => 0

/-- [L7/2022 93.1] Solo dos líneas del art. 93.1 gravan separadamente la fracción inerte. -/
def TieneFraccionInerte : Linea → Bool
  | .eximidosEnVertederoNoPeligroso => true
  | .otrosEnVertederoNoPeligroso => true
  | _ => false

/-- [L7/2022 93.1] Las veintiuna cuantías del art. 93.1: diecinueve líneas y los dos tipos de la
  fracción inerte. -/
def cuantiasDelArt93 : List CentimosPorTonelada :=
  [4000, 3000, 1500, 1000, 800, 500, 300, 150, 2000, 1500, 700, 1500, 1000, 400, 2000, 1500, 500, 300, 0,
   300, 150]

/-- [L7/2022 93.1] Línea de tipo aplicable según la instalación, la clase de residuo, si el residuo
  está eximido de tratamiento previo y si se ha sometido a las operaciones de tratamiento del
  [L7/2022 93.1.f.3.º]. -/
def lineaAplicable (i : Instalacion) (r : ClaseDeResiduo) (eximidoDeTratamientoPrevio
    sometidoAOperacionesDeTratamiento : Bool) : Linea :=
  match i with
  | .vertederoDeNoPeligrosos =>
    match r with
    | .municipales => .municipalesEnVertederoNoPeligroso
    | .rechazosDeMunicipales => .rechazosEnVertederoNoPeligroso
    | _ =>
      match eximidoDeTratamientoPrevio with
      | true => .eximidosEnVertederoNoPeligroso
      | false => .otrosEnVertederoNoPeligroso
  | .vertederoDePeligrosos =>
    match eximidoDeTratamientoPrevio with
    | true => .eximidosEnVertederoPeligroso
    | false => .otrosEnVertederoPeligroso
  | .vertederoDeInertes =>
    match eximidoDeTratamientoPrevio with
    | true => .eximidosEnVertederoInerte
    | false => .otrosEnVertederoInerte
  | .incineracionD10 =>
    match r with
    | .municipales => .municipalesEnD10
    | .rechazosDeMunicipales => .rechazosEnD10
    | _ => .distintosEnD10
  | .incineracionR01 =>
    match r with
    | .municipales => .municipalesEnR01
    | .rechazosDeMunicipales => .rechazosEnR01
    | _ => .distintosEnR01
  | .otraIncineracion =>
    match r with
    | .municipales => .municipalesEnOtraIncineracion
    | .rechazosDeMunicipales => .rechazosEnOtraIncineracion
    | _ =>
      match sometidoAOperacionesDeTratamiento with
      | true => .otrosEnOtraIncineracion
      | false => .distintosSinTratamientoEnOtraIncineracion
  | .coincineracion => .coincinerados

example : lineaAplicable .vertederoDeNoPeligrosos .municipales false false =
    .municipalesEnVertederoNoPeligroso := by decide
example : lineaAplicable .vertederoDeNoPeligrosos .rechazosDeMunicipales false false =
    .rechazosEnVertederoNoPeligroso := by decide
example : lineaAplicable .vertederoDeNoPeligrosos .distintosDeLosMunicipales true false =
    .eximidosEnVertederoNoPeligroso := by decide
example : lineaAplicable .vertederoDeNoPeligrosos .inertes false false =
    .otrosEnVertederoNoPeligroso := by decide
example : lineaAplicable .vertederoDePeligrosos .distintosDeLosMunicipales true false =
    .eximidosEnVertederoPeligroso := by decide
example : lineaAplicable .vertederoDePeligrosos .municipales false false =
    .otrosEnVertederoPeligroso := by decide
example : lineaAplicable .vertederoDeInertes .inertes true false = .eximidosEnVertederoInerte := by decide
example : lineaAplicable .vertederoDeInertes .municipales false false = .otrosEnVertederoInerte := by decide
example : lineaAplicable .incineracionD10 .municipales false false = .municipalesEnD10 := by decide
example : lineaAplicable .incineracionR01 .rechazosDeMunicipales false false = .rechazosEnR01 := by decide
example : lineaAplicable .otraIncineracion .distintosDeLosMunicipales false true =
    .otrosEnOtraIncineracion := by decide
example : lineaAplicable .otraIncineracion .distintosDeLosMunicipales false false =
    .distintosSinTratamientoEnOtraIncineracion := by decide
example : lineaAplicable .coincineracion .municipales false false = .coincinerados := by decide

theorem las_cuantias_del_articulo_93_son_veintiuna : cuantiasDelArt93.length = 21 := by decide

/-- [L7/2022 93.1] El tipo máximo del art. 93.1 es de 40 euros por tonelada métrica, el de los
  residuos municipales en vertedero de no peligrosos. -/
theorem el_tipo_maximo_es_de_cuarenta_euros :
    cuantiasDelArt93.all (fun c => c ≤ 4000) = true ∧ cuantiasDelArt93.elem 4000 = true := by
  decide

/-- [L7/2022 93.1.a.1.º] El vertido de residuos municipales en vertedero de no peligrosos es la
  cuantía más alta del art. 93.1. -/
theorem los_municipales_en_vertedero_son_la_cuantia_mas_alta (l : Linea) :
    tipoDeResiduos l ≤ tipoDeResiduos .municipalesEnVertederoNoPeligroso := by
  cases l <;> decide

/-- [L7/2022 93.1.c.2.º] El vertido de residuos inertes es la línea más barata, salvo la
  coincineración, que es cero. -/
theorem el_vertedero_de_inertes_es_la_linea_mas_barata (l : Linea) (h : l ≠ .coincinerados) :
    tipoDeResiduos .otrosEnVertederoInerte ≤ tipoDeResiduos l := by
  cases l <;> first | decide | exact (h rfl).elim

/-- [L7/2022 93.1.a.3.º] [L7/2022 93.1.a.4.º] Las dos fracciones inertes se gravan por debajo del
  tipo del resto del residuo: el incentivo del precepto es real. -/
theorem la_fraccion_inierte_se_grava_por_debajo_del_resto :
    tipoDeLaFraccionInerte .eximidosEnVertederoNoPeligroso <
        tipoDeResiduos .eximidosEnVertederoNoPeligroso ∧
      tipoDeLaFraccionInerte .otrosEnVertederoNoPeligroso <
        tipoDeResiduos .otrosEnVertederoNoPeligroso := by
  decide

/-- [L7/2022 93.1.g] La coincineración tiene tipo cero en todas sus líneas. -/
theorem la_coincineracion_tiene_tipo_cero (r : ClaseDeResiduo) (e s : Bool) :
    tipoDeResiduos (lineaAplicable .coincineracion r e s) = 0 := by
  cases r <;> cases e <;> cases s <;> rfl

/-- [L7/2022 93.1] Cuota íntegra de un peso gravado a un tipo por tonelada métrica, en céntimos. -/
def cuotaConTipo (tipo : CentimosPorTonelada) (kilogramos : Kilogramos) : Centimos :=
  tipo * kilogramos / 1000

/-- [L7/2022 93.1.a.3.º.2.º] [L7/2022 93.1.a.4.º.2.º] El componente de residuos inertes supera el 75
  por ciento del peso de la entrega. -/
def ComponenteInerteSuperaElSetentaYCinco (kilogramosInertes kilogramosTotales : Kilogramos) : Bool :=
  kilogramosInertes * 4 > kilogramosTotales * 3

example : ComponenteInerteSuperaElSetentaYCinco 750 1000 = false := by decide
example : ComponenteInerteSuperaElSetentaYCinco 751 1000 = true := by decide
example : ComponenteInerteSuperaElSetentaYCinco 0 0 = false := by decide
example : ComponenteInerteSuperaElSetentaYCinco 1000 1000 = true := by decide
example : ComponenteInerteSuperaElSetentaYCinco 3 4 = false := by decide
example : ComponenteInerteSuperaElSetentaYCinco 4 5 = true := by decide

/-- [L7/2022 93.1] Cuota íntegra de una entrega: si el componente inerte supera el 75 por ciento y
  la línea distingue la fracción inerte, la parte inerte y el resto se gravan a tipos distintos. -/
def cuotaDeResiduos (l : Linea) (kilogramos kilogramosInertes : Kilogramos) : Centimos :=
  match TieneFraccionInerte l with
  | true =>
    match ComponenteInerteSuperaElSetentaYCinco kilogramosInertes kilogramos with
    | true =>
      cuotaConTipo (tipoDeLaFraccionInerte l) kilogramosInertes +
        cuotaConTipo (tipoDeResiduos l) (kilogramos - kilogramosInertes)
    | false => cuotaConTipo (tipoDeResiduos l) kilogramos
  | false => cuotaConTipo (tipoDeResiduos l) kilogramos

/-- [L7/2022 93.2] Las comunidades autónomas pueden incrementar los tipos del apartado 1 en su
  territorio. -/
def tipoConIncrementoAutonomico (tipoEstatal incrementoAutonomico : CentimosPorTonelada) :
    CentimosPorTonelada :=
  tipoEstatal + incrementoAutonomico

/-- [L7/2022 93.2] Cuota íntegra con el tipo incrementado por la comunidad autónoma. El incremento
  alcanza a todos los tipos del apartado 1, también a los 3 y 1,5 euros por tonelada de la fracción
  inerte de las letras a).3.º.2.º y a).4.º.2.º.
  Caso: 1.000 kilogramos con 800 de componente inerte en una comunidad que incremente 10 euros por
  tonelada pasan de 7,40 a 15,40 euros —0,8 toneladas a 13 euros y 0,2 a 25—, porque el incremento
  deja de aplicarse solo al resto.
  Fuente: [L7/2022 93.2], que permite incrementar «los tipos impositivos recogidos en el apartado
  anterior», entre los que están los de la fracción inerte. -/
def cuotaAutonomicaDeResiduos (l : Linea) (incrementoAutonomico : CentimosPorTonelada)
    (kilogramos kilogramosInertes : Kilogramos) : Centimos :=
  match TieneFraccionInerte l with
  | true =>
    match ComponenteInerteSuperaElSetentaYCinco kilogramosInertes kilogramos with
    | true =>
      cuotaConTipo (tipoConIncrementoAutonomico (tipoDeLaFraccionInerte l) incrementoAutonomico)
          kilogramosInertes +
        cuotaConTipo (tipoConIncrementoAutonomico (tipoDeResiduos l) incrementoAutonomico)
          (kilogramos - kilogramosInertes)
    | false => cuotaConTipo (tipoConIncrementoAutonomico (tipoDeResiduos l) incrementoAutonomico) kilogramos
  | false => cuotaConTipo (tipoConIncrementoAutonomico (tipoDeResiduos l) incrementoAutonomico) kilogramos

example : cuotaDeResiduos .municipalesEnVertederoNoPeligroso 1000 0 = 4000 := by decide
example : cuotaDeResiduos .municipalesEnVertederoNoPeligroso 1001 0 = 4004 := by decide
example : cuotaDeResiduos .municipalesEnVertederoNoPeligroso 999 0 = 3996 := by decide
example : cuotaDeResiduos .rechazosEnVertederoNoPeligroso 1000 0 = 3000 := by decide
example : cuotaDeResiduos .otrosEnVertederoNoPeligroso 1000 0 = 1000 := by decide
example : cuotaDeResiduos .otrosEnVertederoPeligroso 1000 0 = 500 := by decide
example : cuotaDeResiduos .eximidosEnVertederoPeligroso 1000 0 = 800 := by decide
example : cuotaDeResiduos .otrosEnVertederoInerte 1000 0 = 150 := by decide
example : cuotaDeResiduos .municipalesEnD10 1000 0 = 2000 := by decide
example : cuotaDeResiduos .municipalesEnR01 1000 0 = 1500 := by decide
example : cuotaDeResiduos .otrosEnOtraIncineracion 1000 0 = 300 := by decide
example : cuotaDeResiduos .coincinerados 1000000 0 = 0 := by decide
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 0 = 1500 := by decide
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 750 = 1500 := by decide
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 800 = 540 := by decide
example : cuotaDeResiduos .otrosEnVertederoNoPeligroso 1000 800 = 320 := by decide
example : cuotaConTipo 4000 1000 = 4000 := by decide
example : cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 800 = 1540 := by decide
example : cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 0 1000 800 = 540 := by decide
example : cuotaAutonomicaDeResiduos .municipalesEnVertederoNoPeligroso 500 1000 0 = 4500 := by decide

/-- [L7/2022 93.1.a.3.º.2.º] Una entrega de 1.000 kilogramos eximidos de tratamiento previo, con 800
  kilogramos de componente inerte, paga 5,40 euros —0,2 toneladas a 15 euros y 0,8 a 3— y no los 15
  euros del tipo general. -/
theorem la_fraccion_inierte_reduce_la_cuota :
    cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 800 = 540 ∧
      cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 0 = 1500 := by
  decide

/-- [L7/2022 93.1] El componente inerte debe superar estrictamente el 75 por ciento: con 750
  kilogramos sobre 1.000 no se aplica la regla de la fracción. -/
theorem el_setenta_y_cinco_por_ciento_no_basta :
    ComponenteInerteSuperaElSetentaYCinco 750 1000 = false ∧
      ComponenteInerteSuperaElSetentaYCinco 751 1000 = true := by
  decide

/-- [L7/2022 93.1] La cuota íntegra crece con el peso gravado. -/
theorem la_cuota_de_residuos_crece_con_el_peso {a b : Kilogramos} (tipo : CentimosPorTonelada) (h : a ≤ b) :
    cuotaConTipo tipo a ≤ cuotaConTipo tipo b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left tipo h)

/-- [L7/2022 93.2] El incremento autonómico nunca deja el tipo por debajo del estatal. -/
theorem el_incremento_autonomico_no_reduce_el_tipo (tipoEstatal incrementoAutonomico :
    CentimosPorTonelada) :
    tipoEstatal ≤ tipoConIncrementoAutonomico tipoEstatal incrementoAutonomico :=
  Nat.le_add_right _ _

/-- [L7/2022 93.2] Sin incremento autonómico la cuota es la del apartado 1. -/
theorem sin_incremento_autonomico_la_cuota_es_la_estatal (l : Linea) (kilogramos kilogramosInertes :
    Kilogramos) :
    cuotaAutonomicaDeResiduos l 0 kilogramos kilogramosInertes = cuotaDeResiduos l kilogramos kilogramosInertes := by
  simp only [cuotaAutonomicaDeResiduos, cuotaDeResiduos, tipoConIncrementoAutonomico, Nat.add_zero]

/-- [L7/2022 93.2] El incremento autonómico alcanza también la fracción inerte: 1.000 kilogramos con
  800 kilogramos inertes pagaban 7,40 euros con el incremento aplicado solo al resto y pasan a pagar
  15,40 euros con el incremento de 10 euros por tonelada aplicado a los dos tipos del apartado 1. -/
theorem el_incremento_autonomico_alcanza_la_fraccion_inerte :
    cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 0 1000 800 = 540 ∧
      cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 800 = 1540 := by
  decide

/-! ## Depósito de residuos: repercusión ([L7/2022 94]) -/

/-- [L7/2022 94.1] Supuestos en los que el sustituto debe repercutir las cuotas devengadas sobre el
  contribuyente. -/
structure RepercusionDeResiduos where
  /-- [L7/2022 91.2] El gestor que ingresa es distinto de quien realiza el hecho imponible. -/
  gestorDistintoDeQuienRealizaElHechoImponible : Bool := true
  /-- [L7/2022 94.1] La liquidación la practica la Administración. -/
  liquidacionPracticadaPorLaAdministracion : Bool := false
  /-- [L7/2022 94.1] El propio contribuyente presenta la autoliquidación. -/
  autoliquidacionDelContribuyente : Bool := false
  /-- [L7/2022 94.2] La cuota se consigna en la factura separada del resto de conceptos. -/
  constaEnFacturaSeparadamente : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 94.1] No es exigible la repercusión en las liquidaciones practicadas por la
  Administración ni cuando el propio contribuyente debe autoliquidar. -/
def EsExigibleLaRepercusion (r : RepercusionDeResiduos) : Bool :=
  r.gestorDistintoDeQuienRealizaElHechoImponible && !r.liquidacionPracticadaPorLaAdministracion &&
    !r.autoliquidacionDelContribuyente

example : EsExigibleLaRepercusion {} = true := by decide
example : EsExigibleLaRepercusion { liquidacionPracticadaPorLaAdministracion := true } = false := by decide
example : EsExigibleLaRepercusion { autoliquidacionDelContribuyente := true } = false := by decide
example : EsExigibleLaRepercusion { gestorDistintoDeQuienRealizaElHechoImponible := false } = false := by
  decide

/-- [L7/2022 94.1] La liquidación de la Administración y la autoliquidación del contribuyente
  excluyen la repercusión. -/
theorem ni_la_liquidacion_ni_la_autoliquidacion_permiten_repercutir :
    EsExigibleLaRepercusion { liquidacionPracticadaPorLaAdministracion := true } = false ∧
      EsExigibleLaRepercusion { autoliquidacionDelContribuyente := true } = false := by
  decide

/-! ## Depósito de residuos: aplicación, infracción y recaudación ([L7/2022 95], [L7/2022 96],
  [L7/2022 97]) -/

/-- [L7/2022 95.2] Los sujetos pasivos autoliquidan trimestralmente por vía telemática. -/
def DiasNaturalesParaAutoliquidarResiduos : Nat := 30

/-- [L7/2022 95.2] Trimestres naturales del periodo de liquidación. -/
def trimestresDelAnio : List Nat := [1, 2, 3, 4]

theorem la_autoliquidacion_de_residuos_es_trimestral : trimestresDelAnio.length = 4 := by decide

theorem el_plazo_de_autoliquidacion_es_de_treinta_dias : DiasNaturalesParaAutoliquidarResiduos = 30 := rfl

/-- [L7/2022 95.4] Plazo para solicitar la inscripción en el Registro territorial del impuesto sobre
  el depósito de residuos: treinta días naturales desde la entrada en vigor de la orden reguladora.
-/
def diasNaturalesParaInscribirseEnElRegistroDeResiduos : Nat := 30

theorem la_inscripcion_del_registro_de_residuos_tiene_treinta_dias :
    diasNaturalesParaInscribirseEnElRegistroDeResiduos = 30 := rfl

/-- [L7/2022 95.5] Registro fechado de los residuos depositados, incinerados y coincinerados, que se
  entiende cumplido con el archivo cronológico del art. 64. -/
structure RegistroDeLaInstalacion where
  /-- Se lleva el registro fechado de los residuos. -/
  registroFechado : Bool := false
  /-- Se lleva el archivo cronológico del art. 64. -/
  archivoCronologico : Bool := false
  deriving Repr, DecidableEq

/-- [L7/2022 95.5] La obligación del registro fechado se entiende cumplida con el archivo
  cronológico. -/
def CumpleElRegistroFechado (r : RegistroDeLaInstalacion) : Bool :=
  r.registroFechado || r.archivoCronologico

example : CumpleElRegistroFechado { archivoCronologico := true } = true := by decide
example : CumpleElRegistroFechado {} = false := by decide

/-- [L7/2022 95.6] Para aplicar los tipos de las letras d) y e) del art. 93.1 el gestor necesita la
  notificación de la comunidad autónoma con el valor de eficiencia energética y la clasificación D10
  o R01. -/
def PuedeAplicarElTipoD10OR01 (tieneNotificacionDeLaComunidad : Bool) : Bool :=
  tieneNotificacionDeLaComunidad

example : PuedeAplicarElTipoD10OR01 true = true := by decide
example : PuedeAplicarElTipoD10OR01 false = false := by decide

/-- [L7/2022 95.7] El sustituto verifica el peso con sistemas de pesaje homologados y mantiene los
  mecanismos certificados. -/
def VerificaElPeso (pesajeHomologado mecanismosCertificados : Bool) : Bool :=
  pesajeHomologado && mecanismosCertificados

example : VerificaElPeso true true = true := by decide
example : VerificaElPeso true false = false := by decide

/-- [L7/2022 96.2] Multa pecuniaria fija por la falta de inscripción en el Registro territorial del
  impuesto sobre el depósito de residuos. -/
def multaPorFaltaDeInscripcionDeResiduos : Centimos := euros 1000

/-- [L7/2022 96.2] La infracción del art. 96 es grave y se sanciona con multa fija. -/
theorem la_infraccion_de_residuos_es_grave_y_de_mil_euros :
    multaPorFaltaDeInscripcionDeResiduos = euros 1000 := rfl

/-- [L7/2022 97] La recaudación se asigna a la comunidad autónoma del lugar donde se realiza el
  hecho imponible, no a la del domicilio del contribuyente. -/
def recaudacionAsignadaA (comunidadDelHechoImponible _comunidadDelDomicilioDelContribuyente : Nat) : Nat :=
  comunidadDelHechoImponible

/-- [L7/2022 97] Dos contribuyentes con domicilios distintos en la misma instalación generan
  recaudación para la misma comunidad autónoma. -/
theorem la_recaudacion_sigue_el_lugar_del_hecho_imponible (comunidad domicilioA domicilioB : Nat) :
    recaudacionAsignadaA comunidad domicilioA = recaudacionAsignadaA comunidad domicilioB :=
  rfl

/-! ## Impuesto sobre el valor de la producción de la energía eléctrica: hecho imponible y base
  ([L15/2012 4], [L15/2012 5], [L15/2012 6]) -/

/-- [L15/2012 4.2] Producción en barras de central: la energía medida en bornes de alternador
  minorada en los consumos auxiliares de generación y en las pérdidas hasta el punto de conexión a
  la red. -/
def produccionEnBarrasDeCentral (medidaEnBornesDeAlternador consumosAuxiliares
    perdidasHastaLaConexion : Nat) : Nat :=
  medidaEnBornesDeAlternador - consumosAuxiliares - perdidasHastaLaConexion

example : produccionEnBarrasDeCentral 1000 50 25 = 925 := by decide
example : produccionEnBarrasDeCentral 1000 0 0 = 1000 := by decide
example : produccionEnBarrasDeCentral 100 200 0 = 0 := by decide

/-- [L15/2012 4.2] La producción en barras de central nunca supera la energía medida en bornes de
  alternador. -/
theorem la_produccion_en_barras_no_supera_los_bornes (medida consumos perdidas : Nat) :
    produccionEnBarrasDeCentral medida consumos perdidas ≤ medida :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [L15/2012 4.1] Está sujeta la producción e incorporación al sistema eléctrico de energía
  eléctrica medida en barras de central. -/
def SujetaAlIVPEE (produccion : Nat) (incorporadaAlSistemaElectrico : Bool) : Bool :=
  decide (0 < produccion) && incorporadaAlSistemaElectrico

example : SujetaAlIVPEE 1 true = true := by decide
example : SujetaAlIVPEE 0 true = false := by decide
example : SujetaAlIVPEE 1000 false = false := by decide

/-- [L15/2012 5] Son contribuyentes quienes realizan la actividad del art. 4. -/
def EsContribuyenteDelIVPEE (realizaLaActividadDelArt4 : Bool) : Bool :=
  realizaLaActividadDelArt4

example : EsContribuyenteDelIVPEE true = true := by decide
example : EsContribuyenteDelIVPEE false = false := by decide

/-- [L15/2012 4.1] [L15/2012 5] Quien no produce ni incorpora energía eléctrica al sistema no es
  contribuyente: las dos definiciones usan la misma actividad. -/
theorem sin_actividad_no_hay_contribuyente_del_ivpee (produccion : Nat) :
    EsContribuyenteDelIVPEE (SujetaAlIVPEE produccion false) = false := by
  cases produccion <;> rfl

/-- [L15/2012 6.1] La base imponible es el importe total que corresponde percibir al contribuyente
  por la producción e incorporación al sistema eléctrico, por cada instalación, en el periodo
  impositivo, con las retribuciones de todos los regímenes económicos. -/
def baseImponibleDelIVPEE (retribucionesDeLosRegimenesEconomicos : List Centimos) : Centimos :=
  retribucionesDeLosRegimenesEconomicos.sum

example : baseImponibleDelIVPEE [] = 0 := by decide
example : baseImponibleDelIVPEE [euros 100, euros 200] = euros 300 := by decide

/-- [L15/2012 6.1] La base es la suma de las retribuciones de todos los regímenes económicos:
  ninguna queda fuera. -/
theorem la_base_suma_todas_las_retribuciones (retribuciones : List Centimos) :
    baseImponibleDelIVPEE retribuciones = retribuciones.sum := rfl

/-- [L15/2012 6.1] Añadir una retribución no disminuye la base imponible. -/
theorem una_retribucion_mas_no_reduce_la_base (retribuciones : List Centimos) (r : Centimos) :
    baseImponibleDelIVPEE retribuciones ≤ baseImponibleDelIVPEE (r :: retribuciones) := by
  unfold baseImponibleDelIVPEE
  rw [List.sum_cons]
  exact Nat.le_add_left _ _

/-- [L15/2012 6.1] En las operaciones entre personas o entidades vinculadas la retribución no puede
  ser inferior al valor de mercado, que es el que habrían acordado partes independientes en libre
  competencia. -/
def retribucionComputable (vinculadas : Bool) (retribucionPactada valorDeMercado : Centimos) : Centimos :=
  match vinculadas with
  | true => max retribucionPactada valorDeMercado
  | false => retribucionPactada

example : retribucionComputable true (euros 100) (euros 150) = euros 150 := by decide
example : retribucionComputable true (euros 200) (euros 150) = euros 200 := by decide
example : retribucionComputable false (euros 100) (euros 150) = euros 100 := by decide

/-- [L15/2012 6.1] Entre vinculadas la retribución computable nunca queda por debajo del valor de
  mercado. -/
theorem entre_vinculadas_se_computa_al_menos_el_valor_de_mercado (pactada valorDeMercado : Centimos) :
    valorDeMercado ≤ retribucionComputable true pactada valorDeMercado :=
  Nat.le_max_right _ _

/-- [L15/2012 6.1] Entre vinculadas tampoco se rebaja la retribución pactada cuando supera el valor
  de mercado. -/
theorem entre_vinculadas_no_se_rebaja_lo_pactado (pactada valorDeMercado : Centimos) :
    pactada ≤ retribucionComputable true pactada valorDeMercado :=
  Nat.le_max_left _ _

/-- [L15/2012 6.1] Sin vinculación se computa la retribución pactada, sin acudir al valor de
  mercado. -/
theorem sin_vinculacion_manda_lo_pactado (pactada valorDeMercado : Centimos) :
    retribucionComputable false pactada valorDeMercado = pactada := rfl

/-- [L15/2012 6.2] La base imponible se determina para cada instalación en la que se realiza la
  actividad. -/
def baseImponibleDeCadaInstalacion (retribucionesPorInstalacion : List (List Centimos)) : List Centimos :=
  retribucionesPorInstalacion.map baseImponibleDelIVPEE

/-- [L15/2012 6.2] Hay tantas bases imponibles como instalaciones: no hay una base única por
  contribuyente. -/
theorem hay_una_base_por_instalacion (retribucionesPorInstalacion : List (List Centimos)) :
    (baseImponibleDeCadaInstalacion retribucionesPorInstalacion).length =
      retribucionesPorInstalacion.length := by
  simp [baseImponibleDeCadaInstalacion]

example : baseImponibleDeCadaInstalacion [[euros 100], [euros 200, euros 300]] =
    [euros 100, euros 500] := by decide

/-! ## IVPEE: periodo impositivo, devengo, tipo y cuota ([L15/2012 7], [L15/2012 8], [L15/2012 9])
-/

/-- [L15/2012 7.1] Días del periodo impositivo: el año natural, salvo cese en la actividad, en que
  termina el día del cese. -/
def diasDelPeriodoImpositivoDelIVPEE (diasDelAnio : Nat) (hayCese : Bool) (diaDelCese : Nat) : Nat :=
  match hayCese with
  | true => diaDelCese
  | false => diasDelAnio

example : diasDelPeriodoImpositivoDelIVPEE 365 false 0 = 365 := by decide
example : diasDelPeriodoImpositivoDelIVPEE 365 true 100 = 100 := by decide
example : diasDelPeriodoImpositivoDelIVPEE 366 false 0 = 366 := by decide

/-- [L15/2012 7.2] El impuesto se devenga el último día del periodo impositivo. -/
def diaDeDevengoDelIVPEE (diasDelAnio : Nat) (hayCese : Bool) (diaDelCese : Nat) : Nat :=
  diasDelPeriodoImpositivoDelIVPEE diasDelAnio hayCese diaDelCese

example : diaDeDevengoDelIVPEE 365 false 0 = 365 := by decide
example : diaDeDevengoDelIVPEE 365 true 100 = 100 := by decide

/-- [L15/2012 7.2] Sin cese el devengo es el último día del año natural; con cese, el día del cese.
-/
theorem el_devengo_cierra_el_periodo (diasDelAnio diaDelCese : Nat) :
    diaDeDevengoDelIVPEE diasDelAnio false diaDelCese = diasDelAnio ∧
      diaDeDevengoDelIVPEE diasDelAnio true diaDelCese = diaDelCese := by
  constructor <;> rfl

/-- [L15/2012 8] Tramos temporales del tipo de gravamen del IVPEE. -/
inductive TramoDelTipoDelIVPEE where
  /-- [L15/2012 8] Periodos impositivos anteriores a 2027, cuyo tipo no consta en el texto
  consolidado. -/
  | anteriorADosMilVeintisiete
  /-- [L15/2012 8] De 1 de enero a 31 de diciembre de 2027: 3,5 por ciento. -/
  | dosMilVeintisiete
  /-- [L15/2012 8] Desde el 1 de enero de 2028, con vigencia indefinida: 0 por ciento. -/
  | desdeDosMilVeintiocho
  deriving Repr, DecidableEq

/-- [L15/2012 8] Tramo del tipo que corresponde a cada año natural. -/
def tramoDelTipoDelIVPEE (anio : Nat) : TramoDelTipoDelIVPEE :=
  if anio = 2027 then .dosMilVeintisiete
  else if 2028 ≤ anio then .desdeDosMilVeintiocho
  else .anteriorADosMilVeintisiete

/-- [L15/2012 8] Tipo de gravamen de cada tramo, en puntos básicos. -/
def tipoDelTramoDelIVPEE (t : TramoDelTipoDelIVPEE) (c : Criterios := {}) : PuntosBasicos :=
  match t with
  | .anteriorADosMilVeintisiete => c.tipoIVPEEAnteriorA2027
  | .dosMilVeintisiete => 350
  | .desdeDosMilVeintiocho => 0

/-- [L15/2012 8] Tipo de gravamen exigible en cada año natural. -/
def tipoDelIVPEEEn (anio : Nat) (c : Criterios := {}) : PuntosBasicos :=
  tipoDelTramoDelIVPEE (tramoDelTipoDelIVPEE anio) c

example : tramoDelTipoDelIVPEE 2026 = .anteriorADosMilVeintisiete := by decide
example : tramoDelTipoDelIVPEE 2027 = .dosMilVeintisiete := by decide
example : tramoDelTipoDelIVPEE 2028 = .desdeDosMilVeintiocho := by decide
example : tramoDelTipoDelIVPEE 2050 = .desdeDosMilVeintiocho := by decide
example : tipoDelIVPEEEn 2026 = 700 := by decide
example : tipoDelIVPEEEn 2027 = 350 := by decide
example : tipoDelIVPEEEn 2028 = 0 := by decide
example : tipoDelIVPEEEn 2026 { tipoIVPEEAnteriorA2027 := 0 } = 0 := by decide

theorem el_tipo_de_dos_mil_veintisiete_es_el_tres_y_medio :
    tipoDelIVPEEEn 2027 = 350 := rfl

/-- [L15/2012 8] Desde 2028 el tipo es del 0 por ciento con vigencia indefinida: ningún año
  posterior vuelve a tributar. -/
theorem desde_dos_mil_veintiocho_el_tipo_es_cero (anio : Nat) (h : 2028 ≤ anio) (c : Criterios) :
    tipoDelIVPEEEn anio c = 0 := by
  have hne : ¬ (anio = 2027) := by
    intro he
    rw [he] at h
    exact absurd h (by decide)
  unfold tipoDelIVPEEEn tipoDelTramoDelIVPEE tramoDelTipoDelIVPEE
  rw [ite_eq_right hne, ite_eq_left h]

/-- [L15/2012 9] La cuota íntegra es la cantidad resultante de aplicar a la base imponible el tipo
  de gravamen. -/
def cuotaIntegraDelIVPEE (base : Centimos) (anio : Nat) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos base (tipoDelIVPEEEn anio c)

theorem la_cuota_del_ivpee_de_base_cero (anio : Nat) (c : Criterios) :
    cuotaIntegraDelIVPEE 0 anio c = 0 :=
  aplicarPuntosBasicos_cero _

/-- [L15/2012 9] La cuota íntegra crece con la base imponible. -/
theorem la_cuota_del_ivpee_es_monotona {a b : Centimos} (anio : Nat) (c : Criterios) (h : a ≤ b) :
    cuotaIntegraDelIVPEE a anio c ≤ cuotaIntegraDelIVPEE b anio c :=
  Nat.div_le_div_right (Nat.mul_le_mul_right (tipoDelIVPEEEn anio c) h)

example : cuotaIntegraDelIVPEE (euros 1000000) 2026 = euros 70000 := by decide
example : cuotaIntegraDelIVPEE (euros 1000000) 2027 = euros 35000 := by decide
example : cuotaIntegraDelIVPEE (euros 1000000) 2028 = 0 := by decide
example : cuotaIntegraDelIVPEE (euros 1000000) 2026 { tipoIVPEEAnteriorA2027 := 0 } = 0 := by decide

/-- [L15/2012 9] Con tipo cero la cuota íntegra es cero, sea cual sea la base. -/
theorem con_tipo_cero_la_cuota_es_cero (base : Centimos) (c : Criterios) :
    cuotaIntegraDelIVPEE base 2028 c = 0 := by
  unfold cuotaIntegraDelIVPEE aplicarPuntosBasicos
  rw [desde_dos_mil_veintiocho_el_tipo_es_cero 2028 (by decide) c, Nat.mul_zero]

/-- [L15/2012 9] La cuota nunca supera la base cuando el tipo es inferior al 100 por ciento. -/
theorem la_cuota_del_ivpee_no_supera_la_base (base : Centimos) (anio : Nat) (c : Criterios)
    (h : tipoDelIVPEEEn anio c ≤ 10000) : cuotaIntegraDelIVPEE base anio c ≤ base := by
  unfold cuotaIntegraDelIVPEE
  exact aplicarPuntosBasicos_no_aumenta_el_importe base h

/-! ## IVPEE: liquidación y pagos fraccionados ([L15/2012 10]) -/

/-- [L15/2012 10.1] Mes en que los contribuyentes autoliquidan el impuesto e ingresan la cuota: el
  de noviembre posterior al de devengo, con las medidas definitivas de la producción eléctrica. -/
def mesDeLaAutoliquidacionDelIVPEE : Nat := 11

/-- [L15/2012 10.1] La autoliquidación del IVPEE se presenta dentro del mes de noviembre. -/
theorem la_autoliquidacion_del_ivpee_es_de_noviembre : mesDeLaAutoliquidacionDelIVPEE = 11 := rfl

/-- [L15/2012 10.1] Año de la autoliquidación: el del mes de noviembre posterior al de devengo. Si el
  devengo cae antes de noviembre, es el mismo año; en noviembre o después —el 31 de diciembre del
  [L15/2012 7.2]—, el siguiente.
  Caso: una instalación cuyo periodo impositivo es todo 2026 autoliquida en noviembre de 2027 y otra
  que cesa el 30 de junio de 2026, en noviembre de 2026.
  Fuente: [L15/2012 10.1] («dentro del mes de noviembre posterior al de devengo») y [L15/2012 7.2]. -/
def anioDeLaAutoliquidacionDelIVPEE (anioDeDevengo mesDeDevengo : Nat) : Nat :=
  match decide (mesDeDevengo < mesDeLaAutoliquidacionDelIVPEE) with
  | true => anioDeDevengo
  | false => anioDeDevengo + 1

example : anioDeLaAutoliquidacionDelIVPEE 2026 6 = 2026 := by decide
example : anioDeLaAutoliquidacionDelIVPEE 2026 11 = 2027 := by decide
example : anioDeLaAutoliquidacionDelIVPEE 2026 12 = 2027 := by decide

/-- [L15/2012 10.1] Con el devengo al cierre del año natural la autoliquidación cae en el noviembre
  del año siguiente; con el cese en junio, en el del mismo año. -/
theorem el_devengo_de_diciembre_traslada_la_autoliquidacion_al_anio_siguiente :
    anioDeLaAutoliquidacionDelIVPEE 2026 12 = 2027 ∧
      anioDeLaAutoliquidacionDelIVPEE 2026 6 = 2026 := by
  decide

/-- [L15/2012 10.2] Meses en los que se presentan los pagos fraccionados: mayo, septiembre,
  noviembre y febrero del año siguiente. -/
def mesesDeLosPagosFraccionadosDelIVPEE : List Nat := [5, 9, 11, 2]

theorem hay_cuatro_pagos_fraccionados_al_anio : mesesDeLosPagosFraccionadosDelIVPEE.length = 4 := by decide

/-- [L15/2012 10.2] Los cuatro pagos fraccionados cubren tres, seis, nueve y doce meses del año
  natural. -/
def mesesAcumuladosDeCadaPagoFraccionado : List Nat := [3, 6, 9, 12]

theorem el_ultimo_pago_cubre_el_anio_completo :
    mesesAcumuladosDeCadaPagoFraccionado = [3, 6, 9, 12] := rfl

/-- [L15/2012 10.3] Umbral de 500.000 euros de valor de la producción del año natural anterior. -/
def umbralDeLosPagosFraccionadosDelIVPEE : Centimos := euros 500000

/-- [L15/2012 10.3] Si el valor de la producción de todas las instalaciones no supera 500.000 euros,
  solo se presenta el pago fraccionado de noviembre; si los supera, los cuatro. -/
def pagosFraccionadosExigibles (valorDeLaProduccionDelAnioAnterior : Centimos) : List Nat :=
  match decide (umbralDeLosPagosFraccionadosDelIVPEE < valorDeLaProduccionDelAnioAnterior) with
  | true => mesesDeLosPagosFraccionadosDelIVPEE
  | false => [11]

example : pagosFraccionadosExigibles 0 = [11] := by decide
example : pagosFraccionadosExigibles (euros 500000) = [11] := by decide
example : pagosFraccionadosExigibles (euros 500001) = [5, 9, 11, 2] := by decide
example : pagosFraccionadosExigibles (euros 1000000) = [5, 9, 11, 2] := by decide

/-- [L15/2012 10.3] El umbral es exacto: quien ingresa justo 500.000 euros presenta un solo pago
  fraccionado y quien ingresa un céntimo más presenta los cuatro. -/
theorem el_umbral_de_los_pagos_fraccionados_es_exacto :
    pagosFraccionadosExigibles (euros 500000) = [11] ∧
      pagosFraccionadosExigibles (euros 500001) = [5, 9, 11, 2] := by
  decide

/-- [L15/2012 10.3] Con la actividad desarrollada menos de un año natural, el valor de la producción
  se eleva al año. -/
def elevarAlAnio (valorDeLaProduccion : Centimos) (diasDeActividad diasDelAnio : Nat) : Centimos :=
  match diasDeActividad with
  | 0 => 0
  | _ => valorDeLaProduccion * diasDelAnio / diasDeActividad

example : elevarAlAnio (euros 1000) 365 365 = euros 1000 := by decide
example : elevarAlAnio (euros 1000) 73 365 = euros 5000 := by decide
example : elevarAlAnio (euros 1000) 0 365 = 0 := by decide

/-- [L15/2012 10.3] Elevar al año una actividad que duró todo el año no cambia el valor de la
  producción. -/
theorem elevar_al_anio_no_cambia_el_anio_completo (valor : Centimos) (dias : Nat) (h : 0 < dias) :
    elevarAlAnio valor dias dias = valor := by
  unfold elevarAlAnio
  cases dias with
  | zero => exact absurd h (by decide)
  | succ k => exact Nat.mul_div_cancel valor (Nat.succ_pos k)

/-- [L15/2012 10.3] El pago fraccionado se calcula sobre el valor de la producción acumulada desde
  el inicio del periodo, aplicando el tipo y deduciendo los pagos ya realizados. -/
def pagoFraccionadoDelIVPEE (valorAcumuladoDeLaProduccion pagosYaRealizados : Centimos) (anio : Nat)
    (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos valorAcumuladoDeLaProduccion (tipoDelIVPEEEn anio c) - pagosYaRealizados

example : pagoFraccionadoDelIVPEE (euros 1000000) 0 2026 = euros 70000 := by decide
example : pagoFraccionadoDelIVPEE (euros 1000000) (euros 70000) 2026 = 0 := by decide
example : pagoFraccionadoDelIVPEE (euros 1000000) (euros 100000) 2026 = 0 := by decide

/-- [L15/2012 10.3] El pago fraccionado crece con el valor de la producción acumulada. -/
theorem el_pago_fraccionado_crece_con_la_produccion {a b : Centimos} (pagos : Centimos) (anio : Nat)
    (c : Criterios) (h : a ≤ b) :
    pagoFraccionadoDelIVPEE a pagos anio c ≤ pagoFraccionadoDelIVPEE b pagos anio c :=
  Nat.sub_le_sub_right
    (Nat.div_le_div_right (Nat.mul_le_mul_right (tipoDelIVPEEEn anio c) h)) _

/-- [L15/2012 10.4] Trimestre en el que se realiza el primer pago fraccionado cuando la actividad
  empieza después del 1 de enero: aquel en el que el valor de la producción acumulado supera los
  500.000 euros. -/
def primerTrimestreQueSuperaElUmbral (valoresAcumuladosPorTrimestre : List Centimos) : Option Nat :=
  match valoresAcumuladosPorTrimestre with
  | [] => none
  | v :: resto =>
    if umbralDeLosPagosFraccionadosDelIVPEE < v then some 1
    else (primerTrimestreQueSuperaElUmbral resto).map (fun t => t + 1)

example : primerTrimestreQueSuperaElUmbral [] = none := by decide
example : primerTrimestreQueSuperaElUmbral [euros 400000] = none := by decide
example : primerTrimestreQueSuperaElUmbral [euros 100000, euros 600000] = some 2 := by decide
example : primerTrimestreQueSuperaElUmbral [euros 600000, euros 700000] = some 1 := by decide
example : primerTrimestreQueSuperaElUmbral [euros 100000, euros 200000, euros 300000] = none := by decide

/-- [L15/2012 10.4] Si el primer trimestre ya supera el umbral, el primer pago es el del primer
  trimestre. -/
theorem si_el_primer_trimestre_supera_el_umbral_paga_en_el_primero (v : Centimos) (resto : List Centimos)
    (h : umbralDeLosPagosFraccionadosDelIVPEE < v) :
    primerTrimestreQueSuperaElUmbral (v :: resto) = some 1 := by
  unfold primerTrimestreQueSuperaElUmbral
  exact ite_eq_left h

/-- [L15/2012 10.5] Si el importe total que corresponde percibir al contribuyente no es conocido en
  el momento de realizar el pago fraccionado, el contribuyente lo fija provisionalmente en función
  de la última liquidación provisional del operador del sistema o, en su caso, de la Comisión
  Nacional de Energía, anterior al inicio del plazo de realización del pago. -/
def valorProvisionalDeLaProduccionDelIVPEE (importeConocido : Option Centimos)
    (ultimaLiquidacionProvisional : Centimos) : Centimos :=
  match importeConocido with
  | some importe => importe
  | none => ultimaLiquidacionProvisional

example : valorProvisionalDeLaProduccionDelIVPEE (some (euros 100000)) (euros 90000) = euros 100000 := by
  decide
example : valorProvisionalDeLaProduccionDelIVPEE none (euros 90000) = euros 90000 := by decide

/-- [L15/2012 10.5] Conocido el importe, no se sustituye por la última liquidación provisional del
  operador del sistema: la fijación provisional solo suple lo que no consta. -/
theorem el_importe_conocido_no_se_sustituye_por_la_liquidacion_provisional (importe
    ultimaLiquidacionProvisional : Centimos) :
    valorProvisionalDeLaProduccionDelIVPEE (some importe) ultimaLiquidacionProvisional = importe := rfl

/-- [L15/2012 10.6] Con tipo del 0 por ciento los contribuyentes no autoliquidan ni realizan pagos
  fraccionados. -/
def hayQueLiquidarElIVPEE (anio : Nat) (c : Criterios := {}) : Bool :=
  decide (tipoDelIVPEEEn anio c ≠ 0)

example : hayQueLiquidarElIVPEE 2027 = true := by decide
example : hayQueLiquidarElIVPEE 2028 = false := by decide
example : hayQueLiquidarElIVPEE 2026 = true := by decide

/-- [L15/2012 10.6] Desde 2028 no hay autoliquidación ni pagos fraccionados del IVPEE. -/
theorem desde_dos_mil_veintiocho_no_hay_que_liquidar (anio : Nat) (h : 2028 ≤ anio) (c : Criterios) :
    hayQueLiquidarElIVPEE anio c = false := by
  unfold hayQueLiquidarElIVPEE
  rw [desde_dos_mil_veintiocho_el_tipo_es_cero anio h c]
  rfl

/-! ## Impuestos nucleares: hechos imponibles, contribuyentes y bases ([L15/2012 15], [L15/2012 16],
  [L15/2012 17], [L15/2012 18]) -/

/-- [L15/2012 15.1] Hechos imponibles de los impuestos sobre la producción de combustible nuclear
  gastado y de residuos radiactivos resultantes de la generación de energía nucleoeléctrica. -/
inductive HechoImponibleNuclear where
  /-- [L15/2012 15.1.a] Producción de combustible nuclear gastado resultante de cada reactor
  nuclear. -/
  | produccionDeCombustibleNuclearGastado
  /-- [L15/2012 15.1.b] Producción de residuos radiactivos resultantes de la generación de energía
  nucleoeléctrica. -/
  | produccionDeResiduosRadiactivos
  deriving Repr, DecidableEq

/-- [L15/2012 15.2] Hay hecho imponible por la extracción del combustible del reactor, salvo que se
  trate de la ulterior extracción de un combustible reintroducido que ya se gravó en una extracción
  anterior. -/
def HayHechoImponiblePorExtraccion (extraidoDelReactor reintroducidoConPosterioridad
    yaGravadoEnUnaExtraccionAnterior : Bool) : Bool :=
  extraidoDelReactor && !(reintroducidoConPosterioridad && yaGravadoEnUnaExtraccionAnterior)

example : HayHechoImponiblePorExtraccion true false false = true := by decide
example : HayHechoImponiblePorExtraccion true true true = false := by decide
example : HayHechoImponiblePorExtraccion true true false = true := by decide
example : HayHechoImponiblePorExtraccion false true false = false := by decide

/-- [L15/2012 15.2] La reintroducción y nueva extracción de un combustible ya gravado no vuelve a
  tributar. -/
theorem la_extraccion_ya_gravada_no_vuelve_a_tributar :
    HayHechoImponiblePorExtraccion true true true = false := by
  decide

/-- [L15/2012 15.2] La excepción exige las dos cosas: que el combustible se haya reintroducido y que
  ya se gravára. Si no se gravó antes, la nueva extracción sí realiza el hecho imponible. -/
theorem sin_gravamen_anterior_la_extraccion_tributa :
    HayHechoImponiblePorExtraccion true true false = true := by
  decide

/-- [L15/2012 16.1] [L15/2012 16.2] Sujetos de la instalación nuclear. -/
structure InstalacionNuclear where
  /-- [L15/2012 16.1] El propietario explota la instalación y realiza el hecho imponible. -/
  explotaLaInstalacion : Bool := true
  /-- [L15/2012 16.2] El propietario es distinto de quien explota la instalación. -/
  propietarioDistintoDeQuienExplota : Bool := false
  deriving Repr, DecidableEq

/-- [L15/2012 16.2] Solo hay responsable solidario cuando el propietario no coincide con quien
  explota la instalación. -/
def HayResponsableSolidario (i : InstalacionNuclear) : Bool :=
  i.propietarioDistintoDeQuienExplota

theorem el_propietario_que_explota_no_es_responsable_solidario :
    HayResponsableSolidario {} = false := by
  decide

/-- [L15/2012 16.2] El propietario que no explota la instalación responde solidariamente de la deuda
  del impuesto. -/
theorem el_propietario_que_no_explota_responde_solidariamente :
    HayResponsableSolidario { propietarioDistintoDeQuienExplota := true } = true := by
  decide

/-- [L15/2012 17.1] La base imponible son los kilogramos de metal pesado —uranio y plutonio—
  contenidos en el combustible nuclear gastado. -/
def baseImponibleDelCombustibleNuclear (kilogramosDeUranio kilogramosDePlutonio : Nat) : Nat :=
  kilogramosDeUranio + kilogramosDePlutonio

example : baseImponibleDelCombustibleNuclear 0 0 = 0 := by decide
example : baseImponibleDelCombustibleNuclear 900 100 = 1000 := by decide

/-- [L15/2012 17.1] La base crece con cada uno de los dos metales pesados y no incluye ningún otro
  material del combustible. -/
theorem la_base_del_combustible_crece_con_cada_metal {a b : Nat} (c : Nat) (h : a ≤ b) :
    baseImponibleDelCombustibleNuclear a c ≤ baseImponibleDelCombustibleNuclear b c :=
  Nat.add_le_add_right h c

/-- [L15/2012 17.3] En el cese definitivo de la explotación la base es la media aritmética del peso
  del metal pesado contenido en el combustible extraído definitivamente en las cuatro paradas de
  recarga anteriores. -/
def baseEnElCeseDefinitivo (paradaUno paradaDos paradaTres paradaCuatro : Nat) : Nat :=
  (paradaUno + paradaDos + paradaTres + paradaCuatro) / 4

example : baseEnElCeseDefinitivo 100 100 100 100 = 100 := by decide
example : baseEnElCeseDefinitivo 100 200 300 400 = 250 := by decide
example : baseEnElCeseDefinitivo 0 0 0 1000 = 250 := by decide

/-- [L15/2012 17.3] La media de las cuatro paradas no supera la suma del combustible extraído en
  ellas. -/
theorem la_base_del_cese_no_supera_la_suma_de_las_paradas (a b c d : Nat) :
    baseEnElCeseDefinitivo a b c d ≤ a + b + c + d :=
  Nat.div_le_self _ _

/-- [L15/2012 17.3] La base del cese definitivo crece con el combustible extraído en cada una de las
  cuatro paradas anteriores. -/
theorem la_base_del_cese_crece_con_cada_parada (a b c d q : Nat) (h : a ≤ q) :
    baseEnElCeseDefinitivo a b c d ≤ baseEnElCeseDefinitivo q b c d :=
  Nat.div_le_div_right (Nat.add_le_add_right (Nat.add_le_add_right (Nat.add_le_add_right h b) c) d)

/-- [L15/2012 17bis] Tipo impositivo del impuesto sobre la producción de combustible nuclear
  gastado: 2.190 euros por kilogramo de metal pesado, en céntimos. -/
def tipoDelCombustibleNuclear : CentimosPorKilogramo := 219000

/-- [L15/2012 17bis] La cuota tributaria es el resultado de aplicar a la base imponible el tipo. -/
def cuotaDelCombustibleNuclear (kilogramosDeMetalPesado : Nat) : Centimos :=
  kilogramosDeMetalPesado * tipoDelCombustibleNuclear

example : cuotaDelCombustibleNuclear 0 = 0 := by decide
example : cuotaDelCombustibleNuclear 1 = euros 2190 := by decide
example : cuotaDelCombustibleNuclear 100 = euros 219000 := by decide

/-- [L15/2012 17bis] La cuota del combustible nuclear es proporcional al metal pesado extraído. -/
theorem la_cuota_del_combustible_crece_con_la_base {a b : Nat} (h : a ≤ b) :
    cuotaDelCombustibleNuclear a ≤ cuotaDelCombustibleNuclear b :=
  Nat.mul_le_mul_right _ h

/-- [L15/2012 18.1] La base imponible son los metros cúbicos de residuos radiactivos de media, baja
  y muy baja actividad producidos, acondicionados para su almacenamiento temporal en el propio
  emplazamiento. -/
def baseImponibleDeLosResiduosRadiactivos (metrosCubicosDeMediaYBaja metrosCubicosDeMuyBaja : MetrosCubicos) :
    MetrosCubicos :=
  metrosCubicosDeMediaYBaja + metrosCubicosDeMuyBaja

/-- [L15/2012 18bis] [L15/2012 24.1.c] Nivel de actividad de los residuos radiactivos. -/
inductive ActividadDelResiduo where
  /-- Residuos de baja y media actividad. -/
  | bajaYMedia
  /-- Residuos de muy baja actividad. -/
  | muyBaja
  deriving Repr, DecidableEq

/-- [L15/2012 18bis] Tipos del impuesto sobre la producción de residuos radiactivos, en céntimos por
  metro cúbico: 6.000 euros para los de baja y media actividad y 1.000 para los de muy baja. -/
def tipoDeLosResiduosRadiactivos : ActividadDelResiduo → CentimosPorMetroCubico
  | .bajaYMedia => 600000
  | .muyBaja => 100000

/-- [L15/2012 18bis] La cuota tributaria de los residuos radiactivos resulta de aplicar a la base el
  tipo que corresponda a su actividad. -/
def cuotaDeLosResiduosRadiactivos (a : ActividadDelResiduo) (metrosCubicos : MetrosCubicos) : Centimos :=
  metrosCubicos * tipoDeLosResiduosRadiactivos a

example : cuotaDeLosResiduosRadiactivos .bajaYMedia 1 = euros 6000 := by decide
example : cuotaDeLosResiduosRadiactivos .muyBaja 1 = euros 1000 := by decide
example : cuotaDeLosResiduosRadiactivos .bajaYMedia 0 = 0 := by decide

/-- [L15/2012 18bis] Los residuos de muy baja actividad se gravan por debajo de los de baja y media.
-/
theorem los_residuos_de_muy_baja_actividad_pagan_menos :
    tipoDeLosResiduosRadiactivos .muyBaja < tipoDeLosResiduosRadiactivos .bajaYMedia := by
  decide

/-! ## Impuestos nucleares: periodos, devengos y liquidación ([L15/2012 17ter], [L15/2012 17quater],
  [L15/2012 18ter], [L15/2012 18quater]) -/

/-- [L15/2012 17quater.1] [L15/2012 18quater.1] [L15/2012 26.1] Plazo de autoliquidación: los veinte
  primeros días naturales del mes siguiente a la conclusión del periodo impositivo. -/
def diasNaturalesParaLiquidarLosImpuestosNucleares : Nat := 20

theorem el_plazo_de_liquidacion_nuclear_es_de_veinte_dias :
    diasNaturalesParaLiquidarLosImpuestosNucleares = 20 := rfl

/-- [L15/2012 17quater.2] [L15/2012 18quater.2] Meses de los pagos fraccionados del combustible
  gastado y de los residuos radiactivos: los primeros veinte días naturales de junio y diciembre. -/
def mesesDeLosPagosDeLosImpuestosNucleares : List Nat := [6, 12]

theorem hay_dos_pagos_fraccionados_nucleares :
    mesesDeLosPagosDeLosImpuestosNucleares.length = 2 := by
  decide

/-- [L15/2012 26.2] Meses de los pagos fraccionados del almacenamiento en instalaciones
  centralizadas: los primeros veinte días naturales de abril, julio y octubre. -/
def mesesDeLosPagosDelAlmacenamiento : List Nat := [4, 7, 10]

theorem hay_tres_pagos_fraccionados_del_almacenamiento :
    mesesDeLosPagosDelAlmacenamiento.length = 3 := by
  decide

/-- [L15/2012 17quater.3] Base del pago fraccionado del combustible gastado: los kilogramos que se
  estima extraer multiplicados por el cociente entre los días transcurridos y los días previstos del
  periodo. -/
def baseDelPagoFraccionadoDelCombustible (kilogramosEstimados diasTranscurridos diasPrevistos : Nat) : Nat :=
  match diasPrevistos with
  | 0 => 0
  | _ => kilogramosEstimados * diasTranscurridos / diasPrevistos

example : baseDelPagoFraccionadoDelCombustible 1000 0 100 = 0 := by decide
example : baseDelPagoFraccionadoDelCombustible 1000 50 100 = 500 := by decide
example : baseDelPagoFraccionadoDelCombustible 1000 100 100 = 1000 := by decide
example : baseDelPagoFraccionadoDelCombustible 1000 50 0 = 0 := by decide
example : baseDelPagoFraccionadoDelCombustible 1000 100 50 = 2000 := by decide

/-- [L15/2012 17quater.3] Al concluir el periodo el pago fraccionado se calcula sobre todos los
  kilogramos estimados: el cociente de días vale uno. -/
theorem al_cerrar_el_periodo_la_base_es_la_estimada (kilogramos dias : Nat) (h : 0 < dias) :
    baseDelPagoFraccionadoDelCombustible kilogramos dias dias = kilogramos := by
  unfold baseDelPagoFraccionadoDelCombustible
  cases dias with
  | zero => exact absurd h (by decide)
  | succ k => exact Nat.mul_div_cancel kilogramos (Nat.succ_pos k)

/-- [L15/2012 17quater.3] Al inicio del periodo, con cero días transcurridos, la base del pago
  fraccionado es cero. -/
theorem al_inicio_del_periodo_la_base_es_cero (kilogramos dias : Nat) :
    baseDelPagoFraccionadoDelCombustible kilogramos 0 dias = 0 := by
  unfold baseDelPagoFraccionadoDelCombustible
  cases dias with
  | zero => rfl
  | succ k => exact Nat.zero_div _

/-- [L15/2012 17ter.1] El periodo impositivo del combustible gastado coincide con el ciclo de
  operación de cada reactor: hay tantos periodos impositivos como reactores. -/
def periodosImpositivosDelCombustible (reactores : List Nat) : Nat :=
  reactores.length

theorem hay_un_periodo_por_reactor (reactores : List Nat) :
    periodosImpositivosDelCombustible reactores = reactores.length := rfl

/-- [L15/2012 18ter.1] El periodo impositivo de los residuos radiactivos coincide con el año
  natural. -/
def diasDelPeriodoDeLosResiduos (diasDelAnio : Nat) (hayCese : Bool) (diaDelCese : Nat) : Nat :=
  match hayCese with
  | true => diaDelCese
  | false => diasDelAnio

/-- [L15/2012 18ter.3] El impuesto sobre los residuos radiactivos se devenga el último día del
  periodo impositivo. -/
theorem el_devengo_de_los_residuos_cierra_el_periodo (diasDelAnio diaDelCese : Nat) :
    diasDelPeriodoDeLosResiduos diasDelAnio false diaDelCese = diasDelAnio ∧
      diasDelPeriodoDeLosResiduos diasDelAnio true diaDelCese = diaDelCese := by
  constructor <;> rfl

/-! ## Impuesto sobre el almacenamiento en instalaciones centralizadas ([L15/2012 19] a
  [L15/2012 26]) -/

/-- [L15/2012 19] Es instalación centralizada la que puede almacenar combustible nuclear gastado y
  residuos radiactivos procedentes de diversas instalaciones u orígenes. -/
def EsInstalacionCentralizada (puedeAlmacenarMaterialesDeDiversasInstalaciones : Bool) : Bool :=
  puedeAlmacenarMaterialesDeDiversasInstalaciones

example : EsInstalacionCentralizada true = true := by decide
example : EsInstalacionCentralizada false = false := by decide

/-- [L15/2012 20] Exenciones del impuesto sobre el almacenamiento en instalaciones centralizadas. -/
inductive ExencionDelAlmacenamiento where
  /-- [L15/2012 20] Residuos radiactivos procedentes de actividades médicas o científicas. -/
  | residuosDeActividadesMedicasOCientificas
  /-- [L15/2012 20] Residuos de incidentes excepcionales en instalaciones industriales no sujetas a
  la reglamentación nuclear. -/
  | residuosDeIncidentesExcepcionales
  deriving Repr, DecidableEq

/-- [L15/2012 20] La exención de los residuos médicos o científicos es incondicional; la de los
  incidentes excepcionales exige que el Consejo de Seguridad Nuclear los califique como tales. -/
def ExentaDelAlmacenamiento : ExencionDelAlmacenamiento → Bool → Bool
  | .residuosDeActividadesMedicasOCientificas, _ => true
  | .residuosDeIncidentesExcepcionales, calificadoPorElConsejoDeSeguridadNuclear =>
    calificadoPorElConsejoDeSeguridadNuclear

example : ExentaDelAlmacenamiento .residuosDeActividadesMedicasOCientificas false = true := by decide
example : ExentaDelAlmacenamiento .residuosDeIncidentesExcepcionales false = false := by decide
example : ExentaDelAlmacenamiento .residuosDeIncidentesExcepcionales true = true := by decide

/-- [L15/2012 20] Los residuos de actividades médicas o científicas están exentos sin necesidad de
  calificación alguna. -/
theorem los_residuos_medicos_estan_exentos_sin_calificacion (calificado : Bool) :
    ExentaDelAlmacenamiento .residuosDeActividadesMedicasOCientificas calificado = true := by
  cases calificado <;> rfl

/-- [L15/2012 21] Son contribuyentes del impuesto los titulares de las instalaciones. -/
def EsContribuyenteDelAlmacenamiento (esTitularDeLaInstalacion : Bool) : Bool :=
  esTitularDeLaInstalacion

example : EsContribuyenteDelAlmacenamiento true = true := by decide
example : EsContribuyenteDelAlmacenamiento false = false := by decide

/-- [L15/2012 22.1] Conceptos de la base imponible del impuesto sobre el almacenamiento en
  instalaciones centralizadas. -/
inductive ConceptoDelAlmacenamiento where
  /-- [L15/2012 22.1.a] Diferencia entre el peso del metal pesado contenido en el combustible
  almacenado al final y al inicio del periodo impositivo, en kilogramos. -/
  | combustibleGastado
  /-- [L15/2012 22.1.b] Diferencia entre el volumen de residuos de alta actividad, distintos del
  combustible, o de media actividad y vida larga, al final y al inicio del periodo, en metros
  cúbicos. -/
  | residuosDeAltaActividadOMediaYVidaLarga
  /-- [L15/2012 22.1.c] Volumen de residuos de media actividad no incluidos en la letra b) y de baja
  o muy baja actividad introducidos en la instalación durante el periodo, en metros cúbicos. -/
  | residuosDeMediaBajaYMuyBajaActividad
  deriving Repr, DecidableEq

/-- [L15/2012 22.1.a] [L15/2012 22.1.b] La base de los dos primeros conceptos es la diferencia entre
  lo almacenado al final y al inicio del periodo impositivo. -/
def diferenciaDeExistencias (existenciasAlFinal existenciasAlInicio : Nat) : Nat :=
  existenciasAlFinal - existenciasAlInicio

example : diferenciaDeExistencias 120 100 = 20 := by decide
example : diferenciaDeExistencias 100 120 = 0 := by decide
example : diferenciaDeExistencias 100 100 = 0 := by decide

/-- [L15/2012 22.1.a] Si el almacenamiento disminuye, la diferencia no es negativa: la base es cero.
-/
theorem si_el_almacenamiento_disminuye_la_base_es_cero {alFinal alInicio : Nat} (h : alFinal ≤ alInicio) :
    diferenciaDeExistencias alFinal alInicio = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [L15/2012 22.1.b] La base de los conceptos por diferencias crece con lo almacenado al final del
  periodo. -/
theorem la_diferencia_crece_con_lo_almacenado {a b c : Nat} (h : a ≤ b) :
    diferenciaDeExistencias a c ≤ diferenciaDeExistencias b c :=
  Nat.sub_le_sub_right h c

/-- [L15/2012 23.1] Coeficiente multiplicador K de reducción de la base liquidable, en milésimas de
  la unidad. -/
abbrev MilesimasDeCoeficiente := Nat

/-- [L15/2012 23.1] Base liquidable del almacenamiento de residuos de media, baja y muy baja
  actividad: la base imponible multiplicada por el coeficiente K. La fórmula de K del apartado 2 se
  publica como imagen en el «Boletín Oficial del Estado», de modo que el módulo recibe K como
  parámetro. -/
def baseLiquidableDelAlmacenamiento (baseImponible : Nat) (coeficienteK : MilesimasDeCoeficiente) : Nat :=
  baseImponible * coeficienteK / 1000

example : baseLiquidableDelAlmacenamiento 1000 1000 = 1000 := by decide
example : baseLiquidableDelAlmacenamiento 1000 500 = 500 := by decide
example : baseLiquidableDelAlmacenamiento 1000 0 = 0 := by decide
example : baseLiquidableDelAlmacenamiento 0 500 = 0 := by decide

/-- [L15/2012 23.1] Un coeficiente de reducción, de valor no superior a la unidad, no aumenta la
  base. -/
theorem la_base_liquidable_no_supera_la_imponible (baseImponible : Nat) {k : MilesimasDeCoeficiente}
    (h : k ≤ 1000) : baseLiquidableDelAlmacenamiento baseImponible k ≤ baseImponible := by
  unfold baseLiquidableDelAlmacenamiento
  exact Nat.div_le_of_le_mul (by
    rw [Nat.mul_comm 1000 baseImponible]
    exact Nat.mul_le_mul_left baseImponible h)

/-- [L15/2012 23.1] Con coeficiente cero no hay base liquidable. -/
theorem con_k_cero_no_hay_base_liquidable (baseImponible : Nat) :
    baseLiquidableDelAlmacenamiento baseImponible 0 = 0 := by
  unfold baseLiquidableDelAlmacenamiento
  rw [Nat.mul_zero]

/-- [L15/2012 24.1] Tipo por unidad de base —kilogramo de metal pesado o metro cúbico— del impuesto
  sobre el almacenamiento, en céntimos. -/
def tipoDelAlmacenamiento : ConceptoDelAlmacenamiento → ActividadDelResiduo → Nat
  | .combustibleGastado, _ => 7000
  | .residuosDeAltaActividadOMediaYVidaLarga, _ => 3000000
  | .residuosDeMediaBajaYMuyBajaActividad, .bajaYMedia => 1000000
  | .residuosDeMediaBajaYMuyBajaActividad, .muyBaja => 200000

/-- [L15/2012 23.1] [L15/2012 24.1] La base liquidable solo se aplica al concepto del art. 22.1.c);
  los demás se gravan sobre la base imponible. -/
def baseGravableDelAlmacenamiento (concepto : ConceptoDelAlmacenamiento) (baseImponible : Nat)
    (coeficienteK : MilesimasDeCoeficiente) : Nat :=
  match concepto with
  | .residuosDeMediaBajaYMuyBajaActividad => baseLiquidableDelAlmacenamiento baseImponible coeficienteK
  | _ => baseImponible

/-- [L15/2012 24.1] Cuota tributaria del impuesto sobre el almacenamiento en instalaciones
  centralizadas. -/
def cuotaDelAlmacenamiento (concepto : ConceptoDelAlmacenamiento) (actividad : ActividadDelResiduo)
    (baseImponible : Nat) (coeficienteK : MilesimasDeCoeficiente) : Centimos :=
  tipoDelAlmacenamiento concepto actividad *
    baseGravableDelAlmacenamiento concepto baseImponible coeficienteK

example : cuotaDelAlmacenamiento .combustibleGastado .bajaYMedia 100 1000 = euros 7000 := by decide
example : cuotaDelAlmacenamiento .residuosDeAltaActividadOMediaYVidaLarga .bajaYMedia 1 1000 =
    euros 30000 := by decide
example : cuotaDelAlmacenamiento .residuosDeMediaBajaYMuyBajaActividad .bajaYMedia 1000 1000 =
    euros 10000000 := by decide
example : cuotaDelAlmacenamiento .residuosDeMediaBajaYMuyBajaActividad .bajaYMedia 1000 500 =
    euros 5000000 := by decide
example : cuotaDelAlmacenamiento .residuosDeMediaBajaYMuyBajaActividad .muyBaja 1000 1000 =
    euros 2000000 := by decide
example : cuotaDelAlmacenamiento .combustibleGastado .bajaYMedia 0 1000 = 0 := by decide

/-- [L15/2012 24.1.c.1.º] [L15/2012 24.1.c.2.º] Los residuos de muy baja actividad se gravan a 2.000
  euros por metro cúbico y los de baja y media a 10.000. -/
theorem el_tipo_de_muy_baja_actividad_es_la_quinta_parte :
    tipoDelAlmacenamiento .residuosDeMediaBajaYMuyBajaActividad .muyBaja * 5 =
      tipoDelAlmacenamiento .residuosDeMediaBajaYMuyBajaActividad .bajaYMedia := by
  decide

/-- [L15/2012 23.1] El coeficiente K no altera la cuota de los conceptos que no tienen base
  liquidable. -/
theorem el_coeficiente_k_solo_afecta_al_concepto_c (actividad : ActividadDelResiduo) (base : Nat)
    (k1 k2 : MilesimasDeCoeficiente) :
    cuotaDelAlmacenamiento .combustibleGastado actividad base k1 =
      cuotaDelAlmacenamiento .combustibleGastado actividad base k2 := rfl

/-- [L15/2012 25.1] El periodo impositivo del almacenamiento coincide con el año natural, salvo
  cese, en que termina el día del cese. -/
def diasDelPeriodoDelAlmacenamiento (diasDelAnio : Nat) (hayCese : Bool) (diaDelCese : Nat) : Nat :=
  match hayCese with
  | true => diaDelCese
  | false => diasDelAnio

/-- [L15/2012 25.2] El impuesto se devenga el último día del periodo impositivo. -/
theorem el_devengo_del_almacenamiento_cierra_el_periodo (diasDelAnio diaDelCese : Nat) :
    diasDelPeriodoDelAlmacenamiento diasDelAnio false diaDelCese = diasDelAnio ∧
      diasDelPeriodoDelAlmacenamiento diasDelAnio true diaDelCese = diaDelCese := by
  constructor <;> rfl

/-! ## Canon por utilización de las aguas continentales para la producción de energía eléctrica
  ([L15/2012 29]) -/

/-- [L15/2012 29.1] La utilización y aprovechamiento de los bienes de dominio público hidráulico
  para la producción de energía eléctrica en barras de central está gravada con el canon. -/
def SujetaAlCanon (produccionDeEnergiaEnBarrasDeCentral : Nat) : Bool :=
  decide (0 < produccionDeEnergiaEnBarrasDeCentral)

example : SujetaAlCanon 0 = false := by decide
example : SujetaAlCanon 1 = true := by decide

/-- [L15/2012 29.2] Hechos que producen el devengo del canon. -/
inductive DevengoDelCanon where
  /-- [L15/2012 29.2] Otorgamiento inicial de la concesión hidroeléctrica. -/
  | otorgamientoInicial
  /-- [L15/2012 29.2] Mantenimiento anual de la concesión hidroeléctrica. -/
  | mantenimientoAnual
  deriving Repr, DecidableEq

/-- [L15/2012 29.2] El canon se devenga con el otorgamiento inicial y con el mantenimiento anual de
  la concesión: un devengo por el otorgamiento y uno por cada año de vigencia.
  Interpretación: el texto no dice si el mantenimiento anual del año del otorgamiento está ya
  comprendido en el otorgamiento inicial; el módulo los cuenta como devengos distintos, de modo que
  una concesión de n años devenga n+1 veces.
  Caso: una concesión hidroeléctrica de 30 años devenga 31 veces —el otorgamiento y treinta
  mantenimientos anuales—; con la otra lectura, el mantenimiento del primer año sería el propio
  otorgamiento y devengaría 30.
  Fuente: [L15/2012 29.2], que añade el art. 112 bis.2 de la Ley de Aguas: «El devengo del canon se
  producirá con el otorgamiento inicial y el mantenimiento anual de la concesión hidroeléctrica y
  será exigible en la cuantía que corresponda y en los plazos que se señalen en las condiciones de
  dicha concesión o autorización». -/
def devengosDelCanon (aniosDeVigencia : Nat) : Nat :=
  aniosDeVigencia + 1

example : devengosDelCanon 0 = 1 := by decide
example : devengosDelCanon 1 = 2 := by decide
example : devengosDelCanon 30 = 31 := by decide

/-- [L15/2012 29.2] Al menos hay un devengo —el del otorgamiento—, cualquiera que sea la vigencia de
  la concesión. -/
theorem siempre_hay_devengo_del_canon (aniosDeVigencia : Nat) : 0 < devengosDelCanon aniosDeVigencia :=
  Nat.succ_pos _

/-- [L15/2012 29.3] Son contribuyentes del canon los concesionarios o quienes se subroguen en su
  lugar. -/
def EsContribuyenteDelCanon (esConcesionarioOSubrogado : Bool) : Bool :=
  esConcesionarioOSubrogado

example : EsContribuyenteDelCanon true = true := by decide
example : EsContribuyenteDelCanon false = false := by decide

/-- [L15/2012 29.4] La base imponible es el valor económico de la energía hidroeléctrica producida y
  medida en barras de central en cada periodo impositivo anual. -/
def baseImponibleDelCanon (valorEconomicoDeLaEnergiaProducida : Centimos) : Centimos :=
  valorEconomicoDeLaEnergiaProducida

example : baseImponibleDelCanon (euros 1000) = euros 1000 := by decide

/-- [L15/2012 29.5] El tipo de gravamen anual del canon es del 22 por ciento del valor de la base
  imponible. -/
def tipoDelCanon : PuntosBasicos := 2200

theorem el_tipo_del_canon_es_el_veintidos_por_ciento : tipoDelCanon = 2200 := rfl

/-- [L15/2012 29.5] La cuota íntegra del canon es la cantidad resultante de aplicar a la base
  imponible el tipo de gravamen. -/
def cuotaIntegraDelCanon (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base tipoDelCanon

example : cuotaIntegraDelCanon (euros 1000000) = euros 220000 := by decide
example : cuotaIntegraDelCanon 0 = 0 := by decide

/-- [L15/2012 29.5] La cuota del canon crece con el valor de la energía producida. -/
theorem la_cuota_del_canon_es_monotona {a b : Centimos} (h : a ≤ b) :
    cuotaIntegraDelCanon a ≤ cuotaIntegraDelCanon b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right tipoDelCanon h)

/-- [L15/2012 29.4] [L15/2012 29.5] La cuota del canon se calcula sobre el valor económico de la
  energía producida, sin deducir ningún gasto. -/
theorem la_cuota_del_canon_se_calcula_sobre_el_valor_de_la_energia (valor : Centimos) :
    cuotaIntegraDelCanon (baseImponibleDelCanon valor) = cuotaIntegraDelCanon valor := rfl

/-- [L15/2012 29.6] Están exentos los aprovechamientos hidroeléctricos explotados directamente por
  la Administración competente para la gestión del dominio público hidráulico. -/
def ExentaDelCanon (explotadoDirectamentePorLaAdministracionHidraulica : Bool) : Bool :=
  explotadoDirectamentePorLaAdministracionHidraulica

example : ExentaDelCanon true = true := by decide
example : ExentaDelCanon false = false := by decide

/-- [L15/2012 29.6] La exención solo alcanza a los aprovechamientos explotados directamente por la
  Administración hidráulica: un concesionario privado no está exento. -/
theorem el_concesionario_privado_no_esta_exento_del_canon :
    ExentaDelCanon false = false := by
  decide

/-- [L15/2012 29.7] La reducción alcanza a las instalaciones hidroeléctricas de potencia igual o
  inferior a 50 MW y a las de tecnología hidráulica de bombeo de potencia superior a 50 MW. -/
def TieneReduccionDelCanon (potenciaEnMegavatios : Nat) (esDeBombeo : Bool) : Bool :=
  decide (potenciaEnMegavatios ≤ 50) || esDeBombeo

/-- [L15/2012 29.7] Porcentaje de la reducción del canon: el 90 por ciento. -/
def reduccionDelCanon : PuntosBasicos := 9000

/-- [L15/2012 29.5] [L15/2012 29.7] Cuota del canon, reducida en un 90 por ciento cuando la
  instalación está en el supuesto del apartado 7. -/
def cuotaDelCanonConReduccion (base : Centimos) (potenciaEnMegavatios : Nat) (esDeBombeo : Bool) : Centimos :=
  match TieneReduccionDelCanon potenciaEnMegavatios esDeBombeo with
  | true => cuotaIntegraDelCanon base - aplicarPuntosBasicos (cuotaIntegraDelCanon base) reduccionDelCanon
  | false => cuotaIntegraDelCanon base

example : TieneReduccionDelCanon 50 false = true := by decide
example : TieneReduccionDelCanon 51 false = false := by decide
example : TieneReduccionDelCanon 51 true = true := by decide
example : TieneReduccionDelCanon 10 true = true := by decide
example : cuotaDelCanonConReduccion (euros 1000000) 100 false = euros 220000 := by decide
example : cuotaDelCanonConReduccion (euros 1000000) 50 false = euros 22000 := by decide
example : cuotaDelCanonConReduccion (euros 1000000) 51 true = euros 22000 := by decide

/-- [L15/2012 29.7] La reducción del 90 por ciento no reduce la cuota: la cuota reducida nunca
  supera la íntegra. -/
theorem la_cuota_reducida_no_supera_la_integra (base : Centimos) (potencia : Nat) (bombeo : Bool) :
    cuotaDelCanonConReduccion base potencia bombeo ≤ cuotaIntegraDelCanon base := by
  unfold cuotaDelCanonConReduccion
  cases h : TieneReduccionDelCanon potencia bombeo
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

/-- [L15/2012 29.7] Con la reducción se paga la décima parte de la cuota íntegra. -/
theorem la_reduccion_deja_la_decima_parte :
    cuotaDelCanonConReduccion (euros 1000000) 50 false * 10 = cuotaIntegraDelCanon (euros 1000000) := by
  decide

/-- [L15/2012 29.8] El 2 por ciento del canon recaudado es ingreso del Organismo de cuenca. -/
def parteDelOrganismoDeCuenca (recaudado : Centimos) : Centimos :=
  aplicarPuntosBasicos recaudado 200

/-- [L15/2012 29.8] El 98 por ciento restante se ingresa en el Tesoro Público por el organismo
  recaudador. -/
def parteDelTesoroPublico (recaudado : Centimos) : Centimos :=
  recaudado - parteDelOrganismoDeCuenca recaudado

example : parteDelOrganismoDeCuenca (euros 1000) = euros 20 := by decide
example : parteDelTesoroPublico (euros 1000) = euros 980 := by decide

/-- [L15/2012 29.8] El reparto entre el Organismo de cuenca y el Tesoro Público agota la
  recaudación. -/
theorem el_reparto_agota_la_recaudacion (recaudado : Centimos) :
    parteDelOrganismoDeCuenca recaudado + parteDelTesoroPublico recaudado = recaudado :=
  Nat.add_sub_cancel' (aplicarPuntosBasicos_no_aumenta_el_importe recaudado (by decide))

/-! ## Gases fluorados de efecto invernadero: ámbito objetivo y hecho imponible ([L16/2013 5.2],
  [L16/2013 5.6]) -/

/-- [L16/2013 5.2] [L16/2013 5.5.7] Sustancias que tienen la consideración de gases fluorados de
  efecto invernadero. -/
inductive Sustancia where
  /-- [L16/2013 5.2] Hidrofluorocarburos (HFC). -/
  | hidrofluorocarburo
  /-- [L16/2013 5.2] Perfluorocarburos (PFC). -/
  | perfluorocarburo
  /-- [L16/2013 5.2] Hexafluoruro de azufre (SF6). -/
  | hexafluoruroDeAzufre
  /-- [L16/2013 5.2] [L16/2013 5.5.7] Mezcla que contiene alguna de esas sustancias. -/
  | mezcla
  deriving Repr, DecidableEq

/-- [L16/2013 5.2] Las cuatro sustancias y mezclas del precepto son gases fluorados de efecto
  invernadero. -/
def EsGasFluoradoDeEfectoInvernadero (_s : Sustancia) : Bool := true

theorem las_cuatro_sustancias_son_gases_fluorados (s : Sustancia) :
    EsGasFluoradoDeEfectoInvernadero s = true := by
  cases s <;> rfl

/-- [L16/2013 5.5.5] [L16/2013 5.5.10] [L16/2013 5.5.11] Operaciones sobre gases fluorados. -/
inductive OperacionSobreGases where
  /-- [L16/2013 5.5.5] Fabricación: la obtención de productos objeto del impuesto. -/
  | fabricacion
  /-- [L16/2013 5.5.10] Reciclaje: tratamiento mediante procedimiento básico de limpieza. -/
  | reciclaje
  /-- [L16/2013 5.5.11] Regeneración: tratamiento y mejora para restablecer las cualidades técnicas.
  -/
  | regeneracion
  /-- [L16/2013 5.5.5] Obtención de mezclas. -/
  | obtencionDeMezclas
  /-- [L16/2013 5.5.6] Importación. -/
  | importacion
  /-- [L16/2013 5.5.1] Adquisición intracomunitaria. -/
  | adquisicionIntracomunitaria
  /-- [L16/2013 5.5.12] Tenencia irregular. -/
  | tenenciaIrregular
  deriving Repr, DecidableEq

/-- [L16/2013 5.5.5] No tienen la consideración de fabricación el reciclaje, la regeneración ni la
  obtención de mezclas. -/
def EsFabricacion : OperacionSobreGases → Bool
  | .fabricacion => true
  | _ => false

example : EsFabricacion .fabricacion = true := by decide
example : EsFabricacion .reciclaje = false := by decide
example : EsFabricacion .regeneracion = false := by decide
example : EsFabricacion .obtencionDeMezclas = false := by decide

/-- [L16/2013 5.6.1] Está sujeta la fabricación, la importación, la adquisición intracomunitaria o
  la tenencia irregular de los gases fluorados de efecto invernadero. -/
def SujetaAlImpuestoDeGases : OperacionSobreGases → Bool
  | .fabricacion => true
  | .importacion => true
  | .adquisicionIntracomunitaria => true
  | .tenenciaIrregular => true
  | _ => false

example : SujetaAlImpuestoDeGases .fabricacion = true := by decide
example : SujetaAlImpuestoDeGases .tenenciaIrregular = true := by decide
example : SujetaAlImpuestoDeGases .reciclaje = false := by decide
example : SujetaAlImpuestoDeGases .regeneracion = false := by decide
example : SujetaAlImpuestoDeGases .obtencionDeMezclas = false := by decide

/-- [L16/2013 5.5.5] [L16/2013 5.6.1] El reciclaje y la regeneración no son fabricación y no están
  sujetos: solo tributa la puesta en el mercado del gas. -/
theorem el_reciclaje_y_la_regeneracion_no_estan_sujetos :
    SujetaAlImpuestoDeGases .reciclaje = false ∧ SujetaAlImpuestoDeGases .regeneracion = false := by
  decide

/-- [L16/2013 5.5.5] La obtención de mezclas no es fabricación ni está sujeta: lo que se grava es la
  fabricación de los gases que la componen. -/
theorem la_obtencion_de_mezclas_no_esta_sujeta :
    EsFabricacion .obtencionDeMezclas = false ∧ SujetaAlImpuestoDeGases .obtencionDeMezclas = false := by
  decide

/-- [L16/2013 5.6.2] Presentación de los gases objeto del impuesto. -/
inductive PresentacionDelGas where
  /-- [L16/2013 5.6.2] Los gases se presentan contenidos en envases. -/
  | enEnvases
  /-- [L16/2013 5.6.2] Los gases están incorporados en productos, equipos o aparatos. -/
  | incorporadoEnProductosEquiposOAparatos
  deriving Repr, DecidableEq

/-- [L16/2013 5.6.2] El hecho imponible se entiende realizado tanto si los gases se presentan en
  envases como si están incorporados en productos, equipos o aparatos. -/
def RealizaElHechoImponibleDeGases (_p : PresentacionDelGas) (operacion : OperacionSobreGases) : Bool :=
  SujetaAlImpuestoDeGases operacion

/-- [L16/2013 5.6.2] La presentación del gas no altera la sujeción: el impuesto alcanza también los
  gases incorporados en equipos y aparatos. -/
theorem la_presentacion_del_gas_es_indiferente (p : PresentacionDelGas) (o : OperacionSobreGases) :
    RealizaElHechoImponibleDeGases p o = SujetaAlImpuestoDeGases o := by
  cases p <;> rfl

/-! ## Gases fluorados: supuestos de no sujeción ([L16/2013 5.7]) -/

/-- [L16/2013 5.7] Causas de no sujeción del impuesto sobre los gases fluorados. -/
inductive CausaDeNoSujecionDeGases where
  /-- [L16/2013 5.7.a] Gases con un potencial de calentamiento atmosférico igual o inferior a 150.
  -/
  | potencialDeCalentamientoIgualOInferiorA150
  /-- [L16/2013 5.7.b] Fabricación de gases destinados a ser enviados directamente fuera del
  territorio. -/
  | fabricacionParaEnviarFueraDelTerritorio
  /-- [L16/2013 5.7.c] Envío fuera del territorio de los gases acogidos al régimen del almacenista.
  -/
  | envioFueraDelTerritorioDeGasesDelAlmacenista
  deriving Repr, DecidableEq

/-- [L16/2013 5.7.a] Umbral de potencial de calentamiento atmosférico de la no sujeción: 150. -/
def umbralDePotencialDeCalentamiento : Nat := 150

/-- [L16/2013 5.7.a] El potencial de calentamiento atmosférico del gas no supera 150. -/
def NoSuperaElUmbralDePotencialDeCalentamiento (potencialDeCalentamientoAtmosferico : Nat) : Bool :=
  potencialDeCalentamientoAtmosferico ≤ umbralDePotencialDeCalentamiento

example : NoSuperaElUmbralDePotencialDeCalentamiento 150 = true := by decide
example : NoSuperaElUmbralDePotencialDeCalentamiento 151 = false := by decide
example : NoSuperaElUmbralDePotencialDeCalentamiento 1 = true := by decide
example : NoSuperaElUmbralDePotencialDeCalentamiento 675 = false := by decide

/-- [L16/2013 5.7] Alcance de cada causa de no sujeción: la letra a) alcanza a las cuatro
  operaciones sujetas, la letra b) solo a la fabricación y la letra c) solo a los envíos acogidos al
  régimen del almacenista. -/
def CausaDeNoSujecionDeGasesAplica (causa : CausaDeNoSujecionDeGases) : OperacionSobreGases → Bool
  | .fabricacion => true
  | .importacion =>
    match causa with
    | .potencialDeCalentamientoIgualOInferiorA150 => true
    | _ => false
  | .adquisicionIntracomunitaria =>
    match causa with
    | .potencialDeCalentamientoIgualOInferiorA150 => true
    | _ => false
  | .tenenciaIrregular =>
    match causa with
    | .potencialDeCalentamientoIgualOInferiorA150 => true
    | _ => false
  | _ => false

example : CausaDeNoSujecionDeGasesAplica .potencialDeCalentamientoIgualOInferiorA150 .fabricacion = true := by
  decide
example : CausaDeNoSujecionDeGasesAplica .potencialDeCalentamientoIgualOInferiorA150 .tenenciaIrregular =
    true := by decide
example : CausaDeNoSujecionDeGasesAplica .fabricacionParaEnviarFueraDelTerritorio .importacion = false := by
  decide
example : CausaDeNoSujecionDeGasesAplica .envioFueraDelTerritorioDeGasesDelAlmacenista .fabricacion = true := by
  decide
example : CausaDeNoSujecionDeGasesAplica .potencialDeCalentamientoIgualOInferiorA150 .reciclaje = false := by
  decide

/-- [L16/2013 5.7.a] La no sujeción por el potencial de calentamiento es la única que alcanza a la
  tenencia irregular. -/
theorem solo_el_umbral_de_potencial_alcanza_a_la_tenencia_irregular (causa : CausaDeNoSujecionDeGases)
    (h : CausaDeNoSujecionDeGasesAplica causa .tenenciaIrregular = true) :
    causa = .potencialDeCalentamientoIgualOInferiorA150 := by
  cases causa with
  | potencialDeCalentamientoIgualOInferiorA150 => rfl
  | fabricacionParaEnviarFueraDelTerritorio => exact absurd h (by decide)
  | envioFueraDelTerritorioDeGasesDelAlmacenista => exact absurd h (by decide)

/-- [L16/2013 5.7.b] [L16/2013 5.7.c] Las no sujeciones de las letras b) y c) quedan condicionadas a
  que se acredite la salida efectiva de los gases del territorio de aplicación. -/
def NoSujecionExigeSalidaEfectiva : CausaDeNoSujecionDeGases → Bool
  | .potencialDeCalentamientoIgualOInferiorA150 => false
  | .fabricacionParaEnviarFueraDelTerritorio => true
  | .envioFueraDelTerritorioDeGasesDelAlmacenista => true

theorem las_no_sujeciones_por_salida_exigen_acreditarla :
    NoSujecionExigeSalidaEfectiva .fabricacionParaEnviarFueraDelTerritorio = true ∧
      NoSujecionExigeSalidaEfectiva .envioFueraDelTerritorioDeGasesDelAlmacenista = true ∧
      NoSujecionExigeSalidaEfectiva .potencialDeCalentamientoIgualOInferiorA150 = false := by
  decide

/-- [L16/2013 5.7] La operación no está sujeta cuando la causa alcanza a la operación y, en las
  letras b) y c), la salida efectiva consta. -/
def NoSujetaDeGases (causa : CausaDeNoSujecionDeGases) (operacion : OperacionSobreGases)
    (salidaEfectivaAcreditada : Bool) : Bool :=
  CausaDeNoSujecionDeGasesAplica causa operacion &&
    match NoSujecionExigeSalidaEfectiva causa with
    | true => salidaEfectivaAcreditada
    | false => true

example : NoSujetaDeGases .fabricacionParaEnviarFueraDelTerritorio .fabricacion true = true := by decide
example : NoSujetaDeGases .fabricacionParaEnviarFueraDelTerritorio .fabricacion false = false := by decide
example : NoSujetaDeGases .potencialDeCalentamientoIgualOInferiorA150 .importacion false = true := by decide

/-- [L16/2013 5.7.b] Situaciones generales y recorrido de la no sujeción por envío directo: sin
  acreditar la salida efectiva, la fabricación sigue sujeta. -/
theorem sin_acreditar_la_salida_la_fabricacion_esta_sujeta :
    NoSujetaDeGases .fabricacionParaEnviarFueraDelTerritorio .fabricacion false = false := by
  decide

/-! ## Gases fluorados: exenciones ([L16/2013 5.8]) -/

/-- [L16/2013 5.8.1] Exenciones del impuesto sobre los gases fluorados de efecto invernadero. -/
inductive ExencionDeGases where
  /-- [L16/2013 5.8.1.a] Gases destinados a ser utilizados como materia prima para su transformación
  química. -/
  | materiaPrimaParaTransformacionQuimica
  /-- [L16/2013 5.8.1.b] Gases destinados a ser comercializados para su destrucción. -/
  | destinadosASuDestruccion
  /-- [L16/2013 5.8.1.c] Gases destinados a ser usados en equipos militares. -/
  | equiposMilitares
  /-- [L16/2013 5.8.1.d] Adquisición intracomunitaria reenviada fuera del territorio antes de
  terminar el plazo de la autoliquidación. -/
  | adquisicionReenviadaFueraDelTerritorio
  /-- [L16/2013 5.8.1.e] Gases contenidos en productos del equipaje personal de los viajeros
  procedentes de un territorio tercero. -/
  | equipajePersonalDeLosViajeros
  /-- [L16/2013 5.8.1.f] Gases destinados a ser incorporados en buques o aeronaves de navegación
  marítima o aérea internacional, excluida la privada de recreo. -/
  | incorporadosEnBuquesOAeronaves
  deriving Repr, DecidableEq

/-- [L16/2013 5.8.1] Operaciones a las que alcanza cada exención. Las letras a), c) y f) cubren la
  fabricación, la importación y la adquisición intracomunitaria; la letra b) la importación y la
  adquisición intracomunitaria; la letra d) solo la adquisición intracomunitaria; y la letra e) la
  importación y la adquisición intracomunitaria. Ninguna alcanza a la tenencia irregular. -/
def ExencionDeGasesAplica (e : ExencionDeGases) : OperacionSobreGases → Bool
  | .tenenciaIrregular => false
  | .importacion =>
    match e with
    | .adquisicionReenviadaFueraDelTerritorio => false
    | _ => true
  | .adquisicionIntracomunitaria => true
  | .fabricacion =>
    match e with
    | .destinadosASuDestruccion => false
    | .adquisicionReenviadaFueraDelTerritorio => false
    | .equipajePersonalDeLosViajeros => false
    | _ => true
  | _ => false

example : ExencionDeGasesAplica .equiposMilitares .fabricacion = true := by decide
example : ExencionDeGasesAplica .equiposMilitares .tenenciaIrregular = false := by decide
example : ExencionDeGasesAplica .destinadosASuDestruccion .importacion = true := by decide
example : ExencionDeGasesAplica .destinadosASuDestruccion .fabricacion = false := by decide
example : ExencionDeGasesAplica .adquisicionReenviadaFueraDelTerritorio .importacion = false := by decide
example : ExencionDeGasesAplica .adquisicionReenviadaFueraDelTerritorio .adquisicionIntracomunitaria = true := by
  decide
example : ExencionDeGasesAplica .equipajePersonalDeLosViajeros .importacion = true := by decide
example : ExencionDeGasesAplica .equipajePersonalDeLosViajeros .fabricacion = false := by decide
example : ExencionDeGasesAplica .incorporadosEnBuquesOAeronaves .fabricacion = true := by decide

/-- [L16/2013 5.8] Condiciones que la exención de los gases exige. -/
structure RequisitosDeLaExencionDeGases where
  /-- [L16/2013 5.8.2] Se acredita el destino efectivo de los gases. -/
  destinoEfectivoAcreditado : Bool := false
  /-- [L16/2013 5.8.1.d] Se acredita la salida efectiva del territorio de aplicación. -/
  salidaEfectivaAcreditada : Bool := false
  /-- [L16/2013 5.8.1.e] El equipaje no constituye una expedición comercial. -/
  noEsExpedicionComercial : Bool := false
  /-- [L16/2013 5.8.1.f] Se recaba del adquirente una declaración previa del destino. -/
  declaracionPreviaDelAdquirente : Bool := false
  deriving Repr, DecidableEq

/-- [L16/2013 5.8] La exención es efectiva cuando alcanza a la operación y se cumplen las
  condiciones que cada letra exige. -/
def ExentaDeGases (e : ExencionDeGases) (o : OperacionSobreGases) (r : RequisitosDeLaExencionDeGases) : Bool :=
  ExencionDeGasesAplica e o &&
    match e with
    | .materiaPrimaParaTransformacionQuimica => r.destinoEfectivoAcreditado
    | .destinadosASuDestruccion => r.destinoEfectivoAcreditado
    | .equiposMilitares => r.destinoEfectivoAcreditado
    | .adquisicionReenviadaFueraDelTerritorio => r.salidaEfectivaAcreditada
    | .equipajePersonalDeLosViajeros => r.noEsExpedicionComercial
    | .incorporadosEnBuquesOAeronaves =>
      r.destinoEfectivoAcreditado && r.declaracionPreviaDelAdquirente

example : ExentaDeGases .equiposMilitares .importacion { destinoEfectivoAcreditado := true } = true := by decide
example : ExentaDeGases .equiposMilitares .importacion {} = false := by decide
example : ExentaDeGases .equipajePersonalDeLosViajeros .importacion
    { noEsExpedicionComercial := true } = true := by decide
example : ExentaDeGases .incorporadosEnBuquesOAeronaves .fabricacion
    { destinoEfectivoAcreditado := true } = false := by decide
example : ExentaDeGases .incorporadosEnBuquesOAeronaves .fabricacion
    { destinoEfectivoAcreditado := true, declaracionPreviaDelAdquirente := true } = true := by decide

/-- [L16/2013 5.8] Ninguna exención alcanza a la tenencia irregular. -/
theorem las_exenciones_de_gases_no_alcanzan_a_la_tenencia_irregular (e : ExencionDeGases)
    (r : RequisitosDeLaExencionDeGases) :
    ExentaDeGases e .tenenciaIrregular r = false := by
  unfold ExentaDeGases
  cases e <;> rfl

/-- [L16/2013 5.8.1.e] La exención del equipaje personal exige que los bienes no constituyan una
  expedición comercial. -/
theorem la_exencion_del_equipaje_exige_que_no_sea_expedicion_comercial :
    ExentaDeGases .equipajePersonalDeLosViajeros .importacion { noEsExpedicionComercial := true } = true ∧
      ExentaDeGases .equipajePersonalDeLosViajeros .importacion {} = false := by
  decide

/-- [L16/2013 5.8.1.f] La exención de los gases incorporados en buques o aeronaves exige, además del
  destino efectivo, la declaración previa del adquirente. -/
theorem la_exencion_de_los_buques_exige_declaracion_previa :
    ExentaDeGases .incorporadosEnBuquesOAeronaves .fabricacion
        { destinoEfectivoAcreditado := true, declaracionPreviaDelAdquirente := false } = false ∧
      ExentaDeGases .incorporadosEnBuquesOAeronaves .fabricacion
        { destinoEfectivoAcreditado := true, declaracionPreviaDelAdquirente := true } = true := by
  decide

/-! ## Gases fluorados: devengo y contribuyentes ([L16/2013 5.9], [L16/2013 5.10]) -/

/-- [L16/2013 5.9] Momentos del devengo del impuesto sobre los gases fluorados. -/
inductive MomentoDeDevengoDeGases where
  /-- [L16/2013 5.9.1] Primera entrega o puesta a disposición por el fabricante, o utilización por
  él de los gases que fabricó. -/
  | primeraEntregaOUtilizacionPorElFabricante
  /-- [L16/2013 5.9.1] Cobro total o parcial anticipado, por los importes efectivamente percibidos.
  -/
  | cobroAnticipado
  /-- [L16/2013 5.9.1] Descubrimiento de la diferencia en menos de existencias. -/
  | descubrimientoDeLaDiferenciaEnMenos
  /-- [L16/2013 5.9.2] Momento en que habría tenido lugar el devengo de los derechos de importación.
  -/
  | devengoDeLosDerechosDeImportacion
  /-- [L16/2013 5.9.3] Día 15 del mes siguiente al inicio de la expedición en la adquisición
  intracomunitaria. -/
  | diaQuinceDelMesSiguiente
  /-- [L16/2013 5.9.3] Fecha de expedición de la factura anterior a ese día 15. -/
  | fechaDeLaFactura
  /-- [L16/2013 5.9.5] Constatación de la tenencia irregular. -/
  | constatacionDeLaTenenciaIrregular
  deriving Repr, DecidableEq

/-- [L16/2013 5.9.1] Se presume, salvo prueba en contrario, que la diferencia en menos de
  existencias de gases fabricados se debe a su utilización, entrega o puesta a disposición. -/
def DiferenciaEnMenosDeGasesPresumeUso (pruebaEnContrario : Bool) : Bool :=
  !pruebaEnContrario

example : DiferenciaEnMenosDeGasesPresumeUso false = true := by decide
example : DiferenciaEnMenosDeGasesPresumeUso true = false := by decide

/-- [L16/2013 5.9.1] La presunción de la diferencia en menos de existencias solo cede con prueba en
  contrario. -/
theorem la_diferencia_en_menos_presume_uso_salvo_prueba :
    DiferenciaEnMenosDeGasesPresumeUso false = true ∧
      DiferenciaEnMenosDeGasesPresumeUso true = false := by
  decide

/-- [L16/2013 5.9] Devengo del impuesto sobre los gases fluorados: no hay devengo en las operaciones
  no sujetas, que son las del reciclaje, la regeneración y la obtención de mezclas. En la
  fabricación, el descubrimiento de una diferencia en menos de existencias devenga el impuesto antes
  que la entrega o el cobro, salvo prueba en contrario ([L16/2013 5.9.1], párrafo 3.º).
  Caso: un fabricante con 100 kilogramos menos en existencias y sin prueba en contrario devenga el
  impuesto por esa diferencia en el momento de descubrirla, y no en la entrega; si acredita que la
  merma se debió a una rotura con escape a la atmósfera, la presunción cede y el devengo vuelve a la
  primera entrega o al cobro anticipado.
  Fuente: [L16/2013 5.9.1]: «Se presumirá, salvo prueba en contrario, que la diferencia en menos de
  existencias de gases objeto del impuesto fabricados se debe a que han sido objeto de utilización,
  de entrega o de puesta a disposición ... En este caso, el devengo se producirá en el momento del
  descubrimiento de la diferencia, salvo prueba en contrario». -/
def devengoDeGases (operacion : OperacionSobreGases) (pagoAnticipado facturaAnteriorAlDiaQuince : Bool)
    (diferenciaEnMenosDescubierta : Bool := false) (pruebaEnContrario : Bool := false) :
    Option MomentoDeDevengoDeGases :=
  match operacion with
  | .fabricacion =>
    match DiferenciaEnMenosDeGasesPresumeUso pruebaEnContrario && diferenciaEnMenosDescubierta with
    | true => some .descubrimientoDeLaDiferenciaEnMenos
    | false =>
      match pagoAnticipado with
      | true => some .cobroAnticipado
      | false => some .primeraEntregaOUtilizacionPorElFabricante
  | .importacion => some .devengoDeLosDerechosDeImportacion
  | .adquisicionIntracomunitaria =>
    match facturaAnteriorAlDiaQuince with
    | true => some .fechaDeLaFactura
    | false => some .diaQuinceDelMesSiguiente
  | .tenenciaIrregular => some .constatacionDeLaTenenciaIrregular
  | _ => none

example : devengoDeGases .fabricacion false false = some .primeraEntregaOUtilizacionPorElFabricante := by decide
example : devengoDeGases .fabricacion true false = some .cobroAnticipado := by decide
example : devengoDeGases .importacion false false = some .devengoDeLosDerechosDeImportacion := by decide
example : devengoDeGases .adquisicionIntracomunitaria false false = some .diaQuinceDelMesSiguiente := by decide
example : devengoDeGases .adquisicionIntracomunitaria false true = some .fechaDeLaFactura := by decide
example : devengoDeGases .tenenciaIrregular false false = some .constatacionDeLaTenenciaIrregular := by decide
example : devengoDeGases .reciclaje false false = none := by decide
example : devengoDeGases .regeneracion false false = none := by decide
example : devengoDeGases .obtencionDeMezclas false false = none := by decide

/-- [L16/2013 5.9.1] El descubrimiento de una diferencia en menos de 100 kilogramos de gases
  fabricados y sin prueba en contrario devenga el impuesto en ese momento, y no en la entrega ni en
  el cobro anticipado. -/
example : devengoDeGases .fabricacion false false true = some .descubrimientoDeLaDiferenciaEnMenos := by
  decide
example : devengoDeGases .fabricacion true false true = some .descubrimientoDeLaDiferenciaEnMenos := by
  decide

/-- [L16/2013 5.9.1] El pago anticipado adelanta el devengo de la fabricación al cobro. -/
theorem el_cobro_anticipado_adelanta_el_devengo_de_los_gases (factura : Bool) :
    devengoDeGases .fabricacion true factura = some .cobroAnticipado := by
  cases factura <;> rfl

/-- [L16/2013 5.9.1] La diferencia en menos descubierta adelanta el devengo de la fabricación al
  descubrimiento, antes de mirar el cobro anticipado. -/
theorem el_descubrimiento_de_la_diferencia_adelanta_el_devengo (cobro factura : Bool) :
    devengoDeGases .fabricacion cobro factura true = some .descubrimientoDeLaDiferenciaEnMenos := by
  cases cobro <;> cases factura <;> rfl

/-- [L16/2013 5.9.1] Con prueba en contrario la presunción cede y el devengo de la fabricación
  vuelve a la primera entrega o al cobro anticipado. -/
theorem la_prueba_en_contrario_devuelve_el_devengo_a_la_entrega (cobro factura : Bool) :
    devengoDeGases .fabricacion cobro factura true true =
      devengoDeGases .fabricacion cobro factura := by
  cases cobro <;> cases factura <;> rfl

/-- [L16/2013 5.9] Las operaciones que no son fabricación ni importación ni adquisición
  intracomunitaria no devengan el impuesto: el reciclaje y la regeneración no lo devengan. -/
theorem el_reciclaje_no_devenga_el_impuesto :
    devengoDeGases .reciclaje false false = none := by
  decide

/-- [L16/2013 5.9.4] Cuando los gases se entregan a un almacenista, o el fabricante, importador o
  adquirente tiene esa condición, el devengo se traslada al momento en que el almacenista entrega
  los gases a quien no ostenta esa condición o los utiliza. -/
def DevengoDelAlmacenista (entregaAQuienNoEsAlmacenista utilizacionPorElAlmacenista : Bool) : Bool :=
  entregaAQuienNoEsAlmacenista || utilizacionPorElAlmacenista

example : DevengoDelAlmacenista false false = false := by decide
example : DevengoDelAlmacenista true false = true := by decide
example : DevengoDelAlmacenista false true = true := by decide

/-- [L16/2013 5.9.4] La entrega al almacenista no devenga el impuesto: devenga la entrega posterior
  a quien no es almacenista o la utilización. -/
theorem la_entrega_al_almacenista_no_devenga :
    DevengoDelAlmacenista false false = false := by
  decide

/-- [L16/2013 5.10] Obligados al pago del impuesto sobre los gases fluorados. -/
inductive ContribuyenteDeGases where
  /-- [L16/2013 5.10.1] Quien realiza la fabricación, la importación o la adquisición
  intracomunitaria. -/
  | quienFabricaImportaOAdquiere
  /-- [L16/2013 5.10.2] El almacenista de gases fluorados, en el supuesto del art. 5.9.4. -/
  | almacenista
  /-- [L16/2013 5.10.3] En la tenencia irregular, quien posee, comercializa, transporta o utiliza
  los gases. -/
  | quienPoseeComercializaTransportaOUtiliza
  /-- [L16/2013 5.10.4] El contribuyente que entregó los gases, mientras no justifique la recepción.
  -/
  | contribuyenteHastaLaRecepcion
  /-- [L16/2013 5.10.4] A partir de la recepción justificada, el adquirente. -/
  | adquirenteDesdeLaRecepcion
  deriving Repr, DecidableEq

/-- [L16/2013 5.10] Quién es contribuyente en cada supuesto. -/
def contribuyenteDeGases (operacion : OperacionSobreGases) (esAlmacenista recepcionJustificada : Bool) :
    ContribuyenteDeGases :=
  match operacion with
  | .tenenciaIrregular => .quienPoseeComercializaTransportaOUtiliza
  | _ =>
    match esAlmacenista with
    | true => .almacenista
    | false =>
      match recepcionJustificada with
      | true => .adquirenteDesdeLaRecepcion
      | false => .contribuyenteHastaLaRecepcion

example : contribuyenteDeGases .fabricacion false false = .contribuyenteHastaLaRecepcion := by decide
example : contribuyenteDeGases .fabricacion false true = .adquirenteDesdeLaRecepcion := by decide
example : contribuyenteDeGases .importacion true false = .almacenista := by decide
example : contribuyenteDeGases .tenenciaIrregular true true =
    .quienPoseeComercializaTransportaOUtiliza := by decide

/-- [L16/2013 5.10.2] Si el adquirente es almacenista, el contribuyente es el almacenista y no quien
  fabricó. -/
theorem con_almacenista_paga_el_almacenista (recepcionJustificada : Bool) :
    contribuyenteDeGases .fabricacion true recepcionJustificada = .almacenista := by
  cases recepcionJustificada <;> rfl

/-- [L16/2013 5.10.3] En la tenencia irregular paga quien posee, comercializa, transporta o utiliza
  los gases. -/
theorem en_la_tenencia_irregular_paga_quien_posee (esAlmacenista recepcionJustificada : Bool) :
    contribuyenteDeGases .tenenciaIrregular esAlmacenista recepcionJustificada =
      .quienPoseeComercializaTransportaOUtiliza := by
  cases esAlmacenista <;> cases recepcionJustificada <;> rfl

/-! ## Gases fluorados: base imponible y presunciones de cantidad ([L16/2013 5.11]) -/

/-- [L16/2013 5.11.1] La base imponible es el peso de los gases objeto del impuesto, expresado en
  kilogramos; el módulo lo lleva a gramos para no perder los decimales de las presunciones. -/
def baseImponibleDeGases (gramosDeGas : Gramos) : Gramos :=
  gramosDeGas

example : baseImponibleDeGases 1000 = 1000 := by decide

/-- [L16/2013 5.11.1] La base de los gases crece con el peso: es el peso mismo de los gases objeto
  del impuesto. -/
theorem la_base_de_gases_crece_con_el_peso {a b : Gramos} (h : a ≤ b) :
    baseImponibleDeGases a ≤ baseImponibleDeGases b := h

/-- [L16/2013 5.11.2] Aparatos y productos respecto de los que la ley presume la cantidad de gas
  contenida. -/
inductive EquipoConGasPresunto where
  /-- [L16/2013 5.11.2.a] Refrigeradores y congeladores domésticos. -/
  | refrigeradorOCongeladorDomestico
  /-- [L16/2013 5.11.2.b] Compartimentos industriales e instalaciones comerciales de refrigeración.
  -/
  | compartimentoIndustrialDeRefrigeracion
  /-- [L16/2013 5.11.2.c] Compartimentos industriales e instalaciones comerciales de congelación. -/
  | compartimentoIndustrialDeCongelacion
  /-- [L16/2013 5.11.2.d] Equipos de aire acondicionado portátiles. -/
  | aireAcondicionadoPortatil
  /-- [L16/2013 5.11.2.e] Equipos de refrigeración para sistemas de aire acondicionado de edificios,
  bombas de calor y deshumidificadores. -/
  | refrigeracionDeEdificiosBombasDeCalorYDeshumidificadores
  /-- [L16/2013 5.11.2.f] Aire acondicionado para vehículos de turismo. -/
  | aireAcondicionadoDeTurismos
  /-- [L16/2013 5.11.2.g] Aire acondicionado para furgonetas, camiones y carretillas transportadoras
  elevadoras. -/
  | aireAcondicionadoDeFurgonetasCamionesYCarretillas
  /-- [L16/2013 5.11.2.h] Aire acondicionado para caravanas, autocaravanas y vehículos especiales.
  -/
  | aireAcondicionadoDeCaravanasYVehiculosEspeciales
  /-- [L16/2013 5.11.2.i] Aire acondicionado para autobuses o autocares. -/
  | aireAcondicionadoDeAutobusesOAutocares
  /-- [L16/2013 5.11.2.j] Aerosoles con capacidad total igual o inferior a 250 mililitros. -/
  | aerosolHastaDoscientosCincuentaMililitros
  /-- [L16/2013 5.11.2.k] Aerosoles con capacidad superior a 250 e igual o inferior a 500
  mililitros. -/
  | aerosolHastaQuinientosMililitros
  /-- [L16/2013 5.11.2.l] Aerosoles con capacidad superior a 500 e igual o inferior a 1.000
  mililitros. -/
  | aerosolHastaMilMililitros
  /-- [L16/2013 5.11.2.m] Puertas y portones aislados. -/
  | puertasYPortonesAislados
  /-- [L16/2013 5.11.2.n] Espuma sellante. -/
  | espumaSellante
  /-- [L16/2013 5.11.2.ñ] Poliestireno extruido para aislamiento. -/
  | poliestirenoExtruidoParaAislamiento
  /-- [L16/2013 5.11.2.o] Paneles para cámaras frigoríficas y congeladores. -/
  | panelesParaCamarasFrigorificas
  /-- [L16/2013 5.11.2.p] Tanques de enfriamiento de leche con sistema de refrigeración indirecta.
  -/
  | tanqueDeEnfriamientoDeLecheDeRefrigeracionIndirecta
  /-- [L16/2013 5.11.2.q] Tanques de enfriamiento de leche con sistema de expansión directa. -/
  | tanqueDeEnfriamientoDeLecheDeExpansionDirecta
  deriving Repr, DecidableEq

/-- [L16/2013 5.11.2] Los dieciocho aparatos y productos con presunción de cantidad de gas. -/
def equiposConGasPresunto : List EquipoConGasPresunto :=
  [.refrigeradorOCongeladorDomestico, .compartimentoIndustrialDeRefrigeracion,
   .compartimentoIndustrialDeCongelacion, .aireAcondicionadoPortatil,
   .refrigeracionDeEdificiosBombasDeCalorYDeshumidificadores, .aireAcondicionadoDeTurismos,
   .aireAcondicionadoDeFurgonetasCamionesYCarretillas, .aireAcondicionadoDeCaravanasYVehiculosEspeciales,
   .aireAcondicionadoDeAutobusesOAutocares, .aerosolHastaDoscientosCincuentaMililitros,
   .aerosolHastaQuinientosMililitros, .aerosolHastaMilMililitros, .puertasYPortonesAislados,
   .espumaSellante, .poliestirenoExtruidoParaAislamiento, .panelesParaCamarasFrigorificas,
   .tanqueDeEnfriamientoDeLecheDeRefrigeracionIndirecta, .tanqueDeEnfriamientoDeLecheDeExpansionDirecta]

/-- [L16/2013 5.11.2] Gramos de gas que se presumen por cada unidad de la magnitud del aparato:
  kilovatio de potencia de refrigeración, vehículo, envase, metro cuadrado, metro cúbico o kilogramo
  de producto. -/
def gramosPresuntosPorUnidad : EquipoConGasPresunto → Gramos
  | .refrigeradorOCongeladorDomestico => 250
  | .compartimentoIndustrialDeRefrigeracion => 1500
  | .compartimentoIndustrialDeCongelacion => 2500
  | .aireAcondicionadoPortatil => 250
  | .refrigeracionDeEdificiosBombasDeCalorYDeshumidificadores => 500
  | .aireAcondicionadoDeTurismos => 600
  | .aireAcondicionadoDeFurgonetasCamionesYCarretillas => 1000
  | .aireAcondicionadoDeCaravanasYVehiculosEspeciales => 2000
  | .aireAcondicionadoDeAutobusesOAutocares => 5000
  | .aerosolHastaDoscientosCincuentaMililitros => 125
  | .aerosolHastaQuinientosMililitros => 250
  | .aerosolHastaMilMililitros => 500
  | .puertasYPortonesAislados => 250
  | .espumaSellante => 500
  | .poliestirenoExtruidoParaAislamiento => 2500
  | .panelesParaCamarasFrigorificas => 6000
  | .tanqueDeEnfriamientoDeLecheDeRefrigeracionIndirecta => 1000
  | .tanqueDeEnfriamientoDeLecheDeExpansionDirecta => 2000

/-- [L16/2013 5.11.2] Cantidad de gas que se presume contenida en el aparato o producto, en gramos,
  para una magnitud dada. -/
def gramosPresuntos (e : EquipoConGasPresunto) (magnitud : Nat) : Gramos :=
  magnitud * gramosPresuntosPorUnidad e

theorem los_equipos_con_presuncion_son_dieciocho : equiposConGasPresunto.length = 18 := by decide

example : gramosPresuntos .refrigeradorOCongeladorDomestico 1 = 250 := by decide
example : gramosPresuntos .compartimentoIndustrialDeRefrigeracion 1 = 1500 := by decide
example : gramosPresuntos .compartimentoIndustrialDeCongelacion 1 = 2500 := by decide
example : gramosPresuntos .aireAcondicionadoDeTurismos 1 = 600 := by decide
example : gramosPresuntos .aireAcondicionadoDeAutobusesOAutocares 1 = 5000 := by decide
example : gramosPresuntos .aerosolHastaDoscientosCincuentaMililitros 1 = 125 := by decide
example : gramosPresuntos .puertasYPortonesAislados 1 = 250 := by decide
example : gramosPresuntos .espumaSellante 1 = 500 := by decide
example : gramosPresuntos .poliestirenoExtruidoParaAislamiento 1 = 2500 := by decide
example : gramosPresuntos .panelesParaCamarasFrigorificas 1 = 6000 := by decide
example : gramosPresuntos .tanqueDeEnfriamientoDeLecheDeExpansionDirecta 1 = 2000 := by decide
example : gramosPresuntos .aireAcondicionadoDeTurismos 3 = 1800 := by decide

/-- [L16/2013 5.11.2] La cantidad de gas presumida crece con la magnitud del aparato. -/
theorem la_presuncion_crece_con_la_magnitud {a b : Nat} (e : EquipoConGasPresunto) (h : a ≤ b) :
    gramosPresuntos e a ≤ gramosPresuntos e b :=
  Nat.mul_le_mul_right _ h

/-- [L16/2013 5.11.2.ñ] [L16/2013 5.11.2.o] El panel para cámaras frigoríficas presume más gas por
  metro cúbico que el poliestireno extruido. -/
theorem el_panel_presume_mas_que_el_poliestireno :
    gramosPresuntosPorUnidad .poliestirenoExtruidoParaAislamiento <
      gramosPresuntosPorUnidad .panelesParaCamarasFrigorificas := by
  decide

/-- [L16/2013 5.11.2.j] [L16/2013 5.11.2.k] [L16/2013 5.11.2.l] Presunción de cantidad para
  aerosoles según su capacidad total, en mililitros. -/
def presuncionDeLosAerosoles (mililitros : Nat) : Option Gramos :=
  if mililitros ≤ 250 then some 125
  else if mililitros ≤ 500 then some 250
  else if mililitros ≤ 1000 then some 500
  else none

example : presuncionDeLosAerosoles 250 = some 125 := by decide
example : presuncionDeLosAerosoles 251 = some 250 := by decide
example : presuncionDeLosAerosoles 500 = some 250 := by decide
example : presuncionDeLosAerosoles 501 = some 500 := by decide
example : presuncionDeLosAerosoles 1000 = some 500 := by decide
example : presuncionDeLosAerosoles 1001 = none := by decide

/-- [L16/2013 5.11.2.j] [L16/2013 5.11.2.k] La presunción del aerosol de hasta 250 mililitros es la
  mitad que la del aerosol de hasta 500. -/
theorem el_aerosol_pequeno_presume_la_mitad :
    presuncionDeLosAerosoles 200 = some 125 ∧ presuncionDeLosAerosoles 400 = some 250 := by
  decide

/-- [L16/2013 5.11.2] Cuando no se dispone de los datos necesarios para determinar la base, se
  presume la cantidad de la tabla. -/
def basePresuntaDeGases (e : EquipoConGasPresunto) (magnitud : Nat) : Gramos :=
  gramosPresuntos e magnitud

theorem la_base_presunta_es_la_de_la_tabla (e : EquipoConGasPresunto) (magnitud : Nat) :
    basePresuntaDeGases e magnitud = gramosPresuntos e magnitud := rfl

/-! ## Gases fluorados: tipo impositivo y cuota íntegra ([L16/2013 5.12], [L16/2013 5.13]) -/

/-- [L16/2013 5.12] Tope del tipo: 100 euros por kilogramo, en céntimos. -/
def topeDelTipoDeGases : CentimosPorKilogramo := 10000

/-- [L16/2013 5.12] El tipo impositivo resulta de aplicar el coeficiente 0,015 al potencial de
  calentamiento atmosférico del gas, con el límite máximo de 100 euros por kilogramo. En céntimos,
  1,5 céntimos por cada punto de PCA. Es el tipo en céntimos enteros por kilogramo; la cuota no parte
  de este valor truncado, sino del producto sin truncar, para no perder la media unidad de céntimo de
  los PCA impares antes de multiplicar por la base ([L16/2013 5.13], `cuotaDeGases`). -/
def tipoDeGases (potencialDeCalentamientoAtmosferico : Nat) : CentimosPorKilogramo :=
  min (potencialDeCalentamientoAtmosferico * 15 / 10) topeDelTipoDeGases

/-- [L16/2013 5.12] Si se desconoce el potencial de calentamiento de los gases contenidos en
  productos, equipos o aparatos, se presume que el tipo es de 100 euros por kilogramo. -/
def tipoPresuntoDeGases : CentimosPorKilogramo := topeDelTipoDeGases

example : tipoDeGases 0 = 0 := by decide
example : tipoDeGases 1 = 1 := by decide
example : tipoDeGases 150 = 225 := by decide
example : tipoDeGases 675 = 1012 := by decide
example : tipoDeGases 1430 = 2145 := by decide
example : tipoDeGases 6666 = 9999 := by decide
example : tipoDeGases 6667 = 10000 := by decide
example : tipoDeGases 6668 = 10000 := by decide
example : tipoDeGases 10000 = 10000 := by decide

/-- [L16/2013 5.12] El tope de 100 euros por kilogramo acota todos los tipos: ningún gas se grava
  por encima. -/
theorem el_tipo_de_los_gases_no_supera_el_tope (potencialDeCalentamientoAtmosferico : Nat) :
    tipoDeGases potencialDeCalentamientoAtmosferico ≤ topeDelTipoDeGases :=
  Nat.min_le_right _ _

/-- [L16/2013 5.12] Por debajo del tope, el tipo crece con el potencial de calentamiento
  atmosférico. -/
theorem el_tipo_crece_con_el_potencial {a b : Nat} (h : a ≤ b)
    (hb : b * 15 / 10 ≤ topeDelTipoDeGases) : tipoDeGases a ≤ tipoDeGases b := by
  have h1 : a * 15 / 10 ≤ b * 15 / 10 := Nat.div_le_div_right (Nat.mul_le_mul_right 15 h)
  have h2 : tipoDeGases a = a * 15 / 10 := by
    unfold tipoDeGases
    exact Nat.min_eq_left (Nat.le_trans h1 hb)
  have h3 : tipoDeGases b = b * 15 / 10 := by
    unfold tipoDeGases
    exact Nat.min_eq_left hb
  rw [h2, h3]
  exact h1

/-- [L16/2013 5.12] El tope se alcanza a partir de un potencial de calentamiento de 6.667, en que el
  tipo ya vale 100 euros por kilogramo, y acota el resultado desde 6.668. -/
theorem el_tope_se_alcanza_a_partir_de_seis_mil_seiscientos_sesenta_y_siete :
    tipoDeGases 6666 = 9999 ∧ tipoDeGases 6667 = 10000 ∧ tipoDeGases 6668 = 10000 := by
  decide

/-- [L16/2013 5.13] La cuota íntegra es la cantidad resultante de aplicar a la base imponible el
  tipo. El producto se hace con el tipo sin truncar —0,015 euros por punto de PCA son 15
  diezmilésimas de céntimo por gramo— y se trunca una sola vez, para no perder la media unidad de
  céntimo de los PCA impares antes de multiplicar por la base.
  Caso: 1.000 kilogramos de un gas con PCA 675 devengan 10.125 euros —1.000.000 de gramos por 675
  por 15, partido por 10.000— y no los 10.120 euros que salen de truncar antes el tipo.
  Fuente: [L16/2013 5.12], que fija el tipo en el resultado de aplicar el 0,015 al PCA con el tope
  de 100 euros por kilogramo, y [L16/2013 5.13]. -/
def cuotaDeGases (gramos : Gramos) (potencialDeCalentamientoAtmosferico : Nat) : Centimos :=
  gramos * min (potencialDeCalentamientoAtmosferico * 15) (topeDelTipoDeGases * 10) / 10000

/-- [L16/2013 5.12] [L16/2013 5.13] Cuota íntegra cuando se desconoce el potencial de calentamiento
  del gas contenido en el producto, equipo o aparato. -/
def cuotaDeGasesConPotencialDesconocido (gramos : Gramos) : Centimos :=
  gramos * tipoPresuntoDeGases / 1000

example : cuotaDeGases 1000 1430 = 2145 := by decide
example : cuotaDeGases 1000 675 = 1012 := by decide
example : cuotaDeGases 1000000 675 = 1012500 := by decide
example : cuotaDeGases 0 1430 = 0 := by decide
example : cuotaDeGases 500 1430 = 1072 := by decide
example : cuotaDeGasesConPotencialDesconocido 1000 = 10000 := by decide

/-- [L16/2013 5.12] Con el potencial de calentamiento en el tope la cuota es la del tipo máximo
  aplicado a todo el peso: el tope no se trunca antes de multiplicar por la base. -/
theorem la_cuota_al_tope_es_la_del_tipo_maximo (gramos : Gramos) :
    cuotaDeGases gramos 10000 = gramos * topeDelTipoDeGases / 1000 := by
  unfold cuotaDeGases
  rw [show min (10000 * 15) (topeDelTipoDeGases * 10) = topeDelTipoDeGases * 10 from by decide]
  unfold topeDelTipoDeGases
  rw [show gramos * (10000 * 10) = gramos * 10000 * 10 from by rw [Nat.mul_assoc]]
  exact Nat.mul_div_mul_right (gramos * 10000) 1000 (by decide)

/-- [L16/2013 5.12] [L16/2013 5.13] Ningún gas se grava por encima de 100 euros por kilogramo. -/
theorem la_cuota_de_gases_no_supera_cien_euros_por_kilogramo (gramos : Gramos) (pca : Nat) :
    cuotaDeGases gramos pca ≤ gramos * topeDelTipoDeGases / 1000 := by
  rw [← la_cuota_al_tope_es_la_del_tipo_maximo gramos]
  unfold cuotaDeGases
  rw [show min (10000 * 15) (topeDelTipoDeGases * 10) = topeDelTipoDeGases * 10 from by decide]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left gramos (Nat.min_le_right _ _))

/-- [L16/2013 5.13] La cuota de los gases crece con el peso gravado. -/
theorem la_cuota_de_gases_crece_con_el_peso {a b : Gramos} (pca : Nat) (h : a ≤ b) :
    cuotaDeGases a pca ≤ cuotaDeGases b pca :=
  Nat.div_le_div_right
    (Nat.mul_le_mul_right (min (pca * 15) (topeDelTipoDeGases * 10)) h)

/-- [L16/2013 5.12] Con potencial de calentamiento desconocido se aplica el tipo máximo: la
  presunción no favorece al contribuyente. -/
theorem el_potencial_desconocido_se_grava_al_tope (gramos : Gramos) :
    cuotaDeGasesConPotencialDesconocido gramos = cuotaDeGases gramos 10000 := by
  rw [la_cuota_al_tope_es_la_del_tipo_maximo gramos]
  rfl

/-! ## Gases fluorados: deducciones, devoluciones y gestión ([L16/2013 5.14], [L16/2013 5.15],
  [L16/2013 5.16]) -/

/-- [L16/2013 5.14.1] Deducción de las cuotas devengadas por el impuesto pagado respecto de los
  gases enviados por el contribuyente, o por un tercero en su nombre, fuera del territorio de
  aplicación. -/
def deduccionDeGases (importeDelImpuestoPagado : Centimos) (envioProbado pagoAcreditado : Bool) : Centimos :=
  match envioProbado && pagoAcreditado with
  | true => importeDelImpuestoPagado
  | false => 0

example : deduccionDeGases (euros 1000) true true = euros 1000 := by decide
example : deduccionDeGases (euros 1000) true false = 0 := by decide
example : deduccionDeGases (euros 1000) false true = 0 := by decide

/-- [L16/2013 5.14.1] La deducción de los gases exige probar el envío fuera del territorio y
  acreditar el pago. -/
theorem la_deduccion_de_gases_exige_prueba_y_pago (importe : Centimos) (envio pago : Bool) :
    deduccionDeGases importe envio pago ≤ importe := by
  unfold deduccionDeGases
  cases envio <;> cases pago <;> first | exact Nat.le_refl _ | exact Nat.zero_le _

/-- [L16/2013 5.14.2] Años durante los que puede compensarse el exceso de deducciones: cuatro desde
  la finalización del periodo en que se produjo. -/
def aniosParaCompensarElExcesoDeGases : Nat := 4

/-- [L16/2013 5.14.2] El exceso de deducciones puede compensarse en las autoliquidaciones
  posteriores dentro de cuatro años. -/
def CompensableEnPlazoDeGases (aniosTranscurridos : Nat) : Prop :=
  aniosTranscurridos ≤ aniosParaCompensarElExcesoDeGases

instance (aniosTranscurridos : Nat) : Decidable (CompensableEnPlazoDeGases aniosTranscurridos) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : CompensableEnPlazoDeGases 4 := by decide
example : ¬ CompensableEnPlazoDeGases 5 := by decide

theorem la_compensacion_de_gases_tiene_cuatro_anios (aniosTranscurridos : Nat)
    (h : CompensableEnPlazoDeGases aniosTranscurridos) : aniosTranscurridos ≤ 4 := h

/-- [L16/2013 5.15.1] Causas de devolución del impuesto sobre los gases fluorados. -/
inductive DevolucionDeGases where
  /-- [L16/2013 5.15.1.a] Importadores de gases enviados fuera del territorio de aplicación. -/
  | importadorQueReenviaFueraDelTerritorio
  /-- [L16/2013 5.15.1.b] Adquirentes no contribuyentes que acreditan el envío fuera del territorio.
  -/
  | adquirenteNoContribuyenteQueReenviaFueraDelTerritorio
  /-- [L16/2013 5.15.1.c] Adquirentes no contribuyentes cuyo destino habría dado derecho a la
  exención de los gases incorporados en buques o aeronaves. -/
  | adquirenteNoContribuyenteConDestinoDeBuquesOAeronaves
  deriving Repr, DecidableEq

/-- [L16/2013 5.15.1] La primera letra es una devolución del importador; las otras dos, de
  adquirentes que no ostentan la condición de contribuyentes. -/
def EsDevolucionDelImportadorDeGases : DevolucionDeGases → Bool
  | .importadorQueReenviaFueraDelTerritorio => true
  | _ => false

example : EsDevolucionDelImportadorDeGases .importadorQueReenviaFueraDelTerritorio = true := by decide
example : EsDevolucionDelImportadorDeGases .adquirenteNoContribuyenteQueReenviaFueraDelTerritorio = false := by
  decide

/-- [L16/2013 5.15.1] Procede la devolución cuando la condición subjetiva de la causa concurre y se
  prueban los hechos y el pago. -/
def ProcedeLaDevolucionDeGases (causa : DevolucionDeGases) (esImportador esContribuyente hechosProbados
    pagoAcreditado : Bool) : Bool :=
  hechosProbados && pagoAcreditado &&
    match EsDevolucionDelImportadorDeGases causa with
    | true => esImportador
    | false => !esContribuyente

example : ProcedeLaDevolucionDeGases .importadorQueReenviaFueraDelTerritorio true false true true = true := by
  decide
example : ProcedeLaDevolucionDeGases .importadorQueReenviaFueraDelTerritorio false false true true = false := by
  decide
example : ProcedeLaDevolucionDeGases .adquirenteNoContribuyenteQueReenviaFueraDelTerritorio false true true true =
    false := by decide

/-- [L16/2013 5.15.1.b] [L16/2013 5.15.1.c] Las devoluciones de los adquirentes exigen que no sean
  contribuyentes. -/
theorem la_devolucion_de_gases_del_adquirente_exige_no_ser_contribuyente (causa : DevolucionDeGases)
    (h : EsDevolucionDelImportadorDeGases causa = false) :
    ProcedeLaDevolucionDeGases causa false true true true = false := by
  unfold ProcedeLaDevolucionDeGases
  rw [h]
  rfl

/-- [L16/2013 5.16.1] El periodo de liquidación del impuesto sobre los gases fluorados coincide con
  el trimestre natural. -/
def trimestresDelAnioDeGases : List Nat := [1, 2, 3, 4]

theorem la_liquidacion_de_gases_es_trimestral : trimestresDelAnioDeGases.length = 4 := by decide

/-- [L16/2013 5.16.3] Los obligados a autoliquidar se inscriben en el Registro territorial antes del
  inicio de la actividad; si ya la habían iniciado, durante el mes siguiente a la entrada en vigor
  de la regulación del registro. -/
def mesesParaInscribirseEnElRegistroDeGases (actividadYaIniciada : Bool) : Option Nat :=
  match actividadYaIniciada with
  | true => some 1
  | false => none

example : mesesParaInscribirseEnElRegistroDeGases true = some 1 := by decide
example : mesesParaInscribirseEnElRegistroDeGases false = none := by decide

/-- [L16/2013 5.16.3] Quien inicia la actividad no tiene plazo de un mes: debe inscribirse antes de
  empezar. -/
theorem quien_inicia_la_actividad_no_tiene_plazo_de_un_mes :
    mesesParaInscribirseEnElRegistroDeGases false = none := by
  decide

/-- [L16/2013 5.16.5] Los contribuyentes no establecidos nombran representante antes de la primera
  operación que constituya el hecho imponible. -/
def ExigeRepresentanteDeGases (establecidoEnEspana : Bool) : Bool :=
  !establecidoEnEspana

example : ExigeRepresentanteDeGases false = true := by decide
example : ExigeRepresentanteDeGases true = false := by decide

/-- [L16/2013 5.16.4] Contabilidad por medios electrónicos de los gases y de las materias primas. -/
def LlevaContabilidadElectronica (esFabricanteOAlmacenista : Bool) (contabilidadElectronicaLlevada : Bool) :
    Bool :=
  !esFabricanteOAlmacenista || contabilidadElectronicaLlevada

example : LlevaContabilidadElectronica true true = true := by decide
example : LlevaContabilidadElectronica true false = false := by decide
example : LlevaContabilidadElectronica false false = true := by decide

/-! ## Gases fluorados: infracciones y sanciones ([L16/2013 5.17], [L16/2013 5.18]) -/

/-- [L16/2013 5.17.2] Infracciones tributarias del impuesto sobre los gases fluorados. -/
inductive InfraccionDeGases where
  /-- [L16/2013 5.17.2.a] Incumplimiento de la obligación de inscripción en el Registro territorial.
  -/
  | faltaDeInscripcion
  /-- [L16/2013 5.17.2.b] Incumplimiento de la obligación de nombrar representante. -/
  | faltaDeRepresentante
  /-- [L16/2013 5.17.2.c] Diferencias en menos de existencias en fabricantes o almacenistas. -/
  | diferenciasEnMenosDeExistencias
  /-- [L16/2013 5.17.2.d] Disfrute indebido de las exenciones del art. 5.8. -/
  | disfruteIndebidoDeLaExencion
  deriving Repr, DecidableEq

/-- [L16/2013 5.17.3] Las cuatro infracciones del art. 5.17.2 son graves. -/
def EsGraveLaInfraccionDeGases (_i : InfraccionDeGases) : Bool := true

theorem las_infracciones_de_gases_son_graves (i : InfraccionDeGases) :
    EsGraveLaInfraccionDeGases i = true := by
  cases i <;> rfl

/-- [L16/2013 5.17.3.a] Multa pecuniaria fija de 1.500 euros por la falta de inscripción y por la
  falta de representante. -/
def multaFijaDeGases : Centimos := euros 1500

/-- [L16/2013 5.17.3.b] Multa del 100 por ciento del importe de la cuota que hubiese correspondido a
  los gases con diferencias en menos de existencias. -/
def sancionPorDiferenciasEnMenos (cuotaQueHubieraCorrespondido : Centimos) : Centimos :=
  aplicarPuntosBasicos cuotaQueHubieraCorrespondido 10000

/-- [L16/2013 5.17.3.c] Multa del 150 por ciento del beneficio fiscal indebidamente disfrutado, con
  un mínimo de 1.000 euros. -/
def sancionPorDisfruteIndebidoDeGases (beneficioFiscalIndebido : Centimos) : Centimos :=
  max (euros 1000) (aplicarPuntosBasicos beneficioFiscalIndebido 15000)

example : multaFijaDeGases = euros 1500 := by decide
example : sancionPorDiferenciasEnMenos (euros 1000) = euros 1000 := by decide
example : sancionPorDiferenciasEnMenos 0 = 0 := by decide
example : sancionPorDisfruteIndebidoDeGases (euros 1000) = euros 1500 := by decide
example : sancionPorDisfruteIndebidoDeGases (euros 10) = euros 1000 := by decide

/-- [L16/2013 5.17.3.a] La multa por las infracciones formales es fija: 1.500 euros, cualquiera que
  sea la cuota. -/
theorem la_multa_por_las_infracciones_formales_es_fija :
    multaFijaDeGases = euros 1500 := rfl

/-- [L16/2013 5.17.3.b] La multa por diferencias en menos de existencias es del 100 por ciento de la
  cuota. -/
theorem la_multa_por_diferencias_en_menos_es_la_cuota (cuota : Centimos) :
    sancionPorDiferenciasEnMenos cuota = cuota := by
  unfold sancionPorDiferenciasEnMenos aplicarPuntosBasicos
  exact Nat.mul_div_cancel cuota (by decide)

/-- [L16/2013 5.17.3.c] La multa por disfrute indebido nunca es inferior a 1.000 euros. -/
theorem la_multa_por_disfrute_indebido_de_gases_tiene_el_minimo (beneficio : Centimos) :
    euros 1000 ≤ sancionPorDisfruteIndebidoDeGases beneficio :=
  Nat.le_max_left _ _

/-- [L16/2013 5.18] Multa por no presentar en plazo la comunicación de existencias de 2022: 500
  euros. -/
def multaPorNoComunicarLasExistencias : Centimos := euros 500

/-- [L16/2013 5.18] La comunicación de existencias de 2022 se presenta durante el mes de septiembre
  y se refiere a las existencias a 1 de septiembre de 2022. -/
def mesDeLaComunicacionDeExistencias : Nat := 9

theorem la_comunicacion_de_existencias_es_de_septiembre :
    mesDeLaComunicacionDeExistencias = 9 := rfl

/-! ## Gases fluorados: regímenes especiales temporales ([L16/2013 5.19], [L16/2013 5.20]) -/

/-- [L16/2013 5.19] Hasta el 31 de diciembre de 2023 está exenta la fabricación, importación o
  adquisición intracomunitaria de hexafluoruro de azufre destinado a la fabricación de productos
  eléctricos. -/
def ExentoElHexafluoruroDeAzufreParaProductosElectricos (anio : Nat) : Bool :=
  anio ≤ 2023

/-- [L16/2013 5.20] Hasta el 31 de diciembre de 2026 está exenta la fabricación, importación o
  adquisición intracomunitaria de gases destinados a inhaladores dosificadores de ingredientes
  farmacéuticos. -/
def ExentosLosGasesParaInhaladores (anio : Nat) : Bool :=
  anio ≤ 2026

example : ExentoElHexafluoruroDeAzufreParaProductosElectricos 2022 = true := by decide
example : ExentoElHexafluoruroDeAzufreParaProductosElectricos 2023 = true := by decide
example : ExentoElHexafluoruroDeAzufreParaProductosElectricos 2024 = false := by decide
example : ExentosLosGasesParaInhaladores 2026 = true := by decide
example : ExentosLosGasesParaInhaladores 2027 = false := by decide

/-- [L16/2013 5.19] [L16/2013 5.20] Las dos exenciones temporales terminan en fechas distintas:
  la del hexafluoruro en 2023 y la de los inhaladores en 2026. -/
theorem las_dos_exenciones_temporales_no_terminan_el_mismo_anio :
    ExentoElHexafluoruroDeAzufreParaProductosElectricos 2024 = false ∧
      ExentosLosGasesParaInhaladores 2024 = true := by
  decide

/-- [L16/2013 5.19] [L16/2013 5.20] La exención de los inhaladores cubre todos los años de la del
  hexafluoruro de azufre para productos eléctricos. -/
theorem la_exencion_de_los_inhaladores_cubre_la_del_hexafluoruro (anio : Nat) (h : anio ≤ 2023) :
    ExentosLosGasesParaInhaladores anio = true := by
  unfold ExentosLosGasesParaInhaladores
  exact decide_eq_true_iff.mpr (Nat.le_trans h (by decide))

/-! ## Propuestas para el núcleo -/

/-! `LeyEspanola/OtrosTributos/Tipos.lean` define `aplicarPuntosBasicos` y cada módulo de este
  directorio vuelve a demostrar las mismas propiedades elementales de esa función. Dos de ellas son
  de este módulo: `aplicarPuntosBasicos_no_aumenta_el_importe` —un porcentaje inferior al 100 por
  ciento no aumenta el importe, que es lo que necesitan la reducción del 90 por ciento del canon y
  el reparto del 2 por ciento del Organismo de cuenca— y
  `aplicarPuntosBasicos_mono_en_el_porcentaje` —el importe no disminuye al crecer el porcentaje—.
  Deberían vivir en `Tipos.lean`, junto a `aplicarPuntosBasicos`, para que los módulos de
  `OtrosTributos` las importen en lugar de repetirlas; `DigitalesYFinancieras.lean` demuestra,
  además, su propia monotonía en el importe con el porcentaje fijo. -/

end LeyEspanola.OtrosTributos.ImpuestosMedioambientales
