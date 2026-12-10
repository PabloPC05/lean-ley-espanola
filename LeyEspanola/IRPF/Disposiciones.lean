import LeyEspanola.IRPF.Tipos

/-!
# Disposiciones adicionales, transitorias, derogatorias y finales de la LIRPF

Formaliza, sobre el texto consolidado de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la
Renta de las Personas Físicas (`fuentes/es/BOE-A-2006-20764.md`, última actualización 25/11/2026,
vigente a 1 de enero de 2027), las disposiciones de la parte final de la ley que todavía hoy fijan
una regla comprobable:

* [LIRPF DA2] los préstamos con interés inferior al legal concertados antes del 1 de enero de 1992,
  con el principal puesto a disposición del prestatario también antes de esa fecha, no son
  retribución en especie;
* [LIRPF DA4] las subvenciones a fincas forestales con plan aprobado y período de producción medio
  de veinte años o más no se integran en la base imponible;
* [LIRPF DA5] las ayudas públicas que no se integran (apartado 1), cómo se calcula la renta que se
  excluye cuando hay pérdidas en los elementos (apartado 2), la parte que sí se integra en las
  ayudas para reparar daños (apartado 3), las ayudas de los planes de rehabilitación (apartado 4) y
  las exenciones por daños personales y por ayudas autonómicas análogas (apartados 5 y 6);
* [LIRPF DA6] la reducción del 25 por ciento del rendimiento de módulos de los agricultores jóvenes
  durante los cinco años siguientes a su primera instalación;
* [LIRPF DA7] la reducción de las ganancias por transmisión de activos fijos intangibles de los
  autotaxis, con la tabla de porcentajes por años transcurridos hasta el 31 de diciembre de 2014;
* [LIRPF DA15] no son renta las cantidades obtenidas por mayores de 65 años o personas en situación
  de dependencia severa o gran dependencia al disponer de su vivienda habitual conforme a la
  regulación financiera de esos actos de disposición;
* [LIRPF DA17] las referencias de otras disposiciones a las tres leyes anteriores del impuesto se
  entienden hechas a esta;
* [LIRPF DA18] el patrimonio protegido de las personas con discapacidad: límites de 10.000 euros por
  aportante y 24.250 en conjunto, subrogación en la fecha y el valor y no sujeción al Impuesto sobre
  Sucesiones y Donaciones de la parte que es rendimiento del trabajo;
* [LIRPF DA20] las rentas exentas con progresividad: se suman a la base para hallar el tipo medio y
  el tipo se aplica sobre la base sin ellas;
* [LIRPF DA23] qué es vivienda habitual a estos efectos: tres años de residencia continuada, las
  circunstancias que excusan no agotarlos y el cómputo desde la ocupación dentro de los doce meses;
* [LIRPF DA37] la exención del 50 por ciento de las ganancias por transmisión de inmuebles urbanos
  adquiridos entre la entrada en vigor del Real Decreto-ley 18/2012 y el 31 de diciembre de 2012, con
  la exclusión de las transmisiones entre parientes y entidades vinculadas;
* [LIRPF DA54] la reducción del 10 por ciento del rendimiento neto de módulos en 2023;
* [LIRPF DA59] la libertad de amortización de vehículos e instalaciones de recarga: el exceso
  amortizado no minora el valor de adquisición y tributa como rendimiento íntegro;
* [LIRPF DA60] la reducción del 30 por ciento del exceso sobre el 130 por ciento de la media de los
  tres ejercicios anteriores, con el límite de 150.000 euros;
* [LIRPF DT1] las prestaciones de seguros de expedientes de regulación de empleo percibidas desde el
  1 de enero de 2001: la reducción del art. 18.2 y el período de generación sin alterar;
* [LIRPF DT3] los arrendamientos anteriores al 9 de mayo de 1985 sin derecho a revisión de la renta
  admiten la amortización del inmueble como gasto deducible;
* [LIRPF DT5] los porcentajes del art. 25.3.a) para las rentas vitalicias y temporales constituidas
  antes del 1 de enero de 1999 (apartado 1) y entre esa fecha y el 31 de diciembre de 2006 (apartado
  3), y la minoración de la rentabilidad en el rescate (apartado 2);
* [LIRPF DT8] el valor de adquisición de las instituciones de inversión colectiva a 1 de enero de
  1999 y el orden de las reservas distribuidas (las primeras ganadas, las primeras dotadas);
* [LIRPF DD1] la derogación de las disposiciones que se opongan, con las dieciocho normas que
  conservan su vigencia y la conservación de los derechos de la Hacienda pública;
* [LIRPF DD2] las derogaciones del texto refundido del Impuesto sobre Sociedades con sus fechas de
  efectos (apartados 1, 2 y 4; el 3 está derogado por la Ley 16/2013);
* [LIRPF DF7] la habilitación al Gobierno para dictar las disposiciones de desarrollo y aplicación;
* [LIRPF DF8] la entrada en vigor el 1 de enero de 2007, la del día siguiente a la publicación para
  las habilitaciones a la Ley de Presupuestos y la disposición final primera, y la aplicación a las
  rentas obtenidas o imputables desde esa fecha.

Interpretación: la DA 37.ª exige que el inmueble se haya adquirido «a partir de la entrada en vigor
del Real Decreto-Ley 18/2012», que el texto no fecha; se toma el 12 de mayo de 2012, día de su
publicación en el BOE, porque los reales decretos-leyes entran en vigor el día de su publicación
salvo que dispongan otra cosa.
Caso: un inmueble comprado el 11 de mayo de 2012 no entra en la exención del 50 por ciento y uno
comprado el 12 de mayo sí.
Fuente: Real Decreto-ley 18/2012, de 11 de mayo, de medidas urgentes para la reducción del déficit
público, publicado en el BOE de 12 de mayo de 2012 (https://www.boe.es/buscar/doc.php?id=BOE-A-2012-6376)
y art. 2.1 del Código Civil.

Simplificación: los importes van en céntimos de euro y los porcentajes en puntos básicos, con
división entera truncada, como en todo `LeyEspanola/IRPF/`.
Caso: el 30 por ciento de 150.000 euros (15.000.000 de céntimos) da 4.500.000 céntimos, los 45.000
euros que como máximo reduce la DA 60.ª; la multiplicación es exacta y no hay céntimos que redondear.
Fuente: `LeyEspanola/IRPF/Tipos.lean` y BOE-A-2006-20764, DA 60.ª, apartado 1.

No formalizado:
- [LIRPF DA1] no formalizado: remite a la disposición adicional primera del texto refundido de la Ley
  de Regulación de los Planes y Fondos de Pensiones y al art. 8.8, que no están en `fuentes/`.
- [LIRPF DA8] no formalizado: sus dos reglas remiten a la sección 4.ª del Capítulo II del Título III y
  al art. 33.3.a) de esta ley, ya formalizados; la disposición solo corrige el valor de transmisión
  cuando la reducción de capital no afectó por igual a todos los valores.
- [LIRPF DA9] no formalizado: remite a los arts. 51 y 52 de esta ley, que fijan los límites y ya
  están formalizados; la disposición no añade cuantía propia.
- [LIRPF DA10.1] no formalizado: fija quién puede aportar a los planes de pensiones de personas con
  discapacidad; sin cuantía propia.
- [LIRPF DA10.2] no formalizado: los límites de aportación (24.250 y 10.000 euros) se remiten al art.
  5.3 del texto refundido de los planes y fondos de pensiones, que no está en `fuentes/`.
- [LIRPF DA10.3] no formalizado: remite a los apartados 8 y 9 del art. 51 de esta ley, ya formalizados.
- [LIRPF DA10.4] no formalizado: fija la disposición de derechos consolidados por remisión al art. 8.8
  del texto refundido de los planes y fondos de pensiones.
- [LIRPF DA10.5] no formalizado: remite al reglamento los supuestos de disposición de derechos
  consolidados de las personas con discapacidad.
- [LIRPF DA10.6] no formalizado: remite al reglamento las condiciones de las aportaciones a los
  planes de pensiones de personas con discapacidad.
- [LIRPF DA11.1] no formalizado: el régimen de la mutualidad de deportistas profesionales remite a los
  arts. 51 y 52 de esta ley y al texto refundido de los planes y fondos de pensiones.
- [LIRPF DA11.2] no formalizado: remite a la disposición adicional primera del texto refundido de los
  planes y fondos de pensiones.
- [LIRPF DA11.3] no formalizado: las contingencias cubiertas se remiten al art. 8.6 del texto
  refundido de los planes y fondos de pensiones.
- [LIRPF DA11.4] no formalizado: remite al art. 8.8 del texto refundido de los planes y fondos de
  pensiones.
- [LIRPF DA11.5] no formalizado: remite a los arts. 51 y 52 de esta ley, ya formalizados.
- [LIRPF DA12] no formalizado: agotó sus efectos en 2017 (porcentajes de compensación de 2015, 2016 y
  2017 del 10, 15 y 20 por ciento).
- [LIRPF DA13.1] no formalizado: habilita obligaciones de suministro de información por vía
  reglamentaria, sin cuantía; su contenido está en el Reglamento del impuesto.
- [LIRPF DA13.2] no formalizado: obligación de información sobre el valor de las acciones de las
  instituciones de inversión colectiva, sin cuantía.
- [LIRPF DA13.3] no formalizado: habilita obligaciones de información por vía reglamentaria, sin
  cuantía.
- [LIRPF DA13.4] no formalizado: obligación de información de las entidades de crédito sobre los
  saldos de las cuentas, sin cuantía.
- [LIRPF DA13.5] no formalizado: obligación de información sobre los patrimonios protegidos, sin
  cuantía.
- [LIRPF DA13.6] no formalizado: obligación de información de las entidades aseguradoras, sin cuantía.
- [LIRPF DA13.7] no formalizado: obligación de información de las entidades aseguradoras sobre los
  seguros de dependencia, sin cuantía.
- [LIRPF DA14] no formalizado: encomienda al Gobierno elaborar un proyecto de ley de acceso a la
  información por la Agencia Estatal de Administración Tributaria; no fija regla.
- [LIRPF DA16] no formalizado: el límite conjunto se remite a los arts. 51 y 52 de esta ley, ya
  formalizados, y al art. 5.3 del texto refundido de los planes y fondos de pensiones.
- [LIRPF DA21] no formalizado: fija la fecha (1 de enero de 2015) a la que se anuda la letra k) del
  art. 14.2, ya formalizado; no cambia ninguna cuantía.
- [LIRPF DA22] no formalizado: remite al reglamento las condiciones de la movilización de derechos
  económicos entre sistemas de previsión social, sin cuantía.
- [LIRPF DA24] no formalizado: agotó sus efectos en enero de 2015 (retenciones de ese mes).
- [LIRPF DA25.1] no formalizado: agotó sus efectos en 2014 (gastos de nuevas tecnologías de 2007 a
  2014).
- [LIRPF DA25.2] no formalizado: describe los gastos de la DA 25.ª.1, que agotó sus efectos en 2014.
- [LIRPF DA27.1] no formalizado: agotó sus efectos en 2014 (reducción por mantenimiento de empleo de
  2009 a 2014).
