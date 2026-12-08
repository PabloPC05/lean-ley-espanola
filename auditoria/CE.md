# Auditoría jurídica de la formalización de la Constitución

Generado por `scripts/auditoria.py` a partir de los docstrings del código Lean. No editar a
mano: se corrige en el código y se regenera.

Cada entrada es una decisión que el texto constitucional no zanja por sí solo:

- **Criterio**: bifurcación parametrizada en una estructura `Criterios`; la formalización
  admite las dos lecturas y los teoremas dicen de cuál dependen.
- **Interpretación**: lectura fijada en el código.
- **Simplificación**: parte del precepto que se deja fuera o se modela de forma más pobre.
- **Duda**: cuestión abierta que se ha dejado anotada.

Total: 174 (14 criterios, 104 interpretaciones, 56 simplificaciones, 0 dudas). Sin caso concreto: 174. Sin fuente que la respalde: 174.

Fuentes de contraste admitidas: Sinopsis de la Constitución del Congreso (https://constitucion.congreso.es/detalle-articulo?numero=N), LOTC, LO 4/1981, Reglamentos del Congreso y del Senado, demás leyes de desarrollo y jurisprudencia del Tribunal Constitucional.


## Artículo 1

### Interpretación · [CE 1.2] [CE 1.3] [CE 2] [CE 3.1] [CE 3.2] [CE 4.1] [CE 4.2] [CE 5] [CE 6] [CE 7] [CE 8.1] [CE 8.2] [CE 9.1] [CE 9.3] [CE 1.1] [CE 3.3] [CE 9.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** * Art. 9.3: «las disposiciones sancionadoras no favorables o restrictivas de derechos individuales» admite leerse como una sola clase (sancionadoras [no favorables o restrictivas]) o como dos (sancionadoras no favorables, de un lado, y restrictivas de derechos individuales, de otro). El modelo toma la segunda lectura, que es la del Tribunal Constitucional (STC 27/1981): una disposición restrictiva de derechos está prohibida aunque no sea sancionadora.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 2

### Simplificación · [CE 2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Del [CE 2] queda fuera la «indisoluble unidad de la Nación española» y su consecuencia —que la autonomía no comprende la independencia—: son afirmaciones sin regla comprobable, y el modelo no las traduce a una definición falsa que se limite a repetir el resultado.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 3

### Simplificación · [CE 3.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Las lenguas, las Comunidades Autónomas y las ciudades se identifican por su nombre; la Constitución no las enumera. Lo que cada Estatuto declara oficial queda como dato (`Estatutos.oficiales`), porque el art. 3.2 remite a los Estatutos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 6

### Simplificación · [CE 6] [CE 7] [CE 22] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Los partidos, sindicatos y asociaciones empresariales del art. 6 y del art. 7 comparten estructura de datos: sus dos apartados de régimen (libertad condicionada y democracia interna) están redactados en los mismos términos. El tipo de asociación interviene para dejar fuera del deber de democracia interna a la asociación común del art. 22, que no es ninguno de los tres.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 9

### Simplificación · [CE 9.1] [CE 9.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Del [CE 9.1] se registra la sujeción de ciudadanos y poderes públicos, pero sin un predicado que la enumere —sería trivial—: lo que tiene consecuencia jurídica es el principio de legalidad del [CE 9.3], que se modela en `ActoConforme`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 9.1] [CE 9.3] · `def ActoConforme`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:540`
- **Decisión:** la sujeción del art. 9.1 alcanza también al ciudadano, pero no se traduce en una habilitación previa para cada acto suyo —le vale lo no prohibido—, así que el modelo exige la habilitación a los actos de los poderes públicos y no a los del ciudadano.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 9.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Las garantías del [CE 9.3] que no tienen regla propia (jerarquía normativa, publicidad, seguridad jurídica, responsabilidad e interdicción de la arbitrariedad) se registran en `garantias` como la enumeración del precepto, sin predicado que las compruebe.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 9.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** El art. 9.3 se formaliza en su parte comprobable: la irretroactividad cualificada y la exigencia de habilitación normativa.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 11

### Interpretación · [CE 11.1] [CE 11.2] [CE 11.3] [CE 12] [CE 13.1] [CE 13.2] [CE 13.3] [CE 13.4] [CE 10.1] [CE 10.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** * «Español de origen» es una categoría que define la ley; el modelo la toma como dato. * El art. 11.1 dice «la ley» sin nombrar ley orgánica: el modelo exige ley y descarta el reglamento, pero no distingue entre ley orgánica y ordinaria. * El art. 11.2 prohíbe privar de la nacionalidad sólo al español de origen; para el naturalizado el precepto calla, de modo que el modelo no lo prohíbe (lo deja a la ley). * El art. 11.3 habilita a concertar tratados de doble nacionalidad con los países iberoamericanos o con los que hayan tenido o tengan particular vinculación con España, y permite que en ellos los españoles se naturalicen sin perder la nacionalidad de origen. El modelo lo lee como la habilitación constitucional que es: no afirma que con los demás países no quepa, sino que no hay cobertura en el precepto y la materia queda a la ley. * El art. 13.2 dice «atendiendo a criterios de reciprocidad». Si la reciprocidad es requisito o criterio de política legislativa lo decide `Criterios.reciprocidadComoRequisito`, porque la diferencia cambia el resultado. El precepto llama «derechos reconocidos en el artículo 23» a todo el artículo: la excepción municipal solo alcanza al sufragio activo y pasivo, no al acceso a funciones y cargos públicos del art. 23.2. * El art. 13.2, tras la reforma de 1992, admite la excepción sólo para el sufragio activo y pasivo en las elecciones municipales; el modelo no la extiende a las elecciones generales ni a las autonómicas. * Los apátridas no son españoles, así que se les aplica el mismo régimen que a los extranjeros en el art. 13.2, aunque los criterios de reciprocidad encajen mal en quien carece de Estado. * El art. 13.3 no define «delito político»: el modelo lo toma como dato, y recoge la única excepción que el propio precepto fija, que los actos de terrorismo no se consideran delitos políticos. * El art. 13.1 dice que el régimen lo fijan «los tratados y la ley»: se lee como que cualquiera de las dos normas puede fijarlo, no como que hagan falta las dos a la vez.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 11.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 11.1 remite la adquisición, conservación y pérdida de la nacionalidad a la ley: se modelan las situaciones de nacionalidad, no las reglas legales que llevan de una a otra.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 11.3] · `def ConservaNacionalidadAlNaturalizarse`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:176`
- **Decisión:** el precepto habilita expresamente esos tratados y esa conservación; no dice que con los demás países no quepa, sino que no hay habilitación constitucional y la materia queda a la ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 12

### Simplificación · [CE 12] [CE 13.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 12 dice «los españoles»: se formaliza la edad a la que se alcanza la mayoría de edad, y el modelo no se pronuncia sobre la de los extranjeros, que el art. 13.1 remite a tratados y ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 13

### Simplificación · [CE 13.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.1 no se modela como catálogo de libertades: eso está en el Capítulo segundo, que registra el titular de cada derecho. Aquí se modela sólo lo que el precepto añade, que es que el régimen se remite a tratados y ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 13.2] · `Criterios.reciprocidadComoRequisito`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:260`
- **Bifurcación:** Art. 13.2: «atendiendo a criterios de reciprocidad» admite leerse como condición —sin reciprocidad no hay sufragio del extranjero: lectura adoptada por defecto— o como criterio que la ley o el tratado ponderan, sin que la reciprocidad sea requisito de cada caso.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 13.4] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.4 remite los términos del asilo a la ley: el modelo fija quiénes pueden gozar del derecho, no las condiciones que la ley añada.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 14

