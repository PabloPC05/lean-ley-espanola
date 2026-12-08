import LeyEspanola.IRPF.Tipos

/-!
# Rentas exentas del IRPF (art. 7 LIRPF y disposiciones adicionales 19.ª, 43.ª, 51.ª, 63.ª y 65.ª)

Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas, sobre el texto
consolidado de `fuentes/es/BOE-A-2006-20764.md` (BOE-A-2006-20764, actualización del BOE de 25 de
noviembre de 2026, `last_updated: 2027-01-01`). Los importes van en céntimos de euro
(`LeyEspanola.IRPF.Centimos`) y las divisiones truncan, como en `LeyEspanola.IRPF.Tipos`.

Se formaliza:

* [LIRPF 7.a] las prestaciones públicas extraordinarias por actos de terrorismo y las pensiones
  derivadas de medallas y condecoraciones concedidas por actos de terrorismo;
* [LIRPF 7.b] las ayudas de cualquier clase a los afectados por el virus de inmunodeficiencia humana
  del Real Decreto-ley 9/1993;
* [LIRPF 7.c] las pensiones a quienes sufrieron lesiones o mutilaciones con ocasión o como
  consecuencia de la Guerra Civil, por clases pasivas o por la legislación especial;
* [LIRPF 7.d] las indemnizaciones de responsabilidad civil por daños personales en la cuantía legal o
  judicialmente reconocida, las satisfechas por la aseguradora del causante que deriven de un acuerdo
  de mediación u otro medio adecuado de solución de controversias con tercero neutral y escritura
  pública, y las de contratos de seguro de accidentes, con el límite del sistema de valoración del
  anexo del texto refundido de la Ley sobre responsabilidad civil y seguro en la circulación de
  vehículos a motor;
* [LIRPF 7.e] las indemnizaciones por despido o cese en la cuantía obligatoria del Estatuto de los
  Trabajadores, con la exclusión de lo pactado en convenio, pacto o contrato —salvo el acto de
  conciliación del art. 63 de la Ley 36/2011—, la regla del despido colectivo y de la extinción del
  art. 52.c) por causas económicas, técnicas, organizativas, de producción o fuerza mayor, la
  exigencia de desvinculación efectiva y el tope de 180.000 euros;
* [LIRPF 7.f] las prestaciones por incapacidad permanente absoluta o gran invalidez de la Seguridad
  Social y las de las mutualidades de previsión social alternativas, con el límite de la prestación
  máxima de la Seguridad Social y el exceso como rendimiento del trabajo;
* [LIRPF 7.g] las pensiones por inutilidad o incapacidad permanente del régimen de clases pasivas que
  inhabiliten por completo para toda profesión u oficio;
* [LIRPF 7.h] las prestaciones por maternidad o paternidad y las familiares no contributivas, las
  pensiones de orfandad y a favor de nietos y hermanos menores de veintidós años o incapacitados, las
  de las mutualidades alternativas, la retribución de los permisos de los empleados públicos sin
  derecho a prestación y las demás prestaciones públicas por nacimiento, parto o adopción múltiple,
  adopción, maternidad o paternidad, hijos a cargo y orfandad;
* [LIRPF 7.i] las prestaciones económicas por acogimiento y las ayudas públicas para estancia en
  residencias o centros de día de personas con discapacidad igual o superior al 65 % o mayores de 65
  años, con el límite de que el resto de sus rentas no exceda del doble del IPREM;
* [LIRPF 7.j] las becas públicas, de entidades sin fines lucrativos del título II de la Ley 49/2002 y
  de fundaciones bancarias del título II de la Ley 26/2013 para cursar estudios reglados y las becas
  de investigación del ámbito del Real Decreto 63/2006;
* [LIRPF 7.k] las anualidades por alimentos percibidas de los padres en virtud de convenio regulador
  del art. 90 del Código Civil —aprobado por la autoridad judicial, formalizado ante el letrado o
  letrada de la Administración de Justicia o en escritura pública ante notario— o de decisión
  judicial en supuestos distintos;
* [LIRPF 7.l] los premios literarios, artísticos o científicos relevantes y los premios «Príncipe de
  Asturias»;
* [LIRPF 7.m] las ayudas de contenido económico a los deportistas de alto nivel ajustadas a los
  programas del Consejo Superior de Deportes con las federaciones o con el Comité Olímpico Español;
* [LIRPF 7.n] las prestaciones por desempleo en la modalidad de pago único del Real Decreto
  1044/1985, con la condición de mantenimiento durante cinco años de la acción, participación o
  actividad;
* [LIRPF 7.ñ] los rendimientos positivos del capital mobiliario de los Planes de Ahorro a Largo Plazo
  de la disposición adicional vigésima sexta, con el plazo de cinco años y el límite de aportación
  anual de 5.000 euros (10.000 euros para los Seguros Individuales de Ahorro a Largo Plazo Financia
  Europa) de la letra c) de esa disposición adicional;
* [LIRPF 7.o] las gratificaciones extraordinarias por participación en misiones internacionales de paz
  o humanitarias;
* [LIRPF 7.p] los rendimientos del trabajo por trabajos efectivamente realizados en el extranjero,
  con los requisitos de destinatario no residente o establecimiento permanente en el extranjero, de
  impuesto de naturaleza idéntica o análoga —o convenio con cláusula de intercambio de información—,
  de no ser paraíso fiscal, con el tope de 60.100 euros anuales y la incompatibilidad con el régimen
  de excesos;
* [LIRPF 7.q] las indemnizaciones de las Administraciones públicas por daños personales por el
  funcionamiento de los servicios públicos del Real Decreto 429/1993;
* [LIRPF 7.r] las prestaciones por entierro o sepelio, con el límite de los gastos incurridos;
* [LIRPF 7.s] las ayudas económicas del art. 2 de la Ley 14/2002 (hepatitis C);
* [LIRPF 7.t] las rentas de los instrumentos de cobertura del riesgo de incremento del tipo de interés
  variable de los préstamos hipotecarios para vivienda habitual del art. 19 de la Ley 36/2003;
* [LIRPF 7.u] las indemnizaciones por privación de libertad de la Ley 46/1977 y de la disposición
  adicional vigésima de la Ley 20/2022;
* [LIRPF 7.v] las rentas puestas de manifiesto al constituir rentas vitalicias aseguradas resultantes
  de planes individuales de ahorro sistemático de la disposición adicional tercera;
* [LIRPF 7.w] los rendimientos del trabajo de las prestaciones en forma de renta de personas con
  discapacidad (aportaciones del art. 53 y patrimonios protegidos de la disposición adicional
  decimoctava), con el límite de tres veces el IPREM;
* [LIRPF 7.x] las prestaciones económicas públicas de la Ley 39/2006 vinculadas al servicio de
  cuidados en el entorno familiar, de asistencia personal y de cuidados y apoyos en viviendas;
* [LIRPF 7.y] el Ingreso Mínimo Vital, las rentas mínimas de inserción de las Comunidades Autónomas y
  las demás ayudas de estas o de las entidades locales, con el límite conjunto de 1,5 veces el IPREM,
  y las ayudas a víctimas de delitos violentos y de violencia de género, sin límite;
* [LIRPF 7.z] las prestaciones y ayudas familiares de cualquier Administración pública vinculadas a
  nacimiento, adopción, acogimiento o cuidado de hijos menores;
* [LIRPF DA19] la ayuda del 15 % de las cantidades consignadas por indemnizaciones por privación de
  libertad de los períodos impositivos 1999 a 2005, su exención, la de las indemnizaciones imputables
  a 2006 y la de las de la disposición adicional vigésima de la Ley 20/2022;
* [LIRPF DA43] la exención de las rentas por quitas y daciones en pago de deudas no derivadas de
  actividades económicas en los procedimientos concursales que enumera;
* [LIRPF DA51] la exención de las cantidades por responsabilidad civil y de las ayudas voluntarias
  percibidas por los familiares de las víctimas del vuelo GWI9525;
* [LIRPF DA63] la exención de las cantidades satisfechas por la Iglesia católica a las víctimas de
  abusos sexuales en instituciones eclesiásticas;
* [LIRPF DA65] la exención de la ganancia patrimonial de la transmisión onerosa de vivienda a entes
  públicos para vivienda social, con sus porcentajes del 100 % hasta 200.000 euros y del cociente
  (800.000 − valor) / 600.000 hasta 800.000 euros, su ventana temporal y el requisito de desocupación
  de dos años.

No formalizado:
- [LIRPF 7.d] no formalizado en la parte valorativa: el sistema para la valoración de los daños y
  perjuicios del anexo del texto refundido de la Ley sobre responsabilidad civil y seguro en la
  circulación de vehículos a motor (Real Decreto Legislativo 8/2004) se recibe como dato
  (`valoracionAnexoDanios`); sus tablas y factores de corrección no forman parte de la LIRPF.
- [LIRPF 7.e] no formalizado en la cuantía: el importe obligatorio del Estatuto de los Trabajadores,
  de su normativa de desarrollo o de la normativa de ejecución de sentencias se recibe como dato
  (`limiteObligatorioEstatuto`, `limiteImprocedenteEstatuto`); su cálculo (días por año de servicio,
  salarios de tramitación) es materia del Estatuto, no de la LIRPF.
- [LIRPF 7.j] no formalizado en la cuantía: los «términos que reglamentariamente se establezcan» y la
  dotación máxima de la beca (6.000 euros anuales y costes de matrícula en el art. 2.2.1.º del Real
  Decreto 439/2007) quedan fuera del artículo; se formalizan los requisitos de origen y finalidad de
  la beca.
- [LIRPF 7.l] no formalizado en las condiciones: las «condiciones que reglamentariamente se
  determinen» para apreciar la relevancia del premio no se desarrollan en la LIRPF; se recibe como
  dato (`clasePremio`).
- [LIRPF 7.m] no formalizado en las condiciones: «en las condiciones que se determinen
  reglamentariamente» para las ayudas a deportistas de alto nivel; se recibe como dato la sujeción al
  programa del Consejo Superior de Deportes.
- [LIRPF 7.n] no formalizado en las finalidades: el catálogo de finalidades y casos del Real Decreto
  1044/1985 se recibe como dato (`destinoPrevistoRDL1044`).
- [LIRPF 7.o] no formalizado en el procedimiento: «en los términos que reglamentariamente se
  establezcan» para acreditar la misión internacional; se formaliza la exención de la gratificación.
- [LIRPF 7.p] no formalizado en dos puntos: las «condiciones que reglamentariamente se establezcan»
  del requisito 1.º y el «procedimiento para calcular el importe diario exento» que el párrafo final
  habilita al reglamento; se formaliza el tope anual de 60.100 euros y los requisitos restantes.
- [LIRPF 7.s] no formalizado en la definición de la ayuda: remite al art. 2 de la Ley 14/2002, de 5 de
  junio, que fija beneficiarios y cuantías; aquí se formaliza la exención de la ayuda percibida.
- [LIRPF 7.t] no formalizado en la definición del instrumento: remite al art. 19 de la Ley 36/2003, de
  11 de noviembre; se formalizan los dos requisitos de cobertura y de préstamo que la LIRPF exige.
- [LIRPF 7.v] no formalizado en la definición del plan: remite a la disposición adicional tercera, que
  fija límite anual y plazo; aquí se formaliza la exención de las rentas puestas de manifiesto al
  constituir la renta vitalicia.
- [LIRPF DA19.1] no formalizado en el procedimiento: la forma y el plazo de solicitud y el órgano
  competente se determinan por Orden del Ministro de Economía y Hacienda; se formaliza la base de la
  ayuda (15 % de lo consignado) y el período 1999-2005.
- [LIRPF DA65] no formalizado en la reinversión: la exención por reinversión en la Cuenta de Ahorro e
  Inversión Financia Europa Reinversión (disposición adicional sexagésima sexta y art. 95 ter) y su
  plazo de seis meses corresponden al módulo de ganancias patrimoniales; aquí se formaliza el
  porcentaje de exención directa.

Simplificaciones:
* Todos los importes van en céntimos y las operaciones con porcentajes truncan, como en el resto de
  `LeyEspanola/IRPF/`.
  Caso: el 15 % de 333 céntimos da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún umbral del art. 7.
* Los plazos que la ley expresa en años se computan como años naturales del calendario, sin días
  añadidos.
  Caso: un Plan de Ahorro a Largo Plazo abierto en marzo de 2020 alcanza los cinco años en marzo de
  2025 y sus rendimientos pueden quedar exentos en un rescate posterior a esa fecha.
  Fuente: art. 7.ñ LIRPF («antes de finalizar el plazo de cinco años desde su apertura») y art. 5.1
  del Código Civil (los plazos fijados por años «se computarán de fecha a fecha»).
* El indicador público de rentas de efectos múltiples (IPREM) es un parámetro (`iprem`), porque lo
  fija cada año la ley de presupuestos; el módulo solo formaliza los múltiplos que la LIRPF ordena
  (1,5 veces, dos veces y tres veces).
  Caso: con un IPREM anual de 6.000 euros, el límite conjunto del art. 7.y es 9.000 euros y las ayudas
  de 12.000 euros dejan 3.000 euros sujetos; con un IPREM de 8.400 euros el mismo contribuyente
  quedaría íntegramente exento (12.600 euros de límite).
  Fuente: arts. 7.w, 7.y y 7.i.2 LIRPF (múltiplos del IPREM) y art. 2.2 del Real Decreto-ley 3/2004,
  de 25 de junio, que crea el indicador público de rentas de efectos múltiples.
* La condición de acogimiento se modela con un único dato (`percibidaDeInstitucionPublica`) y sin
  distinguir la modalidad, porque el art. 7.i.1 las cubre todas por igual.
  Caso: un acogimiento familiar simple y uno preadoptivo retribuidos por una institución pública están
  ambos exentos; la misma prestación abonada por una entidad privada no lo está.
  Fuente: art. 7.i.1 LIRPF («sea en la modalidad simple, permanente o preadoptivo o las equivalentes
  previstas en los ordenamientos de las Comunidades Autónomas»).
* Las finalidades típicas de las ayudas del art. 7.y.1 (riesgo de exclusión social, emergencia social,
  vivienda, alimentación, escolarización y demás necesidades básicas) no se modelan una a una: se
  supone que la ayuda cumple su finalidad legal y se formaliza el límite conjunto.
  Caso: una ayuda de comedor escolar de una entidad local para un menor sin recursos entra en el límite
  conjunto de 1,5 veces el IPREM; una subvención a una empresa no es ayuda asistencial y no se computa
  aquí.
  Fuente: art. 7.y.1 LIRPF (enumeración de finalidades).
* [LIRPF 7.p] El campo `importe` de un rendimiento de trabajo en el extranjero no es el salario anual,
  sino las retribuciones devengadas durante los días efectivamente trabajados en el extranjero, que es
  la magnitud sobre la que el precepto aplica el tope de 60.100 euros; el reparto proporcional de la
  parte no específica que ordena el art. 6.2 del Reglamento del IRPF se supone ya hecho al rellenar ese
  dato.
  Caso: un contribuyente con 120.000 euros anuales que trabaja 100 días en el extranjero y 265 en
  España: tomando el salario anual, la exención llega al tope de 60.100 euros; tomando lo devengado en
  el extranjero —100/365 de 120.000, unos 32.877 euros—, la exención es de esos 32.877 euros y deja
  sujeto el resto.
  Fuente: art. 7.p LIRPF («La exención se aplicará a las retribuciones devengadas durante los días de
  estancia en el extranjero, con el límite máximo de 60.100 euros anuales») y art. 6.2 del Real Decreto
  439/2007, de 30 de marzo (`fuentes/es/BOE-A-2007-6820.md`: «deberán tomarse en consideración los días
  que efectivamente el trabajador ha estado desplazado en el extranjero, así como las retribuciones
  específicas correspondientes a los servicios prestados en el extranjero»).

