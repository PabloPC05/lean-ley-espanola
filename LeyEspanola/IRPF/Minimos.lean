import LeyEspanola.IRPF.Tipos

/-!
# Título V de la LIRPF: adecuación del impuesto a las circunstancias personales y familiares del
contribuyente (arts. 56 a 61)

Formalización del Título V de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las
Personas Físicas (LIRPF), sobre el texto consolidado del BOE que está en
`fuentes/es/BOE-A-2006-20764.md`, líneas 2098-2229 (arts. 56 a 61).

Se formaliza:

* [LIRPF 56.1] que el mínimo personal y familiar es la parte de la base liquidable que, por
  destinarse a las necesidades básicas personales y familiares, no se somete a tributación, con la
  parte no sujeta y la sujeta de cada base;
* [LIRPF 56.2] el reparto del mínimo entre la base liquidable general y la del ahorro, con sus tres
  supuestos (base general superior al mínimo, inferior y ausencia de base general), y que el tercero
  no añade nada al segundo;
* [LIRPF 56.3] el mínimo personal y familiar como suma del mínimo del contribuyente y de los mínimos
  por descendientes, ascendientes y discapacidad, más el ajuste autonómico que aprueba cada
  comunidad autónoma;
* [LIRPF 57.1] el mínimo del contribuyente de 5.550 euros anuales y [LIRPF 57.2] sus incrementos de
  1.150 euros por edad superior a 65 años y de 1.400 euros más por edad superior a 75, contados desde
  los 65 y los 75 años cumplidos con el criterio que se adopta (lo que aplica la AEAT) y con la edad
  que se tiene en la fecha de devengo del art. 61 norma 3.ª, que es la de 31 de diciembre
  (`edadAlDevengo`). La regla de edad es una sola definición, `edadDelIncrementoCon` e
  `incrementoPorEdadCon`, que comparte el gravamen autonómico
  (`LeyEspanola.Territorial.IRPFAutonomico`), porque el art. 46.2.e) de la Ley 22/2009 no deja a la
  comunidad cambiar los conceptos ni las normas de aplicación de los mínimos, solo sus cuantías;
* [LIRPF 58.1] el mínimo por descendientes: los requisitos de cada descendiente (menor de 25 años o
  con discapacidad, convivencia o dependencia asimilada, rentas anuales no superiores a 8.000 euros,
  asimilación de la tutela y el acogimiento) y las cuantías por orden (2.400, 2.700, 4.000 y 4.500
  euros), y [LIRPF 58.2] el aumento de 2.800 euros por menor de 3 años y por adopción o acogimiento
  en el período de inscripción y los dos siguientes;
* [LIRPF 59.1] el mínimo por ascendientes de 1.150 euros (mayor de 65 años o con discapacidad,
  convivencia, internamiento en centro especializado, rentas no superiores a 8.000 euros) y
  [LIRPF 59.2] su aumento de 1.400 euros por edad superior a 75;
* [LIRPF 60.1] el mínimo por discapacidad del contribuyente (3.000 euros, 9.000 euros con grado
  igual o superior al 65 por ciento y 3.000 euros más de gastos de asistencia), [LIRPF 60.2] el de
  los ascendientes y descendientes que generan derecho a los arts. 58 y 59 y [LIRPF 60.3] la noción
  de persona con discapacidad (grado igual o superior al 33 por ciento, pensionistas de incapacidad
  permanente y supuestos de incapacidad declarada judicialmente);
* [LIRPF 61] las cinco normas comunes: el prorrateo por partes iguales y la preferencia del grado de
  parentesco más cercano (norma 1.ª), que `Circunstancias` aplica a los mínimos por descendientes,
  ascendientes y discapacidad de ascendientes y descendientes al calcular el mínimo personal y familiar;
  la exclusión por declaración con rentas superiores a 1.800 euros (norma 2.ª); la fecha de devengo
  (norma 3.ª); el fallecimiento del descendiente o ascendiente (norma 4.ª); y la convivencia del
  ascendiente al menos la mitad del período (norma 5.ª).

Estructura del modelo: `Discapacidad` recoge los hechos del art. 60.3; `Descendiente` y `Ascendiente`
los requisitos de los arts. 58.1 y 59.1 con las marcas que necesitan las normas comunes del art. 61;
`Circunstancias` reúne al contribuyente, a sus ascendientes y descendientes y a los contribuyentes con
los que comparte el mínimo, y da el mínimo del art. 56.3; `Reparto` cubre el art. 56.2; `Concurrente`,
`prorrateo`, `ConcurrentesDelMinimo` y `parteDelMinimo` cubren el prorrateo de la norma 1.ª del art. 61,
que `Circunstancias` aplica a cada mínimo por separado. Todos los importes van en céntimos (`Centimos` de
`Tipos`) para que se comprueben con `decide`.

Simplificaciones:

* El ajuste autonómico del art. 56.3 se recibe como parámetro con signo (`Saldo`): positivo si la
  comunidad autónoma eleva el mínimo y negativo si lo rebaja. El texto no fija cifras.
  Caso: una comunidad autónoma que incremente el mínimo en 200 euros pasa `20000`; el modelo no fija
  ninguna cifra por su cuenta.
  Fuente: LIRPF art. 56.3, que remite a la Ley 22/2009, de 18 de diciembre, por la que se regula el
  sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto de
  Autonomía.

* El prorrateo de la norma 1.ª del art. 61 usa división entera truncada en céntimos, de modo que la
  suma de las partes puede quedar algún céntimo por debajo del mínimo repartido.
  Caso: 2.401 euros entre tres contribuyentes con el mismo grado de parentesco dan 800,33 euros a cada
  uno y dejan un céntimo sin repartir.
  Fuente: LIRPF art. 61 norma 1.ª y, para el redondeo al céntimo, el art. 11 de la Ley 46/1998, de 17
  de diciembre, sobre introducción del euro, que ya cita `LeyEspanola/IRPF/Tipos.lean`.

* El período impositivo se computa en días y el campo `Ascendiente.diasDelPeriodo` se toma como 365
  salvo que se indique otra cosa: el módulo no distingue por sí mismo los años bisiestos. La duración
  real del período —366 días en un bisiesto— la calcula `CapitalInmobiliario.diasDelPeriodo` para el
  prorrateo del art. 85, y aquí no hace falta porque la norma 5.ª solo compara la convivencia con la
  mitad: medio día de diferencia no cambia ningún cómputo entero, ya que 183 días alcanzan la mitad
  tanto de 365 como de 366 y 182 no la alcanzan en ninguno de los dos.
  Caso: 183 días de convivencia de 365 bastan para la mitad del período (la mitad es 182,5) y 182 no
  bastan.
  Fuente: LIRPF art. 61 norma 5.ª («al menos, la mitad del período impositivo») y art. 12.1 (el
  período impositivo es el año natural).

Interpretaciones:

* El art. 57.2 dice «cuando el contribuyente tenga una edad superior a 65 años» y «si la edad es superior a
  75 años». La AEAT aplica los dos incrementos con la edad cumplida: su Manual práctico de Renta 2025 los
  cuantifica «para la cuantificación del incremento del mínimo correspondiente a contribuyentes de edad
  igual o superior a 65 años o a 75 años» y su ejemplo 3 da el incremento de 1.150 euros a una
  contribuyente de «65 años de edad». El modelo adopta esa lectura y deja la literal —que la edad los
  supere— en `Criterios.incrementoDesdeEdadCumplida`.
  Caso: un contribuyente que cumple 65 años en el período impositivo tiene un mínimo del contribuyente de
  6.700 euros (5.550 + 1.150); con la lectura literal, de 5.550.
  Fuente: LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764); Manual práctico de Renta 2025 de la AEAT,
  «Mínimo del contribuyente»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html);
  «Ejemplo 3. Matrimonio con el que convive un nieto y el padre de uno de los cónyuges»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html),
  cuyo total de 53.800 euros suma los dos incrementos de 1.150 euros, el del marido de 67 años y el de la
  mujer de 65.

* El art. 61 norma 1.ª dice «salvo que éstos no tengan rentas anuales, excluidas las exentas,
  superiores a 8.000 euros». El modelo entiende que basta con que uno de los contribuyentes del grado
  más cercano supere los 8.000 euros para que el mínimo se quede en ese grado y se prorratee por partes
  iguales entre todos los del grado, y que solo pasa al grado siguiente cuando ninguno de los del grado
  más cercano los supera. La otra lectura, que el plural exige que los superen todos, queda en
  `Criterios.exigeTodasLasRentasAlGradoMasCercano`.
  Caso: dos contribuyentes del grado 1 con 5.000 y 20.000 euros de rentas y uno del grado 2 con 30.000:
  con la lectura adoptada el mínimo se queda en el grado 1 y se prorratea entre los dos; con la otra,
  pasa al grado 2.
  Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).

* El art. 61 norma 1.ª solo prevé el desplazamiento «a los del siguiente grado» cuando los del grado
  más cercano no superan los 8.000 euros. El modelo aplica esa regla grado a grado: si tampoco los del
  siguiente los superan, el mínimo pasa al primer grado que sí los supere. Cuando no los supera ningún
  grado, el texto no dice a quién corresponde el mínimo y el modelo lo deja en el grado más cercano.
  Caso: con 5.000 euros en el grado 1, 6.000 en el grado 2 y 20.000 en el grado 3, el modelo atribuye el
  mínimo a los del grado 3; con 5.000, 6.000 y 7.000 se queda en el grado 1.
  Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764).

* El art. 61 norma 4.ª da 2.400 euros por el descendiente y 1.150 euros por el ascendiente fallecidos
  «no obstante lo dispuesto en el apartado anterior». El modelo entiende que esa cuantía sustituye a
  la del art. 58.1 o 59.1 y también al aumento del art. 58.2, y que los descendientes que sobreviven
  se ordenan entre sí, porque el texto no dice qué número de orden ocupaba el fallecido; la otra
  lectura, que conserva el puesto del fallecido, queda en `Criterios.elFallecidoConservaSuOrden`.
  Caso: de tres hijos fallece el segundo, de 2 años: el modelo da 2.400 euros por el fallecido y
  2.400 y 2.700 por los otros dos; si el fallecido conservara el segundo puesto del art. 58.1, serían
  2.400 y 4.000.
  Fuente: LIRPF art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764).

* El art. 60.3 considera acreditado un grado igual o superior al 65 por ciento cuando la incapacidad
  sea declarada judicialmente «aunque no alcance dicho grado». El modelo lo recoge como una marca
  (`incapacidadDeclaradaJudicialmente`) que eleva el grado a los efectos del art. 60.1 y 60.2 y que
  además acredita la condición de persona con discapacidad. Con la Ley 8/2021, que suprimió la
  incapacitación judicial, el modelo asimila a esa marca la curatela representativa y mantiene fuera la
  curatela meramente asistencial.
  Caso: una persona con grado reconocido del 33 por ciento e incapacidad declarada judicialmente
  aplica 9.000 euros más 3.000 de gastos de asistencia, no 3.000; con curatela representativa, lo
  mismo; con curatela meramente asistencial, 3.000.
  Fuente: LIRPF art. 60.3, texto consolidado (BOE-A-2006-20764); Ley 8/2021, de 2 de junio; INFORMA de
  la AEAT 134574.

* El art. 59.1 asimila a la convivencia el internamiento en centro especializado solo respecto de los
  ascendientes «con discapacidad que, dependiendo del mismo, sean internados». El modelo exige las dos
  condiciones y computa los días de internamiento dentro de los días de convivencia del art. 61
  norma 5.ª.
  Caso: un padre con grado del 40 por ciento, dependiente, interno seis meses en una residencia:
  cuenta como convivencia; sin discapacidad o sin dependencia, no.
  Fuente: LIRPF art. 59.1, párrafo 2.º, texto consolidado (BOE-A-2006-20764).

* La norma 1.ª del art. 61 manda prorratear «el mínimo por descendientes, ascendientes o discapacidad»,
  mientras que el encabezamiento del artículo habla de «los mínimos a que se refieren los artículos 57,
  58, 59 y 60», entre los que está el mínimo del contribuyente. El modelo entiende que el prorrateo recae
  solo sobre los mínimos por descendientes, ascendientes y discapacidad de ascendientes y descendientes, y
  que el mínimo del contribuyente del art. 57 y el mínimo por discapacidad del propio contribuyente se
  aplican íntegros; la lectura contraria queda en `Criterios.prorrateaTambienElMinimoDelContribuyente`.
  Caso: en el «Ejemplo 1» del Manual de la AEAT, la declaración individual de cada cónyuge suma los 5.550
  euros íntegros del mínimo del contribuyente, 4.550 del mínimo por descendientes prorrateado y 1.500 del
  de discapacidad prorrateado: 11.600 euros; si el prorrateo alcanzara al mínimo del art. 57, serían 8.825.
  Fuente: LIRPF art. 61, encabezamiento y norma 1.ª, texto consolidado (BOE-A-2006-20764); AEAT, Manual
  práctico de Renta 2024, capítulo 14, «Ejemplo 1»:
  https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html

Lagunas:

* El art. 56.2 imputa a la base liquidable del ahorro «el resto» del mínimo cuando la base general es
  inferior a él, pero no dice qué ocurre si ese resto excede la propia base liquidable del ahorro. El
  modelo da el reparto literal (`repartoArt56`) y separa la parte que no encuentra base
  (`parteSinBase`), sin inventar un destino.
  Caso: base liquidable general 0, base liquidable del ahorro 1.000 euros y mínimo de 5.550: el
  reparto literal imputa 5.550 euros a la base del ahorro, de la que solo existen 1.000, y 4.550
  quedan sin base.
  Fuente: LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º, que solo aplican la escala a la
  base liquidable efectiva.

Dudas:

* El art. 59.1 exige, para el mínimo por ascendientes, que el ascendiente sea «mayor de sesenta y cinco
  años» y el art. 59.2 suma 1.400 euros al que sea «mayor de setenta y cinco años». El modelo aplica esos
  requisitos con el texto literal (más de 65 y más de 75 años) y no les extiende la lectura de la AEAT
  sobre el art. 57.2, porque el Manual práctico solo la enuncia para el mínimo del contribuyente y su
  ejemplo 3 aplica el aumento del art. 59.2 a un ascendiente de 95 años, que no aclara la frontera.
  Caso: un padre de 65 años justos no genera el mínimo por ascendientes y uno de 66 sí; si se le
  extendiera la regla de la edad cumplida, el de 65 años aportaría 1.150 euros.
  Fuente: LIRPF arts. 59.1 y 59.2, texto consolidado (BOE-A-2006-20764), frente al Manual práctico de
  Renta 2025 de la AEAT, «Mínimo del contribuyente»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html),
  que solo menciona la edad igual o superior a 65 años para el mínimo del contribuyente.

No formalizado: ninguno del rango 56 a 61; todos los apartados se citan en las declaraciones que los
formalizan. El art. 56.3, en lo que se refiere a los importes aprobados por cada comunidad autónoma,
se deja como parámetro porque los fija la Ley 22/2009 y las leyes autonómicas, no la LIRPF.
-/

namespace LeyEspanola.IRPF.Minimos

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 57.2: la ley dice «cuando el contribuyente tenga una edad superior a 65 años» y «si la edad es
  superior a 75 años», pero la AEAT aplica los dos incrementos con la edad cumplida. `true` = basta con
  haber cumplido la edad, 65 o 75 años (lectura de la AEAT, adoptada por defecto); `false` = lectura
  literal, que exige superarla, de modo que los incrementos empiezan a los 66 y a los 76 años.
  Caso: un contribuyente que cumple 65 años en el período impositivo: con `true` su mínimo del
  contribuyente es de 6.700 euros (5.550 + 1.150); con `false`, de 5.550. La AEAT lo resuelve con `true`:
  en el ejemplo 3 de su Manual práctico de Renta 2025 da «Incremento por edad superior a 65 años de la
  mujer 1.150» a una contribuyente de «65 años de edad».
  Fuente: LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764); Manual práctico de Renta 2025 de la
  AEAT, «Mínimo del contribuyente»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html),
  que habla de «contribuyentes de edad igual o superior a 65 años o a 75 años», y «Ejemplo 3»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html). -/
  incrementoDesdeEdadCumplida : Bool := true
  /-- Art. 61 norma 1.ª: cuando varios contribuyentes con distinto grado de parentesco concurren sobre
  el mismo ascendiente o descendiente, ¿han de superar los 8.000 euros de rentas todos los del grado
  más cercano para que el mínimo se quede en ese grado? `false` = no, basta con que uno los supere
  (lectura adoptada); `true` = sí, han de superarlos todos.
  Caso: dos contribuyentes del grado 1 con 5.000 y 20.000 euros de rentas y uno del grado 2 con 30.000:
  con `false` el mínimo se queda en el grado 1 y se prorratea entre los dos; con `true` va al grado 2.
  Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764). -/
  exigeTodasLasRentasAlGradoMasCercano : Bool := false
  /-- Art. 61 norma 4.ª: el descendiente que fallece en el período impositivo, ¿conserva su número de
  orden del art. 58.1, de modo que los supervivientes se ordenan como si siguiera vivo? `false` = no lo
  conserva (adoptado): los supervivientes se ordenan entre sí; `true` = lo conserva y su puesto queda
  vacío, de modo que el que le sigue pasa a la cuantía del orden que ocupa.
  Caso: de tres hijos fallece el segundo, de dos años: con `false` el mínimo por descendientes es de
  7.500 euros (2.400 del fallecido más 2.400 y 2.700 de los otros dos); con `true`, de 8.800 (2.400 del
  fallecido más 2.400 y 4.000, la cuantía del tercer orden).
  Fuente: LIRPF art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764). -/
  elFallecidoConservaSuOrden : Bool := false
  /-- Art. 61: la norma 1.ª manda prorratear «el mínimo por descendientes, ascendientes o discapacidad»,
  pero el encabezamiento del artículo habla de «los mínimos a que se refieren los artículos 57, 58, 59 y
  60», entre los que está el mínimo del contribuyente. ¿Alcanza el prorrateo también a ese mínimo?
  `false` = no (lectura adoptada): cada contribuyente aplica íntegro su mínimo del art. 57 y el prorrateo
  recae solo sobre los mínimos por descendientes, ascendientes y discapacidad de ascendientes y
  descendientes; `true` = sí, se reparte también el mínimo del contribuyente con los concurrentes que
  declare `Circunstancias.concurrentes.contribuyente`.
  Caso: el matrimonio con tres hijos del «Ejemplo 1» del Manual de la AEAT, en declaración individual: con
  `false` el mínimo personal y familiar es 5.550 + 4.550 + 1.500 = 11.600 euros; con `true` sería
  2.775 + 4.550 + 1.500 = 8.825 y no cuadraría con la cifra publicada.
  Fuente: LIRPF art. 61, encabezamiento y norma 1.ª, texto consolidado (BOE-A-2006-20764), y AEAT, Manual
  práctico de Renta 2024, capítulo 14, «Ejemplo 1», que en la declaración individual de cada cónyuge parte
  de los 5.550 euros íntegros del mínimo del contribuyente:
  https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
  prorrateaTambienElMinimoDelContribuyente : Bool := false

