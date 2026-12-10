import LeyEspanola.Patrimonio.Tipos

/-!
# Impuesto sobre el Patrimonio: Ley 19/1991, de 6 de junio (arts. 1 a 38 y disposición adicional 4.ª)

Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio (LIP), del texto consolidado de
`fuentes/es/BOE-A-1991-14392.md` (BOE-A-1991-14392, texto consolidado a 28/12/2023, «última
actualización 2023-12-29»). Se formalizan los artículos 1 a 38 y la disposición adicional cuarta; los
arts. 39 y 40 se formalizan además porque completan el régimen sancionador y jurisdiccional.

Se formaliza:
* la naturaleza del tributo, directo y personal, y el concepto de patrimonio neto como conjunto de
  bienes y derechos menos cargas, gravámenes y deudas ([LIP 1]);
* el ámbito territorial, con la salvedad de los regímenes forales de Concierto y Convenio y de los
  Tratados y Convenios internacionales, y la cesión a las Comunidades Autónomas como parámetro
  ([LIP 2.Uno], [LIP 2.Dos]);
* el hecho imponible: titularidad del patrimonio neto en el momento del devengo, con la presunción de
  permanencia de los bienes que ya pertenecían al sujeto pasivo en el devengo anterior salvo prueba de
  transmisión o pérdida patrimonial ([LIP 3]);
* las exenciones del art. 4: Patrimonio Histórico Español con la excepción de las Zonas Arqueológicas y
  de los Sitios o Conjuntos Históricos ([LIP 4.Uno]), Patrimonio Histórico autonómico ([LIP 4.Dos]),
  objetos de arte y antigüedades por debajo del umbral, en depósito permanente y obra propia del autor
  ([LIP 4.Tres]), ajuar doméstico con la exclusión de los bienes de los arts. 18 y 19 ([LIP 4.Cuatro]),
  los seis instrumentos de previsión social del apartado cinco ([LIP 4.Cinco]), los derechos de
  propiedad intelectual e industrial en el patrimonio del autor ([LIP 4.Seis]), los valores con
  rendimientos exentos del art. 13 de la Ley del Impuesto sobre la Renta de no Residentes ([LIP
  4.Siete]), la exención de la empresa familiar de los tres números del apartado ocho ([LIP
  4.Ocho.Uno], [LIP 4.Ocho.Dos], [LIP 4.Ocho.Tres]) y la vivienda habitual hasta 300.000 euros ([LIP
  4.Nueve]);
* el sujeto pasivo: obligación personal por residencia habitual con gravamen del patrimonio mundial,
  opción de seguir tributando por obligación personal al trasladar la residencia, obligación real por
  los bienes situados, ejercitables o exigibles en España y la regla de los valores de entidades no
  negociadas con al menos el 50 por 100 del activo en inmuebles españoles ([LIP 5.Uno]), los criterios
  del IRPF para la residencia habitual ([LIP 5.Dos]) y el régimen de representantes y funcionarios en
  el extranjero ([LIP 5.Tres]);
* los representantes de los sujetos pasivos no residentes, con la multa fija de 1.000 euros, su
  incremento del 100 por 100 por comisión repetida y la reducción del art. 188.3 de la Ley General
  Tributaria como parámetro, y la responsabilidad solidaria del depositario o gestor ([LIP 6.Uno],
  [LIP 6.Dos], [LIP 6.Tres]);
* la titularidad de los elementos patrimoniales: titularidad jurídica, régimen económico matrimonial,
  atribución por mitad de los bienes comunes salvo cuota justificada, atribución al titular del
  registro fiscal o público cuando la titularidad no se acredita, y las mismas reglas para las cargas y
  deudas ([LIP 7]);
* la adquisición con precio aplazado y la venta con reserva de dominio ([LIP 8.Uno], [LIP 8.Dos]);
* la base imponible: concepto y determinación por diferencia, con la no deducción de las cargas de los
  bienes exentos ([LIP 9.Uno], [LIP 9.Dos], [LIP 9.Tres]) y el perímetro reducido de la obligación
  real ([LIP 9.Cuatro]);
* las reglas de valoración de los arts. 10 a 24: inmuebles por el mayor de valor catastral, valor
  administrativo y precio de adquisición, inmuebles en construcción y multipropiedad ([LIP 10.Uno],
  [LIP 10.Dos], [LIP 10.Tres]); bienes afectos a actividades económicas y su inmueble en el activo
  circulante ([LIP 11]); depósitos bancarios por el mayor de saldo al devengo y saldo medio del último
  trimestre, con el préstamo ingresado en ese trimestre ([LIP 12]); valores negociados de cesión a
  terceros y de fondos propios ([LIP 13], [LIP 15.Uno], [LIP 15.Dos], [LIP 15.Tres]); valores no
  negociados de cesión a terceros por su nominal ([LIP 14]); acciones no negociadas por el valor teórico
  del último balance auditado favorable o, en su defecto, por el mayor de nominal, valor teórico y
  capitalización al 20 por 100 del promedio de beneficios de tres ejercicios ([LIP 16.Uno]), con las
  especialidades de las instituciones de inversión colectiva ([LIP 16.Dos]), las cooperativas ([LIP
  16.Tres]) y el deber de certificar ([LIP 16.Cuatro]); seguros de vida por valor de rescate o provisión
  matemática, con la exclusión de los temporales de riesgo ([LIP 17.Uno]) y rentas temporales o
  vitalicias ([LIP 17.Dos]); joyas, pieles, vehículos de dos o tres ruedas de 125 centímetros cúbicos o
  más, embarcaciones y aeronaves ([LIP 18]); objetos de arte y antigüedades con sus definiciones ([LIP
  19.Uno], [LIP 19.Dos]); derechos reales de disfrute y nuda propiedad ([LIP 20]); concesiones
  administrativas ([LIP 21]); derechos de propiedad intelectual e industrial adquiridos de terceros
  ([LIP 22]); opciones de contrato ([LIP 23]); demás bienes y derechos por su precio de mercado ([LIP
  24]);
* las deudas: nominal y justificación, exclusión de las cantidades avaladas y de la hipoteca que
  garantiza el precio aplazado ([LIP 25.Uno], [LIP 25.Dos]), y exclusión de las deudas contraídas para
  adquirir bienes exentos con la parte proporcional en la exención parcial ([LIP 25.Tres]);
* los regímenes de determinación de la base imponible y el alcance de la tasación pericial
  contradictoria ([LIP 26], [LIP 27]);
* la base liquidable: mínimo exento aprobado por la Comunidad Autónoma, mínimo estatal de 700.000 euros
  en su defecto y su aplicación a los no residentes que tributan por obligación personal y a los
  sujetos pasivos por obligación real ([LIP 28.Uno], [LIP 28.Dos], [LIP 28.Tres]);
* el devengo el 31 de diciembre de cada año ([LIP 29]);
* la tarifa estatal de los ocho tramos, con la escala autonómica como parámetro y la aplicación de la
  escala estatal en la obligación real y a los no residentes por obligación personal ([LIP 30.1], [LIP
  30.2], [LIP 30.3]), verificada tramo a tramo contra la coherencia acumulada de la tabla del BOE;
* el límite de la cuota íntegra del 60 por 100 de la suma de las bases imponibles del IRPF, con la
  exclusión de la parte de base del ahorro de ganancias de más de un año y de la cuota correspondiente,
  la exclusión de la cuota del Impuesto sobre el Patrimonio de los elementos improductivos y la
  reducción máxima del 80 por 100 de la cuota del Impuesto sobre el Patrimonio ([LIP 31.Uno]) y el
  prorrateo en la unidad familiar con tributación conjunta ([LIP 31.Dos]);
* la deducción por impuestos satisfechos en el extranjero, con el tipo medio efectivo expresado con dos
  decimales ([LIP 32.1], [LIP 32.2]) y las deducciones autonómicas como parámetro ([LIP 32.3]);
* la bonificación del 75 por 100 en Ceuta y Melilla, con su exclusión para los no residentes salvo por
  los valores de entidades domiciliadas en las ciudades y los establecimientos permanentes ([LIP
  33.Uno]), y las deducciones autonómicas ([LIP 33.Dos]);
* la responsabilidad patrimonial de los bienes gananciales ([LIP 34]), la titularidad estatal de las
  competencias de gestión ([LIP 35]), la autoliquidación y el pago mediante bienes del Patrimonio
  Histórico ([LIP 36.Uno], [LIP 36.Dos]), la obligación de declarar por cuota a ingresar o por valor de
  bienes y derechos superior a 2.000.000 de euros ([LIP 37]) y la configuración ministerial de la
  declaración ([LIP 38]);
* el régimen sancionador y el orden jurisdiccional competente ([LIP 39], [LIP 40]);
* la disposición adicional cuarta: los no residentes aplican la normativa propia de la Comunidad
  Autónoma donde radica el mayor valor de los bienes y derechos por los que se exige el impuesto ([LIP
  DA4]).

No formalizado:
- [LIP 26] no formalizado en su régimen de estimación indirecta: el apartado segundo remite al art. 50
  de la Ley General Tributaria, que no forma parte de esta ley, de modo que se formaliza la elección
  entre estimación directa e indirecta y los métodos de la LGT se reciben como parámetro.
- [LIP 32.3] y [LIP 33.Dos] no formalizados en la cuantía de las deducciones autonómicas: los preceptos
  habilitan a la Comunidad Autónoma a establecer deducciones «compatibles con las establecidas por el
  Estado» y aplicables «con posterioridad», sin fijar importe ni requisitos; se formaliza el orden de
  aplicación y la cuantía se recibe como parámetro.
- [LIP 4.Ocho.Tres] no formalizado como regla sustantiva: el precepto encomienda al reglamento
  determinar los requisitos de la exención y las condiciones de las participaciones; el modelo formaliza
  los requisitos que la propia ley enumera en el número dos y deja el desarrollo reglamentario como
  parámetro.
- [LIP 2.Dos] no formalizado en su alcance: la cesión del impuesto se rige por las normas reguladoras de
  la Cesión de Tributos y por la específica Ley de Cesión de cada Comunidad Autónoma, cuyo contenido no
  está en esta ley; se formaliza la habilitación y se recibe el alcance como parámetro.
- [LIP 16.Cuatro] no formalizado como obligación exigible: el precepto impone a las entidades suministrar
  certificados con las valoraciones a socios, asociados y partícipes, sin plazo ni sanción en esta ley;
  se cita en la valoración de los valores no negociados y no se convierte en un deber comprobable.

Simplificaciones:
* Los importes van en céntimos de euro y las operaciones porcentuales truncan, como en
  `LeyEspanola.Patrimonio.Tipos`.
  Caso: el 20 por 100 de 3,44 € (344 céntimos) da 68 céntimos por truncamiento frente a 69 por
  redondeo; el 0,20 por 100 de 167.129,45 € da 33.425 céntimos truncados frente a los 33.426 que
  transcribe la tabla del art. 30.2, diferencia de un céntimo que no altera ningún tramo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); LIP art. 30.2 (BOE-A-1991-14392), cuya tabla declara cuotas acumuladas redondeadas.
* Las cuotas acumuladas de la tabla del art. 30.2 se contrastan con la acumulación de los tipos de los
  tramos anteriores admitiendo un desfase de un céntimo por redondeo (`escalaCoherenteAlCentimo`), y no
  exigiendo igualdad exacta: la primera cuota de la tabla es 334,26 € y el 0,2 por 100 de 167.129,45 €
  da 334,2589 €.
  Caso: los desfases de la tabla son 1, 0, 0, 1, 0, 0 y 1 céntimos, todos dentro del céntimo.
  Fuente: LIP art. 30.2 (BOE-A-1991-14392), tabla de la escala.
* La escala autonómica del art. 30.1 y el mínimo exento autonómico del art. 28.Uno se reciben como
  parámetros, porque la ley remite a lo aprobado por cada Comunidad Autónoma.
  Caso: con una escala autonómica de tipo marginal máximo del 3 por 100 una base liquidable de
  11.000.000 € tributa menos que con la estatal del 3,5 por 100; el texto no fija la autonómica.
  Fuente: LIP arts. 28.Uno y 30.1 (BOE-A-1991-14392) y la Ley 22/2009, de 18 de diciembre, a la que el
  art. 33.Dos remite.
* Los valores a los que la ley remite los criterios del Impuesto sobre Transmisiones Patrimoniales y
  Actos Jurídicos Documentados (derechos reales de disfrute, nuda propiedad, concesiones administrativas,
  opciones de contrato y rentas temporales o vitalicias) se reciben como importes ya determinados.
  Caso: un usufructo vitalicio sobre un piso de 300.000 € y una opción de compra se modelan con el
  importe que resulte de las reglas del ITP y AJD, que esta ley no reproduce.
  Fuente: LIP arts. 17.Dos, 20, 21 y 23 (BOE-A-1991-14392), que remiten al «Impuesto sobre
  Transmisiones Patrimoniales y Actos Jurídicos Documentados».
* La unidad familiar del art. 31.Dos se modela con la cuota íntegra de cada sujeto pasivo y la cuota
  conjunta, sin reproducir la tributación conjunta del IRPF, que corresponde al art. 82 y siguientes de
  la Ley 35/2006.
  Caso: dos cuotas de 60.000 € y 40.000 € sobre 100.000 € y una reducción conjunta de 10.000 €: el
  prorrateo da 6.000 € y 4.000 €.
  Fuente: LIP art. 31.Dos (BOE-A-1991-14392): «la reducción que proceda practicar se prorrateará entre
  los sujetos pasivos en proporción a sus respectivas cuotas íntegras».
* El art. 4.Ocho.Uno ordena que, «a efectos del cálculo de la principal fuente de renta», no se
  computen ni las remuneraciones de las funciones de dirección ejercidas en las entidades del número
  dos ni cualesquiera otras remuneraciones que traigan su causa de la participación en ellas. Ese
  cálculo previo no se reproduce: entra ya evaluado en el campo
  `ActividadEmpresarialOProfesional.principalFuenteDeRenta`, de modo que el dato se recibe con la
  exclusión hecha y el módulo no rehace la comparación de rentas.
  Caso: un socio con 30.000 € de rendimientos de su actividad profesional y 40.000 € de remuneración
  por dirigir la entidad: aplicada la exclusión, el cómputo se reduce a los 30.000 € de la actividad
  profesional, que es así la principal fuente de renta; sin la exclusión los 70.000 € conjuntos la
  desplazarían y el requisito del art. 4.Ocho.Uno no se cumpliría.
  Fuente: Ley 19/1991, art. 4.Ocho.Uno (BOE-A-1991-14392), párrafo primero, segunda frase.

Interpretaciones:
* El art. 4.Ocho.Dos.c) ordena no computar «entre los rendimientos empresariales, profesionales y de
  trabajo personal» los de la actividad del número uno; se adopta la lectura literal, de modo que la
  exclusión opera sólo sobre el denominador y no sobre la remuneración de las funciones de dirección,
  que se compara con el resto.
  Caso: un socio con 40.000 € de remuneración por dirigir la entidad y 100.000 € de rendimientos
  empresariales, profesionales y de trabajo personal, de los que 30.000 € proceden de la actividad del
  número uno: con la exclusión la base de comparación es de 70.000 € y el requisito del 50 por 100 se
  cumple (80.000 € > 70.000 €); sin la exclusión la base sería de 100.000 € y no se cumpliría.
  Fuente: LIP art. 4.Ocho.Dos.c) (BOE-A-1991-14392): «A efectos del cálculo anterior, no se computarán
  entre los rendimientos empresariales, profesionales y de trabajo personal, los rendimientos de la
  actividad empresarial a que se refiere el número uno de este apartado».
* La disposición adicional cuarta ordena aplicar la normativa de la Comunidad Autónoma «donde radique el
  mayor valor de los bienes y derechos»; cuando el mayor valor radica en varias por partes iguales, se
  adopta la primera que figure en la relación de bienes.
  Caso: dos comunidades con 100.000 € cada una: con la lectura adoptada aplica la normativa de la primera
  relacionada; la ley no resuelve el empate.
  Fuente: LIP DA4 (BOE-A-1991-14392): «la Comunidad Autónoma donde radique el mayor valor de los bienes y
  derechos de que sean titulares».

Dudas:
* El art. 10.Uno no nombra el «valor de referencia» de los inmuebles que la Administración determina a
  efectos del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados y del Impuesto
  sobre Sucesiones y Donaciones, aunque la nota de revisión del texto consolidado atribuye el apartado al
  art. 5.1 de la Ley 11/2021, de 9 de julio: la duda es si ese valor es uno de los «determinado o
  comprobado por la Administración a efectos de otros tributos» y queda en
  `Criterios.valorDeReferenciaComoValorAdministrativo`.
  Caso: piso con valor catastral de 100.000 €, valor de referencia de 180.000 € y precio de adquisición
  de 150.000 €: con la lectura adoptada se computa por 180.000 € y sin ella por 150.000 €.
  Fuente: LIP art. 10.Uno (BOE-A-1991-14392) y la nota de revisión que lo atribuye al art. 5.1 de la Ley
  11/2021, de 9 de julio.

Laguna:
* La disposición adicional cuarta no resuelve el empate entre varias Comunidades Autónomas con el mismo
  mayor valor de bienes y derechos, de modo que el criterio que decide la normativa aplicable no está en
  el texto; el modelo adopta la primera de la relación y lo declara.
  Caso: un no residente con 100.000 € en cada una de dos Comunidades Autónomas: la disposición adicional
  no dice cuál de las dos normativas propias aplicar.
  Fuente: LIP DA4 (BOE-A-1991-14392).
-/

open LeyEspanola.Patrimonio

namespace LeyEspanola.Patrimonio.ImpuestoPatrimonio

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 10.Uno: ¿el «valor de referencia» que la Administración determina a efectos del Impuesto
  sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados y del Impuesto sobre Sucesiones y
  Donaciones es uno de los valores «determinado o comprobado por la Administración a efectos de otros
  tributos»? `true` = sí (lectura adoptada); `false` = no, y sólo entra si figura como valor catastral
  o como precio de adquisición.
  Caso: piso con valor catastral de 100.000 €, valor de referencia de 180.000 € y precio de adquisición
  de 150.000 €: con `true` el bien se computa por 180.000 €; con `false`, por 150.000 €.
  Fuente: LIP art. 10.Uno (BOE-A-1991-14392): «Por el mayor valor de los tres siguientes: El valor
  catastral, el determinado o comprobado por la Administración a efectos de otros tributos o el precio,
  contraprestación o valor de la adquisición»; la nota de revisión del propio texto atribuye el apartado
  al art. 5.1 de la Ley 11/2021, de 9 de julio, que introdujo en él las palabras «determinado o». -/
  valorDeReferenciaComoValorAdministrativo : Bool := true
  /-- Art. 4.Nueve con el art. 7: ¿el límite de 300.000 € de la vivienda habitual se aplica a la cuota
  del sujeto pasivo (lectura adoptada) o al conjunto de la vivienda, de modo que la cuota de cada
  titular se mide contra la parte que le corresponda de ese límite?
  Caso: vivienda habitual ganancial de 600.000 €, con una cuota del 50 % para cada cónyuge: con `true`
  cada uno exime 300.000 €, es decir los 600.000 € entre los dos; con `false` cada uno exime 150.000 €,
  es decir 300.000 € entre los dos.
  Fuente: LIP art. 4.Nueve (BOE-A-1991-14392): «La vivienda habitual del contribuyente … hasta un importe
  máximo de 300.000 euros», y art. 7, párrafo tercero: los bienes comunes «se atribuirá por mitad a cada
  uno de ellos», que hace de cada cónyuge un contribuyente con su propia vivienda habitual. -/
  viviendaHabitualExentaPorSujetoPasivo : Bool := true
  /-- Art. 31.Uno frente a los arts. 32.1 y 33.Uno: ¿el límite del 60 por 100 y la reducción máxima del
  80 por 100 se calculan sobre la cuota íntegra (lectura adoptada, que es lo que el precepto nombra) o
  sobre la cuota que queda después de la deducción por impuestos satisfechos en el extranjero y de la
  bonificación de Ceuta y Melilla?
  Caso: cuota íntegra de 100.000 € con 20.000 € de impuesto extranjero deducible: con `true` el límite se
  mide sobre 100.000 € y la cuota mínima a pagar es de 20.000 €; con `false` se mide sobre 80.000 € y la
  cuota mínima a pagar es de 16.000 €.
  Fuente: LIP art. 31.Uno (BOE-A-1991-14392): «La cuota íntegra de este Impuesto conjuntamente con las
  cuotas del Impuesto sobre la Renta de las Personas Físicas, no podrá exceder …», frente al art. 32.1
  («de la cuota de este Impuesto se deducirá») y al art. 33.Uno («se bonificará en el 75 por ciento la
  parte de la cuota»). -/
  limiteSobreLaCuotaIntegra : Bool := true

/-! ## Artículos 1 a 3: naturaleza, ámbito territorial y hecho imponible -/

/-- [LIP 1] Elementos patrimoniales del sujeto pasivo: el valor de los bienes y derechos de contenido
económico, las cargas y gravámenes que disminuyen su valor y las deudas y obligaciones personales de
las que responde. -/
structure ElementosPatrimoniales where
  /-- Valor de los bienes y derechos de contenido económico de los que es titular. -/
  bienesYDerechos : Centimos := 0
  /-- Cargas y gravámenes de naturaleza real que disminuyen el valor de esos bienes. -/
  cargasYGravamenes : Centimos := 0
  /-- Deudas y obligaciones personales de las que debe responder el sujeto pasivo. -/
  deudasYObligaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 1] Patrimonio neto de la persona física: el conjunto de bienes y derechos de contenido
económico de que es titular, con deducción de las cargas y gravámenes que disminuyan su valor, así como
de las deudas y obligaciones personales de las que deba responder.

Simplificación: se agrega en un solo saldo lo que el precepto describe como dos deducciones sucesivas,
sin alterar la aritmética.
Caso: 500.000 € de bienes, 100.000 € de cargas y 50.000 € de deudas dan un patrimonio neto de 350.000 €.
Fuente: LIP art. 1, párrafo segundo (BOE-A-1991-14392). -/
def ElementosPatrimoniales.patrimonioNeto (e : ElementosPatrimoniales) : Saldo :=
  (e.bienesYDerechos : Saldo) - ((e.cargasYGravamenes + e.deudasYObligaciones : Centimos) : Saldo)

/-- [LIP 1] Caracteres del tributo: de carácter directo y de naturaleza personal. -/
structure CaracteresDelTributo where
  /-- El tributo grava una manifestación directa de capacidad económica, sin traslación jurídica. -/
  directo : Bool := false
  /-- El tributo se exige a la persona por su propia capacidad, no sobre una cosa. -/
  personal : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 1] El Impuesto sobre el Patrimonio es un tributo de carácter directo y naturaleza personal. -/
def caracteresDelImpuestoPatrimonio : CaracteresDelTributo := ⟨true, true⟩

/-- [LIP 1] Clase de titular del patrimonio. -/
inductive ClaseDeTitular where
  /-- Persona física. -/
  | personaFisica
  /-- Persona jurídica. -/
  | personaJuridica
  deriving Repr, DecidableEq

/-- [LIP 1] El Impuesto grava el patrimonio neto de las personas físicas: las personas jurídicas no son
sujetos pasivos, cualquiera que sea su patrimonio. -/
def esSujetoPasivoPorNaturaleza (clase : ClaseDeTitular) : Prop := clase = .personaFisica

instance (clase : ClaseDeTitular) : Decidable (esSujetoPasivoPorNaturaleza clase) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LIP 1] El patrimonio neto puede ser negativo: la ley no lo limita a cero, porque lo que se grava es
la titularidad y la base se obtiene por diferencia.
Caso: 100.000 € de bienes y 150.000 € de deudas dan un patrimonio neto de −50.000 €.
Fuente: LIP art. 1, párrafo segundo (BOE-A-1991-14392); LIP art. 9.Dos, que ordena determinar el
patrimonio neto «por diferencia». -/
theorem patrimonioNeto_puedeSerNegativo :
    ElementosPatrimoniales.patrimonioNeto
      { bienesYDerechos := euros 100000, deudasYObligaciones := euros 150000 } = -5000000 := by
  decide

/-- [LIP 1] Sin cargas ni deudas el patrimonio neto es el valor de los bienes y derechos. -/
theorem patrimonioNeto_sinCargas (b : Centimos) :
    ElementosPatrimoniales.patrimonioNeto { bienesYDerechos := b } = (b : Saldo) := by
  simp [ElementosPatrimoniales.patrimonioNeto]

/-- [LIP 1] Las cargas y gravámenes minoran el patrimonio neto: con los mismos bienes y las mismas
deudas, quien soporta más cargas tiene un patrimonio neto menor. -/
theorem patrimonioNeto_noCreceConLasCargas (b c1 c2 d : Centimos) (h : c1 ≤ c2) :
    ElementosPatrimoniales.patrimonioNeto
        { bienesYDerechos := b, cargasYGravamenes := c2, deudasYObligaciones := d } ≤
      ElementosPatrimoniales.patrimonioNeto
        { bienesYDerechos := b, cargasYGravamenes := c1, deudasYObligaciones := d } := by
  unfold ElementosPatrimoniales.patrimonioNeto
  exact Int.sub_le_sub_left (Int.ofNat_le.mpr (Nat.add_le_add_right h d)) _

example : ElementosPatrimoniales.patrimonioNeto
    { bienesYDerechos := euros 500000, cargasYGravamenes := euros 100000,
      deudasYObligaciones := euros 50000 } = 35000000 := by decide
example : caracteresDelImpuestoPatrimonio.directo = true := by decide
example : caracteresDelImpuestoPatrimonio.personal = true := by decide
example : esSujetoPasivoPorNaturaleza .personaFisica := by decide
example : ¬ esSujetoPasivoPorNaturaleza .personaJuridica := by decide

/-- [LIP 1] El carácter personal del tributo excluye a las personas jurídicas: una sociedad con un patrimonio
de cien millones de euros no es sujeto pasivo de este Impuesto. -/
theorem personaJuridica_noEsSujetoPasivo : ¬ esSujetoPasivoPorNaturaleza .personaJuridica := by decide