### Interpretación · [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.7] [CE 27.8] [CE 27.9] [CE 30.3] [CE 32.2] [CE 35.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:9`
- **Decisión:** * «Todos» y «toda persona» se leen como titularidad de españoles y extranjeros; el régimen de ejercicio de los extranjeros es el del art. 13.1 (`TituloI.Capitulo1`), que este módulo no duplica. * El art. 14 dice «los españoles son iguales ante la ley»: el catálogo lo registra así, literalmente, aunque el principio opere también frente a extranjeros en el ejercicio de los derechos del Título. * El art. 14 prohíbe la «discriminación» por los motivos que enumera y cierra con «cualquier otra condición o circunstancia personal o social»: el modelo contrapone esos motivos, que no admiten trato distinto, al criterio que no atiende a ninguna condición personal o social (`Motivo.criterioObjetivo`), que queda fuera de la prohibición. Que un trato apoyado en un motivo del precepto esté además objetivamente justificado no se modela. * Del art. 16.1 se lee que el orden público que acota la libertad es el «protegido por la ley», no que la propia limitación haya de estar prevista en una ley: el modelo lo registra como un dato de la limitación (`ordenPublicoProtegidoPorLaLey`) y no como reserva de ley. * El art. 20.4 se modela como lista cerrada de motivos de límite; la remisión a «las leyes que lo desarrollen» se recoge como uno de esos motivos. * El art. 21.2 exige comunicación previa a las reuniones en lugares de tránsito público y a las manifestaciones, y la comunicación no es una autorización: sin las dos razones del apartado la autoridad no puede prohibir. Si la falta de comunicación impide además la prohibición es una bifurcación que el texto no resuelve y se registra en `Criterios`. * El art. 24.2, párrafo segundo, se modela como lo que es: una remisión a la ley. La Constitución no establece un deber general de declarar ni una exención automática por parentesco o secreto profesional, y el modelo tampoco. * El art. 25.3 prohíbe a la Administración civil las sanciones que impliquen privación de libertad «directa o subsidiariamente». Si el arresto sustitutorio por impago de multa cae en el «subsidiariamente» es una bifurcación que el texto no resuelve y se registra en `Criterios`. * La enumeración del art. 24.2 se toma como mínimo: el proceso debe reunir todas las garantías que el apartado nombra. * El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones profesionales; el modelo no extiende la prohibición al ámbito militar, sobre el que el texto calla. * El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena. * El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido por la función social.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.7] [CE 27.8] [CE 27.9] [CE 30.3] [CE 32.2] [CE 35.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:9`
- **Decisión:** El contenido prestacional de los derechos (cuantía de las pensiones, número de centros, salario mínimo) no se modela: el catálogo registra el derecho, su titular y su ubicación, y las reglas modeladas son las que el texto fija como condición.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.7] [CE 27.8] [CE 27.9] [CE 30.3] [CE 32.2] [CE 35.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:9`
- **Decisión:** El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo que la Constitución fija.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 16

### Interpretación · [CE 16.1] · `structure LimitacionDeCreencias`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:307`
- **Decisión:** el precepto califica de «protegido por la ley» al orden público, no exige que la limitación esté prevista en una ley; el modelo recoge la primera lectura y no la reserva de ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 18

### Simplificación · [CE 18.1] [CE 23.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:9`
- **Decisión:** Los derechos de los arts. 18.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos. El art. 23.1 sí tiene regla propia (`EleccionDeRepresentantes`), además de su entrada en el catálogo.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 21

### Criterio · [CE 21.2] · `Criterios.comunicacionPreviaEsPresupuestoDeLaProhibicion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:137`
- **Bifurcación:** Art. 21.2: ¿la comunicación previa es presupuesto de la prohibición? `true` = sin la comunicación que el apartado exige la autoridad no puede prohibir (lectura adoptada por defecto); `false` = puede prohibir con las dos razones aunque falte la comunicación.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 25

### Criterio · [CE 25.3] · `Criterios.arrestoSustitutorioProhibido`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:141`
- **Bifurcación:** Art. 25.3: ¿la privación de libertad «subsidiaria» comprende el arresto sustitutorio por impago de multa? `true` = sí, también está prohibida (lectura adoptada por defecto); `false` = sólo la que la sanción acuerda directamente.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 32

### Simplificación · [CE 32.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:9`
- **Decisión:** «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el capítulo no las define. Lo mismo pasa con «plena igualdad jurídica» en el matrimonio (art. 32.1), que se registra como dato booleano.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 39

### Interpretación · [CE 39.2] [CE 43.2] [CE 46] [CE 49.1] [CE 49.2] [CE 51.2] [CE 51.3] [CE 52] [CE 39.3] [CE 40.2] [CE 41] [CE 45.3] [CE 39.1] [CE 39.4] [CE 40.1] [CE 42] [CE 43.1] [CE 43.3] [CE 44.1] [CE 44.2] [CE 45.1] [CE 45.2] [CE 47] [CE 48] [CE 50] [CE 51.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:8`
- **Decisión:** * «La ley» en este Capítulo se entiende como norma con rango de ley (`TipoNorma.rangoDeLey`). Las exclusiones adicionales (decreto-ley en materias del Título I, art. 86.1; ley orgánica cuando la materia la exige, art. 81) son reglas de esos artículos y el modelo no las duplica: aquí un decreto-ley cuenta como ley, y si puede regular la materia lo decide el art. 86. * Las fórmulas «la ley posibilitará», «se regulará por ley», «la ley establecerá», «en los términos que la ley establezca» y «la ley regulará» se tratan como la misma remisión a la ley. * Cuatro apartados se formalizan solo en parte. El art. 39.2, solo en su remisión a la ley: la protección integral de hijos y madres y la igualdad con independencia de la filiación son proclamación sin criterio comprobable. El art. 49.1, solo en su remisión a la ley: el ejercicio de los derechos del Título por las personas con discapacidad «en condiciones de libertad e igualdad reales y efectivas» no fija criterio. El art. 49.2, solo en su remisión a la ley: el fomento de la participación de las organizaciones y la atención a mujeres y menores con discapacidad quedan como mandato. El art. 41, solo en el carácter libre de las prestaciones complementarias: el mantenimiento del régimen público de Seguridad Social y la suficiencia de sus prestaciones son mandato. * Nada de este Capítulo vincula con arreglo al art. 53.1 ni tiene el amparo del art. 53.2: son principios que informan la legislación y solo se alegan según las leyes que los desarrollen (art. 53.3).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 39.2] [CE 43.2] [CE 46] [CE 49.1] [CE 49.2] [CE 51.2] [CE 51.3] [CE 52] [CE 39.3] [CE 40.2] [CE 41] [CE 45.3] [CE 39.1] [CE 39.4] [CE 40.1] [CE 42] [CE 43.1] [CE 43.3] [CE 44.1] [CE 44.2] [CE 45.1] [CE 45.2] [CE 47] [CE 48] [CE 50] [CE 51.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:8`
- **Decisión:** El Capítulo no fija plazos, órganos ni cuantías: los mandatos que no tienen regla comprobable (los catorce apartados de la lista anterior) se registran como no formalizados en lugar de traducirse palabra por palabra.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 39.2] [CE 43.2] [CE 46] [CE 49.1] [CE 49.2] [CE 51.2] [CE 51.3] [CE 52] · `def MateriaRemitida.CumplidaPor`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:135`
- **Decisión:** la ley penal del art. 46 ha de ser del Estado, porque la legislación penal es competencia exclusiva suya (art. 149.1.6): una ley autonómica no puede atender esa remisión.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 51

### Simplificación · [CE 51.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:8`
- **Decisión:** El art. 51.2 se formaliza solo en su remisión a la ley; la audiencia de las organizaciones de consumidores en las cuestiones que les afecten no fija por sí misma ningún procedimiento.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 53

### Interpretación · [CE 53.1] [CE 53.2] [CE 53.3] [CE 54] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:10`
- **Decisión:** * «Sólo por ley» (art. 53.1) se entiende como norma con rango de ley (`TipoNorma.rangoDeLey`). Las exclusiones adicionales —decreto-ley en materias del Título I (art. 86.1), ley orgánica cuando la materia la exige (art. 81)— son reglas de esos artículos y el modelo no las duplica: aquí un decreto-ley cuenta como ley, y si puede regular la materia lo decide el art. 86. * El art. 53.2 atribuye el procedimiento preferente y sumario al art. 14 y a la Sección 1.ª del Capítulo segundo. «Este último recurso» se lee como el recurso de amparo solo: la objeción de conciencia del art. 30.2 tiene amparo pero no el procedimiento preferente y sumario.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 53.1] [CE 161.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:10`
- **Decisión:** El art. 53.1 remite al art. 161.1.a, que se formaliza con el Título IX y cuyo módulo se importa: aquí solo se registra a qué preceptos alcanza ese enjuiciamiento, no la legitimación ni el procedimiento.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 53.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:10`
- **Decisión:** El art. 53.2 deja a la ley el procedimiento preferente y sumario y el recurso de amparo: se formaliza a qué preceptos alcanzan, no cómo se tramitan. Queda fuera la exigencia de agotar la vía ordinaria que expresa el «en su caso» del precepto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 54

### Simplificación · [CE 54] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:10`
- **Decisión:** El art. 54 se formaliza con los datos que el precepto nombra —norma reguladora, designación por las Cortes, condición de alto comisionado, supervisión de la Administración y deber de dar cuenta—; son datos del caso, no órganos del modelo, y `Defensor.Conforme` comprueba su conjunción.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 54] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:10`
- **Decisión:** El art. 54 no fija la mayoría con la que las Cortes designan al Defensor del Pueblo: la fija la ley orgánica que lo desarrolla. Se modela la designación por las Cortes, sin mayoría.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 54] · `def AlcanceDelDefensor`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:326`
- **Decisión:** el art. 54 no dice «derechos fundamentales» ni se limita a los amparables; el modelo lee «este Título» como el Título I completo, que es la lectura de la ley orgánica que lo desarrolla (LO 3/1981) y la única que respeta el texto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 55

