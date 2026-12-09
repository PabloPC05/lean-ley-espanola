# Contraste de la auditoría: arts. 128-168, entradas «Sin cita» y DT4

Alcance: las 52 entradas de `auditoria/CE.md` desde «## Artículo 128» hasta el final del fichero
(arts. 128 a 168, sección «Sin cita» y «Disposición DT4»), en el mismo orden.

Cómo se ha contrastado:

- Sinopsis del Congreso (`https://constitucion.congreso.es/detalle-articulo?numero=N`), leída con un
  lector web que resume la página. Las citas textuales de la Sinopsis son las que devolvió ese lector;
  conviene comprobar la redacción exacta en la página antes de copiarlas a un docstring. La página de
  la DT4 no se pudo leer (`numero=DT4` da un error de plantilla en el servidor).
- Leyes en `fuentes/es/` (LOTC, Reglamento del Congreso = RCD, Reglamento del Senado = RS, LOREG)
  leídas con `scripts/norma.py`, y el texto de la Constitución.
- No se ha usado la memoria como fuente. Donde la Sinopsis cita una STC, se cita «según la Sinopsis».
  Las SSTC que el código cita y que la Sinopsis consultada no recoge se señalan como no verificadas.
- La LO 2/2012 (estabilidad presupuestaria) y la LOPJ no están en `fuentes/es/`; no se han podido usar.

## Resumen

| Veredicto | Entradas |
|---|---|
| CONFIRMADA | 33 |
| ZANJADA POR LEY | 10 |
| CONTRADICHA | 0 |
| OPINABLE | 8 |
| SIN FUENTE | 1 |
| Total | 52 |

CONTRADICHA (0: las cuatro, corregidas en el código):

- `[CE 132.3] [CE 82] [CE 129.1]` módulo TituloVII: se modela ahora con `SatisfaceLaReservaTributaria`, relativa para los arts. 133.1 y 133.3 (commit a1bc262).
- `EsLeyEstatal` (TituloVII:86): separado de `SatisfaceLaReservaTributaria` (commit a1bc262).
- `alcanceDelEstadoSobre148` (TituloVIII:1313): recibe el dato `alcanzaLoEstatal` y no atribuye al Estado lo que la letra del art. 148.1 deja a la Comunidad (commit 0ccf595).
- `alcance149` (TituloVIII:1233): las letras 11.ª, 16.ª y 17.ª se parten en sub-materias (commit 0ccf595).

ZANJADA POR LEY (la ley de desarrollo fija la cuestión; hay que modelarla así):

- `[CE 159.1]` módulo TituloIX: la mayoría de tres quintos para la propuesta del CGPJ la fija su ley (según la Sinopsis del art. 159); la Constitución no la fija, pero el modelo no debe dejar la propuesta del CGPJ sin mayoría.
- `[CE 159.4] [CE 127.2]`: LOTC 19.1 amplía la lista de incompatibilidades; la «lista cerrada» del primer párrafo es incorrecta.
- `ImpugnacionDelGobierno.ResueltaEnPlazo`: LOTC 65.2 y 77 fijan desde cuándo corren los cinco meses y que una sentencia anterior también cierra el plazo.
- `PuedeInterponerRecurso`: LOTC 32.2 legitima a las Asambleas autonómicas sin exigir que el Estatuto lo atribuya, con condiciones (acuerdo previo, ley del Estado que afecte a su autonomía).
- `[CE 168.2]`: RCD 147.4 (con 79.1) fija mayoría simple en el Congreso y RS 159 mayoría absoluta en el Senado para ratificar.
- `Criterios.reciprocidadComoRequisito`: LOREG 176.1 y 177.1.a exigen reciprocidad por tratado a los extranjeros no comunitarios y la excusan a los ciudadanos de la UE.
- `Criterios.abstencionesCuentanEnContra`: RCD 79.1 y RS 93.1 dicen «mayoría simple de los miembros presentes»; el valor por defecto del código (`true`) es el contrario.
- `Criterios.votacionDesdeElQuintoDia`: RCD 177.4 y 90.1 (días hábiles); el código cuenta días corridos.

Cuestiones fuera de las 52 entradas pero detectadas (ver «Observaciones» al final): la «doble reforma»
del art. 168 está fijada como teorema y debería ser criterio; la suspensión del 161.2 depende de que el
Gobierno la invoque (LOTC 30, 64.2, 77); las letras 13.ª, 18.ª y 30.ª del art. 149.1 también mezclan
funciones.

---

