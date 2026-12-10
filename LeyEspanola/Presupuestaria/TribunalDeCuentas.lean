import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Quorum
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Presupuestaria.Tipos

/-!
# LO 2/1982, del Tribunal de Cuentas

Formaliza los preceptos con regla comprobable de la **Ley Orgánica 2/1982, de 12 de mayo, del
Tribunal de Cuentas** (LOTCu), sobre el texto consolidado de `fuentes/es/BOE-A-1982-11584.md`
(BOE-A-1982-11584, última actualización 22/08/2024), junto con los tres preceptos de la
**Ley 7/1988, de 5 de abril, de Funcionamiento del Tribunal de Cuentas** (LFTCu) sobre
`fuentes/es/BOE-A-1988-8678.md` que completan esas reglas: el art. 22.2 (mandato de los
Consejeros), el art. 49.1 (grado de culpa) y la disposición adicional tercera (plazos de
prescripción).

Se formaliza:
* las dos funciones propias del Tribunal —fiscalización externa, permanente y consuntiva
  ([LOTCu 2.a]) y enjuiciamiento de la responsabilidad contable ([LOTCu 2.b])—, los ocho órganos del
  art. 19 ([LOTCu 19]) y la separación entre los que ejercen una y otra: el Pleno y la Sección de
  Fiscalización fiscalizan ([LOTCu 21.3.a], [LOTCu 23.1]) y la Sección de Enjuiciamiento y los
  Consejeros enjuician ([LOTCu 24.1], [LOTCu 25]);
* el ámbito del sector público fiscalizable ([LOTCu 4.1]), las ayudas percibidas por personas
  físicas o jurídicas ([LOTCu 4.2]) y los partidos políticos y fundaciones vinculadas ([LOTCu 4.3]),
  con el distinto alcance de unos y otros;
* la jurisdicción contable: el círculo de quienes responden ante ella ([LOTCu 15.1]), su objeto
  ([LOTCu 15.2]), las materias que le están excluidas ([LOTCu 16.a], [LOTCu 16.b], [LOTCu 16.c],
  [LOTCu 16.d]), su carácter necesario, improrrogable, exclusivo y pleno ([LOTCu 17.1]) y la
  competencia para apreciar de oficio la falta de competencia ([LOTCu 46.2]);
* las cuestiones prejudiciales e incidentales: cuáles se deciden ([LOTCu 17.2]) y que la decisión no
  produce efectos fuera del ámbito contable ([LOTCu 17.3]);
* la compatibilidad de la jurisdicción contable con la potestad disciplinaria y la jurisdicción
  penal ([LOTCu 18.1]) y la fijación de la responsabilidad civil cuando los hechos son delito
  ([LOTCu 18.2]);
* los conflictos de competencia, que resuelve el Tribunal Constitucional ([LOTCu 8.1]), y que los
  requerimientos de inhibición no suspenden el procedimiento ([LOTCu 8.2]);
* la composición: doce Consejeros de Cuentas, seis por el Congreso y seis por el Senado, por mayoría
  de tres quintos de cada Cámara y por nueve años ([LOTCu 30.1]), con presencia equilibrada de
  mujeres y hombres en cada Cámara ([LOTCu 30.2]) y con mandato de nueve años ([LFTCu 22.2]); el
  Pleno de doce Consejeros —uno de ellos Presidente— y el Fiscal ([LOTCu 21.1]), su quórum de dos
  tercios y sus acuerdos por mayoría de asistentes ([LOTCu 21.2]); la Comisión de Gobierno
  ([LOTCu 22.1]); las Salas de la Sección de Enjuiciamiento ([LOTCu 24.1]); el Presidente, nombrado
  por el Rey a propuesta del Pleno entre sus miembros por tres años ([LOTCu 29]); los requisitos de
  los designados —profesión, reconocida competencia y más de quince años de ejercicio— ([LOTCu 30.1]);
  los Presidentes de Sección ([LOTCu 31]); las incompatibilidades del parlamentario y del cuentadante
  ([LOTCu 33.2], [LOTCu 33.3], [LOTCu 33.4]) y las causas de cese ([LOTCu 36]);
* la responsabilidad contable: la obligación de indemnizar ([LOTCu 38.1]), sus clases
  ([LOTCu 38.2]), la solidaridad de la directa ([LOTCu 38.3]), los límites y la moderación de la
  subsidiaria ([LOTCu 38.4], [LOTCu 40.1], [LOTCu 40.2], [LOTCu 43.1], [LOTCu 43.2]), los presupuestos
  para exigirla —que la directa esté previamente declarada, no hecha efectiva y sea contable
  ([LFTCu 49.1])—, la transmisión a los causahabientes ([LOTCu 38.5]) y las exenciones ([LOTCu 39.1],
  [LOTCu 39.2], [LOTCu 39.3]);
* el grado de culpa que exige la jurisdicción contable: dolo, culpa o negligencia graves
  ([LFTCu 49.1]);
* los plazos de prescripción: cinco años desde los hechos ([LFTCu DA3.1]), tres desde la terminación
  del examen o procedimiento o desde la firmeza de la sentencia ([LFTCu DA3.2]), la interrupción y el
  nuevo cómputo ([LFTCu DA3.3]) y la remisión al plazo civil cuando los hechos son delito
  ([LFTCu DA3.4]);
* la acción pública y la prohibición de exigir fianza o caución ([LOTCu 47.3]) y el recurso de
  casación y revisión ante el Tribunal Supremo ([LOTCu 49]).

Siglas: `[LOTCu …]` cita la LO 2/1982 y `[LFTCu …]` la Ley 7/1988. De la Ley 7/1988 solo se
formalizan el art. 22.2 (mandato de nueve años de los Consejeros), el art. 49.1 (grado de culpa que
exige la jurisdicción contable y presupuestos de la responsabilidad subsidiaria) y la disposición
adicional tercera (prescripción); sus otros noventa y dos artículos quedan fuera del alcance de este
módulo.

Simplificaciones:
* El número de miembros de cada Cámara no lo fija la LO 2/1982: se recibe en `Votacion.miembros` y la
  mayoría de tres quintos se cuenta sobre ese dato. Los 350 diputados y 265 senadores de los casos
  concretos son los que resultan de la legislación electoral y se aportan como datos.
  Caso: sobre 350 miembros los tres quintos son 210 votos a favor; sobre 265 son 159; los mismos
  209 votos que bastarían en un órgano de 348 no bastan en el Congreso.
  Fuente: LO 2/1982, art. 30.1 («mayoría de tres quintos de cada una de las Cámaras»); CE 68.1 y
  69.2-69.5 fijan la composición de las Cámaras y se formalizan en `LeyEspanola/CE/TituloIII/`.
* Los plazos de la DA3 de la Ley 7/1988 se cuentan en años completos (`aniosDesdeElUltimoHito`) y no
  en días: el texto da años y no baja al cómputo de fecha a fecha.
  Caso: un hecho del 31 de diciembre y otro del 1 de enero del año siguiente quedan a un día de
  distancia y el modelo los cuenta igual, porque solo mira el año transcurrido.
  Fuente: Ley 7/1988, DA3.1 («cinco años contados desde la fecha en que se hubieren cometido los
  hechos») y DA3.2 («tres años contados desde la fecha de terminación»); Ley 39/2015, art. 30.4
  (cómputo de fecha a fecha), que no hace falta porque el modelo no mide días.

Interpretaciones:
* El art. 4.2 somete a fiscalización «las subvenciones, créditos, avales u otras ayudas» percibidas
  por personas físicas o jurídicas, mientras que el 4.3 somete «la actividad económico-financiera»
  de los partidos y de las fundaciones vinculadas. El modelo lo separa en `ObjetoFiscalizable`: al
  particular se le fiscaliza la ayuda y su aplicación; al partido y a la fundación vinculada a él, toda
  la actividad.
  Caso: una sociedad privada que percibe una subvención de 50.000 euros para un proyecto y factura
  tres millones se fiscaliza en lo subvencionado, no en sus cuentas anuales; un partido político
  rinde al Tribunal toda su contabilidad, y una fundación vinculada a él también, aunque no haya
  percibido subvención alguna.
  Fuente: LO 2/1982, art. 4.2 y 4.3, en la redacción del art. 3 de la LO 3/2015 (BOE-A-2015-3441);
  CE 136.2.
* El art. 38.1 obliga a indemnizar a «el que por acción u omisión contraria a la Ley originare el
  menoscabo», sin exigir que maneje caudales públicos, mientras que el art. 15.1 limita el
  enjuiciamiento contable a quienes «recauden, intervengan, administren, custodien, manejen o
  utilicen bienes, caudales o efectos públicos». El modelo separa `ObligadoAIndemnizar` (38.1) de
  `ResponsableDirecto` (15.1 con 49.1 LFTCu).
  Caso: el contratista que, sin manejar caudales públicos, causa el menoscabo con una obra
  defectuosa queda obligado a indemnizar (38.1) pero no responde ante la jurisdicción contable
  (15.1), que sí alcanza al interventor que autorizó el pago.
  Fuente: LO 2/1982, arts. 15.1 y 38.1; Ley 7/1988, art. 49.1 («se deduzcan contra los mismos»).
* Fricción: el art. 16.c excluye del enjuiciamiento contable «los hechos constitutivos de delito o
  falta» y el art. 18.2 manda que, cuando los hechos sean delito, «la responsabilidad civil será
  determinada por la jurisdicción contable». Se leen juntos: no se enjuicia el delito —eso es del
  orden penal— pero sí se fija el importe del daño.
  Caso: un alcalde condenado por malversación no es juzgado dos veces por el delito, pero el
  Tribunal de Cuentas concreta la cantidad que debe reintegrar.
  Fuente: LO 2/1982, arts. 16.c y 18.2; Ley 7/1988, art. 49.3 (el juez penal «se abstendrá de conocer
  de la responsabilidad contable nacida de ellos, dando traslado al Tribunal de Cuentas ... al efecto
  de que por éste se concrete el importe de los daños y perjuicios causados»).
* El art. 17.2 admite conocer «cuestiones prejudiciales e incidentales, salvo las de carácter penal»:
  la exclusión de las penales es absoluta, aunque la cuestión sea elemento previo necesario de la
  declaración de responsabilidad contable.
  Caso: si para declarar la responsabilidad hay que decidir antes si el contrato era nulo, se
  decide; si lo que hay que decidir es si hubo falsedad documental, no se decide y se espera al orden
  penal.
  Fuente: LO 2/1982, arts. 17.2 y 17.3; Ley 7/1988, art. 49.2 («sin perjuicio de la competencia por
  razón de prejudicialidad a que se refiere el artículo 17.2 de la misma»).
* El art. 38.4 permite «moderar en forma prudencial y equitativa» la cuantía de la subsidiaria sin
  fijar tope ni porcentaje: el modelo recibe la moderación como función (`cuantiaSubsidiaria`) con la
  única condición de que no supere los perjuicios imputables.
  Caso: con 1.000 euros de perjuicios imputables, moderar a la mitad deja 500; la misma moderación
  sobre 2.000 deja 1.000, y una «moderación» que doblara la cifra no cabe en el art. 38.4.
  Fuente: LO 2/1982, art. 38.4; art. 40.2 (la atenuación se hace «conforme a lo dispuesto en el
  artículo treinta y ocho»).
* El art. 43.2 solo permite exigir la subsidiaria «cuando no hayan podido hacerse efectivas las
  directas», y el art. 49.1 de la Ley 7/1988 añade dos presupuestos: que la directa esté «previamente
  declarada» y que «sea contable». `Subsidiaria.Exigible` exige los tres, de modo que no basta con que
  la directa no figure cobrada.
  Caso: un tesorero municipal condenado por la jurisdicción contable a reintegrar 1.000 euros que no
  paga abre la vía contra el interventor que demoró el reparo; si esos 1.000 euros los impuso un
  juzgado de lo civil —responsabilidad directa no contable—, o si todavía no hay declaración alguna,
  el Tribunal de Cuentas no conoce de la subsidiaria.
  Fuente: LO 2/1982, art. 43.2; Ley 7/1988, art. 49.1 («Sólo conocerá de las responsabilidades
  subsidiarias, cuando la responsabilidad directa, previamente declarada y no hecha efectiva, sea
  contable»).

Duda:
* El art. 29 fija en tres años el período del Presidente y el art. 30.1 en nueve el de los
  Consejeros. El texto no dice si el nombramiento como Presidente consume el mandato de Consejero; el
  modelo los mantiene independientes (`Presidente.anios` y `Designacion.anios` no se comunican).
  Caso: un Consejero designado en 2025 preside de 2026 a 2029 y, al cesar como Presidente, sigue
  siendo Consejero hasta 2034 salvo cese del art. 36.
  Fuente: LO 2/1982, arts. 29 y 30.1; Ley 7/1988, art. 21.4 (agotado el período de tres años, los
  Consejeros eligen «por otro periodo igual o por el que, en su caso, faltase para completar el
  periodo de tres años o para la total renovación del Tribunal») y art. 22.2 (la vacante de Consejero
  se cubre «por el tiempo que reste del mandato del inicialmente designado»).