Interpretaciones:
* [LIRPF 7.y] El párrafo primero enumera el Ingreso Mínimo Vital, las rentas mínimas de inserción y
  «las demás ayudas» y cierra con «hasta un importe máximo anual conjunto de 1,5 veces» el IPREM; la
  lectura literal (adoptada) somete las tres clases al límite conjunto, y la alternativa lo reserva a
  las rentas mínimas y demás ayudas.
  Caso: con IPREM de 6.000 euros, un contribuyente que percibe 8.000 euros de Ingreso Mínimo Vital y
  4.000 de renta mínima de inserción tiene 9.000 euros exentos con la lectura literal y 12.000 con la
  alternativa.
  Fuente: art. 7.y.1 LIRPF, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`; el Reglamento del
  impuesto (Real Decreto 439/2007) no desarrolla este apartado.
* [LIRPF 7.e] El art. 1 del Reglamento del IRPF condiciona la exención a la «real efectiva
  desvinculación» y presume que no la hay si el trabajador vuelve a la misma empresa o a una vinculada
  en los tres años siguientes, «salvo prueba en contrario»; se modela esa presunción con sus dos datos
  y no como plazo absoluto.
  Caso: un trabajador indemnizado que vuelve a la empresa a los dos años no está exento salvo que
  acredite la desvinculación efectiva; el que vuelve a los cuatro años sí.
  Fuente: art. 1 del Real Decreto 439/2007, de 30 de marzo (`fuentes/es/BOE-A-2007-6820.md`), que
  desarrolla el art. 7.e de la Ley 35/2006.
* [LIRPF 7.n] El párrafo segundo dice que «esta exención estará condicionada al mantenimiento de la
  acción o participación durante el plazo de cinco años» —o de la actividad, para el trabajador
  autónomo—; la lectura adoptada lo trata como requisito de la exención y la alternativa como condición
  posterior, de modo que la renta se declara exenta y el incumplimiento se regulariza después. La
  bifurcación vive en `Criterios.exencionPagoUnicoExigeMantenimiento`.
  Caso: prestación por desempleo de 20.000 euros en pago único aportada al capital de una sociedad
  laboral, con la participación transmitida a los tres años: con la lectura adoptada no hay exención en
  el período del cobro; con la alternativa ese período queda exento y el incumplimiento se corrige en el
  período en que se produce, que el precepto no determina.
  Fuente: art. 7.n LIRPF, párrafo segundo, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`.
* [LIRPF DA65.1.b] El porcentaje se «expres[a] con dos decimales»; la lectura adoptada trunca a dos
  decimales (coherente con la convención de cálculo del módulo) y la alternativa redondea al más
  próximo.
  Caso: un valor de transmisión de 200.001 euros da 99,99 % truncando y 100,00 % redondeando; sobre
  una ganancia de 50.000 euros la diferencia es de 5 euros.
  Fuente: disposición adicional sexagésima quinta, apartado 1, letra b), de la LIRPF («en el
  porcentaje, expresado con dos decimales, resultante del cociente»).
-/

namespace LeyEspanola.IRPF.Exenciones

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LIRPF 7.y] ¿El límite conjunto de 1,5 veces el IPREM alcanza también al Ingreso Mínimo Vital?
  `true` = sí, porque el límite cierra la enumeración entera del párrafo primero (lectura literal,
  adoptada); `false` = solo alcanza a las rentas mínimas de inserción y a las demás ayudas.
  Caso: con IPREM de 6.000 euros, 8.000 euros de Ingreso Mínimo Vital y 4.000 de renta mínima de
  inserción: con `true` están exentos 9.000 euros; con `false`, 12.000.
  Fuente: art. 7.y.1 LIRPF, texto consolidado de `fuentes/es/BOE-A-2006-20764.md`; el Real Decreto
  439/2007 no desarrolla el apartado. -/
  limiteSieteYComprendeIMV : Bool := true
  /-- [LIRPF 7.n] ¿El mantenimiento durante cinco años es requisito de la exención o condición
  posterior cuyo incumplimiento obliga a regularizar? `true` = requisito (lectura adoptada: «esta
  exención estará condicionada al mantenimiento»); `false` = la renta se declara exenta y el
  incumplimiento se regulariza después.
  Caso: prestación por desempleo de 20.000 euros en pago único destinada al capital de una sociedad
  laboral, con la participación transmitida a los tres años: con `true` no hay exención; con `false`
  la exención se aplica y el incumplimiento se corrige después, en un período que el precepto no fija
  (no dice cuál es el período de regularización ni si se imputa al del incumplimiento).
  Fuente: art. 7.n LIRPF, párrafo segundo («esta exención estará condicionada al mantenimiento de la
  acción o participación durante el plazo de cinco años»). -/
  exencionPagoUnicoExigeMantenimiento : Bool := true
  /-- [LIRPF DA65.1.b] El porcentaje de exención se trunca a dos decimales (lectura adoptada, `false`)
  o se redondea al más próximo (`true`).
  Caso: valor de transmisión de 200.001 euros: 99,99 % con truncamiento y 100,00 % con redondeo.
  Fuente: disposición adicional sexagésima quinta, apartado 1, letra b), de la LIRPF («expresado con
  dos decimales»). -/
  porcentajeDA65Redondeado : Bool := false

/-! ## Utilidades de importes -/

/-- El mínimo de dos importes nunca supera el primero. -/
theorem min_le_izquierda (a b : Centimos) : minCentimos a b ≤ a :=
  Nat.min_le_left a b

/-- El mínimo de dos importes nunca supera el segundo. -/
theorem min_le_derecha (a b : Centimos) : minCentimos a b ≤ b :=
  Nat.min_le_right a b

/-- El mínimo de un importe con cero es cero. -/
theorem min_cero (a : Centimos) : minCentimos a 0 = 0 :=
  Nat.min_eq_right (Nat.zero_le a)

/-- El mínimo de cero con un importe es cero. -/
theorem cero_min (a : Centimos) : minCentimos 0 a = 0 :=
  Nat.min_eq_left (Nat.zero_le a)

/-! ## Las clases de renta del art. 7 -/

/-- Clase de renta a la que se aplica el art. 7. Cada constructor corresponde a una letra —o a un
párrafo de una letra— de la enumeración del texto consolidado; `.otro` es una renta no comprendida en
ninguna, que no está exenta. -/
inductive Supuesto where
  /-- [LIRPF 7.a] Prestaciones públicas extraordinarias por actos de terrorismo y pensiones derivadas
  de medallas y condecoraciones concedidas por actos de terrorismo. -/
  | prestacionTerrorismo
  /-- [LIRPF 7.b] Ayudas a los afectados por el virus de inmunodeficiencia humana del Real Decreto-ley
  9/1993. -/
  | ayudaVIH
  /-- [LIRPF 7.c] Pensiones por lesiones o mutilaciones de la Guerra Civil, por clases pasivas o por
  la legislación especial. -/
  | pensionGuerraCivil
  /-- [LIRPF 7.d] Indemnizaciones de responsabilidad civil por daños personales en la cuantía legal o
  judicialmente reconocida. -/
  | responsabilidadCivilDaniosPersonales
  /-- [LIRPF 7.d] Indemnizaciones por daños físicos o psíquicos de la aseguradora del causante que
  deriven de un acuerdo de mediación u otro medio adecuado de solución de controversias. -/
  | acuerdoSolucionControversias
  /-- [LIRPF 7.d] Indemnizaciones por daños personales de contratos de seguro de accidentes. -/
  | seguroAccidente
  /-- [LIRPF 7.e] Indemnizaciones por despido o cese del trabajador. -/
  | indemnizacionDespido
  /-- [LIRPF 7.f] Prestaciones de la Seguridad Social por incapacidad permanente absoluta o gran
  invalidez. -/
  | prestacionSeguridadSocialIPA
  /-- [LIRPF 7.f] Prestaciones de mutualidades de previsión social alternativas al régimen especial de
  los trabajadores por cuenta propia en situaciones idénticas a la incapacidad permanente absoluta o
  gran invalidez. -/
  | mutualidadIncapacidadPermanente
  /-- [LIRPF 7.g] Pensiones por inutilidad o incapacidad permanente del régimen de clases pasivas. -/
  | pensionClasesPasivasInutilidad
  /-- [LIRPF 7.h] Prestaciones por maternidad o paternidad y familiares no contributivas. -/
  | prestacionMaternidadPaternidad
  /-- [LIRPF 7.h] Pensiones y haberes pasivos de orfandad y a favor de nietos y hermanos. -/
  | pensionOrfandad
  /-- [LIRPF 7.h] Prestaciones de mutualidades de previsión social alternativas en las situaciones del
  párrafo anterior. -/
  | mutualidadPrestacionFamiliar
  /-- [LIRPF 7.h] Retribución de los permisos por parto, adopción o guarda y paternidad de los
  empleados públicos en un régimen de Seguridad Social sin derecho a la prestación. -/
  | retribucionPermisoEmpleadoPublico
  /-- [LIRPF 7.h] Demás prestaciones públicas por nacimiento, parto o adopción múltiple, adopción,
  maternidad o paternidad, hijos a cargo y orfandad. -/
  | prestacionPublicaNacimiento
  /-- [LIRPF 7.i] Prestaciones económicas de instituciones públicas por acogimiento. -/
  | prestacionAcogimiento
  /-- [LIRPF 7.i] Ayudas públicas para estancia en residencias o centros de día de personas con
  discapacidad igual o superior al 65 % o mayores de 65 años. -/
  | ayudaResidenciaDiscapacitado
  /-- [LIRPF 7.j] Becas para cursar estudios reglados o para investigación. -/
  | beca
  /-- [LIRPF 7.k] Anualidades por alimentos percibidas de los padres. -/
  | anualidadAlimentos
  /-- [LIRPF 7.l] Premios literarios, artísticos o científicos relevantes y premios «Príncipe de
  Asturias». -/
  | premio
  /-- [LIRPF 7.m] Ayudas de contenido económico a deportistas de alto nivel. -/
  | ayudaDeportistaAltoNivel
  /-- [LIRPF 7.n] Prestaciones por desempleo en la modalidad de pago único. -/
  | desempleoPagoUnico
  /-- [LIRPF 7.ñ] Rendimientos positivos del capital mobiliario de los Planes de Ahorro a Largo Plazo.
  -/
  | rendimientoPlanAhorroLargoPlazo
  /-- [LIRPF 7.o] Gratificaciones extraordinarias por misiones internacionales de paz o humanitarias.
  -/
  | gratificacionMisionInternacional
  /-- [LIRPF 7.p] Rendimientos del trabajo por trabajos efectivamente realizados en el extranjero. -/
  | rendimientoTrabajoExtranjero
  /-- [LIRPF 7.q] Indemnizaciones de las Administraciones públicas por daños personales por el
  funcionamiento de los servicios públicos. -/
  | indemnizacionResponsabilidadPatrimonial
  /-- [LIRPF 7.r] Prestaciones por entierro o sepelio. -/
  | prestacionEntierroSepelio
  /-- [LIRPF 7.s] Ayudas económicas del art. 2 de la Ley 14/2002 (hepatitis C). -/
  | ayudaHepatitisC
  /-- [LIRPF 7.t] Rentas de los instrumentos de cobertura del riesgo de incremento del tipo de interés
  variable de préstamos hipotecarios para vivienda habitual. -/
  | instrumentoCoberturaTipoInteres
  /-- [LIRPF 7.u] Indemnizaciones por privación de libertad de la Ley 46/1977 y de la disposición
  adicional vigésima de la Ley 20/2022. -/
  | indemnizacionPrivacionLibertad
  /-- [LIRPF 7.v] Rentas puestas de manifiesto al constituir rentas vitalicias aseguradas resultantes
  de planes individuales de ahorro sistemático. -/
  | rentaVitaliciaPIAS
  /-- [LIRPF 7.w] Rendimientos del trabajo de prestaciones en forma de renta de personas con
  discapacidad. -/
  | prestacionDiscapacidadEnRenta
  /-- [LIRPF 7.x] Prestaciones económicas públicas de la Ley 39/2006 vinculadas al servicio. -/
  | prestacionDependencia
  /-- [LIRPF 7.y] Ingreso Mínimo Vital, rentas mínimas de inserción y demás ayudas de las Comunidades
  Autónomas o de las entidades locales del párrafo primero. -/
  | ayudasAsistenciales
  /-- [LIRPF 7.y] Ayudas a las víctimas de delitos violentos de la Ley 35/1995 del párrafo segundo. -/
  | ayudaVictimaDelitoViolento
  /-- [LIRPF 7.y] Ayudas a las víctimas de violencia de género del párrafo segundo. -/
  | ayudaVictimaViolenciaGenero
  /-- [LIRPF 7.z] Prestaciones y ayudas familiares de las Administraciones públicas vinculadas a
  nacimiento, adopción, acogimiento o cuidado de hijos menores. -/
  | prestacionFamiliar
  /-- Renta no comprendida en la enumeración del art. 7; no está exenta. -/
  | otro
  deriving Repr, DecidableEq

/-! ## Clases auxiliares de datos -/

/-- [LIRPF 7.j] Finalidad de la beca: cursar estudios reglados o investigación en el ámbito del Real
Decreto 63/2006 y para funcionarios, personal de las Administraciones públicas y personal docente e
investigador. Cualquier otra finalidad queda fuera de la exención. -/
inductive FinalidadBeca where
  /-- [LIRPF 7.j] Estudios reglados en todos los niveles y grados del sistema educativo, en España o en
  el extranjero. -/
  | estudiosReglados
  /-- [LIRPF 7.j] Investigación en el ámbito del Real Decreto 63/2006 o para funcionarios, personal de
  las Administraciones públicas y personal docente e investigador de las universidades. -/
  | investigacion
  /-- Finalidad distinta de las anteriores. -/
  | otra
  deriving Repr, DecidableEq

/-- ¿La finalidad de la beca está comprendida en el art. 7.j? -/
def FinalidadBeca.cubierta : FinalidadBeca → Bool
  | .estudiosReglados => true
  | .investigacion => true
  | .otra => false

/-- [LIRPF 7.k] Título por el que se percibe la anualidad por alimentos: convenio regulador del art. 90
del Código Civil aprobado por la autoridad judicial, formalizado ante el letrado o letrada de la
Administración de Justicia o en escritura pública ante notario, o decisión judicial en supuestos
distintos. -/
inductive OrigenAnualidad where
  /-- Convenio regulador aprobado por la autoridad judicial. -/
  | convenioAprobadoPorAutoridadJudicial
  /-- Convenio formalizado ante el letrado o letrada de la Administración de Justicia. -/
  | convenioAnteLetradoOLAJ
  /-- Convenio en escritura pública ante notario. -/
  | convenioEnEscrituraPublica
  /-- Decisión judicial en supuestos distintos de los del convenio regulador. -/
  | decisionJudicial
  /-- Acuerdo privado sin ninguno de los títulos anteriores. -/
  | sinFormalizar
  deriving Repr, DecidableEq