### [CE 128.2] `DecisionEconomica.Admisible` (LeyEspanola/CE/TituloVII.lean:155) — Interpretación
- Veredicto: CONFIRMADA (con un matiz que el modelo no recoge)
- Fuente: Sinopsis art. 128, apartados IV a VI (https://constitucion.congreso.es/detalle-articulo?numero=128). La reserva «no conlleva necesaria e inexorablemente el efecto del monopolio»; la intervención de empresas es la que opera «cuando así lo exigiere el interés general». Añade que la reserva debe estar justificada, ser proporcionada y recaer solo en recursos o servicios esenciales.
- Caso: una ley reserva al sector público el suministro de agua potable (servicio esencial) sin que exista monopolio ni declare interés general: es admisible, el monopolio es solo un supuesto cualificado. Una ley que interviene una empresa sin que lo exija el interés general no lo es. Matiz: una ley que reserva al sector público las peluquerías sale `Admisible` en el modelo y la Sinopsis dice que solo cabe reservar lo esencial.
- Acción en el código: nada sobre la decisión citada. Valorar un campo `esencial : Bool` en `DecisionEconomica` y exigirlo en la reserva (la palabra «esenciales» es condición, «especialmente en caso de monopolio» no lo es).

### [CE 131.2] `ProyectoDePlanificacion.Conforme` (LeyEspanola/CE/TituloVII.lean:246) — Interpretación
- Veredicto: OPINABLE (la parte del Consejo está respaldada; la de «de acuerdo con» no)
- Fuente: Sinopsis art. 131 (https://constitucion.congreso.es/detalle-articulo?numero=131). Sobre el Consejo: sirve a la planificación, «pero nada más que a eso»; recoge la duda de la STC 76/1983 sobre funciones más allá del asesoramiento y que «no existe un mandato imperativo constitucional en cuanto a la implantación» de la planificación. La Sinopsis no analiza qué significa «de acuerdo con las previsiones» de las Comunidades.
- Caso: el Gobierno recaba las previsiones de Cataluña y las descarta en el proyecto. Con la lectura del código («hayan estado presentes») el proyecto es conforme; con una lectura que exija recogerlas, no.
- Acción en el código: mantener el Consejo aparte (respaldado). Convertir lo demás en criterio (p. ej. `previsionesAutonomicasVinculan : Bool := false`) con su `Caso:`.

### [CE 132.1] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: CE 132.1 («La ley regulará el régimen jurídico ... inspirándose en los principios de inalienabilidad, imprescriptibilidad e inembargabilidad»). Sinopsis art. 132 (https://constitucion.congreso.es/detalle-articulo?numero=132): la inembargabilidad, según las SSTC 166/1998 y 201/1998, «solo es constitucional respecto de los bienes demaniales» y los patrimoniales pueden embargarse si no están afectados a un servicio público; de los comunales, la STC 4/1981 dice que tienen «naturaleza jurídica peculiar».
- Caso: un solar municipal no afectado a ningún servicio (patrimonial) es embargado por un acreedor: el art. 132.1 no lo impide. Si el modelo dijera que todos los bienes públicos son inembargables, daría el resultado contrario.
- Acción en el código: nada. Opcional: anotar en el docstring la doctrina sobre inembargabilidad (que sí se pronuncia sobre los patrimoniales) y que el precepto cubre también los comunales.

### [CE 132.2] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: Sinopsis art. 132: desde la Constitución, según la STC 149/1991, «todos los espacios enumerados en el artículo 132.2 se integran en el dominio público del Estado»; los demás lo son por ley formal; la STC 227/1988 advierte que declararlos demaniales no puede hacerse «desproporcionadamente».
- Caso: una playa no declarada demanial por ninguna ley ya es dominio público estatal; una cantera propiedad del Estado que ninguna ley declara demanial no lo es.
- Acción en el código: nada. Opcional: anotar el límite de la STC 227/1988 (según la Sinopsis).

### [CE 132.3] [CE 82] [CE 129.1] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA (corregida en el código).
- Corregido en el código: módulo del Título VII (`LeyEspanola/CE/TituloVII.lean`), commit a1bc262: la reserva de los arts. 133.1 y 133.3 se modela como relativa con `SatisfaceLaReservaTributaria` (admite el decreto-ley y el decreto legislativo si `respetaLosLimites`), el art. 132.3 sigue con `EsLeyEstatal` y el art. 129.1 como estaba.
- Fuente: Sinopsis art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133): la reserva de ley tributaria es de «carácter relativo», por lo que el decreto-ley no queda excluido sin más; su uso lo limita el art. 86.1 (el «deber general de contribuir» del art. 31.1), con las SSTC 189/2005 y 104/2015; el decreto legislativo cabe si la ley de bases «delimite con precisión» la delegación (art. 82.4). Para el 132.3, la Sinopsis del art. 132 dice que la ley estatal es la LPAP y que las Comunidades tienen leyes propias de patrimonio (el del Estado lo regula el Estado); sobre el decreto-ley no dice nada. Para el 129.1 (Sinopsis art. 129) cita una norma estatal (art. 69 de la Ley General de la Seguridad Social) y la STC 39/1986: las formas de participación quedan remitidas «a la normativa legal y a la norma que la crea», sin exigir que la ley sea estatal.
- Caso: un real decreto-ley establece una exención en un tributo estatal sin tocar los elementos esenciales del impuesto (art. 133.3: «en virtud de ley»). El modelo lo declara no conforme (no es `EsLeyEstatal`); según la Sinopsis puede caber si no afecta al deber de contribuir del art. 31.1.
- Acción en el código: hecha (a1bc262). Para el 132.3 y el 133.1 (ley autonómica excluida) nada; para los arts. 133.1 y 133.3 la reserva se modela como relativa (`SatisfaceLaReservaTributaria`), `el_decreto_ley_no_es_ley_de_reserva` desaparece y el art. 129.1 queda como está.

### [CE 132.3] [CE 133.1] [CE 133.3] `EsLeyEstatal` (LeyEspanola/CE/TituloVII.lean:86) — Interpretación
- Veredicto: CONFIRMADA (corregida en el código).
- Corregido en el código: `EsLeyEstatal` y `SatisfaceLaReservaTributaria` (`LeyEspanola/CE/TituloVII.lean` y `LeyEspanola/Nucleo/Fuentes.lean`), commit a1bc262: quedan separadas la reserva del art. 132.3 (solo ley formal del Estado) y la de los arts. 133.1 y 133.3 (relativa, con el límite del art. 86.1 y el art. 82.4).
- Fuente: Sinopsis art. 133 (misma que arriba): la reserva de ley tributaria es relativa y el decreto-ley «no es excluido» sin más, con el límite del art. 86.1 (SSTC 189/2005, 104/2015). Sobre el Estatuto como ley orgánica estatal no hay nada en las Sinopsis consultadas.
- Caso: un decreto legislativo con ley de bases precisa que fija un beneficio fiscal: el modelo lo aparta a `TieneRangoDeLey` y la Sinopsis lo admite; un real decreto-ley que prorroga una bonificación existente (sin crear el tributo ni cambiar sus elementos esenciales): el modelo dice que no, la Sinopsis permite que sí.
- Acción en el código: hecha (a1bc262): `EsLeyEstatal` (art. 132.3, solo ley formal del Estado) y `SatisfaceLaReservaTributaria` (arts. 133.1 y 133.3, relativa: ley o norma con rango de ley que respete el art. 86.1 y el 82.4).

### [CE 134.3] [CE 161.2] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: OPINABLE (el parámetro es la solución correcta; el rango «89 a 92 días» no tiene fuente)
- Fuente: Sinopsis art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134): no da regla de cómputo; sí que los Presupuestos «entrarán en vigor el 1 de enero del ejercicio siguiente». RCD 90.1: «los señalados por meses de fecha a fecha» (regla del Reglamento del Congreso, solo aplicable a sus propios plazos, por analogía). LOTC 80 remite a la LOPJ y la LEC para el cómputo de plazos.
- Caso: los Presupuestos vigentes expiran el 31 de diciembre. Tres meses de fecha a fecha dan el 30 de septiembre (92 días); con un parámetro de 89 días, presentarlos el 1 de octubre sería a tiempo y con 92 no.
- Acción en el código: mantener `diasPorTresMeses` y `diasDeCincoMeses` como parámetros. Corregir el docstring: como el ejercicio acaba siempre el 31 de diciembre, la cifra de fecha a fecha para el 134.3 es 92; el rango 89-92 es genérico y no viene de ninguna fuente.

### [CE 135.1] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: CE 135.1 («Todas las Administraciones Públicas...») y 135.2 (solo nombra al Estado, las Comunidades y las Entidades Locales). Sinopsis art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135): la Constitución «comienza por establecer un principio de actuación de todas las Administraciones Públicas»; no menciona la Seguridad Social.
- Caso: una entidad de la Seguridad Social con un déficit estructural del 1 % del PIB: el modelo no lo trata como infracción del límite cifrado del 135.2 (no lo hay para ella), pero su actuación debe adecuarse a la estabilidad del 135.1.
- Acción en el código: nada. Añadir la LO 2/2012 a `fuentes/es/` para ver cómo trata la ley de desarrollo a la Seguridad Social.

### [CE 135.2] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: CE 135.2 y la nota del texto consolidado («Los límites de déficit estructural establecidos en el apartado 2 entran en vigor a partir de 2020, según establece la disposición adicional única.3»). Sinopsis art. 135: la LO 2/2012 (art. 11) lo define como «déficit ajustado del ciclo, neto de medidas excepcionales y temporales», con máximo del 0,4 % del PIB nominal «o el límite de la UE si es inferior»; las Entidades Locales, equilibrio «a partir de 2020».
- Caso: el Estado con un déficit estructural de 0,5 % del PIB (5 décimas) y la ley orgánica en 4: infringe; si la UE fija 3, el límite aplicable es 3 (el menor), como hace `margenAplicable`.
- Acción en el código: nada. Opcional: anotar que 4 décimas es la cifra de la LO 2/2012 según la Sinopsis.

### [CE 135.2] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: ZANJADA POR LEY (LO 2/2012, art. 11.4, ya en `fuentes/es`).
- Fuente: la Constitución no define «equilibrio presupuestario» y la Sinopsis del art. 135 no lo define (solo recoge el plazo de 2020). La definición de la ley de desarrollo (LO 2/2012) está ya en `fuentes/es/BOE-A-2012-5730.md`.
- Fuente en el código: «LO 2/2012, de Estabilidad Presupuestaria y Sostenibilidad Financiera, art. 11.4 (fuentes/es/BOE-A-2012-5730.md): Las Corporaciones Locales deberán mantener una posición de equilibrio o superávit presupuestario; es distinto del déficit estructural del art. 11.2, que es la medida de las demás Administraciones. Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que remite a esa ley» (docstring del módulo, `LeyEspanola/CE/TituloVII.lean:8`).
- Caso: un Ayuntamiento cierra el ejercicio con superávit del 2 %: si «equilibrio» significa igualdad exacta no cumple; si significa «equilibrio o superávit» sí. El booleano que recibe el modelo lo decide la ley de desarrollo.
- Acción en el código: hecha (f784f2f): la LO 2/2012 está ya en `fuentes/es/BOE-A-2012-5730.md` y el docstring del módulo cita su art. 11.4 para el equilibrio local.

