import LeyEspanola.IRPF.Tipos

/-!
# Murcia: las tres deducciones por donaciones del art. 1.Dos

Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto Refundido de las
disposiciones legales vigentes en la Región de Murcia en materia de tributos cedidos
(`BOE-A-2011-10542`), **art. 1.Dos**, «Deducciones por donaciones». Se formaliza el texto consolidado
del BOE consultado en la API de legislación consolidada, en la redacción con fecha de vigencia 25 de
julio de 2025 (`BOE-A-2025-16147`, art. 55 de la Ley 3/2025, de 23 de julio, de Presupuestos Generales
de la Comunidad Autónoma de la Región de Murcia para 2025), que es la que rige el ejercicio 2025.

El apartado Dos lo escribió la disposición final primera, apartado Uno, de la Ley 4/2022, de 16 de
junio, de mecenazgo de la Región de Murcia y de modificación del Decreto Legislativo 1/2010
(`BOE-A-2022-13069`), vigente desde el 1 de enero de 2023, y su texto es **idéntico** en todas las
redacciones consolidadas desde entonces hasta la de 2025: la reforma de este último año renumeró
apartados y añadió los nuevos diecinueve a veinticinco, sin tocar una palabra del apartado Dos. Antes
de la Ley 4/2022 el apartado Dos era una deducción distinta —el 30 % de los donativos a la Comunidad y
a fundaciones de protección del patrimonio histórico, con la base máxima tomada del límite estatal y
una incompatibilidad expresa con la deducción estatal por donativos— que este módulo no formaliza.

Advertencia sobre la consulta: el bloque abreviado `texto/bloque/a1` devuelve solo las dos primeras
versiones del artículo (2011 y 2012). El texto de 2025 se ha tomado del bloque `a1` del documento
completo (`texto`), que trae las dieciséis versiones consolidadas del artículo; la comprobación de que
el apartado Dos no cambia desde 2023 se ha hecho comparando la redacción de cada versión.

Citas que se abrevian:

* [Murcia 1.Dos] Decreto Legislativo 1/2010 (`BOE-A-2011-10542`), art. 1, apartado Dos, «Deducciones
  por donaciones», en la redacción vigente desde el 1 de enero de 2023 y consolidada a 2025;
  [Murcia 1.Dos.N] es su apartado N y [Murcia 1.Dos.N.x)] su letra x).
* [LeyMecenazgo 3] Ley 4/2022, de 16 de junio, de mecenazgo de la Región de Murcia
  (`BOE-A-2022-13069`), art. 3, «Mecenas. Titulares de los proyectos que reciben la aportación del
  mecenas. Beneficiarios del incentivo fiscal», cuyo apartado 5 excluye de los incentivos fiscales a
  quien aporta a un proyecto cuyo titular sea su cónyuge, pareja estable, ascendientes, descendientes o
  colaterales hasta el tercer grado.
* [LeyMecenazgo 12] Ley 4/2022, art. 12, «Crédito fiscal».
* [Ley49/2002 2] [Ley49/2002 3] Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin
  fines lucrativos y de los incentivos fiscales al mecenazgo (`BOE-A-2002-25039`), arts. 2 y 3, a los que
  remiten [Murcia 1.Dos.2.c).2.º] y [Murcia 1.Dos.3.c)].
* [LIRPF 68.3] Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
  (`BOE-A-2006-20764`), art. 68.3, «Deducciones por donativos y otras aportaciones», que es la deducción
  estatal a la que se refieren las letras d) de los apartados 1 y 2.
* [Ley22/2009 46.1.c)] Ley 22/2009, de 18 de diciembre, de financiación de las comunidades autónomas de
  régimen común y Ciudades con Estatuto de Autonomía (`BOE-A-2009-20375`), art. 46.1.c), al que remiten
  los apartados 1 y 2.

Formalizado:

* los **porcentajes** del apartado Dos: el 50 % de [Murcia 1.Dos.1.a)], el 50 % de [Murcia 1.Dos.2.a)] y
  el 15 % de [Murcia 1.Dos.3], en `porcentajeMecenazgoPB`, `porcentajeInvestigacionBiosanitariaPB` y
  `porcentajePatrimonioCulturalPB`, con sus teoremas de valor;
* la **base minorada** de [Murcia 1.Dos.1.d)] y [Murcia 1.Dos.2.d)]: `DeduccionEstatalPorDonativos`
  recibe la base de la deducción estatal por donativos y la bandera de si el contribuyente la aplica, y
  `baseMinorada` resta lo que procede sin resultado negativo;
* los **destinos admitidos** por [Murcia 1.Dos.1.c)] en `DestinoDeLaDonacion`, con
  `DestinoDeLaDonacion.admiteElApartadoUno` y su instancia `Decidable`;
* el **elenco de entidades** del apartado 2 en `EntidadDeInvestigacionBiosanitaria` —las del número 1.º,
  con las universidades públicas, y las entidades sin fines lucrativos del número 2.º— y el del apartado
  3 en `EntidadDelPatrimonioCultural` —letras a), b) y c)—, con sus predicados de admisión
  `admiteLaLetraC` y `admiteLaLetra` y sus instancias `Decidable`;
* las **tres deducciones**: `importeDeLaDeduccionPorMecenazgo` para [Murcia 1.Dos.1],
  `importeDeLaDeduccionPorInvestigacionBiosanitaria` para [Murcia 1.Dos.2] y
  `importeDeLaDeduccionPorPatrimonioCultural` para [Murcia 1.Dos.3];
* la **base del apartado 3** en `DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes` —el valor
  contable en el momento de la transmisión y, en su defecto, el determinado conforme a las normas del
  Impuesto sobre el Patrimonio— y en `DonacionDeBienesDelPatrimonioCultural.base`, que le pone el límite
  máximo del valor normal en el mercado;
* la **incompatibilidad** de [Murcia 1.Dos.4] con el crédito fiscal de [LeyMecenazgo 12] en la bandera
  `creditoFiscal` de las tres deducciones, y el teorema
  `lasTresDeduccionesDelApartadoDos_incompatiblesConElCreditoFiscal`;
* la **exclusión por parentesco** de [LeyMecenazgo 3.5] como bifurcación de `Criterios`
  (`laExclusionPorParentescoAlcanzaLaDeduccion`), que por defecto no alcanza la deducción autonómica.

Verificación del apartado 3, que el encargo pide comprobar: **no minora la base en la deducción estatal**.
[Murcia 1.Dos.3] tiene letras a), b) y c), y ninguna letra d); la minoración por la base de la deducción
estatal por donativos está solo en [Murcia 1.Dos.1.d)] y [Murcia 1.Dos.2.d)]. El apartado 3 lo ha tenido
así en todas las redacciones consolidadas desde 2022 y el texto de 2025 no lo cambia.
Caso: un bien de 10.000 € de valor contable y 8.000 € de valor de mercado donado por quien ya aplicó la
deducción estatal sobre 4.000 € de esa donación deduce 1.200 € —el 15 % del valor de mercado— con el
texto vigente, y 900 € si se le aplicara la minoración de las letras d).
Fuente: [Murcia 1.Dos.3] (letras a) a c) y los dos párrafos de la base), frente a [Murcia 1.Dos.1.d)] y
[Murcia 1.Dos.2.d)], en las versiones consolidadas de 30 de junio de 2022 (`BOE-A-2022-13069`), 31 de
diciembre de 2022 (`BOE-A-2023-3346`), 29 de diciembre de 2023 (`BOE-A-2024-2045`) y 24 de julio de 2025
(`BOE-A-2025-16147`).

Simplificaciones:

* Los requisitos **documentales** de [Murcia 1.Dos.5] —certificación de la entidad beneficiaria con el NIF
  de donante y donataria, mención de que la entidad está incluida en las reguladas en el art. 3 de la Ley
  de mecenazgo, fecha e importe del donativo, documento público de entrega del bien, entrega del dinero
  por transferencia bancaria, destino que la entidad dará al objeto donado y carácter irrevocable de la
  donación— no se comprueban: el modelo aplica el porcentaje sobre el importe que recibe.
  Caso: un donativo de 1.000 € entregado en efectivo y sin certificación de la entidad deduce 500 € con
  el modelo, y la norma no lo admite porque [Murcia 1.Dos.5.d)] exige la transferencia bancaria
  «necesariamente».
  Fuente: [Murcia 1.Dos.5], letras a) a f).
* Las entidades donatarias se reciben **ya clasificadas** en los tipos inductivos y banderas de cada
  apartado; el modelo no comprueba la titularidad del proyecto del art. 3 ni la inscripción en los
  registros con documentos, ni que los fines de la entidad sin fines lucrativos sean de los arts. 2 y 3 de
  la Ley 49/2002.
  Caso: una entidad que declara fines de investigación biosanitaria sin estar inscrita en los registros de
  la Comunidad da 0 € con el modelo si se deja `inscritaEnLosRegistrosDeLaRegion := false`, y con la
  bandera puesta da el 50 % sin que el modelo mire el registro.
  Fuente: [Murcia 1.Dos.2.c).2.º] y [Murcia 1.Dos.3.c)].
* El **valor normal en el mercado** del apartado 3 entra como dato obligatorio: sin él, el valor por
  defecto es cero y la base también, porque el precepto lo hace límite máximo de la base.
  Caso: un bien con 10.000 € de valor contable y sin valor de mercado declarado deduce 0 € con el modelo;
  con el valor de mercado de 8.000 € deduce 1.200 €.
  Fuente: [Murcia 1.Dos.3], párrafo final («tendrá como límite máximo el valor normal en el mercado del
  bien o derecho transmitido en el momento de su transmisión»).