No formalizado:
- [LOTCu 1] no formalizado: su posición institucional (supremo órgano fiscalizador, único en su orden,
  dependiente de las Cortes Generales) se formaliza en CE 136.1 (`LeyEspanola/CE/TituloVII.lean`) y
  la extensión territorial no cambia ningún resultado de este módulo.
- [LOTCu 3] no formalizado: la elaboración y publicación de sus propios Reglamentos es una regla de
  producción normativa interna, desarrollada por la Ley 7/1988 y sin efecto en la fiscalización ni en
  el enjuiciamiento que aquí se modelan.
- [LOTCu 5] no formalizado: proclama la independencia y el sometimiento al ordenamiento jurídico sin
  fijar una regla comprobable.
- [LOTCu 6] no formalizado: es una regla del ciclo presupuestario del propio Tribunal (sección
  independiente y aprobación por las Cortes), sin intervención en las reglas de este módulo.
- [LOTCu 7] no formalizado: el deber de colaboración, las multas coercitivas y el expediente de
  reintegro por justificantes no cumplidos se desarrollan en la Ley 7/1988 y su cuantía no la fija la
  LO.
- [LOTCu 9] no formalizado: enumera los principios a que se somete la actividad económico-financiera
  (legalidad, eficiencia, economía, transparencia, sostenibilidad ambiental e igualdad de género) sin
  regla comprobable.
- [LOTCu 10] no formalizado: el plazo de seis meses para examinar la Cuenta General pertenece a un
  procedimiento fiscalizador concreto cuyo cómputo arranca de la rendición de la cuenta, que este
  módulo no modela.
- [LOTCu 11] no formalizado: las tres letras del art. 11 enumeran ámbitos de fiscalización sin
  criterio de decisión; el modelo fiscaliza por la clase de entidad ([LOTCu 4]) y no por el objeto.
- [LOTCu 12] no formalizado: la forma y el destino de los informes, memorias, mociones y notas —y la
  publicación en el «Boletín Oficial del Estado»— no alteran la decisión de fiscalizar.
- [LOTCu 13] no formalizado: el contenido del informe anual y su remisión a las Asambleas de las
  Comunidades Autónomas se desarrollan en la Ley 7/1988 y no cambian ninguna regla aquí formalizada.
- [LOTCu 14] no formalizado: la propuesta de medidas de mejora es una recomendación sin consecuencia
  jurídica comprobable.
- [LOTCu 20] no formalizado: las atribuciones del Presidente son competencias de gobierno interior;
  el voto de calidad en caso de empate se ejerce sobre acuerdos que este módulo cuenta por mayoría de
  asistentes ([LOTCu 21.2]) y no añade un caso distinto.
- [LOTCu 21] no formalizado en parte: las letras b) a e) del apartado 3 (conflictos, recursos de
  alzada, aprobación de Reglamentos y demás funciones) son competencias gubernativas que la Ley
  7/1988 desarrolla; el apartado 1, el 2 y la letra a) se formalizan.
- [LOTCu 22] no formalizado en parte: las cinco letras del apartado 2 reparten el trabajo y la
  potestad disciplinaria sobre el personal, que el modelo no trata; el apartado 1 se formaliza.
- [LOTCu 23] no formalizado en parte: la organización departamental y la designación de los Abogados
  Fiscales (apartados 2 a 4) son reglas de estructura interna; el apartado 1 se formaliza.
- [LOTCu 24] no formalizado en parte: el apartado 2 reparte las apelaciones entre las Salas, que este
  módulo no modela; el apartado 1 se formaliza.
- [LOTCu 26] no formalizado: la instrucción por Delegados Instructores y la delegación en los órganos
  autonómicos de fiscalización se desarrollan en la Ley 7/1988.
- [LOTCu 27] no formalizado: la composición de la Fiscalía y su dependencia funcional del Fiscal
  general del Estado no cambian ninguna regla de este módulo.
- [LOTCu 28] no formalizado: la Secretaría General presta apoyo a los órganos de gobierno; es una
  regla organizativa sin consecuencia en la fiscalización ni en el enjuiciamiento.
- [LOTCu 30] no formalizado en parte: el apartado 3 (independencia e inamovilidad) es una garantía de
  estado cuya vertiente comprobable —las causas de cese— se formaliza en [LOTCu 36].
- [LOTCu 32] no formalizado: el nombramiento del Fiscal por el Gobierno se remite al Estatuto
  Orgánico del Ministerio Fiscal, que este módulo no formaliza.
- [LOTCu 33] no formalizado en parte: el apartado 1 remite en bloque a las causas de incapacidad,
  incompatibilidad y prohibiciones de la Ley Orgánica del Poder Judicial, que aquí no se modela; los
  apartados 2, 3 y 4 se formalizan.
- [LOTCu 34] no formalizado: la declaración de excedencia especial es un efecto administrativo del
  nombramiento sin regla de decisión.
- [LOTCu 35] no formalizado: la responsabilidad civil, criminal y disciplinaria de los miembros se
  exige ante la Sala del Tribunal Supremo o conforme a la Ley 7/1988; es una regla de fuero que no
  cambia las reglas de responsabilidad contable de este módulo.
- [LOTCu 37] no formalizado: el régimen del personal al servicio del Tribunal y sus incompatibilidades
  se remiten a la legislación general de la función pública.
- [LOTCu 41] no formalizado: la comunicación al Tribunal de los expedientes administrativos de
  responsabilidad y el recurso ante él son reglas de coordinación con la vía administrativa que la
  Ley 7/1988 desarrolla.
- [LOTCu 42] no formalizado: los responsables directos por ejecutar, forzar, inducir, cooperar u
  ocultar, y el requerimiento conminatorio con sus tres medidas, se desarrollan en la Ley 7/1988 y
  exigen un catálogo de conductas que el texto de la LO no cierra.
- [LOTCu 44] no formalizado: remite los procedimientos a la Ley de Funcionamiento, sin regla propia.
- [LOTCu 45] no formalizado: la iniciativa de los procedimientos fiscalizadores (el propio Tribunal,
  las Cortes Generales y las Asambleas de las Comunidades Autónomas) se concreta en el plan de
  fiscalización que regula la Ley 7/1988, de modo que el modelo no la reduce a una lista cerrada.
- [LOTCu 46] no formalizado en parte: el apartado 1 (los órganos conocen de las incidencias y
  ejecutan sus resoluciones) es una regla de competencia procesal que no cambia ninguna decisión; el
  apartado 2 se formaliza.
- [LOTCu 47] no formalizado en parte: los apartados 1 y 2 (legitimación por interés directo o
  titularidad de derechos subjetivos, y pretensiones de las Administraciones sin declaración previa
  de lesividad) son presupuestos procesales; el apartado 3 se formaliza.
- [LOTCu 48] no formalizado: la defensa por los Abogados del Estado y por los Letrados de las
  Administraciones es una regla de postulación procesal.
- [LOTCu DF1] no formalizado: es una cláusula derogatoria sin regla comprobable.
- [LOTCu DF2] no formalizado: fija el derecho supletorio de los procedimientos fiscalizadores y
  jurisdiccionales; el modelo no modela el orden de prelación de fuentes procesales.
- [LOTCu DF3] no formalizado: manda al Gobierno presentar un proyecto de ley en seis meses; es un
  mandato al Gobierno cuyo cumplimiento no altera las reglas formalizadas.
- [LOTCu DT1] no formalizado: la Comisión Mixta Congreso-Senado se constituye «en los términos que
  regulen la materia los Reglamentos de las Cortes Generales», que este módulo no formaliza.
- [LOTCu DT2] no formalizado: regula el cese de los antiguos Presidente y Ministros del Tribunal y
  derechos pasivos de 1982; es derecho transitorio agotado.
- [LOTCu DT3] no formalizado: la continuidad de los funcionarios del Tribunal hasta la Ley de
  Funcionamiento es derecho transitorio agotado.
- [LOTCu DT4] no formalizado: la delegación en los órganos que asumieron el suprimido Servicio
  Nacional de Asesoramiento e Inspección de las Corporaciones Locales es derecho transitorio agotado.
- [LOTCu DT5] no formalizado: equipara los Entes Preautonómicos a las Comunidades Autónomas; es
  derecho transitorio agotado.
- [LOTCu DT6] no formalizado: el plazo de dos meses para que las Cortes nombren a los Consejeros es
  derecho transitorio de 1982, agotado.
-/

namespace LeyEspanola.Presupuestaria.TribunalDeCuentas

open LeyEspanola
open LeyEspanola.Presupuestaria (Centimos euros)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LOTCu 21.2] El precepto dice «mayoría de asistentes», no «mayoría de los presentes»: `true` =
  las abstenciones suman en el total de asistentes y hacen falta más de la mitad de ellos (lectura
  literal, adoptada); `false` = basta con más votos a favor que en contra, como en la mayoría simple
  de los Reglamentos de las Cámaras.
  Caso: con nueve asistentes, cuatro votos a favor, dos en contra y tres abstenciones, la lectura
  literal exige cinco votos y no hay acuerdo; la parlamentaria da el acuerdo por aprobado (4 > 2).
  Fuente: LO 2/1982, art. 21.2 («sus acuerdos serán adoptados por mayoría de asistentes») frente a
  RC art. 79.1 y RS art. 93.1 («la mayoría simple de los miembros presentes»), que modela
  `LeyEspanola/Nucleo/Quorum.lean` con la misma bifurcación. -/
  asistentesIncluyenAbstenciones : Bool := true

/-! ## Las funciones y los órganos (arts. 2 y 19) -/

/-- [LOTCu 19] Los ocho órganos del Tribunal de Cuentas. -/
inductive OrganoDelTribunal where
  /-- [LOTCu 19.a] -/
  | presidente
  /-- [LOTCu 19.b] -/
  | pleno
  /-- [LOTCu 19.c] -/
  | comisionDeGobierno
  /-- [LOTCu 19.d] -/
  | seccionDeFiscalizacion
  /-- [LOTCu 19.e] -/
  | seccionDeEnjuiciamiento
  /-- [LOTCu 19.f] -/
  | consejerosDeCuentas
  /-- [LOTCu 19.g] -/
  | fiscalia
  /-- [LOTCu 19.h] -/
  | secretariaGeneral
  deriving Repr, DecidableEq

/-- Los ocho órganos del art. 19. -/
def organos : List OrganoDelTribunal :=
  [.presidente, .pleno, .comisionDeGobierno, .seccionDeFiscalizacion, .seccionDeEnjuiciamiento,
    .consejerosDeCuentas, .fiscalia, .secretariaGeneral]

/-- [LOTCu 2.a] [LOTCu 21.3.a] [LOTCu 23.1] La función fiscalizadora la ejercen el Pleno y la Sección
de Fiscalización. -/
def EjerceLaFuncionFiscalizadora : OrganoDelTribunal → Prop
  | .pleno => True
  | .seccionDeFiscalizacion => True
  | _ => False

instance : DecidablePred EjerceLaFuncionFiscalizadora := fun o => by
  cases o <;> simp only [EjerceLaFuncionFiscalizadora] <;> infer_instance

/-- [LOTCu 2.b] [LOTCu 24.1] [LOTCu 25] La jurisdicción contable la ejercen la Sección de
Enjuiciamiento y, en primera o única instancia, los Consejeros de Cuentas. -/
def EjerceLaJurisdiccionContable : OrganoDelTribunal → Prop
  | .seccionDeEnjuiciamiento => True
  | .consejerosDeCuentas => True
  | _ => False

instance : DecidablePred EjerceLaJurisdiccionContable := fun o => by
  cases o <;> simp only [EjerceLaJurisdiccionContable] <;> infer_instance

/-- [LOTCu 2.a] El Pleno fiscaliza. -/
example : EjerceLaFuncionFiscalizadora .pleno := by decide
/-- [LOTCu 2.b] Los Consejeros de Cuentas enjuician en primera o única instancia. -/
example : EjerceLaJurisdiccionContable .consejerosDeCuentas := by decide
/-- [LOTCu 19] El Tribunal tiene ocho órganos, y ni uno más. -/
example : organos.length = 8 := by decide

/-- [LOTCu 2.a] [LOTCu 2.b] Ningún órgano ejerce a la vez la función fiscalizadora y la jurisdicción
contable: son funciones separadas por razón del órgano (arts. 21.3.a, 23.1, 24.1 y 25), aunque el
mismo Consejero pueda sentarse en el Pleno que fiscaliza y resolver después en un juicio de cuentas,
porque la LO no establece una incompatibilidad personal entre ambas. -/
theorem ningun_organo_ejerce_las_dos_funciones (o : OrganoDelTribunal) :
    ¬ (EjerceLaFuncionFiscalizadora o ∧ EjerceLaJurisdiccionContable o) := by
  cases o <;> decide