### [CE 135.2] `SituacionPresupuestaria.Conforme` (LeyEspanola/CE/TituloVII.lean:850) — Interpretación
- Veredicto: ZANJADA POR LEY (el equilibrio local, por la LO 2/2012, art. 11.4).
- Fuente: CE 135.2 («Una ley orgánica fijará el déficit estructural máximo permitido») y su nota sobre 2020. Sobre el equilibrio local, ver la entrada anterior.
- Fuente en el código: «CE 135.2 y la nota del texto consolidado sobre 2020; LO 2/2012, art. 11.4 (fuentes/es/BOE-A-2012-5730.md); Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135)» (docstring de `SituacionPresupuestaria.Conforme`, `LeyEspanola/CE/TituloVII.lean`). El margen de la Unión Europea rige por sí solo (`cabeEnElMargenEuropeo`) y el máximo de la ley orgánica se comprueba aparte (`cabeEnElMaximoDeLaLeyOrganica`).
- Caso: aún no hay ley orgánica que fije el máximo y la UE fija 3 décimas: según el texto, el límite de la UE rige igualmente («los márgenes establecidos, en su caso, por la Unión Europea»); el modelo exige además `FijaElDeficitMaximo = leyOrganica` y declara no conforme un déficit de 2 décimas.
- Acción en el código: hecha (a1bc262): `Conforme` separa `cabeEnElMargenEuropeo` (se aplica por sí solo) de `cabeEnElMaximoDeLaLeyOrganica` (exige que la ley orgánica exista).

### [CE 135.3] `(módulo)` (LeyEspanola/CE/TituloVII.lean:8) — Interpretación
- Veredicto: CONFIRMADA (por el texto; la Sinopsis no trata la cuestión)
- Fuente: CE 135.3: los créditos de la deuda «no podrán ser objeto de enmienda o modificación, mientras se ajusten a las condiciones de la ley de emisión». La Sinopsis del art. 135 no analiza la modificación de esos créditos.
- Caso: una enmienda reduce el crédito de intereses de una deuda cuyas condiciones fija la ley de emisión: prohibida; la que adapta un crédito que ya no se ajusta a esas condiciones no queda prohibida por el 135.3.
- Acción en el código: nada.

### [CE 135.3] `Credito.AdmiteEnmienda` (LeyEspanola/CE/TituloVII.lean:986) — Interpretación
- Veredicto: CONFIRMADA (por el texto; igual que la anterior)
- Fuente: CE 135.3, ver entrada anterior.
- Caso: `Credito ⟨.interesesYCapitalDeDeuda, false⟩` admite enmienda; con `true`, no.
- Acción en el código: nada.