* Las cifras, los porcentajes y los elencos de entidades se transcriben de la redacción consolidada
  vigente para 2025; el modelo comprueba la aritmética y los requisitos, no la vigencia temporal de cada
  cifra.
  Caso: con la redacción anterior a 2023, la deducción por donativos murciana era el 30 % y su
  incompatibilidad con la estatal se resolvía por la base máxima, no por la minoración de las letras d);
  el modelo aplica los porcentajes de 2025.
  Fuente: [Murcia 1.Dos] en la versión consolidada con fecha de vigencia 1 de febrero de 2011
  (`BOE-A-2011-10542`) frente a la vigente desde el 1 de enero de 2023 (`BOE-A-2022-13069`).
* La **vigencia del crédito fiscal** de [LeyMecenazgo 12] —«en tanto el referido crédito fiscal permanezca
  vigente»— se incorpora a la bandera `creditoFiscal`: si el crédito no está vigente nadie puede
  aplicarlo y la bandera vale `false`.
  Caso: un contribuyente que aplicó un crédito fiscal de un ejercicio anterior ya extinguido deja la
  bandera en `false` y deduce el 50 % de su donativo.
  Fuente: [Murcia 1.Dos.4] y [LeyMecenazgo 12].
* [Murcia 1.Dos.4] dice «las deducciones establecidas en **este artículo**», pero este módulo solo aplica
  la incompatibilidad a las tres deducciones del apartado Dos; las demás del art. 1 —vivienda habitual,
  guardería, autoempleo, agua, renovables, vehículos eléctricos, etc.— quedan fuera del módulo y su
  eventual incompatibilidad la resolverá quien liquide la declaración.
  Caso: quien aplica el crédito fiscal de mecenazgo y la deducción por guardería del art. 1.Tres deja aquí
  las tres deducciones por donaciones en 0 € y no dice nada de la de guardería.
  Fuente: [Murcia 1.Dos.4].

Interpretaciones:

* El 50 % de [Murcia 1.Dos.1.a)] y [Murcia 1.Dos.2.a)] se aplica a la **base minorada**, no a la donación
  íntegra, porque la letra d) minora «la base de deducción autonómica» y el porcentaje se calcula sobre
  esa base.
  Caso: 1.000 € donados con 400 € que ya son base de la deducción estatal dan 300 € —el 50 % de 600 €— con
  la lectura adoptada y 400 € si el 50 % se calculara sobre la donación y se restara después la base
  estatal.
  Fuente: [Murcia 1.Dos.1.a) y 1.Dos.1.d)], y [Murcia 1.Dos.2.a) y 1.Dos.2.d)].
* La minoración de las letras d) **no puede dejar la base por debajo de cero**: si la base de la deducción
  estatal supera las cantidades donadas, la base autonómica es cero y no hay importe que aplicar.
  Caso: una donación de 1.000 € con 1.500 € de base de la deducción estatal aplicada no genera deducción
  autonómica; sin el suelo de cero la base sería negativa y no habría porcentaje que aplicar.
  Fuente: [Murcia 1.Dos.1.d)] y [Murcia 1.Dos.2.d)], que hablan de «minorar» la base, no de invertirla.
* El «en su defecto» del apartado 3 se lee como **ausencia de valor contable** (`none`) y no como valor
  contable cero: el valor del Impuesto sobre el Patrimonio entra solo cuando no hay valor contable.
  Caso: un bien recibido sin contraprestación, con valor contable 0 y valor de 5.000 € conforme al Impuesto
  sobre el Patrimonio, deduce 750 € —el 15 % de 5.000 €, limitado al valor de mercado— con la lectura
  adoptada y 0 € con la contraria.
  Fuente: [Murcia 1.Dos.3], párrafo penúltimo («el valor contable que tuviesen los bienes donados en el
  momento de la transmisión y, en su defecto, el valor determinado conforme a las normas del impuesto sobre
  el patrimonio»).
* El crédito fiscal se recibe **aplicado o no aplicado**, sin preguntar por su cuantía: [Murcia 1.Dos.4]
  hace incompatible la deducción con «el crédito fiscal a que se refiere el artículo 12 de la Ley de
  Mecenazgo», y el art. 12 lo define como el conjunto de cantidades reconocidas por la administración
  regional a favor del mecenas, sin fijar un importe que reste.
  Caso: un mecenas con 200 € de crédito fiscal reconocido y 1.000 € donados deja la deducción en 0 € y no
  en 500 € menos 200 €.
  Fuente: [Murcia 1.Dos.4] y [LeyMecenazgo 12].

Duda:

* [Murcia 1.Dos.4] no dice si las tres deducciones del apartado Dos son **acumulables** entre sí sobre la
  misma donación. Una donación dineraria a una universidad pública para investigación biosanitaria puede
  encajar en el apartado 2 y, si la universidad es además titular de un proyecto del art. 3 de la Ley de
  mecenazgo con destino científico-tecnológico, también en el apartado 1: el texto no lo prohíbe ni lo
  permite. El modelo calcula cada deducción por separado y no decide la concurrencia; quien liquide la
  declaración elige con `importeDeLaDeduccionPorMecenazgo` y
  `importeDeLaDeduccionPorInvestigacionBiosanitaria` sobre la misma donación o solo con una.
  Caso: 1.000 € donados a la universidad pública para investigación biosanitaria y también a un proyecto
  cultural del art. 3 dan 500 € por el apartado 2 y 500 € más por el apartado 1 con el modelo, y 500 € si
  la concurrencia no se admite.
  Fuente: [Murcia 1.Dos.1], [Murcia 1.Dos.2] y [Murcia 1.Dos.4], que solo declara la incompatibilidad con
  el crédito fiscal.

No formalizado:

- [Murcia 1.Dos.5] no formalizado: regula la justificación documental del donativo —certificación de la
  entidad beneficiaria, NIF de las partes, mención del art. 3 de la Ley de mecenazgo, fecha e importe,
  documento público del bien, transferencia bancaria, destino del objeto donado y carácter irrevocable—,
  que no cambia el importe de la deducción sino su prueba; el módulo la recibe como cumplida.
- La **remisión a la Ley 49/2002** de [Murcia 1.Dos.2.c).2.º] y [Murcia 1.Dos.3.c)] no formalizada: las
  categorías de entidad sin fines lucrativos de sus arts. 2 y 3 se reciben como la bandera
  `entidadSinFinesLucrativos` de cada elenco, no se reconstruyen desde la ley estatal.
- La **remisión a la Ley 4/1994, de 26 de julio, de Salud de la Región de Murcia** de [Murcia 1.Dos.2.b)]
  no formalizada: el destino «investigación biosanitaria» se recibe como la bandera
  `destinoInvestigacionBiosanitaria`, porque la Ley 4/1994 no está en la colección consolidada del BOE que
  usa este repositorio.
- La **incompatibilidad con el crédito fiscal** de otros preceptos y deducciones del art. 1 murciano, fuera
  del apartado Dos, no formalizada: el módulo solo conoce las tres deducciones por donaciones.
- La **base máxima** de la deducción estatal por donativos de [LIRPF 68.3] no se recalcula aquí: la obtiene
  `LeyEspanola.IRPF.Deducciones` a partir del `DonativoLey49` y este módulo la recibe ya calculada, porque
  la deducción autonómica solo resta «las cantidades que constituyan la base de deducción en aquellas» y no
  depende de cómo se componga.

## Dependencia del vocabulario compartido

`LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario` describe deducciones con un porcentaje fijo
sobre un gasto y topes fijos (`DeduccionPorcentual`). Estas tres no encajan en esa estructura: la base no
es el importe donado sino el importe **minorado** en la base de la deducción estatal, que depende de cada
declaración, y el apartado 3 no limita la deducción con un tope de importe sino con el valor normal en el
mercado del bien donado. Usar `DeduccionPorcentual` cambiaría lo que dicen.
Caso: con 1.000 € donados y 400 € de base de la deducción estatal la base es de 600 €; una
`DeduccionPorcentual` con base 1.000 € daría 500 € en lugar de 300 €.
Fuente: [Murcia 1.Dos.1.d)] y [Murcia 1.Dos.3].

Lo que sí se repite son cuatro lemas de una línea sobre `LeyEspanola.IRPF.minCentimos` y `aplicarPB`, que
no son vocabulario murciano; ver «Propuestas para el núcleo».
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFMurciaDonaciones

open LeyEspanola.IRPF

/-! ## Cotas de la aritmética en céntimos -/

/-- El mínimo de dos importes no supera el segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- El mínimo de dos importes no supera el primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Con `b ≤ a`, el mínimo de los dos importes es `b`. -/
theorem minCentimos_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · rename_i hle
    rw [Nat.le_antisymm hle h]
  · rfl

/-- Aumentar la base no rebaja el porcentaje aplicado: `aplicarPB` es monótona en la base. -/
theorem aplicarPB_monoBase (pb : PuntosBasicos) {b c : Centimos} (h : b ≤ c) :
    aplicarPB b pb ≤ aplicarPB c pb := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-! ## Los porcentajes del apartado Dos -/

/-- [Murcia 1.Dos.1.a)] Porcentaje de la deducción por donaciones dinerarias al mecenazgo cultural: el
50 % de las cantidades donadas. -/
def porcentajeMecenazgoPB : PuntosBasicos := 5000

/-- [Murcia 1.Dos.2.a)] Porcentaje de la deducción por donaciones a la investigación biosanitaria: el
50 % de las cantidades donadas. -/
def porcentajeInvestigacionBiosanitariaPB : PuntosBasicos := 5000

/-- [Murcia 1.Dos.3] Porcentaje de la deducción por donación de bienes del patrimonio cultural: el 15 %
de la base de deducción. -/
def porcentajePatrimonioCulturalPB : PuntosBasicos := 1500