/-- ¿La anualidad por alimentos tiene uno de los títulos del art. 7.k? -/
def OrigenAnualidad.cubierto : OrigenAnualidad → Bool
  | .convenioAprobadoPorAutoridadJudicial => true
  | .convenioAnteLetradoOLAJ => true
  | .convenioEnEscrituraPublica => true
  | .decisionJudicial => true
  | .sinFormalizar => false

/-- [LIRPF 7.l] Clase de premio: relevante con las condiciones reglamentarias, «Príncipe de Asturias»
en cualquiera de sus modalidades u otro premio. -/
inductive ClasePremio where
  /-- Premio literario, artístico o científico relevante con las condiciones reglamentarias. -/
  | relevante
  /-- Premio «Príncipe de Asturias» otorgado por la Fundación Príncipe de Asturias. -/
  | principeDeAsturias
  /-- Premio no comprendido en la letra. -/
  | otro
  deriving Repr, DecidableEq

/-- ¿La clase de premio está comprendida en el art. 7.l? -/
def ClasePremio.cubierta : ClasePremio → Bool
  | .relevante => true
  | .principeDeAsturias => true
  | .otro => false

/-! ## La renta y sus datos -/

/-- Renta percibida por el contribuyente y datos que el art. 7 usa para decidir su exención y su
cuantía. Los campos están agrupados por letras en el orden del texto; los que no afectan a la clase de
renta de que se trate se ignoran.

Para las ayudas del párrafo primero del [LIRPF 7.y] el importe se desglosa en `ingresoMinimoVital`,
`rentaMinimaInsercion` y `demasAyudasSociales`, porque el límite legal es «conjunto»; en ese caso el
campo `importe` no se usa. -/
structure Renta where
  /-- Letra del art. 7 que se aplica. -/
  supuesto : Supuesto
  /-- Importe percibido, en céntimos. -/
  importe : Centimos := 0
  /-- [LIRPF 7.d] Cuantía legal o judicialmente reconocida de la indemnización por daños personales. -/
  cuantiaLegalOJudicial : Centimos := 0
  /-- [LIRPF 7.d] Cuantía que resulta de aplicar el sistema de valoración del anexo del texto refundido
  de la Ley sobre responsabilidad civil y seguro en la circulación de vehículos a motor. -/
  valoracionAnexoDanios : Centimos := 0
  /-- [LIRPF 7.d] En la obtención del acuerdo de mediación intervino un tercero neutral. -/
  intervinoTerceroNeutral : Bool := false
  /-- [LIRPF 7.d] El acuerdo de mediación se elevó a escritura pública. -/
  elevadoAEscrituraPublica : Bool := false
  /-- [LIRPF 7.d] Las primas del seguro de accidentes pudieron reducir la base imponible o ser gasto
  deducible por la regla 1.ª del art. 30.2 LIRPF. -/
  primaPudoReducirBaseOGastoDeducible : Bool := false
  /-- [LIRPF 7.e] Importe obligatorio según el Estatuto de los Trabajadores, su normativa de desarrollo
  o la normativa de ejecución de sentencias. -/
  limiteObligatorioEstatuto : Centimos := 0
  /-- [LIRPF 7.e] Límite obligatorio del Estatuto para el despido improcedente. -/
  limiteImprocedenteEstatuto : Centimos := 0
  /-- [LIRPF 7.e] La indemnización se estableció en virtud de convenio, pacto o contrato. -/
  porConvenioPactoOContrato : Bool := false
  /-- [LIRPF 7.e] La indemnización se acordó en el acto de conciliación ante el servicio administrativo
  del art. 63 de la Ley 36/2011. -/
  conciliacionArt63LRJS : Bool := false
  /-- [LIRPF 7.e] Despido colectivo o extinción del art. 52.c) del Estatuto por causas económicas,
  técnicas, organizativas, de producción o fuerza mayor. -/
  despidoColectivoOCausaObjetiva : Bool := false
  /-- [LIRPF 7.e] El trabajador vuelve a prestar servicios a la misma empresa o a una vinculada en los
  tres años siguientes (art. 1 del Reglamento del IRPF). -/
  vuelveEnTresAnios : Bool := false
  /-- [LIRPF 7.e] Prueba en contrario de la presunción de falta de desvinculación efectiva. -/
  pruebaEnContrarioDesvinculacion : Bool := false
  /-- [LIRPF 7.f], [LIRPF 7.h] La mutualidad de previsión social actúa como alternativa al régimen
  especial y la prestación es en situación idéntica a la de la Seguridad Social. -/
  cumpleRequisitosMutualidadAlternativa : Bool := true
  /-- [LIRPF 7.f], [LIRPF 7.h] Importe máximo que reconoce la Seguridad Social por el concepto que
  corresponda. -/
  prestacionMaximaSeguridadSocial : Centimos := 0
  /-- [LIRPF 7.h] La pensión es a favor de nietos o hermanos (y no de hijos). -/
  pensionANietosOHermanos : Bool := false
  /-- [LIRPF 7.h] El nieto o hermano es menor de veintidós años o está incapacitado para todo trabajo.
  -/
  menorDe22OIncapacitadoParaTodoTrabajo : Bool := true
  /-- [LIRPF 7.h] El empleado público está en un régimen de Seguridad Social que no da derecho a la
  prestación por maternidad o paternidad. -/
  regimenEmpleadoPublicoSinDerechoAPrestacion : Bool := true
  /-- [LIRPF 7.g] La lesión o enfermedad inhabilita por completo al perceptor para toda profesión u
  oficio. -/
  inhabilitaParaTodaProfesionUOficio : Bool := true
  /-- [LIRPF 7.i] La prestación se percibe de una institución pública. -/
  percibidaDeInstitucionPublica : Bool := true
  /-- [LIRPF 7.i] El beneficiario tiene un grado de discapacidad igual o superior al 65 % o es mayor de
  65 años. -/
  beneficiarioDiscapacitadoOMayorDe65 : Bool := true
  /-- [LIRPF 7.i] Resto de rentas del beneficiario de la ayuda de residencia o centro de día. -/
  restoRentas : Centimos := 0
  /-- [LIRPF 7.j] La beca es pública o la concede una entidad sin fines lucrativos del título II de la
  Ley 49/2002 o una fundación bancaria del título II de la Ley 26/2013 en su obra social. -/
  becaPublicaOEntidadRegimenEspecial : Bool := true
  /-- [LIRPF 7.j] Finalidad de la beca. -/
  finalidadBeca : FinalidadBeca := .estudiosReglados
  /-- [LIRPF 7.k] Título de la anualidad por alimentos. -/
  origenAnualidad : OrigenAnualidad := .sinFormalizar
  /-- [LIRPF 7.l] Clase de premio. -/
  clasePremio : ClasePremio := .otro
  /-- [LIRPF 7.m] El perceptor es deportista de alto nivel. -/
  deportistaAltoNivel : Bool := true
  /-- [LIRPF 7.m] La ayuda se ajusta a los programas de preparación del Consejo Superior de Deportes con
  las federaciones deportivas españolas o con el Comité Olímpico Español. -/
  ajustadaAProgramaConsejoSuperiorDeportes : Bool := true
  /-- [LIRPF 7.n] Las cantidades se destinan a las finalidades y en los casos del Real Decreto
  1044/1985. -/
  destinoPrevistoRDL1044 : Bool := true
  /-- [LIRPF 7.n] Se mantiene la acción, participación o actividad durante cinco años. -/
  mantenimientoCincoAnios : Bool := true
  /-- [LIRPF 7.ñ] Años transcurridos desde la apertura del Plan de Ahorro a Largo Plazo. -/
  aniosDesdeAperturaPlan : Nat := 0
  /-- [LIRPF 7.ñ] Hubo disposición del capital del plan antes de finalizar el plazo. -/
  huboDisposicionAntesDeCincoAnios : Bool := false
  /-- [LIRPF 7.ñ] Prima o aportación anual al plan. -/
  aportacionAnualPlan : Centimos := 0
  /-- [LIRPF 7.ñ] Se trata de un Seguro Individual de Ahorro a Largo Plazo Financia Europa. -/
  esSeguroIndividualFinanciaEuropa : Bool := false
  /-- [LIRPF 7.ñ] Se cumplen los demás requisitos de la disposición adicional vigésima sexta. -/
  cumpleRestoRequisitosDA26 : Bool := true
  /-- [LIRPF 7.p] Los trabajos se realizan para una empresa o entidad no residente en España o para un
  establecimiento permanente radicado en el extranjero. -/
  empresaNoResidenteOEPExtranjero : Bool := true
  /-- [LIRPF 7.p] En el territorio se aplica un impuesto de naturaleza idéntica o análoga. -/
  impuestoIdenticoOAnalog : Bool := true
  /-- [LIRPF 7.p] El territorio es un paraíso fiscal. -/
  paraisoFiscal : Bool := false
  /-- [LIRPF 7.p] El territorio tiene suscrito con España un convenio para evitar la doble imposición
  con cláusula de intercambio de información. -/
  convenioIntercambioInformacion : Bool := false
  /-- [LIRPF 7.p] La entidad destinataria de los trabajos está vinculada con la empleadora. -/
  entidadDestinatariaVinculada : Bool := false
  /-- [LIRPF 7.p] Se cumplen los requisitos del art. 16.5 del texto refundido de la Ley del Impuesto
  sobre Sociedades. -/
  cumpleRequisitosArt16_5LIS : Bool := true
  /-- [LIRPF 7.p] El contribuyente opta por el régimen de excesos del reglamento. -/
  optaPorRegimenDeExcesos : Bool := false
  /-- [LIRPF 7.q] La indemnización se estableció por los procedimientos del Real Decreto 429/1993. -/
  tramitadoProcedimientoRD429_1993 : Bool := true
  /-- [LIRPF 7.r] Gastos incurridos por entierro o sepelio. -/
  gastosEntierroSepelio : Centimos := 0
  /-- [LIRPF 7.t] El instrumento cubre exclusivamente el riesgo de incremento del tipo de interés
  variable. -/
  cubreSoloRiesgoIncrementoTipoInteresVariable : Bool := true
  /-- [LIRPF 7.t] El préstamo hipotecario se destina a la adquisición de la vivienda habitual. -/
  prestamoHipotecarioViviendaHabitual : Bool := true
  /-- [LIRPF 7.u] La indemnización compensa la privación de libertad en los supuestos de la Ley 46/1977
  o de la disposición adicional vigésima de la Ley 20/2022. -/
  indemnizacionAmnistiaOMemoriaDemocratica : Bool := true
  /-- [LIRPF 7.v] La renta vitalicia asegurada resulta de un plan individual de ahorro sistemático. -/
  resultaDePlanIndividualAhorroSistematico : Bool := true
  /-- [LIRPF 7.y] Ingreso Mínimo Vital percibido en el año. -/
  ingresoMinimoVital : Centimos := 0
  /-- [LIRPF 7.y] Rentas mínimas de inserción de las Comunidades Autónomas percibidas en el año. -/
  rentaMinimaInsercion : Centimos := 0
  /-- [LIRPF 7.y] Demás ayudas de las Comunidades Autónomas o de las entidades locales del párrafo
  primero. -/
  demasAyudasSociales : Centimos := 0
  deriving Repr, DecidableEq

/-! ## a) a c) prestaciones personales sin límite -/

/-- [LIRPF 7.a] Prestaciones públicas extraordinarias por actos de terrorismo y pensiones derivadas de
medallas y condecoraciones concedidas por actos de terrorismo: exentas por su importe íntegro. -/
def importeExentoPrestacionTerrorismo (r : Renta) : Centimos := r.importe

/-- [LIRPF 7.b] Ayudas de cualquier clase percibidas por los afectados por el virus de
inmunodeficiencia humana reguladas en el Real Decreto-ley 9/1993: exentas por su importe íntegro. -/
def importeExentoAyudaVIH (r : Renta) : Centimos := r.importe

/-- [LIRPF 7.c] Pensiones a quienes sufrieron lesiones o mutilaciones con ocasión o como consecuencia de
la Guerra Civil, por clases pasivas o por la legislación especial: exentas por su importe íntegro. -/
def importeExentoPensionGuerraCivil (r : Renta) : Centimos := r.importe

example : importeExentoPrestacionTerrorismo
    ({ supuesto := .prestacionTerrorismo, importe := euros 30000 }) = euros 30000 := by decide

example : importeExentoAyudaVIH ({ supuesto := .ayudaVIH, importe := euros 12000 }) = euros 12000 :=
  by decide

example : importeExentoPensionGuerraCivil
    ({ supuesto := .pensionGuerraCivil, importe := euros 9000 }) = euros 9000 := by decide

/-! ## d) indemnizaciones por daños personales -/

/-- [LIRPF 7.d] Indemnización de responsabilidad civil por daños personales: exenta «en la cuantía legal
o judicialmente reconocida», sin que el exceso quede cubierto por la letra. -/
def importeExentoDaniosPersonales (r : Renta) : Centimos :=
  minCentimos r.importe r.cuantiaLegalOJudicial

/-- [LIRPF 7.d] Indemnización por daños físicos o psíquicos satisfecha por la aseguradora del causante
que deriva de un acuerdo de mediación u otro medio adecuado de solución de controversias legalmente
establecido: exige tercero neutral y escritura pública, y solo alcanza hasta la cuantía del sistema de
valoración del anexo del texto refundido de la Ley sobre responsabilidad civil y seguro en la circulación
de vehículos a motor. -/
def importeExentoAcuerdoSolucionControversias (r : Renta) : Centimos :=
  if r.intervinoTerceroNeutral && r.elevadoAEscrituraPublica then
    minCentimos r.importe r.valoracionAnexoDanios
  else 0

/-- [LIRPF 7.d] Indemnización por daños personales de un contrato de seguro de accidentes: exenta hasta la
cuantía del sistema de valoración del anexo, salvo que las primas hubieran podido reducir la base
imponible o ser gasto deducible por la regla 1.ª del art. 30.2 LIRPF. -/
def importeExentoSeguroAccidente (r : Renta) : Centimos :=
  if r.primaPudoReducirBaseOGastoDeducible then 0
  else minCentimos r.importe r.valoracionAnexoDanios

example : importeExentoDaniosPersonales
    ({ supuesto := .responsabilidadCivilDaniosPersonales, importe := euros 50000, cuantiaLegalOJudicial := euros 30000 }) =
    euros 30000 := by decide

example : importeExentoDaniosPersonales
    ({ supuesto := .responsabilidadCivilDaniosPersonales, importe := euros 20000, cuantiaLegalOJudicial := euros 30000 }) =
    euros 20000 := by decide

example : importeExentoSeguroAccidente
    ({ supuesto := .seguroAccidente, importe := euros 20000, valoracionAnexoDanios := euros 25000 }) =
    euros 20000 := by decide

example : importeExentoSeguroAccidente
    ({ supuesto := .seguroAccidente, importe := euros 20000, valoracionAnexoDanios := euros 25000, primaPudoReducirBaseOGastoDeducible := true }) =
    0 := by decide

example : importeExentoAcuerdoSolucionControversias
    ({ supuesto := .acuerdoSolucionControversias, importe := euros 10000, valoracionAnexoDanios := euros 8000, intervinoTerceroNeutral := true, elevadoAEscrituraPublica := true }) =
    euros 8000 := by decide

example : importeExentoAcuerdoSolucionControversias
    ({ supuesto := .acuerdoSolucionControversias, importe := euros 10000, valoracionAnexoDanios := euros 8000, intervinoTerceroNeutral := true }) =
    0 := by decide