/-- [LIP 2.Uno] Régimen de aplicación del impuesto en el territorio español, con las salvedades de los
regímenes tributarios forales de Concierto y Convenio Económico y de los Tratados o Convenios
internacionales que hayan pasado a formar parte del ordenamiento interno. -/
structure AmbitoDeAplicacion where
  /-- El sujeto pasivo tributa en un territorio histórico del País Vasco por Concierto Económico o en la
  Comunidad Foral de Navarra por Convenio Económico. -/
  regimenForalDeConciertoOConvenio : Bool := false
  /-- Un Tratado o Convenio internacional aplicable desplaza la norma estatal. -/
  tratadoInternacionalAplicable : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 2.Uno] La ley se aplica en todo el territorio español salvo que rija un régimen foral o un
Tratado o Convenio internacional. -/
def AmbitoDeAplicacion.seAplicaLaNormaEstatal (a : AmbitoDeAplicacion) : Prop :=
  a.regimenForalDeConciertoOConvenio = false ∧ a.tratadoInternacionalAplicable = false

instance (a : AmbitoDeAplicacion) : Decidable a.seAplicaLaNormaEstatal := by
  unfold AmbitoDeAplicacion.seAplicaLaNormaEstatal
  infer_instance

example : ({} : AmbitoDeAplicacion).seAplicaLaNormaEstatal := by decide
example : ¬ ({ regimenForalDeConciertoOConvenio := true } : AmbitoDeAplicacion).seAplicaLaNormaEstatal :=
  by decide
example : ¬ ({ tratadoInternacionalAplicable := true } : AmbitoDeAplicacion).seAplicaLaNormaEstatal :=
  by decide

/-- [LIP 2.Uno] Un régimen foral de Concierto o Convenio desplaza la aplicación de la ley estatal, con
independencia de que además rija un Tratado internacional. -/
theorem regimenForal_excluyeLaNormaEstatal (a : AmbitoDeAplicacion)
    (h : a.regimenForalDeConciertoOConvenio = true) : ¬ a.seAplicaLaNormaEstatal := by
  intro ha
  exact absurd h (by simpa using ha.1)

/-- [LIP 2.Dos] Alcance de la cesión del impuesto a una Comunidad Autónoma, que fija su específica Ley de
Cesión conforme a las normas reguladoras de la Cesión de Tributos del Estado. -/
structure CesionDelImpuesto where
  /-- Identificador de la Comunidad Autónoma. -/
  comunidad : Nat := 0
  /-- La específica Ley de Cesión le atribuye el rendimiento del impuesto. -/
  cedidoPorSuLeyDeCesion : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 2.Dos] El impuesto se entiende cedido a la Comunidad Autónoma cuando su específica Ley de
Cesión se lo atribuye. -/
def CesionDelImpuesto.cedeElRendimiento (c : CesionDelImpuesto) : Prop :=
  c.cedidoPorSuLeyDeCesion = true

instance (c : CesionDelImpuesto) : Decidable c.cedeElRendimiento :=
  inferInstanceAs (Decidable (_ = true))

example : (CesionDelImpuesto.cedeElRendimiento { cedidoPorSuLeyDeCesion := true }) := by decide
example : ¬ ({ comunidad := 1 } : CesionDelImpuesto).cedeElRendimiento := by decide

/-- [LIP 3] Hecho imponible: la titularidad por el sujeto pasivo, en el momento del devengo, del patrimonio
neto del art. 1. -/
structure HechoImponible where
  /-- El sujeto pasivo es titular del patrimonio neto en la fecha del devengo. -/
  titularidadEnElDevengo : Bool := false
  /-- Valor del patrimonio neto del art. 1, que puede ser negativo. -/
  patrimonioNeto : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIP 3] El hecho imponible se realiza por la titularidad del patrimonio neto en el momento del devengo, sin
que la ley exija que el patrimonio neto sea positivo. -/
def HechoImponible.seRealiza (h : HechoImponible) : Prop := h.titularidadEnElDevengo = true

instance (h : HechoImponible) : Decidable h.seRealiza :=
  inferInstanceAs (Decidable (_ = true))

example : HechoImponible.seRealiza { titularidadEnElDevengo := true } := by decide
example : ¬ HechoImponible.seRealiza { } := by decide
example : HechoImponible.seRealiza
    { titularidadEnElDevengo := true, patrimonioNeto := -5000000 } := by decide

/-- [LIP 3] Un patrimonio neto negativo no impide la realización del hecho imponible: la titularidad es la que
lo realiza y la reducción del art. 28 deja la base liquidable en cero. -/
theorem patrimonioNetoNegativo_noImpideElHechoImponible (h : HechoImponible)
    (ht : h.titularidadEnElDevengo = true) : h.seRealiza := ht

/-- [LIP 3] Sin titularidad en el momento del devengo no hay hecho imponible, con independencia del valor del
patrimonio. -/
theorem sinTitularidad_noHayHechoImponible (h : HechoImponible)
    (ht : h.titularidadEnElDevengo = false) : ¬ h.seRealiza := by
  simp [HechoImponible.seRealiza, ht]

/-- [LIP 3] Elemento patrimonial a efectos de la presunción de permanencia del hecho imponible: si
pertenecía al sujeto pasivo en el momento del anterior devengo y no se prueba su transmisión o pérdida. -/
structure ElementoPresunto where
  /-- Pertenecía al sujeto pasivo en el momento del anterior devengo. -/
  perteneciaEnElDevengoAnterior : Bool := false
  /-- Se ha probado la transmisión o la pérdida patrimonial. -/
  pruebaDeTransmisionOPerdida : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 3] Se presume que forma parte del patrimonio el bien o derecho que pertenecía al sujeto pasivo
en el momento del anterior devengo, salvo prueba de transmisión o pérdida patrimonial. -/
def ElementoPresunto.sePresumeEnElPatrimonio (e : ElementoPresunto) : Prop :=
  e.perteneciaEnElDevengoAnterior = true ∧ e.pruebaDeTransmisionOPerdida = false

instance (e : ElementoPresunto) : Decidable e.sePresumeEnElPatrimonio := by
  unfold ElementoPresunto.sePresumeEnElPatrimonio
  infer_instance

example : (ElementoPresunto.sePresumeEnElPatrimonio
    { perteneciaEnElDevengoAnterior := true }) := by decide
example : ¬ (ElementoPresunto.sePresumeEnElPatrimonio
    { perteneciaEnElDevengoAnterior := true, pruebaDeTransmisionOPerdida := true }) := by decide
example : ¬ (ElementoPresunto.sePresumeEnElPatrimonio
    { pruebaDeTransmisionOPerdida := false }) := by decide

/-- [LIP 3] Probada la transmisión o la pérdida patrimonial, la presunción no opera y el bien no forma
parte del patrimonio del sujeto pasivo. -/
theorem conPruebaDeTransmision_noSePresume (e : ElementoPresunto)
    (h : e.pruebaDeTransmisionOPerdida = true) : ¬ e.sePresumeEnElPatrimonio := by
  simp [ElementoPresunto.sePresumeEnElPatrimonio, h]

/-- [LIP 3] La presunción exige que el bien perteneciera al sujeto pasivo en el devengo anterior: un bien
adquirido durante el año no se presume, se computa si se acredita su titularidad. -/
theorem sinPertenenciaAnterior_noSePresume (e : ElementoPresunto)
    (h : e.perteneciaEnElDevengoAnterior = false) : ¬ e.sePresumeEnElPatrimonio := by
  simp [ElementoPresunto.sePresumeEnElPatrimonio, h]

/-! ## Artículo 4: bienes y derechos exentos

El apartado ocho se formaliza en tres números: los bienes y derechos de la actividad económica, las
participaciones en entidades y el desarrollo reglamentario. -/

/-- [LIP 4.Uno] Inscripción del bien en los registros del Patrimonio Histórico Español. -/
inductive InscripcionHistorica where
  /-- Inscrito en el Registro General de Bienes de Interés Cultural. -/
  | registroGeneralBienesDeInteresCultural
  /-- Inscrito en el Inventario General de Bienes Muebles. -/
  | inventarioGeneralBienesMuebles
  /-- Calificado e inscrito como bien del Patrimonio Histórico de una Comunidad Autónoma (art. 4.Dos). -/
  | patrimonioHistoricoAutonomico
  /-- No inscrito en ningún registro de los que el precepto enumera. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIP 4.Uno] Situación del inmueble a efectos de la excepción de las Zonas Arqueológicas y de los
Sitios o Conjuntos Históricos. -/
inductive SituacionUrbanistica where
  /-- Fuera del perímetro de delimitación de una Zona Arqueológica o de un Sitio o Conjunto Histórico. -/
  | fueraDeZonaOConjunto
  /-- Dentro del perímetro de delimitación de una Zona Arqueológica. -/
  | zonaArqueologica
  /-- Dentro del perímetro de delimitación de un Sitio o Conjunto Histórico. -/
  | sitioOConjuntoHistorico
  deriving Repr, DecidableEq

/-- [LIP 4.Uno] Bien del Patrimonio Histórico Español con los datos que la excepción del apartado uno
exige para los inmuebles situados en Zonas Arqueológicas y en Sitios o Conjuntos Históricos. -/
structure BienHistorico where
  /-- Registro en el que figura inscrito. -/
  inscripcion : InscripcionHistorica := .ninguno
  /-- Situación urbanística del inmueble. -/
  situacion : SituacionUrbanistica := .fueraDeZonaOConjunto
  /-- Incluido como objeto de especial protección en el instrumento de planeamiento urbanístico del
  art. 20 de la Ley 16/1985. -/
  proteccionEspecialEnElPlaneamiento : Bool := false
  /-- Antigüedad del inmueble, en años. -/
  antiguedadAnios : Nat := 0
  /-- Incluido en el Catálogo del art. 86 del Reglamento de Planeamiento Urbanístico como objeto de
  protección integral. -/
  enCatalogoDeProteccionIntegral : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 4.Uno] El bien está inscrito en el Registro General de Bienes de Interés Cultural o en el
Inventario General de Bienes Muebles. -/
def BienHistorico.inscritoEnRegistroEstatal (b : BienHistorico) : Prop :=
  b.inscripcion = .registroGeneralBienesDeInteresCultural ∨
    b.inscripcion = .inventarioGeneralBienesMuebles

instance (b : BienHistorico) : Decidable b.inscritoEnRegistroEstatal := by
  unfold BienHistorico.inscritoEnRegistroEstatal
  infer_instance

/-- [LIP 4.Uno] La excepción del apartado uno: en Zonas Arqueológicas la exención alcanza sólo a los
bienes incluidos como objeto de especial protección en el planeamiento urbanístico, y en Sitios o
Conjuntos Históricos sólo a los de antigüedad igual o superior a cincuenta años incluidos en el Catálogo
como objeto de protección integral. -/
def BienHistorico.cumpleLaExcepcionDeZona (b : BienHistorico) : Prop :=
  b.situacion = .fueraDeZonaOConjunto ∨
    (b.situacion = .zonaArqueologica ∧ b.proteccionEspecialEnElPlaneamiento = true) ∨
    (b.situacion = .sitioOConjuntoHistorico ∧ 50 ≤ b.antiguedadAnios ∧
      b.enCatalogoDeProteccionIntegral = true)

instance (b : BienHistorico) : Decidable b.cumpleLaExcepcionDeZona := by
  unfold BienHistorico.cumpleLaExcepcionDeZona
  infer_instance

/-- [LIP 4.Uno] Exención de los bienes integrantes del Patrimonio Histórico Español inscritos en el
Registro General de Bienes de Interés Cultural o en el Inventario General de Bienes Muebles, con la
excepción del párrafo segundo para los inmuebles de Zonas Arqueológicas y Sitios o Conjuntos Históricos. -/
def BienHistorico.exentoDelPatrimonioHistoricoEspanol (b : BienHistorico) : Prop :=
  b.inscritoEnRegistroEstatal ∧ b.cumpleLaExcepcionDeZona

instance (b : BienHistorico) : Decidable b.exentoDelPatrimonioHistoricoEspanol := by
  unfold BienHistorico.exentoDelPatrimonioHistoricoEspanol
  infer_instance

example : BienHistorico.exentoDelPatrimonioHistoricoEspanol
    { inscripcion := .registroGeneralBienesDeInteresCultural } := by decide
example : BienHistorico.exentoDelPatrimonioHistoricoEspanol
    { inscripcion := .inventarioGeneralBienesMuebles, situacion := .sitioOConjuntoHistorico,
      antiguedadAnios := 50, enCatalogoDeProteccionIntegral := true } := by decide
example : ¬ BienHistorico.exentoDelPatrimonioHistoricoEspanol
    { inscripcion := .inventarioGeneralBienesMuebles, situacion := .sitioOConjuntoHistorico,
      antiguedadAnios := 49, enCatalogoDeProteccionIntegral := true } := by decide
example : ¬ BienHistorico.exentoDelPatrimonioHistoricoEspanol
    { inscripcion := .registroGeneralBienesDeInteresCultural,
      situacion := .zonaArqueologica } := by decide
example : ¬ BienHistorico.exentoDelPatrimonioHistoricoEspanol
    { situacion := .fueraDeZonaOConjunto } := by decide

/-- [LIP 4.Uno] En un Sitio o Conjunto Histórico la antigüedad exigida es de cincuenta años o más: con
cuarenta y nueve años el inmueble queda fuera de la exención. -/
theorem sitioHistorico_exigeCincuentaAnios (b : BienHistorico)
    (hs : b.situacion = .sitioOConjuntoHistorico) (h : b.antiguedadAnios < 50) :
    ¬ b.exentoDelPatrimonioHistoricoEspanol := by
  intro hb
  rcases hb.2 with h1 | h2 | h3
  · exact absurd hs (by simp [h1])
  · exact absurd hs (by simp [h2.1])
  · exact absurd h3.2.1 (Nat.not_le.mpr h)

/-- [LIP 4.Uno] En una Zona Arqueológica el inmueble sólo está exento si figura como objeto de especial
protección en el planeamiento: el Registro General de Bienes de Interés Cultural por sí solo no basta. -/
theorem zonaArqueologica_exigeProteccionEnElPlaneamiento (b : BienHistorico)
    (hs : b.situacion = .zonaArqueologica) (h : b.proteccionEspecialEnElPlaneamiento = false) :
    ¬ b.exentoDelPatrimonioHistoricoEspanol := by
  intro hb
  rcases hb.2 with h1 | h2 | h3
  · exact absurd hs (by simp [h1])
  · rw [h] at h2
    exact Bool.noConfusion h2.2
  · exact absurd hs (by simp [h3.1])

/-- [LIP 4.Dos] Exención de los bienes integrantes del Patrimonio Histórico de las Comunidades Autónomas
calificados e inscritos de acuerdo con sus normas reguladoras. -/
def BienHistorico.exentoDelPatrimonioHistoricoAutonomico (b : BienHistorico) : Prop :=
  b.inscripcion = .patrimonioHistoricoAutonomico

instance (b : BienHistorico) : Decidable b.exentoDelPatrimonioHistoricoAutonomico :=
  inferInstanceAs (Decidable (_ = _))

example : BienHistorico.exentoDelPatrimonioHistoricoAutonomico
    { inscripcion := .patrimonioHistoricoAutonomico } := by decide
example : ¬ BienHistorico.exentoDelPatrimonioHistoricoAutonomico
    { inscripcion := .registroGeneralBienesDeInteresCultural } := by decide

/-- [LIP 4.Dos] La calificación autonómica y la inscripción estatal son títulos distintos de exención:
un bien calificado por la Comunidad Autónoma no necesita figurar en los registros estatales. -/
theorem patrimonioAutonomico_noRequiereRegistroEstatal (b : BienHistorico)
    (h : b.inscripcion = .patrimonioHistoricoAutonomico) :
    b.exentoDelPatrimonioHistoricoAutonomico ∧ ¬ b.inscritoEnRegistroEstatal := by
  refine ⟨h, ?_⟩
  simp [BienHistorico.inscritoEnRegistroEstatal, h]

/-- [LIP 4.Tres] Umbral de valor por debajo del cual están exentos los objetos de arte y las antigüedades:
la ley no lo fija y remite a «las cantidades que se establezcan a efectos de lo previsto en el artículo
26.4 de la Ley 16/1985, de 25 de junio, del Patrimonio Histórico Español». -/
structure UmbralObjetosDeArte where
  /-- Importe del umbral del art. 26.4 de la Ley 16/1985. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Tres] Objeto de arte o antigüedad con los datos de las exenciones del apartado tres. -/
structure ObjetoDeArteOAntiguedad where
  /-- Es una de las obras originales que el art. 19.Dos.a) llama objetos de arte. -/
  esObjetoDeArte : Bool := false
  /-- Es un bien mueble, útil u ornamental de más de cien años con las características originales
  fundamentales sin alterar (art. 19.Dos.b). -/
  esAntiguedad : Bool := false
  /-- Valor del bien. -/
  valor : Centimos := 0
  /-- Antigüedad del bien, en años. -/
  antiguedadAnios : Nat := 0
  /-- Las características originales fundamentales no se han alterado por modificaciones o reparaciones
  efectuadas durante los cien últimos años. -/
  caracteristicasOriginalesIntactas : Bool := true
  /-- Cedido por su propietario en depósito permanente por un período no inferior a tres años a museos o
  instituciones culturales sin fin de lucro para su exhibición pública. -/
  enDepositoPermanenteDeTresAnios : Bool := false
  /-- El bien se encuentra depositado en el museo o institución cultural. -/
  sigueDepositado : Bool := false
  /-- Obra propia del artista que permanece en el patrimonio del autor. -/
  obraPropiaDelAutor : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 19.Dos] Objetos de arte: pinturas, esculturas, dibujos, grabados, litografías u otros
análogos, siempre que en todos los casos se trate de obras originales. -/
def ObjetoDeArteOAntiguedad.esObjetoDeArteOriginal (o : ObjetoDeArteOAntiguedad) : Prop :=
  o.esObjetoDeArte = true

instance (o : ObjetoDeArteOAntiguedad) : Decidable o.esObjetoDeArteOriginal :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIP 19.Dos] Antigüedades: bienes muebles, útiles u ornamentales, excluidos los objetos de arte,
que tengan más de cien años de antigüedad y cuyas características originales fundamentales no hubieran
sido alteradas por modificaciones o reparaciones efectuadas durante los cien últimos años. -/
def ObjetoDeArteOAntiguedad.esAntiguedadDeMasDeCienAnios (o : ObjetoDeArteOAntiguedad) : Prop :=
  o.esAntiguedad = true ∧ 100 < o.antiguedadAnios ∧ o.caracteristicasOriginalesIntactas = true

instance (o : ObjetoDeArteOAntiguedad) : Decidable o.esAntiguedadDeMasDeCienAnios := by
  unfold ObjetoDeArteOAntiguedad.esAntiguedadDeMasDeCienAnios
  infer_instance

/-- [LIP 4.Tres] Objetos de arte y antigüedades cuyo valor es inferior al umbral del art. 26.4 de la Ley
16/1985. -/
def ObjetoDeArteOAntiguedad.exentoPorValorInferiorAlUmbral (u : UmbralObjetosDeArte)
    (o : ObjetoDeArteOAntiguedad) : Prop :=
  (o.esObjetoDeArteOriginal ∨ o.esAntiguedadDeMasDeCienAnios) ∧ o.valor < u.importe

instance (u : UmbralObjetosDeArte) (o : ObjetoDeArteOAntiguedad) :
    Decidable (o.exentoPorValorInferiorAlUmbral u) := by
  unfold ObjetoDeArteOAntiguedad.exentoPorValorInferiorAlUmbral
  infer_instance

/-- [LIP 4.Tres] Objetos de arte y antigüedades cedidos en depósito permanente por un período no
inferior a tres años a museos o instituciones culturales sin fin de lucro para su exhibición pública,
mientras se encuentren depositados. -/
def ObjetoDeArteOAntiguedad.exentoEnDepositoPermanente (o : ObjetoDeArteOAntiguedad) : Prop :=
  (o.esObjetoDeArteOriginal ∨ o.esAntiguedadDeMasDeCienAnios) ∧
    o.enDepositoPermanenteDeTresAnios = true ∧ o.sigueDepositado = true

instance (o : ObjetoDeArteOAntiguedad) : Decidable o.exentoEnDepositoPermanente := by
  unfold ObjetoDeArteOAntiguedad.exentoEnDepositoPermanente
  infer_instance

/-- [LIP 4.Tres] La obra propia de los artistas mientras permanezca en el patrimonio del autor. -/
def ObjetoDeArteOAntiguedad.exentoComoObraPropiaDelAutor (o : ObjetoDeArteOAntiguedad) : Prop :=
  o.obraPropiaDelAutor = true

instance (o : ObjetoDeArteOAntiguedad) : Decidable o.exentoComoObraPropiaDelAutor :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIP 4.Tres] Cualquiera de las tres exenciones del apartado tres: por valor inferior al umbral, por
depósito permanente o por ser obra propia del artista en el patrimonio del autor. -/
def ObjetoDeArteOAntiguedad.exentoDelApartadoTres (u : UmbralObjetosDeArte)
    (o : ObjetoDeArteOAntiguedad) : Prop :=
  o.exentoPorValorInferiorAlUmbral u ∨ o.exentoEnDepositoPermanente ∨
    o.exentoComoObraPropiaDelAutor

instance (u : UmbralObjetosDeArte) (o : ObjetoDeArteOAntiguedad) :
    Decidable (o.exentoDelApartadoTres u) := by
  unfold ObjetoDeArteOAntiguedad.exentoDelApartadoTres
  infer_instance

example : ObjetoDeArteOAntiguedad.exentoPorValorInferiorAlUmbral ⟨200000⟩
    { esObjetoDeArte := true, valor := 100000 } := by decide
example : ¬ ObjetoDeArteOAntiguedad.exentoPorValorInferiorAlUmbral ⟨200000⟩
    { esObjetoDeArte := true, valor := 200000 } := by decide
example : ObjetoDeArteOAntiguedad.exentoDelApartadoTres ⟨200000⟩
    { esAntiguedad := true, antiguedadAnios := 101 } := by decide
example : ¬ ObjetoDeArteOAntiguedad.exentoDelApartadoTres ⟨200000⟩
    { esAntiguedad := true, antiguedadAnios := 100, valor := 500000 } := by decide
example : ¬ ObjetoDeArteOAntiguedad.exentoDelApartadoTres ⟨200000⟩
    { esAntiguedad := true, antiguedadAnios := 101, valor := 500000,
      caracteristicasOriginalesIntactas := false } := by decide
example : ObjetoDeArteOAntiguedad.exentoDelApartadoTres ⟨200000⟩
    { esObjetoDeArte := true, obraPropiaDelAutor := true, valor := 900000 } := by decide
example : ¬ ObjetoDeArteOAntiguedad.exentoDelApartadoTres ⟨200000⟩
    { esObjetoDeArte := true, enDepositoPermanenteDeTresAnios := true, sigueDepositado := false,
      valor := 900000 } := by decide

/-- [LIP 19.Dos] Una antigüedad de exactamente cien años no alcanza el requisito de «más de cien
años», de modo que no entra en la exención por valor ni en la de depósito. -/
theorem antiguedad_deCienAnios_noEsAntiguedad (o : ObjetoDeArteOAntiguedad)
    (h : o.antiguedadAnios = 100) : ¬ o.esAntiguedadDeMasDeCienAnios := by
  simp [ObjetoDeArteOAntiguedad.esAntiguedadDeMasDeCienAnios, h]

/-- [LIP 4.Tres] El depósito permanente deja de dar derecho a la exención cuando el bien ya no se
encuentra depositado: la exención dura «mientras se encuentren depositados». -/
theorem deposito_cesaAlDejarDeEstarDepositado (o : ObjetoDeArteOAntiguedad)
    (h : o.sigueDepositado = false) : ¬ o.exentoEnDepositoPermanente := by
  simp [ObjetoDeArteOAntiguedad.exentoEnDepositoPermanente, h]

/-- [LIP 4.Cuatro] Clase del bien mueble a efectos del ajuar doméstico. -/
inductive ClaseDeBienMueble where
  /-- Efectos personales y del hogar, utensilios domésticos y demás bienes muebles de uso particular del
  sujeto pasivo. -/
  | efectosPersonalesYDelHogar
  /-- Joyas, pieles de carácter suntuario, vehículos, embarcaciones y aeronaves del art. 18. -/
  | bienDelArticulo18
  /-- Objetos de arte y antigüedades del art. 19. -/
  | bienDelArticulo19
  deriving Repr, DecidableEq

/-- [LIP 4.Cuatro] El ajuar doméstico está exento, con excepción de los bienes a los que se refieren los
arts. 18 y 19. -/
def ClaseDeBienMueble.exentaComoAjuarDomestico (c : ClaseDeBienMueble) : Prop :=
  c = .efectosPersonalesYDelHogar

instance (c : ClaseDeBienMueble) : Decidable c.exentaComoAjuarDomestico :=
  inferInstanceAs (Decidable (_ = _))

example : ClaseDeBienMueble.efectosPersonalesYDelHogar.exentaComoAjuarDomestico := by decide
example : ¬ ClaseDeBienMueble.bienDelArticulo18.exentaComoAjuarDomestico := by decide
example : ¬ ClaseDeBienMueble.bienDelArticulo19.exentaComoAjuarDomestico := by decide

/-- [LIP 4.Cuatro] La excepción del ajuar doméstico excluye las joyas y los vehículos del art. 18 y los
objetos de arte y antigüedades del art. 19: se computan por sus propias reglas de valoración. -/
theorem joyaYVehiculo_noSonAjuarDomestico (c : ClaseDeBienMueble)
    (h : c = .bienDelArticulo18 ∨ c = .bienDelArticulo19) : ¬ c.exentaComoAjuarDomestico := by
  rcases h with h | h <;> simp [ClaseDeBienMueble.exentaComoAjuarDomestico, h]