/-- [Murcia 1.Dos.1.a)] El porcentaje de la deducción por mecenazgo cultural es el 50 %. -/
theorem porcentajeMecenazgoPB_valor : porcentajeMecenazgoPB = 5000 := rfl

/-- [Murcia 1.Dos.2.a)] El porcentaje de la deducción por investigación biosanitaria es el 50 %. -/
theorem porcentajeInvestigacionBiosanitariaPB_valor :
    porcentajeInvestigacionBiosanitariaPB = 5000 := rfl

/-- [Murcia 1.Dos.3] El porcentaje de la deducción por donación de bienes culturales es el 15 %. -/
theorem porcentajePatrimonioCulturalPB_valor : porcentajePatrimonioCulturalPB = 1500 := rfl

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Murcia 1.Dos.1.b)] [LeyMecenazgo 3.5] Alcance de la exclusión por parentesco de la Ley de
  mecenazgo: `false` = no alcanza la deducción autonómica (lectura adoptada por defecto), `true` =
  alcanza, de modo que quien dona a un proyecto cuyo titular es su cónyuge, pareja estable, ascendiente,
  descendiente o colateral hasta el tercer grado no deduce.
  Interpretación: [Murcia 1.Dos.1.b)] remite al art. 3 de la Ley de mecenazgo solo para identificar a los
  titulares de los proyectos, y la exclusión del apartado 5 de ese artículo habla de «los incentivos
  fiscales de la presente ley», que son los de la Ley 4/2022 y no la deducción del Decreto Legislativo
  1/2010; la otra lectura toma la remisión como una incorporación del artículo entero.
  Caso: un contribuyente que dona 1.000 € al proyecto cultural de su hermano —segundo grado— deduce 500 €
  con la lectura adoptada y 0 € con la contraria.
  Fuente: [Murcia 1.Dos.1.b)] («a favor de cualquiera de los titulares de los proyectos que reciben
  aportaciones del mecenas recogidos en el artículo 3 de la Ley de Mecenazgo de la Región de Murcia») y
  [LeyMecenazgo 3.5] («no podrán beneficiarse de los incentivos fiscales los mecenas cuando la aportación
  se hubiera dirigido a un proyecto … cuyo titular sea su cónyuge, pareja estable, ascendientes,
  descendientes o colaterales hasta el tercer grado»). -/
  laExclusionPorParentescoAlcanzaLaDeduccion : Bool := false
  deriving Repr, DecidableEq

/-! ## La base: la donación minorada en la base de la deducción estatal -/

/-- [Murcia 1.Dos.1.d)] [Murcia 1.Dos.2.d)] La deducción estatal por donativos de [LIRPF 68.3] que el
contribuyente aplica a las mismas cantidades: si la aplica, su base de deducción se resta de la base
autonómica. `baseDeLaDeduccionEstatal` se recibe ya calculada, porque la deducción autonómica no depende
de cómo se componga.
Simplificación: `aplicaLaDeduccionEstatal` resume el supuesto de hecho de la letra d) —«en el caso de que
por las cantidades donadas el contribuyente aplique las deducciones estatales por donativos»—; si no las
aplica, la base autonómica no se minora aunque tenga derecho a ellas.
Caso: 1.000 € donados con 400 € que podrían ser base de la deducción estatal dan 500 € si el
contribuyente no la aplica y 300 € si la aplica.
Fuente: [Murcia 1.Dos.1.d)] y [Murcia 1.Dos.2.d)]. -/
structure DeduccionEstatalPorDonativos where
  /-- ¿Aplica el contribuyente la deducción estatal por donativos a estas mismas cantidades? -/
  aplicaLaDeduccionEstatal : Bool := false
  /-- Cantidades que constituyen la base de la deducción estatal por donativos. -/
  baseDeLaDeduccionEstatal : Centimos := 0
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.1.d)] Cantidades que se restan de la base autonómica: la base de la deducción estatal
solo cuando el contribuyente la aplica. -/
def DeduccionEstatalPorDonativos.cantidadQueSeResta (e : DeduccionEstatalPorDonativos) : Centimos :=
  if e.aplicaLaDeduccionEstatal then e.baseDeLaDeduccionEstatal else 0

/-- [Murcia 1.Dos.1.d)] [Murcia 1.Dos.2.d)] Base de la deducción autonómica: las cantidades donadas
minoradas en las que sean base de la deducción estatal por donativos, sin resultado negativo. -/
def baseMinorada (donacion : Centimos) (e : DeduccionEstatalPorDonativos := {}) : Centimos :=
  restarSinNegativo donacion e.cantidadQueSeResta

/-- La base minorada nunca supera las cantidades donadas. -/
theorem baseMinorada_le (donacion : Centimos) (e : DeduccionEstatalPorDonativos) :
    baseMinorada donacion e ≤ donacion := by
  unfold baseMinorada restarSinNegativo
  exact Nat.sub_le donacion e.cantidadQueSeResta

/-- Si el contribuyente no aplica la deducción estatal, la base autonómica es la donación íntegra. -/
theorem baseMinorada_sinAplicarLaEstatal (donacion : Centimos) (e : DeduccionEstatalPorDonativos)
    (h : e.aplicaLaDeduccionEstatal = false) : baseMinorada donacion e = donacion := by
  simp [baseMinorada, restarSinNegativo, DeduccionEstatalPorDonativos.cantidadQueSeResta, h]

/-- Si la base de la deducción estatal agota la donación, la base autonómica queda en cero: la minoración
no produce bases negativas. -/
theorem baseMinorada_agotada (donacion : Centimos) (e : DeduccionEstatalPorDonativos)
    (h : e.aplicaLaDeduccionEstatal = true) (hb : donacion ≤ e.baseDeLaDeduccionEstatal) :
    baseMinorada donacion e = 0 := by
  simp [baseMinorada, restarSinNegativo, DeduccionEstatalPorDonativos.cantidadQueSeResta, h,
    Nat.sub_eq_zero_of_le hb]

/-- Aplicando la deducción estatal con una base positiva, la base autonómica es estrictamente menor que la
donación. -/
theorem baseMinorada_menorQueLaDonacion (donacion : Centimos) (e : DeduccionEstatalPorDonativos)
    (h : e.aplicaLaDeduccionEstatal = true) (hd : 0 < donacion)
    (hb : 0 < e.baseDeLaDeduccionEstatal) : baseMinorada donacion e < donacion := by
  simp [baseMinorada, restarSinNegativo, DeduccionEstatalPorDonativos.cantidadQueSeResta, h]
  exact Nat.sub_lt hd hb

example : baseMinorada (euros 1000) {} = euros 1000 := by decide
example : baseMinorada (euros 1000)
    { aplicaLaDeduccionEstatal := true, baseDeLaDeduccionEstatal := euros 400 } = euros 600 :=
  by decide
example : baseMinorada (euros 1000) { baseDeLaDeduccionEstatal := euros 400 } = euros 1000 :=
  by decide
example : baseMinorada (euros 1000)
    { aplicaLaDeduccionEstatal := true, baseDeLaDeduccionEstatal := euros 1500 } = 0 :=
  by decide

/-! ## Apartado 1: donaciones dinerarias al mecenazgo cultural -/

/-- [Murcia 1.Dos.1.c)] Destinos que el apartado 1.c) admite para las cantidades donadas: la protección
del patrimonio cultural de la Región y la promoción de actividades culturales, artísticas, sociales,
científico-tecnológicas y medioambientales. -/
inductive DestinoDeLaDonacion where
  /-- Protección del patrimonio cultural de la Región de Murcia. -/
  | proteccionDelPatrimonioCultural
  /-- Promoción de actividades culturales. -/
  | actividadCultural
  /-- Promoción de actividades artísticas. -/
  | actividadArtistica
  /-- Promoción de actividades sociales. -/
  | actividadSocial
  /-- Promoción de actividades científico-tecnológicas. -/
  | actividadCientificoTecnologica
  /-- Promoción de actividades medioambientales. -/
  | actividadMedioambiental
  /-- Cualquier otro destino, que el precepto no admite. -/
  | otroDestino
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.1.c)] ¿Es el destino uno de los que el apartado 1.c) exige «en todo caso»? -/
def DestinoDeLaDonacion.admiteElApartadoUno : DestinoDeLaDonacion → Bool
  | .proteccionDelPatrimonioCultural => true
  | .actividadCultural => true
  | .actividadArtistica => true
  | .actividadSocial => true
  | .actividadCientificoTecnologica => true
  | .actividadMedioambiental => true
  | .otroDestino => false

/-- [Murcia 1.Dos.1.c)] Predicado del destino admitido, con la misma lectura que
`DestinoDeLaDonacion.admiteElApartadoUno`. -/
def DestinoDeLaDonacion.AdmiteElApartadoUno (d : DestinoDeLaDonacion) : Prop :=
  d.admiteElApartadoUno = true

/-- La admisión del destino es decidible: es una igualdad de booleanos. -/
instance DestinoDeLaDonacion.instDecidableAdmiteElApartadoUno (d : DestinoDeLaDonacion) :
    Decidable d.AdmiteElApartadoUno :=
  inferInstanceAs (Decidable (d.admiteElApartadoUno = true))

/-- Un destino que no es ninguno de los que enumera el apartado 1.c) no da derecho a la deducción. -/
theorem DestinoDeLaDonacion.otroDestino_noAdmite :
    (DestinoDeLaDonacion.otroDestino).admiteElApartadoUno = false := rfl

example : (DestinoDeLaDonacion.actividadSocial).admiteElApartadoUno = true := by decide
example : (DestinoDeLaDonacion.otroDestino).admiteElApartadoUno = false := by decide
example : DestinoDeLaDonacion.AdmiteElApartadoUno .actividadMedioambiental := by decide