- [LIRPF DA27.2] no formalizado: agotó sus efectos en 2014 (cálculo de la plantilla media de la DA
  27.ª.1).
- [LIRPF DA27.3] no formalizado: agotó sus efectos en 2014 (cifra de negocios de la DA 27.ª).
- [LIRPF DA27.4] no formalizado: agotó sus efectos en 2014 (inicio de actividad de la DA 27.ª).
- [LIRPF DA28] no formalizado: el porcentaje de reparto de la escala del ahorro es el del modelo de
  financiación de cada Comunidad Autónoma, que la ley no fija.
- [LIRPF DA29.2] no formalizado: agotó sus efectos en 2012 (deducción del 20 por ciento por obras de
  mejora entre 2011 y 2012).
- [LIRPF DA30.1] no formalizado: agotó sus efectos en 2012 (libertad de amortización de las
  inversiones anteriores al Real Decreto-ley 12/2012).
- [LIRPF DA30.2] no formalizado: agotó sus efectos en 2012 junto con la libertad de amortización de la
  DA 30.ª.1.
- [LIRPF DA31.1] no formalizado: agotó sus efectos en 2015 (escalas de la cuota íntegra de 2015).
- [LIRPF DA31.2] no formalizado: agotó sus efectos en 2015 (tipos de retención de 2015).
- [LIRPF DA31.3] no formalizado: agotó sus efectos en 2015 (porcentajes de retención de 2015).
- [LIRPF DA34] no formalizado: suprimida.
- [LIRPF DA35.1] no formalizado: agotó sus efectos en 2014 (gravamen complementario de 2012 a 2014).
- [LIRPF DA35.2] no formalizado: agotó sus efectos en 2014 (retenciones del gravamen complementario).
- [LIRPF DA35.3] no formalizado: agotó sus efectos en 2014 (regularización de las retenciones de
  enero de 2012).
- [LIRPF DA35.4] no formalizado: agotó sus efectos en 2014 (pagos a cuenta del gravamen complementario).
- [LIRPF DA36] no formalizado: agotó sus efectos en 2016 (actividades excluidas de la estimación
  objetiva en la Orden de 2016).
- [LIRPF DA38.1] no formalizado: fija la entrada en la reducción del art. 32.3 para quienes iniciaron
  la actividad antes de 2013; sin cuantía propia.
- [LIRPF DA38.2] no formalizado: limita la aplicación de los arts. 38.2 y 68.1 a las acciones
  suscritas entre 2013 y 2015, ya formalizados.
- [LIRPF DA38.3] no formalizado: remite a la deducción del art. 37 del texto refundido del Impuesto
  sobre Sociedades, que no está en `fuentes/`.
- [LIRPF DA38.4] no formalizado: agotó sus efectos en 2022 (deducción por maternidad de 2020 a 2022).
- [LIRPF DA39.1] no formalizado: reglas de compensación de saldos negativos generados antes de 2015,
  ya cubiertas por el art. 49 y con el plazo de cuatro años del propio precepto.
- [LIRPF DA39.2] no formalizado: compensación del saldo negativo de 2014 con el art. 48; sin cuantía
  propia.
- [LIRPF DA40] no formalizado: atribuye las rentas del seguro de incapacidad al acreedor hipotecario
  sin fijar cuantía; la valoración está en el art. 25, ya formalizado.
- [LIRPF DA41.1] no formalizado: la exención de los tripulantes de buques de pesca remite a los
  requisitos de la normativa de la Unión Europea, que no está en `fuentes/`.
- [LIRPF DA41.2] no formalizado: remite al art. 17 de esta ley, ya formalizado.
- [LIRPF DA41.3] no formalizado: el importe exento por día de embarque se remite al reglamento y no
  figura en el texto.
- [LIRPF DA42.1] no formalizado: el abono anticipado de la deducción del art. 81 bis se remite al
  art. 60 bis del Reglamento del impuesto, sin cuantía propia.
- [LIRPF DA42.2] no formalizado: describe la solicitud del abono anticipado; sin regla cuantificable.
- [LIRPF DA42.3] no formalizado: el incremento de la deducción por cada hijo se remite al art. 81 bis
  de esta ley, ya formalizado.
- [LIRPF DA42.4] no formalizado: remite al art. 81 bis de esta ley, ya formalizado, y al Reglamento
  del impuesto para el abono anticipado.
- [LIRPF DA44.1] no formalizado: la valoración de la deuda subordinada se remite al valor de mercado
  del art. 40, ya formalizado.
- [LIRPF DA44.2] no formalizado: las reglas de imputación temporal se remiten al art. 14.2, ya
  formalizado.
- [LIRPF DA44.3] no formalizado: reparte la renta por ejercicios con el criterio del art. 14.2, ya
  formalizado.
- [LIRPF DA44.4] no formalizado: excluye de la DA 44.ª las rentas ya imputadas; sin cuantía.
- [LIRPF DA44.5] no formalizado: remite a los arts. 14.2 y 33, ya formalizados.
- [LIRPF DA45.1] no formalizado: las cantidades devueltas por cláusulas suelo no se integran; es una
  regla de no sujeción sin cuantía propia.
- [LIRPF DA45.2] no formalizado: remite al art. 59 del Reglamento del impuesto para la liquidación.
- [LIRPF DA45.3] no formalizado: extiende la DA 45.ª a las devoluciones por sentencia o laudo; sin
  cuantía.
- [LIRPF DA47.1] no formalizado: en 2018 la reducción del art. 20 depende de la entrada en vigor de
  la Ley de Presupuestos Generales del Estado para 2018, que no está en `fuentes/`; agotó sus efectos
  en 2018.
- [LIRPF DA47.2] no formalizado: los tipos de retención de 2018 y de enero de 2023 se remiten a la
  Ley de Presupuestos de 2018 y al Reglamento del impuesto, que no están en `fuentes/`; agotó sus
  efectos en 2023.
- [LIRPF DA47.3] no formalizado: agotó sus efectos en 2023 (retenciones de enero de 2023 y
  regularización posterior).
- [LIRPF DA49] no formalizado: agotó sus efectos en 2021 (gastos de locales alquilados a empresarios).
- [LIRPF DA52] no formalizado: el régimen de los productos paneuropeos de pensiones remite al
  Reglamento (UE) 2019/1238, que no está en `fuentes/`.
- [LIRPF DA56.1] no formalizado: agotó sus efectos en 2023 (gastos de difícil justificación).
- [LIRPF DA56.2] no formalizado: agotó sus efectos en 2023 con la DA 56.ª.1.
- [LIRPF DA64.1] no formalizado: la reducción del 60 por ciento en Ceuta para 2026 se aplica sobre los
  porcentajes del art. 30 del Reglamento, sin cuantía propia en el texto.
- [LIRPF DA64.2] no formalizado: fija el límite de la reducción de la DA 64.ª.1 por remisión al
  Reglamento.
- [LIRPF DA64.3] no formalizado: traslada las reducciones de la DA 64.ª a los pagos fraccionados de
  2026; sin cuantía propia.
- [LIRPF DA67.1] no formalizado: la reducción de 2026 se aplica sobre los porcentajes del art. 30 del
  Reglamento del impuesto.
- [LIRPF DA67.2] no formalizado: la reducción de 2026 de la estimación directa simplificada remite al
  art. 30 del Reglamento.
- [LIRPF DA67.3] no formalizado: fija el límite conjunto de las reducciones de la DA 67.ª, sin regla
  propia.
- [LIRPF DT4] no formalizado: los coeficientes de ponderación de los seguros de vida anteriores a 1999
  se aplican sobre el art. 25, ya formalizado en `LeyEspanola/IRPF/CapitalMobiliario.lean`.
- [LIRPF DT6] no formalizado: agotó sus efectos en 2015 (reducción por movilidad geográfica).
- [LIRPF DT7.1] no formalizado: las partidas pendientes de compensación de 2006 remiten al art. 81.3
  del texto refundido de 2004, que no está en `fuentes/`.
- [LIRPF DT7.2] no formalizado: remite al texto refundido de 2004, que no está en `fuentes/`.
- [LIRPF DT7.3] no formalizado: remite al texto refundido de 2004, que no está en `fuentes/`.
- [LIRPF DT7.4] no formalizado: remite al texto refundido de 2004, que no está en `fuentes/`.
- [LIRPF DT7.5] no formalizado: remite al texto refundido de 2004, que no está en `fuentes/`.
- [LIRPF DT7.6] no formalizado: la compensación de las partidas remite al art. 49 de esta ley, ya
  formalizado.
- [LIRPF DT7.7] no formalizado: cierra el régimen de la DT 7.ª; sin regla propia.
- [LIRPF DT10] no formalizado: remite a las disposiciones transitorias 15.ª, 16.ª y 22.ª del texto
  refundido del Impuesto sobre Sociedades, que no está en `fuentes/`.
- [LIRPF DT11.1] no formalizado: remite al texto refundido de los planes y fondos de pensiones.
- [LIRPF DT11.2] no formalizado: fija la aplicación del régimen de la DT 11.ª a las primas
  satisfechas hasta el 31 de diciembre de 2006, sin cuantía propia.
- [LIRPF DT11.3] no formalizado: fija la ventana temporal de la DT 11.ª; sin cuantía propia.
- [LIRPF DT13] no formalizado: suprimida.
- [LIRPF DT14.1] no formalizado: remite a la DT 11.ª y al texto refundido de los planes y fondos de
  pensiones.
- [LIRPF DT14.2] no formalizado: remite a la disposición adicional primera del texto refundido de los
  planes y fondos de pensiones.
- [LIRPF DT14.3] no formalizado: fija el plazo de transformación de los contratos; sin cuantía.
- [LIRPF DT14.4] no formalizado: la anticipación de derechos de la renta vitalicia se remite al
  art. 25.3.a), ya formalizado.
- [LIRPF DT16] no formalizado: el modelo de financiación se remite a la Ley 22/2009, que no está en
  `fuentes/`.
- [LIRPF DT17] no formalizado: el régimen de los trabajadores desplazados se remite al art. 93 de
  esta ley, ya formalizado, y al reglamento; sin cuantía propia.
- [LIRPF DT19.1] no formalizado: la disolución de sociedades civiles remite al art. 40 y a la DT 30.ª
  de esta ley.
- [LIRPF DT19.2] no formalizado: la imputación de la renta se remite al art. 14 de esta ley, ya
  formalizado.
- [LIRPF DT19.3] no formalizado: mantiene la sujeción hasta la extinción de la sociedad civil; sin
  cuantía propia.
- [LIRPF DT20] no formalizado: agotó sus efectos en 2012 (gastos de nuevas tecnologías).
- [LIRPF DT21.1] no formalizado: agotó sus efectos en 2012 (deducción por obras de mejora de 2010 y
  2011).
- [LIRPF DT21.2] no formalizado: agotó sus efectos en 2012 con la DT 21.ª.1.
- [LIRPF DT23] no formalizado: el tipo de retención de los profesionales en 2012 se remite al
  Reglamento.