/-- [LIP 4.Cinco] Instrumentos de previsión social cuyos derechos de contenido económico están exentos. -/
inductive InstrumentoDePrevision where
  /-- Plan de pensiones: derechos consolidados de los partícipes y derechos económicos de los
  beneficiarios (letra a). -/
  | planDePensiones
  /-- Plan de previsión asegurado del art. 51.3 de la Ley 35/2006 (letra b). -/
  | planDePrevisionAsegurado
  /-- Plan de previsión social empresarial del art. 51.4 de la Ley 35/2006, incluidas las contribuciones
  del tomador (letra c). -/
  | planDePrevisionSocialEmpresarial
  /-- Seguro colectivo que instrumenta compromisos por pensiones conforme a la disposición adicional
  primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones (letra d). -/
  | seguroColectivoDeCompromisosPorPensiones
  /-- Seguro privado que cubre la dependencia del art. 51.5 de la Ley 35/2006 (letra e). -/
  | seguroPrivadoDeDependencia
  /-- Producto paneuropeo de pensiones individuales del Reglamento (UE) 2019/1238 (letra f). -/
  | productoPaneuropeoDePensionesIndividuales
  /-- Cualquier otro instrumento de previsión. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIP 4.Cinco] Están exentos los derechos de contenido económico de los seis instrumentos de las
letras a) a f). -/
def InstrumentoDePrevision.exento : InstrumentoDePrevision → Prop
  | .otro => False
  | _ => True

instance : DecidablePred InstrumentoDePrevision.exento := fun i => by
  cases i <;> simp only [InstrumentoDePrevision.exento] <;> infer_instance

example : InstrumentoDePrevision.planDePensiones.exento := by decide
example : InstrumentoDePrevision.productoPaneuropeoDePensionesIndividuales.exento := by decide
example : ¬ InstrumentoDePrevision.otro.exento := by decide

/-- [LIP 4.Cinco] Los seis instrumentos de las letras a) a f) están exentos y ningún otro lo está. -/
theorem instrumentosExentos_sonLosSeisDeLasLetras (i : InstrumentoDePrevision) :
    i.exento ↔ i ≠ .otro := by
  cases i <;> simp [InstrumentoDePrevision.exento]

/-- [LIP 4.Seis] Clase de derecho de propiedad intelectual o industrial. -/
inductive ClaseDePropiedad where
  /-- Propiedad intelectual. -/
  | intelectual
  /-- Propiedad industrial. -/
  | industrial
  deriving Repr, DecidableEq

/-- [LIP 4.Seis] Derecho de propiedad intelectual o industrial con los datos de la exención. -/
structure DerechoDePropiedad where
  /-- Clase del derecho. -/
  clase : ClaseDePropiedad := .intelectual
  /-- El derecho permanece en el patrimonio del autor. -/
  enElPatrimonioDelAutor : Bool := false
  /-- El derecho está afecto a actividades empresariales, lo que sólo el precepto exige para la propiedad
  industrial. -/
  afectoAActividadesEmpresariales : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 4.Seis] Están exentos los derechos derivados de la propiedad intelectual o industrial mientras
permanezcan en el patrimonio del autor y, en el caso de la propiedad industrial, no estén afectos a
actividades empresariales. -/
def DerechoDePropiedad.exento : DerechoDePropiedad → Prop
  | d =>
    d.enElPatrimonioDelAutor = true ∧
      (d.clase = .intelectual ∨ d.afectoAActividadesEmpresariales = false)

instance (d : DerechoDePropiedad) : Decidable d.exento := by
  unfold DerechoDePropiedad.exento
  infer_instance

example : DerechoDePropiedad.exento { enElPatrimonioDelAutor := true } := by decide
example : DerechoDePropiedad.exento
    { clase := .industrial, enElPatrimonioDelAutor := true } := by decide
example : ¬ DerechoDePropiedad.exento { enElPatrimonioDelAutor := false } := by decide
example : ¬ DerechoDePropiedad.exento
    { clase := .industrial, enElPatrimonioDelAutor := true,
      afectoAActividadesEmpresariales := true } := by decide

/-- [LIP 4.Seis] La propiedad intelectual que permanece en el patrimonio del autor está exenta sin que
importe su afectación a una actividad empresarial. -/
theorem propiedadIntelectual_sigueExenta (d : DerechoDePropiedad)
    (hc : d.clase = .intelectual) (ha : d.enElPatrimonioDelAutor = true) : d.exento :=
  ⟨ha, Or.inl hc⟩

/-- [LIP 4.Seis] La misma afectación a una actividad empresarial excluye, en cambio, la exención de la
propiedad industrial que permanece en el patrimonio del autor. -/
theorem propiedadIndustrialAfecta_noExenta (d : DerechoDePropiedad)
    (hc : d.clase = .industrial) (haf : d.afectoAActividadesEmpresariales = true) : ¬ d.exento := by
  rintro ⟨-, h | h⟩
  · rw [hc] at h
    exact absurd h (by decide)
  · rw [haf] at h
    exact Bool.noConfusion h

/-- [LIP 4.Siete] Exención de los valores cuyos rendimientos están exentos en virtud del art. 13 de la Ley
del Impuesto sobre la Renta de no Residentes: el modelo recibe como dato la calificación que ese
precepto hace de los rendimientos. -/
structure ValoresConRendimientosExentos where
  /-- Los rendimientos del valor están exentos conforme al art. 13 de la Ley del Impuesto sobre la Renta
  de no Residentes. -/
  rendimientosExentosConformeAlArt13LIRNR : Bool := false
  /-- Valor del conjunto de los valores. -/
  valor : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Siete] Los valores con rendimientos exentos del art. 13 de la Ley del Impuesto sobre la Renta
de no Residentes están exentos. -/
def ValoresConRendimientosExentos.exento (v : ValoresConRendimientosExentos) : Prop :=
  v.rendimientosExentosConformeAlArt13LIRNR = true

instance (v : ValoresConRendimientosExentos) : Decidable v.exento :=
  inferInstanceAs (Decidable (_ = true))

example : ValoresConRendimientosExentos.exento
    { rendimientosExentosConformeAlArt13LIRNR := true } := by decide
example : ¬ ValoresConRendimientosExentos.exento { valor := 1000000 } := by decide

/-- [LIP 4.Siete] La exención alcanza al valor del instrumento, no a sus rendimientos: la ley remite a la
calificación del art. 13 de la Ley del Impuesto sobre la Renta de no Residentes. -/
theorem valoresExentos_seComputanPorCero (v : ValoresConRendimientosExentos) (h : v.exento) :
    (if v.exento then 0 else v.valor) = 0 := by
  simp [h]

/-! ## Artículo 4.Ocho: la exención de la empresa familiar -/

/-- [LIP 4.Ocho.Uno] Actividad empresarial o profesional del sujeto pasivo. -/
structure ActividadEmpresarialOProfesional where
  /-- La actividad se ejerce de forma habitual, personal y directa por el sujeto pasivo. -/
  habitualPersonalYDirecta : Bool := false
  /-- La actividad constituye la principal fuente de renta del sujeto pasivo. -/
  principalFuenteDeRenta : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Uno] Requisitos del párrafo primero: actividad ejercida de forma habitual, personal y
directa, y principal fuente de renta del sujeto pasivo. -/
def ActividadEmpresarialOProfesional.cumpleLosRequisitos
    (a : ActividadEmpresarialOProfesional) : Prop :=
  a.habitualPersonalYDirecta = true ∧ a.principalFuenteDeRenta = true

instance (a : ActividadEmpresarialOProfesional) : Decidable a.cumpleLosRequisitos := by
  unfold ActividadEmpresarialOProfesional.cumpleLosRequisitos
  infer_instance

example : ActividadEmpresarialOProfesional.cumpleLosRequisitos
    { habitualPersonalYDirecta := true, principalFuenteDeRenta := true } := by decide
example : ¬ ActividadEmpresarialOProfesional.cumpleLosRequisitos
    { habitualPersonalYDirecta := true } := by decide
example : ¬ ActividadEmpresarialOProfesional.cumpleLosRequisitos
    { principalFuenteDeRenta := true } := by decide

/-- [LIP 4.Ocho.Uno] Bienes y derechos comunes a ambos cónyuges utilizados en la actividad empresarial o
profesional de cualquiera de ellos. El párrafo segundo exige que se cumplan los requisitos del párrafo
primero, que son los de la actividad del cónyuge que la ejerce. -/
structure BienesComunesEnLaActividad where
  /-- Actividad del cónyuge que utiliza los bienes comunes. -/
  actividadDelConyuge : ActividadEmpresarialOProfesional := {}
  deriving Repr

/-- [LIP 4.Ocho.Uno] Los bienes comunes a ambos cónyuges están exentos cuando se cumplen los requisitos
del párrafo primero para la actividad del cónyuge que los utiliza. -/
def BienesComunesEnLaActividad.exentos (b : BienesComunesEnLaActividad) : Prop :=
  b.actividadDelConyuge.cumpleLosRequisitos

instance (b : BienesComunesEnLaActividad) : Decidable b.exentos :=
  inferInstanceAs (Decidable b.actividadDelConyuge.cumpleLosRequisitos)

example : BienesComunesEnLaActividad.exentos
    { actividadDelConyuge :=
        { habitualPersonalYDirecta := true, principalFuenteDeRenta := true } } := by decide
example : ¬ BienesComunesEnLaActividad.exentos
    { actividadDelConyuge := { habitualPersonalYDirecta := true } } := by decide

/-- [LIP 4.Ocho.Uno] La exención de los bienes comunes exige los mismos requisitos que la de los
bienes privativos: no basta con que los bienes se usen en la actividad de un cónyuge si esa actividad
no se ejerce de forma habitual, personal y directa o no constituye su principal fuente de renta. -/
theorem bienesComunes_mismosRequisitos (b : BienesComunesEnLaActividad)
    (h : b.actividadDelConyuge.habitualPersonalYDirecta = false ∨
      b.actividadDelConyuge.principalFuenteDeRenta = false) : ¬ b.exentos := by
  rintro ⟨h1, h2⟩
  rcases h with h | h
  · rw [h] at h1
    exact Bool.noConfusion h1
  · rw [h] at h2
    exact Bool.noConfusion h2

/-- [LIP 4.Ocho.Dos] Datos contables de la entidad a efectos de decidir si su actividad principal es
la gestión de un patrimonio mobiliario o inmobiliario. -/
structure Entidad where
  /-- Valor del activo según la contabilidad. -/
  activo : Centimos := 0
  /-- Parte del activo constituida por valores, una vez aplicadas las exclusiones del número 1.º. -/
  activoEnValores : Centimos := 0
  /-- Parte del activo no afecta a actividades económicas. -/
  activoNoAfecto : Centimos := 0
  /-- Días del ejercicio social en los que concurre alguna de las dos condiciones. -/
  diasEnQueConcurre : Nat := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Dos] Una entidad gestiona un patrimonio mobiliario o inmobiliario, y por lo tanto no
realiza una actividad económica, cuando durante más de noventa días del ejercicio social más de la mitad
de su activo está constituido por valores o más de la mitad no está afecto a actividades económicas. -/
def Entidad.gestionaUnPatrimonio (e : Entidad) : Prop :=
  90 < e.diasEnQueConcurre ∧ (e.activo < e.activoEnValores * 2 ∨ e.activo < e.activoNoAfecto * 2)

instance (e : Entidad) : Decidable e.gestionaUnPatrimonio := by
  unfold Entidad.gestionaUnPatrimonio
  infer_instance

/-- [LIP 4.Ocho.Dos] La entidad no tiene por actividad principal la gestión de un patrimonio
mobiliario o inmobiliario. -/
def Entidad.noEsPatrimonial (e : Entidad) : Prop :=
  ¬ e.gestionaUnPatrimonio

instance (e : Entidad) : Decidable e.noEsPatrimonial :=
  inferInstanceAs (Decidable (¬ e.gestionaUnPatrimonio))

example : ¬ Entidad.noEsPatrimonial
    { activo := 1000000, activoEnValores := 600000, diasEnQueConcurre := 91 } := by decide
example : Entidad.noEsPatrimonial
    { activo := 1000000, activoEnValores := 500000, diasEnQueConcurre := 400 } := by decide
example : Entidad.noEsPatrimonial
    { activo := 1000000, activoEnValores := 600000, diasEnQueConcurre := 90 } := by decide
example : ¬ Entidad.noEsPatrimonial
    { activo := 1000000, activoNoAfecto := 600000, diasEnQueConcurre := 365 } := by decide

/-- [LIP 4.Ocho.Dos] La condición de los noventa días es un requisito temporal propio: una entidad con
más de la mitad del activo en valores que sólo concurre durante noventa días no se considera patrimonial,
porque el precepto exige «más de 90 días». -/
theorem noventaDias_noBasta (e : Entidad) (h : e.diasEnQueConcurre = 90) :
    e.noEsPatrimonial := by
  intro hg
  unfold Entidad.gestionaUnPatrimonio at hg
  rw [h] at hg
  exact absurd hg.1 (Nat.lt_irrefl 90)

/-- [LIP 4.Ocho.Dos] «Más de la mitad» es una fracción estricta: exactamente la mitad del activo en
valores no convierte a la entidad en patrimonial. -/
theorem mitadExacta_noEsMitad (e : Entidad) (h : e.activoEnValores * 2 = e.activo)
    (hn : ¬ e.activo < e.activoNoAfecto * 2) : e.noEsPatrimonial := by
  intro hg
  unfold Entidad.gestionaUnPatrimonio at hg
  rcases hg.2 with hv | hn'
  · rw [h] at hv
    exact absurd hv (Nat.lt_irrefl e.activo)
  · exact hn hn'

/-- [LIP 4.Ocho.Dos] Porcentajes de participación en el capital de la entidad, en puntos básicos. -/
structure Participacion where
  /-- Porcentaje del sujeto pasivo computado de forma individual (el 5 por 100 son 500 puntos básicos). -/
  individualPB : PuntosBasicos := 0
  /-- Porcentaje conjunto con el cónyuge, ascendientes, descendientes o colaterales de segundo grado (el
  20 por 100 son 2000 puntos básicos). -/
  grupoFamiliarPB : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Dos] La participación del sujeto pasivo en el capital de la entidad es al menos del 5
por 100 computado de forma individual, o del 20 por 100 conjuntamente con el cónyuge, ascendientes,
descendientes o colaterales de segundo grado. -/
def Participacion.esSuficiente (p : Participacion) : Prop :=
  500 ≤ p.individualPB ∨ 2000 ≤ p.grupoFamiliarPB

instance (p : Participacion) : Decidable p.esSuficiente := by
  unfold Participacion.esSuficiente
  infer_instance

example : Participacion.esSuficiente { individualPB := 500 } := by decide
example : ¬ Participacion.esSuficiente { individualPB := 499 } := by decide
example : Participacion.esSuficiente { individualPB := 100, grupoFamiliarPB := 2000 } := by decide
example : ¬ Participacion.esSuficiente { individualPB := 499, grupoFamiliarPB := 1999 } := by decide

/-- [LIP 4.Ocho.Dos] El 20 por 100 del grupo de parentesco no suple al 5 por 100 individual cuando no
se alcanza ninguno de los dos: un 4 por 100 propio y un 16 por 100 con el cónyuge no abren la exención. -/
theorem participacion_grupoNoSuma (p : Participacion) (hi : p.individualPB < 500)
    (hg : p.grupoFamiliarPB < 2000) : ¬ p.esSuficiente := by
  rintro (h | h)
  · exact absurd h (by have := Nat.not_le.mpr hi; exact this)
  · exact absurd h (by have := Nat.not_le.mpr hg; exact this)

/-- [LIP 4.Ocho.Dos] Funciones de dirección y remuneración del sujeto pasivo en la entidad. -/
structure Direccion where
  /-- El sujeto pasivo ejerce efectivamente funciones de dirección en la entidad. -/
  ejerceFuncionesDeDireccion : Bool := false
  /-- Remuneración percibida por el ejercicio de esas funciones. -/
  remuneracion : Centimos := 0
  /-- Total de los rendimientos empresariales, profesionales y de trabajo personal. -/
  rendimientosEmpresarialesProfesionalesYDeTrabajo : Centimos := 0
  /-- Rendimientos de la actividad empresarial del art. 4.Ocho.Uno, que no se computan entre los
  anteriores. -/
  rendimientosDelNumeroUno : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Dos] Base de comparación de la remuneración: los rendimientos empresariales,
profesionales y de trabajo personal, sin los de la actividad del número uno. -/
def Direccion.rendimientosComputables (d : Direccion) : Centimos :=
  d.rendimientosEmpresarialesProfesionalesYDeTrabajo - d.rendimientosDelNumeroUno

/-- [LIP 4.Ocho.Dos] La remuneración por las funciones de dirección representa más del 50 por 100 de
la totalidad de los rendimientos empresariales, profesionales y de trabajo personal computables. -/
def Direccion.remuneracionSuperaLaMitad (d : Direccion) : Prop :=
  d.remuneracion * 2 > d.rendimientosComputables

instance (d : Direccion) : Decidable d.remuneracionSuperaLaMitad :=
  inferInstanceAs (Decidable (_ > _))

/-- [LIP 4.Ocho.Dos] El sujeto pasivo ejerce efectivamente funciones de dirección y percibe por ello
una remuneración que representa más del 50 por 100 de los rendimientos computables. -/
def Direccion.cumpleLosRequisitos (d : Direccion) : Prop :=
  d.ejerceFuncionesDeDireccion = true ∧ d.remuneracionSuperaLaMitad

instance (d : Direccion) : Decidable d.cumpleLosRequisitos := by
  unfold Direccion.cumpleLosRequisitos
  infer_instance

example : Direccion.cumpleLosRequisitos
    { ejerceFuncionesDeDireccion := true, remuneracion := 6000000,
      rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } := by decide
example : ¬ Direccion.cumpleLosRequisitos
    { ejerceFuncionesDeDireccion := true, remuneracion := 5000000,
      rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } := by decide
example : ¬ Direccion.cumpleLosRequisitos
    { remuneracion := 6000000, rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } := by decide
example : Direccion.rendimientosComputables
    { rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000,
      rendimientosDelNumeroUno := 4000000 } = 6000000 := by decide

/-- [LIP 4.Ocho.Dos] «Más del 50 por 100» excluye la mitad exacta: una remuneración de 250.000 € sobre
unos rendimientos computables de 500.000 € no cumple el requisito. -/
theorem remuneracion_mitadExacta_noBasta (d : Direccion)
    (h : d.remuneracion * 2 = d.rendimientosComputables) : ¬ d.remuneracionSuperaLaMitad := by
  unfold Direccion.remuneracionSuperaLaMitad
  rw [h]
  exact Nat.lt_irrefl _

/-- [LIP 4.Ocho.Dos] Los rendimientos de la actividad del número uno se restan de la base de
comparación: sin esa exclusión, una remuneración de 60.000 € sobre 100.000 € cumpliría el requisito y con
ella no lo cumple. -/
theorem exclusionDelNumeroUno_minoraLaBase (d : Direccion)
    (ha : 0 < d.rendimientosEmpresarialesProfesionalesYDeTrabajo)
    (hd : 0 < d.rendimientosDelNumeroUno) :
    d.rendimientosComputables < d.rendimientosEmpresarialesProfesionalesYDeTrabajo := by
  unfold Direccion.rendimientosComputables
  exact Nat.sub_lt ha hd

/-- [LIP 4.Ocho.Dos] Una participación en una entidad con los datos de los tres requisitos. -/
structure ParticipacionEnEntidad where
  /-- Datos contables de la entidad (letra a). -/
  entidad : Entidad := {}
  /-- Porcentajes de participación (letra b). -/
  participacion : Participacion := {}
  /-- Funciones de dirección y remuneración (letra c). -/
  direccion : Direccion := {}
  deriving Repr

/-- [LIP 4.Ocho.Dos] La plena propiedad, la nuda propiedad y el derecho de usufructo vitalicio sobre las
participaciones en entidades están exentos cuando la entidad no es patrimonial, la participación alcanza
el 5 por 100 individual o el 20 por 100 del grupo familiar y el sujeto pasivo ejerce funciones de
dirección con la remuneración exigida. -/
def ParticipacionEnEntidad.exenta (p : ParticipacionEnEntidad) : Prop :=
  p.entidad.noEsPatrimonial ∧ p.participacion.esSuficiente ∧ p.direccion.cumpleLosRequisitos

instance (p : ParticipacionEnEntidad) : Decidable p.exenta := by
  unfold ParticipacionEnEntidad.exenta
  infer_instance

example : ParticipacionEnEntidad.exenta
    { entidad := { activo := 1000000, activoEnValores := 400000, diasEnQueConcurre := 365 },
      participacion := { individualPB := 500 },
      direccion := { ejerceFuncionesDeDireccion := true, remuneracion := 6000000,
                     rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } } := by decide
example : ¬ ParticipacionEnEntidad.exenta
    { entidad := { activo := 1000000, activoEnValores := 600000, diasEnQueConcurre := 365 },
      participacion := { individualPB := 500 },
      direccion := { ejerceFuncionesDeDireccion := true, remuneracion := 6000000,
                     rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } } := by decide
example : ¬ ParticipacionEnEntidad.exenta
    { entidad := { activo := 1000000, activoEnValores := 400000, diasEnQueConcurre := 365 },
      participacion := { individualPB := 500 },
      direccion := { ejerceFuncionesDeDireccion := true, remuneracion := 5000000,
                     rendimientosEmpresarialesProfesionalesYDeTrabajo := 10000000 } } := by decide

/-- [LIP 4.Ocho.Dos] Las tres condiciones del número dos son conjuntas: que la entidad no sea patrimonial
no basta si falta la participación o la dirección. -/
theorem faltaCualquieraDeLosTres_noHayExencion (p : ParticipacionEnEntidad)
    (h : ¬ p.entidad.noEsPatrimonial ∨ ¬ p.participacion.esSuficiente ∨
      ¬ p.direccion.cumpleLosRequisitos) : ¬ p.exenta := by
  rintro ⟨h1, h2, h3⟩
  rcases h with h | h | h
  · exact h h1
  · exact h h2
  · exact h h3

/-- [LIP 4.Ocho.Dos] Grupo de parentesco del sujeto pasivo con las funciones de dirección y la
remuneración de cada uno de sus miembros. -/
structure MiembroDelGrupoFamiliar where
  /-- Porcentaje de participación del miembro en el capital de la entidad, en puntos básicos. -/
  participacionPB : PuntosBasicos := 0
  /-- El miembro ejerce efectivamente funciones de dirección en la entidad. -/
  ejerceFuncionesDeDireccion : Bool := false
  /-- Remuneración del miembro por las funciones de dirección. -/
  remuneracion : Centimos := 0
  /-- Rendimientos computables del miembro conforme al art. 4.Ocho.Dos.c). -/
  rendimientosComputables : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Dos] El miembro del grupo cumple los requisitos de dirección y remuneración. -/
def MiembroDelGrupoFamiliar.cumpleLaDireccion (m : MiembroDelGrupoFamiliar) : Prop :=
  m.ejerceFuncionesDeDireccion = true ∧ m.remuneracion * 2 > m.rendimientosComputables

instance (m : MiembroDelGrupoFamiliar) : Decidable m.cumpleLaDireccion := by
  unfold MiembroDelGrupoFamiliar.cumpleLaDireccion
  infer_instance

/-- [LIP 4.Ocho.Dos] Al menos uno de los miembros del grupo de parentesco cumple las funciones de
dirección y las remuneraciones derivadas de las mismas. -/
def alMenosUnoCumpleLaDireccion (ms : List MiembroDelGrupoFamiliar) : Prop :=
  ∃ m ∈ ms, m.cumpleLaDireccion

instance (ms : List MiembroDelGrupoFamiliar) : Decidable (alMenosUnoCumpleLaDireccion ms) :=
  inferInstanceAs (Decidable (∃ m ∈ ms, m.cumpleLaDireccion))

/-- Miembro del grupo con el 10 por 100 de la entidad, funciones de dirección y una remuneración de
60.000 € sobre 100.000 € de rendimientos computables. -/
def miembroQueDirige : MiembroDelGrupoFamiliar :=
  { participacionPB := 1000, ejerceFuncionesDeDireccion := true, remuneracion := 6000000,
    rendimientosComputables := 10000000 }

/-- Miembro del grupo con el 10 por 100 de la entidad, sin funciones de dirección. -/
def miembroQueNoDirige : MiembroDelGrupoFamiliar :=
  { participacionPB := 1000 }

example : alMenosUnoCumpleLaDireccion [miembroQueNoDirige, miembroQueDirige] := by decide
example : ¬ alMenosUnoCumpleLaDireccion [miembroQueNoDirige] := by decide
example : ¬ alMenosUnoCumpleLaDireccion [] := by decide

/-- [LIP 4.Ocho.Dos] Cuando la participación es conjunta con personas del grupo de parentesco, el
requisito de dirección y remuneración no se exige a cada uno de sus miembros: basta con que uno de ellos
ejerza las funciones de dirección y perciba por ello más del 50 por 100 de sus rendimientos computables,
aunque los demás no las ejerzan. -/
theorem bastaUnoDelGrupoParaTodos (ms : List MiembroDelGrupoFamiliar) (d : MiembroDelGrupoFamiliar)
    (hd : d ∈ ms) (hdir : d.ejerceFuncionesDeDireccion = true)
    (hrem : d.rendimientosComputables < d.remuneracion * 2) : alMenosUnoCumpleLaDireccion ms :=
  ⟨d, hd, hdir, hrem⟩

/-- [LIP 4.Ocho.Dos] Proporción de la participación que corresponde a los activos
necesarios para el ejercicio de la actividad empresarial o profesional, minorados en el importe de las
deudas derivadas de la misma, sobre el valor del patrimonio neto de la entidad. -/
structure ProporcionDeActividad where
  /-- Activos necesarios para el ejercicio de la actividad empresarial o profesional. -/
  activosNecesarios : Centimos := 0
  /-- Deudas derivadas de la misma actividad. -/
  deudasDeLaActividad : Centimos := 0
  /-- Valor del patrimonio neto de la entidad. -/
  patrimonioNetoDeLaEntidad : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 4.Ocho.Dos] Activos necesarios minorados en las deudas derivadas de la misma