/-! ## La persona con discapacidad (art. 60.3) -/

/-- [LIRPF 60.3] Situación de discapacidad acreditada a efectos del impuesto. El grado se toma de
`GradoDiscapacidad` (`Tipos`); las marcas restantes recogen los hechos que el art. 60.3 considera
acreditados y los que el art. 60.1 y 60.2 usan para los gastos de asistencia.

Interpretación: el art. 60.3 considera acreditado el grado igual o superior al 65 por ciento cuando la
incapacidad sea declarada judicialmente «aunque no alcance dicho grado», de modo que esa marca eleva el
grado a los efectos de los arts. 60.1 y 60.2.
Caso: una persona con grado reconocido del 33 por ciento e incapacidad declarada judicialmente aplica
9.000 euros más 3.000 de gastos de asistencia, no 3.000.
Fuente: LIRPF art. 60.3, texto consolidado (BOE-A-2006-20764).

Interpretación: la Ley 8/2021, de 2 de junio, suprimió la incapacitación judicial y la sustituyó por las
medidas de apoyo del Código Civil; el art. 60.3 sigue hablando de «personas cuya incapacidad sea declarada
judicialmente» y la AEAT asimila a ese supuesto la curatela representativa establecida por resolución
judicial, pero no la curatela meramente asistencial, que no acredita por sí sola ni la condición de persona
con discapacidad ni el grado del 65 por ciento.
Caso: con grado reconocido del 33 por ciento y curatela representativa se aplican 9.000 euros más 3.000 de
gastos de asistencia; con curatela meramente asistencial y el mismo grado, solo 3.000.
Fuente: LIRPF art. 60.3, texto consolidado (BOE-A-2006-20764); Ley 8/2021, de 2 de junio, por la que se
reforma la legislación civil y procesal para el apoyo a las personas con discapacidad en el ejercicio de su
capacidad jurídica; INFORMA de la AEAT 134574, «Acreditación condición de discapacitado: incapacidad
judicial». -/
structure Discapacidad where
  /-- Grado de discapacidad reconocido (art. 60.3: igual o superior al 33 por ciento). -/
  grado : GradoDiscapacidad := .ninguna
  /-- Acredita necesitar ayuda de terceras personas (art. 60.1 y 60.2). -/
  ayudaDeTercerasPersonas : Bool := false
  /-- Acredita movilidad reducida (art. 60.1 y 60.2). -/
  movilidadReducida : Bool := false
  /-- Pensión de incapacidad permanente total, absoluta o gran invalidez de la Seguridad Social
  (art. 60.3). -/
  pensionIncapacidadPermanente : Bool := false
  /-- Pensión de jubilación o retiro por incapacidad permanente para el servicio o inutilidad de clases
  pasivas (art. 60.3). -/
  pensionClasesPasivas : Bool := false
  /-- Incapacidad declarada judicialmente (art. 60.3). -/
  incapacidadDeclaradaJudicialmente : Bool := false
  /-- Curatela representativa establecida por resolución judicial (Ley 8/2021), que la AEAT asimila a la
  incapacidad declarada judicialmente del art. 60.3. -/
  curatelaRepresentativa : Bool := false
  /-- Curatela meramente asistencial (Ley 8/2021), que el art. 60.3 no asimila a la incapacidad declarada
  judicialmente: no acredita por sí sola la condición de persona con discapacidad ni el grado del 65 por
  ciento. -/
  curatelaMeramenteAsistencial : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 60.3] ¿Es el sujeto una persona con discapacidad? Lo es con grado igual o superior al 33 por
ciento, con pensión de incapacidad permanente de la Seguridad Social, con pensión de clases pasivas por
incapacidad permanente para el servicio, con incapacidad declarada judicialmente y con curatela
representativa (Ley 8/2021), pero no por la sola curatela meramente asistencial. -/
def Discapacidad.esPersonaConDiscapacidad (d : Discapacidad) : Bool :=
  d.grado.esDiscapacitado || d.pensionIncapacidadPermanente || d.pensionClasesPasivas ||
    d.incapacidadDeclaradaJudicialmente || d.curatelaRepresentativa

/-- [LIRPF 60.3] ¿Alcanza el sujeto el grado igual o superior al 65 por ciento? Lo alcanza con ese grado
reconocido, con la incapacidad declarada judicialmente, que el precepto tiene por acreditada «aunque no
alcance dicho grado», y con la curatela representativa, que la AEAT asimila a ella. -/
def Discapacidad.alcanzaElSesentaYCinco (d : Discapacidad) : Bool :=
  d.grado == .grado65OMas || d.incapacidadDeclaradaJudicialmente || d.curatelaRepresentativa

/-- [LIRPF 60.1] ¿Acredita el sujeto necesitar ayuda de terceras personas o movilidad reducida? La marca
de grado `grado33MovilidadOAsistencia` de `Tipos` ya describe uno de los dos hechos. -/
def Discapacidad.necesitaAyudaOMovilidad (d : Discapacidad) : Bool :=
  d.ayudaDeTercerasPersonas || d.movilidadReducida || d.grado == .grado33MovilidadOAsistencia

/-- [LIRPF 60.1] ¿Proceden los 3.000 euros en concepto de gastos de asistencia? Proceden cuando acredita
necesitar ayuda de terceras personas, movilidad reducida o un grado igual o superior al 65 por ciento. -/
def Discapacidad.gastosDeAsistencia (d : Discapacidad) : Bool :=
  d.necesitaAyudaOMovilidad || d.alcanzaElSesentaYCinco

/-- [LIRPF 60.3] Condición de persona con discapacidad como proposición, con su instancia de decisión. -/
def Discapacidad.EsPersonaConDiscapacidad (d : Discapacidad) : Prop :=
  d.esPersonaConDiscapacidad = true

instance (d : Discapacidad) : Decidable d.EsPersonaConDiscapacidad :=
  inferInstanceAs (Decidable (_ = true))

example : ({} : Discapacidad).esPersonaConDiscapacidad = false := by decide
example : ({ grado := .grado33 } : Discapacidad).esPersonaConDiscapacidad = true := by decide
example : ({ pensionIncapacidadPermanente := true } : Discapacidad).esPersonaConDiscapacidad = true := by
  decide
example : ({ pensionClasesPasivas := true } : Discapacidad).esPersonaConDiscapacidad = true := by
  decide
example : ({ incapacidadDeclaradaJudicialmente := true } : Discapacidad).esPersonaConDiscapacidad = true := by
  decide
example : ({ grado := .grado33 } : Discapacidad).alcanzaElSesentaYCinco = false := by decide
example : ({ grado := .grado65OMas } : Discapacidad).alcanzaElSesentaYCinco = true := by decide
example : ({ grado := .grado33, incapacidadDeclaradaJudicialmente := true } : Discapacidad).alcanzaElSesentaYCinco =
    true := by decide
example : ({ curatelaRepresentativa := true } : Discapacidad).esPersonaConDiscapacidad = true := by decide
example : ({ grado := .grado33, curatelaRepresentativa := true } : Discapacidad).alcanzaElSesentaYCinco =
    true := by decide
example : ({ grado := .grado33, curatelaMeramenteAsistencial := true } : Discapacidad).esPersonaConDiscapacidad =
    true := by decide
example : ({ grado := .grado33, curatelaMeramenteAsistencial := true } : Discapacidad).alcanzaElSesentaYCinco =
    false := by decide
example : ({ curatelaMeramenteAsistencial := true } : Discapacidad).esPersonaConDiscapacidad = false := by
  decide
example : ({ grado := .grado33 } : Discapacidad).gastosDeAsistencia = false := by decide
example : ({ grado := .grado33MovilidadOAsistencia } : Discapacidad).gastosDeAsistencia = true := by
  decide
example : ({ grado := .grado65OMas } : Discapacidad).gastosDeAsistencia = true := by decide

/-- [LIRPF 60.3] La incapacidad declarada judicialmente basta por sí sola para tener la condición de
persona con discapacidad y para alcanzar el grado del 65 por ciento. -/
theorem laIncapacidadJudicialAcreditaElGrado :
    ({ incapacidadDeclaradaJudicialmente := true } : Discapacidad).esPersonaConDiscapacidad = true ∧
      ({ incapacidadDeclaradaJudicialmente := true } : Discapacidad).alcanzaElSesentaYCinco =
        true := by
  decide

/-- [LIRPF 60.1] El grado del 65 por ciento lleva siempre aparejados los gastos de asistencia. -/
theorem elGradoDel65LlevaGastosDeAsistencia (d : Discapacidad)
    (h : d.alcanzaElSesentaYCinco = true) : d.gastosDeAsistencia = true := by
  unfold Discapacidad.gastosDeAsistencia Discapacidad.necesitaAyudaOMovilidad
  rw [h]
  simp

/-! ## El mínimo personal y familiar como parte no sujeta de la base (art. 56.1) -/

/-- [LIRPF 56.1] Parte de una base liquidable que queda cubierta por el mínimo personal y familiar y,
por destinarse a satisfacer las necesidades básicas personales y familiares, no se somete a
tributación. -/
def parteNoSujeta (base minimo : Centimos) : Centimos :=
  minCentimos base minimo

/-- [LIRPF 56.1] Parte de una base liquidable que excede del mínimo personal y familiar y sí se somete a
tributación. -/
def parteSujeta (base minimo : Centimos) : Centimos :=
  restarSinNegativo base minimo

/-- [LIRPF 56.1] El mínimo de dos importes no excede el primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split <;> simp only [Centimos] at * <;> omega

/-- [LIRPF 56.1] El mínimo de dos importes no excede el segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split <;> simp only [Centimos] at * <;> omega

/-- El mínimo de dos importes es el primero cuando el primero no lo excede. -/
theorem minCentimos_de_izquierda (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  split <;> simp only [Centimos] at * <;> omega

/-- El mínimo de dos importes es el segundo cuando el segundo no lo excede. -/
theorem minCentimos_de_derecha (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split <;> simp only [Centimos] at * <;> omega

/-- [LIRPF 56.1] Lo no sujeto y lo sujeto de una base liquidable suman la propia base cuando el mínimo
no la excede: la parte cubierta por el mínimo no se somete y el resto se somete. -/
theorem noSujeta_mas_sujeta (base minimo : Centimos) (h : minimo ≤ base) :
    parteNoSujeta base minimo + parteSujeta base minimo = base := by
  unfold parteNoSujeta parteSujeta restarSinNegativo
  rw [minCentimos_de_derecha base minimo h]
  simp only [Centimos] at *
  omega

/-- [LIRPF 56.1] Si el mínimo cubre toda la base, no queda nada sujeto a tributación. -/
theorem noSujeta_cubre_la_base (base minimo : Centimos) (h : base ≤ minimo) :
    parteSujeta base minimo = 0 := by
  unfold parteSujeta restarSinNegativo
  simp only [Centimos] at *
  omega

/-- [LIRPF 56.1] La parte no sujeta nunca excede la base liquidable. -/
theorem parteNoSujeta_no_excede_la_base (base minimo : Centimos) :
    parteNoSujeta base minimo ≤ base :=
  minCentimos_le_izquierda base minimo

/-- [LIRPF 56.1] La parte no sujeta nunca excede el mínimo personal y familiar. -/
theorem parteNoSujeta_no_excede_el_minimo (base minimo : Centimos) :
    parteNoSujeta base minimo ≤ minimo :=
  minCentimos_le_derecha base minimo

example : parteNoSujeta (euros 10000) (euros 5550) = euros 5550 := by decide
example : parteSujeta (euros 10000) (euros 5550) = euros 4450 := by decide
example : parteSujeta (euros 4000) (euros 5550) = 0 := by decide
example : parteNoSujeta (euros 4000) (euros 5550) = euros 4000 := by decide
example : parteNoSujeta (euros 10000) (euros 5550) + parteSujeta (euros 10000) (euros 5550) =
    euros 10000 := by decide
example : parteNoSujeta (euros 4000) (euros 5550) + parteSujeta (euros 4000) (euros 5550) = 0 + euros 4000 := by
  decide

/-! ## Reparto del mínimo entre las dos bases liquidables (art. 56.2) -/

/-- [LIRPF 56.2] Importe del mínimo personal y familiar que se imputa a cada una de las dos bases
liquidables. -/
structure Reparto where
  /-- Parte del mínimo que forma parte de la base liquidable general. -/
  general : Centimos
  /-- Parte del mínimo que forma parte de la base liquidable del ahorro. -/
  ahorro : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 56.2] Reparto del mínimo personal y familiar: si la base liquidable general es superior al
mínimo, este forma parte de la base general; si es inferior, forma parte de la base general por el
importe de esta última y de la base liquidable del ahorro por el resto. Cuando las dos cantidades
coinciden, los dos supuestos dan el mismo resultado. -/
def repartoArt56 (baseGeneral minimo : Centimos) : Reparto :=
  if minimo ≤ baseGeneral then { general := minimo, ahorro := 0 }
  else { general := baseGeneral, ahorro := minimo - baseGeneral }

/-- [LIRPF 56.2] El reparto agota el mínimo: lo que no va a la base general va a la del ahorro. -/
theorem repartoArt56_suma (baseGeneral minimo : Centimos) :
    (repartoArt56 baseGeneral minimo).general + (repartoArt56 baseGeneral minimo).ahorro = minimo := by
  unfold repartoArt56
  split
  · simp only [Centimos] at *
    omega
  · simp only [Centimos] at *
    omega

/-- [LIRPF 56.2] La parte del mínimo que se imputa a la base liquidable general nunca excede esa base. -/
theorem repartoArt56_general_no_excede (baseGeneral minimo : Centimos) :
    (repartoArt56 baseGeneral minimo).general ≤ baseGeneral := by
  unfold repartoArt56
  split <;> simp_all

/-- [LIRPF 56.2] Cuando la base liquidable general supera el mínimo, el mínimo se imputa íntegramente a
ella y nada a la base del ahorro. -/
theorem repartoArt56_ahorro_cero (baseGeneral minimo : Centimos) (h : minimo ≤ baseGeneral) :
    (repartoArt56 baseGeneral minimo).ahorro = 0 := by
  unfold repartoArt56
  simp [h]

/-- [LIRPF 56.2] Cuando la base liquidable general es inferior al mínimo, a la base general se imputa
toda ella y a la del ahorro el resto. -/
theorem repartoArt56_general_es_la_base (baseGeneral minimo : Centimos) (h : baseGeneral < minimo) :
    (repartoArt56 baseGeneral minimo).general = baseGeneral := by
  unfold repartoArt56
  simp [Nat.not_le_of_lt h]

/-- [LIRPF 56.2] Sin base liquidable general, el mínimo personal y familiar forma parte de la base
liquidable del ahorro por su importe íntegro: el párrafo 3.º del art. 56.2 no añade nada al párrafo
2.º, que ya da ese resultado cuando la base general es cero. -/
theorem sin_base_general_todo_al_ahorro (minimo : Centimos) :
    (repartoArt56 0 minimo).general = 0 ∧ (repartoArt56 0 minimo).ahorro = minimo := by
  unfold repartoArt56
  by_cases h : minimo ≤ 0
  · have h0 : minimo = 0 := by simp only [Centimos] at *; omega
    simp [h0]
  · simp [h]

/-- [LIRPF 56.2] La parte del mínimo que forma parte de la base liquidable general es el menor de los
dos importes: el mínimo y la propia base general. -/
theorem repartoArt56_general_es_el_minimo (baseGeneral minimo : Centimos) :
    (repartoArt56 baseGeneral minimo).general = minCentimos minimo baseGeneral := by
  unfold repartoArt56 minCentimos
  split <;> simp_all

/-- El mínimo de dos importes no disminuye al crecer el segundo. -/
theorem minCentimos_monotono (m b b' : Centimos) (h : b ≤ b') :
    minCentimos m b ≤ minCentimos m b' := by
  unfold minCentimos
  simp only [Centimos] at *
  split <;> split <;> omega

/-- [LIRPF 56.2] Al crecer la base liquidable general no disminuye la parte del mínimo que se le imputa. -/
theorem repartoArt56_monotono (b b' minimo : Centimos) (h : b ≤ b') :
    (repartoArt56 b minimo).general ≤ (repartoArt56 b' minimo).general := by
  rw [repartoArt56_general_es_el_minimo, repartoArt56_general_es_el_minimo]
  exact minCentimos_monotono minimo b b' h

/-- [LIRPF 56.2] El reparto literal imputa a la base del ahorro el resto del mínimo aunque esa base no
llegue a su importe: es la laguna que mide `parteSinBase`. -/
theorem el_reparto_literal_imputa_el_resto (baseGeneral minimo : Centimos)
    (h : baseGeneral < minimo) :
    (repartoArt56 baseGeneral minimo).ahorro = minimo - baseGeneral := by
  unfold repartoArt56
  simp [Nat.not_le_of_lt h]

/-- [LIRPF 56.2] Parte del mínimo personal y familiar que no encuentra base liquidable a la que imputarse
porque entre las dos bases no llegan a su importe.

Laguna: el art. 56.2 imputa a la base del ahorro «el resto» del mínimo sin decir qué ocurre si ese resto
excede la propia base del ahorro; el modelo no inventa un destino para esa parte, solo la mide.
Caso: base general 0, base del ahorro 1.000 euros y mínimo 5.550: 4.550 euros quedan sin base a la que
imputarse.
Fuente: LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º, que solo aplican la escala a la base
liquidable efectiva. -/
def parteSinBase (baseGeneral baseAhorro minimo : Centimos) : Centimos :=
  restarSinNegativo minimo (baseGeneral + baseAhorro)

/-- [LIRPF 56.2] No queda parte del mínimo sin base cuando las dos bases liquidables alcanzan su
importe. -/
theorem parteSinBase_cero (baseGeneral baseAhorro minimo : Centimos)
    (h : minimo ≤ baseGeneral + baseAhorro) : parteSinBase baseGeneral baseAhorro minimo = 0 := by
  unfold parteSinBase restarSinNegativo
  simp only [Centimos] at *
  omega

example : (repartoArt56 (euros 20000) (euros 5550)).general = euros 5550 := by decide
example : (repartoArt56 (euros 20000) (euros 5550)).ahorro = 0 := by decide
example : (repartoArt56 (euros 3000) (euros 5550)).general = euros 3000 := by decide
example : (repartoArt56 (euros 3000) (euros 5550)).ahorro = euros 2550 := by decide
example : (repartoArt56 0 (euros 5550)).ahorro = euros 5550 := by decide
example : parteSinBase 0 (euros 1000) (euros 5550) = euros 4550 := by decide

/-! ## Mínimo del contribuyente (art. 57) -/

/-- [LIRPF 57.1] Mínimo del contribuyente con carácter general: 5.550 euros anuales. -/
def importeGeneralArt57 : Centimos :=
  euros 5550

/-- [LIRPF 57.2] Incremento del mínimo por tener una edad superior a 65 años: 1.150 euros anuales. -/
def incrementoMayorDe65 : Centimos :=
  euros 1150

/-- [LIRPF 57.2] Incremento adicional del mínimo por tener una edad superior a 75 años: 1.400 euros
anuales. -/
def incrementoMayorDe75 : Centimos :=
  euros 1400

/-- [LIRPF 61] Norma 3.ª: edad que cuenta el mínimo del contribuyente, la cumplida en la fecha de devengo
—31 de diciembre—, que es la que resulta de restar el año de nacimiento al del período impositivo.

Caso: quien nace el 31 de diciembre de 1960 cumple 65 años el mismo día del devengo de 2025 y ya los
tiene; quien nace el 1 de enero de 1961 tiene 64 años a 31 de diciembre de 2025 y los cumple al día
siguiente.
Fuente: LIRPF art. 61 norma 3.ª, texto consolidado (BOE-A-2006-20764), consultado en la API de
legislación consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a61). -/
def edadAlDevengo (anioNacimiento anio : Nat) : Nat :=
  anio - anioNacimiento

/-- [LIRPF 57.2] [Ley22/2009 46.2.e)] Edad con la que entra cada incremento del mínimo del contribuyente,
contada desde la edad cumplida (`true`) o desde el año siguiente (`false`). Es la definición única de la
regla de edad: la usan el mínimo estatal (`incrementoPorEdad`) y el autonómico
(`LeyEspanola.Territorial.IRPFAutonomico.ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad`), porque
el art. 46.2.e) de la Ley 22/2009 prohíbe a las comunidades autónomas regular «los conceptos ni las
situaciones personales y familiares comprendidos en cada uno de los mínimos … ni las normas para su
aplicación previstas en el artículo 61»: solo pueden mover las cuantías (art. 46.1.a), no la edad con que
se aplican.