/-- [LIRPF 7.d] Sin tercero neutral o sin escritura pública no hay exención del acuerdo de mediación,
porque el texto exige ambos requisitos de forma cumulativa. -/
theorem acuerdoSinFormaNoExento (r : Renta)
    (h : r.intervinoTerceroNeutral = false ∨ r.elevadoAEscrituraPublica = false) :
    importeExentoAcuerdoSolucionControversias r = 0 := by
  rcases h with h | h
  · simp [importeExentoAcuerdoSolucionControversias, h]
  · cases r.intervinoTerceroNeutral <;>
      simp [importeExentoAcuerdoSolucionControversias, h]

/-- [LIRPF 7.d] La indemnización de responsabilidad civil por daños personales nunca excede de la cuantía
legal o judicialmente reconocida. -/
theorem daniosPersonalesAcotadosPorLaCuantiaReconocida (r : Renta) :
    importeExentoDaniosPersonales r ≤ r.cuantiaLegalOJudicial :=
  min_le_derecha r.importe r.cuantiaLegalOJudicial

/-- [LIRPF 7.d] El seguro de accidentes con primas que pudieron reducir la base o ser gasto deducible no
está exento en ninguna cuantía. -/
theorem seguroAccidenteConPrimaDeducibleNoExento (r : Renta)
    (h : r.primaPudoReducirBaseOGastoDeducible = true) : importeExentoSeguroAccidente r = 0 := by
  simp [importeExentoSeguroAccidente, h]

/-! ## e) indemnizaciones por despido o cese -/

/-- [LIRPF 7.e] Límite de la indemnización exenta por despido o cese antes del tope de 180.000 euros. El
primer párrafo exime la cuantía obligatoria del Estatuto de los Trabajadores, su normativa de desarrollo o
la normativa de ejecución de sentencias, sin que valga la establecida en virtud de convenio, pacto o
contrato; el acto de conciliación del art. 63 de la Ley 36/2011 no se considera convenio. El segundo
párrafo, «sin perjuicio de lo dispuesto en el párrafo anterior», manda que en los despidos colectivos y en
las extinciones del art. 52.c) por causas económicas, técnicas, organizativas, de producción o fuerza mayor
se exima hasta el límite obligatorio del despido improcedente, y esa regla prevalece sobre la exclusión de
lo pactado: la indemnización fijada en el acuerdo del período de consultas de un despido colectivo se exime
hasta el límite del despido improcedente, aunque no haya acto de conciliación del art. 63 de la Ley 36/2011.
-/
def limiteDespidoEstatuto (r : Renta) : Centimos :=
  if r.despidoColectivoOCausaObjetiva then r.limiteImprocedenteEstatuto
  else if r.porConvenioPactoOContrato && !r.conciliacionArt63LRJS then 0
  else r.limiteObligatorioEstatuto

/-- [LIRPF 7.e] Desvinculación efectiva del trabajador con la empresa, con la presunción de su falta
cuando vuelve a la misma empresa o a una vinculada en los tres años siguientes, salvo prueba en contrario
(art. 1 del Reglamento del IRPF). -/
def hayDesvinculacionEfectiva (r : Renta) : Bool :=
  !r.vuelveEnTresAnios || r.pruebaEnContrarioDesvinculacion

/-- [LIRPF 7.e] Importe exento de la indemnización por despido o cese: la cuantía obligatoria del
Estatuto —o el límite del despido improcedente en los supuestos del segundo párrafo—, nunca más de lo
percibido y con el tope de 180.000 euros, y solo si hay desvinculación efectiva. -/
def importeExentoDespido (r : Renta) : Centimos :=
  if hayDesvinculacionEfectiva r then
    minCentimos (minCentimos r.importe (limiteDespidoEstatuto r)) (euros 180000)
  else 0

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 150000, limiteObligatorioEstatuto := euros 33000 }) =
    euros 33000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 150000, limiteObligatorioEstatuto := euros 33000, limiteImprocedenteEstatuto := euros 150000, despidoColectivoOCausaObjetiva := true }) =
    euros 150000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 100000, limiteObligatorioEstatuto := euros 33000, limiteImprocedenteEstatuto := euros 100000, porConvenioPactoOContrato := true, despidoColectivoOCausaObjetiva := true }) =
    euros 100000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 100000, limiteObligatorioEstatuto := euros 33000, limiteImprocedenteEstatuto := euros 60000, porConvenioPactoOContrato := true, despidoColectivoOCausaObjetiva := true }) =
    euros 60000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 400000, limiteObligatorioEstatuto := euros 400000 }) =
    euros 180000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 50000, limiteObligatorioEstatuto := euros 50000, porConvenioPactoOContrato := true }) =
    0 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 50000, limiteObligatorioEstatuto := euros 50000, porConvenioPactoOContrato := true, conciliacionArt63LRJS := true }) =
    euros 50000 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 50000, limiteObligatorioEstatuto := euros 50000, vuelveEnTresAnios := true }) =
    0 := by decide

example : importeExentoDespido
    ({ supuesto := .indemnizacionDespido, importe := euros 50000, limiteObligatorioEstatuto := euros 50000, vuelveEnTresAnios := true, pruebaEnContrarioDesvinculacion := true }) =
    euros 50000 := by decide

/-- [LIRPF 7.e] El importe exento de la indemnización por despido o cese nunca supera los 180.000 euros,
cualquiera que sea la indemnización percibida y su título. -/
theorem despidoTopeCientoOchentaMil (r : Renta) :
    importeExentoDespido r ≤ euros 180000 := by
  unfold importeExentoDespido
  split
  · exact min_le_derecha _ _
  · exact Nat.zero_le _

/-- [LIRPF 7.e] Una indemnización pactada en convenio, pacto o contrato, no acordada en el acto de
conciliación del art. 63 de la Ley 36/2011, no está exenta. La conclusión exige que no sea un despido
colectivo ni una extinción del art. 52.c): en esos supuestos el segundo párrafo prevalece y exime hasta el
límite del despido improcedente. -/
theorem despidoPorConvenioNoExento (r : Renta)
    (hc : r.porConvenioPactoOContrato = true) (hj : r.conciliacionArt63LRJS = false)
    (hd : r.despidoColectivoOCausaObjetiva = false) :
    importeExentoDespido r = 0 := by
  have hl : limiteDespidoEstatuto r = 0 := by
    simp [limiteDespidoEstatuto, hc, hj, hd]
  unfold importeExentoDespido
  rw [hl]
  cases hayDesvinculacionEfectiva r <;>
    simp [min_cero, cero_min]

/-- [LIRPF 7.e] El acto de conciliación ante el servicio administrativo neutraliza la exclusión del
convenio: la indemnización se rige por el límite obligatorio del Estatuto —o por el del despido
improcedente si es un despido colectivo o una extinción del art. 52.c)—. -/
theorem conciliacionNeutralizaElConvenio (r : Renta) (hj : r.conciliacionArt63LRJS = true) :
    limiteDespidoEstatuto r =
      (if r.despidoColectivoOCausaObjetiva then r.limiteImprocedenteEstatuto
       else r.limiteObligatorioEstatuto) := by
  cases hc : r.porConvenioPactoOContrato <;> simp [limiteDespidoEstatuto, hj]

/-- [LIRPF 7.e] Si no hay desvinculación efectiva —el trabajador vuelve en los tres años siguientes y no
prueba lo contrario— la indemnización no está exenta. -/
theorem despidoSinDesvinculacionNoExento (r : Renta)
    (hv : r.vuelveEnTresAnios = true) (hp : r.pruebaEnContrarioDesvinculacion = false) :
    importeExentoDespido r = 0 := by
  simp [importeExentoDespido, hayDesvinculacionEfectiva, hv, hp]

/-- [LIRPF 7.e] En los despidos colectivos y en las extinciones del art. 52.c) por causas económicas,
técnicas, organizativas, de producción o fuerza mayor, el límite es el del despido improcedente y no el
general del primer párrafo, aunque la indemnización se haya fijado en convenio, pacto o contrato o en el
acuerdo del período de consultas. -/
theorem despidoColectivoUsaElLimiteImprocedente (r : Renta)
    (hd : r.despidoColectivoOCausaObjetiva = true) :
    limiteDespidoEstatuto r = r.limiteImprocedenteEstatuto := by
  simp [limiteDespidoEstatuto, hd]

/-! ## f) y g) incapacidad permanente y clases pasivas -/

/-- [LIRPF 7.f] Prestación de la Seguridad Social (o de las entidades que la sustituyen) por incapacidad
permanente absoluta o gran invalidez: exenta por su importe íntegro. -/
def importeExentoIncapacidadPermanente (r : Renta) : Centimos := r.importe

/-- [LIRPF 7.f] y [LIRPF 7.h] Prestación de una mutualidad de previsión social alternativa: el exento se
limita al importe de la prestación máxima que reconozca la Seguridad Social por el concepto que
corresponda, y el exceso tributa como rendimiento del trabajo. -/
def importeExentoMutualidadAlternativa (r : Renta) : Centimos :=
  if r.cumpleRequisitosMutualidadAlternativa then
    minCentimos r.importe r.prestacionMaximaSeguridadSocial
  else 0

/-- [LIRPF 7.f] y [LIRPF 7.h] Exceso de la prestación de la mutualidad sobre el límite exento, que tributa
como rendimiento del trabajo. En caso de concurrencia de prestaciones de la Seguridad Social y de la
mutualidad, el exceso se entiende producido en las de esta última. -/
def excesoMutualidadAlternativa (r : Renta) : Centimos :=
  r.importe - importeExentoMutualidadAlternativa r

/-- [LIRPF 7.g] Pensión por inutilidad o incapacidad permanente del régimen de clases pasivas: exenta solo
si la lesión o enfermedad inhabilitaba por completo para toda profesión u oficio. -/
def importeExentoPensionClasesPasivas (r : Renta) : Centimos :=
  if r.inhabilitaParaTodaProfesionUOficio then r.importe else 0

example : importeExentoMutualidadAlternativa
    ({ supuesto := .mutualidadIncapacidadPermanente, importe := euros 30000, prestacionMaximaSeguridadSocial := euros 24000 }) =
    euros 24000 := by decide

example : excesoMutualidadAlternativa
    ({ supuesto := .mutualidadIncapacidadPermanente, importe := euros 30000, prestacionMaximaSeguridadSocial := euros 24000 }) =
    euros 6000 := by decide

example : importeExentoMutualidadAlternativa
    ({ supuesto := .mutualidadPrestacionFamiliar, importe := euros 30000, prestacionMaximaSeguridadSocial := euros 24000, cumpleRequisitosMutualidadAlternativa := false }) =
    0 := by decide

example : importeExentoPensionClasesPasivas
    ({ supuesto := .pensionClasesPasivasInutilidad, importe := euros 18000, inhabilitaParaTodaProfesionUOficio := false }) =
    0 := by decide

/-- [LIRPF 7.g] La pensión de clases pasivas que no inhabilita por completo para toda profesión u oficio
no está exenta. -/
theorem clasesPasivasSinInhabilitacionNoExenta (r : Renta)
    (h : r.inhabilitaParaTodaProfesionUOficio = false) :
    importeExentoPensionClasesPasivas r = 0 := by
  simp [importeExentoPensionClasesPasivas, h]

/-- [LIRPF 7.f] Lo exento más el exceso de la prestación de la mutualidad reconstruye el importe percibido.
-/
theorem mutualidadExentoMasExceso (r : Renta) :
    importeExentoMutualidadAlternativa r + excesoMutualidadAlternativa r = r.importe := by
  unfold excesoMutualidadAlternativa
  refine Nat.add_sub_of_le ?_
  unfold importeExentoMutualidadAlternativa
  split
  · exact min_le_izquierda _ _
  · exact Nat.zero_le _

/-! ## h) prestaciones familiares -/

/-- [LIRPF 7.h] Prestaciones por maternidad o paternidad y familiares no contributivas de los capítulos VI
y VII del título II y del capítulo I del título VI de la Ley General de la Seguridad Social: exentas por su
importe íntegro. -/
def importeExentoMaternidadPaternidad (r : Renta) : Centimos := r.importe

/-- [LIRPF 7.h] Pensiones y haberes pasivos de orfandad y a favor de nietos y hermanos: exentos, pero los
nietos y hermanos han de ser menores de veintidós años o estar incapacitados para todo trabajo. La
exigencia de edad o incapacidad no alcanza a los hijos. -/
def importeExentoOrfandad (r : Renta) : Centimos :=
  if r.pensionANietosOHermanos && !r.menorDe22OIncapacitadoParaTodoTrabajo then 0 else r.importe

/-- [LIRPF 7.h] Retribución percibida durante los permisos por parto, adopción o guarda y paternidad por
los empleados públicos encuadrados en un régimen de Seguridad Social que no da derecho a la prestación:
exenta hasta el importe de la prestación máxima de la Seguridad Social. -/
def importeExentoPermisoEmpleadoPublico (r : Renta) : Centimos :=
  if r.regimenEmpleadoPublicoSinDerechoAPrestacion then
    minCentimos r.importe r.prestacionMaximaSeguridadSocial
  else 0

/-- [LIRPF 7.h] Demás prestaciones públicas por nacimiento, parto o adopción múltiple, adopción,
maternidad o paternidad, hijos a cargo y orfandad: exentas por su importe íntegro. -/
def importeExentoPrestacionPublicaNacimiento (r : Renta) : Centimos := r.importe

example : importeExentoOrfandad
    ({ supuesto := .pensionOrfandad, importe := euros 6000 }) = euros 6000 :=
  by decide

example : importeExentoOrfandad
    ({ supuesto := .pensionOrfandad, importe := euros 6000, pensionANietosOHermanos := true }) =
    euros 6000 := by decide

example : importeExentoOrfandad
    ({ supuesto := .pensionOrfandad, importe := euros 6000, pensionANietosOHermanos := true, menorDe22OIncapacitadoParaTodoTrabajo := false }) =
    0 := by decide

example : importeExentoPermisoEmpleadoPublico
    ({ supuesto := .retribucionPermisoEmpleadoPublico, importe := euros 9000, prestacionMaximaSeguridadSocial := euros 7000 }) =
    euros 7000 := by decide

example : importeExentoPermisoEmpleadoPublico
    ({ supuesto := .retribucionPermisoEmpleadoPublico, importe := euros 9000, prestacionMaximaSeguridadSocial := euros 7000, regimenEmpleadoPublicoSinDerechoAPrestacion := false }) =
    0 := by decide

/-- [LIRPF 7.h] La pensión a favor de un nieto o hermano que no es menor de veintidós años ni está
incapacitado para todo trabajo no está exenta, aunque la pensión de orfandad de un hijo sí lo esté. -/
theorem nietoMayorSinIncapacidadNoExento (r : Renta)
    (hn : r.pensionANietosOHermanos = true)
    (hi : r.menorDe22OIncapacitadoParaTodoTrabajo = false) : importeExentoOrfandad r = 0 := by
  simp [importeExentoOrfandad, hn, hi]

/-- [LIRPF 7.h] La retribución del permiso de un empleado público cuyo régimen sí da derecho a la
prestación por maternidad o paternidad no se exime por esta letra. -/
theorem permisoConDerechoAPrestacionNoExento (r : Renta)
    (h : r.regimenEmpleadoPublicoSinDerechoAPrestacion = false) :
    importeExentoPermisoEmpleadoPublico r = 0 := by
  simp [importeExentoPermisoEmpleadoPublico, h]