/-- [LOTCu 8.1] Los conflictos sobre las competencias o atribuciones del Tribunal los resuelve el
Tribunal Constitucional. -/
def ResuelveLosConflictosDelTribunal : Organo → Prop
  | .tribunalConstitucional => True
  | _ => False

instance : DecidablePred ResuelveLosConflictosDelTribunal := fun o => by
  cases o <;> simp only [ResuelveLosConflictosDelTribunal] <;> infer_instance

/-- [LOTCu 8.2] ¿Suspende el procedimiento el requerimiento de inhibición? El precepto dice que no. -/
structure Inhibicion where
  /-- ¿Se ha recibido un requerimiento de inhibición? -/
  recibido : Bool := false
  /-- ¿Se ha suspendido el procedimiento por ese requerimiento? -/
  suspendeElProcedimiento : Bool := true
  deriving Repr, DecidableEq

/-- [LOTCu 8.2] El requerimiento de inhibición no suspende el procedimiento. -/
def Inhibicion.Conforme (i : Inhibicion) : Prop := i.suspendeElProcedimiento = false

instance (i : Inhibicion) : Decidable i.Conforme := by
  unfold Inhibicion.Conforme; infer_instance

example : ResuelveLosConflictosDelTribunal .tribunalConstitucional := by decide
example : ¬ ResuelveLosConflictosDelTribunal .gobierno := by decide
example : (⟨true, false⟩ : Inhibicion).Conforme := by decide
/-- [LOTCu 8.2] Suspender el procedimiento por el requerimiento contradice el precepto. -/
example : ¬ (⟨true, true⟩ : Inhibicion).Conforme := by decide

/-- [LOTCu 8.1] Ni el Gobierno ni los tribunales ordinarios resuelven los conflictos de competencia
del Tribunal de Cuentas. -/
theorem los_conflictos_los_resuelve_el_constitucional :
    ResuelveLosConflictosDelTribunal .tribunalConstitucional ∧
      ¬ ResuelveLosConflictosDelTribunal .gobierno ∧
        ¬ ResuelveLosConflictosDelTribunal .tribunalSupremo := by
  decide

/-! ## El ámbito del sector público fiscalizable (art. 4) -/

/-- [LOTCu 4.1] Las seis clases de entidad que integran el sector público, más los dos sujetos a los
que el art. 4 extiende la fiscalización sin integrarlos. -/
inductive ClaseEntidad where
  /-- [LOTCu 4.1.a] -/
  | administracionDelEstado
  /-- [LOTCu 4.1.b] -/
  | comunidadAutonoma
  /-- [LOTCu 4.1.c] -/
  | corporacionLocal
  /-- [LOTCu 4.1.d] -/
  | entidadGestoraSeguridadSocial
  /-- [LOTCu 4.1.e] -/
  | organismoAutonomo
  /-- [LOTCu 4.1.f] -/
  | sociedadEstatal
  /-- [LOTCu 4.1.f] «y demás Empresas públicas». -/
  | empresaPublica
  /-- [LOTCu 4.3] Partido político inscrito en el Registro de Partidos Políticos del Ministerio del
  Interior. -/
  | partidoPolitico
  /-- Persona física o jurídica ajena al sector público y a los partidos. -/
  | entidadPrivada
  deriving Repr, DecidableEq

/-- [LOTCu 4.1] Las seis letras del apartado 1 integran el sector público; el partido político y el
particular no lo integran, aunque el art. 4 los someta a fiscalización. -/
def IntegraElSectorPublico : ClaseEntidad → Prop
  | .administracionDelEstado => True
  | .comunidadAutonoma => True
  | .corporacionLocal => True
  | .entidadGestoraSeguridadSocial => True
  | .organismoAutonomo => True
  | .sociedadEstatal => True
  | .empresaPublica => True
  | .partidoPolitico => False
  | .entidadPrivada => False

instance : DecidablePred IntegraElSectorPublico := fun c => by
  cases c <;> simp only [IntegraElSectorPublico] <;> infer_instance

/-- Una entidad a efectos del art. 4. -/
structure Entidad where
  clase : ClaseEntidad := .administracionDelEstado
  /-- [LOTCu 4.2] ¿Ha percibido subvenciones, créditos, avales u otras ayudas del sector público? -/
  percibeAyudaPublica : Bool := false
  /-- [LOTCu 4.3] ¿Está vinculada o es dependiente de un partido político en las circunstancias de la
  LO 8/2007, de financiación de los partidos políticos? -/
  vinculadaAPartido : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 4.1] [LOTCu 4.2] [LOTCu 4.3] Está sometida a fiscalización la entidad que integra el
sector público, la que percibe una ayuda pública, el partido político inscrito y la entidad vinculada
o dependiente de un partido. -/
def Entidad.Fiscalizable (e : Entidad) : Prop :=
  IntegraElSectorPublico e.clase ∨ e.percibeAyudaPublica = true ∨
    e.clase = .partidoPolitico ∨ e.vinculadaAPartido = true

instance (e : Entidad) : Decidable e.Fiscalizable := by
  unfold Entidad.Fiscalizable; infer_instance

/-- Objeto de la fiscalización. -/
inductive Objeto where
  /-- Se fiscaliza toda la actividad económico-financiera. -/
  | todaLaActividad
  /-- Se fiscaliza la ayuda percibida y su aplicación, no el resto de la actividad. -/
  | soloLasAyudasPublicas
  deriving Repr, DecidableEq

/-- [LOTCu 4.2] [LOTCu 4.3] De la entidad del sector público, del partido político y de la fundación
o entidad vinculada al partido se fiscaliza toda la actividad; del particular que solo percibe una
ayuda, solo la ayuda. -/
def Entidad.ObjetoFiscalizable (e : Entidad) : Objeto :=
  if IntegraElSectorPublico e.clase ∨ e.clase = .partidoPolitico ∨ e.vinculadaAPartido = true then
    .todaLaActividad
  else
    .soloLasAyudasPublicas

example : ({ clase := .administracionDelEstado } : Entidad).Fiscalizable := by decide
example : ({ clase := .sociedadEstatal } : Entidad).Fiscalizable := by decide
example : ¬ ({ clase := .entidadPrivada } : Entidad).Fiscalizable := by decide
/-- [LOTCu 4.2] El particular que percibe una subvención queda sometido a fiscalización. -/
example : ({ clase := .entidadPrivada, percibeAyudaPublica := true } : Entidad).Fiscalizable := by
  decide
/-- [LOTCu 4.3] El partido político inscrito queda sometido a fiscalización sin necesidad de ayuda. -/
example : ({ clase := .partidoPolitico } : Entidad).Fiscalizable := by decide
/-- [LOTCu 4.3] La fundación vinculada a un partido, también. -/
example : ({ clase := .entidadPrivada, vinculadaAPartido := true } : Entidad).Fiscalizable := by
  decide
/-- [LOTCu 4.3] De la fundación vinculada a un partido se fiscaliza toda la actividad, aunque no haya
percibido ninguna subvención: lo que fija el objeto es el vínculo, no la ayuda. -/
example : ({ clase := .entidadPrivada, vinculadaAPartido := true } : Entidad).ObjetoFiscalizable =
    .todaLaActividad := by decide

/-- [LOTCu 4.2] [LOTCu 4.3] Del particular solo se fiscalizan las ayudas; del partido, toda la
actividad. -/
theorem del_particular_solo_se_fiscalizan_las_ayudas :
    ({ clase := .entidadPrivada, percibeAyudaPublica := true } : Entidad).ObjetoFiscalizable =
        .soloLasAyudasPublicas ∧
      ({ clase := .partidoPolitico } : Entidad).ObjetoFiscalizable = .todaLaActividad ∧
        ({ clase := .administracionDelEstado } : Entidad).ObjetoFiscalizable =
          .todaLaActividad := by
  decide

/-- [LOTCu 4.3] El vínculo con un partido basta para que la fundación se fiscalice en toda su
actividad, aunque no reciba subvención alguna. -/
theorem la_fundacion_vinculada_se_fiscaliza_entera (e : Entidad) (h : e.vinculadaAPartido = true) :
    e.ObjetoFiscalizable = .todaLaActividad := by
  unfold Entidad.ObjetoFiscalizable
  simp [h]

/-- [LOTCu 4.1] El sector público se fiscaliza siempre, sin necesidad de ayuda ni de vínculo. -/
theorem el_sector_publico_se_fiscaliza (e : Entidad) (h : IntegraElSectorPublico e.clase) :
    e.Fiscalizable := Or.inl h

/-- [LOTCu 4.2] [LOTCu 4.3] Sin integrar el sector público, sin ayudas y sin vínculo con un partido
no hay nada que fiscalizar. -/
theorem un_particular_ajeno_no_se_fiscaliza (e : Entidad) (h1 : ¬ IntegraElSectorPublico e.clase)
    (h2 : e.percibeAyudaPublica = false) (h3 : e.clase ≠ .partidoPolitico)
    (h4 : e.vinculadaAPartido = false) : ¬ e.Fiscalizable := by
  unfold Entidad.Fiscalizable
  simp [h1, h2, h3, h4]

/-! ## La jurisdicción contable (arts. 15 a 18) -/

/-- [LOTCu 15.1] Los conceptos por los que se manejan caudales o efectos públicos: recaudar,
intervenir, administrar, custodiar, manejar o utilizar. -/
inductive Cargo where
  | recaudar
  | intervenir
  | administrar
  | custodiar
  | manejar
  | utilizar
  deriving Repr, DecidableEq

/-- [LOTCu 15.2] Objeto del enjuiciamiento: el alcance de caudales o efectos públicos y las
obligaciones accesorias constituidas en garantía de su gestión. -/
structure Alcance where
  /-- Importe del alcance (diferencia no justificada), en céntimos. -/
  importe : Centimos := 0
  /-- Importe de las obligaciones accesorias constituidas en garantía de la gestión. -/
  garantia : Centimos := 0
  deriving Repr, DecidableEq

/-- [LOTCu 15.2] Se enjuicia el alcance y también la garantía: no hay nada que enjuiciar solo si
faltan las dos. -/
def Alcance.Enjuiciable (a : Alcance) : Prop := 0 < a.importe ∨ 0 < a.garantia

instance (a : Alcance) : Decidable a.Enjuiciable := by
  unfold Alcance.Enjuiciable; infer_instance

/-- [LOTCu 16.a] [LOTCu 16.b] [LOTCu 16.c] [LOTCu 16.d] Las materias que pueden plantearse ante el
Tribunal. -/
inductive Materia where
  /-- [LOTCu 15.1] La responsabilidad contable por el manejo de caudales o efectos públicos. -/
  | contable
  /-- [LOTCu 18.1] La potestad disciplinaria. -/
  | disciplinaria
  /-- [LOTCu 16.c] Los hechos constitutivos de delito o falta. -/
  | penal
  /-- [LOTCu 16.b] Las cuestiones sometidas a la jurisdicción contencioso-administrativa. -/
  | contenciosoAdministrativa
  /-- [LOTCu 16.d] Las cuestiones de índole civil. -/
  | civil
  /-- [LOTCu 16.d] Las cuestiones de índole laboral. -/
  | laboral
  /-- [LOTCu 16.a] Los asuntos atribuidos al Tribunal Constitucional. -/
  | constitucional
  deriving Repr, DecidableEq

/-- [LOTCu 16.a] [LOTCu 16.b] [LOTCu 16.c] [LOTCu 16.d] De las siete materias, la jurisdicción
contable solo enjuicia la contable. -/
def CorrespondeALaJurisdiccionContable : Materia → Prop
  | .contable => True
  | _ => False

instance : DecidablePred CorrespondeALaJurisdiccionContable := fun m => by
  cases m <;> simp only [CorrespondeALaJurisdiccionContable] <;> infer_instance

/-- [LOTCu 18.1] La jurisdicción contable es compatible con la potestad disciplinaria y con la
jurisdicción penal respecto de unos mismos hechos. -/
def EsCompatibleConLaJurisdiccionContable : Materia → Prop
  | .disciplinaria => True
  | .penal => True
  | _ => False

instance : DecidablePred EsCompatibleConLaJurisdiccionContable := fun m => by
  cases m <;> simp only [EsCompatibleConLaJurisdiccionContable] <;> infer_instance

/-- Los hechos enjuiciados. -/
structure Hechos where
  /-- [LOTCu 16] Materia propia del enjuiciamiento. -/
  materia : Materia := .contable
  /-- [LOTCu 16.c] ¿Son constitutivos de delito o falta? -/
  constitutivosDeDelito : Bool := false
  /-- [LOTCu 18.1] ¿Se sigue causa penal por los mismos hechos? -/
  causaPenal : Bool := false
  /-- [LOTCu 18.1] ¿Se sigue expediente disciplinario por los mismos hechos? -/
  expedienteDisciplinario : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 15.1] [LOTCu 16.c] Los hechos son enjuiciables por la jurisdicción contable si la materia