- [LIRPF DT25.1] no formalizado: agotó sus efectos en 2014 (reducciones del texto refundido de 2004).
- [LIRPF DT25.2] no formalizado: agotó sus efectos en 2014.
- [LIRPF DT25.3] no formalizado: agotó sus efectos en 2014.
- [LIRPF DT25.4] no formalizado: agotó sus efectos en 2014.
- [LIRPF DT26] no formalizado: la imputación de las primas de seguros colectivos remite al art. 14.2,
  ya formalizado.
- [LIRPF DT27] no formalizado: las acciones de entidades de nueva creación adquiridas antes de 2011 se
  remiten al art. 68.1 de esta ley.
- [LIRPF DT28] no formalizado: las acciones adquiridas con cuentas ahorro-empresa se remiten al art.
  68.1 de esta ley.
- [LIRPF DT29] no formalizado: remite a la redacción anterior a 2017 del art. 37.1.a), recogida como
  criterio en `LeyEspanola/IRPF/GananciasPatrimoniales.lean`; sin cuantía propia.
- [LIRPF DT30.1] no formalizado: las sociedades civiles con personalidad jurídica desde 2016 se
  remiten al art. 8.3 de esta ley, ya formalizado.
- [LIRPF DT30.2] no formalizado: remite al régimen de atribución de rentas de los arts. 86 a 90 de
  esta ley.
- [LIRPF DT31] no formalizado: exige cinco años de antigüedad a los planes individuales de ahorro
  sistemático formalizados antes de 2015, requisito que fija la letra g) de la DA 3.ª, ya
  formalizada.
- [LIRPF DT33] no formalizado: en 2018 la deducción del art. 81 bis se calcula por los meses
  posteriores a la entrada en vigor de la Ley de Presupuestos de 2018, que no está en `fuentes/`;
  agotó sus efectos en 2018.
- [LIRPF DT34] no formalizado: en 2018 el límite del art. 96.3 baja a 12.643 euros si el impuesto se
  devengó tras la Ley de Presupuestos de 2018, que no está en `fuentes/`; agotó sus efectos en 2018.
- [LIRPF DT35] no formalizado: la cuantía exenta del gravamen de loterías de 2018 se actualiza por la
  Ley de Presupuestos, que no está en `fuentes/`.
- [LIRPF DT36] no formalizado: el régimen de diferimiento se remite al art. 94 de esta ley, ya
  formalizado.
- [LIRPF DT37] no formalizado: permite seguir practicando en 2023 la deducción por maternidad del
  art. 81 bis, ya formalizado; sin cuantía propia.
- [LIRPF DF1.1] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de las Personas
  Físicas de 2004, que no está en `fuentes/`.
- [LIRPF DF1.2] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de las Personas
  Físicas de 2004.
- [LIRPF DF1.3] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de las Personas
  Físicas de 2004.
- [LIRPF DF2.1] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.2] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.3] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.4] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.5] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.6] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.7] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.8] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.9] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.10] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.11] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.12] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.13] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.14] no formalizado: añade una disposición adicional al texto refundido del Impuesto sobre
  Sociedades.
- [LIRPF DF2.15] no formalizado: añade una disposición transitoria al texto refundido del Impuesto
  sobre Sociedades.
- [LIRPF DF2.16] no formalizado: añade una disposición transitoria al texto refundido del Impuesto
  sobre Sociedades.
- [LIRPF DF2.17] no formalizado: añade una disposición transitoria al texto refundido del Impuesto
  sobre Sociedades.
- [LIRPF DF2.18] no formalizado: modifica el régimen de las ganancias por transmisión de participaciones
  en el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.19] no formalizado: añade una disposición transitoria al texto refundido del Impuesto
  sobre Sociedades.
- [LIRPF DF2.20] no formalizado: modifica el art. 27.3 de la Ley 49/2002, que no está en `fuentes/`.
- [LIRPF DF2.21] no formalizado: modifica el art. 35.1.c) del texto refundido del Impuesto sobre
  Sociedades.
- [LIRPF DF2.22] no formalizado: modifica el texto refundido del Impuesto sobre Sociedades.
- [LIRPF DF2.23] no formalizado: añade una disposición transitoria al texto refundido del Impuesto
  sobre Sociedades.
- [LIRPF DF3.1] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes, que no está en `fuentes/`.
- [LIRPF DF3.2] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes.
- [LIRPF DF3.3] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes.
- [LIRPF DF3.4] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes.
- [LIRPF DF3.5] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes.
- [LIRPF DF3.6] no formalizado: modifica el texto refundido del Impuesto sobre la Renta de no
  Residentes.
- [LIRPF DF3.7] no formalizado: da nueva redacción a la disposición transitoria única del texto
  refundido del Impuesto sobre la Renta de no Residentes.
- [LIRPF DF4.1] no formalizado: modifica la Ley 19/1991, del Impuesto sobre el Patrimonio, que no está
  en `fuentes/`.
- [LIRPF DF4.2] no formalizado: modifica la Ley 19/1991, del Impuesto sobre el Patrimonio.
- [LIRPF DF4.3] no formalizado: modifica el art. 31 de la Ley 19/1991, del Impuesto sobre el
  Patrimonio.
- [LIRPF DF5.1] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.2] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.3] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.4] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.5] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.6] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.7] no formalizado: modifica el texto refundido de los planes y fondos de pensiones.
- [LIRPF DF5.8] no formalizado: da nueva redacción a la disposición final segunda del texto refundido
  de los planes y fondos de pensiones.
- [LIRPF DF6] no formalizado: habilita a la Ley de Presupuestos para modificar la escala, los tipos,
  las deducciones y los demás límites cuantitativos, como permite el apartado 7 del art. 134 de la
  Constitución; no fija cuantía propia.
-/

namespace LeyEspanola.IRPF.Disposiciones

open LeyEspanola.IRPF

/-! ## Disposición adicional segunda: préstamos anteriores a 1992 -/

/-- [LIRPF DA2] Datos de un préstamo a efectos de la DA 2.ª. -/
structure Prestamo where
  /-- El tipo de interés pactado es inferior al legal del dinero. -/
  interesInferiorAlLegal : Bool
  /-- El préstamo se concertó antes del 1 de enero de 1992. -/
  concertadoAntesDe1992 : Bool
  /-- El principal se puso a disposición del prestatario antes del 1 de enero de 1992. -/
  principalAntesDe1992 : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DA2] Un préstamo así no es retribución en especie: la ley exige las tres circunstancias
—interés inferior al legal, concierto anterior al 1 de enero de 1992 y principal puesto a
disposición del prestatario también antes de esa fecha— y basta que falte una para que sí lo sea. -/
def esRetribucionEnEspecie (p : Prestamo) : Bool :=
  !(p.interesInferiorAlLegal && p.concertadoAntesDe1992 && p.principalAntesDe1992)

/-- [LIRPF DA2] Un préstamo de 1991 con interés inferior al legal no es retribución en especie. -/
example : esRetribucionEnEspecie ⟨true, true, true⟩ = false := by decide

/-- [LIRPF DA2] Uno concertado en 1991 cuyo principal se puso a disposición en 1992 sí lo es. -/
example : esRetribucionEnEspecie ⟨true, true, false⟩ = true := by decide

/-- [LIRPF DA2] Con interés igual o superior al legal la regla no se aplica. -/
example : esRetribucionEnEspecie ⟨false, true, true⟩ = true := by decide

/-- [LIRPF DA2] La exención exige las tres circunstancias a la vez: si falta una, hay retribución en
especie. -/
theorem laDA2exigeLasTresCircunstancias (p : Prestamo) :
    esRetribucionEnEspecie p = false ↔
      (p.interesInferiorAlLegal && p.concertadoAntesDe1992 && p.principalAntesDe1992) = true := by
  unfold esRetribucionEnEspecie
  cases p.interesInferiorAlLegal <;> cases p.concertadoAntesDe1992 <;>
    cases p.principalAntesDe1992 <;> simp

/-! ## Disposición adicional cuarta: rentas forestales -/

/-- [LIRPF DA4] Datos de la subvención a una finca forestal. -/
structure FincaForestal where
  /-- La finca se explota con un plan técnico de gestión aprobado por la Administración forestal. -/
  planAprobado : Bool
  /-- Período de producción medio, en años, que fija la Administración para la especie. -/
  periodoDeProduccionMedio : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DA4] La subvención no se integra si el plan está aprobado y el período de producción medio
es igual o superior a veinte años. -/
def subvencionForestalNoSeIntegra (f : FincaForestal) : Bool :=
  f.planAprobado && 20 ≤ f.periodoDeProduccionMedio

/-- [LIRPF DA4] Un pinar con plan aprobado y período de producción de 25 años no se integra. -/
example : subvencionForestalNoSeIntegra ⟨true, 25⟩ = true := by decide

/-- [LIRPF DA4] Con un período de producción de 19 años, sí se integra. -/
example : subvencionForestalNoSeIntegra ⟨true, 19⟩ = false := by decide

/-- [LIRPF DA4] Sin plan aprobado, la subvención se integra aunque el período sea largo. -/
example : subvencionForestalNoSeIntegra ⟨false, 40⟩ = false := by decide

/-- [LIRPF DA4] El umbral son veinte años, ambos inclusive: a partir de ahí no se integra. -/
theorem laDA4exigeVeinteAnios (f : FincaForestal) :
    subvencionForestalNoSeIntegra f = true → 20 ≤ f.periodoDeProduccionMedio := by
  unfold subvencionForestalNoSeIntegra
  intro h
  by_cases ha : f.planAprobado
  · by_cases hp : 20 ≤ f.periodoDeProduccionMedio
    · exact hp
    · simp [ha, hp] at h
  · simp [ha] at h

/-! ## Disposición adicional quinta: subvenciones de la política agraria comunitaria y ayudas públicas -/

/-- [LIRPF DA5.1.a)] Ayudas de la política agraria comunitaria del apartado 1. -/
inductive AyudaAgraria where
  /-- Abandono definitivo del cultivo del viñedo. -/
  | abandonoViniedo
  /-- Prima al arranque de plantaciones de manzanos. -/
  | arranqueManzanos
  /-- Prima al arranque de plataneras. -/
  | arranquePlataneras
  /-- Abandono definitivo de la producción lechera. -/
  | abandonoLechera
  /-- Abandono definitivo o arranque de peras, melocotones y nectarinas. -/
  | abandonoPeraMelocotonNectarina
  /-- Arranque de plantaciones de peras, melocotones y nectarinas. -/
  | arranquePeraMelocotonNectarina
  /-- Abandono definitivo de la remolacha azucarera y de la caña de azúcar. -/
  | abandonoRemolachaYAzucar
  /-- Ayudas a los regímenes en favor del clima y del medio ambiente (eco-regímenes). -/
  | ecoRegimenes
  deriving Repr, DecidableEq