/-! ## i) acogimiento y estancias de personas con discapacidad -/

/-- [LIRPF 7.i] Prestaciones económicas percibidas de instituciones públicas por acogimiento de personas
con discapacidad, mayores de 65 años o menores, en cualquiera de sus modalidades: exentas por su importe
íntegro. Se excluye lo percibido de entidades privadas. -/
def importeExentoAcogimiento (r : Renta) : Centimos :=
  if r.percibidaDeInstitucionPublica then r.importe else 0

/-- [LIRPF 7.i] Ayudas públicas para financiar la estancia en residencias o centros de día de personas con
discapacidad igual o superior al 65 % o mayores de 65 años: exentas si el resto de sus rentas no excede del
doble del IPREM. -/
def importeExentoAyudaResidencia (r : Renta) (iprem : Centimos) : Centimos :=
  if r.beneficiarioDiscapacitadoOMayorDe65 then
    (if r.restoRentas ≤ aplicarPB iprem 20000 then r.importe else 0)
  else 0

example : importeExentoAcogimiento ({ supuesto := .prestacionAcogimiento, importe := euros 4000 }) =
    euros 4000 := by decide

example : importeExentoAcogimiento
    ({ supuesto := .prestacionAcogimiento, importe := euros 4000, percibidaDeInstitucionPublica := false }) =
    0 := by decide

example : importeExentoAyudaResidencia
    ({ supuesto := .ayudaResidenciaDiscapacitado, importe := euros 5000, restoRentas := euros 10000 }) (euros 6000) = euros 5000 := by decide

example : importeExentoAyudaResidencia
    ({ supuesto := .ayudaResidenciaDiscapacitado, importe := euros 5000, restoRentas := euros 13000 }) (euros 6000) = 0 := by decide

example : importeExentoAyudaResidencia
    ({ supuesto := .ayudaResidenciaDiscapacitado, importe := euros 5000, restoRentas := euros 10000, beneficiarioDiscapacitadoOMayorDe65 := false }) (euros 6000) = 0 := by decide

/-- [LIRPF 7.i] La ayuda de residencia no está exenta si el resto de rentas del beneficiario supera el
doble del IPREM. -/
theorem ayudaResidenciaRestoDeRentasAltoNoExenta (r : Renta) (iprem : Centimos)
    (h : aplicarPB iprem 20000 < r.restoRentas) :
    importeExentoAyudaResidencia r iprem = 0 := by
  unfold importeExentoAyudaResidencia
  split
  · simp [Nat.not_le.mpr h]
  · rfl

/-! ## j) becas -/

/-- [LIRPF 7.j] Becas públicas, de las entidades sin fines lucrativos del título II de la Ley 49/2002 y de
las fundaciones bancarias del título II de la Ley 26/2013 en su obra social, para cursar estudios reglados
en todos los niveles —en España o en el extranjero— o para investigación en el ámbito del Real Decreto
63/2006 y para funcionarios, personal de las Administraciones públicas y personal docente e investigador:
exentas por su importe íntegro en los términos reglamentarios. -/
def importeExentoBeca (r : Renta) : Centimos :=
  if r.becaPublicaOEntidadRegimenEspecial && r.finalidadBeca.cubierta then r.importe else 0

example : importeExentoBeca ({ supuesto := .beca, importe := euros 6000 }) = euros 6000 := by decide

example : importeExentoBeca
    ({ supuesto := .beca, importe := euros 6000, finalidadBeca := .investigacion }) =
    euros 6000 := by decide

example : importeExentoBeca
    ({ supuesto := .beca, importe := euros 6000, becaPublicaOEntidadRegimenEspecial := false }) =
    0 := by decide

example : importeExentoBeca
    ({ supuesto := .beca, importe := euros 6000, finalidadBeca := .otra }) = 0 :=
  by decide

/-- [LIRPF 7.j] Una beca que no es pública ni la concede una entidad del régimen especial no está exenta,
aunque se destine a estudios reglados. -/
theorem becaDeEntidadPrivadaNoExenta (r : Renta)
    (h : r.becaPublicaOEntidadRegimenEspecial = false) : importeExentoBeca r = 0 := by
  simp [importeExentoBeca, h]

/-- [LIRPF 7.j] Una beca de origen público destinada a una finalidad distinta del estudio reglado o de la
investigación no está exenta. -/
theorem becaDeFinalidadNoCubiertaNoExenta (r : Renta) (h : r.finalidadBeca = .otra) :
    importeExentoBeca r = 0 := by
  simp [importeExentoBeca, h, FinalidadBeca.cubierta]

/-! ## k) anualidades por alimentos -/

/-- [LIRPF 7.k] Anualidades por alimentos percibidas de los padres en virtud de convenio regulador del
art. 90 del Código Civil —o del convenio equivalente de las Comunidades Autónomas— aprobado por la
autoridad judicial, formalizado ante el letrado o letrada de la Administración de Justicia o en escritura
pública ante notario, así como las percibidas en virtud de decisión judicial en supuestos distintos:
exentas por su importe íntegro. Un acuerdo privado sin esos títulos no está exento. -/
def importeExentoAnualidadAlimentos (r : Renta) : Centimos :=
  if r.origenAnualidad.cubierto then r.importe else 0

example : importeExentoAnualidadAlimentos
    ({ supuesto := .anualidadAlimentos, importe := euros 12000, origenAnualidad := .convenioAprobadoPorAutoridadJudicial }) =
    euros 12000 := by decide

example : importeExentoAnualidadAlimentos
    ({ supuesto := .anualidadAlimentos, importe := euros 12000, origenAnualidad := .convenioEnEscrituraPublica }) =
    euros 12000 := by decide

example : importeExentoAnualidadAlimentos
    ({ supuesto := .anualidadAlimentos, importe := euros 12000, origenAnualidad := .decisionJudicial }) =
    euros 12000 := by decide

example : importeExentoAnualidadAlimentos
    ({ supuesto := .anualidadAlimentos, importe := euros 12000 }) =
    0 := by decide

/-- [LIRPF 7.k] La anualidad por alimentos pactada en un acuerdo privado sin aprobación judicial,
formalización ante el letrado de la Administración de Justicia ni escritura pública no está exenta. -/
theorem anualidadSinTituloNoExenta (r : Renta) (h : r.origenAnualidad = .sinFormalizar) :
    importeExentoAnualidadAlimentos r = 0 := by
  simp [importeExentoAnualidadAlimentos, h, OrigenAnualidad.cubierto]

/-! ## l) y m) premios y deportistas de alto nivel -/

/-- [LIRPF 7.l] Premios literarios, artísticos o científicos relevantes —con las condiciones
reglamentarias— y premios «Príncipe de Asturias» en sus distintas modalidades: exentos por su importe
íntegro. -/
def importeExentoPremio (r : Renta) : Centimos :=
  if r.clasePremio.cubierta then r.importe else 0

/-- [LIRPF 7.m] Ayudas de contenido económico a deportistas de alto nivel ajustadas a los programas de
preparación del Consejo Superior de Deportes con las federaciones deportivas españolas o con el Comité
Olímpico Español: exentas por su importe íntegro. -/
def importeExentoDeportistaAltoNivel (r : Renta) : Centimos :=
  if r.deportistaAltoNivel && r.ajustadaAProgramaConsejoSuperiorDeportes then r.importe else 0

example : importeExentoPremio
    ({ supuesto := .premio, importe := euros 30000, clasePremio := .principeDeAsturias }) =
    euros 30000 := by decide

example : importeExentoPremio
    ({ supuesto := .premio, importe := euros 30000, clasePremio := .relevante }) =
    euros 30000 := by decide

example : importeExentoPremio ({ supuesto := .premio, importe := euros 30000 }) = 0 := by decide

example : importeExentoDeportistaAltoNivel
    ({ supuesto := .ayudaDeportistaAltoNivel, importe := euros 9000 }) = euros 9000 := by decide

example : importeExentoDeportistaAltoNivel
    ({ supuesto := .ayudaDeportistaAltoNivel, importe := euros 9000, deportistaAltoNivel := false }) =
    0 := by decide

example : importeExentoDeportistaAltoNivel
    ({ supuesto := .ayudaDeportistaAltoNivel, importe := euros 9000, ajustadaAProgramaConsejoSuperiorDeportes := false }) =
    0 := by decide

/-- [LIRPF 7.m] Una ayuda a un deportista que no se ajusta al programa del Consejo Superior de Deportes no
está exenta aunque el perceptor sea deportista de alto nivel. -/
theorem deportistaSinProgramaNoExento (r : Renta)
    (h : r.ajustadaAProgramaConsejoSuperiorDeportes = false) :
    importeExentoDeportistaAltoNivel r = 0 := by
  simp [importeExentoDeportistaAltoNivel, h]

/-! ## n) desempleo en la modalidad de pago único -/

/-- [LIRPF 7.n] Prestación por desempleo en la modalidad de pago único del Real Decreto 1044/1985,
destinada a las finalidades y en los casos de esa norma, condicionada al mantenimiento de la acción,
participación o actividad durante cinco años. -/
def importeExentoDesempleoPagoUnico (r : Renta) (c : Criterios := {}) : Centimos :=
  if r.destinoPrevistoRDL1044 &&
      (!c.exencionPagoUnicoExigeMantenimiento || r.mantenimientoCincoAnios) then r.importe
  else 0

example : importeExentoDesempleoPagoUnico
    ({ supuesto := .desempleoPagoUnico, importe := euros 20000 }) =
    euros 20000 := by decide

example : importeExentoDesempleoPagoUnico
    ({ supuesto := .desempleoPagoUnico, importe := euros 20000, mantenimientoCincoAnios := false }) =
    0 := by decide

example : importeExentoDesempleoPagoUnico
    ({ supuesto := .desempleoPagoUnico, importe := euros 20000, mantenimientoCincoAnios := false }) ({ exencionPagoUnicoExigeMantenimiento := false }) =
    euros 20000 := by decide

example : importeExentoDesempleoPagoUnico
    ({ supuesto := .desempleoPagoUnico, importe := euros 20000, destinoPrevistoRDL1044 := false }) =
    0 := by decide

/-- [LIRPF 7.n] Con la lectura adoptada, la prestación por desempleo en pago único no está exenta si no se
mantiene la acción, participación o actividad durante cinco años. -/
theorem pagoUnicoSinMantenimientoNoExento (r : Renta) (h : r.mantenimientoCincoAnios = false) :
    importeExentoDesempleoPagoUnico r = 0 := by
  simp [importeExentoDesempleoPagoUnico, h]

/-- [LIRPF 7.n] Si las cantidades no se destinan a las finalidades del Real Decreto 1044/1985 tampoco hay
exención, con independencia del mantenimiento. -/
theorem pagoUnicoSinFinalidadNoExento (r : Renta) (h : r.destinoPrevistoRDL1044 = false) :
    importeExentoDesempleoPagoUnico r = 0 := by
  simp [importeExentoDesempleoPagoUnico, h]

/-! ## ñ) Planes de Ahorro a Largo Plazo -/

/-- [LIRPF DA26.1.c] Límite de primas o aportaciones anuales al Plan de Ahorro a Largo Plazo: 5.000 euros,
y 10.000 euros para los Seguros Individuales de Ahorro a Largo Plazo Financia Europa. La letra ñ) del
art. 7 condiciona la exención al cumplimiento de los requisitos de la disposición adicional vigésima
sexta. -/
def limiteAportacionAnualPlan (esFinanciaEuropa : Bool) : Centimos :=
  if esFinanciaEuropa then euros 10000 else euros 5000

/-- [LIRPF 7.ñ] Rendimientos positivos del capital mobiliario de los seguros de vida, depósitos y
contratos financieros que instrumentan un Plan de Ahorro a Largo Plazo: exentos si no hay disposición
alguna del capital antes de finalizar el plazo de cinco años desde su apertura y se cumplen los demás
requisitos de la disposición adicional vigésima sexta, incluido el límite de aportación anual. -/
def importeExentoPlanAhorroLargoPlazo (r : Renta) : Centimos :=
  if 5 ≤ r.aniosDesdeAperturaPlan && !r.huboDisposicionAntesDeCincoAnios &&
      r.cumpleRestoRequisitosDA26 &&
      r.aportacionAnualPlan ≤ limiteAportacionAnualPlan r.esSeguroIndividualFinanciaEuropa then
    r.importe
  else 0

example : limiteAportacionAnualPlan false = euros 5000 := by decide

example : limiteAportacionAnualPlan true = euros 10000 := by decide

example : importeExentoPlanAhorroLargoPlazo
    ({ supuesto := .rendimientoPlanAhorroLargoPlazo, importe := euros 1200, aniosDesdeAperturaPlan := 5, aportacionAnualPlan := euros 5000 }) =
    euros 1200 := by decide

example : importeExentoPlanAhorroLargoPlazo
    ({ supuesto := .rendimientoPlanAhorroLargoPlazo, importe := euros 1200, aniosDesdeAperturaPlan := 4, aportacionAnualPlan := euros 5000 }) =
    0 :=
  by decide

example : importeExentoPlanAhorroLargoPlazo
    ({ supuesto := .rendimientoPlanAhorroLargoPlazo, importe := euros 1200, aniosDesdeAperturaPlan := 6, huboDisposicionAntesDeCincoAnios := true, aportacionAnualPlan := euros 5000 }) =
    0 := by decide

example : importeExentoPlanAhorroLargoPlazo
    ({ supuesto := .rendimientoPlanAhorroLargoPlazo, importe := euros 1200, aniosDesdeAperturaPlan := 6, aportacionAnualPlan := euros 6000 }) =
    0 :=
  by decide

example : importeExentoPlanAhorroLargoPlazo
    ({ supuesto := .rendimientoPlanAhorroLargoPlazo, importe := euros 1200, aniosDesdeAperturaPlan := 6, esSeguroIndividualFinanciaEuropa := true, aportacionAnualPlan := euros 6000 }) =
    euros 1200 := by decide

/-- [LIRPF 7.ñ] Si el contribuyente dispone del capital antes de cinco años, los rendimientos positivos del
plan no están exentos. -/
theorem planConDisposicionAnticipadaNoExento (r : Renta)
    (h : r.huboDisposicionAntesDeCincoAnios = true) :
    importeExentoPlanAhorroLargoPlazo r = 0 := by
  simp [importeExentoPlanAhorroLargoPlazo, h]

/-- [LIRPF 7.ñ] Antes de transcurrir cinco años desde la apertura no hay exención de los rendimientos del
plan. -/
theorem planAntesDeCincoAniosNoExento (r : Renta) (h : r.aniosDesdeAperturaPlan < 5) :
    importeExentoPlanAhorroLargoPlazo r = 0 := by
  simp [importeExentoPlanAhorroLargoPlazo, Nat.not_le.mpr h]

/-- [LIRPF 7.ñ] Una aportación anual superior al límite de la letra c) de la disposición adicional vigésima
sexta impide la exención. -/
theorem planConAportacionExcesivaNoExento (r : Renta)
    (h : limiteAportacionAnualPlan r.esSeguroIndividualFinanciaEuropa < r.aportacionAnualPlan) :
    importeExentoPlanAhorroLargoPlazo r = 0 := by
  unfold importeExentoPlanAhorroLargoPlazo
  simp [Nat.not_le.mpr h]

/-! ## o) misiones internacionales de paz o humanitarias -/

/-- [LIRPF 7.o] Gratificaciones extraordinarias satisfechas por el Estado español por la participación en
misiones internacionales de paz o humanitarias: exentas por su importe íntegro. -/
def importeExentoGratificacionMision (r : Renta) : Centimos := r.importe