Interpretación: la ley dice «cuando el contribuyente tenga una edad superior a 65 años» y «si la edad es
superior a 75 años», pero la AEAT aplica los dos incrementos con la edad cumplida a la fecha de devengo.
Caso: quien nace el 31 de diciembre de 1960 tiene 65 años a 31 de diciembre de 2025 y suma los 1.150
euros; quien nace el 1 de enero de 1961 tiene 64 y no suma nada en 2025.
Fuente: LIRPF arts. 57.2 y 61 norma 3.ª, texto consolidado (BOE-A-2006-20764), consultado en la API de
legislación consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a57 y
…/texto/bloque/a61); Ley 22/2009, art. 46.1.a) y 46.2.e), en la misma API
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2009-20375/texto/bloque/a46);
Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html),
que habla de «contribuyentes de edad igual o superior a 65 años o a 75 años». -/
def edadDelIncrementoCon (desdeEdadCumplida : Bool) (umbral : Nat) : Nat :=
  if desdeEdadCumplida then umbral else umbral + 1

/-- [LIRPF 57.2] [Ley22/2009 46.1.a)] Incrementos del mínimo del contribuyente por edad con los importes
que se le pasan —los del art. 57.2 de la LIRPF o los que fija la comunidad autónoma en uso del art.
46.1.a) de la Ley 22/2009— y la regla de edad compartida `edadDelIncrementoCon`: 1.150 euros desde los
65 años y 1.400 euros más desde los 75, en las cuantías que correspondan. -/
def incrementoPorEdadCon (importe65 importe75 : Centimos) (desdeEdadCumplida : Bool)
    (edad : Nat) : Centimos :=
  (if edadDelIncrementoCon desdeEdadCumplida 65 ≤ edad then importe65 else 0) +
    (if edadDelIncrementoCon desdeEdadCumplida 75 ≤ edad then importe75 else 0)

/-- [LIRPF 57.2] Edad a partir de la cual se aplica cada incremento del mínimo del contribuyente: el umbral
del precepto, 65 o 75 años, si se cuenta desde la edad cumplida (lectura de la AEAT, adoptada), y uno más
si se exige estrictamente superar la edad del texto.

Interpretación: el art. 57.2 dice «una edad superior a 65 años» y «si la edad es superior a 75»; la AEAT
aplica los incrementos desde la edad cumplida, como queda en `Criterios.incrementoDesdeEdadCumplida`.
Caso: con el criterio por defecto la edad mínima del primer incremento son 65 años y con el literal 66.
Fuente: LIRPF art. 57.2, texto consolidado (BOE-A-2006-20764), consultado en la API de legislación
consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a57), y
Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html). -/
def edadDelIncremento (umbral : Nat) (c : Criterios := {}) : Nat :=
  edadDelIncrementoCon c.incrementoDesdeEdadCumplida umbral

/-- [LIRPF 57.2] La regla compartida, con la edad cumplida, deja el umbral en el del texto: 65 años. -/
@[simp] theorem edadDelIncrementoCon_cumplida (umbral : Nat) :
    edadDelIncrementoCon true umbral = umbral := by
  unfold edadDelIncrementoCon
  rfl

/-- [LIRPF 57.2] La regla compartida, con la lectura literal, retrasa el umbral al año siguiente: 66. -/
@[simp] theorem edadDelIncrementoCon_literal (umbral : Nat) :
    edadDelIncrementoCon false umbral = umbral + 1 := by
  unfold edadDelIncrementoCon
  rfl

/-- [LIRPF 57.2] La edad del primer incremento es la del texto, 65 años, con el criterio por defecto. -/
theorem edadDelIncremento_porDefecto (umbral : Nat) : edadDelIncremento umbral = umbral := by
  unfold edadDelIncremento
  rfl

/-- [LIRPF 57.2] Con la lectura literal, el incremento no empieza hasta el año siguiente al del umbral: a
los 66 y a los 76 años. -/
theorem edadDelIncremento_literal (umbral : Nat) :
    edadDelIncremento umbral { incrementoDesdeEdadCumplida := false } = umbral + 1 := by
  unfold edadDelIncremento
  rfl

/-- [LIRPF 57.2] Incrementos del mínimo del contribuyente por edad: 1.150 euros si el contribuyente alcanza
los 65 años y 1.400 euros más si alcanza los 75, con las cuantías del art. 57.2 y la regla de edad
compartida `incrementoPorEdadCon`. -/
def incrementoPorEdad (edad : Nat) (c : Criterios := {}) : Centimos :=
  incrementoPorEdadCon incrementoMayorDe65 incrementoMayorDe75 c.incrementoDesdeEdadCumplida edad

/-- [LIRPF 57.2] El incremento del mínimo estatal no tiene una segunda fórmula de la edad: es la regla
compartida con las cuantías del art. 57.2. -/
theorem incrementoPorEdad_esLaCompartida (edad : Nat) (c : Criterios := {}) :
    incrementoPorEdad edad c =
      incrementoPorEdadCon incrementoMayorDe65 incrementoMayorDe75 c.incrementoDesdeEdadCumplida edad :=
  rfl

/-- [LIRPF 57.1] [LIRPF 57.2] Mínimo del contribuyente: 5.550 euros anuales, más los incrementos por
edad de 1.150 euros (65 años) y de 1.400 euros (75 años). -/
def minimoDelContribuyente (edad : Nat) (c : Criterios := {}) : Centimos :=
  importeGeneralArt57 + incrementoPorEdad edad c

example : minimoDelContribuyente 30 = euros 5550 := by decide
example : minimoDelContribuyente 64 = euros 5550 := by decide
example : minimoDelContribuyente 65 = euros 6700 := by decide
example : minimoDelContribuyente 66 = euros 6700 := by decide
example : minimoDelContribuyente 74 = euros 6700 := by decide
example : minimoDelContribuyente 75 = euros 8100 := by decide
example : minimoDelContribuyente 76 = euros 8100 := by decide
example : minimoDelContribuyente 90 = euros 8100 := by decide
example : minimoDelContribuyente 65 ≠ euros 5550 := by decide
example : minimoDelContribuyente 74 ≠ euros 8100 := by decide
example : incrementoPorEdad 65 = incrementoMayorDe65 := by decide
example : incrementoPorEdad 74 = incrementoMayorDe65 := by decide
example : incrementoPorEdad 75 = incrementoMayorDe65 + incrementoMayorDe75 := by decide

/-- [LIRPF 57.2] Con la lectura literal del «superior a 65 años», el primer incremento no empieza hasta los
66 años y el segundo hasta los 76: quien cumple 65 o 75 años en el período se queda en el mínimo general. -/
example :
    minimoDelContribuyente 64 { incrementoDesdeEdadCumplida := false } = euros 5550 ∧
      minimoDelContribuyente 65 { incrementoDesdeEdadCumplida := false } = euros 5550 ∧
      minimoDelContribuyente 66 { incrementoDesdeEdadCumplida := false } = euros 6700 ∧
      minimoDelContribuyente 74 { incrementoDesdeEdadCumplida := false } = euros 6700 ∧
      minimoDelContribuyente 75 { incrementoDesdeEdadCumplida := false } = euros 6700 ∧
      minimoDelContribuyente 76 { incrementoDesdeEdadCumplida := false } = euros 8100 := by
  decide

/-- [LIRPF 57.2] [LIRPF 61] La frontera del primer incremento con la fecha de devengo delante: quien nace
el 31 de diciembre de 1960 cumple 65 años el mismo 31 de diciembre de 2025 —el día del devengo—, tiene esa
edad al devengo y suma los 1.150 euros; quien nace el 1 de enero de 1961 tiene 64 años a 31 de diciembre
de 2025, los cumple al día siguiente y ese ejercicio se queda en el mínimo general. -/
example :
    edadAlDevengo 1960 2025 = 65 ∧
      edadAlDevengo 1961 2025 = 64 ∧
      minimoDelContribuyente (edadAlDevengo 1960 2025) = euros 6700 ∧
      minimoDelContribuyente (edadAlDevengo 1961 2025) = euros 5550 := by
  decide

/-- [LIRPF 57.2] La misma frontera, un año después: quien cumple 65 el 31 de diciembre de 2026 suma el
incremento en 2026 y no en 2025, en que tenía 64 años al devengo. -/
example :
    minimoDelContribuyente (edadAlDevengo 1961 2025) = euros 5550 ∧
      minimoDelContribuyente (edadAlDevengo 1961 2026) = euros 6700 := by
  decide

/-- [LIRPF 57.2] [LIRPF 61] La frontera del segundo incremento se cuenta igual: los 75 años se tienen al
devengo o no se tienen, sin días de exceso. -/
example :
    edadAlDevengo 1950 2025 = 75 ∧
      minimoDelContribuyente (edadAlDevengo 1950 2025) = euros 8100 ∧
      minimoDelContribuyente (edadAlDevengo 1951 2025) = euros 6700 := by
  decide

/-- [LIRPF 57.2] Por debajo de los 65 años el mínimo es el general: no procede ningún incremento. -/
theorem minimoDelContribuyente_general (edad : Nat) (h : edad < 65) :
    minimoDelContribuyente edad = euros 5550 := by
  have h65 : ¬ 65 ≤ edad := by omega
  have h75 : ¬ 75 ≤ edad := by omega
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon importeGeneralArt57
    incrementoMayorDe65 incrementoMayorDe75
  simp only [edadDelIncrementoCon_cumplida]
  simp [h65, h75, euros]

/-- [LIRPF 57.2] De los 65 a los 74 años el incremento es de 1.150 euros: el de 1.400 no se suma hasta
alcanzar los 75. -/
theorem minimoDelContribuyente_de65A74 (edad : Nat) (h65 : 65 ≤ edad) (h75 : edad < 75) :
    minimoDelContribuyente edad = euros 6700 := by
  have h : ¬ 75 ≤ edad := by omega
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon importeGeneralArt57
    incrementoMayorDe65 incrementoMayorDe75
  simp only [edadDelIncrementoCon_cumplida]
  simp [h65, h, euros]

/-- [LIRPF 57.2] Al alcanzar los 75 años se suman los dos incrementos, 1.150 y 1.400 euros, sobre el
mínimo general. -/
theorem minimoDelContribuyente_desde75 (edad : Nat) (h : 75 ≤ edad) :
    minimoDelContribuyente edad = euros 8100 := by
  have h65 : 65 ≤ edad := by omega
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon importeGeneralArt57
    incrementoMayorDe65 incrementoMayorDe75
  simp only [edadDelIncrementoCon_cumplida]
  simp [h65, h, euros]

/-- [LIRPF 57.2] Con la lectura literal, el mínimo general llega hasta los 65 años inclusive. -/
theorem minimoDelContribuyente_general_literal (edad : Nat) (h : edad ≤ 65) :
    minimoDelContribuyente edad { incrementoDesdeEdadCumplida := false } = euros 5550 := by
  have h65 : ¬ 66 ≤ edad := by omega
  have h75 : ¬ 76 ≤ edad := by omega
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon importeGeneralArt57
    incrementoMayorDe65 incrementoMayorDe75
  simp only [edadDelIncrementoCon_literal]
  simp [h65, h75, euros]

/-- [LIRPF 57.2] El criterio de la edad decide el mínimo de quien cumple 65 años en el período impositivo:
con la lectura de la AEAT, que es la adoptada, son 5.550 más 1.150 euros; con la literal del texto, 5.550. -/
theorem elCriterioDeLaEdadDecideElMinimo :
    minimoDelContribuyente 65 = importeGeneralArt57 + incrementoMayorDe65 ∧
      minimoDelContribuyente 65 { incrementoDesdeEdadCumplida := false } = importeGeneralArt57 := by
  decide

