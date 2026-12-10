import LeyEspanola.IRPF.Minimos
import LeyEspanola.Territorial.IRPFAutonomico

/-!
# IRPF de Galicia: mínimos por ascendientes (art. 4 bis.3) y por discapacidad (art. 4 bis.4)

`LeyEspanola.Territorial.IRPFAutonomico` formaliza la capa paramétrica del gravamen autonómico del
IRPF —la escala del art. 74.1.1.º de la LIRPF, los cuatro mínimos de los arts. 57 a 60 con los que el
art. 46.1.a) de la Ley 22/2009 deja sustituir los estatales y las deducciones típicas— y recoge en
`parametrosGalicia` las cuantías gallegas del ejercicio 2025. Este módulo fija esas cuantías en el
objeto propio `parametrosGalicia2025`, añade el predicado de acreditación del grado y de la condición
de persona con discapacidad del art. 3.Tres —que la capa compartida no modela— y comprueba con el
kernel las cuantías de los dos apartados del art. 4 bis, sin reescribir el módulo compartido.

Citas que se abrevian en los docstrings ([LIRPF] y [Ley22/2009] son las del repositorio):

* [Galicia 4 bis] Decreto Legislativo 1/2011, de 28 de julio, por el que se aprueba el texto refundido
  de las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por
  el Estado (`BOE-A-2011-18161`), art. 4 bis, añadido con efectos desde el 1 de enero de 2022 por el
  art. 2 de la Ley 7/2022, de 27 de diciembre (`BOE-A-2023-6382`), y sin modificación posterior, de modo
  que es el vigente en el ejercicio 2025. Este módulo formaliza los apartados 3 y 4; los apartados 1 y
  2 —mínimo del contribuyente y por descendientes— están en `parametrosGalicia`.
* [Galicia 3.Tres] El apartado Tres del art. 3 del mismo texto refundido, «Acreditación del grado y la
  condición de persona con discapacidad», transcrito en `fuentes/es/BOE-A-2011-18161.md` y consultado en
  la API de legislación consolidada del BOE
  (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a3). El
  texto consolidado no registra ninguna modificación de ese apartado —las notas de revisión del art. 3
  alcanzan a los apartados 4 y 5 a 8—, de modo que la redacción es la misma en 2025 y hoy. Su párrafo
  primero acredita un grado igual o superior al 33 % a los pensionistas de la Seguridad Social con
  pensión de incapacidad permanente total, absoluta o gran invalidez y a los de clases pasivas con
  pensión de jubilación o retiro por incapacidad permanente para el servicio o inutilidad; el segundo
  acredita un grado igual o superior al 65 % cuando la incapacidad sea declarada judicialmente, aunque
  no alcance dicho grado, y en los casos de dependencia severa y gran dependencia reconocidas por el
  órgano competente conforme al art. 28 de la Ley 39/2006. La gran invalidez aparece en el párrafo
  primero, no en el segundo: acredita el 33 % y no el 65 %.
* [LIRPF 59] Art. 59 de la Ley 35/2006, de 28 de noviembre, del IRPF (`BOE-A-2006-20764`), mínimo por
  ascendientes: 1.150 euros y 1.400 más si el ascendiente es mayor de 75 años, con los requisitos del
  art. 59.1.
* [LIRPF 60] Art. 60 de la misma ley, mínimo por discapacidad: 3.000 euros, 9.000 con el grado igual o
  superior al 65 % y 3.000 más en concepto de gastos de asistencia, por el contribuyente y por cada
  ascendiente o descendiente que genera derecho a los mínimos de los arts. 58 y 59.
* [Ley22/2009 46] Ley 22/2009, de 18 de diciembre (`BOE-A-2009-20375`), art. 46.1.a) —la comunidad puede
  sustituir las cuantías de los mínimos— y art. 46.2.e) —no puede regular «los conceptos ni las
  situaciones personales y familiares comprendidos en cada uno de los mínimos … ni las normas para su
  aplicación previstas en el artículo 61» de la LIRPF.

Formalizado:

* `parametrosGalicia2025`: la parametrización gallega de 2025 con las ocho cuantías de los apartados 3
  y 4 fijadas una a una —ascendiente 1.199 euros, 1.460 más si supera los 75 años; discapacidad del
  contribuyente 3.129 y 9.387 euros según el grado, más 3.129 de gastos de asistencia; y esas tres
  cuantías por cada ascendiente o descendiente con discapacidad que genera derecho— y con los demás
  campos heredados de `parametrosGalicia`;
* el dato de la acreditación (`AcreditacionGrado`) con las cinco vías del art. 3.Tres —certificado o
  resolución con su porcentaje, pensión de la Seguridad Social, pensión de clases pasivas, incapacidad
  declarada judicialmente y dependencia severa o gran dependencia—, el grado que el precepto tiene por
  acreditado (`gradoQueAcreditaLaLey`, `gradoAcreditado`) y sus dos umbrales decidibles
  (`acreditaElTreintaYTres`, `acreditaElSesentaYCinco`, `EsPersonaConDiscapacidad`), con el paso al
  dato que usan los mínimos (`aDiscapacidad`);
* el mínimo por ascendientes del art. 4 bis.3 sobre la lista de ascendientes que generan derecho
  (`ascendientesQueGeneranDerecho`, `minimoPorAscendientesGalicia`) y el del contribuyente y el de cada
  familiar del art. 4 bis.4 (`minimoPorDiscapacidadDelContribuyenteGalicia`,
  `minimoPorDiscapacidadDeUnFamiliarGalicia`);
* las comprobaciones con `decide` de las cuantías de los dos apartados —40 %, 70 %, 70 % con ayuda de
  terceras personas, ascendiente de 80 años, dos ascendientes, casos negativos y la pensión de gran
  invalidez, que acredita el 33 por ciento y no el 65— y la de que el mínimo por descendientes del
  art. 4 bis.2 no cambia;