actividad. -/
def ProporcionDeActividad.activoNeto (p : ProporcionDeActividad) : Centimos :=
  p.activosNecesarios - p.deudasDeLaActividad

/-- [LIP 4.Ocho.Dos] Parte del valor de las participaciones que la exención alcanza: la
que corresponde a la proporción entre el activo neto de la actividad y el patrimonio neto de la entidad.
Si el patrimonio neto es cero la proporción no existe y no hay parte exenta. -/
def ProporcionDeActividad.valorExento (p : ProporcionDeActividad) (valorDeLaParticipacion : Centimos) :
    Centimos :=
  if p.patrimonioNetoDeLaEntidad = 0 then 0
  else valorDeLaParticipacion * p.activoNeto / p.patrimonioNetoDeLaEntidad

example : ProporcionDeActividad.valorExento
    { activosNecesarios := 1000000, deudasDeLaActividad := 200000, patrimonioNetoDeLaEntidad := 1000000 }
    (euros 500000) = euros 400000 := by decide
example : ProporcionDeActividad.valorExento
    { activosNecesarios := 500000, deudasDeLaActividad := 0, patrimonioNetoDeLaEntidad := 1000000 }
    (euros 200000) = euros 100000 := by decide
example : ProporcionDeActividad.valorExento
    { activosNecesarios := 500000, deudasDeLaActividad := 0, patrimonioNetoDeLaEntidad := 0 }
    (euros 200000) = 0 := by decide

/-- [LIP 4.Ocho.Dos] Cuando todos los activos de la entidad son necesarios para la
actividad y no hay deudas derivadas de ella, la exención alcanza a la totalidad del valor de las
participaciones. -/
theorem proporcionTotal_eximeTodoElValor (v : Centimos) (p : ProporcionDeActividad)
    (hp : p.patrimonioNetoDeLaEntidad = p.activosNecesarios) (hd : p.deudasDeLaActividad = 0)
    (h : p.patrimonioNetoDeLaEntidad ≠ 0) : p.valorExento v = v := by
  have hn : v * p.activoNeto / p.patrimonioNetoDeLaEntidad = v := by
    rw [ProporcionDeActividad.activoNeto, hd, Nat.sub_zero, ← hp]
    exact Nat.mul_div_cancel v (Nat.pos_of_ne_zero h)
  simp [ProporcionDeActividad.valorExento, h, hn]

/-- [LIP 4.Ocho.Dos] Una proporción mayor de activo afecto nunca reduce la parte exenta:
es monótona en los activos necesarios. -/
theorem masActivoNecesario_noReduceLaParteExenta (v a1 a2 d n : Centimos) (h : a1 ≤ a2) :
    v * (a1 - d) / n ≤ v * (a2 - d) / n :=
  Nat.div_le_div_right (Nat.mul_le_mul_left v (Nat.sub_le_sub_right h d))

/-! ## Artículo 4.Nueve: la vivienda habitual -/

/-- [LIP 4.Nueve] Límite máximo de la exención de la vivienda habitual: 300.000 euros. -/
def LimiteViviendaHabitual : Centimos := euros 300000

/-- [LIP 4.Nueve] Vivienda habitual del contribuyente, con su valor y la cuota de titularidad del sujeto
pasivo conforme al art. 7. -/
structure ViviendaHabitual where
  /-- Valor total de la vivienda. -/
  valorTotal : Centimos := 0
  /-- Cuota del sujeto pasivo en la vivienda, en puntos básicos: el 100 % son 10000. -/
  cuotaDelSujetoPB : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LIP 4.Nueve] Importe exento de la vivienda habitual: la parte del valor que corresponde al sujeto
pasivo, con el máximo de 300.000 euros. El criterio decide si el máximo se aplica a su cuota o al conjunto
de la vivienda. -/
def ViviendaHabitual.valorExento (v : ViviendaHabitual) (c : Criterios := {}) : Centimos :=
  let deLaCuotaDelSujeto := aplicarPuntosBasicos v.valorTotal v.cuotaDelSujetoPB
  if c.viviendaHabitualExentaPorSujetoPasivo then
    minCentimos deLaCuotaDelSujeto LimiteViviendaHabitual
  else minCentimos deLaCuotaDelSujeto (aplicarPuntosBasicos LimiteViviendaHabitual v.cuotaDelSujetoPB)

example : LimiteViviendaHabitual = 30000000 := by decide
example : ViviendaHabitual.valorExento { valorTotal := euros 200000 } = euros 200000 := by decide
example : ViviendaHabitual.valorExento { valorTotal := euros 500000 } = euros 300000 := by decide
example : ViviendaHabitual.valorExento { valorTotal := euros 300000 } = euros 300000 := by decide

/-- [LIP 4.Nueve] Una vivienda habitual de 600.000 € en gananciales: con la lectura por sujeto pasivo
cada cónyuge exime 300.000 €; con la lectura por vivienda cada uno exime la mitad de esos 300.000 €. -/
theorem viviendaGanancial_dependeDelCriterio :
    ViviendaHabitual.valorExento
        { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 } { viviendaHabitualExentaPorSujetoPasivo := true }
      = euros 300000 ∧
    ViviendaHabitual.valorExento
        { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 } { viviendaHabitualExentaPorSujetoPasivo := false }
      = euros 150000 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 4.Nueve] La exención nunca supera el valor de la cuota del sujeto pasivo ni los 300.000 €. -/
theorem viviendaHabitual_noExcedeElValor (v : ViviendaHabitual) (c : Criterios) :
    v.valorExento c ≤ aplicarPuntosBasicos v.valorTotal v.cuotaDelSujetoPB := by
  unfold ViviendaHabitual.valorExento
  split
  · exact minCentimos_le_izq _ _
  · exact minCentimos_le_izq _ _

/-! ## Artículos 5 a 8: sujeto pasivo, representantes y atribución de patrimonios -/

/-- [LIP 5.Uno] Forma de sujeción al impuesto. -/
inductive Obligacion where
  /-- Obligación personal: residencia habitual en territorio español (art. 5.Uno.a). -/
  | personal
  /-- Obligación real: bienes y derechos situados, ejercitables o exigibles en España (art. 5.Uno.b). -/
  | real
  /-- No hay sujeción: ni residencia en España ni bienes situados en ella. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIP 5.Uno] [LIP 5.Uno] Datos de la sujeción al impuesto. -/
structure SujetoPasivo where
  /-- Tiene su residencia habitual en territorio español. -/
  residenteHabitualEnEspana : Bool := false
  /-- Residente que pasa a tener su residencia en otro país y opta por seguir tributando por obligación
  personal, presentando la declaración por obligación personal en el primer ejercicio en que dejó de ser
  residente. -/
  optaPorObligacionPersonal : Bool := false
  /-- Es titular de bienes o derechos situados, ejercitables o exigibles en territorio español. -/
  bienesEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 5.Uno] Forma de sujeción: obligación personal por residencia habitual o por la opción de seguir
tributando por obligación personal; obligación real por los bienes situados en España; y ninguna en los
demás casos. -/
def SujetoPasivo.obligacion (s : SujetoPasivo) : Obligacion :=
  if s.residenteHabitualEnEspana || s.optaPorObligacionPersonal then .personal
  else if s.bienesEnEspana then .real
  else .ninguna

example : SujetoPasivo.obligacion { residenteHabitualEnEspana := true } = .personal := by decide
example : SujetoPasivo.obligacion { optaPorObligacionPersonal := true } = .personal := by decide
example : SujetoPasivo.obligacion { bienesEnEspana := true } = .real := by decide
example : SujetoPasivo.obligacion { } = .ninguna := by decide

/-- [LIP 5.Uno] Quien tiene su residencia habitual en España tributa por obligación personal aunque no
tenga bienes en España: el impuesto se exige por la totalidad de su patrimonio neto. -/
theorem residente_tributaPorObligacionPersonal (s : SujetoPasivo)
    (h : s.residenteHabitualEnEspana = true) : s.obligacion = .personal := by
  simp [SujetoPasivo.obligacion, h]

/-- [LIP 5.Uno] Quien no es residente ni ha optado por la obligación personal sólo tributa si tiene
bienes o derechos en España, y lo hace por obligación real. -/
theorem noResidenteConBienes_tributaPorObligacionReal (s : SujetoPasivo)
    (hr : s.residenteHabitualEnEspana = false) (ho : s.optaPorObligacionPersonal = false)
    (hb : s.bienesEnEspana = true) : s.obligacion = .real := by
  simp [SujetoPasivo.obligacion, hr, ho, hb]

/-- [LIP 1] [LIP 5.Uno] Elemento patrimonial del sujeto pasivo con su localización. -/
structure ElementoPatrimonial where
  /-- Valor del bien o derecho. -/
  valor : Centimos := 0
  /-- Cargas y gravámenes de naturaleza real que disminuyen su valor. -/
  cargasReales : Centimos := 0
  /-- Está situado, puede ejercitarse o ha de cumplirse en territorio español. -/
  enEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 9.Uno] [LIP 9.Dos] Base imponible por obligación personal: el valor de todos los bienes y
derechos, con independencia del lugar donde se encuentren situados, menos las cargas reales y las deudas
personales. -/
def baseImponiblePorObligacionPersonal (es : List ElementoPatrimonial) (deudas : Centimos) : Saldo :=
  (sumaCentimos (es.map (·.valor)) : Saldo) -
    ((sumaCentimos (es.map (·.cargasReales)) + deudas : Centimos) : Saldo)

/-- [LIP 9.Uno] [LIP 9.Cuatro] Base imponible por obligación real: sólo los bienes y derechos que radican
en España, las cargas que los afectan y las deudas por capitales invertidos en ellos. -/
def baseImponiblePorObligacionReal (es : List ElementoPatrimonial) (deudasEnEspana : Centimos) : Saldo :=
  let enEspana := es.filter (·.enEspana)
  (sumaCentimos (enEspana.map (·.valor)) : Saldo) -
    ((sumaCentimos (enEspana.map (·.cargasReales)) + deudasEnEspana : Centimos) : Saldo)

/-- Un bien en España de 500.000 € y otro en el extranjero de 200.000 €, sin cargas ni deudas. -/
def patrimonioConBienEnElExtranjero : List ElementoPatrimonial :=
  [ { valor := euros 500000, enEspana := true }, { valor := euros 200000, enEspana := false } ]

example : baseImponiblePorObligacionPersonal patrimonioConBienEnElExtranjero 0 = 70000000 := by decide
example : baseImponiblePorObligacionReal patrimonioConBienEnElExtranjero 0 = 50000000 := by decide
example : baseImponiblePorObligacionReal [] 0 = 0 := by decide

/-- [LIP 5.Uno] Cuando todo el patrimonio del sujeto pasivo está situado en España, la base imponible
de la obligación personal y la de la obligación real coinciden: el impuesto se exige «por la totalidad de
su patrimonio neto con independencia del lugar donde se encuentren situados los bienes», de modo que la
diferencia entre las dos bases sólo puede venir de los bienes del exterior. -/
theorem sinBienesEnElExtranjero_lasDosBasesCoinciden (es : List ElementoPatrimonial)
    (h : ∀ e ∈ es, e.enEspana = true) (deudas : Centimos) :
    baseImponiblePorObligacionReal es deudas = baseImponiblePorObligacionPersonal es deudas := by
  unfold baseImponiblePorObligacionReal baseImponiblePorObligacionPersonal
  rw [List.filter_eq_self.mpr h]

/-- [LIP 5.Uno] Con obligación real los bienes situados fuera de España no se computan: añadirlos no
altera la base imponible. -/
theorem obligacionReal_ignoraLosBienesDelExterior (es : List ElementoPatrimonial)
    (e : ElementoPatrimonial) (h : e.enEspana = false) (deudas : Centimos) :
    baseImponiblePorObligacionReal (es ++ [e]) deudas = baseImponiblePorObligacionReal es deudas := by
  unfold baseImponiblePorObligacionReal
  rw [List.filter_append]
  have hf : [e].filter (·.enEspana) = [] := by simp [h]
  rw [hf, List.append_nil]

/-- [LIP 5.Uno] Valores representativos de la participación en fondos propios de
entidades no negociados en mercados organizados, con el porcentaje de su activo constituido por bienes
inmuebles situados en España. -/
structure ValoresDeEntidad where
  /-- Los valores se negocian en un mercado organizado. -/
  negociadosEnMercadoOrganizado : Bool := false
  /-- Porcentaje del activo constituido, de forma directa o indirecta, por bienes inmuebles situados en
  territorio español, en puntos básicos (el 50 por 100 son 5000). -/
  activoInmobiliarioEnEspanaPB : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LIP 5.Uno] Se consideran situados en territorio español los valores de entidades
no negociadas cuyo activo esté constituido en al menos el 50 por 100 por bienes inmuebles situados en
España. -/
def ValoresDeEntidad.seConsideranSituadosEnEspana (v : ValoresDeEntidad) : Prop :=
  v.negociadosEnMercadoOrganizado = false ∧ 5000 ≤ v.activoInmobiliarioEnEspanaPB

instance (v : ValoresDeEntidad) : Decidable v.seConsideranSituadosEnEspana := by
  unfold ValoresDeEntidad.seConsideranSituadosEnEspana
  infer_instance

example : ValoresDeEntidad.seConsideranSituadosEnEspana { activoInmobiliarioEnEspanaPB := 5000 } := by decide
example : ValoresDeEntidad.seConsideranSituadosEnEspana { activoInmobiliarioEnEspanaPB := 10000 } := by decide
example : ¬ ValoresDeEntidad.seConsideranSituadosEnEspana { activoInmobiliarioEnEspanaPB := 4999 } := by decide
example : ¬ ValoresDeEntidad.seConsideranSituadosEnEspana
    { negociadosEnMercadoOrganizado := true, activoInmobiliarioEnEspanaPB := 10000 } := by decide

/-- [LIP 5.Uno] El umbral del 50 por 100 es un mínimo que se alcanza con la mitad
exacta del activo en inmuebles españoles; por debajo de esa mitad los valores no se entienden situados en
España. -/
theorem valoresConMenosDeLaMitad_noEstanEnEspana (v : ValoresDeEntidad)
    (h : v.activoInmobiliarioEnEspanaPB < 5000) : ¬ v.seConsideranSituadosEnEspana := by
  rintro ⟨-, hle⟩
  exact absurd hle (Nat.not_le.mpr h)

/-- [LIP 5.Dos] La residencia habitual se determina con los criterios de las normas del Impuesto sobre la
Renta de las Personas Físicas: el modelo recibe como dato la calificación que esas normas hacen del
sujeto. -/
structure ResidenciaHabitual where
  /-- Las normas del IRPF consideran al sujeto residente habitual en territorio español. -/
  residenteSegunElIRPF : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 5.Dos] La residencia habitual a efectos de este impuesto es la que resulta de las normas del
IRPF. -/
def ResidenciaHabitual.esResidente (r : ResidenciaHabitual) : Prop := r.residenteSegunElIRPF = true

instance (r : ResidenciaHabitual) : Decidable r.esResidente :=
  inferInstanceAs (Decidable (_ = true))

example : ResidenciaHabitual.esResidente { residenteSegunElIRPF := true } := by decide
example : ¬ ResidenciaHabitual.esResidente { } := by decide

/-- [LIP 5.Tres] Representante o funcionario del Estado español en el extranjero, o de organismos,
instituciones o Estado extranjeros en España, que queda sujeto por obligación personal o real con las
mismas circunstancias y condiciones que el IRPF establece para tales sujetos. -/
structure RepresentanteOFuncionario where
  /-- El IRPF lo considera residente habitual en España por su condición de representante o funcionario. -/
  residenteSegunElIRPF : Bool := false
  /-- Es titular de bienes o derechos situados, ejercitables o exigibles en España. -/
  bienesEnEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 5.Tres] La sujeción del representante o funcionario se determina con las mismas reglas que las de
cualquier otro sujeto pasivo: obligación personal si el IRPF lo tiene por residente y real si sólo tiene
bienes en España. -/
def RepresentanteOFuncionario.obligacion (r : RepresentanteOFuncionario) : Obligacion :=
  SujetoPasivo.obligacion
    { residenteHabitualEnEspana := r.residenteSegunElIRPF, bienesEnEspana := r.bienesEnEspana }

example : RepresentanteOFuncionario.obligacion { residenteSegunElIRPF := true } = .personal := by decide
example : RepresentanteOFuncionario.obligacion { bienesEnEspana := true } = .real := by decide
example : RepresentanteOFuncionario.obligacion { } = .ninguna := by decide

/-- [LIP 5.Tres] El régimen del representante o funcionario no crea una tercera forma de sujeción: su
obligación es la personal o la real, nunca otra. -/
theorem representante_soloPersonalOReal (r : RepresentanteOFuncionario) :
    r.obligacion = .personal ∨ r.obligacion = .real ∨ r.obligacion = .ninguna := by
  unfold RepresentanteOFuncionario.obligacion SujetoPasivo.obligacion
  split
  · exact Or.inl rfl
  · split
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)

/-- [LIP 6.Uno] [LIP 6.Dos] Sujeto pasivo no residente y cumplimiento del deber de nombrar representante. -/
structure SujetoPasivoNoResidente where
  /-- Opera por mediación de un establecimiento permanente. -/
  establecimientoPermanente : Bool := false
  /-- La Administración tributaria lo requiere por la cuantía y características de su patrimonio en
  España. -/
  loRequiereLaAdministracion : Bool := false
  /-- Ha comunicado el nombramiento, debidamente acreditado, antes del fin del plazo de declaración. -/
  nombramientoComunicadoEnPlazo : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 6.Uno] El sujeto pasivo no residente está obligado a nombrar representante cuando opera por
mediación de un establecimiento permanente o cuando la Administración lo requiere por la cuantía y
características de su patrimonio. -/
def SujetoPasivoNoResidente.debeNombrarRepresentante (s : SujetoPasivoNoResidente) : Prop :=
  s.establecimientoPermanente = true ∨ s.loRequiereLaAdministracion = true

instance (s : SujetoPasivoNoResidente) : Decidable s.debeNombrarRepresentante := by
  unfold SujetoPasivoNoResidente.debeNombrarRepresentante
  infer_instance

/-- [LIP 6.Dos] Comete la infracción tributaria grave quien debiendo nombrar representante no lo comunica
debidamente acreditado antes del fin del plazo de declaración. -/
def SujetoPasivoNoResidente.incurreEnInfraccion (s : SujetoPasivoNoResidente) : Prop :=
  s.debeNombrarRepresentante ∧ s.nombramientoComunicadoEnPlazo = false

instance (s : SujetoPasivoNoResidente) : Decidable s.incurreEnInfraccion := by
  unfold SujetoPasivoNoResidente.incurreEnInfraccion
  infer_instance

example : SujetoPasivoNoResidente.incurreEnInfraccion { establecimientoPermanente := true } := by decide
example : ¬ SujetoPasivoNoResidente.incurreEnInfraccion
    { establecimientoPermanente := true, nombramientoComunicadoEnPlazo := true } := by decide
example : ¬ SujetoPasivoNoResidente.incurreEnInfraccion { } := by decide

/-- [LIP 6.Dos] Multa pecuniaria fija de 1.000 euros por no nombrar representante, incrementada en un 100
por 100 si se produce la comisión repetida de infracciones tributarias. -/
def multaPorNoNombrarRepresentante (reiterada : Bool) : Centimos :=
  if reiterada then euros 2000 else euros 1000

example : multaPorNoNombrarRepresentante false = 100000 := by decide
example : multaPorNoNombrarRepresentante true = 200000 := by decide

/-- [LIP 6.Dos] La comisión repetida de infracciones tributarias duplica exactamente la multa de 1.000
euros: el incremento del 100 por 100 deja la sanción en 2.000 euros. -/
theorem multaReiterada_duplica (r : Bool) :
    multaPorNoNombrarRepresentante r = euros 1000 + euros 1000 * (if r then 1 else 0) := by
  cases r <;> decide

/-- [LIP 6.Dos] La sanción se reduce conforme al apartado 3 del art. 188 de la Ley General Tributaria, que
no forma parte de esta ley: el porcentaje de reducción se recibe como parámetro. -/
def multaConReduccionLGT (reduccion : Porcentaje) (reiterada : Bool) : Centimos :=
  multaPorNoNombrarRepresentante reiterada -
    aplicarPorcentaje (multaPorNoNombrarRepresentante reiterada) reduccion

example : multaConReduccionLGT 25 false = 75000 := by decide

/-- [LIP 6.Dos] La reducción del art. 188.3 de la Ley General Tributaria no puede aumentar la sanción: con
cualquier porcentaje de hasta el 100 por 100 la multa resultante no supera la fijada en el apartado dos. -/
theorem reduccion_noAumentaLaMulta (r : Porcentaje) (reiterada : Bool) :
    multaConReduccionLGT r reiterada ≤ multaPorNoNombrarRepresentante reiterada := by
  unfold multaConReduccionLGT
  exact Nat.sub_le _ _

/-- [LIP 6.Tres] El depositario o gestor de los bienes o derechos de los no residentes responde
solidariamente del ingreso de la deuda tributaria por los bienes depositados o cuya gestión tenga
encomendada. -/
def respondeSolidariamente (esDepositarioOGestor : Bool) : Prop := esDepositarioOGestor = true

instance : DecidablePred respondeSolidariamente :=
  inferInstanceAs (DecidablePred fun b => b = true)

example : respondeSolidariamente true := by decide
example : ¬ respondeSolidariamente false := by decide

/-- [LIP 7] Título de atribución de los bienes, derechos, cargas y deudas al sujeto pasivo. -/
structure Titularidad where
  /-- Los bienes son comunes a ambos cónyuges conforme al régimen económico matrimonial. -/
  comunesAConyuges : Bool := false
  /-- Cuota de participación distinta justificada, en puntos básicos. -/
  cuotaJustificadaPB : Option PuntosBasicos := none
  /-- La titularidad jurídica está debidamente acreditada. -/
  titularidadAcreditada : Bool := true
  /-- Figura como titular en un registro fiscal u otro de carácter público. -/
  figuraEnRegistroPublico : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 7] Cuota de atribución al sujeto pasivo en puntos básicos: los bienes comunes a ambos cónyuges se
atribuyen por mitad salvo que se justifique otra cuota, y los demás bienes se atribuyen por entero. -/
def Titularidad.cuotaAtribuida (t : Titularidad) : PuntosBasicos :=
  if t.comunesAConyuges then
    match t.cuotaJustificadaPB with
    | some q => q
    | none => 5000
  else 10000

example : Titularidad.cuotaAtribuida { } = 10000 := by decide
example : Titularidad.cuotaAtribuida { comunesAConyuges := true } = 5000 := by decide
example : Titularidad.cuotaAtribuida
    { comunesAConyuges := true, cuotaJustificadaPB := some 3000 } = 3000 := by decide

/-- [LIP 7] Los bienes y derechos comunes a ambos cónyuges se atribuyen por mitad a cada uno de ellos. -/
theorem bienesComunes_porMitad (t : Titularidad) (h : t.comunesAConyuges = true)
    (hq : t.cuotaJustificadaPB = none) : t.cuotaAtribuida = 5000 := by
  simp [Titularidad.cuotaAtribuida, h, hq]

/-- [LIP 7] Cuando no resulte debidamente acreditada la titularidad, la Administración tributaria tiene
derecho a considerar titular a quien figure como tal en un registro fiscal u otro de carácter público. -/
def Titularidad.seAtribuyeAlTitularRegistral (t : Titularidad) : Prop :=
  t.titularidadAcreditada = false ∧ t.figuraEnRegistroPublico = true

instance (t : Titularidad) : Decidable t.seAtribuyeAlTitularRegistral := by
  unfold Titularidad.seAtribuyeAlTitularRegistral
  infer_instance

example : Titularidad.seAtribuyeAlTitularRegistral
    { titularidadAcreditada := false, figuraEnRegistroPublico := true } := by decide
example : ¬ Titularidad.seAtribuyeAlTitularRegistral
    { titularidadAcreditada := true, figuraEnRegistroPublico := true } := by decide

/-- [LIP 7] La atribución registral sólo opera cuando la titularidad no está acreditada: con título
acreditado prevalece la titularidad jurídica que resulte de las pruebas. -/
theorem titularidadAcreditada_noAcudeAlRegistro (t : Titularidad)
    (h : t.titularidadAcreditada = true) : ¬ t.seAtribuyeAlTitularRegistral := by
  rintro ⟨h1, -⟩
  rw [h] at h1
  exact Bool.noConfusion h1

/-- [LIP 8.Uno] Adquisición de bienes o derechos con contraprestación aplazada en todo o en parte. -/
structure AdquisicionAplazada where
  /-- Valor del elemento patrimonial que resulte de las normas del impuesto. -/
  valorDelElemento : Centimos := 0
  /-- Parte de la contraprestación aplazada. -/
  contraprestacionAplazada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 8.Uno] El valor del elemento patrimonial se imputa íntegramente al adquirente. -/
def AdquisicionAplazada.valorImputadoAlAdquirente (a : AdquisicionAplazada) : Centimos :=
  a.valorDelElemento

/-- [LIP 8.Uno] El adquirente incluye entre sus deudas la parte de la contraprestación aplazada. -/
def AdquisicionAplazada.deudaDelAdquirente (a : AdquisicionAplazada) : Centimos :=
  a.contraprestacionAplazada

/-- [LIP 8.Uno] El vendedor incluye entre los derechos de su patrimonio el crédito correspondiente a la
parte de la contraprestación aplazada. -/
def AdquisicionAplazada.creditoDelVendedor (a : AdquisicionAplazada) : Centimos :=
  a.contraprestacionAplazada

/-- [LIP 8.Uno] El valor del elemento y el crédito por el precio aplazado no se computan dos veces: lo que
el adquirente deduce como deuda es exactamente lo que el vendedor computa como derecho. -/
theorem precioAplazado_deudaYCreditoCoinciden (a : AdquisicionAplazada) :
    a.deudaDelAdquirente = a.creditoDelVendedor := rfl