/-- Un incremento que solo se suma a partir de una edad no disminuye al crecer la edad. -/
theorem elIncrementoEscalonadoNoDisminuye (umbral edad edad' : Nat) (importe : Centimos)
    (h : edad ≤ edad') :
    (if umbral ≤ edad then importe else 0) ≤ (if umbral ≤ edad' then importe else 0) := by
  by_cases h1 : umbral ≤ edad
  · have h2 : umbral ≤ edad' := Nat.le_trans h1 h
    simp [h1, h2]
  · by_cases h2 : umbral ≤ edad'
    · simp [h1, h2]
    · simp [h1, h2]

/-- [LIRPF 57.2] El mínimo del contribuyente no disminuye al crecer la edad: los dos incrementos solo se
añaden, cualquiera que sea el criterio con que se cuente la edad. -/
theorem minimoDelContribuyente_monotono (e e' : Nat) (h : e ≤ e') (c : Criterios := {}) :
    minimoDelContribuyente e c ≤ minimoDelContribuyente e' c := by
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon
  generalize edadDelIncrementoCon c.incrementoDesdeEdadCumplida 65 = u65
  generalize edadDelIncrementoCon c.incrementoDesdeEdadCumplida 75 = u75
  have h1 : (if u65 ≤ e then incrementoMayorDe65 else 0) ≤
      (if u65 ≤ e' then incrementoMayorDe65 else 0) :=
    elIncrementoEscalonadoNoDisminuye u65 e e' incrementoMayorDe65 h
  have h2 : (if u75 ≤ e then incrementoMayorDe75 else 0) ≤
      (if u75 ≤ e' then incrementoMayorDe75 else 0) :=
    elIncrementoEscalonadoNoDisminuye u75 e e' incrementoMayorDe75 h
  exact Nat.add_le_add_left (Nat.add_le_add h1 h2) _

/-- [LIRPF 57.2] Los dos incrementos son acumulativos: alcanzar los 75 años suma también el de 65. -/
theorem losDosIncrementosSonAcumulativos :
    minimoDelContribuyente 76 = minimoDelContribuyente 66 + incrementoMayorDe75 := by
  have h1 : minimoDelContribuyente 66 = euros 6700 :=
    minimoDelContribuyente_de65A74 66 (by omega) (by omega)
  have h2 : minimoDelContribuyente 76 = euros 8100 := minimoDelContribuyente_desde75 76 (by omega)
  rw [h1, h2]
  unfold incrementoMayorDe75
  decide
/-! ## El fallecimiento del descendiente o del ascendiente (art. 61 norma 4.ª) -/

/-- [LIRPF 61] Norma 4.ª: cuantía anual del mínimo por descendientes cuando el descendiente que genera el
derecho ha fallecido: 2.400 euros. -/
def importeFallecimientoDescendiente : Centimos :=
  euros 2400

/-- [LIRPF 61] Norma 4.ª: cuantía anual del mínimo por ascendientes cuando el ascendiente que genera el
derecho ha fallecido: 1.150 euros. -/
def importeFallecimientoAscendiente : Centimos :=
  euros 1150

/-- [LIRPF 61] Norma 4.ª: vínculo del ascendiente o descendiente fallecido, que decide la cuantía. -/
inductive VinculoFallecido where
  | descendiente
  | ascendiente
  deriving Repr, DecidableEq

/-- [LIRPF 61] Norma 4.ª: cuantía del mínimo cuando fallece el ascendiente o descendiente que lo genera:
2.400 euros por el descendiente y 1.150 euros por el ascendiente. -/
def importePorFallecimiento : VinculoFallecido → Centimos
  | .descendiente => importeFallecimientoDescendiente
  | .ascendiente => importeFallecimientoAscendiente

/-! ## Mínimo por descendientes (art. 58) -/

/-- [LIRPF 58.1] Vínculo que asimila una persona a los descendientes del contribuyente: la tutela y el
acogimiento, en los términos previstos en la legislación civil aplicable. -/
inductive VinculoDescendiente where
  /-- Hijo o descendiente por naturaleza o adopción. -/
  | hijo
  /-- Persona vinculada por razón de tutela. -/
  | tutela
  /-- Persona vinculada por razón de acogimiento. -/
  | acogimiento
  deriving Repr, DecidableEq

/-- [LIRPF 58.1] [LIRPF 58.2] [LIRPF 61] Un descendiente del contribuyente con los hechos que el art. 58
y las normas comunes del art. 61 toman en consideración. Las circunstancias se refieren a la fecha de
devengo del impuesto (art. 61 norma 3.ª).

Interpretación: el art. 58.1 asimila a la convivencia la dependencia respecto del contribuyente «salvo
cuando resulte de aplicación lo dispuesto en los artículos 64 y 75», que son las especialidades de las
anualidades por alimentos a los hijos; el modelo lo recoge con la marca
`anualidadesPorAlimentosArt64o75`, que desactiva la asimilación.
Caso: un hijo que no convive pero depende del contribuyente genera el mínimo; si se le satisfacen
anualidades por alimentos de las de los arts. 64 y 75, no.
Fuente: LIRPF art. 58.1, párrafo 2.º, y arts. 64 y 75, texto consolidado (BOE-A-2006-20764). -/
structure Descendiente where
  /-- Edad a la fecha de devengo del impuesto (art. 61 norma 3.ª). -/
  edad : Nat := 0
  /-- Vínculo con el contribuyente: hijo, tutela o acogimiento (art. 58.1). -/
  vinculo : VinculoDescendiente := .hijo
  /-- Discapacidad acreditada (art. 60.3), que hace innecesario el límite de edad del art. 58.1. -/
  discapacidad : Discapacidad := {}
  /-- Convive con el contribuyente (art. 58.1). -/
  convive : Bool := true
  /-- Depende del contribuyente: el art. 58.1 asimila la dependencia a la convivencia. -/
  dependeDelContribuyente : Bool := false
  /-- Le resultan de aplicación las especialidades de los arts. 64 o 75 (anualidades por alimentos):
  entonces el art. 58.1 no asimila la dependencia a la convivencia. -/
  anualidadesPorAlimentosArt64o75 : Bool := false
  /-- Rentas anuales del descendiente, excluidas las exentas (art. 58.1). -/
  rentasAnuales : Centimos := 0
  /-- Presenta declaración por este Impuesto (art. 61 norma 2.ª). -/
  presentaDeclaracion : Bool := false
  /-- Rentas de esa declaración (art. 61 norma 2.ª). -/
  rentasDeclaracion : Centimos := 0
  /-- Años transcurridos desde la inscripción en el Registro Civil de la adopción o el acogimiento o,
  cuando la inscripción no sea necesaria, desde la resolución judicial o administrativa (art. 58.2). -/
  aniosDesdeInscripcionOResolucion : Option Nat := none
  /-- Adopción o acogimiento, preadoptivo o permanente (art. 58.2). -/
  adopcionOAcogimiento : Bool := false
  /-- Ha fallecido antes de la finalización del período impositivo (art. 61 norma 4.ª). -/
  fallecioEnElPeriodo : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 58.1] ¿Se asimila a la convivencia la dependencia respecto del contribuyente? Se asimila salvo
cuando resulten de aplicación los arts. 64 y 75. -/
def Descendiente.convivenciaAsimilada (d : Descendiente) : Bool :=
  d.dependeDelContribuyente && !d.anualidadesPorAlimentosArt64o75

/-- [LIRPF 58.1] ¿Convive el descendiente con el contribuyente, por convivencia efectiva o por
dependencia asimilada? -/
def Descendiente.conviveConElContribuyente (d : Descendiente) : Bool :=
  d.convive || d.convivenciaAsimilada

/-- [LIRPF 58.1] Requisitos del descendiente: menor de veinticinco años o con discapacidad cualquiera que
sea su edad, convivencia con el contribuyente y rentas anuales, excluidas las exentas, no superiores a
8.000 euros. -/
def Descendiente.cumpleRequisitosArt58 (d : Descendiente) : Bool :=
  (d.edad < 25 || d.discapacidad.esPersonaConDiscapacidad) && d.conviveConElContribuyente &&
    d.rentasAnuales ≤ euros 8000

/-- [LIRPF 61] Norma 2.ª: no procede el mínimo cuando el descendiente presenta declaración por este
Impuesto con rentas superiores a 1.800 euros. -/
def Descendiente.noDeclaraPorEncimaDe1800 (d : Descendiente) : Bool :=
  !(d.presentaDeclaracion && euros 1800 < d.rentasDeclaracion)

/-- [LIRPF 58.1] [LIRPF 61] ¿Genera el descendiente derecho al mínimo por descendientes? Ha de cumplir los
requisitos del art. 58.1 y no incurrir en la exclusión de la norma 2.ª del art. 61. -/
def Descendiente.generaDerecho (d : Descendiente) : Bool :=
  d.cumpleRequisitosArt58 && d.noDeclaraPorEncimaDe1800

/-- [LIRPF 58.1] [LIRPF 61] El derecho al mínimo por descendientes, como proposición decidible. -/
def Descendiente.GeneraDerecho (d : Descendiente) : Prop :=
  d.generaDerecho = true

instance (d : Descendiente) : Decidable d.GeneraDerecho :=
  inferInstanceAs (Decidable (_ = true))

example : ({ edad := 10 } : Descendiente).generaDerecho = true := by decide
example : ({ edad := 24 } : Descendiente).generaDerecho = true := by decide
example : ({ edad := 25 } : Descendiente).generaDerecho = false := by decide
example : ({ edad := 25, discapacidad := { grado := .grado33 } } : Descendiente).generaDerecho =
    true := by decide
example : ({ edad := 40, discapacidad := { grado := .grado65OMas } } : Descendiente).generaDerecho =
    true := by decide
example : ({ edad := 10, rentasAnuales := euros 8000 } : Descendiente).generaDerecho = true := by
  decide
example : ({ edad := 10, rentasAnuales := euros 8001 } : Descendiente).generaDerecho = false := by
  decide
example : ({ edad := 10, convive := false } : Descendiente).generaDerecho = false := by decide
example : ({ edad := 10, convive := false, dependeDelContribuyente := true } : Descendiente).generaDerecho = true := by decide
example : ({ edad := 10, convive := false, dependeDelContribuyente := true, anualidadesPorAlimentosArt64o75 := true } : Descendiente).generaDerecho = false := by decide
example : ({ edad := 10, presentaDeclaracion := true, rentasDeclaracion := euros 1800 } : Descendiente).generaDerecho = true := by decide
example : ({ edad := 10, presentaDeclaracion := true, rentasDeclaracion := euros 1801 } : Descendiente).generaDerecho = false := by decide
example : ({ edad := 10 } : Descendiente).GeneraDerecho := by decide
example : ¬ ({ edad := 30 } : Descendiente).GeneraDerecho := by decide

/-- [LIRPF 58.1] La tutela y el acogimiento se asimilan a los descendientes: el derecho al mínimo no
cambia según el vínculo. -/
theorem elVinculoNoCambiaElDerecho (d : Descendiente) :
    ({ d with vinculo := .hijo } : Descendiente).generaDerecho =
        ({ d with vinculo := .tutela } : Descendiente).generaDerecho ∧
      ({ d with vinculo := .tutela } : Descendiente).generaDerecho =
        ({ d with vinculo := .acogimiento } : Descendiente).generaDerecho := by
  unfold Descendiente.generaDerecho Descendiente.cumpleRequisitosArt58
    Descendiente.noDeclaraPorEncimaDe1800 Descendiente.conviveConElContribuyente
    Descendiente.convivenciaAsimilada
  simp

/-- [LIRPF 58.1] El límite de rentas del descendiente es de 8.000 euros y se expresa como «no superiores»:
8.000 euros justos no impiden el mínimo. -/
theorem elLimiteDeRentasEsInclusivo (d : Descendiente) (h : d.rentasAnuales = euros 8000) :
    d.cumpleRequisitosArt58 = ((d.edad < 25 || d.discapacidad.esPersonaConDiscapacidad) &&
      d.conviveConElContribuyente) := by
  unfold Descendiente.cumpleRequisitosArt58
  rw [h]
  simp

/-- [LIRPF 58.1] Importe por orden del descendiente: 2.400 euros por el primero, 2.700 por el segundo,
4.000 por el tercero y 4.500 por el cuarto y siguientes. -/
def importePorOrdenDescendiente : Nat → Centimos
  | 0 => 0
  | 1 => euros 2400
  | 2 => euros 2700
  | 3 => euros 4000
  | _ => euros 4500

/-- [LIRPF 58.1] Suma de las cuantías por orden de los `n` primeros descendientes. -/
def sumaPorOrdenDescendientes : Nat → Centimos
  | 0 => 0
  | n + 1 => sumaPorOrdenDescendientes n + importePorOrdenDescendiente (n + 1)

/-- [LIRPF 58.2] Aumento del mínimo por descendiente menor de tres años: 2.800 euros anuales. -/
def incrementoMenorDeTres : Centimos :=
  euros 2800

example : importePorOrdenDescendiente 0 = 0 := by decide
example : importePorOrdenDescendiente 1 = euros 2400 := by decide
example : importePorOrdenDescendiente 2 = euros 2700 := by decide
example : importePorOrdenDescendiente 3 = euros 4000 := by decide
example : importePorOrdenDescendiente 4 = euros 4500 := by decide
example : importePorOrdenDescendiente 9 = euros 4500 := by decide
example : sumaPorOrdenDescendientes 1 = euros 2400 := by decide
example : sumaPorOrdenDescendientes 2 = euros 5100 := by decide
example : sumaPorOrdenDescendientes 3 = euros 9100 := by decide
example : sumaPorOrdenDescendientes 4 = euros 13600 := by decide
example : sumaPorOrdenDescendientes 5 = euros 18100 := by decide
example : sumaPorOrdenDescendientes 0 = 0 := by decide

/-- [LIRPF 58.1] A partir del cuarto descendiente la cuantía ya no crece: 4.500 euros por el cuarto y
siguientes. -/
theorem importePorOrden_cuartoYSiguientes (n : Nat) (h : 4 ≤ n) :
    importePorOrdenDescendiente n = euros 4500 := by
  match n with
  | 0 => omega
  | 1 => omega
  | 2 => omega
  | 3 => omega
  | n + 4 => rfl

/-- [LIRPF 58.1] La cuantía por orden no disminuye al aumentar el número de orden: cada descendiente
añade al menos lo que añadía el anterior. -/
theorem importePorOrden_noDecrece (n : Nat) :
    importePorOrdenDescendiente n ≤ importePorOrdenDescendiente (n + 1) := by
  match n with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | n + 4 =>
    rw [importePorOrden_cuartoYSiguientes (n + 4) (by omega),
      importePorOrden_cuartoYSiguientes (n + 5) (by omega)]
    decide

/-- [LIRPF 58.1] Cada descendiente que genera derecho añade su cuantía a la suma: la suma crece. -/
theorem sumaPorOrden_crece (n : Nat) :
    sumaPorOrdenDescendientes n ≤ sumaPorOrdenDescendientes (n + 1) :=
  Nat.le_add_right _ _

/-- [LIRPF 58.2] ¿Procede el aumento de 2.800 euros? Procede cuando el descendiente es menor de tres años
y, en los supuestos de adopción o acogimiento, con independencia de la edad, en el período impositivo en
que se inscribe en el Registro Civil (o se dicta la resolución judicial o administrativa) y en los dos
siguientes. -/
def Descendiente.procedeAumentoArt582 (d : Descendiente) : Bool :=
  d.edad < 3 ||
    (d.adopcionOAcogimiento &&
      match d.aniosDesdeInscripcionOResolucion with
      | some k => k ≤ 2
      | none => false)

/-- [LIRPF 58.2] El aumento por menor de 3 años, como proposición decidible. -/
def Descendiente.ProcedeAumentoArt582 (d : Descendiente) : Prop :=
  d.procedeAumentoArt582 = true

instance (d : Descendiente) : Decidable d.ProcedeAumentoArt582 :=
  inferInstanceAs (Decidable (_ = true))

example : ({ edad := 2 } : Descendiente).procedeAumentoArt582 = true := by decide
example : ({ edad := 3 } : Descendiente).procedeAumentoArt582 = false := by decide
example : ({ edad := 10, adopcionOAcogimiento := true, aniosDesdeInscripcionOResolucion := some 0 } : Descendiente).procedeAumentoArt582 = true := by decide
example : ({ edad := 10, adopcionOAcogimiento := true, aniosDesdeInscripcionOResolucion := some 2 } : Descendiente).procedeAumentoArt582 = true := by decide
example : ({ edad := 10, adopcionOAcogimiento := true, aniosDesdeInscripcionOResolucion := some 3 } : Descendiente).procedeAumentoArt582 = false := by decide
example : ({ edad := 10, aniosDesdeInscripcionOResolucion := some 0 } : Descendiente).procedeAumentoArt582 = false := by decide

/-- [LIRPF 58.2] El aumento de la adopción o el acogimiento se agota a los dos períodos siguientes al de la
inscripción y no se aplica sin adopción o acogimiento. -/
theorem elAumentoPorAdopcionSeAgotaALosDosAnios (k : Nat) :
    ({ edad := 10, adopcionOAcogimiento := true, aniosDesdeInscripcionOResolucion := some k } :
        Descendiente).procedeAumentoArt582 = decide (k ≤ 2) := by
  unfold Descendiente.procedeAumentoArt582
  simp

/-- [LIRPF 58.1] Descendientes que generan derecho al mínimo. -/
def descendientesComputables (ds : List Descendiente) : List Descendiente :=
  ds.filter (·.generaDerecho)

/-- [LIRPF 58.1] Número de descendientes que generan derecho: es el orden del último de ellos. -/
def numeroDescendientes (ds : List Descendiente) : Nat :=
  (descendientesComputables ds).length

/-- [LIRPF 61] Norma 4.ª: descendientes que generan derecho y no han fallecido en el período. -/
def descendientesVivos (ds : List Descendiente) : List Descendiente :=
  (descendientesComputables ds).filter (fun d => !d.fallecioEnElPeriodo)

/-- [LIRPF 61] Norma 4.ª: descendientes que generan derecho y han fallecido en el período. -/
def descendientesFallecidos (ds : List Descendiente) : List Descendiente :=
  (descendientesComputables ds).filter (fun d => d.fallecioEnElPeriodo)

/-- [LIRPF 58.1] Aumentos por menor de tres años y por adopción o acogimiento: 2.800 euros por cada
descendiente que los devengue. -/
def incrementosArt582 (ds : List Descendiente) : Centimos :=
  ((descendientesVivos ds).filter (·.procedeAumentoArt582)).length * incrementoMenorDeTres

/-- [LIRPF 58.1] Suma de las cuantías por orden de los descendientes que generan derecho, recorriendo la
lista en su orden y contando el puesto del que ha fallecido: el vivo que le sigue toma la cuantía del orden
que ocupa contando al fallecido, de modo que el puesto de este queda vacío. -/
def sumaPorOrdenConElPuestoDelFallecido : Nat → List Descendiente → Centimos
  | _, [] => 0
  | n, d :: resto =>
    sumaPorOrdenConElPuestoDelFallecido (n + 1) resto +
      (if d.fallecioEnElPeriodo then 0 else importePorOrdenDescendiente (n + 1))

/-- [LIRPF 58.1] [LIRPF 58.2] [LIRPF 61] Mínimo por descendientes: la suma de las cuantías por orden del
art. 58.1 de los descendientes que generan derecho y no han fallecido, los 2.400 euros del art. 61 norma
4.ª por cada uno de los fallecidos y el aumento de 2.800 euros del art. 58.2 por cada uno de los primeros
que lo devengue.

Interpretación: el art. 61 norma 4.ª da 2.400 euros por el descendiente fallecido «no obstante lo
dispuesto en el apartado anterior», de modo que esa cuantía sustituye a la del art. 58.1 y al aumento del
art. 58.2. El texto no dice qué número de orden ocupaba el fallecido: el modelo entiende que los
descendientes que sobreviven se ordenan entre sí, y la lectura contraria, que conserva el puesto del
fallecido y lo deja vacío, queda en `Criterios.elFallecidoConservaSuOrden`.
Caso: de tres hijos fallece el segundo, de 2 años: el modelo da 2.400 euros por el fallecido más 2.400 y
2.700 por los otros dos, en total 7.500; si el fallecido conservara el segundo puesto, serían 8.800.
Fuente: LIRPF art. 61 norma 4.ª y art. 58.1 y 58.2, texto consolidado (BOE-A-2006-20764). -/
def minimoPorDescendientes (ds : List Descendiente) (c : Criterios := {}) : Centimos :=
  (if c.elFallecidoConservaSuOrden then
      sumaPorOrdenConElPuestoDelFallecido 0 (descendientesComputables ds)
    else sumaPorOrdenDescendientes (descendientesVivos ds).length) +
    importeFallecimientoDescendiente * (descendientesFallecidos ds).length +
      incrementosArt582 ds

example : minimoPorDescendientes [] = 0 := by decide
example : minimoPorDescendientes [{ edad := 10 }] = euros 2400 := by decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 8 }] = euros 5100 := by decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 8 }, { edad := 5 }] = euros 9100 := by
  decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 8 }, { edad := 5 }, { edad := 3 }] =
    euros 13600 := by decide
example : minimoPorDescendientes [{ edad := 1 }] = euros 5200 := by decide
example : minimoPorDescendientes [{ edad := 1 }, { edad := 2 }] = euros 2400 + euros 2800 +
    euros 2700 + euros 2800 := by decide
example : minimoPorDescendientes [{ edad := 30 }] = 0 := by decide
example : minimoPorDescendientes [{ edad := 30, discapacidad := { grado := .grado33 } }] =
    euros 2400 := by decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 8, fallecioEnElPeriodo := true }] =
    euros 2400 + euros 2400 := by decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 2, fallecioEnElPeriodo := true },
    { edad := 8 }] = euros 7500 := by decide
example : minimoPorDescendientes [{ edad := 10 }, { edad := 2, fallecioEnElPeriodo := true },
    { edad := 8 }] { elFallecidoConservaSuOrden := true } = euros 8800 := by decide

/-- [LIRPF 58.2] Un descendiente de dos años aporta 2.400 euros por ser el primero más los 2.800 del
aumento. -/
theorem elMenorDeTresSumaElAumento :
    minimoPorDescendientes [{ edad := 2 }] = euros 2400 + incrementoMenorDeTres := by
  decide

/-- [LIRPF 61] Norma 4.ª: el descendiente fallecido aporta 2.400 euros y no el aumento del art. 58.2 ni su
cuantía por orden. -/
theorem elFallecidoAportaLaCuantiaFija :
    minimoPorDescendientes [{ edad := 2, fallecioEnElPeriodo := true }] =
      importeFallecimientoDescendiente := by
  decide

/-- [LIRPF 61] Norma 4.ª: de tres hijos fallece el segundo, de dos años: los supervivientes se ordenan
entre sí y suman 2.400 y 2.700 euros, más los 2.400 del fallecido; en total 7.500 euros. -/
theorem elFallecidoNoDesplazaElOrdenDeLosDemas :
    minimoPorDescendientes [{ edad := 10 }, { edad := 2, fallecioEnElPeriodo := true },
      { edad := 8 }] = euros 7500 := by
  decide

/-- [LIRPF 61] Norma 4.ª: con la otra lectura, el fallecido conserva el segundo puesto del art. 58.1 y el
superviviente que le sigue pasa a la cuantía del tercer orden: 2.400 euros por el fallecido más 2.400 y
4.000 por los otros dos, en total 8.800. -/
theorem elFallecidoQueConservaSuOrdenDesplazaALosDemas :
    minimoPorDescendientes [{ edad := 10 }, { edad := 2, fallecioEnElPeriodo := true },
      { edad := 8 }] { elFallecidoConservaSuOrden := true } = euros 8800 := by
  decide