/-- [Murcia 1.Dos] [Murcia 1.Dos.1] Donación dineraria pura y simple al mecenazgo cultural de la
Región. -/
structure DonacionAlMecenazgo where
  /-- Cantidades donadas en el período impositivo, en céntimos. -/
  importe : Centimos := 0
  /-- [Murcia 1.Dos.1] ¿Es la donación dineraria, pura y simple? -/
  dinerariaPuraYSimple : Bool := true
  /-- [Murcia 1.Dos.1.b)] ¿Es el donatario titular de uno de los proyectos que reciben aportaciones del
  mecenas conforme al art. 3 de la Ley de mecenazgo? -/
  titularDeUnProyectoDelArticuloTres : Bool := true
  /-- [Murcia 1.Dos.1.c)] Destino de las cantidades donadas. Por defecto, la protección del patrimonio
  cultural de la Región. -/
  destino : DestinoDeLaDonacion := .proteccionDelPatrimonioCultural
  /-- [Murcia 1.Dos.1.d)] Deducción estatal por donativos aplicada a las mismas cantidades. -/
  deduccionEstatal : DeduccionEstatalPorDonativos := {}
  /-- [LeyMecenazgo 3.5] El titular del proyecto es cónyuge, pareja estable, ascendiente, descendiente o
  colateral hasta el tercer grado del donante. Solo excluye con la lectura alternativa de `Criterios`. -/
  elTitularEsParienteDelDonante : Bool := false
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.1] ¿Cumple la donación las condiciones del apartado 1: dineraria y pura y simple, a favor
de un titular de proyecto del art. 3, con destino protegido y sin la exclusión por parentesco cuando el
criterio la activa? -/
def DonacionAlMecenazgo.cumpleElApartadoUno (c : Criterios := {})
    (d : DonacionAlMecenazgo) : Bool :=
  d.dinerariaPuraYSimple && d.titularDeUnProyectoDelArticuloTres && d.destino.admiteElApartadoUno
    && !(c.laExclusionPorParentescoAlcanzaLaDeduccion && d.elTitularEsParienteDelDonante)

/-- [Murcia 1.Dos.1] Predicado de las condiciones del apartado 1, con la misma lectura que
`DonacionAlMecenazgo.cumpleElApartadoUno`. -/
def DonacionAlMecenazgo.CumpleElApartadoUno (c : Criterios := {})
    (d : DonacionAlMecenazgo) : Prop :=
  d.cumpleElApartadoUno c = true

/-- La comprobación de las condiciones del apartado 1 es decidible: es una conjunción de booleanos. -/
instance DonacionAlMecenazgo.instDecidableCumpleElApartadoUno (c : Criterios)
    (d : DonacionAlMecenazgo) : Decidable (d.CumpleElApartadoUno c) :=
  inferInstanceAs (Decidable (d.cumpleElApartadoUno c = true))

/-- [Murcia 1.Dos.1.d)] Base de la deducción por mecenazgo: la donación minorada en la base de la
deducción estatal. -/
def DonacionAlMecenazgo.base (d : DonacionAlMecenazgo) : Centimos :=
  baseMinorada d.importe d.deduccionEstatal

/-- La base de la deducción por mecenazgo no supera lo donado. -/
theorem DonacionAlMecenazgo.base_le_importe (d : DonacionAlMecenazgo) : d.base ≤ d.importe :=
  baseMinorada_le d.importe d.deduccionEstatal

/-- [LeyMecenazgo 3.5] Sin parentesco con el titular del proyecto, la donación cumple el apartado 1 sea cual
sea el criterio: la exclusión del apartado 5 de la Ley de mecenazgo solo puede apartar a quien dona a un
proyecto de su cónyuge, pareja estable, ascendientes, descendientes o colaterales hasta el tercer grado. -/
theorem DonacionAlMecenazgo.cumpleElApartadoUno_sinParentesco (c : Criterios)
    (d : DonacionAlMecenazgo) (hd : d.dinerariaPuraYSimple = true)
    (ht : d.titularDeUnProyectoDelArticuloTres = true)
    (hz : d.destino.admiteElApartadoUno = true) (hp : d.elTitularEsParienteDelDonante = false) :
    d.cumpleElApartadoUno c = true := by
  cases hc : c.laExclusionPorParentescoAlcanzaLaDeduccion <;>
    simp [DonacionAlMecenazgo.cumpleElApartadoUno, hd, ht, hz, hp, hc]

/-- [Murcia 1.Dos.1] Importe de la deducción por donaciones dinerarias al mecenazgo cultural: el 50 % de la
base de deducción, si concurren las condiciones del apartado 1 y el contribuyente no aplica el crédito
fiscal de [LeyMecenazgo 12] ([Murcia 1.Dos.4]). -/
def importeDeLaDeduccionPorMecenazgo (c : Criterios := {}) (creditoFiscal : Bool := false)
    (d : DonacionAlMecenazgo) : Centimos :=
  if d.cumpleElApartadoUno c && !creditoFiscal then
    aplicarPB d.base porcentajeMecenazgoPB
  else 0

/-- [Murcia 1.Dos.1] Sin titular de un proyecto del art. 3 de la Ley de mecenazgo no hay deducción por esta
vía, por mucho que se done y sea cual sea el destino. -/
theorem importeDeLaDeduccionPorMecenazgo_sinTitularDelArticuloTres (c : Criterios)
    (creditoFiscal : Bool) (d : DonacionAlMecenazgo)
    (h : d.titularDeUnProyectoDelArticuloTres = false) :
    importeDeLaDeduccionPorMecenazgo c creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoUno c = false := by
    simp [DonacionAlMecenazgo.cumpleElApartadoUno, h]
  simp [importeDeLaDeduccionPorMecenazgo, hc]

/-- [Murcia 1.Dos.1.c)] Una donación cuyo destino no es la protección del patrimonio cultural ni la
promoción de actividades culturales, artísticas, sociales, científico-tecnológicas o medioambientales no da
derecho a la deducción. -/
theorem importeDeLaDeduccionPorMecenazgo_sinDestinoAdmitido (c : Criterios) (creditoFiscal : Bool)
    (d : DonacionAlMecenazgo) (h : d.destino = .otroDestino) :
    importeDeLaDeduccionPorMecenazgo c creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoUno c = false := by
    simp [DonacionAlMecenazgo.cumpleElApartadoUno, DestinoDeLaDonacion.admiteElApartadoUno, h]
  simp [importeDeLaDeduccionPorMecenazgo, hc]

/-- [Murcia 1.Dos.1] Una aportación que no es dineraria, pura y simple no entra en la deducción, aunque el
donatario sea titular de un proyecto del art. 3. -/
theorem importeDeLaDeduccionPorMecenazgo_sinDonacionDineraria (c : Criterios)
    (creditoFiscal : Bool) (d : DonacionAlMecenazgo) (h : d.dinerariaPuraYSimple = false) :
    importeDeLaDeduccionPorMecenazgo c creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoUno c = false := by
    simp [DonacionAlMecenazgo.cumpleElApartadoUno, h]
  simp [importeDeLaDeduccionPorMecenazgo, hc]

/-- [Murcia 1.Dos.1.d)] Sin aplicar la deducción estatal, la deducción autonómica es el 50 % de la donación
entera: la base solo se minora cuando el contribuyente aplica la estatal. -/
theorem importeDeLaDeduccionPorMecenazgo_sinLaEstatal (c : Criterios) (d : DonacionAlMecenazgo)
    (hreq : d.cumpleElApartadoUno c = true)
    (h : d.deduccionEstatal.aplicaLaDeduccionEstatal = false) :
    importeDeLaDeduccionPorMecenazgo c false d = aplicarPB d.importe porcentajeMecenazgoPB := by
  have hb : d.base = d.importe :=
    baseMinorada_sinAplicarLaEstatal d.importe d.deduccionEstatal h
  simp [importeDeLaDeduccionPorMecenazgo, hreq, hb]

/-- [Murcia 1.Dos.1.d)] Aplicando la deducción estatal, la autonómica sale de la donación minorada en la
base de aquella. -/
theorem importeDeLaDeduccionPorMecenazgo_conLaEstatal (c : Criterios) (d : DonacionAlMecenazgo)
    (hreq : d.cumpleElApartadoUno c = true)
    (h : d.deduccionEstatal.aplicaLaDeduccionEstatal = true) :
    importeDeLaDeduccionPorMecenazgo c false d =
      aplicarPB (d.importe - d.deduccionEstatal.baseDeLaDeduccionEstatal) porcentajeMecenazgoPB := by
  have hb : d.base = d.importe - d.deduccionEstatal.baseDeLaDeduccionEstatal := by
    simp [DonacionAlMecenazgo.base, baseMinorada, restarSinNegativo,
      DeduccionEstatalPorDonativos.cantidadQueSeResta, h]
  simp [importeDeLaDeduccionPorMecenazgo, hreq, hb]

/-- [Murcia 1.Dos.1] La deducción no supera el 50 % de la donación: la minoración de la base y el porcentaje
solo pueden rebajarla. -/
theorem importeDeLaDeduccionPorMecenazgo_le_laMitad (c : Criterios) (creditoFiscal : Bool)
    (d : DonacionAlMecenazgo) :
    importeDeLaDeduccionPorMecenazgo c creditoFiscal d ≤
      aplicarPB d.importe porcentajeMecenazgoPB := by
  unfold importeDeLaDeduccionPorMecenazgo
  split
  · exact aplicarPB_monoBase porcentajeMecenazgoPB (DonacionAlMecenazgo.base_le_importe d)
  · exact Nat.zero_le _