### Simplificación · [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** No se formaliza el alcance de la suspensión (qué parte de cada derecho cede): el art. 55 dice qué derechos pueden suspenderse, no en qué medida.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 55.1] [CE 55.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** * El art. 55.1 enumera artículos enteros (17, 19, 21) y apartados sueltos (18.2, 18.3, 20.1.a, 20.1.d, 20.5, 28.2, 37.2). Un derecho referido sin apartado (`apartado := none`) es el artículo entero: por eso «el artículo 17» comprende el 17.3 y no puede suspenderse así en estado de excepción, mientras que sus apartados 1, 2 y 4 sí pueden suspenderse por separado. * De las letras del art. 20.1 solo se suspenden la a) y la d): la b) (creación literaria y artística) y la c) (libertad de cátedra) quedan fuera de la lista.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 55.1] [CE 116] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El art. 55.1 remite a los estados del art. 116 y a sus «términos previstos en la Constitución». Se toma la declaración del estado como dato de `Coyuntura` y no se formaliza aquí quién la acuerda ni con qué mayoría: eso está en el art. 116 (Título V), al que se enlaza en `suspendidoEnCoyuntura`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 55.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El art. 55.2 no fija ni la forma, ni los casos, ni el contenido del control parlamentario o de la intervención judicial: se modelan como requisitos que la ley orgánica debe cumplir.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 56

### Interpretación · [CE 56.1] [CE 56.2] [CE 56.3] [CE 57.1] [CE 57.2] [CE 57.3] [CE 57.4] [CE 57.5] [CE 58] [CE 59.1] [CE 59.2] [CE 59.3] [CE 59.4] [CE 59.5] [CE 60.1] [CE 60.2] [CE 61.1] [CE 61.2] [CE 62] [CE 63.1] [CE 63.2] [CE 63.3] [CE 64.1] [CE 64.2] [CE 65.1] [CE 65.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** la representación del art. 57.1 opera en todos los niveles. Cada descendiente se sitúa por su ruta en el árbol (la lista de posiciones entre hermanos) y el orden es el lexicográfico sobre esa ruta: la línea anterior —el prefijo— va antes que sus extensiones, y en el primer punto en que dos ramas divergen manda la posición entre hermanos, que es el orden varón/mujer y edad que fija el propio precepto. Quien ha premuerto no hereda, pero su rama ocupa su lugar frente a sus hermanos. `RutasConformes` comprueba que las posiciones de la ruta respetan ese orden.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 56.1] · `def preceptoQueLaAtribuye`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:512`
- **Decisión:** el modelo se limita a los arts. 62, 63 y 65; el texto atribuye además funciones al Rey en otros preceptos (arts. 92.2, 99, 100, 115, 117.2, 122.3, 123.2, 124.4, 159.1 y 160) y remite a «las leyes», que no se pueden enumerar aquí.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 57

### Interpretación · [CE 57.3] · `def via`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:390`
- **Decisión:** el art. 57.1 llama a todos los sucesores de Juan Carlos I, no solo a los descendientes del Rey reinante, así que `l` ha de contener todos los sucesores vivos de la dinastía; extinguida esa lista, deciden las Cortes.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 57.4] · `def ExcluidoPorMatrimonio`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:423`
- **Decisión:** el texto exige la prohibición de ambos («del Rey y de las Cortes Generales»). La exclusión de los descendientes la aplica `ExcluidoEnLaRama`, no este predicado.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 59

### Criterio · [CE 59.1] · `Criterios.madreAntesQueElPadre`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:64`
- **Bifurcación:** Art. 59.1: «el padre o la madre del Rey» no fija orden entre ambos. `false` = se prefiere al padre, que es el orden en que los nombra el precepto (lectura adoptada por defecto); `true` = se prefiere a la madre.
- **Lectura por defecto:** `false`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 59.5] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** Los datos `Bool` de las estructuras de entrada (arts. 59.5, 62, 63.2, 64 y 65) son datos del caso: el modelo comprueba la conjunción de lo que el precepto exige, sin conectarlos con los módulos que regulan esas materias.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 60

### Simplificación · [CE 60] [CE 58] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** El tutor del art. 60 y el consorte del art. 58 no son órganos: son personas con los datos que el texto les exige, para poder comprobarlos. `FuncionConstitucional` es el catálogo de funciones que el modelo distingue para aplicar el art. 58, no una lista cerrada del texto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 60.1] · `def Tutela.candidatos`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:890`
- **Decisión:** el texto dice «si no lo hubiese nombrado»; el modelo lee que un tutor testamentario que no reúne los requisitos del precepto no es tutor y el llamamiento pasa al siguiente.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 64

### Simplificación · [CE 64.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** El refrendo se modela con los refrendantes que el precepto admite para cada acto (`refrendantesValidos`); cuál de los Ministros es el «competente» del [CE 64.1] depende de la materia y queda fuera, así que se admite a cualquiera de ellos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 64.1] · `def refrendantesValidos`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:1241`
- **Decisión:** cuál sea el Ministro competente depende de la materia y queda fuera del modelo.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 66

### Simplificación · [CE 66.1] [CE 66.2] [CE 66.3] [CE 67.1] [CE 67.2] [CE 67.3] [CE 70.1] [CE 70.2] [CE 71.1] [CE 71.2] [CE 71.3] [CE 71.4] [CE 68.1] [CE 68.2] [CE 68.3] [CE 68.5] [CE 68.6] [CE 69.2] [CE 69.3] [CE 69.4] [CE 69.5] [CE 68.4] [CE 69.6] [CE 72.1] [CE 72.2] [CE 72.3] [CE 73.1] [CE 73.2] [CE 74.1] [CE 74.2] [CE 75.1] [CE 75.2] [CE 75.3] [CE 76.1] [CE 76.2] [CE 77.1] [CE 77.2] [CE 78.1] [CE 78.2] [CE 78.3] [CE 78.4] [CE 79.1] [CE 79.2] [CE 79.3] [CE 80] [CE 69.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** Los años y los meses no se convierten en días: se pasan como dato (`DiasPorAnio`), porque su duración depende del calendario (igual que `Plazo` en `Nucleo/Tiempo.lean`).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 66.1] [CE 66.2] [CE 66.3] [CE 67.1] [CE 67.2] [CE 67.3] [CE 70.1] [CE 70.2] [CE 71.1] [CE 71.2] [CE 71.3] [CE 71.4] [CE 68.1] [CE 68.2] [CE 68.3] [CE 68.5] [CE 68.6] [CE 69.2] [CE 69.3] [CE 69.4] [CE 69.5] [CE 68.4] [CE 69.6] [CE 72.1] [CE 72.2] [CE 72.3] [CE 73.1] [CE 73.2] [CE 74.1] [CE 74.2] [CE 75.1] [CE 75.2] [CE 75.3] [CE 76.1] [CE 76.2] [CE 77.1] [CE 77.2] [CE 78.1] [CE 78.2] [CE 78.3] [CE 78.4] [CE 79.1] [CE 79.2] [CE 79.3] [CE 80] [CE 69.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** «Sala de lo Penal del Tribunal Supremo» se modela como `Organo.tribunalSupremo`: las Salas no existen en `Nucleo/Organos.lean`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 66.1] [CE 66.2] [CE 66.3] [CE 67.1] [CE 67.2] [CE 67.3] [CE 70.1] [CE 70.2] [CE 71.1] [CE 71.2] [CE 71.3] [CE 71.4] [CE 68.1] [CE 68.2] [CE 68.3] [CE 68.5] [CE 68.6] [CE 69.2] [CE 69.3] [CE 69.4] [CE 69.5] [CE 68.4] [CE 69.6] [CE 72.1] [CE 72.2] [CE 72.3] [CE 73.1] [CE 73.2] [CE 74.1] [CE 74.2] [CE 75.1] [CE 75.2] [CE 75.3] [CE 76.1] [CE 76.2] [CE 77.1] [CE 77.2] [CE 78.1] [CE 78.2] [CE 78.3] [CE 78.4] [CE 79.1] [CE 79.2] [CE 79.3] [CE 80] [CE 69.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** Los asuntos que pueden someterse a una comisión de investigación o a un orden del día se representan por números (`Nat`), porque la Constitución no los limita materialmente.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 68