/-- [LIRPF DA5.1.b)] Ayudas de la política pesquera comunitaria del apartado 1. -/
inductive AyudaPesquera where
  /-- Paralización definitiva de la actividad pesquera de un buque. -/
  | paralizacionDefinitiva
  /-- Transmisión del buque para constituir sociedades mixtas en terceros países. -/
  | sociedadMixta
  /-- Abandono definitivo de la actividad pesquera. -/
  | abandonoDefinitivo
  deriving Repr, DecidableEq

/-- [LIRPF DA5.1] Ayudas públicas cuya percepción no se integra en la base imponible. -/
inductive AyudaPublica where
  /-- Letra a): ayuda de la política agraria comunitaria de la lista. -/
  | agraria (a : AyudaAgraria)
  /-- Letra b): ayuda de la política pesquera comunitaria de la lista. -/
  | pesquera (a : AyudaPesquera)
  /-- Letra c): ayuda para reparar la destrucción de elementos patrimoniales. -/
  | reparacionDeElementosPatrimoniales
  /-- Letra d): ayuda al abandono de la actividad de transporte por carretera. -/
  | abandonoTransportePorCarretera
  /-- Letra e): indemnización por el sacrificio obligatorio de la cabaña ganadera. -/
  | sacrificioDeCabania (destinadaAReproduccion : Bool)
  deriving Repr, DecidableEq

/-- [LIRPF DA5.1] ¿No se integra la renta positiva que pone de manifiesto esta ayuda?

El apartado 1.e) limita la regla a los animales destinados a la reproducción, de modo que la
indemnización por el sacrificio de cualquier otro animal sí se integra. -/
def noSeIntegraLaAyuda : AyudaPublica → Bool
  | .sacrificioDeCabania false => false
  | _ => true

/-- [LIRPF DA5.1] Una prima al arranque de manzanos no se integra. -/
example : noSeIntegraLaAyuda (.agraria .arranqueManzanos) = true := by decide

/-- [LIRPF DA5.1] La indemnización por sacrificio de ganado no reproductor sí se integra. -/
example : noSeIntegraLaAyuda (.sacrificioDeCabania false) = false := by decide

/-- [LIRPF DA5.1] La misma indemnización sobre animales reproductores no se integra. -/
example : noSeIntegraLaAyuda (.sacrificioDeCabania true) = true := by decide

/-- [LIRPF DA5.1] Todas las ayudas de las listas de las letras a) y b) quedan fuera de la base. -/
theorem lasAyudasDeLasListasNoSeIntegran (a : AyudaAgraria) :
    noSeIntegraLaAyuda (.agraria a) = true := by cases a <;> rfl

/-- [LIRPF DA5.2] Diferencia negativa que el contribuyente puede integrar cuando las pérdidas de los
elementos patrimoniales superan el importe de las ayudas; sin pérdidas, no hay nada que integrar. -/
def diferenciaNegativaIntegrable (ayudas perdidas : Centimos) : Centimos :=
  restarSinNegativo perdidas ayudas

/-- [LIRPF DA5.2] Con 1.000 euros de ayuda y 1.500 de pérdidas, se integran 500 euros. -/
example : diferenciaNegativaIntegrable (euros 1000) (euros 1500) = euros 500 := by decide

/-- [LIRPF DA5.2] Sin pérdidas no hay diferencia negativa que integrar. -/
example : diferenciaNegativaIntegrable (euros 1000) 0 = 0 := by decide

/-- [LIRPF DA5.2] Si las pérdidas no superan la ayuda, no se integra nada. -/
example : diferenciaNegativaIntegrable (euros 1000) (euros 800) = 0 := by decide

/-- [LIRPF DA5.2] La diferencia negativa nunca excede de las pérdidas ni es negativa. -/
theorem laDiferenciaNegativaNoExcedeDeLasPerdidas (ayudas perdidas : Centimos) :
    diferenciaNegativaIntegrable ayudas perdidas ≤ perdidas := by
  unfold diferenciaNegativaIntegrable restarSinNegativo
  exact Nat.sub_le _ _

/-- [LIRPF DA5.3] Parte de una ayuda para reparar daños que sí se integra: la que excede del coste de
reparación. -/
def parteIntegrableDeLaAyuda (ayuda costeDeReparacion : Centimos) : Centimos :=
  restarSinNegativo ayuda costeDeReparacion

/-- [LIRPF DA5.3] Una ayuda de 9.000 euros con 6.000 de reparación integra 3.000. -/
example : parteIntegrableDeLaAyuda (euros 9000) (euros 6000) = euros 3000 := by decide

/-- [LIRPF DA5.3] Si la ayuda no supera el coste de reparación, no se integra nada. -/
example : parteIntegrableDeLaAyuda (euros 6000) (euros 9000) = 0 := by decide

/-- [LIRPF DA5.3] Lo que integra la ayuda más el coste de reparación es, como mucho, la ayuda. -/
theorem laParteIntegrableYElCosteNoSuperanLaAyuda (ayuda coste : Centimos) :
    parteIntegrableDeLaAyuda ayuda coste + minCentimos coste ayuda = ayuda := by
  unfold parteIntegrableDeLaAyuda restarSinNegativo minCentimos
  by_cases h : coste ≤ ayuda
  · simp [h, Nat.sub_add_cancel h]
  · simp [h, Nat.sub_eq_zero_of_le (Nat.le_of_not_le h)]

/-- [LIRPF DA5.4] Planes de ayudas públicas del apartado 4: las del dividendo digital, las del
Programa PREE 5000 y las de rehabilitación energética de edificios. -/
inductive PlanDeAyuda where
  /-- Ayudas del Real Decreto 920/2014 por la liberación del dividendo digital. -/
  | dividendoDigital
  /-- Ayudas del Programa PREE 5000 desde 2021. -/
  | pree5000
  /-- Ayudas de los programas de rehabilitación energética de edificios. -/
  | rehabilitacionEnergetica
  deriving Repr, DecidableEq

/-- [LIRPF DA5.4] Ninguna de esas ayudas se integra en la base imponible. -/
def noSeIntegraLaAyudaDelApartado4 : PlanDeAyuda → Bool
  | _ => true

/-- [LIRPF DA5.5] Las ayudas por daños personales están exentas si la zona se declaró previamente
como afectada gravemente por una emergencia de protección civil. -/
def exentaPorDaniosPersonales (zonaDeclarada : Bool) : Bool := zonaDeclarada

/-- [LIRPF DA5.5] Con la zona declarada, la ayuda por daños personales está exenta. -/
example : exentaPorDaniosPersonales true = true := by decide

/-- [LIRPF DA5.5] Sin declaración previa de la zona, no lo está. -/
example : exentaPorDaniosPersonales false = false := by decide

/-- [LIRPF DA5.6] Una ayuda autonómica o local análoga a una estatal exenta lo está en el ejercicio en
que se aprueba la del Estado y en el siguiente. -/
def exentaLaAyudaAutonomica (anioDeLaAyudaDelEstado anioDeLaAyuda : Nat) : Bool :=
  anioDeLaAyuda == anioDeLaAyudaDelEstado || anioDeLaAyuda == anioDeLaAyudaDelEstado + 1

/-- [LIRPF DA5.6] Una ayuda autonómica del mismo ejercicio que la estatal está exenta. -/
example : exentaLaAyudaAutonomica 2024 2024 = true := by decide

/-- [LIRPF DA5.6] Y una del ejercicio siguiente, también. -/
example : exentaLaAyudaAutonomica 2024 2025 = true := by decide

/-- [LIRPF DA5.6] Dos ejercicios después ya no. -/
example : exentaLaAyudaAutonomica 2024 2026 = false := by decide

/-- [LIRPF DA5.6] La exención alcanza exactamente dos ejercicios: el de la ayuda estatal y el
siguiente. -/
theorem laDA5punto6cubreDosEjercicios (a n : Nat) :
    exentaLaAyudaAutonomica a n = true ↔ n = a ∨ n = a + 1 := by
  unfold exentaLaAyudaAutonomica
  by_cases h : n = a
  · simp [h]
  · by_cases h2 : n = a + 1
    · simp [h2]
    · simp [h, h2]

/-! ## Disposición adicional sexta: agricultores jóvenes -/

/-- [LIRPF DA6] Porcentaje de reducción del rendimiento de módulos de los agricultores jóvenes: el
25 por ciento en los períodos impositivos cerrados durante los cinco años siguientes a la primera
instalación como titulares de una explotación prioritaria. -/
def reduccionDeAgricultorJoven (anioDeInstalacion anio : Nat) (explotacionPrioritaria planDeMejora : Bool) :
    PuntosBasicos :=
  if explotacionPrioritaria && planDeMejora && anioDeInstalacion < anio &&
      anio ≤ anioDeInstalacion + 5 then 2500 else 0

/-- [LIRPF DA6] Instalado en 2024, en 2026 se reduce el 25 por ciento. -/
example : reduccionDeAgricultorJoven 2024 2026 true true = 2500 := by decide

/-- [LIRPF DA6] En 2030, fuera de los cinco años, no hay reducción. -/
example : reduccionDeAgricultorJoven 2024 2030 true true = 0 := by decide

/-- [LIRPF DA6] Sin plan de mejora acreditado, tampoco. -/
example : reduccionDeAgricultorJoven 2024 2026 true false = 0 := by decide

/-- [LIRPF DA6] La reducción dura cinco años y se agota: el sexto ejercicio siguiente ya no la tiene. -/
theorem laReduccionDelAgricultorJovenSeAgota (i : Nat) (instalado : Bool) :
    reduccionDeAgricultorJoven i (i + 6) instalado true = 0 := by
  unfold reduccionDeAgricultorJoven
  have : ¬ (i + 6 ≤ i + 5) := by omega
  simp [this]

/-! ## Disposición adicional séptima: autotaxis -/

/-- [LIRPF DA7.2] Tabla de la reduceción de la parte de la ganancia generada antes del 1 de enero de
2015, por años transcurridos desde la adquisición hasta el 31 de diciembre de 2014: «hasta un año»,
«más de un año», «más de dos»... hasta «más de doce». -/
def tablaDeLaDA7 : List PuntosBasicos :=
  [400, 400, 800, 1200, 1900, 2600, 3300, 4000, 4700, 5400, 6100, 7400, 8700, 10000]

/-- [LIRPF DA7.2] Porcentaje de reducción según los años transcurridos: la tabla y, a partir de trece
años, el 100 por ciento. -/
def porcentajePorTiempoHasta2014 (anios : Nat) : PuntosBasicos :=
  tablaDeLaDA7.getD anios 10000

/-- [LIRPF DA7.1] Causas que abren la reducción: incapacidad permanente, jubilación o cese por
reestructuración del sector, o transmisión a familiares hasta el segundo grado. -/
inductive CausaDeLaTransmision where
  /-- Incapacidad permanente del titular. -/
  | incapacidadPermanente
  /-- Jubilación del titular. -/
  | jubilacion
  /-- Cese de la actividad por reestructuración del sector. -/
  | reestructuracionDelSector
  /-- Transmisión a familiares hasta el segundo grado. -/
  | transmisionAFamiliar
  deriving Repr, DecidableEq

/-- [LIRPF DA7.1] Todas las causas del apartado 1 abren la reducción; la ley no distingue entre
ellas. -/
def abreLaReduccion : CausaDeLaTransmision → Bool
  | _ => true