* la comparación con las cuantías estatales que ya modela `LeyEspanola.IRPF.Minimos` para el mismo
  contribuyente y para el mismo ascendiente (`elMinimoPorDiscapacidadDelContribuyenteSuperaElEstatal`,
  `elMinimoPorDiscapacidadDeUnFamiliarSuperaElEstatal`,
  `elMinimoPorAscendientesGallegoSuperaElEstatal`) y la comprobación de que la parametrización gallega
  no altera ningún mínimo del módulo compartido (`laParametrizacionGallegaCoincideConLaCompartida`).

Interpretación: el contribuyente que acredita el grado igual o superior al 65 por ciento suma a la
cuantía básica los 3.129 euros en concepto de gastos de asistencia, de modo que su mínimo por
discapacidad es 12.516 euros y no 9.387. El párrafo segundo del art. 60.1 de la LIRPF —al que remite el
art. 4 bis.4.a).2.º— aumenta el mínimo «cuando acredite necesitar ayuda de terceras personas o
movilidad reducida, o un grado de discapacidad igual o superior al 65 por ciento», y el grado del 65 ya
concurre en ese mismo contribuyente; los 9.387 euros son la cuantía básica de la letra a).1.º, no el
total.
Caso: un contribuyente gallego con el grado del 70 por ciento tiene un mínimo por discapacidad de
9.387 € más 3.129 €, y solo los 9.387 € si se prescindiera del párrafo segundo.
Fuente: LIRPF art. 60.1, párrafo segundo (`BOE-A-2006-20764`), y [Galicia 4 bis] apartado 4.a).1.º y
2.º, que transcribe la misma regla con las cuantías gallegas.

Interpretación: la curatela representativa establecida por resolución judicial se asimila a la
«incapacidad declarada judicialmente» del párrafo segundo del art. 3.Tres, y no así la curatela
meramente asistencial. La Ley 8/2021, de 2 de junio, suprimió la incapacitación judicial y la sustituyó
por las medidas de apoyo del Código Civil, de modo que el supuesto del precepto solo puede leerse hoy
sobre la curatela representativa; es la misma lectura que `LeyEspanola.IRPF.Minimos` aplica al art. 60.3
de la LIRPF, y este módulo la hereda a través de `aDiscapacidad` en lugar de repetirla.
Caso: con certificado del 40 por ciento y curatela representativa se acredita el 65 por ciento y el
mínimo gallego es 9.387 € más 3.129 €; con la misma curatela meramente asistencial se queda en los
3.129 € del grado.
Fuente: Ley 8/2021, de 2 de junio (`BOE-A-2021-9233`), y LIRPF art. 60.3 (`BOE-A-2006-20764`); el
docstring de `LeyEspanola.IRPF.Minimos` documenta la lectura con el INFORMA de la AEAT 134574.

Simplificación: el módulo recibe ya contados los ascendientes que generan derecho al mínimo del
art. 59.1 de la LIRPF y los familiares con discapacidad que generan derecho a los mínimos de los
arts. 58 y 59, porque el art. 46.2.e) de la Ley 22/2009 hace comunes a las dos capas los conceptos y
las normas del art. 61 y los formaliza `LeyEspanola.IRPF.Minimos`; aquí solo se fijan las cuantías.
Caso: un ascendiente de 60 años sin discapacidad no aporta los 1.199 € del art. 4 bis.3 aunque la
aritmética de `minimoPorAscendientesAutonomico` sepa sumarlo, y `minimoPorAscendientesGalicia` lo
descarta; y un ascendiente de 9.000 € de rentas tampoco genera derecho.
Fuente: LIRPF arts. 59.1 y 61 (`BOE-A-2006-20764`); [Ley22/2009 46] apartado 2.e).

Simplificación: el grado se recibe como porcentaje en puntos y el modelo solo distingue los dos umbrales
del precepto —33 % y 65 %—, de modo que un certificado del 40 % y otro del 55 % dan el mismo mínimo.
Caso: un contribuyente con el 40 % y otro con el 55 % suman los dos 3.129 €, y uno con el 65 % pasa a la
cuantía del grado superior.
Fuente: [Galicia 4 bis] apartado 4.a).1.º y 4.b).1.º y 2.º, que solo cuantifican esos dos grados.

Fricción: el art. 3.Tres gallego y el art. 60.3 de la LIRPF usan listas parecidas de acreditación que
cubren conjuntos distintos: la gallega eleva al 65 por ciento la dependencia severa y la gran
dependencia y la estatal no las menciona, de modo que el mismo hecho acredita el 65 % en el gravamen
autonómico y solo el 33 % en el estatal si se atiende a la LIRPF. El art. 46.2.e) de la Ley 22/2009
refuerza la duda, porque veda a la comunidad regular los conceptos de los mínimos. El módulo sigue el
texto gallego por defecto y deja la otra lectura en `Criterios.dependenciaSeveraAcreditaElSesentaYCinco`.
Caso: una persona con certificado del 50 por ciento y gran dependencia reconocida suma 12.516 € en el
mínimo autonómico gallego y 3.000 € en el estatal, que no eleva su grado.
Fuente: [Galicia 3.Tres] párrafo segundo (`BOE-A-2011-18161`) y LIRPF art. 60.3 (`BOE-A-2006-20764`),
los dos en el texto consolidado.

Laguna: el art. 3.Tres no dice qué grado acredita la dependencia severa o la gran dependencia cuando el
contribuyente no tiene certificado de minusvalía y se lee que la comunidad no puede elevar el grado al
65 por ciento: el precepto solo describe esas situaciones como supuestos del 65 y no dice si valen, al
menos, como acreditación del 33. El modelo resuelve el hueco con el criterio de la fricción anterior
—con la lectura estatal no acreditan grado alguno—, que es la única salida compatible con el art. 60.3
de la LIRPF: la pensión y la resolución judicial, no la dependencia.
Caso: una persona con gran dependencia reconocida y sin ningún certificado de minusvalía suma 12.516 €
con el criterio por defecto y nada con el contrario.
Fuente: [Galicia 3.Tres] párrafos primero y segundo, y LIRPF art. 60.3.