### Simplificación · [CE 68.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** El reparto de escaños de la ley electoral no se modela: se comprueban sus condiciones constitucionales —representación mínima inicial, proporción a la población y total dentro de los límites del art. 68.1—, no la fórmula concreta.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 68.2] · `def RepartoCongreso.ProporcionalALaPoblacion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:305`
- **Decisión:** el reparto de los Diputados entre las circunscripciones ha de ser proporcional a la población. El texto no fija la fórmula, así que se exige solo la monotonía entre población y Diputados, no un método de reparto concreto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 68.3] · `def ProporcionalEnLaCircunscripcion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:311`
- **Decisión:** la elección en cada circunscripción ha de ser proporcional a los votos, y se exige solo la monotonía entre votos y escaños dentro de la circunscripción. La fórmula concreta la fija la ley electoral y no se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 69

### Interpretación · [CE 69.5] · `def senadoresAutonomicos`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:625`
- **Decisión:** el «millón» se cuenta por millones completos, que es la lectura aplicada siempre (una Comunidad con 6.700.000 habitantes designa siete).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 69.5] · `def RepartoProporcionalAutonomico`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:665`
- **Decisión:** se toma como condición mínima de proporcionalidad la monotonía entre el apoyo de cada grupo y los puestos que recibe, sin imponer ninguna fórmula de reparto; la que fije el Estatuto no se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 70

### Interpretación · [CE 70.2] · `def Acta.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:758`
- **Decisión:** el apartado remite los «términos» del control a la ley electoral, que aquí no se modela; se formaliza solo lo que fija la Constitución, que la validez del acta y de las credenciales no puede quedar en manos de la Cámara, sino que ha de poder resolverla un juez.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 74

### Interpretación · [CE 74.2] · `def TramiteAcuerdo.Aprobado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1207`
- **Decisión:** la «mayoría de cada una de las Cámaras» se toma como mayoría simple de cada Cámara; el texto no exige mayoría absoluta ni cualificada para el acuerdo.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 77

### Interpretación · [CE 77.2] · `def TramitacionPeticion.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1533`
- **Decisión:** el texto hace nacer la obligación de explicarse «siempre que las Cámaras lo exijan», sin decir sobre qué peticiones; se entiende que la exigencia recae sobre una petición que la Cámara haya remitido al Gobierno, porque sin remisión no hay contenido sobre el que explicarse. La remisión es además potestativa («pueden remitir»), no obligatoria.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 78

### Interpretación · [CE 78.1] · `def DiputacionPermanente.ComposicionValida`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1576`
- **Decisión:** la proporcionalidad se toma en ese sentido mínimo, sin imponer la fórmula de reparto que fijen los Reglamentos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 79

### Criterio · [CE 79.2] · `Criterios.abstencionesCuentanEnContra`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:67`
- **Bifurcación:** Art. 79.2: «la mayoría de los miembros presentes». `true` = lectura literal, más de la mitad de los presentes, de modo que las abstenciones cuentan para el total y no como favorables (lectura adoptada por defecto); `false` = lectura de la práctica parlamentaria, más votos a favor que en contra, con las abstenciones indiferentes —`Mayoria.simple`—. Solo difieren cuando hay abstenciones.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 81

### Interpretación · [CE 81.1] [CE 81.2] [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 82.6] [CE 83] [CE 84] [CE 85] [CE 86.1] [CE 86.2] [CE 86.3] [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 92.1] [CE 92.2] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** «régimen de las Comunidades Autónomas» ([CE 86.1]) comprende los artículos del Título VIII y otros preceptos autonómicos, y «la extraordinaria y urgente necesidad» es un presupuesto que la Constitución no define. Por eso el ámbito se modela con los artículos afectados más datos (`regimenAutonomico`, `institucionesBasicas`) que aporta quien aplica la norma. La lectura del «régimen de las Comunidades Autónomas» es además un criterio explícito (`Criterios.regimenAutonomicoEsElTituloVIII`), no un silencio.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 81.1] [CE 81.2] [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 82.6] [CE 83] [CE 84] [CE 85] [CE 86.1] [CE 86.2] [CE 86.3] [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 92.1] [CE 92.2] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** la «ley de bases» del art. 82.2 no recibe nombre propio de ley orgánica; se exige solo que la delegación se otorgue por ley de las Cortes, y para refundir, expresamente por ley ordinaria, como dice el texto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 81.1] [CE 81.2] [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 82.6] [CE 83] [CE 84] [CE 85] [CE 86.1] [CE 86.2] [CE 86.3] [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 92.1] [CE 92.2] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no está en la Constitución y no se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 81.1] [CE 82] · `def EsLeyEstatal`

- **Dónde:** `LeyEspanola/Nucleo/Fuentes.lean:30`
- **Decisión:** las reservas de ley se modelan como reserva de ley formal, que es la lectura literal de «mediante ley» y de «en virtud de ley». Ni el decreto-ley ni el decreto legislativo entran aquí, aunque el segundo tenga rango de ley ([CE 82]): su admisibilidad en la materia la decide la ley de delegación. El Estatuto de Autonomía, que es ley orgánica estatal ([CE 81.1]), se modela con constructor propio y tampoco se cuenta.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 81.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** Las mayorías se cuentan sobre miembros de derecho (`Núcleo/Votacion`). De la ley orgánica se modela la votación final del Congreso sobre el conjunto ([CE 81.2]); la intervención del Senado en las leyes orgánicas no añade una mayoría constitucional propia y queda fuera.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 82

### Simplificación · [CE 82.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** El art. 82.2 no tiene hueco en `Nucleo/Normas.lean`, que no conoce la ley de bases: la delegación se modela con el tipo local `VehiculoDeLaDelegacion`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 85

### Interpretación · [CE 85] · `def TituloQueCorresponde`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:453`
- **Decisión:** el texto solo dice qué nombre recibe la legislación delegada; se modela que la disposición del Gobierno que no contiene legislación delegada no es un Decreto Legislativo.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 86

### Criterio · [CE 86.1] · `Criterios.regimenAutonomicoEsElTituloVIII`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:83`
- **Bifurcación:** Art. 86.1: «régimen de las Comunidades Autónomas». `true` = los preceptos del Título VIII más lo que quien aplica la norma declare autonómico (lectura adoptada por defecto); `false` = lo autonómico se agota en los artículos del Título VIII que la disposición afecte.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 86.1] [CE 11] · `Criterios.tituloIEnteroEnElDecretoLey`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:87`
- **Bifurcación:** Art. 86.1: «los derechos, deberes y libertades de los ciudadanos regulados en el Título I». `false` = los Capítulos I y II del Título I (arts. 11 a 38), que son los que regulan derechos, deberes y libertades, sin los principios rectores del Capítulo III ni las garantías de los Capítulos IV y V (lectura adoptada por defecto); `true` = cualquier artículo del Título I.
- **Lectura por defecto:** `false`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 87

### Simplificación · [CE 87.3] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley orgánica de desarrollo ([CE 87.3], [CE 92.3]) se modela como parámetro o comprobando solo lo que fija la Constitución.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 90

### Criterio · [CE 90.2] · `Criterios.elAcuerdoExtemporaneoNoImpideLaSancion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:77`
- **Bifurcación:** Art. 90.2: el Senado actúa fuera del plazo de dos meses (veinte días si el proyecto es urgente). `true` = su acuerdo extemporáneo no impide la sanción, que es para lo que existen el plazo y su reducción (lectura adoptada por defecto); `false` = el acuerdo del Senado, aunque sea tardío, sigue el cauce del art. 90.2 y el proyecto no va al Rey sin la ratificación o el pronunciamiento que ese apartado exige.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 90.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:10`
- **Decisión:** Los plazos en meses dependen del calendario (`Núcleo/Tiempo`): aquí la conversión de dos meses a días entra como parámetro (`dosMeses`) y el plazo urgente se cuenta en días naturales, como dice el texto ([CE 90.3]).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 92