/-- [LIP 8.Uno] El valor se imputa íntegramente al adquirente y la parte aplazada se le deduce como
deuda: lo que computa más lo que debe reconstruye el valor del elemento patrimonial. -/
theorem precioAplazado_adquirenteNeto (a : AdquisicionAplazada)
    (h : a.contraprestacionAplazada ≤ a.valorDelElemento) :
    a.valorImputadoAlAdquirente - a.deudaDelAdquirente + a.contraprestacionAplazada =
      a.valorDelElemento := by
  unfold AdquisicionAplazada.valorImputadoAlAdquirente AdquisicionAplazada.deudaDelAdquirente
  exact Nat.sub_add_cancel h

/-- [LIP 8.Dos] Venta de bienes con reserva de dominio. -/
structure VentaConReservaDeDominio where
  /-- Valor del elemento patrimonial que resulte de las normas del impuesto. -/
  valorDelElemento : Centimos := 0
  /-- Totalidad de las cantidades entregadas por el adquirente hasta la fecha del devengo. -/
  entregadoHastaElDevengo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 8.Dos] Mientras la propiedad no se transmita al adquirente, el derecho de éste se computa por la
totalidad de las cantidades que hubiera entregado hasta la fecha del devengo. -/
def VentaConReservaDeDominio.derechoDelAdquirente (v : VentaConReservaDeDominio) : Centimos :=
  v.entregadoHastaElDevengo

/-- [LIP 8.Dos] Las cantidades entregadas constituyen deudas del vendedor. -/
def VentaConReservaDeDominio.deudaDelVendedor (v : VentaConReservaDeDominio) : Centimos :=
  v.entregadoHastaElDevengo

/-- [LIP 8.Dos] El valor del elemento patrimonial se imputa al vendedor, que es a quien corresponde
mientras la propiedad no se transmite. -/
def VentaConReservaDeDominio.valorImputadoAlVendedor (v : VentaConReservaDeDominio) : Centimos :=
  v.valorDelElemento

/-- [LIP 8.Dos] Con reserva de dominio el bien se imputa al vendedor y el adquirente computa sólo el
derecho por lo entregado: ninguna de las dos partes computa el bien por su valor y, además, el derecho. -/
theorem reservaDeDominio_adquirenteNoComputaElBien (v : VentaConReservaDeDominio) :
    v.derechoDelAdquirente = v.entregadoHastaElDevengo ∧
      v.valorImputadoAlVendedor = v.valorDelElemento ∧
        v.deudaDelVendedor = v.entregadoHastaElDevengo :=
  ⟨rfl, rfl, rfl⟩

example : ({ valorDelElemento := euros 300000, entregadoHastaElDevengo := euros 100000 } :
    VentaConReservaDeDominio).derechoDelAdquirente = 10000000 := by decide

/-! ## Artículos 9 a 12: base imponible, inmuebles, actividades económicas y depósitos -/

/-- [LIP 9.Tres] Cargas y gravámenes de naturaleza real que se deducen del valor de los bienes: no se
deducen las que correspondan a bienes exentos. -/
def cargasRealesDeducibles (cargasReales cargasDeBienesExentos : Centimos) : Centimos :=
  cargasReales - cargasDeBienesExentos

example : cargasRealesDeducibles (euros 10000) (euros 3000) = 700000 := by decide
example : cargasRealesDeducibles (euros 10000) (euros 10000) = 0 := by decide
example : cargasRealesDeducibles (euros 10000) (euros 12000) = 0 := by decide

/-- [LIP 9.Tres] Una carga que corresponde a un bien exento no minora la base imponible: con todas las
cargas sobre bienes exentos no se deduce ninguna. -/
theorem cargasDeBienesExentos_noSeDeducen (cargasReales : Centimos) :
    cargasRealesDeducibles cargasReales cargasReales = 0 :=
  Nat.sub_self cargasReales

/-- [LIP 9.Tres] Deducir las cargas de los bienes exentos rebajaría indebidamente la base: la parte
deducible nunca supera las cargas que no corresponden a bienes exentos. -/
theorem cargasDeducibles_noSuperanLasReales (c ce : Centimos) :
    cargasRealesDeducibles c ce ≤ c :=
  Nat.sub_le c ce

/-- [LIP 10.Uno] Datos de valoración de un bien inmueble urbano o rústico. -/
structure ValorInmueble where
  /-- Valor catastral. -/
  valorCatastral : Centimos := 0
  /-- Valor determinado o comprobado por la Administración a efectos de otros tributos. -/
  valorDeterminadoPorLaAdministracion : Centimos := 0
  /-- Precio, contraprestación o valor de la adquisición. -/
  precioDeAdquisicion : Centimos := 0
  /-- Valor de referencia que la Administración determina a efectos del Impuesto sobre Transmisiones
  Patrimoniales y Actos Jurídicos Documentados y del Impuesto sobre Sucesiones y Donaciones. -/
  valorDeReferencia : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 10.Uno] [LIP 10.Dos] El valor determinado o comprobado por la Administración a efectos de otros
tributos. El criterio decide si el valor de referencia de los inmuebles es uno de esos valores. -/
def ValorInmueble.valorAdministrativo (v : ValorInmueble) (c : Criterios := {}) : Centimos :=
  if c.valorDeReferenciaComoValorAdministrativo then
    maxCentimos v.valorDeterminadoPorLaAdministracion v.valorDeReferencia
  else v.valorDeterminadoPorLaAdministracion

/-- [LIP 10.Uno] Los bienes de naturaleza urbana o rústica se computan por el mayor valor de los tres
siguientes: el valor catastral, el determinado o comprobado por la Administración a efectos de otros
tributos y el precio, contraprestación o valor de la adquisición. -/
def ValorInmueble.valorComputable (v : ValorInmueble) (c : Criterios := {}) : Centimos :=
  maxCentimos (maxCentimos v.valorCatastral (v.valorAdministrativo c)) v.precioDeAdquisicion

theorem le_maxCentimos_izq (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · assumption
  · exact Nat.le_refl a

theorem le_maxCentimos_der (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

theorem maxCentimos_self (a : Centimos) : maxCentimos a a = a := by
  unfold maxCentimos
  split <;> rfl

/-- Un piso con valor catastral de 100.000 €, valor de referencia de 180.000 € y precio de adquisición de
150.000 €. -/
def pisoConValorDeReferencia : ValorInmueble :=
  { valorCatastral := euros 100000, valorDeReferencia := euros 180000,
    precioDeAdquisicion := euros 150000 }

/-- Un piso cuyo mayor de los tres valores es el catastral. -/
def pisoConCatastralMayor : ValorInmueble :=
  { valorCatastral := euros 300000, valorDeterminadoPorLaAdministracion := euros 250000,
    precioDeAdquisicion := euros 200000 }

/-- Un piso sin precio de adquisición conocido cuyo mayor valor es el administrativo. -/
def pisoConValorAdministrativo : ValorInmueble :=
  { valorCatastral := euros 100000, valorDeterminadoPorLaAdministracion := euros 250000 }

example : pisoConValorDeReferencia.valorComputable
    { valorDeReferenciaComoValorAdministrativo := true } = euros 180000 := by decide
example : pisoConValorDeReferencia.valorComputable
    { valorDeReferenciaComoValorAdministrativo := false } = euros 150000 := by decide
example : pisoConCatastralMayor.valorComputable = euros 300000 := by decide
example : pisoConValorAdministrativo.valorComputable = euros 250000 := by decide

/-- [LIP 10.Uno] «El mayor valor de los tres» significa que el bien nunca se computa por debajo de su
valor catastral. -/
theorem valorComputable_noBajaDelCatastral (v : ValorInmueble) (c : Criterios) :
    v.valorCatastral ≤ v.valorComputable c := by
  unfold ValorInmueble.valorComputable
  exact Nat.le_trans (le_maxCentimos_izq _ _) (le_maxCentimos_izq _ _)

/-- [LIP 10.Uno] El bien tampoco se computa por debajo del precio o valor de su adquisición. -/
theorem valorComputable_noBajaDelPrecio (v : ValorInmueble) (c : Criterios) :
    v.precioDeAdquisicion ≤ v.valorComputable c := by
  unfold ValorInmueble.valorComputable
  exact le_maxCentimos_der _ _

/-- [LIP 10.Uno] El bien tampoco se computa por debajo del valor determinado o comprobado por la
Administración a efectos de otros tributos. -/
theorem valorComputable_noBajaDelValorAdministrativo (v : ValorInmueble) (c : Criterios) :
    v.valorDeterminadoPorLaAdministracion ≤ v.valorComputable c := by
  have h2 : v.valorDeterminadoPorLaAdministracion ≤ v.valorAdministrativo c := by
    unfold ValorInmueble.valorAdministrativo
    split
    · exact le_maxCentimos_izq _ _
    · exact Nat.le_refl _
  have h1 : v.valorAdministrativo c ≤ maxCentimos v.valorCatastral (v.valorAdministrativo c) :=
    le_maxCentimos_der _ _
  unfold ValorInmueble.valorComputable
  exact Nat.le_trans h2 (Nat.le_trans h1 (le_maxCentimos_izq _ _))

/-- [LIP 10.Uno] Con los tres valores iguales el bien se computa por ese valor, sin que el mayor de los
tres altere el resultado. -/
theorem valorComputable_conLosTresIguales (v : ValorInmueble) (c : Criterios)
    (h1 : v.valorCatastral = v.precioDeAdquisicion)
    (h2 : v.valorAdministrativo c = v.precioDeAdquisicion) :
    v.valorComputable c = v.precioDeAdquisicion := by
  unfold ValorInmueble.valorComputable
  rw [h2, h1, maxCentimos_self, maxCentimos_self]

/-- [LIP 10.Dos] Inmueble en fase de construcción. -/
structure InmuebleEnConstruccion where
  /-- Cantidades efectivamente invertidas en la construcción hasta la fecha del devengo. -/
  invertidoEnLaConstruccion : Centimos := 0
  /-- Valor patrimonial del solar. -/
  valorDelSolar : Centimos := 0
  /-- Porcentaje del solar que corresponde al sujeto pasivo en propiedad horizontal, en puntos básicos. -/
  porcentajeDelSolarPB : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LIP 10.Dos] En los inmuebles en fase de construcción se estima como valor patrimonial las cantidades
efectivamente invertidas en la construcción hasta la fecha del devengo, además del correspondiente valor
patrimonial del solar, que en propiedad horizontal se prorratea según el porcentaje fijado en el título. -/
def InmuebleEnConstruccion.valorComputable (i : InmuebleEnConstruccion) : Centimos :=
  i.invertidoEnLaConstruccion + aplicarPuntosBasicos i.valorDelSolar i.porcentajeDelSolarPB

example : InmuebleEnConstruccion.valorComputable
    { invertidoEnLaConstruccion := euros 100000, valorDelSolar := euros 200000,
      porcentajeDelSolarPB := 5000 } = euros 200000 := by decide
example : InmuebleEnConstruccion.valorComputable
    { invertidoEnLaConstruccion := euros 100000, valorDelSolar := euros 200000 } = euros 300000 :=
  by decide

/-- [LIP 10.Dos] En un inmueble en construcción el solar se computa siempre, aunque no se haya invertido
nada en la obra. -/
theorem solar_seComputaSiempre (i : InmuebleEnConstruccion) :
    i.valorComputable = i.invertidoEnLaConstruccion +
      aplicarPuntosBasicos i.valorDelSolar i.porcentajeDelSolarPB :=
  rfl

/-- [LIP 10.Tres] Derechos sobre bienes inmuebles adquiridos en virtud de contratos de multipropiedad,
propiedad a tiempo parcial o fórmulas similares. -/
inductive Multipropiedad where
  /-- El contrato supone la titularidad parcial del inmueble (letra a). -/
  | conTitularidadParcial
  /-- El contrato no comporta la titularidad parcial del inmueble (letra b). -/
  | sinTitularidadParcial
  deriving Repr, DecidableEq

/-- [LIP 10.Tres] Los derechos de multipropiedad que suponen la titularidad parcial del inmueble se valoran
según las reglas del apartado uno; los que no la comportan, por el precio de adquisición de los
certificados u otros títulos representativos. -/
def valorDerechoDeMultipropiedad (clase : Multipropiedad) (valorSegunElApartadoUno
    precioDeLosCertificados : Centimos) : Centimos :=
  match clase with
  | .conTitularidadParcial => valorSegunElApartadoUno
  | .sinTitularidadParcial => precioDeLosCertificados

example : valorDerechoDeMultipropiedad .conTitularidadParcial (euros 300000) (euros 50000) = euros 300000 :=
  by decide
example : valorDerechoDeMultipropiedad .sinTitularidadParcial (euros 300000) (euros 50000) = euros 50000 :=
  by decide

/-- [LIP 11] Bienes y derechos afectos a una actividad empresarial o profesional. -/
structure BienesAfectosAActividad where
  /-- Activo real según la contabilidad. -/
  activoReal : Centimos := 0
  /-- Pasivo exigible según la contabilidad. -/
  pasivoExigible : Centimos := 0
  /-- La contabilidad se ajusta a lo dispuesto en el Código de Comercio. -/
  contabilidadAjustadaAlCodigoDeComercio : Bool := true
  /-- Valor que resulta de aplicar las demás normas del Impuesto, en defecto de contabilidad. -/
  valorPorLasDemasNormas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 11] Los bienes y derechos afectos se computan por el valor que resulte de la contabilidad, por
diferencia entre el activo real y el pasivo exigible, siempre que aquélla se ajuste al Código de Comercio;
en defecto de contabilidad rigen las demás normas del Impuesto. -/
def BienesAfectosAActividad.valorComputable (b : BienesAfectosAActividad) : Centimos :=
  if b.contabilidadAjustadaAlCodigoDeComercio then b.activoReal - b.pasivoExigible
  else b.valorPorLasDemasNormas

/-- [LIP 11] Los bienes inmuebles afectos se valoran en todo caso conforme al art. 10,
salvo que formen parte del activo circulante y el objeto de la actividad consista exclusivamente en el
desarrollo de actividades empresariales de construcción o promoción inmobiliaria. -/
def valorInmuebleAfecto (valorSegunElArt10 valorContable : Centimos)
    (esCirculanteDeConstruccionOPromocion : Bool) : Centimos :=
  if esCirculanteDeConstruccionOPromocion then valorContable else valorSegunElArt10

example : BienesAfectosAActividad.valorComputable
    { activoReal := euros 500000, pasivoExigible := euros 200000 } = euros 300000 := by decide
example : BienesAfectosAActividad.valorComputable
    { activoReal := euros 500000, pasivoExigible := euros 200000,
      contabilidadAjustadaAlCodigoDeComercio := false, valorPorLasDemasNormas := euros 450000 } =
    euros 450000 := by decide
example : valorInmuebleAfecto (euros 400000) (euros 100000) false = euros 400000 := by decide
example : valorInmuebleAfecto (euros 400000) (euros 100000) true = euros 100000 := by decide

/-- [LIP 11] Un inmueble afecto a la actividad que no sea activo circulante de construcción o promoción se
valora por el art. 10 y no por su valor contable. -/
theorem inmuebleAfecto_noCirculante_porElArt10 (valorSegunElArt10 valorContable : Centimos) :
    valorInmuebleAfecto valorSegunElArt10 valorContable false = valorSegunElArt10 :=
  rfl

/-- [LIP 11] En defecto de contabilidad el valor no puede ser la diferencia contable, porque no hay
contabilidad de la que obtenerla: rigen las demás normas del Impuesto. -/
theorem sinContabilidad_noSeAplicaLaDiferenciaContable (b : BienesAfectosAActividad)
    (h : b.contabilidadAjustadaAlCodigoDeComercio = false) :
    b.valorComputable = b.valorPorLasDemasNormas := by
  simp [BienesAfectosAActividad.valorComputable, h]

/-- [LIP 12] Depósito en cuenta corriente o de ahorro, a la vista o a plazo, que no sea por cuenta de
terceros, con su saldo a la fecha del devengo y su saldo medio del último trimestre. -/
structure Deposito where
  /-- Saldo que arroja en la fecha del devengo del Impuesto. -/
  saldoEnLaFechaDelDevengo : Centimos := 0
  /-- Saldo medio correspondiente al último trimestre del año, calculado sin los fondos retirados para
  adquirir bienes o derechos que figuren en el patrimonio o para cancelar o reducir deudas. -/
  saldoMedioDelUltimoTrimestre : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 12] Los depósitos se computan por el saldo que arrojen en la fecha del devengo, salvo que aquél
resulte inferior al saldo medio del último trimestre del año, en cuyo caso se aplica este último. -/
def Deposito.valorComputable (d : Deposito) : Centimos :=
  maxCentimos d.saldoEnLaFechaDelDevengo d.saldoMedioDelUltimoTrimestre

example : Deposito.valorComputable
    { saldoEnLaFechaDelDevengo := euros 10000, saldoMedioDelUltimoTrimestre := euros 30000 } =
    euros 30000 := by decide
example : Deposito.valorComputable
    { saldoEnLaFechaDelDevengo := euros 50000, saldoMedioDelUltimoTrimestre := euros 30000 } =
    euros 50000 := by decide
example : Deposito.valorComputable
    { saldoEnLaFechaDelDevengo := euros 20000, saldoMedioDelUltimoTrimestre := euros 20000 } =
    euros 20000 := by decide

/-- [LIP 12] El depósito se computa en todo caso por el mayor de los dos saldos: nunca por debajo del saldo
del día del devengo. -/
theorem deposito_noBajaDelSaldoDelDevengo (d : Deposito) :
    d.saldoEnLaFechaDelDevengo ≤ d.valorComputable :=
  le_maxCentimos_izq _ _

/-- [LIP 12] Ni por debajo del saldo medio del último trimestre. -/
theorem deposito_noBajaDelSaldoMedio (d : Deposito) :
    d.saldoMedioDelUltimoTrimestre ≤ d.valorComputable :=
  le_maxCentimos_der _ _

/-- [LIP 12] Deuda originada por un préstamo o crédito cuyo importe se ha ingresado en el
último trimestre del año en alguna de las cuentas del art. 12. -/
structure PrestamoIngresadoEnElUltimoTrimestre where
  /-- Importe del préstamo o crédito. -/
  importe : Centimos := 0
  /-- Su importe se ingresó en el último trimestre del año en alguna de las cuentas del art. 12. -/
  ingresadoEnElUltimoTrimestre : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 12] El importe del préstamo ingresado en el último trimestre no se computa para
determinar el saldo medio ni se deduce como deuda. -/
def PrestamoIngresadoEnElUltimoTrimestre.importeComputable
    (p : PrestamoIngresadoEnElUltimoTrimestre) : Centimos :=
  if p.ingresadoEnElUltimoTrimestre then 0 else p.importe

example : PrestamoIngresadoEnElUltimoTrimestre.importeComputable
    { importe := euros 50000, ingresadoEnElUltimoTrimestre := true } = 0 := by decide
example : PrestamoIngresadoEnElUltimoTrimestre.importeComputable
    { importe := euros 50000, ingresadoEnElUltimoTrimestre := false } = euros 50000 := by decide

/-- [LIP 12] Un préstamo ingresado en el último trimestre no puede servir a la vez para
elevar el saldo medio de la cuenta y para reducir la base como deuda: computa cero por los dos lados. -/
theorem prestamoDelTrimestre_noComputaNiComoSaldoNiComoDeuda
    (p : PrestamoIngresadoEnElUltimoTrimestre) (h : p.ingresadoEnElUltimoTrimestre = true) :
    p.importeComputable = 0 := by
  simp [PrestamoIngresadoEnElUltimoTrimestre.importeComputable, h]

/-! ## Artículos 13 a 16: valores representativos de la participación en fondos propios y de la cesión a
terceros de capitales propios -/

/-- [LIP 14] Valores representativos de la cesión a terceros de capitales propios no negociados en mercados
organizados, con su nominal y las primas de amortización o reembolso. -/
structure ValorDeCesionNoNegociado where
  /-- Valor nominal del título. -/
  nominal : Centimos := 0
  /-- Primas de amortización o reembolso, cualquiera que sea su denominación. -/
  primasDeAmortizacionOReembolso : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 14] Los valores de cesión a terceros de capitales propios distintos de los del art. 13 se valoran
por su nominal, incluidas las primas de amortización o reembolso. -/
def ValorDeCesionNoNegociado.valorComputable (v : ValorDeCesionNoNegociado) : Centimos :=
  v.nominal + v.primasDeAmortizacionOReembolso

example : ValorDeCesionNoNegociado.valorComputable
    { nominal := euros 10000, primasDeAmortizacionOReembolso := euros 500 } = euros 10500 := by decide

/-- [LIP 14] El valor nunca es inferior al nominal: las primas se suman, no se restan. -/
theorem cesionNoNegociada_noBajaDelNominal (v : ValorDeCesionNoNegociado) :
    v.nominal ≤ v.valorComputable :=
  Nat.le_add_right _ _

/-- [LIP 13] Valores representativos de la cesión a terceros de capitales propios negociados en mercados
organizados: el Ministerio publica anualmente la relación de valores y su cotización media del cuarto
trimestre. -/
structure ValorDeCesionNegociado where
  /-- Valor de negociación media del cuarto trimestre del año, publicado por el Ministerio. -/
  cotizacionMediaDelCuartoTrimestre : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 13] Los valores de cesión a terceros negociados se computan por su valor de negociación media del
cuarto trimestre de cada año, cualquiera que sea su denominación, representación y la naturaleza de los
rendimientos obtenidos. -/
def ValorDeCesionNegociado.valorComputable (v : ValorDeCesionNegociado) : Centimos :=
  v.cotizacionMediaDelCuartoTrimestre

/-- [LIP 15.Uno] Acciones y participaciones en el capital social o fondos propios negociadas en mercados
organizados, salvo las de instituciones de inversión colectiva. -/
structure ValorNegociadoDeFondosPropios where
  /-- Valor de negociación media del cuarto trimestre del año. -/
  cotizacionMediaDelCuartoTrimestre : Centimos := 0
  /-- Los valores corresponden a una institución de inversión colectiva, que se rige por el art. 16.Dos. -/
  esInstitucionDeInversionColectiva : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 15.Uno] Las acciones negociadas se computan por su valor de negociación media del cuarto trimestre
del año. -/
def ValorNegociadoDeFondosPropios.valorComputable (v : ValorNegociadoDeFondosPropios) : Centimos :=
  v.cotizacionMediaDelCuartoTrimestre

/-- [LIP 15.Uno] La regla de la cotización media no se aplica a las instituciones de inversión colectiva,
que se valoran por su valor liquidativo conforme al art. 16.Dos. -/
def esInstitucionDeInversionColectiva (v : ValorNegociadoDeFondosPropios) : Prop :=
  v.esInstitucionDeInversionColectiva = true

instance (v : ValorNegociadoDeFondosPropios) : Decidable (esInstitucionDeInversionColectiva v) :=
  inferInstanceAs (Decidable (_ = true))

example : esInstitucionDeInversionColectiva { esInstitucionDeInversionColectiva := true } := by decide
example : ¬ esInstitucionDeInversionColectiva { } := by decide

/-- [LIP 15.Dos] Suscripción de nuevas acciones no admitidas todavía a cotización oficial, emitidas por
entidades que cotizan en mercados organizados. -/
structure NuevasAccionesNoCotizadas where
  /-- Valor de la última negociación de los títulos antiguos dentro del período de suscripción. -/
  ultimaNegociacionDeLosTitulosAntiguos : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 15.Dos] Se toma como valor de las nuevas acciones el de la última negociación de los títulos
antiguos dentro del período de suscripción. -/
def NuevasAccionesNoCotizadas.valorComputable (n : NuevasAccionesNoCotizadas) : Centimos :=
  n.ultimaNegociacionDeLosTitulosAntiguos

/-- [LIP 15.Tres] Ampliación de capital pendiente de desembolso. -/
structure AmpliacionPendienteDeDesembolso where
  /-- Valor de las acciones calculado como si estuviesen totalmente desembolsadas. -/
  valorComoSiEstuvieseDesembolsada : Centimos := 0
  /-- Parte pendiente de desembolso. -/
  pendienteDeDesembolso : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 15.Tres] En las ampliaciones pendientes de desembolso la valoración se hace como si las acciones
estuviesen totalmente desembolsadas. -/
def AmpliacionPendienteDeDesembolso.valorComputable
    (a : AmpliacionPendienteDeDesembolso) : Centimos :=
  a.valorComoSiEstuvieseDesembolsada

/-- [LIP 15.Tres] La parte pendiente de desembolso se incluye como deuda del sujeto pasivo. -/
def AmpliacionPendienteDeDesembolso.deudaPorLaPartePendiente
    (a : AmpliacionPendienteDeDesembolso) : Centimos :=
  a.pendienteDeDesembolso

/-- [LIP 15.Tres] La valoración como si estuviese desembolsada y la deuda por la parte pendiente se
computan juntas: el sujeto pasivo computa el valor íntegro del título y deduce lo que aún debe. -/
theorem ampliacion_valorMenosDeuda (a : AmpliacionPendienteDeDesembolso)
    (h : a.pendienteDeDesembolso ≤ a.valorComoSiEstuvieseDesembolsada) :
    a.valorComputable - a.deudaPorLaPartePendiente + a.pendienteDeDesembolso =
      a.valorComoSiEstuvieseDesembolsada := by
  unfold AmpliacionPendienteDeDesembolso.valorComputable
    AmpliacionPendienteDeDesembolso.deudaPorLaPartePendiente
  exact Nat.sub_add_cancel h

/-- [LIP 16.Uno] Capitalización al 20 por 100 del promedio de los beneficios de los tres ejercicios sociales
cerrados con anterioridad a la fecha del devengo. -/
def valorPorCapitalizacion (promedioDeBeneficios : Centimos) : Centimos :=
  aplicarPuntosBasicos promedioDeBeneficios 2000

/-- [LIP 16.Uno] Capitalizar al 20 por 100 equivale a dividir por cinco el promedio de beneficios: un
promedio de 500.000 € da 100.000 €. -/
theorem capitalizacion_alVeinte (b : Centimos) : valorPorCapitalizacion b = b / 5 := by
  unfold valorPorCapitalizacion aplicarPuntosBasicos
  rw [Nat.mul_comm b 2000]
  exact Nat.mul_div_mul_left b 5 (by decide)