Ningún apartado del art. 4 bis.3, del art. 4 bis.4 ni del art. 3.Tres queda fuera de la formalización. El
prorrateo del mínimo por discapacidad de un familiar entre varios contribuyentes, la convivencia y las
rentas del ascendiente y el resto de las normas del art. 61 de la LIRPF no son preceptos de este rango y
los formaliza `LeyEspanola.IRPF.Minimos`.
-/

namespace LeyEspanola.Territorial.MinimosIRPFGalicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.IRPFAutonomico

/-! ## Las cuantías gallegas de 2025 (art. 4 bis.3 y art. 4 bis.4) -/

/-- [Galicia 4 bis.3] [Galicia 4 bis.4] [LIRPF 59] [LIRPF 60] Parametrización gallega del ejercicio 2025
con las cuantías de los apartados 3 y 4 del art. 4 bis fijadas una a una: 1.199 euros por cada
ascendiente que genera derecho y 1.460 más por cada uno que supera los 75 años; 3.129 euros por la
discapacidad del contribuyente —9.387 si acredita el grado igual o superior al 65 por ciento— más 3.129
euros en concepto de gastos de asistencia, y las mismas tres cuantías por cada ascendiente o descendiente
con discapacidad que genera derecho a los mínimos de los arts. 58 y 59 de la LIRPF.

Los demás campos —comunidad, ejercicio, escala autonómica y los mínimos del contribuyente y por
descendientes de los apartados 1 y 2— se heredan de `parametrosGalicia`, que ya los recoge: este módulo
no vuelve a formalizarlos y comprueba que la herencia no altera ningún mínimo
(`laParametrizacionGallegaCoincideConLaCompartida`).
Caso: un contribuyente gallego con dos ascendientes a cargo —uno de 80 años y otro de 60 con
discapacidad— suma por el art. 4 bis.3 los 1.199 € del segundo más los 1.199 € y los 1.460 € del
primero.
Fuente: [Galicia 4 bis] apartados 3 y 4 (`BOE-A-2011-18161`), y LIRPF arts. 59 y 60
(`BOE-A-2006-20764`). -/
def parametrosGalicia2025 : ParametrosIRPFAutonomico :=
  { parametrosGalicia with
    minimoPorAscendientes := euros 1199
    incrementoAscendienteMayorDe75 := euros 1460
    minimoDiscapacidadContribuyente := euros 3129
    minimoDiscapacidadContribuyente65 := euros 9387
    incrementoGastosDeAsistencia := euros 3129
    incrementoGastosDeAsistenciaFamiliar := euros 3129
    minimoDiscapacidadFamiliar := euros 3129
    minimoDiscapacidadFamiliar65 := euros 9387 }

example : parametrosGalicia2025.comunidad = parametrosGalicia.comunidad := by decide
example : parametrosGalicia2025.ejercicio = 2025 := by decide
example : parametrosGalicia2025.minimoPorAscendientes = euros 1199 := by decide
example : parametrosGalicia2025.incrementoAscendienteMayorDe75 = euros 1460 := by decide
example : parametrosGalicia2025.minimoDiscapacidadContribuyente = euros 3129 := by decide
example : parametrosGalicia2025.minimoDiscapacidadContribuyente65 = euros 9387 := by decide
example : parametrosGalicia2025.incrementoGastosDeAsistencia = euros 3129 := by decide
example : parametrosGalicia2025.minimoDiscapacidadFamiliar = euros 3129 := by decide
example : parametrosGalicia2025.minimoDiscapacidadFamiliar65 = euros 9387 := by decide
example : parametrosGalicia2025.incrementoGastosDeAsistenciaFamiliar = euros 3129 := by decide

/-- [Galicia 4 bis.4] [LIRPF 60.1] [LIRPF 60.2] El art. 4 bis.4 fija las mismas cuantías para el
contribuyente y para cada ascendiente o descendiente con discapacidad que genera derecho, y el mismo
incremento por gastos de asistencia para los dos. -/
theorem lasCuantiasSonLasMismasParaElContribuyenteYParaCadaFamiliar :
    parametrosGalicia2025.minimoDiscapacidadContribuyente =
        parametrosGalicia2025.minimoDiscapacidadFamiliar
      ∧ parametrosGalicia2025.minimoDiscapacidadContribuyente65 =
          parametrosGalicia2025.minimoDiscapacidadFamiliar65
      ∧ parametrosGalicia2025.incrementoGastosDeAsistencia =
          parametrosGalicia2025.incrementoGastosDeAsistenciaFamiliar := by
  decide

/-- [Galicia 4 bis.3] [LIRPF 59] Ni las cuantías por ascendientes ni las de discapacidad cambian el
mínimo que el módulo compartido calcula con `parametrosGalicia`: la herencia de los demás campos es
literal, de modo que el mínimo personal y familiar de cualquier unidad familiar es el mismo con las dos
parametrizaciones.
Si el módulo compartido moviera alguna de las ocho cuantías que `parametrosGalicia2025` fija, la igualdad
dejaría de valer y el cambio habría que revisarlo aquí: es la guarda de que las dos parametrizaciones no
se separan en silencio.
Caso: con un descendiente y sin ascendientes, las dos dan 5.789 € más 2.503 €.
Fuente: `LeyEspanola.Territorial.IRPFAutonomico`, `parametrosGalicia`. -/
theorem laParametrizacionGallegaCoincideConLaCompartida (descendientes menoresDeTres : Nat)
    (datos : DatosFamiliaresAutonomicos) :
    parametrosGalicia2025.minimoPersonalYFamiliarAutonomico descendientes menoresDeTres datos =
      parametrosGalicia.minimoPersonalYFamiliarAutonomico descendientes menoresDeTres datos :=
  rfl

example : parametrosGalicia2025.minimoPersonalYFamiliarAutonomico 1 0
    = parametrosGalicia.minimoPersonalYFamiliarAutonomico 1 0 := by decide