### Interpretación · [CE 92.2] · `?`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1304`
- **Decisión:** la Constitución no fija la mayoría con que el Congreso autoriza, así que se deja como dato.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 92.2] · `def ConvocatoriaReferendum.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1313`
- **Decisión:** el texto ordena la autorización «previamente» a la convocatoria, pero aquí los tres requisitos se comprueban como condiciones simultáneas, sin modelo temporal; el orden de los actos lo fija la ley orgánica del art. 92.3 y no se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 93

### Interpretación · [CE 93] [CE 94.1] [CE 94.2] [CE 95.1] [CE 95.2] [CE 96.1] [CE 96.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** el art. 93 exige ley orgánica para autorizar la celebración; no basta la autorización previa del art. 94.1, porque el art. 93 es una reserva específica de ley orgánica. Los dos cauces se modelan por separado.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 93] [CE 94.1] [CE 94.2] [CE 95.1] [CE 95.2] [CE 96.1] [CE 96.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** «competencias derivadas de la Constitución» ([CE 93]) no se enumera; se modela como el hecho de que el tratado atribuya su ejercicio, dato que aporta quien aplica la norma.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 94

### Simplificación · [CE 94.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto de la autorización se remite a los Reglamentos y no se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 94.1] [CE 11] · `Criterios.tituloIEnteroEnLaAutorizacionPrevia`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:54`
- **Bifurcación:** Art. 94.1.c: «derechos y deberes fundamentales establecidos en el Título I». `false` = los Capítulos I y II del Título I (arts. 11 a 38), que son los que establecen derechos y deberes, sin los principios rectores del Capítulo III ni las garantías de los Capítulos IV y V (lectura adoptada por defecto); `true` = cualquier artículo del Título I. El texto dice «fundamentales», lo que apunta incluso a la Sección 1.ª del Capítulo II; no se modela una tercera lectura.
- **Lectura por defecto:** `false`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 96

### Simplificación · [CE 96.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** «Válidamente celebrado» ([CE 96.1]) se modela como un dato: la Constitución no regula aquí los vicios de la celebración, que dependen del Derecho internacional.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 97

### Simplificación · [CE 97] [CE 98.1] [CE 98.2] [CE 98.3] [CE 98.4] [CE 99.1] [CE 99.2] [CE 99.3] [CE 99.4] [CE 99.5] [CE 100] [CE 101.1] [CE 101.2] [CE 102.1] [CE 102.2] [CE 102.3] [CE 103.1] [CE 103.2] [CE 103.3] [CE 104.1] [CE 104.2] [CE 105] [CE 106.1] [CE 106.2] [CE 107] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:9`
- **Decisión:** Candidatos y diputados se identifican con números.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 97] [CE 98.1] [CE 98.2] [CE 98.3] [CE 98.4] [CE 99.1] [CE 99.2] [CE 99.3] [CE 99.4] [CE 99.5] [CE 100] [CE 101.1] [CE 101.2] [CE 102.1] [CE 102.2] [CE 102.3] [CE 103.1] [CE 103.2] [CE 103.3] [CE 104.1] [CE 104.2] [CE 105] [CE 106.1] [CE 106.2] [CE 107] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:9`
- **Decisión:** Las remisiones a leyes de desarrollo se dejan como parámetro (campos `Bool` o `TipoNorma`): la Constitución fija la reserva, no el contenido.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 97] · `def Actuacion.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:94`
- **Decisión:** el «de acuerdo con» se modela como condición de validez de la actuación.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 98

### Interpretación · [CE 98.1] · `def Composicion.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:142`
- **Decisión:** los Ministros figuran en la enumeración sin condición, de modo que un Gobierno sin ningún Ministro no es el del art. 98.1.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 98.2] · `def DecisionPresidente.Admite`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:177`
- **Decisión:** «sin perjuicio» se modela como límite a la coordinación.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 98.4] · `def ReservaEstatutoMiembros`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:226`
- **Decisión:** el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva se satisface tanto con ley ordinaria como con ley orgánica, y el modelo no excluye ninguna de las dos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 99

### Simplificación · [CE 99] [CE 114.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:9`
- **Decisión:** `Candidato` es el mismo tipo que el de la investidura del art. 99 (`TituloIV.Candidato`), porque los arts. 114.1 y 114.2 remiten a ese procedimiento, y `Proceso` y `Propuesta` se toman de `TituloIV` para no duplicar el procedimiento de investidura.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 99.3] · `def Propuesta.SegundaConforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:371`
- **Decisión:** se cuenta en días, de modo que cuarenta y ocho horas son dos días.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 99.3] · `def Propuesta.Coherente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:399`
- **Decisión:** la segunda votación versa sobre «la misma propuesta», de modo que ha de recaer sobre el candidato propuesto y no sobre otro.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 99.3] · `def Propuesta.ObtuvoConfianza`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:444`
- **Decisión:** solo cuentan las votaciones del art. 99.3, de modo que una segunda votación celebrada antes de las cuarenta y ocho horas o sobre otro candidato no otorga la confianza.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 99.5] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:9`
- **Decisión:** El tiempo se cuenta en días (`Dia`); «cuarenta y ocho horas» son dos días. Los dos meses del art. 99.5 no se convierten en una constante: su cómputo en días es el parámetro `diasDeDosMeses`, porque la Constitución no fija la equivalencia.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 99.5] · `def Proceso.ProcedeDisolucion`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:644`
- **Decisión:** una investidura posterior al vencimiento no impide la disolución, porque al vencer el plazo ningún candidato había obtenido la confianza.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 101

### Interpretación · [CE 101.1] [CE 115] [CE 101.2] · `def Suceso.ProvocaCese`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:772`
- **Decisión:** la enumeración es taxativa, de modo que la disolución de las Cámaras ([CE 115]) no hace cesar al Gobierno, que continúa en funciones ([CE 101.2]), ni el cese de un miembro distinto del Presidente hace cesar al Gobierno entero.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 102

### Interpretación · [CE 102.1] · `def TribunalCompetente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:827`
- **Decisión:** la función devuelve el mismo tribunal para todos los miembros; es una comprobación de consistencia de que el precepto no distingue entre el Presidente y los demás, no una regla que decida un caso.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 102.2] · `Criterios.elIncisoAlcanzaTambienALaTraicion`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:55`
- **Bifurcación:** Art. 102.2: «por traición o por cualquier delito contra la seguridad del Estado en el ejercicio de sus funciones». `true` = el inciso «en el ejercicio de sus funciones» alcanza también a la traición (lectura adoptada); `false` = alcanza solo al delito contra la seguridad del Estado.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 102.2] · `def Acusacion.Procedente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:888`
- **Decisión:** el precepto regula solo ese supuesto y no dice cómo se plantea la acusación en los demás; el modelo no impone ahí ningún requisito y no afirma que baste la iniciativa de un diputado.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 103

### Interpretación · [CE 103.1] · `def ActoAdministrativo.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:997`
- **Decisión:** el servicio objetivo a los intereses generales y el catálogo de principios (`PrincipioAdministracion`) son mandatos de actuación sin supuesto de hecho; la regla comprobable del apartado es el sometimiento pleno, que se modela como condición de validez del acto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 103.2] · `def CreacionOrgano.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1018`
- **Decisión:** el precepto no reserva esa creación a una norma con rango de ley ni prohíbe el reglamento; lo que exige es que la norma que crea, rige o coordina el órgano se ajuste a la ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 103.3] · `def MateriaEstatutoFuncionarios.ReservadaALaLey`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1069`
- **Decisión:** el precepto dice «la ley» sin calificarla de orgánica; la reserva se satisface con ley ordinaria o con ley orgánica, y el modelo no excluye ninguna de las dos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 104