/-- [LIRPF 58.1] Cuatro descendientes suman 2.400 + 2.700 + 4.000 + 4.500 euros: 13.600. -/
theorem cuatroDescendientes :
    minimoPorDescendientes [{ edad := 10 }, { edad := 8 }, { edad := 5 }, { edad := 3 }] =
      euros 13600 := by
  decide

/-! ## Mínimo por ascendientes (art. 59) -/

/-- [LIRPF 59.1] [LIRPF 59.2] [LIRPF 61] Un ascendiente del contribuyente con los hechos que el art. 59 y
las normas comunes del art. 61 toman en consideración: edad o discapacidad, convivencia al menos la mitad
del período, rentas y, en su caso, fallecimiento e internamiento en centro especializado. -/
structure Ascendiente where
  /-- Edad a la fecha de devengo del impuesto (art. 61 norma 3.ª). -/
  edad : Nat := 0
  /-- Discapacidad acreditada (art. 60.3), que hace innecesario el límite de edad del art. 59.1. -/
  discapacidad : Discapacidad := {}
  /-- Convive con el contribuyente (art. 59.1). -/
  convive : Bool := true
  /-- Días del período impositivo en que se da la convivencia del art. 59.1, incluido el internamiento
  computable. -/
  diasDeConvivencia : Nat := 365
  /-- Días del período impositivo que se toman en cuenta: el año entero o, si el ascendiente fallece
  antes de su finalización, los transcurridos hasta el fallecimiento (art. 61 norma 5.ª). -/
  diasDelPeriodo : Nat := 365
  /-- Día del período impositivo en que fallece el ascendiente, si fallece antes de su finalización
  (art. 61 normas 4.ª y 5.ª). -/
  diaDeFallecimiento : Option Nat := none
  /-- Depende del contribuyente (art. 59.1, internamiento en centro especializado). -/
  dependeDelContribuyente : Bool := false
  /-- Internado en un centro especializado (art. 59.1). -/
  internadoEnCentroEspecializado : Bool := false
  /-- Rentas anuales del ascendiente, excluidas las exentas (art. 59.1). -/
  rentasAnuales : Centimos := 0
  /-- Presenta declaración por este Impuesto (art. 61 norma 2.ª). -/
  presentaDeclaracion : Bool := false
  /-- Rentas de esa declaración (art. 61 norma 2.ª). -/
  rentasDeclaracion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 61] Norma 4.ª: ¿ha fallecido el ascendiente antes de la finalización del período impositivo? -/
def Ascendiente.fallecioEnElPeriodo (a : Ascendiente) : Bool :=
  a.diaDeFallecimiento.isSome

/-- [LIRPF 59.1] El internamiento en un centro especializado se considera convivencia cuando el
ascendiente tiene discapacidad y depende del contribuyente. -/
def Ascendiente.internamientoComputable (a : Ascendiente) : Bool :=
  a.internadoEnCentroEspecializado && a.dependeDelContribuyente &&
    a.discapacidad.esPersonaConDiscapacidad

/-- [LIRPF 61] Norma 5.ª: días del período impositivo que se toman en cuenta para la mitad de la
convivencia: el período entero o, en caso de fallecimiento del ascendiente antes de su finalización, los
transcurridos entre el inicio del período y la fecha de fallecimiento. -/
def Ascendiente.diasComputables (a : Ascendiente) : Nat :=
  a.diaDeFallecimiento.getD a.diasDelPeriodo

/-- [LIRPF 61] Norma 5.ª: la convivencia ha de alcanzar, al menos, la mitad de los días computables. -/
def Ascendiente.convivenciaSuficiente (a : Ascendiente) : Bool :=
  2 * a.diasDeConvivencia ≥ a.diasComputables

/-- [LIRPF 59.1] [LIRPF 61] ¿Convive el ascendiente con el contribuyente en los términos exigidos: la
convivencia o el internamiento computable, durante al menos la mitad del período? -/
def Ascendiente.conviveConElContribuyente (a : Ascendiente) : Bool :=
  (a.convive || a.internamientoComputable) && a.convivenciaSuficiente

/-- [LIRPF 59.1] Requisitos del ascendiente: mayor de sesenta y cinco años o con discapacidad cualquiera
que sea su edad, convivencia con el contribuyente al menos la mitad del período y rentas anuales, excluidas
las exentas, no superiores a 8.000 euros. -/
def Ascendiente.cumpleRequisitosArt59 (a : Ascendiente) : Bool :=
  (65 < a.edad || a.discapacidad.esPersonaConDiscapacidad) && a.conviveConElContribuyente &&
    a.rentasAnuales ≤ euros 8000

/-- [LIRPF 61] Norma 2.ª: no procede el mínimo cuando el ascendiente presenta declaración por este
Impuesto con rentas superiores a 1.800 euros. -/
def Ascendiente.noDeclaraPorEncimaDe1800 (a : Ascendiente) : Bool :=
  !(a.presentaDeclaracion && euros 1800 < a.rentasDeclaracion)

/-- [LIRPF 59.1] [LIRPF 61] ¿Genera el ascendiente derecho al mínimo por ascendientes? -/
def Ascendiente.generaDerecho (a : Ascendiente) : Bool :=
  a.cumpleRequisitosArt59 && a.noDeclaraPorEncimaDe1800

/-- [LIRPF 59.1] [LIRPF 61] El derecho al mínimo por ascendientes, como proposición decidible. -/
def Ascendiente.GeneraDerecho (a : Ascendiente) : Prop :=
  a.generaDerecho = true

instance (a : Ascendiente) : Decidable a.GeneraDerecho :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF 59.1] Mínimo por ascendientes con carácter general: 1.150 euros anuales por cada ascendiente. -/
def importeGeneralArt59 : Centimos :=
  euros 1150

/-- [LIRPF 59.2] Aumento del mínimo por ascendiente mayor de 75 años: 1.400 euros anuales. -/
def incrementoMayorDe75Art592 : Centimos :=
  euros 1400

/-- [LIRPF 59.1] [LIRPF 59.2] Importe del mínimo por un ascendiente que genera derecho: 1.150 euros, más
1.400 si es mayor de 75 años. -/
def importePorAscendiente (a : Ascendiente) : Centimos :=
  if a.generaDerecho then
    importeGeneralArt59 + (if 75 < a.edad then incrementoMayorDe75Art592 else 0)
  else 0

/-- [LIRPF 59.1] [LIRPF 59.2] [LIRPF 61] Mínimo por ascendientes: la suma de los 1.150 euros (más 1.400 si
es mayor de 75 años) de cada ascendiente que genera derecho y no ha fallecido, más los 1.150 euros del
art. 61 norma 4.ª por cada uno de los que han fallecido.

Interpretación: el art. 61 norma 4.ª da 1.150 euros por el ascendiente fallecido «no obstante lo dispuesto
en el apartado anterior», de modo que esa cuantía sustituye a la del art. 59.1 y al aumento del art. 59.2.
Caso: un padre de 80 años que fallece en el período aporta 1.150 euros y no 1.150 más 1.400.
Fuente: LIRPF art. 61 norma 4.ª y art. 59.1 y 59.2, texto consolidado (BOE-A-2006-20764). -/
def minimoPorAscendientes (as : List Ascendiente) : Centimos :=
  ((as.filter (fun a => a.generaDerecho && !a.fallecioEnElPeriodo)).map importePorAscendiente).sum +
    importeFallecimientoAscendiente *
      (as.filter (fun a => a.generaDerecho && a.fallecioEnElPeriodo)).length

example : ({ edad := 66 } : Ascendiente).generaDerecho = true := by decide
example : ({ edad := 65 } : Ascendiente).generaDerecho = false := by decide
example : ({ edad := 40 } : Ascendiente).generaDerecho = false := by decide
example : ({ edad := 40, discapacidad := { grado := .grado33 } } : Ascendiente).generaDerecho = true := by
  decide
example : ({ edad := 70, rentasAnuales := euros 8000 } : Ascendiente).generaDerecho = true := by decide
example : ({ edad := 70, rentasAnuales := euros 8001 } : Ascendiente).generaDerecho = false := by decide
example : ({ edad := 70, presentaDeclaracion := true, rentasDeclaracion := euros 1801 } : Ascendiente).generaDerecho =
    false := by decide
example : ({ edad := 70, convive := false } : Ascendiente).generaDerecho = false := by decide
example : ({ edad := 70, diasDeConvivencia := 183 } : Ascendiente).generaDerecho = true := by decide
example : ({ edad := 70, diasDeConvivencia := 182 } : Ascendiente).generaDerecho = false := by decide
example : ({ edad := 70, convive := false, internadoEnCentroEspecializado := true } : Ascendiente).generaDerecho = false := by
  decide
example : ({ edad := 70, convive := false, internadoEnCentroEspecializado := true, dependeDelContribuyente := true } : Ascendiente).generaDerecho =
    false := by decide
example : ({ edad := 70, convive := false, discapacidad := { grado := .grado33 }, internadoEnCentroEspecializado := true, dependeDelContribuyente := true } : Ascendiente).generaDerecho =
    true := by decide
example : minimoPorAscendientes [] = 0 := by decide
example : minimoPorAscendientes [{ edad := 66 }] = euros 1150 := by decide
example : minimoPorAscendientes [{ edad := 75 }] = euros 1150 := by decide
example : minimoPorAscendientes [{ edad := 76 }] = euros 2550 := by decide
example : minimoPorAscendientes [{ edad := 66 }, { edad := 80 }] = euros 1150 + euros 2550 := by decide
example : minimoPorAscendientes [{ edad := 60 }] = 0 := by decide

/-- [LIRPF 61] Norma 5.ª: la mitad del período impositivo se alcanza con 183 de los 365 días; con 182 no
basta. -/
theorem laMitadDelPeriodoEsElDiaCientoOchentaYTres :
    ({ edad := 70, diasDeConvivencia := 183 } : Ascendiente).convivenciaSuficiente = true ∧
      ({ edad := 70, diasDeConvivencia := 182 } : Ascendiente).convivenciaSuficiente = false := by
  decide

/-- [LIRPF 61] Norma 5.ª: si el ascendiente fallece antes de acabar el período, la mitad se mide sobre los
días transcurridos hasta el fallecimiento: 100 de 200 días bastan y 99 no. -/
theorem laMitadSeMideSobreLosDiasHastaElFallecimiento :
    ({ edad := 70, diasDeConvivencia := 100, diaDeFallecimiento := some 200 } :
        Ascendiente).convivenciaSuficiente = true ∧
      ({ edad := 70, diasDeConvivencia := 99, diaDeFallecimiento := some 200 } :
        Ascendiente).convivenciaSuficiente = false := by
  decide

/-- [LIRPF 59.1] El internamiento en centro especializado computa como convivencia solo con discapacidad y
dependencia: sin la dependencia, el ascendiente interno no genera el mínimo. -/
theorem elInternamientoExigeDiscapacidadYDependencia :
    ({ edad := 70, convive := false, discapacidad := { grado := .grado33 }, internadoEnCentroEspecializado := true, dependeDelContribuyente := true } : Ascendiente).generaDerecho = true ∧
      ({ edad := 70, convive := false, discapacidad := { grado := .grado33 }, internadoEnCentroEspecializado := true } : Ascendiente).generaDerecho = false := by
  decide

/-- [LIRPF 59.2] El ascendiente mayor de 75 años suma los 1.400 euros al mínimo de 1.150. -/
theorem elAumentoDelSetentaYCincoSeSuma :
    importePorAscendiente { edad := 76 } = importeGeneralArt59 + incrementoMayorDe75Art592 := by
  decide

/-- [LIRPF 59.1] Un ascendiente que no genera derecho no aporta nada al mínimo. -/
theorem sinDerechoNoHayMinimo (a : Ascendiente) (h : a.generaDerecho = false) :
    importePorAscendiente a = 0 := by
  unfold importePorAscendiente
  rw [h]
  rfl

/-- [LIRPF 59.1] Un ascendiente de 65 años justos no genera derecho: el precepto exige ser mayor de 65. No
se le extiende la lectura de la edad cumplida que el módulo adopta para el mínimo del contribuyente, por la
duda que se anota en el docstring del módulo. -/
theorem losSesentaYCincoAniosJustosNoBastan :
    ({ edad := 65 } : Ascendiente).cumpleRequisitosArt59 = false := by
  decide

/-- [LIRPF 59.1] [LIRPF 59.2] El mínimo por ascendientes crece con la edad: el de 80 años aporta más que
el de 70. -/
theorem elMayorDeSetentaYCincoAportaMas :
    importePorAscendiente { edad := 70 } < importePorAscendiente { edad := 80 } := by
  decide

/-! ## Mínimo por discapacidad (art. 60) -/

/-- [LIRPF 60.1] Importe básico del mínimo por discapacidad: 3.000 euros anuales cuando es persona con
discapacidad y 9.000 euros anuales cuando acredita un grado igual o superior al 65 por ciento. -/
def importeBasicoDiscapacidad (d : Discapacidad) : Centimos :=
  if d.alcanzaElSesentaYCinco then euros 9000 else euros 3000

/-- [LIRPF 60.1] Aumento en concepto de gastos de asistencia: 3.000 euros anuales. -/
def importeGastosDeAsistencia : Centimos :=
  euros 3000

/-- [LIRPF 60.1] [LIRPF 60.2] Cuantía del mínimo por discapacidad de una persona: 3.000 euros si acredita
un grado igual o superior al 33 por ciento, 9.000 si alcanza el 65 y 3.000 más en concepto de gastos de
asistencia cuando necesita ayuda de terceras personas, tiene movilidad reducida o alcanza el 65 por
ciento. -/
def importeDiscapacidad (d : Discapacidad) : Centimos :=
  if d.esPersonaConDiscapacidad then
    importeBasicoDiscapacidad d + (if d.gastosDeAsistencia then importeGastosDeAsistencia else 0)
  else 0

/-- [LIRPF 60.1] Mínimo por discapacidad del contribuyente. -/
def minimoPorDiscapacidadDelContribuyente (d : Discapacidad) : Centimos :=
  importeDiscapacidad d

/-- [LIRPF 60.2] Mínimo por discapacidad de un ascendiente o descendiente que genera derecho a los mínimos
de los arts. 58 y 59. -/
def minimoPorDiscapacidadDeUnDependiente (d : Discapacidad) : Centimos :=
  importeDiscapacidad d

/-- [LIRPF 60.2] Mínimo por discapacidad de los descendientes y ascendientes que generan derecho: 3.000
euros por cada uno de ellos que sea persona con discapacidad, 9.000 si alcanza el 65 por ciento y 3.000 más
por cada uno que acredite ayuda de terceras personas, movilidad reducida o el grado del 65 por ciento.

Interpretación: el art. 60.2 exige que el ascendiente o descendiente «genere derecho a la aplicación del
mínimo a que se refieren los artículos 58 y 59»; el que ha fallecido en el período lo genera por la norma
4.ª del art. 61, de modo que también aporta el mínimo por discapacidad aunque el fallecimiento reduzca su
mínimo por descendientes o ascendientes a los 2.400 o 1.150 euros.
Caso: un hijo con grado del 65 por ciento que fallece en el período aporta los 2.400 euros de la norma 4.ª
y, además, 9.000 euros más 3.000 de gastos de asistencia del art. 60.2; si el fallecido no computara aquí,
solo serían 2.400 euros.
Fuente: LIRPF art. 60.2, art. 61 norma 4.ª y art. 58.1, texto consolidado (BOE-A-2006-20764). -/
def minimoPorDiscapacidadDeDependientes (ds : List Descendiente) (as : List Ascendiente) : Centimos :=
  ((ds.filter (·.generaDerecho)).map (fun d => minimoPorDiscapacidadDeUnDependiente d.discapacidad)).sum +
    ((as.filter (·.generaDerecho)).map (fun a => minimoPorDiscapacidadDeUnDependiente a.discapacidad)).sum

/-- [LIRPF 60] El mínimo por discapacidad es la suma del mínimo por discapacidad del contribuyente y del de
sus ascendientes y descendientes. -/
def minimoPorDiscapacidad (contribuyente : Discapacidad) (ds : List Descendiente)
    (as : List Ascendiente) : Centimos :=
  minimoPorDiscapacidadDelContribuyente contribuyente + minimoPorDiscapacidadDeDependientes ds as

example : importeDiscapacidad {} = 0 := by decide
example : importeDiscapacidad { grado := .grado33 } = euros 3000 := by decide
example : importeDiscapacidad { grado := .grado33MovilidadOAsistencia } = euros 6000 := by decide
example : importeDiscapacidad { grado := .grado65OMas } = euros 12000 := by decide
example : importeDiscapacidad { grado := .grado33, ayudaDeTercerasPersonas := true } = euros 6000 := by
  decide
example : importeDiscapacidad { grado := .grado33, movilidadReducida := true } = euros 6000 := by decide
example : importeDiscapacidad { grado := .grado33, incapacidadDeclaradaJudicialmente := true } =
    euros 12000 := by decide
example : importeDiscapacidad { grado := .grado33, curatelaRepresentativa := true } = euros 12000 := by
  decide
example : importeDiscapacidad { grado := .grado33, curatelaMeramenteAsistencial := true } =
    euros 3000 := by decide
example : importeDiscapacidad { pensionIncapacidadPermanente := true } = euros 3000 := by decide
example : importeDiscapacidad { pensionClasesPasivas := true } = euros 3000 := by decide
example : minimoPorDiscapacidadDeDependientes [] [] = 0 := by decide
example : minimoPorDiscapacidadDeDependientes [{ edad := 10, discapacidad := { grado := .grado33 } }] [] =
    euros 3000 := by decide
example : minimoPorDiscapacidadDeDependientes [{ edad := 10, convive := false, discapacidad := { grado := .grado33 } }] [] =
    0 := by decide
example : minimoPorDiscapacidadDeDependientes [] [{ edad := 70, discapacidad := { grado := .grado65OMas } }] =
    euros 12000 := by decide
example :
    minimoPorDiscapacidadDeDependientes
        [{ edad := 10, fallecioEnElPeriodo := true, discapacidad := { grado := .grado65OMas } }] [] =
      euros 12000 := by
  decide
example : minimoPorDiscapacidad { grado := .grado33 } [] [] = euros 3000 := by decide

/-- [LIRPF 60] Los arts. 60.1 y 60.2 dan la misma cuantía al contribuyente y a los ascendientes y
descendientes con discapacidad: 3.000, 9.000 y 3.000 euros de gastos de asistencia. -/
theorem elContribuyenteYLosDependientesCobranLoMismo (d : Discapacidad) :
    minimoPorDiscapacidadDelContribuyente d = minimoPorDiscapacidadDeUnDependiente d :=
  rfl

/-- [LIRPF 60.1] Con grado del 33 por ciento y sin ayuda ni movilidad reducida el mínimo es de 3.000 euros. -/
theorem elGradoDelTreintaYTresAportaTresMil :
    importeDiscapacidad { grado := .grado33 } = euros 3000 := by
  decide