example : parametrosGalicia2025.minimoPersonalYFamiliarAutonomico 1 0 = euros 8292 := by decide
example : parametrosGalicia2025.minimoPorDescendientesAutonomico 2 1 = euros 2503 + euros 2816 + euros 2920 := by
  decide
example : parametrosGalicia2025.minimoPersonalYFamiliarAutonomico 0 0 = euros 5789 := by decide

/-! ## La acreditación del grado y de la condición de persona con discapacidad (art. 3.Tres) -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Galicia 3.Tres] [Ley22/2009 46.2.e)] ¿Acredita la dependencia severa o la gran dependencia, por sí
  sola, un grado igual o superior al 65 por ciento a efectos de los mínimos autonómicos? `true` = sí,
  como dice el párrafo segundo del art. 3.Tres (lectura adoptada por defecto); `false` = no, porque el
  art. 46.2.e) de la Ley 22/2009 veda a la comunidad regular los conceptos del art. 60.3 de la LIRPF, que
  solo eleva al 65 por ciento la incapacidad declarada judicialmente.

  Interpretación: el texto gallego enumera la dependencia severa y la gran dependencia entre los
  supuestos del 65 por ciento y el precepto estatal que el art. 46.2.e) hace común no las menciona; con
  la segunda lectura esas situaciones no acreditan grado alguno, porque el art. 3.Tres no las cuenta
  entre las del 33 por ciento y el art. 60.3 de la LIRPF tampoco las recoge.
  Caso: una persona con certificado del 50 por ciento y gran dependencia reconocida suma 9.387 € más
  3.129 € con `true` y los 3.129 € del grado del 33 con `false`.
  Fuente: [Galicia 3.Tres] (`BOE-A-2011-18161`), LIRPF art. 60.3 (`BOE-A-2006-20764`) y Ley 22/2009,
  art. 46.2.e) (`BOE-A-2009-20375`), los tres en el texto consolidado. -/
  dependenciaSeveraAcreditaElSesentaYCinco : Bool := true
  deriving Repr, DecidableEq

/-- [Galicia 3.Tres] Datos de la acreditación del grado y de la condición de persona con discapacidad: el
certificado o la resolución del órgano competente con su porcentaje y las cuatro resoluciones que el
párrafo primero —pensión de la Seguridad Social y pensión de clases pasivas— y el segundo —incapacidad
declarada judicialmente y dependencia severa o gran dependencia— tienen por acreditadas.

El precepto no cuantifica el grado del certificado: lo que fija son dos suelos —un grado igual o
superior al 33 por ciento y otro igual o superior al 65 por ciento—, de modo que el modelo guarda el
porcentaje y los compara (`gradoQueAcreditaLaLey`, `gradoAcreditado`).
Caso: un certificado del 40 por ciento y otro del 55 por ciento acreditan los dos el suelo del 33 % y
ninguno el del 65 %.
Fuente: [Galicia 3.Tres] párrafos primero y segundo (`BOE-A-2011-18161`). -/
structure AcreditacionGrado where
  /-- Grado reconocido en el certificado o en la resolución del órgano competente, en puntos porcentuales
  (0 si no hay certificado). -/
  gradoCertificado : Nat := 0
  /-- Pensión de la Seguridad Social de incapacidad permanente total, absoluta o gran invalidez
  (párrafo primero del art. 3.Tres). La gran invalidez está en este párrafo, no en el del 65 por ciento. -/
  pensionSeguridadSocial : Bool := false
  /-- Pensión de clases pasivas de jubilación o retiro por incapacidad permanente para el servicio o
  inutilidad (párrafo primero). -/
  pensionClasesPasivas : Bool := false
  /-- Incapacidad declarada judicialmente, aunque no alcance el grado (párrafo segundo). -/
  incapacidadDeclaradaJudicialmente : Bool := false
  /-- Curatela representativa establecida por resolución judicial, que la Ley 8/2021 sustituye a la
  incapacidad declarada judicialmente (párrafo segundo, según la interpretación del docstring del
  módulo). -/
  curatelaRepresentativa : Bool := false
  /-- Dependencia severa reconocida por el órgano competente conforme al art. 28 de la Ley 39/2006
  (párrafo segundo). -/
  dependenciaSevera : Bool := false
  /-- Gran dependencia reconocida por el órgano competente conforme al art. 28 de la Ley 39/2006
  (párrafo segundo). -/
  granDependencia : Bool := false
  deriving Repr, DecidableEq

/-- [Galicia 3.Tres] Grado que el precepto tiene por acreditado sin certificado: 65 por ciento por la
incapacidad declarada judicialmente, la curatela representativa y —según el criterio del módulo— la
dependencia severa o la gran dependencia; 33 por ciento por la pensión de la Seguridad Social de
incapacidad permanente total, absoluta o gran invalidez y por la pensión de clases pasivas; y ninguno
si no concurre ninguna de esas resoluciones.

Interpretación: el párrafo primero incluye la gran invalidez entre las pensiones que acreditan el 33 por
ciento y el segundo no la repite entre las que acreditan el 65; el modelo lo lee así y no eleva la gran
invalidez al grado superior.
Caso: quien solo tiene reconocida la pensión de gran invalidez acredita el 33 por ciento y no el 65, de
modo que su mínimo gallego es 3.129 €.
Fuente: [Galicia 3.Tres] párrafos primero y segundo (`BOE-A-2011-18161`). -/
def AcreditacionGrado.gradoQueAcreditaLaLey (a : AcreditacionGrado) (c : Criterios := {}) : Nat :=
  if a.incapacidadDeclaradaJudicialmente || a.curatelaRepresentativa ||
      (c.dependenciaSeveraAcreditaElSesentaYCinco && (a.dependenciaSevera || a.granDependencia)) then
    65
  else if a.pensionSeguridadSocial || a.pensionClasesPasivas then 33 else 0