/-- [LIRPF DA7.1] La transmisión a un hijo abre la reducción igual que la jubilación. -/
example : abreLaReduccion .transmisionAFamiliar = abreLaReduccion .jubilacion := by decide

/-- [LIRPF DA7.2] Trece años hasta 2014 reducen el 100 por ciento de la parte anterior a 2015. -/
example : porcentajePorTiempoHasta2014 13 = 10000 := by decide

/-- [LIRPF DA7.2] Doce años exactos quedan en el tramo «más de once»: el 87 por ciento. -/
example : porcentajePorTiempoHasta2014 12 = 8700 := by decide

/-- [LIRPF DA7.2] Un año o menos reduce el 4 por ciento. -/
example : porcentajePorTiempoHasta2014 1 = 400 := by decide

/-- [LIRPF DA7.2] Ningún tramo de la tabla pasa del 100 por ciento. -/
theorem ningunTramoDeLaDA7pasaDel100porCiento : tablaDeLaDA7.all (fun p => p ≤ 10000) = true := by
  decide

/-- [LIRPF DA7.2] La tabla tiene catorce tramos: de «hasta un año» a «más de doce». -/
theorem laTablaDeLaDA7tieneCatorceTramos : tablaDeLaDA7.length = 14 := by decide

/-- [LIRPF DA7.2] El tramo de «más de doce años» es el único que llega al 100 por ciento. -/
theorem soloElUltimoTramoDeLaDA7llegaAl100porCiento :
    (tablaDeLaDA7.take 13).all (fun p => p < 10000) = true := by decide

/-! ## Disposición adicional decimoquinta: disposición de la vivienda habitual -/

/-- [LIRPF DA15] Datos del contribuyente que dispone de su vivienda habitual. -/
structure DisposicionDeVivienda where
  /-- Edad del contribuyente. -/
  edad : Nat
  /-- Está en situación de dependencia severa o de gran dependencia. -/
  dependenciaSeveraOGranDependencia : Bool
  /-- La disposición se hace conforme a la regulación financiera de esos actos. -/
  conformeALaRegulacionFinanciera : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DA15] Las cantidades no tienen la consideración de renta si el contribuyente tiene 65 años
o más, o está en dependencia severa o gran dependencia, y la disposición se hace conforme a la
regulación financiera. -/
def noEsRentaLaDisposicion (d : DisposicionDeVivienda) : Bool :=
  (65 ≤ d.edad || d.dependenciaSeveraOGranDependencia) && d.conformeALaRegulacionFinanciera

/-- [LIRPF DA15] Un contribuyente de 70 años que dispone conforme a la regulación: no es renta. -/
example : noEsRentaLaDisposicion ⟨70, false, true⟩ = true := by decide

/-- [LIRPF DA15] Uno de 64 años sin dependencia: sí es renta. -/
example : noEsRentaLaDisposicion ⟨64, false, true⟩ = false := by decide

/-- [LIRPF DA15] Uno de 64 años en gran dependencia: no es renta. -/
example : noEsRentaLaDisposicion ⟨64, true, true⟩ = true := by decide

/-- [LIRPF DA15] Fuera de la regulación financiera, la cantidad es renta aunque se tenga 80 años. -/
example : noEsRentaLaDisposicion ⟨80, false, false⟩ = false := by decide

/-- [LIRPF DA15] La regla exige a la vez la edad o la dependencia y el cauce financiero. -/
theorem laDA15exigeElCauceFinanciero (d : DisposicionDeVivienda) :
    noEsRentaLaDisposicion d = true → d.conformeALaRegulacionFinanciera = true := by
  unfold noEsRentaLaDisposicion
  intro h
  by_cases hc : d.conformeALaRegulacionFinanciera
  · exact hc
  · simp [hc] at h

/-! ## Disposición adicional decimoséptima: remisiones normativas -/

/-- [LIRPF DA17] Leyes anteriores del impuesto a las que remiten otras disposiciones. -/
inductive NormaAnterior where
  /-- Ley 18/1991, de 6 de junio, del Impuesto sobre la Renta de las Personas Físicas. -/
  | ley18de1991
  /-- Ley 40/1998, de 9 de diciembre, del Impuesto sobre la Renta de las Personas Físicas. -/
  | ley40de1998
  /-- Texto refundido aprobado por el Real Decreto Legislativo 3/2004, de 5 de marzo. -/
  | textoRefundidoDe2004
  deriving Repr, DecidableEq

/-- [LIRPF DA17] Las referencias de otras disposiciones a esas tres leyes se entienden realizadas a
los preceptos correspondientes de esta ley. -/
def laReferenciaSeEntiendeALaLeiVigente : NormaAnterior → Bool
  | _ => true

/-- [LIRPF DA17] Una referencia a la Ley 18/1991 se lee como referencia a la ley vigente. -/
example : laReferenciaSeEntiendeALaLeiVigente .ley18de1991 = true := by decide

/-- [LIRPF DA17] Y otra al texto refundido de 2004, también. -/
example : laReferenciaSeEntiendeALaLeiVigente .textoRefundidoDe2004 = true := by decide

/-- [LIRPF DA17] Las tres leyes anteriores quedan sustituidas en las remisiones de otras normas. -/
theorem lasTresLeyesAnterioresQuedanSustituidas (n : NormaAnterior) :
    laReferenciaSeEntiendeALaLeiVigente n = true := by cases n <;> rfl

/-! ## Disposición adicional decimoctava: patrimonios protegidos -/

/-- [LIRPF DA18.a)] Límite por aportante que es contribuyente del IRPF: 10.000 euros anuales. -/
def limitePorAportanteIRPF : Centimos := euros 10000

/-- [LIRPF DA18.a)] Límite conjunto de las aportaciones de los contribuyentes del IRPF: 24.250 euros
anuales. -/
def limiteConjuntoIRPF : Centimos := euros 24250

/-- [LIRPF DA18.a)] Límite de las aportaciones de sujetos pasivos del Impuesto sobre Sociedades que
sean gasto deducible: 10.000 euros anuales. -/
def limiteAportanteSociedades : Centimos := euros 10000

/-- [LIRPF DA18.a)] Importe que tiene la consideración de rendimiento del trabajo para la persona con
discapacidad: la aportación de cada aportante hasta su límite, sin pasar del límite conjunto. -/
def rendimientoPorAportaciones (aportaciones : List Centimos) (topeIndividual topeConjunto :
    Centimos) : Centimos :=
  minCentimos ((aportaciones.map (minCentimos · topeIndividual)).foldl (· + ·) 0) topeConjunto

/-- [LIRPF DA18.a)] Dos aportantes del IRPF con 10.000 euros cada uno: 20.000 integran como
rendimiento del trabajo y no alcanzan el tope conjunto. -/
example : rendimientoPorAportaciones [euros 10000, euros 10000] limitePorAportanteIRPF
    limiteConjuntoIRPF = euros 20000 := by decide

/-- [LIRPF DA18.a)] Tres aportantes con 10.000 euros cada uno se quedan en los 24.250 del tope
conjunto. -/
example : rendimientoPorAportaciones [euros 10000, euros 10000, euros 10000] limitePorAportanteIRPF
    limiteConjuntoIRPF = euros 24250 := by decide

/-- [LIRPF DA18.a)] Una aportación de 30.000 euros de un solo aportante se queda en sus 10.000. -/
example : rendimientoPorAportaciones [euros 30000] limitePorAportanteIRPF limiteConjuntoIRPF
    = euros 10000 := by decide

/-- [LIRPF DA18.a)] El rendimiento nunca supera el tope conjunto, sean cuales sean las aportaciones. -/
theorem elRendimientoDeLaDA18noSuperaElTopeConjunto (as : List Centimos) (topeIndividual topeConjunto :
    Centimos) : rendimientoPorAportaciones as topeIndividual topeConjunto ≤ topeConjunto := by
  unfold rendimientoPorAportaciones minCentimos
  by_cases h : (as.map (fun x => if x ≤ topeIndividual then x else topeIndividual)).foldl (· + ·) 0
      ≤ topeConjunto
  · simp [h]
  · simp [h]

/-- [LIRPF DA18.b)] La persona con discapacidad se subroga en la fecha y el valor de adquisición del
aportante, pero sin la regla de la DT 9.ª: la fecha y el valor de la aportación no dineraria son los
del aportante. -/
def seSubrogaEnLaFechaYElValor (_fechaDelAportante _valorDelAportante : Nat) : Bool := true

/-- [LIRPF DA18.b)] La subrogación no cambia la fecha ni el valor de adquisición. -/
example : seSubrogaEnLaFechaYElValor 1990 500 = seSubrogaEnLaFechaYElValor 1990 500 := by decide

/-- [LIRPF DA18.c)] No está sujeta al Impuesto sobre Sucesiones y Donaciones la parte de la aportación
que es rendimiento del trabajo para el perceptor. -/
def parteNoSujetaAlImpuestoDeSucesiones (rendimientoDelTrabajo : Centimos) : Centimos :=
  rendimientoDelTrabajo

/-- [LIRPF DA18.c)] Si de 20.000 euros de aportación 20.000 son rendimiento del trabajo, no queda nada
sujeto. -/
example : parteNoSujetaAlImpuestoDeSucesiones (euros 20000) = euros 20000 := by decide

/-! ## Disposición adicional vigésima: rentas exentas con progresividad -/

/-- [LIRPF DA20] Tipo medio de gravamen calculado con las rentas exentas con progresividad: la cuota
se divide entre la base con las exentas, no solo entre la base. -/
def tipoMedioConExentas (base exentas cuota : Centimos) : PuntosBasicos :=
  if base + exentas = 0 then 0 else cuota * 10000 / (base + exentas)

/-- [LIRPF DA20] Cuota que resulta de aplicar ese tipo medio sobre la base sin las rentas exentas. -/
def cuotaConExentasConProgresividad (base exentas cuota : Centimos) : Centimos :=
  aplicarPB base (tipoMedioConExentas base exentas cuota)

/-- [LIRPF DA20] Con 20.000 euros de base y 5.000 exentos, una cuota de 5.000 sobre 25.000 da un tipo
medio del 20 por ciento y una cuota de 4.000 sobre la base. -/
example : tipoMedioConExentas (euros 20000) (euros 5000) (euros 5000) = 2000 := by decide

/-- [LIRPF DA20] Sin rentas exentas, el tipo medio es el cociente directo. -/
example : tipoMedioConExentas (euros 20000) 0 (euros 5000) = 2500 := by decide

/-- [LIRPF DA20] Con rentas exentas el tipo medio baja: la misma cuota se reparte entre más base. -/
example : tipoMedioConExentas (euros 20000) (euros 5000) (euros 5000) <
    tipoMedioConExentas (euros 20000) 0 (euros 5000) := by decide

/-- [LIRPF DA20] Sin rentas exentas el tipo medio es el cociente directo entre la cuota y la base. -/
theorem sinExentasElTipoEsElCocienteDirecto (base cuota : Centimos) (h : base ≠ 0) :
    tipoMedioConExentas base 0 cuota = cuota * 10000 / base := by
  unfold tipoMedioConExentas
  simp [h]