### [CE 137] [CE 69.3] `(módulo)` (LeyEspanola/CE/TituloIII/Camaras.lean:8) — Simplificación
- Veredicto: CONFIRMADA
- Fuente: CE 137 no enumera las provincias. Sinopsis art. 137 (https://constitucion.congreso.es/detalle-articulo?numero=137): no las enumera ni da su número; dice que «prácticamente todo el territorio nacional se organiza en municipios y provincias» y que «no han de olvidarse los casos especiales de las ciudades autónomas y los archipiélagos».
- Caso: el reparto de senadores del art. 69.2 (cuatro por provincia) depende de ese número: con 47 provincias peninsulares son 188 senadores peninsulares, con 48 serían 192. Por eso es parámetro.
- Acción en el código: nada.

### [CE 137] [CE 138.2] [CE 139.1] ... [CE 149.2] `(módulo)` (LeyEspanola/CE/TituloVIII.lean:8) — Simplificación
- Veredicto: CONFIRMADA
- Fuente: CE 143.2 («las dos terceras partes de los municipios cuya población represente, al menos, la mayoría del censo electoral»). `Mayoria.Alcanza` (Nucleo/Votacion.lean) usa multiplicación cruzada (`d * aFavor ≥ n * miembros`), no división entera.
- Caso: 10 municipios interesados: 7 cumplen las dos terceras partes (21 ≥ 20) y 6 no (18 < 20); con división entera (2·10/3 = 6) se daría por bueno el 6.
- Acción en el código: nada. No hay Sinopsis que añadir: es una decisión de representación, no de interpretación.

### [CE 139.1] [CE 149.1] `(módulo)` (LeyEspanola/CE/TituloVIII.lean:8) — Simplificación
- Veredicto: CONFIRMADA
- Fuente: Sinopsis art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC 37/1981, FJ 2, rechaza «una rigurosa y monolítica uniformidad del ordenamiento»; la STC 247/2007, FJ 13, describe «un principio de igualdad sustancial susceptible de modulaciones diferenciadas». Cita el 149.1.1.ª (condiciones básicas) y el 149.1.8.ª (derecho civil foral).
- Caso: el derecho civil foral de Navarra, distinto del Código Civil, no vulnera el 139.1; que un derecho fundamental se reconozca en Madrid y se niegue en Cádiz sí lo vulneraría.
- Acción en el código: nada.

### [CE 141.1] [CE 141.3] `AgrupacionDeMunicipios.Conforme` (LeyEspanola/CE/TituloVIII.lean; antes `agrupar_municipios_no_es_alterar_limites`) — Interpretación
- Veredicto: CONFIRMADA (el docstring cita ya la Sinopsis del art. 141 y el art. 152.3).
- Fuente: Sinopsis art. 141 (https://constitucion.congreso.es/detalle-articulo?numero=141): explica la ley orgánica del 141.1 por ser la provincia circunscripción electoral (con riesgo de «gerrymandering»); no comenta el 141.3. Solo recoge que el art. 3.2 de la Ley de Bases de Régimen Local reconoce otras agrupaciones (comarcas, áreas metropolitanas, mancomunidades), sin vincularlas a ley orgánica; esa ley no está en `fuentes/es/`.
- Fuente en el código: «Sinopsis del art. 141 (https://constitucion.congreso.es/detalle-articulo?numero=141), que explica la ley orgánica del apartado 1 por ser la provincia circunscripción electoral; CE 152.3, que solo permite agrupar municipios limítrofes para crear circunscripciones propias. La Sinopsis no comenta el régimen de creación del apartado 3: la lectura de que el apartado 3 no cubre la alteración es del modelo, por la relación entre los dos apartados» (docstring de `AgrupacionDeMunicipios.Conforme`, `LeyEspanola/CE/TituloVIII.lean`).
- Caso: una mancomunidad de municipios no necesita ley orgánica; mover el límite entre dos provincias, sí.
- Acción en el código: hecha: el docstring de `AgrupacionDeMunicipios.Conforme` lleva su `Interpretación:`, su `Caso:` y una `Fuente:` con la Sinopsis del art. 141 y el art. 152.3, y advierte de que la Sinopsis no comenta el régimen del apartado 3.

### [CE 142] `HaciendaLocal.NutridaFundamentalmente` (LeyEspanola/CE/TituloVIII.lean:428) — Interpretación
- Veredicto: CONFIRMADA (el docstring cita ya la Sinopsis del art. 142 y el TRLRHL en `fuentes/es`).
- Fuente: Sinopsis art. 142 (https://constitucion.congreso.es/detalle-articulo?numero=142): «fundamentalmente» solo aparece en una cita de la STC 126/2019 («fundamentalmente, mediante tributos propios») y la página no da ningún umbral porcentual; la STC 48/2004 se cita sobre suficiencia sin cifra.
- Fuente en el código: «Sinopsis del art. 142 (https://constitucion.congreso.es/detalle-articulo?numero=142), que no da ningún umbral porcentual y cita fundamentalmente, mediante tributos propios (STC 126/2019); el TRLRHL (fuentes/es/BOE-A-2004-4214.md) tampoco» (docstring de `HaciendaLocal.NutridaFundamentalmente`, `LeyEspanola/CE/TituloVIII.lean`). El umbral sigue siendo parámetro y la lectura `>` frente a `≥`, el criterio `bastaAlcanzarElUmbral`.
- Caso: un Ayuntamiento cuyos tributos propios y participaciones son justo el 50 % de sus ingresos: con umbral 1/2 y «superar» no se nutre fundamentalmente; con «alcanzar» sí.
- Acción en el código: hecha: el umbral sigue como parámetro, la lectura `>` frente a `≥` es el criterio `Criterios.bastaAlcanzarElUmbral` y el docstring documenta que la cifra no está en la Sinopsis ni en el TRLRHL.

### [CE 143.2] [CE 151.2] `(módulo)` (LeyEspanola/CE/TituloVIII.lean:8) — Simplificación
- Veredicto: OPINABLE (parámetro correcto; el cómputo de meses no está fijado)
- Fuente: Sinopsis art. 143 (https://constitucion.congreso.es/detalle-articulo?numero=143): el plazo de seis meses corre «desde el primer acuerdo adoptado»; no regula el cómputo de los meses. El 151.2 no se ha contrastado (no se consultó su Sinopsis). RCD 90.1 («por meses de fecha a fecha») no es aplicable a las Corporaciones locales.
- Caso: primer acuerdo el 15 de enero: ¿el plazo vence el 15 de julio (181 días) o a los 180 días?
- Acción en el código: mantener el parámetro y documentar la lectura de fecha a fecha como lectura por defecto, sin fuente directa.

### [CE 143.3] `PuedeReiterarse` (LeyEspanola/CE/TituloVIII.lean:669) — Interpretación
- Veredicto: SIN FUENTE (sigue sin fuente admitida en el repositorio).
- Fuente: Sinopsis art. 143: «no podría reiterarse hasta transcurridos cinco años»; el comentario no precisa desde cuándo se cuentan. La DT4.2 remite a «el plazo mínimo que establece el artículo 143».
- Nota: el docstring de `PuedeReiterarse` decide ahora el *dies a quo* (el fracaso de la iniciativa, o el día siguiente al vencimiento de los seis meses si fracasa por caducidad) y que el quinto aniversario queda dentro de la espera, y para el cómputo cita «CE 143.3; art. 30.4 de la Ley 39/2015; art. 5.1 CC». Ni la Ley 39/2015 ni el Código Civil están en `fuentes/es/`, así que la regla del `>` no se puede comprobar con lo que hay en el repositorio.
- Caso: la iniciativa fracasa porque al vencer los seis meses (15 de julio de 2026) no hay dos tercios de los municipios: ¿se puede reiterar el 15 de julio de 2031 o cinco años después del primer acuerdo de enero de 2026? El modelo recibe los años ya contados y no decide el origen.
- Acción en el código: documentar cuál es el hecho que inicia el cómputo (el modelo lo deja al llamante) y valorar un criterio. «Pasados cinco años» (`≥ 5`) no tiene más respaldo que el texto.

### [CE 145.2] `Convenio.NecesitaAutorizacionDeLasCortes` (LeyEspanola/CE/TituloVIII.lean:830) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: Sinopsis art. 145 (https://constitucion.congreso.es/detalle-articulo?numero=145): los convenios previstos en los Estatutos, régimen «de mera comunicación»; los acuerdos «definidos de manera puramente residual («en los demás supuestos»)» requieren «autorización previa de las Cortes Generales»; si un convenio es en realidad un acuerdo, «puede exigirse la correspondiente autorización parlamentaria estatal».
- Caso: dos Comunidades firman un convenio de gestión de servicios que ningún Estatuto prevé: necesita autorización de las Cortes.
- Acción en el código: nada.

### [CE 146] `AsambleaDelEstatuto.BienCompuesta` (LeyEspanola/CE/TituloVIII.lean:904) — Interpretación
- Veredicto: CONFIRMADA (el docstring cita ya la Sinopsis del art. 146 y la STC 89/1984).
- Fuente: Sinopsis art. 146 (https://constitucion.congreso.es/detalle-articulo?numero=146): la asamblea está «integrada por los miembros de las Diputaciones provinciales u órganos interinsulares ... y por los diputados y senadores elegidos en ellas»; no dice si han de estar presentes las dos representaciones. El «y» del texto es conjuntivo.
- Fuente en el código: «CE 146: la asamblea está compuesta por los miembros de la Diputación u órgano interinsular de las provincias afectadas y por los Diputados y Senadores elegidos en ellas, con una y conjuntiva que hace de las dos representaciones componentes de la asamblea; Sinopsis del art. 146 (https://constitucion.congreso.es/detalle-articulo?numero=146), que la reproduce … y cita la STC 89/1984. Ni la Sinopsis ni la STC la formulan expresamente como regla de composición mínima: es el sentido literal del y» (docstring de `AsambleaDelEstatuto.BienCompuesta`, `LeyEspanola/CE/TituloVIII.lean`).
- Caso: una asamblea con 10 miembros de Diputaciones y ningún diputado ni senador: el modelo la rechaza; una lectura menos exigente la aceptaría.
- Acción en el código: hecha (f784f2f): la `Interpretación:` conserva su `Caso:` y lleva `Fuente:` con el texto del art. 146, la Sinopsis y la STC 89/1984, advirtiendo de que solo el sentido literal de la «y» sostiene la regla.

### [CE 148.1] [CE 149.1] [CE 149.3] `alcanceDelEstadoSobre148` (LeyEspanola/CE/TituloVIII.lean:1313) — Interpretación
- Veredicto: CONFIRMADA (corregida en el código).
- Corregido en el código: `alcanceDelEstadoSobre148` (`LeyEspanola/CE/TituloVIII.lean`), commit 0ccf595: recibe el dato `alcanzaLoEstatal` y devuelve `none` para las obras públicas, los ferrocarriles y las carreteras, los puertos deportivos, los aprovechamientos hidráulicos, la pesca y la caza, los museos y el patrimonio monumental y la vigilancia de edificios cuando la materia no alcanza lo estatal. La autovía íntegramente gallega ya no tiene título estatal.
- Nota: el dato es uno solo para todas las letras del art. 148.1 y no distingue el supuesto de cada una (el interés general o más de una Comunidad del 149.1.24.ª, el itinerario del 149.1.21.ª, las aguas del 149.1.22.ª, la pesca marítima del 149.1.19.ª y la titularidad estatal del 149.1.28.ª); es una simplificación del módulo, no una contradicción.
- Fuente: CE 148.1.4.ª («obras públicas de interés de la Comunidad Autónoma en su propio territorio») frente a CE 149.1.24.ª («de interés general o cuya realización afecte a más de una Comunidad»); 148.1.5.ª frente a 149.1.21.ª («que transcurran por el territorio de más de una Comunidad»); 148.1.10.ª frente a 149.1.22.ª («cuando las aguas discurran por más de una Comunidad»). Sinopsis art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): es necesaria «una lectura sistemática» de los arts. 148 y 149, y pone el ejemplo de las obras públicas del 149.1.24.ª.
- Caso: una autovía íntegramente dentro de Galicia (148.1.5.ª): el Estado no tiene título sobre ella. El modelo devolvía `some .exclusivaPlena`, con lo que `exclusivaDeLaComunidad` daba `false` y `prevaleceLaNormaEstatal` daba `true`; ahora `titular` recibe el dato y devuelve `none` cuando la carretera no sale de la Comunidad, y solo se titula estatal la que transcurre por más de una (149.1.21.ª).
- Acción en el código: hecha (0ccf595): el `Reparto` lleva el dato `alcanzaLoEstatal` y `alcanceDelEstadoSobre148` devuelve `none` cuando falta, para `obrasPublicas`, `ferrocarrilesYCable`, `puertosDeportivos`, `aprovechamientosHidraulicos`, `pescaYCaza`, `museosYBibliotecas`/`patrimonioMonumental` y `vigilanciaDeEdificios`.

### [CE 149.1] `(módulo)` (LeyEspanola/CE/TituloVIII.lean:8) — Simplificación
- Veredicto: CONFIRMADA
- Fuente: Sinopsis art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): tipología de «exclusiva total o integral» (materias nombradas sin especificar función), «legislación» (el Estado se reserva la función normativa; las ejecutivas pueden ser autonómicas), «bases» y «divisiones funcionales de carácter parcial, mucho más sofisticadas». CE 149.3 (las materias no atribuidas al Estado «podrán corresponder a las Comunidades Autónomas, en virtud de sus respectivos Estatutos»).
- Caso: una Comunidad cuyo Estatuto no asume la ejecución de la legislación laboral (149.1.7.ª): el Estado conserva la ejecución (149.3). Otra cuyo Estatuto sí la asume: la ejecuta.
- Acción en el código: nada sobre la decisión. Véanse las entradas de `alcanceDelEstadoSobre148` y `alcance149`: la tipología de cuatro alcances comprime las «divisiones parciales» de la Sinopsis.

### [CE 149.1] [CE 148] `Criterios.igualdadSinUniformidadTerritorial` (LeyEspanola/CE/TituloVIII.lean:79) — Criterio
- Veredicto: CONFIRMADA (es doctrina asentada, no criterio abierto)
- Fuente: Sinopsis art. 139: STC 37/1981, FJ 2 («en igualdad de circunstancias, en cualquier parte del territorio nacional, se tienen los mismos derechos y obligaciones», sin «rigurosa y monolítica uniformidad»); STC 247/2007, FJ 13. Las SSTC 76/1983 y 319/1993 que cita el código no figuran en la Sinopsis consultada: no verificadas.
- Caso: el derecho civil foral de Navarra distinto del común: con `true` no hay vulneración; con `false` (uniformidad absoluta) sí, y toda la distribución de competencias sería inconstitucional.
- Acción en el código: por la regla 3 de `CLAUDE.md` lo que zanja doctrina asentada del TC se modela y se cita, no se deja como criterio: quitar el campo y fijar la lectura `true`. Sustituir las citas por STC 37/1981 FJ 2 y STC 247/2007 FJ 13 (según la Sinopsis del art. 139); verificar o quitar las otras dos.

### [CE 149.1] `alcance149` (LeyEspanola/CE/TituloVIII.lean:1233) — Interpretación
- Veredicto: CONFIRMADA (corregida en el código).
- Corregido en el código: `alcance149` (`LeyEspanola/CE/TituloVIII.lean`), commit 0ccf595: las letras que el texto divide en funciones se parten en sub-materias (11.ª sistema monetario y bases de crédito, banca y seguros; 16.ª sanidad exterior, bases y coordinación general de la sanidad y productos farmacéuticos; 17.ª legislación básica y régimen económico de la Seguridad Social), y el `materias149DeBases` queda corregido (doce bases, ocho de legislación estatal con ejecución autonómica y dos de solo función ejecutiva).
- Fuente: Sinopsis art. 149: las materias en que la Constitución «únicamente mencionan la materia» son exclusivas totales; «ap. 16, 17 y 25» aparecen como mezcla de bases y una función ejecutiva específica; el 11 no se menciona. Texto: 149.1.11.ª «Sistema monetario: divisas, cambio y convertibilidad; bases de la ordenación de crédito, banca y seguros»; 16.ª «Sanidad exterior. Bases y coordinación general de la sanidad. Legislación sobre productos farmacéuticos»; 17.ª «Legislación básica y régimen económico de la Seguridad Social, sin perjuicio de la ejecución de sus servicios por las Comunidades Autónomas».
- Caso: una Comunidad pretende dictar normas sobre convertibilidad de divisas (11.ª). Antes el modelo le dejaba desarrollo y ejecución si su Estatuto lo asumía; ahora el sistema monetario es `exclusivaPlena` y no le deja nada, y lo mismo la sanidad exterior; en las bases de crédito, banca y seguros y en las de la sanidad, en cambio, desarrolla y ejecuta.
- Acción en el código: hecha (0ccf595): `sistemaMonetario` y `sanidadExterior` son `exclusivaPlena`, los productos farmacéuticos y el régimen económico de la Seguridad Social son legislación estatal con ejecución autonómica, y el conteo `materias149DeBases` queda en doce.

### [CE 159.1] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: ZANJADA POR LEY (para el CGPJ; para el Gobierno es correcto)
- Fuente: CE 159.1 (solo fija tres quintos para las Cámaras). Sinopsis art. 159 (https://constitucion.congreso.es/detalle-articulo?numero=159): del Gobierno, «corresponde al Consejo de Ministros su propuesta ... si bien no hay previsión expresa al respecto» (sin mayoría fijada); del CGPJ, «es el Pleno del Consejo General del Poder Judicial el que tiene que realizar la propuesta por mayoría de tres quintos». La Sinopsis no da el artículo de la LOPJ que lo dice (LOTC 16.1 solo remite a la LOPJ en general); la LOPJ no está en `fuentes/es/`.
- Caso: el Pleno del CGPJ (21 miembros, CE 122.3) propone a dos magistrados con 11 votos: el modelo la acepta; con tres quintos (13) no.
- Acción en el código: mantener el teorema de lo que dice la Constitución (no fija mayoría para el CGPJ) pero modelar la mayoría de la ley: `ExigeTresQuintos` también para `consejoGeneralPoderJudicial`, con el parámetro y una cita «según la Sinopsis»; localizar el artículo de la LOPJ y añadirlo a `fuentes/es/`. Para el Gobierno, nada.

### [CE 159.1] `Propuesta.Valida` (LeyEspanola/CE/TituloIX.lean:137) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: RCD 204.4 («siempre que hayan conseguido, como mínimo, cada una tres quintos de los votos de los miembros del Congreso»); RS 186.2 («siempre que aquél equivalga a la mayoría exigida en cada caso por la Constitución o las leyes»).
- Caso: un candidato con 209 votos de 350 miembros (tres quintos son 210) no queda propuesto; el caso de «Cámara con cero miembros» es solo una protección técnica del modelo.
- Acción en el código: nada. Observación: el RCD exige los tres quintos a cada candidato, no a la propuesta en bloque; el modelo vota por propuesta.

### [CE 159.2] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: CONFIRMADA (con un matiz de granularidad)
- Fuente: CE 159.2 y LOTC 18 («más de quince años de ejercicio profesional o en activo en la respectiva función»). Sinopsis art. 159: «reconocida competencia» es un elemento «no ausente de control» (STS de 30 de noviembre de 2023).
- Caso: un abogado con exactamente 15 años de ejercicio no puede ser nombrado. Matiz: con 15 años y 6 meses el texto («más de quince») sí se cumple, pero con `anios : Nat` en años cumplidos el modelo exige 16.
- Acción en el código: nada sobre `> 15`. Revisar la unidad: usar meses o días de ejercicio, o documentar que `anios` son años iniciados.

### [CE 159.4] [CE 127.2] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: ZANJADA POR LEY
- Fuente: LOTC 19.1: el cargo es incompatible, además, «con el de Defensor del Pueblo», con «empleos de todas clases en los Tribunales y Juzgados» y con «funciones directivas en los partidos políticos, sindicatos, asociaciones, fundaciones y colegios profesionales»; «en lo demás» tienen las incompatibilidades de los miembros del Poder Judicial (el CE 159.4 segundo párrafo dice lo mismo). Sinopsis art. 159: la militancia «mera» en un partido es compatible.
- Caso: un magistrado del Tribunal es presidente de una fundación. El primer párrafo del 159.4 no la nombra y el modelo («lista cerrada») lo declara compatible; LOTC 19.1 lo declara incompatible.
- Acción en el código: abrir la lista: añadir `defensorDelPueblo`, `empleoEnTribunales` y `funcionDirectivaEnAsociacionFundacionOColegio` a `Actividad`, y dejar un dato para las incompatibilidades judiciales de la remisión (`ENLACE` al art. 127). Cambiar «lista cerrada» por «incompatibilidades mínimas de la Constitución».

### [CE 161.1] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: Sinopsis art. 161 (https://constitucion.congreso.es/detalle-articulo?numero=161): el apartado d) es «una cláusula genérica residual que remite a las demás materias que le atribuyan la Constitución o las leyes orgánicas»; LOTC 2.1.h) lo repite.
- Caso: una ley ordinaria que pretenda dar al Tribunal una competencia nueva no la crea; una ley orgánica sí.
- Acción en el código: nada.

### [CE 161.1] `ObjetoDelRecursoDeInconstitucionalidad` (LeyEspanola/CE/TituloIX.lean:380) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: LOTC 27.2.c) («Los Tratados Internacionales») y d) («Los Reglamentos de las Cámaras y de las Cortes Generales»); Sinopsis art. 161: «el Tribunal Constitucional ha añadido los reglamentos parlamentarios (entre otras, STC 226/2004)».
- Caso: un recurso contra el Reglamento del Congreso se admite aunque no sea ley (LOTC 27.2.d).
- Acción en el código: nada.

### [CE 161.2] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: CONFIRMADA (como parámetro)
- Fuente: CE 161.2 y LOTC 65.2/77 (cinco meses, sin cifra en días). LOTC 80 remite a la LOPJ y la LEC para el «cómputo de plazos». La Sinopsis del art. 161 no da regla de cómputo ni cita el art. 30 de la LOTC.
- Caso: una impugnación el 31 de agosto: cinco meses de fecha a fecha vencen el 31 de enero (153 días); contados como 150 días vencen el 28 de enero.
- Acción en el código: mantener `diasDeCincoMeses` como parámetro y citar LOTC 80.

### [CE 161.2] `ImpugnacionDelGobierno.ResueltaEnPlazo` (LeyEspanola/CE/TituloIX.lean:572) — Interpretación
- Veredicto: ZANJADA POR LEY
- Fuente: LOTC 65.2: «si la sentencia no se produjera dentro de los cinco meses desde la iniciación del conflicto, el Tribunal deberá resolver dentro de este plazo, por auto motivado, acerca del mantenimiento o levantamiento de la suspensión». LOTC 77: la suspensión dura «hasta que el Tribunal resuelva ratificarla o levantarla en plazo no superior a cinco meses, salvo que, con anterioridad, hubiera dictado sentencia». LOTC 64.2: la formalización «comunicada por el Tribunal» suspende.
- Caso: el Tribunal dicta sentencia en el cuarto mes sin auto previo sobre la suspensión: el plazo se cumple. Si pasan cinco meses y un día sin sentencia ni auto: no.
- Acción en el código: documentar que `diasHastaLaDecisionDelTribunal` cuenta hasta el auto o la sentencia, lo que ocurra antes, y que el origen es la iniciación del conflicto (LOTC 65.2) o la formulación comunicada (LOTC 77). Añadir esas citas.

### [CE 162.1] `PuedeInterponerRecurso` (LeyEspanola/CE/TituloIX.lean:631) — Interpretación
- Veredicto: ZANJADA POR LEY
- Fuente: LOTC 32.2: «para el ejercicio del recurso ... contra las Leyes, disposiciones o actos con fuerza de Ley del Estado que puedan afectar a su propio ámbito de autonomía, están también legitimados los órganos colegiados ejecutivos y las Asambleas de las Comunidades Autónomas, previo acuerdo adoptado al efecto». Sinopsis art. 162 (https://constitucion.congreso.es/detalle-articulo?numero=162): STC 176/2019, el Consejo de Gobierno no tiene legitimación contra leyes de su propio Parlamento.
- Caso: la Asamblea de Aragón, sin que su Estatuto diga nada, recurre una ley estatal que afecta a sus competencias tras un acuerdo expreso: está legitimada por la LOTC. El modelo, con `habilitadaPorSuEstatuto = false`, dice que no. Y ni la Asamblea ni el Gobierno de una Comunidad pueden recurrir una ley que no afecte a su autonomía ni una de su propio Parlamento.
- Acción en el código: sustituir el dato `habilitadaPorSuEstatuto` por `acuerdoPrevio : Bool` y `afectaASuAutonomia : Bool`, y aplicar la condición también a los órganos colegiados ejecutivos (hoy siempre legitimados). Citar LOTC 32.2.

### [CE 164.1] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: CE 164.1; LOTC 90.2 (los votos particulares «se incorporarán a la resolución y ... se publicarán con éstas en el Boletín Oficial del Estado», siempre que la opinión discrepante «haya sido defendida en la deliberación») y LOTC 86.2 (publicación «dentro de los 30 días siguientes a la fecha del fallo»).
- Caso: una sentencia con un voto particular se publica en el BOE sin él: incumple el 164.1. Si el magistrado no defendió su discrepancia en la deliberación, no hay voto particular.
- Acción en el código: nada. Añadir LOTC 90.2 como `Fuente`.

### [CE 164.1] `(módulo)` (LeyEspanola/CE/TituloIX.lean:8) — Interpretación
- Veredicto: CONFIRMADA (con la cita corregida)
- Fuente: Sinopsis art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164): las sentencias que «se limiten a la estimación subjetiva de un derecho tienen efectos únicamente entre las partes». LOTC 55.2 no dice eso: regula la elevación al Pleno de la cuestión cuando la ley aplicada lesione derechos; LOTC 38.1 da efectos generales a las sentencias de procedimientos de inconstitucionalidad.
- Caso: una sentencia de amparo que reconoce el derecho de A a un trámite no obliga a terceros; la que declara nulo un artículo de una ley vincula a todos desde su publicación.
- Acción en el código: cambiar «(LOTC 55.2)» por «Sinopsis art. 164; LOTC 38.1».

### [CE 164.1] `TieneEfectosFrenteATodos` (LeyEspanola/CE/TituloIX.lean:851) — Interpretación
- Veredicto: CONFIRMADA (con la cita corregida)
- Fuente: igual que la entrada anterior. La Sinopsis añade que las desestimatorias de inconstitucionalidad no tienen la eficacia de la nulidad general pero sí producen cosa juzgada material; el modelo las incluye en `otra` con efectos frente a todos, de acuerdo con LOTC 38.1 y 38.2 («efectos generales»; impiden «cualquier planteamiento ulterior» fundado en la misma infracción).
- Caso: la sentencia que desestima un recurso de inconstitucionalidad tiene efectos frente a todos en el sentido de impedir un nuevo planteamiento por la misma infracción.
- Acción en el código: cambiar la cita como arriba.

### [CE 164.1] `TieneEfectosFrenteATodos` (LeyEspanola/CE/TituloIX.lean:851) — Interpretación
- Veredicto: CONFIRMADA
- Fuente: LOTC 55.2: cuando el amparo deba estimarse porque la ley aplicada lesiona derechos, «se elevará la cuestión al Pleno con suspensión del plazo para dictar sentencia»: son dos pronunciamientos (el del Pleno sobre la ley y el de la Sala sobre el amparo), no uno mixto.
- Caso: un amparo contra un acto que aplicó una ley inconstitucional: el Pleno declara nula la ley (efectos generales) y después la Sala otorga el amparo (efectos entre las partes): dos sentencias, cada una de su clase.
- Acción en el código: nada.

### [CE 167.1] `(módulo)` (LeyEspanola/CE/TituloX.lean:6) — Simplificación
- Veredicto: CONFIRMADA
- Fuente: RCD 146.3: la Comisión mixta paritaria busca el acuerdo y «el texto resultante será sometido a votación en la que debe obtener la mayoría» de tres quintos. Sinopsis art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167): produce «un texto conciliador» que «será sometido a ambas Cámaras».
- Caso: el texto de la Comisión obtiene tres quintos en el Congreso y en el Senado: queda aprobado; el modelo evalúa esas votaciones finales.
- Acción en el código: nada. Observación: para el 167.2 la mayoría absoluta del Senado debe medirse sobre el texto que se vota (el de la Comisión si lo hubo).

### [CE 168.2] `(módulo)` (LeyEspanola/CE/TituloX.lean:6) — Simplificación
- Veredicto: ZANJADA POR LEY
- Fuente: RCD 147.4 (la decisión de las Cortes disueltas «será sometida a ratificación»; no fija mayoría, así que rige la del RCD 79.1, «mayoría simple de los miembros presentes») y RS 159 («deberá ratificar, por mayoría absoluta de sus miembros, la reforma propuesta»). Sinopsis art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): en el Congreso «bastará la mayoría simple»; en el Senado, mayoría absoluta.
- Caso: el Congreso ratifica con 140 votos a favor, 100 en contra y 110 abstenciones: basta. El Senado, de 265 miembros, con 130 a favor: no llega a la absoluta (133) y la decisión no queda ratificada, cosa que `ratificada : Bool` no puede distinguir.
- Acción en el código: sustituir `ratificada : Bool` por dos votaciones: `ratificacionCongreso` con `Mayoria.simple` y `ratificacionSenado` con `Mayoria.absoluta`. Citar RCD 147.4 y 79.1, y RS 159.

### [sin cita] `Criterios.reciprocidadComoRequisito` (LeyEspanola/CE/TituloI/Capitulo1.lean:308) — Criterio (art. 13.2)
- Veredicto: ZANJADA POR LEY
- Fuente: LOREG 176.1: gozan de sufragio activo en municipales «los residentes extranjeros en España cuyos respectivos países permitan el voto a los españoles en dichas elecciones, en los términos de un tratado»; los ciudadanos de la UE lo tienen sin esa condición (176.1.a). LOREG 177.1.a, igual para el pasivo. Sinopsis art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13): la reciprocidad actúa como criterio del tratado o la ley.
- Caso: un residente marroquí sin tratado de reciprocidad: no vota; uno de un país con tratado: vota; un alemán (UE): vota sin reciprocidad.
- Acción en el código: eliminar el criterio. Modelar la reciprocidad como requisito para los extranjeros no comunitarios y exceptuar a los ciudadanos de la UE.

### [sin cita] `Criterios.comunicacionPreviaEsPresupuestoDeLaProhibicion` (LeyEspanola/CE/TituloI/Capitulo2.lean:136) — Criterio (art. 21.2)
- Veredicto: OPINABLE
- Fuente: Sinopsis art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21): la autoridad «sólo podrá prohibirlas cuando existan razones fundadas de alteración del orden público»; la prohibición debe dictarse en setenta y dos horas desde la comunicación (LO 9/1983, art. 10); según la STC 66/1995 la comunicación «no es en ningún caso una autorización, sino una mera declaración de conocimiento». La Sinopsis no aborda qué pasa si falta la comunicación.
- Caso: unos manifestantes se concentran sin avisar y hay razones fundadas de orden público: con `true` la autoridad no «prohíbe» sino que actúa por otra vía; con `false` puede prohibir.
- Acción en el código: mantener el criterio con su `Caso:`. No hay respaldo para ninguna lectura; anotar que el art. 10 de la LO 9/1983 mide el plazo desde la comunicación.

### [sin cita] `Criterios.arrestoSustitutorioProhibido` (LeyEspanola/CE/TituloI/Capitulo2.lean:140) — Criterio (art. 25.3)
- Veredicto: CONFIRMADA (el docstring cita ya la Sinopsis del art. 25 y la STC 19/1988).
- Fuente: Sinopsis art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25): «prohíbe a la Administración civil imponer sanciones que directa o subsidiariamente impliquen privación de libertad»; no habla de multas ni de arresto sustitutorio. El texto («subsidiariamente») apunta a la lectura `true`.
- Fuente en el código: «Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de las sanciones que directa o subsidiariamente impliquen privación de libertad; STC 19/1988, de 16 de febrero (https://www.boe.es/buscar/doc.php?id=BOE-T-1988-5133), sobre el arresto sustitutorio penal por impago de multa, que no es una sanción de la Administración civil» (docstring de `Criterios.arrestoSustitutorioProhibido`, `LeyEspanola/CE/TituloI/Capitulo2.lean`).
- Caso: una multa administrativa que, si no se paga, se convierte en arresto: con `true` está prohibida; con `false` solo lo estaría la sanción que acuerda directamente la privación de libertad.
- Acción en el código: hecha: el criterio se mantiene y su docstring cita ya la Sinopsis del art. 25 y la STC 19/1988.

### [sin cita] `Criterios.madreAntesQueElPadre` (LeyEspanola/CE/TituloII.lean:63) — Criterio (art. 59.1)
- Veredicto: OPINABLE
- Fuente: Sinopsis art. 59 (https://constitucion.congreso.es/detalle-articulo?numero=59): «al padre o la madre del rey»; los lista juntos y no hace ninguna preferencia entre ellos. CE 59.1 («el padre o la madre»).
- Caso: Rey menor de edad con el padre y la madre vivos y en condiciones: con `false` ejerce la Regencia el padre; con `true`, la madre.
- Acción en el código: mantener el criterio. Anotar que el orden de mención no es una preferencia: el valor por defecto es una convención, no una lectura respaldada.

### [sin cita] `Criterios.abstencionesCuentanEnContra` (LeyEspanola/CE/TituloIII/Camaras.lean:65) — Criterio (art. 79.2)
- Veredicto: ZANJADA POR LEY
- Fuente: RCD 79.1: los acuerdos se aprueban «por la mayoría simple de los miembros presentes»; RS 93.1: «por la mayoría simple de Senadores presentes, siempre que lo esté la mitad más uno de los miembros». Sinopsis art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): se computa «sin tener en cuenta las abstenciones», de modo que «mayoría de los presentes se equipara a mayoría simple».
- Caso: 350 presentes; 150 a favor, 100 en contra, 100 abstenciones. Con `true` (más de la mitad de los presentes, 176) no se aprueba; con la práctica de los Reglamentos (150 > 100) sí.
- Acción en el código: fijar la lectura `false` (`Mayoria.simple`) como la de los Reglamentos y quitar el criterio. Para el Senado, añadir el quórum de mitad más uno (RS 93.1).

### [sin cita] `Criterios.regimenAutonomicoEsElTituloVIII` (LeyEspanola/CE/TituloIII/Leyes.lean:81) — Criterio (art. 86.1)
- Veredicto: CONFIRMADA (para el valor por defecto `true`)
- Fuente: Sinopsis art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): STC 29/1986, el decreto-ley «no puede afectar al régimen jurídico-constitucional de las Comunidades Autónomas», «incluida la posición constitucional que les otorga la Constitución»; STC 145/2023, «afectar» es «una delimitación directa y positiva de las competencias», no cualquier regulación que «incida» indirectamente. LOTC 28.1: las leyes que delimitan competencias o armonizan su ejercicio forman parte del bloque de constitucionalidad. La Sinopsis no limita el límite al Título VIII.
- Caso: un decreto-ley modifica directamente el reparto de competencias fijado en una ley de armonización sin tocar ningún artículo del Título VIII: prohibido; con la lectura `false` quedaría permitido.
- Acción en el código: mantener `true`. La rama `false` no tiene respaldo; por la regla 3 se puede fijar. Citar STC 29/1986 y 145/2023 y LOTC 28.1, y no sobreprohibir: una norma que solo incide indirectamente no «afecta» (STC 145/2023, según la Sinopsis).

### [sin cita] `Criterios.elIncisoAlcanzaTambienALaTraicion` (LeyEspanola/CE/TituloIV.lean:54) — Criterio (art. 102.2)
- Veredicto: OPINABLE
- Fuente: Sinopsis art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): no resuelve si «en el ejercicio de sus funciones» alcanza a la traición; dice que «se exige que la eventual comisión del hecho delictivo por el miembro del Gobierno lo haya sido en el ejercicio de sus funciones como tal». RCD 169 desarrolla el procedimiento (la Sinopsis lo cita).
- Caso: un ministro es acusado de traición por hechos ajenos a su cargo: con `true` no se exige el procedimiento especial del 102.2; con `false` sí.
- Acción en el código: mantener el criterio. La frase «hecho delictivo» de la Sinopsis, general, sugiere `true` pero no es doctrina.

### [sin cita] `Criterios.votacionDesdeElQuintoDia` (LeyEspanola/CE/TituloV.lean:61) — Criterio (art. 113.3)
- Veredicto: ZANJADA POR LEY (en los días hábiles); OPINABLE el «quinto o sexto»
- Fuente: RCD 177.4: la votación «no podrá ser anterior al transcurso de cinco días desde la presentación de la primera en el Registro General»; RCD 90.1: «los plazos señalados por días ... se computarán en días hábiles»; 90.2, se excluyen los períodos sin sesiones salvo sesión extraordinaria. Sinopsis art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): aplica el RCD 90.1 (días hábiles) y no aborda si se puede votar el quinto día.
- Caso: moción presentada el jueves: con días hábiles el quinto día es el jueves siguiente; con días corridos, el martes. Esa diferencia pesa más que la de «quinto o sexto».
- Acción en el código: modelar `Dia` como día hábil (calendario parámetro) y citar RCD 177.4 y 90.1. Mantener `votacionDesdeElQuintoDia` como criterio para el día de la presentación; el RCD no dice si se excluye.