/-- [Galicia 3.Tres] Grado acreditado: el mayor entre el del certificado o la resolución del órgano
competente y el que el precepto tiene por acreditado sin certificado, porque los dos párrafos fijan
suelos y no alternativas cerradas. -/
def AcreditacionGrado.gradoAcreditado (a : AcreditacionGrado) (c : Criterios := {}) : Nat :=
  Nat.max a.gradoCertificado (a.gradoQueAcreditaLaLey c)

/-- [Galicia 3.Tres] ¿Acredita el sujeto un grado igual o superior al 33 por ciento, es decir, la
condición de persona con discapacidad del párrafo primero? -/
def AcreditacionGrado.acreditaElTreintaYTres (a : AcreditacionGrado) (c : Criterios := {}) : Bool :=
  33 ≤ a.gradoAcreditado c

/-- [Galicia 3.Tres] ¿Acredita el sujeto un grado igual o superior al 65 por ciento, el del párrafo
segundo? -/
def AcreditacionGrado.acreditaElSesentaYCinco (a : AcreditacionGrado) (c : Criterios := {}) : Bool :=
  65 ≤ a.gradoAcreditado c

/-- [Galicia 3.Tres] La condición de persona con discapacidad del art. 3.Tres como proposición, con su
instancia de decisión. -/
def AcreditacionGrado.EsPersonaConDiscapacidad (a : AcreditacionGrado) (c : Criterios := {}) : Prop :=
  a.acreditaElTreintaYTres c = true

instance (a : AcreditacionGrado) (c : Criterios) : Decidable (a.EsPersonaConDiscapacidad c) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Galicia 3.Tres] [LIRPF 60] Paso de la acreditación gallega al dato con el que `LeyEspanola.IRPF.Minimos`
calcula los mínimos: el grado del 65 se escribe como `grado65OMas` y, por debajo, como `grado33` o
`grado33MovilidadOAsistencia` si consta la ayuda de terceras personas o la movilidad reducida, de modo
que los gastos de asistencia del párrafo segundo del art. 60.1 de la LIRPF siguen siendo los que fija ese
precepto y no se redefinen aquí.

Simplificación: los hechos del art. 60.1 de la LIRPF que deciden los gastos de asistencia se reciben
como dos banderas, porque no son del art. 3.Tres sino del precepto estatal de la LIRPF.
Caso: un contribuyente con el 40 por ciento y ayuda de terceras personas se traduce a
`grado33MovilidadOAsistencia` y suma los 3.129 € de gastos de asistencia; sin la ayuda, a `grado33` y no
los suma.
Fuente: LIRPF art. 60.1, párrafo segundo (`BOE-A-2006-20764`), y `LeyEspanola.IRPF.Minimos`. -/
def AcreditacionGrado.aDiscapacidad (a : AcreditacionGrado)
    (necesitaAyudaDeTercerasPersonas : Bool := false) (movilidadReducida : Bool := false)
    (c : Criterios := {}) : Minimos.Discapacidad :=
  if a.acreditaElSesentaYCinco c then { grado := .grado65OMas }
  else if a.acreditaElTreintaYTres c then
    { grado :=
        if necesitaAyudaDeTercerasPersonas || movilidadReducida then .grado33MovilidadOAsistencia
        else .grado33 }
  else {}

example : ({} : AcreditacionGrado).acreditaElTreintaYTres = false := by decide
example : ({ pensionSeguridadSocial := true } : AcreditacionGrado).acreditaElTreintaYTres = true := by
  decide
example : ({ pensionClasesPasivas := true } : AcreditacionGrado).acreditaElSesentaYCinco = false := by
  decide
example : ({ gradoCertificado := 32 } : AcreditacionGrado).acreditaElTreintaYTres = false := by decide
example : ({ gradoCertificado := 33 } : AcreditacionGrado).acreditaElTreintaYTres = true := by decide
example : ({ gradoCertificado := 64 } : AcreditacionGrado).acreditaElSesentaYCinco = false := by decide
example : ({ gradoCertificado := 65 } : AcreditacionGrado).acreditaElSesentaYCinco = true := by decide
example : ({ gradoCertificado := 40, incapacidadDeclaradaJudicialmente := true } :
    AcreditacionGrado).acreditaElSesentaYCinco = true := by decide
example : ({ gradoCertificado := 40, curatelaRepresentativa := true } :
    AcreditacionGrado).acreditaElSesentaYCinco = true := by decide
example : ({ dependenciaSevera := true } : AcreditacionGrado).acreditaElSesentaYCinco = true := by decide
example : ({ granDependencia := true } : AcreditacionGrado).acreditaElSesentaYCinco = true := by decide
example : ({ granDependencia := true } : AcreditacionGrado).acreditaElSesentaYCinco
    (c := { dependenciaSeveraAcreditaElSesentaYCinco := false }) = false := by decide
example : ({ gradoCertificado := 50, granDependencia := true } : AcreditacionGrado).acreditaElTreintaYTres
    (c := { dependenciaSeveraAcreditaElSesentaYCinco := false }) = true := by decide
example : ({ pensionSeguridadSocial := true } : AcreditacionGrado).aDiscapacidad
    = ({ grado := .grado33 } : Minimos.Discapacidad) := by decide
example : ({ gradoCertificado := 70 } : AcreditacionGrado).aDiscapacidad
    = ({ grado := .grado65OMas } : Minimos.Discapacidad) := by decide
example : ({ gradoCertificado := 40 } : AcreditacionGrado).aDiscapacidad (necesitaAyudaDeTercerasPersonas := true)
    = ({ grado := .grado33MovilidadOAsistencia } : Minimos.Discapacidad) := by decide
example : ({} : AcreditacionGrado).aDiscapacidad = ({} : Minimos.Discapacidad) := by decide