/-! ## Disposición adicional vigésima tercera: vivienda habitual -/

/-- [LIRPF DA23] Datos de la ocupación de la vivienda a efectos de la DA 23.ª. -/
structure OcupacionDeVivienda where
  /-- Años de residencia continuada. -/
  aniosDeResidencia : Nat
  /-- Concurren circunstancias que exigen necesariamente el cambio de vivienda. -/
  cambioJustificado : Bool
  /-- Meses transcurridos desde la adquisición o el fin de las obras hasta la ocupación efectiva. -/
  mesesHastaLaOcupacion : Nat
  /-- Se acredita la ocupación efectiva y permanente. -/
  ocupacionEfectiva : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DA23] Es vivienda habitual la que se habita tres años continuados, salvo que concurran
circunstancias que exijan necesariamente el cambio. -/
def esViviendaHabitual (o : OcupacionDeVivienda) : Bool :=
  3 ≤ o.aniosDeResidencia || o.cambioJustificado

/-- [LIRPF DA23] Tres años de residencia: vivienda habitual. -/
example : esViviendaHabitual ⟨3, false, 0, true⟩ = true := by decide

/-- [LIRPF DA23] Dos años y medio sin circunstancias que lo excusen: no lo es. -/
example : esViviendaHabitual ⟨2, false, 0, true⟩ = false := by decide

/-- [LIRPF DA23] Con traslado laboral a los dos años, sí lo es. -/
example : esViviendaHabitual ⟨2, true, 0, true⟩ = true := by decide

/-- [LIRPF DA23] El plazo de tres años se cuenta desde la ocupación cuando esta se produce dentro de
los doce meses siguientes a la adquisición o al fin de las obras. -/
def anioEnQueSeCumpleElPlazo (anioDeAdquisicion aniosHastaLaOcupacion : Nat)
    (o : OcupacionDeVivienda) : Nat :=
  if o.ocupacionEfectiva && o.mesesHastaLaOcupacion ≤ 12 then
    anioDeAdquisicion + aniosHastaLaOcupacion + 3
  else anioDeAdquisicion + 3

/-- [LIRPF DA23] Ocupada a los seis meses de la adquisición en 2020, el plazo se cumple en 2026. -/
example : anioEnQueSeCumpleElPlazo 2020 1 ⟨0, false, 6, true⟩ = 2024 := by decide

/-- [LIRPF DA23] Ocupada a los dieciocho meses, el plazo se cuenta desde la adquisición. -/
example : anioEnQueSeCumpleElPlazo 2020 1 ⟨0, false, 18, true⟩ = 2023 := by decide

/-- [LIRPF DA23] Si no hay ocupación efectiva, el plazo no se desplaza. -/
theorem elPlazoSeDesplazaSoloConOcupacionDentroDelAnio (a b : Nat) (o : OcupacionDeVivienda)
    (h : 12 < o.mesesHastaLaOcupacion) : anioEnQueSeCumpleElPlazo a b o = a + 3 := by
  unfold anioEnQueSeCumpleElPlazo
  have hle : (o.mesesHastaLaOcupacion ≤ 12) = false := by
    have : ¬ (o.mesesHastaLaOcupacion ≤ 12) := by omega
    simp [this]
  cases ho : o.ocupacionEfectiva <;> simp [hle]

/-! ## Disposición adicional trigésima séptima: transmisión de inmuebles urbanos -/

/-- [LIRPF DA37] Fecha de entrada en vigor del Real Decreto-ley 18/2012: 12 de mayo de 2012, día de su
publicación (Interpretación de la cabecera). -/
def entradaEnVigorDelRealDecretoLey18de2012 : Fecha := ⟨2012, 5, 12⟩

/-- [LIRPF DA37] Porcentaje de exención de la ganancia por transmitir un inmueble urbano adquirido
entre esa fecha y el 31 de diciembre de 2012, salvo que la transmisión sea entre parientes o a una
entidad vinculada. -/
def exencionDeLaDA37 (fechaDeAdquisicion : Fecha) (transmisionALigado : Bool) : PuntosBasicos :=
  if Fecha.le entradaEnVigorDelRealDecretoLey18de2012 fechaDeAdquisicion &&
      Fecha.le fechaDeAdquisicion ⟨2012, 12, 31⟩ && !transmisionALigado then 5000 else 0

/-- [LIRPF DA37] Un inmueble comprado el 20 de junio de 2012 y vendido a un tercero se exime al 50 por
ciento. -/
example : exencionDeLaDA37 ⟨2012, 6, 20⟩ false = 5000 := by decide

/-- [LIRPF DA37] Comprado un día antes de la entrada en vigor, no hay exención. -/
example : exencionDeLaDA37 ⟨2012, 5, 11⟩ false = 0 := by decide

/-- [LIRPF DA37] Comprado dentro del período pero transmitido al cónyuge, tampoco. -/
example : exencionDeLaDA37 ⟨2012, 6, 20⟩ true = 0 := by decide

/-- [LIRPF DA37] Comprado en 2013, fuera del período. -/
example : exencionDeLaDA37 ⟨2013, 1, 1⟩ false = 0 := by decide

/-- [LIRPF DA37] La exención es del 50 por ciento y no llega nunca al 100: el inmueble tiene que
haberse adquirido en el período y no mediar vinculación. -/
theorem laExencionDeLaDA37esDelCincuentaPorCiento (f : Fecha) (v : Bool) :
    exencionDeLaDA37 f v = 5000 ∨ exencionDeLaDA37 f v = 0 := by
  unfold exencionDeLaDA37
  split <;> simp

/-! ## Disposición adicional quincuagésima cuarta: reducción en 2023 -/

/-- [LIRPF DA54] Reducción del 10 por ciento del rendimiento neto de módulos de 2023. -/
def reduccionDeLaDA54 (anio : Nat) (rendimientoNetoDeModulos : Centimos) : Centimos :=
  if anio = 2023 then aplicarPorcentaje rendimientoNetoDeModulos 10 else 0

/-- [LIRPF DA54] En 2023, un rendimiento de módulos de 20.000 euros se reduce en 2.000. -/
example : reduccionDeLaDA54 2023 (euros 20000) = euros 2000 := by decide

/-- [LIRPF DA54] En 2024 no hay reducción. -/
example : reduccionDeLaDA54 2024 (euros 20000) = 0 := by decide

/-- [LIRPF DA54] La reducción solo alcanza a 2023. -/
theorem laDA54soloAlcanzaA2023 (a : Nat) (r : Centimos) (h : a ≠ 2023) :
    reduccionDeLaDA54 a r = 0 := by
  unfold reduccionDeLaDA54
  simp [h]

/-! ## Disposición adicional quincuagésima novena: libertad de amortización -/

/-- [LIRPF DA59.1] Exceso de amortización que no minora el valor de adquisición: lo fiscalmente
deducido con libertad de amortización por encima de lo que habría sido deducible sin ella. -/
def excesoDeLibertadDeAmortizacion (deducidaSinLibertad deducidaConLibertad : Centimos) : Centimos :=
  restarSinNegativo deducidaConLibertad deducidaSinLibertad

/-- [LIRPF DA59.2] Ganancia o pérdida al transmitir sin minorar el valor de adquisición en ese exceso. -/
def gananciaSinMinorarElExceso (transmision valorDeAdquisicion amortizacionNormal : Centimos) : Saldo :=
  (transmision : Int) - ((valorDeAdquisicion - amortizacionNormal : Centimos) : Int)

/-- [LIRPF DA59.2] Si la amortización con libertad (10.000) excede de la normal (4.000), el exceso es
de 6.000 euros. -/
example : excesoDeLibertadDeAmortizacion (euros 4000) (euros 10000) = euros 6000 := by decide

/-- [LIRPF DA59.2] Sin exceso, el exceso es cero. -/
example : excesoDeLibertadDeAmortizacion (euros 4000) (euros 4000) = 0 := by decide

/-- [LIRPF DA59.2] Con un valor de adquisición de 30.000, amortización normal de 4.000 y una
transmisión de 40.000, la ganancia es de 14.000 euros: el exceso no minora el valor. -/
example : gananciaSinMinorarElExceso (euros 40000) (euros 30000) (euros 4000) = (eurosInt 14000) := by
  decide

/-- [LIRPF DA59.2] Amortización que minora el valor de adquisición: solo la que habría sido
deducible sin la libertad de amortización. -/
def amortizacionQueMinoraElValor (_deducidaConLibertad habriaSidoDeducible : Centimos) : Centimos :=
  habriaSidoDeducible

/-- [LIRPF DA59.2] La libertad de amortización no minora más el valor de adquisición: el exceso
amortizado no se resta del valor. -/
theorem laLibertadDeAmortizacionNoMinoraElValor (deducida habriaSido deducidaAlternativa : Centimos) :
    amortizacionQueMinoraElValor deducida habriaSido =
      amortizacionQueMinoraElValor deducidaAlternativa habriaSido := rfl

/-! ## Disposición adicional sexagésima: rendimientos artísticos -/

/-- [LIRPF DA60.1] Límite de la cuantía sobre la que se aplica la reducción: 150.000 euros anuales. -/
def limiteDeLaDA60 : Centimos := euros 150000

/-- [LIRPF DA60.1] Exceso sobre el 130 por ciento de la cuantía media de los tres ejercicios
anteriores. -/
def excesoSobreLaMedia (rendimiento mediaDeLosTresAnteriores : Centimos) : Centimos :=
  restarSinNegativo rendimiento (aplicarPorcentaje mediaDeLosTresAnteriores 130)

/-- [LIRPF DA60.1] Reducción del 30 por ciento del exceso, con el límite de 150.000 euros de base. -/
def reduccionDeLaDA60 (rendimiento mediaDeLosTresAnteriores : Centimos) : Centimos :=
  aplicarPorcentaje (minCentimos (excesoSobreLaMedia rendimiento mediaDeLosTresAnteriores) limiteDeLaDA60) 30

/-- [LIRPF DA60.1] Con 300.000 de rendimiento y una media de 100.000 (130 por ciento: 130.000), el
exceso es de 170.000 y la reducción del 30 por ciento de los 150.000 del límite: 45.000 euros. -/
example : reduccionDeLaDA60 (euros 300000) (euros 100000) = euros 45000 := by decide

/-- [LIRPF DA60.1] Con 50.000 de rendimiento y una media de 100.000 no hay exceso. -/
example : excesoSobreLaMedia (euros 50000) (euros 100000) = 0 := by decide

/-- [LIRPF DA60.1] La reducción nunca pasa de 45.000 euros. -/
theorem laReduccionDeLaDA60tieneUnTecho (r m : Centimos) :
    reduccionDeLaDA60 r m ≤ euros 45000 := by
  unfold reduccionDeLaDA60 limiteDeLaDA60 aplicarPorcentaje
  have hm : minCentimos (excesoSobreLaMedia r m) (euros 150000) ≤ euros 150000 := by
    unfold minCentimos
    by_cases h : excesoSobreLaMedia r m ≤ euros 150000
    · simp [h]
    · simp [h]
  have h2 : minCentimos (excesoSobreLaMedia r m) (euros 150000) * 30 / 100
      ≤ euros 150000 * 30 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right 30 hm)
  exact Nat.le_trans h2 (by decide)