/-- [LIRPF 60.1] Con grado del 65 por ciento el mínimo es de 9.000 euros más los 3.000 de gastos de
asistencia que el propio grado lleva consigo. -/
theorem elGradoDelSesentaYCincoAportaDoceMil :
    importeDiscapacidad { grado := .grado65OMas } = euros 9000 + importeGastosDeAsistencia := by
  decide

/-- [LIRPF 60.1] La ayuda de terceras personas suma 3.000 euros sobre el importe básico del grado. -/
theorem laAyudaDeTercerasPersonasSumaTresMil (d : Discapacidad) (h : d.esPersonaConDiscapacidad = true)
    (ha : d.ayudaDeTercerasPersonas = true) :
    importeDiscapacidad d = importeBasicoDiscapacidad d + importeGastosDeAsistencia := by
  unfold importeDiscapacidad Discapacidad.gastosDeAsistencia Discapacidad.necesitaAyudaOMovilidad
  rw [h, ha]
  rfl

/-- [LIRPF 60.1] Sin discapacidad acreditada no hay mínimo por discapacidad, por muchas marcas de ayuda que
se añadan. -/
theorem sinDiscapacidadNoHayMinimo (d : Discapacidad) (h : d.esPersonaConDiscapacidad = false) :
    importeDiscapacidad d = 0 := by
  unfold importeDiscapacidad
  rw [h]
  rfl

/-- [LIRPF 60.2] El mínimo por discapacidad de un descendiente exige que genere derecho a los mínimos de
los arts. 58 y 59: el que no convive ni depende del contribuyente no aporta nada. -/
theorem elDescendienteSinDerechoNoAportaDiscapacidad (d : Descendiente) (h : d.generaDerecho = false) :
    minimoPorDiscapacidadDeDependientes [d] [] = 0 := by
  unfold minimoPorDiscapacidadDeDependientes
  simp [h]

/-- [LIRPF 60.3] El grado del 65 por ciento aporta más que el del 33. -/
theorem elGradoAltoAportaMas :
    importeDiscapacidad { grado := .grado33 } < importeDiscapacidad { grado := .grado65OMas } := by
  decide

/-- [LIRPF 60.3] La curatela representativa de la Ley 8/2021 se asimila a la incapacidad declarada
judicialmente: las dos marcas dan por sí solas el grado del 65 por ciento y, con él, 12.000 euros en lugar
de 3.000. La curatela meramente asistencial no produce ese efecto y se queda en la cuantía del grado
acreditado. -/
theorem laCuratelaRepresentativaSeAsimilaALaIncapacidadJudicial :
    importeDiscapacidad { grado := .grado33, curatelaRepresentativa := true } =
        importeDiscapacidad { grado := .grado33, incapacidadDeclaradaJudicialmente := true } ∧
      importeDiscapacidad { grado := .grado33, curatelaMeramenteAsistencial := true } =
        importeDiscapacidad { grado := .grado33 } := by
  decide

/-! ## Normas comunes del art. 61 -/

/-- [LIRPF 61] Norma 1.ª: umbral de rentas anuales, excluidas las exentas, que decide el grado de
parentesco al que corresponde el mínimo. -/
def umbralDeRentasDelGrado : Centimos :=
  euros 8000

/-- [LIRPF 61] Norma 1.ª: contribuyente que puede aplicar el mismo mínimo por descendientes, ascendientes o
discapacidad respecto de un mismo ascendiente o descendiente. -/
structure Concurrente where
  /-- Grado de parentesco con el ascendiente o descendiente: 1 es el grado más cercano. -/
  grado : Nat := 1
  /-- Rentas anuales del contribuyente, excluidas las exentas. -/
  rentasAnuales : Centimos := 0
  deriving Repr, DecidableEq

/-- El grado menor de dos, acumulado sobre una lista. -/
def menorGrado (g : Nat) (acc : Option Nat) : Option Nat :=
  match acc with
  | none => some g
  | some m => some (min g m)

/-- [LIRPF 61] Norma 1.ª: grados de parentesco que concurren. -/
def gradosDeLosConcurrentes (cs : List Concurrente) : List Nat :=
  (cs.map (·.grado)).eraseDups

/-- [LIRPF 61] Norma 1.ª: contribuyentes de un mismo grado de parentesco. -/
def concurrentesDelGrado (cs : List Concurrente) (g : Nat) : List Concurrente :=
  cs.filter (·.grado == g)

/-- [LIRPF 61] Norma 1.ª: ¿tienen los contribuyentes de este grado rentas anuales superiores a 8.000
euros? Con el criterio por defecto basta con que uno las supere; con la otra lectura han de superarlas
todos. -/
def elGradoSuperaElUmbral (cs : List Concurrente) (g : Nat) (c : Criterios := {}) : Bool :=
  let grupo := concurrentesDelGrado cs g
  if c.exigeTodasLasRentasAlGradoMasCercano then
    grupo.all (fun x => umbralDeRentasDelGrado < x.rentasAnuales)
  else grupo.any (fun x => umbralDeRentasDelGrado < x.rentasAnuales)

/-- [LIRPF 61] Norma 1.ª: grado de parentesco más cercano que concurre. -/
def gradoMasCercano (cs : List Concurrente) : Option Nat :=
  (gradosDeLosConcurrentes cs).foldr menorGrado none

/-- [LIRPF 61] Norma 1.ª: grado de parentesco más cercano cuyos contribuyentes superan el umbral de
rentas. -/
def gradoMasCercanoConRentas (cs : List Concurrente) (c : Criterios := {}) : Option Nat :=
  ((gradosDeLosConcurrentes cs).filter (fun g => elGradoSuperaElUmbral cs g c)).foldr menorGrado none

/-- [LIRPF 61] Norma 1.ª: grado de parentesco al que corresponde el mínimo. Es el más cercano cuyos
contribuyentes superan el umbral de rentas de 8.000 euros y, si no lo supera ninguno, el más cercano.

Interpretación: el art. 61 norma 1.ª solo prevé el desplazamiento «a los del siguiente grado» cuando los del
grado más cercano no superan los 8.000 euros. El modelo aplica esa regla grado a grado, de modo que el
mínimo pasa al siguiente y, si tampoco este los supera, al primero que sí los supere; solo cuando no los
supera ningún grado se queda en el más cercano, porque el texto no dice entonces a quién corresponde.
Caso: con 5.000 euros en el grado 1, 6.000 en el grado 2 y 20.000 en el grado 3, el modelo atribuye el
mínimo a los del grado 3; con 5.000, 6.000 y 7.000 lo deja en el grado 1.
Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764). -/
def gradoQueAplica (cs : List Concurrente) (c : Criterios := {}) : Option Nat :=
  match gradoMasCercanoConRentas cs c with
  | some g => some g
  | none => gradoMasCercano cs

/-- [LIRPF 61] Norma 1.ª: partes iguales en que se divide el mínimo entre los contribuyentes del grado de
parentesco que aplica. Devuelve tantas partes como concurrentes tiene ese grado, y la lista vacía si no hay
ninguno: los concurrentes de los demás grados no reciben nada. -/
def prorrateo (importe : Centimos) (cs : List Concurrente) (c : Criterios := {}) : List Centimos :=
  match gradoQueAplica cs c with
  | none => []
  | some g => List.replicate (concurrentesDelGrado cs g).length
      (importe / (concurrentesDelGrado cs g).length)

/-- Suma de una lista de importes iguales repetidos. -/
theorem sumaDeReplicate (n a : Nat) : (List.replicate n a).sum = n * a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.sum_cons, ih, Nat.succ_mul]
    omega

/-- [LIRPF 61] Norma 1.ª: el prorrateo nunca reparte más que el importe del mínimo; lo que sobra es el
céntimo que la división entera no puede partir. -/
theorem elProrrateoNoReparteDeMas (importe : Centimos) (cs : List Concurrente)
    (c : Criterios := {}) : (prorrateo importe cs c).sum ≤ importe := by
  unfold prorrateo
  split
  · exact Nat.zero_le _
  · rw [sumaDeReplicate, Nat.mul_comm]
    exact Nat.div_mul_le_self importe _

/-- [LIRPF 61] Norma 1.ª: el prorrateo da un importe por cada concurrente del grado que aplica. -/
theorem elProrrateoTieneUnImportePorConcurrente (importe : Centimos) (cs : List Concurrente)
    (c : Criterios := {}) :
    (prorrateo importe cs c).length =
      (match gradoQueAplica cs c with
        | none => 0
        | some g => (concurrentesDelGrado cs g).length) := by
  unfold prorrateo
  split <;> simp

/-- [LIRPF 61] Norma 1.ª: una vez fijado el grado que aplica, el reparto es por partes iguales entre sus
contribuyentes. -/
theorem elRepartoEsPorPartesIguales (importe : Centimos) (cs : List Concurrente) (c : Criterios)
    (g : Nat) (h : gradoQueAplica cs c = some g) :
    prorrateo importe cs c = List.replicate (concurrentesDelGrado cs g).length
      (importe / (concurrentesDelGrado cs g).length) := by
  unfold prorrateo
  rw [h]

/-- [LIRPF 61] Norma 1.ª: sin contribuyentes concurrentes no hay mínimo que prorratear. -/
theorem sinConcurrentesNoHayProrrateo (importe : Centimos) (c : Criterios := {}) :
    prorrateo importe [] c = [] := by
  unfold prorrateo gradoQueAplica gradoMasCercanoConRentas gradoMasCercano
    gradosDeLosConcurrentes
  simp

/-- [LIRPF 61] Norma 1.ª: si el grado que aplica tiene un solo contribuyente, el mínimo es suyo por entero. -/
theorem unSoloConcurrenteSeLoQuedaTodo (importe : Centimos) (cs : List Concurrente) (c : Criterios)
    (g : Nat) (h : gradoQueAplica cs c = some g) (hn : (concurrentesDelGrado cs g).length = 1) :
    (prorrateo importe cs c).sum = importe := by
  rw [elRepartoEsPorPartesIguales importe cs c g h, hn]
  simp

example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 20000 }] = [euros 2400] := by
  decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 20000 },
    { grado := 1, rentasAnuales := euros 20000 }] = [euros 1200, euros 1200] := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 20000 },
    { grado := 2, rentasAnuales := euros 20000 }] = [euros 2400] := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 2, rentasAnuales := euros 20000 }] = [euros 2400] := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 2, rentasAnuales := euros 6000 }] = [euros 2400] := by decide
example : prorrateo (euros 2400) [] = [] := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 20000 },
    { grado := 1, rentasAnuales := euros 20000 }] = [euros 1200, euros 1200] := by decide
example : prorrateo (euros 2401) [{ grado := 1, rentasAnuales := euros 20000 },
    { grado := 1, rentasAnuales := euros 20000 }, { grado := 1, rentasAnuales := euros 20000 }] =
    [80033, 80033, 80033] := by decide
example : (prorrateo (euros 2401) [{ grado := 1, rentasAnuales := euros 20000 },
    { grado := 1, rentasAnuales := euros 20000 }, { grado := 1, rentasAnuales := euros 20000 }]).sum =
    240099 := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 1, rentasAnuales := euros 20000 }, { grado := 2, rentasAnuales := euros 30000 }] =
    [euros 1200, euros 1200] := by decide
example : prorrateo (euros 2400) [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 1, rentasAnuales := euros 20000 }, { grado := 2, rentasAnuales := euros 30000 }]
    { exigeTodasLasRentasAlGradoMasCercano := true } = [euros 2400] := by decide
example : (prorrateo (euros 2400) [{ grado := 2, rentasAnuales := 0 },
    { grado := 2, rentasAnuales := 0 }]).sum = euros 2400 := by decide

/-- [LIRPF 61] Norma 1.ª: el grado más cercano se queda el mínimo porque supera el umbral de rentas. -/
theorem elGradoMasCercanoSeQuedaElMinimo :
    gradoQueAplica [{ grado := 1, rentasAnuales := euros 20000 },
      { grado := 2, rentasAnuales := euros 20000 }] = some 1 := by
  decide

/-- [LIRPF 61] Norma 1.ª: si los del grado más cercano no superan los 8.000 euros, el mínimo pasa a los del
grado siguiente. -/
theorem sinRentasPasaAlGradoSiguiente :
    gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
      { grado := 2, rentasAnuales := euros 20000 }] = some 2 := by
  decide

/-- [LIRPF 61] Norma 1.ª: si ningún grado supera los 8.000 euros, el mínimo se queda en el más cercano. -/
theorem sinRentasEnNingunGradoSeQuedaElMasCercano :
    gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
      { grado := 2, rentasAnuales := euros 6000 }] = some 1 := by
  decide

example : gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 2, rentasAnuales := euros 6000 }, { grado := 3, rentasAnuales := euros 20000 }] =
    some 3 := by decide
example : gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
    { grado := 2, rentasAnuales := euros 6000 }, { grado := 3, rentasAnuales := euros 7000 }] =
    some 1 := by decide

/-- [LIRPF 61] Norma 1.ª: el criterio sobre las rentas del grado más cercano cambia el grado que aplica y el
reparto. Con la lectura adoptada —basta con que uno supere el umbral— el mínimo se queda en el grado 1 y se
prorratea entre sus dos contribuyentes; con la otra, va al grado 2. -/
theorem elCriterioDecideElGradoYElReparto :
    gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
        { grado := 1, rentasAnuales := euros 20000 },
        { grado := 2, rentasAnuales := euros 30000 }] = some 1 ∧
      gradoQueAplica [{ grado := 1, rentasAnuales := euros 5000 },
        { grado := 1, rentasAnuales := euros 20000 },
        { grado := 2, rentasAnuales := euros 30000 }]
        { exigeTodasLasRentasAlGradoMasCercano := true } = some 2 := by
  decide

/-- [LIRPF 61] Norma 2.ª: umbral de rentas de la declaración del ascendiente o descendiente. -/
def umbralDeDeclaracion : Centimos :=
  euros 1800

/-- [LIRPF 61] Norma 2.ª: no procede la aplicación del mínimo por descendientes, ascendientes o
discapacidad cuando el ascendiente o descendiente que lo genera presenta declaración por este Impuesto con
rentas superiores a 1.800 euros. -/
def procedePorDeclaracion (presentaDeclaracion : Bool) (rentasDeclaracion : Centimos) : Bool :=
  !(presentaDeclaracion && umbralDeDeclaracion < rentasDeclaracion)

/-- [LIRPF 61] Norma 2.ª: la regla es la misma para ascendientes y descendientes. -/
theorem laNormaSegundaEsComun (d : Descendiente) (a : Ascendiente) :
    d.noDeclaraPorEncimaDe1800 = procedePorDeclaracion d.presentaDeclaracion d.rentasDeclaracion ∧
      a.noDeclaraPorEncimaDe1800 =
        procedePorDeclaracion a.presentaDeclaracion a.rentasDeclaracion := by
  unfold Descendiente.noDeclaraPorEncimaDe1800 Ascendiente.noDeclaraPorEncimaDe1800
    procedePorDeclaracion umbralDeDeclaracion
  constructor <;> rfl

example : procedePorDeclaracion true (euros 1800) = true := by decide
example : procedePorDeclaracion true (euros 1801) = false := by decide
example : procedePorDeclaracion false (euros 9000) = true := by decide

/-- [LIRPF 61] Norma 2.ª: presentar declaración con rentas de 1.800 euros justos no excluye el mínimo,
porque el precepto exige rentas superiores. -/
theorem milOchocientosJustosNoExcluyen :
    procedePorDeclaracion true (euros 1800) = true ∧
      procedePorDeclaracion true (euros 1801) = false := by
  decide

/-- [LIRPF 61] Norma 3.ª: fecha de devengo del impuesto, que es la que fija las circunstancias personales y
familiares: el 31 de diciembre de cada año (art. 12.2). -/
def fechaDeDevengo (anio : Nat) : Fecha :=
  ⟨anio, 12, 31⟩

/-- [LIRPF 61] Norma 3.ª: fecha de devengo del período impositivo, que es el 31 de diciembre salvo que el
contribuyente fallezca antes, en cuyo caso el impuesto se devenga en la fecha del fallecimiento (art. 13.2). -/
def fechaDeDevengoDelPeriodo (anio : Nat) (fallecimiento : Option Fecha := none) : Fecha :=
  fallecimiento.getD (fechaDeDevengo anio)

example : fechaDeDevengo 2026 = ⟨2026, 12, 31⟩ := by decide
example : fechaDeDevengoDelPeriodo 2026 = ⟨2026, 12, 31⟩ := by decide
example : fechaDeDevengoDelPeriodo 2026 (some ⟨2026, 6, 30⟩) = ⟨2026, 6, 30⟩ := by decide

/-- [LIRPF 61] Norma 3.ª: sin fallecimiento, las circunstancias se fijan el 31 de diciembre. -/
theorem lasCircunstanciasSeFijanElTreintaYUnoDeDiciembre :
    (fechaDeDevengoDelPeriodo 2026).mes = 12 ∧ (fechaDeDevengoDelPeriodo 2026).dia = 31 ∧
      Fecha.lt (fechaDeDevengoDelPeriodo 2026 (some ⟨2026, 6, 30⟩)) (fechaDeDevengo 2026) = true := by
  decide

/-- [LIRPF 61] Norma 4.ª: las cuantías del fallecimiento son las de los arts. 58.1 (2.400 euros) y 59.1
(1.150 euros). -/
theorem lasCuantiasDelFallecimiento :
    importePorFallecimiento .descendiente = euros 2400 ∧
      importePorFallecimiento .ascendiente = euros 1150 := by
  decide

/-! ## El mínimo que aplica cada contribuyente (art. 61 norma 1.ª) -/

/-- [LIRPF 61] Norma 1.ª: contribuyentes con los que este comparte cada uno de los mínimos. Cada lista ha de
contener a los contribuyentes que tienen derecho al mismo mínimo respecto de los mismos ascendientes o
descendientes, **incluido el propio declarante**, cada uno con su grado de parentesco y sus rentas anuales.
La lista vacía —el valor por defecto— declara que el mínimo no se comparte, de modo que el contribuyente lo
aplica íntegro, que es lo que la norma dispone cuando no hay «dos o más contribuyentes».