### Interpretación · [CE 104.1] · `def DependenciaFuerzasSeguridad`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1096`
- **Decisión:** su misión —proteger el libre ejercicio de los derechos y libertades y garantizar la seguridad ciudadana— es un mandato sin supuesto de hecho y no genera, por sí sola, una regla comprobable; se recoge en este docstring y la regla del apartado es la dependencia.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 105

### Interpretación · [CE 105] · `def MateriaProcedimiento.ReservadaALaLey`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1134`
- **Decisión:** el precepto no distingue entre ley ordinaria y orgánica, y `rangoDeLey` incluye también el decreto-ley; el modelo no decide si la reserva del art. 105 admite decreto-ley, porque el texto no lo dice.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 106

### Interpretación · [CE 106.1] · `def ActoAdministrativo.Controlable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1184`
- **Decisión:** el precepto atribuye el control, no fija la consecuencia —nulidad, anulabilidad—, que queda a la ley.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 106.2] · `def Lesion.Indemnizable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1227`
- **Decisión:** la ley fija «los términos» del derecho; aquí se formaliza el supuesto de hecho que determina la Constitución y no esos términos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 108

### Simplificación · [CE 108] [CE 109] [CE 110.1] [CE 110.2] [CE 111.1] [CE 111.2] [CE 112] [CE 113.2] [CE 113.3] [CE 113.1] [CE 113.4] [CE 114.1] [CE 114.2] [CE 115.1] [CE 115.2] [CE 115.3] [CE 116.2] [CE 116.3] [CE 116.4] [CE 116.5] [CE 116.6] [CE 116.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:9`
- **Decisión:** La votación se reduce a sus votos a favor, en contra y abstenciones: las mayorías se cuentan sobre los miembros de derecho (`Nucleo/Votacion.lean`).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 110

### Interpretación · [CE 110.1] · `def Reclamacion.DeUnMiembroDelGobierno`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:154`
- **Decisión:** el predicado describe el supuesto que el apartado afirma —la reclamación de un miembro del Gobierno— y no niega que las Cámaras puedan reclamar la presencia de otras personas (el art. 76 permite recabar la de los ciudadanos); el apartado no se pronuncia sobre ellas.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 110.2] · `def TieneLaFacultad`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:177`
- **Decisión:** el apartado atribuye esas facultades a los miembros del Gobierno y no dice nada de los demás sujetos, de modo que el modelo no les niega el acceso —el art. 77 y los Reglamentos regulan la presencia de otros—: `TieneLaFacultad .otro _` dice que el precepto no se lo atribuye a él, no que se lo prohíba.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 111

### Interpretación · [CE 111.1] · `def SometidoAInterpelaciones`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:214`
- **Decisión:** el predicado describe el deber que el apartado impone al Gobierno y a sus miembros y no niega que otros sujetos puedan estar sometidos a preguntas por otras vías (los Reglamentos de las Cámaras lo regulan); el apartado no se pronuncia sobre ellos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 111.1] · `def ReglamentoCamara.CumpleTiempoMinimo`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:240`
- **Decisión:** el tiempo mínimo es semanal, de modo que se mide en días de la semana; cualquier otra unidad —años, meses— no expresa un tiempo mínimo semanal y no satisface el precepto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 113

### Interpretación · [CE 113.2] · `def Mocion.BienPropuesta`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:394`
- **Decisión:** el candidato es un campo obligatorio de la estructura, de modo que una moción sin candidato no es la del art. 113.2. Los firmantes se cuentan sin repetir —un diputado firma una vez, así que las repeticiones de un mismo nombre no suman— y la décima parte se compara con los miembros de derecho del Congreso.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 113.3] · `Criterios.votacionDesdeElQuintoDia`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:61`
- **Bifurcación:** Art. 113.3: «no podrá ser votada hasta que transcurran cinco días desde su presentación». El plazo se computa por días y se excluye el de la presentación, pero cabe discutir si transcurridos los cinco días ya puede votarse ese mismo día o si hace falta que acabe. `true` = la votación cabe desde el quinto día (`presentacion + 5 ≤ dia`, lectura adoptada); `false` = solo desde el sexto.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 113.3] · `def Mocion.AdmiteAlternativaEn`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:419`
- **Decisión:** el plazo de cinco días corre desde el día de la presentación, que no se cuenta, de modo que los dos primeros días del plazo son los dos siguientes a la presentación («dentro de los dos días siguientes a la presentación», Reglamento del Congreso).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 113.4] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:9`
- **Decisión:** El «periodo de sesiones» del art. 113.4 se identifica con un número.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 115

### Interpretación · [CE 115.1] [CE 116.5] · `def Disolucion.PermitidaPorEstado`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:875`
- **Decisión:** se toma la literalidad del precepto; el modelo no decide si la disolución conjunta de las Cortes Generales queda prohibida cuando el que no puede disolverse es solo el Congreso.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 115.3] [CE 99.5] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:9`
- **Decisión:** El tiempo se cuenta en días (`Dia`). Los plazos en meses o años no se convierten en constantes: su cómputo en días es un parámetro (`diasPorAnio` en el art. 115.3, `diasDeDosMeses` en el art. 99.5).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 116

### Interpretación · [CE 116.3] · `def Excepcion.Prorrogable`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1192`
- **Decisión:** «prorrogables por otro plazo igual» admite una sola prórroga; el modelo la representa con una única estructura `ProrrogaExcepcion`, de modo que no cabe una segunda.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 117

### Interpretación · [CE 117.1] [CE 117.2] [CE 117.5] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.1 proclama que la justicia emana del pueblo y enumera los atributos de Jueces y Magistrados (independientes, inamovibles, responsables y sometidos únicamente al imperio de la ley). Se formaliza el reparto de la función («se administra ... por Jueces y Magistrados integrantes del poder judicial»); la proclamación queda fuera. La inamovilidad se desarrolla en el art. 117.2 y la independencia, en los arts. 117.5 y 127.2.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 117.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.1 menciona la responsabilidad de Jueces y Magistrados sin fijar su régimen; queda fuera.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 117.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.3 atribuye la potestad jurisdiccional a los Juzgados y Tribunales. El Juez o Magistrado la ejerce como integrante del órgano, de modo que el modelo se la atribuye también a él; la exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 117.3] · `def EjercePotestadJurisdiccional`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:111`
- **Decisión:** el Juez o Magistrado la ejerce como integrante del órgano (art. 117.1), de modo que el modelo se la atribuye también a él; la exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 117.5] · `def JurisdiccionMilitarCompetente`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:213`
- **Decisión:** de los estados del art. 116 solo el de sitio habilita la jurisdicción militar, como dice el texto, y se modela con el campo `coyuntura.estado`. El principio de unidad jurisdiccional de la primera frase figura en la lista «No formalizado» del módulo.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 122

### Interpretación · [CE 122.2] · `def EsOrganoDeGobiernoDelPoderJudicial`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:436`
- **Decisión:** se formaliza que el gobierno de los Juzgados y Tribunales corresponde al Consejo y no al Gobierno; el estatuto, el régimen de incompatibilidades de sus miembros y sus funciones (nombramientos, ascensos, inspección y régimen disciplinario) se remiten a la ley orgánica.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 122.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** «Más de quince años de ejercicio» (arts. 122.3 y 159.2) se modela como `anios > 15`: quince años justos no bastan.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 122.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 122.3 exige que los ocho vocales de las Cámaras sean «de reconocida competencia» y que los doce sean «de todas las categorías judiciales». Ninguna de las dos cosas es un dato comprobable con los que el precepto maneja: la primera no se modela, y la segunda se modela como «es Juez o Magistrado», sin reparto por categorías.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 122.3] · `def Vocal.Valido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:549`
- **Decisión:** los datos de la votación corresponden a la Cámara que propone.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 123

### Interpretación · [CE 123.1] · `def organoSuperior`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:704`
- **Decisión:** el apartado no dice a qué órgano corresponde esa excepción; el modelo la atribuye al Tribunal Constitucional, que es a quien el art. 161.1.a reserva el enjuiciamiento de las normas con rango de ley (`TituloIX`, importado).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 124