/-- [Murcia 1.Dos.4] Quien aplica el crédito fiscal de la Ley de mecenazgo no deduce por donaciones al
mecenazgo cultural. -/
theorem importeDeLaDeduccionPorMecenazgo_conElCreditoFiscal (c : Criterios)
    (d : DonacionAlMecenazgo) : importeDeLaDeduccionPorMecenazgo c true d = 0 := by
  simp [importeDeLaDeduccionPorMecenazgo]

/-- [LeyMecenazgo 3.5] Con la lectura alternativa del criterio, donar al proyecto de un pariente de los que
enumera el apartado 5 no da derecho a la deducción. -/
theorem importeDeLaDeduccionPorMecenazgo_conLaExclusionPorParentesco (d : DonacionAlMecenazgo)
    (h : d.elTitularEsParienteDelDonante = true) :
    importeDeLaDeduccionPorMecenazgo { laExclusionPorParentescoAlcanzaLaDeduccion := true } false d =
      0 := by
  have hc : d.cumpleElApartadoUno { laExclusionPorParentescoAlcanzaLaDeduccion := true } = false := by
    simp [DonacionAlMecenazgo.cumpleElApartadoUno, h]
  simp [importeDeLaDeduccionPorMecenazgo, hc]

example : importeDeLaDeduccionPorMecenazgo {} false { importe := euros 1000 } = euros 500 :=
  by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, deduccionEstatal := { aplicaLaDeduccionEstatal := true, baseDeLaDeduccionEstatal := euros 400 } } =
    euros 300 := by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, deduccionEstatal := { baseDeLaDeduccionEstatal := euros 400 } } =
    euros 500 := by decide
example : importeDeLaDeduccionPorMecenazgo {} true { importe := euros 1000 } = 0 := by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, destino := .otroDestino } = 0 := by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, titularDeUnProyectoDelArticuloTres := false } = 0 := by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, dinerariaPuraYSimple := false } = 0 := by decide
example : importeDeLaDeduccionPorMecenazgo {} false
    { importe := euros 1000, elTitularEsParienteDelDonante := true } = euros 500 := by decide
example : importeDeLaDeduccionPorMecenazgo
    { laExclusionPorParentescoAlcanzaLaDeduccion := true } false
    { importe := euros 1000, elTitularEsParienteDelDonante := true } = 0 := by decide
example : DonacionAlMecenazgo.CumpleElApartadoUno {} { importe := euros 1000 } := by decide

/-! ## Apartado 2: donaciones a la investigación biosanitaria -/

/-- [Murcia 1.Dos.2.c)] Entidades a las que el apartado 2 exige que se hagan las donaciones: las del número
1.º —la Comunidad Autónoma, las entidades dependientes del sector público autonómico que ejerzan la
actividad y, a estos efectos, las universidades públicas— y las del número 2.º —entidades sin fines
lucrativos de los arts. 2 y 3 de la Ley 49/2002. -/
inductive EntidadDeInvestigacionBiosanitaria where
  /-- [Murcia 1.Dos.2.c).1.º] La Comunidad Autónoma de la Región de Murcia, las entidades dependientes del
  sector público autonómico y las universidades públicas de la Región. -/
  | comunidadYSectorPublico
  /-- [Murcia 1.Dos.2.c).2.º] Las entidades sin fines lucrativos a que se refieren los arts. 2 y 3 de la
  Ley 49/2002. -/
  | entidadSinFinesLucrativos
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.2.c)] ¿Está la entidad entre las beneficiarias? La del número 1.º lo está por su
naturaleza; la entidad sin fines lucrativos solo si entre sus fines principales está alguno de los de la
letra b) y está inscrita en los registros correspondientes de la Comunidad. -/
def EntidadDeInvestigacionBiosanitaria.admiteLaLetraC (e : EntidadDeInvestigacionBiosanitaria)
    (finesPrincipalesDeInvestigacionBiosanitaria inscritaEnLosRegistrosDeLaRegion : Bool) : Bool :=
  match e with
  | .comunidadYSectorPublico => true
  | .entidadSinFinesLucrativos =>
      finesPrincipalesDeInvestigacionBiosanitaria && inscritaEnLosRegistrosDeLaRegion

/-- [Murcia 1.Dos.2.c)] Predicado de la entidad beneficiaria, con la misma lectura que
`EntidadDeInvestigacionBiosanitaria.admiteLaLetraC`. -/
def EntidadDeInvestigacionBiosanitaria.AdmiteLaLetraC (e : EntidadDeInvestigacionBiosanitaria)
    (finesPrincipalesDeInvestigacionBiosanitaria inscritaEnLosRegistrosDeLaRegion : Bool) : Prop :=
  e.admiteLaLetraC finesPrincipalesDeInvestigacionBiosanitaria inscritaEnLosRegistrosDeLaRegion =
    true

/-- La comprobación de la entidad del apartado 2 es decidible: es una igualdad de booleanos. -/
instance EntidadDeInvestigacionBiosanitaria.instDecidableAdmiteLaLetraC
    (e : EntidadDeInvestigacionBiosanitaria)
    (finesPrincipalesDeInvestigacionBiosanitaria inscritaEnLosRegistrosDeLaRegion : Bool) :
    Decidable (e.AdmiteLaLetraC finesPrincipalesDeInvestigacionBiosanitaria
      inscritaEnLosRegistrosDeLaRegion) :=
  inferInstanceAs (Decidable (e.admiteLaLetraC finesPrincipalesDeInvestigacionBiosanitaria
    inscritaEnLosRegistrosDeLaRegion = true))

/-- La Comunidad Autónoma y las universidades públicas son beneficiarias sin más requisitos: el número 1.º
de [Murcia 1.Dos.2.c)] no les pide fines ni inscripción. -/
theorem EntidadDeInvestigacionBiosanitaria.comunidad_admiteLaLetraC (fines inscrita : Bool) :
    (EntidadDeInvestigacionBiosanitaria.comunidadYSectorPublico).admiteLaLetraC fines inscrita =
      true := rfl

/-- Una entidad sin fines lucrativos cuyos fines principales no son la investigación biosanitaria no es
beneficiaria del apartado 2 aunque esté inscrita. -/
theorem EntidadDeInvestigacionBiosanitaria.sinFines_noAdmite (inscrita : Bool) :
    (EntidadDeInvestigacionBiosanitaria.entidadSinFinesLucrativos).admiteLaLetraC false inscrita =
      false := rfl

example : (EntidadDeInvestigacionBiosanitaria.comunidadYSectorPublico).admiteLaLetraC false false =
  true := by decide
example : (EntidadDeInvestigacionBiosanitaria.entidadSinFinesLucrativos).admiteLaLetraC true true =
  true := by decide
example : EntidadDeInvestigacionBiosanitaria.AdmiteLaLetraC
  .entidadSinFinesLucrativos true true := by decide

/-- [Murcia 1.Dos] [Murcia 1.Dos.2] Donación dineraria pura y simple destinada a la investigación
biosanitaria a que se refiere la Ley 4/1994, de 26 de julio, de Salud de la Región de Murcia. -/
structure DonacionALaInvestigacionBiosanitaria where
  /-- Cantidades donadas en el período impositivo, en céntimos. -/
  importe : Centimos := 0
  /-- [Murcia 1.Dos.2] ¿Es la donación dineraria, pura y simple? -/
  dinerariaPuraYSimple : Bool := true
  /-- [Murcia 1.Dos.2.b)] ¿Tienen las cantidades donadas como destino la investigación biosanitaria de la
  Ley 4/1994? -/
  destinoInvestigacionBiosanitaria : Bool := true
  /-- [Murcia 1.Dos.2.c)] Entidad donataria. Por defecto, la Comunidad Autónoma y su sector público. -/
  entidad : EntidadDeInvestigacionBiosanitaria := .comunidadYSectorPublico
  /-- [Murcia 1.Dos.2.c).2.º] ¿Está entre los fines principales de la entidad alguno de los de la letra
  b)? -/
  finesPrincipalesDeInvestigacionBiosanitaria : Bool := false
  /-- [Murcia 1.Dos.2.c).2.º] ¿Está la entidad inscrita en los registros correspondientes de la Comunidad
  Autónoma de la Región de Murcia? -/
  inscritaEnLosRegistrosDeLaRegion : Bool := false
  /-- [Murcia 1.Dos.2.d)] Deducción estatal por donativos aplicada a las mismas cantidades. -/
  deduccionEstatal : DeduccionEstatalPorDonativos := {}
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.2] ¿Cumple la donación las condiciones del apartado 2: dineraria y pura y simple, con
destino a la investigación biosanitaria y a favor de una de las entidades de la letra c)? -/
def DonacionALaInvestigacionBiosanitaria.cumpleElApartadoDos
    (d : DonacionALaInvestigacionBiosanitaria) : Bool :=
  d.dinerariaPuraYSimple && d.destinoInvestigacionBiosanitaria
    && d.entidad.admiteLaLetraC d.finesPrincipalesDeInvestigacionBiosanitaria
        d.inscritaEnLosRegistrosDeLaRegion

/-- [Murcia 1.Dos.2] Predicado de las condiciones del apartado 2, con la misma lectura que
`DonacionALaInvestigacionBiosanitaria.cumpleElApartadoDos`. -/
def DonacionALaInvestigacionBiosanitaria.CumpleElApartadoDos
    (d : DonacionALaInvestigacionBiosanitaria) : Prop :=
  d.cumpleElApartadoDos = true

/-- La comprobación de las condiciones del apartado 2 es decidible: es una conjunción de booleanos. -/
instance DonacionALaInvestigacionBiosanitaria.instDecidableCumpleElApartadoDos
    (d : DonacionALaInvestigacionBiosanitaria) : Decidable d.CumpleElApartadoDos :=
  inferInstanceAs (Decidable (d.cumpleElApartadoDos = true))