/-- [Galicia 3.Tres] El grado que el precepto tiene por acreditado sin certificado nunca pasa del 65 por
ciento: las dos resoluciones del párrafo segundo son el techo y las pensiones del primero, un suelo del
33. -/
theorem elGradoQueAcreditaLaLeyNoPasaDelSesentaYCinco (a : AcreditacionGrado) (c : Criterios) :
    a.gradoQueAcreditaLaLey c ≤ 65 := by
  unfold AcreditacionGrado.gradoQueAcreditaLaLey
  split
  · decide
  · split <;> decide

/-- [Galicia 3.Tres] La pensión de incapacidad permanente —total, absoluta o de gran invalidez— de la
Seguridad Social y la de clases pasivas acreditan el 33 por ciento y no el 65, cualquiera que sea la
lectura de la dependencia: la gran invalidez se queda en el párrafo primero. -/
theorem laGranInvalidezAcreditaElTreintaYTresYNoElSesentaYCinco (c : Criterios) :
    ({ pensionSeguridadSocial := true } : AcreditacionGrado).acreditaElTreintaYTres c = true
      ∧ ({ pensionSeguridadSocial := true } : AcreditacionGrado).acreditaElSesentaYCinco c = false
      ∧ ({ pensionClasesPasivas := true } : AcreditacionGrado).acreditaElTreintaYTres c = true
      ∧ ({ pensionClasesPasivas := true } : AcreditacionGrado).acreditaElSesentaYCinco c = false := by
  cases c with
  | mk dependencia => cases dependencia <;> decide

/-- [Galicia 3.Tres] Sin certificado que alcance el 65 por ciento, sin incapacidad declarada
judicialmente, sin curatela representativa y sin dependencia severa ni gran dependencia reconocidas, el
grado que el precepto tiene por acreditado no pasa del 33 por ciento: las pensiones del párrafo primero
son el único suelo que queda. -/
theorem elGradoSinResolucionDelParrafoSegundoNoPasaDelTreintaYTres (a : AcreditacionGrado) (c : Criterios)
    (hjudicial : a.incapacidadDeclaradaJudicialmente = false) (hcuratela : a.curatelaRepresentativa = false)
    (hdependencia : a.dependenciaSevera = false) (hgran : a.granDependencia = false) :
    a.gradoQueAcreditaLaLey c ≤ 33 := by
  unfold AcreditacionGrado.gradoQueAcreditaLaLey
  rw [hjudicial, hcuratela, hdependencia, hgran]
  cases c with
  | mk dependencia => cases dependencia <;> simp <;> split <;> decide

/-- [Galicia 3.Tres] Sin certificado que alcance el 65 por ciento, sin incapacidad declarada
judicialmente, sin curatela representativa y sin dependencia severa ni gran dependencia reconocidas, el
grado acreditado no llega al 65 por ciento por mucha pensión de incapacidad permanente que se tenga. -/
theorem soloElCertificadoOLaResolucionLleganAlSesentaYCinco (a : AcreditacionGrado) (c : Criterios)
    (hcertificado : a.gradoCertificado < 65) (hjudicial : a.incapacidadDeclaradaJudicialmente = false)
    (hcuratela : a.curatelaRepresentativa = false)
    (hdependencia : a.dependenciaSevera = false) (hgran : a.granDependencia = false) :
    a.acreditaElSesentaYCinco c = false := by
  have hsuelo : a.gradoQueAcreditaLaLey c ≤ 33 :=
    elGradoSinResolucionDelParrafoSegundoNoPasaDelTreintaYTres a c hjudicial hcuratela hdependencia hgran
  unfold AcreditacionGrado.acreditaElSesentaYCinco AcreditacionGrado.gradoAcreditado
  rw [decide_eq_false_iff_not]
  exact Nat.not_le.mpr
    (Nat.max_lt.mpr ⟨hcertificado, Nat.lt_of_le_of_lt hsuelo (by decide : 33 < 65)⟩)

/-! ## El mínimo por ascendientes (art. 4 bis.3) -/

/-- [LIRPF 59.1] [LIRPF 61] [Ley22/2009 46.2.e)] Ascendientes de la lista que generan derecho al mínimo
del art. 59.1 de la LIRPF —mayor de 65 años o con discapacidad, convivencia de al menos la mitad del
período y rentas no superiores a 8.000 euros— y que no han fallecido en el período. La regla es la del
gravamen estatal y este módulo no la rehace: solo cuenta, con `LeyEspanola.IRPF.Minimos`, quién la
cumple.

El ascendiente que fallece en el período queda fuera de esta lista aunque el art. 61 norma 4.ª de la
LIRPF le reconozca el mínimo: esa cuantía no es una de las que el art. 4 bis.3 sustituye —el precepto
gallego solo fija la del art. 59— y la aplica `LeyEspanola.IRPF.Minimos` con su importe estatal.
Caso: un ascendiente de 60 años sin discapacidad no entra, y otro de 70 con el grado del 33 sí; el de 80
que fallece en el período no aporta aquí nada.
Fuente: LIRPF arts. 59.1, 61 normas 4.ª y 5.ª (`BOE-A-2006-20764`); `LeyEspanola.IRPF.Minimos`,
`Ascendiente.generaDerecho` y `minimoPorAscendientes`. -/
def ascendientesQueGeneranDerecho (as : List Minimos.Ascendiente) : List Minimos.Ascendiente :=
  as.filter (fun a => a.generaDerecho && !a.fallecioEnElPeriodo)

/-- [Galicia 4 bis.3] [LIRPF 59] Mínimo por ascendientes gallego: 1.199 euros por cada ascendiente que
genera derecho y 1.460 más por cada uno que supera los 75 años, contados con `ascendientesMayoresDe75`,
la regla de edad del gravamen estatal que el art. 46.2.e) de la Ley 22/2009 no deja mover a la comunidad.

