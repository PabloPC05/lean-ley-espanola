# Auditoría jurídica de la formalización de la Constitución

Generado por `scripts/auditoria.py` a partir de los docstrings del código Lean. No editar a
mano: se corrige en el código y se regenera.

Cada entrada es una decisión que el texto constitucional no zanja por sí solo:

- **Criterio**: bifurcación parametrizada en una estructura `Criterios`; la formalización
  admite las dos lecturas y los teoremas dicen de cuál dependen.
- **Interpretación**: lectura fijada en el código.
- **Simplificación**: parte del precepto que se deja fuera o se modela de forma más pobre.
- **Duda**: cuestión abierta que se ha dejado anotada.
- **Laguna**: hueco procedimental del propio texto constitucional (algo que el procedimiento
  no resuelve, p. ej. qué pasa si el Senado actúa fuera de plazo en el art. 90).
- **Fricción**: términos parecidos que cubren conjuntos distintos de artículos (p. ej.
  «derechos fundamentales» en los arts. 53, 81 y 86).

Total: 383 (23 criterios, 247 interpretaciones, 98 simplificaciones, 1 dudas, 7 lagunas, 7 fricciones). Sin caso concreto: 0. Sin fuente que la respalde: 0.

Fuentes de contraste admitidas: Sinopsis de la Constitución del Congreso (https://constitucion.congreso.es/detalle-articulo?numero=N), LOTC, LO 4/1981, Reglamentos del Congreso y del Senado, demás leyes de desarrollo y jurisprudencia del Tribunal Constitucional.

## Niveles de garantía

Qué respalda cada afirmación de la formalización, de más a menos fuerte.

### (a) Probado por el kernel de Lean

Estado de `lake build`: compila. Teoremas: 962. Casos (`example`): 2839.
Cada uno lo ha comprobado el kernel de Lean; sin `sorry`, `axiom` propios ni
`native_decide` (lo vigila el nivel b), su corrección depende solo del kernel y de que
las definiciones digan lo que dice el texto, que es lo que vigila el nivel c.

<details><summary>Por módulo</summary>

| Módulo | Teoremas | Casos |
|---|---|---|
| `LeyEspanola/CE/Disposiciones.lean` | 42 | 83 |
| `LeyEspanola/CE/Estructura.lean` | 0 | 0 |
| `LeyEspanola/CE/Flujos.lean` | 18 | 43 |
| `LeyEspanola/CE/Integracion.lean` | 24 | 11 |
| `LeyEspanola/CE/Remisiones.lean` | 6 | 0 |
| `LeyEspanola/CE/TituloI/Capitulo1.lean` | 16 | 41 |
| `LeyEspanola/CE/TituloI/Capitulo2.lean` | 114 | 250 |
| `LeyEspanola/CE/TituloI/Capitulo3.lean` | 13 | 24 |
| `LeyEspanola/CE/TituloI/Capitulo4.lean` | 21 | 33 |
| `LeyEspanola/CE/TituloI/Capitulo5.lean` | 21 | 24 |
| `LeyEspanola/CE/TituloII.lean` | 72 | 139 |
| `LeyEspanola/CE/TituloIII/Camaras.lean` | 102 | 173 |
| `LeyEspanola/CE/TituloIII/Leyes.lean` | 55 | 105 |
| `LeyEspanola/CE/TituloIII/Tratados.lean` | 18 | 30 |
| `LeyEspanola/CE/TituloIV.lean` | 33 | 120 |
| `LeyEspanola/CE/TituloIX.lean` | 55 | 109 |
| `LeyEspanola/CE/TituloPreliminar.lean` | 31 | 57 |
| `LeyEspanola/CE/TituloV.lean` | 43 | 104 |
| `LeyEspanola/CE/TituloVI.lean` | 57 | 110 |
| `LeyEspanola/CE/TituloVII.lean` | 62 | 143 |
| `LeyEspanola/CE/TituloVIII.lean` | 99 | 214 |
| `LeyEspanola/CE/TituloX.lean` | 12 | 14 |
| `LeyEspanola/Nucleo/Calendario.lean` | 2 | 5 |
| `LeyEspanola/Nucleo/Derechos.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Excepcion.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Fuentes.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Listas.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Normas.lean` | 1 | 4 |
| `LeyEspanola/Nucleo/Organos.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Personas.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Quorum.lean` | 2 | 4 |
| `LeyEspanola/Nucleo/Sufragio.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/Tiempo.lean` | 0 | 0 |
| `LeyEspanola/Nucleo/TribunalConstitucional.lean` | 0 | 2 |
| `LeyEspanola/Nucleo/Votacion.lean` | 6 | 13 |
| `LeyEspanola/Pruebas/AdversarialesA.lean` | 18 | 677 |
| `LeyEspanola/Pruebas/AdversarialesB.lean` | 19 | 307 |

</details>

### (b) Comprobación mecánica (scripts)

- **Cobertura de citas** (`scripts/norma.py cobertura`): Apartados citados: 425/425 (100 %), de ellos marcados «no formalizado»: 40
- **Atajos prohibidos** (`sorry`, `axiom`, `native_decide`…): ninguno
- **Huellas del texto** (`scripts/norma.py desfase`, manifiesto en `fuentes/manifiesto/`): Sin desfase: los 425 apartados coinciden con el manifiesto
- **Remisiones sin tipar** (`-- ENLACE`): 12

### (c) Revisión interpretativa (lectura humana o de modelo, contrastada con fuentes)

- Decisiones interpretativas en el código: 383; con fuente verificable: 366; sin ella: 17.
- Contraste con Sinopsis del Congreso y leyes de desarrollo (`fuentes/contraste/`): confirmada 103, opinable 24, zanjada por ley 24, sin fuente 17, contradicha 8.
- Revisión independiente de fidelidad (`revision/`): 5 informes; sus hallazgos se corrigieron y el estado de cada uno consta en los commits de corrección.

## Lagunas procedimentales detectadas al formalizar

- [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] — el [CE 91] manda al Rey sancionar «en el plazo de quince días» las leyes aprobadas por las Cortes, pero no dice qué ocurre si el plazo pasa sin sanción ni si esos quince días son naturales o hábiles. El modelo solo comprueba `Sancion.dias ≤ 15` y no puede decir que la ley deje de serlo, porque el texto no lo dice. Caso: el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70. (`LeyEspanola/CE/Flujos.lean:18`)
- [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] — el [CE 116.5] prohíbe disolver el Congreso mientras esté declarado un estado del art. 116, pero no dice qué pasa si la disolución ya está decretada —y las elecciones convocadas— cuando el estado se declara. El modelo evalúa `Disolucion.PermitidaPorEstado` en el momento del decreto y no tiene un segundo control sobre un decreto anterior. Caso: el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70. (`LeyEspanola/CE/Flujos.lean:18`)
- [CE 90.2] — [CE 90.2] El precepto fija el plazo del Senado y los efectos del veto y de las enmiendas, pero no dice qué ocurre si el Senado se pronuncia una vez vencido: ni la caducidad del acuerdo extemporáneo ni la reapertura del plazo del Congreso tienen regla en el texto, que solo describe lo que el Senado «puede» hacer «en el plazo de dos meses». El modelo no lo decide: recibe como parámetro si el acuerdo tardío impide la sanción, y el valor que rige hoy lo pone el Reglamento del Senado, no la Constitución. Caso: el Senado veta el día 62 de un plazo que vencía el 61: con `true` hay que levantar el veto y el proyecto no va al Rey; con `false` el texto se entendía definitivamente aprobado el día 61 y el veto llega tarde. (`LeyEspanola/CE/Integracion.lean:387`)
- [CE 99.5] — [CE 99.5] El precepto manda disolver cuando «transcurrido el plazo de dos meses ... ningún candidato hubiere obtenido la confianza», pero no dice qué pasa con la investidura que llega después: ni si vale, ni si deja sin efecto la disolución ya acordada. El modelo tiene que recibir la regla, porque el texto no la da. Caso: primera votación el día 0, plazo de dos meses vencido el día 59 y confianza obtenida el día 61: con `true` hay Presidente y no procede disolver; con `false` no lo hay al vencer el plazo y el art. 99.5 manda disolver. (`LeyEspanola/CE/Integracion.lean:499`)
- [CE 116.2] — [CE 116.2] El precepto fija un plazo máximo de quince días a la declaración del estado de alarma y exige autorización del Congreso para prorrogar «dicho plazo», pero no fija plazo máximo a la prórroga, y la ley orgánica que lo desarrolla tampoco: deja al Congreso «el alcance y las condiciones vigentes durante la prórroga», sin cifra. El modelo no inventa un tope y recibe los días de la prórroga como parámetro. Caso: una alarma declarada por quince días y prorrogada noventa más dura ciento cinco días y no incumple ninguna cifra del art. 116.2, porque el texto no da ninguna para la prórroga. (`LeyEspanola/CE/Integracion.lean:476`)
- [CE 155.1] — [CE 155.1] El precepto exige «previo requerimiento al Presidente de la Comunidad Autónoma y, en el caso de no ser atendido», la aprobación del Senado por mayoría absoluta, pero no fija plazo al requerimiento ni exige esperar un tiempo a la respuesta: nada impide, según el texto, adoptar las medidas el mismo día del requerimiento. El modelo recibe el plazo como parámetro, porque la Constitución no lo da, y lo lee como el plazo que tiene la Comunidad para atender: habilitado el supuesto, la coacción procede una vez transcurrido, no antes. Caso: con plazo cero, el Gobierno requiere el día 100, adopta las medidas ese mismo día y la coacción es habilitada; con un plazo de tres días, las medidas del día 102 no proceden y las del 104, sí. (`LeyEspanola/CE/Integracion.lean:448`)
- [CE 168.1] [CE 167.1] — [CE 168.1] [CE 167.1] El art. 168.1 protege el Título preliminar, la Sección 1.ª del Capítulo segundo y el Título II, y no el Título X: reformar el propio art. 168 para sacar de la lista una de esas partes va, según el texto, por el art. 167, y el art. 168 no dice nada de sí mismo. La Constitución no cierra esa «doble reforma»: el modelo no tiene texto reformado, porque `TituloX.procedimiento` se evalúa siempre sobre la Constitución vigente, de modo que el hueco se muestra pasando como parámetro la protección que quedaría tras la primera reforma. Caso: reformado el art. 168 para desproteger el Título II, la reforma de la Corona (art. 57) se aprueba por tres quintos y sin referéndum obligatorio, y en dos pasos se elude la protección que el art. 168.1 quería para el Título II. (`LeyEspanola/CE/Integracion.lean:422`)

## Fricciones de alcance entre preceptos

- [CE 6] [CE 7] — el art. 7 impone democracia interna a las asociaciones empresariales, pero el Tribunal Constitucional sitúa su derecho en el art. 22 (SSTC 4/1983, 52/1992 y 75/1992) y no en la libertad sindical del art. 28.1; los sindicatos tienen en el 28.1 un derecho fundamental con amparo que el art. 7 no da, porque está en el Título preliminar. Caso: un sindicato impugna en amparo una intromisión en su libertad sindical (arts. 28.1 y 53.2); una asociación empresarial con la misma intromisión no tiene amparo por el art. 7 y acude al 22. (`LeyEspanola/CE/TituloPreliminar.lean:533`)
- [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 55.1] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.7] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 32.2] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 35.2] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.8] [CE 27.9] [CE 30.3] [CE 118] [CE 77.1] — el [CE 29.1] reconoce el derecho de petición ante los poderes públicos y el [CE 77.1] regula las peticiones que se dirigen a las Cámaras, que este módulo no formaliza porque viven en `LeyEspanola/CE/TituloIII/Camaras.lean`. Son dos preceptos con el mismo nombre y distinto régimen: la petición del art. 29 la ejerce toda persona natural o jurídica ante cualquier autoridad, mientras que la del art. 77 la recibe el Congreso o el Senado por escrito y puede ser remitida al Gobierno. Una petición colectiva de los ciudadanos a las Cortes cumple las dos cosas a la vez, de modo que el modelo no puede decidirla solo con `Peticion`. Caso: la cuantía de una pensión mínima no es una regla constitucional comprobable; la fija cada ley, y el modelo solo comprueba que la fije una ley. / un plazo de prisión provisional de dos años o de cuatro: la Constitución solo exige que lo fije una ley (art. 17.4), y lo mismo la regulación de los servicios esenciales en la huelga (art. 28.2) y los términos del asilo (art. 13.4). / un procedimiento en el que no se notifica a una parte frente a otro en el que se notifica bien: el primero cae en indefensión y el segundo no. / el art. 18.1 reconoce el derecho al honor, pero sin una regla sobre qué es una intromisión no hay dato finito que lo decida. / un euro de indemnización por una finca de gran valor no se detecta como incumplimiento del art. 33.3, aunque un jurista lo tendría por contrario al precepto. / un extranjero en situación irregular puede convocar una manifestación, pero no votar en unas generales. / una norma que trata peor a un residente extranjero en un derecho que la ley le reconoce vulnera el art. 14 aunque no sea español. / la composición equilibrada por sexos de las listas electorales (40 %) se apoya en el sexo y no es contraria al art. 14: es una medida justificada y proporcionada a un fin legítimo. / una orden ministerial prohíbe cierto culto en la vía pública por orden público sin que ninguna ley lo prevea: el modelo no la admite, porque la limitación no está en una ley. / una publicación que incita al odio contra un colectivo no lesiona el honor de un individuo ni la intimidad ni la protección de la infancia, pero está limitada por el interés general; con la lista cerrada anterior quedaba amparada. / una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con la lectura adoptada (la falta de comunicación no es presupuesto de la prohibición) puede prohibirse; con la alternativa (`true`), no. / un abogado citado como testigo sobre los secretos de su cliente: la Constitución solo manda que haya una ley que regule la excepción y el contenido lo da esa ley (LECrim, art. 416.2, que limita la dispensa al abogado del procesado y a lo que le confió como defensor). / una multa administrativa de tráfico impagada que la Administración convierte en cinco días de arresto: prohibida con la lectura adoptada; con la otra solo se prohíbe el arresto impuesto directamente. / un expediente administrativo sancionador que no observe la presunción de inocencia no reúne las garantías del apartado; un pleito civil que no la observe no las incumple por eso, porque no es garantía de ese proceso. Con la lectura anterior, ambas cosas salían iguales. / un tribunal de honor militar que separa a un oficial: el texto constitucional literal no lo prohíbe, pero la LO 5/2005 sí. / dos hombres se casan: el modelo no lo rechaza por el art. 32. / dos personas que conviven sin casarse no ejercen el derecho del art. 32.1 y la ley puede negarles los efectos del matrimonio —la pensión de viudedad, por ejemplo— sin discriminación. / un reglamento que, sin ley, limita el uso de una finca por «función social» no vale; si la ley fija el marco y el reglamento lo completa, sí. / una expropiación urgente que ocupa el bien y abona después el precio no incumple el art. 33.3 por ese solo orden; una privación sin indemnización, aunque se pagara antes, sí. / un servicio civil de nueve meses que se ofrece a quien objeta al servicio militar es la prestación social sustitutoria del art. 30.2 y su régimen es el de la objeción de conciencia; un servicio civil voluntario de cooperación al desarrollo solo se ampararía en el art. 30.3. / una petición colectiva por escrito dirigida al Congreso: `Peticion.conforme` la da por buena para el art. 29.1 y, sin embargo, su tramitación —admisión, remisión al Gobierno y explicación— es la del art. 77, formalizada en otro módulo. (`LeyEspanola/CE/TituloI/Capitulo2.lean:10`)
- [CE 53.2] [CE 86.1] — [CE 53.2] [CE 86.1] Lo que el art. 86.1 llama derechos del Título I es más amplio que lo que el art. 53.2 declara amparable: los principios rectores del Capítulo tercero están en el Título I y no tienen amparo. El art. 43.1 (protección de la salud) está dentro del límite del decreto-ley y fuera del recurso de amparo, así que la norma que lo regula puede impugnarse por la vía del art. 161.1.a pero la lesión del derecho no da amparo. Caso: una ley que reduce la protección de la salud del art. 43.1: no hay amparo contra ella, y el decreto-ley que la sustituya está vedado por el art. 86.1 con la lectura por defecto del Título III. (`LeyEspanola/CE/Integracion.lean:114`)
- [CE 53.2] [CE 81.1] [CE 168.1] — [CE 53.2] [CE 81.1] [CE 168.1] El art. 14 está en el amparo del art. 53.2 —el precepto lo nombra expresamente, fuera de la Sección 1.ª— y no está ni en la reserva de ley orgánica del art. 81.1 ni entre las partes protegidas por el procedimiento agravado del art. 168.1: tres listas que se leen a menudo como la misma y que el texto separa. Caso: reformar el art. 14 va por el procedimiento ordinario del art. 167 y sin referéndum obligatorio, mientras que la lesión del derecho a la igualdad sí tiene amparo ante el Tribunal Constitucional. (`LeyEspanola/CE/Integracion.lean:128`)
- [CE 81.1] [CE 86.1] — [CE 81.1] [CE 86.1] «Derechos fundamentales y libertades públicas» y «derechos, deberes y libertades de los ciudadanos regulados en el Título I» no cubren los mismos artículos: el primero se queda en la Sección 1.ª (arts. 15 a 29) y el segundo alcanza el Título I entero. El art. 35 (derecho al trabajo) está dentro del límite del decreto-ley y fuera de la reserva de ley orgánica, de modo que una disposición del Gobierno que lo regule está vedada por el art. 86.1 y, a la vez, no invade el art. 81.1. Caso: un real decreto-ley sobre el derecho al trabajo del art. 35: vedado por el 86.1 y no reservado a ley orgánica por el 81.1. (`LeyEspanola/CE/Integracion.lean:99`)
- [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] — el [CE 90.2] levanta el veto del Senado por mayoría simple transcurridos dos meses, cualquiera que sea la clase de ley, mientras que el [CE 81.2] exige la mayoría absoluta del Congreso en una votación final sobre el conjunto del proyecto de ley orgánica y el Reglamento del Congreso (art. 132.1.ª) no deja bajar de ella para levantar el veto de una ley orgánica. Son dos preceptos que fijan mayorías distintas para el mismo paso: `IntervencionSenado.Supera` aplicado solo a una ley orgánica daría por superado el Senado con la mayoría simple que el art. 81.2 no consiente. Caso: el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70. (`LeyEspanola/CE/Flujos.lean:18`)
- [CE 148.1] [CE 149.1] [CE 149.3] — el art. 148.1.17.ª agrupa el fomento de la cultura, el de la investigación y la enseñanza de la lengua propia, mientras que el art. 149.1.15.ª reserva al Estado el «fomento y coordinación general de la investigación científica y técnica». Con una sola entrada para las tres, el modelo no da título estatal sobre la 17.ª y la declara exclusiva de la Comunidad; la coordinación estatal se modela aparte, en `Materia149.investigacionCientifica`. Caso: una autovía cuyo itinerario va entero por Galicia (art. 148.1.5.ª) no tiene prevalencia estatal: sin el dato, el Estado no tiene título sobre ella y es de la exclusiva competencia de la Comunidad; una carretera que pasa por Galicia y Asturias sí lo tiene (art. 149.1.21.ª). / una Comunidad cuyo Estatuto solo asume el art. 148.1.9.ª ejecuta la ley estatal y no puede dictar una ley propia de desarrollo; con `basesEstatalesDesarrolloYEjecucionAutonomicos` el modelo le daba `desarrollo = .comunidad`. / una ley autonómica de fomento de la investigación y otra de fomento del turismo dan el mismo resultado, aunque en la primera el Estado conserva la coordinación general. (`LeyEspanola/CE/TituloVIII.lean:1634`)

## Remisiones a normas externas

198 remisiones (registro revisado en `fuentes/remisiones/CE.tsv`, tipado en `LeyEspanola/CE/Remisiones.lean`, con el mapa por tipo fijado por teoremas): ley 107, leyOrganica 34, estatutoAutonomia 17, reglamentoCamaras 15, normaConcreta 10, tratado 7, leyPresupuestos 3, leyDeBases 2, reglamentoEjecutivo 1, leyMarco 1, leyArmonizacion 1.

| Norma vigente que las desarrolla | Apartados |
|---|---|
| Ley Orgánica 6/1985, de 1 de julio, del Poder Judicial (BOE-A-1985-12666) | [CE 117.2] [CE 117.3] [CE 117.4] [CE 121] [CE 122.1] [CE 122.2] [CE 122.3] [CE 123.2] [CE 126] [CE 127.1] [CE 127.2] [CE 152.1] [CE DA4] |
| Ley Orgánica 5/1985, de 19 de junio, del Régimen Electoral General (BOE-A-1985-11672) | [CE 13.2] [CE 68.1] [CE 68.2] [CE 68.5] [CE 69.2] [CE 70.1] [CE 70.2] [CE 140] |
| Resolución de 24 de febrero de 1982 por la que se ordena la publicación en el «Boletín Oficial del Estado» del nuevo Reglamento del Congreso de los Diputados (BOE-A-1982-5196) | [CE 72.1] [CE 79.1] [CE 79.2] [CE 80] [CE 86.2] [CE 87.1] [CE 89.1] [CE 111.1] |
| Texto refundido del Reglamento del Senado aprobado por la Mesa del Senado, oída la Junta de Portavoces, en su reunión del día 3 de mayo de 1994 (BOE-A-1994-10830) | [CE 72.1] [CE 79.1] [CE 79.2] [CE 80] [CE 87.1] [CE 89.1] |
| Ley Orgánica 2/1979, de 3 de octubre, del Tribunal Constitucional (BOE-A-1979-23709) | [CE 161.1] [CE 162.2] [CE 163] [CE 165] |
| Ley 50/1997, de 27 de noviembre, del Gobierno (BOE-A-1997-25336) | [CE 97] [CE 98.1] [CE 98.4] |
| Ley Orgánica 5/2005, de 17 de noviembre, de la Defensa Nacional (BOE-A-2005-18933) | [CE 8.2] |
| Ley Orgánica 3/1981, de 6 de abril, del Defensor del Pueblo (BOE-A-1981-10325) | [CE 54] |
| Ley Orgánica 4/1981, de 1 de junio, de los estados de alarma, excepción y sitio (BOE-A-1981-12774) | [CE 116.1] |
| Ley 50/1981, de 30 de diciembre, por la que se regula el Estatuto Orgánico del Ministerio Fiscal (BOE-A-1982-837) | [CE 124.3] |
| Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades Autónomas (BOE-A-1980-21166) | [CE 157.3] |

## Decisiones por artículo


### Artículo 1

#### Interpretación · [CE 1.2] [CE 1.3] [CE 2] [CE 3.1] [CE 3.2] [CE 4.1] [CE 4.2] [CE 5] [CE 6] [CE 7] [CE 8.1] [CE 8.2] [CE 9.1] [CE 9.3] [CE 1.1] [CE 3.3] [CE 9.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** art. 9.3. «Las disposiciones sancionadoras no favorables o restrictivas de derechos individuales» admite leerse como una sola clase (sancionadoras [no favorables o restrictivas]) o como dos (sancionadoras no favorables, de un lado, y restrictivas de derechos individuales, de otro). El modelo toma la segunda lectura: una disposición restrictiva está prohibida aunque no sea sancionadora. «Derechos individuales» se acota a los derechos fundamentales y libertades públicas de la Sección 1.ª del Capítulo II del Título I, y no a cualquier derecho del Título.
- **Caso:** un Parlamento autonómico aprueba una resolución que declara a su pueblo sujeto político y jurídico soberano; la resolución no es conforme con los arts. 1.2 y 2. / un alcalde dicta una orden sin ninguna norma que lo habilite y un vecino hace algo que ninguna norma le autoriza expresamente pero tampoco prohíbe: el acto del alcalde no es conforme y el del vecino sí. / una orden ministerial que contradice una ley y se publica sin plazo: la jerarquía normativa y la publicidad dicen cuál prevalece y desde cuándo obliga, pero no hay dato finito que comprobar mientras no se defina qué es contradecir una ley. / un Estatuto declara cooficial una lengua propia y otro no declara ninguna: la misma lengua es oficial en una Comunidad y no en la otra. / un extranjero detenido que no sabe castellano no incumple el art. 3.1 —no es español— y tiene derecho a intérprete en sus declaraciones; el modelo no puede distinguirlo, porque el deber se predica de la lengua. / una asociación de vecinos con presidente vitalicio y sin asamblea no incumple el art. 6 por ese motivo, mientras que un sindicato con la misma estructura incumple el art. 7. / un partido que elige a su dirección sin convocar a los afiliados ni permitirles votar incumple el art. 6 frente a ellos; el modelo solo puede decir que su estructura no es democrática. / una asociación que no presenta candidatos ni concurre a formar voluntad popular no es un partido del art. 6, pero el modelo no puede clasificarla: recibe el tipo ya decidido. / una norma sancionadora retroactiva más gravosa queda prohibida, mientras que de la publicidad de las normas no hay dato que decida si una publicación fue suficiente. / una ley de 2026 que, aplicándose a manifestaciones ya celebradas en 2025, las declara retroactivamente sujetas a una nueva restricción del derecho de reunión (art. 21, Sección 1.ª) no es sancionadora y está prohibida; una ley de 2026 que sube un tributo (art. 31) con efectos de 2025 no es sancionadora ni restringe derechos de esa Sección, y el legislador puede darle retroactividad.
- **Fuente:** Sinopsis del art. 2 (https://constitucion.congreso.es/detalle-articulo?numero=2), que cita la STC 4/1981, FJ 3 («autonomía no es soberanía -y aún este poder tiene sus límites-» y «en ningún caso el principio de autonomía puede oponerse al de unidad») y la STC 114/2017 (nulidad de la ley del «referéndum de autodeterminación»); Sinopsis del art. 1 (https://constitucion.congreso.es/detalle-articulo?numero=1), que cita la STC 42/2014, FJ 3 (nulidad de la atribución del carácter de sujeto político y jurídico soberano al «pueblo de» una Comunidad Autónoma). * Del [CE 9.1] se registra la sujeción de ciudadanos y poderes públicos, pero sin un predicado que la enumere —sería trivial—: lo que tiene consecuencia jurídica es el principio de legalidad del [CE 9.3], que se modela en `ActoConforme`. / Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita la STC 101/1983 (deber general negativo del ciudadano y positivo del poder público) y la STC 16/1982. * Las garantías del [CE 9.3] que no tienen regla propia (jerarquía normativa, publicidad, seguridad jurídica, responsabilidad e interdicción de la arbitrariedad) se registran en `garantias` como la enumeración del precepto, sin predicado que las compruebe. / Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita la STC 27/1981 para la seguridad jurídica y la STC 108/1986 para la legalidad, y trata las demás como principios de contenido abierto. * Las lenguas, las Comunidades Autónomas y las ciudades se identifican por su nombre; la Constitución no las enumera. Lo que cada Estatuto declara oficial queda como dato (`Estatutos.oficiales`), porque el art. 3.2 remite a los Estatutos. / Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3), que remite la cooficialidad a la previsión estatutaria y cita las SSTC 82/1986 y 31/2010. * El deber de conocer el castellano se formaliza como propiedad de la lengua, no del sujeto, y como deber no sancionable: la doctrina constitucional lo trata como presunción de conocimiento que cede cuando se acredita ignorancia, y solo el castellano tiene deber constitucional (la STC 31/2010 no descartó que un Estatuto lo imponga para su lengua cooficial; el modelo no lo recoge). / Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3): «sólo del castellano se establece constitucionalmente un deber individualizado de conocimiento, y con él la presunción de que todos los españoles lo conocen» (SSTC 82/86 y 84/86) y «el deber de conocer el castellano [...] no tiene la misma naturaleza que otros deberes jurídicos, a cuyo incumplimiento personal se impone una sanción». * Los partidos, sindicatos y asociaciones empresariales del art. 6 y del art. 7 comparten estructura de datos: sus dos apartados de régimen (libertad condicionada y democracia interna) están redactados en los mismos términos. El tipo de asociación interviene para dejar fuera del deber de democracia interna a la asociación común del art. 22, que no es ninguno de los tres. Esa exclusión no alcanza a los colegios profesionales (art. 36) ni a las organizaciones profesionales (art. 52), que tienen su exigencia de democracia interna en su propio precepto. / Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22), que atribuye la democracia interna solo a los arts. 6, 7, 36 y 52, y Sinopsis del art. 7 (https://constitucion.congreso.es/detalle-articulo?numero=7), que describe el art. 7 como paralelo al 6. * El mandato de democracia interna es también un derecho de los afiliados: «no sólo encierra una carga impuesta a los partidos, sino que al mismo tiempo se traduce en un derecho o un conjunto de derechos subjetivos y de facultades atribuidos a los afiliados» (participar, votar, ser informado, impugnar los acuerdos). El modelo solo registra si la estructura es democrática, no los derechos del afiliado frente a su organización. / Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que transcribe la STC 56/1995, FJ 3; LO 6/2002 (BOE-A-2002-12756), arts. 7.2 a 7.5, 8.2 y 10.2.b; LOLS (BOE-A-1985-16660), art. 4.2.c. * De la primera frase del art. 6 (los partidos «expresan el pluralismo político, concurren a la formación y manifestación de la voluntad popular y son instrumento fundamental para la participación política») no se formaliza ninguna regla: describe la función del partido y no fija órgano, procedimiento ni consecuencia comprobable. El tipo `.partidoPolitico` se toma como dato. / Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que cita la STC 48/2003, FJ 5 («No ejercen, pues, funciones públicas», sino que proveen al ejercicio de tales funciones por los órganos estatales). * El art. 9.3 se formaliza en su parte comprobable: la irretroactividad cualificada y la exigencia de habilitación normativa. / Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que destaca la irretroactividad de lo no favorable y la legalidad como las reglas con contenido propio. / Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), «Contenido del precepto», apartado 3, que acota las disposiciones restrictivas al ámbito de los derechos fundamentales y libertades públicas de la Sección 1.ª; la Sinopsis cita la STC 8/1981 para la retroactividad de la ley penal favorable y solo menciona la STC 27/1981 para la seguridad jurídica.


### Artículo 2

#### Simplificación · [CE 2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Del [CE 2] queda fuera la «indisoluble unidad de la Nación española» como proclamación: no fija conducta, órgano ni procedimiento. Su consecuencia comprobable —que la autonomía no comprende la soberanía— sí se modela, y como doctrina asentada del Tribunal Constitucional se modela tal cual, sin dejarla a elección: la comprueba el predicado `AutonomiaConforme`.
- **Caso:** un Parlamento autonómico aprueba una resolución que declara a su pueblo sujeto político y jurídico soberano; la resolución no es conforme con los arts. 1.2 y 2.
- **Fuente:** Sinopsis del art. 2 (https://constitucion.congreso.es/detalle-articulo?numero=2), que cita la STC 4/1981, FJ 3 («autonomía no es soberanía -y aún este poder tiene sus límites-» y «en ningún caso el principio de autonomía puede oponerse al de unidad») y la STC 114/2017 (nulidad de la ley del «referéndum de autodeterminación»); Sinopsis del art. 1 (https://constitucion.congreso.es/detalle-articulo?numero=1), que cita la STC 42/2014, FJ 3 (nulidad de la atribución del carácter de sujeto político y jurídico soberano al «pueblo de» una Comunidad Autónoma).


### Artículo 3

#### Simplificación · [CE 3.1] [CE 3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** El deber de conocer el castellano se formaliza como propiedad de la lengua, no del sujeto, y como deber no sancionable: la doctrina constitucional lo trata como presunción de conocimiento que cede cuando se acredita ignorancia, y solo el castellano tiene deber constitucional (la STC 31/2010 no descartó que un Estatuto lo imponga para su lengua cooficial; el modelo no lo recoge).
- **Caso:** un extranjero detenido que no sabe castellano no incumple el art. 3.1 —no es español— y tiene derecho a intérprete en sus declaraciones; el modelo no puede distinguirlo, porque el deber se predica de la lengua.
- **Fuente:** Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3): «sólo del castellano se establece constitucionalmente un deber individualizado de conocimiento, y con él la presunción de que todos los españoles lo conocen» (SSTC 82/86 y 84/86) y «el deber de conocer el castellano [...] no tiene la misma naturaleza que otros deberes jurídicos, a cuyo incumplimiento personal se impone una sanción».

#### Simplificación · [CE 3.2] [CE 3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Las lenguas, las Comunidades Autónomas y las ciudades se identifican por su nombre; la Constitución no las enumera. Lo que cada Estatuto declara oficial queda como dato (`Estatutos.oficiales`), porque el art. 3.2 remite a los Estatutos.
- **Caso:** un Estatuto declara cooficial una lengua propia y otro no declara ninguna: la misma lengua es oficial en una Comunidad y no en la otra.
- **Fuente:** Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3), que remite la cooficialidad a la previsión estatutaria y cita las SSTC 82/1986 y 31/2010.

#### Interpretación · [CE 3.2] · `def HayDerechoAUsarEn`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:357`
- **Decisión:** se identifica «ser oficial en» con «poder usarse con plena validez en», que es lo que la doctrina constitucional extrae del art. 3.2; no se modela el uso de una lengua que el Estatuto no declara oficial.
- **Caso:** un escrito en catalán presentado ante la Administración General del Estado en Cataluña es válido; el mismo escrito en una Comunidad cuyo Estatuto no declara oficial el catalán no lo es.
- **Fuente:** Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3), que cita las SSTC 82/1986 y 123/1988: «la cooficialidad de las demás lenguas españolas lo es con respecto a todos los poderes públicos radicados en el territorio autonómico, sin exclusión de los órganos dependientes de la Administración Central» y «el uso de los particulares de cualquier lengua oficial tiene efectivamente plena validez jurídica en las relaciones que mantengan con cualquier poder público radicado en dicho territorio».


### Artículo 6

#### Simplificación · [CE 6] [CE 7] [CE 22] [CE 36] [CE 52] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Los partidos, sindicatos y asociaciones empresariales del art. 6 y del art. 7 comparten estructura de datos: sus dos apartados de régimen (libertad condicionada y democracia interna) están redactados en los mismos términos. El tipo de asociación interviene para dejar fuera del deber de democracia interna a la asociación común del art. 22, que no es ninguno de los tres. Esa exclusión no alcanza a los colegios profesionales (art. 36) ni a las organizaciones profesionales (art. 52), que tienen su exigencia de democracia interna en su propio precepto.
- **Caso:** una asociación de vecinos con presidente vitalicio y sin asamblea no incumple el art. 6 por ese motivo, mientras que un sindicato con la misma estructura incumple el art. 7.
- **Fuente:** Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22), que atribuye la democracia interna solo a los arts. 6, 7, 36 y 52, y Sinopsis del art. 7 (https://constitucion.congreso.es/detalle-articulo?numero=7), que describe el art. 7 como paralelo al 6.

#### Simplificación · [CE 6] [CE 7.2] [CE 4.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** El mandato de democracia interna es también un derecho de los afiliados: «no sólo encierra una carga impuesta a los partidos, sino que al mismo tiempo se traduce en un derecho o un conjunto de derechos subjetivos y de facultades atribuidos a los afiliados» (participar, votar, ser informado, impugnar los acuerdos). El modelo solo registra si la estructura es democrática, no los derechos del afiliado frente a su organización.
- **Caso:** un partido que elige a su dirección sin convocar a los afiliados ni permitirles votar incumple el art. 6 frente a ellos; el modelo solo puede decir que su estructura no es democrática.
- **Fuente:** Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que transcribe la STC 56/1995, FJ 3; LO 6/2002 (BOE-A-2002-12756), arts. 7.2 a 7.5, 8.2 y 10.2.b; LOLS (BOE-A-1985-16660), art. 4.2.c.

#### Simplificación · [CE 6] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** De la primera frase del art. 6 (los partidos «expresan el pluralismo político, concurren a la formación y manifestación de la voluntad popular y son instrumento fundamental para la participación política») no se formaliza ninguna regla: describe la función del partido y no fija órgano, procedimiento ni consecuencia comprobable. El tipo `.partidoPolitico` se toma como dato.
- **Caso:** una asociación que no presenta candidatos ni concurre a formar voluntad popular no es un partido del art. 6, pero el modelo no puede clasificarla: recibe el tipo ya decidido.
- **Fuente:** Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que cita la STC 48/2003, FJ 5 («No ejercen, pues, funciones públicas», sino que proveen al ejercicio de tales funciones por los órganos estatales).

#### Fricción · [CE 6] [CE 7] · `def SujetaADemocraciaInterna`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:533`
- **Decisión:** el art. 7 impone democracia interna a las asociaciones empresariales, pero el Tribunal Constitucional sitúa su derecho en el art. 22 (SSTC 4/1983, 52/1992 y 75/1992) y no en la libertad sindical del art. 28.1; los sindicatos tienen en el 28.1 un derecho fundamental con amparo que el art. 7 no da, porque está en el Título preliminar.
- **Caso:** un sindicato impugna en amparo una intromisión en su libertad sindical (arts. 28.1 y 53.2); una asociación empresarial con la misma intromisión no tiene amparo por el art. 7 y acude al 22.
- **Fuente:** Sinopsis del art. 7 (https://constitucion.congreso.es/detalle-articulo?numero=7), que cita las SSTC 4/1983, 52/1992 y 75/1992 y dice que el art. 7 «no goza de una garantía constitucionalmente establecida, salvo la que se refiere a la utilización del procedimiento agravado previsto para su reforma».

#### Interpretación · [CE 6] [CE 7] [CE 22] · `def CumpleLaDemocraciaInterna`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:569`
- **Decisión:** «exigible» y «cumplido» son cosas distintas; el incumplimiento solo se imputa a quien está sujeto a la exigencia.
- **Caso:** una asociación de vecinos sin asamblea no incumple el art. 6 —no le es exigible—, mientras que un sindicato con la misma estructura sí incumple el art. 7.
- **Fuente:** Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22): «Sólo los artículos 6, 7, 36 y 52 CE imponen» la democracia interna; LO 1/2002 (BOE-A-2002-5852), art. 2.5, la impone a las asociaciones comunes por ley; LO 6/2002 (BOE-A-2002-12756), art. 10.2.b; LOLS (BOE-A-1985-16660), art. 2.2.c y 4.2.c.


### Artículo 9

#### Simplificación · [CE 9.1] [CE 9.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Del [CE 9.1] se registra la sujeción de ciudadanos y poderes públicos, pero sin un predicado que la enumere —sería trivial—: lo que tiene consecuencia jurídica es el principio de legalidad del [CE 9.3], que se modela en `ActoConforme`.
- **Caso:** un alcalde dicta una orden sin ninguna norma que lo habilite y un vecino hace algo que ninguna norma le autoriza expresamente pero tampoco prohíbe: el acto del alcalde no es conforme y el del vecino sí.
- **Fuente:** Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita la STC 101/1983 (deber general negativo del ciudadano y positivo del poder público) y la STC 16/1982.

#### Interpretación · [CE 9.1] [CE 9.3] · `def ActoConforme`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:721`
- **Decisión:** la sujeción del art. 9.1 alcanza también al ciudadano, pero no se traduce en una habilitación previa para cada acto suyo —le vale lo no prohibido—, así que el modelo exige la habilitación a los actos de los poderes públicos y no a los del ciudadano.
- **Caso:** el Ayuntamiento cierra un local sin ninguna norma que le dé competencia (no conforme) y el dueño del local abre un domingo sin que ninguna norma se lo autorice expresamente (conforme).
- **Fuente:** Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita la STC 101/1983: el ciudadano tiene un deber general negativo de abstenerse de lo que la Constitución prohíbe y los titulares de los poderes públicos, además, un deber general positivo de realizar sus funciones.

#### Simplificación · [CE 9.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** Las garantías del [CE 9.3] que no tienen regla propia (jerarquía normativa, publicidad, seguridad jurídica, responsabilidad e interdicción de la arbitrariedad) se registran en `garantias` como la enumeración del precepto, sin predicado que las compruebe.
- **Caso:** una orden ministerial que contradice una ley y se publica sin plazo: la jerarquía normativa y la publicidad dicen cuál prevalece y desde cuándo obliga, pero no hay dato finito que comprobar mientras no se defina qué es contradecir una ley.
- **Fuente:** Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita la STC 27/1981 para la seguridad jurídica y la STC 108/1986 para la legalidad, y trata las demás como principios de contenido abierto.

#### Simplificación · [CE 9.3] [CE 9] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloPreliminar.lean:9`
- **Decisión:** El art. 9.3 se formaliza en su parte comprobable: la irretroactividad cualificada y la exigencia de habilitación normativa.
- **Caso:** una norma sancionadora retroactiva más gravosa queda prohibida, mientras que de la publicidad de las normas no hay dato que decida si una publicación fue suficiente.
- **Fuente:** Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que destaca la irretroactividad de lo no favorable y la legalidad como las reglas con contenido propio.


### Artículo 11

#### Interpretación · [CE 11] [CE 17.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** «Español de origen» es una categoría que define la ley; el modelo la toma como dato.
- **Caso:** un hijo de padres extranjeros nacido en España cuyo padre también nació en España es español de origen; si no concurre ese supuesto, será español por residencia.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que no define la categoría y remite al Código Civil (art. 17.1), y el DTC 1/1992, FJ 5, allí citado.

#### Simplificación · [CE 11.1] [CE 11] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 11.1 remite la adquisición, conservación y pérdida de la nacionalidad a la ley: se modelan las situaciones de nacionalidad, no las reglas legales que llevan de una a otra.
- **Caso:** el plazo de residencia para naturalizarse es dato de la ley y no de la Constitución; el modelo solo comprueba que quien lo fija es una ley.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que remite íntegramente a la ley y sitúa el desarrollo en el Código Civil y en la Ley 20/2011.

#### Interpretación · [CE 11.1] [CE 11] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 11.1 dice «la ley» sin nombrar ley orgánica: el modelo exige ley y descarta el reglamento, pero no distingue entre ley orgánica y ordinaria.
- **Caso:** una reforma de la adquisición de la nacionalidad por residencia hecha por ley ordinaria es conforme al art. 11.1; hecha por reglamento, no.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que califica la reserva de ley ordinaria y no orgánica.

#### Interpretación · [CE 11.2] [CE 11] [CE 25] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 11.2 prohíbe privar de la nacionalidad sólo al español de origen; para el naturalizado el precepto calla, de modo que el modelo no lo prohíbe (lo deja a la ley).
- **Caso:** un español naturalizado que usa durante tres años exclusivamente otra nacionalidad puede perder la española por ley; uno de origen, no.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que lee que el precepto permite privar de la nacionalidad a quien no es español de origen, con el régimen sancionador del Código Civil (art. 25).

#### Interpretación · [CE 11.3] [CE 11] [CE 24.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 11.3 habilita a concertar tratados de doble nacionalidad con los países iberoamericanos o con los que hayan tenido o tengan particular vinculación con España, y permite que en ellos los españoles se naturalicen sin perder la nacionalidad de origen. El modelo lo lee como la habilitación constitucional que es: no afirma que con los demás países no quepa, sino que no hay cobertura en el precepto y la materia queda a la ley.
- **Caso:** un español de origen se nacionaliza argentino y conserva la española; si se nacionaliza en un país sin tratado de doble nacionalidad, la Constitución no lo ampara y depende de la ley.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que describe los tratados de doble nacionalidad, y el Código Civil, art. 24.1, que enumera los países iberoamericanos, andorranos, filipinos, ecuatoguineanos y portugueses.

#### Interpretación · [CE 11.3] · `def ConservaNacionalidadAlNaturalizarse`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:253`
- **Decisión:** el precepto habilita expresamente esos tratados y esa conservación; no dice que con los demás países no quepa, sino que no hay habilitación constitucional y la materia queda a la ley.
- **Caso:** un español de origen se naturaliza en Alemania sin tratado de doble nacionalidad; la Constitución no lo ampara y la conservación depende de lo que diga la ley. Brasil sí está amparado, porque es país iberoamericano.
- **Fuente:** Sinopsis del art. 11 (https://constitucion.congreso.es/detalle-articulo?numero=11), que extiende la figura a los países con particular vinculación con España, y el Código Civil, art. 24.1, que enumera los iberoamericanos, andorranos, filipinos, ecuatoguineanos y portugueses.


### Artículo 12

#### Simplificación · [CE 12] [CE 13.1] [CE 9.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 12 dice «los españoles»: se formaliza la edad a la que se alcanza la mayoría de edad, y el modelo no se pronuncia sobre la de los extranjeros, que el art. 13.1 remite a tratados y ley.
- **Caso:** una persona de 19 años cuya ley personal fija la mayoría de edad a los 21 es mayor de edad en el modelo solo si es española.
- **Fuente:** Sinopsis del art. 12 (https://constitucion.congreso.es/detalle-articulo?numero=12), que limita la regla a los españoles y deja a los extranjeros su ley personal (Código Civil, art. 9.1).


### Artículo 13

#### Simplificación · [CE 13.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.1 no se modela como catálogo de libertades: eso está en el Capítulo segundo, que registra el titular de cada derecho. Aquí se modela sólo lo que el precepto añade, que es que el régimen se remite a tratados y ley.
- **Caso:** la libertad de asociación la reconoce el Capítulo segundo a «todos»; el art. 13.1 solo añade que los extranjeros la disfrutan en los términos que fijen los tratados y la ley.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 13.1] [CE 13] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.1 dice que el régimen lo fijan «los tratados y la ley»: si basta cualquiera de las dos normas o hacen falta las dos a la vez lo decide `Criterios.tratadoYLeyAcumulativos`, porque la diferencia cambia el resultado.
- **Caso:** la libertad de reunión de un extranjero regulada solo por una ley, sin tratado: con la lectura adoptada (cualquiera de las dos) se aplica; con la acumulativa, no hay términos que aplicar.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que solo dice que el disfrute se remite a los términos fijados por los tratados y la ley y no resuelve si son acumulativos.

#### Criterio · [CE 13.1] [CE 13] · `Criterios.tratadoYLeyAcumulativos`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:143`
- **Bifurcación:** basta cualquiera de las dos normas (`false`, lectura adoptada por defecto) o han de concurrir las dos (`true`).
- **Lectura por defecto:** `false`
- **Caso:** la libertad de reunión de un extranjero regulada solo por una ley, sin tratado: con la lectura adoptada se aplica y con la acumulativa no hay términos que aplicar.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que no resuelve si las dos normas son acumulativas.

#### Interpretación · [CE 13.1] · `structure RegimenDeExtranjeria`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:307`
- **Decisión:** el precepto nombra «los tratados y la ley» sin decir si basta una de las dos o hacen falta las dos, de modo que la bifurcación se registra en `Criterios` en lugar de fijarse en silencio.
- **Caso:** la libertad de reunión de un extranjero regulada solo por una ley, sin tratado: con la lectura adoptada (cualquiera de las dos) hay términos que aplicar; con la acumulativa, no.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que no resuelve si las dos normas son acumulativas.

#### Interpretación · [CE 13.1] [CE 14] [CE 23] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** «Todos» y «toda persona» se leen como titularidad de españoles y extranjeros; el régimen de ejercicio de los extranjeros es el del art. 13.1 (`TituloI.Capitulo1`), que este módulo no duplica.
- **Caso:** un extranjero en situación irregular puede convocar una manifestación, pero no votar en unas generales.
- **Fuente:** Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984 y distingue los derechos que alcanzan a los extranjeros del sufragio del art. 23.

#### Interpretación · [CE 13.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.2 dice «atendiendo a criterios de reciprocidad». La ley electoral la configura como requisito para los extranjeros que no son ciudadanos de la Unión Europea y exime de ella a los que lo son, así que el modelo no la trata como bifurcación: es una regla fija, con el campo `esCiudadanoUE` de `TitularidadDelSufragio` (`Nucleo/Sufragio.lean`), recibida de la ley que desarrolla el precepto.
- **Caso:** un residente marroquí cuyo país no reconoce el voto municipal a los españoles no vota; un residente alemán vota aunque Alemania no haya firmado un tratado de reciprocidad, por ser ciudadano de la Unión.
- **Fuente:** LOREG, arts. 176.1 y 177.1.a (fuentes/es/BOE-A-1985-11672.md), que exigen la reciprocidad por tratado a los residentes extranjeros y reconocen el sufragio municipal a los ciudadanos de la Unión Europea por su condición.

#### Interpretación · [CE 13.2] [CE 23] [CE 23.2] [CE 13] [CE 2.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.2 llama «derechos reconocidos en el artículo 23» a todo el artículo, y tras la reforma de 1992 admite la excepción sólo para el sufragio activo y pasivo en las elecciones municipales: el modelo no la extiende a las elecciones generales ni a las autonómicas, ni al acceso a funciones públicas ni a cargos públicos no electivos del art. 23.2 (el sufragio pasivo municipal sí entra en la excepción, porque ser elegido concejal es acceder a un cargo público).
- **Caso:** un residente comunitario puede ser concejal pero no diputado, y no accede por esa vía a un cargo público no electivo.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que ciñe a los españoles la titularidad de los derechos del art. 23 y sitúa la excepción en el ámbito municipal, y LOREG, art. 2.1 (fuentes/es/BOE-A-1985-11672.md).

#### Interpretación · [CE 13.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** Los apátridas no son españoles, así que se les aplica el mismo régimen que a los extranjeros en el art. 13.2, aunque los criterios de reciprocidad encajen mal en quien carece de Estado. Es una inferencia del texto del 13.2 y del mecanismo de la LOREG, no una regla que ninguna fuente admitida formule para los apátridas.
- **Caso:** un apátrida residente diez años en un municipio no vota, porque no es español y la LOREG ata el voto del extranjero al país de su nacionalidad.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 13.3] [CE 13] [CE 4] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.3 no define «delito político»: el modelo lo toma como dato, y recoge la única excepción que el propio precepto fija, que los actos de terrorismo no se consideran delitos políticos.
- **Caso:** la extradición pedida por un atentado terrorista se puede conceder aunque el atentado persiguiera un fin político; la pedida por la militancia en un partido prohibido, no.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que señala la indefinición de la expresión, y el art. 4 de la Ley 4/1985, que excluye de los delitos políticos los actos de terrorismo y cita la propia Sinopsis.

#### Simplificación · [CE 13.4] [CE 13] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo1.lean:10`
- **Decisión:** El art. 13.4 remite los términos del asilo a la ley: el modelo fija quiénes pueden gozar del derecho, no las condiciones que la ley añada.
- **Caso:** un nacional de un tercer país pide asilo; la Constitución solo exige que haya una ley y las condiciones las pone esa ley.
- **Fuente:** Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que trata el asilo como derecho de configuración legal, y la STC 53/2002, FJ 4, que la misma Sinopsis cita.


### Artículo 14

#### Duda · [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 55.1] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.7] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 32.2] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 35.2] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.8] [CE 27.9] [CE 30.3] [CE 118] [CE 77.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** el [CE 30.3] habilita a «establecer un servicio civil para el cumplimiento de fines de interés general», pero no dice si ese servicio es la prestación social sustitutoria del apartado 2 —la que se impone a quien objeta al servicio militar— o una figura distinta, ni si puede imponerse con carácter obligatorio. El modelo no resuelve la duda: deja el apartado como no formalizado y sitúa la prestación social sustitutoria en el apartado 2, que es donde el texto la nombra.
- **Caso:** la cuantía de una pensión mínima no es una regla constitucional comprobable; la fija cada ley, y el modelo solo comprueba que la fije una ley. / un plazo de prisión provisional de dos años o de cuatro: la Constitución solo exige que lo fije una ley (art. 17.4), y lo mismo la regulación de los servicios esenciales en la huelga (art. 28.2) y los términos del asilo (art. 13.4). / un procedimiento en el que no se notifica a una parte frente a otro en el que se notifica bien: el primero cae en indefensión y el segundo no. / el art. 18.1 reconoce el derecho al honor, pero sin una regla sobre qué es una intromisión no hay dato finito que lo decida. / un euro de indemnización por una finca de gran valor no se detecta como incumplimiento del art. 33.3, aunque un jurista lo tendría por contrario al precepto. / un extranjero en situación irregular puede convocar una manifestación, pero no votar en unas generales. / una norma que trata peor a un residente extranjero en un derecho que la ley le reconoce vulnera el art. 14 aunque no sea español. / la composición equilibrada por sexos de las listas electorales (40 %) se apoya en el sexo y no es contraria al art. 14: es una medida justificada y proporcionada a un fin legítimo. / una orden ministerial prohíbe cierto culto en la vía pública por orden público sin que ninguna ley lo prevea: el modelo no la admite, porque la limitación no está en una ley. / una publicación que incita al odio contra un colectivo no lesiona el honor de un individuo ni la intimidad ni la protección de la infancia, pero está limitada por el interés general; con la lista cerrada anterior quedaba amparada. / una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con la lectura adoptada (la falta de comunicación no es presupuesto de la prohibición) puede prohibirse; con la alternativa (`true`), no. / un abogado citado como testigo sobre los secretos de su cliente: la Constitución solo manda que haya una ley que regule la excepción y el contenido lo da esa ley (LECrim, art. 416.2, que limita la dispensa al abogado del procesado y a lo que le confió como defensor). / una multa administrativa de tráfico impagada que la Administración convierte en cinco días de arresto: prohibida con la lectura adoptada; con la otra solo se prohíbe el arresto impuesto directamente. / un expediente administrativo sancionador que no observe la presunción de inocencia no reúne las garantías del apartado; un pleito civil que no la observe no las incumple por eso, porque no es garantía de ese proceso. Con la lectura anterior, ambas cosas salían iguales. / un tribunal de honor militar que separa a un oficial: el texto constitucional literal no lo prohíbe, pero la LO 5/2005 sí. / dos hombres se casan: el modelo no lo rechaza por el art. 32. / dos personas que conviven sin casarse no ejercen el derecho del art. 32.1 y la ley puede negarles los efectos del matrimonio —la pensión de viudedad, por ejemplo— sin discriminación. / un reglamento que, sin ley, limita el uso de una finca por «función social» no vale; si la ley fija el marco y el reglamento lo completa, sí. / una expropiación urgente que ocupa el bien y abona después el precio no incumple el art. 33.3 por ese solo orden; una privación sin indemnización, aunque se pagara antes, sí. / un servicio civil de nueve meses que se ofrece a quien objeta al servicio militar es la prestación social sustitutoria del art. 30.2 y su régimen es el de la objeción de conciencia; un servicio civil voluntario de cooperación al desarrollo solo se ampararía en el art. 30.3. / una petición colectiva por escrito dirigida al Congreso: `Peticion.conforme` la da por buena para el art. 29.1 y, sin embargo, su tramitación —admisión, remisión al Gobierno y explicación— es la del art. 77, formalizada en otro módulo.
- **Fuente:** Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que califica las prestaciones de estricta configuración legal y cita la STC 65/1987. * El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo que la Constitución fija. / texto de la Constitución, arts. 13.4, 17.4 y 28.2; Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que trata el asilo como derecho de configuración legal (STC 53/2002). * «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el capítulo no las define. Lo mismo pasa con «plena igualdad jurídica» en el matrimonio (art. 32.1), que se registra como dato booleano. / Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la indefensión como cláusula de cierre con carácter sustantivo y exige causación judicial (STC 40/2002), y Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que habla de igualdad jurídica entre los cónyuges (Código Civil, art. 66). * Los derechos de los arts. 18.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos. El art. 23.1 sí tiene regla propia (`EleccionDeRepresentantes`), además de su entrada en el catálogo. / no encontrada en las fuentes admitidas. * `PrivacionDeBienes.indemnizacion` comprueba que se abone una indemnización, no que su cuantía guarde proporción con el valor del bien privado: el modelo no lleva precios ni valores, así que no puede medir el «proporcional equilibrio» que el Tribunal exige entre uno y otra, y una indemnización simbólica pasa el filtro. / Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que recoge que la indemnización «debe corresponder con el valor económico del bien o derecho expropiado, siendo por ello preciso que entre este y la cuantía de la indemnización exista un proporcional equilibrio», y lo atribuye a la STC 166/1986, FJ 13. / Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984 y distingue los derechos que alcanzan a los extranjeros del sufragio del art. 23. * El art. 14 dice «los españoles son iguales ante la ley», pero la igualdad no se reserva a los españoles: la STC 107/1984, FJ 2, leída con el art. 13.1, la extiende a los extranjeros, y el catálogo la recoge con `igualdad` y su `titular := .todos`. / Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984. * El art. 14 prohíbe la «discriminación» por los motivos que enumera y cierra con «cualquier otra condición o circunstancia personal o social»: el modelo contrapone esos motivos, que son categorías sospechosas y exigen un escrutinio reforzado, al criterio que no atiende a ninguna condición personal o social (`Motivo.criterioObjetivo`), que queda fuera de la prohibición. La lista no es cerrada: la cláusula final recoge las demás condiciones. Un trato apoyado en un motivo enumerado no es contrario al art. 14 por el solo motivo: lo es cuando falta justificación objetiva y razonable, que el supuesto lleva en `TratoDistinto.justificacionObjetiva` y `TratoDistinto.medidaProporcionada`. / STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852), que avala el art. 44 bis LOREG frente al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que califica los motivos de categorías sospechosas y recoge el test de justificación objetiva y razonable (SSTC 63/2011 y 79/2020). * Del art. 16.1 no basta leer que el orden público que acota la libertad es el «protegido por la ley»: la limitación misma ha de estar prevista en una ley. El apartado 1 no lo dice, pero el art. 53.1 reserva a la ley la regulación del ejercicio de los derechos de la Sección 1.ª, y la restricción propiamente dicha —el supuesto de hecho y su consecuencia limitativa— entra en esa reserva. El modelo exige las dos cosas: `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`. / texto del art. 53.1 y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva a la restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16 (https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto y exige interpretar restrictivamente las limitaciones (STC 20/1990). * El art. 20.4 no enumera los límites en lista cerrada: la Sinopsis los describe como enumeración abierta, por su indeterminación y por el desarrollo del legislador, y el Tribunal Constitucional examina las colisiones con otros bienes constitucionalmente protegidos. El modelo recoge la lista del precepto y añade `MotivoDeLimite.otroBienConstitucional`, que admite límite, frente a la mera conveniencia, que no lo admite. / Sinopsis del art. 20 (https://constitucion.congreso.es/detalle-articulo?numero=20), que habla de enumeración abierta y cita la STC 35/2020 (discurso de odio) y la STC 159/1986 (derechos de otros). * El art. 21.2 exige comunicación previa a las reuniones en lugares de tránsito público y a las manifestaciones, y la comunicación no es una autorización: sin las dos razones del apartado la autoridad no puede prohibir. Si la falta de comunicación impide además la prohibición es una bifurcación que el texto no resuelve y se registra en `Criterios`. / LO 9/1983, artículo décimo (fuentes/es/BOE-A-1983-19946.md): la autoridad «podrá prohibir la reunión o manifestación» cuando concurran esas dos razones, sin exigir la comunicación previa; Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la comunicación como mera declaración de conocimiento, no como autorización. * El art. 24.2, párrafo segundo, se modela como lo que es: una remisión a la ley. La Constitución no establece un deber general de declarar ni una exención automática por parentesco o secreto profesional, y el modelo tampoco. El deber de colaborar con los jueces y tribunales tampoco está en el apartado: lo impone el art. 118 ([CE 118]). La exención la fija la ley procesal penal: LECrim, art. 416, que dispensa de declarar a los parientes que enumera y al abogado del procesado respecto de los hechos que este le hubiera confiado en su calidad de defensor, y que no alcanza a cualquier parentesco ni a cualquier secreto. / Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que lo describe como simple habilitación al legislador y exclusión específica del deber de colaborar con la justicia; art. 118 CE (fuentes/es/BOE-A-1978-31229.md), que impone esa colaboración; Ley de Enjuiciamiento Criminal, art. 416 (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036). * El art. 25.3 prohíbe a la Administración civil las sanciones que impliquen privación de libertad «directa o subsidiariamente». El «subsidiariamente» alcanza al arresto sustitutorio por impago de multa, que es lo que se modela; el campo de `Criterios` se conserva para comprobar la lectura contraria. La Administración militar queda fuera por el propio texto («Administración civil»); sus sanciones con privación de libertad no las prohíbe el apartado. / Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de sanciones que directa o subsidiariamente impliquen privación de libertad y no menciona el arresto sustitutorio; STC 21/1981, de 15 de junio, FJ 8, que deriva «a sensu contrario» del 25.3 la posibilidad de que la Administración militar imponga sanciones con privación de libertad, y STC 31/1985, de 5 de marzo (BOE-T-1985-4956), sobre el arresto disciplinario. * La enumeración del art. 24.2 se toma como mínimo, pero no se exige por igual a todo proceso: todo proceso ha de reunir las garantías comunes —juez ordinario predeterminado por la ley, defensa y asistencia de letrado, proceso público y sin dilaciones indebidas, con todas las garantías y con medios de prueba pertinentes—, y solo el proceso sancionador, penal o administrativo, ha de reunir además las suyas: información de la acusación, no declarar contra sí mismo, no confesarse culpable y presunción de inocencia. Se modela con `TipoProceso`, `garantiasComunes`, `garantiasSancionadoras` y `garantiasExigibles`. / STC 13/1981, de 22 de abril (ECLI:ES:TC:1981:13), que exige el derecho de defensa del art. 24 en cada fase de un expediente civil de jurisdicción voluntaria; STC 225/1988, de 28 de noviembre (BOE-T-1988-29173), que aplica al juicio de faltas las garantías del art. 24.2, «especialmente la de ser informado de la acusación»; STC 110/1984, de 26 de noviembre (BOE-T-1984-27951), que aplica la presunción de inocencia al procedimiento sancionador tributario y pone la carga de la prueba en la Inspección; STC 197/1995, de 21 de diciembre (BOE-T-1996-1494), que aplica el derecho a no declarar contra sí mismo al derecho administrativo sancionador; Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la cláusula residual de «todas las garantías», por la que el Tribunal ha integrado la imparcialidad. * El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones profesionales; el texto calla sobre el ámbito militar, sobre el que decide la ley que lo desarrolla: la LO 5/2005, de la Defensa Nacional, art. 21.2, prohíbe expresamente los Tribunales de Honor en el ámbito militar. El modelo recoge las dos capas por separado, sin atribuir al art. 26 lo que dice la ley. / Sinopsis del art. 26 (https://constitucion.congreso.es/detalle-articulo?numero=26), que describe cómo el debate constituyente dejó abierta la persistencia de los tribunales de honor militares, y LO 5/2005, art. 21.2 (fuentes/es/BOE-A-2005-18933.md). * El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena. / Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que explica que la mención del hombre y la mujer es una garantía contra la discriminación de la esposa y que la STC 198/2012 avaló la constitucionalidad del matrimonio entre personas del mismo sexo. * El art. 32.1 comprende tanto el derecho a contraer matrimonio como la libertad de no contraerlo, y el modelo no las distingue: `matrimonio` registra el derecho con su titular y no lleva dato de si se contrae. La ley puede además atribuir consecuencias distintas al matrimonio y a la convivencia extramatrimonial sin vulnerar el apartado. / STC 198/2012, FJ 11, recogida por la Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32): «el derecho a contraer matrimonio, o a no contraerlo, se limita a asegurar la capacidad de elección pero no a asegurar los mismos efectos». * El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido por la función social. La reserva se relativiza en la propiedad, de modo que un reglamento puede colaborar con la ley, pero no sustituirla. / Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que cita la STC 37/1987 contra toda operación de deslegalización de la materia. * El art. 33.3 no exige el pago previo. El apartado pide causa justificada, indemnización y conformidad con las leyes, pero no fija el orden entre privar e indemnizar, y el Tribunal Constitucional ha declarado expresamente que no reclama el pago anticipado. El modelo no tiene dato temporal en `PrivacionDeBienes`, así que no distingue una expropiación que paga antes de ocupar de la que paga después. / STC 166/1986, de 19 de diciembre, FJ 13 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-161): «el art. 33.3 de la Constitución no exige el previo pago de la indemnización»; Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que glosa esa doctrina. / CE 30.2 y 30.3; Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que sitúa la prestación social sustitutoria junto a la objeción de conciencia del apartado 2 y los servicios civiles de interés general en el apartado 3; Ley 22/1998, de 6 de julio, reguladora de la objeción de conciencia y de la prestación social sustitutoria. / CE 29.1 y 77.1; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29), que remite las peticiones ante las Cortes Generales al comentario del art. 77; `LeyEspanola/CE/TituloIII/Camaras.lean` (`Peticion` del art. 77).

#### Fricción · [CE 14] [CE 15] [CE 16.1] [CE 16.2] [CE 16.3] [CE 17.1] [CE 17.2] [CE 17.3] [CE 17.4] [CE 18.1] [CE 18.2] [CE 18.3] [CE 19] [CE 20.1] [CE 20.2] [CE 20.4] [CE 20.5] [CE 55.1] [CE 21.1] [CE 21.2] [CE 22.1] [CE 22.2] [CE 22.3] [CE 22.4] [CE 22.5] [CE 23.1] [CE 23.2] [CE 24.1] [CE 24.2] [CE 25.1] [CE 25.2] [CE 25.3] [CE 26] [CE 27.1] [CE 27.2] [CE 27.3] [CE 27.4] [CE 27.6] [CE 27.7] [CE 27.10] [CE 28.1] [CE 28.2] [CE 29.1] [CE 29.2] [CE 30.1] [CE 30.2] [CE 30.4] [CE 31.1] [CE 31.2] [CE 31.3] [CE 32.1] [CE 32.2] [CE 33.1] [CE 33.2] [CE 33.3] [CE 34.1] [CE 34.2] [CE 35.1] [CE 35.2] [CE 36] [CE 37.1] [CE 37.2] [CE 38] [CE 18.4] [CE 20.3] [CE 27.5] [CE 27.8] [CE 27.9] [CE 30.3] [CE 118] [CE 77.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** el [CE 29.1] reconoce el derecho de petición ante los poderes públicos y el [CE 77.1] regula las peticiones que se dirigen a las Cámaras, que este módulo no formaliza porque viven en `LeyEspanola/CE/TituloIII/Camaras.lean`. Son dos preceptos con el mismo nombre y distinto régimen: la petición del art. 29 la ejerce toda persona natural o jurídica ante cualquier autoridad, mientras que la del art. 77 la recibe el Congreso o el Senado por escrito y puede ser remitida al Gobierno. Una petición colectiva de los ciudadanos a las Cortes cumple las dos cosas a la vez, de modo que el modelo no puede decidirla solo con `Peticion`.
- **Caso:** la cuantía de una pensión mínima no es una regla constitucional comprobable; la fija cada ley, y el modelo solo comprueba que la fije una ley. / un plazo de prisión provisional de dos años o de cuatro: la Constitución solo exige que lo fije una ley (art. 17.4), y lo mismo la regulación de los servicios esenciales en la huelga (art. 28.2) y los términos del asilo (art. 13.4). / un procedimiento en el que no se notifica a una parte frente a otro en el que se notifica bien: el primero cae en indefensión y el segundo no. / el art. 18.1 reconoce el derecho al honor, pero sin una regla sobre qué es una intromisión no hay dato finito que lo decida. / un euro de indemnización por una finca de gran valor no se detecta como incumplimiento del art. 33.3, aunque un jurista lo tendría por contrario al precepto. / un extranjero en situación irregular puede convocar una manifestación, pero no votar en unas generales. / una norma que trata peor a un residente extranjero en un derecho que la ley le reconoce vulnera el art. 14 aunque no sea español. / la composición equilibrada por sexos de las listas electorales (40 %) se apoya en el sexo y no es contraria al art. 14: es una medida justificada y proporcionada a un fin legítimo. / una orden ministerial prohíbe cierto culto en la vía pública por orden público sin que ninguna ley lo prevea: el modelo no la admite, porque la limitación no está en una ley. / una publicación que incita al odio contra un colectivo no lesiona el honor de un individuo ni la intimidad ni la protección de la infancia, pero está limitada por el interés general; con la lista cerrada anterior quedaba amparada. / una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con la lectura adoptada (la falta de comunicación no es presupuesto de la prohibición) puede prohibirse; con la alternativa (`true`), no. / un abogado citado como testigo sobre los secretos de su cliente: la Constitución solo manda que haya una ley que regule la excepción y el contenido lo da esa ley (LECrim, art. 416.2, que limita la dispensa al abogado del procesado y a lo que le confió como defensor). / una multa administrativa de tráfico impagada que la Administración convierte en cinco días de arresto: prohibida con la lectura adoptada; con la otra solo se prohíbe el arresto impuesto directamente. / un expediente administrativo sancionador que no observe la presunción de inocencia no reúne las garantías del apartado; un pleito civil que no la observe no las incumple por eso, porque no es garantía de ese proceso. Con la lectura anterior, ambas cosas salían iguales. / un tribunal de honor militar que separa a un oficial: el texto constitucional literal no lo prohíbe, pero la LO 5/2005 sí. / dos hombres se casan: el modelo no lo rechaza por el art. 32. / dos personas que conviven sin casarse no ejercen el derecho del art. 32.1 y la ley puede negarles los efectos del matrimonio —la pensión de viudedad, por ejemplo— sin discriminación. / un reglamento que, sin ley, limita el uso de una finca por «función social» no vale; si la ley fija el marco y el reglamento lo completa, sí. / una expropiación urgente que ocupa el bien y abona después el precio no incumple el art. 33.3 por ese solo orden; una privación sin indemnización, aunque se pagara antes, sí. / un servicio civil de nueve meses que se ofrece a quien objeta al servicio militar es la prestación social sustitutoria del art. 30.2 y su régimen es el de la objeción de conciencia; un servicio civil voluntario de cooperación al desarrollo solo se ampararía en el art. 30.3. / una petición colectiva por escrito dirigida al Congreso: `Peticion.conforme` la da por buena para el art. 29.1 y, sin embargo, su tramitación —admisión, remisión al Gobierno y explicación— es la del art. 77, formalizada en otro módulo.
- **Fuente:** Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que califica las prestaciones de estricta configuración legal y cita la STC 65/1987. * El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo que la Constitución fija. / texto de la Constitución, arts. 13.4, 17.4 y 28.2; Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que trata el asilo como derecho de configuración legal (STC 53/2002). * «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el capítulo no las define. Lo mismo pasa con «plena igualdad jurídica» en el matrimonio (art. 32.1), que se registra como dato booleano. / Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la indefensión como cláusula de cierre con carácter sustantivo y exige causación judicial (STC 40/2002), y Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que habla de igualdad jurídica entre los cónyuges (Código Civil, art. 66). * Los derechos de los arts. 18.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos. El art. 23.1 sí tiene regla propia (`EleccionDeRepresentantes`), además de su entrada en el catálogo. / no encontrada en las fuentes admitidas. * `PrivacionDeBienes.indemnizacion` comprueba que se abone una indemnización, no que su cuantía guarde proporción con el valor del bien privado: el modelo no lleva precios ni valores, así que no puede medir el «proporcional equilibrio» que el Tribunal exige entre uno y otra, y una indemnización simbólica pasa el filtro. / Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que recoge que la indemnización «debe corresponder con el valor económico del bien o derecho expropiado, siendo por ello preciso que entre este y la cuantía de la indemnización exista un proporcional equilibrio», y lo atribuye a la STC 166/1986, FJ 13. / Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984 y distingue los derechos que alcanzan a los extranjeros del sufragio del art. 23. * El art. 14 dice «los españoles son iguales ante la ley», pero la igualdad no se reserva a los españoles: la STC 107/1984, FJ 2, leída con el art. 13.1, la extiende a los extranjeros, y el catálogo la recoge con `igualdad` y su `titular := .todos`. / Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984. * El art. 14 prohíbe la «discriminación» por los motivos que enumera y cierra con «cualquier otra condición o circunstancia personal o social»: el modelo contrapone esos motivos, que son categorías sospechosas y exigen un escrutinio reforzado, al criterio que no atiende a ninguna condición personal o social (`Motivo.criterioObjetivo`), que queda fuera de la prohibición. La lista no es cerrada: la cláusula final recoge las demás condiciones. Un trato apoyado en un motivo enumerado no es contrario al art. 14 por el solo motivo: lo es cuando falta justificación objetiva y razonable, que el supuesto lleva en `TratoDistinto.justificacionObjetiva` y `TratoDistinto.medidaProporcionada`. / STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852), que avala el art. 44 bis LOREG frente al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que califica los motivos de categorías sospechosas y recoge el test de justificación objetiva y razonable (SSTC 63/2011 y 79/2020). * Del art. 16.1 no basta leer que el orden público que acota la libertad es el «protegido por la ley»: la limitación misma ha de estar prevista en una ley. El apartado 1 no lo dice, pero el art. 53.1 reserva a la ley la regulación del ejercicio de los derechos de la Sección 1.ª, y la restricción propiamente dicha —el supuesto de hecho y su consecuencia limitativa— entra en esa reserva. El modelo exige las dos cosas: `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`. / texto del art. 53.1 y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva a la restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16 (https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto y exige interpretar restrictivamente las limitaciones (STC 20/1990). * El art. 20.4 no enumera los límites en lista cerrada: la Sinopsis los describe como enumeración abierta, por su indeterminación y por el desarrollo del legislador, y el Tribunal Constitucional examina las colisiones con otros bienes constitucionalmente protegidos. El modelo recoge la lista del precepto y añade `MotivoDeLimite.otroBienConstitucional`, que admite límite, frente a la mera conveniencia, que no lo admite. / Sinopsis del art. 20 (https://constitucion.congreso.es/detalle-articulo?numero=20), que habla de enumeración abierta y cita la STC 35/2020 (discurso de odio) y la STC 159/1986 (derechos de otros). * El art. 21.2 exige comunicación previa a las reuniones en lugares de tránsito público y a las manifestaciones, y la comunicación no es una autorización: sin las dos razones del apartado la autoridad no puede prohibir. Si la falta de comunicación impide además la prohibición es una bifurcación que el texto no resuelve y se registra en `Criterios`. / LO 9/1983, artículo décimo (fuentes/es/BOE-A-1983-19946.md): la autoridad «podrá prohibir la reunión o manifestación» cuando concurran esas dos razones, sin exigir la comunicación previa; Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la comunicación como mera declaración de conocimiento, no como autorización. * El art. 24.2, párrafo segundo, se modela como lo que es: una remisión a la ley. La Constitución no establece un deber general de declarar ni una exención automática por parentesco o secreto profesional, y el modelo tampoco. El deber de colaborar con los jueces y tribunales tampoco está en el apartado: lo impone el art. 118 ([CE 118]). La exención la fija la ley procesal penal: LECrim, art. 416, que dispensa de declarar a los parientes que enumera y al abogado del procesado respecto de los hechos que este le hubiera confiado en su calidad de defensor, y que no alcanza a cualquier parentesco ni a cualquier secreto. / Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que lo describe como simple habilitación al legislador y exclusión específica del deber de colaborar con la justicia; art. 118 CE (fuentes/es/BOE-A-1978-31229.md), que impone esa colaboración; Ley de Enjuiciamiento Criminal, art. 416 (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036). * El art. 25.3 prohíbe a la Administración civil las sanciones que impliquen privación de libertad «directa o subsidiariamente». El «subsidiariamente» alcanza al arresto sustitutorio por impago de multa, que es lo que se modela; el campo de `Criterios` se conserva para comprobar la lectura contraria. La Administración militar queda fuera por el propio texto («Administración civil»); sus sanciones con privación de libertad no las prohíbe el apartado. / Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de sanciones que directa o subsidiariamente impliquen privación de libertad y no menciona el arresto sustitutorio; STC 21/1981, de 15 de junio, FJ 8, que deriva «a sensu contrario» del 25.3 la posibilidad de que la Administración militar imponga sanciones con privación de libertad, y STC 31/1985, de 5 de marzo (BOE-T-1985-4956), sobre el arresto disciplinario. * La enumeración del art. 24.2 se toma como mínimo, pero no se exige por igual a todo proceso: todo proceso ha de reunir las garantías comunes —juez ordinario predeterminado por la ley, defensa y asistencia de letrado, proceso público y sin dilaciones indebidas, con todas las garantías y con medios de prueba pertinentes—, y solo el proceso sancionador, penal o administrativo, ha de reunir además las suyas: información de la acusación, no declarar contra sí mismo, no confesarse culpable y presunción de inocencia. Se modela con `TipoProceso`, `garantiasComunes`, `garantiasSancionadoras` y `garantiasExigibles`. / STC 13/1981, de 22 de abril (ECLI:ES:TC:1981:13), que exige el derecho de defensa del art. 24 en cada fase de un expediente civil de jurisdicción voluntaria; STC 225/1988, de 28 de noviembre (BOE-T-1988-29173), que aplica al juicio de faltas las garantías del art. 24.2, «especialmente la de ser informado de la acusación»; STC 110/1984, de 26 de noviembre (BOE-T-1984-27951), que aplica la presunción de inocencia al procedimiento sancionador tributario y pone la carga de la prueba en la Inspección; STC 197/1995, de 21 de diciembre (BOE-T-1996-1494), que aplica el derecho a no declarar contra sí mismo al derecho administrativo sancionador; Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la cláusula residual de «todas las garantías», por la que el Tribunal ha integrado la imparcialidad. * El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones profesionales; el texto calla sobre el ámbito militar, sobre el que decide la ley que lo desarrolla: la LO 5/2005, de la Defensa Nacional, art. 21.2, prohíbe expresamente los Tribunales de Honor en el ámbito militar. El modelo recoge las dos capas por separado, sin atribuir al art. 26 lo que dice la ley. / Sinopsis del art. 26 (https://constitucion.congreso.es/detalle-articulo?numero=26), que describe cómo el debate constituyente dejó abierta la persistencia de los tribunales de honor militares, y LO 5/2005, art. 21.2 (fuentes/es/BOE-A-2005-18933.md). * El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena. / Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que explica que la mención del hombre y la mujer es una garantía contra la discriminación de la esposa y que la STC 198/2012 avaló la constitucionalidad del matrimonio entre personas del mismo sexo. * El art. 32.1 comprende tanto el derecho a contraer matrimonio como la libertad de no contraerlo, y el modelo no las distingue: `matrimonio` registra el derecho con su titular y no lleva dato de si se contrae. La ley puede además atribuir consecuencias distintas al matrimonio y a la convivencia extramatrimonial sin vulnerar el apartado. / STC 198/2012, FJ 11, recogida por la Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32): «el derecho a contraer matrimonio, o a no contraerlo, se limita a asegurar la capacidad de elección pero no a asegurar los mismos efectos». * El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido por la función social. La reserva se relativiza en la propiedad, de modo que un reglamento puede colaborar con la ley, pero no sustituirla. / Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que cita la STC 37/1987 contra toda operación de deslegalización de la materia. * El art. 33.3 no exige el pago previo. El apartado pide causa justificada, indemnización y conformidad con las leyes, pero no fija el orden entre privar e indemnizar, y el Tribunal Constitucional ha declarado expresamente que no reclama el pago anticipado. El modelo no tiene dato temporal en `PrivacionDeBienes`, así que no distingue una expropiación que paga antes de ocupar de la que paga después. / STC 166/1986, de 19 de diciembre, FJ 13 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-161): «el art. 33.3 de la Constitución no exige el previo pago de la indemnización»; Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que glosa esa doctrina. / CE 30.2 y 30.3; Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que sitúa la prestación social sustitutoria junto a la objeción de conciencia del apartado 2 y los servicios civiles de interés general en el apartado 3; Ley 22/1998, de 6 de julio, reguladora de la objeción de conciencia y de la prestación social sustitutoria. / CE 29.1 y 77.1; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29), que remite las peticiones ante las Cortes Generales al comentario del art. 77; `LeyEspanola/CE/TituloIII/Camaras.lean` (`Peticion` del art. 77).

#### Interpretación · [CE 14] [CE 13.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 14 dice «los españoles son iguales ante la ley», pero la igualdad no se reserva a los españoles: la STC 107/1984, FJ 2, leída con el art. 13.1, la extiende a los extranjeros, y el catálogo la recoge con `igualdad` y su `titular := .todos`.
- **Caso:** una norma que trata peor a un residente extranjero en un derecho que la ley le reconoce vulnera el art. 14 aunque no sea español.
- **Fuente:** Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que cita la STC 107/1984.

#### Interpretación · [CE 14] [CE 44] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 14 prohíbe la «discriminación» por los motivos que enumera y cierra con «cualquier otra condición o circunstancia personal o social»: el modelo contrapone esos motivos, que son categorías sospechosas y exigen un escrutinio reforzado, al criterio que no atiende a ninguna condición personal o social (`Motivo.criterioObjetivo`), que queda fuera de la prohibición. La lista no es cerrada: la cláusula final recoge las demás condiciones. Un trato apoyado en un motivo enumerado no es contrario al art. 14 por el solo motivo: lo es cuando falta justificación objetiva y razonable, que el supuesto lleva en `TratoDistinto.justificacionObjetiva` y `TratoDistinto.medidaProporcionada`.
- **Caso:** la composición equilibrada por sexos de las listas electorales (40 %) se apoya en el sexo y no es contraria al art. 14: es una medida justificada y proporcionada a un fin legítimo.
- **Fuente:** STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852), que avala el art. 44 bis LOREG frente al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), que califica los motivos de categorías sospechosas y recoge el test de justificación objetiva y razonable (SSTC 63/2011 y 79/2020).

#### Criterio · [CE 14] [CE 44] · `Criterios.motivoEnumeradoAdmiteJustificacion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:317`
- **Bifurcación:** Art. 14: ¿admite justificación objetiva y razonable un trato apoyado en un motivo enumerado? `true` = sí, con el test de fin legítimo, congruencia y proporcionalidad (doctrina asentada del Tribunal Constitucional, adoptada por defecto); `false` = la lectura estricta, en la que el trato está prohibido por el solo motivo, que se conserva para poder comprobar esa lectura. No es una bifurcación abierta: el art. 14 no dice si los motivos enumerados admiten justificación, pero la STC 12/2008 ya la admitió, y lo que zanja la doctrina del Tribunal se modela, no se deja a elección (regla 3). Caso: la composición equilibrada por sexos del art. 44 bis LOREG se apoya en el sexo: con `true` es conforme y con `false` sería contraria al art. 14, que es lo que la STC 12/2008 descartó. Fuente: STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852): la composición equilibrada de las listas no es contraria al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), con las SSTC 63/2011 y 79/2020.
- **Lectura por defecto:** `true`
- **Caso:** la composición equilibrada por sexos del art. 44 bis LOREG se apoya en el sexo: con `true` es conforme y con `false` sería contraria al art. 14, que es lo que la STC 12/2008 descartó.
- **Fuente:** STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852): la composición equilibrada de las listas no es contraria al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), con las SSTC 63/2011 y 79/2020.

#### Interpretación · [CE 14] · `def TratoDistinto.conforme`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:469`
- **Decisión:** el trato por un motivo enumerado no es contrario al art. 14 por el mero hecho de apoyarse en él; lo es cuando la diferencia no está justificada. Es la doctrina asentada del Tribunal Constitucional, así que se modela y no se deja a elección; la lectura estricta —prohibición por el solo motivo— queda disponible con `Criterios.motivoEnumeradoAdmiteJustificacion := false` para comprobarla.
- **Caso:** la composición equilibrada por sexos de las listas del art. 44 bis LOREG (40 %) es conforme: está justificada y es proporcionada. Un trato por razón de sexo sin justificación objetiva, no; y con justificación pero desproporcionado, tampoco.
- **Fuente:** STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852): la composición equilibrada de las listas no es contraria al art. 14; Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14), con el test de justificación objetiva y razonable de las SSTC 63/2011 y 79/2020.


### Artículo 15

#### Interpretación · [CE 15] · `structure PenaDeMuerte`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:540`
- **Decisión:** el apartado tiene dos capas y el modelo no las mezcla. El texto deja una excepción abierta —la ley penal militar en tiempo de guerra— y `admisible` la lee tal cual: es la Constitución la que habla, y su excepción es una habilitación al legislador, no una reserva que la ley no pueda suprimir. Pero esa habilitación ya está cerrada por la ley, de modo que ninguna pena de muerte está en vigor: la vigencia la decide `penaDeMuerteMilitarAbolidaPorLey`, no el texto constitucional. La segunda capa no corrige la primera, la completa: por eso el art. 15 no necesita reforma para que la pena de muerte desaparezca del ordenamiento, y por eso una lectura de `admisible` sola no acredita que hoy quepa imponerla.
- **Caso:** un consejo de guerra impone la pena de muerte por traición en tiempo de guerra. El caso sigue siendo `admisible` en los términos del art. 15 —el precepto lo contempla— pero no es `vigente`: la LO 11/1995 suprimió la última excepción y el Protocolo 13 obliga a España a no aplicar la pena de muerte en ningún caso, ni en guerra.
- **Fuente:** CE 15; LO 11/1995 (BOE-A-1995-25714), exposición de motivos y arts. primero y segundo; Protocolo 13 al CEDH (BOE-A-2010-5208), art. 1.


### Artículo 16

#### Interpretación · [CE 16.1] [CE 53.1] [CE 53] [CE 16] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** Del art. 16.1 no basta leer que el orden público que acota la libertad es el «protegido por la ley»: la limitación misma ha de estar prevista en una ley. El apartado 1 no lo dice, pero el art. 53.1 reserva a la ley la regulación del ejercicio de los derechos de la Sección 1.ª, y la restricción propiamente dicha —el supuesto de hecho y su consecuencia limitativa— entra en esa reserva. El modelo exige las dos cosas: `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`.
- **Caso:** una orden ministerial prohíbe cierto culto en la vía pública por orden público sin que ninguna ley lo prevea: el modelo no la admite, porque la limitación no está en una ley.
- **Fuente:** texto del art. 53.1 y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva a la restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16 (https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto y exige interpretar restrictivamente las limitaciones (STC 20/1990).

#### Interpretación · [CE 16.1] · `structure LimitacionDeCreencias`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:646`
- **Decisión:** el apartado califica de «protegido por la ley» al orden público y no dice que la limitación haya de estar prevista en una ley, pero el art. 53.1 reserva a la ley la regulación del ejercicio de los derechos de la Sección 1.ª y la restricción propiamente dicha entra en esa reserva; por eso el modelo exige las dos cosas, `ordenPublicoProtegidoPorLaLey` y `previstaEnLey`.
- **Caso:** una orden ministerial prohíbe cierto culto en la vía pública «por orden público» sin que ninguna ley lo prevea: con el modelo anterior la limitación era admisible y con el corregido no lo es.
- **Fuente:** texto del art. 53.1 y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que extiende la reserva de ley a la restricción propiamente dicha y cita la STC 136/2024; la Sinopsis del art. 16 (https://constitucion.congreso.es/detalle-articulo?numero=16) no resuelve el punto.


### Artículo 17

#### Interpretación · [CE 17.2] [CE 55.2] · `def ProrrogaTerrorista.horasEfectivas`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:834`
- **Decisión:** el apartado cierra el plazo en «en todo caso, setenta y dos horas» y no menciona prórroga alguna; la ampliación no sale de una lectura extensiva del art. 17.2, sino de la ley que lo desarrolla: el art. 520 bis de la LECrim permite prolongar la detención por terrorismo hasta otras cuarenta y ocho horas y lo hace en desarrollo del art. 55.2 CE, el precepto que admite suspender individualmente el art. 17.2 con intervención judicial. Por eso la prórroga no es un plazo que la policía o el juez puedan tomar a su medida: el modelo la ata a las dos condiciones del precepto legal y recorta a cuarenta y ocho horas lo que se conceda por encima, de modo que sólo las horas válidas suman al plazo. Las dos condiciones son copulativas y no se compensan entre sí: pedirla tarde no se salva con la autorización del juez, ni la autorización tardía se salva por haberla pedido en plazo, ni una u otra se convalidan después de consumado el exceso.
- **Caso:** una detención de ciento veinte horas con una prórroga de cuarenta y ocho solicitada el primer día y autorizada por el juez veinticuatro horas después es conforme —setenta y dos más cuarenta y ocho—; las mismas ciento veinte horas con la prórroga idéntica pero sin autorización judicial, o pedida al cuarto día, no lo son: la prórroga no cuenta y el plazo vuelve a ser de setenta y dos horas.
- **Fuente:** CE 17.2, que cierra el plazo en setenta y dos horas; CE 55.2, que reserva a la ley orgánica la suspensión individualizada y con intervención judicial del art. 17.2; art. 520 bis de la LECrim, que fija la prórroga en otras cuarenta y ocho horas con esas dos condiciones; Sinopsis del art. 17 (https://constitucion.congreso.es/detalle-articulo?numero=17), que recoge la prórroga como desarrollo del art. 55.2 y recuerda que el plazo de setenta y dos horas no es prorrogable a voluntad —ni por las dificultades de la investigación ni por un auto confirmatorio posterior—, con cita de la STC 182/2015, de 7 de septiembre, FJ 3.

#### Simplificación · [CE 17.4] [CE 28.2] [CE 13.4] [CE 13] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo que la Constitución fija.
- **Caso:** un plazo de prisión provisional de dos años o de cuatro: la Constitución solo exige que lo fije una ley (art. 17.4), y lo mismo la regulación de los servicios esenciales en la huelga (art. 28.2) y los términos del asilo (art. 13.4).
- **Fuente:** texto de la Constitución, arts. 13.4, 17.4 y 28.2; Sinopsis del art. 13 (https://constitucion.congreso.es/detalle-articulo?numero=13), que trata el asilo como derecho de configuración legal (STC 53/2002).


### Artículo 18

#### Simplificación · [CE 18.1] [CE 23.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** Los derechos de los arts. 18.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos. El art. 23.1 sí tiene regla propia (`EleccionDeRepresentantes`), además de su entrada en el catálogo.
- **Caso:** el art. 18.1 reconoce el derecho al honor, pero sin una regla sobre qué es una intromisión no hay dato finito que lo decida.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 18.2] · `def TituloDeEntrada.admiteEntrada`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1063`
- **Decisión:** la lista del apartado es cerrada y la regla es negativa —fuera de esos tres títulos no se entra—, de modo que `otroTitulo` no es un cuarto título que el precepto admita: es el cajón donde entra todo lo demás (la orden administrativa, la resolución policial, un interés público genérico) y existe para poder comprobar que no abre el domicilio. La entrada sin ninguno de los tres títulos no se convierte por ello en injerencia antijurídica: si concurre una causa de justificación —los bomberos en un incendio, quien auxilia a una persona en peligro— el art. 18.2 no llega a aplicarse, porque no hay lesión injustificada del derecho. La causa de justificación queda fuera del ámbito del precepto y no lo amplía.
- **Caso:** los bomberos entran en una vivienda en llamas sin consentimiento, sin juez y sin flagrante delito: el modelo no los mete en `admiteEntrada` —no hay título del apartado—, pero tampoco los tiene por infractores del art. 18.2, porque están en estado de necesidad; una orden de la Administración para inspeccionar esa misma vivienda sí cae en `otroTitulo` y no abre el domicilio.
- **Fuente:** Sinopsis del art. 18 (https://constitucion.congreso.es/detalle-articulo?numero=18), que habla de «la regla canónica de las tres y exclusivas situaciones en las que se permite la injerencia»; CE 18.2, que enuncia los títulos sin cláusula de cierre.

#### Interpretación · [CE 18.3] · `def TituloDeIntervencion.admiteIntervencion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1114`
- **Decisión:** el título es único y ha de ser previo. No lo sustituye el flagrante delito —que el apartado 2 sí admite para el domicilio, y que el modelo conserva entre las alternativas para poder comprobar que no basta—, ni la orden policial o administrativa, ni una intervención acordada sin juez y convalidada después: el apartado reserva la decisión al juez y la sustrae al arbitrio de los poderes públicos, de modo que la autorización ha de existir cuando la injerencia se produce. El precepto no dice «auto motivado» ni «en el curso de un proceso penal»: eso lo añade la ley procesal, y el modelo comprueba sólo la exigencia constitucional.
- **Caso:** la policía interviene unas comunicaciones por decisión propia y el juez las convalida semanas después, al recibir su resultado: no hubo resolución judicial previa, así que la intervención no se ampara en el art. 18.3 aunque lo obtenido se aporte al proceso.
- **Fuente:** art. 579 LECrim, que en la redacción aplicada por la STC 49/1999 ya exigía resolución judicial motivada para intervenir las comunicaciones y hoy se completa con los arts. 588 bis a y siguientes LECrim, que someten la intervención de comunicaciones a autorización judicial por auto (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036); STC 49/1999, de 5 de abril, FJ 11 (https://www.boe.es/buscar/doc.php?id=BOE-T-1999-9293), que hace de la autorización judicial previa una exigencia constitucional y no sólo legal: «no es meramente de carácter legal; sino que procede de la Constitución».


### Artículo 19

#### Interpretación · [CE 19] · `structure LimitacionDeEntradaOSalida`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1170`
- **Decisión:** «en los términos que la ley establezca» se lee como reserva de ley en sentido formal —no habilita al reglamento—, y el motivo vedado es la posición política o ideológica de la persona afectada, no la finalidad de interés público que invoque la autoridad. El régimen de entrada y salida no está sujeto a ley orgánica: la reserva del art. 81.1 alcanza al desarrollo de los derechos de residencia y circulación, que son los del primer párrafo.
- **Caso:** el Ministro del Interior prohíbe a un extranjero salir de España por razones de seguridad nacional (LO 4/2000, art. 28.2). El modelo lo tiene por admisible: lo prevé una ley y el motivo no es político ni ideológico en el sentido del precepto. Denegar el pasaporte a un español por su militancia política, en cambio, no es admisible. Prohibir a un español que regresa del exilio entrar en España por sus ideas políticas tampoco lo es, aunque lo prevea una ley. / una ley que prohíbe a todos los españoles salir del país durante una emergencia sanitaria es `admisible` aquí, pero es una suspensión del art. 19 y no cabe sin estado de excepción o de sitio.
- **Fuente:** Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), que sitúa la cláusula en la voluntad de «descartar limitaciones propias del régimen anterior» y afirma que «no precisará de ley orgánica la regulación del régimen de entrada y salida del país»; LO 4/2000, arts. 28.1 y 28.2 (BOE-A-2000-544); LO 4/2015, art. 11.2 (BOE-A-2015-3442). / CE 55.1, que incluye el art. 19 entre los derechos suspendibles; LO 4/1981, art. 20 (fuentes/es/BOE-A-1981-12774.md); STC 148/2021, FJ 3 y 5, según la Sinopsis del art. 19.

#### Simplificación · [CE 19] · `structure LimitacionDeEntradaOSalida`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1170`
- **Decisión:** `admisible` mide una limitación, no una suspensión. Una prohibición general de salir —para toda la población o sin término— vacía el derecho y es suspensión, que sólo cabe en estado de excepción o de sitio y nunca en alarma (art. 55.1, con `suspendibleEn` en `TituloI/Capitulo5`), y este predicado no la distingue.
- **Caso:** el Ministro del Interior prohíbe a un extranjero salir de España por razones de seguridad nacional (LO 4/2000, art. 28.2). El modelo lo tiene por admisible: lo prevé una ley y el motivo no es político ni ideológico en el sentido del precepto. Denegar el pasaporte a un español por su militancia política, en cambio, no es admisible. Prohibir a un español que regresa del exilio entrar en España por sus ideas políticas tampoco lo es, aunque lo prevea una ley. / una ley que prohíbe a todos los españoles salir del país durante una emergencia sanitaria es `admisible` aquí, pero es una suspensión del art. 19 y no cabe sin estado de excepción o de sitio.
- **Fuente:** Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), que sitúa la cláusula en la voluntad de «descartar limitaciones propias del régimen anterior» y afirma que «no precisará de ley orgánica la regulación del régimen de entrada y salida del país»; LO 4/2000, arts. 28.1 y 28.2 (BOE-A-2000-544); LO 4/2015, art. 11.2 (BOE-A-2015-3442). / CE 55.1, que incluye el art. 19 entre los derechos suspendibles; LO 4/1981, art. 20 (fuentes/es/BOE-A-1981-12774.md); STC 148/2021, FJ 3 y 5, según la Sinopsis del art. 19.

#### Interpretación · [CE 19] · `def residenciaYCirculacion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1239`
- **Decisión:** la reserva literal a los españoles no agota el art. 19. El art. 13.1 y la doctrina del Tribunal Constitucional completan el precepto: la entrada en España no es un derecho fundamental de los extranjeros, pero la residencia y la circulación sí quedan protegidas por el art. 19 cuando el extranjero se halla legalmente en España. `alcanzaExtranjeros = some false` significa «el art. 19 no lo reconoce por sí solo al extranjero», no «no hay derecho»: el del extranjero legalmente residente es el del art. 13.1 con la LO 4/2000.
- **Caso:** a un extranjero con autorización de residencia se le impide trasladar su residencia a otra provincia sin cobertura legal: el art. 19 le protege, aunque el texto diga «los españoles». A un extranjero que está fuera de España no le ampara un derecho fundamental a entrar (STC 72/2005, FJ 6). / una ley ordinaria que prohibiera cambiar de residencia dentro de España no se detecta por esta vía, porque no hay predicado que la mida.
- **Fuente:** Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), con STC 94/1993, FJ 2; STC 24/2000, FJ 4; STC 72/2005, FJ 6 y 8; LO 4/2000, art. 5.1 (BOE-A-2000-544). / Sinopsis del art. 19, que somete circulación y residencia a la reserva del art. 81 y añade que «no precisará de ley orgánica la regulación del régimen de entrada y salida del país»; arts. 53.1 y 81.1 CE.

#### Simplificación · [CE 19] · `def residenciaYCirculacion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1239`
- **Decisión:** no se modela ningún límite a la residencia ni a la circulación interna, aunque su ejercicio esté sujeto a reserva de ley orgánica (arts. 81.1 y 53.1): sólo la entrada y la salida tienen regla propia.
- **Caso:** a un extranjero con autorización de residencia se le impide trasladar su residencia a otra provincia sin cobertura legal: el art. 19 le protege, aunque el texto diga «los españoles». A un extranjero que está fuera de España no le ampara un derecho fundamental a entrar (STC 72/2005, FJ 6). / una ley ordinaria que prohibiera cambiar de residencia dentro de España no se detecta por esta vía, porque no hay predicado que la mida.
- **Fuente:** Sinopsis del art. 19 (https://constitucion.congreso.es/detalle-articulo?numero=19), con STC 94/1993, FJ 2; STC 24/2000, FJ 4; STC 72/2005, FJ 6 y 8; LO 4/2000, art. 5.1 (BOE-A-2000-544). / Sinopsis del art. 19, que somete circulación y residencia a la reserva del art. 81 y añade que «no precisará de ley orgánica la regulación del régimen de entrada y salida del país»; arts. 53.1 y 81.1 CE.


### Artículo 20

#### Interpretación · [CE 20.1] [CE 55.1] [CE 21.1] [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** De las letras del art. 20.1 solo se suspenden la a) y la d): la b) (creación literaria y artística) y la c) (libertad de cátedra) quedan fuera de la lista.
- **Caso:** en estado de excepción se pueden suspender las emisiones de radio (art. 20.1.a), pero no la libertad de cátedra (art. 20.1.c).
- **Fuente:** texto del art. 55.1, LO 4/1981, art. 21.1 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que nombra las letras a) y d).

#### Interpretación · [CE 20.4] [CE 20] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 20.4 no enumera los límites en lista cerrada: la Sinopsis los describe como enumeración abierta, por su indeterminación y por el desarrollo del legislador, y el Tribunal Constitucional examina las colisiones con otros bienes constitucionalmente protegidos. El modelo recoge la lista del precepto y añade `MotivoDeLimite.otroBienConstitucional`, que admite límite, frente a la mera conveniencia, que no lo admite.
- **Caso:** una publicación que incita al odio contra un colectivo no lesiona el honor de un individuo ni la intimidad ni la protección de la infancia, pero está limitada por el interés general; con la lista cerrada anterior quedaba amparada.
- **Fuente:** Sinopsis del art. 20 (https://constitucion.congreso.es/detalle-articulo?numero=20), que habla de enumeración abierta y cita la STC 35/2020 (discurso de odio) y la STC 159/1986 (derechos de otros).


### Artículo 21

#### Interpretación · [CE 21.2] [CE 21] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 21.2 exige comunicación previa a las reuniones en lugares de tránsito público y a las manifestaciones, y la comunicación no es una autorización: sin las dos razones del apartado la autoridad no puede prohibir. Si la falta de comunicación impide además la prohibición es una bifurcación que el texto no resuelve y se registra en `Criterios`.
- **Caso:** una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con la lectura adoptada (la falta de comunicación no es presupuesto de la prohibición) puede prohibirse; con la alternativa (`true`), no.
- **Fuente:** LO 9/1983, artículo décimo (fuentes/es/BOE-A-1983-19946.md): la autoridad «podrá prohibir la reunión o manifestación» cuando concurran esas dos razones, sin exigir la comunicación previa; Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la comunicación como mera declaración de conocimiento, no como autorización.

#### Criterio · [CE 21.2] [CE 5] [CE 10] [CE 21] · `Criterios.comunicacionPreviaEsPresupuestoDeLaProhibicion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:330`
- **Bifurcación:** Art. 21.2: ¿la comunicación previa es presupuesto de la prohibición? `false` = no lo es: la falta de comunicación no impide prohibir si concurren las dos razones del apartado (lectura adoptada por defecto); `true` = sin la comunicación que el apartado exige la autoridad no puede prohibir aunque concurran las dos razones, que es la lectura alternativa y se conserva para poder comprobarla. Caso: una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con `false`, adoptada por defecto, puede prohibirse; con `true`, no. Fuente: CE 21.2 («sólo podrá prohibirlas cuando existan razones fundadas de alteración del orden público, con peligro para personas o bienes»), que no hace de la comunicación previa un presupuesto de la prohibición; LO 9/1983, arts. 5 y 10 (fuentes/es/BOE-A-1983-19946.md): el art. 10 permite a la autoridad gubernativa «prohibir la reunión o manifestación o, en su caso, proponer la modificación de la fecha, lugar, duración o itinerario» con esas dos razones, sin contar la falta de comunicación entre los supuestos, y el art. 5 manda suspender y disolver «cuando se produzcan alteraciones del orden público, con peligro para personas o bienes», tampoco a partir de la falta de comunicación; Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la comunicación como declaración de conocimiento y no la enumera entre las causas de prohibición ni de disolución.
- **Lectura por defecto:** `false`
- **Caso:** una manifestación no comunicada con razones fundadas de alteración del orden público y peligro para personas o bienes: con `false`, adoptada por defecto, puede prohibirse; con `true`, no.
- **Fuente:** CE 21.2 («sólo podrá prohibirlas cuando existan razones fundadas de alteración del orden público, con peligro para personas o bienes»), que no hace de la comunicación previa un presupuesto de la prohibición; LO 9/1983, arts. 5 y 10 (fuentes/es/BOE-A-1983-19946.md): el art. 10 permite a la autoridad gubernativa «prohibir la reunión o manifestación o, en su caso, proponer la modificación de la fecha, lugar, duración o itinerario» con esas dos razones, sin contar la falta de comunicación entre los supuestos, y el art. 5 manda suspender y disolver «cuando se produzcan alteraciones del orden público, con peligro para personas o bienes», tampoco a partir de la falta de comunicación; Sinopsis del art. 21 (https://constitucion.congreso.es/detalle-articulo?numero=21), que describe la comunicación como declaración de conocimiento y no la enumera entre las causas de prohibición ni de disolución.


### Artículo 22

#### Interpretación · [CE 22.3] · `def EfectoDeLaInscripcion.conforme`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1620`
- **Decisión:** la fórmula «a los solos efectos de publicidad» descarta los dos efectos que un registro podría tener, y no sólo uno. La inscripción no es constitutiva —la personalidad jurídica nace con el acta fundacional— ni autorizatoria: el ejercicio del derecho no se condiciona al consentimiento de la Administración. De ahí que la inscripción sea a la vez carga de la asociación ya creada y prestación debida por la Administración, cuya omisión o denegación infundada lesiona el derecho de asociación.
- **Caso:** una asociación con acta fundacional sin inscribir existe y no es «secreta» por ello (art. 22.5), pero incumple el deber del art. 22.3; una ley que la hiciera nacer con la inscripción o la sometiera a autorización previa contraviene el apartado.
- **Fuente:** CE 22.3; LO 1/2002 (BOE-A-2002-5852), arts. 2.2, 5.2 y 10; STC 219/2001, de 31 de octubre, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2001-22350); Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22).


### Artículo 24

#### Interpretación · [CE 24.2] [CE 24] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** La enumeración del art. 24.2 se toma como mínimo, pero no se exige por igual a todo proceso: todo proceso ha de reunir las garantías comunes —juez ordinario predeterminado por la ley, defensa y asistencia de letrado, proceso público y sin dilaciones indebidas, con todas las garantías y con medios de prueba pertinentes—, y solo el proceso sancionador, penal o administrativo, ha de reunir además las suyas: información de la acusación, no declarar contra sí mismo, no confesarse culpable y presunción de inocencia. Se modela con `TipoProceso`, `garantiasComunes`, `garantiasSancionadoras` y `garantiasExigibles`.
- **Caso:** un expediente administrativo sancionador que no observe la presunción de inocencia no reúne las garantías del apartado; un pleito civil que no la observe no las incumple por eso, porque no es garantía de ese proceso. Con la lectura anterior, ambas cosas salían iguales.
- **Fuente:** STC 13/1981, de 22 de abril (ECLI:ES:TC:1981:13), que exige el derecho de defensa del art. 24 en cada fase de un expediente civil de jurisdicción voluntaria; STC 225/1988, de 28 de noviembre (BOE-T-1988-29173), que aplica al juicio de faltas las garantías del art. 24.2, «especialmente la de ser informado de la acusación»; STC 110/1984, de 26 de noviembre (BOE-T-1984-27951), que aplica la presunción de inocencia al procedimiento sancionador tributario y pone la carga de la prueba en la Inspección; STC 197/1995, de 21 de diciembre (BOE-T-1996-1494), que aplica el derecho a no declarar contra sí mismo al derecho administrativo sancionador; Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la cláusula residual de «todas las garantías», por la que el Tribunal ha integrado la imparcialidad.


### Artículo 25

#### Interpretación · [CE 25.1] · `def HechoSancionable.sancionable`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:1967`
- **Decisión:** la «legislación vigente» del apartado es una reserva de ley en materia sancionadora: la tipificación y la sanción son de la ley, y el reglamento sólo colabora en los detalles, sin regulación independiente ni claramente subordinada a la ley.
- **Caso:** una orden ministerial tipifica el impago de una tasa y fija su sanción sin que ninguna ley lo prevea: con el modelo el hecho no es sancionable (`tipificadaPorLey := false`); si la ley creara la infracción y la orden sólo concretara el importe, sí lo sería.
- **Fuente:** STC 133/1987, de 21 de julio, FJ 4 (https://www.boe.es/diario_boe/txt.php?id=BOE-T-1987-18633): el principio de legalidad del art. 25.1 exige la existencia de una ley (*lex scripta*); STC 101/1988, de 8 de junio, FJ 3 (https://www.boe.es/diario_boe/txt.php?id=BOE-T-1988-16004): «legislación vigente» expresa una reserva de ley sancionadora y prohíbe la remisión al reglamento «que haga posible una regulación independiente y no claramente subordinada a la Ley», pero no impide «la colaboración reglamentaria en la normativa sancionadora» (STC 3/1988, de 21 de enero).

#### Interpretación · [CE 25.3] [CE 25] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 25.3 prohíbe a la Administración civil las sanciones que impliquen privación de libertad «directa o subsidiariamente». El «subsidiariamente» alcanza al arresto sustitutorio por impago de multa, que es lo que se modela; el campo de `Criterios` se conserva para comprobar la lectura contraria. La Administración militar queda fuera por el propio texto («Administración civil»); sus sanciones con privación de libertad no las prohíbe el apartado.
- **Caso:** una multa administrativa de tráfico impagada que la Administración convierte en cinco días de arresto: prohibida con la lectura adoptada; con la otra solo se prohíbe el arresto impuesto directamente.
- **Fuente:** Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de sanciones que directa o subsidiariamente impliquen privación de libertad y no menciona el arresto sustitutorio; STC 21/1981, de 15 de junio, FJ 8, que deriva «a sensu contrario» del 25.3 la posibilidad de que la Administración militar imponga sanciones con privación de libertad, y STC 31/1985, de 5 de marzo (BOE-T-1985-4956), sobre el arresto disciplinario.

#### Criterio · [CE 25.3] [CE 91] [CE 25] · `Criterios.arrestoSustitutorioProhibido`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:347`
- **Bifurcación:** Art. 25.3: ¿la privación de libertad «subsidiaria» comprende el arresto sustitutorio por impago de multa? `true` = sí, también está prohibida (lectura adoptada por defecto); `false` = sólo la que la sanción acuerda directamente. No es una bifurcación abierta: el arresto por impago se sigue del propio «subsidiariamente» del apartado, así que se modela y el campo se conserva para poder comprobar la lectura contraria. Otra cosa es el arresto sustitutorio penal del art. 91 del Código Penal, que no impone la Administración civil: la STC 19/1988 (BOE-T-1988-5133) desestimó la cuestión que lo impugnaba y el 25.3 no estaba en causa. Caso: una multa de tráfico impagada que la Administración convierte en cinco días de arresto: con `true` está prohibida y con `false` solo se prohíbe el arresto acordado directamente en la sanción. Fuente: Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de las sanciones que directa o subsidiariamente impliquen privación de libertad; STC 19/1988, de 16 de febrero (https://www.boe.es/buscar/doc.php?id=BOE-T-1988-5133), sobre el arresto sustitutorio penal por impago de multa, que no es una sanción de la Administración civil.
- **Lectura por defecto:** `true`
- **Caso:** una multa de tráfico impagada que la Administración convierte en cinco días de arresto: con `true` está prohibida y con `false` solo se prohíbe el arresto acordado directamente en la sanción.
- **Fuente:** Sinopsis del art. 25 (https://constitucion.congreso.es/detalle-articulo?numero=25), que recoge la prohibición de las sanciones que directa o subsidiariamente impliquen privación de libertad; STC 19/1988, de 16 de febrero (https://www.boe.es/buscar/doc.php?id=BOE-T-1988-5133), sobre el arresto sustitutorio penal por impago de multa, que no es una sanción de la Administración civil.


### Artículo 26

#### Interpretación · [CE 26] [CE 21.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones profesionales; el texto calla sobre el ámbito militar, sobre el que decide la ley que lo desarrolla: la LO 5/2005, de la Defensa Nacional, art. 21.2, prohíbe expresamente los Tribunales de Honor en el ámbito militar. El modelo recoge las dos capas por separado, sin atribuir al art. 26 lo que dice la ley.
- **Caso:** un tribunal de honor militar que separa a un oficial: el texto constitucional literal no lo prohíbe, pero la LO 5/2005 sí.
- **Fuente:** Sinopsis del art. 26 (https://constitucion.congreso.es/detalle-articulo?numero=26), que describe cómo el debate constituyente dejó abierta la persistencia de los tribunales de honor militares, y LO 5/2005, art. 21.2 (fuentes/es/BOE-A-2005-18933.md).


### Artículo 27

#### Interpretación · [CE 27.10] · `def autonomiaUniversitaria`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2390`
- **Decisión:** la autonomía es una garantía institucional con un contenido esencial que la ley no puede vaciar. El precepto la reconoce en la Sección 1.ª y la somete a los «términos» que fije la ley, pero el Tribunal Constitucional advierte que derecho fundamental y garantía institucional no son categorías incompatibles y ancla la autonomía en la libertad académica: la ley que la desarrolle la ordena, no la configura a su arbitrio, y no puede suprimir el núcleo que la hace reconocible —el autogobierno y la libertad de organización de la Universidad—. El modelo registra el derecho y su titular sin llevar el contenido esencial, que no se puede medir con un dato booleano.
- **Caso:** una ley autonómica que reservara al Gobierno de la Comunidad el nombramiento del rector y la aprobación de los planes de estudio, dejando a la Universidad sin capacidad de autogobierno, rebasaría los «términos» del apartado; una ley que fije el régimen de los departamentos sin tocar el autogobierno, no.
- **Fuente:** STC 26/1987, de 27 de febrero, FJ 4 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-7417), que descarta oponer derecho fundamental y garantía institucional y define la autonomía como «la dimensión institucional de la libertad académica que garantiza y completa su dimensión individual», según la Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27); CE 27.10 y 149.1.30.ª, que reserva al Estado las «normas básicas para el desarrollo del artículo 27».

#### Interpretación · [CE 27.4] · `structure EnsenanzaBasica`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2266`
- **Decisión:** la gratuidad del apartado no alcanza a cualquier centro, sino a la enseñanza básica que se cursa en centros sostenidos con fondos públicos. El apartado 4 se lee con el 27.7, que habla de «todos los centros sostenidos por la Administración con fondos públicos», y la Sinopsis recoge que el derecho a la gratuidad «no comprende la gratuidad educativa en cualesquiera centros privados». Por eso el modelo separa la obligatoriedad, que no admite excepción, de la gratuidad, que se exige sólo cuando el centro se sostiene con fondos públicos.
- **Caso:** un centro privado no concertado que cobra la cuota de un alumno de enseñanza básica es conforme: la enseñanza es obligatoria y el centro no recibe fondos públicos. Un colegio público que cobra por la enseñanza básica, no.
- **Fuente:** Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27), que recoge la STC 86/1985: «el derecho a la educación gratuita en la enseñanza básica no comprende el derecho a la gratuidad educativa en cualesquiera centros privados, porque los recursos públicos no han de acudir, incondicionalmente, allá donde vayan las preferencias individuales»; CE 27.4 y 27.7.

#### Interpretación · [CE 27.7] · `structure IntervencionEnCentro`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2341`
- **Decisión:** el apartado nombra a tres sujetos —los profesores, los padres y, «en su caso», los alumnos— pero remite a la ley los «términos» de la intervención, de modo que el modelo no fija forma alguna de participación ni exige que la intervención sea decisoria. Lo que comprueba es el mínimo que el texto no deja a la ley: en los centros sostenidos con fondos públicos intervienen los profesores y los padres. La intervención de los alumnos queda como campo que la ley decide, porque el propio apartado la condiciona con «en su caso».
- **Caso:** un centro concertado cuyo consejo escolar lo forman sólo los profesores y la dirección, sin representación de los padres, no cumple el apartado; el mismo centro con profesores y padres en el consejo sí lo cumple, aunque en él no participen los alumnos. Un centro privado no concertado queda fuera del precepto y puede organizarse sin esa intervención.
- **Fuente:** CE 27.7; Sinopsis del art. 27 (https://constitucion.congreso.es/detalle-articulo?numero=27), que describe el apartado como especificación del art. 9.2 —participación de todos los ciudadanos— y señala que la LOE lo desarrolla al regular, en el capítulo III del título V, los órganos de gobierno de los centros públicos; LO 2/2006, de 3 de mayo, de Educación, título V, capítulo III.


### Artículo 28

#### Interpretación · [CE 28.1] · `inductive Cuerpo`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2414`
- **Decisión:** la lista del apartado es cerrada. La ley sólo puede limitar o exceptuar el ejercicio de la libertad sindical de las Fuerzas o Institutos armados y de los demás Cuerpos sometidos a disciplina militar, y para los funcionarios públicos sólo puede regular las peculiaridades de su ejercicio. Jueces, magistrados y fiscales no son ninguna de esas categorías, de modo que el art. 28.1 no autoriza a excluirlos de la sindicación: la prohibición de pertenecer a un sindicato mientras se hallen en activo la impone el art. 127.1, formalizado en `CE/TituloVI.lean`.
- **Caso:** una ley que excluyera de la libertad sindical al personal estatutario de la sanidad no se ampararía en el art. 28.1 —no es Fuerza o Instituto armado ni Cuerpo sometido a disciplina militar—, mientras que excluir a un Instituto armado sí cabe; y la prohibición de que un Juez en activo pertenezca a un sindicato no sale de este apartado, sino del art. 127.1.
- **Fuente:** CE 28.1 y 127.1; Sinopsis del art. 28 (https://constitucion.congreso.es/detalle-articulo?numero=28): la titularidad del derecho «aparece ya delimitada en el precepto» por la cláusula de las Fuerzas o Institutos armados y los Cuerpos sometidos a disciplina militar, y «el artículo 127.1 es tajante» al excluir a Jueces, Magistrados y Fiscales de partidos y sindicatos; `LeyEspanola/CE/TituloVI.lean` (`Situacion.Prohibida`).

#### Interpretación · [CE 28.2] · `structure RegulacionDeLaHuelga`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2512`
- **Decisión:** el apartado manda dos cosas a la norma que regule el ejercicio del derecho: que sea ley del Estado —ordinaria u orgánica, porque el texto dice «la ley» sin calificarla— y que establezca las garantías. Cuáles sean los servicios esenciales y qué garantías basten queda a la ley: el texto no fija catálogo de servicios ni cuota de actividad, de modo que el modelo comprueba la clase de norma y que la garantía exista, no su contenido.
- **Caso:** un real decreto que fija los servicios mínimos de una huelga concreta no es la regulación del art. 28.2, porque no es ley; una ley ordinaria que garantice el mantenimiento de los servicios esenciales sí lo es, y una ley orgánica también.
- **Fuente:** CE 28.2; STC 11/1981, de 8 de abril, FJ 18 (https://www.boe.es/buscar/doc.php?id=BOE-T-1981-9433): el Tribunal no fija el catálogo de servicios esenciales, sino el límite de las garantías, entre las que enumera «la imposibilidad de que las garantías en cuestión vacíen de contenido el derecho de huelga».


### Artículo 29

#### Interpretación · [CE 29.1] · `def derechoDePeticion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2647`
- **Decisión:** el texto dice «todos los españoles», pero la titularidad del derecho no se reserva a los españoles. El art. 13.1 CE remite a lo que establezcan los tratados y la ley para el ejercicio de los derechos por los extranjeros, y el art. 1.1 de la LO 4/2001, que desarrolla el art. 29, reconoce el derecho a «toda persona natural o jurídica, prescindiendo de su nacionalidad». El catálogo lo recoge con `titular := .personasFisicasYJuridicas`, que es el titular que la ley orgánica nombra.
- **Caso:** una asociación de residentes ecuatorianos presenta por escrito una petición al ayuntamiento: el modelo la tiene por titular del art. 29.1 y no la excluye por no ser española, ni por ser persona jurídica. / un guardia civil que firma una petición colectiva incumple el art. 29.2 y el modelo lo detecta por la vía; qué forma exacta ha de tener su petición individual lo decide la LO 11/2007, y el modelo no lo comprueba.
- **Fuente:** LO 4/2001, de 12 de noviembre, reguladora del Derecho de Petición, art. 1.1 (https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090): «Toda persona natural o jurídica, prescindiendo de su nacionalidad, puede ejercer el derecho de petición, individual o colectivamente»; CE 13.1; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29). / LO 4/2001, art. 1.2, que figura «Sin contenido» por la disposición final 3 de la LO 9/2011, de 27 de julio (https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090); Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29).

#### Simplificación · [CE 29.1] · `def derechoDePeticion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2647`
- **Decisión:** el apartado 2 de la LO 4/2001, que sometía la petición de los militares a su legislación específica, quedó sin contenido por la disposición final 3 de la LO 9/2011, de modo que esa regla vive hoy en la LO 9/2011, art. 16, y en la LO 11/2007, art. 13. El modelo no reproduce esas leyes: conserva la única regla que el art. 29.2 fija por sí mismo, la prohibición de la petición colectiva, que ya recoge `ViaDePeticion`.
- **Caso:** una asociación de residentes ecuatorianos presenta por escrito una petición al ayuntamiento: el modelo la tiene por titular del art. 29.1 y no la excluye por no ser española, ni por ser persona jurídica. / un guardia civil que firma una petición colectiva incumple el art. 29.2 y el modelo lo detecta por la vía; qué forma exacta ha de tener su petición individual lo decide la LO 11/2007, y el modelo no lo comprueba.
- **Fuente:** LO 4/2001, de 12 de noviembre, reguladora del Derecho de Petición, art. 1.1 (https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090): «Toda persona natural o jurídica, prescindiendo de su nacionalidad, puede ejercer el derecho de petición, individual o colectivamente»; CE 13.1; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29). / LO 4/2001, art. 1.2, que figura «Sin contenido» por la disposición final 3 de la LO 9/2011, de 27 de julio (https://www.boe.es/buscar/act.php?id=BOE-A-2001-21090); Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29).

#### Simplificación · [CE 29.2] · `inductive ViaDePeticion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2570`
- **Decisión:** el apartado remite la petición de los miembros de las Fuerzas o Institutos armados y de los Cuerpos sometidos a disciplina militar «a lo dispuesto en su legislación específica». El modelo no reproduce esa legislación: reduce cada vía a la única regla que el apartado fija por sí mismo —sólo cabe la petición individual—, que es también la que hoy dicen la LO 9/2011, art. 16, para las Fuerzas Armadas, y la LO 11/2007, art. 13, para la Guardia Civil. Lo que la legislación específica añada sobre formas y destinatarios queda fuera, porque el art. 29.2 no lo fija.
- **Caso:** un guardia civil que presenta una petición individual por escrito ante su Dirección General entra en la vía que el modelo admite; si la firma junto con otros compañeros como petición colectiva, no.
- **Fuente:** CE 29.2; Sinopsis del art. 29 (https://constitucion.congreso.es/detalle-articulo?numero=29), que recoge el art. 13 de la LO 11/2007, de 22 de octubre, reguladora de los derechos y deberes de los miembros de la Guardia Civil, y el art. 16 de la LO 9/2011, de 27 de julio, de derechos y deberes de los miembros de las Fuerzas Armadas: «El militar podrá ejercer el derecho de petición sólo individualmente».


### Artículo 30

#### Interpretación · [CE 30.2] · `structure ServicioMilitar`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2684`
- **Decisión:** la ley que el apartado llama es la ordinaria, no la orgánica. La objeción de conciencia está en la Sección 2.ª y el Tribunal Constitucional declara que, aun en la hipótesis de estimarla fundamental, no está sujeta a reserva de ley orgánica. Su tutela es la del art. 53.2 por el recurso de amparo —la LOTC, art. 41.1, lo extiende expresamente a la objeción de conciencia del art. 30—, pero no por el procedimiento preferente y sumario, que el art. 53.2 reserva a los derechos de los arts. 14 a 29.
- **Caso:** una ley ordinaria que regule la objeción de conciencia con garantías cumple el apartado; exigirle rango orgánico sobraría, y negarle el amparo constitucional faltaría, porque el art. 30.2 entra en el recurso aunque no en el procedimiento preferente y sumario. / un ciudadano llamado a filas hoy no tiene obligación de incorporarse, porque la prestación del servicio militar está suspendida desde el 31 de diciembre de 2001; eso no lo decide el art. 30.2, que no prohíbe el servicio militar, sino la disposición adicional decimotercera de la Ley 17/1999.
- **Fuente:** STC 160/1987, de 27 de octubre, FJ 2 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-25336): «el derecho a la objeción de conciencia, aun en la hipótesis de estimarlo fundamental, no está sujeto a la reserva de Ley Orgánica», y el art. 53.2 le otorga «la protección del recurso de amparo»; LOTC, art. 41.1 (https://www.boe.es/buscar/act.php?id=BOE-A-1979-23709), que lo hace susceptible de amparo; Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30). / Ley 17/1999, de 18 de mayo, de Régimen del Personal de las Fuerzas Armadas, disposición adicional decimotercera; Real Decreto 247/2001, de 9 de marzo, por el que se adelanta la suspensión de la prestación del servicio militar; Real Decreto 342/2001, de 4 de abril, por el que se suspende la prestación social sustitutoria del servicio militar (https://www.boe.es/buscar/doc.php?id=BOE-A-2001-7421); Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que sitúa la supresión del servicio militar obligatorio en la Ley 17/1999.

#### Simplificación · [CE 30.2] · `structure ServicioMilitar`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2684`
- **Decisión:** el servicio militar obligatorio está suspendido, y con él la prestación social sustitutoria, de modo que el modelo describe el deber tal como lo escribe la Constitución y no como lo deja la legislación vigente. La suspensión es obra de la ley y de dos reglamentos que la adelantan: la disposición adicional decimotercera de la Ley 17/1999 la fijó en el 31 de diciembre de 2002, el Real Decreto 247/2001 la adelantó al 31 de diciembre de 2001 y el Real Decreto 342/2001 suspendió la prestación social sustitutoria. Es una decisión de rango legal, no constitucional: el art. 30.2 sigue diciendo lo que dice y una ley posterior podría reactivar el deber.
- **Caso:** una ley ordinaria que regule la objeción de conciencia con garantías cumple el apartado; exigirle rango orgánico sobraría, y negarle el amparo constitucional faltaría, porque el art. 30.2 entra en el recurso aunque no en el procedimiento preferente y sumario. / un ciudadano llamado a filas hoy no tiene obligación de incorporarse, porque la prestación del servicio militar está suspendida desde el 31 de diciembre de 2001; eso no lo decide el art. 30.2, que no prohíbe el servicio militar, sino la disposición adicional decimotercera de la Ley 17/1999.
- **Fuente:** STC 160/1987, de 27 de octubre, FJ 2 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-25336): «el derecho a la objeción de conciencia, aun en la hipótesis de estimarlo fundamental, no está sujeto a la reserva de Ley Orgánica», y el art. 53.2 le otorga «la protección del recurso de amparo»; LOTC, art. 41.1 (https://www.boe.es/buscar/act.php?id=BOE-A-1979-23709), que lo hace susceptible de amparo; Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30). / Ley 17/1999, de 18 de mayo, de Régimen del Personal de las Fuerzas Armadas, disposición adicional decimotercera; Real Decreto 247/2001, de 9 de marzo, por el que se adelanta la suspensión de la prestación del servicio militar; Real Decreto 342/2001, de 4 de abril, por el que se suspende la prestación social sustitutoria del servicio militar (https://www.boe.es/buscar/doc.php?id=BOE-A-2001-7421); Sinopsis del art. 30 (https://constitucion.congreso.es/detalle-articulo?numero=30), que sitúa la supresión del servicio militar obligatorio en la Ley 17/1999.

#### Interpretación · [CE 30.4] · `structure DeberesDeEmergencia`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2762`
- **Decisión:** el apartado dice «mediante ley» y con eso basta la ley ordinaria, porque la Sección 2.ª no está sujeta a reserva orgánica; pero el decreto-ley no vale, aunque tenga rango de ley, porque el art. 86.1 le prohíbe afectar «a los derechos, deberes y libertades de los ciudadanos regulados en el Título I» y los deberes de emergencia son precisamente deberes de ese Título. El modelo lo comprueba con `TipoNorma.satisfaceReservaDeLey` y excluyendo el decreto-ley.
- **Caso:** un real decreto-ley que impone a los vecinos de una comarca la obligación de permanecer en sus domicilios ante una catástrofe no es la norma del art. 30.4, aunque concurra el supuesto; una ley ordinaria que imponga el mismo deber, sí, y un reglamento, no.
- **Fuente:** CE 30.4 y 86.1; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), sobre el límite material del decreto-ley en los derechos, deberes y libertades del Título I; LO 4/1981, art. 11.b (fuentes/es/BOE-A-1981-12774.md), que es la habilitación propia del estado de alarma para los deberes de emergencia.


### Artículo 31

#### Interpretación · [CE 31.3] · `structure PrestacionPublica`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2875`
- **Decisión:** el apartado no impone que una ley regule la prestación en todos sus extremos, pero tampoco se satisface con una ley que se limite a habilitar al reglamento. La reserva es relativa: la ley ha de crear la prestación y fijar sus elementos esenciales —los que configuran su identidad—, y el reglamento puede colaborar en su desarrollo en términos de subordinación y complemento. Por eso el modelo separa dos preguntas: si hay ley (`arregloALaLey`) y si esa ley fija los elementos esenciales (`leyFijaLosElementosEsenciales`). Una ley meramente habilitatoria responde que sí a la primera y que no a la segunda, y no basta.
- **Caso:** una ley que crea una tasa por expedición de certificados, define el hecho imponible y fija la cuantía, dejando al reglamento el procedimiento de liquidación, cumple el art. 31.3; una ley que sólo autoriza al Gobierno a fijar las contraprestaciones de los servicios y deja el supuesto de hecho y la cuantía al reglamento no lo cumple, aunque haya ley.
- **Fuente:** Sinopsis del art. 31 (https://constitucion.congreso.es/detalle-articulo?numero=31): «la reserva de ley no es, como ha señalado el Tribunal Constitucional, de carácter absoluto»; «la reserva no afecta por igual a todos los elementos integrantes del tributo (SSTC 221/1992 y 185/1995), y sí a la creación ex-novo de un tributo y a la modificación de los elementos esenciales o configuradores de su identidad», admitiéndose la colaboración del reglamento «en términos de subordinación, desarrollo y complementariedad»; Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133), que ancla la reserva en el art. 133.1.


### Artículo 32

#### Simplificación · [CE 32.1] [CE 24] [CE 32] [CE 66] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el capítulo no las define. Lo mismo pasa con «plena igualdad jurídica» en el matrimonio (art. 32.1), que se registra como dato booleano.
- **Caso:** un procedimiento en el que no se notifica a una parte frente a otro en el que se notifica bien: el primero cae en indefensión y el segundo no.
- **Fuente:** Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que describe la indefensión como cláusula de cierre con carácter sustantivo y exige causación judicial (STC 40/2002), y Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que habla de igualdad jurídica entre los cónyuges (Código Civil, art. 66).

#### Interpretación · [CE 32.1] [CE 32] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena.
- **Caso:** dos hombres se casan: el modelo no lo rechaza por el art. 32.
- **Fuente:** Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que explica que la mención del hombre y la mujer es una garantía contra la discriminación de la esposa y que la STC 198/2012 avaló la constitucionalidad del matrimonio entre personas del mismo sexo.

#### Interpretación · [CE 32.1] [CE 32] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 32.1 comprende tanto el derecho a contraer matrimonio como la libertad de no contraerlo, y el modelo no las distingue: `matrimonio` registra el derecho con su titular y no lleva dato de si se contrae. La ley puede además atribuir consecuencias distintas al matrimonio y a la convivencia extramatrimonial sin vulnerar el apartado.
- **Caso:** dos personas que conviven sin casarse no ejercen el derecho del art. 32.1 y la ley puede negarles los efectos del matrimonio —la pensión de viudedad, por ejemplo— sin discriminación.
- **Fuente:** STC 198/2012, FJ 11, recogida por la Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32): «el derecho a contraer matrimonio, o a no contraerlo, se limita a asegurar la capacidad de elección pero no a asegurar los mismos efectos».

#### Interpretación · [CE 32.2] · `structure RegulacionDelMatrimonio`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:2976`
- **Decisión:** el apartado remite cada una de las cinco materias a la ley, pero no a cualquier ley. La regulación del matrimonio es «legislación civil» del Estado (art. 149.1.8.ª), así que no puede asumirla una ley autonómica, y la ordinaria basta: la Ley 13/2005, que reformó el Código Civil en materia del derecho a contraer matrimonio, es ley ordinaria, y la STC 198/2012 la enjuició sin pedirle rango orgánico. Las cinco materias se modelan por separado para poder comprobar cuál de ellas regula una norma que no es ley del Estado.
- **Caso:** una ley autonómica que fijara la edad para contraer matrimonio en su territorio no cumple el apartado, ni un reglamento que la fijara; una ley ordinaria del Estado que la fije, sí.
- **Fuente:** Sinopsis del art. 32 (https://constitucion.congreso.es/detalle-articulo?numero=32), que cita la STC 198/2012, FJ 10 y 11, sobre la constitucionalidad de la Ley 13/2005, de 1 de julio; CE 32.2 y 149.1.8.ª.


### Artículo 33

#### Interpretación · [CE 33.2] [CE 33] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido por la función social. La reserva se relativiza en la propiedad, de modo que un reglamento puede colaborar con la ley, pero no sustituirla.
- **Caso:** un reglamento que, sin ley, limita el uso de una finca por «función social» no vale; si la ley fija el marco y el reglamento lo completa, sí.
- **Fuente:** Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que cita la STC 37/1987 contra toda operación de deslegalización de la materia.

#### Simplificación · [CE 33.3] [CE 33] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** `PrivacionDeBienes.indemnizacion` comprueba que se abone una indemnización, no que su cuantía guarde proporción con el valor del bien privado: el modelo no lleva precios ni valores, así que no puede medir el «proporcional equilibrio» que el Tribunal exige entre uno y otra, y una indemnización simbólica pasa el filtro.
- **Caso:** un euro de indemnización por una finca de gran valor no se detecta como incumplimiento del art. 33.3, aunque un jurista lo tendría por contrario al precepto.
- **Fuente:** Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que recoge que la indemnización «debe corresponder con el valor económico del bien o derecho expropiado, siendo por ello preciso que entre este y la cuantía de la indemnización exista un proporcional equilibrio», y lo atribuye a la STC 166/1986, FJ 13.

#### Interpretación · [CE 33.3] [CE 33] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 33.3 no exige el pago previo. El apartado pide causa justificada, indemnización y conformidad con las leyes, pero no fija el orden entre privar e indemnizar, y el Tribunal Constitucional ha declarado expresamente que no reclama el pago anticipado. El modelo no tiene dato temporal en `PrivacionDeBienes`, así que no distingue una expropiación que paga antes de ocupar de la que paga después.
- **Caso:** una expropiación urgente que ocupa el bien y abona después el precio no incumple el art. 33.3 por ese solo orden; una privación sin indemnización, aunque se pagara antes, sí.
- **Fuente:** STC 166/1986, de 19 de diciembre, FJ 13 (https://www.boe.es/buscar/doc.php?id=BOE-T-1987-161): «el art. 33.3 de la Constitución no exige el previo pago de la indemnización»; Sinopsis del art. 33 (https://constitucion.congreso.es/detalle-articulo?numero=33), que glosa esa doctrina.


### Artículo 34

#### Simplificación · [CE 34.2] [CE 22.5] · `def fundacionIlicita`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3141`
- **Decisión:** el art. 34.2 remite sólo los apartados 2 y 4 del art. 22, no el 5, de modo que la prohibición de asociaciones secretas y de carácter paramilitar ([CE 22.5]) no alcanza a las fundaciones por esta vía: por eso `fundacionIlicita` mira únicamente los fines o medios tipificados como delito. El carácter secreto o paramilitar no entra en la ilicitud de la fundación; su reacción no está en la remisión, sino en la ley —causas de extinción del art. 31.f de la Ley 50/2002— y, cuando la ley la establece, por resolución judicial motivada (art. 32.3), que es lo que el art. 22.4 remitido exige.
- **Caso:** dos fundaciones paramilitares, una con fines delictivos y otra sin ellos. La primera es ilícita por el art. 22.2 remitido —no por su carácter paramilitar— y la segunda no es ilícita en los términos del art. 34.2, por mucho que su carácter paramilitar sea el que el art. 22.5 prohíbe en las asociaciones.
- **Fuente:** CE 34.2 y 22.5; LO 1/2002 (BOE-A-2002-5852), art. 2.8; Ley 50/2002, de 26 de diciembre, de Fundaciones, arts. 31.f y 32.


### Artículo 35

#### Simplificación · [CE 35.1] · `structure Remuneracion`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3210`
- **Decisión:** el modelo reduce «suficiente para satisfacer sus necesidades y las de su familia» a un solo dato booleano y no lleva cuantías, de modo que no puede medir qué remuneración basta ni comprobar que la familia del trabajador quede cubierta. La cuantía no la fija la Constitución: la determinan el salario mínimo interprofesional que aprueba la ley y los salarios que fijan los convenios colectivos.
- **Caso:** un salario que cubre al trabajador pero deja por debajo del umbral de pobreza a sus dos hijos pasa el filtro del modelo, aunque un jurista dudaría de que sea «suficiente» en el sentido del apartado.
- **Fuente:** Sinopsis del art. 35 (https://constitucion.congreso.es/detalle-articulo?numero=35), que subraya la referencia expresa a la prohibición de discriminación salarial por razón de sexo, en coherencia con el art. 14; Estatuto de los Trabajadores, texto refundido aprobado por el Real Decreto Legislativo 2/2015, de 23 de octubre, arts. 26 y 27, sobre el salario y el salario mínimo interprofesional.

#### Interpretación · [CE 35.1] · `def trabajo`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3249`
- **Decisión:** el apartado dice «todos los españoles», pero la titularidad de los derechos del trabajo alcanza también a los extranjeros una vez contratados: la nacionalidad sólo pesa en el momento del acceso. Por eso el catálogo lo registra con `titular := .trabajadores` y no con `.espanoles`, y por eso `trabajo` no aparece entre los derechos que el capítulo reserva a los españoles.
- **Caso:** un trabajador marroquí con contrato en vigor reclama la remuneración del art. 35.1 o la promoción interna: es titular del derecho igual que un compañero español; la diferencia de trato por nacionalidad sólo cabe, si cabe, al contratarlo.
- **Fuente:** Sinopsis del art. 35 (https://constitucion.congreso.es/detalle-articulo?numero=35): la titularidad «corresponderá por igual a nacionales y extranjeros una vez que ya se haya producido la contratación (SSTC 107/1984 y 150/1994)», de modo que la ciudadanía «únicamente tendrá relevancia en el momento del acceso»; CE 13.1.

#### Interpretación · [CE 35.2] · `structure EstatutoDeLosTrabajadores`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3267`
- **Decisión:** el apartado pide «ley», no una ley orgánica: basta la ordinaria, y el decreto legislativo sirve porque su producto tiene rango de ley —el vigente Estatuto de los Trabajadores es el texto refundido aprobado por el Real Decreto Legislativo 2/2015—. La ley ha de ser del Estado: la «legislación laboral» es competencia exclusiva suya por el art. 149.1.7.ª, sin perjuicio de la ejecución autonómica, de modo que una ley de la Comunidad no puede aprobar el estatuto.
- **Caso:** el texto refundido del Estatuto de los Trabajadores aprobado por decreto legislativo cumple el apartado, aunque no sea ley formal; una ley autonómica que aprobara un estatuto de los trabajadores para su territorio, no; un reglamento que lo sustituyera, tampoco.
- **Fuente:** STC 227/1998, recogida por la Sinopsis del art. 35 (https://constitucion.congreso.es/detalle-articulo?numero=35): el precepto «no se limita a configurar una reserva de ley, sino que, al deferir al legislador la normación de un régimen jurídico específico para los trabajadores, le encomienda simultáneamente la tarea de acotar [...] un determinado sector social»; CE 149.1.7.ª («legislación laboral; sin perjuicio de su ejecución por los órganos de las Comunidades Autónomas»); Real Decreto Legislativo 2/2015, de 23 de octubre.


### Artículo 37

#### Interpretación · [CE 37.1] · `structure NegociacionColectiva`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3337`
- **Decisión:** la fuerza vinculante del convenio no impone que éste tenga eficacia general. El apartado garantiza que lo pactado obligue a quienes lo pactan, y la ley puede optar por convenios de eficacia general o de eficacia limitada a los afiliados, sin que esa opción agote el precepto ni lo contradiga. Lo que el apartado sí exige es que la garantía venga de una ley del Estado: la «legislación laboral» es competencia exclusiva suya por el art. 149.1.7.ª.
- **Caso:** un convenio de empresa que sólo obliga a los afiliados al sindicato firmante tiene fuerza vinculante para ellos y no incumple el art. 37.1 por no obligar a toda la plantilla; una ley autonómica que pretendiera garantizar por sí la negociación colectiva, en cambio, no es la ley del apartado.
- **Fuente:** STC 73/1984, recogida por la Sinopsis del art. 37 (https://constitucion.congreso.es/detalle-articulo?numero=37): la «legítima opción legislativa en favor de un Convenio Colectivo dotado de eficacia personal general [...] en todo caso no agota la virtualidad del precepto constitucional»; CE 37.1 y 149.1.7.ª; Estatuto de los Trabajadores, título III.

#### Interpretación · [CE 37.2] · `structure RegulacionDelConflictoColectivo`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:3392`
- **Decisión:** el derecho de conflicto colectivo no es el derecho de huelga. El constituyente reconoció la huelga como derecho fundamental autónomo en el art. 28 y situó el cierre patronal y las demás medidas de conflicto en el art. 37.2, sin que el ordenamiento se funde en una paridad de armas entre empresarios y trabajadores: el régimen jurídico de una y otras figuras es distinto a propósito. La norma que lo regule ha de ser ley del Estado, y los servicios esenciales son los que atienden bienes e intereses constitucionalmente protegidos, no toda actividad que el público eche de menos.
- **Caso:** una ley ordinaria del Estado que garantice los servicios esenciales en el conflicto colectivo cumple el apartado; un reglamento que los fijara sin ley, no; una huelga no se mide con el mismo rasero que un cierre patronal, porque sólo la primera es derecho fundamental del art. 28.
- **Fuente:** STC 11/1981, de 8 de abril, FJ 18 (https://www.boe.es/buscar/doc.php?id=BOE-T-1981-9433): el ordenamiento «no se funda en el principio [...] de la igualdad de armas, de la paridad en la lucha», y el constituyente «ha reconocido la huelga como un derecho fundamental autónomo en el art. 28, mientras que ha incluido el “lock-out” entre las medidas generales de conflicto en el art. 37»; STC 26/1981, recogida por la Sinopsis del art. 37 (https://constitucion.congreso.es/detalle-articulo?numero=37), que define los servicios esenciales por «la naturaleza de los intereses a cuya satisfacción la prestación se endereza», con los derechos fundamentales, las libertades públicas y los bienes constitucionales protegidos.


### Artículo 39

#### Simplificación · [CE 39.2] [CE 41] [CE 49] [CE 39] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** El Capítulo no fija plazos, órganos ni cuantías: los mandatos que no tienen regla comprobable (los catorce apartados de la lista anterior) se registran como no formalizados en lugar de traducirse palabra por palabra. Eso no significa que no tengan eficacia jurídica: la tienen, y la imponen al legislador, pero el modelo solo comprueba lo que tiene un dato. El art. 39.2, el art. 41 y el art. 49 se modelan además con un predicado mínimo, que depende de `Criterios`.
- **Caso:** una ley que prohíbe expresamente la investigación de la paternidad; el modelo la contrasta con el art. 39.2, y una ley que deroga el sistema público de Seguridad Social, con el art. 41.
- **Fuente:** Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39), que dice que los principios no carecen de eficacia jurídica y que imponen obligaciones al legislador, y Sinopsis del art. 49 (https://constitucion.congreso.es/detalle-articulo?numero=49), que los describe como mandato a los poderes públicos.

#### Interpretación · [CE 39.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** Las fórmulas «la ley posibilitará», «se regulará por ley», «la ley establecerá», «en los términos que la ley establezca» y «la ley regulará» se tratan como la misma remisión a la ley.
- **Caso:** «la ley posibilitará» la investigación de la paternidad (art. 39.2): si fuera una remisión más débil que «la ley regulará», bastaría con no impedirla, y el modelo la trata igual que las demás.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 39.2] [CE 14] [CE 49.1] [CE 49.2] [CE 41] [CE 39] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** Cuatro apartados se formalizan solo en parte. El art. 39.2, solo en su remisión a la ley: la protección integral de hijos y madres y la igualdad con independencia de la filiación son proclamación, salvo el trato peyorativo por el origen de la filiación, que se contrasta con el motivo «nacimiento» del art. 14. El art. 49.1, solo en su remisión a la ley: el ejercicio de los derechos del Título por las personas con discapacidad «en condiciones de libertad e igualdad reales y efectivas» no fija criterio. El art. 49.2, solo en su remisión a la ley: el fomento de la participación de las organizaciones y la atención a mujeres y menores con discapacidad quedan como mandato. El art. 41, con un predicado mínimo sobre el mantenimiento del régimen público de Seguridad Social, que es su núcleo indisponible.
- **Caso:** una ley que deroga el sistema público de Seguridad Social: el modelo no la tachaba y ahora la declara contraria al art. 41, porque el precepto impone mantener el sistema aunque la suficiencia de las prestaciones quede a la discrecionalidad del legislador.
- **Fuente:** Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que con la STC 91/2019 describe una obligación de establecer o mantener un sistema protector con un núcleo indisponible, y Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39), que considera incompatible con el orden constitucional cualquier trato peyorativo fundado en el origen de la filiación.

#### Criterio · [CE 39.2] [CE 41] [CE 49] [CE 39] · `Criterios.losPrincipiosImponenObligaciones`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:134`
- **Bifurcación:** `true` = sí, no son normas sin contenido y su incumplimiento se contrasta (lectura adoptada por defecto); `false` = se registran como mandatos sin regla y nada se les opone. Solo afecta al art. 39.2; los arts. 41, 49 y 51 no cambian.
- **Lectura por defecto:** `true`
- **Caso:** una ley que prohíbe expresamente la investigación de la paternidad: con `true` no cumple el art. 39.2 y con `false` queda sin contraste.
- **Fuente:** Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39), que afirma que los principios no carecen de eficacia jurídica y que imponen obligaciones al legislador.

#### Interpretación · [CE 39.2] [CE 43.2] [CE 46] [CE 49.1] [CE 49.2] [CE 51.2] [CE 51.3] [CE 52] · `def MateriaRemitida.CumplidaPor`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:206`
- **Decisión:** la ley penal del art. 46 ha de ser del Estado, porque la legislación penal es competencia exclusiva suya (art. 149.1.6): una ley autonómica no puede atender esa remisión.
- **Caso:** una Comunidad Autónoma aprueba una ley que sanciona penalmente la destrucción de bienes culturales: no cumple la remisión del art. 46, y el Código Penal, que es ley orgánica del Estado, sí.
- **Fuente:** texto del art. 149.1.6 de la Constitución, que atribuye al Estado la legislación penal; la Sinopsis del art. 46 (https://constitucion.congreso.es/detalle-articulo?numero=46) concreta la garantía penal en los arts. 321 a 324 del Código Penal y no excluye la ley autonómica.


### Artículo 41

#### Simplificación · [CE 41] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El contenido prestacional de los derechos (cuantía de las pensiones, número de centros, salario mínimo) no se modela: el catálogo registra el derecho, su titular y su ubicación, y las reglas modeladas son las que el texto fija como condición.
- **Caso:** la cuantía de una pensión mínima no es una regla constitucional comprobable; la fija cada ley, y el modelo solo comprueba que la fije una ley.
- **Fuente:** Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que califica las prestaciones de estricta configuración legal y cita la STC 65/1987.

#### Criterio · [CE 41] · `Criterios.el41TieneNucleoIndisponible`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:120`
- **Bifurcación:** `true` = sí, la garantía institucional del precepto lo hace indisponible (lectura adoptada por defecto); `false` = el precepto es un mandato sin predicado y el modelo no tacha la ley que lo deroga.
- **Lectura por defecto:** `true`
- **Caso:** una ley que suprime el sistema público de Seguridad Social y deja solo seguros privados: con `true` es contraria al art. 41 y con `false` el modelo no la contrasta.
- **Fuente:** Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que con la STC 91/2019, FJ 5, describe una obligación de establecer o mantener un sistema protector con un «núcleo o reducto indisponible» para el legislador (STC 32/1981, FJ 3) y que ha de conservarse «en términos recognoscibles» (SSTC 26/1987, FJ 4, y 76/1988, FJ 4). Esa es la bifurcación: que el régimen subsista. La suficiencia de las prestaciones es otra línea, la que el modelo deja al legislador (SSTC 65/1987, 77/1995, 197/2003, 51/2006, 156/2014, 91/2019 FJ 6, 74/2020 y 172/2021).

#### Simplificación · [CE 41] · `def RegimenDeSeguridadSocial.conforme`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:381`
- **Decisión:** solo se comprueba que subsista un régimen público, no que se conserve «en términos recognoscibles»: el modelo mira si hay régimen público y no contrasta su alcance, su extensión subjetiva ni su contenido protector.
- **Caso:** una ley que mantiene el régimen público pero deja fuera de él a los funcionarios o suprime la cobertura de desempleo sigue cumpliendo el art. 41 en el modelo, mientras que una que deja el sistema solo en manos de aseguradoras privadas no lo cumple.
- **Fuente:** SSTC 26/1987, FJ 4, 76/1988, FJ 4, y 91/2019, FJ 5, que exigen que la garantía institucional se conserve «en términos recognoscibles» (Sinopsis del art. 41, https://constitucion.congreso.es/detalle-articulo?numero=41).


### Artículo 51

#### Simplificación · [CE 51.2] [CE 51] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** El art. 51.2 se formaliza solo en su remisión a la ley; la audiencia de las organizaciones de consumidores en las cuestiones que les afecten no fija por sí misma ningún procedimiento.
- **Caso:** dos leyes distintas con una audiencia a las asociaciones de consumidores de 10 y de 30 días: ambas cumplen el art. 51.2, porque la Constitución no fija el plazo.
- **Fuente:** Sinopsis del art. 51 (https://constitucion.congreso.es/detalle-articulo?numero=51), que lee la fórmula «en los términos que la ley establezca» como remisión al legislador ordinario.


### Artículo 53

#### Interpretación · [CE 53.1] [CE 53.2] [CE 53.3] [CE 47] [CE 53] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** Nada de este Capítulo vincula con arreglo al art. 53.1 ni tiene el amparo del art. 53.2: son principios que informan la legislación y solo se alegan según las leyes que los desarrollen (art. 53.3).
- **Caso:** una persona pide amparo ante el Tribunal Constitucional por no tener vivienda digna (art. 47): no tiene amparo, porque el principio rector no está en el art. 53.2.
- **Fuente:** Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que limita la alegación a la jurisdicción ordinaria y según las leyes de desarrollo, y cita la STC 19/1982 para decir que no son normas sin contenido.

#### Interpretación · [CE 53.1] [CE 53.2] [CE 53.3] [CE 54] [CE 153] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** el texto dice «sólo por ley» sin decir qué normas cuentan, y no excluye de la reserva ni al decreto legislativo ni a la ley autonómica: el art. 82.1 llama «normas con rango de ley» a lo que produce la delegación, y el art. 161.1.a enjuicia por la vía de la ley las «disposiciones normativas con fuerza de ley», de las Comunidades Autónomas incluidas ([CE 153.a]). El art. 149.1.1 no recorta esta reserva: reserva al Estado las condiciones básicas que garanticen la igualdad en el ejercicio de los derechos, que no es el régimen general de cada derecho, y lo que de esa competencia se siga lo decide el Título VIII, no el art. 53.1. El único límite que el texto pone es el del decreto-ley: el art. 86.1 le veda los derechos del Título I, y el Tribunal Constitucional solo lo admite respecto de ellos cuando regula aspectos parciales y concretos, sin tocar el régimen general ni sentar sus líneas esenciales (STC 111/1983); por eso `aspectoParcial` solo se exige al decreto-ley.
- **Caso:** una ley que lesiona un derecho del Capítulo segundo se enjuicia por recurso de inconstitucionalidad; el modelo solo registra que ese enjuiciamiento existe. / un Defensor designado por el Gobierno, aunque lo regule una ley orgánica, no es conforme con el art. 54. / un ciudadano a quien se deniega una manifestación acude directamente al Tribunal Constitucional sin haber recurrido ante los tribunales: el amparo no es admisible. / con 210 diputados y 133 senadores de 265 no queda designado en la primera votación y sí en la segunda; con 190 diputados no queda designado en ninguna. / el texto refundido de la Ley del Suelo (RDLeg 7/2015), decreto legislativo, regula válidamente la propiedad del art. 33, y una ley autonómica que ordena el ejercicio de un derecho en su territorio, también; un decreto-ley que cambia el procedimiento de un recurso para un supuesto concreto regula válidamente —aspecto parcial—, y otro que reordena con carácter general el derecho a la tutela judicial efectiva no. / un objetor de conciencia puede acudir al amparo, pero no tiene el procedimiento preferente y sumario del art. 53.2.
- **Fuente:** texto del art. 53.1, que se remite expresamente al art. 161.1.a. * El art. 54 se formaliza con los datos que el precepto nombra —norma reguladora, designación por las Cortes, condición de alto comisionado, supervisión de la Administración y deber de dar cuenta—; son datos del caso, no órganos del modelo, y `Defensor.Conforme` comprueba su conjunción. / Sinopsis del art. 54 (https://constitucion.congreso.es/detalle-articulo?numero=54), que describe la institución como encargada de supervisar la actuación administrativa y obligada a dar cuenta a las Cortes mediante informe anual. * El art. 53.2 deja a la ley el procedimiento preferente y sumario y el recurso de amparo: se formaliza a qué preceptos alcanzan, no cómo se tramitan. El «en su caso» del precepto —que el amparo exige agotar la vía judicial previa— lo concreta la ley que lo regula, y se modela tal como ella lo fija: `RecursoDeAmparo.admisible` exige el agotamiento y el plazo de la LOTC (arts. 43.1 y 44.1.a para el agotamiento; 43.2 y 44.2 para los veinte y treinta días). El plazo llega como parámetro, porque lo pone la ley. / LOTC, arts. 43.1, 43.2, 44.1.a y 44.2 (fuentes/es/BOE-A-1979-23709.md), y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que describe el amparo como recurso complementario que requiere el agotamiento de la vía judicial previa. * El art. 54 no fija la mayoría con la que las Cortes designan al Defensor del Pueblo: la fijan los arts. 2.4 y 2.5 de la ley orgánica que lo desarrolla, y el modelo las recibe como parámetros (`mayoriaDeDesignacion`, tres quintos de cada Cámara en la primera votación; y `mayoriaDeSegundaVuelta`, mayoría absoluta del Senado cuando la primera no prospera). / LO 3/1981, del Defensor del Pueblo, arts. 2.4 y 2.5 (fuentes/es/BOE-A-1981-10325.md): la primera votación exige «una votación favorable de las tres quintas partes de los miembros del Congreso» ratificada «por esta misma mayoría del Senado», y, «caso de no alcanzarse las mencionadas mayorías», «una vez conseguida la mayoría de los tres quintos en el Congreso, la designación quedará realizada al alcanzarse la mayoría absoluta del Senado»; la Sinopsis del art. 54 (https://constitucion.congreso.es/detalle-articulo?numero=54) resume solo la primera votación. / Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que remite al art. 86.1 para el decreto-ley y exige ley orgánica para el desarrollo de los derechos fundamentales; CE 53.1, 81.1, 82.1, 86.1, 153.a y 161.1.a; STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826). * El art. 53.2 atribuye el procedimiento preferente y sumario al art. 14 y a la Sección 1.ª del Capítulo segundo. «Este último recurso» se lee como el recurso de amparo solo: la objeción de conciencia del art. 30.2 tiene amparo pero no el procedimiento preferente y sumario. / LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que extiende el amparo a los arts. 14 a 29 y a la objeción de conciencia del art. 30, y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53).

#### Simplificación · [CE 53.1] [CE 161.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** El art. 53.1 remite al art. 161.1.a, que se formaliza con el Título IX y cuyo módulo se importa: aquí solo se registra a qué preceptos alcanza ese enjuiciamiento, no la legitimación ni el procedimiento.
- **Caso:** una ley que lesiona un derecho del Capítulo segundo se enjuicia por recurso de inconstitucionalidad; el modelo solo registra que ese enjuiciamiento existe.
- **Fuente:** texto del art. 53.1, que se remite expresamente al art. 161.1.a.

#### Interpretación · [CE 53.1] [CE 153] [CE 161.1] · `def Regulacion.Valida`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:149`
- **Decisión:** la reserva la cumple cualquier norma con rango de ley —la orgánica y la ordinaria del Estado, el decreto legislativo y la ley autonómica en su ámbito competencial— sin más condición que el contenido esencial; solo el decreto-ley queda limitado a un aspecto parcial. El art. 53.1 no dice «ley estatal» ni distingue la ley de las Cortes de la ley de la Asamblea: la Constitución dota a las disposiciones normativas autonómicas de fuerza de ley ([CE 153.a], [CE 161.1.a]) y llama «normas con rango de ley» a las que produce la delegación del art. 82.1. El art. 149.1.1 no es un límite de esta reserva: reserva al Estado las condiciones básicas que garanticen la igualdad en el ejercicio de los derechos, que no se confunden con el régimen general del derecho, y lo que de esa competencia se siga lo resuelve el Título VIII, que este modelo no formaliza. Queda el decreto-ley, al que el art. 86.1 veda los derechos del Título I y que el Tribunal Constitucional solo admite para aspectos parciales y concretos, sin regular el régimen general ni las líneas esenciales del derecho (STC 111/1983); por eso `aspectoParcial` no se exige más que ahí. La ley orgánica que la Sección 1.ª requiere además la pone el art. 81.1, y la comprueba `CE/Integracion.lean`. Un reglamento no la cumple nunca: la reserva es de materia.
- **Caso:** el texto refundido de la Ley del Suelo (RDLeg 7/2015), que regula la propiedad del art. 33, es una regulación válida; una ley autonómica que ordena el ejercicio del derecho de reunión en su territorio, también; un decreto-ley que fija el importe de una indemnización concreta, también, y otro que reordena el conjunto del derecho a la tutela judicial efectiva, no.
- **Fuente:** Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53); CE 53.1, 81.1, 82.1, 86.1, 149.1.1, 153.a y 161.1.a; STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826); `Nucleo/Fuentes.lean` (`EsLeyEstatal`).

#### Simplificación · [CE 53.2] [CE 168.1] [CE 35] [CE 86.1] [CE 81.1] [CE 14] [CE 86] [CE 81] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:21`
- **Decisión:** Los conjuntos de artículos que el texto nombra con palabras —«derechos fundamentales y libertades públicas», «derechos, deberes y libertades ... del Título I», los amparables del art. 53.2 y la parte protegida del art. 168.1— se declaran aquí una vez (`fundamentales`, `delTituloI`) o se toman del módulo que ya los formaliza (`Nucleo.Derechos.amparo`, `TituloX.Protegido`), y los teoremas los comparan entre sí. No se duplica la definición de ninguno.
- **Caso:** el art. 35 (derecho al trabajo) está dentro del límite del art. 86.1 y fuera de la reserva del art. 81.1; el art. 14 tiene amparo y no está en ninguna de las dos.
- **Fuente:** texto de los arts. 53.2, 81.1, 86.1 y 168.1; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que declara el límite del decreto-ley «un ámbito más amplio que el vedado en el artículo 81» (STC 111/1983).

#### Fricción · [CE 53.2] [CE 86.1] · `theorem el_43_esta_en_el_86_y_no_en_el_53`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:114`
- **Decisión:** [CE 53.2] [CE 86.1] Lo que el art. 86.1 llama derechos del Título I es más amplio que lo que el art. 53.2 declara amparable: los principios rectores del Capítulo tercero están en el Título I y no tienen amparo. El art. 43.1 (protección de la salud) está dentro del límite del decreto-ley y fuera del recurso de amparo, así que la norma que lo regula puede impugnarse por la vía del art. 161.1.a pero la lesión del derecho no da amparo.
- **Caso:** una ley que reduce la protección de la salud del art. 43.1: no hay amparo contra ella, y el decreto-ley que la sustituya está vedado por el art. 86.1 con la lectura por defecto del Título III.
- **Fuente:** LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que limita el amparo a los arts. 14 a 29 y a la objeción de conciencia del art. 30, y Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86).

#### Fricción · [CE 53.2] [CE 81.1] [CE 168.1] · `theorem el_14_esta_en_el_amparo_y_fuera_de_las_otras_dos_listas`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:128`
- **Decisión:** [CE 53.2] [CE 81.1] [CE 168.1] El art. 14 está en el amparo del art. 53.2 —el precepto lo nombra expresamente, fuera de la Sección 1.ª— y no está ni en la reserva de ley orgánica del art. 81.1 ni entre las partes protegidas por el procedimiento agravado del art. 168.1: tres listas que se leen a menudo como la misma y que el texto separa.
- **Caso:** reformar el art. 14 va por el procedimiento ordinario del art. 167 y sin referéndum obligatorio, mientras que la lesión del derecho a la igualdad sí tiene amparo ante el Tribunal Constitucional.
- **Fuente:** texto de los arts. 14, 53.2, 81.1 y 168.1; Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168) y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53).

#### Simplificación · [CE 53.2] [CE 43.1] [CE 53] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** El art. 53.2 deja a la ley el procedimiento preferente y sumario y el recurso de amparo: se formaliza a qué preceptos alcanzan, no cómo se tramitan. El «en su caso» del precepto —que el amparo exige agotar la vía judicial previa— lo concreta la ley que lo regula, y se modela tal como ella lo fija: `RecursoDeAmparo.admisible` exige el agotamiento y el plazo de la LOTC (arts. 43.1 y 44.1.a para el agotamiento; 43.2 y 44.2 para los veinte y treinta días). El plazo llega como parámetro, porque lo pone la ley.
- **Caso:** un ciudadano a quien se deniega una manifestación acude directamente al Tribunal Constitucional sin haber recurrido ante los tribunales: el amparo no es admisible.
- **Fuente:** LOTC, arts. 43.1, 43.2, 44.1.a y 44.2 (fuentes/es/BOE-A-1979-23709.md), y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que describe el amparo como recurso complementario que requiere el agotamiento de la vía judicial previa.

#### Interpretación · [CE 53.2] [CE 14] [CE 30.2] [CE 41.1] [CE 30] [CE 53] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** El art. 53.2 atribuye el procedimiento preferente y sumario al art. 14 y a la Sección 1.ª del Capítulo segundo. «Este último recurso» se lee como el recurso de amparo solo: la objeción de conciencia del art. 30.2 tiene amparo pero no el procedimiento preferente y sumario.
- **Caso:** un objetor de conciencia puede acudir al amparo, pero no tiene el procedimiento preferente y sumario del art. 53.2.
- **Fuente:** LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que extiende el amparo a los arts. 14 a 29 y a la objeción de conciencia del art. 30, y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53).


### Artículo 54

#### Simplificación · [CE 54] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** El art. 54 se formaliza con los datos que el precepto nombra —norma reguladora, designación por las Cortes, condición de alto comisionado, supervisión de la Administración y deber de dar cuenta—; son datos del caso, no órganos del modelo, y `Defensor.Conforme` comprueba su conjunción.
- **Caso:** un Defensor designado por el Gobierno, aunque lo regule una ley orgánica, no es conforme con el art. 54.
- **Fuente:** Sinopsis del art. 54 (https://constitucion.congreso.es/detalle-articulo?numero=54), que describe la institución como encargada de supervisar la actuación administrativa y obligada a dar cuenta a las Cortes mediante informe anual.

#### Simplificación · [CE 54] [CE 2.4] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** El art. 54 no fija la mayoría con la que las Cortes designan al Defensor del Pueblo: la fijan los arts. 2.4 y 2.5 de la ley orgánica que lo desarrolla, y el modelo las recibe como parámetros (`mayoriaDeDesignacion`, tres quintos de cada Cámara en la primera votación; y `mayoriaDeSegundaVuelta`, mayoría absoluta del Senado cuando la primera no prospera).
- **Caso:** con 210 diputados y 133 senadores de 265 no queda designado en la primera votación y sí en la segunda; con 190 diputados no queda designado en ninguna.
- **Fuente:** LO 3/1981, del Defensor del Pueblo, arts. 2.4 y 2.5 (fuentes/es/BOE-A-1981-10325.md): la primera votación exige «una votación favorable de las tres quintas partes de los miembros del Congreso» ratificada «por esta misma mayoría del Senado», y, «caso de no alcanzarse las mencionadas mayorías», «una vez conseguida la mayoría de los tres quintos en el Congreso, la designación quedará realizada al alcanzarse la mayoría absoluta del Senado»; la Sinopsis del art. 54 (https://constitucion.congreso.es/detalle-articulo?numero=54) resume solo la primera votación.

#### Interpretación · [CE 54] · `def AlcanceDelDefensor`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:556`
- **Decisión:** el art. 54 no dice «derechos fundamentales» ni se limita a los amparables; el modelo lee «este Título» como el Título I completo, que es la única lectura que respeta el texto, y la ley orgánica que lo desarrolla lo confirma al hablar de los derechos comprendidos en el Título I.
- **Caso:** una queja por la falta de una política de vivienda (art. 47, principio rector): el Defensor puede actuar según el modelo.
- **Fuente:** texto del art. 54 y LO 3/1981, art. 1 (fuentes/es/BOE-A-1981-10325.md), que lo define como alto comisionado de las Cortes para la defensa de los derechos comprendidos en el Título I de la Constitución.


### Artículo 55

#### Simplificación · [CE 55] [CE 16] [CE 32.3] [CE 17.3] [CE 17] [CE 16.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El alcance de la suspensión no lo fija el art. 55, que dice qué derechos pueden suspenderse y no en qué medida: lo fija la ley de desarrollo. La LO 4/1981 concreta las potestades que habilita la suspensión de cada derecho (arts. 16 a 23: detención de hasta diez días, registros domiciliarios, intervención de comunicaciones, limitaciones a la circulación, suspensión de publicaciones sin censura previa, prohibición de reuniones y de huelgas) y su art. 32.3 añade, para el estado de sitio, la suspensión de las garantías del detenido del art. 17.3. El modelo lo registra en `potestadesPorDerecho`, que no añade potestades al texto constitucional sino que recoge las que la ley habilita.
- **Caso:** declarado el estado de excepción con suspensión del art. 17, la Autoridad gubernativa puede detener hasta diez días (art. 16.1 de la LO 4/1981) con asistencia de abogado; en el estado de sitio podría suspenderse también esa asistencia.
- **Fuente:** LO 4/1981, arts. 16 a 23 y 32.3 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que exige que la suspensión dure el tiempo mínimo indispensable.

#### Simplificación · [CE 55.1] [CE 116] [CE 13] [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El art. 55.1 remite a los estados del art. 116 y a sus «términos previstos en la Constitución». Se toma la declaración del estado como dato de `Coyuntura` y no se formaliza aquí quién la acuerda ni con qué mayoría: eso está en el art. 116 (Título V), al que se enlaza en `suspendidoEnCoyuntura`.
- **Caso:** declarado el estado de alarma, los derechos del art. 55.1 no pueden suspenderse; en excepción o en sitio, sí.
- **Fuente:** LO 4/1981, arts. 13 y 32.1 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que recoge que el estado de alarma no consiente la suspensión de ninguno de esos derechos (STC 148/2021).

#### Interpretación · [CE 55.1] [CE 17] [CE 16.1] [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El art. 55.1 enumera artículos enteros (17, 19, 21) y apartados sueltos (18.2, 18.3, 20.1.a, 20.1.d, 20.5, 28.2, 37.2). Un derecho referido sin apartado (`apartado := none`) es el artículo entero, y la excepción que el art. 55.1 abre en estado de excepción se anuda al apartado 3 y no al artículo: suspender «el artículo 17» en estado de excepción vale para el 17.1, el 17.2 y el 17.4, y no alcanza al 17.3, que solo cede si se le nombra y únicamente en estado de sitio.
- **Caso:** declarado el estado de excepción con suspensión del art. 17, la Autoridad gubernativa puede detener hasta diez días (17.1) y ampliar el plazo de la detención preventiva (17.2), mientras el detenido conserva la información y la asistencia de abogado del 17.3; en estado de sitio el 17.3 sí cede.
- **Fuente:** texto del art. 55.1, LO 4/1981, arts. 16.1 y 32.3 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55).

#### Simplificación · [CE 55.2] [CE 18.3] [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo5.lean:9`
- **Decisión:** El art. 55.2 no fija ni la forma, ni los casos, ni el contenido del control parlamentario o de la intervención judicial: se modelan como requisitos que la ley orgánica debe cumplir.
- **Caso:** una ley orgánica que prevé la suspensión del art. 18.3 para un sospechoso de terrorismo sin intervención de un juez no cumple el art. 55.2.
- **Fuente:** Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55), que exige la necesaria intervención judicial y el adecuado control parlamentario.


### Artículo 56

#### Interpretación · [CE 56.1] [CE 56.2] [CE 56.3] [CE 57.1] [CE 57.2] [CE 57.3] [CE 57.4] [CE 57.5] [CE 58] [CE 59.1] [CE 59.2] [CE 59.3] [CE 59.4] [CE 59.5] [CE 60.1] [CE 60.2] [CE 61.1] [CE 61.2] [CE 62] [CE 63.1] [CE 63.2] [CE 63.3] [CE 64.1] [CE 64.2] [CE 65.1] [CE 65.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** la representación del art. 57.1 opera en todos los niveles. Cada descendiente se sitúa por su ruta en el árbol (la lista de posiciones entre hermanos) y el orden es el lexicográfico sobre esa ruta: la línea anterior —el prefijo— va antes que sus extensiones, y en el primer punto en que dos ramas divergen manda la posición entre hermanos, que es el orden varón/mujer y edad que fija el propio precepto. Quien ha premuerto no hereda, pero su rama ocupa su lugar frente a sus hermanos. `RutasConformes` comprueba que las posiciones de la ruta respetan ese orden. La regla del prefijo se apoya en el texto del art. 57.1 y en la Sinopsis, que la lee como que ningún integrante de una línea posterior es llamado mientras haya descendientes de una línea anterior; la representación en generaciones de más de dos niveles no la trata la Sinopsis y es una extensión por analogía del propio precepto.
- **Caso:** un real decreto de nombramiento de un embajador refrendado por el Ministro de Agricultura: el modelo lo da por válido porque cualquier Ministro vale, mientras que el art. 64.1 pide el competente. / una tutora con cargo político (una ministra) queda excluida por [CE 60.2]; el modelo lo comprueba con los datos de la persona, sin hacer falta un órgano «Tutor». / el modelo da por buena una actuación de la Regente si el dato «actúa en nombre del Rey» viene a `true`, sin saber de dónde sale ese dato; si alguien lo rellena mal, el resultado cambia. / el Rey tiene dos hijas; la mayor ha premuerto y deja un hijo varón: el nieto precede a la hija menor, aunque la hija menor esté viva.
- **Fuente:** Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), que recoge la fórmula «el Presidente del Gobierno y, en su caso, los Ministros competentes» y no da regla alguna para decidir qué Ministro es el competente. * El tutor del art. 60 y el consorte del art. 58 no son órganos: son personas con los datos que el texto les exige, para poder comprobarlos. `FuncionConstitucional` es el catálogo de funciones que el modelo distingue para aplicar el art. 58, no una lista cerrada del texto. / Sinopsis del art. 60 (https://constitucion.congreso.es/detalle-articulo?numero=60), que describe la tutela como figura ad hoc, distinta de la regencia y de las tutelas del Código Civil. * Los datos `Bool` de las estructuras de entrada (arts. 59.5, 62, 63.2, 64 y 65) son datos del caso: el modelo comprueba la conjunción de lo que el precepto exige, sin conectarlos con los módulos que regulan esas materias. / no encontrada en las fuentes admitidas. / texto del art. 57.1 y Sinopsis del art. 57 (https://constitucion.congreso.es/detalle-articulo?numero=57), que describe la prioridad de los nietos sobre padres, tíos y hermanos del Rey fallecido o que abdica.

#### Simplificación · [CE 56.1] · `def preceptoQueLaAtribuye`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:637`
- **Decisión:** quedan fuera las funciones que el texto remite a «las leyes», que no se pueden enumerar aquí, y el nombramiento de los demás miembros del Gobierno del art. 100, que el art. 62.e ya recoge.
- **Caso:** el Rey nombra al Presidente del Tribunal Supremo (123.2) y declara la guerra (63.3): el modelo registra las dos funciones y cita el precepto que atribuye cada una.
- **Fuente:** texto de la Constitución, arts. 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160; Sinopsis del art. 56 (https://constitucion.congreso.es/detalle-articulo?numero=56), que cita como atribuciones expresas los arts. 62 y 63, y además el 65, el 57, el 61.1 y el 64.


### Artículo 57

#### Interpretación · [CE 57.1] · `def precedeEntre`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:246`
- **Decisión:** entre hermanos el orden lo fija el precepto —el varón a la mujer y, en el mismo sexo, la persona de más edad a la de menos— y no el número que la ruta traiga en su último paso. La ruta decide líneas y grados, que es lo que representa; su último paso solo diría la posición entre hermanos, que el texto da por el sexo y la edad. Así, una hija mayor anotada con la ruta `[0]` y un hijo varón con la `[1]` no invierten el llamamiento: hereda el varón, como dice el precepto, y `RutasConformes` sigue delatando que los datos de entrada se contradicen.
- **Caso:** Elena, mujer de 15 años, con ruta `[0]`, y Felipe, varón de 10, con ruta `[1]`: hereda Felipe, aunque su ruta sea posterior; `RutasConformes` lo declara no conforme.
- **Fuente:** CE 57.1 («en el mismo grado, el varón a la mujer, y en el mismo sexo, la persona de más edad a la de menos»), `python3 -I scripts/norma.py articulo 57`.

#### Interpretación · [CE 57.3] · `def via`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:492`
- **Decisión:** el art. 57.1 llama a todos los sucesores de Juan Carlos I, no solo a los descendientes del Rey reinante, así que `l` ha de contener todos los sucesores vivos de la dinastía; extinguida esa lista, deciden las Cortes.
- **Caso:** el Rey reinante no tiene descendientes pero sí un hermano vivo: no deciden las Cortes, hereda el hermano; solo si no queda ningún sucesor de Juan Carlos I pasan a decidir las Cortes.
- **Fuente:** Sinopsis del art. 57 (https://constitucion.congreso.es/detalle-articulo?numero=57), que señala que los llamamientos del art. 57.1 no vienen limitados y que por eso el apartado 3 es de muy improbable activación, y texto del art. 57.1.

#### Interpretación · [CE 57.4] · `def ExcluidoPorMatrimonio`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:530`
- **Decisión:** el texto exige la prohibición de ambos («del Rey y de las Cortes Generales»). La exclusión de los descendientes la aplica `ExcluidoEnLaRama`, no este predicado.
- **Caso:** el Rey prohíbe un matrimonio y las Cortes no: el heredero que se casa no queda excluido.
- **Fuente:** Sinopsis del art. 57 (https://constitucion.congreso.es/detalle-articulo?numero=57), que exige el concurso de ambas voluntades.


### Artículo 59

#### Criterio · [CE 59.1] [CE 60.1] [CE 59] · `Criterios.madreAntesQueElPadre`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:86`
- **Bifurcación:** `false` = se prefiere al padre (convención del modelo, no lectura del texto) y `true` = se prefiere a la madre. El orden en que el precepto menciona «el padre o la madre» es el de la enumeración y no fija preferencia: ni la Sinopsis ni la jurisprudencia constitucional resuelven cuál de los dos entra, así que el `false` por defecto es una elección del modelo, no una consecuencia del texto.
- **Lectura por defecto:** `false`
- **Caso:** el padre y la madre del Rey menor viven y son mayores de edad: quién ejerce la Regencia depende del criterio.
- **Fuente:** Sinopsis del art. 59 (https://constitucion.congreso.es/detalle-articulo?numero=59), que nombra «el padre o la madre» sin fijar orden ni preferencia; no encontrada en las fuentes admitidas ninguna que decida entre los dos.

#### Simplificación · [CE 59.5] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** Los datos `Bool` de las estructuras de entrada (arts. 59.5, 62, 63.2, 64 y 65) son datos del caso: el modelo comprueba la conjunción de lo que el precepto exige, sin conectarlos con los módulos que regulan esas materias.
- **Caso:** el modelo da por buena una actuación de la Regente si el dato «actúa en nombre del Rey» viene a `true`, sin saber de dónde sale ese dato; si alguien lo rellena mal, el resultado cambia.
- **Fuente:** no encontrada en las fuentes admitidas.


### Artículo 60

#### Criterio · [CE 60.1] [CE 60] · `Criterios.testamentarioInvalidoCuentaComoNoNombrado`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:99`
- **Bifurcación:** `true` = sí, y el llamamiento pasa al padre o a la madre (lectura adoptada por defecto); `false` = el testamento sí lo nombró, de modo que no se llama al progenitor y, en su defecto, nombran las Cortes Generales.
- **Lectura por defecto:** `true`
- **Caso:** el Rey difunto nombró tutor en su testamento a un tío de 17 años: con `true` pasa al padre o a la madre viudos y con `false` nombran las Cortes Generales.
- **Fuente:** texto del art. 60.1, «si no lo hubiese nombrado», y Sinopsis del art. 60 (https://constitucion.congreso.es/detalle-articulo?numero=60), que describe los requisitos del tutor testamentario pero no qué ocurre si el nombrado no los cumple.

#### Interpretación · [CE 60.1] · `def Tutela.candidatos`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:1107`
- **Decisión:** el texto dice «si no lo hubiese nombrado»; el modelo lee que un tutor testamentario que no reúne los requisitos del precepto no es tutor y el llamamiento pasa al siguiente. La otra lectura —que el testamento sí lo nombró y el llamamiento va directo a las Cortes— se obtiene con `Criterios.testamentarioInvalidoCuentaComoNoNombrado`. El orden entre el padre y la madre lo decide `Criterios.madreAntesQueElPadre`, el mismo criterio del art. 59.1.
- **Caso:** el Rey difunto nombró tutor en su testamento a un tío de 17 años: con la lectura adoptada entra el padre viudo; con la literal, no se llama al progenitor y nombran las Cortes Generales.
- **Fuente:** texto del art. 60.1 y Sinopsis del art. 60 (https://constitucion.congreso.es/detalle-articulo?numero=60), que enumera los requisitos del tutor testamentario y su preferencia, pero no resuelve el caso del nombrado que no los cumple.

#### Simplificación · [CE 60.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** El tutor del art. 60 y el consorte del art. 58 no son órganos: son personas con los datos que el texto les exige, para poder comprobarlos. `FuncionConstitucional` es el catálogo de funciones que el modelo distingue para aplicar el art. 58, no una lista cerrada del texto.
- **Caso:** una tutora con cargo político (una ministra) queda excluida por [CE 60.2]; el modelo lo comprueba con los datos de la persona, sin hacer falta un órgano «Tutor».
- **Fuente:** Sinopsis del art. 60 (https://constitucion.congreso.es/detalle-articulo?numero=60), que describe la tutela como figura ad hoc, distinta de la regencia y de las tutelas del Código Civil.


### Artículo 62

#### Interpretación · [CE 62] [CE 115.1] [CE 92.2] · `inductive Requisito`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:1320`
- **Decisión:** cada constructor nombra la condición completa, aunque el precepto la componga de varios requisitos —la disolución del art. 115.1 pide propuesta del Presidente y previa deliberación del Consejo de Ministros; la convocatoria del referéndum, propuesta y autorización del Congreso—. Lo que se acredita en `Ejercicio.requisitoCumplido` es el conjunto, no cada pieza por separado.
- **Caso:** convocar un referéndum con la propuesta del Presidente pero sin la autorización del Congreso no acredita `propuestaDelPresidenteAutorizadaPorElCongreso`, y el ejercicio no es conforme.
- **Fuente:** arts. 92.2, 99.5, 115.1, 122.3, 123.2, 124.4, 159.1 y 160 (ver `RequisitoDe`).


### Artículo 64

#### Simplificación · [CE 64.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:10`
- **Decisión:** El refrendo se modela con los refrendantes que el precepto admite para cada acto (`refrendantesValidos`); cuál de los Ministros es el «competente» del [CE 64.1] depende de la materia y queda fuera, así que se admite a cualquiera de ellos.
- **Caso:** un real decreto de nombramiento de un embajador refrendado por el Ministro de Agricultura: el modelo lo da por válido porque cualquier Ministro vale, mientras que el art. 64.1 pide el competente.
- **Fuente:** Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), que recoge la fórmula «el Presidente del Gobierno y, en su caso, los Ministros competentes» y no da regla alguna para decidir qué Ministro es el competente.

#### Interpretación · [CE 64.1] · `def refrendantesValidos`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:1598`
- **Decisión:** el Ministro competente no alcanza a los actos que la Constitución imputa en exclusiva al Presidente del Gobierno: la disolución del art. 115.1 (que propone «bajo su exclusiva responsabilidad») y la convocatoria de referéndum del art. 92.2 (que propone el Presidente previa autorización del Congreso), cuyo refrendo corresponde al Presidente del Gobierno.
- **Caso:** el Rey nombra a un miembro de su Casa: no necesita refrendo; si disuelve las Cortes por el art. 99.5, lo refrenda el Presidente del Congreso y no el del Gobierno. / un real decreto de disolución de las Cortes (art. 115.1) o de convocatoria de referéndum (art. 92.2) refrendado por un Ministro en vez del Presidente del Gobierno no es un refrendo válido.
- **Fuente:** Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), cuya asignación de refrendantes coincide con la del modelo y añade las excepciones del art. 65.2 y los actos de carácter estrictamente privado. / CE arts. 64.1, 64.2, 92.2 y 115.1; Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64).

#### Simplificación · [CE 64.1] · `def refrendantesValidos`

- **Dónde:** `LeyEspanola/CE/TituloII.lean:1598`
- **Decisión:** cuál sea el Ministro competente depende de la materia y queda fuera del modelo.
- **Caso:** el Rey nombra a un miembro de su Casa: no necesita refrendo; si disuelve las Cortes por el art. 99.5, lo refrenda el Presidente del Congreso y no el del Gobierno. / un real decreto de disolución de las Cortes (art. 115.1) o de convocatoria de referéndum (art. 92.2) refrendado por un Ministro en vez del Presidente del Gobierno no es un refrendo válido.
- **Fuente:** Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64), cuya asignación de refrendantes coincide con la del modelo y añade las excepciones del art. 65.2 y los actos de carácter estrictamente privado. / CE arts. 64.1, 64.2, 92.2 y 115.1; Sinopsis del art. 64 (https://constitucion.congreso.es/detalle-articulo?numero=64).


### Artículo 67

#### Interpretación · [CE 67.1] · `theorem senador_y_autonomico_compatible`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:236`
- **Decisión:** lo prohibido es acumular el acta autonómica con la de Diputado al Congreso; con la de Senador no hay prohibición constitucional, y la ley electoral no la añade.
- **Caso:** un diputado autonómico designado senador por su Comunidad sigue siendo diputado autonómico; lo tiene por lícito esta lectura y lo presupone la LOREG.
- **Fuente:** CE 67.1; LOREG arts. 155.3 y 155.4 (BOE-A-1985-11672: «Los Senadores designados por las Comunidades Autónomas, sean o no simultáneamente miembros de las Asambleas Legislativas de éstas»).

#### Simplificación · [CE 67.2] · `def Mandato.VotoValido`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:256`
- **Decisión:** se modela solo la consecuencia negativa (la validez del voto emitido), porque la Constitución no fija cauce para revocar el mandato; queda fuera la prohibición positiva de instruir de forma vinculante o sancionar la disciplina de voto.
- **Caso:** un senador vota contra el acuerdo de su grupo y el grupo le sanciona; el voto sigue siendo válido, que es lo único que `VotoValido` afirma.
- **Fuente:** CE 67.2.


### Artículo 68

#### Simplificación · [CE 68.1] [CE 68.2] [CE 68.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** [CE 68.1] [CE 68.2] [CE 68.3] El reparto de escaños de la ley electoral no forma parte de las condiciones que fija la Constitución: se comprueban las del texto —representación mínima inicial, proporción a la población y total dentro de los límites del art. 68.1— y la regla de la ley electoral (LOREG arts. 162.2-3 y 163.1) se modela aparte, en `RepartoCongreso.ConformeALaLeyElectoral` y en `Escrutinio.ConformeALaLeyElectoral`.
- **Caso:** un Congreso de 299 o de 401 Diputados no cumple el art. 68.1; uno de 350 sí, aunque el reparto entre provincias sea otro.
- **Fuente:** LOREG art. 162.1 («El Congreso está formado por trescientos cincuenta Diputados») y Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el texto fija la horquilla de 300 a 400 Diputados y el número concreto es de la ley electoral.

#### Interpretación · [CE 68.2] [CE 78.1] · `def proporcional`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:380`
- **Decisión:** la monotonía sola no discrimina entre grupos de igual importancia, de modo que dejaba pasar un reparto de veinte puestos a un grupo y uno a otro igual. El método de cocientes que la ley electoral aplica (LOREG art. 163.1.c-d) nunca separa tanto dos candidaturas con los mismos votos, y la condición simétrica es la lectura más débil que sí lo impide. Sigue siendo solo un mínimo: la fórmula concreta la fija la ley electoral.
- **Caso:** dos grupos de importancia 100 reciben 20 y 1 puestos: pasa la monotonía y no la condición simétrica, porque 20 es más de 1 + 1.
- **Fuente:** CE 78.1 («en proporción a su importancia numérica») y LOREG art. 163.1.c y d (los escaños van a los cocientes mayores y, si coinciden dos, a la candidatura con más votos): con los mismos votos dos candidaturas difieren como máximo en un escaño.

#### Interpretación · [CE 68.2] · `def RepartoCongreso.ProporcionalALaPoblacion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:399`
- **Decisión:** el reparto de los Diputados entre las circunscripciones ha de ser proporcional a la población. La monotonía entre población y Diputados es el mínimo que impone el texto; la proporción con cuota de reparto y mayor fracción decimal la fija la ley electoral y se comprueba aparte, en `RepartoCongreso.ConformeALaLeyElectoral`. La monotonía sola no basta: deja pasar repartos que no son «en proporción a su población».
- **Caso:** una provincia de 1.000.000 de habitantes y otra de 2.000.000 con 100 y 248 Diputados pasan la monotonía y no el reparto de la ley, que da 117 a la primera y 231 a la segunda.
- **Fuente:** LOREG arts. 162.2-3 (mínimo inicial de dos Diputados y los 248 restantes con cuota de reparto y mayor fracción decimal) y Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): la Sinopsis confirma la cuota Hare y recoge la STC 19/2011, que admite la sobre y la infrarrepresentación que produce el mínimo inicial.

#### Interpretación · [CE 68.3] · `def ProporcionalEnLaCircunscripcion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:481`
- **Decisión:** la elección en cada circunscripción ha de ser proporcional a los votos. La monotonía entre votos y escaños es el mínimo que impone el texto, pero no basta: deja pasar un reparto todo o nada, que es un sistema puramente mayoritario, excluido por el apartado. El escrutinio de la ley electoral se comprueba aparte, en `Escrutinio.ConformeALaLeyElectoral`.
- **Caso:** en una circunscripción de 8 escaños, la lista con el 60 % de los votos se lleva los ocho y la del 40 % ninguno: pasa la monotonía y no la ley electoral, que da cinco a la primera y tres a la segunda.
- **Fuente:** LOREG art. 163.1 (umbral del 3 % de los votos válidos y cocientes sucesivos) y Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el apartado excluye un sistema puramente mayoritario (STC 75/1985) y deja a la ley electoral el margen de la fórmula.

#### Simplificación · [CE 68.4] [CE 69.6] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** [CE 68.4] [CE 69.6] Los años y los meses no se convierten en días: se pasan como dato (`DiasPorAnio`), porque su duración depende del calendario (igual que `Plazo` en `Nucleo/Tiempo.lean`).
- **Caso:** con 365 días por año, un mandato de cuatro años que empieza un 29 de febrero acaba un día antes que contado de fecha a fecha; una disolución en ese día cae dentro o fuera del mandato según el dato.
- **Fuente:** RC art. 90.1: los plazos señalados por meses se computan «de fecha a fecha», de modo que el Reglamento no convierte el mes en un número fijo de días; para los años las fuentes no dan regla.

#### Interpretación · [CE 68.6] [CE 68.4] · `def elecciones`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:831`
- **Decisión:** la disolución anticipada hace terminar el mandato el día del decreto, que es lo que dice el art. 68.4; los módulos no traen la función que lleva del decreto al calendario, así que el flujo fija `finMandato` con el día de la disolución.
- **Caso:** decreto de disolución el día 60 y elecciones el 105: cuarenta y cinco días, dentro del plazo; con el día 125 serían sesenta y cinco y no cabrían.
- **Fuente:** CE arts. 68.4 y 68.6.

#### Interpretación · [CE 68.6] · `def CalendarioElectoral.EleccionesEnPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:720`
- **Decisión:** «entre los treinta días y sesenta días desde la terminación del mandato» se cuenta con el día de la terminación como día 0, de modo que el trigésimo entra y el sexagésimo primero no. El texto fija un marco, no un día: el día concreto lo pone la ley electoral —el quincuagésimo cuarto posterior a la convocatoria— y se comprueba aparte, en `CalendarioElectoral.ConformeALaLeyElectoral`.
- **Caso:** con el mandato terminado el día 100, unas elecciones el 130 —el trigésimo— entran en el plazo y las del 129 quedan fuera por un día; las del 160 —el sexagésimo— entran y las del 161 no.
- **Fuente:** CE art. 68.6 («Las elecciones tendrán lugar entre los treinta días y sesenta días desde la terminación del mandato»); LOREG arts. 42.1 y 42.2: los decretos de convocatoria «señalan la fecha de las elecciones que habrán de celebrarse el día quincuagésimo cuarto posterior a la convocatoria», dentro del marco del 68.6; Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68).

#### Interpretación · [CE 68.6] · `def CalendarioElectoral.ConvocatoriaEnPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:738`
- **Decisión:** «dentro de los veinticinco días siguientes a la celebración de las elecciones» excluye el día de las elecciones, que es el día desde el que se cuenta: el plazo se abre el día siguiente y su último día es el vigésimo quinto, `elecciones + 25`. Convocar el mismo día de las elecciones queda fuera, porque no es «siguiente» al de la celebración, y solo cabría si la Cámara se constituyera el mismo día en que se vota.
- **Caso:** con las elecciones el día 130, la convocatoria el 130 queda fuera —el mismo día de los comicios no es un día siguiente—, el 155 —veinticinco días después— es el último que entra y el 156 ya no.
- **Fuente:** CE art. 68.6 («El Congreso electo deberá ser convocado dentro de los veinticinco días siguientes a la celebración de las elecciones»); RC art. 1: «Celebradas elecciones generales al Congreso, éste se reunirá, de acuerdo con lo preceptuado en el artículo 68.6 de la Constitución, en sesión constitutiva el día y hora señalados en el Real Decreto de convocatoria», de modo que el Reglamento remite al plazo del 68.6 y no lo amplía; Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68).

#### Simplificación · [CE 68.6] · `def CalendarioElectoral.ConformeALaLeyElectoral`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:779`
- **Decisión:** la Constitución da una horquilla —de treinta a sesenta días desde la terminación del mandato— y no un día; el día concreto, el 54.º posterior a la convocatoria, es de la ley electoral. El modelo constitucional comprueba el marco, en `CalendarioElectoral.EleccionesEnPlazo`, y el día de la ley se comprueba aquí, igual que el reparto de escaños se comprueba aparte en `RepartoCongreso.ConformeALaLeyElectoral`. `convocatoria` es el día del Real Decreto de convocatoria —el de la disolución—, no el campo `c.convocatoria`, que es el día de la sesión constitutiva del Congreso electo: son dos sentidos distintos de «convocatoria» y el modelo los separa.
- **Caso:** un decreto de convocatoria del día 20 y unas elecciones el 74 cumplen las dos cosas —los 54 días de la ley y el marco del 68.6, contado desde la disolución, que es ese mismo día 20—; las celebradas el 70 cumplen el marco constitucional y no la ley electoral.
- **Fuente:** LOREG arts. 42.1 y 42.2: los decretos de convocatoria «señalan la fecha de las elecciones que habrán de celebrarse el día quincuagésimo cuarto posterior a la convocatoria»; Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el texto deja el día exacto a la ley y solo fija la horquilla.


### Artículo 69

#### Simplificación · [CE 69.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** [CE 69.2] Las provincias no se enumeran: la Constitución no las lista. El número de provincias peninsulares es un dato externo, del régimen provincial (art. 137 y Título VIII), y entra como parámetro (`provinciasPeninsulares`), no como constante. Las islas sí se enumeran, porque el art. 69.3 las nombra una a una.
- **Caso:** con 47 provincias peninsulares salen 208 senadores electos y con 46 salen 204; el texto no dice cuántas hay.
- **Fuente:** CE art. 69.2: la circunscripción electoral es la provincia y el texto no las enumera.

#### Criterio · [CE 69.5] · `Criterios.fraccionDeMillonCuentaComoMillon`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:113`
- **Bifurcación:** Art. 69.5: «uno por cada millón de habitantes». `false` = millones completos, de modo que una Comunidad con 6.700.000 habitantes designa siete senadores (lectura adoptada por defecto); `true` = la fracción de millón cuenta como millón, y designa ocho. Caso: una Comunidad con 6.700.000 habitantes designa siete senadores contando millones completos y ocho contando la fracción. Fuente: Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): no se establece regla alguna para las fracciones; LOREG art. 165.4: «Las Comunidades Autónomas designan además un Senador y otro más para cada millón de habitantes de su respectivo territorio» y, a efectos de la designación, «el número concreto de Senadores que corresponda a cada Comunidad Autónoma se determinará tomando como referencia el censo de población de derecho vigente en el momento de celebrarse las últimas elecciones generales al Senado»: esa cifra de habitantes es un dato oficial que publica el INE, de modo que lo único que queda abierto es qué se hace con la fracción de millón.
- **Lectura por defecto:** `false`
- **Caso:** una Comunidad con 6.700.000 habitantes designa siete senadores contando millones completos y ocho contando la fracción.
- **Fuente:** Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): no se establece regla alguna para las fracciones; LOREG art. 165.4: «Las Comunidades Autónomas designan además un Senador y otro más para cada millón de habitantes de su respectivo territorio» y, a efectos de la designación, «el número concreto de Senadores que corresponda a cada Comunidad Autónoma se determinará tomando como referencia el censo de población de derecho vigente en el momento de celebrarse las últimas elecciones generales al Senado»: esa cifra de habitantes es un dato oficial que publica el INE, de modo que lo único que queda abierto es qué se hace con la fracción de millón.

#### Interpretación · [CE 69.5] · `def RepartoProporcionalAutonomico`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:996`
- **Decisión:** se toma como condición mínima de proporcionalidad la monotonía entre el apoyo de cada grupo y los puestos que recibe, sin imponer ninguna fórmula de reparto; la que fije el Estatuto no se modela.
- **Caso:** un Estatuto que diera un senador al grupo con 45 diputados autonómicos y dos al de 30 no asegura la «adecuada representación proporcional»: no pasa la monotonía.
- **Fuente:** Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): según la STC 56/2022 la proporcionalidad «no es estrictamente matemática» y ha de mantenerse dentro de una flexibilidad razonable, y según la STC 116/2023 la fórmula no es obligatoriamente D'Hondt.


### Artículo 70

#### Interpretación · [CE 70.2] · `def Acta.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1095`
- **Decisión:** el apartado remite los «términos» del control a la ley electoral, que aquí no se modela; se formaliza solo lo que fija la Constitución, que la validez del acta y de las credenciales no puede quedar en manos de la Cámara, sino que ha de poder resolverla un juez.
- **Caso:** el Pleno de una Cámara anula el acta de un diputado por mayoría, sin que un juez pueda revisarlo: no cumple el apartado.
- **Fuente:** Sinopsis del art. 70 (https://constitucion.congreso.es/detalle-articulo?numero=70): España eligió el control judicial en vez de la verificación de poderes por la propia Cámara; LOREG arts. 109 a 113 (recurso contencioso electoral, competente la Sala de lo Contencioso-Administrativo del Tribunal Supremo en las elecciones generales); STC 27/1990.


### Artículo 71

#### Interpretación · [CE 71.1] · `def Actuacion.Perseguible`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1135`
- **Decisión:** el texto constitucional no dice hasta cuándo dura la inviolabilidad, y el modelo toma la lectura de los Reglamentos y de la doctrina del Congreso: es perpetua, de modo que cubre también al ex Diputado o Senador y no necesita el mandato como dato. Queda fuera la inviolabilidad de los parlamentarios autonómicos, que depende de su Estatuto.
- **Caso:** ocho años después de dejar el escaño se querella contra un ex Diputado por unas palabras que dijo desde la tribuna; el modelo las tiene por no perseguibles, igual que si siguiera en el cargo.
- **Fuente:** RC art. 10 («gozarán de inviolabilidad, aun después de haber cesado en su mandato, por las opiniones manifestadas en el ejercicio de sus funciones»); RS art. 21 («aun después de haber cesado en su mandato, de inviolabilidad por las opiniones manifestadas en actos parlamentarios y por los votos emitidos en el ejercicio de su cargo»); Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), II.2.4: «La imposibilidad de perseguir a quienes están protegidos por la inviolabilidad es perpetua. Ni durante ni después de su mandato cabe acción alguna que violente esta prerrogativa».

#### Interpretación · [CE 71.2] · `def Inmunidad.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1186`
- **Decisión:** la inmunidad es una garantía procesal penal y solo juega en el orden penal, de modo que el modelo la hace operar únicamente sobre las medidas penales —detención e inculpación o procesamiento—; una demanda civil contra un Diputado o Senador no pide suplicatorio ni la Cámara puede impedirla.
- **Caso:** una demanda civil por intromisión en el honor contra una Diputada se tramita ante el juez civil sin autorización del Congreso; si lo que se pretende es procesarla penalmente, sin la autorización de la Cámara no hay causa conforme.
- **Fuente:** CE 71.2 («detenidos», «inculpados ni procesados»); RC art. 11 y RS art. 22.1, que ciñen la prerrogativa a la detención y al «procesamiento o resolución judicial equivalente»; LOPJ art. 56.2.º (BOE-A-1985-12666), que residencia en la Sala de lo Civil las demandas de responsabilidad civil por hechos del cargo sin exigir autorización de la Cámara; Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), III.3, que invoca la STC 9/1990: «Queda así cerrada de manera definitiva cualquier posibilidad de extender la inmunidad más allá del ámbito penal».

#### Simplificación · [CE 71.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** [CE 71.3] «Sala de lo Penal del Tribunal Supremo» se modela como `Organo.tribunalSupremo`: las Salas no existen en `Nucleo/Organos.lean`.
- **Caso:** una causa contra un Senador seguida ante la Sala de lo Civil del Tribunal Supremo no se distingue de la de la Sala de lo Penal.
- **Fuente:** LOPJ art. 57.1.2.º (BOE-A-1985-12666): de «la instrucción y enjuiciamiento de las causas contra ... Diputados y Senadores» conoce la «Sala de lo Penal del Tribunal Supremo», mientras que el art. 56.2.º del mismo texto reserva a la Sala de lo Civil las demandas de responsabilidad civil por hechos realizados en el ejercicio del cargo; Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), IV.1: el mandato del art. 71.3 «se encuentra desarrollado por el art. 57 LOPJ en concordancia con el texto superior».

#### Interpretación · [CE 71.3] · `def tribunalCompetente`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1238`
- **Decisión:** el fuero acompaña a la condición de Diputado o Senador mientras se sigue la causa y no alcanza a los hechos posteriores al cese, de modo que un ex parlamentario responde ante el juez ordinario; `tribunalCompetente` da el órgano y `Aforado` dice si la causa entra en el fuero.
- **Caso:** un Senador deja el escaño en julio y en octubre comete un delito; la causa va al juzgado de instrucción y no a la Sala de lo Penal, que es lo que el modelo resuelve con `Aforado false`.
- **Fuente:** CE 71.3 («En las causas contra Diputados y Senadores»); LOPJ art. 57.1.2.º (BOE-A-1985-12666): la Sala de lo Penal del Tribunal Supremo conoce «de la instrucción y enjuiciamiento de las causas contra ... Diputados y Senadores»; Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), IV.3: «la literalidad del precepto permite afirmar que el fuero sólo entra en juego mientras se mantiene la condición de diputado o senador ... si éste está conociendo de una causa contra diputado o senador que pierde el mandato, la causa será remitida al órgano jurisdiccional que resulte competente en función de la nueva situación».

#### Simplificación · [CE 71.3] · `def Aforado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1261`
- **Decisión:** se pregunta por la fecha de los hechos y no por el curso de la causa, y por eso `Aforado` no se aplica al que está en el cargo —para él el órgano es siempre `tribunalCompetente`, también si la causa venía abierta de antes—; quedan fuera el aforamiento de los parlamentarios autonómicos y el de quienes van conectados en la misma causa.
- **Caso:** un Diputado que renuncia al acta en marzo y delinque en junio no está aforado (`false`); el que delinque en junio y sigue de Diputado, sí (`true`).
- **Fuente:** Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), IV.3: si la causa se sigue contra quien accede a la condición de Diputado o Senador, el órgano que la tiene «debe inhibirse a favor del Tribunal Supremo», y si el aforado «pierde el mandato, la causa será remitida al órgano jurisdiccional que resulte competente en función de la nueva situación».


### Artículo 74

#### Interpretación · [CE 74.2] · `def TramiteAcuerdo.Aprobado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1625`
- **Decisión:** la «mayoría de cada una de las Cámaras» es la mayoría simple de los Reglamentos —más votos a favor que en contra, con las abstenciones indiferentes—, no la absoluta: los Reglamentos solo fijan una mayoría especial para la decisión final del Congreso.
- **Caso:** un tratado con 150 votos a favor, 140 en contra y 60 abstenciones en un Congreso de 350 sale por mayoría simple; si se pidiera la mayoría absoluta (176) no pasaría.
- **Fuente:** RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los miembros presentes»; RC art. 158: solo la decisión final del Congreso es por mayoría absoluta; Sinopsis del art. 74 (https://constitucion.congreso.es/detalle-articulo?numero=74) no fija otra mayoría.


### Artículo 76

#### Simplificación · [CE 76.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:10`
- **Decisión:** [CE 76.1] Los asuntos que pueden someterse a una comisión de investigación o a un orden del día se representan por números (`Nat`), porque la Constitución no los limita materialmente.
- **Caso:** una Comisión de investigación sobre cualquier asunto de interés público es conforme; el modelo no distingue asuntos y no puede rechazar uno por su materia.
- **Fuente:** CE art. 76.1: las Comisiones de investigación pueden crearse «sobre cualquier asunto de interés público».


### Artículo 77

#### Interpretación · [CE 77.2] · `def TramitacionPeticion.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:1970`
- **Decisión:** el texto hace nacer la obligación de explicarse «siempre que las Cámaras lo exijan», sin decir sobre qué peticiones; se entiende que la exigencia recae sobre una petición que la Cámara haya remitido al Gobierno, porque sin remisión no hay contenido sobre el que explicarse. La remisión es además potestativa («pueden remitir»), no obligatoria.
- **Caso:** el Congreso remite una petición al Gobierno y le exige que se explique, y el Gobierno calla: no es conforme; si la Comisión archiva la petición sin remitirla, no hay obligación de explicarse.
- **Fuente:** Sinopsis del art. 77 (https://constitucion.congreso.es/detalle-articulo?numero=77): las Cámaras pueden remitir las peticiones al Gobierno y la obligación de explicarse surge cuando lo exigen; RC art. 49.2.3.º y RS art. 193.1.3.º regulan esa remisión.


### Artículo 78

#### Interpretación · [CE 78.1] · `structure DiputacionPermanente`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2001`
- **Decisión:** `miembros` cuenta exclusivamente a los representantes de los grupos parlamentarios y deja fuera al Presidente de la Cámara, que preside por derecho propio.
- **Caso:** una Diputación Permanente con 21 representantes de grupos más el Presidente aparte cumple el mínimo; computar al Presidente dentro de los 21 dejaría solo 20 representantes de grupos y alteraría la proporcionalidad.
- **Fuente:** RC art. 56.1; RS art. 45.1; Sinopsis del art. 78 (https://constitucion.congreso.es/detalle-articulo?numero=78): en el Congreso y en el Senado el número de miembros fijado no incluye al Presidente de la Cámara.

#### Interpretación · [CE 78.1] · `def DiputacionPermanente.ComposicionValida`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2040`
- **Decisión:** la proporcionalidad se toma en ese sentido mínimo, sin imponer la fórmula de reparto que fijen los Reglamentos.
- **Caso:** con dos grupos de 100 y 50 Diputados y 21 puestos, un reparto de 14 y 7 es conforme y uno de 7 y 14 no.
- **Fuente:** RC art. 56.1: «un mínimo de veintiún miembros, que representarán a los grupos parlamentarios en proporción a su importancia numérica»; RC arts. 56.2 y 40.1: el número y el reparto entre grupos los fija la Mesa, oída la Junta de Portavoces; Sinopsis del art. 78 (https://constitucion.congreso.es/detalle-articulo?numero=78).

#### Interpretación · [CE 78.2] · `inductive Presidencia`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2019`
- **Decisión:** el modelo distingue al Presidente de la Cámara del órgano Cámara, tal como dice el texto y confirman los Reglamentos.
- **Caso:** la Diputación Permanente del Senado la preside el Presidente del Senado, no el Pleno ni el Presidente del Congreso.
- **Fuente:** CE 78.2; RC art. 56.1 («presidida por la Presidenta o el Presidente del Congreso»); RS art. 45.1 («presidida por el Presidente del Senado»); Sinopsis del art. 78 (los Presidentes «presiden dicho órgano por derecho propio»).

#### Interpretación · [CE 78.2] · `def FuncionDiputacion.PuedeEjercerla`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2143`
- **Decisión:** la función del art. 73.2 no opera durante el período ordinario de sesiones, y las facultades de convalidación de decretos-leyes (art. 86.2) y estados excepcionales (art. 116) corresponden en exclusiva a la Diputación Permanente del Congreso; la del Senado solo puede tramitar decretos-leyes ya convalidados si el Congreso acordó tramitarlos como proyectos de ley por el procedimiento de urgencia.
- **Caso:** en marzo, con la Cámara en período ordinario, la Diputación Permanente no puede pedir sesión extraordinaria; en agosto, sí. La Diputación Permanente del Senado no puede convalidar un decreto-ley ni autorizar el estado de excepción.
- **Fuente:** RC arts. 57.1.º a) y b) y 57.2.º; RS art. 48.2.a) y b) (reforma de 12 de noviembre de 2025, BOE-A-2025-23055); Sinopsis del art. 78.

#### Simplificación · [CE 78.3] · `def sigueEnFunciones`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2204`
- **Decisión:** se modela la continuidad del órgano hasta la constitución de las nuevas Cortes, pero no la prórroga individual de la condición y prerrogativas de los parlamentarios que integran la Diputación Permanente.
- **Caso:** un Diputado miembro de la Diputación Permanente saliente conserva su condición y sus prerrogativas parlamentarias tras la disolución hasta la constitución de las nuevas Cortes; el modelo no representa ese estatuto individual.
- **Fuente:** RC art. 22.3; RS art. 46; STC 76/1989.

#### Interpretación · [CE 78.4] · `def InformeDiputacion.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2252`
- **Decisión:** se sigue la lectura literal del art. 78.4 («reunida la Cámara») acotada a que haya asuntos tratados; el RC art. 59 la circunscribe además a la constitución tras elecciones generales, mientras que la práctica del Senado incluye la lectura del informe en la Junta Preparatoria.
- **Caso:** una Cámara reunida en marzo tras un receso sin asuntos tratados por la Diputación Permanente no exige informe; si la Diputación adoptó decisiones durante el receso o la disolución, sí ha de dar cuenta.
- **Fuente:** CE 78.4; RC art. 59; Sinopsis del art. 78 (https://constitucion.congreso.es/detalle-articulo?numero=78).


### Artículo 79

#### Interpretación · [CE 79.1] · `def Alcanza`

- **Dónde:** `LeyEspanola/Nucleo/Votacion.lean:49`
- **Decisión:** una mayoría solo la alcanza una votación posible, y por eso `Alcanza` incluye las tres condiciones que la hacen posible. La primera es `Votacion.Coherente`: no pueden votar más personas de las que forman el órgano, de modo que cuatro mil votos a favor sobre trescientos cincuenta diputados no alcanzan nada. Las otras dos valen para las mayorías cualificadas. La segunda es que el órgano ha de tener algún miembro, porque «tres quintos de cada una de las Cámaras» supone una Cámara con miembros y una Cámara vacía no aprueba una reforma constitucional. La tercera es que la fracción exigida ha de ser una fracción: un umbral con numerador cero no pide nada y lo cumple cualquier votación, y uno con denominador cero no es un cociente, de modo que ni `cualificada 0 0` ni `cualificada 1 0` son mayorías que la Constitución pueda imponer. La mayoría absoluta y la simple ya niegan el caso del órgano vacío por su propia aritmética.
- **Caso:** 400 votos a favor y ninguno en contra sobre 350 miembros no alcanzan la absoluta ni los tres quintos, porque la votación es incoherente; una Cámara de 0 miembros y 0 votos no alcanza los tres quintos ni los dos tercios, y sí los niega la mayoría absoluta; una mayoría `cualificada 0 0` no la alcanza ni un Congreso de 350 miembros con los 350 votos a favor. La misma Cámara de 350 miembros con 210 votos a favor y 140 en contra sí alcanza los tres quintos.
- **Fuente:** CE 79.1 y 79.2 (los acuerdos se adoptan con «asistencia de la mayoría de sus miembros» y por la mayoría de «los miembros presentes», que son quienes votan) y CE 167.1 («tres quintos de cada una de las Cámaras»); el art. 79.1 es la misma regla que `Nucleo/Quorum.lean` exige en `ConQuorum`, que ya rechazaba la votación incoherente. Los preceptos no dicen nada más: la coherencia no es una lectura discutible, es la condición de posibilidad de contar votos, y un umbral de cero a cero no es la mayoría que el texto pide.

#### Criterio · [CE 79.2] · `Criterios.abstencionesCuentanEnContra`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:101`
- **Bifurcación:** Art. 79.2: «la mayoría de los miembros presentes». `false` = más votos a favor que en contra, con las abstenciones indiferentes (`Mayoria.simple`), que es la mayoría simple de los Reglamentos y la práctica parlamentaria (lectura adoptada por defecto); `true` = lectura literal, más de la mitad de los presentes, de modo que las abstenciones cuentan para el total y no como favorables. Solo difieren cuando hay abstenciones. Caso: en un Congreso de 350 miembros, 90 votos a favor, ninguno en contra y 100 abstenciones: con la lectura de los Reglamentos el acuerdo se aprueba y con la literal se rechaza. Fuente: RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los miembros presentes»; Sinopsis del art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): desde 1978 la práctica excluye las abstenciones.
- **Lectura por defecto:** `false`
- **Caso:** en un Congreso de 350 miembros, 90 votos a favor, ninguno en contra y 100 abstenciones: con la lectura de los Reglamentos el acuerdo se aprueba y con la literal se rechaza.
- **Fuente:** RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los miembros presentes»; Sinopsis del art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): desde 1978 la práctica excluye las abstenciones.

#### Interpretación · [CE 79.3] · `structure VotoEmitido`

- **Dónde:** `LeyEspanola/CE/TituloIII/Camaras.lean:2447`
- **Decisión:** el precepto declara personal e indelegable el voto y no regula el modo de emitirlo, de modo que el modelo separa al titular —el miembro a quien corresponde— del emisor —quien lo expresa materialmente— y solo tiene por válido el voto que emite su titular. La presencialidad es regla y el voto telemático, excepción de uso restrictivo que ha de configurarse lo más cerca posible del voto presencial; junto a ella, la doctrina constitucional contempla supuestos excepcionales en que el voto se emite sin presencia física, incluso expresando otro diputado el voto que el titular había manifestado previamente de forma fehaciente. Esos cauces no se modelan aquí porque su habilitación y sus requisitos los fija la Mesa caso por caso: el modelo recoge la regla general de la que son excepción.
- **Caso:** el diputado 7 emite su propio voto y el diputado 8 emite el del 7; el primero vale y el segundo no, aunque los dos se cuenten en la misma sesión.
- **Fuente:** CE 79.3 («El voto de los Diputados y Senadores es personal e indelegable»); SSTC 19/2019, de 12 de febrero, FJ 4 (la presencialidad es un elemento esencial de los debates y votaciones y el voto telemático es una excepción que ha de usarse de forma restrictiva, ajustándose lo más posible al voto presencial), 65/2022, de 31 de mayo, y 86/2024, de 3 de junio, que enjuician la habilitación del voto telemático en supuestos excepcionales.


### Artículo 81

#### Interpretación · [CE 81.1] · `def fundamentales`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:73`
- **Decisión:** el art. 81.1 no numera artículos; la Sinopsis del art. 53 dice que la ley ha de ser orgánica para el desarrollo de los derechos fundamentales y libertades públicas y lo limita a la Sección 1.ª, que es la lectura que sigue el Título I al aplicar el art. 53.2.
- **Caso:** el art. 20.1 (libertad de expresión) está en la Sección 1.ª y su desarrollo exige ley orgánica; el art. 33 (propiedad), en la Sección 2.ª, no.
- **Fuente:** Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53) y texto de los arts. 81.1 y 53.2.

#### Fricción · [CE 81.1] [CE 86.1] · `theorem el_35_separa_el_limite_del_81_del_del_86`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:99`
- **Decisión:** [CE 81.1] [CE 86.1] «Derechos fundamentales y libertades públicas» y «derechos, deberes y libertades de los ciudadanos regulados en el Título I» no cubren los mismos artículos: el primero se queda en la Sección 1.ª (arts. 15 a 29) y el segundo alcanza el Título I entero. El art. 35 (derecho al trabajo) está dentro del límite del decreto-ley y fuera de la reserva de ley orgánica, de modo que una disposición del Gobierno que lo regule está vedada por el art. 86.1 y, a la vez, no invade el art. 81.1.
- **Caso:** un real decreto-ley sobre el derecho al trabajo del art. 35: vedado por el 86.1 y no reservado a ley orgánica por el 81.1.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que declara el límite del decreto-ley «un ámbito más amplio que el vedado en el artículo 81» (STC 111/1983), y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que limita la reserva orgánica a la Sección 1.ª.

#### Interpretación · [CE 81.1] [CE 81.2] [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 82.6] [CE 83] [CE 84] [CE 85] [CE 86.1] [CE 86.2] [CE 86.3] [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 92.1] [CE 92.2] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** el «régimen de las Comunidades Autónomas» ([CE 86.1]) es la alteración directa y positiva del régimen competencial autonómico —el objeto de las leyes delimitadoras de competencias y de armonización—, no la sola mención de un precepto del Título VIII, y «la extraordinaria y urgente necesidad» es un presupuesto que la Constitución no define. Por eso el ámbito se modela con los artículos afectados más los datos (`regimenAutonomico`, `institucionesBasicas`) que aporta quien aplica la norma.
- **Caso:** un proyecto de ley orgánica vetado por el Senado y ratificado con 170 votos a favor y 150 en contra de 350 no levanta el veto, aunque el art. 90.2 lo daría por levantado pasados dos meses. / un proyecto recibido el 15 de junio no agota sus dos meses el 15 de agosto contados por días corridos: según RS art. 106.2 solo corren los días de junio y el resto sigue en septiembre. / un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da veintitrés días hábiles; el día 42 solo cabe con el cómputo parlamentario. / una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que pide ley ordinaria; el tipo local permite distinguirlas. / una iniciativa popular sobre los Presupuestos no está excluida por el art. 87.3, que no la nombra, pero sí por la LO 3/1984, que el modelo no aplica. La exclusión no la inventa la ley orgánica: tiene su origen en los arts. 134.1 y 131 CE —los Presupuestos Generales del Estado y la planificación económica—, y el art. 2.5 de la LO 3/1984 se limita a recogerla. / un proyecto sin ponencia constituida no se distingue de otro con ella; para la validez constitucional da igual. / un parlamento autonómico convoca una «consulta popular» al cuerpo electoral sobre una decisión política propia; no encaja en `ConvocatoriaReferendum`, porque no hay propuesta del Presidente del Gobierno ni autorización del Congreso, y tampoco vale modelarla añadiéndole un convocante autonómico: el sujeto consultado es el cuerpo electoral y la competencia es del Estado. / un decreto-ley que fija directamente el reparto de competencias entre el Estado y las Comunidades sobre una materia afecta al régimen autonómico; uno que se limita a mencionar el art. 140 o el art. 142, o que solo incide de rebote en competencias autonómicas, no. / una ley de bases aprobada como ley ordinaria es una delegación válida; el modelo no pide que sea orgánica.
- **Fuente:** RC art. 132.1.ª y Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81): la mayoría absoluta bloquea la vía de la mayoría simple del art. 90.2. * [CE 90.2] [CE 90.3] Los plazos en meses dependen del calendario: la conversión de dos meses a días entra como parámetro (`dosMeses`), con un `Calendario` para quien trabaje con fechas (`IntervencionSenado.EnPlazoEntre`), y el plazo urgente se cuenta en veinte días naturales, como dice el texto. / RC arts. 90.1 y 90.2 (días hábiles y meses de fecha a fecha); RS arts. 106.2, 133 y 134. * [CE 86.2] [CE 86.3] Los treinta días del decreto-ley y los del art. 86.3 son el mismo plazo y se computan los dos con el mismo `Calendario`. `plazoDelDecretoLey`, el que rige cuando no se indica otro, cuenta en días naturales: el plazo del art. 86.2 lo fija la Constitución, y la regla de los días hábiles del art. 90.1 RC alcanza a los plazos del Reglamento, no a los constitucionales. El cómputo parlamentario en días hábiles (`Calendario.conFinesDeSemana`, RC arts. 90.1 y 151.1) sigue disponible como parámetro explícito, y los festivos y los períodos sin sesiones llegan como dato. / Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1. * [CE 82.2] El art. 82.2 no tiene hueco en `Nucleo/Normas.lean`, que no conoce la ley de bases: la delegación se modela con el tipo local `VehiculoDeLaDelegacion`. / Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): las dos modalidades son la ley de bases para textos articulados y la ley ordinaria para refundir, con la STC 1/1982 («las leyes de bases no tienen aplicación directa; son un mandato al Gobierno»). * [CE 87.3] [CE 92.3] Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley orgánica de desarrollo se modela como parámetro o comprobando solo lo que fija la Constitución. / LO 3/1984, art. 2.5 (https://www.boe.es/buscar/act.php?id=BOE-A-1984-7249), que excluye «las mencionadas en los artículos 131 y 134.1 de la Constitución»: la exclusión es remisión a la Constitución, no invención de la ley orgánica; Sinopsis del art. 87 (https://constitucion.congreso.es/detalle-articulo?numero=87): la LO 3/1984 excluye más materias que el art. 87.3 y añade requisitos propios (exposición de motivos, plazo de nueve meses ampliable a tres). * [CE 81.1] [CE 82.3] El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no está en la Constitución y no se modela. / CE 81.1 y 82.3, que no regulan el procedimiento interno; RC arts. 113 y 114 (la Comisión nombra una Ponencia y el debate en Comisión se hace artículo por artículo). * [CE 92.1] El referéndum del art. 92 es consultivo: la Constitución no liga consecuencia jurídica alguna a su resultado, de modo que se comprueba quién puede convocarlo y en qué orden, no qué se hace con el resultado. La iniciativa es solo del Presidente del Gobierno (`propuestaDelPresidente`), y por eso quedan fuera las consultas autonómicas: la autorización de consultas populares por vía de referéndum es competencia exclusiva del Estado. / CE 92.1 («referéndum consultivo») y 92.2; LO 2/1980 art. 2.1 (la autorización para la convocatoria de consultas populares por vía de referéndum, en cualquiera de sus modalidades, es competencia exclusiva del Estado); STC 103/2008, de 11 de septiembre, FJ 2 (la consulta al cuerpo electoral por vía de referéndum queda en la reserva del art. 149.1.32 CE); Sinopsis del art. 92 (https://constitucion.congreso.es/detalle-articulo?numero=92). / SSTC 18/2016, de 4 de febrero, FJ 6 b), y 81/2015, de 30 de abril, FJ 6 b): el límite «no podría nunca llegar a comprender cualquier medida que de algún modo pudiese afectar a las Comunidades Autónomas»; el juicio de urgencia es político y el control del Tribunal Constitucional es externo (STC 29/1982), con justificación explícita y razonada (STC 110/2021). / Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): «no hay base alguna en el art. 82» para exigir que la ley de bases sea orgánica.

#### Interpretación · [CE 81.1] [CE 81.2] [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 82.6] [CE 83] [CE 84] [CE 85] [CE 86.1] [CE 86.2] [CE 86.3] [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 92.1] [CE 92.2] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** la «ley de bases» del art. 82.2 no recibe nombre propio de ley orgánica; se exige solo que la delegación se otorgue por ley de las Cortes, y para refundir, expresamente por ley ordinaria, como dice el texto.
- **Caso:** un proyecto de ley orgánica vetado por el Senado y ratificado con 170 votos a favor y 150 en contra de 350 no levanta el veto, aunque el art. 90.2 lo daría por levantado pasados dos meses. / un proyecto recibido el 15 de junio no agota sus dos meses el 15 de agosto contados por días corridos: según RS art. 106.2 solo corren los días de junio y el resto sigue en septiembre. / un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da veintitrés días hábiles; el día 42 solo cabe con el cómputo parlamentario. / una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que pide ley ordinaria; el tipo local permite distinguirlas. / una iniciativa popular sobre los Presupuestos no está excluida por el art. 87.3, que no la nombra, pero sí por la LO 3/1984, que el modelo no aplica. La exclusión no la inventa la ley orgánica: tiene su origen en los arts. 134.1 y 131 CE —los Presupuestos Generales del Estado y la planificación económica—, y el art. 2.5 de la LO 3/1984 se limita a recogerla. / un proyecto sin ponencia constituida no se distingue de otro con ella; para la validez constitucional da igual. / un parlamento autonómico convoca una «consulta popular» al cuerpo electoral sobre una decisión política propia; no encaja en `ConvocatoriaReferendum`, porque no hay propuesta del Presidente del Gobierno ni autorización del Congreso, y tampoco vale modelarla añadiéndole un convocante autonómico: el sujeto consultado es el cuerpo electoral y la competencia es del Estado. / un decreto-ley que fija directamente el reparto de competencias entre el Estado y las Comunidades sobre una materia afecta al régimen autonómico; uno que se limita a mencionar el art. 140 o el art. 142, o que solo incide de rebote en competencias autonómicas, no. / una ley de bases aprobada como ley ordinaria es una delegación válida; el modelo no pide que sea orgánica.
- **Fuente:** RC art. 132.1.ª y Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81): la mayoría absoluta bloquea la vía de la mayoría simple del art. 90.2. * [CE 90.2] [CE 90.3] Los plazos en meses dependen del calendario: la conversión de dos meses a días entra como parámetro (`dosMeses`), con un `Calendario` para quien trabaje con fechas (`IntervencionSenado.EnPlazoEntre`), y el plazo urgente se cuenta en veinte días naturales, como dice el texto. / RC arts. 90.1 y 90.2 (días hábiles y meses de fecha a fecha); RS arts. 106.2, 133 y 134. * [CE 86.2] [CE 86.3] Los treinta días del decreto-ley y los del art. 86.3 son el mismo plazo y se computan los dos con el mismo `Calendario`. `plazoDelDecretoLey`, el que rige cuando no se indica otro, cuenta en días naturales: el plazo del art. 86.2 lo fija la Constitución, y la regla de los días hábiles del art. 90.1 RC alcanza a los plazos del Reglamento, no a los constitucionales. El cómputo parlamentario en días hábiles (`Calendario.conFinesDeSemana`, RC arts. 90.1 y 151.1) sigue disponible como parámetro explícito, y los festivos y los períodos sin sesiones llegan como dato. / Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1. * [CE 82.2] El art. 82.2 no tiene hueco en `Nucleo/Normas.lean`, que no conoce la ley de bases: la delegación se modela con el tipo local `VehiculoDeLaDelegacion`. / Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): las dos modalidades son la ley de bases para textos articulados y la ley ordinaria para refundir, con la STC 1/1982 («las leyes de bases no tienen aplicación directa; son un mandato al Gobierno»). * [CE 87.3] [CE 92.3] Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley orgánica de desarrollo se modela como parámetro o comprobando solo lo que fija la Constitución. / LO 3/1984, art. 2.5 (https://www.boe.es/buscar/act.php?id=BOE-A-1984-7249), que excluye «las mencionadas en los artículos 131 y 134.1 de la Constitución»: la exclusión es remisión a la Constitución, no invención de la ley orgánica; Sinopsis del art. 87 (https://constitucion.congreso.es/detalle-articulo?numero=87): la LO 3/1984 excluye más materias que el art. 87.3 y añade requisitos propios (exposición de motivos, plazo de nueve meses ampliable a tres). * [CE 81.1] [CE 82.3] El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no está en la Constitución y no se modela. / CE 81.1 y 82.3, que no regulan el procedimiento interno; RC arts. 113 y 114 (la Comisión nombra una Ponencia y el debate en Comisión se hace artículo por artículo). * [CE 92.1] El referéndum del art. 92 es consultivo: la Constitución no liga consecuencia jurídica alguna a su resultado, de modo que se comprueba quién puede convocarlo y en qué orden, no qué se hace con el resultado. La iniciativa es solo del Presidente del Gobierno (`propuestaDelPresidente`), y por eso quedan fuera las consultas autonómicas: la autorización de consultas populares por vía de referéndum es competencia exclusiva del Estado. / CE 92.1 («referéndum consultivo») y 92.2; LO 2/1980 art. 2.1 (la autorización para la convocatoria de consultas populares por vía de referéndum, en cualquiera de sus modalidades, es competencia exclusiva del Estado); STC 103/2008, de 11 de septiembre, FJ 2 (la consulta al cuerpo electoral por vía de referéndum queda en la reserva del art. 149.1.32 CE); Sinopsis del art. 92 (https://constitucion.congreso.es/detalle-articulo?numero=92). / SSTC 18/2016, de 4 de febrero, FJ 6 b), y 81/2015, de 30 de abril, FJ 6 b): el límite «no podría nunca llegar a comprender cualquier medida que de algún modo pudiese afectar a las Comunidades Autónomas»; el juicio de urgencia es político y el control del Tribunal Constitucional es externo (STC 29/1982), con justificación explícita y razonada (STC 110/2021). / Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): «no hay base alguna en el art. 82» para exigir que la ley de bases sea orgánica.

#### Simplificación · [CE 81.1] [CE 82.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 81.1] [CE 82.3] El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no está en la Constitución y no se modela.
- **Caso:** un proyecto sin ponencia constituida no se distingue de otro con ella; para la validez constitucional da igual.
- **Fuente:** CE 81.1 y 82.3, que no regulan el procedimiento interno; RC arts. 113 y 114 (la Comisión nombra una Ponencia y el debate en Comisión se hace artículo por artículo).

#### Interpretación · [CE 81.1] [CE 82] [CE 132.3] [CE 133.3] · `def EsLeyEstatal`

- **Dónde:** `LeyEspanola/Nucleo/Fuentes.lean:30`
- **Decisión:** las reservas de ley se modelan como reserva de ley formal, que es la lectura literal de «mediante ley» y de «en virtud de ley». Ni el decreto-ley ni el decreto legislativo entran aquí, aunque el segundo tenga rango de ley ([CE 82]): su admisibilidad en la materia la decide la ley de delegación. El Estatuto de Autonomía, que es ley orgánica estatal ([CE 81.1]), se modela con constructor propio y tampoco se cuenta. Donde el texto deja la reserva abierta a las normas con rango de ley —la reserva tributaria de los arts. 133.1 y 133.3, que es relativa— el módulo que la aplica define su propia noción (`TituloVII.SatisfaceLaReservaTributaria`).
- **Caso:** el Patrimonio del Estado ([CE 132.3]) no se regula por real decreto-ley, porque su reserva es de ley formal; una bonificación sobre un tributo estatal ([CE 133.3]), sí, si el decreto-ley respeta el art. 86.1.
- **Fuente:** CE 81.1 y 82.2; Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133): la reserva tributaria es «de carácter relativo» y el decreto-ley no queda excluido sin más.

#### Simplificación · [CE 81.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 81.2] Las mayorías se cuentan sobre miembros de derecho (`Núcleo/Votacion`). De la ley orgánica se modela la votación final del Congreso sobre el conjunto; el levantamiento del veto del Senado exige mayoría absoluta por el Reglamento del Congreso, y se modela aparte, en `VetoLevantadoEnLeyOrganica`.
- **Caso:** un proyecto de ley orgánica vetado por el Senado y ratificado con 170 votos a favor y 150 en contra de 350 no levanta el veto, aunque el art. 90.2 lo daría por levantado pasados dos meses.
- **Fuente:** RC art. 132.1.ª y Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81): la mayoría absoluta bloquea la vía de la mayoría simple del art. 90.2.


### Artículo 82

#### Simplificación · [CE 82.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 82.2] El art. 82.2 no tiene hueco en `Nucleo/Normas.lean`, que no conoce la ley de bases: la delegación se modela con el tipo local `VehiculoDeLaDelegacion`.
- **Caso:** una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que pide ley ordinaria; el tipo local permite distinguirlas.
- **Fuente:** Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): las dos modalidades son la ley de bases para textos articulados y la ley ordinaria para refundir, con la STC 1/1982 («las leyes de bases no tienen aplicación directa; son un mandato al Gobierno»).

#### Simplificación · [CE 82.2] · `inductive VehiculoDeLaDelegacion`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:242`
- **Decisión:** el tipo es local porque `Nucleo/Normas.lean` no conoce la ley de bases; se prefiere esto a añadir un `TipoNorma.leyDeBases` al núcleo, que obligaría a revisar todas las coincidencias exhaustivas sobre `TipoNorma` de los demás títulos.
- **Caso:** una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que pide ley ordinaria; el tipo local permite distinguirlas sin tocar el vocabulario común.
- **Fuente:** CE art. 82.2 y Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): las dos modalidades son la ley de bases, para textos articulados, y la ley ordinaria, para refundir.

#### Interpretación · [CE 82.3] · `def Delegacion.PlazoFijado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:329`
- **Decisión:** un plazo de cero no cumple el «con fijación del plazo para su ejercicio», porque una duración nula equivale a la delegación por tiempo indeterminado que el mismo apartado prohíbe.
- **Caso:** una delegación con `plazo := some (Plazo.dias 0)` no es válida; con `some (Plazo.dias 1)`, sí.
- **Fuente:** CE art. 82.3 («con fijación del plazo para su ejercicio»; «No podrá entenderse concedida de modo implícito o por tiempo indeterminado»); Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): el plazo excluye «tanto la delegación sin plazo como la fijación de plazos tan dilatados que conviertan en inoperante este requisito».

#### Interpretación · [CE 82.3] · `def Delegacion.PuedeDictar`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:455`
- **Decisión:** el agotamiento no invalida la delegación —sigue siendo un título válido para la norma ya publicada— sino que le quita la habilitación para dictar otra; por eso `PuedeDictar` es `Valida ∧ agotada = false` y no una condición de validez.
- **Caso:** una ley de bases usada para publicar el texto articulado sigue siendo una delegación válida, pero el Gobierno no puede dictar con ella un segundo texto articulado.
- **Fuente:** CE art. 82.3 («La delegación se agota por el uso que de ella haga el Gobierno mediante la publicación de la norma correspondiente»); Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82), requisitos objetivos del apartado 3.

#### Simplificación · [CE 82.6] · `theorem los_controles_adicionales_no_invalidan`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:490`
- **Decisión:** queda fuera la cláusula «sin perjuicio de la competencia propia de los Tribunales», que ancla el control judicial del exceso de delegación (*ultra vires*). El modelo no tiene jurisdicción ni formaliza el Título VI, así que `controlesAdicionales` solo recoge las fórmulas de control que la ley añade, y dar por buena la delegación no dice nada del acierto del decreto legislativo que la ejercita.
- **Caso:** una ley de bases que se excediera del mandato recibido sigue siendo aquí una delegación válida; que el decreto legislativo se haya salido del mandato se corrige ante los Tribunales, no cambiando el resultado de `Valida`.
- **Fuente:** CE art. 82.6 y Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): del precepto se derivan dos controles *ex post*, el jurisdiccional y el parlamentario (RC arts. 152 y 153).


### Artículo 83

#### Interpretación · [CE 83] · `def LeyDeBases.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:269`
- **Decisión:** las dos prohibiciones se comprueban solo cuando el objeto es formar textos articulados, porque su sujeto son las leyes de bases: una ley ordinaria de refundición no es ley de bases y no puede incurrir en ellas, de modo que a la modalidad del art. 82.5 no se le exige `Conforme`.
- **Caso:** una delegación para refundir con `alcance := some .soloTextoUnico` sigue siendo válida aunque su campo `leyDeBases` se rellenara con `autorizaModificarLaPropiaLeyDeBases := true`: el art. 83 no habla de esa ley, sino de la ley de bases.
- **Fuente:** CE art. 83 («Las leyes de bases no podrán en ningún caso…»); Sinopsis del art. 83 (https://constitucion.congreso.es/detalle-articulo?numero=83) y del art. 85 (https://constitucion.congreso.es/detalle-articulo?numero=85), que dice que las dos normas del art. 83 «atañen específicamente a la delegación mediante Ley de bases».


### Artículo 85

#### Interpretación · [CE 85] · `def TituloQueCorresponde`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:592`
- **Decisión:** solo se modela la dirección que dice el texto —con legislación delegada, el título es Decreto Legislativo—; la conversa, que una disposición del Gobierno sin legislación delegada no sea Decreto Legislativo, no está en la fuente, que dice que el precepto «carece de contenido jurídico propio», y se añade para que el título sea único.
- **Caso:** una disposición del Gobierno con rango de ley no delegada (un decreto-ley) no es Decreto Legislativo: el modelo devuelve `none`.
- **Fuente:** Sinopsis del art. 85 (https://constitucion.congreso.es/detalle-articulo?numero=85): los artículos 83, 84 y «especialmente» el 85 «carecen de contenido jurídico propio y sólo se entienden en relación con el artículo 82», de donde se sigue que el título se pega a la legislación delegada y no al revés; CE art. 85.


### Artículo 86

#### Interpretación · [CE 86.1] · `def delTituloI`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:84`
- **Decisión:** se declara el conjunto de artículos del Título I, sin decidir la lectura del art. 86.1, que es el criterio `TituloIII.Leyes.Criterios.tituloIEnteroEnElDecretoLey` del módulo que lo aplica; por eso el teorema que compara este conjunto con la reserva de ley orgánica no depende de ese criterio y el que compara con el decreto-ley sí lo recorre.
- **Caso:** el art. 43.1 (protección de la salud) cuenta en este conjunto y el art. 56 (el Rey) no.
- **Fuente:** texto del art. 86.1 y Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el límite alcanza «un ámbito más amplio que el vedado en el artículo 81» (STC 111/1983).

#### Interpretación · [CE 86.1] [CE 81] [CE 86] [CE 41] [CE 53] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo3.lean:9`
- **Decisión:** «La ley» en este Capítulo se entiende como norma con rango de ley (`TipoNorma.rangoDeLey`). Las exclusiones adicionales (decreto-ley en materias del Título I, art. 86.1; ley orgánica cuando la materia la exige, art. 81) son reglas de esos artículos y el modelo no las duplica: aquí un decreto-ley cuenta como ley, y si puede regular la materia lo decide el art. 86.
- **Caso:** el art. 41 manda mantener prestaciones: la reforma por ley ordinaria vale, y por decreto-ley vale mientras no afecte al régimen general de un derecho del Título I.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que cita la STC 111/1983 para el límite del Título I, y Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que reserva la ley orgánica al desarrollo de los derechos de la Sección 1.ª.

#### Criterio · [CE 86.1] [CE 53] [CE 11] [CE 43] [CE 86] [CE 81] · `Criterios.tituloIEnteroEnElDecretoLey`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:144`
- **Bifurcación:** Art. 86.1: «los derechos, deberes y libertades de los ciudadanos regulados en el Título I». `true` = cualquier artículo del Título I, con la intensidad que el art. 53 da a cada uno (lectura adoptada por defecto); `false` = los Capítulos I y II del Título I (arts. 11 a 38), que son los que regulan derechos, deberes y libertades, sin los principios rectores del Capítulo III. Caso: un decreto-ley que regula con carácter general el régimen del derecho a la protección de la salud (art. 43, Capítulo III) está vedado con la lectura por defecto y no lo está con la restringida. Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el límite alcanza «un ámbito más amplio» que el art. 81 (STC 111/1983) y la afectación se mide por la configuración constitucional del derecho (SSTC 182/1997 y 137/2003), no por capítulos; Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), con la STC 7/2024, FJ 5: los derechos tienen «mayor o menor rigor protector a tenor del art. 53 CE».
- **Lectura por defecto:** `true`
- **Caso:** un decreto-ley que regula con carácter general el régimen del derecho a la protección de la salud (art. 43, Capítulo III) está vedado con la lectura por defecto y no lo está con la restringida.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el límite alcanza «un ámbito más amplio» que el art. 81 (STC 111/1983) y la afectación se mide por la configuración constitucional del derecho (SSTC 182/1997 y 137/2003), no por capítulos; Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), con la STC 7/2024, FJ 5: los derechos tienen «mayor o menor rigor protector a tenor del art. 53 CE».

#### Interpretación · [CE 86.1] · `def Ambito.AfectaAlRegimenAutonomico`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:665`
- **Decisión:** el límite no es la sola mención de un artículo del Título VIII ni cualquier incidencia en competencias autonómicas, sino la alteración directa y positiva de ese régimen. Por eso no es un criterio del módulo, sino un dato: como bifurcación interpretativa vetaba un decreto-ley que se limitaba a citar un precepto autonómico.
- **Caso:** un decreto-ley que fija las competencias de las Comunidades sobre una materia afecta al régimen autonómico; uno que solo menciona el art. 140 (autonomía local, Título VIII) sin alterar competencia alguna, no.
- **Fuente:** SSTC 18/2016, de 4 de febrero, FJ 6 b), y 81/2015, de 30 de abril, FJ 6 b): el límite «no podría nunca llegar a comprender cualquier medida que de algún modo pudiese afectar a las Comunidades Autónomas».

#### Interpretación · [CE 86.1] · `def Ambito.Vedado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:684`
- **Decisión:** «afectar» a los derechos del Título I no es tocar cualquier artículo suyo. El Tribunal Constitucional excluyó que baste la incidencia —el RDL 2/1983, que expropió el grupo Rumasa incidiendo en el art. 33, no fue declarado inconstitucional por el art. 86.1— y exige que la disposición regule su régimen general o su contenido esencial. Por eso el veto pide las dos cosas: que la disposición toque un derecho del Título I (`AfectaDerechosDelTituloI`) y que, además, declare que regula el régimen general o el contenido esencial de alguno (`regimenGeneralDeUnDerechoDelTituloI`). Un decreto-ley que solo incide en un derecho —o en un tributo del art. 31— no está vedado por este supuesto.
- **Caso:** un decreto-ley que expropia un grupo industrial y toca el art. 33 sin regular el régimen general de la propiedad no está vedado por el art. 86.1; uno que regula con carácter general el régimen del derecho a la tutela judicial efectiva del art. 24, sí.
- **Fuente:** STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826): «afectar» «no excluye toda incidencia»; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el decreto-ley no puede «realizar una regulación general ni sentar las líneas esenciales», pero sí tratar aspectos parciales y concretos (SSTC 182/1997 y 137/2003).

#### Simplificación · [CE 86.2] [CE 86.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 86.2] [CE 86.3] Los treinta días del decreto-ley y los del art. 86.3 son el mismo plazo y se computan los dos con el mismo `Calendario`. `plazoDelDecretoLey`, el que rige cuando no se indica otro, cuenta en días naturales: el plazo del art. 86.2 lo fija la Constitución, y la regla de los días hábiles del art. 90.1 RC alcanza a los plazos del Reglamento, no a los constitucionales. El cómputo parlamentario en días hábiles (`Calendario.conFinesDeSemana`, RC arts. 90.1 y 151.1) sigue disponible como parámetro explícito, y los festivos y los períodos sin sesiones llegan como dato.
- **Caso:** un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da veintitrés días hábiles; el día 42 solo cabe con el cómputo parlamentario.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1.

#### Interpretación · [CE 86.2] · `def plazoDelDecretoLey`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:755`
- **Decisión:** el plazo de los treinta días del art. 86.2 se cuenta en días naturales. Es un plazo que fija la Constitución y no el Reglamento, y la regla del art. 90.1 RC —«los plazos señalados por días en este Reglamento»— solo desplaza el cómputo de los plazos reglamentarios; el art. 151.1 RC no lo convierte en hábil, solo ordena que la convalidación se vea antes de que transcurra. Contar en hábiles un plazo constitucional lo alarga más allá de lo que el texto concede. El cómputo en hábiles se conserva como parámetro porque es el que aplica el Congreso, pero se usa a propósito, no por defecto.
- **Caso:** un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da veintitrés días hábiles.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1.

#### Interpretación · [CE 86.2] · `def DecretoLey.DentroDelPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:774`
- **Decisión:** los treinta días del art. 86.2 son naturales. El plazo lo fija la Constitución, no el Reglamento, así que el art. 90.1 RC —que computa en hábiles «los plazos señalados por días en este Reglamento»— no lo rige; el art. 151.1 RC se limita a ordenar que la convalidación se debata «antes de transcurrir los treinta días siguientes a su promulgación, de conformidad con lo establecido en el artículo 86.2», sin cambiar cómo se cuentan. Contarlos en hábiles daba por abierto un plazo que el texto ya había cerrado. El cómputo en días hábiles parlamentarios (`Calendario.conFinesDeSemana`, RC arts. 90.1 y 151.1) se conserva como parámetro explícito para contrastar la práctica del Congreso.
- **Caso:** un decreto-ley promulgado un lunes (día 0) y convalidado el día 31 está fuera de plazo con el cómputo natural, que es el de por defecto, y dentro con el de días hábiles —veintitrés—; el día 42 solo cabe con el de hábiles, y el 43 no cabe con ninguno. / un decreto-ley promulgado el día 1 y publicado en el BOE el día 3 deja al Congreso veintiocho días desde que lo conoce; el modelo le cuenta los treinta desde la promulgación.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1.

#### Simplificación · [CE 86.2] · `def DecretoLey.DentroDelPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:774`
- **Decisión:** `dias` se cuenta desde la promulgación, como dice el texto, y el modelo no distingue ese momento del de la publicación en el BOE: los supone el mismo. Cuando la publicación llega después, el plazo se abre antes de que el decreto-ley sea conocido y el Congreso dispone de menos días de los treinta.
- **Caso:** un decreto-ley promulgado un lunes (día 0) y convalidado el día 31 está fuera de plazo con el cómputo natural, que es el de por defecto, y dentro con el de días hábiles —veintitrés—; el día 42 solo cabe con el de hábiles, y el 43 no cabe con ninguno. / un decreto-ley promulgado el día 1 y publicado en el BOE el día 3 deja al Congreso veintiocho días desde que lo conoce; el modelo le cuenta los treinta desde la promulgación.
- **Fuente:** Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86); CE 86.2; RC arts. 90.1 y 151.1.


### Artículo 87

#### Interpretación · [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:18`
- **Decisión:** los quince días del [CE 167.3] son hábiles, contados desde el día siguiente al de la aprobación y con los sábados como hábiles. El Reglamento del Congreso cuenta en días hábiles solo los plazos «señalados por días en este Reglamento» (art. 90.1) y el de la Constitución no es uno de ellos, pero el del Senado —que es el que desarrolla la solicitud de referéndum— computa en hábiles todos los días salvo previsión en contra y tiene por tales los sábados (art. 69.2, con el art. 157 para el plazo del 167.3).
- **Caso:** el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
- **Fuente:** texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la celebración. / texto de los arts. 68.4, 68.6 y 99.5. / `LeyEspanola/CE/TituloX.lean`, `HayReferendumOrdinario`, sin instancia `Decidable`. / CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81). / texto del art. 91 y Reglamento del Congreso, art. 90.1, que cuenta en días hábiles solo «los plazos señalados por días en este Reglamento». / texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026. / Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del Senado, arts. 106.2 y 134.

#### Simplificación · [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:18`
- **Decisión:** los dos meses de `calendarioDeLosFlujos` son sesenta días, salvo contados desde el 1 de enero —día 0—, que son cincuenta y nueve, para que el cómputo de fecha a fecha no sea siempre el mismo número de días; los meses reales dependen del calendario y por eso los módulos reciben el plazo como parámetro.
- **Caso:** el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
- **Fuente:** texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la celebración. / texto de los arts. 68.4, 68.6 y 99.5. / `LeyEspanola/CE/TituloX.lean`, `HayReferendumOrdinario`, sin instancia `Decidable`. / CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81). / texto del art. 91 y Reglamento del Congreso, art. 90.1, que cuenta en días hábiles solo «los plazos señalados por días en este Reglamento». / texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026. / Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del Senado, arts. 106.2 y 134.

#### Laguna · [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:18`
- **Decisión:** el [CE 91] manda al Rey sancionar «en el plazo de quince días» las leyes aprobadas por las Cortes, pero no dice qué ocurre si el plazo pasa sin sanción ni si esos quince días son naturales o hábiles. El modelo solo comprueba `Sancion.dias ≤ 15` y no puede decir que la ley deje de serlo, porque el texto no lo dice.
- **Caso:** el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
- **Fuente:** texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la celebración. / texto de los arts. 68.4, 68.6 y 99.5. / `LeyEspanola/CE/TituloX.lean`, `HayReferendumOrdinario`, sin instancia `Decidable`. / CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81). / texto del art. 91 y Reglamento del Congreso, art. 90.1, que cuenta en días hábiles solo «los plazos señalados por días en este Reglamento». / texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026. / Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del Senado, arts. 106.2 y 134.

#### Laguna · [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:18`
- **Decisión:** el [CE 116.5] prohíbe disolver el Congreso mientras esté declarado un estado del art. 116, pero no dice qué pasa si la disolución ya está decretada —y las elecciones convocadas— cuando el estado se declara. El modelo evalúa `Disolucion.PermitidaPorEstado` en el momento del decreto y no tiene un segundo control sobre un decreto anterior.
- **Caso:** el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
- **Fuente:** texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la celebración. / texto de los arts. 68.4, 68.6 y 99.5. / `LeyEspanola/CE/TituloX.lean`, `HayReferendumOrdinario`, sin instancia `Decidable`. / CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81). / texto del art. 91 y Reglamento del Congreso, art. 90.1, que cuenta en días hábiles solo «los plazos señalados por días en este Reglamento». / texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026. / Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del Senado, arts. 106.2 y 134.

#### Fricción · [CE 87.1] [CE 87.2] [CE 87.3] [CE 88] [CE 89.1] [CE 89.2] [CE 90.1] [CE 90.2] [CE 90.3] [CE 91] [CE 81.2] [CE 81.1] [CE 86.1] [CE 86.2] [CE 86.3] [CE 166] [CE 169] [CE 167.1] [CE 167.2] [CE 167.3] [CE 168.1] [CE 168.2] [CE 168.3] [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] [CE 68.4] [CE 115.3] [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] [CE 115.2] [CE 116.3] [CE 55.1] [CE 116.5] [CE 95.2] [CE 94.1] [CE 96.1] [CE 95.1] [CE 143.2] [CE 146] [CE 147.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:18`
- **Decisión:** el [CE 90.2] levanta el veto del Senado por mayoría simple transcurridos dos meses, cualquiera que sea la clase de ley, mientras que el [CE 81.2] exige la mayoría absoluta del Congreso en una votación final sobre el conjunto del proyecto de ley orgánica y el Reglamento del Congreso (art. 132.1.ª) no deja bajar de ella para levantar el veto de una ley orgánica. Son dos preceptos que fijan mayorías distintas para el mismo paso: `IntervencionSenado.Supera` aplicado solo a una ley orgánica daría por superado el Senado con la mayoría simple que el art. 81.2 no consiente.
- **Caso:** el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva `contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de coherencia del flujo lo detiene. / disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado del art. 99.5. / con `[⟨.congreso, 35, 350, 15⟩]` como lista de solicitudes, la comprobación del referéndum exige la instancia que el título no trae. / veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso. / sanción el día vigésimo desde la aprobación por las Cortes: `Sancion.Valida` es falso y, sin embargo, el texto no priva de eficacia a la ley sancionada tarde. / decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día 10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen adelante. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12 de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales. / dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
- **Fuente:** texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la celebración. / texto de los arts. 68.4, 68.6 y 99.5. / `LeyEspanola/CE/TituloX.lean`, `HayReferendumOrdinario`, sin instancia `Decidable`. / CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81 (https://constitucion.congreso.es/detalle-articulo?numero=81). / texto del art. 91 y Reglamento del Congreso, art. 90.1, que cuenta en días hábiles solo «los plazos señalados por días en este Reglamento». / texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026. / Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del Senado, arts. 106.2 y 134.

#### Interpretación · [CE 87.2] · `def IniciativaAutonomica.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1078`
- **Decisión:** el «delegando ante dicha Cámara un máximo de tres miembros de la Asamblea encargados de su defensa» del art. 87.2 cae sobre el segundo término de la disyuntiva —la remisión de una proposición de ley a la Mesa del Congreso—, no sobre los dos: la delegación sirve para defender ante el Congreso lo que se le remite, y lo que se solicita al Gobierno no se defiende ante la Cámara.
- **Caso:** una Asamblea solicita del Gobierno la adopción de un proyecto de ley y designa cinco miembros para su defensa ante el Congreso: la iniciativa es conforme, porque la solicitud no lleva delegación; cinco delegados de una proposición de ley, en cambio, no caben.
- **Fuente:** CE 87.2; RC art. 127 (fuentes/es/BOE-A-1982-5196.md), que da la defensa de la proposición en el trámite de toma en consideración a «la Delegación de aquélla» y solo para las proposiciones de ley de las Comunidades Autónomas; Sinopsis del art. 87 (https://constitucion.congreso.es/detalle-articulo?numero=87).

#### Simplificación · [CE 87.3] [CE 92.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 87.3] [CE 92.3] Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley orgánica de desarrollo se modela como parámetro o comprobando solo lo que fija la Constitución.
- **Caso:** una iniciativa popular sobre los Presupuestos no está excluida por el art. 87.3, que no la nombra, pero sí por la LO 3/1984, que el modelo no aplica. La exclusión no la inventa la ley orgánica: tiene su origen en los arts. 134.1 y 131 CE —los Presupuestos Generales del Estado y la planificación económica—, y el art. 2.5 de la LO 3/1984 se limita a recogerla.
- **Fuente:** LO 3/1984, art. 2.5 (https://www.boe.es/buscar/act.php?id=BOE-A-1984-7249), que excluye «las mencionadas en los artículos 131 y 134.1 de la Constitución»: la exclusión es remisión a la Constitución, no invención de la ley orgánica; Sinopsis del art. 87 (https://constitucion.congreso.es/detalle-articulo?numero=87): la LO 3/1984 excluye más materias que el art. 87.3 y añade requisitos propios (exposición de motivos, plazo de nueve meses ampliable a tres).


### Artículo 88

#### Interpretación · [CE 88] · `def ProyectoDeLey.Aprobado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1190`
- **Decisión:** «en Consejo de Ministros» es el órgano colegiado, no el Presidente ni un Ministro solo: el art. 88 usa «Consejo de Ministros» donde el art. 87.1 dice «Gobierno». El modelo toma como dato quién aprobó y comprueba solo el hecho.
- **Caso:** un proyecto aprobado por el Presidente del Gobierno y presentado con sus documentos no es conforme. / un proyecto aprobado en Consejo con exposición de motivos y sin antecedentes da `Conforme` falso, pero la ley que salga de él no es inconstitucional por eso mientras no menoscabe el ius in officium.
- **Fuente:** Sinopsis del art. 88 (https://constitucion.congreso.es/detalle-articulo?numero=88): «la atribución de la iniciativa al Gobierno como órgano colegiado»; Ley 50/1997, art. 5.1.a. / CE 88; Reglamento del Congreso, art. 109 (fuentes/es/BOE-A-1982-5196.md), que no prevé sanción de inadmisibilidad; Sinopsis del art. 88 y SSTC 35/1984 y 108/1986: el defecto «sólo tendría relevancia si hubiese menoscabado los derechos de Diputados o grupos parlamentarios».

#### Simplificación · [CE 88] · `def ProyectoDeLey.Aprobado`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1190`
- **Decisión:** la falta de exposición de motivos o de antecedentes se comprueba como defecto de forma del art. 88, no como causa de invalidez de la ley resultante.
- **Caso:** un proyecto aprobado por el Presidente del Gobierno y presentado con sus documentos no es conforme. / un proyecto aprobado en Consejo con exposición de motivos y sin antecedentes da `Conforme` falso, pero la ley que salga de él no es inconstitucional por eso mientras no menoscabe el ius in officium.
- **Fuente:** Sinopsis del art. 88 (https://constitucion.congreso.es/detalle-articulo?numero=88): «la atribución de la iniciativa al Gobierno como órgano colegiado»; Ley 50/1997, art. 5.1.a. / CE 88; Reglamento del Congreso, art. 109 (fuentes/es/BOE-A-1982-5196.md), que no prevé sanción de inadmisibilidad; Sinopsis del art. 88 y SSTC 35/1984 y 108/1986: el defecto «sólo tendría relevancia si hubiese menoscabado los derechos de Diputados o grupos parlamentarios».


### Artículo 89

#### Interpretación · [CE 89.1] · `def Reglamento.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1254`
- **Decisión:** la prioridad es un mandato de ordenación de los trabajos dirigido a los Reglamentos cuyo contenido exigible es negativo: no puede cerrar el paso a las proposiciones. El modelo comprueba solo ese límite y no el lado positivo, que hoy no regula ningún Reglamento.
- **Caso:** un Reglamento que ordena los proyectos del Gobierno antes que las proposiciones es conforme; uno que no admite proposiciones mientras queden proyectos pendientes, no. / un Reglamento que admite proposiciones de diputados y senadores pero no la iniciativa popular da `Conforme` verdadero, y no debería.
- **Fuente:** Sinopsis del art. 89 (https://constitucion.congreso.es/detalle-articulo?numero=89): «ambos Reglamentos obvian la cuestión de la prioridad», el art. 105 RS fue suprimido en la reforma de 12 de noviembre de 2025 y «esta prioridad no podría imponerse de tal modo que se evite finalmente el debate de las proposiciones de ley»; Reglamento del Senado, arts. 108.6 y 188 (conflicto de atribuciones por demora injustificada del Congreso). / CE 87.1, 87.2 y 87.3.

#### Simplificación · [CE 89.1] · `def Reglamento.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1254`
- **Decisión:** los cinco sujetos del art. 87 se reducen a un solo `Bool`, así que el modelo no distingue un Reglamento que cierra solo la iniciativa popular.
- **Caso:** un Reglamento que ordena los proyectos del Gobierno antes que las proposiciones es conforme; uno que no admite proposiciones mientras queden proyectos pendientes, no. / un Reglamento que admite proposiciones de diputados y senadores pero no la iniciativa popular da `Conforme` verdadero, y no debería.
- **Fuente:** Sinopsis del art. 89 (https://constitucion.congreso.es/detalle-articulo?numero=89): «ambos Reglamentos obvian la cuestión de la prioridad», el art. 105 RS fue suprimido en la reforma de 12 de noviembre de 2025 y «esta prioridad no podría imponerse de tal modo que se evite finalmente el debate de las proposiciones de ley»; Reglamento del Senado, arts. 108.6 y 188 (conflicto de atribuciones por demora injustificada del Congreso). / CE 87.1, 87.2 y 87.3.

#### Interpretación · [CE 89.2] · `def ProposicionDeLey.SeRemiteAlCongreso`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1299`
- **Decisión:** `tramitadaEn` es el primer trámite de la proposición, el que se abre tras la toma en consideración, no el paso posterior por el Senado del art. 90; por eso la condición no se escribe como implicación desde `consideradaPor`, que absolvería a cualquier proposición que no venga del Senado aunque se tramitara en el Senado.
- **Caso:** una proposición tomada en consideración por el Congreso y tramitada en el Senado no es conforme; con la implicación lo era por ser falso el antecedente.
- **Fuente:** CE 89.2; Reglamento del Congreso, art. 125 (fuentes/es/BOE-A-1982-5196.md): «serán tramitadas por el Congreso como tales proposiciones de ley, excluido el trámite de toma en consideración»; Reglamento del Senado, art. 108.5 (fuentes/es/BOE-A-1994-10830.md).


### Artículo 90

#### Simplificación · [CE 90.1] [CE 106.2] · `def calendarioDeLosFlujos`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:152`
- **Decisión:** los meses no tienen treinta días exactos, pero el calendario los cuenta así para que la distinción de fecha a fecha no desaparezca.
- **Caso:** dos meses desde el día 0 vencen el día 59; desde el día 10, el 70.
- **Fuente:** Reglamento del Congreso, art. 90.1; Reglamento del Senado, arts. 106.2, 133 y 134.

#### Laguna · [CE 90.2] · `def llegaAlReyConAcuerdoTardio`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:387`
- **Decisión:** [CE 90.2] El precepto fija el plazo del Senado y los efectos del veto y de las enmiendas, pero no dice qué ocurre si el Senado se pronuncia una vez vencido: ni la caducidad del acuerdo extemporáneo ni la reapertura del plazo del Congreso tienen regla en el texto, que solo describe lo que el Senado «puede» hacer «en el plazo de dos meses». El modelo no lo decide: recibe como parámetro si el acuerdo tardío impide la sanción, y el valor que rige hoy lo pone el Reglamento del Senado, no la Constitución.
- **Caso:** el Senado veta el día 62 de un plazo que vencía el 61: con `true` hay que levantar el veto y el proyecto no va al Rey; con `false` el texto se entendía definitivamente aprobado el día 61 y el veto llega tarde.
- **Fuente:** Reglamento del Senado, arts. 106.1 y 126 ter.4 (fuentes/es/BOE-A-1994-10830.md): «Si, en el plazo de dos meses, o el que resulte de aplicación, el Senado no ha realizado ninguna de las anteriores actuaciones, el texto se entenderá definitivamente aprobado»; Sinopsis del art. 90 (https://constitucion.congreso.es/detalle-articulo?numero=90), que no trata el acuerdo tardío.

#### Simplificación · [CE 90.2] [CE 90.3] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 90.2] [CE 90.3] Los plazos en meses dependen del calendario: la conversión de dos meses a días entra como parámetro (`dosMeses`), con un `Calendario` para quien trabaje con fechas (`IntervencionSenado.EnPlazoEntre`), y el plazo urgente se cuenta en veinte días naturales, como dice el texto.
- **Caso:** un proyecto recibido el 15 de junio no agota sus dos meses el 15 de agosto contados por días corridos: según RS art. 106.2 solo corren los días de junio y el resto sigue en septiembre.
- **Fuente:** RC arts. 90.1 y 90.2 (días hábiles y meses de fecha a fecha); RS arts. 106.2, 133 y 134.


### Artículo 91

#### Simplificación · [CE 91] · `def sancionDesde`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:181`
- **Decisión:** los tres actos del art. 91 —sancionar, promulgar y ordenar la publicación— se dan por hechos, porque lo que el flujo comprueba es el plazo y el encadenamiento; el escenario pone el día de la sanción y la resta da los días transcurridos.
- **Caso:** texto aprobado por las Cortes el día 60 y sancionado el 70: diez días, dentro de los quince.
- **Fuente:** texto del art. 91.


### Artículo 92

#### Simplificación · [CE 92.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:11`
- **Decisión:** [CE 92.1] El referéndum del art. 92 es consultivo: la Constitución no liga consecuencia jurídica alguna a su resultado, de modo que se comprueba quién puede convocarlo y en qué orden, no qué se hace con el resultado. La iniciativa es solo del Presidente del Gobierno (`propuestaDelPresidente`), y por eso quedan fuera las consultas autonómicas: la autorización de consultas populares por vía de referéndum es competencia exclusiva del Estado.
- **Caso:** un parlamento autonómico convoca una «consulta popular» al cuerpo electoral sobre una decisión política propia; no encaja en `ConvocatoriaReferendum`, porque no hay propuesta del Presidente del Gobierno ni autorización del Congreso, y tampoco vale modelarla añadiéndole un convocante autonómico: el sujeto consultado es el cuerpo electoral y la competencia es del Estado.
- **Fuente:** CE 92.1 («referéndum consultivo») y 92.2; LO 2/1980 art. 2.1 (la autorización para la convocatoria de consultas populares por vía de referéndum, en cualquiera de sus modalidades, es competencia exclusiva del Estado); STC 103/2008, de 11 de septiembre, FJ 2 (la consulta al cuerpo electoral por vía de referéndum queda en la reserva del art. 149.1.32 CE); Sinopsis del art. 92 (https://constitucion.congreso.es/detalle-articulo?numero=92).

#### Interpretación · [CE 92.2] · `def ConvocatoriaReferendum.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIII/Leyes.lean:1722`
- **Decisión:** la mayoría absoluta no la pone el art. 92.2, que solo pide la «previa autorización» del Congreso; la añade la LO 2/1980, art. 6, que la quiere «por mayoría absoluta, a solicitud del Presidente del Gobierno», y por eso se cuenta sobre los miembros de derecho (`Mayoria.absoluta`) y no sobre los presentes.
- **Caso:** si el Presidente propone el decreto el día 1 y el Congreso autoriza el día 5, la convocatoria no es conforme: la autorización había de ser previa. Y con 150 votos a favor, 140 en contra y 60 abstenciones sobre 350 no hay autorización, aunque los síes superen a los noes: hacen falta 176.
- **Fuente:** CE art. 92.2 («previamente autorizada por el Congreso de los Diputados»); RC art. 161.1 (requiere la previa autorización del Congreso la propuesta de Decreto que eleve el Presidente al Rey); LO 2/1980, art. 6 («requerirá la previa autorización del Congreso de los Diputados por mayoría absoluta, a solicitud del Presidente del Gobierno»); Sinopsis del art. 92 (https://constitucion.congreso.es/detalle-articulo?numero=92).


### Artículo 93

#### Interpretación · [CE 93] [CE 94.1] [CE 94.2] [CE 95.1] [CE 95.2] [CE 96.1] [CE 96.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** el art. 93 exige ley orgánica para autorizar la celebración; no basta la autorización previa del art. 94.1, porque el art. 93 es una reserva específica de ley orgánica. Los dos cauces se modelan por separado.
- **Caso:** un tratado firmado sin poderes y publicado forma parte del ordenamiento con el dato `valido` a `true` y no lo forma con `false`. / una autorización dada por decreto-ley no vale para el art. 94.1, pero el modelo, que solo comprueba la lista de supuestos, no lo ve. / un tratado de cesión de competencias que solo cuenta con la autorización previa del art. 94.1, sin ley orgánica, no es conforme. / un tratado que atribuyera a una organización internacional la potestad de reformar la Constitución no cabe por el art. 93; el modelo, que toma el dato «el tratado atribuye su ejercicio», no lo sabe.
- **Fuente:** Sinopsis del art. 96 (https://constitucion.congreso.es/detalle-articulo?numero=96): se exigen la publicación y la celebración válida, y la publicación es requisito de aplicabilidad, no de validez; la Sinopsis no desarrolla los vicios de la celebración. * [CE 94.1] Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto de la autorización se remite a los Reglamentos y no se modela. / RC arts. 155.3-4 y 158 (solicitud en noventa días, ampliables a ciento ochenta, y decisión del Congreso por mayoría absoluta si no hay acuerdo en la Comisión Mixta); RS art. 145; Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94), con la STC 155/2005, FJ 5: el decreto-ley no es forma válida para la autorización. / RC art. 154 (la celebración de tratados que atribuyan competencias derivadas de la Constitución «requerirá la previa aprobación por las Cortes de una Ley Orgánica de autorización») y Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): la autorización por ley orgánica es previa al consentimiento. / Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): se cede el ejercicio, no la titularidad; el DTC 1/1992, FJ 4, declara que la potestad de reforma no es cedible, y el DTC 1/2004, FJ 3-4, distingue primacía de supremacía.

#### Interpretación · [CE 93] [CE 94.1] [CE 94.2] [CE 95.1] [CE 95.2] [CE 96.1] [CE 96.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** «competencias derivadas de la Constitución» ([CE 93]) no se enumera; se modela como el hecho de que el tratado atribuya su ejercicio, dato que aporta quien aplica la norma.
- **Caso:** un tratado firmado sin poderes y publicado forma parte del ordenamiento con el dato `valido` a `true` y no lo forma con `false`. / una autorización dada por decreto-ley no vale para el art. 94.1, pero el modelo, que solo comprueba la lista de supuestos, no lo ve. / un tratado de cesión de competencias que solo cuenta con la autorización previa del art. 94.1, sin ley orgánica, no es conforme. / un tratado que atribuyera a una organización internacional la potestad de reformar la Constitución no cabe por el art. 93; el modelo, que toma el dato «el tratado atribuye su ejercicio», no lo sabe.
- **Fuente:** Sinopsis del art. 96 (https://constitucion.congreso.es/detalle-articulo?numero=96): se exigen la publicación y la celebración válida, y la publicación es requisito de aplicabilidad, no de validez; la Sinopsis no desarrolla los vicios de la celebración. * [CE 94.1] Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto de la autorización se remite a los Reglamentos y no se modela. / RC arts. 155.3-4 y 158 (solicitud en noventa días, ampliables a ciento ochenta, y decisión del Congreso por mayoría absoluta si no hay acuerdo en la Comisión Mixta); RS art. 145; Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94), con la STC 155/2005, FJ 5: el decreto-ley no es forma válida para la autorización. / RC art. 154 (la celebración de tratados que atribuyan competencias derivadas de la Constitución «requerirá la previa aprobación por las Cortes de una Ley Orgánica de autorización») y Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): la autorización por ley orgánica es previa al consentimiento. / Sinopsis del art. 93 (https://constitucion.congreso.es/detalle-articulo?numero=93): se cede el ejercicio, no la titularidad; el DTC 1/1992, FJ 4, declara que la potestad de reforma no es cedible, y el DTC 1/2004, FJ 3-4, distingue primacía de supremacía.


### Artículo 94

#### Simplificación · [CE 94.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** [CE 94.1] Del art. 94.1 se formaliza la lista de supuestos; el procedimiento parlamentario concreto de la autorización se remite a los Reglamentos y no se modela.
- **Caso:** una autorización dada por decreto-ley no vale para el art. 94.1, pero el modelo, que solo comprueba la lista de supuestos, no lo ve.
- **Fuente:** RC arts. 155.3-4 y 158 (solicitud en noventa días, ampliables a ciento ochenta, y decisión del Congreso por mayoría absoluta si no hay acuerdo en la Comisión Mixta); RS art. 145; Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94), con la STC 155/2005, FJ 5: el decreto-ley no es forma válida para la autorización.

#### Criterio · [CE 94.1] [CE 11] [CE 14] [CE 13.1] [CE 15] [CE 53.2] [CE 47] [CE 94] · `Criterios.tituloIEnteroEnLaAutorizacionPrevia`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:79`
- **Bifurcación:** Art. 94.1.c: «derechos y deberes fundamentales establecidos en el Título I». `false` = los Capítulos I y II del Título I (arts. 11 a 38), sin los principios rectores del Capítulo III ni las garantías de los Capítulos IV y V (lectura adoptada por defecto); `true` = cualquier artículo del Título I. El apartado reproduce la rúbrica del Título I («De los derechos y deberes fundamentales»): el Capítulo II (arts. 14 a 38) los enuncia y el Capítulo I (arts. 11 a 13) fija la titularidad y el régimen de los extranjeros, que el art. 13.1 remite a «los términos que establezcan los tratados y la ley». No se modela la lectura que reduce la expresión a la Sección 1.ª del Capítulo II (arts. 15 a 29): dejaría sin contenido el término «deberes» y donde la Constitución quiere ceñirse a una sección la nombra (arts. 53.2 y 168.1). La doctrina del Consejo de Estado, según la Sinopsis, se inclina por interpretar «afectar» ampliamente. Caso: un tratado que afecta al art. 47 (vivienda, Capítulo III) exige autorización previa con la lectura del Título I entero y solo información a las Cámaras con la restringida. Fuente: Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94): no precisa el alcance de «derechos y deberes fundamentales» y recoge que la doctrina del Consejo de Estado se inclina por una interpretación amplia de «afectar».
- **Lectura por defecto:** `false`
- **Caso:** un tratado que afecta al art. 47 (vivienda, Capítulo III) exige autorización previa con la lectura del Título I entero y solo información a las Cámaras con la restringida.
- **Fuente:** Sinopsis del art. 94 (https://constitucion.congreso.es/detalle-articulo?numero=94): no precisa el alcance de «derechos y deberes fundamentales» y recoge que la doctrina del Consejo de Estado se inclina por una interpretación amplia de «afectar».


### Artículo 95

#### Simplificación · [CE 95.2] [CE 94.1] [CE 78] · `structure EscenarioTratado`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:1180`
- **Decisión:** el requerimiento del art. 95.2 es potestativo —«puede requerir»— y solo tiene sentido si hay duda de contradicción; el flujo lo exige porque es el primer paso del encadenamiento y sin él no hay nada que encadenar.
- **Caso:** un tratado comercial que no roza la Constitución puede celebrarse sin requerir al Tribunal; el escenario lo pide en todo caso y ese tratado no sería conforme al flujo.
- **Fuente:** texto del art. 95.2; LOTC, art. 78.


### Artículo 96

#### Simplificación · [CE 96.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIII/Tratados.lean:9`
- **Decisión:** [CE 96.1] «Válidamente celebrado» se modela como un dato: la Constitución no regula aquí los vicios de la celebración, que dependen del Derecho internacional.
- **Caso:** un tratado firmado sin poderes y publicado forma parte del ordenamiento con el dato `valido` a `true` y no lo forma con `false`.
- **Fuente:** Sinopsis del art. 96 (https://constitucion.congreso.es/detalle-articulo?numero=96): se exigen la publicación y la celebración válida, y la publicación es requisito de aplicabilidad, no de validez; la Sinopsis no desarrolla los vicios de la celebración.


### Artículo 97

#### Simplificación · [CE 97] [CE 98.1] [CE 98.2] [CE 98.3] [CE 98.4] [CE 99.1] [CE 99.2] [CE 99.3] [CE 99.4] [CE 99.5] [CE 100] [CE 101.1] [CE 101.2] [CE 102.1] [CE 102.2] [CE 102.3] [CE 103.1] [CE 103.2] [CE 103.3] [CE 104.1] [CE 104.2] [CE 105] [CE 106.1] [CE 106.2] [CE 107] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:10`
- **Decisión:** Candidatos y diputados se identifican con números.
- **Caso:** dos candidatos distintos con el mismo número serían el mismo para el modelo; no tiene consecuencia jurídica, porque ningún precepto del título compara candidatos por su identidad.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Criterio · [CE 97] [CE 106.1] [CE 71.1] [CE 9.3] [CE 39.1] [CE 37.1] [CE 47.1] [CE 37.2] · `Criterios.laIlegalidadInvalidaPorSiMisma`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:71`
- **Bifurcación:** Art. 97: «ejerce la función ejecutiva y la potestad reglamentaria de acuerdo con la Constitución y las leyes». `true` = la disposición contraria a Derecho no es ejercicio válido de la potestad reglamentaria (lectura adoptada); `false` = lo es mientras no se anule, porque la ilegalidad solo se aprecia por los tribunales (art. 106.1 CE y art. 71.1.a LJCA). Caso: un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado todavía: con la lectura adoptada no es actuación válida; con la otra, sí lo es mientras esté vigente. Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de acuerdo con» significa subordinación a la ley (art. 9.3), con control judicial del art. 106.1 por la vía contencioso-administrativa; no precisa los efectos de la ilegalidad sobre la validez. Ley 39/2015, arts. 39.1 (los actos se presumen válidos y producen efectos desde que se dictan), 47.1 (los actos son nulos de pleno derecho en los casos tasados que enumera), 47.2 (también son nulas de pleno derecho las disposiciones administrativas que vulneren la Constitución, las leyes u otras disposiciones de rango superior) y 48.1 (los actos que incurran en cualquier infracción del ordenamiento jurídico, incluso la desviación de poder, son anulables); arts. 37.1 y 37.2 (inderogabilidad singular: la resolución particular no puede vulnerar la disposición general y es nula si lo hace); LJCA, art. 71.1.a (la sentencia estimatoria declara no ser conforme a Derecho y anula la disposición o el acto). Simplificación: el modelo separa la disposición del acto singular, pero no la causa de la ilegalidad: los actos singulares con causa tasada de nulidad de pleno derecho del art. 47.1 de la Ley 39/2015, y los que vulneran un reglamento (art. 37.2), no se distinguen de los simplemente anulables y quedan como actuación válida hasta la anulación. Caso: un acto singular del Gobierno que lesiona un derecho fundamental (art. 47.1.a) o que contradice un reglamento (art. 37.2): la ley lo hace nulo de pleno derecho, pero el modelo lo trata como anulable y lo tiene por válido; un reglamento que vulnera una ley, en cambio, sí resulta inválido. Fuente: Ley 39/2015, arts. 37.1, 37.2, 47.1 y 48.1.
- **Lectura por defecto:** `true`
- **Caso:** un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado todavía: con la lectura adoptada no es actuación válida; con la otra, sí lo es mientras esté vigente. / un acto singular del Gobierno que lesiona un derecho fundamental (art. 47.1.a) o que contradice un reglamento (art. 37.2): la ley lo hace nulo de pleno derecho, pero el modelo lo trata como anulable y lo tiene por válido; un reglamento que vulnera una ley, en cambio, sí resulta inválido.
- **Fuente:** Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de acuerdo con» significa subordinación a la ley (art. 9.3), con control judicial del art. 106.1 por la vía contencioso-administrativa; no precisa los efectos de la ilegalidad sobre la validez. Ley 39/2015, arts. 39.1 (los actos se presumen válidos y producen efectos desde que se dictan), 47.1 (los actos son nulos de pleno derecho en los casos tasados que enumera), 47.2 (también son nulas de pleno derecho las disposiciones administrativas que vulneren la Constitución, las leyes u otras disposiciones de rango superior) y 48.1 (los actos que incurran en cualquier infracción del ordenamiento jurídico, incluso la desviación de poder, son anulables); arts. 37.1 y 37.2 (inderogabilidad singular: la resolución particular no puede vulnerar la disposición general y es nula si lo hace); LJCA, art. 71.1.a (la sentencia estimatoria declara no ser conforme a Derecho y anula la disposición o el acto). / Ley 39/2015, arts. 37.1, 37.2, 47.1 y 48.1.

#### Interpretación · [CE 97] · `def Actuacion.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:181`
- **Decisión:** el «de acuerdo con» se modela como condición de validez de la disposición; si la ilegalidad la invalida por sí misma o solo tras el control judicial es el criterio `laIlegalidadInvalidaPorSiMisma`. Ese criterio no decide nada en los actos singulares: no son disposiciones.
- **Caso:** un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado: con la lectura adoptada no es actuación válida; con la otra, sí lo es mientras no se anule. Una orden ministerial que infringe un reglamento no deja de ser actuación válida para el modelo hasta que se anula.
- **Fuente:** Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de acuerdo con» significa subordinación a la ley (art. 9.3), con control judicial del art. 106.1 por la vía contencioso-administrativa; la Sinopsis no precisa los efectos de la ilegalidad sobre la validez. Ley 39/2015, arts. 39.1 (los actos se presumen válidos), 47.2 (las disposiciones administrativas que vulneren la Constitución o las leyes son nulas de pleno derecho) y 48.1 (los actos que incurran en cualquier infracción del ordenamiento jurídico, incluso la desviación de poder, son anulables); LJCA, art. 71.1.a (la sentencia estimatoria declara no ser conforme a Derecho y anula la disposición o el acto).


### Artículo 98

#### Interpretación · [CE 98.1] · `def Composicion.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:265`
- **Decisión:** los Ministros figuran en la enumeración sin condición, de modo que un Gobierno sin ningún Ministro no es el del art. 98.1.
- **Caso:** un Gobierno de Presidente y Vicepresidentes, sin ningún Ministro, no es válido; con un solo Ministro, sí.
- **Fuente:** Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98), que llama miembros «necesarios» al Presidente y a los Ministros; Ley 50/1997, art. 1.2: el Gobierno «se compone del Presidente, del Vicepresidente o Vicepresidentes, en su caso, y de los Ministros».

#### Interpretación · [CE 98.2] · `def DecisionPresidente.Admite`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:305`
- **Decisión:** «sin perjuicio» se modela como límite a la coordinación; el cese y la separación del miembro tienen su cauce en los arts. 100 y 101.1 y no son «sustitución en la gestión».
- **Caso:** el Presidente firma él mismo una orden ministerial de Hacienda en lugar del Ministro: el modelo lo rechaza, porque la competencia sobre el departamento es del titular; si el Presidente lo separa (art. 100), no lo sustituye y el modelo nada objeta.
- **Fuente:** Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): la dirección se entiende «sin perjuicio de la competencia y responsabilidad directa de éstos en su gestión», y los Ministros son superiores jerárquicos de sus departamentos; la Sinopsis no afirma que la sustitución esté expresamente prohibida.

#### Simplificación · [CE 98.4] [CE 97] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:10`
- **Decisión:** Las remisiones a leyes de desarrollo se dejan como parámetro (campos `Bool` o `TipoNorma`): la Constitución fija la reserva, no el contenido.
- **Caso:** la reserva de ley del art. 98.4 se comprueba por el rango de la norma que regula el estatuto de los miembros del Gobierno, no por lo que esa norma diga: el contenido está en la Ley 50/1997 y en la Ley 3/2015.
- **Fuente:** Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el contenido se desarrolla en la Ley 50/1997, del Gobierno, y en la Ley 3/2015, de altos cargos.

#### Interpretación · [CE 98.4] · `def ReservaEstatutoMiembros`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:362`
- **Decisión:** el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva se satisface tanto con ley ordinaria como con ley orgánica, y el modelo no excluye ninguna de las dos. La ley ha de ser estatal: ni una ley autonómica ni un Estatuto de Autonomía regulan el estatuto de los miembros del Gobierno de la Nación (arts. 97, 98 y 149.1.1). `satisfaceReservaDeLey` admite también el decreto-ley, con el límite del art. 86.1: no puede regular los elementos estructurales de las instituciones básicas del Estado (STC 60/1986, que solo admite aspectos parciales); ese límite se comprueba en `Ambito.Vedado` (`TituloIII/Leyes.lean`), no aquí.
- **Caso:** un real decreto o una ley autonómica que fijen las incompatibilidades de los Ministros no bastan; una ley ordinaria estatal sí.
- **Fuente:** Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): el Anteproyecto preveía ley orgánica y el texto definitivo dice solo «la ley»; el estatuto está en los arts. 11 a 14 de la Ley 50/1997 y las incompatibilidades en la Ley 3/2015. STC 60/1986, FJ 2, citada por la Sinopsis del art. 86; carácter estatal de la ley, arts. 97, 98 y 149.1.1 CE.


### Artículo 99

#### Simplificación · [CE 99] [CE 114.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:10`
- **Decisión:** `Candidato` es el mismo tipo que el de la investidura del art. 99 (`TituloIV.Candidato`), porque los arts. 114.1 y 114.2 remiten a ese procedimiento, y `Proceso` y `Propuesta` se toman de `TituloIV` para no duplicar el procedimiento de investidura.
- **Caso:** el candidato de una moción de censura adoptada es el mismo sujeto que el de la investidura del art. 99: su nombramiento no vuelve a pasar por la votación de investidura, pero las mayorías y el procedimiento son los mismos tipos.
- **Fuente:** CE 99, 113 y 114; `TituloIV` (arts. 99 y 114.2), que es de donde se toman los tipos.

#### Simplificación · [CE 99.3] [CE 99.5] [CE 90.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:10`
- **Decisión:** El tiempo se cuenta en días (`Dia`): el modelo no distingue horas dentro del día, de modo que «cuarenta y ocho horas» (art. 99.3) son dos días. Los dos meses del art. 99.5 no se convierten en una constante: se cuentan de fecha a fecha con el `Calendario` que recibe el proceso (Reglamento del Congreso, art. 90.1).
- **Caso:** una segunda votación de investidura a las veinticuatro horas de la primera cuenta como un día después; y una investidura que llega el día sesenta y uno desde la primera votación está dentro de plazo si los dos meses se cuentan de fecha a fecha (sesenta y dos días), y fuera si se cuentan como sesenta.
- **Fuente:** Reglamento del Congreso, arts. 171.5 (cuarenta y ocho horas), 172.2 (dos meses a partir de la primera votación) y 90.1 (plazos por días, hábiles; por meses, de fecha a fecha).

#### Criterio · [CE 99.3] [CE 99] · `Criterios.segundaVotacionPuedeSerPosterior`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:96`
- **Bifurcación:** Art. 99.3: la segunda votación de investidura se celebra «cuarenta y ocho horas después de la anterior». `true` = cabe también más tarde, porque las cuarenta y ocho horas son un plazo mínimo de reflexión (lectura adoptada por defecto); `false` = ha de celebrarse exactamente dos días después, que es la lectura literal estricta y se conserva para poder comprobarla. Caso: primera votación el martes y segunda el viernes: con `true`, adoptada por defecto, es la del art. 99.3, porque las cuarenta y ocho horas ya habían pasado; con `false`, no. Fuente: Reglamento del Congreso, art. 171.5 («se procederá a nueva votación cuarenta y ocho horas después de la anterior»); Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99): es un plazo mínimo, de reflexión, que la Presidencia debe fijar lo más cerca posible de él.
- **Lectura por defecto:** `true`
- **Caso:** primera votación el martes y segunda el viernes: con `true`, adoptada por defecto, es la del art. 99.3, porque las cuarenta y ocho horas ya habían pasado; con `false`, no.
- **Fuente:** Reglamento del Congreso, art. 171.5 («se procederá a nueva votación cuarenta y ocho horas después de la anterior»); Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99): es un plazo mínimo, de reflexión, que la Presidencia debe fijar lo más cerca posible de él.

#### Interpretación · [CE 99.3] · `def Propuesta.SegundaConforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:521`
- **Decisión:** se cuenta en días, de modo que cuarenta y ocho horas son dos días, porque el modelo no distingue horas dentro del día (el Reglamento del Congreso, art. 171.5, habla de horas, y su art. 90.1 solo rige para los plazos señalados por días). Si la segunda votación ha de ser exactamente dos días después o cabe más tarde es el criterio `segundaVotacionPuedeSerPosterior`.
- **Caso:** primera votación el martes y segunda el viernes: con la lectura adoptada (plazo mínimo) es la del art. 99.3; con la literal estricta, no, porque no es exactamente dos días después.
- **Fuente:** Reglamento del Congreso, art. 171.5; Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99): es un plazo mínimo, de reflexión, que la Presidencia debe fijar lo más cerca posible de él.

#### Interpretación · [CE 99.3] · `def Propuesta.Coherente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:578`
- **Decisión:** la segunda votación versa sobre «la misma propuesta», de modo que ha de recaer sobre el candidato propuesto y no sobre otro.
- **Caso:** primera votación sobre el candidato A y segunda sobre el B: no es «la misma propuesta», y hay que tramitar una propuesta sucesiva tras las dos votaciones.
- **Fuente:** CE 99.3 y Reglamento del Congreso, arts. 171.5 y 172.1: agotadas las dos votaciones sin confianza «se tramitarán sucesivas propuestas».

#### Interpretación · [CE 99.3] · `def Propuesta.ObtuvoConfianza`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:627`
- **Decisión:** solo cuentan las votaciones del art. 99.3, de modo que una segunda votación celebrada antes de las cuarenta y ocho horas o sobre otro candidato no otorga la confianza. La base de las mayorías es la de los diputados de pleno derecho en el momento de la votación y no el número legal de escaños: es lo que documenta el campo `miembros` de `Votacion`.
- **Caso:** un Congreso de 350 escaños con tres diputados suspendidos que no votan: la mayoría absoluta se mide sobre 347 (hacen falta 174 votos) y no sobre 350 (176).
- **Fuente:** Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la mayoría absoluta «debe calcularse sobre el número efectivo, y no sobre el teórico, de diputados» y «siempre sobre los Diputados de pleno derecho»; Reglamento del Congreso, arts. 171.5 y 172.1.

#### Laguna · [CE 99.5] · `def hayPresidenteAlVencerElPlazo`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:499`
- **Decisión:** [CE 99.5] El precepto manda disolver cuando «transcurrido el plazo de dos meses ... ningún candidato hubiere obtenido la confianza», pero no dice qué pasa con la investidura que llega después: ni si vale, ni si deja sin efecto la disolución ya acordada. El modelo tiene que recibir la regla, porque el texto no la da.
- **Caso:** primera votación el día 0, plazo de dos meses vencido el día 59 y confianza obtenida el día 61: con `true` hay Presidente y no procede disolver; con `false` no lo hay al vencer el plazo y el art. 99.5 manda disolver.
- **Fuente:** texto del art. 99.5 y Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99), que no resuelve el caso de la investidura posterior al vencimiento; Reglamento del Congreso, art. 172.2 (fuentes/es/BOE-A-1982-5196.md), que fija los dos meses desde la primera votación de investidura.

#### Interpretación · [CE 99.5] · `def Proceso.finDelPlazoDeInvestidura`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:836`
- **Decisión:** el plazo se cuenta desde la primera votación de investidura del proceso, no desde la última propuesta tramitada; los dos meses se miden de fecha a fecha y no como un número fijo de días.
- **Caso:** primera votación el 1 de enero de un año no bisiesto: el plazo acaba el 1 de marzo, cincuenta y nueve días después; si la primera votación es el 1 de julio, acaba el 1 de septiembre, sesenta y dos días después.
- **Fuente:** Reglamento del Congreso, art. 172.2 (dos meses a partir de la primera votación de investidura) y art. 90.1 (los plazos por meses se cuentan de fecha a fecha).

#### Interpretación · [CE 99.5] · `def Proceso.ProcedeDisolucion`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:848`
- **Decisión:** una investidura posterior al vencimiento no impide la disolución, porque al vencer el plazo ningún candidato había obtenido la confianza.
- **Caso:** primera votación el 1 de julio y confianza de otra candidatura el 1 de septiembre: de fecha a fecha los dos meses acaban ese mismo día y no procede disolver; contados sesenta días, el plazo habría vencido el 30 de agosto y procedería disolver antes de esa investidura.
- **Fuente:** Reglamento del Congreso, arts. 90.1 y 172.2; Sinopsis del art. 99 (https://constitucion.congreso.es/detalle-articulo?numero=99), que no fija el método de cómputo.

#### Interpretación · [CE 99.5] [CE 115.3] · `def Contexto.porAgotamiento`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1246`
- **Decisión:** los dos meses se cuentan de fecha a fecha con el `Calendario` que se pasa, y el agotamiento se aprecia con los criterios de la investidura del Título IV.
- **Caso:** primera votación el 1 de julio y confianza el 1 de septiembre: con el calendario de fecha a fecha el plazo vence el 1 de septiembre y no hay agotamiento; contado como sesenta días, venció el 30 de agosto.
- **Fuente:** CE 99.5 y 115.3; Reglamento del Congreso, arts. 90.1 (plazos por meses, de fecha a fecha) y 172.2 (dos meses a partir de la primera votación de investidura).


### Artículo 100

#### Interpretación · [CE 100] [CE 99.3] · `def QuienNombraYSepara`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:981`
- **Decisión:** al Presidente no lo separa el Rey —cesa por las causas del art. 101.1— y su nombramiento es el del art. 99.3, tras la investidura; el art. 100 no se extiende a él.
- **Caso:** un Rey que cesa por su sola voluntad a un Presidente del Gobierno: no hay acto que lo haga, porque el Presidente solo cesa por dimisión, fallecimiento, elecciones generales o pérdida de la confianza parlamentaria; a un Ministro, en cambio, sí lo separa el Rey a propuesta del Presidente.
- **Fuente:** Sinopsis del art. 100 (https://constitucion.congreso.es/detalle-articulo?numero=100): el precepto «completa la formación del ejecutivo» con el «mecanismo de nombramiento, y por ende también de cese, de los demás integrantes del Gobierno», y «el nombramiento es acto debido del Monarca que se refrenda por el Presidente del Gobierno»; Ley 50/1997, art. 12.1 («el nombramiento y cese del Presidente del Gobierno se producirá en los términos previstos en la Constitución», es decir, arts. 99 y 101), art. 12.2 («los Vicepresidentes y Ministros serán nombrados y separados por el Rey, a propuesta del Presidente del Gobierno») y art. 2.2.k) (corresponde al Presidente «proponer al Rey el nombramiento y separación de los Vicepresidentes y de los Ministros»).


### Artículo 101

#### Interpretación · [CE 101.1] [CE 115] [CE 101.2] · `def Suceso.ProvocaCese`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1047`
- **Decisión:** la enumeración es taxativa, de modo que ni la disolución de las Cámaras ([CE 115]) ni el cese de un miembro distinto del Presidente hacen cesar al Gobierno entero. El estado «en funciones» ([CE 101.2]) empieza con el cese, no con la disolución: disueltas las Cámaras y antes de las elecciones, el Gobierno conserva sus facultades plenas.
- **Caso:** el Presidente propone la disolución el 1 de mayo y las elecciones se celebran el 30 de junio: el 15 de mayo el Gobierno no está en funciones; lo está desde el 30 de junio hasta que toma posesión el nuevo Gobierno.
- **Fuente:** Sinopsis del art. 101 (https://constitucion.congreso.es/detalle-articulo?numero=101): el cese afecta al Gobierno «en su conjunto» y la remodelación de sus miembros «puede acordarse en cualquier momento por el Presidente»; el Gobierno cesante sigue en funciones hasta la toma de posesión del nuevo (art. 21.2 de la Ley 50/1997, citado por la Sinopsis), y la pérdida de una votación parlamentaria que no sea de confianza —el rechazo del proyecto de Presupuestos, por ejemplo— no hace cesar al Gobierno. Las limitaciones de la Ley 50/1997 se aplican al Gobierno «en funciones» (art. 21.3) y no al que conserva la confianza con las Cámaras disueltas, que el modelo tiene por Gobierno en pleno; la Sinopsis no se pronuncia sobre ese intervalo.

#### Interpretación · [CE 101.2] [CE 101.1] · `def situacionDelGobierno`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1088`
- **Decisión:** el art. 101.2 fija la continuidad, no el alcance de las facultades; el modelo no distingue las del Gobierno en funciones de las del Gobierno en pleno, porque los límites no están en la Constitución sino en la ley que la desarrolla. Quedan fuera, como contenido de la Ley 50/1997, el despacho ordinario de los asuntos públicos (art. 21.3), la prohibición de proponer la disolución de las Cámaras, plantear la cuestión de confianza y proponer la convocatoria de un referéndum consultivo (art. 21.4), la de aprobar el proyecto de Ley de Presupuestos y presentar proyectos de ley (art. 21.5) y la suspensión de las delegaciones legislativas (art. 21.6). Tampoco se formaliza el control parlamentario del Gobierno en funciones, que la doctrina del Tribunal Constitucional mantiene.
- **Caso:** un Gobierno en funciones que aprueba el proyecto de Ley de Presupuestos Generales del Estado y lo remite al Congreso: el art. 21.5 de la Ley 50/1997 lo prohíbe, pero el modelo lo trata igual que si el Gobierno tuviera la confianza vigente.
- **Fuente:** Sinopsis del art. 101 (https://constitucion.congreso.es/detalle-articulo?numero=101): el art. 21.2 de la Ley 50/1997 añade «algo de gran importancia» —la continuidad se produce «con las limitaciones establecidas en esta Ley»— y la Sinopsis describe los apartados 3 a 6; Ley 50/1997, arts. 21.1 a 21.6 (texto consolidado del BOE, última actualización de 3 de enero de 2025, en vigor desde el 3 de abril de 2025); STC 124/2018, de 14 de noviembre, FJ 9 (arts. 66.2 y 110 CE): el Gobierno en funciones está sujeto a las iniciativas de control del Congreso.


### Artículo 102

#### Interpretación · [CE 102.1] · `def TribunalCompetente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1135`
- **Decisión:** la función devuelve el mismo tribunal para todos los miembros; es una comprobación de consistencia de que el precepto no distingue entre el Presidente y los demás, no una regla que decida un caso. Solo alcanza al Gobierno central: los miembros de los gobiernos autonómicos no están cubiertos por el apartado, porque su fuero lo fijan los Estatutos. Según la STC 22/1997, el fuero no se mantiene automáticamente cuando el miembro ha dejado el cargo: lo decide la ley procesal, y el modelo no tiene dimensión temporal.
- **Caso:** un ministro querellado por malversación en el ejercicio de su cargo se juzga en la Sala de lo Penal del Supremo y no en la Audiencia Provincial; un consejero de una Comunidad Autónoma, no.
- **Fuente:** Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): la prerrogativa «únicamente comprende al Presidente y a los demás miembros del Gobierno central», alcanza a todos los ministros con o sin cartera (Ley 50/1997, art. 4.2) y no es un privilegio sustantivo (STC 22/1997).

#### Criterio · [CE 102.2] [CE 102] [CE 169] · `Criterios.elIncisoAlcanzaTambienALaTraicion`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:107`
- **Bifurcación:** Art. 102.2: «por traición o por cualquier delito contra la seguridad del Estado en el ejercicio de sus funciones». `true` = el inciso «en el ejercicio de sus funciones» alcanza también a la traición (lectura adoptada); `false` = alcanza solo al delito contra la seguridad del Estado. Caso: un ministro que entrega secretos oficiales después de dejar el cargo: con la lectura adoptada, la traición fuera de funciones no queda sujeta al requisito especial de acusación; con la otra, sí. Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): «se exige que la eventual comisión del hecho delictivo por el miembro del Gobierno lo haya sido en el ejercicio de sus funciones como tal», enunciando la restricción para «un delito de traición o cualquier otro delito contra la seguridad del Estado en el ejercicio de sus funciones» (el inciso califica el bloque entero). El Reglamento del Congreso, art. 169, no aborda el inciso.
- **Lectura por defecto:** `true`
- **Caso:** un ministro que entrega secretos oficiales después de dejar el cargo: con la lectura adoptada, la traición fuera de funciones no queda sujeta al requisito especial de acusación; con la otra, sí.
- **Fuente:** Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): «se exige que la eventual comisión del hecho delictivo por el miembro del Gobierno lo haya sido en el ejercicio de sus funciones como tal», enunciando la restricción para «un delito de traición o cualquier otro delito contra la seguridad del Estado en el ejercicio de sus funciones» (el inciso califica el bloque entero). El Reglamento del Congreso, art. 169, no aborda el inciso.

#### Interpretación · [CE 102.2] · `def Acusacion.Procedente`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1205`
- **Decisión:** el precepto regula solo ese supuesto y no dice cómo se plantea la acusación en los demás; el modelo no impone ahí ningún requisito y no afirma que baste la iniciativa de un diputado. La base de la cuarta parte son los miembros del Congreso, como precisa el Reglamento. La mayoría absoluta se cuenta sobre votos reales: si los votos emitidos no caben en el Congreso, no hay votación que contar y la acusación no procede.
- **Caso:** con 350 diputados, 88 firmantes y 176 votos favorables procede; con 87 firmantes no, aunque la Cámara vote por unanimidad; por un delito distinto de los del apartado 2 puede acusarse por las vías ordinarias, sin pasar por el Congreso; y una Cámara de 350 diputados que da 300 votos a favor y 300 en contra no ha aprobado nada.
- **Fuente:** Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102) y Reglamento del Congreso, art. 169: la iniciativa ha de firmarla «un número no inferior a la cuarta parte de los miembros del Congreso» y la aprueba la mayoría absoluta de la Cámara (art. 169.1 y 3); `Nucleo/Votacion.lean` para la coherencia de la votación.


### Artículo 103

#### Interpretación · [CE 103.1] · `def ActoAdministrativo.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1349`
- **Decisión:** el servicio objetivo a los intereses generales y el catálogo de principios (`PrincipioAdministracion`) son mandatos de actuación sin supuesto de hecho; la regla comprobable del apartado es el sometimiento pleno, que se modela como condición de validez del acto. La eficacia es el objetivo de la actuación y no un supuesto de hecho: no hay manera de comprobar si un acto es eficaz.
- **Caso:** un acto administrativo ilegal pero muy eficaz no es conforme; uno legal pero poco eficaz sí lo es, porque la eficacia no tiene supuesto de hecho comprobable.
- **Fuente:** Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la eficacia es «el objetivo a alcanzar» y los demás principios son instrumentos; la Sinopsis no da un criterio de comprobación de la eficacia.

#### Interpretación · [CE 103.2] · `def CreacionOrgano.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1376`
- **Decisión:** el precepto no reserva esa creación a una norma con rango de ley ni prohíbe el reglamento; lo que exige es que la norma que crea, rige o coordina el órgano se ajuste a la ley.
- **Caso:** un ministerio crea una subdirección general por real decreto que respeta la ley: el modelo lo da por conforme; si la Constitución exigiera ley formal para crear órganos, no lo sería.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Criterio · [CE 103.3] [CE 86.1] [CE 28.1] [CE 103] [CE 86] · `Criterios.decretoLeySatisfaceLaReservaDelArt103_3`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:118`
- **Bifurcación:** Art. 103.3: «la ley regulará» el estatuto de los funcionarios. `true` = el decreto-ley satisface la reserva, porque tiene rango de ley (art. 86.1) (lectura adoptada); `false` = no la satisface, porque la reserva se entiende de ley formal y el decreto-ley no puede regular los elementos estructurales de una institución básica. Caso: un decreto-ley que regula el sistema de incompatibilidades de los funcionarios: con la lectura adoptada la reserva del art. 103.3 queda satisfecha; con la otra, no, y hace falta ley formal. Las peculiaridades del ejercicio del derecho de sindicación no sirven de ejemplo: inciden en el art. 28.1 y el decreto-ley no puede regular su régimen general (art. 86.1), límite que el modelo comprueba en `Ambito.regimenGeneralDeUnDerechoDelTituloI` (`TituloIII/Leyes.lean`), no en esta reserva. Fuente: Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la reserva «tiene un alcance relativo» (el reglamento puede complementar, dentro de límites), cita varias leyes que regulan la materia y no dice si el decreto-ley la satisface; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86) y STC 60/1986, FJ 2: el decreto-ley no puede «realizar una regulación general ni sentar las líneas esenciales» de un derecho del Título I.
- **Lectura por defecto:** `true`
- **Caso:** un decreto-ley que regula el sistema de incompatibilidades de los funcionarios: con la lectura adoptada la reserva del art. 103.3 queda satisfecha; con la otra, no, y hace falta ley formal. Las peculiaridades del ejercicio del derecho de sindicación no sirven de ejemplo: inciden en el art. 28.1 y el decreto-ley no puede regular su régimen general (art. 86.1), límite que el modelo comprueba en `Ambito.regimenGeneralDeUnDerechoDelTituloI` (`TituloIII/Leyes.lean`), no en esta reserva.
- **Fuente:** Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la reserva «tiene un alcance relativo» (el reglamento puede complementar, dentro de límites), cita varias leyes que regulan la materia y no dice si el decreto-ley la satisface; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86) y STC 60/1986, FJ 2: el decreto-ley no puede «realizar una regulación general ni sentar las líneas esenciales» de un derecho del Título I.

#### Interpretación · [CE 103.3] · `def MateriaEstatutoFuncionarios.ReservadaALaLey`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1430`
- **Decisión:** el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva la satisface la ley ordinaria y también la orgánica; y, al ser una reserva «de alcance relativo», el reglamento puede desarrollar la materia, pero no regularla por sí solo. El modelo no restringe la reserva a la ley estatal: admite también la ley autonómica, porque el apartado no distingue. Si el decreto-ley la satisface es el criterio `decretoLeySatisfaceLaReservaDelArt103_3`. El art. 103.3 no exige ley orgánica por sí solo y esta función no distingue entre las cinco materias del apartado, de modo que el argumento de materia no se usa. Las peculiaridades del ejercicio del derecho de sindicación inciden en el art. 28.1, cuyo régimen general no puede regular el decreto-ley (art. 86.1): ese límite se comprueba en `Ambito.regimenGeneralDeUnDerechoDelTituloI` (`TituloIII/Leyes.lean`), no en esta reserva. La práctica ha regulado las peculiaridades de sindicación funcionarial por ley ordinaria y por decreto legislativo (Ley 9/1987 y EBEP, RDLeg 5/2015), no por ley orgánica.
- **Caso:** el sistema de incompatibilidades de los funcionarios regulado por decreto-ley: con la lectura adoptada la reserva queda satisfecha, porque el decreto-ley tiene rango de ley; con la otra, no, y hace falta ley formal.
- **Fuente:** Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la reserva «tiene un alcance relativo» y el reglamento puede complementarla dentro de límites (STC 235/2000); la Sinopsis no clasifica la reserva como ordinaria u orgánica ni dice si admite decreto-ley. Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86) y STC 60/1986, FJ 2: el decreto-ley no puede regular el régimen general de un derecho del Título I. La Ley 9/1987 y el RDLeg 5/2015, que aprueba el EBEP, son ley ordinaria y decreto legislativo y regulan esas peculiaridades.


### Artículo 104

#### Interpretación · [CE 104.1] · `def DependenciaFuerzasSeguridad`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1488`
- **Decisión:** su misión —proteger el libre ejercicio de los derechos y libertades y garantizar la seguridad ciudadana— es un mandato sin supuesto de hecho y no genera, por sí sola, una regla comprobable; se recoge en este docstring y la regla del apartado es la dependencia. El modelo recoge solo las Fuerzas y Cuerpos del Estado y se queda en el nivel del precepto: la ley reparte después esa dependencia entre los Ministros —el Cuerpo Nacional de Policía depende del Ministro del Interior y la Guardia Civil, del de Interior y del de Defensa en las misiones militares— y atribuye los demás cuerpos a las Comunidades Autónomas y a las Corporaciones Locales, que el modelo no tiene como órganos.
- **Caso:** una orden dirigida a la Guardia Civil por el Congreso de los Diputados no es de su cadena de mando: la da el Gobierno. Un cuerpo policial autonómico, en cambio, no depende del Gobierno del Estado.
- **Fuente:** Sinopsis del art. 104 (https://constitucion.congreso.es/detalle-articulo?numero=104): atribuye a López Ramón (1991) la lectura de que el precepto instituye «las bases para una policía civil» bajo el Gobierno y a Barcelona (2018) la separación orgánica entre lo militar y lo policial, y cita la STC 55/1990, de 28 de marzo, FJ 5: «de la Constitución se deduce que las Fuerzas de Policía están al servicio de la comunidad para garantizar al ciudadano el libre y pacífico ejercicio de los derechos que la Constitución y la Ley les reconocen» y «el art. 104.1 CE trata de asegurar la adaptación del sistema policial, de sus funciones y de sus principios básicos al orden constitucional»; LO 2/1986, de Fuerzas y Cuerpos de Seguridad (última actualización de 29 de julio de 2015), art. 1.1 («la Seguridad Pública es competencia exclusiva del Estado. Su mantenimiento corresponde al Gobierno de la Nación»), art. 2 (las del Estado dependientes del Gobierno de la Nación, los Cuerpos de Policía de las Comunidades Autónomas y los de las Corporaciones Locales) y art. 9 (dependencia del Cuerpo Nacional de Policía y de la Guardia Civil respecto de los Ministros del Interior y de Defensa).

#### Interpretación · [CE 104.2] · `def ReservaFuerzasSeguridad`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1515`
- **Decisión:** la reserva cubre las tres materias del apartado —funciones, principios básicos de actuación y estatutos— y solo la satisface la ley orgánica; el modelo comprueba el rango de la norma y no que regule esas materias, porque el contenido lo fija la ley.
- **Caso:** un real decreto que fija los principios básicos de actuación de la Guardia Civil no satisface la reserva, aunque desarrolle la ley orgánica; la LO 2/1986, que los fija en su art. 5, sí la satisface.
- **Fuente:** Sinopsis del art. 104 (https://constitucion.congreso.es/detalle-articulo?numero=104): la ley orgánica a la que la Constitución encomienda la regulación de ese marco competencial, así como la regulación de «las funciones, principios básicos de actuación y estatutos de las Fuerzas y Cuerpos de Seguridad», es la Ley Orgánica 2/1986; LO 2/1986, arts. 2 (los cuerpos), 5 (principios básicos de actuación) y 11 (misión y funciones); SSTC 86/2014, de 29 de mayo, y 154/2017, de 21 de diciembre, que la integran en el bloque de constitucionalidad para el reparto de competencias.


### Artículo 105

#### Criterio · [CE 105] [CE 103.3] · `Criterios.decretoLeySatisfaceLaReservaDelArt105`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:134`
- **Bifurcación:** Art. 105: «la ley regulará» la audiencia de los ciudadanos, el acceso a archivos y registros y el procedimiento de producción de los actos. `true` = el decreto-ley satisface la reserva, porque tiene rango de ley (lectura adoptada); `false` = no la satisface, por la misma razón que en el art. 103.3. Caso: un decreto-ley que fija el trámite de audiencia de un procedimiento administrativo: con la lectura adoptada la reserva queda satisfecha; con la otra, no. Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la Ley 19/2013, ordinaria, desarrolla el apartado b, y el legislador ha extendido la audiencia a anteproyectos y decretos-leyes; la Sinopsis no dice si el decreto-ley satisface la reserva.
- **Lectura por defecto:** `true`
- **Caso:** un decreto-ley que fija el trámite de audiencia de un procedimiento administrativo: con la lectura adoptada la reserva queda satisfecha; con la otra, no.
- **Fuente:** Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la Ley 19/2013, ordinaria, desarrolla el apartado b, y el legislador ha extendido la audiencia a anteproyectos y decretos-leyes; la Sinopsis no dice si el decreto-ley satisface la reserva.

#### Interpretación · [CE 105] · `def MateriaProcedimiento.ReservadaALaLey`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1555`
- **Decisión:** el precepto no distingue entre ley ordinaria y orgánica, y basta la ley ordinaria (la Ley 19/2013, de transparencia, desarrolla el apartado b). Si el decreto-ley satisface la reserva es el criterio `decretoLeySatisfaceLaReservaDelArt105`: la lectura adoptada lo admite porque tiene rango de ley, y la reserva no impide al reglamento desarrollar la materia.
- **Caso:** un decreto-ley que fija el trámite de audiencia en un procedimiento: con la lectura adoptada la reserva queda satisfecha; con la otra, no, y hace falta ley formal.
- **Fuente:** Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la Ley 19/2013 es ley ordinaria y desarrolla el apartado b, y el legislador ha extendido la audiencia a anteproyectos y decretos-leyes; la STC 110/2018, FJ 4 (con la STC 55/2018, FJ 6 c)), ampara la reserva del apartado c en una garantía constitucional y precisa que no impide «con carácter absoluto o general» la potestad reglamentaria (órganos, plazos, formas de iniciación y terminación, publicación e informes). El límite de intimidad del apartado b (art. 18) opera en los límites materiales del decreto-ley (`TituloIII/Leyes.lean`, art. 86.1). La Sinopsis no dice si el decreto-ley satisface la reserva.


### Artículo 106

#### Interpretación · [CE 106.1] · `def ActoAdministrativo.Controlable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1624`
- **Decisión:** el precepto atribuye el control, no fija la consecuencia —nulidad, anulabilidad— ni el alcance de la sentencia, que quedan a la ley; y no condiciona el control a que el acto sea ilegal: la LJCA (art. 1.1) somete a los Tribunales toda la actuación administrativa sujeta al Derecho Administrativo y toda disposición general de rango inferior a la ley, de modo que el predicado describe la causa de anulación y no la existencia del control.
- **Caso:** un reglamento contrario a la ley: un juez puede inaplicarlo en el pleito concreto o un tribunal anularlo con efectos generales; la Constitución no escoge, lo hace la ley.
- **Fuente:** Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): el control abarca reglamentos y actos, incluida la desviación de poder, y la consecuencia —anulación con efectos generales (LJCA, art. 46) o solo para el caso (LOPJ, art. 6)— la fija la ley; la nulidad y la anulabilidad están en los arts. 47 y 48 de la Ley 39/2015.

#### Interpretación · [CE 106.1] · `def Actuacion.Controlable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1670`
- **Decisión:** el predicado describe la causa de anulación, no la existencia del control, que alcanza a toda disposición general (LJCA, art. 1.1); la actuación singular tiene el suyo en `ActoAdministrativo.Controlable`.
- **Caso:** una orden ministerial que fija una tasa sin habilitación legal se enjuicia y se anula con efectos generales; una que se ajusta a la ley se enjuicia igual y la pretensión se desestima.
- **Fuente:** LJCA, art. 1.1 («conocerán de las pretensiones … en relación con la actuación de las Administraciones públicas sujeta al Derecho Administrativo, con las disposiciones generales de rango inferior a la Ley»); Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): el control abarca reglamentos y actos, incluida la desviación de poder.

#### Interpretación · [CE 106.2] · `def Lesion.Indemnizable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1709`
- **Decisión:** la ley fija «los términos» del derecho; aquí se formaliza el supuesto de hecho que determina la Constitución y no esos términos. La lesión ha de ser además antijurídica, efectiva, evaluable económicamente e individualizada, pero la Sinopsis sitúa esos requisitos en la ley de desarrollo (Ley 40/2015, art. 34.1) y no en el texto constitucional, de modo que el modelo no los pide. El «deber jurídico de soportar» no es una segunda excepción constitucional: el art. 34.1 de la Ley 40/2015 lo formula como reverso de la antijuridicidad («sólo serán indemnizables las lesiones … provenientes de daños que éste no tenga el deber jurídico de soportar»), que es donde el modelo lo deja.
- **Caso:** una farola que cae por mantenimiento defectuoso —funcionamiento anormal— es indemnizable aunque nadie fuera culpable; una riada imprevisible y extraordinaria es fuerza mayor y no lo es; una avería interna e imprevisible del propio servicio —caso fortuito— sí lo es, porque la fuerza mayor ha de ser exterior al servicio.
- **Fuente:** Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): la responsabilidad es objetiva, «sin culpa», y solo se excluye la fuerza mayor. Ley 40/2015, art. 32.1: responde la Administración por el funcionamiento «normal o anormal de los servicios públicos salvo en los casos de fuerza mayor o de daños que el particular tenga el deber jurídico de soportar de acuerdo con la Ley»; art. 34.1 in fine: solo se exceptúan los daños que «no se hubiesen podido prever o evitar según el estado de los conocimientos de la ciencia o de la técnica». STC 15/2016, FJ 3: la responsabilidad es objetiva «por cualquier funcionamiento normal o anormal del servicio público, según … el art. 32.1» de la Ley 40/2015.

#### Simplificación · [CE 106.2] · `def Lesion.Indemnizable`

- **Dónde:** `LeyEspanola/CE/TituloIV.lean:1709`
- **Decisión:** el modelo no distingue el funcionamiento normal del anormal; la ley hace responder por los dos (art. 32.1) y el criterio no cambia el resultado.
- **Caso:** una farola que cae por mantenimiento defectuoso —funcionamiento anormal— es indemnizable aunque nadie fuera culpable; una riada imprevisible y extraordinaria es fuerza mayor y no lo es; una avería interna e imprevisible del propio servicio —caso fortuito— sí lo es, porque la fuerza mayor ha de ser exterior al servicio.
- **Fuente:** Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): la responsabilidad es objetiva, «sin culpa», y solo se excluye la fuerza mayor. Ley 40/2015, art. 32.1: responde la Administración por el funcionamiento «normal o anormal de los servicios públicos salvo en los casos de fuerza mayor o de daños que el particular tenga el deber jurídico de soportar de acuerdo con la Ley»; art. 34.1 in fine: solo se exceptúan los daños que «no se hubiesen podido prever o evitar según el estado de los conocimientos de la ciencia o de la técnica». STC 15/2016, FJ 3: la responsabilidad es objetiva «por cualquier funcionamiento normal o anormal del servicio público, según … el art. 32.1» de la Ley 40/2015.


### Artículo 110

#### Interpretación · [CE 110.1] · `def Reclamacion.DeUnMiembroDelGobierno`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:194`
- **Decisión:** el predicado describe el supuesto que el apartado afirma —la reclamación de un miembro del Gobierno— y no niega que las Cámaras puedan reclamar la presencia de otras personas: el art. 109 permite requerir a las autoridades y funcionarios, el art. 76.2 hace obligatoria la comparecencia ante las comisiones de investigación y los Reglamentos de las Cámaras regulan otras comparecencias (Reglamento del Congreso, arts. 44.3, 44.4 y 202.3). El apartado no se pronuncia sobre ellas.
- **Caso:** una comisión del Senado cita a un secretario de Estado: no es «un miembro del Gobierno» y el predicado devuelve `False`, que aquí solo quiere decir que este apartado no lo prevé, no que lo prohíba.
- **Fuente:** Sinopsis del art. 110 (https://constitucion.congreso.es/detalle-articulo?numero=110): las Cámaras «también pueden requerir a autoridades y funcionarios» (art. 109) y no hay «obligación legal de comparecer» de los miembros del Gobierno; Reglamento del Congreso, arts. 44.3 y 44.4 (presencia de autoridades y personal funcionario y comparecencia de otras personas competentes en la materia).

#### Interpretación · [CE 110.2] · `def TieneLaFacultad`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:225`
- **Decisión:** el apartado atribuye esas facultades a los miembros del Gobierno y no dice nada de los demás sujetos, de modo que el modelo no les niega el acceso: el art. 109 regula el requerimiento de información y ayuda a autoridades y funcionarios, el art. 76.2 la comparecencia ante las comisiones de investigación y los Reglamentos de las Cámaras la presencia de otros sujetos (Reglamento del Congreso, arts. 44.3, 44.4 y 202.3). `TieneLaFacultad .otro _` dice que el precepto no se lo atribuye a él, no que se lo prohíba.
- **Caso:** un ministro que no es diputado asiste al Pleno y pide la palabra: tiene la facultad de acceso. Un asesor sin cargo no la tiene por este apartado, aunque el Reglamento pueda admitirlo en sesiones públicas.
- **Fuente:** Sinopsis del art. 110 (https://constitucion.congreso.es/detalle-articulo?numero=110): los miembros del Gobierno «tienen acceso a las sesiones de las Cámaras y a sus Comisiones y la facultad de hacerse oír en ellas», y pedir que informen funcionarios es «una facultad de proponer»; Reglamento del Congreso, art. 202.3 (los miembros del Gobierno podrán comparecer asistidos de autoridades y personal funcionario).


### Artículo 111

#### Criterio · [CE 111.1] [CE 165] [CE 111] · `Criterios.tiempoPorSesionSatisfaceElMinimoSemanal`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:94`
- **Bifurcación:** Art. 111.1: «los Reglamentos establecerán un tiempo mínimo semanal». El Reglamento del Congreso reserva dos horas cada semana con sesión ordinaria del Pleno (art. 191) y el del Senado, sesenta minutos en cada sesión plenaria (art. 165). `true` = el tiempo por sesión satisface el mínimo semanal del apartado (lectura adoptada); `false` = no lo satisface, porque no se fija por semana. Caso: los sesenta minutos por sesión plenaria del Senado: con la lectura adoptada cumplen el apartado; con la otra, no, porque no hay un tiempo mínimo semanal. Fuente: Reglamento del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta minutos al desarrollo de preguntas, a no ser que el orden del día esté enteramente reservado a otros temas»); Reglamento del Congreso, art. 191; Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido con las dos fórmulas («se cumple al preverse» en los arts. 191 RC y 165 RS).
- **Lectura por defecto:** `true`
- **Caso:** los sesenta minutos por sesión plenaria del Senado: con la lectura adoptada cumplen el apartado; con la otra, no, porque no hay un tiempo mínimo semanal.
- **Fuente:** Reglamento del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta minutos al desarrollo de preguntas, a no ser que el orden del día esté enteramente reservado a otros temas»); Reglamento del Congreso, art. 191; Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido con las dos fórmulas («se cumple al preverse» en los arts. 191 RC y 165 RS).

#### Interpretación · [CE 111.1] · `def SometidoAInterpelaciones`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:272`
- **Decisión:** el predicado describe el deber que el apartado impone al Gobierno y a sus miembros y no niega que otros sujetos puedan estar sometidos a preguntas por otras vías (los Reglamentos de las Cámaras lo regulan); el apartado no se pronuncia sobre ellos.
- **Caso:** un diputado pregunta a la Presidenta del Congreso sobre un asunto de su Cámara: el art. 111.1 no la obliga, porque no es una pregunta al Gobierno; puede ser requerida por otras vías (comparecencias, Reglamento del Congreso, art. 44.4).
- **Fuente:** Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que trata solo del Gobierno; Reglamento del Congreso, art. 185 («las diputadas y los diputados podrán formular preguntas al Gobierno y a sus miembros»); Reglamento del Senado, art. 160.1.

#### Interpretación · [CE 111.1] · `def ReglamentoCamara.CumpleTiempoMinimo`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:307`
- **Decisión:** el tiempo se mide en minutos, que es como lo cuentan los Reglamentos, y no en días de la semana; si el tiempo reservado por sesión plenaria satisface el mínimo semanal es el criterio `tiempoPorSesionSatisfaceElMinimoSemanal`.
- **Caso:** el Reglamento del Congreso reserva dos horas semanales (120 minutos, que cumplen el apartado) y el del Senado sesenta minutos por sesión plenaria: con la lectura adoptada también cumple; con la otra, no, porque no se fija por semana. / el Senado no fija tiempo mínimo semanal a las interpelaciones; el modelo lo da por cumplido con los sesenta minutos de preguntas.
- **Fuente:** Reglamento del Congreso, art. 191 («las semanas en que exista sesión ordinaria del Pleno se dedicarán, por regla general, dos horas como tiempo mínimo, a preguntas e interpelaciones»); Reglamento del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta minutos al desarrollo de preguntas, a no ser que el orden del día esté enteramente reservado a otros temas»); Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido con las dos fórmulas y no utiliza la unidad «días de la semana». / Reglamento del Senado, arts. 165 y 170 a 174; Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111).

#### Simplificación · [CE 111.1] · `def ReglamentoCamara.CumpleTiempoMinimo`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:307`
- **Decisión:** el art. 165 del Reglamento del Senado reserva esos sesenta minutos «al desarrollo de preguntas» y no a las interpelaciones, que el art. 111.1 nombra también y que los arts. 170 a 174 del mismo Reglamento regulan sin tiempo mínimo garantizado. El modelo da un solo quantum a «esta clase de debate» y no distingue los dos instrumentos.
- **Caso:** el Reglamento del Congreso reserva dos horas semanales (120 minutos, que cumplen el apartado) y el del Senado sesenta minutos por sesión plenaria: con la lectura adoptada también cumple; con la otra, no, porque no se fija por semana. / el Senado no fija tiempo mínimo semanal a las interpelaciones; el modelo lo da por cumplido con los sesenta minutos de preguntas.
- **Fuente:** Reglamento del Congreso, art. 191 («las semanas en que exista sesión ordinaria del Pleno se dedicarán, por regla general, dos horas como tiempo mínimo, a preguntas e interpelaciones»); Reglamento del Senado, art. 165 («en cada sesión plenaria se dedicarán al menos sesenta minutos al desarrollo de preguntas, a no ser que el orden del día esté enteramente reservado a otros temas»); Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111), que da el mandato por cumplido con las dos fórmulas y no utiliza la unidad «días de la semana». / Reglamento del Senado, arts. 165 y 170 a 174; Sinopsis del art. 111 (https://constitucion.congreso.es/detalle-articulo?numero=111).


### Artículo 112

#### Interpretación · [CE 112] · `def CuestionDeConfianza.Otorgada`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:422`
- **Decisión:** «mayoría simple de los Diputados» se lee como más votos a favor que en contra, que es la mayoría que cuenta `Mayoria.simple`; las abstenciones no suman ni restan, porque la confianza no se mide sobre los miembros de la Cámara.
- **Caso:** 120 votos a favor, 100 en contra y 130 abstenciones sobre 350 diputados: la confianza se entiende otorgada, aunque las abstenciones sean más numerosas que los votos a favor.
- **Fuente:** Reglamento del Congreso, art. 174.1 (quién la plantea y ante qué Cámara) y art. 174.5 (mayoría simple); Sinopsis del art. 112 (https://constitucion.congreso.es/detalle-articulo?numero=112), que lee la mayoría simple como «más votos a favor que en contra» y no cuenta las abstenciones.


### Artículo 113

#### Simplificación · [CE 113] [CE 169.3] [CE 112] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:10`
- **Decisión:** La votación se reduce a sus votos a favor, en contra y abstenciones: las mayorías se cuentan sobre los miembros de derecho (`Nucleo/Votacion.lean`), que son los diputados de pleno derecho en el momento de la votación y no el número legal de escaños.
- **Caso:** un Congreso de 350 escaños con tres diputados suspendidos que no votan: la mayoría absoluta se mide sobre 347 (hacen falta 174 votos) y no sobre 350 (176).
- **Fuente:** Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la mayoría absoluta se calcula «sobre el número efectivo, y no sobre el teórico, de diputados» y «siempre sobre los Diputados de pleno derecho»; Reglamento del Congreso, arts. 169.3, 177.5 y 204.4; LOPJ, art. 567.2. (El art. 174.5, en su redacción de 2025, escribe «mayoría simple de los miembros de la Cámara» para la cuestión de confianza; la Sinopsis del art. 112 lee la mayoría simple como «más votos a favor que en contra», que es la que usa `Mayoria.simple`.)

#### Simplificación · [CE 113] · `inductive Fase`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:722`
- **Decisión:** `Fase` tiene tres estados —`presentada`, `aprobada` y `rechazada`— y no modela la retirada de una moción por sus firmantes: el Reglamento regula la retirada de proyectos y proposiciones de ley (arts. 128 y 129), pero no la de la moción de censura, y los dos preceptos que fijan su desenlace hablan solo de moción «rechazada» (art. 179 del Reglamento) y de moción que «no fuere aprobada» (art. 113.4). Una moción retirada antes de la votación queda, pues, en `presentada`.
- **Caso:** moción presentada el lunes 7 y retirada el martes 8: en el modelo no hay paso que la retire, así que sigue contando como moción en trámite y la propuesta de disolver el Congreso sigue prohibida por el art. 115.2; con un estado `retirada`, la prohibición cesaría el martes 8.
- **Fuente:** CE 113.4 («si la moción de censura no fuere aprobada por el Congreso, sus signatarios no podrán presentar otra durante el mismo período de sesiones»); Reglamento del Congreso, art. 179 («quienes hayan firmado una moción de censura rechazada no podrán firmar otra durante el mismo período de sesiones»), que tampoco prevé la retirada; arts. 128 y 129 del Reglamento, que sí la regulan para los proyectos y las proposiciones de ley.

#### Interpretación · [CE 113.1] [CE 113.2] [CE 113.3] · `def transicion`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:753`
- **Decisión:** los plazos se cuentan con el `Calendario` que se pasa, y el de cinco días desde la primera moción, que puede no ser la que se vota si hay alternativas. La ventana de las alternativas se mide también desde la primera moción —el Reglamento la cuenta «desde la presentación de la moción de censura», art. 176.2—, de modo que presentar una alternativa en plazo no reabre el plazo para otra. Una votación incoherente no se cuenta: no hay desenlace que sacar de unos votos que no caben en la Cámara.
- **Caso:** moción presentada un viernes y votada el miércoles siguiente: con días hábiles faltan días y la transición no procede; con días naturales habría transcurrido el plazo. Y una votación de 200 a favor y 200 en contra en un Congreso de 350 diputados no adopta ni rechaza la moción: los 400 votos emitidos no caben en la Cámara.
- **Fuente:** Reglamento del Congreso, arts. 176.2, 177.4 y 90.1; CE 113.1 («mayoría absoluta del Congreso», que se cuenta sobre votos de miembros reales); Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la mayoría se calcula sobre los diputados de pleno derecho; `Nucleo/Votacion.lean` para la coherencia de la votación.

#### Interpretación · [CE 113.2] · `def Mocion.BienPropuesta`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:499`
- **Decisión:** el candidato es un campo obligatorio de la estructura, de modo que una moción sin candidato no es la del art. 113.2. Los firmantes se cuentan sin repetir —un diputado firma una vez, así que las repeticiones de un mismo nombre no suman— y la décima parte se compara con los diputados de pleno derecho del Congreso. El Reglamento añade que el candidato «haya aceptado la candidatura», y ese dato es el campo `candidatoHaAceptado`.
- **Caso:** con 350 diputados bastan 35 firmantes distintos, y 35 firmas del mismo diputado no bastan; un candidato que no ha aceptado la candidatura impide que la Mesa admita la moción a trámite. / una moción propuesta por 35 diputados cuyo candidato es un senador o un ciudadano sin cargo está bien propuesta y, adoptada, le hace Presidente (art. 114.2); si se exigiera la condición de diputado, la misma moción no se admitiría a trámite.
- **Fuente:** Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113), que recoge la comprobación de firmantes, motivación y candidato por la Mesa (art. 176.1 del Reglamento del Congreso); Reglamento del Congreso, art. 175.2: la moción ha de incluir «un candidato o candidata a la Presidencia del Gobierno que haya aceptado la candidatura» y proponerla «al menos, por la décima parte de la Cámara». / CE 113.2 y Reglamento del Congreso, art. 175.2, que no exigen la condición de diputado; Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): «en el pasado se teorizó, a mi juicio sin fundamento, si el candidato debiera ser diputado. Lo cierto es que ya no es solo que tal limitación no está prevista en ningún sitio [...] sino que la práctica ha arrojado que los candidatos han sido, en efecto, diputados, pero también un senador e, incluso, ciudadanos que no tenían la condición de parlamentarios ni ostentaban cargo público o representativo alguno».

#### Interpretación · [CE 113.2] · `def Mocion.BienPropuesta`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:499`
- **Decisión:** el candidato propuesto no ha de ser Diputado. El art. 113.2 pide «un candidato a la Presidencia del Gobierno» y el Reglamento le añade solo la aceptación de la candidatura, sin condición de escaño; por eso `candidato` es un número que no se comprueba contra `firmantes` ni contra la Cámara.
- **Caso:** con 350 diputados bastan 35 firmantes distintos, y 35 firmas del mismo diputado no bastan; un candidato que no ha aceptado la candidatura impide que la Mesa admita la moción a trámite. / una moción propuesta por 35 diputados cuyo candidato es un senador o un ciudadano sin cargo está bien propuesta y, adoptada, le hace Presidente (art. 114.2); si se exigiera la condición de diputado, la misma moción no se admitiría a trámite.
- **Fuente:** Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113), que recoge la comprobación de firmantes, motivación y candidato por la Mesa (art. 176.1 del Reglamento del Congreso); Reglamento del Congreso, art. 175.2: la moción ha de incluir «un candidato o candidata a la Presidencia del Gobierno que haya aceptado la candidatura» y proponerla «al menos, por la décima parte de la Cámara». / CE 113.2 y Reglamento del Congreso, art. 175.2, que no exigen la condición de diputado; Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): «en el pasado se teorizó, a mi juicio sin fundamento, si el candidato debiera ser diputado. Lo cierto es que ya no es solo que tal limitación no está prevista en ningún sitio [...] sino que la práctica ha arrojado que los candidatos han sido, en efecto, diputados, pero también un senador e, incluso, ciudadanos que no tenían la condición de parlamentarios ni ostentaban cargo público o representativo alguno».

#### Interpretación · [CE 113.3] · `def votacionProcede`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:532`
- **Decisión:** los cinco días son hábiles, de modo que se cuentan con el `Calendario` que se pasa; los períodos sin sesiones del art. 90.2 del Reglamento se recogen en el campo `habil` de ese calendario.
- **Caso:** moción presentada un viernes: con días hábiles la votación no cabe antes del viernes de la semana siguiente (cinco días hábiles después) y con días naturales cabría el miércoles.
- **Fuente:** Reglamento del Congreso, arts. 177.4 («no podrá ser anterior al transcurso de cinco días desde la presentación de la primera en el Registro General») y 90.1 («los plazos señalados por días en este Reglamento se computarán en días hábiles»); Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): «resulta aplicable el artículo 90.1 del Reglamento del Congreso», que computa los plazos por días en días hábiles.

#### Interpretación · [CE 113.3] · `def Mocion.AdmiteAlternativaEn`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:551`
- **Decisión:** los dos días son hábiles y se cuentan desde el día siguiente a la presentación, que no se cuenta («dentro de los dos días siguientes a la presentación», Reglamento del Congreso), como en el resto de plazos por días. El día en que se presenta la alternativa ha de ser además hábil: los «dos días siguientes» son días de plazo y un día inhábil no lo es, así que el sábado y el domingo no admiten moción alternativa. El plazo lo fija la Mesa al calificar la primera moción, de modo que el modelo lo calcula con el `Calendario` que se pasa; los períodos sin sesiones del art. 90.2 del Reglamento se recogen en el campo `habil` de ese calendario.
- **Caso:** moción presentada un viernes: con días hábiles caben alternativas el lunes y el martes; con días naturales, el sábado y el domingo, y el lunes ya no. Con el calendario de fines de semana y la primera moción presentada el viernes 4, el sábado 5 y el domingo 6 caen dentro de los dos días siguientes y, en cambio, no admiten alternativa; con la sola ventana de días, el sábado contaría como uno de los dos.
- **Fuente:** Reglamento del Congreso, arts. 176.2 («dentro de los dos días siguientes a la presentación de la moción de censura podrán presentarse mociones alternativas») y 90.1 (los plazos por días se computan en días hábiles); Sinopsis del art. 113, que aplica el art. 90.1 al cómputo.

#### Simplificación · [CE 113.4] [CE 113] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:10`
- **Decisión:** El «periodo de sesiones» del art. 113.4 se identifica con un número. El Reglamento del Congreso imputa al período siguiente el de la moción presentada entre períodos (art. 179), y así se anota en el campo `sesion` de cada moción.
- **Caso:** una moción rechazada presentada el 15 de enero se imputa al período febrero-junio, de modo que sus firmantes no pueden firmar otra hasta septiembre; presentada el 15 de octubre, consume el período septiembre-diciembre y pueden volver a firmar en febrero.
- **Fuente:** Reglamento del Congreso, art. 179: «la presentada en período entre sesiones se imputará al siguiente período de sesiones»; Sinopsis del art. 113, que no define el período de sesiones.


### Artículo 114

#### Interpretación · [CE 114.1] [CE 112] · `def efectoDeLaNegativa`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:928`
- **Decisión:** el art. 114.1 presupone la cuestión de confianza del art. 112, de modo que una cuestión mal planteada —la que no reúne los requisitos de `CuestionDeConfianza.BienPlanteada`— no abre el procedimiento del art. 99 aunque la votación sea adversa al Gobierno.
- **Caso:** cuestión planteada ante el Senado con 100 votos a favor y 140 en contra: no hay negativa de confianza del Congreso y el Gobierno no dimite.
- **Fuente:** CE 112 y 114.1, que remiten el primero al planteamiento «ante el Congreso de los Diputados» y el segundo a «si el Congreso niega su confianza»; Reglamento del Congreso, art. 174.1.


### Artículo 115

#### Interpretación · [CE 115.1] · `def Disolucion.Requisitos`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1165`
- **Decisión:** la disolución del art. 99.5 alcanza a las dos Cámaras y no a una sola, porque el precepto dice que «el Rey disolverá ambas Cámaras»; disolver únicamente el Congreso por esa causa no es la disolución que el apartado manda. La del art. 115.1 sí puede recaer sobre el Congreso, el Senado o las Cortes Generales, porque el apartado 1 no dice cuál.
- **Caso:** agotados los dos meses de investidura, el Rey disuelve Congreso y Senado (RD 184/2016 y RD 551/2019): cumple el apartado; disolver solo el Congreso por la misma causa, no.
- **Fuente:** CE 99.5 («el Rey disolverá ambas Cámaras y convocará nuevas elecciones con el refrendo del Presidente del Congreso») frente a CE 115.1; RD 184/2016, de 3 de mayo, y RD 551/2019, de 24 de septiembre, que disolvieron Congreso y Senado; Sinopsis del art. 115 (https://constitucion.congreso.es/detalle-articulo?numero=115).

#### Interpretación · [CE 115.1] [CE 116.5] · `def Disolucion.PermitidaPorEstado`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1218`
- **Decisión:** se toma la literalidad del precepto, y se decide también el caso de la disolución conjunta: las Cortes Generales están formadas por el Congreso y el Senado (art. 66.1), de modo que disolverlas arrastra la disolución del Congreso y queda prohibido mientras dure el estado. No es una cuestión abierta.
- **Caso:** declarado el estado de alarma, la propuesta de disolver las Cortes Generales no cabe; la de disolver solo el Senado, sí.
- **Fuente:** CE 66.1 y CE 116.5; Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116): «no puede disolverse durante su vigencia el Congreso»; la Sinopsis del art. 115 no trata el punto.

#### Interpretación · [CE 115.2] · `def Disolucion.PermitidaPorCensura`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1191`
- **Decisión:** el apartado 2 no nombra objeto, de modo que la prohibición no se limita a la Cámara ante la que se plantea la censura: alcanza a las tres del apartado 1, también a la disolución que solo afecte al Senado, y cubre toda la tramitación de la moción.
- **Caso:** calificada una moción de censura en el Congreso, la propuesta de disolver solo el Senado no cabe; leída la prohibición como referida únicamente al Congreso, cabría y el Gobierno convocaría elecciones al Senado mientras se debate su censura.
- **Fuente:** CE 115.2; Sinopsis del art. 115 (https://constitucion.congreso.es/detalle-articulo?numero=115).

#### Simplificación · [CE 115.3] [CE 99.5] [CE 90.1] [CE 115] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:10`
- **Decisión:** El tiempo se cuenta en días (`Dia`). Los plazos en meses o años no se convierten en constantes: su cómputo es un parámetro (`diasPorAnio` en el art. 115.3) o se cuenta de fecha a fecha con el `Calendario` que se pasa (los dos meses del art. 99.5, Reglamento del Congreso, art. 90.1).
- **Caso:** una disolución decretada el 15 de febrero de 2024 y otra propuesta el 14 de febrero de 2025: han pasado 365 días, que bastan con `diasPorAnio = 365`, pero no el año de fecha a fecha, porque 2024 fue bisiesto y el año se cumple el 15 de febrero de 2025.
- **Fuente:** Sinopsis del art. 115 (https://constitucion.congreso.es/detalle-articulo?numero=115): el año se cuenta desde la disolución anterior y no desde la constitución de la nueva Cámara; ninguna fuente admitida fija cómo se cuenta un año en días. Reglamento del Congreso, art. 90.1, para los meses.


### Artículo 116

#### Simplificación · [CE 116] [CE 55.1] [CE 116.2] [CE 13] [CE 55] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:21`
- **Decisión:** El estado del art. 116 en vigor se toma del `Coyuntura` del núcleo, no de las estructuras de declaración del Título V: los dos módulos describen el mismo hecho desde lados distintos y aquí se enlazan solo donde el texto lo exige (qué estados suspenden derechos y cuáles no).
- **Caso:** declarado el estado de alarma, ningún derecho del art. 55.1 queda suspendido aunque la declaración sea conforme con el art. 116.2.
- **Fuente:** texto de los arts. 55.1 y 116.2; LO 4/1981, arts. 13 y 32.1 (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55 (https://constitucion.congreso.es/detalle-articulo?numero=55).

#### Interpretación · [CE 116] [CE 161.1] [CE 11.1] [CE 53.1] [CE 86.1] [CE 1] · `def TipoNorma.satisfaceReservaDeLey`

- **Dónde:** `LeyEspanola/Nucleo/Normas.lean:51`
- **Decisión:** el decreto de alarma o de excepción tiene «rango o valor de ley» a efectos de su control por el Tribunal Constitucional, pero no es una fuente con la que el Gobierno pueda desarrollar las materias reservadas a la ley: su contenido lo acota la LO 4/1981 y se limita a la situación excepcional. Por eso `rangoDeLey` (objeto del control del art. 161.1.a) y esta función (fuente apta para una reserva) se separan.
- **Caso:** un real decreto de declaración del estado de alarma no puede regular con carácter general la adquisición de la nacionalidad (art. 11.1, «de acuerdo con lo establecido por la ley») ni el ejercicio de un derecho del Capítulo segundo (art. 53.1); un decreto-ley sí cuenta como ley, con los límites del art. 86.1.
- **Fuente:** Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116), que cita el ATC 7/2012 y la STC 83/2016 para el «rango o valor de ley» del decreto de alarma «a efectos de control»; LO 4/1981, arts. 1 y 6 (fuentes/es/BOE-A-1981-12774.md), que acotan su contenido. La exclusión como fuente de las reservas es lectura del modelo: no encontrada en las fuentes admitidas como regla expresa.

#### Laguna · [CE 116.2] · `def duracionDeLaAlarmaConProrroga`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:476`
- **Decisión:** [CE 116.2] El precepto fija un plazo máximo de quince días a la declaración del estado de alarma y exige autorización del Congreso para prorrogar «dicho plazo», pero no fija plazo máximo a la prórroga, y la ley orgánica que lo desarrolla tampoco: deja al Congreso «el alcance y las condiciones vigentes durante la prórroga», sin cifra. El modelo no inventa un tope y recibe los días de la prórroga como parámetro.
- **Caso:** una alarma declarada por quince días y prorrogada noventa más dura ciento cinco días y no incumple ninguna cifra del art. 116.2, porque el texto no da ninguna para la prórroga.
- **Fuente:** texto del art. 116.2 y LO 4/1981, art. 6.2 (fuentes/es/BOE-A-1981-12774.md): «Sólo se podrá prorrogar con autorización expresa del Congreso de los Diputados, que en este caso podrá establecer el alcance y las condiciones vigentes durante la prórroga»; Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116).

#### Interpretación · [CE 116.2] · `def ProrrogaAlarma.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1526`
- **Decisión:** la Constitución no fija un plazo máximo para la prórroga —solo para la declaración— y la ley de desarrollo deja al Congreso «establecer el alcance y las condiciones vigentes durante la prórroga»; el modelo no pone tope de días a la prórroga y, en cambio, exige que sea el Congreso quien fije su duración y su alcance, porque una prórroga de duración abierta, gobernada por el Gobierno o cuyas condiciones quedan a disposición del Gobierno no es la que el apartado autoriza.
- **Caso:** la prórroga de seis meses del Real Decreto 956/2020, de 3 de noviembre —del 9 de noviembre de 2020 al 9 de mayo de 2021, 181 días—, autorizada por el acuerdo del Congreso de 29 de octubre de 2020: el Congreso sí fijó la duración, pero no el alcance ni las condiciones, que quedaron en manos del Gobierno, y por eso la prórroga no es conforme. Es el vicio que aprecia la STC 183/2021. La de 25 de marzo de 2020, de quince días, con la duración y las condiciones fijadas por el Congreso, sí lo es.
- **Fuente:** CE 116.2 («sin cuya autorización no podrá ser prorrogado dicho plazo»); LO 4/1981, art. 6.2 (fuentes/es/BOE-A-1981-12774.md): «Sólo se podrá prorrogar con autorización expresa del Congreso de los Diputados, que en este caso podrá establecer el alcance y las condiciones vigentes durante la prórroga»; Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116): la STC 183/2021, de 27 de octubre, FJ 8, sobre la autorización de la prórroga por el Congreso y su alcance, y el ATC 7/2012 y la STC 83/2016 para el valor de ley del acto de autorización.

#### Interpretación · [CE 116.2] · `def ProrrogaAlarma.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1526`
- **Decisión:** que el art. 6.2 de la LO 4/1981 diga que el Congreso «podrá establecer el alcance y las condiciones» no convierte eso en una facultad renunciable. El Congreso autoriza la prórroga y con ella su alcance y sus condiciones: no puede desapoderarse de fijarlos, porque entonces el Gobierno prorrogaría el estado en los términos que él mismo eligiera. Así lo lee la STC 183/2021, FJ 8, y por eso el dato entra en la conformidad y no queda como mera facultad.
- **Caso:** la prórroga de seis meses del Real Decreto 956/2020, de 3 de noviembre —del 9 de noviembre de 2020 al 9 de mayo de 2021, 181 días—, autorizada por el acuerdo del Congreso de 29 de octubre de 2020: el Congreso sí fijó la duración, pero no el alcance ni las condiciones, que quedaron en manos del Gobierno, y por eso la prórroga no es conforme. Es el vicio que aprecia la STC 183/2021. La de 25 de marzo de 2020, de quince días, con la duración y las condiciones fijadas por el Congreso, sí lo es.
- **Fuente:** CE 116.2 («sin cuya autorización no podrá ser prorrogado dicho plazo»); LO 4/1981, art. 6.2 (fuentes/es/BOE-A-1981-12774.md): «Sólo se podrá prorrogar con autorización expresa del Congreso de los Diputados, que en este caso podrá establecer el alcance y las condiciones vigentes durante la prórroga»; Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116): la STC 183/2021, de 27 de octubre, FJ 8, sobre la autorización de la prórroga por el Congreso y su alcance, y el ATC 7/2012 y la STC 83/2016 para el valor de ley del acto de autorización.

#### Interpretación · [CE 116.3] · `def Excepcion.Prorrogable`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1742`
- **Decisión:** «prorrogables por otro plazo igual» admite una sola prórroga; el modelo la representa con una única estructura `ProrrogaExcepcion`, de modo que no cabe una segunda.
- **Caso:** excepción declarada por treinta días y prorrogada otros treinta: sesenta en total; una segunda prórroga de otros treinta (noventa días) no cabe.
- **Fuente:** CE 116.3; LO 4/1981, arts. 13.2.c (la declaración no puede exceder de treinta días) y 15.3 (la prórroga «no podrá exceder de treinta días»); Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116), que habla de una sola prórroga. La Sinopsis dice «por otro término máximo de sesenta días»; manda la ley, que fija treinta, y el modelo sigue la ley.

#### Interpretación · [CE 116.4] · `def Sitio.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloV.lean:1791`
- **Decisión:** la mayoría absoluta se cuenta sobre votos reales de miembros reales, de modo que una votación incoherente no declara el estado, por mucha que sea la diferencia entre los votos a favor y los que no lo son.
- **Caso:** un Congreso de 350 diputados con 300 votos a favor y 300 en contra no ha declarado el estado de sitio, aunque 300 supere la mitad de 350; con 176 a favor y 174 en contra, sí.
- **Fuente:** CE 116.4; `Nucleo/Votacion.lean` para la coherencia de la votación; Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116) para la mayoría absoluta de la Cámara.


### Artículo 117

#### Interpretación · [CE 117.1] [CE 117.2] [CE 127] [CE 117.5] [CE 117] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.1 proclama que la justicia emana del pueblo y enumera los atributos de Jueces y Magistrados (independientes, inamovibles, responsables y sometidos únicamente al imperio de la ley). Se formaliza el reparto de la función («se administra ... por Jueces y Magistrados integrantes del poder judicial»); la proclamación queda fuera. La inamovilidad se desarrolla en el art. 117.2 y la independencia personal, también en el art. 117.2 y en el art. 127; el art. 117.5 se refiere a la unidad jurisdiccional, no a la independencia.
- **Caso:** un Juez trasladado sin causa legal: el art. 117.2 lo impide; que «la justicia emane del pueblo» no cambia ningún caso, porque no tiene regla comprobable.
- **Fuente:** Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la legitimación democrática no implica elección popular, la inamovilidad «garantiza la independencia personal» y exige causas y procedimiento legales; la independencia y la responsabilidad se desarrollan en la LOPJ. Sinopsis del art. 127 (https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades son «una derivación directa del principio de independencia judicial».

#### Simplificación · [CE 117.1] [CE 117] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.1 menciona la responsabilidad de Jueces y Magistrados sin fijar su régimen; queda fuera.
- **Caso:** un Juez que dicta una resolución arbitraria responde disciplinaria o penalmente según la LOPJ, no según el art. 117.1: el modelo no formaliza esa responsabilidad.
- **Fuente:** Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): el comentario menciona los atributos del apartado y los desarrolla después, en la LOPJ; no fija un régimen de responsabilidad en la Constitución.

#### Interpretación · [CE 117.3] [CE 124.1] [CE 117] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 117.3 atribuye la potestad jurisdiccional a los Juzgados y Tribunales. El Juez o Magistrado la ejerce como integrante del órgano, de modo que el modelo se la atribuye también a él; la exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
- **Caso:** el juez titular de un Juzgado de Instrucción dicta un auto: ejerce la potestad jurisdiccional; un Fiscal que archiva una denuncia, no, porque «promueve la acción de la justicia» (art. 124.1).
- **Fuente:** Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la exclusividad significa «que los Jueces y Magistrados sean los únicos que juzguen y hagan ejecutar lo juzgado, sin injerencias de los otros poderes del Estado» (STC 265/1988).

#### Interpretación · [CE 117.3] · `def EjercePotestadJurisdiccional`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:249`
- **Decisión:** el Juez o Magistrado la ejerce como integrante del órgano (art. 117.1), de modo que el modelo se la atribuye también a él; la exclusividad se comprueba frente al Gobierno, al Fiscal y a los particulares.
- **Caso:** el juez titular de un Juzgado de Instrucción dicta un auto: ejerce la potestad jurisdiccional; un Fiscal que archiva una denuncia, no.
- **Fuente:** Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117): la exclusividad significa «que los Jueces y Magistrados sean los únicos que juzguen y hagan ejecutar lo juzgado, sin injerencias de los otros poderes del Estado» (STC 265/1988); el Fiscal «promueve la acción de la justicia» (CE 124.1).

#### Interpretación · [CE 117.5] · `def JurisdiccionMilitarCompetente`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:360`
- **Decisión:** de los estados del art. 116 solo el de sitio habilita la jurisdicción militar, y no la habilita para cualquier asunto: en el estado de sitio quedan sometidos a ella solo los delitos que el Congreso determine en la declaración, de modo que el modelo lo exige con el campo `delitoSometidoPorLaDeclaracion`. El principio de unidad jurisdiccional de la primera frase figura en la lista «No formalizado» del módulo.
- **Caso:** durante un estado de sitio, un civil comete un robo sin relación con el conflicto: si la declaración del Congreso no incluyó ese delito, lo juzga la jurisdicción ordinaria y no la militar.
- **Fuente:** LO 4/1981, art. 35: «en la declaración del estado de sitio el Congreso de los Diputados podrá determinar los delitos que durante su vigencia quedan sometidos a la Jurisdicción Militar»; Sinopsis del art. 117 (https://constitucion.congreso.es/detalle-articulo?numero=117), que limita lo castrense a los delitos «exclusiva y estrictamente militares» y no menciona los estados de alarma ni de excepción.


### Artículo 118

#### Interpretación · [CE 118] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo2.lean:10`
- **Decisión:** El art. 24.2, párrafo segundo, se modela como lo que es: una remisión a la ley. La Constitución no establece un deber general de declarar ni una exención automática por parentesco o secreto profesional, y el modelo tampoco. El deber de colaborar con los jueces y tribunales tampoco está en el apartado: lo impone el art. 118 ([CE 118]). La exención la fija la ley procesal penal: LECrim, art. 416, que dispensa de declarar a los parientes que enumera y al abogado del procesado respecto de los hechos que este le hubiera confiado en su calidad de defensor, y que no alcanza a cualquier parentesco ni a cualquier secreto.
- **Caso:** un abogado citado como testigo sobre los secretos de su cliente: la Constitución solo manda que haya una ley que regule la excepción y el contenido lo da esa ley (LECrim, art. 416.2, que limita la dispensa al abogado del procesado y a lo que le confió como defensor).
- **Fuente:** Sinopsis del art. 24 (https://constitucion.congreso.es/detalle-articulo?numero=24), que lo describe como simple habilitación al legislador y exclusión específica del deber de colaborar con la justicia; art. 118 CE (fuentes/es/BOE-A-1978-31229.md), que impone esa colaboración; Ley de Enjuiciamiento Criminal, art. 416 (https://www.boe.es/buscar/act.php?id=BOE-A-1882-6036).

#### Interpretación · [CE 118] · `def DebeCumplirse`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:450`
- **Decisión:** el precepto declara obligatoria la resolución firme y no afirma que las demás no deban cumplirse; el modelo recoge la ejecutabilidad legal en los términos literales del art. 17.2 LOPJ («hayan ganado firmeza o sean ejecutables de acuerdo con las leyes»).
- **Caso:** una sentencia de primera instancia apelada cuya ejecución provisional acuerda el juez conforme a la LEC es de obligado cumplimiento; un auto no firme sin habilitación legal de ejecución, no.
- **Fuente:** CE 118; LOPJ, arts. 17.1 y 17.2 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 118 (https://constitucion.congreso.es/detalle-articulo?numero=118).

#### Simplificación · [CE 118] · `def DebeCumplirse`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:450`
- **Decisión:** no se modela el sujeto pasivo del deber, que alcanza a todas las personas y entidades públicas y privadas (LOPJ art. 17.1).
- **Caso:** una sentencia de primera instancia apelada cuya ejecución provisional acuerda el juez conforme a la LEC es de obligado cumplimiento; un auto no firme sin habilitación legal de ejecución, no.
- **Fuente:** CE 118; LOPJ, arts. 17.1 y 17.2 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 118 (https://constitucion.congreso.es/detalle-articulo?numero=118).


### Artículo 119

#### Interpretación · [CE 119] · `def JusticiaGratuita`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:505`
- **Decisión:** el art. 119 distingue un ámbito potestativo para el legislador y un núcleo indisponible («en todo caso») para quienes acrediten insuficiencia de recursos; el modelo recibe la acreditación como dato booleano (`insuficienciaAcreditada`) sin formalizar el procedimiento de reconocimiento (Ley 1/1996 de asistencia jurídica gratuita).
- **Caso:** un trabajador que acredita insuficiencia de recursos tiene derecho a justicia gratuita aunque no exista previsión legal especial para su tipo de litigio; las víctimas de violencia de género la tienen porque lo dispone la ley aunque superen el umbral económico.
- **Fuente:** CE 119; Ley 1/1996, de asistencia jurídica gratuita; Sinopsis del art. 119 (https://constitucion.congreso.es/detalle-articulo?numero=119): dos supuestos, uno potestativo y otro imperativo que constituye un núcleo de indisponibilidad para el legislador.


### Artículo 120

#### Simplificación · [CE 120.1] · `def ActuacionJudicial.Publica`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:542`
- **Decisión:** la existencia y validez constitucional de la excepción legal (`excepcionLegalDePublicidad`) se reciben como dato booleano; el modelo no verifica la habilitación legal concreta ni la proporcionalidad de la resolución motivada que restringe la publicidad.
- **Caso:** una vista penal celebrada a puerta cerrada al amparo de la LECrim para proteger a un menor no infringe el art. 120.1; una restricción acordada sin cobertura en ley procesal, sí.
- **Fuente:** CE 120.1; LOPJ, art. 232.1 y 232.2 (fuentes/es/BOE-A-1985-12666.md); SSTC 176/1988 y 195/2005; Sinopsis del art. 120 (https://constitucion.congreso.es/detalle-articulo?numero=120).

#### Interpretación · [CE 120.3] · `def Sentencia.Valida`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:569`
- **Decisión:** la motivación es inexcusable en todo caso; la exigencia de «audiencia pública» se entiende cumplida tanto por lectura oral como por la publicación y depósito público previstos en la LOPJ (art. 266.1), admitiendo las limitaciones motivadas previstas en las leyes (LOPJ art. 232.3).
- **Caso:** una sentencia civil depositada en la oficina judicial y publicada telemáticamente conforme a la LOPJ es válida aunque no se lea en voz alta; una sentencia sin motivación no es válida en ningún caso.
- **Fuente:** CE 120.3; LOPJ, arts. 232.3 y 266.1 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 120 (https://constitucion.congreso.es/detalle-articulo?numero=120).


### Artículo 121

#### Interpretación · [CE 121] · `def Dano.derechoAIndemnizacion`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:608`
- **Decisión:** el derecho nace «conforme a la ley» (LOPJ arts. 292 a 297): basta cualquiera de las dos causas (error judicial o funcionamiento anormal), siempre que no concurra fuerza mayor (art. 292.1) ni dolo o culpa del perjudicado (art. 295). Quedan como simplificación el carácter efectivo, evaluable económicamente e individualizado del daño (art. 292.2), la cuantía y el procedimiento.
- **Caso:** un daño causado por dilaciones indebidas (funcionamiento anormal) sin fuerza mayor ni culpa del perjudicado da derecho a indemnización; un error judicial provocado por conducta dolosa del propio litigante (art. 295) o un daño debido a fuerza mayor (art. 292.1), no.
- **Fuente:** CE 121; LOPJ, arts. 292.1, 292.2 y 295 (fuentes/es/BOE-A-1985-12666.md); Sinopsis del art. 121 (https://constitucion.congreso.es/detalle-articulo?numero=121) y STC 8/2017.


### Artículo 122

#### Interpretación · [CE 122.2] · `def EsOrganoDeGobiernoDelPoderJudicial`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:684`
- **Decisión:** se formaliza que el gobierno de los Juzgados y Tribunales corresponde al Consejo y no al Gobierno; el estatuto, el régimen de incompatibilidades de sus miembros y sus funciones (nombramientos, ascensos, inspección y régimen disciplinario) se remiten a la ley orgánica y están enumeradas, con carácter ilustrativo, en el art. 560 de la LOPJ.
- **Caso:** el Ministerio de Justicia no puede ascender ni sancionar a un Juez: lo hace el Consejo.
- **Fuente:** Sinopsis del art. 122 (https://constitucion.congreso.es/detalle-articulo?numero=122): el Consejo es un órgano constitucional y no de autogobierno (STC 108/1986), y «ningún órgano, salvo el Consejo General del Poder Judicial, puede ejercer la función de gobierno» (STC 31/2010).

#### Interpretación · [CE 122.3] [CE 122] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** «Más de quince años de ejercicio» (arts. 122.3 y 159.2) se modela como `anios > 15`: quince años justos no bastan.
- **Caso:** una abogada con quince años justos de ejercicio propuesta por el Senado no puede ser vocal del Consejo; con dieciséis, sí.
- **Fuente:** Sinopsis del art. 122 (https://constitucion.congreso.es/detalle-articulo?numero=122): se exigen «más de» (no «al menos») quince años de ejercicio.

#### Simplificación · [CE 122.3] [CE 122] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** El art. 122.3 exige que los ocho vocales de las Cámaras sean «de reconocida competencia» y que los doce sean «de todas las categorías judiciales». Ninguna de las dos cosas es un dato comprobable con los que el precepto maneja: la primera no se modela, y la segunda se modela como «es Juez o Magistrado», sin reparto por categorías. La Sinopsis no impone ese reparto, y la LOPJ deja la candidatura abierta a cualquier Juez o Magistrado en servicio activo que aporte el aval de veinticinco compañeros o el de una asociación judicial (art. 574.1). La mayoría de tres quintos que el modelo pide a los ocho vocales de las Cámaras la extiende la ley a los seis judiciales: la Constitución solo la fija para los ocho, pero la LOPJ la exige para los diez vocales que elige cada Cámara, cuatro juristas y seis judiciales (art. 567.2), y los Reglamentos la aplican a esas propuestas (Reglamento del Congreso, arts. 204.4-6 y 205.2.d; Reglamento del Senado, arts. 184.6 y 186.2).
- **Caso:** los doce vocales judiciales son todos Magistrados del Supremo: el modelo lo da por válido, porque no hay reparto por categorías; si ese reparto fuera una regla comprobable del precepto, no.
- **Fuente:** Sinopsis del art. 122 (https://constitucion.congreso.es/detalle-articulo?numero=122): los doce son «designados en los términos que establezca la LOPJ» y el comentario no impone reparto por categorías; Reglamento del Congreso, arts. 204.4, 204.5, 204.6 y 205.2, y Reglamento del Senado, art. 184.6.

#### Interpretación · [CE 122.3] · `def Vocal.Valido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:805`
- **Decisión:** los datos de la votación corresponden a la Cámara que propone, y sin votación no hay elección: los tres quintos se cuentan sobre los miembros de la Cámara y sobre votos reales, de modo que un vocal propuesto sin que nadie lo votara no está elegido.
- **Caso:** el Senado, de 265 miembros, vota 158 a favor de un candidato: no llega a los tres quintos (159); un voto más y sí. Una abogada con quince años justos de ejercicio no vale: el texto exige «más de quince». Y un vocal propuesto por el Congreso al que no votó nadie no está elegido por tres quintos, aunque la cuenta de tres quintos sobre cero miembros se cumpla sola.
- **Fuente:** Sinopsis del art. 122 (https://constitucion.congreso.es/detalle-articulo?numero=122): mayoría de 3/5 y «más de» quince años de ejercicio; Reglamento del Congreso, art. 204.4 (elegidas las personas con «tres quintos de los votos de los miembros del Congreso»); `Nucleo/Votacion.lean` para la coherencia de la votación.


### Artículo 123

#### Interpretación · [CE 123.1] · `def organoSuperior`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1001`
- **Decisión:** el apartado no dice a qué órgano corresponde esa excepción; el modelo la atribuye al Tribunal Constitucional, a quien el art. 161 atribuye el enjuiciamiento de las normas con rango de ley (161.1.a), el recurso de amparo (161.1.b), los conflictos de competencia (161.1.c) y la impugnación de disposiciones autonómicas (161.2), y que la LOTC define como «intérprete supremo de la Constitución» (art. 1.1). El modelo no decide la enumeración: basta con que la materia sea de garantías constitucionales para que el superior sea el Constitucional. El TC no forma parte del poder judicial (art. 117.1), de modo que su superioridad es funcional —el último pronunciamiento es suyo— y no jerárquica dentro de la carrera judicial.
- **Caso:** un recurso de amparo por violación del art. 24 contra una sentencia del Tribunal Supremo lo resuelve el Tribunal Constitucional; un recurso de casación civil, el Supremo.
- **Fuente:** LOTC, art. 1.1; CE 161.1 y 161.2; CE 164.1, que da «plenos efectos frente a todos» a las sentencias que no se limiten a la estimación subjetiva de un derecho. Sinopsis del art. 123 (https://constitucion.congreso.es/detalle-articulo?numero=123): atribuye la materia excluida al Tribunal Constitucional (SSTC 16/1981 y 144/1988). STC 7/1994: amparo contra una sentencia del Tribunal Supremo sobre investigación de la paternidad; ilustra que el Constitucional anula lo resuelto por el Supremo, no una relación jerárquica entre ambos. El art. 152.1 lo dice al revés —«sin perjuicio de lo dispuesto en el artículo 123»— y esa cara se formaliza en `TituloVIII.instanciasAgotadasEnElTerritorio`.

#### Simplificación · [CE 123.1] · `def tribunalSupremoConJurisdiccionEn`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1032`
- **Decisión:** no se modela la articulación con los Tribunales Superiores de Justicia de las Comunidades Autónomas (art. 152.1, párrafos 1.º y 3.º), que se formaliza en `TituloVIII.instanciasAgotadasEnElTerritorio`.
- **Caso:** una ley que restringiera la jurisdicción del Tribunal Supremo a una sola Comunidad Autónoma incumple el art. 123.1; el agotamiento de las instancias procesales ante el TSJ autonómico sin perjuicio de la jurisdicción del Supremo (art. 152.1), no.
- **Fuente:** CE 123.1 y 152.1 (párrafos 1.º y 3.º); Sinopsis del art. 123 (https://constitucion.congreso.es/detalle-articulo?numero=123).

#### Simplificación · [CE 123.2] · `def NombramientoPresidenteTS.Valido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1088`
- **Decisión:** la Constitución no fija la mayoría de elección; la pone la ley (art. 586.3 LOPJ, tres quintos del Pleno) y el modelo no la comprueba. Tampoco se modela que el nombramiento sea un Real Decreto refrendado por el Presidente del Gobierno (art. 586.4 LOPJ), que es lo que hace del acto del Rey un acto debido (art. 64 CE), ni que el Presidente del Tribunal Supremo lo sea también del Consejo General del Poder Judicial (art. 585 LOPJ), ni que su mandato coincida con el del Consejo y sea prorrogable una sola vez (arts. 587.1 y 587.2 LOPJ).
- **Caso:** una propuesta del CGPJ aprobada por mayoría simple incumple el art. 586.3 LOPJ pero no el art. 123.2 CE; el modelo solo comprueba que propone el CGPJ y nombra el Rey.
- **Fuente:** CE 123.2 y 64; LOPJ, arts. 585, 586.2 a 586.4, 587.1 y 587.2 (fuentes/es/BOE-A-1985-12666.md).


### Artículo 124

#### Interpretación · [CE 124.3] [CE 149.1] [CE 82.1] [CE 81] [CE 124] [CE 86] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 124.3, «la ley» es una ley estatal, orgánica u ordinaria —el estatuto orgánico del Ministerio Fiscal es una ley ordinaria, la Ley 50/1981— o un decreto legislativo: ni el reglamento ni la ley autonómica. Lo primero lo respalda la Sinopsis, que dice que la reserva «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento»; lo segundo, que la intervención del Fiscal en los procesos es «legislación procesal» del Estado (STC 341/2005, según la Sinopsis, art. 149.1.6.ª; el modelo usa además `TituloVIII.alcance149 .administracionDeJusticia`, art. 149.1.5.ª). El decreto legislativo entra porque el art. 82.1 CE solo veda la delegación legislativa sobre las materias del art. 81, y el estatuto del Ministerio Fiscal no es materia de ley orgánica: la 50/1981 es ordinaria, de modo que las Cortes pueden delegar en el Gobierno su regulación. Del decreto-ley, que no es norma delegada sino de dictado propio, no se sigue lo mismo: si puede regular aspectos singulares del estatuto es el criterio `decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal`.
- **Caso:** un real decreto legislativo que refunde la Ley 50/1981 regula el estatuto fiscal; un decreto-ley que cambia un plazo de traslado de la carrera fiscal, con la lectura adoptada —la que rige— no vale y, si se admitieran los «aspectos accidentales o singulares» de la STC 60/1986, FJ 2, podría valer.
- **Fuente:** Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento», no dice si la ley ha de ser orgánica u ordinaria, cita la Ley 50/1981 sin calificarla de orgánica y no trata ni el decreto-ley ni el decreto legislativo; cita la STC 341/2005 sobre el art. 149.1.6.ª. Art. 82.1 CE, que excluye de la delegación las materias del art. 81. Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el decreto-ley no puede tocar los «elementos estructurales esenciales» de las instituciones básicas, pero sí sus aspectos accidentales.

#### Criterio · [CE 124.3] [CE 82.1] [CE 81] [CE 124] [CE 86] · `Criterios.decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:200`
- **Bifurcación:** Art. 124.3: «la ley regulará el estatuto orgánico del Ministerio Fiscal». El criterio no alcanza al decreto legislativo, que el modelo admite siempre porque la delegación del art. 82.1 CE solo está vedada para las materias del art. 81 y este estatuto es de ley ordinaria: la bifurcación es la del decreto-ley. `false` = el decreto-ley no puede regularlo, porque la reserva se entiende de ley formal y el decreto-ley no puede tocar los elementos estructurales de las instituciones básicas (lectura adoptada); `true` = sí puede regular «aspectos accidentales o singulares» de ese estatuto (STC 60/1986, FJ 2). Caso: un decreto-ley que cambia un plazo de traslado de la carrera fiscal: con la lectura adoptada no vale; con la otra, podría valer por ser un aspecto singular. Fuente: Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento» y no trata el decreto-ley; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el decreto-ley no puede regular los «elementos estructurales esenciales», pero sí los aspectos accidentales.
- **Lectura por defecto:** `false`
- **Caso:** un decreto-ley que cambia un plazo de traslado de la carrera fiscal: con la lectura adoptada no vale; con la otra, podría valer por ser un aspecto singular.
- **Fuente:** Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento» y no trata el decreto-ley; Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el decreto-ley no puede regular los «elementos estructurales esenciales», pero sí los aspectos accidentales.

#### Interpretación · [CE 124.3] [CE 149.1] · `def RegulaEstatutoFiscal`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1155`
- **Decisión:** «ley» es una ley estatal, orgánica u ordinaria —el estatuto vigente, la Ley 50/1981, de 30 de diciembre, es ordinaria— o un decreto legislativo; el decreto-ley queda aparte, a lo que diga el criterio `decretoLeyPuedeRegularAspectosSingularesDelEstatutoFiscal`. No valen el reglamento ni la ley autonómica: la intervención del Fiscal en los procesos es «legislación procesal» del Estado (`TituloVIII.alcance149 .administracionDeJusticia`, [CE 149.1.5.ª], y [CE 149.1.6.ª] según la Sinopsis).
- **Caso:** un real decreto legislativo que refunde la Ley 50/1981 regula el estatuto fiscal; un reglamento del Ministerio Fiscal que fije la carrera fiscal, no; y un decreto-ley que cambia un plazo de traslado de la carrera fiscal, con la lectura adoptada no lo regula y con la otra sí, por ser un aspecto singular.
- **Fuente:** Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento», cita la Ley 50/1981 sin calificarla de orgánica y no trata ni el decreto-ley ni el decreto legislativo; cita la STC 341/2005 sobre el art. 149.1.6.ª. Art. 82.1 CE, que excluye de la delegación legislativa las materias del art. 81. Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el decreto-ley no puede tocar los «elementos estructurales esenciales» de las instituciones básicas, pero sí sus aspectos accidentales o singulares.

#### Interpretación · [CE 124.3] [CE 149.1] · `def RegulaEstatutoFiscal`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1155`
- **Decisión:** el decreto legislativo sí vale. El art. 82.1 CE solo veda la delegación legislativa sobre materias «incluidas en el artículo anterior», es decir, sobre las materias de ley orgánica del art. 81, y el estatuto del Ministerio Fiscal no lo es: su ley es ordinaria. No hay reserva que impida al Gobierno dictarlo por delegación de las Cortes, que es lo que el decreto legislativo es.
- **Caso:** un real decreto legislativo que refunde la Ley 50/1981 regula el estatuto fiscal; un reglamento del Ministerio Fiscal que fije la carrera fiscal, no; y un decreto-ley que cambia un plazo de traslado de la carrera fiscal, con la lectura adoptada no lo regula y con la otra sí, por ser un aspecto singular.
- **Fuente:** Sinopsis del art. 124 (https://constitucion.congreso.es/detalle-articulo?numero=124): la reserva de ley «elimina la clásica capacidad gubernamental de regulación de su organización y funcionamiento», cita la Ley 50/1981 sin calificarla de orgánica y no trata ni el decreto-ley ni el decreto legislativo; cita la STC 341/2005 sobre el art. 149.1.6.ª. Art. 82.1 CE, que excluye de la delegación legislativa las materias del art. 81. Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que resume la STC 60/1986, FJ 2: el decreto-ley no puede tocar los «elementos estructurales esenciales» de las instituciones básicas, pero sí sus aspectos accidentales o singulares.


### Artículo 125

#### Interpretación · [CE 125] [CE 117] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 125 se formalizan tres reglas: el Jurado solo cabe en procesos penales; su forma y los procesos en que cabe los determina una norma con rango de ley («que la ley determine»), de modo que no basta un reglamento; y solo son Tribunales consuetudinarios y tradicionales los que la ley reconoce expresamente, que han de ejercer funciones jurisdiccionales y no arbitrales.
- **Caso:** un reglamento que creara un Jurado para juzgar homicidios no vale, y una ley que lo creara para pleitos civiles tampoco; el Consulado de la Lonja de Valencia no es Tribunal consuetudinario aunque se presente como tal.
- **Fuente:** CE 125; Sinopsis del art. 125 (https://constitucion.congreso.es/detalle-articulo?numero=125): el Jurado es una institución penal («en la forma y con respecto a aquellos procesos penales que la ley determine») y la desarrolla la LO 5/1995; el art. 125 «constituye una excepción al principio de unidad jurisdiccional del artículo 117 CE, por lo que su interpretación debe ser estricta y vinculada a los supuestos expresamente reconocidos por la ley», y el ATC 5/1986 negó ese carácter al Consulado de la Lonja por tener «funciones arbitrales y no jurisdiccionales». LOPJ 19.2 a 19.6 (fuentes/es/BOE-A-1985-12666.md).

#### Interpretación · [CE 125] [CE 7.3] [CE 19] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 125 la acción popular la ejercen los ciudadanos: la ley la reserva a los españoles (LOPJ 19.1) y la STC 53/1983 extiende «ciudadanos españoles» a las personas jurídicas. Fuera de lo penal el ordenamiento no la reconoce en sentido estricto —hay legitimación por intereses legítimos colectivos (art. 7.3 LOPJ, art. 19 LJCA)— y su exclusión en el procedimiento penal militar no vulnera el art. 125 (SSTC 64/1999 y 79/2012).
- **Caso:** un ciudadano francés no puede ejercer la acción popular por un delito cometido en España, y una asociación española sí; el modelo no admite al extranjero.
- **Fuente:** Sinopsis del art. 125 (https://constitucion.congreso.es/detalle-articulo?numero=125): «Están legitimados para concurrir como acción popular todos los ciudadanos españoles ... Queda excluida la acción popular para los ciudadanos extranjeros, que solo podrán comparecer en el proceso cuando sean parte ofendida por el delito»; la STC 53/1983 entiende la expresión «ciudadanos españoles» referida «tanto a personas físicas como a personas jurídicas»; la STC 79/2012 considera conforme al art. 125 la exclusión «en el ámbito penal militar» si es razonable y proporcionada (STC 64/1999). LOPJ 19.1 y LECrim 101 y 270.

#### Interpretación · [CE 125] · `def TribunalConsuetudinario.Reconocido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1333`
- **Decisión:** el art. 125 es una excepción a la unidad jurisdiccional del art. 117 y se interpreta estrictamente, de modo que el reconocimiento ha de ser legal y expreso.
- **Caso:** el Consulado de la Lonja de Valencia, que se presenta como institución tradicional, no entra en el art. 125.
- **Fuente:** Sinopsis del art. 125 (https://constitucion.congreso.es/detalle-articulo?numero=125): el art. 125 «constituye una excepción al principio de unidad jurisdiccional del artículo 117 CE, por lo que su interpretación debe ser estricta y vinculada a los supuestos expresamente reconocidos por la ley»; el ATC 5/1986 negó ese carácter al Consulado de la Lonja porque «no se trata de una institución consuetudinaria, sino regulada por normas escritas y con funciones arbitrales y no jurisdiccionales»; la STC 56/1990 descarta a los Juzgados de paz, integrados en el Poder Judicial. LOPJ 19.3 a 19.6 (fuentes/es/BOE-A-1985-12666.md).

#### Interpretación · [CE 125] · `def PuedeEjercerAccionPopular`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1388`
- **Decisión:** el texto dice «los ciudadanos» sin distinguir nacionalidad; se sigue la lectura de la ley y del Tribunal Constitucional.
- **Caso:** un ciudadano francés no puede ejercer la acción popular por un delito cometido en España; una asociación española, sí.
- **Fuente:** Sinopsis del art. 125 (https://constitucion.congreso.es/detalle-articulo?numero=125): «Están legitimados para concurrir como acción popular todos los ciudadanos españoles ... Queda excluida la acción popular para los ciudadanos extranjeros, que solo podrán comparecer en el proceso cuando sean parte ofendida por el delito»; según la STC 53/1983 la expresión «ciudadanos españoles» «debe ser entendida referida tanto a personas físicas como a personas jurídicas». LOPJ 19.1 y LECrim 101 y 270.


### Artículo 126

#### Interpretación · [CE 126] [CE 104.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** En el art. 126 se formaliza la dependencia: en las funciones de averiguación del delito y descubrimiento y aseguramiento del delincuente solo pueden dirigir la actuación policial los Jueces, los Tribunales y el Ministerio Fiscal, y no el Gobierno; las demás funciones policiales no son de policía judicial y el precepto no las regula (su dependencia es la del art. 104.1). La cláusula «en los términos que la ley establezca» se refiere a la dependencia y a las funciones del precepto, no a las demás: la organización de las unidades y el régimen jurídico de sus miembros los fija una norma con rango de ley (LOPJ 548.2).
- **Caso:** el Ministro del Interior no puede ordenar a una unidad de policía judicial que deje de averiguar un delito; puede aprobar por reglamento el uniforme de esas unidades, pero no su organización ni los medios de selección y régimen de sus miembros, que exigen ley.
- **Fuente:** Sinopsis del art. 126 (https://constitucion.congreso.es/detalle-articulo?numero=126): el precepto busca «garantizar la dependencia funcional directa de la policía judicial de los órganos jurisdiccionales, así como de la Fiscalía del Estado ... y, por ende, la independencia de cualquier otro poder, singularmente del Ejecutivo»; la policía judicial «no forma parte del Poder Judicial» y es «una institución administrativa, dependiente orgánicamente -que no funcionalmente- del Ministerio del Interior»; y la referencia constitucional «se limita a marcar su dependencia orgánica y funcional, remitiendo para el detalle de todos estos aspectos a la ley». LOPJ 547, 548.1 y 548.2 y 550.1 (fuentes/es/BOE-A-1985-12666.md); LOFCS 29 a 36 (BOE-A-1986-6859).

#### Simplificación · [CE 126] [CE 104.1] · `def ActuacionPolicial.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1458`
- **Decisión:** el modelo no separa la dependencia funcional (Jueces, Tribunales y Fiscal) de la orgánica (Gobierno, art. 104.1); comprueba quién dirige en cada función y deja las demás sin regla.
- **Caso:** el Ministro del Interior no puede ordenar a una unidad de policía judicial que archive la averiguación de un delito; la misma unidad que corta el tráfico por seguridad ciudadana no ejerce una función del art. 126 y el modelo no decide sobre ella.
- **Fuente:** Sinopsis del art. 126 (https://constitucion.congreso.es/detalle-articulo?numero=126): el precepto busca «garantizar la dependencia funcional directa de la policía judicial de los órganos jurisdiccionales, así como de la Fiscalía del Estado ... y, por ende, la independencia de cualquier otro poder, singularmente del Ejecutivo»; la policía judicial «no forma parte del Poder Judicial» y es «una institución administrativa, dependiente orgánicamente -que no funcionalmente- del Ministerio del Interior». LOPJ 547, 548.1 y 550.1 (fuentes/es/BOE-A-1985-12666.md).


### Artículo 127

#### Interpretación · [CE 127.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** [CE 127.2] En el art. 127.2, «la ley» es la ley orgánica del poder judicial: el art. 122.1 le reserva el estatuto jurídico de los Jueces y Magistrados y el art. 122.2, el régimen de incompatibilidades de los miembros del Consejo. Tampoco vale aquí la ley autonómica: la organización judicial es competencia exclusiva del Estado (`TituloVIII.alcance149`, art. 149.1.5.ª). La identificación con la LOPJ se apoya en esos dos apartados y en la práctica (LOPJ, arts. 389 a 397); la Sinopsis sitúa la concreción del régimen en la LOPJ «cumpliendo el mandato de la Constitución», pero no lo deduce del art. 122.1 ni trata el rango. El modelo solo la aplica a los miembros del poder judicial: los Fiscales tienen su régimen de incompatibilidades en el EOMF (art. 57), que desarrolla el estatuto del art. 124.3.
- **Caso:** una ley autonómica que permitiera a los Jueces destinados en su territorio ser asesores de la Comunidad no vale; tampoco un decreto-ley ni una ley ordinaria estatal.
- **Fuente:** CE 122.1 y 122.2; Sinopsis del art. 127 (https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades judiciales están en los arts. 389-397 de la LOPJ y las de los Fiscales en el art. 57 del EOMF, y el comentario no identifica la ley del art. 127.2 con el art. 122.1 ni menciona leyes autonómicas.

#### Simplificación · [CE 127.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:11`
- **Decisión:** «Asegurar la total independencia» (art. 127.2) se reduce a un dato booleano: la Constitución no dice cómo se comprueba.
- **Caso:** una ley orgánica que permitiera a los Jueces dar clase remunerada sin límite: con el booleano `aseguraLaIndependencia := true` el modelo la da por válida, y no hay manera de contrastarlo con los datos.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 127.2] [CE 149.1] · `def RegimenDeIncompatibilidades.Valido`

- **Dónde:** `LeyEspanola/CE/TituloVI.lean:1603`
- **Decisión:** «ley» es la ley orgánica del poder judicial, la misma a la que el art. 122.1 reserva el estatuto jurídico de los Jueces y Magistrados y el art. 122.2 el régimen de incompatibilidades de los miembros del Consejo; la identificación se apoya en esos apartados y en la práctica (LOPJ, arts. 389 a 397); la Sinopsis sitúa la concreción del régimen en la LOPJ «cumpliendo el mandato de la Constitución», pero no lo deduce del art. 122.1 ni trata el rango. No vale la ley autonómica: la organización judicial es competencia exclusiva del Estado (`TituloVIII.alcance149`, [CE 149.1.5.ª]). El modelo solo alcanza a los miembros del poder judicial: los Fiscales tienen su régimen de incompatibilidades en el EOMF (art. 57), que desarrolla el estatuto del art. 124.3.
- **Caso:** una ley orgánica que permitiera a los Jueces destinados en una Comunidad ser asesores de su gobierno no vale, y tampoco una ley autonómica o un decreto-ley que lo permitieran.
- **Fuente:** CE 122.1 y 122.2; Sinopsis del art. 127 (https://constitucion.congreso.es/detalle-articulo?numero=127): las incompatibilidades de los Jueces y Magistrados están en los arts. 389-397 de la LOPJ y las de los Fiscales en el art. 57 del EOMF.


### Artículo 128

#### Interpretación · [CE 128.2] · `def DecisionEconomica.Admisible`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:263`
- **Decisión:** «esenciales» es condición de la reserva, mientras que «especialmente en caso de monopolio» es una orientación y no se exige; el interés general solo se exige para la intervención.
- **Caso:** una ley que reserva al sector público el suministro de agua potable (servicio esencial) sin monopolio ni declaración de interés general es admisible; una que interviene una empresa sin que lo exija el interés general no lo es, y una que reserva al sector público las peluquerías tampoco.
- **Fuente:** Sinopsis del art. 128 (https://constitucion.congreso.es/detalle-articulo?numero=128), apartados IV a VI: la reserva «no conlleva necesaria e inexorablemente el efecto del monopolio», ha de estar justificada, ser proporcionada y recaer solo en recursos o servicios esenciales.


### Artículo 131

#### Criterio · [CE 131.2] [CE 131] · `Criterios.previsionesAutonomicasVinculan`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:165`
- **Bifurcación:** Art. 131.2: «El Gobierno elaborará los proyectos de planificación, de acuerdo con las previsiones que le sean suministradas por las Comunidades Autónomas». `false` = basta con que las previsiones se hayan recabado al elaborar el proyecto (lectura adoptada, que es la que el texto permite comprobar sin decidir el contenido de la planificación); `true` = las previsiones vinculan, de modo que el proyecto ha de recogerlas. Ninguna de las dos ramas es una tesis sobre la corrección constitucional del proyecto: `Conforme` comprueba solo lo que el apartado deja ver en el expediente, y el art. 131.2 no impone un deber judicializable de motivación para los proyectos de ley —no establece cauce ni sanción para exigir que el proyecto recoja lo que las Comunidades le suministran—, de modo que desatenderlas no es un vicio que este predicado pueda declarar. El grado intermedio de ponderación política —recabar las previsiones y pesarlas sin quedar vinculado por ellas— no se formaliza como predicado: queda entre las dos ramas, sin llamarse conforme ni disconforme. Caso: el Gobierno recaba las previsiones de Cataluña y las descarta: satisface el `Conforme` de la lectura adoptada y no el de la que las hace vinculantes; que descartarlas sea reprochable en lo político no lo dice el modelo, que no tiene predicado para ese juicio. Fuente: CE 131.2; Sinopsis del art. 131 (https://constitucion.congreso.es/detalle-articulo?numero=131), que respalda el Consejo del apartado 2 pero no analiza qué significa «de acuerdo con las previsiones».
- **Lectura por defecto:** `false`
- **Caso:** el Gobierno recaba las previsiones de Cataluña y las descarta: satisface el `Conforme` de la lectura adoptada y no el de la que las hace vinculantes; que descartarlas sea reprochable en lo político no lo dice el modelo, que no tiene predicado para ese juicio.
- **Fuente:** CE 131.2; Sinopsis del art. 131 (https://constitucion.congreso.es/detalle-articulo?numero=131), que respalda el Consejo del apartado 2 pero no analiza qué significa «de acuerdo con las previsiones».


### Artículo 132

#### Interpretación · [CE 132.1] [CE 132] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 132.1 no declara que los bienes de dominio público «tengan» los principios de inalienabilidad, imprescriptibilidad e inembargabilidad: manda a la ley reguladora que se inspire en ellos y que regule la desafectación. Se modela ese mandato, no una cualidad absoluta de los bienes, y el precepto no se pronuncia sobre los bienes patrimoniales.
- **Caso:** un solar municipal no afectado a ningún servicio (patrimonial) embargado por un acreedor no queda protegido por el art. 132.1.
- **Fuente:** Sinopsis del art. 132 (https://constitucion.congreso.es/detalle-articulo?numero=132): la inembargabilidad «solo es constitucional respecto de los bienes demaniales», según las SSTC 166/1998 y 201/1998, de modo que los patrimoniales pueden embargarse si no están afectados a un servicio público.

#### Interpretación · [CE 132.2] [CE 132] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 132.2 remite a la ley la determinación de los bienes de dominio público **estatal** y enumera algunos «en todo caso»; se modela como que los enumerados lo son siempre y los demás solo si una ley del Estado los declara (`determinadoPorLeyEstatal`). El predicado es de demanio estatal, no de demanialidad a secas: un bien que declare demanial una ley autonómica es demanio de la Comunidad y no entra en el precepto.
- **Caso:** una playa es de dominio público estatal sin declaración legal; una cantera propiedad del Estado que ninguna ley declara demanial no lo es; si la declara demanial una ley autonómica tampoco es dominio público estatal, aunque sí sea demanio autonómico.
- **Fuente:** Sinopsis del art. 132 (https://constitucion.congreso.es/detalle-articulo?numero=132): desde la Constitución, según la STC 149/1991, «todos los espacios enumerados en el artículo 132.2 se integran en el dominio público del Estado»; los demás lo son por ley formal. El resumen de la Sinopsis añade que la declaración legal de demanialidad no puede hacerse desproporcionadamente, en la línea de la STC 227/1988; la frase es del resumen y no se cita como literal de esa sentencia.

#### Interpretación · [CE 132.3] [CE 82] [CE 86.1] [CE 133.1] [CE 129.1] [CE 133.3] [CE 133] [CE 31.1] [CE 82.4] [CE 132] [CE 129] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** En el art. 132.3 la ley es la del Estado (`EsLeyEstatal`): el Patrimonio del Estado y el Patrimonio Nacional los regula la ley que aprueban las Cortes Generales, orgánica u ordinaria, no la ley autonómica ni el reglamento. Que `RegulaPatrimonios` excluya además el decreto-ley y el decreto legislativo es la convención de ley formal del módulo, la misma que aplica `Nucleo/Fuentes.lean`, y no una prohibición que el art. 132.3 diga: el precepto se limita a «por ley» y no resuelve qué normas del Gobierno caben en la materia, que es lo que deciden el art. 82 y el art. 86.1. En los arts. 133.1 y 133.3 la reserva es relativa, como la tributaria en general: la satisface la ley del Estado y también una norma con rango de ley —el decreto-ley y el decreto legislativo— que respete los límites de los arts. 86.1 y 82.4 (`SatisfaceLaReservaTributaria`). En el art. 129.1 el texto no atribuye la ley a un legislador concreto y vale la del Estado o la de la Comunidad, según el título competencial.
- **Caso:** un real decreto-ley que prorroga una bonificación existente sin crear el tributo ni tocar sus elementos esenciales satisface la reserva del art. 133.3; uno que crea un tributo nuevo, no, y una ley autonómica tampoco.
- **Fuente:** Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133): la reserva de ley tributaria es «de carácter relativo», de modo que el decreto-ley no queda excluido sin más; su uso lo limita el art. 86.1 (el deber general de contribuir del art. 31.1), con las SSTC 189/2005 y 104/2015; para el decreto legislativo, el art. 82.4. Para el art. 132.3, Sinopsis del art. 132; para el art. 129.1, Sinopsis del art. 129 y STC 39/1986.

#### Interpretación · [CE 132.3] · `def RegulaPatrimonios`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:558`
- **Decisión:** el art. 132.3 se limita a decir «por ley» y no prohíbe el decreto-ley ni el decreto legislativo. Que `RegulaPatrimonios` los excluya es la convención de ley formal del módulo (`EsLeyEstatal`, `Nucleo/Fuentes.lean`), que rige las reservas de ley del texto, y no una prohibición que el precepto lea.
- **Caso:** el Patrimonio del Estado se regula por ley orgánica o por ley ordinaria (sí) y no por real decreto-ley ni por decreto legislativo (no), por esa convención; por ley autonómica tampoco, porque la reserva es estatal.
- **Fuente:** CE 132.3 y 81.1; `EsLeyEstatal` (`Nucleo/Fuentes.lean`), cuyo docstring documenta la convención y cita este apartado como caso.


### Artículo 134

#### Interpretación · [CE 134.3] [CE 161.2] [CE 134] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 134.3 dice «al menos tres meses antes de la expiración» y no da una cifra en días: como el ejercicio económico acaba siempre el 31 de diciembre, la presentación más tardía es el 30 de septiembre y del 30 de septiembre al 31 de diciembre van 92 días, que es la conversión de los casos. La cifra entra como parámetro `diasPorTresMeses`, no como constante, porque el texto no fija la equivalencia; lo mismo vale para los cinco meses del art. 161.2, que se formalizan en el Título IX.
- **Caso:** unos Presupuestos presentados el 1 de octubre, con un ejercicio que expira el 31 de diciembre, quedan a 91 días: fuera de plazo con la conversión de 92 y dentro con una de 90.
- **Fuente:** Sinopsis del art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134): los Presupuestos «entrarán en vigor el 1 de enero del ejercicio siguiente», y no da regla de cómputo; RCD 90.1 (los plazos por meses, de fecha a fecha) y LOTC 80 (el cómputo de plazos, supletoriamente, por la LOPJ y la LEC). El rango «de 89 a 92 días» es genérico y no tiene fuente.

#### Interpretación · [CE 134.6] · `def Iniciativa.RequiereConformidadDelGobierno`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:888`
- **Decisión:** la exigencia mira a los créditos ya presupuestados —aumentarlos o mermar los ingresos que los financian—, no al gasto nuevo que la iniciativa crea al margen de ellos; y la conformidad tiene por término una disconformidad motivada del Gobierno, de modo que una negativa sin razones no impide la tramitación. Son los campos `recaeEnCreditosPresupuestados` y `disconformidadMotivada`.
- **Caso:** una enmienda que crea un programa nuevo con gasto que los Presupuestos no consignan (`recaeEnCreditosPresupuestados := false`) no necesita la conformidad del Gobierno; una que sube la dotación de un programa ya consignado, sí; y esa subida se tramita si, faltando la conformidad, la disconformidad del Gobierno no está motivada.
- **Fuente:** CE 134.6; STC 34/2018 (BOE-A-2018-6826) y SSTC 223/2006 y 242/2006, sobre el alcance de la conformidad del Gobierno y de la disconformidad motivada en las iniciativas con efectos presupuestarios. El texto no enumera los supuestos ni fija la forma de la motivación, que entra como dato.

#### Interpretación · [CE 134.7] [CE 66.2] [CE 134] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 134.7 prohíbe que la Ley de Presupuestos cree tributos y solo permite modificarlos cuando una ley tributaria sustantiva lo prevea; no contiene, en cambio, el límite material de contenido de esa ley —que no es cauce de cualquier materia—, que deriva de los arts. 66.2 y 134.1 y de la doctrina del Tribunal Constitucional. Ese límite no se modela aquí: el módulo comprueba la creación y la modificación de tributos y nada más.
- **Caso:** una Ley de Presupuestos que, junto a la habilitación de los gastos, regula el régimen de una profesión titulada no crea ni modifica tributos, así que cumple el art. 134.7 tal como aquí se formaliza; su tacha, si la hay, sería el límite material de los arts. 66.2 y 134.1, que este módulo no comprueba.
- **Fuente:** SSTC 27/1981 y 76/1992, sobre la función y los límites de la Ley de Presupuestos; Sinopsis del art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134), que trata el contenido de esa ley y su límite material.


### Artículo 135

#### Interpretación · [CE 135.1] [CE 135] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.1 sujeta a todas las Administraciones Públicas, pero el 135.2 solo pone límites numéricos al Estado, a las Comunidades Autónomas y a las Entidades Locales; la Seguridad Social queda sujeta al principio de estabilidad sin límite cifrado en el texto.
- **Caso:** una entidad de la Seguridad Social con un déficit estructural del 1 % del PIB no infringe el límite cifrado del 135.2, que no la alcanza, pero su actuación ha de adecuarse a la estabilidad del 135.1.
- **Fuente:** CE 135.1 y 135.2; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135): la Constitución «comienza por establecer un principio de actuación de todas las Administraciones Públicas» y no menciona a la Seguridad Social.

#### Interpretación · [CE 135.2] [CE 135] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.2 mide el déficit estructural en relación con el producto interior bruto; se modela como un número natural en décimas de punto del PIB, con el margen de la Unión Europea como `Option Nat` (el texto dice «en su caso») y el de la ley orgánica como dato. El apartado 2 solo rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
- **Caso:** con la ley orgánica en 4 décimas y la Unión Europea en 3, un déficit de 3 décimas cabe y uno de 5 no cabe con ninguno de los dos márgenes: aprieta el menor.
- **Fuente:** CE 135.2 y la nota del texto consolidado sobre la entrada en vigor en 2020; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que recoge el 0,4 % del PIB de la LO 2/2012 y el límite de la Unión Europea si es inferior.

#### Interpretación · [CE 135.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.2 exige a las Entidades Locales «equilibrio presupuestario», concepto que la Constitución no define: se modela como un dato booleano que fija la ley de desarrollo, y no se identifica con el déficit estructural cero.
- **Caso:** un Ayuntamiento que cierra el ejercicio con superávit del 2 % cumple el equilibrio si la ley de desarrollo lo lee como «equilibrio o superávit», y no lo cumple si lo lee como igualdad exacta.
- **Fuente:** no encontrada en las fuentes admitidas.

#### Interpretación · [CE 135.3] [CE 135] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:10`
- **Decisión:** El art. 135.3 prohíbe enmendar los créditos de la deuda «mientras se ajusten a las condiciones de la ley de emisión»; fuera de ese supuesto el precepto no prohíbe la modificación.
- **Caso:** una enmienda que reduce el crédito de intereses de una deuda cuyas condiciones fija la ley de emisión está prohibida; la que adapta un crédito que ya no se ajusta a esas condiciones no lo está.
- **Fuente:** CE 135.3; Sinopsis del art. 135, que no trata la modificación de esos créditos.

#### Interpretación · [CE 135.3] · `def Credito.AdmiteEnmienda`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:1273`
- **Decisión:** fuera de ese supuesto el precepto no prohíbe la modificación.
- **Caso:** una enmienda al crédito de intereses de una deuda cuyas condiciones fija la ley de emisión está prohibida mientras el crédito se ajuste a ellas; la que adapta un crédito que ya no se ajusta no lo está.
- **Fuente:** CE 135.3; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que no analiza la modificación de esos créditos.

#### Criterio · [CE 135.4] [CE 135] · `Criterios.condicionesDel1354ParaTodasLasCausas`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:144`
- **Bifurcación:** Art. 135.4, tras la reforma de 2011: «catástrofes naturales, recesión económica o situaciones de emergencia extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación financiera o la sostenibilidad económica o social del Estado», apreciadas por la mayoría absoluta del Congreso. `false` = las dos condiciones («escapen al control del Estado» y «perjudiquen considerablemente») se exigen solo a las «situaciones de emergencia extraordinaria», que es el sustantivo al que el relativo «que» se refiere por proximidad: las catástrofes naturales y la recesión económica bastan por sí solas si el Congreso las aprecia por mayoría absoluta. Es la lectura adoptada por defecto, porque es la que sigue la redacción literal del precepto, que no extiende las condiciones a las tres causas. `true` = las dos condiciones se exigen a las tres causas. Caso: una recesión económica que el Gobierno pudo evitar (no «escapa al control del Estado») permite superar los límites con `false` —si el Congreso lo aprecia por mayoría absoluta— y no con `true`; una emergencia extraordinaria igual de controlada no los permite con ninguna de las dos lecturas. El eje del perjuicio se mueve igual: una catástrofe natural que no perjudica considerablemente autoriza la superación con `false` (`catastrofeSinPerjuicio`) y no con `true`; una emergencia extraordinaria que sí escapa al control del Estado pero no perjudica no la autoriza con ninguna de las dos (`emergenciaSinPerjuicio`). Fuente: CE 135.4; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que ya parafraseaba la condición como referida a las «situaciones de emergencia extraordinaria» y no dice que alcance a las catástrofes ni a la recesión; la LO 2/2012, que podría zanjarlo, no está en `fuentes/es/`.
- **Lectura por defecto:** `false`
- **Caso:** una recesión económica que el Gobierno pudo evitar (no «escapa al control del Estado») permite superar los límites con `false` —si el Congreso lo aprecia por mayoría absoluta— y no con `true`; una emergencia extraordinaria igual de controlada no los permite con ninguna de las dos lecturas. El eje del perjuicio se mueve igual: una catástrofe natural que no perjudica considerablemente autoriza la superación con `false` (`catastrofeSinPerjuicio`) y no con `true`; una emergencia extraordinaria que sí escapa al control del Estado pero no perjudica no la autoriza con ninguna de las dos (`emergenciaSinPerjuicio`).
- **Fuente:** CE 135.4; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que ya parafraseaba la condición como referida a las «situaciones de emergencia extraordinaria» y no dice que alcance a las catástrofes ni a la recesión; la LO 2/2012, que podría zanjarlo, no está en `fuentes/es/`.


### Artículo 136

#### Interpretación · [CE 136.1] · `def EsElSupremoFiscalizador`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:1582`
- **Decisión:** «supremo» atribuye la fiscalización superior, no la exclusividad; los entes de control externo autonómicos no están en el tipo `Organo` y el módulo no los enjuicia.
- **Caso:** la Cámara de Cuentas de una Comunidad Autónoma fiscaliza su sector público autonómico sin infringir el art. 136.1; leído como «único», el modelo la declararía incompatible.
- **Fuente:** Sinopsis del art. 136, apartado 6 (STC 187/1988 y STC 18/1991, art. 153.d CE).

#### Interpretación · [CE 136.1] · `def ExamenDeLaCuentaGeneral.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:1613`
- **Decisión:** la delegación es la fórmula literal de vinculación institucional, no una delegación revocable: la función es del Tribunal y las Cortes no pueden avocarla.
- **Caso:** unas Cortes que acordaran asumir directamente el examen no lo convierten en conforme.
- **Fuente:** Sinopsis del art. 136, apartados 1 y 5; art. 1.2 LO 2/1982 (LOTCu).

#### Interpretación · [CE 136.3] · `def GarantiasDeLosMiembros.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVII.lean:1733`
- **Decisión:** «las mismas» opera como suelo de garantías, no como identidad cerrada: caben incompatibilidades adicionales, pero nunca menos independencia, inamovilidad o incompatibilidades que los Jueces.
- **Caso:** una ley orgánica que añadiera una incompatibilidad adicional a los Consejeros cumple; una que permitiera al Consejero ser consejero de una sociedad participada por el Estado, no.
- **Fuente:** Sinopsis del art. 136, apartado 2 (art. 33.1 LO 2/1982, LOTCu, remite a la LOPJ en incompatibilidades).


### Artículo 137

#### Simplificación · [CE 137] [CE 138.2] [CE 139.1] [CE 139.2] [CE 140] [CE 141.1] [CE 141.2] [CE 141.3] [CE 141.4] [CE 142] [CE 143.1] [CE 143.2] [CE 143.3] [CE 144] [CE 145.1] [CE 145.2] [CE 146] [CE 147.1] [CE 147.2] [CE 147.3] [CE 148.1] [CE 148.2] [CE 149.1] [CE 149.3] [CE 150.1] [CE 150.2] [CE 150.3] [CE 151.1] [CE 151.2] [CE 151.3] [CE 152.1] [CE 152.2] [CE 152.3] [CE 153] [CE 154] [CE 155.1] [CE 155.2] [CE 156.1] [CE 156.2] [CE 157.1] [CE 157.2] [CE 157.3] [CE 158.1] [CE 158.2] [CE 138.1] [CE 149.2] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** Las mayorías sobre censos y municipios se cuentan con números naturales, como en `Nucleo`.
- **Caso:** 10 municipios interesados: 7 cumplen las dos terceras partes (21 ≥ 20) y 6 no (18 < 20); con división entera (2·10/3 = 6) se daría por bueno el 6.
- **Fuente:** CE 143.2 («las dos terceras partes de los municipios cuya población represente, al menos, la mayoría del censo electoral»); `Mayoria.Alcanza` usa multiplicación cruzada.

#### Interpretación · [CE 137] · `def gozaDeAutonomia`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:156`
- **Decisión:** el precepto reconoce la autonomía a las tres entidades sin graduarla, y por eso el modelo usa una sola definición y no distingue niveles: mide si la entidad gestiona o no, que es lo que el texto exige. No es autonomía soberana ni un catálogo cerrado de intereses propios: el Tribunal Constitucional la define como el derecho de la comunidad local «a participar, a través de sus órganos, en el gobierno y administración de sus propios asuntos, si bien el ámbito [...] debe ser el que el Estado fije mediante la legislación» (STC 4/1981) y niega que exista una lista de intereses «naturales» (STC 32/1981). La diferencia de grado entre autonomía local y autonomía política se registra en `Simplificaciones` y no cambia ningún resultado de este módulo.
- **Caso:** un municipio cuyas competencias ejerce íntegramente la Diputación (`gestionadosPorOtraEntidad := true`) no goza de autonomía; uno sujeto al control de legalidad de la Comunidad o de la Diputación (art. 65 LBRL) sí, porque sigue gestionando sus intereses y el control no los sustituye.
- **Fuente:** Sinopsis del art. 137 (https://constitucion.congreso.es/detalle-articulo?numero=137), que cita la STC 4/1981 y la STC 32/1981 y advierte de que la autonomía local «diverge» de la de las Comunidades; art. 65 LBRL.


### Artículo 138

#### Interpretación · [CE 138.2] · `def DiferenciaEntreEstatutos.Admisible`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:247`
- **Decisión:** la diferencia no es el privilegio. Que las Comunidades regulen de modo distinto es inherente al sistema y no infringe el precepto; lo que se veda es la diferencia que favorece a los residentes por el solo hecho de residir en la Comunidad. Por eso el modelo pide un juicio —«¿es privilegio?»— y no lo deduce de que las normas difieran.
- **Caso:** dos Comunidades fijan tipos distintos en un tributo propio y los aplican a todos (admisibles, `Admisible ⟨false, false⟩`); una bonificación que solo alcanza a quienes residen en ella es privilegio económico (`¬ Admisible ⟨true, false⟩`), aunque la establezca el Estatuto.
- **Fuente:** Sinopsis del art. 138 (https://constitucion.congreso.es/detalle-articulo?numero=138): la STC 60/2015 declara que «las diferencias territoriales no vulneran, per se, el derecho a la igualdad» y la STC 20/2022 fija el límite en que las Comunidades «no han de favorecer a sus residentes por el simple hecho de su residencia»; LOFCA (BOE-A-1980-21166) art. 2.1.a), que prohíbe los privilegios y las barreras fiscales «de conformidad con el apartado 2 del artículo 157 de la Constitución».


### Artículo 139

#### Simplificación · [CE 139.1] [CE 149.1] [CE 139] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** El art. 139.1 se modela sobre el contenido básico de los derechos, no sobre la extensión territorial del derecho: el propio texto admite diferencias territoriales (derechos forales del art. 149.1.8.ª, DA1 y DA2, competencias autonómicas).
- **Caso:** el derecho civil foral de Navarra, distinto del Código Civil, no vulnera el art. 139.1.
- **Fuente:** Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC 37/1981, FJ 2, rechaza «una rigurosa y monolítica uniformidad del ordenamiento» y la STC 247/2007, FJ 13, describe «un principio de igualdad sustancial susceptible de modulaciones diferenciadas».

#### Interpretación · [CE 139.1] · `def RegimenDeDerecho.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:291`
- **Decisión:** el precepto no impone uniformidad, pero la cobertura competencial no es una válvula de escape. La potestad legislativa de las Comunidades «no puede regular las condiciones básicas de ejercicio de los derechos o posiciones jurídicas fundamentales que quedan reservadas a la legislación del Estado (arts. 53 y 149.1.1)» (STC 37/1981, FJ 2): si la diferencia alcanza esas condiciones, el título autonómico no la salva, porque lo alcanzado es precisamente lo reservado al Estado. Al derecho foral lo salva no alcanzarlas (art. 149.1.8.ª), no que la Constitución lo «ampare».
- **Caso:** el derecho civil foral de Navarra, distinto del Código Civil, es conforme porque no alcanza lo básico (`Conforme ⟨false, true⟩`); que un derecho fundamental se reconozca en Madrid y se niegue en Cádiz no lo es aunque se invoque un título autonómico sobre la materia (`¬ Conforme ⟨true, true⟩`), y con la disyunción anterior pasaba por bueno.
- **Fuente:** Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC 37/1981, FJ 2 («la potestad legislativa de las Comunidades Autónomas no puede regular las condiciones básicas de ejercicio de los derechos o posiciones jurídicas fundamentales que quedan reservadas a la legislación del Estado (arts. 53 y 149.1.1)», sin «rigurosa y monolítica uniformidad») y la STC 247/2007, FJ 13 («principio de igualdad sustancial susceptible de modulaciones diferenciadas [...] según el tipo de derecho de que se trate y el reparto competencial en la materia implicada»); CE 149.1.1.ª.

#### Interpretación · [CE 139.2] · `def MedidaDeCirculacion.Prohibida`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:351`
- **Decisión:** la prohibición alcanza al obstáculo, no a la diferencia de regulación. El Tribunal Constitucional admite «una pluralidad y diversidad de intervenciones de los poderes públicos en el ámbito económico, siempre que [...] la regulación autonómica se lleve a cabo dentro del ámbito de la competencia [...], resulte proporcionada al objeto legítimo que se persigue [...] y quede en todo caso a salvo la igualdad básica de todos los españoles» (STC 88/1986). Quedan fuera del modelo los regímenes excepcionales que la Sinopsis del art. 139 reconoce: los estados del art. 116 y la LO 4/1981, que permiten limitar la circulación, y el art. 3 de la LO 3/1986, de medidas especiales en materia de salud pública, aplicado durante la crisis del COVID-19. Un confinamiento acordado al amparo de ellos obstaculiza la circulación y no es la medida que el precepto prohíbe.
- **Caso:** cerrar una carretera comarcal para una prueba deportiva obstaculiza la circulación de personas y no es la medida vedada, porque se acuerda dentro de la competencia y de forma proporcionada; exigir la homologación autonómica de un producto ya legal en otra Comunidad obstaculiza la circulación de bienes y sí lo es, porque no hay título que la ampare.
- **Fuente:** Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC 88/1986 («unidad de mercado [...] no significa uniformidad»), la STC 64/1990 y la lista de «excepciones reconocidas» del precepto (art. 116 CE y LO 4/1981; art. 3 LO 3/1986, BOE-A-1986-10498).


### Artículo 141

#### Interpretación · [CE 141.3] · `theorem agrupar_municipios_no_es_alterar_limites`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:502`
- **Decisión:** el art. 141.3 no dice nada del régimen de creación; se lee como una habilitación distinta de la alteración de límites del apartado 1.
- **Caso:** una mancomunidad de municipios no necesita ley orgánica; mover el límite entre dos provincias, sí.
- **Fuente:** no encontrada en las fuentes admitidas. La Sinopsis del art. 141 (https://constitucion.congreso.es/detalle-articulo?numero=141) explica la ley orgánica del apartado 1 por ser la provincia circunscripción electoral y no comenta el 141.3; la Ley de Bases de Régimen Local, que sí reconoce otras agrupaciones, no está en `fuentes/es/`.


### Artículo 142

#### Interpretación · [CE 142] · `def HaciendaLocal.NutridaFundamentalmente`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:570`
- **Decisión:** se exige superar el umbral, no alcanzarlo —«fundamentalmente» es más que una parte igual—, y los datos han de ser coherentes (los dos recursos no pueden sumar más que el total).
- **Caso:** un Ayuntamiento cuyos tributos propios y participaciones son justo el 50 % de sus ingresos no se nutre «fundamentalmente» de ellos con este umbral, y sí con uno que exija alcanzar la mitad.
- **Fuente:** no encontrada en las fuentes admitidas. La Sinopsis del art. 142 (https://constitucion.congreso.es/detalle-articulo?numero=142) no da ningún umbral porcentual: solo cita «fundamentalmente, mediante tributos propios» en la STC 126/2019, y ni el `>` ni el `≥` tienen respaldo.


### Artículo 143

#### Simplificación · [CE 143.2] [CE 151.2] [CE 30.4] [CE 5.1] [CE 143] [CE 2.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** Los plazos en meses (seis meses del art. 143.2, dos meses del art. 151.2.2.º) se comparan con `DentroDeDias` recibiendo la conversión a días como parámetro: su duración depende del calendario y el texto no la fija. Se adopta el cómputo de fecha a fecha del art. 30.4 de la Ley 39/2015, que rige los plazos de las Entidades locales —empieza el día siguiente al acuerdo y concluye el mismo día del mes de vencimiento—, con el art. 5.1 CC como regla común, y esa lectura es la que da la cifra en días de los casos.
- **Caso:** primer acuerdo el 15 de enero: el plazo de seis meses vence el 15 de julio (181 días) contado de fecha a fecha y a los 180 días contado como seis meses de treinta.
- **Fuente:** Sinopsis del art. 143 (https://constitucion.congreso.es/detalle-articulo?numero=143): el plazo corre «desde el primer acuerdo adoptado» y la Sinopsis no regula el cómputo de los meses; art. 30.4 de la Ley 39/2015, que se aplica a las Entidades locales (art. 2.1.c), y art. 5.1 CC.

#### Interpretación · [CE 143.2] · `def Iniciativa143.EnPlazo`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:714`
- **Decisión:** el plazo se cuenta de fecha a fecha, desde el día siguiente al acuerdo y hasta el mismo día del mes de vencimiento, conforme al art. 30.4 de la Ley 39/2015 y, como regla común, al art. 5.1 CC. Su duración en días depende del calendario, así que entra como parámetro `diasPorSeisMeses`.
- **Caso:** primer acuerdo el 15 de enero: el plazo vence el 15 de julio, 181 días después, y no a los 180 días que daría contar seis meses de treinta.
- **Fuente:** CE 143.2; art. 30.4 de la Ley 39/2015; art. 5.1 CC.

#### Interpretación · [CE 143.3] · `def PuedeReiterarse`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:812`
- **Decisión:** el plazo se cuenta en días desde el fracaso de la iniciativa, que es el *dies a quo* —el día del fracaso o, si fracasa por caducidad, el día siguiente al vencimiento de los seis meses—. «Pasados cinco años» exige que el quinto aniversario haya quedado atrás: el mismo día en que se cumplen los cinco años el plazo aún no ha pasado y solo desde el día siguiente cabe reiterarla. Los cinco años se pasan a días con el parámetro `diasPorCincoAnios`, porque el calendario no da una cifra única (1826 días si en el periodo cae un año bisiesto y 1827 si caen dos).
- **Caso:** con 1826 días por cinco años, reiterar el día 1826 —el del quinto aniversario— no está permitido y el 1827 sí.
- **Fuente:** CE 143.3; art. 30.4 de la Ley 39/2015; art. 5.1 CC.


### Artículo 145

#### Interpretación · [CE 145.2] · `def Convenio.NecesitaAutorizacionDeLasCortes`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:982`
- **Decisión:** «en los demás supuestos» se lee como los no previstos en los Estatutos, de modo que también un convenio no previsto necesita autorización.
- **Caso:** dos Comunidades firman un convenio de gestión de servicios que ningún Estatuto prevé: necesita autorización de las Cortes, aunque sea un convenio y no un acuerdo de cooperación.
- **Fuente:** Sinopsis del art. 145 (https://constitucion.congreso.es/detalle-articulo?numero=145): los convenios previstos en los Estatutos tienen un régimen «de mera comunicación», y los acuerdos, que el texto define «de manera puramente residual («en los demás supuestos»)», requieren «autorización previa de las Cortes Generales»; si un convenio es en realidad un acuerdo, «puede exigirse la correspondiente autorización parlamentaria estatal».


### Artículo 146

#### Simplificación · [CE 146] · `def asamblea`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:1328`
- **Decisión:** el número de miembros que aporta cada Diputación es un dato del escenario, porque el art. 146 no lo fija; lo que se comprueba es la composición y no el tamaño.
- **Caso:** una provincia con veinte miembros de Diputación y doce Diputados y Senadores compone la asamblea; con tres miembros ajenos, no.
- **Fuente:** texto del art. 146.

#### Interpretación · [CE 146] · `def AsambleaDelEstatuto.BienCompuesta`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1063`
- **Decisión:** se exige que las dos representaciones tengan algún miembro, porque la asamblea las compone y una de ellas vacía no compondría nada.
- **Caso:** una asamblea con 10 miembros de Diputaciones y ningún diputado ni senador no elabora el proyecto; con una lectura menos exigente, sí.
- **Fuente:** no encontrada en las fuentes admitidas. La Sinopsis del art. 146 (https://constitucion.congreso.es/detalle-articulo?numero=146) reproduce la composición y no dice si han de estar presentes las dos representaciones; el «y» del texto es conjuntivo.


### Artículo 148

#### Interpretación · [CE 148.1] [CE 149.1] [CE 149.3] · `def alcanceDelEstadoSobre148`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1634`
- **Decisión:** las letras del art. 149.1 que vuelven sobre una materia del art. 148.1 lo hacen solo cuando concurre el supuesto que ellas mismas añaden —interés general o afección a más de una Comunidad, en las obras públicas (24.ª), los ferrocarriles y transportes (21.ª), las aguas (22.ª) y los puertos (20.ª); pesca marítima y no fluvial (19.ª); titularidad estatal o defensa contra la exportación y la expoliación del patrimonio cultural (28.ª); seguridad pública del 29.ª—. Ese supuesto entra como dato en `Reparto.alcanzaLoEstatal`: sin él, el Estado no tiene título sobre la materia y el art. 148.1 se queda entero.
- **Caso:** una autovía cuyo itinerario va entero por Galicia (art. 148.1.5.ª) no tiene prevalencia estatal: sin el dato, el Estado no tiene título sobre ella y es de la exclusiva competencia de la Comunidad; una carretera que pasa por Galicia y Asturias sí lo tiene (art. 149.1.21.ª). / una Comunidad cuyo Estatuto solo asume el art. 148.1.9.ª ejecuta la ley estatal y no puede dictar una ley propia de desarrollo; con `basesEstatalesDesarrolloYEjecucionAutonomicos` el modelo le daba `desarrollo = .comunidad`. / una ley autonómica de fomento de la investigación y otra de fomento del turismo dan el mismo resultado, aunque en la primera el Estado conserva la coordinación general.
- **Fuente:** CE 148.1.4.ª («obras públicas de interés de la Comunidad Autónoma en su propio territorio») frente a 149.1.24.ª («de interés general o cuya realización afecte a más de una Comunidad»); 148.1.5.ª frente a 149.1.21.ª («que transcurran por el territorio de más de una Comunidad»); 148.1.10.ª frente a 149.1.22.ª («cuando las aguas discurran por más de una Comunidad»); 148.1.11.ª frente a 149.1.19.ª («pesca marítima»); 148.1.15.ª y 16.ª frente a 149.1.28.ª. Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): es necesaria «una lectura sistemática» de los arts. 148 y 149, con el ejemplo de las obras públicas del 149.1.24.ª. / CE 148.1.9.ª («La gestión en materia de protección del medio ambiente») y 149.1.23.ª. / CE 148.1.17.ª y 149.1.15.ª.

#### Interpretación · [CE 148.1] [CE 149.1] [CE 149.3] · `def alcanceDelEstadoSobre148`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1634`
- **Decisión:** el art. 148.1.9.ª solo permite asumir la «gestión» en protección del medio ambiente, no el desarrollo legislativo; la potestad de dictar «normas adicionales de protección» viene del art. 149.1.23.ª y se modela en `Materia149.medioAmbiente`, no aquí.
- **Caso:** una autovía cuyo itinerario va entero por Galicia (art. 148.1.5.ª) no tiene prevalencia estatal: sin el dato, el Estado no tiene título sobre ella y es de la exclusiva competencia de la Comunidad; una carretera que pasa por Galicia y Asturias sí lo tiene (art. 149.1.21.ª). / una Comunidad cuyo Estatuto solo asume el art. 148.1.9.ª ejecuta la ley estatal y no puede dictar una ley propia de desarrollo; con `basesEstatalesDesarrolloYEjecucionAutonomicos` el modelo le daba `desarrollo = .comunidad`. / una ley autonómica de fomento de la investigación y otra de fomento del turismo dan el mismo resultado, aunque en la primera el Estado conserva la coordinación general.
- **Fuente:** CE 148.1.4.ª («obras públicas de interés de la Comunidad Autónoma en su propio territorio») frente a 149.1.24.ª («de interés general o cuya realización afecte a más de una Comunidad»); 148.1.5.ª frente a 149.1.21.ª («que transcurran por el territorio de más de una Comunidad»); 148.1.10.ª frente a 149.1.22.ª («cuando las aguas discurran por más de una Comunidad»); 148.1.11.ª frente a 149.1.19.ª («pesca marítima»); 148.1.15.ª y 16.ª frente a 149.1.28.ª. Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): es necesaria «una lectura sistemática» de los arts. 148 y 149, con el ejemplo de las obras públicas del 149.1.24.ª. / CE 148.1.9.ª («La gestión en materia de protección del medio ambiente») y 149.1.23.ª. / CE 148.1.17.ª y 149.1.15.ª.

#### Fricción · [CE 148.1] [CE 149.1] [CE 149.3] · `def alcanceDelEstadoSobre148`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1634`
- **Decisión:** el art. 148.1.17.ª agrupa el fomento de la cultura, el de la investigación y la enseñanza de la lengua propia, mientras que el art. 149.1.15.ª reserva al Estado el «fomento y coordinación general de la investigación científica y técnica». Con una sola entrada para las tres, el modelo no da título estatal sobre la 17.ª y la declara exclusiva de la Comunidad; la coordinación estatal se modela aparte, en `Materia149.investigacionCientifica`.
- **Caso:** una autovía cuyo itinerario va entero por Galicia (art. 148.1.5.ª) no tiene prevalencia estatal: sin el dato, el Estado no tiene título sobre ella y es de la exclusiva competencia de la Comunidad; una carretera que pasa por Galicia y Asturias sí lo tiene (art. 149.1.21.ª). / una Comunidad cuyo Estatuto solo asume el art. 148.1.9.ª ejecuta la ley estatal y no puede dictar una ley propia de desarrollo; con `basesEstatalesDesarrolloYEjecucionAutonomicos` el modelo le daba `desarrollo = .comunidad`. / una ley autonómica de fomento de la investigación y otra de fomento del turismo dan el mismo resultado, aunque en la primera el Estado conserva la coordinación general.
- **Fuente:** CE 148.1.4.ª («obras públicas de interés de la Comunidad Autónoma en su propio territorio») frente a 149.1.24.ª («de interés general o cuya realización afecte a más de una Comunidad»); 148.1.5.ª frente a 149.1.21.ª («que transcurran por el territorio de más de una Comunidad»); 148.1.10.ª frente a 149.1.22.ª («cuando las aguas discurran por más de una Comunidad»); 148.1.11.ª frente a 149.1.19.ª («pesca marítima»); 148.1.15.ª y 16.ª frente a 149.1.28.ª. Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): es necesaria «una lectura sistemática» de los arts. 148 y 149, con el ejemplo de las obras públicas del 149.1.24.ª. / CE 148.1.9.ª («La gestión en materia de protección del medio ambiente») y 149.1.23.ª. / CE 148.1.17.ª y 149.1.15.ª.

#### Interpretación · [CE 148.2] · `structure Ampliacion`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2029`
- **Decisión:** el plazo corre desde la entrada en vigor del Estatuto y queda cumplido en el quinto aniversario, no antes; la reforma que amplía ha de aprobarse una vez transcurrido el quinquenio, no basta con iniciarla antes.
- **Caso:** Estatuto en vigor el 1 de marzo de 1983: el 1 de marzo de 1988 procede (`5`) y el 28 de febrero de 1988 no (`4`); una reforma iniciada en 1987 y aprobada en 1988 cuenta por la aprobación. / con `dentroDelMarcoDel149 := true` el modelo admite la ampliación de la defensa (149.1.4.ª).
- **Fuente:** Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): «cinco años, desde la entrada en vigor de sus Estatutos, para ampliar mediante la reforma de aquellos sus competencias dentro del marco establecido en el art. 149 CE». / CE 149.1.4.ª; Sinopsis del art. 148, que limita los Estatutos iniciales a lo no reservado en exclusiva al Estado y a lo enumerado en el art. 148.

#### Simplificación · [CE 148.2] · `structure Ampliacion`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2029`
- **Decisión:** `dentroDelMarcoDel149` es un dato de quien aplica la norma; el modelo no comprueba que la materia ampliada no esté reservada en bloque al Estado por el art. 149.1, ni liga la ampliación a las materias de `Reparto`, de modo que no puede decir que una Comunidad del art. 143 no pudo asumir antes de los cinco años lo no enumerado en el art. 148.1.
- **Caso:** Estatuto en vigor el 1 de marzo de 1983: el 1 de marzo de 1988 procede (`5`) y el 28 de febrero de 1988 no (`4`); una reforma iniciada en 1987 y aprobada en 1988 cuenta por la aprobación. / con `dentroDelMarcoDel149 := true` el modelo admite la ampliación de la defensa (149.1.4.ª).
- **Fuente:** Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148): «cinco años, desde la entrada en vigor de sus Estatutos, para ampliar mediante la reforma de aquellos sus competencias dentro del marco establecido en el art. 149 CE». / CE 149.1.4.ª; Sinopsis del art. 148, que limita los Estatutos iniciales a lo no reservado en exclusiva al Estado y a lo enumerado en el art. 148.


### Artículo 149

#### Simplificación · [CE 149.1] [CE 149] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:10`
- **Decisión:** El art. 149.1 se modela con el alcance que cada letra da al Estado (`Alcance149`) y el reparto se hace por funciones (legislación, bases, desarrollo, ejecución). Las letras que en el texto mezclan una competencia estatal plena con bases o con legislación completa (11.ª, 12.ª, 13.ª, 16.ª, 17.ª, 18.ª y 30.ª) se parten en sub-materias, una por función, en vez de asignarles un alcance único; y las que solo reservan al Estado una función ejecutiva concreta (la determinación de la hora oficial en la 12.ª y la autorización de la convocatoria de consultas populares en la 32.ª) tienen un alcance propio, `soloFuncionEjecutivaEstatal`, que deja la legislación a la Comunidad que la asuma. Lo que el Estatuto asuma dentro de ese alcance no se decide aquí: los campos `asumida` son datos.
- **Caso:** la 11.ª no es toda de bases: el sistema monetario es del Estado entero y solo las bases de la ordenación de crédito, banca y seguros dejan desarrollo a la Comunidad; con una sola materia de bases, la Comunidad podría normar sobre la convertibilidad de divisas. Y la 32.ª no da al Estado la legislación sobre consultas populares, solo la autorización de cada convocatoria.
- **Fuente:** texto del art. 149.1; Sinopsis del art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): las materias que «únicamente mencionan la materia» son exclusivas totales, las que mezclan bases con una función ejecutiva específica son «divisiones funcionales de carácter parcial» y «en otros el Estado se reserva solamente funciones ejecutivas concretas: así ocurre en la autorización de consultas populares (p. ej., ap. 32) y en la determinación de la hora oficial (p. ej., ap. 12)».

#### Interpretación · [CE 149.1] · `def alcance149`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:1486`
- **Decisión:** las letras que el texto divide en funciones no reciben un alcance único. La 11.ª es sistema monetario (competencia entera) y bases de la ordenación de crédito, banca y seguros; la 12.ª es legislación sobre pesas y medidas (competencia entera) y determinación de la hora oficial, que es una función ejecutiva concreta del Estado; la 16.ª es sanidad exterior (entera), bases y coordinación general de la sanidad y legislación sobre productos farmacéuticos (legislación estatal con ejecución autonómica); la 17.ª es legislación básica de la Seguridad Social y régimen económico de la misma; la 18.ª mezcla bases (régimen jurídico de las Administraciones, contratos y responsabilidad) con legislación completa (procedimiento administrativo común y expropiación forzosa); la 30.ª mezcla la regulación completa de los títulos académicos con las normas básicas del art. 27; y la 13.ª, las bases con la coordinación general, que es función estatal propia. La 32.ª solo reserva al Estado la autorización de la convocatoria, que es una función ejecutiva y no una potestad legislativa.
- **Caso:** una Comunidad que pretendiera normar sobre la convertibilidad de divisas (11.ª) no tiene título: el sistema monetario es del Estado entero, y lo mismo la sanidad exterior y la legislación sobre productos farmacéuticos; en cambio, en las bases de crédito, banca y seguros y en las bases de la sanidad desarrolla y ejecuta si su Estatuto lo asume. Y si su Estatuto asume la materia, la Comunidad puede legislar sobre consultas populares por vía de referéndum y sobre la hora oficial, pero la autorización de la convocatoria y la determinación de la hora siguen siendo del Estado.
- **Fuente:** texto del art. 149.1; Sinopsis del art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): las materias que «únicamente mencionan la materia» son exclusivas totales, las letras 16.ª, 17.ª y 25.ª aparecen como mezcla de bases y una función ejecutiva específica dentro de las «divisiones funcionales de carácter parcial», y «en otros el Estado se reserva solamente funciones ejecutivas concretas: así ocurre en la autorización de consultas populares (p. ej., ap. 32) y en la determinación de la hora oficial (p. ej., ap. 12)». Para el régimen económico de la Seguridad Social la Sinopsis no precisa el alcance: como el texto no lo califica de básico y la letra dice «sin perjuicio de la ejecución de sus servicios por las Comunidades Autónomas», se lee como legislación estatal con ejecución autonómica. La lectura alternativa de la 32.ª —que el Estado pueda además regular el régimen general del referéndum— no se modela aquí, porque el precepto solo le reserva la autorización.

#### Criterio · [CE 149.3] [CE 149] · `Criterios.supletoriedadSinExcepciones`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:116`
- **Bifurcación:** Art. 149.3: «El derecho estatal será, en todo caso, supletorio del derecho de las Comunidades Autónomas». El criterio gobierna solo la rama *competencial* de la cláusula —si el Estado puede *dictar* normas supletorias, `estadoPuedeDictarDerechoSupletorio`—, no la rama aplicativa, que es la de `derechoEstatalSupletorio` y no depende de él. `false` = el Estado no puede dictar derecho supletorio donde carece de competencia, porque la cláusula no le atribuye ninguna (doctrina asentada del Tribunal Constitucional, adoptada por defecto); `true` = lectura literal, sin excepciones, que se conserva para poder comprobarla. Caso: materia de exclusiva competencia autonómica con una laguna en la ley de la Comunidad: con `false`, adoptada por defecto, el Estado no puede aprobar una ley supletoria sobre ella, porque carece de título competencial; con `true` sí puede. En las dos lecturas el derecho estatal que ya está vigente se aplica, porque esa es la rama aplicativa y no depende del criterio. Fuente: SSTC 118/1996 y 61/1997, que niegan a la cláusula el carácter de título competencial del Estado y la limitan a donde este tiene competencia; Sinopsis del art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): STC 147/1991, FJ 7, la supletoriedad «no es una norma competencial sino ordenadora de la aplicación de las normas» y es «una cláusula de cierre» del «principio de plenitud del ordenamiento». Las dos primeras no figuran en la Sinopsis consultada, pero son doctrina asentada y por eso la lectura se adopta (regla 3).
- **Lectura por defecto:** `false`
- **Caso:** materia de exclusiva competencia autonómica con una laguna en la ley de la Comunidad: con `false`, adoptada por defecto, el Estado no puede aprobar una ley supletoria sobre ella, porque carece de título competencial; con `true` sí puede. En las dos lecturas el derecho estatal que ya está vigente se aplica, porque esa es la rama aplicativa y no depende del criterio.
- **Fuente:** SSTC 118/1996 y 61/1997, que niegan a la cláusula el carácter de título competencial del Estado y la limitan a donde este tiene competencia; Sinopsis del art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): STC 147/1991, FJ 7, la supletoriedad «no es una norma competencial sino ordenadora de la aplicación de las normas» y es «una cláusula de cierre» del «principio de plenitud del ordenamiento». Las dos primeras no figuran en la Sinopsis consultada, pero son doctrina asentada y por eso la lectura se adopta (regla 3).


### Artículo 150

#### Simplificación · [CE 150.2] · `structure Transferencia`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2120`
- **Decisión:** «que por su propia naturaleza sean susceptibles de transferencia o delegación» es un juicio que ni el texto ni la Sinopsis cierran; `susceptible` es un dato de quien aplica la norma y el modelo solo comprueba que se afirme.
- **Caso:** la transferencia a Galicia de competencias sobre aeropuertos de interés general —materia exclusiva del Estado por el art. 149.1.20.ª— se presentó como proposición de ley orgánica del art. 150.2; con `susceptible := true` la ley vale y con `false` no, y el modelo no puede decidir cuál de las dos lecturas es la buena.
- **Fuente:** Sinopsis del art. 150 (https://constitucion.congreso.es/detalle-articulo?numero=150): califica la expresión de «un tanto equívoca», separa las facultades transferibles de las materias transferibles y concluye que «se trata de una cuestión sobre la que no hay una única respuesta, y sobre la que tampoco ha tenido oportunidad de pronunciarse el Tribunal Constitucional».

#### Interpretación · [CE 150.3] · `structure Armonizacion`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2168`
- **Decisión:** el art. 150.3 no es un título competencial más, sino una norma de cierre del sistema: solo cabe cuando el Estado no dispone de otro título constitucional para dictar esas normas o el que tiene no basta para garantizar la armonía que el interés general exige. `elEstadoCareceDeTitulo` recoge la primera rama —que el texto no menciona y la doctrina del TC sí—; la segunda, la insuficiencia del título existente, queda fuera del modelo.
- **Caso:** el título VI de la LOAPA regulaba la función pública autonómica, materia que ya cubría el art. 149.1.18.ª; por muchas mayorías que la respaldaran no era ley de armonización, y el modelo lo reproduce: con `elEstadoCareceDeTitulo := false` es falsa `NecesidadApreciada` aunque las dos Cámaras voten a favor.
- **Fuente:** STC 76/1983, de 5 de agosto, FJ 3 (BOE-T-1983-22276, «BOE» núm. 197, de 18 de agosto de 1983, https://www.boe.es/buscar/doc.php?id=BOE-T-1983-22276): el art. 150.3 «constituye una norma de cierre del sistema, aplicable sólo a aquellos supuestos en que el legislador estatal no disponga de otros cauces constitucionales»; su FJ 50 niega el carácter armonizador al título VI porque «la competencia asignada al Estado en el artículo 149.1.18 de la Constitución es suficiente»; Sinopsis del art. 150 (https://constitucion.congreso.es/detalle-articulo?numero=150).


### Artículo 151

#### Interpretación · [CE 151.1] · `def Iniciativa151.Valida`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2313`
- **Decisión:** el plazo de seis meses del art. 143.2 («dentro del plazo del artículo 143, 2») rige para los acuerdos de las Diputaciones y los municipios (`diaCumplimiento` es el día del último acuerdo corporativo), no para la celebración del referéndum de ratificación, que tiene lugar una vez cumplida la iniciativa corporativa conforme a la LO 2/1980.
- **Caso:** si las Diputaciones y tres cuartas partes de los municipios acuerdan la iniciativa en cinco meses y el referéndum se celebra en el octavo mes con mayoría absoluta del censo, la iniciativa es válida; si el último acuerdo municipal se adopta a los siete meses, no.
- **Fuente:** CE 151.1 y 143.2; LO 2/1980, de modalidades de referéndum, art. 8; Sinopsis del art. 151 (https://constitucion.congreso.es/detalle-articulo?numero=151).


### Artículo 152

#### Interpretación · [CE 152.2] · `def ModificacionEstatuto.Valida`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2646`
- **Decisión:** la aprobación por las Cortes Generales mediante ley orgánica del art. 147.3 («en todo caso») se acumula a los requisitos del art. 152.2 (procedimiento estatutario y referéndum): el referéndum no sustituye a la ley orgánica de las Cortes, ni viceversa.
- **Caso:** una reforma de un Estatuto del art. 151 aprobada por el Parlamento autonómico y ratificada en referéndum, pero sin ley orgánica de las Cortes Generales, no es válida; tampoco lo es con ley orgánica de las Cortes pero sin referéndum.
- **Fuente:** CE 152.2 y 147.3; Sinopsis del art. 152 (https://constitucion.congreso.es/detalle-articulo?numero=152).


### Artículo 153

#### Interpretación · [CE 153] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloI/Capitulo4.lean:11`
- **Decisión:** «Sólo por ley» (art. 53.1) lo satisface cualquier norma con rango de ley: la orgánica y la ordinaria del Estado —lo que `Nucleo/Fuentes.lean` llama `EsLeyEstatal`—, el decreto legislativo, la ley autonómica en su ámbito competencial y el decreto-ley, y este último solo en aspectos parciales. La ley orgánica que la Sección 1.ª exige además la pone el art. 81.1, y la comprueba `CE/Integracion.lean`. Interpretación: el texto dice «sólo por ley» sin decir qué normas cuentan, y no excluye de la reserva ni al decreto legislativo ni a la ley autonómica: el art. 82.1 llama «normas con rango de ley» a lo que produce la delegación, y el art. 161.1.a enjuicia por la vía de la ley las «disposiciones normativas con fuerza de ley», de las Comunidades Autónomas incluidas ([CE 153.a]). El art. 149.1.1 no recorta esta reserva: reserva al Estado las condiciones básicas que garanticen la igualdad en el ejercicio de los derechos, que no es el régimen general de cada derecho, y lo que de esa competencia se siga lo decide el Título VIII, no el art. 53.1. El único límite que el texto pone es el del decreto-ley: el art. 86.1 le veda los derechos del Título I, y el Tribunal Constitucional solo lo admite respecto de ellos cuando regula aspectos parciales y concretos, sin tocar el régimen general ni sentar sus líneas esenciales (STC 111/1983); por eso `aspectoParcial` solo se exige al decreto-ley.
- **Caso:** el texto refundido de la Ley del Suelo (RDLeg 7/2015), decreto legislativo, regula válidamente la propiedad del art. 33, y una ley autonómica que ordena el ejercicio de un derecho en su territorio, también; un decreto-ley que cambia el procedimiento de un recurso para un supuesto concreto regula válidamente —aspecto parcial—, y otro que reordena con carácter general el derecho a la tutela judicial efectiva no.
- **Fuente:** Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que remite al art. 86.1 para el decreto-ley y exige ley orgánica para el desarrollo de los derechos fundamentales; CE 53.1, 81.1, 82.1, 86.1, 153.a y 161.1.a; STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826).


### Artículo 155

#### Laguna · [CE 155.1] · `def CoaccionEnPlazo`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:448`
- **Decisión:** [CE 155.1] El precepto exige «previo requerimiento al Presidente de la Comunidad Autónoma y, en el caso de no ser atendido», la aprobación del Senado por mayoría absoluta, pero no fija plazo al requerimiento ni exige esperar un tiempo a la respuesta: nada impide, según el texto, adoptar las medidas el mismo día del requerimiento. El modelo recibe el plazo como parámetro, porque la Constitución no lo da, y lo lee como el plazo que tiene la Comunidad para atender: habilitado el supuesto, la coacción procede una vez transcurrido, no antes.
- **Caso:** con plazo cero, el Gobierno requiere el día 100, adopta las medidas ese mismo día y la coacción es habilitada; con un plazo de tres días, las medidas del día 102 no proceden y las del 104, sí.
- **Fuente:** texto del art. 155.1 y Sinopsis del art. 155 (https://constitucion.congreso.es/detalle-articulo?numero=155), que no fija plazo al requerimiento.

#### Interpretación · [CE 155.1] · `def Coaccion.Habilitada`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2847`
- **Decisión:** el art. 155 no es un título ordinario de intervención, sino un remedio subsidiario —solo para los supuestos del precepto—, extraordinario y temporal, sujeto al fin de restablecer el orden constitucional: no caben las medidas que supriman la autonomía ni las que la limiten indefinidamente en el tiempo, ni las que priven de vigencia a las normas autonómicas. `Habilitada` comprueba los presupuestos y el trámite, no el contenido de las medidas, porque `Coaccion` no lo recoge: ese límite queda fuera del modelo.
- **Caso:** el acuerdo del Senado de 27 de octubre de 2017 hacía depender de autorización estatal la validez de las normas y actos publicados en el diario oficial de la Generalitat; los campos de `Coaccion` de ese caso —incumplimiento, requerimiento desatendido y mayoría absoluta del Senado— dan `Habilitada` con independencia del contenido de las medidas, y la STC 89/2019 anuló esa previsión por dejar sin vigencia normas autonómicas.
- **Fuente:** STC 89/2019, de 2 de julio (BOE-A-2019-11901, https://www.boe.es/buscar/doc.php?id=BOE-A-2019-11901), que califica la coerción de subsidiaria, extraordinaria y temporal y anula la previsión de falta de vigencia de las normas de la Generalitat; Sinopsis del art. 155 (https://constitucion.congreso.es/detalle-articulo?numero=155); RS art. 189 (fuentes/es/BOE-A-1994-10830.md), que obliga al Gobierno a justificar ante el Senado el requerimiento y su incumplimiento.


### Artículo 156

#### Interpretación · [CE 156.1] · `def RespetaLosPrincipios`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:2966`
- **Decisión:** los dos principios son acumulativos. El precepto dice «con arreglo a los principios de coordinación con la Hacienda estatal y de solidaridad entre todos los españoles»: la conjunción no ofrece elegir, de modo que un sistema que coordine y no sea solidario no cumple el art. 156.1. `aplicados` es la lista de principios que el sistema aplica de hecho; se exige que contenga los dos, no que sean los únicos.
- **Caso:** una Comunidad que rinde sus cuentas al Ministerio y ajusta su política presupuestaria a la del Estado, sin mecanismo alguno de solidaridad —ni aportación al Fondo de Compensación ni a los fondos de nivelación—, coordina pero no cumple el art. 156.1 (`¬ RespetaLosPrincipios [.coordinacionConLaHaciendaEstatal]`); con la lectura disyuntiva pasaría por buena.
- **Fuente:** CE 156.1; LOFCA (BOE-A-1980-21166) art. 2.1, que lo desarrolla: «la actividad financiera de las Comunidades Autónomas se ejercerá en coordinación con la Hacienda del Estado, con arreglo a los siguientes principios», entre ellos la «solidaridad entre las diversas nacionalidades y regiones» (letra e), en `fuentes/es/BOE-A-1980-21166.md`.


### Artículo 157

#### Interpretación · [CE 157.1] · `def Recurso.EsDel157_1`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:3046`
- **Decisión:** las cinco clases son el elenco del precepto, no un *numerus clausus*. El art. 157.1 enumera de dónde proceden los recursos de las Comunidades, pero no cierra la lista: la propia LOFCA, dictada «de conformidad con el apartado 1 del artículo 157 de la Constitución», añade en su art. 4.1 dos clases que no encajan literalmente en ninguna de las cinco —el producto de las multas y sanciones y los precios públicos propios—. Este predicado dice «encaja en el elenco del 157.1», no «es un recurso de la Comunidad».
- **Caso:** los precios públicos propios que una Comunidad cobra por la expedición de títulos y la venta de pliegos son ingresos suyos conformes al art. 157.1, pero en este modelo quedan con `clase := none` y `¬ r.EsDel157_1`: no encajan en las cinco clases. Con la lectura de lista cerrada habría que forzarlos en una clase que no les corresponde o tenerlos por contrarios al precepto.
- **Fuente:** CE 157.1; LOFCA (LO 8/1980, BOE-A-1980-21166) art. 4.1, letra h) —«El producto de las multas y sanciones en el ámbito de su competencia»— e i) —«Sus propios precios públicos»—, en `fuentes/es/BOE-A-1980-21166.md`.

#### Interpretación · [CE 157.2] · `def MedidaTributaria.Prohibida`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:3090`
- **Decisión:** el art. 157.2 tiene dos límites y solo dos: el territorio y la unidad de mercado. La prohibición de que un tributo autonómico recaiga sobre hechos imponibles gravados por el Estado —la doble imposición— no está en el 157.2; la establece la LOFCA, y por eso no se modela aquí como límite constitucional.
- **Caso:** un recargo autonómico sobre un tributo estatal grava un hecho imponible ya gravado por el Estado y no es por eso una medida «prohibida» en el sentido del art. 157.2: se enjuicia bajo el art. 6.2 de la LOFCA. En cambio, un impuesto autonómico que grave el patrimonio de quien reside en otra Comunidad sí está prohibido por el 157.2, aunque recaude poco.
- **Fuente:** CE 157.2; LOFCA (BOE-A-1980-21166) art. 6.2 —«Los tributos que establezcan las Comunidades Autónomas no podrán recaer sobre hechos imponibles gravados por el Estado»—, en `fuentes/es/BOE-A-1980-21166.md`.

#### Interpretación · [CE 157.3] · `def regulacionDeLasCompetenciasFinancieras`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:3119`
- **Decisión:** el precepto reserva a ley orgánica tres materias distintas —competencias financieras, resolución de conflictos y colaboración financiera— y el modelo exige ley orgánica para las tres por igual, sin graduarlas, porque el texto no distingue. La LOFCA es esa ley orgánica.
- **Caso:** la reforma del régimen de recursos de las Comunidades o del procedimiento de la Junta Arbitral no puede hacerse por ley ordinaria ni por reglamento; una ley ordinaria que reordenara las competencias financieras de las Comunidades no cumple el art. 157.3.
- **Fuente:** CE 157.3; LOFCA (LO 8/1980, BOE-A-1980-21166), ley orgánica que desarrolla esos bloques —los recursos y las competencias financieras en los arts. 4-21 y la resolución de conflictos por la Junta Arbitral en los arts. 23-24—, en `fuentes/es/BOE-A-1980-21166.md`.


### Artículo 158

#### Interpretación · [CE 158.1] · `def AsignacionPresupuestaria.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:3147`
- **Decisión:** los dos criterios son acumulativos —«en función del volumen ... y de la garantía»—, de modo que una asignación que atienda al coste de los servicios asumidos sin asegurar el nivel mínimo no cumple el precepto, ni al revés. El nivel mínimo se mide por referencia al nivel medio del territorio.
- **Caso:** repartir la asignación por población y competencias asumidas, sin suelo que garantice sanidad, educación y servicios sociales esenciales, deja el art. 158.1 sin cumplir, que es lo que comprueba el caso `¬ (⟨true, false⟩ : AsignacionPresupuestaria).Conforme`.
- **Fuente:** CE 158.1; LOFCA (BOE-A-1980-21166) art. 15.1 —el «nivel mínimo de los servicios públicos fundamentales», que son educación, sanidad y servicios sociales esenciales, y que no se cubre «cuando su cobertura se desvíe del nivel medio de los mismos en el territorio nacional»— y art. 15.2, dictado «en cumplimiento del artículo 158.1 de la Constitución»; también el art. 2.1.c, sobre la garantía de un «nivel base equivalente»; en `fuentes/es/BOE-A-1980-21166.md`.

#### Interpretación · [CE 158.2] · `def FondoDeCompensacion.Conforme`

- **Dónde:** `LeyEspanola/CE/TituloVIII.lean:3193`
- **Decisión:** «y las provincias, en su caso» hace eventual el reparto a las provincias, no el reparto a las Comunidades. Por eso `Conforme` exige `entreComunidades = true` y no mira `tambienEntreProvincias`: el reparto que la LOFCA regula, entre Comunidades y Ciudades con Estatuto de Autonomía, sin provincia alguna, es conforme al art. 158.2; uno que fuera solo a las provincias y dejara fuera a las Comunidades, no lo es.
- **Caso:** el Fondo de Compensación dotado en los Presupuestos Generales del Estado y distribuido por las Cortes entre las Comunidades y Ciudades con Estatuto de Autonomía, sin provincias, es conforme (`⟨.gastosDeInversion, .cortesGenerales, true, false⟩`); el mismo reparto dirigido solo a las Diputaciones provinciales no lo es.
- **Fuente:** CE 158.2; LOFCA (LO 8/1980, BOE-A-1980-21166) art. 16.1 —el Fondo «se distribuirá por las Cortes Generales ... entre Comunidades Autónomas y Ciudades con Estatuto de Autonomía»—, art. 16.3 —las cuantías «se destinarán a gastos de inversión»— y art. 16.4, que reparte «entre Comunidades Autónomas perceptoras»; en `fuentes/es/BOE-A-1980-21166.md`.


### Artículo 159

#### Interpretación · [CE 159.1] [CE 122.3] [CE 159] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 159.1 fija la mayoría de tres quintos para las propuestas del Congreso y del Senado y no fija ninguna para la del Gobierno. La de las dos plazas del Consejo General del Poder Judicial la fija su ley: su Pleno las aprueba por mayoría de tres quintos.
- **Caso:** el Pleno del Consejo General del Poder Judicial (21 miembros, art. 122.3) propone a un magistrado con 11 votos: no vale; con 13, sí. La propuesta del Gobierno no necesita mayoría cualificada.
- **Fuente:** LOPJ 599.1.1.ª (BOE-A-1985-12666): «la propuesta de nombramiento, por mayoría de tres quintos, de los dos Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo General del Poder Judicial»; Sinopsis del art. 159, que lo atribuye al Pleno del Consejo; LOTC 16.1 remite a la LOPJ.

#### Interpretación · [CE 159.1] · `def Propuesta.Valida`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:183`
- **Decisión:** sin votación no hay mayoría que valga; por eso la propuesta de una Cámara con cero miembros no es válida, aunque los tres quintos de cero se alcancen trivialmente. La mayoría que se pide es la de `ExigeTresQuintosPorLey`: la de la Constitución para las Cámaras y la de la LOPJ para el Pleno del Consejo.
- **Caso:** el Pleno del Consejo (21 miembros) propone con 13 votos: válida; con 11, no.
- **Fuente:** LOPJ 599.1.1.ª y LOTC 16.1; Sinopsis del art. 159.

#### Interpretación · [CE 159.2] [CE 159] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** «Más de quince años de ejercicio profesional» (art. 159.2) se modela como `anios > 15`: quince años justos no bastan. `aniosDeEjercicio` son años cumplidos, de modo que quince años y medio cuentan como quince.
- **Caso:** un abogado con quince años justos de ejercicio no puede ser nombrado; con dieciséis, sí.
- **Fuente:** CE 159.2 y LOTC 18 («más de quince años de ejercicio profesional o en activo en la respectiva función»); Sinopsis del art. 159 (https://constitucion.congreso.es/detalle-articulo?numero=159), que recuerda que la «reconocida competencia» es un elemento «no ausente de control» (STS de 30 de noviembre de 2023).

#### Interpretación · [CE 159.4] [CE 127.2] [CE 159] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 159.4 remite, en su segundo párrafo, a las incompatibilidades propias del poder judicial (art. 127.2). La enumeración del primer párrafo es la de las incompatibilidades mínimas de la Constitución, no una lista cerrada: la ley de desarrollo añade el cargo de Defensor del Pueblo, los empleos en los Tribunales y Juzgados y las funciones directivas en asociaciones, fundaciones y colegios profesionales, y las incompatibilidades judiciales entran como dato.
- **Caso:** un magistrado del Tribunal que preside una fundación es incompatible, aunque el primer párrafo de la Constitución no nombre esa función.
- **Fuente:** LOTC 19.1 (BOE-A-1979-23709), que añade esas tres incompatibilidades y remite «en lo demás» a las de los miembros del Poder Judicial; Sinopsis del art. 159: la militancia «mera» en un partido es compatible.

#### Interpretación · [CE 159.4] · `def Incompatible`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:357`
- **Decisión:** la enumeración del primer párrafo son las incompatibilidades mínimas de la Constitución, no una lista cerrada: la ley de desarrollo añade el cargo de Defensor del Pueblo, los empleos en los Tribunales y Juzgados y las funciones directivas en asociaciones, fundaciones y colegios profesionales, y el segundo párrafo remite a las incompatibilidades propias de los miembros del poder judicial.
- **Caso:** un magistrado del Tribunal que preside una fundación es incompatible, aunque el primer párrafo del precepto no nombre esa función.
- **Fuente:** LOTC 19.1 (BOE-A-1979-23709), que declara el cargo incompatible «con el de Defensor del Pueblo», con «empleos de todas clases en los Tribunales y Juzgados» y con «funciones directivas en los partidos políticos, sindicatos, asociaciones, fundaciones y colegios profesionales», y remite «en lo demás» a las incompatibilidades de los miembros del Poder Judicial; Sinopsis del art. 159 (https://constitucion.congreso.es/detalle-articulo?numero=159): la militancia «mera» en un partido es compatible.


### Artículo 161

#### Interpretación · [CE 161.1] [CE 161] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** Las «demás materias» del art. 161.1.d se modelan como las que atribuya la Constitución o una ley orgánica, que son las fuentes que el propio precepto menciona.
- **Caso:** una ley ordinaria que pretenda dar al Tribunal una competencia nueva no la crea; una ley orgánica, sí.
- **Fuente:** Sinopsis del art. 161 (https://constitucion.congreso.es/detalle-articulo?numero=161): el apartado d) es «una cláusula genérica residual que remite a las demás materias que le atribuyan la Constitución o las leyes orgánicas»; LOTC 2.1.h) lo repite.

#### Interpretación · [CE 161.1] · `def ObjetoDelRecursoDeInconstitucionalidad`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:507`
- **Decisión:** el apartado a) es el título constitucional del recurso y el apartado d) permite que la Constitución o una ley orgánica atribuyan al Tribunal otras materias; el modelo recoge la atribución del art. 27.2 de la LOTC. Esa atribución no hace objeto del recurso a cualquier reglamento, solo a los de las Cámaras y al de la Asamblea legislativa autonómica.
- **Caso:** un recurso contra el Reglamento del Congreso y otro contra un Tratado internacional se admiten aunque no sean leyes; uno contra un reglamento del Gobierno no, porque no tiene rango de ley; y el recurso de cincuenta y dos diputados contra el Real Decreto 463/2020, de 14 de marzo, que declaró el estado de alarma, se admite porque ese decreto tiene valor de ley, mientras que la Orden ministerial que lo desarrollaba no era impugnable por esta vía.
- **Fuente:** CE 161.1.d; LOTC 27.2 (fuentes/es/BOE-A-1979-23709.md), que declara susceptibles de declaración de inconstitucionalidad «b) Las demás Leyes, disposiciones normativas y actos del Estado con fuerza de Ley», «c) Los Tratados Internacionales», «d) Los Reglamentos de las Cámaras y de las Cortes Generales» y «f) Los Reglamentos de las Asambleas legislativas de las Comunidades Autónomas», y LOTC 32.1, que legitima también contra «Tratados Internacionales y Reglamentos de las Cámaras»; Sinopsis del art. 161 (https://constitucion.congreso.es/detalle-articulo?numero=161): «el Tribunal Constitucional ha añadido los reglamentos parlamentarios (entre otras, STC 226/2004)»; Sinopsis del art. 116 y STC 83/2016 para el valor de ley del decreto de alarma; STC 148/2021, que resolvió el recurso contra el Real Decreto 463/2020.

#### Interpretación · [CE 161.1] [CE 116] · `def TipoNorma.rangoDeLey`

- **Dónde:** `LeyEspanola/Nucleo/Normas.lean:28`
- **Decisión:** el rango de ley de los actos del art. 116 se toma de la doctrina del Tribunal Constitucional y no de su forma, porque el texto constitucional no califica el decreto de alarma.
- **Caso:** el recurso de inconstitucionalidad de 52 diputados contra el Real Decreto 463/2020, de 14 de marzo, que el Tribunal admitió y resolvió por la STC 148/2021, no cabría si el decreto de alarma no tuviera valor de ley, porque la Orden ministerial que lo desarrollaba se declaró inadmisible por no tenerlo.
- **Fuente:** Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116), que cita el ATC 7/2012 y la STC 83/2016: «aunque formalizada mediante decreto del Consejo de Ministros, la decisión de declarar el estado de alarma [...] debe entenderse que queda configurada en nuestro ordenamiento como una decisión o disposición con rango o valor de ley [...] En otras palabras, son actos objeto de control de constitucionalidad»; STC 148/2021 y STC 183/2021, que resolvieron sendos recursos de inconstitucionalidad contra decretos de alarma.

#### Interpretación · [CE 161.2] [CE 161] [CE 30] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 161.2 da al Tribunal «un plazo no superior a cinco meses» para ratificar o levantar la suspensión; la equivalencia de esos cinco meses en días es el parámetro `diasDeCincoMeses`, porque la Constitución no la fija y la LOTC 80 remite el cómputo de plazos a la LOPJ y a la LEC.
- **Caso:** una impugnación el 31 de agosto: cinco meses de fecha a fecha vencen el 31 de enero (153 días); contados como 150 días vencen el 28 de enero.
- **Fuente:** CE 161.2; LOTC 65.2, 77 y 80 (BOE-A-1979-23709). La Sinopsis del art. 161 no da regla de cómputo ni cita el art. 30 de la LOTC.

#### Interpretación · [CE 161.2] · `def ImpugnacionDelGobierno.Suspende`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:737`
- **Decisión:** la suspensión del art. 161.2 no es el efecto de cualquier impugnación: exige que el Gobierno se ampare expresamente en ese precepto, que lo haga por medio de su Presidente y que el Tribunal formalice la impugnación con su comunicación.
- **Caso:** una impugnación de una disposición autonómica sin invocar el art. 161.2 no suspende, y una impugnación de una ley estatal tampoco.
- **Fuente:** LOTC 30 (BOE-A-1979-23709): la admisión no suspende «excepto en el caso en que el Gobierno se ampare en lo dispuesto por el artículo ciento sesenta y uno, dos, de la Constitución para impugnar, por medio de su Presidente, Leyes, disposiciones normativas o actos con fuerza de Ley de las Comunidades Autónomas»; LOTC 64.2 y 77: la formalización «comunicada por el Tribunal» suspende.

#### Interpretación · [CE 161.2] · `def ImpugnacionDelGobierno.SuspensionVigente`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:756`
- **Decisión:** el «en su caso, deberá ratificarla o levantarla» del precepto no hace de la ratificación la condición de la vigencia. La suspensión nace con la formalización comunicada y dura hasta que el Tribunal resuelva levantarla; ratificar y levantar son las dos resoluciones posibles sobre una suspensión que ya está en vigor, no un paso previo del que dependa que la haya. Por eso la definición mira a `levantadaPorElTribunal` y no a `ratificadaPorElTribunal`: la ratificación no alarga ni sostiene nada, y el auto que la levanta la extingue. El transcurso de los cinco meses sin auto se modela aparte, con `ResueltaEnPlazo`: la ley no dice que el plazo, por sí solo, alce la suspensión.
- **Caso:** el Tribunal formaliza la impugnación el 1 de marzo y dicta auto levantando la suspensión el 20 de abril. Del 1 de marzo al 20 de abril la disposición autonómica está suspendida, aunque el Tribunal no haya ratificado nada todavía; desde el auto deja de estarlo. Y si en mayo dicta auto ratificando en vez de levantando, la suspensión sigue igual de vigente: lo que cuenta es que no la haya levantado.
- **Fuente:** CE 161.2, «la impugnación producirá la suspensión de la disposición o resolución recurrida, pero el Tribunal, en su caso, deberá ratificarla o levantarla en un plazo no superior a cinco meses»; LOTC 64.2 (fuentes/es/BOE-A-1979-23709.md): «su formalización comunicada por el Tribunal suspenderá inmediatamente la vigencia de la disposición, resolución o acto que hubiesen dado origen al conflicto»; LOTC 77: «La formulación de la impugnación comunicada por el Tribunal producirá la suspensión de la disposición o resolución recurrida hasta que el Tribunal resuelva ratificarla o levantarla en plazo no superior a cinco meses, salvo que, con anterioridad, hubiera dictado sentencia».

#### Interpretación · [CE 161.2] · `def ImpugnacionDelGobierno.ResueltaEnPlazo`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:786`
- **Decisión:** `diasHastaLaDecisionDelTribunal` cuenta hasta el auto que ratifica o levanta la suspensión o hasta la sentencia, lo que ocurra antes, y el plazo corre desde la iniciación del conflicto o desde la formulación comunicada por el Tribunal.
- **Caso:** el Tribunal dicta sentencia en el cuarto mes sin auto previo sobre la suspensión: el plazo se cumple; si pasan cinco meses y un día sin sentencia ni auto, no.
- **Fuente:** LOTC 65.2 (si la sentencia no se produce «dentro de los cinco meses desde la iniciación del conflicto», el Tribunal resuelve por auto motivado sobre la suspensión) y LOTC 77 (la suspensión dura «hasta que el Tribunal resuelva ratificarla o levantarla en plazo no superior a cinco meses, salvo que, con anterioridad, hubiera dictado sentencia»); LOTC 64.2, sobre la formalización comunicada. Todo de BOE-A-1979-23709.


### Artículo 162

#### Interpretación · [CE 162.1] · `def PuedeInterponerRecurso`

- **Dónde:** `LeyEspanola/Nucleo/TribunalConstitucional.lean:92`
- **Decisión:** el «en su caso» del art. 162.1.a se refiere solo a las Asambleas; no se modela como una habilitación del Estatuto, sino con las dos condiciones que la ley de desarrollo pone a la legitimación de Asambleas y órganos ejecutivos: acuerdo previo adoptado al efecto y que la norma impugnada pueda afectar al propio ámbito de autonomía. Que la norma haya de ser del Estado (LOTC 32.2) es una condición distinta que el art. 162.1.a no contiene y que el predicado no codifica.
- **Caso:** la Asamblea de Aragón, cuyo Estatuto ya atribuye la legitimación (LO 5/2007, art. 57), recurre tras acuerdo expreso una ley estatal que afecta a sus competencias: está legitimada; con `acuerdoPrevio = false` o con `afectaASuAutonomia = false`, no.
- **Fuente:** LOTC 32.2 (BOE-A-1979-23709): «para el ejercicio del recurso ... contra las Leyes, disposiciones o actos con fuerza de Ley del Estado que puedan afectar a su propio ámbito de autonomía, están también legitimados los órganos colegiados ejecutivos y las Asambleas de las Comunidades Autónomas, previo acuerdo adoptado al efecto». Sinopsis del art. 162 (https://constitucion.congreso.es/detalle-articulo?numero=162): STC 176/2019, el Consejo de Gobierno no tiene legitimación contra leyes de su propio Parlamento.


### Artículo 163

#### Simplificación · [CE 163] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** [CE 163] La parálisis procesal del art. 35.3 LOTC no se modela: el planteamiento de la cuestión suspende provisionalmente las actuaciones del proceso judicial, y ese efecto recae sobre el proceso y no sobre la norma, de modo que no entra en `EfectosCuestion`.
- **Caso:** un juez plantea la cuestión el 1 de junio y el Tribunal la inadmite el 1 de julio; durante ese mes el pleito queda parado, y la norma cuestionada sigue vigente y aplicable en los demás procesos. El modelo no registra esa suspensión de las actuaciones.
- **Fuente:** LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md), añadido por la LO 6/2007: «El planteamiento de la cuestión de constitucionalidad originará la suspensión provisional de las actuaciones en el proceso judicial hasta que el Tribunal Constitucional se pronuncie sobre su admisión».

#### Interpretación · [CE 163] · `inductive EfectosCuestion`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1004`
- **Decisión:** el tipo recoge solo lo que el precepto prohíbe, que la cuestión suspenda la «vigencia» de la norma. La suspensión provisional de las actuaciones judiciales del art. 35.3 LOTC (añadido por la LO 6/2007) no pertenece a este tipo: paraliza el proceso, no la norma.
- **Caso:** un juez plantea la cuestión sobre una ley que iba a aplicar; la ley sigue vigente y se aplica en los demás procesos, mientras el suyo queda parado a la espera de la admisión.
- **Fuente:** CE 163 y LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md).

#### Interpretación · [CE 163] · `def EfectosCuestion.Admisibles`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1019`
- **Decisión:** la prohibición constitucional recae sobre la vigencia de la norma, no sobre la marcha del proceso. La norma cuestionada sigue vigente mientras el Tribunal Constitucional no resuelva —el art. 163 no anticipa la declaración de inconstitucionalidad—, y lo que la ley de desarrollo suspende es la tramitación del proceso que planteó la cuestión. Es lo contrario del régimen del art. 161.2, donde la impugnación del Gobierno sí suspende la vigencia de la disposición o resolución impugnada.
- **Caso:** una cuestión planteada sobre el artículo de una ley no impide que ese artículo se aplique en otro pleito ni que la ley siga publicada y en vigor; en cambio, la impugnación del Gobierno de una disposición autonómica la deja sin vigencia mientras el Tribunal no la ratifique o la levante.
- **Fuente:** CE 163, «en los supuestos, en la forma y con los efectos que establezca la ley, que en ningún caso serán suspensivos»; LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md), añadido por la LO 6/2007: «originará la suspensión provisional de las actuaciones en el proceso judicial hasta que el Tribunal Constitucional se pronuncie sobre su admisión». Frente a ello, el art. 161.2 CE y su desarrollo: LOTC 64.2 («su formalización comunicada por el Tribunal suspenderá inmediatamente la vigencia de la disposición, resolución o acto que hubiesen dado origen al conflicto») y LOTC 77 (la impugnación «producirá la suspensión de la disposición o resolución recurrida»).


### Artículo 164

#### Interpretación · [CE 164.1] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 164.1 ordena publicar las sentencias «con los votos particulares, si los hubiere».
- **Caso:** una sentencia con un voto particular se publica sin él: incumple el 164.1; si el magistrado no defendió su discrepancia en la deliberación, no hay voto particular.
- **Fuente:** CE 164.1; LOTC 90.2 (los votos particulares se publican con la resolución, siempre que la opinión discrepante «haya sido defendida en la deliberación») y LOTC 86.2 (publicación dentro de los treinta días siguientes al fallo).

#### Interpretación · [CE 164.1] [CE 164] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:10`
- **Decisión:** El art. 164.1 afirma los efectos frente a todos de las sentencias que no se limiten a la estimación subjetiva de un derecho y no dice nada de las que sí se limitan. Se adopta la lectura de que estas últimas no tienen efectos frente a todos, que es la de la ley de desarrollo.
- **Caso:** una sentencia de amparo que reconoce el derecho de A a un trámite no obliga a terceros; la que declara nulo un artículo de una ley vincula a todos desde su publicación.
- **Fuente:** Sinopsis del art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164), que lo dice expresamente de las que «se limiten a la estimación subjetiva de un derecho»; LOTC 38.1 da efectos generales a las sentencias de los procedimientos de inconstitucionalidad. La LOTC 55.2 no dice eso: regula la elevación al Pleno cuando la ley aplicada lesiona derechos.

#### Interpretación · [CE 164.1] · `def TieneEfectosFrenteATodos`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1110`
- **Decisión:** el precepto afirma los efectos de esas sentencias y no dice nada de las que se limitan a la estimación subjetiva de un derecho; se adopta la lectura de que estas últimas no los tienen, que es la de la Sinopsis del precepto y la de la ley de desarrollo.
- **Caso:** la sentencia que desestima un recurso de inconstitucionalidad tiene efectos frente a todos en el sentido de impedir un nuevo planteamiento por la misma infracción, y la que se limita a la estimación subjetiva de un derecho, no. / un amparo contra un acto que aplicó una ley inconstitucional produce dos resoluciones, la del Pleno sobre la ley (efectos generales) y la de la Sala sobre el amparo (efectos entre las partes).
- **Fuente:** Sinopsis del art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164): las sentencias que «se limiten a la estimación subjetiva de un derecho tienen efectos únicamente entre las partes»; LOTC 38.1 (efectos generales de las sentencias de los procedimientos de inconstitucionalidad) y 38.2 (las desestimatorias impiden «cualquier planteamiento ulterior» fundado en la misma infracción). La LOTC 55.2 no dice eso: cuando el amparo deba estimarse porque la ley aplicada lesiona derechos, eleva la cuestión al Pleno. / LOTC 55.2: «se elevará la cuestión al Pleno con suspensión del plazo para dictar sentencia», de modo que son dos pronunciamientos y no uno mixto.

#### Interpretación · [CE 164.1] · `def TieneEfectosFrenteATodos`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1110`
- **Decisión:** las clases son excluyentes en el modelo, aunque en la práctica una sentencia de amparo pueda declarar además la inconstitucionalidad de una ley; el modelo toma una clase por sentencia.
- **Caso:** la sentencia que desestima un recurso de inconstitucionalidad tiene efectos frente a todos en el sentido de impedir un nuevo planteamiento por la misma infracción, y la que se limita a la estimación subjetiva de un derecho, no. / un amparo contra un acto que aplicó una ley inconstitucional produce dos resoluciones, la del Pleno sobre la ley (efectos generales) y la de la Sala sobre el amparo (efectos entre las partes).
- **Fuente:** Sinopsis del art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164): las sentencias que «se limiten a la estimación subjetiva de un derecho tienen efectos únicamente entre las partes»; LOTC 38.1 (efectos generales de las sentencias de los procedimientos de inconstitucionalidad) y 38.2 (las desestimatorias impiden «cualquier planteamiento ulterior» fundado en la misma infracción). La LOTC 55.2 no dice eso: cuando el amparo deba estimarse porque la ley aplicada lesiona derechos, eleva la cuestión al Pleno. / LOTC 55.2: «se elevará la cuestión al Pleno con suspensión del plazo para dictar sentencia», de modo que son dos pronunciamientos y no uno mixto.

#### Interpretación · [CE 164.1] · `def Sentencia.CosaJuzgada`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1163`
- **Decisión:** el valor de cosa juzgada se liga a que la sentencia se publique y al día, no a la forma de la publicación. Que se omita un voto particular es un defecto de la publicación —regla aparte, `PublicacionConforme`— y no retrasa ni impide la firmeza de la sentencia.
- **Caso:** sentencia publicada en el boletín oficial el 5 de marzo con un voto particular que no se publicó con ella: el 6 de marzo ya es cosa juzgada, y el defecto se corrige publicando el voto, sin que la sentencia deje de ser firme entretanto.
- **Fuente:** texto del art. 164.1, que son dos mandatos distintos: «Las sentencias del Tribunal Constitucional se publicarán en el boletín oficial del Estado con los votos particulares, si los hubiere. Tienen el valor de cosa juzgada a partir del día siguiente de su publicación y no cabe recurso alguno contra ellas»; LOTC 86.2 y 90.2, que regulan por separado la publicación de la sentencia y la del voto particular y no ligan la firmeza a esta última.

#### Interpretación · [CE 164.1] · `def Sentencia.EfectosFrenteATodos`

- **Dónde:** `LeyEspanola/CE/TituloIX.lean:1181`
- **Decisión:** la publicación no es un adorno de la sentencia, sino el hecho del que la ley hace depender los efectos generales; el modelo la pide para tenerlos.
- **Caso:** una sentencia que declara inconstitucional una ley el 5 de marzo y se publica el 20 de marzo no tiene efectos frente a todos entre esas dos fechas: la ley sigue vinculando hasta la publicación.
- **Fuente:** [LOTC 38.1], art. 38.1 (fuentes/es/BOE-A-1979-23709.md): las sentencias de los procedimientos de inconstitucionalidad «vincularán a todos los Poderes Públicos y producirán efectos generales desde la fecha de su publicación en el Boletín Oficial del Estado»; LOTC art. 86.2: «las sentencias ... se publicarán en el Boletín Oficial del Estado dentro de los 30 días siguientes a la fecha del fallo».


### Artículo 166

#### Interpretación · [CE 166] · `def PuedeIniciar`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:70`
- **Decisión:** la exclusión de la iniciativa popular es absoluta. No cede por número de firmas ni por materia, porque el art. 166 remite a los apartados 1 y 2 del art. 87 y no al 3, y la iniciativa popular solo se ejerce por esa vía. La exigencia reglamentaria de que la proposición de reforma vaya suscrita por dos grupos parlamentarios o por una quinta parte de los diputados es una condición de procedimiento que el Reglamento pone a un sujeto que la Constitución ya legitima: queda fuera del texto constitucional y el modelo no la comprueba.
- **Caso:** quinientas mil firmas acreditadas —el umbral del art. 87.3— abren una proposición de ley ordinaria y no una de reforma, que el modelo rechaza (`popular_no_puede_iniciar`); y una proposición de reforma suscrita por un solo diputado cuenta aquí como iniciativa del Congreso, aunque el RCD 146.1 no la admita a trámite.
- **Fuente:** Sinopsis del art. 166 (https://constitucion.congreso.es/detalle-articulo?numero=166), que excluye «de manera indubitada» el vehículo de la iniciativa popular y cita el RCD 146.1: dos grupos parlamentarios o una quinta parte de los diputados, frente al grupo y los quince diputados que bastan en la proposición de ley.


### Artículo 167

#### Simplificación · [CE 167.1] [CE 167] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:6`
- **Decisión:** La Comisión paritaria del art. 167.1 no se modela como paso propio: su texto es otro texto que se vota, y `AprobadaOrdinaria` se evalúa sobre la votación final de cada Cámara.
- **Caso:** el texto de la Comisión obtiene tres quintos en el Congreso y en el Senado: queda aprobado, y el modelo evalúa esas votaciones finales.
- **Fuente:** RCD 146.3 (el texto de la Comisión mixta paritaria «será sometido a votación en la que debe obtener la mayoría» de tres quintos); Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167): produce «un texto conciliador» que «será sometido a ambas Cámaras».

#### Simplificación · [CE 167.3] · `def solicitudes`

- **Dónde:** `LeyEspanola/CE/Flujos.lean:639`
- **Decisión:** el escenario entrega ya contados los días hábiles —la resta de los dos días da un día hábil por día del calendario, sin domingos ni festivos en medio— y trunca en cero, de modo que una solicitud anterior a la aprobación contaría cero días y pasaría el plazo; el escenario pone siempre la solicitud después de la aprobación.
- **Caso:** solicitud el día 116 con aprobación el 100: dieciséis días hábiles, fuera del plazo; con aprobación el 120, la resta daría cero y la solicitud pasaría.
- **Fuente:** CE art. 167.3; Reglamento del Senado, arts. 157 y 69.2, que computan el plazo del 167.3 en días hábiles y tienen por hábiles los sábados.

#### Interpretación · [CE 167.3] [CE 167.1] · `def SolicitudReferendum.Valida`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:236`
- **Decisión:** la Cámara ha de tener miembros. «Una décima parte de los miembros» supone un cuerpo electoral con miembros, y una Cámara sin ninguno no puede pedir nada; sin esa condición, cero solicitantes sobre cero miembros pedirían el referéndum.
- **Caso:** 35 firmas de 350 diputados piden el referéndum; 0 firmas de una Cámara de 0 miembros, no. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo del 167.3 se cerró el 12 de febrero —quince días hábiles—, no el 9 de febrero, que es lo que darían quince días naturales; en el modelo, `dias = 15` vale (`⟨.congreso, 35, 350, 15⟩`) y `dias = 16` no (`⟨.senado, 100, 265, 16⟩`).
- **Fuente:** CE 167.3 («una décima parte de los miembros de cualquiera de las Cámaras»); la misma condición de existencia del órgano que `Mayoria.Alcanza` ([CE 167.1]) exige en `Nucleo/Votacion`. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026.

#### Interpretación · [CE 167.3] [CE 167.1] · `def SolicitudReferendum.Valida`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:236`
- **Decisión:** los quince días del art. 167.3 son hábiles, no naturales, y se cuentan desde el día siguiente a la aprobación, con los sábados como hábiles. El texto no dice cuáles son, y el Reglamento del Congreso solo computa en hábiles los plazos «señalados por días en este Reglamento» (art. 90.1); pero la solicitud del Senado la desarrolla el RS 157 y el RS 69.2 computa en hábiles todos los días salvo previsión en contra, teniendo por tales los sábados. El modelo adopta ese cómputo para las dos Cámaras, porque el plazo del 167.3 es uno solo.
- **Caso:** 35 firmas de 350 diputados piden el referéndum; 0 firmas de una Cámara de 0 miembros, no. / la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo del 167.3 se cerró el 12 de febrero —quince días hábiles—, no el 9 de febrero, que es lo que darían quince días naturales; en el modelo, `dias = 15` vale (`⟨.congreso, 35, 350, 15⟩`) y `dias = 16` no (`⟨.senado, 100, 265, 16⟩`).
- **Fuente:** CE 167.3 («una décima parte de los miembros de cualquiera de las Cámaras»); la misma condición de existencia del órgano que `Mayoria.Alcanza` ([CE 167.1]) exige en `Nucleo/Votacion`. / Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167 (https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del 167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026.


### Artículo 168

#### Interpretación · [CE 168] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:6`
- **Decisión:** El art. 168 no dice si reformar el propio art. 168 va por el 167 (lectura literal, adoptada) o por el 168 (doble reforma); la bifurcación queda en `Criterios.reformaDel168PorEl168`.
- **Caso:** se reforma el art. 168 por el 167 —tres quintos y referéndum solo si lo piden una décima parte— para quitar la protección del Título II y luego se reforma este: con la lectura literal el segundo paso también va por el 167.
- **Fuente:** Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la lectura literal lleva al 167, y parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado.

#### Criterio · [CE 168] [CE 168.1] · `Criterios.reformaDel168PorEl168`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:58`
- **Bifurcación:** Art. 168: ¿reformar el propio art. 168 va por el procedimiento agravado? `false` = no, porque el Título X no figura entre las partes protegidas del art. 168.1 (lectura literal, adoptada); `true` = sí, porque de otro modo se elude la protección en dos pasos. Caso: se reforma el art. 168 por el 167 para quitar la protección del Título II y luego se reforma este: con `false` el segundo paso también va por el 167; con `true`, por el 168. Fuente: Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la lectura literal lleva al 167, y parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado.
- **Lectura por defecto:** `false`
- **Caso:** se reforma el art. 168 por el 167 para quitar la protección del Título II y luego se reforma este: con `false` el segundo paso también va por el 167; con `true`, por el 168.
- **Fuente:** Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la lectura literal lleva al 167, y parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu de la Constitución»; no cita ninguna STC ni dictamen del Consejo de Estado.

#### Laguna · [CE 168.1] [CE 167.1] · `def procedimientoTrasReformarEl168`

- **Dónde:** `LeyEspanola/CE/Integracion.lean:422`
- **Decisión:** [CE 168.1] [CE 167.1] El art. 168.1 protege el Título preliminar, la Sección 1.ª del Capítulo segundo y el Título II, y no el Título X: reformar el propio art. 168 para sacar de la lista una de esas partes va, según el texto, por el art. 167, y el art. 168 no dice nada de sí mismo. La Constitución no cierra esa «doble reforma»: el modelo no tiene texto reformado, porque `TituloX.procedimiento` se evalúa siempre sobre la Constitución vigente, de modo que el hueco se muestra pasando como parámetro la protección que quedaría tras la primera reforma.
- **Caso:** reformado el art. 168 para desproteger el Título II, la reforma de la Corona (art. 57) se aprueba por tres quintos y sin referéndum obligatorio, y en dos pasos se elude la protección que el art. 168.1 quería para el Título II.
- **Fuente:** Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la lectura literal lleva al art. 167 y parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu de la Constitución», sin que la Sinopsis cite ninguna STC ni dictamen del Consejo de Estado.

#### Simplificación · [CE 168.2] [CE 168] · `(módulo)`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:6`
- **Decisión:** El art. 168.2 no dice qué mayoría hace falta para que las Cámaras elegidas «ratifiquen la decisión»; la fija la ley de desarrollo: mayoría simple en el Congreso y absoluta en el Senado, de modo que la ratificación se recibe como dos votaciones y no como un dato booleano.
- **Caso:** el Congreso ratifica con 140 votos a favor, 100 en contra y 110 abstenciones: basta; el Senado, de 265 miembros, con 130 a favor no llega a la mayoría absoluta (133) y la decisión no queda ratificada.
- **Fuente:** RCD 147.4 (la decisión de las Cortes disueltas «será sometida a ratificación», sin mayoría propia, de modo que rige la del RCD 79.1: «la mayoría simple de los miembros presentes») y RS 159 («deberá ratificar, por mayoría absoluta de sus miembros, la reforma propuesta»); Sinopsis del art. 168: en el Congreso «bastará la mayoría simple» y en el Senado se exige la absoluta.


### Artículo 169

#### Interpretación · [CE 169] [CE 166] · `def PuedeIniciarseEn`

- **Dónde:** `LeyEspanola/CE/TituloX.lean:99`
- **Decisión:** el límite veda solo la iniciativa, no la tramitación de una reforma ya iniciada. Una proposición presentada antes de la declaración de la guerra o del estado sigue su curso, y el modelo no tiene ningún predicado posterior que la detenga; el límite es además total en cuanto a los sujetos y a los dos procedimientos, porque la iniciativa es común ([CE 166]).
- **Caso:** una proposición de reforma presentada el 1 de marzo y un estado de excepción declarado el día 10 sigue tramitándose hasta el final, mientras que la misma proposición presentada el día 12 no puede iniciarse (`¬ PuedeIniciarseEn { estado := some .excepcion }`).
- **Fuente:** Sinopsis del art. 169 (https://constitucion.congreso.es/detalle-articulo?numero=169): «el límite sólo cabe en la iniciativa, no en la tramitación», y la limitación es «total y absoluta» respecto de los dos procedimientos y de todos los titulares; la Ley Orgánica 4/1981 guarda silencio sobre este particular.


### Disposición DT4

#### Interpretación · [CE DT4.1] · `def IniciativaNavarra.Valida`

- **Dónde:** `LeyEspanola/CE/Disposiciones.lean:332`
- **Decisión:** «por mayoría de los miembros que lo componen» se lee como mayoría de los miembros de derecho del Órgano Foral, no de los presentes.
- **Caso:** Órgano Foral de 50 miembros, 30 presentes, 16 a favor y 14 en contra: mayoría de los presentes sí, de los miembros (26) no, de modo que la iniciativa no es válida.
- **Fuente:** CE DT4.1 («por mayoría de los miembros que lo componen») y, para el sentido de la fórmula, CE DT1 («mayoría absoluta de sus miembros») y la Sinopsis del art. 143 (https://constitucion.congreso.es/detalle-articulo?numero=143), que reproduce esa fórmula para los órganos preautonómicos. La Sinopsis de la DT4 no se pudo consultar: la página da un error de plantilla.


### Disposición DT9

#### Interpretación · [CE DT9] · `def RenovacionTC.ReglaAPartirDeEntonces`

- **Dónde:** `LeyEspanola/CE/Disposiciones.lean:803`
- **Decisión:** un segundo sorteo que repite el grupo del primero no es el que la disposición ordena, de modo que no abre el paso al art. 159.3 y la renovación sigue rigiéndose por el sorteo de la DT9.
- **Caso:** primer sorteo a los tres años sobre el grupo del Gobierno y del Consejo y segundo sorteo a los seis años que vuelve a recaer sobre ese mismo grupo: no es conforme, y la renovación sigue por el sorteo; hecho sobre el del Congreso o el del Senado, se pasa al art. 159.3.
- **Fuente:** texto de la DT9: «Del mismo modo se procederá transcurridos otros tres años entre los dos grupos no afectados por el sorteo anterior. A partir de entonces se estará a lo establecido en el número 3 del artículo 159».