example : valorPorCapitalizacion (euros 500000) = euros 100000 := by decide

/-- [LIP 16.Uno] Acciones y participaciones no negociadas en mercados organizados. -/
structure ParticipacionNoNegociada where
  /-- Valor nominal. -/
  valorNominal : Centimos := 0
  /-- Valor teórico resultante del último balance aprobado. -/
  valorTeoricoDelUltimoBalance : Centimos := 0
  /-- El balance ha sido sometido a revisión y verificación, de manera obligatoria o voluntaria, y el
  informe de auditoría resulta favorable. -/
  balanceAuditadoConInformeFavorable : Bool := false
  /-- Promedio de los beneficios de los tres ejercicios sociales cerrados con anterioridad al devengo. -/
  promedioDeBeneficiosDeTresEjercicios : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 16.Uno] Si el último balance ha sido auditado con informe favorable, la participación se valora por
su valor teórico; en otro caso, por el mayor de los tres siguientes: el valor nominal, el valor teórico del
último balance aprobado y el que resulte de capitalizar al 20 por 100 el promedio de los beneficios de los
tres ejercicios sociales cerrados con anterioridad al devengo. -/
def ParticipacionNoNegociada.valorComputable (p : ParticipacionNoNegociada) : Centimos :=
  if p.balanceAuditadoConInformeFavorable then p.valorTeoricoDelUltimoBalance
  else
    maxCentimos (maxCentimos p.valorNominal p.valorTeoricoDelUltimoBalance)
      (valorPorCapitalizacion p.promedioDeBeneficiosDeTresEjercicios)

/-- Una participación del 10 % de una sociedad no cotizada con nominal de 30.000 €, valor teórico de
90.000 € y promedio de beneficios de 100.000 €, cuyo balance no ha sido auditado. -/
def participacionSinAuditar : ParticipacionNoNegociada :=
  { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
    promedioDeBeneficiosDeTresEjercicios := euros 100000 }

example : participacionSinAuditar.valorComputable = euros 90000 := by decide
example : (ParticipacionNoNegociada.valorComputable
    { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
      promedioDeBeneficiosDeTresEjercicios := euros 500000 }) = euros 100000 := by decide
example : (ParticipacionNoNegociada.valorComputable
    { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
      balanceAuditadoConInformeFavorable := true,
      promedioDeBeneficiosDeTresEjercicios := euros 500000 }) = euros 90000 := by decide

/-- [LIP 16.Uno] Con informe de auditoría favorable el valor es el teórico y no el mayor de los tres: una
sociedad con 30.000 € de nominal, 90.000 € de valor teórico y 500.000 € de promedio de beneficios que
capitalizan 100.000 € se computa por 90.000 €. -/
theorem balanceAuditadoFavorable_seComputaPorElTeorico (p : ParticipacionNoNegociada)
    (h : p.balanceAuditadoConInformeFavorable = true) :
    p.valorComputable = p.valorTeoricoDelUltimoBalance := by
  simp [ParticipacionNoNegociada.valorComputable, h]

/-- [LIP 16.Uno] Sin informe favorable el valor nunca baja del nominal. -/
theorem participacionSinAuditar_noBajaDelNominal (p : ParticipacionNoNegociada)
    (h : p.balanceAuditadoConInformeFavorable = false) : p.valorNominal ≤ p.valorComputable := by
  simp only [ParticipacionNoNegociada.valorComputable, h, Bool.false_eq_true, ite_false]
  exact Nat.le_trans (le_maxCentimos_izq _ _) (le_maxCentimos_izq _ _)

/-- [LIP 16.Dos] Las acciones y participaciones en instituciones de inversión colectiva se computan por el
valor liquidativo en la fecha del devengo, con deducción de las obligaciones con terceros. -/
structure InstitucionDeInversionColectiva where
  /-- Valor liquidativo en la fecha del devengo del impuesto. -/
  valorLiquidativoEnElDevengo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 16.Dos] Valor de las participaciones en instituciones de inversión colectiva. -/
def InstitucionDeInversionColectiva.valorComputable (i : InstitucionDeInversionColectiva) : Centimos :=
  i.valorLiquidativoEnElDevengo

/-- [LIP 16.Tres] Participaciones de los socios o asociados en el capital social de cooperativas:
importe total de las aportaciones sociales desembolsadas, obligatorias o voluntarias, resultante del último
balance aprobado, con deducción de las pérdidas sociales no reintegradas. -/
structure ParticipacionEnCooperativa where
  /-- Importe total de las aportaciones sociales desembolsadas, obligatorias o voluntarias, resultante del
  último balance aprobado. -/
  aportacionesDesembolsadas : Centimos := 0
  /-- Pérdidas sociales no reintegradas. -/
  perdidasSocialesNoReintegradas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 16.Tres] Valor de las participaciones en cooperativas. -/
def ParticipacionEnCooperativa.valorComputable (c : ParticipacionEnCooperativa) : Centimos :=
  c.aportacionesDesembolsadas - c.perdidasSocialesNoReintegradas

example : ParticipacionEnCooperativa.valorComputable
    { aportacionesDesembolsadas := euros 20000, perdidasSocialesNoReintegradas := euros 5000 } =
    euros 15000 := by decide

/-- [LIP 16.Tres] Las pérdidas sociales no reintegradas se deducen de las aportaciones y no pueden
convertir el valor en una cantidad negativa. -/
theorem cooperativa_noBajaDeCero (c : ParticipacionEnCooperativa) :
    c.valorComputable = c.aportacionesDesembolsadas - c.perdidasSocialesNoReintegradas :=
  rfl

/-! ## Artículos 17 a 24: seguros, bienes del art. 18, arte, derechos y demás bienes -/

/-- [LIP 17.Uno] Seguro de vida con su valor de rescate y su provisión matemática. -/
structure SeguroDeVida where
  /-- Valor de rescate en el momento del devengo del impuesto. -/
  valorDeRescate : Centimos := 0
  /-- Provisión matemática a la fecha del devengo. -/
  provisionMatematica : Centimos := 0
  /-- El tomador tiene la facultad de ejercer el derecho de rescate total en la fecha del devengo. -/
  rescateTotalDisponible : Bool := true
  /-- Contrato de seguro temporal que únicamente incluye prestaciones en caso de fallecimiento o invalidez
  u otras garantías complementarias de riesgo. -/
  temporalSoloDeRiesgo : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 17.Uno] Los seguros de vida se computan por su valor de rescate en el momento del devengo. Si el
tomador no tiene la facultad de ejercer el derecho de rescate total, el seguro se computa por el valor de la
provisión matemática. Los contratos temporales que sólo cubren fallecimiento, invalidez u otras garantías
complementarias de riesgo no se computan. -/
def SeguroDeVida.valorComputable (s : SeguroDeVida) : Centimos :=
  if s.temporalSoloDeRiesgo then 0
  else if s.rescateTotalDisponible then s.valorDeRescate
  else s.provisionMatematica

example : SeguroDeVida.valorComputable
    { valorDeRescate := euros 50000, provisionMatematica := euros 45000 } = euros 50000 := by decide
example : SeguroDeVida.valorComputable
    { valorDeRescate := euros 50000, provisionMatematica := euros 45000,
      rescateTotalDisponible := false } = euros 45000 := by decide
example : SeguroDeVida.valorComputable
    { valorDeRescate := euros 50000, temporalSoloDeRiesgo := true } = 0 := by decide

/-- [LIP 17.Uno] Un seguro temporal que sólo cubre el riesgo de fallecimiento o invalidez no computa,
aunque tenga valor de rescate: el precepto lo excluye expresamente. -/
theorem seguroTemporalDeRiesgo_noComputa (s : SeguroDeVida)
    (h : s.temporalSoloDeRiesgo = true) : s.valorComputable = 0 := by
  simp [SeguroDeVida.valorComputable, h]

/-- [LIP 17.Uno] Sin facultad de rescate total se computa la provisión matemática y no el valor de rescate. -/
theorem sinRescateTotal_seComputaLaProvision (s : SeguroDeVida)
    (ht : s.temporalSoloDeRiesgo = false) (h : s.rescateTotalDisponible = false) :
    s.valorComputable = s.provisionMatematica := by
  simp [SeguroDeVida.valorComputable, ht, h]

/-- [LIP 17.Dos] Renta temporal o vitalicia constituida como consecuencia de la entrega de un capital en
dinero, bienes muebles o inmuebles. -/
structure RentaTemporalOVitalicia where
  /-- Valor de capitalización en la fecha del devengo, aplicando las reglas del Impuesto sobre Transmisiones
  Patrimoniales y Actos Jurídicos Documentados. -/
  valorDeCapitalizacion : Centimos := 0
  /-- La renta procede de un seguro de vida. -/
  procedeDeSeguroDeVida : Bool := false
  /-- Valor del seguro conforme al apartado uno del art. 17. -/
  valorDelSeguroDeVida : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 17.Dos] Las rentas temporales o vitalicias se computan por su valor de capitalización, salvo que
procedan de un seguro de vida, en cuyo caso se computan por el valor del apartado uno. -/
def RentaTemporalOVitalicia.valorComputable (r : RentaTemporalOVitalicia) : Centimos :=
  if r.procedeDeSeguroDeVida then r.valorDelSeguroDeVida else r.valorDeCapitalizacion

example : RentaTemporalOVitalicia.valorComputable
    { valorDeCapitalizacion := euros 200000 } = euros 200000 := by decide
example : RentaTemporalOVitalicia.valorComputable
    { valorDeCapitalizacion := euros 200000, procedeDeSeguroDeVida := true,
      valorDelSeguroDeVida := euros 50000 } = euros 50000 := by decide

/-- [LIP 17.Dos] Cuando la renta procede de un seguro de vida no se aplica el valor de capitalización, sino
el del apartado uno. -/
theorem rentaDeSeguroDeVida_noSeCapitaliza (r : RentaTemporalOVitalicia)
    (h : r.procedeDeSeguroDeVida = true) : r.valorComputable = r.valorDelSeguroDeVida := by
  simp [RentaTemporalOVitalicia.valorComputable, h]

/-- [LIP 18] Bienes del art. 18 con su valor de mercado. -/
structure BienDelArticulo18 where
  /-- Es un vehículo de dos o tres ruedas. -/
  esVehiculoDeDosOTresRuedas : Bool := false
  /-- Cilindrada del vehículo, en centímetros cúbicos. -/
  cilindrada : Nat := 0
  /-- Valor de mercado en la fecha del devengo. -/
  valorDeMercado : Centimos := 0
  /-- Valor de las tablas de valoración de vehículos usados aprobadas por el Ministerio, vigentes en la
  fecha del devengo. -/
  valorDeLasTablas : Centimos := 0
  /-- El sujeto pasivo opta por usar las tablas para determinar el valor de mercado. -/
  optaPorLasTablas : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 18] Un vehículo de dos o tres ruedas computa sólo si su cilindrada es igual o superior a 125
centímetros cúbicos. -/
def BienDelArticulo18.cilindradaSuficiente (b : BienDelArticulo18) : Prop :=
  125 ≤ b.cilindrada

instance (b : BienDelArticulo18) : Decidable b.cilindradaSuficiente :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LIP 18] Joyas, pieles de carácter suntuario, automóviles, vehículos de dos o tres ruedas de cilindrada
igual o superior a 125 centímetros cúbicos, embarcaciones de recreo o de deportes náuticos, aviones,
avionetas, veleros y demás aeronaves se computan por el valor de mercado, pudiendo el sujeto pasivo usar las
tablas de valoración de vehículos usados. -/
def BienDelArticulo18.valorComputable (b : BienDelArticulo18) : Centimos :=
  if b.optaPorLasTablas then b.valorDeLasTablas else b.valorDeMercado

example : BienDelArticulo18.cilindradaSuficiente { cilindrada := 125 } := by decide
example : ¬ BienDelArticulo18.cilindradaSuficiente { cilindrada := 124 } := by decide
example : BienDelArticulo18.valorComputable
    { valorDeMercado := euros 20000, valorDeLasTablas := euros 18000, optaPorLasTablas := true } =
    euros 18000 := by decide
example : BienDelArticulo18.valorComputable { valorDeMercado := euros 20000 } = euros 20000 := by decide

/-- [LIP 18] Un vehículo de dos o tres ruedas de 124 centímetros cúbicos queda fuera del precepto: sólo
computa desde 125 centímetros cúbicos. -/
theorem vehiculoDe124cc_noComputa (b : BienDelArticulo18) (h : b.cilindrada = 124) :
    ¬ b.cilindradaSuficiente := by
  simp [BienDelArticulo18.cilindradaSuficiente, h]

/-- [LIP 18] Las tablas ministeriales son una opción del sujeto pasivo y no sustituyen al valor de mercado
cuando no se usan. -/
theorem sinTablas_seComputaElValorDeMercado (b : BienDelArticulo18)
    (h : b.optaPorLasTablas = false) : b.valorComputable = b.valorDeMercado := by
  simp [BienDelArticulo18.valorComputable, h]

/-- [LIP 19.Uno] Los objetos de arte y las antigüedades se computan por el valor de mercado en la fecha de
devengo del Impuesto. -/
def valorDeMercadoDeLosObjetosDeArte (valorDeMercado : Centimos) : Centimos := valorDeMercado

/-- [LIP 20] [LIP 21] [LIP 23] Criterios del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados a los que la ley remite la valoración de los derechos reales de disfrute y de la nuda
propiedad, de las concesiones administrativas y de las opciones de contrato. La ley no fija un cómputo
propio y los importes se reciben como parámetro. -/
structure CriteriosDelITPAJD where
  /-- Valor del derecho real de disfrute o de la nuda propiedad. -/
  valorDelDerechoReal : Centimos := 0
  /-- Valor de la concesión administrativa. -/
  valorDeLaConcesion : Centimos := 0
  /-- Valor de la opción de contrato. -/
  valorDeLaOpcion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 20] Los derechos reales de disfrute y la nuda propiedad se valoran con arreglo a los criterios del
Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
def CriteriosDelITPAJD.valorDelDerechoRealComputable (c : CriteriosDelITPAJD) : Centimos :=
  c.valorDelDerechoReal

/-- [LIP 21] Las concesiones administrativas para la explotación de servicios o bienes de dominio o
titularidad pública, cualquiera que sea su duración, se valoran con arreglo a los criterios del Impuesto
sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
def CriteriosDelITPAJD.valorDeLaConcesionComputable (c : CriteriosDelITPAJD) : Centimos :=
  c.valorDeLaConcesion

/-- [LIP 23] Las opciones de contrato se valoran de acuerdo con lo que establece el Impuesto sobre
Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
def CriteriosDelITPAJD.valorDeLaOpcionComputable (c : CriteriosDelITPAJD) : Centimos :=
  c.valorDeLaOpcion

/-- [LIP 22] Derechos derivados de la propiedad intelectual e industrial adquiridos de terceros. -/
structure DerechoAdquiridoDeTerceros where
  /-- Valor de adquisición del derecho. -/
  valorDeAdquisicion : Centimos := 0
  /-- El derecho está afecto a una actividad empresarial o profesional, en cuyo caso rige el art. 11. -/
  afectoAActividadEmpresarialOProfesional : Bool := false
  /-- Valor que resulta de aplicar el art. 11. -/
  valorSegunElArt11 : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 22] Los derechos derivados de la propiedad intelectual e industrial adquiridos de terceros se
incluyen en el patrimonio del adquirente por su valor de adquisición, sin perjuicio de lo previsto en el
art. 11. -/
def DerechoAdquiridoDeTerceros.valorComputable (d : DerechoAdquiridoDeTerceros) : Centimos :=
  if d.afectoAActividadEmpresarialOProfesional then d.valorSegunElArt11 else d.valorDeAdquisicion

example : DerechoAdquiridoDeTerceros.valorComputable
    { valorDeAdquisicion := euros 60000 } = euros 60000 := by decide
example : DerechoAdquiridoDeTerceros.valorComputable
    { valorDeAdquisicion := euros 60000, afectoAActividadEmpresarialOProfesional := true,
      valorSegunElArt11 := euros 45000 } = euros 45000 := by decide

/-- [LIP 22] Sin afectación a una actividad empresarial o profesional el derecho se computa por su valor de
adquisición. -/
theorem derechoSinAfectacion_porElValorDeAdquisicion (d : DerechoAdquiridoDeTerceros)
    (h : d.afectoAActividadEmpresarialOProfesional = false) :
    d.valorComputable = d.valorDeAdquisicion := by
  simp [DerechoAdquiridoDeTerceros.valorComputable, h]

/-- [LIP 24] Los demás bienes y derechos de contenido económico atribuibles al sujeto pasivo se valoran por
su precio de mercado en la fecha del devengo del Impuesto. -/
def valorDeMercadoDeLosDemasBienes (precioDeMercado : Centimos) : Centimos := precioDeMercado

/-! ## Artículos 25 a 27: deudas, determinación de la base imponible y tasación pericial -/

/-- [LIP 25] Deuda con su nominal y los datos que condicionan su deducibilidad. -/
structure Deuda where
  /-- Importe nominal a la fecha del devengo del impuesto. -/
  nominal : Centimos := 0
  /-- La deuda está debidamente justificada. -/
  justificada : Bool := false
  /-- Se trata de una cantidad avalada. -/
  esCantidadAvalada : Bool := false
  /-- El avalista está obligado a pagar por haberse ejercitado el derecho contra el deudor principal y
  resultar éste fallido, o por haberse ejercitado el derecho contra el avalista en la obligación solidaria. -/
  avalistaObligadoAPagar : Bool := false
  /-- Es la hipoteca que garantiza el precio aplazado en la adquisición de un bien. -/
  esHipotecaQueGarantizaPrecioAplazado : Bool := false
  /-- La deuda se contrajo para adquirir bienes o derechos exentos. -/
  paraAdquirirBienesExentos : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 25.Uno] [LIP 25.Dos] [LIP 25.Tres] Una deuda es deducible cuando está debidamente justificada, no
es una cantidad avalada mientras el avalista no esté obligado a pagar, no es la hipoteca que garantiza el
precio aplazado y no se contrajo para adquirir bienes o derechos exentos. -/
def Deuda.esDeducible (d : Deuda) : Prop :=
  d.justificada = true ∧
    (d.esCantidadAvalada = false ∨ d.avalistaObligadoAPagar = true) ∧
      d.esHipotecaQueGarantizaPrecioAplazado = false ∧
        d.paraAdquirirBienesExentos = false

instance (d : Deuda) : Decidable d.esDeducible := by
  unfold Deuda.esDeducible
  infer_instance

example : Deuda.esDeducible { justificada := true } := by decide
example : ¬ Deuda.esDeducible { justificada := false } := by decide
example : ¬ Deuda.esDeducible { justificada := true, paraAdquirirBienesExentos := true } := by decide
example : ¬ Deuda.esDeducible { justificada := true, esHipotecaQueGarantizaPrecioAplazado := true } := by decide
example : ¬ Deuda.esDeducible { justificada := true, esCantidadAvalada := true } := by decide
example : Deuda.esDeducible
    { justificada := true, esCantidadAvalada := true, avalistaObligadoAPagar := true } := by decide

/-- [LIP 25.Dos] Una cantidad avalada sólo es deducible cuando el avalista está obligado a pagar por
haberse ejercitado el derecho contra el deudor principal y resultar éste fallido, o por haberse ejercitado
el derecho contra el avalista en la obligación solidaria. -/
theorem cantidadAvalada_exigeAvalistaObligado (d : Deuda)
    (ha : d.esCantidadAvalada = true) (hd : d.esDeducible) : d.avalistaObligadoAPagar = true := by
  rcases hd with ⟨-, h | h, -, -⟩
  · rw [ha] at h
    exact Bool.noConfusion h
  · exact h

/-- [LIP 25.Tres] La hipoteca que garantiza el precio aplazado no se deduce, sin perjuicio de que sí se
deduzca el precio aplazado garantizado: son dos importes distintos. -/
theorem hipotecaDelPrecioAplazado_noSeDeduce (d : Deuda)
    (h : d.esHipotecaQueGarantizaPrecioAplazado = true) : ¬ d.esDeducible := by
  rintro ⟨-, -, h3, -⟩
  rw [h] at h3
  exact Bool.noConfusion h3