es la contable y no son constitutivos de delito o falta. -/
def Hechos.EnjuiciablePorLaJurisdiccionContable (h : Hechos) : Prop :=
  CorrespondeALaJurisdiccionContable h.materia ∧ h.constitutivosDeDelito = false

instance (h : Hechos) : Decidable h.EnjuiciablePorLaJurisdiccionContable := by
  unfold Hechos.EnjuiciablePorLaJurisdiccionContable; infer_instance

/-- [LOTCu 18.2] Cuando los hechos son delito, la responsabilidad civil la determina la jurisdicción
contable en el ámbito de su competencia. -/
def Hechos.DeterminaLaResponsabilidadCivil (h : Hechos) : Prop :=
  h.constitutivosDeDelito = true

instance (h : Hechos) : Decidable h.DeterminaLaResponsabilidadCivil := by
  unfold Hechos.DeterminaLaResponsabilidadCivil; infer_instance

/-- [LOTCu 18.1] ¿Se sigue, por los mismos hechos, el procedimiento propio de la vía penal o de la
disciplinaria? Cada una tiene el suyo: la causa penal no se tiene por seguida porque haya expediente
disciplinario, ni al revés. -/
def Hechos.ProcedimientoEnCurso (h : Hechos) : Materia → Prop
  | .penal => h.causaPenal = true
  | .disciplinaria => h.expedienteDisciplinario = true
  | _ => False

instance (h : Hechos) : DecidablePred (Hechos.ProcedimientoEnCurso h) := fun m => by
  cases m <;> simp only [Hechos.ProcedimientoEnCurso] <;> infer_instance

/-- [LOTCu 18.1] Los mismos hechos admiten a la vez la actuación contable y la penal o la
disciplinaria, pero solo la que de verdad se esté siguiendo por esos hechos. -/
def Hechos.SeSigueTambien (h : Hechos) (m : Materia) : Prop :=
  EsCompatibleConLaJurisdiccionContable m ∧ h.ProcedimientoEnCurso m

instance (h : Hechos) (m : Materia) : Decidable (h.SeSigueTambien m) := by
  unfold Hechos.SeSigueTambien; infer_instance

/-- [LOTCu 18.1] Se puede exigir la responsabilidad contable y, a la vez, la penal por los mismos
hechos. -/
example : ({ constitutivosDeDelito := true, causaPenal := true } : Hechos).SeSigueTambien .penal := by
  decide
/-- [LOTCu 18.1] También a la vez que la disciplinaria. -/
example : ({ expedienteDisciplinario := true } : Hechos).SeSigueTambien .disciplinaria := by decide
/-- [LOTCu 18.1] El expediente disciplinario no pone en marcha la vía penal: con él solo no hay causa
penal que acumular ni cuestión prejudicial penal que esperar. -/
example : ¬ ({ expedienteDisciplinario := true } : Hechos).SeSigueTambien .penal := by decide
/-- [LOTCu 18.1] Ni la causa penal abre un expediente disciplinario por sí sola. -/
example : ¬ ({ causaPenal := true } : Hechos).SeSigueTambien .disciplinaria := by decide
/-- [LOTCu 16.b] [LOTCu 18.1] La jurisdicción contable no se acumula a la contencioso-administrativa. -/
example : ¬ ({ causaPenal := true } : Hechos).SeSigueTambien .contenciosoAdministrativa := by decide
/-- [LOTCu 16.a] Ni a la constitucional. -/
example : ¬ ({ expedienteDisciplinario := true } : Hechos).SeSigueTambien .constitucional := by
  decide

/-- [LOTCu 18.1] [LOTCu 17.2] Solo la causa penal en curso hace que los mismos hechos se sigan también
ante la jurisdicción penal y, con ella, que haya cuestión prejudicial penal que esperar: el expediente
disciplinario no la activa. -/
theorem el_expediente_disciplinario_no_activa_la_via_penal (h : Hechos)
    (hp : h.causaPenal = false) : ¬ h.SeSigueTambien .penal := by
  simp [Hechos.SeSigueTambien, Hechos.ProcedimientoEnCurso, hp]

/-- [LOTCu 18.1] Y al revés: la causa penal no abre por sí sola un expediente disciplinario, porque la
compatibilidad del precepto es entre procedimientos distintos y no convierte uno en otro. -/
theorem la_causa_penal_no_abre_expediente_disciplinario (h : Hechos)
    (hd : h.expedienteDisciplinario = false) : ¬ h.SeSigueTambien .disciplinaria := by
  simp [Hechos.SeSigueTambien, Hechos.ProcedimientoEnCurso, hd]

/-- [LOTCu 16.c] [LOTCu 18.2] Cuando los hechos son delito, la jurisdicción contable no los enjuicia
pero sí determina la responsabilidad civil: las dos reglas conviven. -/
theorem el_delito_no_se_enjuicia_pero_fija_la_responsabilidad_civil (h : Hechos)
    (hd : h.constitutivosDeDelito = true) :
    ¬ h.EnjuiciablePorLaJurisdiccionContable ∧ h.DeterminaLaResponsabilidadCivil := by
  refine ⟨?_, hd⟩
  unfold Hechos.EnjuiciablePorLaJurisdiccionContable
  simp [hd]

/-- [LOTCu 18.1] La compatibilidad alcanza exactamente a lo penal y a lo disciplinario. -/
theorem la_compatibilidad_del_art_18 :
    EsCompatibleConLaJurisdiccionContable .penal ∧
      EsCompatibleConLaJurisdiccionContable .disciplinaria ∧
        ¬ EsCompatibleConLaJurisdiccionContable .civil ∧
          ¬ EsCompatibleConLaJurisdiccionContable .constitucional := by
  decide

/-- [LOTCu 17.2] Cuestión prejudicial o incidental planteada ante la jurisdicción contable. -/
structure CuestionPrejudicial where
  /-- ¿Es elemento previo necesario para la declaración de responsabilidad contable? -/
  elementoPrevioNecesario : Bool := false
  /-- ¿Está relacionada directamente con esa responsabilidad? -/
  relacionadaDirectamente : Bool := false
  /-- ¿Es de carácter penal? -/
  penal : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 17.2] Se conocen y deciden las cuestiones prejudiciales e incidentales que sean elemento
previo necesario y estén directamente relacionadas, salvo las de carácter penal. -/
def CuestionPrejudicial.Admisible (c : CuestionPrejudicial) : Prop :=
  c.elementoPrevioNecesario = true ∧ c.relacionadaDirectamente = true ∧ c.penal = false

instance (c : CuestionPrejudicial) : Decidable c.Admisible := by
  unfold CuestionPrejudicial.Admisible; infer_instance

/-- [LOTCu 17.3] La decisión de la cuestión prejudicial no produce efectos fuera del ámbito de la
jurisdicción contable. -/
structure DecisionPrejudicial where
  /-- ¿La decisión produce efectos fuera del ámbito contable? -/
  efectosFueraDelAmbito : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 17.3] La decisión es conforme si no sale del ámbito contable. -/
def DecisionPrejudicial.Conforme (d : DecisionPrejudicial) : Prop :=
  d.efectosFueraDelAmbito = false

instance (d : DecisionPrejudicial) : Decidable d.Conforme := by
  unfold DecisionPrejudicial.Conforme; infer_instance

example : (⟨true, true, false⟩ : CuestionPrejudicial).Admisible := by decide
/-- [LOTCu 17.2] La cuestión prejudicial penal no se decide nunca, aunque sea imprescindible. -/
example : ¬ (⟨true, true, true⟩ : CuestionPrejudicial).Admisible := by decide
/-- [LOTCu 17.2] Ni la que no es elemento previo necesario. -/
example : ¬ (⟨false, true, false⟩ : CuestionPrejudicial).Admisible := by decide
example : (⟨false⟩ : DecisionPrejudicial).Conforme := by decide
/-- [LOTCu 17.3] Una decisión con efectos fuera del ámbito contable no es conforme. -/
example : ¬ (⟨true⟩ : DecisionPrejudicial).Conforme := by decide

/-- [LOTCu 17.2] Ninguna cuestión prejudicial de carácter penal es admisible. -/
theorem la_prejudicial_penal_no_se_decide (c : CuestionPrejudicial) (h : c.penal = true) :
    ¬ c.Admisible := by
  unfold CuestionPrejudicial.Admisible
  simp [h]

/-- [LOTCu 17.3] Una decisión que produce efectos fuera del ámbito contable no cumple el precepto. -/
theorem la_decision_prejudicial_no_sale_del_ambito (d : DecisionPrejudicial)
    (h : d.efectosFueraDelAmbito = true) : ¬ d.Conforme := by
  unfold DecisionPrejudicial.Conforme
  simp [h]

/-- [LOTCu 17.1] [LOTCu 46.2] Carácter de la competencia de la jurisdicción contable. -/
structure Competencia where
  /-- [LOTCu 17.1] ¿Es necesaria? -/
  necesaria : Bool := true
  /-- [LOTCu 17.1] ¿Es improrrogable? -/
  improrrogable : Bool := true
  /-- [LOTCu 17.1] ¿Es exclusiva? -/
  exclusiva : Bool := true
  /-- [LOTCu 17.1] ¿Es plena? -/
  plena : Bool := true
  /-- [LOTCu 46.2] ¿Puede apreciarse de oficio la falta de competencia? -/
  apreciableDeOficio : Bool := true
  deriving Repr, DecidableEq

/-- [LOTCu 17.1] [LOTCu 46.2] La competencia es necesaria, improrrogable, exclusiva y plena, y su
falta se aprecia de oficio. -/
def Competencia.Conforme (c : Competencia) : Prop :=
  c.necesaria = true ∧ c.improrrogable = true ∧ c.exclusiva = true ∧ c.plena = true ∧
    c.apreciableDeOficio = true

instance (c : Competencia) : Decidable c.Conforme := by
  unfold Competencia.Conforme; infer_instance

example : ({} : Competencia).Conforme := by decide
/-- [LOTCu 17.1] La competencia no es prorrogable: el acuerdo de las partes no la crea. -/
example : ¬ ({ improrrogable := false } : Competencia).Conforme := by decide
/-- [LOTCu 46.2] La falta de competencia se aprecia de oficio. -/
example : ¬ ({ apreciableDeOficio := false } : Competencia).Conforme := by decide

/-- [LOTCu 17.1] La competencia de la jurisdicción contable no es prorrogable por voluntad de las
partes. -/
theorem la_competencia_contable_no_es_prorrogable (c : Competencia)
    (h : c.improrrogable = false) : ¬ c.Conforme := by
  unfold Competencia.Conforme
  simp [h]

/-! ## La composición del Tribunal (arts. 21, 22, 24, 29, 30, 31, 33 y 36) -/

/-- [LOTCu 30.1] Los cuerpos y profesiones de los que han de salir los Consejeros de Cuentas. -/
inductive Profesion where
  | censorDelTribunal
  | censorJuradoDeCuentas
  | magistrado
  | fiscal
  | profesorDeUniversidad
  | funcionarioDeCuerpoSuperior
  | abogado
  | economista
  | profesorMercantil
  /-- Cualquier otra profesión, que el precepto no admite. -/
  | otra
  deriving Repr, DecidableEq

/-- [LOTCu 30.1] Un aspirante a Consejero de Cuentas. -/
structure Candidato where
  profesion : Profesion := .abogado
  /-- Años de ejercicio profesional acreditados. -/
  aniosDeEjercicioProfesional : Nat := 0
  /-- ¿Es de reconocida competencia? -/
  deReconocidaCompetencia : Bool := true
  deriving Repr, DecidableEq

/-- [LOTCu 30.1] Es apto el candidato de una de las profesiones del precepto, de reconocida
competencia y con más de quince años de ejercicio profesional. -/
def Candidato.Apto (c : Candidato) : Prop :=
  c.profesion ≠ .otra ∧ 15 < c.aniosDeEjercicioProfesional ∧ c.deReconocidaCompetencia = true

instance (c : Candidato) : Decidable c.Apto := by
  unfold Candidato.Apto; infer_instance

example : ({ profesion := .economista, aniosDeEjercicioProfesional := 16 } : Candidato).Apto := by
  decide
/-- [LOTCu 30.1] Quince años no son «más de quince»: el candidato no es apto. -/
example : ¬ ({ profesion := .economista, aniosDeEjercicioProfesional := 15 } : Candidato).Apto := by
  decide
/-- [LOTCu 30.1] Una profesión que no está en la lista no da acceso. -/
example : ¬ ({ profesion := .otra, aniosDeEjercicioProfesional := 30 } : Candidato).Apto := by
  decide

/-- [LOTCu 30.1] El umbral es «más de quince años»: con quince no basta y con dieciséis sí. -/
theorem los_quince_anios_no_bastan :
    ¬ ({ profesion := .magistrado, aniosDeEjercicioProfesional := 15 } : Candidato).Apto ∧
      ({ profesion := .magistrado, aniosDeEjercicioProfesional := 16 } : Candidato).Apto := by
  decide