example : importeExentoGratificacionMision
    ({ supuesto := .gratificacionMisionInternacional, importe := euros 3000 }) =
    euros 3000 := by decide

/-! ## p) trabajos efectivamente realizados en el extranjero -/

/-- [LIRPF 7.p] Requisito del apartado 1.º: los trabajos se realizan para una empresa o entidad no
residente en España o para un establecimiento permanente radicado en el extranjero; si la entidad
destinataria está vinculada con la empleadora, han de cumplirse los requisitos del art. 16.5 del texto
refundido de la Ley del Impuesto sobre Sociedades. -/
def cumpleRequisitoDestinatarioExtranjero (r : Renta) : Bool :=
  r.empresaNoResidenteOEPExtranjero &&
    (!r.entidadDestinatariaVinculada || r.cumpleRequisitosArt16_5LIS)

/-- [LIRPF 7.p] Requisito del apartado 2.º: en el territorio se aplica un impuesto de naturaleza idéntica o
análoga y no es paraíso fiscal, o bien existe convenio para evitar la doble imposición con cláusula de
intercambio de información. -/
def cumpleRequisitoPaisExtranjero (r : Renta) : Bool :=
  (r.impuestoIdenticoOAnalog && !r.paraisoFiscal) || r.convenioIntercambioInformacion

/-- [LIRPF 7.p] Rendimientos del trabajo por trabajos efectivamente realizados en el extranjero: exentos
hasta 60.100 euros anuales si se cumplen los dos requisitos, y sin exención si el contribuyente opta por el
régimen de excesos, con el que la exención es incompatible.

El campo `importe` de la renta es, para esta letra, la retribución devengada durante los días de estancia
o de trabajo efectivo en el extranjero —no el salario anual—, porque el precepto exime «las retribuciones
devengadas durante los días de estancia en el extranjero» y el art. 6.2 del Reglamento del IRPF (Real
Decreto 439/2007, de 30 de marzo, `fuentes/es/BOE-A-2007-6820.md`) manda tomar «los días que efectivamente
el trabajador ha estado desplazado en el extranjero, así como las retribuciones específicas correspondientes
a los servicios prestados en el extranjero». -/
def importeExentoTrabajoExtranjero (r : Renta) : Centimos :=
  if cumpleRequisitoDestinatarioExtranjero r && cumpleRequisitoPaisExtranjero r &&
      !r.optaPorRegimenDeExcesos then
    minCentimos r.importe (euros 60100)
  else 0

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000 }) =
    euros 60100 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 40000 }) =
    euros 40000 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000, optaPorRegimenDeExcesos := true }) =
    0 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000, paraisoFiscal := true }) =
    0 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000, paraisoFiscal := true, convenioIntercambioInformacion := true }) =
    euros 60100 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000, empresaNoResidenteOEPExtranjero := false }) =
    0 := by decide

example : importeExentoTrabajoExtranjero
    ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000, entidadDestinatariaVinculada := true, cumpleRequisitosArt16_5LIS := false }) =
    0 := by decide

/-- [LIRPF 7.p] El importe exento por trabajos realizados en el extranjero nunca supera los 60.100 euros
anuales. -/
theorem trabajoExtranjeroTopeSesentaMilCien (r : Renta) :
    importeExentoTrabajoExtranjero r ≤ euros 60100 := by
  unfold importeExentoTrabajoExtranjero
  split
  · exact min_le_derecha _ _
  · exact Nat.zero_le _

/-- [LIRPF 7.p] La exención es incompatible con el régimen de excesos: quien opta por él no tiene exención
por esta letra. -/
theorem extranjeroConExcesosNoExento (r : Renta) (h : r.optaPorRegimenDeExcesos = true) :
    importeExentoTrabajoExtranjero r = 0 := by
  simp [importeExentoTrabajoExtranjero, h]

/-- [LIRPF 7.p] La existencia de convenio con cláusula de intercambio de información satisface por sí sola
el requisito del territorio, aunque el país sea paraíso fiscal. -/
theorem convenioSalvaElRequisitoDePais (r : Renta)
    (h : r.convenioIntercambioInformacion = true) : cumpleRequisitoPaisExtranjero r = true := by
  simp [cumpleRequisitoPaisExtranjero, h]

/-- [LIRPF 7.p] Sin convenio, un territorio con impuesto idéntico o análogo que sea paraíso fiscal no
satisface el requisito del apartado 2.º. -/
theorem paraisoFiscalSinConvenioNoCumple (r : Renta)
    (hp : r.paraisoFiscal = true) (hc : r.convenioIntercambioInformacion = false) :
    cumpleRequisitoPaisExtranjero r = false := by
  simp [cumpleRequisitoPaisExtranjero, hp, hc]

/-- [LIRPF 7.p] Un rendimiento de trabajo que no procede de una empresa no residente ni de un
establecimiento permanente en el extranjero no está exento. -/
theorem trabajoExtranjeroSinDestinatarioNoExento (r : Renta)
    (h : r.empresaNoResidenteOEPExtranjero = false) :
    importeExentoTrabajoExtranjero r = 0 := by
  simp [importeExentoTrabajoExtranjero, cumpleRequisitoDestinatarioExtranjero, h]

/-! ## q) a t) indemnizaciones y ayudas con requisito de procedencia -/

/-- [LIRPF 7.q] Indemnizaciones satisfechas por las Administraciones públicas por daños personales como
consecuencia del funcionamiento de los servicios públicos, establecidas por los procedimientos del Real
Decreto 429/1993: exentas por su importe íntegro. -/
def importeExentoResponsabilidadPatrimonial (r : Renta) : Centimos :=
  if r.tramitadoProcedimientoRD429_1993 then r.importe else 0

/-- [LIRPF 7.r] Prestaciones percibidas por entierro o sepelio: exentas con el límite del importe total de
los gastos incurridos. -/
def importeExentoEntierroSepelio (r : Renta) : Centimos :=
  minCentimos r.importe r.gastosEntierroSepelio

/-- [LIRPF 7.s] Ayudas económicas reguladas en el art. 2 de la Ley 14/2002, de 5 de junio (hepatitis C):
exentas por su importe íntegro. -/
def importeExentoHepatitisC (r : Renta) : Centimos := r.importe

/-- [LIRPF 7.t] Rentas derivadas de los instrumentos de cobertura que cubran exclusivamente el riesgo de
incremento del tipo de interés variable de los préstamos hipotecarios destinados a la adquisición de la
vivienda habitual: exentas por su importe íntegro. -/
def importeExentoInstrumentoCobertura (r : Renta) : Centimos :=
  if r.cubreSoloRiesgoIncrementoTipoInteresVariable && r.prestamoHipotecarioViviendaHabitual then
    r.importe
  else 0

example : importeExentoEntierroSepelio
    ({ supuesto := .prestacionEntierroSepelio, importe := euros 8000, gastosEntierroSepelio := euros 6500 }) =
    euros 6500 := by decide

example : importeExentoEntierroSepelio
    ({ supuesto := .prestacionEntierroSepelio, importe := euros 8000, gastosEntierroSepelio := euros 9000 }) =
    euros 8000 := by decide

example : importeExentoResponsabilidadPatrimonial
    ({ supuesto := .indemnizacionResponsabilidadPatrimonial, importe := euros 20000, tramitadoProcedimientoRD429_1993 := false }) =
    0 := by decide

example : importeExentoInstrumentoCobertura
    ({ supuesto := .instrumentoCoberturaTipoInteres, importe := euros 3000, cubreSoloRiesgoIncrementoTipoInteresVariable := false }) =
    0 := by decide

example : importeExentoHepatitisC ({ supuesto := .ayudaHepatitisC, importe := euros 12000 }) =
    euros 12000 := by decide

/-- [LIRPF 7.r] La prestación por entierro o sepelio nunca excede de los gastos incurridos. -/
theorem entierroAcotadoPorLosGastos (r : Renta) :
    importeExentoEntierroSepelio r ≤ r.gastosEntierroSepelio :=
  min_le_derecha r.importe r.gastosEntierroSepelio

/-- [LIRPF 7.t] Un instrumento de cobertura que no cubre exclusivamente el riesgo de incremento del tipo de
interés variable no está exento por esta letra. -/
theorem coberturaNoExclusivaNoExenta (r : Renta)
    (h : r.cubreSoloRiesgoIncrementoTipoInteresVariable = false) :
    importeExentoInstrumentoCobertura r = 0 := by
  simp [importeExentoInstrumentoCobertura, h]

/-! ## u) a x) privación de libertad, PIAS, discapacidad y dependencia -/

/-- [LIRPF 7.u] Indemnizaciones previstas en la legislación del Estado y de las Comunidades Autónomas para
compensar la privación de libertad en establecimientos penitenciarios por los supuestos de la Ley 46/1977
y las de la disposición adicional vigésima de la Ley 20/2022: exentas por su importe íntegro. -/
def importeExentoPrivacionLibertad (r : Renta) : Centimos :=
  if r.indemnizacionAmnistiaOMemoriaDemocratica then r.importe else 0

/-- [LIRPF 7.v] Rentas puestas de manifiesto al constituir rentas vitalicias aseguradas resultantes de los
planes individuales de ahorro sistemático de la disposición adicional tercera: exentas por su importe
íntegro. -/
def importeExentoRentaVitaliciaPIAS (r : Renta) : Centimos :=
  if r.resultaDePlanIndividualAhorroSistematico then r.importe else 0

/-- [LIRPF 7.w] Rendimientos del trabajo derivados de las prestaciones en forma de renta de personas con
discapacidad correspondientes a las aportaciones del art. 53 y a los patrimonios protegidos de la
disposición adicional decimoctava: exentos hasta tres veces el IPREM. -/
def importeExentoPrestacionDiscapacidad (r : Renta) (iprem : Centimos) : Centimos :=
  minCentimos r.importe (aplicarPB iprem 30000)

/-- [LIRPF 7.x] Prestaciones económicas públicas vinculadas al servicio de cuidados en el entorno familiar,
de asistencia personal y de cuidados y apoyos en viviendas de la Ley 39/2006: exentas por su importe
íntegro. -/
def importeExentoDependencia (r : Renta) : Centimos := r.importe

example : importeExentoPrestacionDiscapacidad
    ({ supuesto := .prestacionDiscapacidadEnRenta, importe := euros 25000 }) (euros 6000) = euros 18000 := by decide

example : importeExentoPrestacionDiscapacidad
    ({ supuesto := .prestacionDiscapacidadEnRenta, importe := euros 15000 }) (euros 6000) = euros 15000 := by decide

example : importeExentoPrivacionLibertad
    ({ supuesto := .indemnizacionPrivacionLibertad, importe := euros 10000, indemnizacionAmnistiaOMemoriaDemocratica := false }) =
    0 := by decide

example : importeExentoRentaVitaliciaPIAS
    ({ supuesto := .rentaVitaliciaPIAS, importe := euros 10000, resultaDePlanIndividualAhorroSistematico := false }) =
    0 := by decide

example : importeExentoDependencia ({ supuesto := .prestacionDependencia, importe := euros 4000 }) =
    euros 4000 := by decide

/-- [LIRPF 7.w] La exención de la prestación en forma de renta por discapacidad no supera tres veces el
IPREM. -/
theorem prestacionDiscapacidadAcotadaPorElIprem (r : Renta) (iprem : Centimos) :
    importeExentoPrestacionDiscapacidad r iprem ≤ aplicarPB iprem 30000 :=
  min_le_derecha r.importe (aplicarPB iprem 30000)

/-- [LIRPF 7.w] Con un IPREM de 6.000 euros el límite de la letra es de 18.000 euros. -/
example : aplicarPB (euros 6000) 30000 = euros 18000 := by decide

/-! ## y) Ingreso Mínimo Vital, rentas mínimas y ayudas asistenciales -/

/-- [LIRPF 7.y] Límite conjunto anual de 1,5 veces el IPREM para el Ingreso Mínimo Vital, las rentas mínimas
de inserción y las demás ayudas de las Comunidades Autónomas y de las entidades locales del párrafo
primero. -/
def limiteConjuntoAyudasAsistenciales (iprem : Centimos) : Centimos :=
  aplicarPB iprem 15000

/-- [LIRPF 7.y] Importe exento de las ayudas del párrafo primero, calculado sobre el conjunto anual
percibido: con la lectura adoptada, el límite de 1,5 veces el IPREM alcanza al Ingreso Mínimo Vital, a la
renta mínima de inserción y a las demás ayudas; con la alternativa, el Ingreso Mínimo Vital queda fuera del
cómputo. -/
def importeExentoAyudasAsistenciales (imv rentaMinima demasAyudas : Centimos) (iprem : Centimos)
    (c : Criterios := {}) : Centimos :=
  let asistencial := rentaMinima + demasAyudas
  if c.limiteSieteYComprendeIMV then
    minCentimos (imv + asistencial) (limiteConjuntoAyudasAsistenciales iprem)
  else imv + minCentimos asistencial (limiteConjuntoAyudasAsistenciales iprem)

example : limiteConjuntoAyudasAsistenciales (euros 6000) = euros 9000 := by decide

example : importeExentoAyudasAsistenciales (euros 5000) (euros 2000) 0 (euros 6000) = euros 7000 :=
  by decide

example : importeExentoAyudasAsistenciales (euros 8000) (euros 2000) 0 (euros 6000) = euros 9000 :=
  by decide

example : importeExentoAyudasAsistenciales (euros 8000) (euros 4000) 0 (euros 6000) = euros 9000 :=
  by decide

/-- [LIRPF 7.y] Las dos lecturas del límite conjunto dan importes distintos cuando el Ingreso Mínimo Vital y
las demás ayudas superan el límite: 9.000 euros con el límite sobre todo el conjunto y 12.000 euros dejando
fuera el Ingreso Mínimo Vital. -/
theorem criterioSieteYCambiaElResultado :
    importeExentoAyudasAsistenciales (euros 8000) (euros 4000) 0 (euros 6000)
        ({ limiteSieteYComprendeIMV := true }) ≠
      importeExentoAyudasAsistenciales (euros 8000) (euros 4000) 0 (euros 6000)
        ({ limiteSieteYComprendeIMV := false }) := by
  decide

/-- [LIRPF 7.y] Con la lectura adoptada, lo exento nunca supera 1,5 veces el IPREM. -/
theorem ayudasAsistencialesAcotadasPorElIprem (imv rentaMinima demasAyudas iprem : Centimos) :
    importeExentoAyudasAsistenciales imv rentaMinima demasAyudas iprem
      ({ limiteSieteYComprendeIMV := true }) ≤ limiteConjuntoAyudasAsistenciales iprem := by
  simp [importeExentoAyudasAsistenciales, limiteConjuntoAyudasAsistenciales, min_le_derecha]

/-- [LIRPF 7.y] Lo exento de las ayudas del párrafo primero nunca supera el importe conjunto percibido. -/
theorem ayudasAsistencialesAcotadasPorLoPercibido (imv rentaMinima demasAyudas iprem : Centimos) :
    importeExentoAyudasAsistenciales imv rentaMinima demasAyudas iprem ≤
      imv + (rentaMinima + demasAyudas) := by
  unfold importeExentoAyudasAsistenciales
  split
  · exact min_le_izquierda _ _
  · exact Nat.add_le_add_left (min_le_izquierda _ _) imv