/-- [LIP 25.Tres] Cuando la exención es parcial, es deducible la parte proporcional de las deudas contraídas
para adquirir los bienes exentos. -/
def deudaProporcionalALaExencionParcial (nominal : Centimos) (porcentajeGravado : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos nominal porcentajeGravado

example : deudaProporcionalALaExencionParcial (euros 100000) 2500 = euros 25000 := by decide
example : deudaProporcionalALaExencionParcial (euros 100000) 0 = 0 := by decide

/-- [LIP 25.Tres] Con exención total del bien no se deduce ninguna parte de la deuda; con exención parcial
sólo la parte proporcional que corresponde a la porción no exenta. -/
theorem exencionTotal_ningunaDeudaDeducible (nominal : Centimos) :
    deudaProporcionalALaExencionParcial nominal 0 = 0 :=
  aplicarPuntosBasicos_cero 0

/-- [LIP 26] Régimen de determinación de la base imponible. -/
inductive MetodoDeDeterminacion where
  /-- Estimación directa, régimen general. -/
  | estimacionDirecta
  /-- Estimación indirecta, cuando concurren las circunstancias del art. 50 de la Ley General Tributaria. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [LIP 26] Con carácter general la base imponible se determina en régimen de estimación directa; cuando
concurren las circunstancias del art. 50 de la Ley General Tributaria se aplica la estimación indirecta. -/
def metodoDeDeterminacion (concurrenLasCircunstanciasDelArt50LGT : Bool) : MetodoDeDeterminacion :=
  if concurrenLasCircunstanciasDelArt50LGT then .estimacionIndirecta else .estimacionDirecta

example : metodoDeDeterminacion false = .estimacionDirecta := by decide
example : metodoDeDeterminacion true = .estimacionIndirecta := by decide

/-- [LIP 26] El régimen general es la estimación directa: la indirecta sólo se aplica cuando concurren las
circunstancias del art. 50 de la Ley General Tributaria, que no forma parte de esta ley. -/
theorem sinCircunstanciasLGT_estimacionDirecta :
    metodoDeDeterminacion false = .estimacionDirecta := by decide

/-- [LIP 27] Clase de bien o derecho a efectos del alcance de la tasación pericial contradictoria. -/
inductive ClaseDeBienTasable where
  /-- Bien del art. 18: joyas, pieles, vehículos, embarcaciones y aeronaves. -/
  | delArticulo18
  /-- Bien del art. 19: objetos de arte y antigüedades. -/
  | delArticulo19
  /-- Bien del art. 24: demás bienes y derechos de contenido económico. -/
  | delArticulo24
  /-- Bien o derecho de los arts. 10 a 17, 20 a 23 y 25. -/
  | deOtroArticulo
  deriving Repr, DecidableEq

/-- [LIP 27] La tasación pericial contradictoria sólo se aplica a los bienes y derechos de los arts. 18, 19
y 24, excepto cuando se hace uso de las tablas de valoración del párrafo segundo del art. 18. -/
def admiteTasacionPericialContradictoria (clase : ClaseDeBienTasable)
    (usaLasTablasDelArt18 : Bool) : Prop :=
  (clase = .delArticulo18 ∨ clase = .delArticulo19 ∨ clase = .delArticulo24) ∧
    ¬ (clase = .delArticulo18 ∧ usaLasTablasDelArt18 = true)

instance (clase : ClaseDeBienTasable) (usa : Bool) :
    Decidable (admiteTasacionPericialContradictoria clase usa) := by
  unfold admiteTasacionPericialContradictoria
  infer_instance

example : admiteTasacionPericialContradictoria .delArticulo19 false := by decide
example : admiteTasacionPericialContradictoria .delArticulo24 false := by decide
example : admiteTasacionPericialContradictoria .delArticulo18 false := by decide
example : ¬ admiteTasacionPericialContradictoria .delArticulo18 true := by decide
example : ¬ admiteTasacionPericialContradictoria .deOtroArticulo false := by decide

/-- [LIP 27] Las joyas, los vehículos y los demás bienes del art. 18 admiten tasación pericial
contradictoria mientras el sujeto pasivo no haya optado por las tablas ministeriales. -/
theorem articulo18SinTablas_admiteTasacion (clase : ClaseDeBienTasable)
    (h : clase = .delArticulo18) : admiteTasacionPericialContradictoria clase false := by
  refine ⟨Or.inl h, ?_⟩
  simp [h]

/-- [LIP 27] Con las tablas del art. 18 no hay tasación pericial contradictoria: la opción del sujeto pasivo
cierra esa vía. -/
theorem articulo18ConTablas_noAdmiteTasacion :
    ¬ admiteTasacionPericialContradictoria .delArticulo18 true := by decide

/-! ## Artículo 28: base liquidable y mínimo exento -/

/-- [LIP 28.Dos] Mínimo exento estatal de 700.000 euros, aplicable cuando la Comunidad Autónoma no ha
regulado el suyo. -/
def MinimoExentoEstatal : Centimos := euros 700000

/-- [LIP 28.Uno] [LIP 28.Dos] Mínimo exento aplicable: el importe aprobado por la Comunidad Autónoma o, si
no lo ha regulado, los 700.000 euros del apartado dos. -/
def minimoExento (aprobadoPorLaComunidadAutonoma : Option Centimos) : Centimos :=
  match aprobadoPorLaComunidadAutonoma with
  | some m => m
  | none => MinimoExentoEstatal

/-- [LIP 28.Tres] El mínimo exento de 700.000 euros se aplica también a los sujetos pasivos no residentes que
tributan por obligación personal y a los sujetos pasivos sometidos a obligación real, que no toman el mínimo
autonómico. -/
def minimoExentoAplicable (o : Obligacion) (residenteHabitualEnEspana : Bool)
    (aprobadoPorLaComunidadAutonoma : Option Centimos) : Centimos :=
  if o = .real then MinimoExentoEstatal
  else if residenteHabitualEnEspana then minimoExento aprobadoPorLaComunidadAutonoma
  else MinimoExentoEstatal

example : MinimoExentoEstatal = 70000000 := by decide
example : minimoExento none = 70000000 := by decide
example : minimoExento (some (euros 500000)) = 50000000 := by decide
example : minimoExentoAplicable .real true (some (euros 500000)) = 70000000 := by decide
example : minimoExentoAplicable .personal true (some (euros 500000)) = 50000000 := by decide
example : minimoExentoAplicable .personal false (some (euros 500000)) = 70000000 := by decide

/-- [LIP 28.Tres] La obligación real no toma nunca el mínimo exento autonómico: aplica siempre los 700.000
euros del apartado dos. -/
theorem obligacionReal_minimoEstatal (m : Option Centimos) (r : Bool) :
    minimoExentoAplicable .real r m = MinimoExentoEstatal := by
  simp [minimoExentoAplicable]

/-- [LIP 28.Uno] [LIP 28.Dos] La base imponible se reduce en el mínimo exento; la base liquidable no puede
ser negativa. -/
def baseLiquidable (baseImponible : Saldo) (minimo : Centimos) : Centimos :=
  (baseImponible - Int.ofNat minimo).toNat

example : baseLiquidable 100000000 MinimoExentoEstatal = 30000000 := by decide
example : baseLiquidable 70000000 MinimoExentoEstatal = 0 := by decide
example : baseLiquidable 50000000 MinimoExentoEstatal = 0 := by decide
example : baseLiquidable (-5000000) MinimoExentoEstatal = 0 := by decide
example : baseLiquidable 90000000 (minimoExento (some (euros 500000))) = 40000000 := by decide

/-- [LIP 28.Uno] [LIP 28.Dos] La base liquidable es la base imponible minorada en el mínimo exento: un
patrimonio neto de 1.000.000 € con el mínimo de 700.000 € deja una base liquidable de 300.000 €. -/
theorem baseLiquidable_deUnMillon :
    baseLiquidable (euros 1000000) MinimoExentoEstatal = euros 300000 := by decide

/-- [LIP 28] Un patrimonio neto inferior al mínimo exento no genera base liquidable: la reducción no puede
dejar una base negativa. -/
theorem baseLiquidable_noNegativa (b : Saldo) (m : Centimos) :
    baseLiquidable b m = (b - Int.ofNat m).toNat :=
  rfl

/-! ## Artículo 29: devengo -/

/-- [LIP 29] Fecha de devengo del impuesto. -/
structure Devengo where
  /-- Día del mes. -/
  dia : Nat := 31
  /-- Mes del año. -/
  mes : Nat := 12
  deriving Repr, DecidableEq

/-- [LIP 29] El Impuesto se devenga el 31 de diciembre de cada año. -/
def devengoAnual : Devengo := ⟨31, 12⟩

/-- [LIP 29] El impuesto afecta al patrimonio del cual sea titular el sujeto pasivo en la fecha del devengo,
de modo que el bien transmitido antes del 31 de diciembre no se computa. -/
def seComputaElPatrimonioDelDevengo (h : HechoImponible) : Prop := h.seRealiza

instance (h : HechoImponible) : Decidable (seComputaElPatrimonioDelDevengo h) :=
  inferInstanceAs (Decidable h.seRealiza)

example : devengoAnual = ⟨31, 12⟩ := by decide
example : seComputaElPatrimonioDelDevengo { titularidadEnElDevengo := true } := by decide
example : ¬ seComputaElPatrimonioDelDevengo { } := by decide

/-- [LIP 29] El devengo es el último día del año: quien transmite el bien el 30 de diciembre ya no es
titular en la fecha del devengo y el bien no se le computa. -/
theorem devengo_esElUltimoDiaDelAnio : devengoAnual.dia = 31 ∧ devengoAnual.mes = 12 :=
  ⟨rfl, rfl⟩

/-- [LIP 29] Un bien del que no se es titular en la fecha del devengo no forma parte del patrimonio
computable, con independencia de que se haya poseído durante el resto del año. -/
theorem sinTitularidadEnElDevengo_noComputa (h : HechoImponible)
    (ht : h.titularidadEnElDevengo = false) : ¬ seComputaElPatrimonioDelDevengo h :=
  sinTitularidad_noHayHechoImponible h ht

/-! ## Artículo 30: cuota íntegra y tarifa estatal -/

/-- [LIP 30.2] Escala estatal del Impuesto, aplicable cuando la Comunidad Autónoma no ha aprobado la suya.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo aplicable (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 167.129,45 | 0,20 |
| 167.129,45 | 334,26 | 167.123,43 | 0,30 |
| 334.252,88 | 835,63 | 334.246,87 | 0,50 |
| 668.499,75 | 2.506,86 | 668.499,76 | 0,90 |
| 1.336.999,51 | 8.523,36 | 1.336.999,50 | 1,30 |
| 2.673.999,01 | 25.904,35 | 2.673.999,02 | 1,70 |
| 5.347.998,03 | 71.362,33 | 5.347.998,03 | 2,10 |
| 10.695.996,06 | 183.670,29 | En adelante | 3,50 | -/
def escalaEstatal : List Tramo :=
  [ ⟨eurosC 0 0, eurosC 0 0, 20⟩
  , ⟨eurosC 167129 45, eurosC 334 26, 30⟩
  , ⟨eurosC 334252 88, eurosC 835 63, 50⟩
  , ⟨eurosC 668499 75, eurosC 2506 86, 90⟩
  , ⟨eurosC 1336999 51, eurosC 8523 36, 130⟩
  , ⟨eurosC 2673999 01, eurosC 25904 35, 170⟩
  , ⟨eurosC 5347998 03, eurosC 71362 33, 210⟩
  , ⟨eurosC 10695996 06, eurosC 183670 29, 350⟩
  ]

/-- [LIP 30.2] Anchuras de la columna «Resto base liquidable – Hasta euros» de la tabla del art. 30.2, en
céntimos: la primera arranca en 0 y las demás miden el tramo que empieza en el `hasta` anterior. -/
def anchurasDeLosTramos : List Centimos :=
  [ eurosC 167129 45, eurosC 167123 43, eurosC 334246 87, eurosC 668499 76
  , eurosC 1336999 50, eurosC 2673999 02, eurosC 5347998 03 ]

/-- [LIP 30.2] Las anchuras declaradas en la tercera columna de la tabla son exactamente las diferencias
entre los `hasta` consecutivos de la primera: la tabla no tiene ningún tramo transcrito de más ni de menos. -/
theorem anchuras_coincidenConLosTramos :
    (escalaEstatal.drop 1).map (fun t => t.hasta) = (anchurasDeLosTramos.scanl (· + ·) 0).drop 1 := by
  decide

/-- [LIP 30.2] Bases liquidables en las que arranca cada tramo de la escala estatal, en céntimos. -/
def basesDeLaEscalaEstatal : List Centimos :=
  escalaEstatal.map (·.hasta)

/-- [LIP 30.2] Tipos marginales de la escala estatal, en puntos básicos. -/
def tiposDeLaEscalaEstatal : List PuntosBasicos :=
  escalaEstatal.map (·.tipoRestoPB)

/-- [LIP 30.2] Verificación de la tabla: los tipos marginales son el 0,20 %, el 0,30 %, el 0,50 %, el
0,90 %, el 1,30 %, el 1,70 %, el 2,10 % y el 3,50 %. -/
theorem tiposDeLaEscalaEstatal_valores :
    tiposDeLaEscalaEstatal = [20, 30, 50, 90, 130, 170, 210, 350] := by decide

/-- [LIP 30.2] Verificación de la tabla: las bases en las que arranca cada tramo son 0, 167.129,45,
334.252,88, 668.499,75, 1.336.999,51, 2.673.999,01, 5.347.998,03 y 10.695.996,06 euros. -/
theorem basesDeLaEscalaEstatal_valores :
    basesDeLaEscalaEstatal =
      [0, 16712945, 33425288, 66849975, 133699951, 267399901, 534799803, 1069599606] := by decide

/-- [LIP 30.2] Diferencia, en céntimos, entre la cuota íntegra acumulada que declara cada tramo de la tabla
y la que resulta de acumular el tramo anterior con su propio tipo. -/
def desajustesAcumuladosDeLaEscala (tramos : List Tramo) : List Centimos :=
  (tramos.zip (tramos.drop 1)).map fun (t, tSig) =>
    tSig.cuotaAcumulada -
      (t.cuotaAcumulada + aplicarPuntosBasicos (tSig.hasta - t.hasta) t.tipoRestoPB)

/-- [LIP 30.2] Coherencia acumulada de la tabla, admitiendo el desfase de un céntimo que introduce el
redondeo al céntimo de las cuotas publicadas: cada cuota acumulada es la del tramo anterior más el tipo de
ese tramo aplicado a su anchura, o bien esa cantidad más un céntimo. -/
def escalaCoherenteAlCentimo (tramos : List Tramo) : Bool :=
  (tramos.zip (tramos.drop 1)).all fun (t, tSig) =>
    let esperada := t.cuotaAcumulada + aplicarPuntosBasicos (tSig.hasta - t.hasta) t.tipoRestoPB
    tSig.cuotaAcumulada == esperada || tSig.cuotaAcumulada == esperada + 1

/-- [LIP 30.2] Los desajustes de la tabla son 1, 0, 0, 1, 0, 0 y 1 céntimos: ninguna cuota acumulada se
aparta de la que resulta de los tramos anteriores en más de un céntimo. -/
theorem desajustesAcumuladosDeLaEscala_valores :
    desajustesAcumuladosDeLaEscala escalaEstatal = [1, 0, 0, 1, 0, 0, 1] := by decide

/-- [LIP 30.2] La coherencia acumulada de la tabla del art. 30.2 se verifica tramo a tramo: cada cuota
íntegra acumulada es la del tramo precedente más el tipo marginal aplicado a la anchura del tramo, con el
margen de un céntimo por redondeo. -/
theorem escalaEstatal_coherenteAlCentimo : escalaCoherenteAlCentimo escalaEstatal = true := by decide

/-- [LIP 30.2] La cuota acumulada del segundo tramo, 334,26 €, es el 0,20 % de la anchura del primero,
167.129,45 €, redondeado al céntimo: el cálculo exacto da 33.425 céntimos y la tabla declara 33.426. -/
theorem primerTramo_cuotaAcumulada :
    aplicarPuntosBasicos (eurosC 167129 45) 20 = 33425 ∧
      ((escalaEstatal.drop 1).head?).map (·.cuotaAcumulada) = some 33426 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 30.2] La cuota acumulada del tercer tramo es la del segundo más el 0,30 % de la anchura del
segundo: 835,63 € es 334,26 € más el 0,30 % de 167.123,43 €, sin desfase. -/
theorem segundoTramo_cuotaAcumulada :
    ((escalaEstatal.drop 2).head?).map (·.cuotaAcumulada) =
      some (33426 + aplicarPuntosBasicos (eurosC 167123 43) 30) := by decide

/-- [LIP 30.2] La cuota acumulada del último tramo, 183.670,29 €, es la del séptimo más el 2,10 % de la
anchura del séptimo, 5.347.998,03 €, más el céntimo de redondeo. -/
theorem ultimoTramo_cuotaAcumulada :
    (escalaEstatal.getLast?).map (·.cuotaAcumulada) =
      some (7136233 + aplicarPuntosBasicos (eurosC 5347998 03) 210 + 1) := by decide

/-- [LIP 30.2] Los tipos marginales de la escala no decrecen: la tarifa es progresiva en todos sus tramos. -/
theorem escalaEstatal_tiposNoDecrecen :
    (escalaEstatal.zip (escalaEstatal.drop 1)).all
      (fun (t, tSig) => t.tipoRestoPB ≤ tSig.tipoRestoPB) := by decide

/-- [LIP 30.1] [LIP 30.2] [LIP 30.3] Escala aplicable a la base liquidable: la aprobada por la Comunidad
Autónoma o, en su defecto, la estatal. -/
def escalaAplicable (escalaAutonomica : Option (List Tramo)) : List Tramo :=
  match escalaAutonomica with
  | some e => e
  | none => escalaEstatal

/-- [LIP 30.3] La tarifa aplicable en el caso de obligación real es la estatal del apartado dos, y la misma
rige para los sujetos pasivos no residentes que tributan por obligación personal. -/
def escalaAplicablePorObligacion (o : Obligacion) (escalaAutonomica : Option (List Tramo)) : List Tramo :=
  if o = .real then escalaEstatal else escalaAplicable escalaAutonomica

/-- [LIP 30.3] En la obligación real se aplica siempre la escala estatal, cualquiera que sea la escala
autonómica que exista. -/
theorem obligacionReal_escalaEstatal (e : Option (List Tramo)) :
    escalaAplicablePorObligacion .real e = escalaEstatal := by
  simp [escalaAplicablePorObligacion]

/-- [LIP 30] Cuota íntegra: la base liquidable gravada a los tipos de la escala aplicable. -/
def cuotaIntegra (escala : List Tramo) (base : Centimos) : Centimos :=
  aplicarTarifa escala base

/-- [LIP 30.2] Cuota íntegra con la escala estatal, aplicable también en la obligación real. -/
def cuotaIntegraEstatal (base : Centimos) : Centimos :=
  aplicarTarifa escalaEstatal base

example : cuotaIntegraEstatal 0 = 0 := by decide
example : cuotaIntegraEstatal (euros 100000) = euros 200 := by decide
example : cuotaIntegraEstatal (eurosC 167129 45) = eurosC 334 26 := by decide
example : cuotaIntegraEstatal (euros 300000) = eurosC 732 87 := by decide
example : cuotaIntegraEstatal (eurosC 10695996 06) = eurosC 183670 29 := by decide
example : cuotaIntegraEstatal (eurosC 10695996 06 + euros 100) = eurosC 183670 29 + 350 := by decide

/-- [LIP 30.2] Una base liquidable de 300.000 € tributa 334,26 € por el primer tramo y el 0,30 % de los
132.870,55 € restantes: 732,87 €. -/
theorem cuotaIntegra_a300000 :
    cuotaIntegraEstatal (euros 300000) =
      eurosC 334 26 + aplicarPuntosBasicos (euros 300000 - eurosC 167129 45) 30 ∧
        cuotaIntegraEstatal (euros 300000) = eurosC 732 87 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 30] La cuota íntegra en la obligación real se calcula con la escala estatal, con independencia de la
escala autonómica que exista. -/
theorem cuotaIntegraObligacionReal (e : Option (List Tramo)) (b : Centimos) :
    cuotaIntegra (escalaAplicablePorObligacion .real e) b = cuotaIntegra escalaEstatal b := by
  simp [escalaAplicablePorObligacion, cuotaIntegra]

/-! ## Artículo 31: límite de la cuota íntegra -/

/-- [LIP 31.Uno] Datos del límite conjunto de la cuota íntegra del Impuesto sobre el Patrimonio y de las
cuotas del Impuesto sobre la Renta de las Personas Físicas. -/
structure LimiteDeCuotas where
  /-- Cuota íntegra del Impuesto sobre el Patrimonio. -/
  cuotaIntegraDelPatrimonio : Centimos := 0
  /-- Cuota del Impuesto sobre el Patrimonio que queda tras las deducciones y bonificaciones de los arts. 32
  y 33, que es lo que entra en el límite con la lectura alternativa del criterio. -/
  cuotaDelPatrimonioTrasDeduccionesYBOnificaciones : Centimos := 0
  /-- Cuotas del Impuesto sobre la Renta de las Personas Físicas. -/
  cuotaIntegraDelIRPF : Centimos := 0
  /-- Base imponible general del Impuesto sobre la Renta de las Personas Físicas. -/
  baseImponibleGeneralDelIRPF : Centimos := 0
  /-- Base imponible del ahorro del Impuesto sobre la Renta de las Personas Físicas. -/
  baseImponibleDelAhorroDelIRPF : Centimos := 0
  /-- [LIP 31.Uno] Parte de la base imponible del ahorro derivada de ganancias y pérdidas patrimoniales
  que corresponda al saldo positivo de las obtenidas por transmisiones de elementos patrimoniales adquiridos
  o de mejoras realizadas en los mismos con más de un año de antelación a la fecha de transmisión. -/
  parteDeLaBaseDelAhorroConMasDeUnAnio : Centimos := 0
  /-- [LIP 31.Uno] Parte de las cuotas íntegras del Impuesto sobre la Renta de las Personas Físicas
  correspondiente a esa parte de la base imponible del ahorro. -/
  cuotaDelIRPFCorrespondienteAEsasGanancias : Centimos := 0
  /-- [LIP 31.Uno] Parte del Impuesto sobre el Patrimonio que corresponde a elementos patrimoniales que,
  por su naturaleza o destino, no son susceptibles de producir los rendimientos gravados por la Ley del
  Impuesto sobre la Renta de las Personas Físicas. -/
  cuotaDelPatrimonioDeElementosImproductivos : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 31.Uno] Suma de las bases imponibles del IRPF que sirve de límite: la general más la del ahorro
sin la parte derivada de ganancias de más de un año. -/
def baseComputableDelLimite (l : LimiteDeCuotas) : Centimos :=
  l.baseImponibleGeneralDelIRPF +
    (l.baseImponibleDelAhorroDelIRPF - l.parteDeLaBaseDelAhorroConMasDeUnAnio)

/-- [LIP 31.Uno] Límite conjunto: el 60 por 100 de la suma de las bases imponibles del Impuesto sobre la Renta
de las Personas Físicas. -/
def limiteConjunto (l : LimiteDeCuotas) : Centimos :=
  aplicarPorcentaje (baseComputableDelLimite l) 60

/-- [LIP 31.Uno] Cuota del Impuesto sobre el Patrimonio que entra en el cómputo del límite. El criterio
decide si es la cuota íntegra, como dice el precepto, o la que queda tras las deducciones y bonificaciones de
los arts. 32 y 33. -/
def cuotaDelPatrimonioComputable (l : LimiteDeCuotas) (c : Criterios := {}) : Centimos :=
  if c.limiteSobreLaCuotaIntegra then l.cuotaIntegraDelPatrimonio
  else l.cuotaDelPatrimonioTrasDeduccionesYBOnificaciones

/-- [LIP 31.Uno] [LIP 31.Uno] Suma de cuotas que se compara con el límite: las del Impuesto sobre el
Patrimonio y el IRPF, sin la parte de la cuota del IRPF correspondiente a las ganancias de más de un año ni la
parte del Impuesto sobre el Patrimonio de los elementos improductivos. -/
def sumaDeCuotasComputables (l : LimiteDeCuotas) (c : Criterios := {}) : Centimos :=
  (cuotaDelPatrimonioComputable l c - l.cuotaDelPatrimonioDeElementosImproductivos) +
    (l.cuotaIntegraDelIRPF - l.cuotaDelIRPFCorrespondienteAEsasGanancias)

/-- [LIP 31.Uno] Exceso de la suma de cuotas sobre el límite conjunto. -/
def excesoSobreElLimite (l : LimiteDeCuotas) (c : Criterios := {}) : Centimos :=
  sumaDeCuotasComputables l c - limiteConjunto l

/-- [LIP 31.Uno] Reducción de la cuota del Impuesto sobre el Patrimonio: la necesaria para alcanzar el
límite, sin que pueda exceder del 80 por 100 de la cuota. -/
def reduccionPorLimite (l : LimiteDeCuotas) (c : Criterios := {}) : Centimos :=
  minCentimos (excesoSobreElLimite l c) (aplicarPorcentaje (cuotaDelPatrimonioComputable l c) 80)

/-- [LIP 31.Uno] Cuota del Impuesto sobre el Patrimonio después de aplicar el límite. -/
def cuotaTrasElLimite (l : LimiteDeCuotas) (c : Criterios := {}) : Centimos :=
  cuotaDelPatrimonioComputable l c - reduccionPorLimite l c

theorem minCentimos_eq_right (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · next hle => exact Nat.le_antisymm hle h
  · rfl

/-- Dos porcentajes complementarios que suman cien dejan, como mucho, el importe de partida: la parte que se
aplica por uno no puede aplicarse también por el otro. -/
theorem porcentajesComplementarios (q a b : Centimos) (h : a + b = 100) :
    aplicarPorcentaje q a + aplicarPorcentaje q b ≤ q := by
  unfold aplicarPorcentaje
  have hq : q * a + q * b = q * 100 := by rw [← Nat.mul_add, h]
  have hmul : (q * a / 100 + q * b / 100) * 100 ≤ q * 100 := by
    rw [Nat.add_mul, ← hq]
    exact Nat.add_le_add (Nat.div_mul_le_self (q * a) 100) (Nat.div_mul_le_self (q * b) 100)
  exact Nat.le_of_mul_le_mul_right hmul (by decide : 0 < 100)

/-- El 80 por 100 y el 20 por 100 de una cuota suman, como mucho, la cuota: es lo que deja el suelo del 20
por 100 al límite del art. 31.Uno.c). -/
theorem veinteMasOchenta_noSuperanLaCuota (q : Centimos) :
    aplicarPorcentaje q 80 + aplicarPorcentaje q 20 ≤ q :=
  porcentajesComplementarios q 80 20 (by decide)

/-- El 20 por 100 de una cuota no excede lo que queda de ella tras restar el 80 por 100. -/
theorem veinte_noExcedeElRestoDelOchenta (q : Centimos) :
    aplicarPorcentaje q 20 ≤ q - aplicarPorcentaje q 80 := by
  have h := veinteMasOchenta_noSuperanLaCuota q
  rw [Nat.add_comm] at h
  exact Nat.le_sub_of_add_le h

/-- [LIP 31.Uno] Un límite conjunto de 400.000 € de bases imponibles del IRPF son 240.000 € de límite. -/
theorem limiteConjunto_esElSesentaPorCiento (l : LimiteDeCuotas) :
    limiteConjunto l = aplicarPorcentaje (baseComputableDelLimite l) 60 :=
  rfl

/-- Datos del límite con 100.000 € de cuota del Impuesto sobre el Patrimonio, 200.000 € de cuota del IRPF y
400.000 € de bases imponibles del IRPF. -/
def limiteDeEjemplo : LimiteDeCuotas :=
  { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 200000,
    baseImponibleGeneralDelIRPF := euros 300000, baseImponibleDelAhorroDelIRPF := euros 100000 }

example : limiteConjunto limiteDeEjemplo = euros 240000 := by decide
example : sumaDeCuotasComputables limiteDeEjemplo = euros 300000 := by decide
example : excesoSobreElLimite limiteDeEjemplo = euros 60000 := by decide
example : reduccionPorLimite limiteDeEjemplo = euros 60000 := by decide
example : cuotaTrasElLimite limiteDeEjemplo = euros 40000 := by decide

/-- Los mismos datos con 500.000 € de cuota del IRPF: el exceso de 360.000 € supera el 80 por 100 de la
cuota del Impuesto sobre el Patrimonio, que es de 80.000 €. -/
def limiteConExcesoQueSuperaElOchenta : LimiteDeCuotas :=
  { limiteDeEjemplo with cuotaIntegraDelIRPF := euros 500000 }

example : excesoSobreElLimite limiteConExcesoQueSuperaElOchenta = euros 360000 := by decide
example : reduccionPorLimite limiteConExcesoQueSuperaElOchenta = euros 80000 := by decide
example : cuotaTrasElLimite limiteConExcesoQueSuperaElOchenta = euros 20000 := by decide

/-- [LIP 31.Uno] La reducción nunca excede del 80 por 100 de la cuota del Impuesto sobre el Patrimonio.
-/
theorem reduccion_noExcedeDelOchenta (l : LimiteDeCuotas) (c : Criterios) :
    reduccionPorLimite l c ≤ aplicarPorcentaje (cuotaDelPatrimonioComputable l c) 80 :=
  minCentimos_le_der _ _

/-- [LIP 31.Uno] La reducción tampoco excede del exceso que la motiva: sólo se reduce lo necesario para
alcanzar el límite. -/
theorem reduccion_noExcedeDelExceso (l : LimiteDeCuotas) (c : Criterios) :
    reduccionPorLimite l c ≤ excesoSobreElLimite l c :=
  minCentimos_le_izq _ _

/-- [LIP 31.Uno] Cuando el exceso sobre el límite alcanza el 80 por 100 de la cuota, la reducción se agota
en ese 80 por 100 y la cuota a ingresar no baja del 20 por 100 de la cuota íntegra: es el escudo fiscal con
suelo. -/
theorem cuotaTrasElLimite_noBajaDelVeinte (l : LimiteDeCuotas) (c : Criterios)
    (h : aplicarPorcentaje (cuotaDelPatrimonioComputable l c) 80 ≤ excesoSobreElLimite l c) :
    aplicarPorcentaje (cuotaDelPatrimonioComputable l c) 20 ≤ cuotaTrasElLimite l c := by
  have hred : reduccionPorLimite l c = aplicarPorcentaje (cuotaDelPatrimonioComputable l c) 80 :=
    minCentimos_eq_right _ _ h
  unfold cuotaTrasElLimite
  rw [hred]
  exact veinte_noExcedeElRestoDelOchenta _

/-- [LIP 31.Uno] Con el suelo del 80 por 100 la reducción deja siempre 20.000 € a ingresar sobre una cuota
de 100.000 €. -/
theorem sueloDelVeinte_deEjemplo :
    cuotaTrasElLimite limiteConExcesoQueSuperaElOchenta = euros 20000 := by decide

/-- [LIP 31.Uno] La parte de la cuota del Impuesto sobre el Patrimonio de los elementos improductivos no
entra en la suma que se compara con el límite: con 30.000 € de esa parte la suma baja de 300.000 € a
270.000 €. -/
theorem elementosImproductivos_noEntranEnLaSuma :
    sumaDeCuotasComputables { limiteDeEjemplo with
      cuotaDelPatrimonioDeElementosImproductivos := euros 30000 } = euros 270000 := by decide

/-- [LIP 31.Uno] La parte de la base del ahorro de ganancias de más de un año queda fuera de la suma de
bases imponibles: con 100.000 € de esa parte el límite baja de 240.000 € a 180.000 €. -/
theorem gananciasDeMasDeUnAnio_quedanFueraDeLaBase :
    limiteConjunto { limiteDeEjemplo with parteDeLaBaseDelAhorroConMasDeUnAnio := euros 100000 } =
      euros 180000 := by decide