/-- [LOTCu 30.1] Consejeros de Cuentas que designa cada Cámara. -/
def consejerosPorCamara : Nat := 6

/-- [LOTCu 21.1] Consejeros de Cuentas que integran el Pleno. -/
def consejerosDelPleno : Nat := 12

/-- [LOTCu 30.1] Años del mandato de los Consejeros de Cuentas. -/
def aniosMandatoConsejero : Nat := 9

/-- [LOTCu 29] Años del mandato del Presidente. -/
def aniosMandatoPresidente : Nat := 3

/-- [LOTCu 30.2] Porcentaje mínimo que cada sexo ha de suponer entre los designados por cada Cámara. -/
def porcentajeMinimoPorSexo : Nat := 40

/-- [LOTCu 30.1] Designación de los seis Consejeros que corresponden a una Cámara. -/
structure Designacion where
  camara : Camara := .congreso
  /-- [LOTCu 30.1] Votación de la Cámara. -/
  votacion : Votacion := { miembros := 350, aFavor := 0, enContra := 0 }
  /-- [LOTCu 30.1] Consejeros designados. -/
  designados : Nat := consejerosPorCamara
  /-- [LOTCu 30.1] Años del mandato. -/
  anios : Nat := aniosMandatoConsejero
  /-- [LOTCu 30.2] Mujeres entre los designados. -/
  mujeres : Nat := 3
  deriving Repr, DecidableEq

/-- [LOTCu 30.1] La designación es válida si la Cámara la aprueba por mayoría de tres quintos, con
seis Consejeros y por nueve años. -/
def Designacion.Valida (d : Designacion) : Prop :=
  Mayoria.tresQuintos.Alcanza d.votacion ∧ d.designados = consejerosPorCamara ∧
    d.anios = aniosMandatoConsejero

instance (d : Designacion) : Decidable d.Valida := by
  unfold Designacion.Valida; infer_instance

/-- [LOTCu 30.2] La designación es equilibrada si cada sexo supone al menos el cuarenta por ciento de
los designados por esa Cámara. -/
def Designacion.Equilibrada (d : Designacion) : Prop :=
  100 * d.mujeres ≥ porcentajeMinimoPorSexo * d.designados ∧
    100 * (d.designados - d.mujeres) ≥ porcentajeMinimoPorSexo * d.designados

instance (d : Designacion) : Decidable d.Equilibrada := by
  unfold Designacion.Equilibrada; infer_instance

/-- [LOTCu 30.1] [LOTCu 30.2] Una designación completa cumple el apartado 1 y el 2. -/
def Designacion.Completa (d : Designacion) : Prop := d.Valida ∧ d.Equilibrada

instance (d : Designacion) : Decidable d.Completa := by
  unfold Designacion.Completa; infer_instance

/-- [LOTCu 30.1] La designación conjunta de las dos Cámaras. -/
structure Renovacion where
  congreso : Designacion := { camara := .congreso }
  senado : Designacion :=
    { camara := .senado, votacion := { miembros := 265, aFavor := 0, enContra := 0 } }
  deriving Repr, DecidableEq

/-- [LOTCu 21.1] [LOTCu 30.1] [LOTCu 30.2] La renovación es conforme si cada Cámara designa a sus seis
Consejeros por tres quintos, por nueve años y con presencia equilibrada, y el Pleno reúne doce. -/
def Renovacion.Conforme (r : Renovacion) : Prop :=
  r.congreso.camara = .congreso ∧ r.senado.camara = .senado ∧ r.congreso.Completa ∧
    r.senado.Completa ∧ r.congreso.designados + r.senado.designados = consejerosDelPleno

instance (r : Renovacion) : Decidable r.Conforme := by
  unfold Renovacion.Conforme; infer_instance

/-- Doce Consejeros: seis del Congreso con 210 votos de 350 y seis del Senado con 159 de 265, tres
mujeres por Cámara. -/
def renovacionEjemplo : Renovacion where
  congreso := { camara := .congreso, votacion := { miembros := 350, aFavor := 210, enContra := 140 } }
  senado := { camara := .senado, votacion := { miembros := 265, aFavor := 159, enContra := 106 } }

example : renovacionEjemplo.Conforme := by decide
/-- [LOTCu 30.1] Con 158 votos en el Senado no se alcanzan los tres quintos: 5 × 158 = 790 < 795. -/
example : ¬ ({ renovacionEjemplo with
                senado := { renovacionEjemplo.senado with
                              votacion := { miembros := 265, aFavor := 158, enContra := 107 } } } :
              Renovacion).Conforme := by decide
/-- [LOTCu 30.1] Cinco Consejeros por el Senado no son los seis que fija el precepto. -/
example : ¬ ({ renovacionEjemplo with
                senado := { renovacionEjemplo.senado with designados := 5 } } :
              Renovacion).Conforme := by decide
/-- [LOTCu 30.1] Un mandato de ocho años no es el de nueve que fija el precepto. -/
example : ¬ ({ renovacionEjemplo with
                congreso := { renovacionEjemplo.congreso with anios := 8 } } :
              Renovacion).Conforme := by decide
/-- [LOTCu 30.2] Cuatro mujeres de seis dejan al otro sexo en dos de seis (33,3 %) y rompen el
cuarenta por ciento. -/
example : ¬ ({ renovacionEjemplo with
                senado := { renovacionEjemplo.senado with mujeres := 4 } } :
              Renovacion).Conforme := by decide

/-- [LOTCu 21.1] Con seis Consejeros por Cámara el Pleno reúne doce. -/
theorem las_dos_camaras_designan_doce :
    consejerosPorCamara + consejerosPorCamara = consejerosDelPleno := by decide

/-- [LOTCu 30.1] Tres quintos del Congreso son 210 votos y tres quintos del Senado son 159: el mismo
porcentaje exige números distintos en cada Cámara. -/
theorem los_tres_quintos_dependen_de_la_camara :
    Mayoria.tresQuintos.Alcanza { miembros := 350, aFavor := 210, enContra := 140 } ∧
      ¬ Mayoria.tresQuintos.Alcanza { miembros := 350, aFavor := 209, enContra := 141 } ∧
        Mayoria.tresQuintos.Alcanza { miembros := 265, aFavor := 159, enContra := 106 } ∧
          ¬ Mayoria.tresQuintos.Alcanza { miembros := 265, aFavor := 158, enContra := 107 } := by
  decide

/-- [LOTCu 30.1] Una designación de seis Consejeros que cumple el equilibrio del art. 30.2 tiene
exactamente tres mujeres y tres hombres: con seis escaños no hay otro reparto que respete el cuarenta
por ciento de cada sexo. -/
theorem seis_consejeros_se_reparten_tres_y_tres (d : Designacion)
    (hd : d.designados = consejerosPorCamara) (h : d.Equilibrada) : d.mujeres = 3 := by
  unfold Designacion.Equilibrada at h
  have h6 : consejerosPorCamara = 6 := rfl
  rw [h6] at hd
  rw [hd] at h
  have h40 : porcentajeMinimoPorSexo = 40 := rfl
  rw [h40] at h
  omega

/-- [LOTCu 21.1] El Pleno: doce Consejeros, uno de ellos Presidente, y el Fiscal. -/
structure Pleno where
  /-- [LOTCu 21.1] Consejeros de Cuentas que lo integran. -/
  consejeros : Nat := consejerosDelPleno
  /-- [LOTCu 21.1] ¿Es uno de los Consejeros el Presidente? -/
  presidenteEsConsejero : Bool := true
  /-- [LOTCu 21.1] ¿Asiste el Fiscal? -/
  conFiscal : Bool := true
  /-- [LOTCu 21.2] Miembros asistentes. -/
  asistentes : Nat := 0
  aFavor : Nat := 0
  enContra : Nat := 0
  abstenciones : Nat := 0
  deriving Repr, DecidableEq

/-- [LOTCu 21.1] Componentes del Pleno: los doce Consejeros y el Fiscal. -/
def Pleno.componentes (p : Pleno) : Nat := p.consejeros + (if p.conFiscal then 1 else 0)

/-- [LOTCu 21.1] El Pleno está bien integrado con doce Consejeros, uno de ellos Presidente, y el
Fiscal. -/
def Pleno.BienIntegrado (p : Pleno) : Prop :=
  p.consejeros = consejerosDelPleno ∧ p.presidenteEsConsejero = true ∧ p.conFiscal = true

instance (p : Pleno) : Decidable p.BienIntegrado := by
  unfold Pleno.BienIntegrado; infer_instance

/-- [LOTCu 21.2] El Pleno queda válidamente constituido con los dos tercios de sus componentes. -/
def Pleno.ConQuorum (p : Pleno) : Prop :=
  p.aFavor + p.enContra + p.abstenciones ≤ p.asistentes ∧ p.asistentes ≤ p.componentes ∧
    3 * p.asistentes ≥ 2 * p.componentes

instance (p : Pleno) : Decidable p.ConQuorum := by
  unfold Pleno.ConQuorum; infer_instance

/-- [LOTCu 21.2] La votación del Pleno, sobre sus componentes. -/
def Pleno.votacion (p : Pleno) : Votacion :=
  { miembros := p.componentes, aFavor := p.aFavor, enContra := p.enContra,
    abstenciones := p.abstenciones }

/-- [LOTCu 21.2] Hay acuerdo si el Pleno está bien integrado, hay quórum y los asistentes lo aprueban
por la mayoría del criterio adoptado. -/
def Pleno.Acuerdo (p : Pleno) (c : Criterios := {}) : Prop :=
  p.BienIntegrado ∧ p.ConQuorum ∧
    Mayoria.deLosPresentes p.votacion c.asistentesIncluyenAbstenciones

instance (p : Pleno) (c : Criterios) : Decidable (p.Acuerdo c) := by
  unfold Pleno.Acuerdo; infer_instance

/-- Un Pleno con los doce Consejeros y el Fiscal del que asisten `asistentes` miembros. -/
def pleno (asistentes aFavor enContra abstenciones : Nat) : Pleno where
  asistentes := asistentes
  aFavor := aFavor
  enContra := enContra
  abstenciones := abstenciones

/-- [LOTCu 21.2] Nueve asistentes de trece componentes son los dos tercios (27 ≥ 26): con cinco votos
a favor y cuatro en contra hay acuerdo. -/
example : (pleno 9 5 4 0).Acuerdo := by decide
/-- [LOTCu 21.2] Con ocho asistentes no hay quórum: 24 < 26. -/
example : ¬ (pleno 8 5 3 0).Acuerdo := by decide
/-- [LOTCu 21.1] Sin el Fiscal, el Pleno no está bien integrado aunque tenga doce Consejeros. -/
example : ¬ ({ pleno 9 5 4 0 with conFiscal := false } : Pleno).Acuerdo := by decide
/-- [LOTCu 21.2] Con el criterio literal, las tres abstenciones impiden el acuerdo (8 ≤ 9); con el
parlamentario, lo permiten (4 > 2). -/
example : ¬ (pleno 9 4 2 3).Acuerdo { asistentesIncluyenAbstenciones := true } := by decide
example : (pleno 9 4 2 3).Acuerdo { asistentesIncluyenAbstenciones := false } := by decide

/-- [LOTCu 21.2] Los dos tercios de los trece componentes son nueve: con ocho no hay Pleno. -/
theorem el_pleno_necesita_nueve_asistentes :
    (pleno 9 5 4 0).ConQuorum ∧ ¬ (pleno 8 5 4 0).ConQuorum := by
  decide

/-- [LOTCu 21.2] Sin quórum no hay acuerdo, por muchos votos que se emitan. -/
theorem sin_quorum_no_hay_acuerdo (p : Pleno) (c : Criterios) (h : ¬ p.ConQuorum) :
    ¬ p.Acuerdo c := by
  intro ha
  exact h ha.2.1

/-- [LOTCu 22.1] La Comisión de Gobierno la forman el Presidente y los Consejeros Presidentes de
Sección. -/
structure ComisionDeGobierno where
  /-- ¿La integra el Presidente del Tribunal? -/
  conElPresidente : Bool := true
  /-- Consejeros que la integran sin presidir una Sección. -/
  consejerosSinSeccion : Nat := 0
  deriving Repr, DecidableEq

/-- [LOTCu 22.1] La Comisión está bien constituida con el Presidente y sin Consejeros ajenos a las
Presidencias de Sección. -/
def ComisionDeGobierno.BienIntegrada (c : ComisionDeGobierno) : Prop :=
  c.conElPresidente = true ∧ c.consejerosSinSeccion = 0

instance (c : ComisionDeGobierno) : Decidable c.BienIntegrada := by
  unfold ComisionDeGobierno.BienIntegrada; infer_instance