### [sin cita] `Criterios.condicionesDel1354ParaTodasLasCausas` (LeyEspanola/CE/TituloVII.lean:76) — Criterio (art. 135.4)
- Veredicto: OPINABLE
- Fuente: Sinopsis art. 135: parafrasea «situaciones de emergencia extraordinaria que escapen al control del Estado y amenacen su sostenibilidad financiera» y no dice si esa condición alcanza a las catástrofes y la recesión; tampoco recoge «perjudiquen considerablemente». La LO 2/2012 no está en `fuentes/es/`.
- Caso: una recesión que el Gobierno pudo evitar (no «escapa al control del Estado»): con `true` no se pueden superar los límites; con `false` sí, si el Congreso lo aprecia por mayoría absoluta.
- Acción en el código: mantener el criterio. Traer la LO 2/2012 para ver si zanja la cuestión.

### [sin cita] `Criterios.supletoriedadSinExcepciones` (LeyEspanola/CE/TituloVIII.lean:86) — Criterio (art. 149.3)
- Veredicto: OPINABLE
- Fuente: Sinopsis art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): STC 147/1991, FJ 7, la supletoriedad «no es una norma competencial sino ordenadora de la aplicación de las normas en el Estado compuesto» y «una cláusula de cierre» del «principio de plenitud del ordenamiento»; habla de «supletoriedad de tercer grado» cuando la regulación autonómica de una materia es total («el sistema normativo estatal puede seguir utilizándose ... como fuente última»). No dice si opera solo donde el Estado tiene competencia. Las SSTC 118/1996 y 61/1997 que cita el código no figuran en la Sinopsis: no verificadas.
- Caso: materia de exclusiva competencia autonómica con laguna en la ley de la Comunidad: con `true` se aplica el derecho estatal; con `false`, no.
- Acción en el código: mantener el criterio. Corregir la fuente a «STC 147/1991, FJ 7, según la Sinopsis» y quitar o verificar las otras dos.