Caso: dos ascendientes a cargo —uno de 80 años y otro de 60 con el grado del 33 por ciento— suman los
1.199 € del segundo más 1.199 € y 1.460 € del primero, 3.858 €.
Fuente: [Galicia 4 bis] apartado 3 (`BOE-A-2011-18161`); LIRPF arts. 59.1, 59.2 y 61
(`BOE-A-2006-20764`); `LeyEspanola.Territorial.IRPFAutonomico`, `ascendientesMayoresDe75`. -/
def minimoPorAscendientesGalicia (as : List Minimos.Ascendiente) : Centimos :=
  parametrosGalicia2025.minimoPorAscendientesAutonomico
    (ascendientesQueGeneranDerecho as).length
    (ascendientesMayoresDe75 ((ascendientesQueGeneranDerecho as).map (fun a => a.edad)))

example : parametrosGalicia2025.minimoPorAscendientesAutonomico 1 0 = euros 1199 := by decide
example : parametrosGalicia2025.minimoPorAscendientesAutonomico 1 1 = euros 2659 := by decide
example : parametrosGalicia2025.minimoPorAscendientesAutonomico 2 1 = euros 2659 + euros 1199 := by decide
example : minimoPorAscendientesGalicia [] = 0 := by decide
example : minimoPorAscendientesGalicia [{ edad := 80 }] = euros 2659 := by decide
example : minimoPorAscendientesGalicia [{ edad := 70 }] = euros 1199 := by decide
example :
    minimoPorAscendientesGalicia [{ edad := 80 }, { edad := 60, discapacidad := { grado := .grado33 } }]
      = euros 3858 := by decide
example : minimoPorAscendientesGalicia [{ edad := 40 }, { edad := 50 }] = 0 := by decide
example : minimoPorAscendientesGalicia [{ edad := 80, rentasAnuales := euros 8001 }] = 0 := by decide
example : minimoPorAscendientesGalicia [{ edad := 80, rentasAnuales := euros 8000 }] = euros 2659 := by
  decide

/-- [LIRPF 59.1] Un ascendiente que no genera derecho no aporta el mínimo gallego por ascendientes,
aunque la aritmética de las cuantías sepa sumarlo. -/
theorem sinDerechoNoHayMinimoGallego (a : Minimos.Ascendiente) (h : a.generaDerecho = false) :
    minimoPorAscendientesGalicia [a] = 0 := by
  simp [minimoPorAscendientesGalicia, ascendientesQueGeneranDerecho,
    ParametrosIRPFAutonomico.minimoPorAscendientesAutonomico, parametrosGalicia2025,
    ascendientesMayoresDe75, h]

/-- [Galicia 4 bis.3] [LIRPF 59.1] [LIRPF 59.2] Cada ascendiente que genera derecho aporta en Galicia más
que en el mínimo estatal: 1.199 euros frente a los 1.150 del art. 59.1 de la LIRPF por cada uno, y 1.460
frente a los 1.400 del art. 59.2 por cada uno de los que superan los 75 años, de modo que la cuantía
conjunta es estrictamente mayor en cuanto hay algún ascendiente. -/
theorem elMinimoPorAscendientesGallegoSuperaElEstatal (ascendientes mayoresDe75 : Nat)
    (h : 0 < ascendientes + mayoresDe75) :
    Minimos.importeGeneralArt59 * ascendientes + Minimos.incrementoMayorDe75Art592 * mayoresDe75
      < parametrosGalicia2025.minimoPorAscendientesAutonomico ascendientes mayoresDe75 := by
  have hgeneral : Minimos.importeGeneralArt59 = 115000 := by decide
  have hincremento : Minimos.incrementoMayorDe75Art592 = 140000 := by decide
  have hgallego : parametrosGalicia2025.minimoPorAscendientes = 119900 := by decide
  have hgallego75 : parametrosGalicia2025.incrementoAscendienteMayorDe75 = 146000 := by decide
  unfold ParametrosIRPFAutonomico.minimoPorAscendientesAutonomico
  rw [hgeneral, hincremento, hgallego, hgallego75, Nat.mul_comm ascendientes 119900,
    Nat.mul_comm mayoresDe75 146000]
  have key : 115000 * ascendientes + 140000 * mayoresDe75
      < 119900 * ascendientes + 146000 * mayoresDe75 := by omega
  exact key

/-! ## El mínimo por discapacidad (art. 4 bis.4) -/

/-- [Galicia 4 bis.3] [Galicia 4 bis.4] [LIRPF 59] [LIRPF 60] Mínimo gallego por discapacidad del
contribuyente: 3.129 euros —9.387 si el grado acreditado es igual o superior al 65 por ciento— más los
3.129 euros en concepto de gastos de asistencia, sobre el dato del art. 3.Tres.
Caso: un contribuyente con el 40 por ciento suma 3.129 € y con el 70 por ciento, 9.387 € más 3.129 €.
Fuente: [Galicia 4 bis] apartado 4.a) (`BOE-A-2011-18161`); LIRPF art. 60.1 (`BOE-A-2006-20764`). -/
def minimoPorDiscapacidadDelContribuyenteGalicia (a : AcreditacionGrado)
    (necesitaAyudaDeTercerasPersonas : Bool := false) (movilidadReducida : Bool := false)
    (c : Criterios := {}) : Centimos :=
  parametrosGalicia2025.minimoPorDiscapacidadAutonomico
    (a.aDiscapacidad necesitaAyudaDeTercerasPersonas movilidadReducida c) 0 0