example : ({} : ComisionDeGobierno).BienIntegrada := by decide
/-- [LOTCu 22.1] Un Consejero que no preside Sección no pertenece a la Comisión de Gobierno. -/
example : ¬ ({ consejerosSinSeccion := 1 } : ComisionDeGobierno).BienIntegrada := by decide

/-- [LOTCu 24.1] Las Salas de la Sección de Enjuiciamiento: un Presidente y dos Consejeros, asistidos
por uno o más Secretarios. -/
structure Sala where
  /-- Presidentes. -/
  presidente : Nat := 1
  /-- Consejeros. -/
  consejeros : Nat := 2
  /-- Secretarios que la asisten. -/
  secretarios : Nat := 1
  deriving Repr, DecidableEq

/-- [LOTCu 24.1] La Sala está bien integrada con un Presidente, dos Consejeros y algún Secretario. -/
def Sala.BienIntegrada (s : Sala) : Prop :=
  s.presidente = 1 ∧ s.consejeros = 2 ∧ 0 < s.secretarios

instance (s : Sala) : Decidable s.BienIntegrada := by
  unfold Sala.BienIntegrada; infer_instance

example : ({} : Sala).BienIntegrada := by decide
/-- [LOTCu 24.1] Una Sala sin Secretario no cumple el precepto. -/
example : ¬ ({ secretarios := 0 } : Sala).BienIntegrada := by decide
/-- [LOTCu 24.1] Ni una con dos Presidentes. -/
example : ¬ ({ presidente := 2, consejeros := 1 } : Sala).BienIntegrada := by decide

/-- [LOTCu 24.1] La Sala se compone de tres miembros juzgadores y al menos un Secretario. -/
theorem la_sala_tiene_tres_juzgadores (s : Sala) (h : s.BienIntegrada) :
    s.presidente + s.consejeros = 3 := by
  unfold Sala.BienIntegrada at h
  omega

/-- Quién propone al Presidente del Tribunal. -/
inductive QuienPropone where
  | plenoDelTribunal
  | gobierno
  | congreso
  | senado
  | comisionMixta
  deriving Repr, DecidableEq

/-- [LOTCu 29] El nombramiento del Presidente. -/
structure Presidente where
  /-- [LOTCu 29] ¿Lo nombra el Rey? -/
  nombradoPor : Organo := .rey
  /-- [LOTCu 29] ¿A propuesta del mismo Tribunal en Pleno? -/
  propuestoPor : QuienPropone := .plenoDelTribunal
  /-- [LOTCu 29] ¿Se nombra de entre sus miembros? -/
  deEntreSusMiembros : Bool := true
  /-- [LOTCu 29] Años del mandato. -/
  anios : Nat := aniosMandatoPresidente
  deriving Repr, DecidableEq

/-- [LOTCu 29] El nombramiento es conforme si lo hace el Rey, a propuesta del Pleno, entre los
miembros del Tribunal y por tres años. -/
def Presidente.Conforme (p : Presidente) : Prop :=
  p.nombradoPor = .rey ∧ p.propuestoPor = .plenoDelTribunal ∧ p.deEntreSusMiembros = true ∧
    p.anios = aniosMandatoPresidente

instance (p : Presidente) : Decidable p.Conforme := by
  unfold Presidente.Conforme; infer_instance

example : ({} : Presidente).Conforme := by decide
/-- [LOTCu 29] El Gobierno no nombra al Presidente. -/
example : ¬ ({ nombradoPor := .gobierno } : Presidente).Conforme := by decide
/-- [LOTCu 29] El Presidente se nombra entre los miembros del Tribunal. -/
example : ¬ ({ deEntreSusMiembros := false } : Presidente).Conforme := by decide
/-- [LOTCu 29] Su período es de tres años. -/
example : ¬ ({ anios := 9 } : Presidente).Conforme := by decide

/-- [LOTCu 29] El Presidente dura tres años y los Consejeros nueve: el mismo órgano, mandatos
distintos. -/
theorem el_presidente_dura_menos_que_los_consejeros :
    aniosMandatoPresidente < aniosMandatoConsejero := by decide

/-- [LOTCu 29] Solo el Rey nombra al Presidente, y solo a propuesta del Pleno del Tribunal. -/
theorem ni_el_gobierno_ni_las_camaras_nombran_al_presidente :
    ¬ ({ nombradoPor := .gobierno } : Presidente).Conforme ∧
      ¬ ({ propuestoPor := .gobierno } : Presidente).Conforme ∧
        ¬ ({ propuestoPor := .congreso } : Presidente).Conforme := by
  decide

/-- [LOTCu 31] El nombramiento de los Presidentes de las Secciones de Fiscalización y de
Enjuiciamiento. -/
structure PresidenteDeSeccion where
  /-- [LOTCu 31] ¿Los designa el Tribunal? -/
  losDesignaElTribunal : Bool := true
  /-- [LOTCu 31] ¿A propuesta del Pleno? -/
  aPropuestaDelPleno : Bool := true
  /-- [LOTCu 31] ¿Se eligen entre los Consejeros de Cuentas? -/
  entreLosConsejeros : Bool := true
  deriving Repr, DecidableEq

/-- [LOTCu 31] La designación es conforme si el Tribunal designa, a propuesta del Pleno, a Consejeros
de Cuentas. -/
def PresidenteDeSeccion.Conforme (p : PresidenteDeSeccion) : Prop :=
  p.losDesignaElTribunal = true ∧ p.aPropuestaDelPleno = true ∧ p.entreLosConsejeros = true

instance (p : PresidenteDeSeccion) : Decidable p.Conforme := by
  unfold PresidenteDeSeccion.Conforme; infer_instance

example : ({} : PresidenteDeSeccion).Conforme := by decide
/-- [LOTCu 31] Un Presidente de Sección que no sea Consejero de Cuentas no vale. -/
example : ¬ ({ entreLosConsejeros := false } : PresidenteDeSeccion).Conforme := by decide

/-- [LOTCu 33.2] [LOTCu 33.3] [LOTCu 33.4] Los requisitos del miembro del Tribunal. -/
structure MiembroDelTribunal where
  /-- [LOTCu 33.2] ¿Ostenta la condición de Senador o Diputado al ser nombrado? -/
  esParlamentario : Bool := false
  /-- [LOTCu 33.2] ¿Ha renunciado a su escaño antes de tomar posesión? -/
  renuncioAlEscanio : Bool := false
  /-- [LOTCu 33.3] ¿Está comprendido en alguno de los supuestos del precepto (gestión, inspección o
  intervención de ingresos y gastos, consejos de administración, administración de fondos públicos,
  perceptor de subvenciones o cuentadante)? -/
  incursoEnSupuestoDel333 : Bool := false
  /-- [LOTCu 33.3] Años transcurridos desde que dejó de estar comprendido en esos supuestos. -/
  aniosDesdeElSupuesto : Nat := 0
  deriving Repr, DecidableEq

/-- [LOTCu 33.2] El parlamentario nombrado puede tomar posesión si antes renuncia a su escaño. -/
def MiembroDelTribunal.PuedeTomarPosesion (m : MiembroDelTribunal) : Prop :=
  m.esParlamentario = false ∨ m.renuncioAlEscanio = true

instance (m : MiembroDelTribunal) : Decidable m.PuedeTomarPosesion := by
  unfold MiembroDelTribunal.PuedeTomarPosesion; infer_instance

/-- [LOTCu 33.3] [LOTCu 33.4] No puede ser designado quien estuvo comprendido en los supuestos del
apartado 3 en los dos años anteriores; el apartado 4 extiende la misma prohibición a las comisiones
del art. 7.4, que el modelo no separa de la designación. -/
def MiembroDelTribunal.PuedeSerDesignado (m : MiembroDelTribunal) : Prop :=
  m.incursoEnSupuestoDel333 = false ∨ m.aniosDesdeElSupuesto ≥ 2

instance (m : MiembroDelTribunal) : Decidable m.PuedeSerDesignado := by
  unfold MiembroDelTribunal.PuedeSerDesignado; infer_instance

example : ({} : MiembroDelTribunal).PuedeTomarPosesion := by decide
example : ({ esParlamentario := true, renuncioAlEscanio := true } :
    MiembroDelTribunal).PuedeTomarPosesion := by decide
/-- [LOTCu 33.2] El parlamentario que no renuncia no toma posesión. -/
example : ¬ ({ esParlamentario := true } : MiembroDelTribunal).PuedeTomarPosesion := by decide
/-- [LOTCu 33.3] El cuentadante de hace un año no puede ser designado. -/
example : ¬ ({ incursoEnSupuestoDel333 := true, aniosDesdeElSupuesto := 1 } :
    MiembroDelTribunal).PuedeSerDesignado := by decide
/-- [LOTCu 33.3] A los dos años, sí. -/
example : ({ incursoEnSupuestoDel333 := true, aniosDesdeElSupuesto := 2 } :
    MiembroDelTribunal).PuedeSerDesignado := by decide

/-- [LOTCu 33.2] Sin renuncia al escaño no hay toma de posesión. -/
theorem el_parlamentario_que_no_renuncia_no_toma_posesion (m : MiembroDelTribunal)
    (h : m.esParlamentario = true) (h2 : m.renuncioAlEscanio = false) : ¬ m.PuedeTomarPosesion := by
  unfold MiembroDelTribunal.PuedeTomarPosesion
  simp [h, h2]

/-- [LOTCu 33.3] El enfriamiento es de dos años: con uno solo no se puede ser designado. -/
theorem los_dos_anios_de_enfriamiento (m : MiembroDelTribunal)
    (h : m.incursoEnSupuestoDel333 = true) (h2 : m.aniosDesdeElSupuesto < 2) :
    ¬ m.PuedeSerDesignado := by
  unfold MiembroDelTribunal.PuedeSerDesignado
  simp [h]
  omega

/-- [LOTCu 36] Las cinco causas de cese del Presidente y de los Consejeros. -/
inductive CausaDeCese where
  | agotamientoDelMandato
  | renunciaAceptadaPorLasCortes
  | incapacidad
  | incompatibilidad
  | incumplimientoGraveDeLosDeberes
  deriving Repr, DecidableEq

/-- [LOTCu 36] Un cese del Presidente o de un Consejero. -/
structure Cese where
  causa : CausaDeCese := .agotamientoDelMandato
  /-- [LOTCu 36] ¿Concurre de verdad la causa invocada? La sola voluntad de quien acuerda el cese no
  es una de las cinco causas. -/
  concurreLaCausa : Bool := true
  /-- [LOTCu 36] En la renuncia, ¿la aceptan las Cortes Generales? -/
  aceptadaPorLasCortes : Bool := true
  deriving Repr, DecidableEq

/-- [LOTCu 36] El cese es procedente si concurre la causa y, tratándose de renuncia, la aceptan las
Cortes Generales. -/
def Cese.Procedente (c : Cese) : Prop :=
  c.concurreLaCausa = true ∧
    (c.causa = .renunciaAceptadaPorLasCortes → c.aceptadaPorLasCortes = true)

instance (c : Cese) : Decidable c.Procedente := by
  unfold Cese.Procedente; infer_instance

example : ({} : Cese).Procedente := by decide
example : ({ causa := .incapacidad } : Cese).Procedente := by decide
/-- [LOTCu 36] Un cese por la sola voluntad de quien lo acuerda no es procedente. -/
example : ¬ ({ causa := .incapacidad, concurreLaCausa := false } : Cese).Procedente := by decide
/-- [LOTCu 36] La renuncia no aceptada por las Cortes no produce cese. -/
example : ¬ ({ causa := .renunciaAceptadaPorLasCortes, aceptadaPorLasCortes := false } :
    Cese).Procedente := by decide

/-- [LOTCu 36] La renuncia no aceptada por las Cortes Generales no es causa de cese. -/
theorem la_renuncia_no_aceptada_no_cesa (c : Cese)
    (h : c.causa = .renunciaAceptadaPorLasCortes) (h2 : c.aceptadaPorLasCortes = false) :
    ¬ c.Procedente := by
  unfold Cese.Procedente
  simp [h, h2]

/-! ## La responsabilidad contable (arts. 38 a 40 y 43, y LFTCu 49.1) -/

/-- [LFTCu 49.1] Grados de culpa con que se puede causar el menoscabo. -/
inductive GradoDeCulpa where
  | ninguna
  | leve
  | grave
  | dolo
  deriving Repr, DecidableEq

/-- [LFTCu 49.1] La jurisdicción contable exige dolo, culpa o negligencia graves. -/
def EsGrave : GradoDeCulpa → Prop
  | .grave => True
  | .dolo => True
  | _ => False

instance : DecidablePred EsGrave := fun g => by
  cases g <;> simp only [EsGrave] <;> infer_instance