### [CE DT4.1] `IniciativaNavarra.Valida` (LeyEspanola/CE/Disposiciones.lean:359) — Interpretación
- Veredicto: CONFIRMADA (por el texto; la Sinopsis de la DT4 no se pudo leer)
- Fuente: CE DT1 usa «mayoría absoluta de sus miembros»; la Sinopsis del art. 143 reproduce esa fórmula para los órganos preautonómicos. La DT4.1 dice «mayoría de los miembros que lo componen», es decir, de los de derecho, no de los presentes.
- Caso: Órgano Foral de 50 miembros, 30 presentes, 16 a favor y 14 en contra: mayoría de los presentes sí, de los miembros (26) no: la iniciativa no es válida.
- Acción en el código: nada. Buscar la Sinopsis de la DT4 por otra vía.

---

## Observaciones sobre puntos que no son entradas de la auditoría

- Art. 168, «doble reforma»: el código fija con el teorema `reformar_168_es_ordinario` que reformar el propio art. 168 va por el art. 167 (TituloX.lean:94-96). La Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168) dice que la lectura literal lleva al 167 pero que parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado. Es OPINABLE y debería ser un campo de `Criterios`. Caso: se reforma el art. 168 por el 167 (tres quintos y referéndum solo si lo piden una décima parte) para quitar la protección del Título II y luego se reforma este: con la lectura literal el segundo paso también va por el 167.
- Art. 161.2: el texto dice que la impugnación «producirá la suspensión»; LOTC 30 la limita al caso en que el Gobierno «se ampare» en el 161.2 y lo haga «por medio de su Presidente», y LOTC 64.2 y 77 la hacen efectiva con la formalización comunicada por el Tribunal. `ImpugnacionDelGobierno.Suspende` ignora esa condición.
- Plazo del recurso (si el módulo lo modela): LOTC 33.1 (tres meses desde la publicación) y 33.2 (nueve meses con la Comisión Bilateral y el acuerdo comunicado en tres meses). No hay entrada en la auditoría para esto.
- Art. 149.1, letras no listadas en la auditoría: la 18.ª mezcla bases («las bases del régimen jurídico de las Administraciones públicas», «legislación básica sobre contratos») con legislación completa («procedimiento administrativo común», «legislación sobre expropiación forzosa»); la 30.ª, regulación completa de los títulos con normas básicas para el art. 27; la 1.ª es «regulación de las condiciones básicas», no «bases» en sentido de legislación básica. El código las asigna todas a «bases». La Sinopsis no las trata.
- Art. 128.2: ver la entrada de `DecisionEconomica.Admisible`; la condición «esenciales» no se modela.
- Falta en `fuentes/es/`: LO 2/2012 de Estabilidad Presupuestaria (art. 135), LOPJ (propuestas del CGPJ y régimen de incompatibilidades judiciales), Ley de Bases de Régimen Local (arts. 141 y 142) y LO 9/1983 de reunión (art. 21).