/-- [Murcia 1.Dos.2.d)] Base de la deducción por investigación biosanitaria: la donación minorada en la base
de la deducción estatal. -/
def DonacionALaInvestigacionBiosanitaria.base (d : DonacionALaInvestigacionBiosanitaria) : Centimos :=
  baseMinorada d.importe d.deduccionEstatal

/-- La base de la deducción por investigación biosanitaria no supera lo donado. -/
theorem DonacionALaInvestigacionBiosanitaria.base_le_importe
    (d : DonacionALaInvestigacionBiosanitaria) : d.base ≤ d.importe :=
  baseMinorada_le d.importe d.deduccionEstatal

/-- [Murcia 1.Dos.2] Importe de la deducción por donaciones a la investigación biosanitaria: el 50 % de la
base de deducción, si concurren las condiciones del apartado 2 y el contribuyente no aplica el crédito
fiscal de [LeyMecenazgo 12] ([Murcia 1.Dos.4]). -/
def importeDeLaDeduccionPorInvestigacionBiosanitaria (creditoFiscal : Bool := false)
    (d : DonacionALaInvestigacionBiosanitaria) : Centimos :=
  if d.cumpleElApartadoDos && !creditoFiscal then
    aplicarPB d.base porcentajeInvestigacionBiosanitariaPB
  else 0

/-- [Murcia 1.Dos.2.b)] Una donación cuyo destino no es la investigación biosanitaria no da derecho a la
deducción, aunque se haga a una universidad pública. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_sinDestino (creditoFiscal : Bool)
    (d : DonacionALaInvestigacionBiosanitaria) (h : d.destinoInvestigacionBiosanitaria = false) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoDos = false := by
    simp [DonacionALaInvestigacionBiosanitaria.cumpleElApartadoDos, h]
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria, hc]

/-- [Murcia 1.Dos.2.c).2.º] Una entidad sin fines lucrativos cuyos fines principales no son la investigación
biosanitaria no da derecho a la deducción, aunque esté inscrita en los registros. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_sinFinesPrincipales
    (creditoFiscal : Bool) (d : DonacionALaInvestigacionBiosanitaria)
    (he : d.entidad = .entidadSinFinesLucrativos)
    (hf : d.finesPrincipalesDeInvestigacionBiosanitaria = false) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoDos = false := by
    simp [DonacionALaInvestigacionBiosanitaria.cumpleElApartadoDos,
      EntidadDeInvestigacionBiosanitaria.admiteLaLetraC, he, hf]
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria, hc]

/-- [Murcia 1.Dos.2.c).2.º] Y tampoco si, teniendo esos fines, no está inscrita en los registros de la
Comunidad. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_sinInscripcion (creditoFiscal : Bool)
    (d : DonacionALaInvestigacionBiosanitaria) (he : d.entidad = .entidadSinFinesLucrativos)
    (hi : d.inscritaEnLosRegistrosDeLaRegion = false) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoDos = false := by
    simp [DonacionALaInvestigacionBiosanitaria.cumpleElApartadoDos,
      EntidadDeInvestigacionBiosanitaria.admiteLaLetraC, he, hi]
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria, hc]

/-- [Murcia 1.Dos.2.d)] Sin aplicar la deducción estatal, la deducción autonómica es el 50 % de la donación
entera. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_sinLaEstatal
    (d : DonacionALaInvestigacionBiosanitaria) (hreq : d.cumpleElApartadoDos = true)
    (h : d.deduccionEstatal.aplicaLaDeduccionEstatal = false) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria false d =
      aplicarPB d.importe porcentajeInvestigacionBiosanitariaPB := by
  have hb : d.base = d.importe :=
    baseMinorada_sinAplicarLaEstatal d.importe d.deduccionEstatal h
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria, hreq, hb]

/-- [Murcia 1.Dos.2.d)] Aplicando la deducción estatal, la autonómica sale de la donación minorada en la base
de aquella. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_conLaEstatal
    (d : DonacionALaInvestigacionBiosanitaria) (hreq : d.cumpleElApartadoDos = true)
    (h : d.deduccionEstatal.aplicaLaDeduccionEstatal = true) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria false d =
      aplicarPB (d.importe - d.deduccionEstatal.baseDeLaDeduccionEstatal)
        porcentajeInvestigacionBiosanitariaPB := by
  have hb : d.base = d.importe - d.deduccionEstatal.baseDeLaDeduccionEstatal := by
    simp [DonacionALaInvestigacionBiosanitaria.base, baseMinorada, restarSinNegativo,
      DeduccionEstatalPorDonativos.cantidadQueSeResta, h]
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria, hreq, hb]

/-- [Murcia 1.Dos.2] La deducción no supera el 50 % de la donación. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_le_laMitad (creditoFiscal : Bool)
    (d : DonacionALaInvestigacionBiosanitaria) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria creditoFiscal d ≤
      aplicarPB d.importe porcentajeInvestigacionBiosanitariaPB := by
  unfold importeDeLaDeduccionPorInvestigacionBiosanitaria
  split
  · exact aplicarPB_monoBase porcentajeInvestigacionBiosanitariaPB
      (DonacionALaInvestigacionBiosanitaria.base_le_importe d)
  · exact Nat.zero_le _

/-- [Murcia 1.Dos.4] Quien aplica el crédito fiscal de la Ley de mecenazgo no deduce por donaciones a la
investigación biosanitaria. -/
theorem importeDeLaDeduccionPorInvestigacionBiosanitaria_conElCreditoFiscal
    (d : DonacionALaInvestigacionBiosanitaria) :
    importeDeLaDeduccionPorInvestigacionBiosanitaria true d = 0 := by
  simp [importeDeLaDeduccionPorInvestigacionBiosanitaria]

example : importeDeLaDeduccionPorInvestigacionBiosanitaria false
    { importe := euros 1000 } = euros 500 := by decide
example : importeDeLaDeduccionPorInvestigacionBiosanitaria false
    { importe := euros 1000, deduccionEstatal := { aplicaLaDeduccionEstatal := true, baseDeLaDeduccionEstatal := euros 400 } } =
    euros 300 := by decide
example : importeDeLaDeduccionPorInvestigacionBiosanitaria false
    { importe := euros 2000, entidad := .entidadSinFinesLucrativos,
      finesPrincipalesDeInvestigacionBiosanitaria := true,
      inscritaEnLosRegistrosDeLaRegion := true } = euros 1000 := by decide
example : importeDeLaDeduccionPorInvestigacionBiosanitaria false
    { importe := euros 2000, entidad := .entidadSinFinesLucrativos,
      finesPrincipalesDeInvestigacionBiosanitaria := true } = 0 := by decide
example : importeDeLaDeduccionPorInvestigacionBiosanitaria false
    { importe := euros 2000, destinoInvestigacionBiosanitaria := false } = 0 := by decide
example : importeDeLaDeduccionPorInvestigacionBiosanitaria true { importe := euros 1000 } = 0 :=
  by decide
example : DonacionALaInvestigacionBiosanitaria.CumpleElApartadoDos
  { importe := euros 1000 } := by decide

/-! ## Apartado 3: donación de bienes del patrimonio cultural -/

/-- [Murcia 1.Dos.3] Entidades a las que el apartado 3 exige que se haga la donación de bienes: la Comunidad
y las Corporaciones Locales con sus entidades públicas culturales (letra a), las universidades, centros de
investigación y centros superiores de enseñanzas artísticas (letra b) y las entidades sin fines lucrativos
del art. 2 de la Ley 49/2002 con fines exclusivamente culturales (letra c). -/
inductive EntidadDelPatrimonioCultural where
  /-- [Murcia 1.Dos.3.a)] La Comunidad Autónoma, las Corporaciones Locales de la Región y las entidades
  públicas de carácter cultural dependientes de cualquiera de ellas. -/
  | comunidadYCorporacionesLocales
  /-- [Murcia 1.Dos.3.b)] Las universidades que desarrollen su actividad docente e investigadora en el
  territorio de la Región, los centros de investigación y los centros superiores de enseñanzas artísticas. -/
  | universidadesYCentros
  /-- [Murcia 1.Dos.3.c)] Las entidades sin fines lucrativos reguladas en los apartados a) y b) del art. 2 de
  la Ley 49/2002. -/
  | entidadSinFinesLucrativosDelArticuloDos
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.3.c)] ¿Está la entidad entre las beneficiarias? Las de las letras a) y b) lo están por su
naturaleza; la entidad sin fines lucrativos solo si persigue fines de naturaleza exclusivamente cultural y
está inscrita en los registros de la Comunidad. -/
def EntidadDelPatrimonioCultural.admiteLaLetra (e : EntidadDelPatrimonioCultural)
    (finesExclusivamenteCulturales inscritaEnLosRegistrosDeLaRegion : Bool) : Bool :=
  match e with
  | .comunidadYCorporacionesLocales => true
  | .universidadesYCentros => true
  | .entidadSinFinesLucrativosDelArticuloDos =>
      finesExclusivamenteCulturales && inscritaEnLosRegistrosDeLaRegion

/-- [Murcia 1.Dos.3] Predicado de la entidad beneficiaria, con la misma lectura que
`EntidadDelPatrimonioCultural.admiteLaLetra`. -/
def EntidadDelPatrimonioCultural.AdmiteLaLetra (e : EntidadDelPatrimonioCultural)
    (finesExclusivamenteCulturales inscritaEnLosRegistrosDeLaRegion : Bool) : Prop :=
  e.admiteLaLetra finesExclusivamenteCulturales inscritaEnLosRegistrosDeLaRegion = true