/-- La conducta de quien causa el menoscabo. -/
structure Conducta where
  /-- [LOTCu 15.1] En qué concepto maneja caudales o efectos públicos; `none` = ajeno al círculo del
  art. 15.1. -/
  cargo : Option Cargo := none
  /-- [LFTCu 49.1] Grado de culpa. -/
  grado : GradoDeCulpa := .ninguna
  /-- [LOTCu 38.1] ¿La acción u omisión es contraria a la Ley? -/
  contrariaALaLey : Bool := false
  /-- [LOTCu 38.1] Menoscabo causado en los caudales o efectos públicos, en céntimos. -/
  menoscabo : Centimos := 0
  /-- [LOTCu 39.1] ¿Actuó en virtud de obediencia debida? -/
  obedienciaDebida : Bool := false
  /-- [LOTCu 39.1] ¿Advirtió por escrito la imprudencia o ilegalidad de la orden, con las razones en
  que se funda? -/
  advirtioPorEscrito : Bool := false
  /-- [LOTCu 39.2] ¿El retraso en la rendición, justificación o examen de las cuentas o en la
  solvencia de los reparos se debe al incumplimiento de otros y lo hizo constar por escrito? -/
  incumplimientoAjenoHechoConstar : Bool := false
  /-- [LOTCu 39.3] ¿Los actos han sido amnistiados en los términos de la ley? -/
  amnistiado : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 39.1] Exención por obediencia debida: exige haber advertido por escrito la imprudencia o
ilegalidad de la orden. -/
def Conducta.ExentaPorObediencia (c : Conducta) : Prop :=
  c.obedienciaDebida = true ∧ c.advirtioPorEscrito = true

instance (c : Conducta) : Decidable c.ExentaPorObediencia := by
  unfold Conducta.ExentaPorObediencia; infer_instance

/-- [LOTCu 39.2] Exención por el retraso debido al incumplimiento de otros, hecho constar por
escrito. -/
def Conducta.ExentaPorIncumplimientoAjeno (c : Conducta) : Prop :=
  c.incumplimientoAjenoHechoConstar = true

instance (c : Conducta) : Decidable c.ExentaPorIncumplimientoAjeno := by
  unfold Conducta.ExentaPorIncumplimientoAjeno; infer_instance

/-- [LOTCu 39.3] Exención por amnistía de los actos. -/
def Conducta.ExentaPorAmnistia (c : Conducta) : Prop := c.amnistiado = true

instance (c : Conducta) : Decidable c.ExentaPorAmnistia := by
  unfold Conducta.ExentaPorAmnistia; infer_instance

/-- [LOTCu 39.1] [LOTCu 39.2] [LOTCu 39.3] Queda exento quien obedece advirtiendo por escrito la
ilegalidad, quien hace constar por escrito el incumplimiento ajeno y quien ha sido amnistiado. -/
def Conducta.Exenta (c : Conducta) : Prop :=
  c.ExentaPorObediencia ∨ c.ExentaPorIncumplimientoAjeno ∨ c.ExentaPorAmnistia

instance (c : Conducta) : Decidable c.Exenta := by
  unfold Conducta.Exenta; infer_instance

/-- [LOTCu 38.1] Quien por acción u omisión contraria a la Ley origina el menoscabo queda obligado a
la indemnización de los daños y perjuicios, salvo que esté exento. -/
def Conducta.ObligadoAIndemnizar (c : Conducta) : Prop :=
  c.contrariaALaLey = true ∧ 0 < c.menoscabo ∧ ¬ c.Exenta

instance (c : Conducta) : Decidable c.ObligadoAIndemnizar := by
  unfold Conducta.ObligadoAIndemnizar; infer_instance

/-- [LOTCu 15.1] [LOTCu 38.3] [LFTCu 49.1] Es responsable directo ante la jurisdicción contable quien
maneja caudales o efectos públicos, actúa con dolo o culpa grave y está obligado a indemnizar. -/
def Conducta.ResponsableDirecto (c : Conducta) : Prop :=
  c.cargo.isSome = true ∧ EsGrave c.grado ∧ c.ObligadoAIndemnizar

instance (c : Conducta) : Decidable c.ResponsableDirecto := by
  unfold Conducta.ResponsableDirecto; infer_instance

/-- Conducta dolosa de un interventor que autoriza un pago irregular de 1.000 euros. -/
def conductaDolosa : Conducta where
  cargo := some .intervenir
  grado := .dolo
  contrariaALaLey := true
  menoscabo := euros 1000

example : conductaDolosa.ResponsableDirecto := by decide
/-- [LFTCu 49.1] La culpa leve no basta para responder ante la jurisdicción contable. -/
example : ¬ ({ conductaDolosa with grado := .leve } : Conducta).ResponsableDirecto := by decide
/-- [LOTCu 15.1] Quien no maneja caudales públicos no responde ante la jurisdicción contable. -/
example : ¬ ({ conductaDolosa with cargo := none } : Conducta).ResponsableDirecto := by decide
/-- [LOTCu 38.1] Sin menoscabo no hay obligación de indemnizar. -/
example : ¬ ({ conductaDolosa with menoscabo := 0 } : Conducta).ObligadoAIndemnizar := by decide
/-- [LOTCu 39.1] Quien obedece y advierte por escrito la ilegalidad queda exento. -/
example : ({ conductaDolosa with obedienciaDebida := true, advirtioPorEscrito := true } :
    Conducta).Exenta := by decide

/-- [LOTCu 39.1] La obediencia debida solo exime por ese título si se advirtió por escrito la
ilegalidad: quien obedece en silencio no queda exento por obediencia. -/
theorem la_obediencia_sin_advertencia_no_exime (c : Conducta) (h2 : c.advirtioPorEscrito = false) :
    ¬ c.ExentaPorObediencia := by
  unfold Conducta.ExentaPorObediencia
  simp [h2]

/-- [LFTCu 49.1] La culpa leve no llega a la jurisdicción contable, aunque haya menoscabo. -/
theorem la_culpa_leve_no_basta (c : Conducta) (h : c.grado = .leve) : ¬ c.ResponsableDirecto := by
  unfold Conducta.ResponsableDirecto
  simp [EsGrave, h]

/-- [LOTCu 38.1] Sin menoscabo no hay responsabilidad. -/
theorem sin_menoscabo_no_hay_indemnizacion (c : Conducta) (h : c.menoscabo = 0) :
    ¬ c.ObligadoAIndemnizar := by
  unfold Conducta.ObligadoAIndemnizar
  simp [h]

/-- [LOTCu 38.3] La cuota del responsable directo: responde de todos los perjuicios. -/
def CuotaDirecta (perjuicios : Centimos) (_numeroDeResponsables : Nat) : Centimos := perjuicios

/-- La cuota mancomunada —la que el art. 38.3 no adopta— reparte los perjuicios entre los
responsables. -/
def CuotaMancomunada (perjuicios : Centimos) (numeroDeResponsables : Nat) : Centimos :=
  perjuicios / numeroDeResponsables

example : CuotaDirecta (euros 1000) 2 = euros 1000 := by decide
example : CuotaMancomunada (euros 1000) 2 = euros 500 := by decide
/-- [LOTCu 38.3] Con dos responsables directos, la solidaria no reparte los 1.000 euros. -/
example : CuotaDirecta (euros 1000) 2 ≠ CuotaMancomunada (euros 1000) 2 := by decide

/-- [LOTCu 38.3] La responsabilidad directa es solidaria: cada uno de los responsables responde de
todos los perjuicios, de modo que lo exigible a los `n` no baja de los perjuicios. -/
theorem la_directa_es_solidaria (p : Centimos) (n : Nat) (hn : 0 < n) :
    n * CuotaDirecta p n = n * p ∧ p ≤ n * CuotaDirecta p n := by
  have h : CuotaDirecta p n = p := rfl
  rw [h]
  refine ⟨rfl, ?_⟩
  calc p = p * 1 := (Nat.mul_one p).symm
    _ ≤ p * n := Nat.mul_le_mul_left p hn
    _ = n * p := Nat.mul_comm p n

/-- [LOTCu 38.2] [LOTCu 38.4] [LOTCu 40.1] [LOTCu 40.2] [LOTCu 43.1] [LOTCu 43.2] [LFTCu 49.1] La
responsabilidad subsidiaria, que es la segunda de las dos clases del art. 38.2. -/
structure Subsidiaria where
  /-- [LOTCu 43.1] ¿Incurrió en negligencia o demora en el cumplimiento de obligaciones atribuidas de
  modo expreso por las Leyes o Reglamentos? -/
  negligenciaEnObligacionExpresa : Bool := false
  /-- [LOTCu 43.1] ¿Dio ocasión directa o indirecta al menoscabo o a que no se consiguiera el
  resarcimiento? -/
  ocasionDelMenoscabo : Bool := false
  /-- [LOTCu 43.2] ¿Se ha hecho efectiva la responsabilidad directa? -/
  directaHechaEfectiva : Bool := false
  /-- [LFTCu 49.1] ¿Se ha declarado previamente la responsabilidad directa? -/
  directaPreviamenteDeclarada : Bool := false
  /-- [LFTCu 49.1] ¿Esa responsabilidad directa, previamente declarada y no hecha efectiva, es
  contable? Un `false` modela la directa declarada por otro orden —el civil, por ejemplo—, que no
  abre la vía subsidiaria ante la jurisdicción contable. Por defecto se tiene por contable, que es lo
  que declara esta jurisdicción. -/
  directaEsContable : Bool := true
  /-- [LOTCu 40.1] ¿Se prueba que no pudo cumplir con los medios personales y materiales de que
  disponía? -/
  imposibilidadMaterial : Bool := false
  /-- [LOTCu 40.2] ¿El esfuerzo que habría de exigírsele resultaba desproporcionado a la naturaleza
  de su cargo? -/
  esfuerzoDesproporcionado : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 43.1] [LOTCu 43.2] [LOTCu 40.1] [LFTCu 49.1] La subsidiaria se exige si hay negligencia en
obligación expresa, ocasión del menoscabo, la directa está previamente declarada, es contable y no se
ha hecho efectiva, y no hay imposibilidad material. -/
def Subsidiaria.Exigible (s : Subsidiaria) : Prop :=
  s.negligenciaEnObligacionExpresa = true ∧ s.ocasionDelMenoscabo = true ∧
    s.directaPreviamenteDeclarada = true ∧ s.directaEsContable = true ∧
      s.directaHechaEfectiva = false ∧ s.imposibilidadMaterial = false

instance (s : Subsidiaria) : Decidable s.Exigible := by
  unfold Subsidiaria.Exigible; infer_instance

/-- [LOTCu 40.2] La subsidiaria exigible se puede atenuar si el esfuerzo era desproporcionado. -/
def Subsidiaria.Atenuable (s : Subsidiaria) : Prop := s.Exigible ∧ s.esfuerzoDesproporcionado = true

instance (s : Subsidiaria) : Decidable s.Atenuable := by
  unfold Subsidiaria.Atenuable; infer_instance

/-- Una subsidiaria con los presupuestos del art. 43.1 y una directa ya declarada por la jurisdicción
contable y pendiente de cobro. -/
def subsidiariaEjemplo : Subsidiaria where
  negligenciaEnObligacionExpresa := true
  ocasionDelMenoscabo := true
  directaPreviamenteDeclarada := true

example : subsidiariaEjemplo.Exigible := by decide
/-- [LOTCu 43.2] Si la directa se hizo efectiva, no se exige la subsidiaria. -/
example : ¬ ({ subsidiariaEjemplo with directaHechaEfectiva := true } : Subsidiaria).Exigible := by
  decide
/-- [LFTCu 49.1] Sin declaración previa de la responsabilidad directa tampoco: no se exige al
subsidiario antes de que exista declaración contra el directo. -/
example : ¬ ({ subsidiariaEjemplo with directaPreviamenteDeclarada := false } :
    Subsidiaria).Exigible := by decide
/-- [LFTCu 49.1] Y si la directa se declaró por un orden que no es el contable, la jurisdicción
contable no conoce de la subsidiaria. -/
example : ¬ ({ subsidiariaEjemplo with directaEsContable := false } : Subsidiaria).Exigible := by
  decide
/-- [LOTCu 40.1] Con imposibilidad material probada no hay subsidiaria. -/
example : ¬ ({ subsidiariaEjemplo with imposibilidadMaterial := true } :
    Subsidiaria).Exigible := by decide
/-- [LOTCu 40.2] La desproporción del esfuerzo no impide exigirla: la atenúa. -/
example : ({ subsidiariaEjemplo with esfuerzoDesproporcionado := true } :
    Subsidiaria).Atenuable := by decide

/-- [LOTCu 38.4] La cuantía de la subsidiaria: los perjuicios imputables, moderados prudencial y
equitativamente. La moderación es un dato —el texto no fija tope ni porcentaje— y no puede superar
lo imputable. -/
def cuantiaSubsidiaria (perjuiciosImputables : Centimos) (atenuacion : Centimos → Centimos) :
    Centimos :=
  atenuacion perjuiciosImputables