/-- [LIRPF 7.y] Ayudas a las víctimas de delitos violentos de la Ley 35/1995 y a las víctimas de violencia
de género de la Ley Orgánica 1/2004, y demás ayudas públicas satisfechas a víctimas de violencia de género
por tal condición: exentas por su importe íntegro, sin el límite del párrafo primero. -/
def importeExentoAyudaVictima (r : Renta) : Centimos := r.importe

example : importeExentoAyudaVictima
    ({ supuesto := .ayudaVictimaViolenciaGenero, importe := euros 30000 }) =
    euros 30000 := by decide

example : importeExentoAyudaVictima
    ({ supuesto := .ayudaVictimaDelitoViolento, importe := euros 30000 }) = euros 30000 := by decide

/-! ## z) prestaciones y ayudas familiares -/

/-- [LIRPF 7.z] Prestaciones y ayudas familiares percibidas de cualquiera de las Administraciones públicas,
vinculadas a nacimiento, adopción, acogimiento o cuidado de hijos menores: exentas por su importe íntegro.
-/
def importeExentoPrestacionFamiliar (r : Renta) : Centimos := r.importe

example : importeExentoPrestacionFamiliar
    ({ supuesto := .prestacionFamiliar, importe := euros 1200 }) =
    euros 1200 := by decide

/-! ## La regla del art. 7 completa -/

/-- Importe exento de una renta según el art. 7 LIRPF. Despacha por la letra aplicable y aplica los
límites, requisitos y exclusiones de cada una; las rentas no comprendidas en la enumeración no están
exentas. -/
def importeExento (r : Renta) (iprem : Centimos) (c : Criterios := {}) : Centimos :=
  match r.supuesto with
  | .prestacionTerrorismo => importeExentoPrestacionTerrorismo r
  | .ayudaVIH => importeExentoAyudaVIH r
  | .pensionGuerraCivil => importeExentoPensionGuerraCivil r
  | .responsabilidadCivilDaniosPersonales => importeExentoDaniosPersonales r
  | .acuerdoSolucionControversias => importeExentoAcuerdoSolucionControversias r
  | .seguroAccidente => importeExentoSeguroAccidente r
  | .indemnizacionDespido => importeExentoDespido r
  | .prestacionSeguridadSocialIPA => importeExentoIncapacidadPermanente r
  | .mutualidadIncapacidadPermanente => importeExentoMutualidadAlternativa r
  | .pensionClasesPasivasInutilidad => importeExentoPensionClasesPasivas r
  | .prestacionMaternidadPaternidad => importeExentoMaternidadPaternidad r
  | .pensionOrfandad => importeExentoOrfandad r
  | .mutualidadPrestacionFamiliar => importeExentoMutualidadAlternativa r
  | .retribucionPermisoEmpleadoPublico => importeExentoPermisoEmpleadoPublico r
  | .prestacionPublicaNacimiento => importeExentoPrestacionPublicaNacimiento r
  | .prestacionAcogimiento => importeExentoAcogimiento r
  | .ayudaResidenciaDiscapacitado => importeExentoAyudaResidencia r iprem
  | .beca => importeExentoBeca r
  | .anualidadAlimentos => importeExentoAnualidadAlimentos r
  | .premio => importeExentoPremio r
  | .ayudaDeportistaAltoNivel => importeExentoDeportistaAltoNivel r
  | .desempleoPagoUnico => importeExentoDesempleoPagoUnico r c
  | .rendimientoPlanAhorroLargoPlazo => importeExentoPlanAhorroLargoPlazo r
  | .gratificacionMisionInternacional => importeExentoGratificacionMision r
  | .rendimientoTrabajoExtranjero => importeExentoTrabajoExtranjero r
  | .indemnizacionResponsabilidadPatrimonial => importeExentoResponsabilidadPatrimonial r
  | .prestacionEntierroSepelio => importeExentoEntierroSepelio r
  | .ayudaHepatitisC => importeExentoHepatitisC r
  | .instrumentoCoberturaTipoInteres => importeExentoInstrumentoCobertura r
  | .indemnizacionPrivacionLibertad => importeExentoPrivacionLibertad r
  | .rentaVitaliciaPIAS => importeExentoRentaVitaliciaPIAS r
  | .prestacionDiscapacidadEnRenta => importeExentoPrestacionDiscapacidad r iprem
  | .prestacionDependencia => importeExentoDependencia r
  | .ayudasAsistenciales =>
    importeExentoAyudasAsistenciales r.ingresoMinimoVital r.rentaMinimaInsercion r.demasAyudasSociales
      iprem c
  | .ayudaVictimaDelitoViolento => importeExentoAyudaVictima r
  | .ayudaVictimaViolenciaGenero => importeExentoAyudaVictima r
  | .prestacionFamiliar => importeExentoPrestacionFamiliar r
  | .otro => 0

/-- ¿Está exenta la renta a efectos del art. 7 LIRPF? Es exenta cuando su importe exento es positivo. -/
def Exenta (r : Renta) (iprem : Centimos) (c : Criterios := {}) : Prop :=
  0 < importeExento r iprem c

instance (r : Renta) (iprem : Centimos) (c : Criterios) : Decidable (Exenta r iprem c) :=
  inferInstanceAs (Decidable (0 < importeExento r iprem c))

/-- Importe exento de una renta no comprendida en el art. 7: cero. -/
theorem otroNoExento (r : Renta) (h : r.supuesto = .otro) (iprem : Centimos) (c : Criterios) :
    importeExento r iprem c = 0 := by
  simp [importeExento, h]

/-- [LIRPF 7.e] Sin indemnización percibida no hay exención por despido o cese. -/
theorem despidoSinImporteNoExento (r : Renta) (h : r.importe = 0) :
    importeExentoDespido r = 0 := by
  simp [importeExentoDespido, h, cero_min]

/-- [LIRPF 7.r] Una prestación por entierro o sepelio sin gastos no está exenta. -/
theorem entierroSinGastosNoExento (r : Renta) (h : r.gastosEntierroSepelio = 0) :
    importeExentoEntierroSepelio r = 0 := by
  simp [importeExentoEntierroSepelio, h, min_cero]

example : Exenta ({ supuesto := .prestacionTerrorismo, importe := euros 1000 }) 0 := by decide

example : Exenta
    ({ supuesto := .prestacionEntierroSepelio, importe := euros 1000, gastosEntierroSepelio := euros 1000 }) 0 := by decide

example : ¬ Exenta
    ({ supuesto := .prestacionEntierroSepelio, importe := euros 1000 }) 0 := by decide

example : ¬ Exenta ({ supuesto := .otro, importe := euros 1000 }) 0 := by decide

example : importeExento
    ({ supuesto := .indemnizacionDespido, importe := euros 400000, limiteObligatorioEstatuto := euros 400000 }) 0 = euros 180000 := by decide

example : importeExento ({ supuesto := .rendimientoTrabajoExtranjero, importe := euros 90000 }) 0 =
    euros 60100 := by decide

example : importeExento ({ supuesto := .prestacionDiscapacidadEnRenta, importe := euros 25000 })
    (euros 6000) = euros 18000 := by decide

example : importeExento
    ({ supuesto := .ayudasAsistenciales, ingresoMinimoVital := euros 8000, rentaMinimaInsercion := euros 4000 }) (euros 6000) = euros 9000 := by decide

example : importeExento ({ supuesto := .ayudaVictimaViolenciaGenero, importe := euros 30000 })
    (euros 6000) = euros 30000 := by decide

/-- [LIRPF 7.d] La indemnización de responsabilidad civil limitada por la cuantía reconocida no cambia al
pasar por el despacho general del art. 7. -/
theorem despachoDaniosPersonales (r : Renta) (iprem : Centimos) (c : Criterios)
    (h : r.supuesto = .responsabilidadCivilDaniosPersonales) :
    importeExento r iprem c = minCentimos r.importe r.cuantiaLegalOJudicial := by
  simp [importeExento, importeExentoDaniosPersonales, h]

/-! ## Disposición adicional decimonovena. Ayudas e indemnizaciones por privación de libertad -/

/-- [LIRPF DA19.1] Período de las declaraciones cuyas cantidades dan derecho a la ayuda del 15 %: del 1 de
enero de 1999 al 31 de diciembre de 2005. -/
def EnPeriodoDA19 (anio : Nat) : Prop := 1999 ≤ anio ∧ anio ≤ 2005

instance (anio : Nat) : Decidable (EnPeriodoDA19 anio) :=
  inferInstanceAs (Decidable (1999 ≤ anio ∧ anio ≤ 2005))

/-- [LIRPF DA19.1] Ayuda del 15 % de las cantidades consignadas en la declaración del IRPF por
indemnizaciones por privación de libertad en los supuestos de la Ley 46/1977. -/
def importeAyudaDA19 (cantidadesConsignadas : Centimos) : Centimos :=
  aplicarPorcentaje cantidadesConsignadas 15

/-- [LIRPF DA19.1] Si el beneficiario hubiera fallecido, el derecho a la ayuda corresponde a sus herederos,
que podrán solicitarla. -/
def legitimadoParaSolicitarAyudaDA19 (_beneficiarioFallecido : Bool) : Bool :=
  true

example : EnPeriodoDA19 1999 := by decide

example : EnPeriodoDA19 2005 := by decide

example : ¬ EnPeriodoDA19 1998 := by decide

example : ¬ EnPeriodoDA19 2006 := by decide

example : importeAyudaDA19 (euros 1000) = euros 150 := by decide

example : importeAyudaDA19 333 = 49 := by decide

/-- [LIRPF DA19.1] La ayuda es del 15 % de lo consignado, no del importe íntegro de la indemnización. -/
theorem ayudaDA19EsElQuincePorCiento (base : Centimos) :
    importeAyudaDA19 base = base * 15 / 100 := by
  simp [importeAyudaDA19, aplicarPorcentaje]

/-- [LIRPF DA19.1] Un período impositivo anterior a 1999 no genera derecho a la ayuda. -/
theorem periodoDA19Excluye (anio : Nat) (h : anio < 1999) : ¬ EnPeriodoDA19 anio := by
  simp [EnPeriodoDA19]
  omega

/-- [LIRPF DA19.3] Las indemnizaciones por privación de libertad imputables al período impositivo 2006 están
exentas en dicho período. -/
def exentaIndemnizacionAnio2006 (anio : Nat) : Bool :=
  anio == 2006

example : exentaIndemnizacionAnio2006 2006 = true := by decide

example : exentaIndemnizacionAnio2006 2007 = false := by decide

/-- [LIRPF DA19.4] Las indemnizaciones previstas en la disposición adicional vigésima de la Ley 20/2022, de
19 de octubre, de Memoria Democrática están exentas. -/
def ExentaIndemnizacionMemoriaDemocratica (esDeLaDA20Ley20_2022 : Bool) : Prop :=
  esDeLaDA20Ley20_2022 = true

instance (b : Bool) : Decidable (ExentaIndemnizacionMemoriaDemocratica b) :=
  inferInstanceAs (Decidable (b = true))

example : ExentaIndemnizacionMemoriaDemocratica true := by decide

example : ¬ ExentaIndemnizacionMemoriaDemocratica false := by decide

/-- [LIRPF DA19.4] La exención de la disposición adicional decimonovena cubre las indemnizaciones de la
disposición adicional vigésima de la Ley 20/2022 sin límite de cuantía: lo exento es el importe íntegro. -/
theorem memoriaDemocraticaExentaSinLimite (importe : Centimos) :
    importeExento ({ supuesto := .indemnizacionPrivacionLibertad, importe := importe })
        (0 : Centimos) {} = importe := by
  rfl

/-! ## Disposición adicional cuadragésima tercera. Rentas del deudor en procedimientos concursales -/

/-- [LIRPF DA43] Procedimiento por el que se ponen de manifiesto las rentas del deudor. -/
inductive ProcedimientoConcursal where
  /-- Convenio aprobado judicialmente conforme a la Ley 22/2003, de 9 de julio, Concursal. -/
  | convenioAprobadoJudicialmente
  /-- Acuerdo de refinanciación judicialmente homologado (art. 71 bis y disposición adicional cuarta de la
  Ley 22/2003). -/
  | acuerdoRefinanciacionHomologado
  /-- Acuerdo extrajudicial de pagos del título X de la Ley 22/2003. -/
  | acuerdoExtrajudicialDePagos
  /-- Exoneración del pasivo insatisfecho del art. 178 bis de la Ley 22/2003. -/
  | exoneracionPasivoInsatisfecho
  /-- Ninguno de los anteriores. -/
  | ninguno
  deriving Repr, DecidableEq

/-- ¿El procedimiento está comprendido en la disposición adicional cuadragésima tercera? -/
def ProcedimientoConcursal.cubierto : ProcedimientoConcursal → Bool
  | .convenioAprobadoJudicialmente => true
  | .acuerdoRefinanciacionHomologado => true
  | .acuerdoExtrajudicialDePagos => true
  | .exoneracionPasivoInsatisfecho => true
  | .ninguno => false

/-- [LIRPF DA43] Datos de la renta del deudor concursal. -/
structure RentaConcursal where
  /-- Importe de la renta puesta de manifiesto. -/
  importe : Centimos := 0
  /-- Procedimiento en que se establece la quita o dación en pago. -/
  procedimiento : ProcedimientoConcursal := .ninguno
  /-- La renta procede de una quita o dación en pago de deudas. -/
  esQuitaODacionEnPago : Bool := true
  /-- Las deudas derivan del ejercicio de actividades económicas. -/
  deudaDerivaDeActividadEconomica : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA43] Rentas exentas del deudor por quitas y daciones en pago establecidas en un convenio
aprobado judicialmente, un acuerdo de refinanciación homologado, un acuerdo extrajudicial de pagos o una
exoneración del pasivo insatisfecho, siempre que las deudas no deriven del ejercicio de actividades
económicas: exentas por su importe íntegro. -/
def importeExentoConcursal (r : RentaConcursal) : Centimos :=
  if r.procedimiento.cubierto && r.esQuitaODacionEnPago && !r.deudaDerivaDeActividadEconomica then
    r.importe
  else 0

example : importeExentoConcursal
    ({ importe := euros 20000, procedimiento := .convenioAprobadoJudicialmente }) =
    euros 20000 := by decide

example : importeExentoConcursal
    ({ importe := euros 20000, procedimiento := .exoneracionPasivoInsatisfecho }) =
    euros 20000 := by decide

example : importeExentoConcursal
    ({ importe := euros 20000, procedimiento := .acuerdoExtrajudicialDePagos }) =
    euros 20000 := by decide

example : importeExentoConcursal
    ({ importe := euros 20000, procedimiento := .convenioAprobadoJudicialmente, deudaDerivaDeActividadEconomica := true }) =
    0 :=
  by decide

example : importeExentoConcursal ({ importe := euros 20000 }) = 0 := by decide

/-- [LIRPF DA43] Una renta que no procede de quita o dación en pago no está cubierta por la disposición
adicional, aunque el deudor esté en concurso. -/
theorem concursalSinQuitaNoExenta (r : RentaConcursal) (h : r.esQuitaODacionEnPago = false) :
    importeExentoConcursal r = 0 := by
  simp [importeExentoConcursal, h]

/-- [LIRPF DA43] La exención no alcanza a las deudas derivadas del ejercicio de actividades económicas. -/
theorem concursalDeudaEmpresarialNoExenta (r : RentaConcursal)
    (h : r.deudaDerivaDeActividadEconomica = true) : importeExentoConcursal r = 0 := by
  simp [importeExentoConcursal, h]