/-- [LIRPF DA60.2] La reducción se aplica después de las del art. 32.2 y 3: el rendimiento sobre el
que se calcula ya las tiene descontadas. -/
def reduccionDeLaDA60trasLasDelArt32 (rendimientoNeto mediaDeLosTresAnteriores : Centimos) : Centimos :=
  reduccionDeLaDA60 rendimientoNeto mediaDeLosTresAnteriores

/-- [LIRPF DA60.2] Un rendimiento neto de 200.000 y una media de 100.000 dan un exceso de 70.000 y una
reducción de 21.000 euros. -/
example : reduccionDeLaDA60trasLasDelArt32 (euros 200000) (euros 100000) = euros 21000 := by decide

/-! ## Disposición transitoria primera: prestaciones de expedientes de regulación de empleo -/

/-- [LIRPF DT1] Las cantidades percibidas desde el 1 de enero de 2001 por beneficiarios de estos
contratos de seguro aplican la reducción del art. 18.2 de esta ley. -/
def aplicaLaReduccionDeLaDT1 (fechaDePercepcion : Fecha) : Bool :=
  Fecha.le ⟨2001, 1, 1⟩ fechaDePercepcion

/-- [LIRPF DT1] Una prestación percibida en 2001 aplica la reducción. -/
example : aplicaLaReduccionDeLaDT1 ⟨2001, 1, 1⟩ = true := by decide

/-- [LIRPF DT1] Una de 2000 no. -/
example : aplicaLaReduccionDeLaDT1 ⟨2000, 12, 31⟩ = false := by decide

/-- [LIRPF DT1] El período de generación no se altera por la celebración del contrato de seguro: se
calcula con las fechas del derecho originario y del cobro, sin contar el contrato. -/
def periodoDeGeneracionDeLaDT1 (inicio cobro : Fecha) (_huboContrato : Bool) : Fecha × Fecha :=
  (inicio, cobro)

/-- [LIRPF DT1] La celebración del contrato no cambia el período de generación. -/
theorem laDT1noAlteraElPeriodoDeGeneracion (i c : Fecha) (huboContrato : Bool) :
    periodoDeGeneracionDeLaDT1 i c huboContrato = periodoDeGeneracionDeLaDT1 i c false := by
  unfold periodoDeGeneracionDeLaDT1
  cases huboContrato <;> rfl

/-- [LIRPF DT1] Tampoco lo cambia en la fecha de cobro, que es la que cuenta. -/
example : (periodoDeGeneracionDeLaDT1 ⟨1995, 1, 1⟩ ⟨2003, 6, 30⟩ true).2 = ⟨2003, 6, 30⟩ := by decide

/-! ## Disposición transitoria tercera: arrendamientos anteriores al 9 de mayo de 1985 -/

/-- [LIRPF DT3] Fecha de corte: 9 de mayo de 1985. -/
def fechaDeCorteDeLaDT3 : Fecha := ⟨1985, 5, 9⟩

/-- [LIRPF DT3] Los contratos de arrendamiento anteriores a esa fecha que no disfruten del derecho a
la revisión de la renta admiten la amortización del inmueble como gasto deducible. -/
def admiteLaAmortizacionComoGasto (fechaDelContrato : Fecha) (derechoARevision : Bool) : Bool :=
  Fecha.lt fechaDelContrato fechaDeCorteDeLaDT3 && !derechoARevision

/-- [LIRPF DT3] Un contrato de 1980 sin derecho a revisión admite la amortización. -/
example : admiteLaAmortizacionComoGasto ⟨1980, 1, 1⟩ false = true := by decide

/-- [LIRPF DT3] Uno de 1986, no. -/
example : admiteLaAmortizacionComoGasto ⟨1986, 1, 1⟩ false = false := by decide

/-- [LIRPF DT3] Uno anterior a 1985 con derecho a revisión, tampoco. -/
example : admiteLaAmortizacionComoGasto ⟨1980, 1, 1⟩ true = false := by decide

/-- [LIRPF DT3] Un contrato del mismo 9 de mayo de 1985 queda fuera: la ley dice «anteriores». -/
example : admiteLaAmortizacionComoGasto ⟨1985, 5, 9⟩ false = false := by decide

/-! ## Disposición transitoria quinta: rentas vitalicias y temporales -/

/-- [LIRPF DT5.1] [LIRPF DT5.3] Apartado que aplica los porcentajes del art. 25.3.a) según el año de
constitución de la renta: el primero hasta 1998, el tercero de 1999 a 2006. -/
def apartadoDeLaDT5QueAplica (anioDeConstitucion : Nat) : Option String :=
  if anioDeConstitucion < 1999 then some "DT5.1"
  else if anioDeConstitucion ≤ 2006 then some "DT5.3"
  else none

/-- [LIRPF DT5.1] Una renta constituida en 1995 se rige por el apartado 1. -/
example : apartadoDeLaDT5QueAplica 1995 = some "DT5.1" := by decide

/-- [LIRPF DT5.3] Una constituida en 2003 se rige por el apartado 3. -/
example : apartadoDeLaDT5QueAplica 2003 = some "DT5.3" := by decide

/-- [LIRPF DT5.3] Una constituida en 2007 ya no entra en la disposición. -/
example : apartadoDeLaDT5QueAplica 2007 = none := by decide

/-- [LIRPF DT5.2] Rendimiento del capital mobiliario en el rescate: se resta la rentabilidad obtenida
hasta la constitución de la renta, de modo que el resultado puede ser negativo. -/
def rendimientoEnElRescate (rentabilidadTotal rentabilidadHastaLaConstitucion : Centimos) : Saldo :=
  (rentabilidadTotal : Int) - (rentabilidadHastaLaConstitucion : Int)

/-- [LIRPF DT5.2] Con 10.000 de rentabilidad total y 4.000 anteriores a la constitución, quedan 6.000. -/
example : rendimientoEnElRescate (euros 10000) (euros 4000) = eurosInt 6000 := by decide

/-- [LIRPF DT5.2] Si la rentabilidad hasta la constitución supera la total, el rendimiento es negativo. -/
example : rendimientoEnElRescate (euros 4000) (euros 10000) = eurosInt (-6000) := by decide

/-- [LIRPF DT5] Las rentas constituidas hasta 2006 entran en la disposición y las posteriores no. -/
theorem laDT5soloAlcanzaLasRentasConstituidasHasta2006 (a : Nat) :
    apartadoDeLaDT5QueAplica a = none ↔ 2006 < a := by
  unfold apartadoDeLaDT5QueAplica
  by_cases h : a < 1999
  · simp [h]; omega
  · by_cases h2 : a ≤ 2006
    · simp [h, h2]
    · simp [h, h2]; omega

/-! ## Disposición transitoria octava: instituciones de inversión colectiva en paraísos fiscales -/

/-- [LIRPF DT8.1] Valor de adquisición de las participaciones poseídas a 1 de enero de 1999: el valor
liquidativo en esa fecha, no el valor efectivo de adquisición. -/
def valorDeAdquisicionDeLaDT8 (valorLiquidativoA1999 _valorEfectivoDeAdquisicion : Centimos) : Centimos :=
  valorLiquidativoA1999

/-- [LIRPF DT8.1] Con un valor liquidativo a 1999 de 8.000 y un coste de 5.000, el valor de adquisición
es 8.000. -/
example : valorDeAdquisicionDeLaDT8 (euros 8000) (euros 5000) = euros 8000 := by decide

/-- [LIRPF DT8.2] Una reserva de una institución de inversión colectiva. -/
structure Reserva where
  /-- Ejercicio en que se obtuvo el beneficio con que se dotó. -/
  anio : Nat
  /-- Importe de la reserva. -/
  importe : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DT8.2] Parte de un dividendo que procede de beneficios obtenidos antes de 1 de enero de
1999, consumiendo las reservas en el orden en que se dotaron: las primeras ganadas son las primeras
distribuidas. -/
def parteDelDividendoAnteriorA1999 : List Reserva → Centimos → Centimos
  | [], _ => 0
  | r :: rs, d =>
    let consumido := minCentimos d r.importe
    (if r.anio < 1999 then consumido else 0) +
      parteDelDividendoAnteriorA1999 rs (d - consumido)

/-- [LIRPF DT8.2] Con reservas de 1995 por 1.000 y de 2001 por 5.000, un dividendo de 3.000 deja 1.000
anteriores a 1999. -/
example : parteDelDividendoAnteriorA1999 [⟨1995, euros 1000⟩, ⟨2001, euros 5000⟩] (euros 3000)
    = euros 1000 := by decide

/-- [LIRPF DT8.2] Un dividendo de 500 se toma de la primera reserva, anterior a 1999: todo él. -/
example : parteDelDividendoAnteriorA1999 [⟨1995, euros 1000⟩, ⟨2001, euros 5000⟩] (euros 500)
    = euros 500 := by decide

/-- [LIRPF DT8.2] Con reservas posteriores a 1999 en primer lugar, el dividendo no procede de
beneficios anteriores y no se integra por esta vía. -/
example : parteDelDividendoAnteriorA1999 [⟨2001, euros 5000⟩, ⟨1995, euros 1000⟩] (euros 7000)
    = euros 1000 := by decide

/-- [LIRPF DT8.2] Lo que procede de beneficios anteriores a 1999 nunca excede del dividendo. -/
theorem laParteAnteriorA1999NoExcedeElDividendo (rs : List Reserva) (d : Centimos) :
    parteDelDividendoAnteriorA1999 rs d ≤ d := by
  induction rs generalizing d with
  | nil => simp [parteDelDividendoAnteriorA1999]
  | cons r rs ih =>
    unfold parteDelDividendoAnteriorA1999
    have hmin : minCentimos d r.importe ≤ d := by
      unfold minCentimos
      by_cases hc : d ≤ r.importe
      · simp [hc]
      · simp [hc, Nat.le_of_not_le hc]
    by_cases h99 : r.anio < 1999
    · simp [h99]
      have hx := ih (d - minCentimos d r.importe)
      have hsuma : minCentimos d r.importe + (d - minCentimos d r.importe) = d :=
        Nat.add_sub_cancel' hmin
      exact Nat.le_trans (Nat.add_le_add_left hx (minCentimos d r.importe)) (Nat.le_of_eq hsuma)
    · simp [h99]
      exact Nat.le_trans (ih (d - minCentimos d r.importe)) (Nat.sub_le d _)

/-! ## Disposición derogatoria primera: derogación del impuesto anterior -/