Interpretación: el art. 61 norma 1.ª solo reparte «cuando dos o más contribuyentes tengan derecho a la
aplicación del mínimo [...] respecto de los mismos ascendientes o descendientes», y cada mínimo se reparte
por separado (el de descendientes entre los que tienen derecho por el mismo descendiente, el de ascendientes
y el de discapacidad de dependientes con sus propios concurrentes), de modo que el modelo da una lista a cada
uno y deja vacías las que no se compartan.
Caso: dos hermanos sostienen el mínimo por ascendientes de su madre, que convive solo con uno de ellos: el
que convive con ella se queda los 1.150 euros enteros —lista vacía en `ascendientes`— aunque los dos
hermanos compartan, en cambio, el mínimo por descendientes de sus propios hijos.
Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764). -/
structure ConcurrentesDelMinimo where
  /-- Contribuyentes que concurren al mínimo por descendientes del art. 58 (art. 61 norma 1.ª). -/
  descendientes : List Concurrente := []
  /-- Contribuyentes que concurren al mínimo por ascendientes del art. 59 (art. 61 norma 1.ª). -/
  ascendientes : List Concurrente := []
  /-- Contribuyentes que concurren al mínimo por discapacidad de los ascendientes y descendientes del
  art. 60.2 (art. 61 norma 1.ª). El mínimo por discapacidad del propio contribuyente (art. 60.1) no se
  comparte. -/
  discapacidadDeDependientes : List Concurrente := []
  /-- Contribuyentes que concurren al mínimo del contribuyente del art. 57. Solo se usa con la lectura
  `Criterios.prorrateaTambienElMinimoDelContribuyente`, que no es la adoptada. -/
  contribuyente : List Concurrente := []
  deriving Repr, DecidableEq

/-- [LIRPF 61] Norma 1.ª: parte del mínimo que aplica el contribuyente cuando concurre con otros respecto de
los mismos ascendientes o descendientes. Con la lista vacía no hay «dos o más contribuyentes» que compartan
el mínimo y el importe es íntegro; con una lista no vacía se toma una de las partes iguales que reparte
`prorrateo`, que ya elige el grado de parentesco que aplica la norma y trunca el céntimo impar.

Interpretación: como `prorrateo` da partes iguales, cualquiera de ellas vale para el declarante, y la lista
ha de contenerlo con el grado de parentesco que aplica; si no lo contiene, la parte devuelta es la de otro
concurrente y el modelo no puede detectarlo.
Caso: dos cónyuges con un hijo comparten el mínimo por descendientes de 2.400 euros: con
`[{ grado := 1, rentasAnuales := euros 20000 }, { grado := 1, rentasAnuales := euros 20000 }]` cada uno
aplica 1.200 euros; con la lista vacía, 2.400.
Fuente: LIRPF art. 61 norma 1.ª, texto consolidado (BOE-A-2006-20764), y AEAT, Manual práctico de Renta
2024, capítulo 14, «Ejemplo 1», que reparte el mínimo por descendientes al 50 por ciento entre los dos
cónyuges:
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
def parteDelMinimo (importe : Centimos) (cs : List Concurrente) (c : Criterios := {}) : Centimos :=
  match cs with
  | [] => importe
  | _ => (prorrateo importe cs c).headD 0

/-- [LIRPF 61] Norma 1.ª: la cabeza de una lista de importes no supera su suma, de modo que el reparto que
`prorrateo` hace por partes iguales nunca da a uno más que el total. -/
theorem laCabezaNoSuperaLaSuma (l : List Centimos) : l.headD 0 ≤ l.sum := by
  cases l with
  | nil => simp
  | cons x xs => simp only [List.headD_cons, List.sum_cons, Centimos]; omega

/-- [LIRPF 61] Norma 1.ª: la cabeza de una lista de importes iguales repetidos es el importe, salvo que la
lista esté vacía. -/
theorem laCabezaDeRepetidos (n a d : Nat) :
    (List.replicate n a).headD d = (if n = 0 then d else a) := by
  cases n with
  | zero => rfl
  | succ n => rfl

/-- [LIRPF 61] Norma 1.ª: sin concurrentes no hay nada que prorratear y el mínimo es íntegro. -/
theorem parteDelMinimo_sinConcurrentes (importe : Centimos) (c : Criterios) :
    parteDelMinimo importe [] c = importe :=
  rfl

/-- [LIRPF 61] Norma 1.ª: con concurrentes declarados, la parte que aplica el contribuyente es una de las
del prorrateo. -/
theorem parteDelMinimo_de_cons (importe : Centimos) (q : Concurrente) (qs : List Concurrente)
    (c : Criterios) :
    parteDelMinimo importe (q :: qs) c = (prorrateo importe (q :: qs) c).headD 0 :=
  rfl

/-- [LIRPF 61] Norma 1.ª: la parte que aplica un contribuyente nunca supera el importe íntegro del mínimo;
lo que falta es lo que se llevan los demás concurrentes o el céntimo que la división entera no reparte. -/
theorem parteDelMinimo_noSupera (importe : Centimos) (cs : List Concurrente) (c : Criterios) :
    parteDelMinimo importe cs c ≤ importe := by
  cases cs with
  | nil => exact Nat.le_refl importe
  | cons x xs =>
    exact Nat.le_trans (laCabezaNoSuperaLaSuma _)
      (elProrrateoNoReparteDeMas importe (x :: xs) c)

/-- [LIRPF 61] Norma 1.ª: el reparto es por partes iguales entre los concurrentes del grado que aplica, de
modo que lo que se aplica cada uno, multiplicado por el número de ellos, no excede del mínimo. -/
theorem laPartePorLosConcurrentesNoExcede (importe : Centimos) (cs : List Concurrente)
    (c : Criterios) (g : Nat) (h : gradoQueAplica cs c = some g) :
    parteDelMinimo importe cs c * (concurrentesDelGrado cs g).length ≤ importe := by
  cases cs with
  | nil =>
    unfold parteDelMinimo concurrentesDelGrado
    simp
  | cons x xs =>
    rw [parteDelMinimo_de_cons, elRepartoEsPorPartesIguales importe (x :: xs) c g h, laCabezaDeRepetidos]
    cases hlen : (concurrentesDelGrado (x :: xs) g).length with
    | zero => simp
    | succ k =>
      simp only [Nat.succ_ne_zero, ite_false]
      exact Nat.div_mul_le_self importe (k + 1)

example : parteDelMinimo (euros 2400) [] = euros 2400 := by decide
example : parteDelMinimo (euros 2400) [{}] = euros 2400 := by decide
example : parteDelMinimo (euros 2400) [{}, {}] = euros 1200 := by decide
example : parteDelMinimo (euros 9100) [{}, {}] = euros 4550 := by decide
example : parteDelMinimo (euros 2401) [{}, {}, {}] = 80033 := by decide
example : parteDelMinimo (euros 2400) [{ grado := 1 }, { grado := 2 }] = euros 2400 := by decide

/-- [LIRPF 61] Norma 1.ª: con un solo concurrente, el grado de parentesco que aplica es el suyo. -/
theorem gradoQueAplica_de_un_concurrente (q : Concurrente) (c : Criterios) :
    gradoQueAplica [q] c = some q.grado := by
  have hgrados : gradosDeLosConcurrentes [q] = [q.grado] := by
    unfold gradosDeLosConcurrentes
    simp only [List.map_cons, List.map_nil]
    rw [List.eraseDups_cons]
    simp
  unfold gradoQueAplica gradoMasCercanoConRentas gradoMasCercano
  rw [hgrados]
  by_cases hp : elGradoSuperaElUmbral [q] q.grado c <;>
    simp [hp, menorGrado, List.foldr_cons, List.foldr_nil]

/-- [LIRPF 61] Norma 1.ª: con un solo concurrente el mínimo no cambia: es suyo por entero, igual que sin
concurrentes declarados. -/
theorem unSoloConcurrenteNoCambiaNada (importe : Centimos) (q : Concurrente) (c : Criterios) :
    parteDelMinimo importe [q] c = importe := by
  unfold parteDelMinimo
  rw [elRepartoEsPorPartesIguales importe [q] c q.grado (gradoQueAplica_de_un_concurrente q c)]
  simp [concurrentesDelGrado]

/-- [LIRPF 61] Norma 1.ª: dos concurrentes con el mismo grado de parentesco se reparten el mínimo por
mitades. -/
theorem dosConcurrentesSeRepartenPorMitades (importe : Centimos) (c : Criterios) :
    parteDelMinimo importe [({} : Concurrente), {}] c = importe / 2 := by
  have hgrados : gradosDeLosConcurrentes [({} : Concurrente), {}] = [1] := by
    unfold gradosDeLosConcurrentes
    simp only [List.map_cons, List.map_nil]
    rw [List.eraseDups_cons]
    simp
  have hg : gradoQueAplica [({} : Concurrente), {}] c = some 1 := by
    unfold gradoQueAplica gradoMasCercanoConRentas gradoMasCercano
    rw [hgrados]
    cases h : c.exigeTodasLasRentasAlGradoMasCercano <;>
      simp [h, menorGrado, elGradoSuperaElUmbral, concurrentesDelGrado, umbralDeRentasDelGrado]
  unfold parteDelMinimo
  rw [elRepartoEsPorPartesIguales importe [({} : Concurrente), {}] c 1 hg]
  simp [concurrentesDelGrado]

/-! ## Composición del mínimo personal y familiar (art. 56.3) -/

/-- [LIRPF 56.1] [LIRPF 56.3] Circunstancias personales y familiares del contribuyente a la fecha de
devengo: su edad y su discapacidad, sus descendientes y ascendientes, los contribuyentes con los que comparte
el mínimo (art. 61 norma 1.ª) y el ajuste autonómico del mínimo. -/
structure Circunstancias where
  /-- Edad del contribuyente a la fecha de devengo (arts. 57.2 y 61 norma 3.ª). -/
  edadDelContribuyente : Nat := 30
  /-- Discapacidad acreditada por el contribuyente (art. 60.1 y 60.3). -/
  discapacidadDelContribuyente : Discapacidad := {}
  /-- Descendientes que pueden generar el mínimo del art. 58. -/
  descendientes : List Descendiente := []
  /-- Ascendientes que pueden generar el mínimo del art. 59. -/
  ascendientes : List Ascendiente := []
  /-- Ajuste del mínimo aprobado por la comunidad autónoma para el cálculo del gravamen autonómico
  (art. 56.3): positivo si lo incrementa y negativo si lo disminuye. -/
  ajusteAutonomico : Saldo := 0
  /-- [LIRPF 61] Contribuyentes con los que este comparte cada mínimo, por separado para el de
  descendientes, el de ascendientes, el de discapacidad de sus ascendientes y descendientes y —solo con la
  lectura que lo permite— el del contribuyente. Sin concurrentes declarados, que es el valor por defecto, no
  hay prorrateo y el mínimo personal y familiar es la suma íntegra de los cuatro mínimos. -/
  concurrentes : ConcurrentesDelMinimo := {}
  deriving Repr, DecidableEq

/-- [LIRPF 57.1] [LIRPF 57.2] Mínimo del contribuyente de estas circunstancias. -/
def Circunstancias.minimoContribuyente (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  minimoDelContribuyente x.edadDelContribuyente c

/-- [LIRPF 57] [LIRPF 61] Mínimo del contribuyente que se aplica: íntegro, porque el art. 57 lo refiere a cada
contribuyente y la norma 1.ª del art. 61 solo prorratea los mínimos por descendientes, ascendientes y
discapacidad. Solo con la lectura `Criterios.prorrateaTambienElMinimoDelContribuyente` se reparte con los
concurrentes declarados en `Circunstancias.concurrentes.contribuyente`. -/
def Circunstancias.minimoContribuyenteAplicable (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  if c.prorrateaTambienElMinimoDelContribuyente then
    parteDelMinimo (x.minimoContribuyente c) x.concurrentes.contribuyente c
  else x.minimoContribuyente c

/-- [LIRPF 58.1] [LIRPF 58.2] [LIRPF 61] Mínimo por descendientes de estas circunstancias, prorrateado con
los contribuyentes que concurran al mismo mínimo por los mismos descendientes. -/
def Circunstancias.minimoDescendientes (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  parteDelMinimo (minimoPorDescendientes x.descendientes c) x.concurrentes.descendientes c

/-- [LIRPF 59.1] [LIRPF 59.2] [LIRPF 61] Mínimo por ascendientes de estas circunstancias, prorrateado con
los contribuyentes que concurran al mismo mínimo por los mismos ascendientes. -/
def Circunstancias.minimoAscendientes (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  parteDelMinimo (minimoPorAscendientes x.ascendientes) x.concurrentes.ascendientes c

/-- [LIRPF 60.1] Mínimo por discapacidad del propio contribuyente: no se prorratea, porque el art. 60.1 lo
refiere a él y la norma 1.ª del art. 61 solo alcanza a los mínimos por descendientes, ascendientes y
discapacidad de ascendientes y descendientes. -/
def Circunstancias.minimoDiscapacidadDelContribuyente (x : Circunstancias) : Centimos :=
  minimoPorDiscapacidadDelContribuyente x.discapacidadDelContribuyente

/-- [LIRPF 60.2] Mínimo por discapacidad de los ascendientes y descendientes de estas circunstancias, sin
prorratear: el reparto lo hace `Circunstancias.minimoDiscapacidad`. -/
def Circunstancias.minimoDiscapacidadDeDependientes (x : Circunstancias) : Centimos :=
  minimoPorDiscapacidadDeDependientes x.descendientes x.ascendientes

/-- [LIRPF 60] [LIRPF 61] Mínimo por discapacidad de estas circunstancias: el del contribuyente, íntegro, más
el de sus ascendientes y descendientes, prorrateado con los contribuyentes que concurran a él. -/
def Circunstancias.minimoDiscapacidad (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  x.minimoDiscapacidadDelContribuyente +
    parteDelMinimo x.minimoDiscapacidadDeDependientes x.concurrentes.discapacidadDeDependientes c

/-- [LIRPF 56.1] [LIRPF 56.3] [LIRPF 61] Mínimo personal y familiar: el resultado de sumar el mínimo del
contribuyente y los mínimos por descendientes, ascendientes y discapacidad a que se refieren los arts. 57, 58,
59 y 60, cada uno con el prorrateo que manda la norma 1.ª del art. 61 cuando concurran otros contribuyentes. -/
def minimoPersonalYFamiliar (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  x.minimoContribuyenteAplicable c + x.minimoDescendientes c + x.minimoAscendientes c +
    x.minimoDiscapacidad c

/-- [LIRPF 56.1] [LIRPF 56.3] Mínimo personal y familiar sin prorratear: la suma íntegra de los cuatro
mínimos, que es la que se aplicaría un contribuyente al que no concurre nadie. Es el término de comparación
que acredita que el prorrateo nunca da más de lo que corresponde. -/
def minimoPersonalYFamiliarSinProrrateo (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  x.minimoContribuyente c + minimoPorDescendientes x.descendientes c + minimoPorAscendientes x.ascendientes +
    minimoPorDiscapacidad x.discapacidadDelContribuyente x.descendientes x.ascendientes

/-- [LIRPF 56.3] Mínimo personal y familiar a efectos del cálculo del gravamen autonómico: el del art. 56.3
incrementado o disminuido en los importes que haya aprobado la comunidad autónoma, sin que pueda resultar
negativo. -/
def minimoPersonalYFamiliarAutonomico (x : Circunstancias) (c : Criterios := {}) : Centimos :=
  ((minimoPersonalYFamiliar x c : Saldo) + x.ajusteAutonomico).toNat

example : minimoPersonalYFamiliar {} = euros 5550 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 68 } = euros 6700 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 64 } = euros 5550 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 65 } = euros 6700 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 65 } { incrementoDesdeEdadCumplida := false } =
    euros 5550 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 76 } = euros 8100 := by decide
example : minimoPersonalYFamiliar { descendientes := [{ edad := 2 }] } = euros 5550 + euros 5200 := by
  decide
example : minimoPersonalYFamiliar { ascendientes := [{ edad := 68 }] } = euros 5550 + euros 1150 := by
  decide
example : minimoPersonalYFamiliar { discapacidadDelContribuyente := { grado := .grado33 } } =
    euros 5550 + euros 3000 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 40, descendientes := [{ edad := 2 }], ascendientes := [{ edad := 68 }] } = euros 11900 := by decide
example : minimoPersonalYFamiliar { edadDelContribuyente := 76, discapacidadDelContribuyente := { grado := .grado33, ayudaDeTercerasPersonas := true }, descendientes := [{ edad := 10 }, { edad := 8 }, { edad := 40, discapacidad := { grado := .grado33 } }], ascendientes := [{ edad := 78 }] } = euros 28750 := by decide
example : minimoPersonalYFamiliarAutonomico { ajusteAutonomico := 20000 } = euros 5750 := by decide
example : minimoPersonalYFamiliarAutonomico {} = minimoPersonalYFamiliar {} := by decide
example : minimoPersonalYFamiliarAutonomico { ajusteAutonomico := -20000 } = euros 5350 := by decide
example : minimoPersonalYFamiliarAutonomico { ajusteAutonomico := -900000 } = 0 := by decide

/-! ### El prorrateo de la norma 1.ª del art. 61: el «Ejemplo 1» del Manual de la AEAT -/

/-- Los tres hijos del «Ejemplo 1» del Manual práctico de Renta 2024: el mayor, de 27 años, con un grado de
discapacidad acreditado del 33 por 100, el segundo de 22 años y el tercero de 19. Ninguno tiene rentas
superiores a 8.000 euros ni presenta declaración por el impuesto.

Fuente: AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1» (matrimonio con hijos comunes)
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
def hijosDelEjemploDeLaAeat : List Descendiente :=
  [{ edad := 27, discapacidad := { grado := .grado33 } }, { edad := 22 }, { edad := 19 }]

/-- [LIRPF 61] Los dos cónyuges del «Ejemplo 1», que concurren en el grado 1 y entre los que se reparte el
mínimo al 50 por ciento. El ejemplo no publica sus rentas y el reparto es el mismo con cualquier importe,
porque el art. 61 norma 1.ª solo mira las rentas para elegir entre grados de parentesco distintos. -/
def losDosConyuges : List Concurrente := [{}, {}]

/-- [LIRPF 61] Los concurrentes del «Ejemplo 1»: los dos cónyuges concurren tanto al mínimo por descendientes
como al mínimo por discapacidad del hijo mayor. -/
def concurrentesDelEjemploDeLaAeat : ConcurrentesDelMinimo :=
  { descendientes := losDosConyuges, discapacidadDeDependientes := losDosConyuges }

/-- [LIRPF 61] Los mismos concurrentes con la lectura que prorratea también el mínimo del contribuyente. -/
def concurrentesDelEjemploDeLaAeatConElContribuyente : ConcurrentesDelMinimo :=
  { descendientes := losDosConyuges, discapacidadDeDependientes := losDosConyuges,
    contribuyente := losDosConyuges }

/-- [LIRPF 58.1] El «Ejemplo 1» en tributación conjunta: el mínimo por descendientes es 2.400 + 2.700 + 4.000 =
9.100 euros. -/
example : minimoPorDescendientes hijosDelEjemploDeLaAeat = euros 9100 := by decide

/-- [LIRPF 60.2] El «Ejemplo 1»: el mínimo por la discapacidad del hijo mayor es de 3.000 euros. -/
example : minimoPorDiscapacidadDeDependientes hijosDelEjemploDeLaAeat [] = euros 3000 := by decide

/-- [LIRPF 56.3] El «Ejemplo 1» en tributación conjunta: 5.550 + 9.100 + 3.000 = 17.650 euros. -/
example :
    minimoPersonalYFamiliar { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat } =
      euros 17650 := by
  decide

/-- [LIRPF 61] El «Ejemplo 1» en tributación individual: el mínimo por descendientes se prorratea entre los dos
cónyuges y queda en 1.200 + 1.350 + 2.000 = 4.550 euros. -/
example :
    Circunstancias.minimoDescendientes
        { descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := ({ descendientes := losDosConyuges } : ConcurrentesDelMinimo) } =
      euros 4550 := by
  decide

/-- [LIRPF 61] El «Ejemplo 1»: el mínimo por discapacidad del hijo mayor se reparte igual entre los dos
cónyuges, el 50 por ciento de 3.000 = 1.500 euros para cada uno. -/
example :
    Circunstancias.minimoDiscapacidad
        { descendientes := hijosDelEjemploDeLaAeat,
          concurrentes :=
            ({ discapacidadDeDependientes := losDosConyuges } : ConcurrentesDelMinimo) } =
      euros 1500 := by
  decide

/-- [LIRPF 56.3] [LIRPF 61] El «Ejemplo 1» en tributación individual de cada cónyuge: 5.550 + 4.550 + 1.500 =
11.600 euros, el total que publica el Manual. -/
example :
    minimoPersonalYFamiliar
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := concurrentesDelEjemploDeLaAeat } = euros 11600 := by
  decide