/-- [Galicia 4 bis.4] [LIRPF 60.2] [LIRPF 60.3] Mínimo gallego por discapacidad de un ascendiente o
descendiente que genera derecho a los mínimos de los arts. 58 y 59 de la LIRPF: 3.129 euros, 9.387 si
acredita el grado igual o superior al 65 por ciento, más los 3.129 euros de gastos de asistencia si los
acredita, y nada si el pariente no es persona con discapacidad.
La función recibe solo el familiar que ya genera derecho a los mínimos de los arts. 58 y 59 de la LIRPF
—el que convive y no declara por encima del límite del art. 61—, porque esa condición la fija el precepto
estatal y la formaliza `LeyEspanola.IRPF.Minimos`. La condición de persona con discapacidad sí se
comprueba aquí, porque el art. 60.2 la exige además de la anterior —«que sean personas con discapacidad,
cualquiera que sea su edad»— y un descendiente sin discapacidad que genera derecho al mínimo del art. 58
no aporta nada al mínimo por discapacidad.
Caso: un hijo con el grado del 65 por ciento y gastos de asistencia aporta 12.516 €, otro con el 40 por
ciento aporta 3.129 € y un hijo de 10 años sin discapacidad, 0 €.
Fuente: [Galicia 4 bis] apartado 4.b) (`BOE-A-2011-18161`); LIRPF arts. 60.2 y 60.3
(`BOE-A-2006-20764`). -/
def minimoPorDiscapacidadDeUnFamiliarGalicia (d : Minimos.Discapacidad) : Centimos :=
  if d.esPersonaConDiscapacidad then
    parametrosGalicia2025.minimoPorDiscapacidadAutonomico {} 1
      (if d.alcanzaElSesentaYCinco then 1 else 0) (if d.gastosDeAsistencia then 1 else 0)
  else 0

example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 40 } = euros 3129 := by
  decide
example : ({ gradoCertificado := 20 } : AcreditacionGrado).acreditaElTreintaYTres = false := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 20 } = 0 := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 70 }
    = euros 9387 + euros 3129 := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 70 }
    (necesitaAyudaDeTercerasPersonas := true) = euros 12516 := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 40 }
    (necesitaAyudaDeTercerasPersonas := true) = euros 3129 + euros 3129 := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 40 }
    (movilidadReducida := true) = euros 3129 + euros 3129 := by decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { pensionSeguridadSocial := true } = euros 3129 := by
  decide
example : minimoPorDiscapacidadDelContribuyenteGalicia { pensionSeguridadSocial := true }
    (necesitaAyudaDeTercerasPersonas := true) = euros 3129 + euros 3129 := by decide
example :
    minimoPorDiscapacidadDelContribuyenteGalicia
        { gradoCertificado := 40, incapacidadDeclaradaJudicialmente := true }
      = euros 9387 + euros 3129 := by decide
example : parametrosGalicia2025.minimoPorDiscapacidadAutonomico {} 2 1 = euros 9387 + euros 3129 := by
  decide
example : parametrosGalicia2025.minimoPorDiscapacidadAutonomico {} 2 1 2 = euros 18774 := by decide
example : minimoPorDiscapacidadDeUnFamiliarGalicia { grado := .grado65OMas } = euros 9387 + euros 3129 := by
  decide
example : minimoPorDiscapacidadDeUnFamiliarGalicia { grado := .grado33 } = euros 3129 := by decide
example : minimoPorDiscapacidadDeUnFamiliarGalicia { grado := .grado33MovilidadOAsistencia }
    = euros 3129 + euros 3129 := by decide
example : minimoPorDiscapacidadDeUnFamiliarGalicia {} = 0 := by decide

/-- [Galicia 3.Tres] [Galicia 4 bis.4] La dependencia severa reconocida por el órgano competente cambia
el mínimo gallego: con el criterio del art. 3.Tres, un contribuyente con el 50 por ciento pasa de los
3.129 € del grado del 33 a los 9.387 € más 3.129 € del 65; con la lectura estatal se queda en los
3.129 € del grado. -/
theorem laDependenciaSeveraCambiaElMinimoGallego :
    minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 50 } = euros 3129
      ∧ minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 50, dependenciaSevera := true }
          = euros 9387 + euros 3129
      ∧ minimoPorDiscapacidadDelContribuyenteGalicia { gradoCertificado := 50, dependenciaSevera := true }
          (c := { dependenciaSeveraAcreditaElSesentaYCinco := false }) = euros 3129 := by
  decide

/-- [Galicia 4 bis.4] [LIRPF 60.1] El mínimo por discapacidad del contribuyente gallego supera el
estatal para cualquier persona con discapacidad acreditada: las dos cuantías gallegas —la del grado y la
de los gastos de asistencia— son mayores que las del art. 60.1 de la LIRPF y los gastos concurren en los
mismos supuestos en las dos capas. -/
theorem elMinimoPorDiscapacidadDelContribuyenteSuperaElEstatal (d : Minimos.Discapacidad)
    (h : d.esPersonaConDiscapacidad = true) :
    Minimos.minimoPorDiscapacidadDelContribuyente d <
      parametrosGalicia2025.minimoPorDiscapacidadAutonomico d 0 0 := by
  unfold Minimos.minimoPorDiscapacidadDelContribuyente
  unfold Minimos.importeDiscapacidad ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico
  simp only [h]
  cases hgrado : d.alcanzaElSesentaYCinco <;> cases gas : d.gastosDeAsistencia <;>
    simp [Minimos.importeBasicoDiscapacidad, Minimos.importeGastosDeAsistencia, parametrosGalicia2025,
      hgrado, euros] <;>
    decide

/-- [Galicia 4 bis.4] [LIRPF 60.2] Cada ascendiente o descendiente con discapacidad aporta en Galicia más
que en el mínimo estatal del art. 60.2 de la LIRPF, con las mismas cuantías que el contribuyente. -/
theorem elMinimoPorDiscapacidadDeUnFamiliarSuperaElEstatal (d : Minimos.Discapacidad)
    (h : d.esPersonaConDiscapacidad = true) :
    Minimos.minimoPorDiscapacidadDeUnDependiente d < minimoPorDiscapacidadDeUnFamiliarGalicia d := by
  unfold Minimos.minimoPorDiscapacidadDeUnDependiente Minimos.importeDiscapacidad
    minimoPorDiscapacidadDeUnFamiliarGalicia ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico
  simp only [h]
  cases hgrado : d.alcanzaElSesentaYCinco <;> cases gas : d.gastosDeAsistencia <;>
    simp [Minimos.importeBasicoDiscapacidad, Minimos.importeGastosDeAsistencia, parametrosGalicia2025,
      hgrado, euros] <;>
    decide

end LeyEspanola.Territorial.MinimosIRPFGalicia