/-- La comprobación de la entidad del apartado 3 es decidible: es una igualdad de booleanos. -/
instance EntidadDelPatrimonioCultural.instDecidableAdmiteLaLetra (e : EntidadDelPatrimonioCultural)
    (finesExclusivamenteCulturales inscritaEnLosRegistrosDeLaRegion : Bool) :
    Decidable (e.AdmiteLaLetra finesExclusivamenteCulturales inscritaEnLosRegistrosDeLaRegion) :=
  inferInstanceAs (Decidable (e.admiteLaLetra finesExclusivamenteCulturales
    inscritaEnLosRegistrosDeLaRegion = true))

/-- Las Corporaciones Locales y sus entidades públicas culturales son beneficiarias sin más requisitos: la
letra a) de [Murcia 1.Dos.3] no les pide fines ni inscripción. -/
theorem EntidadDelPatrimonioCultural.corporacionesLocales_admiteLaLetra (fines inscrita : Bool) :
    (EntidadDelPatrimonioCultural.comunidadYCorporacionesLocales).admiteLaLetra fines inscrita =
      true := rfl

/-- Y las universidades y centros de la letra b) tampoco. -/
theorem EntidadDelPatrimonioCultural.universidades_admiteLaLetra (fines inscrita : Bool) :
    (EntidadDelPatrimonioCultural.universidadesYCentros).admiteLaLetra fines inscrita = true := rfl

/-- Una entidad sin fines lucrativos sin fines exclusivamente culturales no es beneficiaria de la letra c)
aunque esté inscrita. -/
theorem EntidadDelPatrimonioCultural.sinFinesExclusivamenteCulturales_noAdmite (inscrita : Bool) :
    (EntidadDelPatrimonioCultural.entidadSinFinesLucrativosDelArticuloDos).admiteLaLetra false
        inscrita = false := rfl

example : (EntidadDelPatrimonioCultural.universidadesYCentros).admiteLaLetra false false = true :=
  by decide
example : (EntidadDelPatrimonioCultural.entidadSinFinesLucrativosDelArticuloDos).admiteLaLetra true
  false = false := by decide
example : EntidadDelPatrimonioCultural.AdmiteLaLetra .entidadSinFinesLucrativosDelArticuloDos true
  true := by decide

/-- [Murcia 1.Dos] [Murcia 1.Dos.3] Donación pura y simple de un bien que forma parte del patrimonio
cultural de la Comunidad Autónoma de la Región de Murcia y está inscrito en su Inventario del Patrimonio
Cultural. -/
structure DonacionDeBienesDelPatrimonioCultural where
  /-- [Murcia 1.Dos.3] ¿Es la donación pura y simple? -/
  puraYSimple : Bool := true
  /-- [Murcia 1.Dos.3] Valor contable de los bienes en el momento de la transmisión; `none` = no hay valor
  contable y la base se determina por las normas del Impuesto sobre el Patrimonio. -/
  valorContable : Option Centimos := none
  /-- [Murcia 1.Dos.3] Valor determinado conforme a las normas del Impuesto sobre el Patrimonio, que rige en
  su defecto. -/
  valorSegunLasNormasDelPatrimonio : Centimos := 0
  /-- [Murcia 1.Dos.3] Valor normal en el mercado del bien en el momento de la transmisión, que es el límite
  máximo de la base. -/
  valorNormalDeMercado : Centimos := 0
  /-- [Murcia 1.Dos.3] ¿Está el bien inscrito en el Inventario del Patrimonio Cultural de la Comunidad
  Autónoma de la Región de Murcia? -/
  inscritoEnElInventarioDelPatrimonioCultural : Bool := true
  /-- [Murcia 1.Dos.3.a) a c)] Entidad donataria. Por defecto, la Comunidad y las Corporaciones Locales. -/
  entidad : EntidadDelPatrimonioCultural := .comunidadYCorporacionesLocales
  /-- [Murcia 1.Dos.3.c)] ¿Persigue la entidad fines de naturaleza exclusivamente cultural? -/
  finesExclusivamenteCulturales : Bool := false
  /-- [Murcia 1.Dos.3.c)] ¿Está la entidad inscrita en los correspondientes registros de la Comunidad? -/
  inscritaEnLosRegistrosDeLaRegion : Bool := false
  deriving Repr, DecidableEq

/-- [Murcia 1.Dos.3] Valor de los bienes donados: el valor contable que tuviesen en el momento de la
transmisión y, en su defecto, el determinado conforme a las normas del Impuesto sobre el Patrimonio. -/
def DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes
    (d : DonacionDeBienesDelPatrimonioCultural) : Centimos :=
  match d.valorContable with
  | some v => v
  | none => d.valorSegunLasNormasDelPatrimonio

/-- [Murcia 1.Dos.3] Base de la deducción: el valor de los bienes donados con el límite máximo del valor
normal en el mercado del bien en el momento de la transmisión. -/
def DonacionDeBienesDelPatrimonioCultural.base (d : DonacionDeBienesDelPatrimonioCultural) : Centimos :=
  minCentimos d.valorDeLosBienes d.valorNormalDeMercado

/-- [Murcia 1.Dos.3] ¿Cumple la donación las condiciones del apartado 3: pura y simple, bien inscrito en el
Inventario del Patrimonio Cultural y entidad de las letras a) a c)? -/
def DonacionDeBienesDelPatrimonioCultural.cumpleElApartadoTres
    (d : DonacionDeBienesDelPatrimonioCultural) : Bool :=
  d.puraYSimple && d.inscritoEnElInventarioDelPatrimonioCultural
    && d.entidad.admiteLaLetra d.finesExclusivamenteCulturales d.inscritaEnLosRegistrosDeLaRegion

/-- [Murcia 1.Dos.3] Predicado de las condiciones del apartado 3, con la misma lectura que
`DonacionDeBienesDelPatrimonioCultural.cumpleElApartadoTres`. -/
def DonacionDeBienesDelPatrimonioCultural.CumpleElApartadoTres
    (d : DonacionDeBienesDelPatrimonioCultural) : Prop :=
  d.cumpleElApartadoTres = true

/-- La comprobación de las condiciones del apartado 3 es decidible: es una conjunción de booleanos. -/
instance DonacionDeBienesDelPatrimonioCultural.instDecidableCumpleElApartadoTres
    (d : DonacionDeBienesDelPatrimonioCultural) : Decidable d.CumpleElApartadoTres :=
  inferInstanceAs (Decidable (d.cumpleElApartadoTres = true))

/-- [Murcia 1.Dos.3] Con valor contable, el valor de los bienes es el valor contable. -/
theorem DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes_conValorContable
    (d : DonacionDeBienesDelPatrimonioCultural) (v : Centimos) (h : d.valorContable = some v) :
    d.valorDeLosBienes = v := by
  simp [DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes, h]

/-- [Murcia 1.Dos.3] Sin valor contable, el valor de los bienes es el determinado conforme a las normas del
Impuesto sobre el Patrimonio. -/
theorem DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes_sinValorContable
    (d : DonacionDeBienesDelPatrimonioCultural) (h : d.valorContable = none) :
    d.valorDeLosBienes = d.valorSegunLasNormasDelPatrimonio := by
  simp [DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes, h]

/-- La base del apartado 3 nunca supera el valor de los bienes donados. -/
theorem DonacionDeBienesDelPatrimonioCultural.base_le_valorDeLosBienes
    (d : DonacionDeBienesDelPatrimonioCultural) : d.base ≤ d.valorDeLosBienes :=
  minCentimos_le_izquierda d.valorDeLosBienes d.valorNormalDeMercado

/-- La base del apartado 3 nunca supera el valor normal en el mercado, que es su límite máximo. -/
theorem DonacionDeBienesDelPatrimonioCultural.base_le_valorNormalDeMercado
    (d : DonacionDeBienesDelPatrimonioCultural) : d.base ≤ d.valorNormalDeMercado :=
  minCentimos_le_derecha d.valorDeLosBienes d.valorNormalDeMercado

/-- Sin valor normal en el mercado declarado la base es cero: el precepto lo hace límite máximo y el modelo
no lo sustituye por una estimación. -/
theorem DonacionDeBienesDelPatrimonioCultural.base_cero_sinValorDeMercado
    (d : DonacionDeBienesDelPatrimonioCultural) (h : d.valorNormalDeMercado = 0) : d.base = 0 := by
  unfold DonacionDeBienesDelPatrimonioCultural.base
  rw [h]
  exact minCentimos_der _ 0 (Nat.zero_le _)

/-- [Murcia 1.Dos.3] Importe de la deducción por donación de bienes del patrimonio cultural: el 15 % de la
base de deducción, si concurren las condiciones del apartado 3 y el contribuyente no aplica el crédito
fiscal de [LeyMecenazgo 12] ([Murcia 1.Dos.4]). La base no se minora en la deducción estatal: el apartado 3
no tiene letra d). -/
def importeDeLaDeduccionPorPatrimonioCultural (creditoFiscal : Bool := false)
    (d : DonacionDeBienesDelPatrimonioCultural) : Centimos :=
  if d.cumpleElApartadoTres && !creditoFiscal then
    aplicarPB d.base porcentajePatrimonioCulturalPB
  else 0

/-- [Murcia 1.Dos.3] La deducción no supera el 15 % del valor normal en el mercado del bien donado, que es el
techo del valor de la base. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_le_elQuinceDelValorDeMercado
    (creditoFiscal : Bool) (d : DonacionDeBienesDelPatrimonioCultural) :
    importeDeLaDeduccionPorPatrimonioCultural creditoFiscal d ≤
      aplicarPB d.valorNormalDeMercado porcentajePatrimonioCulturalPB := by
  unfold importeDeLaDeduccionPorPatrimonioCultural
  split
  · exact aplicarPB_monoBase porcentajePatrimonioCulturalPB
      (DonacionDeBienesDelPatrimonioCultural.base_le_valorNormalDeMercado d)
  · exact Nat.zero_le _