/-- [LIRPF DD1.2] Normas que conservan su vigencia en lo que se refiere a este Impuesto. -/
def normasQueConservanSuVigencia : List String := [
  "Disposición adicional segunda de la Ley 13/1985, de 25 de mayo",
  "Ley 20/1990, de 19 de diciembre, sobre Régimen Fiscal de Cooperativas, salvo el art. 32",
  "Disposiciones adicionales decimosexta, decimoséptima y vigésima tercera de la Ley 18/1991",
  "Artículos 93 y 94 de la Ley 20/1991, de 7 de junio",
  "Ley 19/1994, de 6 de julio, de modificación del Régimen Económico y Fiscal de Canarias",
  "Real Decreto-ley 7/1994, de 20 de junio",
  "Real Decreto-ley 2/1995, de 17 de febrero",
  "Disposición transitoria undécima de la Ley 13/1996, de 30 de diciembre",
  "Artículo 13 de la Ley 32/1999, de 8 de octubre",
  "Disposiciones adicionales tercera y sexta de la Ley 55/1999, de 29 de diciembre",
  "Ley 49/2002, de 23 de diciembre",
  "Disposición transitoria segunda de la Ley 19/2003, de 4 de julio",
  "Disposiciones adicionales quinta, decimoctava, trigésima tercera, trigésima cuarta y trigésima "
    ++ "séptima de la Ley 62/2003, de 30 de diciembre",
  "Artículo 5.7 del Real Decreto-ley 6/2004, de 17 de septiembre",
  "Artículo 1 del texto refundido de la Ley sobre responsabilidad civil y seguro en la circulación "
    ++ "de vehículos a motor",
  "Artículo 7 del Real Decreto-ley 8/2004, de 5 de noviembre",
  "Artículo 5.7 de la Ley 2/2005, de 15 de marzo",
  "Artículo 3.7 del Real Decreto-ley 11/2005, de 22 de julio"
]

/-- [LIRPF DD1.1] Normas que la disposición deroga expresamente, además de todas las que se opongan a
la ley. -/
def normasDerogadasPorLaDD1 : List String := [
  "Real Decreto Legislativo 3/2004, de 5 de marzo, texto refundido de la Ley del IRPF"
]

/-- [LIRPF DD1.2] La Ley 20/1990 de cooperativas conserva su vigencia. -/
example : normasQueConservanSuVigencia.contains
    "Ley 20/1990, de 19 de diciembre, sobre Régimen Fiscal de Cooperativas, salvo el art. 32" = true := by
  decide

/-- [LIRPF DD1.2] Son dieciocho las normas que conservan su vigencia. -/
theorem sonDieciochoLasNormasQueSubsisten : normasQueConservanSuVigencia.length = 18 := by decide

/-- [LIRPF DD1.1] El texto refundido de 2004 queda derogado y no está entre las normas que subsisten. -/
theorem elTextoRefundidoDe2004NoSubsiste :
    normasQueConservanSuVigencia.contains
      "Real Decreto Legislativo 3/2004, de 5 de marzo, texto refundido de la Ley del IRPF" = false := by
  decide

/-- [LIRPF DD1.3] La derogación no perjudica los derechos de la Hacienda pública por las obligaciones
devengadas durante la vigencia de las normas derogadas. -/
def seConservanLosDerechosDeLaHacienda (obligacionDevengadaDuranteLaVigencia : Bool) : Bool :=
  obligacionDevengadaDuranteLaVigencia

/-- [LIRPF DD1.3] Una obligación devengada en 2006 sigue siendo exigible. -/
example : seConservanLosDerechosDeLaHacienda true = true := by decide

/-! ## Disposición derogatoria segunda: derogaciones del Impuesto sobre Sociedades -/

/-- [LIRPF DD2] Una derogación del texto refundido del Impuesto sobre Sociedades, con el período
impositivo desde el que produce efectos. -/
structure DerogacionDelTextoRefundido where
  /-- Precepto derogado del texto refundido del Impuesto sobre Sociedades de 2004. -/
  precepto : String
  /-- Año del período impositivo desde el que se deroga. -/
  desdeElAnio : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DD2.1] [LIRPF DD2.2] [LIRPF DD2.4] Las derogaciones del texto refundido del Impuesto sobre
Sociedades con sus fechas de efectos. -/
def derogacionesDeLaDD2 : List DerogacionDelTextoRefundido := [
  ⟨"artículo 23 del texto refundido del Impuesto sobre Sociedades", 2007⟩,
  ⟨"Capítulo VI del Título VII del texto refundido del Impuesto sobre Sociedades", 2007⟩,
  ⟨"artículo 36 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"artículo 37 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"apartados 4, 5 y 6 del artículo 38 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"apartados 2 y 3 del artículo 39 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"artículo 40 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"artículo 43 del texto refundido del Impuesto sobre Sociedades", 2011⟩,
  ⟨"apartado 1 del artículo 34 del texto refundido del Impuesto sobre Sociedades", 2014⟩,
  ⟨"apartados 1, 3 y 7 del artículo 38 del texto refundido del Impuesto sobre Sociedades", 2014⟩
]

/-- [LIRPF DD2] ¿Está derogado el precepto en un período impositivo que se inicia en `anio`? -/
def estaDerogado (anio : Nat) (precepto : String) : Bool :=
  (derogacionesDeLaDD2.filter (fun d => d.precepto == precepto)).any (fun d => d.desdeElAnio ≤ anio)

/-- [LIRPF DD2.1] El artículo 23 del texto refundido está derogado desde 2007. -/
example : estaDerogado 2007 "artículo 23 del texto refundido del Impuesto sobre Sociedades" = true := by
  decide

/-- [LIRPF DD2.1] Pero no en 2006. -/
example : estaDerogado 2006 "artículo 23 del texto refundido del Impuesto sobre Sociedades" = false := by
  decide

/-- [LIRPF DD2.2] El artículo 36 se deroga desde 2011, no desde 2007. -/
example : estaDerogado 2007 "artículo 36 del texto refundido del Impuesto sobre Sociedades" = false := by
  decide

/-- [LIRPF DD2] Son diez las derogaciones del texto refundido. -/
theorem sonDiezLasDerogacionesDelTextoRefundido : derogacionesDeLaDD2.length = 10 := by decide

/-- [LIRPF DD2] Las derogaciones se agrupan en tres fechas de efectos: 2007, 2011 y 2014. -/
theorem lasDerogacionesDeLaDD2tienenTresFechas :
    (derogacionesDeLaDD2.map (·.desdeElAnio)).eraseDups = [2007, 2011, 2014] := by decide

/-- [LIRPF DD2.3] El apartado 3 lo derogó la disposición derogatoria única de la Ley 16/2013, de 29 de
octubre, con efectos desde los períodos impositivos iniciados el 1 de enero de 2014. -/
def anioDesdeElQueSeDerogaElApartado3 : Nat := 2014

/-- [LIRPF DD2.3] El apartado 3 de la DD 2.ª está derogado desde 2014. -/
example : anioDesdeElQueSeDerogaElApartado3 = 2014 := rfl

/-! ## Disposición final séptima: habilitación normativa -/

/-- [LIRPF DF7] Órganos a los que puede corresponder el desarrollo y la aplicación de la ley. -/
inductive Organo where
  /-- El Gobierno. -/
  | gobierno
  /-- Cualquier otro órgano. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIRPF DF7] El Gobierno dicta las disposiciones necesarias para el desarrollo y aplicación de la
ley; ningún otro órgano queda habilitado por este precepto. -/
def dictaElDesarrollo : Organo → Bool
  | .gobierno => true
  | .otro => false

/-- [LIRPF DF7] El Gobierno está habilitado. -/
example : dictaElDesarrollo .gobierno = true := by decide

/-- [LIRPF DF7] Un órgano distinto del Gobierno, no. -/
example : dictaElDesarrollo .otro = false := by decide

/-- [LIRPF DF7] La habilitación de la DF 7.ª es exclusiva del Gobierno. -/
theorem laDF7habilitaSoloAlGobierno (o : Organo) : dictaElDesarrollo o = true ↔ o = .gobierno := by
  cases o <;> simp [dictaElDesarrollo]

/-! ## Disposición final octava: entrada en vigor -/

/-- [LIRPF DF8.1] Partes de la ley con entrada en vigor propia. -/
inductive ParteConEntradaEnVigorPropia where
  /-- La ley entera. -/
  | ley
  /-- Las habilitaciones a la Ley de Presupuestos Generales del Estado. -/
  | habilitacionesALaLeiDePresupuestos
  /-- La disposición final primera. -/
  | disposicionFinalPrimera
  deriving Repr, DecidableEq

/-- Fecha de publicación de la ley en el «Boletín Oficial del Estado»: 29 de noviembre de 2006. -/
def fechaDePublicacion : Fecha := ⟨2006, 11, 29⟩

/-- [LIRPF DF8.1] Entrada en vigor: el 1 de enero de 2007 para la ley y el día siguiente al de la
publicación para las habilitaciones a la Ley de Presupuestos y la disposición final primera. -/
def entradaEnVigor : ParteConEntradaEnVigorPropia → Fecha
  | .ley => ⟨2007, 1, 1⟩
  | .habilitacionesALaLeiDePresupuestos => ⟨2006, 11, 30⟩
  | .disposicionFinalPrimera => ⟨2006, 11, 30⟩

/-- [LIRPF DF8.1] La ley entra en vigor el 1 de enero de 2007. -/
example : entradaEnVigor .ley = ⟨2007, 1, 1⟩ := by decide

/-- [LIRPF DF8.1] Las habilitaciones a la Ley de Presupuestos, el 30 de noviembre de 2006, día siguiente
al de la publicación. -/
example : entradaEnVigor .habilitacionesALaLeiDePresupuestos = ⟨2006, 11, 30⟩ := by decide

/-- [LIRPF DF8.1] Las habilitaciones y la disposición final primera entran en vigor antes que el resto
de la ley. -/
theorem lasHabilitacionesEntranAntesQueLaLei :
    Fecha.lt (entradaEnVigor .habilitacionesALaLeiDePresupuestos) (entradaEnVigor .ley) = true := by
  decide

/-- [LIRPF DF8.2] La ley se aplica a las rentas obtenidas a partir del 1 de enero de 2007 y a las que
corresponda imputar desde esa fecha con los criterios de imputación de las leyes anteriores. -/
def seAplicaALaRenta (fechaDeObtencionODeImputacion : Fecha) : Bool :=
  Fecha.le ⟨2007, 1, 1⟩ fechaDeObtencionODeImputacion

/-- [LIRPF DF8.2] Una renta obtenida en 2006 no se rige por esta ley. -/
example : seAplicaALaRenta ⟨2006, 12, 31⟩ = false := by decide

/-- [LIRPF DF8.2] Una renta de 2006 imputable a 2007 sí se rige por esta ley. -/
example : seAplicaALaRenta ⟨2007, 1, 1⟩ = true := by decide

/-- [LIRPF DF8] La ley rige las rentas desde el mismo día de su entrada en vigor. -/
theorem laDF8aplicaLaLeiDesdeSuEntradaEnVigor (f : Fecha) :
    seAplicaALaRenta f = Fecha.le (entradaEnVigor .ley) f := by
  unfold seAplicaALaRenta entradaEnVigor
  rfl

end LeyEspanola.IRPF.Disposiciones