/-- [LIRPF 61] El mínimo que aplica cada cónyuge del «Ejemplo 1» en el gravamen autonómico coincide con el
estatal: el Principado de Asturias no ha ejercido competencias normativas sobre las cuantías del mínimo, de
modo que el cónyuge aplica los mismos 11.600 euros.
Fuente: AEAT, Manual práctico de Renta 2024, capítulo 14, «Ejemplo 1», nota previa a la solución
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-1.html -/
example :
    minimoPersonalYFamiliarAutonomico
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := concurrentesDelEjemploDeLaAeat } = euros 11600 := by
  decide

/-- [LIRPF 61] Regresión: un solo concurrente no cambia nada, porque el mínimo es suyo por entero; el ejemplo
en tributación conjunta sigue dando 17.650 euros. -/
example :
    minimoPersonalYFamiliar
        { descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := ({ descendientes := [{}] } : ConcurrentesDelMinimo) } =
      euros 17650 := by
  decide

/-- [LIRPF 61] Regresión: sin concurrentes declarados —el valor por defecto— el mínimo personal y familiar es
la suma íntegra de los cuatro mínimos. -/
example : minimoPersonalYFamiliar { descendientes := [{ edad := 10 }] } =
    minimoPersonalYFamiliarSinProrrateo { descendientes := [{ edad := 10 }] } := by
  decide

/-- [LIRPF 61] Norma 1.ª: el reparto sí cambia el resultado —4.550 euros en vez de 9.100— cuando concurren los
dos cónyuges. -/
example :
    Circunstancias.minimoDescendientes
        { descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := ({ descendientes := losDosConyuges } : ConcurrentesDelMinimo) } ≠
      Circunstancias.minimoDescendientes { descendientes := hijosDelEjemploDeLaAeat } := by
  decide

/-- [LIRPF 61] Norma 1.ª: el mínimo prorrateado nunca supera el mínimo sin prorratear. Quien comparte el
mínimo con otro contribuyente no puede aplicarse más de lo que le corresponde, con ninguna de las dos
lecturas del criterio. -/
theorem elMinimoProrrateadoNoSuperaElMinimoSinProrratear (x : Circunstancias) (c : Criterios) :
    minimoPersonalYFamiliar x c ≤ minimoPersonalYFamiliarSinProrrateo x c := by
  unfold minimoPersonalYFamiliar minimoPersonalYFamiliarSinProrrateo
    Circunstancias.minimoContribuyenteAplicable Circunstancias.minimoDescendientes
    Circunstancias.minimoAscendientes Circunstancias.minimoDiscapacidad
    Circunstancias.minimoDiscapacidadDeDependientes Circunstancias.minimoDiscapacidadDelContribuyente
    minimoPorDiscapacidad
  have h1 : (if c.prorrateaTambienElMinimoDelContribuyente then
      parteDelMinimo (x.minimoContribuyente c) x.concurrentes.contribuyente c
      else x.minimoContribuyente c) ≤ x.minimoContribuyente c := by
    split
    · exact parteDelMinimo_noSupera _ _ _
    · exact Nat.le_refl _
  have h2 : parteDelMinimo (minimoPorDescendientes x.descendientes c) x.concurrentes.descendientes c ≤
      minimoPorDescendientes x.descendientes c := parteDelMinimo_noSupera _ _ _
  have h3 : parteDelMinimo (minimoPorAscendientes x.ascendientes) x.concurrentes.ascendientes c ≤
      minimoPorAscendientes x.ascendientes := parteDelMinimo_noSupera _ _ _
  have h4 : parteDelMinimo
        (minimoPorDiscapacidadDeDependientes x.descendientes x.ascendientes)
        x.concurrentes.discapacidadDeDependientes c ≤
      minimoPorDiscapacidadDeDependientes x.descendientes x.ascendientes := parteDelMinimo_noSupera _ _ _
  simp only [Centimos] at *
  omega

/-- [LIRPF 61] Norma 1.ª: sin concurrentes declarados no hay prorrateo y el mínimo personal y familiar es la
suma íntegra de los cuatro mínimos, que es el comportamiento por defecto de `Circunstancias`. -/
theorem sinConcurrentesElMinimoNoCambia (x : Circunstancias) (c : Criterios)
    (h : x.concurrentes = {}) :
    minimoPersonalYFamiliar x c = minimoPersonalYFamiliarSinProrrateo x c := by
  unfold minimoPersonalYFamiliar minimoPersonalYFamiliarSinProrrateo
    Circunstancias.minimoContribuyenteAplicable Circunstancias.minimoDescendientes
    Circunstancias.minimoAscendientes Circunstancias.minimoDiscapacidad
    Circunstancias.minimoDiscapacidadDeDependientes Circunstancias.minimoDiscapacidadDelContribuyente
    minimoPorDiscapacidad
  rw [h]
  simp [parteDelMinimo]

/-- [LIRPF 61] Norma 1.ª: el prorrateo se nota en las cifras del «Ejemplo 1» del Manual de la AEAT: la misma
familia tiene un mínimo personal y familiar de 17.650 euros en tributación conjunta y de 11.600 en la
individual de cada cónyuge. -/
theorem elProrrateoDecideElMinimoDelEjemploDeLaAeat :
    minimoPersonalYFamiliar
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat } = euros 17650 ∧
      minimoPersonalYFamiliar
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := concurrentesDelEjemploDeLaAeat } = euros 11600 := by
  decide

/-- [LIRPF 61] La lectura del criterio `prorrateaTambienElMinimoDelContribuyente` cambia el resultado: si el
prorrateo alcanzara al mínimo del art. 57, el cónyuge del «Ejemplo 1» aplicaría 8.825 euros y no los 11.600
que publica el Manual. -/
theorem elCriterioDelMinimoDelContribuyenteCambiaElEjemplo :
    minimoPersonalYFamiliar
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := concurrentesDelEjemploDeLaAeat } = euros 11600 ∧
      minimoPersonalYFamiliar
        { edadDelContribuyente := 57, descendientes := hijosDelEjemploDeLaAeat,
          concurrentes := concurrentesDelEjemploDeLaAeatConElContribuyente }
        { prorrateaTambienElMinimoDelContribuyente := true } = euros 8825 := by
  decide

/-- [LIRPF 58.1] Sin descendientes que generen derecho no hay mínimo por descendientes. -/
theorem minimoPorDescendientes_sinDescendientes (c : Criterios) :
    minimoPorDescendientes [] c = 0 := by
  cases h : c.elFallecidoConservaSuOrden <;>
    simp [minimoPorDescendientes, h, descendientesComputables, descendientesVivos,
      descendientesFallecidos, incrementosArt582, sumaPorOrdenDescendientes,
      sumaPorOrdenConElPuestoDelFallecido]

/-- [LIRPF 59.1] Sin ascendientes que generen derecho no hay mínimo por ascendientes. -/
theorem minimoPorAscendientes_sinAscendientes : minimoPorAscendientes [] = 0 := by
  unfold minimoPorAscendientes
  simp

/-- [LIRPF 60.2] Sin ascendientes ni descendientes con discapacidad no hay mínimo por discapacidad de
dependientes. -/
theorem minimoPorDiscapacidadDeDependientes_sinDependientes :
    minimoPorDiscapacidadDeDependientes [] [] = 0 := by
  unfold minimoPorDiscapacidadDeDependientes
  simp

/-- [LIRPF 57.2] Por debajo de los 65 años el mínimo del contribuyente es el general del art. 57.1 con
cualquiera de las dos lecturas de la edad del criterio `incrementoDesdeEdadCumplida`. -/
theorem minimoDelContribuyente_menorDe65 (edad : Nat) (c : Criterios) (h : edad < 65) :
    minimoDelContribuyente edad c = euros 5550 := by
  unfold minimoDelContribuyente incrementoPorEdad incrementoPorEdadCon edadDelIncrementoCon
  cases c.incrementoDesdeEdadCumplida <;> simp <;> split <;> split <;> first | omega | decide

/-- [LIRPF 56.3] Sin descendientes, sin ascendientes, sin discapacidad, con menos de 65 años y sin
concurrentes, el mínimo personal y familiar es el del contribuyente: 5.550 euros. -/
theorem sinCargasElMinimoEsElDelContribuyente (x : Circunstancias) (c : Criterios)
    (hd : x.descendientes = []) (ha : x.ascendientes = [])
    (hdis : x.discapacidadDelContribuyente = {}) (hedad : x.edadDelContribuyente < 65)
    (hcon : x.concurrentes = {}) : minimoPersonalYFamiliar x c = euros 5550 := by
  rw [sinConcurrentesElMinimoNoCambia x c hcon]
  unfold minimoPersonalYFamiliarSinProrrateo Circunstancias.minimoContribuyente minimoPorDiscapacidad
  rw [hd, ha, hdis, minimoDelContribuyente_menorDe65 x.edadDelContribuyente c hedad,
    minimoPorDescendientes_sinDescendientes, minimoPorAscendientes_sinAscendientes,
    minimoPorDiscapacidadDeDependientes_sinDependientes]
  decide
/-- Ejemplo 3 del Manual práctico de Renta 2025 de la AEAT: matrimonio en declaración conjunta con el que
conviven un nieto y el padre de uno de los cónyuges. El marido tiene 67 años y un grado de discapacidad del
33 por ciento; la mujer, 65 años. Conviven tres hijos —de 28 años con un grado del 65 por ciento, de 23 y de
20— y un nieto de un año, ninguno con rentas superiores a 8.000 euros ni con declaración. Convive también el
padre del marido, de 95 años, con un grado del 65 por ciento, 7.500 euros de pensión y sin declaración. El
mínimo personal y familiar del art. 56.3 suma el mínimo del contribuyente con el incremento por edad de cada
cónyuge (5.550 + 1.150 + 1.150 = 7.850), el mínimo por descendientes (2.400 + 2.700 + 4.000 + 4.500 + 2.800
= 16.400), el de ascendientes (1.150 + 1.400 = 2.550) y el de discapacidad (3.000 del contribuyente, 9.000 +
3.000 del descendiente y 9.000 + 3.000 del ascendiente = 27.000): 53.800 euros.

Interpretación: en la declaración conjunta el art. 84.2.2.º aplica el importe general del art. 57.1 una sola
vez por unidad familiar y añade el incremento por edad que corresponda a cada cónyuge, de modo que el mínimo
del contribuyente se compone aquí con `minimoDelContribuyente 67` y `incrementoPorEdad 65` en lugar de con
dos mínimos completos.
Caso: el total de la AEAT son 53.800 euros; con la lectura literal del art. 57.2 la mujer de 65 años no
sumaría su incremento y el mismo ejemplo daría 52.650 euros, que es lo que daba el modelo antes de corregir
la frontera de la edad.
Fuente: Manual práctico de Renta 2025 de la AEAT, «Ejemplo 3. Matrimonio con el que convive un nieto y el
padre de uno de los cónyuges, residentes en la Comunidad Autónoma de Aragón»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-3.html);
LIRPF arts. 56.3, 57, 58, 59, 60 y 84.2.2.º. -/
example :
    minimoDelContribuyente 67 + incrementoPorEdad 65 +
        minimoPorDescendientes [{ edad := 28, discapacidad := { grado := .grado65OMas } },
          { edad := 23 }, { edad := 20 }, { edad := 1 }] +
        minimoPorAscendientes
          [{ edad := 95, discapacidad := { grado := .grado65OMas }, rentasAnuales := euros 7500 }] +
        minimoPorDiscapacidad { grado := .grado33 }
          [{ edad := 28, discapacidad := { grado := .grado65OMas } }, { edad := 23 }, { edad := 20 },
            { edad := 1 }]
          [{ edad := 95, discapacidad := { grado := .grado65OMas }, rentasAnuales := euros 7500 }] =
      euros 53800 := by
  decide

/-- [LIRPF 57.2] Con la lectura literal, el mínimo del contribuyente del ejemplo 3 del Manual baja en
exactamente el incremento de la mujer —1.150 euros—, de 7.850 a 6.700, y el total del ejemplo pasa de 53.800
a 52.650 euros: es la diferencia con que se detectó el defecto de la frontera de la edad. -/
example :
    minimoDelContribuyente 67 + incrementoPorEdad 65 { incrementoDesdeEdadCumplida := false } = euros 6700 ∧
      euros 53800 - incrementoMayorDe65 = euros 52650 := by
  decide

/-- [LIRPF 56.3] El mínimo del contribuyente forma parte del mínimo personal y familiar: prorrateado o no,
nunca falta de la suma. -/
theorem elMinimoIncluyeElDelContribuyente (x : Circunstancias) (c : Criterios) :
    x.minimoContribuyenteAplicable c ≤ minimoPersonalYFamiliar x c := by
  unfold minimoPersonalYFamiliar
  simp only [Centimos] at *
  omega

/-- [LIRPF 57] [LIRPF 61] Con la lectura adoptada —la norma 1.ª del art. 61 solo prorratea los mínimos por
descendientes, ascendientes y discapacidad de los dependientes— el mínimo personal y familiar incluye el
mínimo del contribuyente íntegro, no una parte suya. -/
theorem elMinimoIncluyeElDelContribuyenteIntegro (x : Circunstancias) (c : Criterios)
    (h : c.prorrateaTambienElMinimoDelContribuyente = false) :
    x.minimoContribuyente c ≤ minimoPersonalYFamiliar x c := by
  unfold minimoPersonalYFamiliar Circunstancias.minimoContribuyenteAplicable
  rw [h]
  simp only [Bool.false_eq_true, ite_false]
  exact Nat.le_trans (Nat.le_add_right _ _)
    (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _))

/-- [LIRPF 56.3] El ajuste autonómico solo afecta al gravamen autonómico: sin ajuste, el mínimo del art. 56.3
y el del gravamen autonómico coinciden. -/
theorem sinAjusteAutonomicoLosDosMinimosCoinciden (x : Circunstancias) (c : Criterios)
    (h : x.ajusteAutonomico = 0) :
    minimoPersonalYFamiliarAutonomico x c = minimoPersonalYFamiliar x c := by
  unfold minimoPersonalYFamiliarAutonomico
  rw [h]
  simp

/-- [LIRPF 56.3] El ajuste autonómico positivo eleva el mínimo del gravamen autonómico y el negativo lo
rebaja, sin que pueda quedar por debajo de cero. -/
theorem elAjusteAutonomicoSeSuma (x : Circunstancias) (c : Criterios) (a : Saldo) (h : 0 ≤ a) :
    minimoPersonalYFamiliarAutonomico { x with ajusteAutonomico := a } c =
      minimoPersonalYFamiliar x c + a.toNat := by
  unfold minimoPersonalYFamiliarAutonomico
  rw [Int.toNat_add (Int.natCast_nonneg _) h, Int.toNat_natCast]
  rfl

/-- [LIRPF 56.2] [LIRPF 56.3] El reparto entre las dos bases liquidables agota el mínimo personal y familiar
del art. 56.3. -/
theorem elRepartoAgotaElMinimo (x : Circunstancias) (c : Criterios) (baseGeneral : Centimos) :
    (repartoArt56 baseGeneral (minimoPersonalYFamiliar x c)).general +
      (repartoArt56 baseGeneral (minimoPersonalYFamiliar x c)).ahorro =
        minimoPersonalYFamiliar x c :=
  repartoArt56_suma _ _

/-- [LIRPF 56.2] [LIRPF 56.3] Cuando la base liquidable general supera el mínimo personal y familiar, todo el
mínimo se imputa a la base general y nada a la del ahorro. -/
theorem conBaseSuficienteElMinimoEsGeneral (x : Circunstancias) (c : Criterios) (baseGeneral : Centimos)
    (h : minimoPersonalYFamiliar x c ≤ baseGeneral) :
    (repartoArt56 baseGeneral (minimoPersonalYFamiliar x c)).general = minimoPersonalYFamiliar x c ∧
      (repartoArt56 baseGeneral (minimoPersonalYFamiliar x c)).ahorro = 0 := by
  have hs := repartoArt56_suma baseGeneral (minimoPersonalYFamiliar x c)
  have hg := repartoArt56_general_no_excede baseGeneral (minimoPersonalYFamiliar x c)
  have ha := repartoArt56_ahorro_cero baseGeneral (minimoPersonalYFamiliar x c) h
  refine ⟨?_, ha⟩
  simp only [Centimos] at *
  omega

/-! ## Propuestas para el núcleo

Las tres lemmas de `minCentimos` que este módulo necesita (`minCentimos_le_izquierda`,
`minCentimos_le_derecha` y `minCentimos_monotono`) y la suma de `List.replicate` (`sumaDeReplicate`) se
vuelven a demostrar en `CapitalInmobiliario`, `Deducciones` y `Gestion`, que las llaman allí
`minCentimos_le_izq`, `minCentimos_le_der` y `minCentimos_le_derecha`. Deberían vivir en
`LeyEspanola/IRPF/Tipos.lean`, junto a `minCentimos`, para no duplicarlas en cada módulo que usa el mínimo
de dos importes.

Los umbrales del título —8.000 euros de rentas del ascendiente o descendiente y 1.800 euros de rentas de su
declaración— se repiten en los arts. 58.1, 59.1 y 61 normas 1.ª y 2.ª; aquí se han dejado como constantes
propias del módulo (`umbralDeRentasDelGrado` y `umbralDeDeclaracion`). Si otro título los necesita, el sitio
es el mismo `Tipos`.
-/