/-- [LOTCu 43.2] [LFTCu 49.1] Sin directa previamente declarada y no hecha efectiva no se exige la
subsidiaria. -/
theorem sin_directa_inefectiva_no_hay_subsidiaria (s : Subsidiaria)
    (h : s.directaHechaEfectiva = true) : ¬ s.Exigible := by
  unfold Subsidiaria.Exigible
  simp [h]

/-- [LFTCu 49.1] Sin declaración previa de la responsabilidad directa no hay responsabilidad
subsidiaria: el art. 49.1 solo permite conocer de las subsidiarias «cuando la responsabilidad directa,
previamente declarada y no hecha efectiva, sea contable». -/
theorem sin_directa_declarada_no_hay_subsidiaria (s : Subsidiaria)
    (h : s.directaPreviamenteDeclarada = false) : ¬ s.Exigible := by
  unfold Subsidiaria.Exigible
  simp [h]

/-- [LOTCu 43.2] [LFTCu 49.1] Que la directa no se haya cobrado no basta: si la responsabilidad directa
declarada no es contable, la jurisdicción contable no conoce de la subsidiaria, porque el art. 49.1
exige que la directa «sea contable». -/
theorem la_directa_no_contable_cierra_la_subsidiaria (s : Subsidiaria)
    (h : s.directaEsContable = false) : ¬ s.Exigible := by
  unfold Subsidiaria.Exigible
  simp [h]

/-- [LOTCu 40.1] La imposibilidad material probada excluye la subsidiaria. -/
theorem sin_medios_no_hay_subsidiaria (s : Subsidiaria) (h : s.imposibilidadMaterial = true) :
    ¬ s.Exigible := by
  unfold Subsidiaria.Exigible
  simp [h]

/-- [LOTCu 38.4] La moderación no puede elevar la cifra por encima de los perjuicios imputables. -/
theorem la_atenuacion_no_supera_los_perjuicios (p : Centimos) (a : Centimos → Centimos)
    (h : ∀ x, a x ≤ x) : cuantiaSubsidiaria p a ≤ p := h p

/-- [LOTCu 38.5] La responsabilidad se transmite a los causahabientes por la aceptación de la
herencia, pero solo hasta el importe líquido de esta. -/
def cuantiaTransmitida (importeLiquidoDeLaHerencia perjuicios : Centimos) : Centimos :=
  min importeLiquidoDeLaHerencia perjuicios

example : cuantiaTransmitida (euros 500) (euros 1000) = euros 500 := by decide
example : cuantiaTransmitida (euros 1500) (euros 1000) = euros 1000 := by decide
/-- [LOTCu 38.5] Una herencia sin activo líquido no transmite responsabilidad. -/
example : cuantiaTransmitida 0 (euros 1000) = 0 := by decide

/-- [LOTCu 38.5] El causahabiente no responde de más de lo que recibe ni de más de los perjuicios. -/
theorem el_causahabiente_responde_solo_hasta_la_herencia (i p : Centimos) :
    cuantiaTransmitida i p ≤ i ∧ cuantiaTransmitida i p ≤ p := by
  unfold cuantiaTransmitida
  exact ⟨Nat.min_le_left i p, Nat.min_le_right i p⟩

/-! ## La acción y los recursos (arts. 47.3 y 49) -/

/-- [LOTCu 47.3] La acción para exigir la responsabilidad contable es pública y no exige fianza ni
caución. -/
structure Legitimacion where
  /-- ¿Se exige interés directo o ser titular de derechos subjetivos? -/
  exigeInteresDirecto : Bool := false
  /-- ¿Se exige fianza o caución? -/
  exigeFianza : Bool := false
  deriving Repr, DecidableEq

/-- [LOTCu 47.3] La legitimación está abierta si no se exige interés ni fianza. -/
def Legitimacion.Abierta (l : Legitimacion) : Prop :=
  l.exigeInteresDirecto = false ∧ l.exigeFianza = false

instance (l : Legitimacion) : Decidable l.Abierta := by
  unfold Legitimacion.Abierta; infer_instance

example : ({} : Legitimacion).Abierta := by decide
/-- [LOTCu 47.3] Exigir fianza contradice la acción pública. -/
example : ¬ ({ exigeFianza := true } : Legitimacion).Abierta := by decide

/-- [LOTCu 47.3] La acción es pública: no se condiciona a tener interés directo ni a prestar fianza. -/
theorem la_accion_es_publica (l : Legitimacion) (h : l.exigeFianza = true) : ¬ l.Abierta := by
  unfold Legitimacion.Abierta
  simp [h]

/-- [LOTCu 49] Las resoluciones del Tribunal son susceptibles de casación y revisión ante el Tribunal
Supremo. -/
def ResuelveLaCasacionYRevision : Organo → Prop
  | .tribunalSupremo => True
  | _ => False

instance : DecidablePred ResuelveLaCasacionYRevision := fun o => by
  cases o <;> simp only [ResuelveLaCasacionYRevision] <;> infer_instance

example : ResuelveLaCasacionYRevision .tribunalSupremo := by decide
/-- [LOTCu 49] El Tribunal de Cuentas no revisa sus propias resoluciones en casación. -/
example : ¬ ResuelveLaCasacionYRevision .tribunalCuentas := by decide

/-! ## La prescripción de la responsabilidad contable (LFTCu DA3) -/

/-- [LFTCu DA3] El origen de la responsabilidad contable, que determina el plazo aplicable. -/
inductive OrigenDeLaResponsabilidad where
  /-- [LFTCu DA3.1] Hechos no detectados en un examen o procedimiento: cinco años desde que se
  cometieron. -/
  | hechos
  /-- [LFTCu DA3.2] Responsabilidad detectada en el examen y comprobación de cuentas o en un
  procedimiento fiscalizador: tres años desde la terminación. -/
  | detectadaEnFiscalizacion
  /-- [LFTCu DA3.2] Responsabilidad declarada por sentencia firme: tres años desde la firmeza. -/
  | declaradaPorSentenciaFirme
  /-- [LFTCu DA3.4] Hechos constitutivos de delito: el plazo de las responsabilidades civiles
  derivadas de los mismos. -/
  | delito
  deriving Repr, DecidableEq

/-- [LFTCu DA3.1] [LFTCu DA3.2] [LFTCu DA3.3] [LFTCu DA3.4] El estado del cómputo del plazo. -/
structure Tramitacion where
  origen : OrigenDeLaResponsabilidad := .hechos
  /-- Años transcurridos desde el último hito que abre el cómputo: los hechos, la terminación del
  examen o procedimiento, la firmeza de la sentencia o la paralización o terminación sin declaración
  de responsabilidad ([LFTCu DA3.3]). -/
  aniosDesdeElUltimoHito : Nat := 0
  /-- [LFTCu DA3.3] ¿Hay pendiente una actuación fiscalizadora, un procedimiento fiscalizador,
  disciplinario, jurisdiccional o de otra naturaleza dirigido al examen de los hechos? -/
  actuacionPendiente : Bool := false
  /-- [LFTCu DA3.4] Plazo de prescripción de las responsabilidades civiles derivadas del delito, al
  que la DA3.4 remite. Es un dato y no una cifra de la Ley 7/1988: el valor por defecto, cinco años,
  es el de la prescripción civil ordinaria del art. 1964.2 del Código Civil, que no está entre las
  fuentes de este repositorio y por eso no se comprueba aquí. -/
  aniosPrescripcionCivil : Nat := 5
  deriving Repr, DecidableEq

/-- [LFTCu DA3.1] [LFTCu DA3.2] [LFTCu DA3.4] Años que dura el plazo según el origen. -/
def aniosDePrescripcion (t : Tramitacion) : Nat :=
  match t.origen with
  | .hechos => 5
  | .detectadaEnFiscalizacion => 3
  | .declaradaPorSentenciaFirme => 3
  | .delito => t.aniosPrescripcionCivil

/-- [LFTCu DA3.1] [LFTCu DA3.2] [LFTCu DA3.3] [LFTCu DA3.4] Ha prescrito la responsabilidad si no
hay actuación pendiente y han transcurrido los años del plazo aplicable. -/
def Tramitacion.HaPrescrito (t : Tramitacion) : Prop :=
  t.actuacionPendiente = false ∧ aniosDePrescripcion t ≤ t.aniosDesdeElUltimoHito

instance (t : Tramitacion) : Decidable t.HaPrescrito := by
  unfold Tramitacion.HaPrescrito; infer_instance

/-- [LFTCu DA3.3] Una actuación que se paraliza o termina sin declaración de responsabilidad hace
correr de nuevo el plazo entero. -/
def reiniciar (t : Tramitacion) : Tramitacion :=
  { t with aniosDesdeElUltimoHito := 0, actuacionPendiente := false }

/-- [LFTCu DA3.1] Cinco años desde los hechos. -/
example : ({ origen := .hechos, aniosDesdeElUltimoHito := 5 } : Tramitacion).HaPrescrito := by decide
/-- [LFTCu DA3.1] A los cuatro años todavía no. -/
example : ¬ ({ origen := .hechos, aniosDesdeElUltimoHito := 4 } : Tramitacion).HaPrescrito := by
  decide
/-- [LFTCu DA3.2] Detectada en un procedimiento fiscalizador, prescribe a los tres años de su
terminación. -/
example : ({ origen := .detectadaEnFiscalizacion, aniosDesdeElUltimoHito := 3 } :
    Tramitacion).HaPrescrito := by decide
/-- [LFTCu DA3.2] A los dos años de la terminación, no. -/
example : ¬ ({ origen := .detectadaEnFiscalizacion, aniosDesdeElUltimoHito := 2 } :
    Tramitacion).HaPrescrito := by decide
/-- [LFTCu DA3.3] Con la actuación pendiente no prescribe, aunque hayan pasado diez años. -/
example : ¬ ({ origen := .hechos, aniosDesdeElUltimoHito := 10, actuacionPendiente := true } :
    Tramitacion).HaPrescrito := by decide
/-- [LFTCu DA3.4] Con hechos delictivos rige el plazo civil aportado como dato: cinco años. -/
example : ({ origen := .delito, aniosDesdeElUltimoHito := 5 } : Tramitacion).HaPrescrito := by decide
/-- [LFTCu DA3.4] Con un plazo civil de diez años, a los cinco no ha prescrito. -/
example : ¬ ({ origen := .delito, aniosDesdeElUltimoHito := 5, aniosPrescripcionCivil := 10 } :
    Tramitacion).HaPrescrito := by decide

/-- [LFTCu DA3.3] La actuación pendiente interrumpe el plazo: mientras se tramita no prescribe. -/
theorem la_actuacion_pendiente_impide_la_prescripcion (t : Tramitacion)
    (h : t.actuacionPendiente = true) : ¬ t.HaPrescrito := by
  unfold Tramitacion.HaPrescrito
  simp [h]

/-- [LFTCu DA3.3] Terminada la actuación sin declaración de responsabilidad, el plazo vuelve a correr
entero: los años transcurridos antes de la interrupción no cuentan. -/
theorem la_paralizacion_sin_declaracion_reinicia_el_plazo (t : Tramitacion)
    (h : 0 < aniosDePrescripcion t) : ¬ (reiniciar t).HaPrescrito := by
  intro hp
  have h1 : (reiniciar t).aniosDesdeElUltimoHito = 0 := rfl
  have h2 : aniosDePrescripcion (reiniciar t) = aniosDePrescripcion t := rfl
  rw [Tramitacion.HaPrescrito, h1, h2] at hp
  exact absurd hp.2 (by omega)

/-- [LFTCu DA3.2] Lo detectado en un procedimiento fiscalizador prescribe antes que lo no detectado:
tres años frente a cinco. -/
theorem la_deteccion_en_fiscalizacion_acorta_el_plazo :
    aniosDePrescripcion { origen := .detectadaEnFiscalizacion } <
      aniosDePrescripcion { origen := .hechos } := by
  decide

/-- [LFTCu DA3.1] El plazo general es de cinco años. -/
theorem el_plazo_general_es_de_cinco_anios :
    aniosDePrescripcion { origen := .hechos } = 5 := rfl

/-- [LFTCu DA3.4] Cuando los hechos son delito, el plazo es el de las responsabilidades civiles
derivadas de los mismos, que se aporta como dato. -/
theorem el_delito_remite_al_plazo_civil (n : Nat) :
    aniosDePrescripcion { origen := .delito, aniosPrescripcionCivil := n } = n := rfl

/-- [LFTCu DA3.2] Lo detectado en un procedimiento fiscalizador prescribe a los tres años de su
terminación, mientras que a los tres años de los hechos el plazo general de cinco sigue corriendo:
el mismo número de años da resultados distintos según el origen. -/
theorem lo_detectado_prescribe_antes_del_plazo_general :
    ({ origen := .detectadaEnFiscalizacion, aniosDesdeElUltimoHito := 3 } :
        Tramitacion).HaPrescrito ∧
      ¬ ({ origen := .hechos, aniosDesdeElUltimoHito := 3 } : Tramitacion).HaPrescrito := by
  decide

end LeyEspanola.Presupuestaria.TribunalDeCuentas