/-- [LIP 31.Uno] La parte de la cuota del IRPF correspondiente a esas ganancias también queda fuera de la
suma de cuotas. -/
theorem gananciasDeMasDeUnAnio_quedanFueraDeLaCuota :
    sumaDeCuotasComputables { limiteDeEjemplo with
      cuotaDelIRPFCorrespondienteAEsasGanancias := euros 50000 } = euros 250000 := by decide

/-- Los mismos datos con 500.000 € de cuota del IRPF y 80.000 € de cuota del Impuesto sobre el Patrimonio
después de las deducciones de los arts. 32 y 33. -/
def limiteConDeducciones : LimiteDeCuotas :=
  { limiteConExcesoQueSuperaElOchenta with
    cuotaDelPatrimonioTrasDeduccionesYBOnificaciones := euros 80000 }

/-- [LIP 31.Uno] El límite se mide sobre la cuota íntegra y no sobre la cuota que queda tras las deducciones
de los arts. 32 y 33: con la lectura adoptada la cuota a ingresar es de 20.000 € y con la alternativa de
16.000 €. -/
theorem limite_dependeDeLaLectura :
    cuotaTrasElLimite limiteConDeducciones { limiteSobreLaCuotaIntegra := true } = euros 20000 ∧
      cuotaTrasElLimite limiteConDeducciones { limiteSobreLaCuotaIntegra := false } = euros 16000 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 31.Dos] Cuando los componentes de una unidad familiar han optado por la tributación conjunta en el
IRPF, la reducción que proceda se prorratea entre los sujetos pasivos en proporción a sus respectivas cuotas
íntegras. -/
def prorrateoDeLaReduccion (reduccion cuotaDelSujeto cuotaConjuntaDeLaUnidad : Centimos) : Centimos :=
  if cuotaConjuntaDeLaUnidad = 0 then 0
  else reduccion * cuotaDelSujeto / cuotaConjuntaDeLaUnidad

example : prorrateoDeLaReduccion (euros 10000) (euros 60000) (euros 100000) = euros 6000 := by decide
example : prorrateoDeLaReduccion (euros 10000) (euros 40000) (euros 100000) = euros 4000 := by decide
example : prorrateoDeLaReduccion (euros 10000) 0 0 = 0 := by decide

/-- [LIP 31.Dos] El prorrateo reparte la reducción sin excederla: ninguna cuota individual recibe más que la
reducción total cuando la cuota conjunta no es menor que la individual. -/
theorem prorrateo_noExcedeLaReduccion (r q total : Centimos) (h : q ≤ total) (ht : 0 < total) :
    prorrateoDeLaReduccion r q total ≤ r := by
  unfold prorrateoDeLaReduccion
  rw [ite_eq_right (Nat.pos_iff_ne_zero.mp ht)]
  have h1 : r * q / total ≤ r * total / total :=
    Nat.div_le_div_right (Nat.mul_le_mul_left r h)
  rwa [Nat.mul_div_cancel r ht] at h1

/-! ## Artículo 32: impuestos satisfechos en el extranjero -/

/-- [LIP 32.1] [LIP 32.2] Datos de la deducción por impuestos satisfechos en el extranjero. -/
structure ImpuestosSatisfechosEnElExtranjero where
  /-- Importe efectivo de lo satisfecho en el extranjero por razón de gravamen de carácter personal que
  afecte a los elementos patrimoniales computados en el Impuesto (letra a del apartado 1). -/
  satisfechoEnElExtranjero : Centimos := 0
  /-- Tipo medio efectivo de gravamen, en puntos básicos (apartado 2). -/
  tipoMedioEfectivoPB : PuntosBasicos := 0
  /-- Parte de la base liquidable gravada en el extranjero (letra b del apartado 1). -/
  baseLiquidableGravadaEnElExtranjero : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 32.2] Tipo medio efectivo de gravamen: el cociente de dividir la cuota íntegra resultante de la
aplicación de la escala por la base liquidable, multiplicado por 100 y expresado con dos decimales, es decir
en puntos básicos. -/
def tipoMedioEfectivoPB (cuotaIntegra baseLiquidable : Centimos) : PuntosBasicos :=
  if baseLiquidable = 0 then 0 else cuotaIntegra * 10000 / baseLiquidable

/-- [LIP 32.1] Límite de la deducción: el resultado de aplicar el tipo medio efectivo del Impuesto a la
parte de base liquidable gravada en el extranjero. -/
def ImpuestosSatisfechosEnElExtranjero.limiteDeLaDeduccion
    (i : ImpuestosSatisfechosEnElExtranjero) : Centimos :=
  aplicarPuntosBasicos i.baseLiquidableGravadaEnElExtranjero i.tipoMedioEfectivoPB

/-- [LIP 32.1] En la obligación personal, y sin perjuicio de lo que dispongan los Tratados o Convenios
internacionales, de la cuota se deduce la cantidad menor entre lo efectivamente satisfecho en el extranjero y
el resultado de aplicar el tipo medio efectivo a la parte de base liquidable gravada en el extranjero. -/
def ImpuestosSatisfechosEnElExtranjero.deduccion (i : ImpuestosSatisfechosEnElExtranjero) : Centimos :=
  minCentimos i.satisfechoEnElExtranjero i.limiteDeLaDeduccion

example : tipoMedioEfectivoPB (eurosC 3055 50) (euros 30000) = 1018 := by decide
example : tipoMedioEfectivoPB 0 (euros 30000) = 0 := by decide
example : tipoMedioEfectivoPB (euros 1000) 0 = 0 := by decide
example : ImpuestosSatisfechosEnElExtranjero.deduccion
    { satisfechoEnElExtranjero := euros 4000, tipoMedioEfectivoPB := 1000,
      baseLiquidableGravadaEnElExtranjero := euros 30000 } = euros 3000 := by decide
example : ImpuestosSatisfechosEnElExtranjero.deduccion
    { satisfechoEnElExtranjero := euros 2000, tipoMedioEfectivoPB := 1000,
      baseLiquidableGravadaEnElExtranjero := euros 30000 } = euros 2000 := by decide

/-- [LIP 32.2] Un tipo medio efectivo del 10,18 % se expresa en puntos básicos como 1018, que son los dos
decimales del precepto: 3.055,50 € de cuota sobre 30.000 € de base liquidable dan 10,185 %. -/
theorem tipoMedioEfectivo_dosDecimales :
    tipoMedioEfectivoPB (eurosC 3055 50) (euros 30000) = 1018 := by decide

/-- [LIP 32.1] La deducción es la menor de las dos cantidades: nunca supera lo efectivamente satisfecho en el
extranjero. -/
theorem deduccion_noSuperaLoSatisfecho (i : ImpuestosSatisfechosEnElExtranjero) :
    i.deduccion ≤ i.satisfechoEnElExtranjero :=
  minCentimos_le_izq _ _

/-- [LIP 32.1] Ni el resultado de aplicar el tipo medio efectivo a la parte de base liquidable gravada en el
extranjero. -/
theorem deduccion_noSuperaElLimiteDelTipoMedio (i : ImpuestosSatisfechosEnElExtranjero) :
    i.deduccion ≤ i.limiteDeLaDeduccion :=
  minCentimos_le_der _ _

/-- [LIP 32.1] Con un impuesto extranjero superior al límite del tipo medio efectivo la deducción se agota en
ese límite: satisfacer 4.000 € sobre 30.000 € gravados al 10 % deduce 3.000 €. -/
theorem deduccion_agotadaEnElLimite (i : ImpuestosSatisfechosEnElExtranjero)
    (h : i.limiteDeLaDeduccion ≤ i.satisfechoEnElExtranjero) :
    i.deduccion = i.limiteDeLaDeduccion :=
  minCentimos_eq_right _ _ h

/-- [LIP 32.3] [LIP 33.Dos] Deducciones establecidas por la Comunidad Autónoma: son compatibles con las del
Estado, no pueden suponer su modificación y se aplican con posterioridad a las estatales. -/
structure DeduccionesAutonomicas where
  /-- Deducciones establecidas por el Estado. -/
  delEstado : Centimos := 0
  /-- Deducciones establecidas por la Comunidad Autónoma. -/
  deLaComunidadAutonoma : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 32.3] [LIP 33.Dos] Cuota después de las deducciones: primero las estatales y después las
autonómicas, que se acumulan a aquéllas sin sustituirlas. -/
def cuotaTrasLasDeducciones (cuota : Centimos) (deducciones : DeduccionesAutonomicas) : Centimos :=
  cuota - (deducciones.delEstado + deducciones.deLaComunidadAutonoma)

/-- Una cuota de 100.000 € con 5.000 € de deducciones estatales y 3.000 € de deducciones autonómicas. -/
def deduccionesDeEjemplo : DeduccionesAutonomicas :=
  { delEstado := euros 5000, deLaComunidadAutonoma := euros 3000 }

example : cuotaTrasLasDeducciones (euros 100000) deduccionesDeEjemplo = euros 92000 := by decide

/-- [LIP 32.3] Las deducciones autonómicas se acumulan a las estatales y no las modifican: lo que queda a
ingresar más la suma de ambas deducciones reconstruye la cuota íntegra. -/
theorem autonomicas_seAcumulanALasEstatales (cuota e a : Centimos) (h : e + a ≤ cuota) :
    cuotaTrasLasDeducciones cuota { delEstado := e, deLaComunidadAutonoma := a } + (e + a) = cuota := by
  unfold cuotaTrasLasDeducciones
  exact Nat.sub_add_cancel h

/-! ## Artículo 33: bonificación de Ceuta y Melilla -/

/-- [LIP 33.Uno] Bonificación del 75 por 100 de la parte de la cuota que proporcionalmente corresponda a los
bienes o derechos situados o que debieran ejercitarse o cumplirse en Ceuta y Melilla y sus dependencias. -/
def bonificacionCeutaYMelilla (cuotaProporcionalACeutaYMelilla : Centimos) : Centimos :=
  aplicarPorcentaje cuotaProporcionalACeutaYMelilla 75

/-- [LIP 33.Uno] La bonificación de Ceuta y Melilla no se aplica a los no residentes en dichas ciudades, salvo
por los valores representativos del capital social de entidades jurídicas domiciliadas y con objeto social en
las ciudades y por los establecimientos permanentes situados en las mismas. -/
def aplicaLaBonificacionDeCeutaYMelilla (residenteEnLaCiudad : Bool)
    (valoresDeEntidadDomiciliadaEnLaCiudad : Bool) (establecimientoPermanenteEnLaCiudad : Bool) : Prop :=
  residenteEnLaCiudad = true ∨ valoresDeEntidadDomiciliadaEnLaCiudad = true ∨
    establecimientoPermanenteEnLaCiudad = true

instance (a b c : Bool) : Decidable (aplicaLaBonificacionDeCeutaYMelilla a b c) := by
  unfold aplicaLaBonificacionDeCeutaYMelilla
  infer_instance

example : bonificacionCeutaYMelilla (euros 10000) = euros 7500 := by decide
example : bonificacionCeutaYMelilla 0 = 0 := by decide
example : aplicaLaBonificacionDeCeutaYMelilla true false false := by decide
example : aplicaLaBonificacionDeCeutaYMelilla false true false := by decide
example : aplicaLaBonificacionDeCeutaYMelilla false false true := by decide
example : ¬ aplicaLaBonificacionDeCeutaYMelilla false false false := by decide

/-- [LIP 33.Uno] La bonificación alcanza al 75 por 100 de la parte proporcional de la cuota, de modo que queda
a ingresar el 25 por 100 de esa parte. -/
theorem bonificacion_dejaElVeinticincoPorCiento (c : Centimos) :
    bonificacionCeutaYMelilla c + aplicarPorcentaje c 25 ≤ c := by
  unfold bonificacionCeutaYMelilla
  exact porcentajesComplementarios c 75 25 (by decide)

/-- [LIP 33.Uno] Un no residente en Ceuta y Melilla sin valores de entidad domiciliada ni establecimiento
permanente en la ciudad no aplica la bonificación, aunque tenga bienes situados en ella. -/
theorem noResidenteSinLosSupuestos_noBonifica :
    ¬ aplicaLaBonificacionDeCeutaYMelilla false false false := by decide

/-! ## Artículos 34 a 38: responsabilidad, gestión, autoliquidación y declaración -/

/-- [LIP 34] Las deudas tributarias del Impuesto tienen la consideración de las del art. 1.365 del Código
Civil, de modo que los bienes gananciales responden directamente frente a la Hacienda Pública. -/
def bienesGanancialesResponden (regimenEconomicoDeGananciales : Bool) : Prop :=
  regimenEconomicoDeGananciales = true

instance : DecidablePred bienesGanancialesResponden :=
  inferInstanceAs (DecidablePred fun b => b = true)

example : bienesGanancialesResponden true := by decide
example : ¬ bienesGanancialesResponden false := by decide

/-- [LIP 35] Competencias de gestión, liquidación, recaudación, inspección y revisión del Impuesto. -/
inductive CompetenciaDeGestion where
  /-- Gestión. -/
  | gestion
  /-- Liquidación. -/
  | liquidacion
  /-- Recaudación. -/
  | recaudacion
  /-- Inspección. -/
  | inspeccion
  /-- Revisión. -/
  | revision
  deriving Repr, DecidableEq

/-- [LIP 35] La titularidad de las competencias corresponde al Estado, sin perjuicio de lo dispuesto en las
respectivas Leyes de Cesión a las Comunidades Autónomas. -/
def competenciasDelEstado : List CompetenciaDeGestion :=
  [.gestion, .liquidacion, .recaudacion, .inspeccion, .revision]

/-- [LIP 35] Las cinco competencias del precepto son las que corresponden al Estado: no falta ninguna ni sobra
ninguna. -/
theorem competenciasDelEstado_valores :
    competenciasDelEstado = [.gestion, .liquidacion, .recaudacion, .inspeccion, .revision] :=
  rfl

/-- [LIP 36.Uno] Deberes del sujeto pasivo: presentar declaración, practicar autoliquidación e ingresar la
deuda tributaria en el lugar, forma y plazos que se determinen por el titular del Ministerio de Economía y
Hacienda. -/
inductive DeberDelSujetoPasivo where
  /-- Presentar declaración. -/
  | presentarDeclaracion
  /-- Practicar autoliquidación. -/
  | practicarAutoliquidacion
  /-- Ingresar la deuda tributaria. -/
  | ingresarLaDeudaTributaria
  deriving Repr, DecidableEq

/-- [LIP 36.Uno] Los tres deberes del apartado uno. -/
def deberesDelSujetoPasivo : List DeberDelSujetoPasivo :=
  [.presentarDeclaracion, .practicarAutoliquidacion, .ingresarLaDeudaTributaria]

/-- [LIP 36.Dos] Bienes del Patrimonio Histórico Español ofrecidos para el pago de la deuda tributaria. -/
structure PagoMedianteBienesDelPatrimonioHistorico where
  /-- El bien está inscrito en el Inventario General de Bienes Muebles o en el Registro General de Bienes de
  Interés Cultural, a que se refiere el art. 73 de la Ley 16/1985. -/
  inscritoEnElInventarioOEnElRegistroGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 36.Dos] El pago de la deuda tributaria puede realizarse mediante entrega de bienes integrantes del
Patrimonio Histórico Español inscritos en el Inventario General de Bienes Muebles o en el Registro General de
Bienes de Interés Cultural. -/
def PagoMedianteBienesDelPatrimonioHistorico.admiteElPago
    (p : PagoMedianteBienesDelPatrimonioHistorico) : Prop :=
  p.inscritoEnElInventarioOEnElRegistroGeneral = true

instance (p : PagoMedianteBienesDelPatrimonioHistorico) : Decidable p.admiteElPago :=
  inferInstanceAs (Decidable (_ = true))

example : PagoMedianteBienesDelPatrimonioHistorico.admiteElPago
    { inscritoEnElInventarioOEnElRegistroGeneral := true } := by decide
example : ¬ PagoMedianteBienesDelPatrimonioHistorico.admiteElPago { } := by decide

/-- [LIP 36.Dos] Un bien del Patrimonio Histórico Español no inscrito en ninguno de los dos registros no sirve
para pagar la deuda tributaria. -/
theorem bienNoInscrito_noAdmiteElPago (p : PagoMedianteBienesDelPatrimonioHistorico)
    (h : p.inscritoEnElInventarioOEnElRegistroGeneral = false) : ¬ p.admiteElPago := by
  simp [PagoMedianteBienesDelPatrimonioHistorico.admiteElPago, h]

/-- [LIP 37] Límite determinante de la obligación de declarar: 2.000.000 de euros de valor de los bienes y
derechos. -/
def LimiteDeterminanteDeLaObligacionDeDeclarar : Centimos := euros 2000000

/-- [LIP 37] Datos de la obligación de presentar declaración. -/
structure ObligacionDeDeclarar where
  /-- Cuota tributaria determinada de acuerdo con las normas del Impuesto, una vez aplicadas las deducciones o
  bonificaciones que procedieren, resultante a ingresar. -/
  cuotaAIngresar : Centimos := 0
  /-- Valor de los bienes y derechos, determinado de acuerdo con las normas del Impuesto. -/
  valorDeLosBienesYDerechos : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP 37] Están obligados a presentar declaración los sujetos pasivos cuya cuota tributaria resulte a
ingresar o, no dándose esta circunstancia, cuyo valor de bienes o derechos resulte superior a 2.000.000 de
euros. -/
def ObligacionDeDeclarar.exigeDeclaracion (o : ObligacionDeDeclarar) : Prop :=
  0 < o.cuotaAIngresar ∨ LimiteDeterminanteDeLaObligacionDeDeclarar < o.valorDeLosBienesYDerechos

instance (o : ObligacionDeDeclarar) : Decidable o.exigeDeclaracion := by
  unfold ObligacionDeDeclarar.exigeDeclaracion
  infer_instance

example : ObligacionDeDeclarar.exigeDeclaracion { cuotaAIngresar := 1 } := by decide
example : ObligacionDeDeclarar.exigeDeclaracion { valorDeLosBienesYDerechos := euros 2000001 } := by decide
example : ¬ ObligacionDeDeclarar.exigeDeclaracion { valorDeLosBienesYDerechos := euros 2000000 } := by
  decide
example : ¬ ObligacionDeDeclarar.exigeDeclaracion { } := by decide

/-- [LIP 37] Una cuota a ingresar obliga a declarar con independencia del valor del patrimonio: con un céntimo
de cuota y ningún bien declarable hay obligación de declarar. -/
theorem cuotaAIngresar_obligaADeclarar (o : ObligacionDeDeclarar) (h : 0 < o.cuotaAIngresar) :
    o.exigeDeclaracion :=
  Or.inl h

/-- [LIP 37] El límite de 2.000.000 de euros es un umbral estricto: con exactamente 2.000.000 € de bienes y
sin cuota a ingresar no hay obligación de declarar, y con un euro más sí. -/
theorem limiteDeDosMillones_esEstricto :
    ¬ ObligacionDeDeclarar.exigeDeclaracion { valorDeLosBienesYDerechos := euros 2000000 } ∧
      ObligacionDeDeclarar.exigeDeclaracion { valorDeLosBienesYDerechos := euros 2000000 + euros 1 } := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 38] Configuración de la declaración por la persona titular del Ministerio de Hacienda y Función
Pública. -/
structure ConfiguracionDeLaDeclaracion where
  /-- Se han aprobado modalidades simplificadas o especiales de declaración. -/
  modalidadesSimplificadasAprobadas : Bool := false
  /-- Se ha establecido la obligación de presentación por medios electrónicos. -/
  presentacionElectronicaObligatoria : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 38] La declaración se presenta en la forma, plazos y modelos que establezca el Ministerio, que puede
aprobar modalidades simplificadas o especiales y establecer la obligación de presentación por medios
electrónicos. -/
def ConfiguracionDeLaDeclaracion.exigePresentacionElectronica
    (c : ConfiguracionDeLaDeclaracion) : Prop :=
  c.presentacionElectronicaObligatoria = true

instance (c : ConfiguracionDeLaDeclaracion) : Decidable c.exigePresentacionElectronica :=
  inferInstanceAs (Decidable (_ = true))

example : ConfiguracionDeLaDeclaracion.exigePresentacionElectronica
    { presentacionElectronicaObligatoria := true } := by decide
example : ¬ ConfiguracionDeLaDeclaracion.exigePresentacionElectronica { } := by decide

/-- [LIP 38] La modalidad simplificada y la presentación electrónica son decisiones distintas del Ministerio:
aprobar la primera no impone la segunda. -/
theorem modalidadSimplificada_noImponePresentacionElectronica :
    ¬ ConfiguracionDeLaDeclaracion.exigePresentacionElectronica
        { modalidadesSimplificadasAprobadas := true } := by decide

/-! ## Artículos 39 y 40: infracciones y orden jurisdiccional -/

/-- [LIP 39] Fuentes del régimen sancionador del Impuesto. -/
inductive FuenteSancionadora where
  /-- Las normas especiales contenidas en la propia ley, como el art. 6.Dos. -/
  | normasEspecialesDeLaLey
  /-- La Ley General Tributaria. -/
  | leyGeneralTributaria
  deriving Repr, DecidableEq

/-- [LIP 39] Sin perjuicio de las normas especiales de la ley, las infracciones tributarias de este Impuesto
se califican y sancionan con arreglo a la Ley General Tributaria. -/
def fuentesDelRegimenSancionador : List FuenteSancionadora :=
  [.normasEspecialesDeLaLey, .leyGeneralTributaria]

/-- [LIP 39] Las dos fuentes del régimen sancionador: las normas especiales de la ley y la Ley General
Tributaria, sin que la segunda desplace a las primeras. -/
theorem fuentesDelRegimenSancionador_valores :
    fuentesDelRegimenSancionador = [.normasEspecialesDeLaLey, .leyGeneralTributaria] := rfl

/-- [LIP 40] Orden jurisdiccional. -/
inductive OrdenJurisdiccional where
  /-- Jurisdicción contencioso-administrativa. -/
  | contenciosoAdministrativa
  /-- Jurisdicción civil. -/
  | civil
  /-- Jurisdicción penal. -/
  | penal
  deriving Repr, DecidableEq

/-- [LIP 40] Controversia entre la Administración y los sujetos pasivos. -/
structure Controversia where
  /-- Se ha agotado la vía económico-administrativa. -/
  viaEconomicoAdministrativaAgotada : Bool := false
  deriving Repr, DecidableEq

/-- [LIP 40] La jurisdicción contencioso-administrativa, previo agotamiento de la vía económico-administrativa,
es la única competente para dirimir las controversias de hecho y de derecho entre la Administración y los
sujetos pasivos. -/
def Controversia.ordenCompetente (_ : Controversia) : OrdenJurisdiccional := .contenciosoAdministrativa

example : (Controversia.ordenCompetente { viaEconomicoAdministrativaAgotada := true }) =
    .contenciosoAdministrativa := by decide
example : (Controversia.ordenCompetente { }) ≠ .civil := by decide

/-! ## Disposición adicional cuarta: especialidades de los contribuyentes no residentes -/

/-- [LIP DA4] Bienes y derechos del contribuyente no residente agrupados por la Comunidad Autónoma en la que
están situados, pueden ejercitarse o han de cumplirse. -/
structure BienesEnComunidadAutonoma where
  /-- Identificador de la Comunidad Autónoma. -/
  comunidad : Nat := 0
  /-- Valor de los bienes y derechos de que es titular en ella y por los que se exige el Impuesto. -/
  valor : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIP DA4] Comunidad Autónoma donde radica el mayor valor de los bienes y derechos por los que se exige el
Impuesto, cuya normativa propia aplica el contribuyente no residente.

Interpretación: la disposición no resuelve el empate entre varias Comunidades Autónomas con el mismo mayor
valor; se adopta la primera que figure en la relación.
Caso: 100.000 € en la Comunidad 1 y 100.000 € en la Comunidad 2: aplica la normativa de la Comunidad 1; con
la relación invertida, la de la Comunidad 2.
Fuente: LIP DA4 (BOE-A-1991-14392): «la Comunidad Autónoma donde radique el mayor valor de los bienes y
derechos de que sean titulares». -/
def comunidadConMayorValor (bs : List BienesEnComunidadAutonoma) : Option Nat :=
  (bs.foldl
    (fun (acc : Option (Nat × Centimos)) (b : BienesEnComunidadAutonoma) =>
      match acc with
      | none => some (b.comunidad, b.valor)
      | some (c, v) => if v < b.valor then some (b.comunidad, b.valor) else some (c, v))
    none).map (·.1)

example : comunidadConMayorValor
    [{ comunidad := 1, valor := euros 100000 }, { comunidad := 2, valor := euros 200000 }] = some 2 :=
  by decide
example : comunidadConMayorValor
    [{ comunidad := 2, valor := euros 200000 }, { comunidad := 1, valor := euros 100000 }] = some 2 :=
  by decide
example : comunidadConMayorValor [] = none := by decide
example : comunidadConMayorValor [{ comunidad := 5, valor := euros 100000 }] = some 5 := by decide

/-- [LIP DA4] Con bienes en una sola Comunidad Autónoma, la normativa aplicable es la de esa Comunidad. -/
theorem unaSolaComunidad_esLaAplicable (c : Nat) (v : Centimos) :
    comunidadConMayorValor [{ comunidad := c, valor := v }] = some c := by
  simp [comunidadConMayorValor]

/-- [LIP DA4] La Comunidad Autónoma aplicable es la del mayor valor: con 100.000 € en una y 300.000 € en otra,
la primera no puede ser la elegida. -/
theorem laComunidadDeMenorValor_noEsLaAplicable :
    comunidadConMayorValor
      [{ comunidad := 1, valor := euros 100000 }, { comunidad := 2, valor := euros 300000 }] ≠ some 1 := by
  decide

/-- [LIP DA4] Sin bienes y derechos por los que se exija el Impuesto no hay normativa autonómica que aplicar. -/
theorem sinBienes_noHayComunidad : comunidadConMayorValor [] = none := by decide

end LeyEspanola.Patrimonio.ImpuestoPatrimonio