/-- [LIRPF DA43] Sin un procedimiento de los enumerados no hay exención, aunque haya quita. -/
theorem concursalSinProcedimientoNoExenta (r : RentaConcursal)
    (h : r.procedimiento = .ninguno) : importeExentoConcursal r = 0 := by
  simp [importeExentoConcursal, h, ProcedimientoConcursal.cubierto]

/-! ## Disposición adicional quincuagésima primera. Víctimas del vuelo GWI9525 -/

/-- [LIRPF DA51] Concepto de las cantidades percibidas por los familiares de las víctimas del accidente del
vuelo GWI9525, acaecido el 24 de marzo de 2015. -/
inductive ConceptoDA51 where
  /-- Cantidades en concepto de responsabilidad civil. -/
  | responsabilidadCivil
  /-- Ayudas voluntarias satisfechas por la compañía aérea afectada o por una entidad vinculada a esta. -/
  | ayudaVoluntariaCompania
  /-- Concepto distinto de los anteriores. -/
  | otro
  deriving Repr, DecidableEq

/-- ¿El concepto está comprendido en la disposición adicional quincuagésima primera? -/
def ConceptoDA51.cubierto : ConceptoDA51 → Bool
  | .responsabilidadCivil => true
  | .ayudaVoluntariaCompania => true
  | .otro => false

/-- [LIRPF DA51] Cantidades percibidas por los familiares de las víctimas del vuelo GWI9525. -/
structure CantidadesDA51 where
  /-- Importe percibido. -/
  importe : Centimos := 0
  /-- El perceptor es familiar de una víctima del accidente del 24 de marzo de 2015. -/
  familiarVictimaVueloGWI9525 : Bool := false
  /-- Concepto de la cantidad. -/
  concepto : ConceptoDA51 := .otro
  deriving Repr, DecidableEq

/-- [LIRPF DA51] Cantidades percibidas por los familiares de las víctimas del vuelo GWI9525 en concepto de
responsabilidad civil y ayudas voluntarias de la compañía aérea o de una entidad vinculada: exentas por su
importe íntegro. -/
def importeExentoDA51 (c : CantidadesDA51) : Centimos :=
  if c.familiarVictimaVueloGWI9525 && c.concepto.cubierto then c.importe else 0

example : importeExentoDA51
    ({ importe := euros 50000, familiarVictimaVueloGWI9525 := true, concepto := .responsabilidadCivil }) =
    euros 50000 := by decide

example : importeExentoDA51
    ({ importe := euros 50000, familiarVictimaVueloGWI9525 := true, concepto := .ayudaVoluntariaCompania }) =
    euros 50000 := by decide

example : importeExentoDA51 ({ importe := euros 50000, concepto := .responsabilidadCivil }) = 0 :=
  by decide

example : importeExentoDA51 ({ importe := euros 50000, familiarVictimaVueloGWI9525 := true }) = 0 :=
  by decide

/-- [LIRPF DA51] La exención se ciñe a los familiares de las víctimas de ese accidente: quien no lo es no
queda cubierto por la disposición adicional. -/
theorem da51RequiereFamiliarDeVictima (c : CantidadesDA51)
    (h : c.familiarVictimaVueloGWI9525 = false) : importeExentoDA51 c = 0 := by
  simp [importeExentoDA51, h]

/-! ## Disposición adicional sexagésima tercera. Cantidades de la Iglesia católica por abusos -/

/-- [LIRPF DA63] Sistema por el que se satisfacen las cantidades a las víctimas de abusos sexuales en
instituciones eclesiásticas. -/
inductive SistemaDA63 where
  /-- Sistema del Acuerdo de 8 de enero de 2026 y de su Protocolo de aplicación de 30 de marzo de 2026. -/
  | acuerdoYProtocolo2026
  /-- Sistemas y planes de reparación propios de la Iglesia católica. -/
  | sistemasPropios
  /-- Sistema distinto de los anteriores. -/
  | otro
  deriving Repr, DecidableEq

/-- ¿El sistema está comprendido en la disposición adicional sexagésima tercera? -/
def SistemaDA63.cubierto : SistemaDA63 → Bool
  | .acuerdoYProtocolo2026 => true
  | .sistemasPropios => true
  | .otro => false

/-- [LIRPF DA63] Cantidades satisfechas por la Iglesia católica a víctimas de abusos sexuales. -/
structure CantidadesDA63 where
  /-- Importe percibido. -/
  importe : Centimos := 0
  /-- El perceptor es víctima de abusos sexuales sufridos dentro de las instituciones eclesiásticas. -/
  victimaAbusoSexualInstitucionEclesiastica : Bool := false
  /-- Las cantidades las satisface la Iglesia católica. -/
  satisfechasPorIglesiaCatolica : Bool := false
  /-- Sistema de reconocimiento y reparación aplicado. -/
  sistema : SistemaDA63 := .otro
  deriving Repr, DecidableEq

/-- [LIRPF DA63] Cantidades satisfechas por la Iglesia católica a las víctimas de abusos sexuales sufridos
en instituciones eclesiásticas de acuerdo con el sistema del Acuerdo de 8 de enero de 2026 y su Protocolo,
y las satisfechas con arreglo a sus propios sistemas y planes de reparación: exentas por su importe íntegro.
-/
def importeExentoDA63 (c : CantidadesDA63) : Centimos :=
  if c.victimaAbusoSexualInstitucionEclesiastica && c.satisfechasPorIglesiaCatolica &&
      c.sistema.cubierto then
    c.importe
  else 0

example : importeExentoDA63
    ({ importe := euros 30000, victimaAbusoSexualInstitucionEclesiastica := true, satisfechasPorIglesiaCatolica := true, sistema := .acuerdoYProtocolo2026 }) =
    euros 30000 := by decide

example : importeExentoDA63
    ({ importe := euros 30000, victimaAbusoSexualInstitucionEclesiastica := true, satisfechasPorIglesiaCatolica := true, sistema := .sistemasPropios }) =
    euros 30000 := by decide

example : importeExentoDA63
    ({ importe := euros 30000, victimaAbusoSexualInstitucionEclesiastica := true, satisfechasPorIglesiaCatolica := false, sistema := .acuerdoYProtocolo2026 }) =
    0 := by decide

example : importeExentoDA63
    ({ importe := euros 30000, victimaAbusoSexualInstitucionEclesiastica := true, satisfechasPorIglesiaCatolica := true }) =
    0 :=
  by decide

/-- [LIRPF DA63] La exención exige que las cantidades las satisfaga la Iglesia católica: las abonadas por
otra entidad no están cubiertas por esta disposición, sin perjuicio del art. 7.d. -/
theorem da63RequierePagoDeLaIglesia (c : CantidadesDA63)
    (h : c.satisfechasPorIglesiaCatolica = false) : importeExentoDA63 c = 0 := by
  simp [importeExentoDA63, h]

/-- [LIRPF DA63] La víctima ha de serlo de abusos sufridos en instituciones eclesiásticas. -/
theorem da63RequiereVictimaEnInstitucionEclesiastica (c : CantidadesDA63)
    (h : c.victimaAbusoSexualInstitucionEclesiastica = false) : importeExentoDA63 c = 0 := by
  simp [importeExentoDA63, h]

/-! ## Disposición adicional sexagésima quinta. Venta de vivienda para oferta de vivienda social -/

/-- Transmisión onerosa de una vivienda a un ente público para fomento de la vivienda social, con los datos
que exige la disposición adicional sexagésima quinta. -/
structure TransmisionViviendaDA65 where
  /-- Valor total de transmisión de la vivienda, en céntimos. -/
  valorTransmision : Centimos
  /-- Ganancia patrimonial obtenida por el transmitente (o por cada copropietario en su parte). -/
  gananciaPatrimonial : Centimos
  /-- La adquirente es un ente público territorial u otro organismo o sociedad del sector público cuya
  finalidad es la promoción y gestión de vivienda social y asequible. -/
  adquirenteEntePublicoParaViviendaSocial : Bool := true
  /-- La vivienda permaneció desocupada, de forma continuada y sin causa justificada, durante los dos años
  inmediatamente anteriores a la transmisión. -/
  desocupadaDosAniosSinCausaJustificada : Bool := true
  /-- Fecha de la transmisión. -/
  fechaTransmision : Fecha := ⟨2026, 12, 31⟩
  deriving Repr, DecidableEq

/-- [LIRPF DA65.1] Ventana temporal de la exención: desde la entrada en vigor del Real Decreto-ley 29/2026
hasta el 31 de diciembre de 2027. La fecha de entrada en vigor se recibe como parámetro porque la fija la
disposición final del real decreto-ley y no la LIRPF. -/
def enVentanaDA65 (inicio : Fecha) (f : Fecha) : Bool :=
  Fecha.le inicio f && Fecha.le f ⟨2027, 12, 31⟩

/-- [LIRPF DA65.1] Porcentaje de exención de la ganancia patrimonial según el valor de transmisión: 100 % si
es igual o inferior a 200.000 euros; si es superior a 200.000 e inferior a 800.000, el cociente entre la
diferencia hasta 800.000 euros y 600.000 euros, expresado en puntos básicos —esto es, con dos decimales—; y
ninguna exención desde 800.000 euros. -/
def porcentajeExencionDA65 (valorTransmision : Centimos) (c : Criterios := {}) : PuntosBasicos :=
  if valorTransmision ≤ euros 200000 then 10000
  else if valorTransmision < euros 800000 then
    if c.porcentajeDA65Redondeado then
      ((euros 800000 - valorTransmision) * 10000 + euros 600000 / 2) / euros 600000
    else
      (euros 800000 - valorTransmision) * 10000 / euros 600000
  else 0

/-- [LIRPF DA65.1] Ganancia patrimonial exenta en la transmisión onerosa de una vivienda a un ente público
para vivienda social: exige el adquirente público, la ventana temporal, el valor de transmisión inferior a
800.000 euros y la desocupación de dos años; el porcentaje se aplica a la ganancia de cada copropietario. -/
def importeExentoGananciaDA65 (t : TransmisionViviendaDA65) (inicio : Fecha)
    (c : Criterios := {}) : Centimos :=
  if t.adquirenteEntePublicoParaViviendaSocial && t.desocupadaDosAniosSinCausaJustificada &&
      enVentanaDA65 inicio t.fechaTransmision && t.valorTransmision < euros 800000 then
    aplicarPB t.gananciaPatrimonial (porcentajeExencionDA65 t.valorTransmision c)
  else 0

example : porcentajeExencionDA65 (euros 200000) = 10000 := by decide

example : porcentajeExencionDA65 (euros 150000) = 10000 := by decide

example : porcentajeExencionDA65 (euros 500000) = 5000 := by decide

example : porcentajeExencionDA65 (euros 800000) = 0 := by decide

example : porcentajeExencionDA65 (euros 900000) = 0 := by decide

example : porcentajeExencionDA65 (euros 200001) = 9999 := by decide

example : porcentajeExencionDA65 (euros 200001) ({ porcentajeDA65Redondeado := true }) = 10000 :=
  by decide

example : importeExentoGananciaDA65
    ({ valorTransmision := euros 500000, gananciaPatrimonial := euros 100000 }) ⟨2026, 10, 7⟩ =
    euros 50000 := by decide

example : importeExentoGananciaDA65
    ({ valorTransmision := euros 900000, gananciaPatrimonial := euros 100000 }) ⟨2026, 10, 7⟩ = 0 :=
  by decide

example : importeExentoGananciaDA65
    ({ valorTransmision := euros 200000, gananciaPatrimonial := euros 30000 }) ⟨2026, 10, 7⟩ =
    euros 30000 := by decide

example : importeExentoGananciaDA65
    ({ valorTransmision := euros 200000, gananciaPatrimonial := euros 30000, desocupadaDosAniosSinCausaJustificada := false }) ⟨2026, 10, 7⟩ = 0 := by decide

example : importeExentoGananciaDA65
    ({ valorTransmision := euros 200000, gananciaPatrimonial := euros 30000 }) ⟨2027, 1, 1⟩ = 0 :=
  by decide

/-- [LIRPF DA65.1] Hasta 200.000 euros de valor de transmisión la ganancia está exenta al 100 %. -/
theorem da65HastaDoscientosMil (v : Centimos) (hv : v ≤ euros 200000) (c : Criterios) :
    porcentajeExencionDA65 v c = 10000 := by
  unfold porcentajeExencionDA65
  simp [hv]

/-- [LIRPF DA65.1] Desde 800.000 euros de valor de transmisión no hay porcentaje de exención. -/
theorem da65DesdeOchocientosMil (v : Centimos) (hv : euros 800000 ≤ v) (c : Criterios) :
    porcentajeExencionDA65 v c = 0 := by
  have hlt : euros 200000 < euros 800000 := by decide
  have h1 : ¬ v ≤ euros 200000 := Nat.not_le.mpr (Nat.lt_of_lt_of_le hlt hv)
  have h2 : ¬ v < euros 800000 := Nat.not_lt.mpr hv
  unfold porcentajeExencionDA65
  simp [h1, h2]

/-- [LIRPF DA65.1] Sin adquirente público para vivienda social no hay exención de la ganancia. -/
theorem da65SinAdquirentePublicoNoExenta (t : TransmisionViviendaDA65) (inicio : Fecha)
    (c : Criterios) (h : t.adquirenteEntePublicoParaViviendaSocial = false) :
    importeExentoGananciaDA65 t inicio c = 0 := by
  simp [importeExentoGananciaDA65, h]

/-- [LIRPF DA65.2] La desocupación de dos años es «requisito ineludible»: sin ella no hay exención. -/
theorem da65SinDesocupacionNoExenta (t : TransmisionViviendaDA65) (inicio : Fecha)
    (c : Criterios) (h : t.desocupadaDosAniosSinCausaJustificada = false) :
    importeExentoGananciaDA65 t inicio c = 0 := by
  simp [importeExentoGananciaDA65, h]

/-- [LIRPF DA65.1] La exención directa no existe fuera de la ventana temporal que abre la entrada en vigor
del Real Decreto-ley 29/2026 y cierra el 31 de diciembre de 2027. -/
theorem da65FueraDeVentanaNoExenta (t : TransmisionViviendaDA65) (inicio : Fecha) (c : Criterios)
    (h : enVentanaDA65 inicio t.fechaTransmision = false) :
    importeExentoGananciaDA65 t inicio c = 0 := by
  simp [importeExentoGananciaDA65, h]

/-- [LIRPF DA65.1.a] Cuando el valor de transmisión no supera 200.000 euros y se cumplen los demás
requisitos, la ganancia patrimonial queda exenta por completo. -/
theorem da65ExencionTotal (t : TransmisionViviendaDA65) (inicio : Fecha) (c : Criterios)
    (hadq : t.adquirenteEntePublicoParaViviendaSocial = true)
    (hdes : t.desocupadaDosAniosSinCausaJustificada = true)
    (hven : enVentanaDA65 inicio t.fechaTransmision = true)
    (hval : t.valorTransmision < euros 800000)
    (h200 : t.valorTransmision ≤ euros 200000) :
    importeExentoGananciaDA65 t inicio c = t.gananciaPatrimonial := by
  have hp : porcentajeExencionDA65 t.valorTransmision c = 10000 :=
    da65HastaDoscientosMil t.valorTransmision h200 c
  unfold importeExentoGananciaDA65
  simp [hadq, hdes, hven, hval, hp, aplicarPB_cien]

end LeyEspanola.IRPF.Exenciones