### Interpretación · [CE 124.3] [CE 86] [CE 149.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 124.3, «la ley» es una ley estatal, orgánica u ordinaria (el estatuto orgánico del Ministerio Fiscal es una ley ordinaria): ni el reglamento, ni el decreto-ley —materia del art. 86, Título III—, ni la ley autonómica, porque la Administración de Justicia es competencia exclusiva del Estado (`TituloVIII.alcance149`, art. 149.1.5.ª).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 124.3] [CE 149.1] · `def RegulaEstatutoFiscal`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:825`
- **Decisión:** «ley» es una ley estatal, orgánica u ordinaria (el estatuto vigente es una ley ordinaria). No valen el reglamento, ni el decreto-ley —materia del art. 86, Título III—, ni la ley autonómica: la organización del Ministerio Fiscal es competencia exclusiva del Estado (`TituloVIII.alcance149`, [CE 149.1.5.ª]).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 125

### Interpretación · [CE 125] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 125, la «forma» y los concretos procesos penales en que cabe el Jurado quedan a la ley (se registran como datos); se formaliza el límite de que el Jurado solo alcanza a lo penal.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 126

### Interpretación · [CE 126] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 126, las funciones de averiguación del delito y descubrimiento y aseguramiento del delincuente se oponen a «otras funciones» policiales; solo las primeras quedan bajo la dependencia de Jueces, Tribunales y Ministerio Fiscal.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 127

### Interpretación · [CE 127.2] [CE 122.1] [CE 122.2] [CE 149.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 127.2, «la ley» es la ley orgánica del poder judicial: el art. 122.1 le reserva el estatuto jurídico de los Jueces y Magistrados y el art. 122.2, el régimen de incompatibilidades de los miembros del Consejo. Tampoco vale aquí la ley autonómica: la organización judicial es competencia exclusiva del Estado (`TituloVIII.alcance149`, art. 149.1.5.ª).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 127.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** «Asegurar la total independencia» (art. 127.2) se reduce a un dato booleano: la Constitución no dice cómo se comprueba.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 127.2] [CE 149.1] · `def RegimenDeIncompatibilidades.Valido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1035`
- **Decisión:** «ley» es la ley orgánica del poder judicial, la misma a la que el art. 122.1 reserva el estatuto jurídico de los Jueces y Magistrados y el art. 122.2 el régimen de incompatibilidades de los miembros del Consejo. No vale la ley autonómica: la organización judicial es competencia exclusiva del Estado (`TituloVIII.alcance149`, [CE 149.1.5.ª]).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 128

### Interpretación · [CE 128.2] · `def DecisionEconomica.Admisible`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:132`
- **Decisión:** el «especialmente en caso de monopolio» es una orientación, no una condición; el interés general solo se exige para la intervención.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 131

### Interpretación · [CE 131.2] · `def ProyectoDePlanificacion.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:231`
- **Decisión:** «de acuerdo con» se lee como exigencia de que las previsiones autonómicas y el asesoramiento sindical hayan estado presentes al elaborar el proyecto; el Consejo del precepto se modela aparte, en `ConsejoDePlanificacion`, porque el texto lo quiere «a tal fin» y no como requisito de validez del proyecto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 132

### Interpretación · [CE 132.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 132.1 no declara que los bienes de dominio público «tengan» los principios de inalienabilidad, imprescriptibilidad e inembargabilidad: manda a la ley reguladora que se inspire en ellos y que regule la desafectación. Se modela ese mandato, no una cualidad absoluta de los bienes, y el precepto no se pronuncia sobre los bienes patrimoniales.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 132.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 132.2 remite a la ley la determinación de los bienes de dominio público estatal y enumera algunos «en todo caso»; se modela como que los enumerados lo son siempre y los demás solo si una ley los declara.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 132.3] [CE 82] [CE 129.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** «Ley» en las reservas de los arts. 132.3, 133.1 y 133.3 es ley del Estado (`EsLeyEstatal`): la que aprueban las Cortes Generales, orgánica u ordinaria, no la ley autonómica, el decreto-ley ni el reglamento. El decreto legislativo, que tiene rango de ley (art. 82), se modela aparte con `TieneRangoDeLey`, porque su admisibilidad en cada materia la decide la ley de delegación. En el art. 129.1 el texto no atribuye la ley a un legislador concreto y vale la del Estado o la de la Comunidad, según el título competencial.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 134

### Interpretación · [CE 134.3] [CE 161.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 134.3 dice «al menos tres meses antes de la expiración» y no da una cifra en días: la conversión de tres meses en días (entre 89 y 92 según el calendario) se recibe como parámetro `diasPorTresMeses`, no como constante. Lo mismo vale para los cinco meses del art. 161.2, que se formalizan en el Título IX.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 135

### Interpretación · [CE 135.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.1 sujeta a todas las Administraciones Públicas, pero el 135.2 solo pone límites numéricos al Estado, a las Comunidades Autónomas y a las Entidades Locales; la Seguridad Social queda sujeta al principio de estabilidad sin límite cifrado en el texto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 135.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.2 mide el déficit estructural en relación con el producto interior bruto; se modela como un número natural en décimas de punto del PIB, con el margen de la Unión Europea como `Option Nat` (el texto dice «en su caso») y el de la ley orgánica como dato. El apartado 2 solo rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 135.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.2 exige a las Entidades Locales «equilibrio presupuestario», concepto que la Constitución no define: se modela como un dato booleano que fija la ley de desarrollo, y no se identifica con el déficit estructural cero.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 135.2] · `def SituacionPresupuestaria.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:828`
- **Decisión:** el «equilibrio presupuestario» de las Entidades Locales no se identifica con el déficit estructural nulo —la Constitución no lo define— y se registra como dato que fija la ley de desarrollo. El margen solo es exigible si lo ha fijado una ley orgánica, como el propio apartado dispone. El apartado 2 rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 135.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.3 prohíbe enmendar los créditos de la deuda «mientras se ajusten a las condiciones de la ley de emisión»; fuera de ese supuesto el precepto no prohíbe la modificación.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 135.3] · `def Credito.AdmiteEnmienda`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:964`
- **Decisión:** fuera de ese supuesto el precepto no prohíbe la modificación.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 135.4] · `Criterios.condicionesDel1354ParaTodasLasCausas`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:78`
- **Bifurcación:** Art. 135.4: «catástrofes naturales, recesión económica o situaciones de emergencia extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación financiera ... del Estado». `true` = las dos condiciones («escapen al control del Estado» y «perjudiquen considerablemente») se exigen para las tres causas (lectura adoptada, que es la que sostiene el sentido de la excepción); `false` = se exigen solo para la emergencia extraordinaria, por la proximidad del relativo.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 137

### Simplificación · [CE 137] [CE 69.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** Las provincias no se enumeran: la Constitución no las lista. El número de provincias peninsulares es un dato externo, del régimen provincial (art. 137 y Título VIII), y entra como parámetro (`provinciasPeninsulares`), no como constante. Las islas sí se enumeran, porque el art. 69.3 las nombra una a una.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Simplificación · [CE 137] [CE 138.2] [CE 139.1] [CE 139.2] [CE 140] [CE 141.1] [CE 141.2] [CE 141.3] [CE 141.4] [CE 142] [CE 143.1] [CE 143.2] [CE 143.3] [CE 144] [CE 145.1] [CE 145.2] [CE 146] [CE 147.1] [CE 147.2] [CE 147.3] [CE 148.1] [CE 148.2] [CE 149.1] [CE 149.3] [CE 150.1] [CE 150.2] [CE 150.3] [CE 151.1] [CE 151.2] [CE 151.3] [CE 152.1] [CE 152.2] [CE 152.3] [CE 153] [CE 154] [CE 155.1] [CE 155.2] [CE 156.1] [CE 156.2] [CE 157.1] [CE 157.2] [CE 157.3] [CE 158.1] [CE 158.2] [CE 138.1] [CE 149.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** Las mayorías sobre censos y municipios se cuentan con números naturales, como en `Nucleo`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 139