/-- [Murcia 1.Dos.3] Y tampoco el 15 % del valor contable de los bienes: el límite de mercado solo puede
rebajar la base. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_le_elQuinceDelValorContable
    (creditoFiscal : Bool) (d : DonacionDeBienesDelPatrimonioCultural) (v : Centimos)
    (h : d.valorContable = some v) :
    importeDeLaDeduccionPorPatrimonioCultural creditoFiscal d ≤
      aplicarPB v porcentajePatrimonioCulturalPB := by
  have hb : d.base ≤ v := by
    have h1 := DonacionDeBienesDelPatrimonioCultural.base_le_valorDeLosBienes d
    rwa [DonacionDeBienesDelPatrimonioCultural.valorDeLosBienes_conValorContable d v h] at h1
  unfold importeDeLaDeduccionPorPatrimonioCultural
  split
  · exact aplicarPB_monoBase porcentajePatrimonioCulturalPB hb
  · exact Nat.zero_le _

/-- [Murcia 1.Dos.3] Una donación de bienes que no es pura y simple no da derecho a la deducción. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_sinDonacionPuraYSimple (creditoFiscal : Bool)
    (d : DonacionDeBienesDelPatrimonioCultural) (h : d.puraYSimple = false) :
    importeDeLaDeduccionPorPatrimonioCultural creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoTres = false := by
    simp [DonacionDeBienesDelPatrimonioCultural.cumpleElApartadoTres, h]
  simp [importeDeLaDeduccionPorPatrimonioCultural, hc]

/-- [Murcia 1.Dos.3] Un bien que no está inscrito en el Inventario del Patrimonio Cultural no da derecho a la
deducción, por mucho que forme parte del patrimonio cultural de la Comunidad. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_sinInscripcion (creditoFiscal : Bool)
    (d : DonacionDeBienesDelPatrimonioCultural)
    (h : d.inscritoEnElInventarioDelPatrimonioCultural = false) :
    importeDeLaDeduccionPorPatrimonioCultural creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoTres = false := by
    simp [DonacionDeBienesDelPatrimonioCultural.cumpleElApartadoTres, h]
  simp [importeDeLaDeduccionPorPatrimonioCultural, hc]

/-- [Murcia 1.Dos.3.c)] Una entidad sin fines lucrativos que no persigue fines exclusivamente culturales no
da derecho a la deducción, aunque esté inscrita en los registros. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_sinFinesExclusivamenteCulturales
    (creditoFiscal : Bool) (d : DonacionDeBienesDelPatrimonioCultural)
    (he : d.entidad = .entidadSinFinesLucrativosDelArticuloDos)
    (hf : d.finesExclusivamenteCulturales = false) :
    importeDeLaDeduccionPorPatrimonioCultural creditoFiscal d = 0 := by
  have hc : d.cumpleElApartadoTres = false := by
    simp [DonacionDeBienesDelPatrimonioCultural.cumpleElApartadoTres,
      EntidadDelPatrimonioCultural.admiteLaLetra, he, hf]
  simp [importeDeLaDeduccionPorPatrimonioCultural, hc]

/-- [Murcia 1.Dos.4] Quien aplica el crédito fiscal de la Ley de mecenazgo no deduce por la donación de bienes
del patrimonio cultural. -/
theorem importeDeLaDeduccionPorPatrimonioCultural_conElCreditoFiscal
    (d : DonacionDeBienesDelPatrimonioCultural) :
    importeDeLaDeduccionPorPatrimonioCultural true d = 0 := by
  simp [importeDeLaDeduccionPorPatrimonioCultural]

/-- [Murcia 1.Dos.3] El límite del valor normal en el mercado rebaja la base: un bien con 10.000 € de valor
contable y 8.000 € de valor de mercado deduce 1.200 €, y no los 1.500 € del 15 % del valor contable. -/
theorem patrimonioCultural_elValorDeMercadoRebajaLaBase :
    importeDeLaDeduccionPorPatrimonioCultural false
        { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000 } = euros 1200
      ∧ aplicarPB (euros 10000) porcentajePatrimonioCulturalPB = euros 1500 := by
  decide

/-- [Murcia 1.Dos.3] Sin valor contable, la base sale del valor determinado conforme a las normas del Impuesto
sobre el Patrimonio, siempre con el límite del valor de mercado. -/
theorem patrimonioCultural_usaElValorDelPatrimonio :
    importeDeLaDeduccionPorPatrimonioCultural false
        { valorSegunLasNormasDelPatrimonio := euros 4000, valorNormalDeMercado := euros 8000 } =
      euros 600 := by
  decide

example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000 } = euros 1200 :=
  by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 6000), valorNormalDeMercado := euros 8000 } = euros 900 :=
  by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorSegunLasNormasDelPatrimonio := euros 4000, valorNormalDeMercado := euros 8000 } =
    euros 600 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000,
      inscritoEnElInventarioDelPatrimonioCultural := false } = 0 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000,
      puraYSimple := false } = 0 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000,
      entidad := .entidadSinFinesLucrativosDelArticuloDos,
      finesExclusivamenteCulturales := true,
      inscritaEnLosRegistrosDeLaRegion := true } = euros 1200 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural false
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000,
      entidad := .entidadSinFinesLucrativosDelArticuloDos,
      finesExclusivamenteCulturales := true } = 0 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural true
    { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000 } = 0 := by decide
example : importeDeLaDeduccionPorPatrimonioCultural false { valorContable := some (euros 10000) } =
  0 := by decide
example : DonacionDeBienesDelPatrimonioCultural.CumpleElApartadoTres
  { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000 } := by decide

/-! ## Apartado 4: incompatibilidad con el crédito fiscal de la Ley de mecenazgo -/

/-- [Murcia 1.Dos.4] Con el crédito fiscal a que se refiere [LeyMecenazgo 12] aplicado, ninguna de las tres
deducciones del apartado Dos se practica: la incompatibilidad es común a las tres. -/
theorem lasTresDeduccionesDelApartadoDos_incompatiblesConElCreditoFiscal (c : Criterios)
    (d1 : DonacionAlMecenazgo) (d2 : DonacionALaInvestigacionBiosanitaria)
    (d3 : DonacionDeBienesDelPatrimonioCultural) :
    importeDeLaDeduccionPorMecenazgo c true d1 = 0 ∧
      importeDeLaDeduccionPorInvestigacionBiosanitaria true d2 = 0 ∧
        importeDeLaDeduccionPorPatrimonioCultural true d3 = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · exact importeDeLaDeduccionPorMecenazgo_conElCreditoFiscal c d1
  · exact importeDeLaDeduccionPorInvestigacionBiosanitaria_conElCreditoFiscal d2
  · exact importeDeLaDeduccionPorPatrimonioCultural_conElCreditoFiscal d3

/-- [Murcia 1.Dos.4] Y sin el crédito fiscal las tres se practican: la incompatibilidad no alcanza al
contribuyente que no lo aplica. -/
theorem lasTresDeduccionesDelApartadoDos_sinElCreditoFiscal (c : Criterios) :
    importeDeLaDeduccionPorMecenazgo c false { importe := euros 1000 } = euros 500
      ∧ importeDeLaDeduccionPorInvestigacionBiosanitaria false { importe := euros 1000 } = euros 500
      ∧ importeDeLaDeduccionPorPatrimonioCultural false
          { valorContable := some (euros 10000), valorNormalDeMercado := euros 10000 } =
          euros 1500 := by
  have hcm : ({ importe := euros 1000 } : DonacionAlMecenazgo).cumpleElApartadoUno c = true :=
    DonacionAlMecenazgo.cumpleElApartadoUno_sinParentesco c _ rfl rfl rfl rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [importeDeLaDeduccionPorMecenazgo_sinLaEstatal c { importe := euros 1000 } hcm rfl]
    decide
  · decide
  · decide

example : importeDeLaDeduccionPorMecenazgo {} true { importe := euros 1000 } = 0
    ∧ importeDeLaDeduccionPorInvestigacionBiosanitaria true { importe := euros 1000 } = 0
    ∧ importeDeLaDeduccionPorPatrimonioCultural true
        { valorContable := some (euros 10000), valorNormalDeMercado := euros 8000 } = 0 := by
  decide

/-! ## Propuestas para el núcleo

`minCentimos_le_derecha`, `minCentimos_le_izquierda`, `minCentimos_der` y `aplicarPB_monoBase` no son
vocabulario murciano: las tres primeras acotan `LeyEspanola.IRPF.minCentimos` y la cuarta acota `aplicarPB`,
que viven en `LeyEspanola/IRPF/Tipos.lean`. Su sitio es ese módulo —o `LeyEspanola/Nucleo/` si se comparten
con otras capas tributarias— y no este, donde se han definido porque `Tipos.lean` no las trae y esta tarea no
puede tocar `LeyEspanola/IRPF/`. `LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA` y
`LeyEspanola.Territorial.DeduccionesIRPFMurciaVivienda` tienen las tres primeras con el mismo enunciado; si se
consolida el vocabulario común, este módulo debería importarlas en lugar de repetirlas.

`baseMinorada` —la donación minorada en las cantidades que ya son base de la deducción estatal por donativos—
sí es un candidato al vocabulario compartido de las deducciones autonómicas: el mismo esquema de minoración
aparece en las deducciones por donaciones de otras comunidades, y `DeduccionesAutonomicasVocabulario` no lo
recoge porque su `DeduccionPorcentual` tiene la base fija. Se ha definido aquí, junto a
`DeduccionEstatalPorDonativos`, porque en este módulo describe un precepto murciano ([Murcia 1.Dos.1.d)] y
[Murcia 1.Dos.2.d)]).
-/

end LeyEspanola.Territorial.DeduccionesIRPFMurciaDonaciones