### Simplificación · [CE 139.1] [CE 149.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** El art. 139.1 se modela sobre el contenido básico de los derechos, no sobre la extensión territorial del derecho: el propio texto admite diferencias territoriales (derechos forales del art. 149.1.8.ª, DA1 y DA2, competencias autonómicas).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 139.1] [CE 149.1] [CE 148] · `Criterios.igualdadSinUniformidadTerritorial`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:81`
- **Bifurcación:** Art. 139.1: «Todos los españoles tienen los mismos derechos y obligaciones en cualquier parte del territorio del Estado». `true` = igualdad en las posiciones jurídicas básicas, que admite las diferencias territoriales que la propia Constitución prevé (derechos civiles forales del art. 149.1.8.ª, derechos históricos de la DA1, competencias de los arts. 148 y 149) — lectura adoptada y sostenida por la doctrina del Tribunal Constitucional (SSTC 37/1981, 76/1983, 319/1993); `false` = uniformidad absoluta del régimen de los derechos en todo el territorio.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 141

### Interpretación · [CE 141.1] [CE 141.3] · `theorem agrupar_municipios_no_es_alterar_limites`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:357`
- **Decisión:** el art. 141.3 no dice nada del régimen de creación; se lee como una habilitación distinta de la alteración de límites del apartado 1.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 142

### Interpretación · [CE 142] · `def HaciendaLocal.NutridaFundamentalmente`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:418`
- **Decisión:** se exige superar el umbral, no alcanzarlo —«fundamentalmente» es más que una parte igual—, y los datos han de ser coherentes (los dos recursos no pueden sumar más que el total).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 143

### Simplificación · [CE 143.2] [CE 151.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** Los plazos en meses (seis meses del art. 143.2, dos meses del art. 151.2.2.º) se comparan con `DentroDeDias` recibiendo la conversión a días como parámetro: su duración depende del calendario y el texto no la fija.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 143.3] · `def PuedeReiterarse`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:647`
- **Decisión:** el plazo se cuenta en años completos desde la iniciativa fallida y queda transcurrido al cumplirse el quinto.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 145

### Interpretación · [CE 145.2] · `def Convenio.NecesitaAutorizacionDeLasCortes`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:808`
- **Decisión:** «en los demás supuestos» se lee como los no previstos en los Estatutos, de modo que también un convenio no previsto necesita autorización.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 146

### Interpretación · [CE 146] · `def AsambleaDelEstatuto.BienCompuesta`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:882`
- **Decisión:** se exige que las dos representaciones tengan algún miembro, porque la asamblea las compone y una de ellas vacía no compondría nada.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 148

### Interpretación · [CE 148.1] [CE 149.1] [CE 149.3] · `def alcanceDelEstadoSobre148`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1296`
- **Decisión:** se toma el título estatal que la letra del art. 149.1 da sobre el género de la materia; los límites territoriales o de interés general que alguna letra lleva dentro (obras de interés general, aguas que discurren por más de una Comunidad, puertos de interés general) son datos de cada caso y no se deciden aquí.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 149

### Simplificación · [CE 149.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** El art. 149.1 se modela con el alcance que cada letra da al Estado (`Alcance149`) y el reparto se hace por funciones (legislación, bases, desarrollo, ejecución). Lo que el Estatuto asuma dentro de ese alcance no se decide aquí: los campos `asumida` son datos.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 149.1] · `def alcance149`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1216`
- **Decisión:** tres letras mezclan un núcleo de competencia estatal plena con una parte de bases o de legislación básica (11.ª, sistema monetario junto a las bases de crédito, banca y seguros; 16.ª, sanidad exterior y productos farmacéuticos junto a las bases y coordinación general de la sanidad; 17.ª, régimen económico de la Seguridad Social junto a su legislación básica). Se les asigna el alcance más favorable a la Comunidad —el de bases—, que es el que el precepto permite comprobar sin decidir qué parte de la materia cae en cada mitad.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Criterio · [CE 149.3] · `Criterios.supletoriedadSinExcepciones`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:88`
- **Bifurcación:** Art. 149.3: «El derecho estatal será, en todo caso, supletorio del derecho de las Comunidades Autónomas». `true` = lectura literal, sin excepciones (adoptada, porque es lo que el texto dice); `false` = la supletoriedad solo opera en las materias en que el Estado tiene competencia, como entiende la doctrina del Tribunal Constitucional (SSTC 118/1996, 61/1997), que niega a la cláusula el carácter de título competencial.
- **Lectura por defecto:** `true`
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 159

### Interpretación · [CE 159.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 159.1 solo fija mayoría de tres quintos para las propuestas del Congreso y del Senado; para las del Gobierno y del Consejo General del Poder Judicial no fija ninguna, y así se modela.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 159.1] · `def Propuesta.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:105`
- **Decisión:** sin votación no hay mayoría que valga; por eso la propuesta de una Cámara con cero miembros no es válida, aunque los tres quintos de cero se alcancen trivialmente.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 159.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** «Más de quince años de ejercicio profesional» (art. 159.2) se modela como `anios > 15`: quince años justos no bastan.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 159.4] [CE 127.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 159.4 remite, en su segundo párrafo, a las incompatibilidades propias del poder judicial (art. 127.2). La enumeración del primer párrafo se modela como lista cerrada de actividades incompatibles; la remisión se deja anotada y no se duplica.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 161

### Interpretación · [CE 161.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** Las «demás materias» del art. 161.1.d se modelan como las que atribuya la Constitución o una ley orgánica, que son las fuentes que el propio precepto menciona.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 161.1] · `def ObjetoDelRecursoDeInconstitucionalidad`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:348`
- **Decisión:** el apartado a) fija el límite constitucional del recurso; el apartado d) permite que la Constitución o una ley orgánica atribuyan al Tribunal otras materias, y el modelo no excluye que esa atribución amplíe el objeto del recurso (la LOTC 27.2 incluye los tratados internacionales y los reglamentos parlamentarios, que no tienen rango de ley).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 161.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 161.2 da al Tribunal «un plazo no superior a cinco meses» para ratificar o levantar la suspensión; la equivalencia de esos cinco meses en días es el parámetro `diasDeCincoMeses`, porque la Constitución no la fija.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 161.2] · `def ImpugnacionDelGobierno.ResueltaEnPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:541`
- **Decisión:** el plazo se mide en días desde la impugnación y no puede superar `diasDeCincoMeses`.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 162

### Interpretación · [CE 162.1] · `def PuedeInterponerRecurso`

- **Dónde:** `LeyEspanola/Nucleo/TribunalConstitucional.lean:90`
- **Decisión:** el «en su caso» de las Asambleas se modela como el dato de que su Estatuto les atribuya la iniciativa; sin él no hay legitimación, y con él la hay (la LOTC 32.2 se la reconoce).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 164

### Interpretación · [CE 164.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 164.1 ordena publicar las sentencias «con los votos particulares, si los hubiere».
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 164.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 164.1 afirma los efectos frente a todos de las sentencias que no se limiten a la estimación subjetiva de un derecho y no dice nada de las que sí se limitan. Se adopta la lectura de que estas últimas no tienen efectos frente a todos (LOTC 55.2) y así se declara en el predicado.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 164.1] · `def TieneEfectosFrenteATodos`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:784`
- **Decisión:** el precepto afirma los efectos de esas sentencias y no dice nada de las que se limitan a la estimación subjetiva de un derecho; se adopta la lectura de que estas últimas no los tienen (LOTC 55.2) y así se declara aquí.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

### Interpretación · [CE 164.1] · `def TieneEfectosFrenteATodos`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:784`
- **Decisión:** las clases son excluyentes en el modelo, aunque en la práctica una sentencia de amparo pueda declarar además la inconstitucionalidad de una ley; el modelo toma una clase por sentencia.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 167

### Simplificación · [CE 167.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:6`
- **Decisión:** La Comisión paritaria del art. 167.1 no se modela como paso propio: su texto es otro texto que se vota, y `AprobadaOrdinaria` se evalúa sobre la votación final de cada Cámara.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Artículo 168

### Simplificación · [CE 168.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:6`
- **Decisión:** El art. 168.2 no dice qué mayoría hace falta para que las Cámaras elegidas «ratifiquen la decisión»; se deja como dato (`ratificada : Bool`).
- **Caso:** _falta_
- **Fuente:** _sin contrastar_


## Disposición DT4

### Interpretación · [CE DT4.1] · `def IniciativaNavarra.Valida`

- **Dónde:** `LeyEspanola/CE/Disposiciones.lean:332`
- **Decisión:** «por mayoría de los miembros que lo componen» se lee como mayoría de los miembros de derecho del Órgano Foral, no de los presentes.
- **Caso:** _falta_
- **Fuente:** _sin contrastar_

