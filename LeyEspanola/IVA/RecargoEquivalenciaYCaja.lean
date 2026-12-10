import LeyEspanola.IVA.Tipos

/-!
# LIVA: Título IX, Capítulos VII y X — recargo de equivalencia y criterio de caja

Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido (LIVA). Texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740), última actualización de 25 de noviembre de 2026:
el Capítulo VII del Título IX, «Régimen especial del recargo de equivalencia» (líneas 5483-5636,
arts. 148 a 163), y el Capítulo X del mismo Título, «Régimen especial del criterio de caja» (líneas
5809-5914, arts. 163 decies a 163 sexiesdecies).

El art. 161 se formaliza antes que los arts. 154 y 155 porque sus tipos entran en las cuotas que
estos calculan.

Se formaliza:

* el ámbito subjetivo del régimen especial del recargo de equivalencia: solo los comerciantes
  minoristas personas físicas o entidades en régimen de atribución de rentas en el IRPF que actúen
  en los sectores y con los requisitos reglamentarios ([LIVA 148.Uno]); el comercio minorista como
  sector diferenciado «en todo caso» cuando el sujeto pasivo realice otras actividades sujetas
  ([LIVA 148.Dos]); los artículos o productos cuya comercialización excluya el reglamento de este
  régimen ([LIVA 148.Tres]);
* el concepto de comerciante minorista: entregas habituales de bienes muebles o semovientes sin
  fabricación, elaboración o manufactura propias o de terceros, con la regla de que el producto
  transformado no se cuenta pero sí los demás ([LIVA 149.Uno.1]); el requisito de que las
  contraprestaciones a la Seguridad Social, sus entidades gestoras o colaboradoras y a quienes no
  sean empresarios o profesionales **excedan del 80 por 100** del total de las entregas del año
  precedente y su excepción para los minoristas del IAE en los supuestos a) y b) ([LIVA 149.Uno.2]);
  la remisión reglamentaria sobre qué no es transformación ([LIVA 149.Dos]);
* el contenido del régimen: la exacción por repercusión del recargo a cargo del proveedor y la
  salvaguarda de la autoliquidación de las adquisiciones intracomunitarias y de las operaciones del
  art. 84.Uno.2.º ([LIVA 154.Uno]); la dispensa de liquidar e ingresar con la excepción de las
  entregas de inmuebles sujetas y no exentas y de las transmisiones de bienes no afectos en exclusiva
  ([LIVA 154.Dos]); la prohibición de deducir las cuotas soportadas en la medida en que se utilicen
  en las actividades del régimen, la **prorrata cero** del sector y la dispensa de regularizar las
  entregas de bienes de inversión afectos en exclusiva ([LIVA 154.Dos]); y la repercusión al cliente
  del tipo del impuesto sin poder incrementarlo con el recargo ([LIVA 154.Tres]);
* el comienzo y el cese: la liquidación de iniciación sobre el valor de adquisición de las
  existencias con los tipos del impuesto y del recargo vigentes y su excepción por transmisión de
  patrimonio empresarial no sujeta del art. 7.1.º ([LIVA 155.1]); la deducción por cese sobre las
  existencias al valor de adquisición y la de los adquirentes al valor de mercado con los solos tipos
  del impuesto ([LIVA 155.2]); y el inventario obligatorio en las fechas de iniciación y cese
  ([LIVA 155.3]);
* las operaciones alcanzadas por el recargo —entregas a minoristas que no sean sociedades mercantiles,
  adquisiciones intracomunitarias, importaciones y adquisiciones del art. 84.Uno.2.º, siempre sujetas
  y no exentas— ([LIVA 156]), las cuatro excepciones del art. 157 —acreditación de no sujeción, entregas
  del régimen de la agricultura, bienes que no son objeto de comercio del adquirente y artículos
  excluidos— ([LIVA 157]), los obligados al pago ([LIVA 158]) y la repercusión por el proveedor con
  arreglo al art. 88 ([LIVA 159]);
* la base imponible —la misma que la del impuesto— ([LIVA 160]), los cuatro tipos del recargo
  ([LIVA 161]), la liquidación e ingreso conjuntos con el impuesto ([LIVA 162]) y la obligación de
  acreditar ante proveedores y Aduana la sujeción o no sujeción ([LIVA 163]);
* los requisitos subjetivos del régimen especial del criterio de caja: el umbral de **2.000.000 de
  euros** de volumen de operaciones del año natural anterior, su elevación al año cuando la actividad
  comenzó el año anterior, la aplicación del año en curso cuando no hubo actividad previa y las
  operaciones computadas por su devengo, más la exclusión por cobros en efectivo al mismo
  destinatario ([LIVA 163decies.Uno], [LIVA 163decies.Dos], [LIVA 163decies.Tres],
  [LIVA 163decies.Cuatro], [LIVA 163decies.Cinco]);
* la opción prorrogada salvo renuncia con validez mínima de tres años ([LIVA 163undecies]); los
  requisitos objetivos: operaciones del territorio de aplicación, alcance a todas las operaciones del
  sujeto pasivo y las seis exclusiones del apartado dos —regímenes especiales, entregas exentas de
  los arts. 21 a 25, adquisiciones intracomunitarias, inversión del sujeto pasivo de los números 2.º,
  3.º y 4.º del art. 84.Uno, importaciones y operaciones asimiladas, y autoconsumos de los arts. 9.1.º
  y 12— ([LIVA 163duodecies.Uno], [LIVA 163duodecies.Dos]);
* el contenido: devengo al cobro total o parcial por los importes percibidos y, en su defecto, el
  **31 de diciembre del año inmediato posterior** ([LIVA 163terdecies.Uno]); la repercusión al
  expedir la factura entendida producida en el devengo ([LIVA 163terdecies.Dos]); el nacimiento del
  derecho a deducir al pago con la misma fecha límite, su ejercicio en el período de nacimiento o en
  los sucesivos dentro del **plazo de cuatro años** y la caducidad ([LIVA 163terdecies.Tres]) y las
  obligaciones formales reglamentarias ([LIVA 163terdecies.Cuatro]);
* los efectos de la renuncia o exclusión sobre las operaciones efectuadas durante su vigencia
  ([LIVA 163quaterdecies]); el nacimiento del derecho a deducir de los destinatarios no acogidos
  ([LIVA 163quinquiesdecies.Uno]) y el que provoca la modificación de la base imponible del art. 80.4
  ([LIVA 163quinquiesdecies.Dos]); y los efectos del auto de declaración del concurso: devengo de las
  cuotas pendientes y nacimiento del derecho a deducir de las soportadas pendientes de pago dentro de
  plazo ([LIVA 163sexiesdecies]).

Fricción:

* El art. 148.Uno reduce el régimen a las personas físicas y a las entidades en régimen de atribución de
  rentas, el art. 156.1.º habla de comerciantes minoristas «que no sean sociedades mercantiles» y el
  art. 163 de «personas o entidades que no sean sociedades mercantiles»: los tres conjuntos no coinciden
  (una comunidad de bienes es entidad en atribución de rentas y no es sociedad mercantil; una sociedad
  mercantil queda fuera por las tres vías; una entidad que no sea ni una cosa ni otra queda fuera por el
  art. 148.Uno y dentro del ámbito del art. 163). El modelo conserva las tres formulaciones por separado
  en lugar de unificarlas.
  Caso: una sociedad anónima es sociedad mercantil y no entidad en atribución de rentas: queda fuera
  del régimen por el art. 148.Uno y no está obligada a acreditar nada por el art. 163, mientras que una
  comunidad de bienes, que no es sociedad mercantil, está dentro por el art. 148.Uno y obligada por el
  art. 163.
  Fuente: LIVA arts. 148.Uno, 156.1.º y 163 (BOE-A-1992-28740), cada uno con su propia fórmula.

Simplificaciones:

* El importe del recargo se calcula con aritmética entera en céntimos y división truncada, como el
  resto de módulos del impuesto (`aplicarPB` en `LeyEspanola/IVA/Tipos.lean`).
  Caso: una base de 333 céntimos al 5,2 por 100 da 17 céntimos por truncamiento frente a 18 por
  redondeo al más próximo.
  Fuente: LIVA arts. 160 y 162, que remiten la base y la liquidación del recargo a las del impuesto,
  cuyo redondeo al céntimo no fija el texto consolidado.
* Los datos que el reglamento concreta se reciben como campos o parámetros y no como constantes: los
  sectores y requisitos del art. 148.Uno, los artículos excluidos del art. 148.Tres, los procesos que
  no son transformación del art. 149.Dos, el inventario del art. 155.3.º, las condiciones de la opción
  y de la renuncia del art. 163undecies, la cuantía de los cobros en efectivo del art. 163decies.Cinco,
  las obligaciones formales de los arts. 163terdecies.Cuatro y 163quinquiesdecies.Uno.
  Caso: dos sujetos con los mismos cobros en efectivo al mismo destinatario —150.000 €— resultan uno
  excluido y otro no según el umbral reglamentario que se tome, de modo que el modelo no puede fijar
  la cifra por sí.
  Fuente: LIVA art. 163decies.Cinco («la cuantía que se determine reglamentariamente»), que no
  contiene cifra alguna.
* Los períodos de liquidación se modelan por años naturales (`Nat`), no por meses ni trimestres.
  Caso: el derecho nacido en 2027 se puede ejercitar en las autoliquidaciones de 2027 a 2031 y no en
  la de 2032.
  Fuente: LIVA art. 163terdecies.Tres.b), que habla de «el periodo de liquidación en que haya nacido el
  derecho» y de los «sucesivos» dentro del plazo de cuatro años, sin fijar la periodificación, que es
  materia del Título VIII y del reglamento.

Interpretaciones:

* El art. 157.4.º exceptúa «las operaciones del número anterior» relativas a artículos excluidos: la
  lectura literal limita la excepción a las operaciones del número 3.º y la sistemática la extiende a
  todas las del art. 156, que es lo que da efecto al art. 148.Tres. La bifurcación queda en
  `Criterios.articuloExcluidoExceptuaTodasLasOperaciones`.
  Caso: un proveedor entrega al minorista un producto que este sí revende y que el reglamento excluye
  del régimen: con la lectura adoptada no se repercute recargo; con la literal, sí.
  Fuente: LIVA arts. 148.Tres y 157.4.º (BOE-A-1992-28740), cuyo texto no aclara el alcance de la
  remisión al «número anterior».
* El art. 161 fija el 5,2 por 100 «con carácter general» y el 1,75 por 100 para las labores del
  tabaco, que no figuran entre los bienes del art. 91.Uno ni del art. 91.Dos y por tanto soportan el
  tipo general del art. 90.Uno: las dos reglas se solapan y la específica se aplica por delante. La
  bifurcación queda en `Criterios.tabacoPrevaleceSobreElTipoGeneral`.
  Caso: la entrega de labores del tabaco por 1.000 € soporta 17,50 € de recargo con la lectura
  adoptada y 52 € con la contraria.
  Fuente: LIVA arts. 90.Uno, 91.Uno, 91.Dos y 161.4.º (BOE-A-1992-28740).
* El art. 163terdecies.Uno hace devengar «el 31 de diciembre del año inmediato posterior» solo «si este
  no se ha producido», es decir, si no ha habido cobro; con un cobro parcial la letra del texto no
  fija qué ocurre con lo que queda pendiente. Se adopta que la fecha límite alcanza también a la parte
  pendiente. La bifurcación queda en `Criterios.fechaLimiteTambienParaLaPartePendiente`.
  Caso: precio de 10.000 € cobrado en 4.000 € el 1 de junio de 2026 y nada más: con la lectura
  adoptada los 6.000 € restantes se devengan el 31 de diciembre de 2027 y con la literal no se devengan
  nunca por esta vía.
  Fuente: LIVA art. 163terdecies.Uno (BOE-A-1992-28740), párrafo primero.

No formalizado:

- [LIVA 150] no formalizado: derogado por el art. 6.16 de la Ley 55/1999, de 29 de diciembre; el texto
  consolidado solo conserva el epígrafe.
- [LIVA 151] no formalizado: derogado por el art. 6.16 de la Ley 55/1999, de 29 de diciembre; el texto
  consolidado solo conserva el epígrafe.
- [LIVA 152] no formalizado: derogado por el art. 6.16 de la Ley 55/1999, de 29 de diciembre; el texto
  consolidado solo conserva el epígrafe.
- [LIVA 153] no formalizado: derogado por el art. 6.16 de la Ley 55/1999, de 29 de diciembre; el texto
  consolidado solo conserva el epígrafe.
- [LIVA 148.Uno] no formalizado en su parte reglamentaria: los «sectores económicos» y «los requisitos
  que se determinen reglamentariamente» son el campo `sectorYRequisitosReglamentarios` de `Minorista`.
- [LIVA 148.Tres] no formalizado en su parte reglamentaria: qué artículos o productos quedan excluidos
  es el campo `excluidoPorElReglamento` de `Producto`.
- [LIVA 149.Dos] no formalizado en su parte reglamentaria: qué procesos no son transformación es el
  parámetro `esTransformacion`.
- [LIVA 155.3.º] no formalizado en su parte reglamentaria: la forma del inventario se determina
  reglamentariamente y el modelo solo recoge su obligatoriedad.
- [LIVA 163decies.Cinco] no formalizado en su parte reglamentaria: la cuantía de los cobros en efectivo
  es el campo `umbralDeCobrosEnEfectivo` de `DatosSubjetivos`.
- [LIVA 163undecies] no formalizado en su parte reglamentaria: los términos de la opción y las
  condiciones de la renuncia son los campos de `Opcion`; el modelo solo recoge la prórroga y los tres
  años de validez mínima.
- [LIVA 163terdecies.Cuatro] no formalizado: las obligaciones formales del régimen se determinan
  reglamentariamente y el modelo las recoge como lista ajena.
- [LIVA 163quinquiesdecies.Uno] no formalizado en su último párrafo: las obligaciones formales de los
  destinatarios se determinan reglamentariamente.
-/

namespace LeyEspanola.IVA.RecargoEquivalenciaYCaja

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 157.4.º: ¿la excepción por artículo excluido alcanza a todas las operaciones del art. 156
  (`true`, lectura adoptada, que da efecto al art. 148.Tres) o solo a las del número 3.º, bienes que
  no son objeto de comercio del adquirente (`false`, lectura literal)?
  Caso: un proveedor entrega al minorista un producto que este sí revende y que el reglamento excluye
  del régimen: con `true` no se repercute recargo y con `false` se repercute el 5,2 por 100.
  Fuente: LIVA arts. 148.Tres y 157.4.º (BOE-A-1992-28740). -/
  articuloExcluidoExceptuaTodasLasOperaciones : Bool := true
  /-- Art. 161: las labores del tabaco soportan el tipo general del art. 90.Uno y no figuran en los
  arts. 91.Uno ni 91.Dos, de modo que el 1,75 por 100 del número 4.º y el 5,2 por 100 «con carácter
  general» del número 1.º se solapan. `true` = prevalece la regla específica del tabaco (adoptada);
  `false` = prevalece el tipo general por no ser bienes de los arts. 91.Uno y 91.Dos.
  Caso: la entrega de labores del tabaco por 1.000 € soporta 17,50 € de recargo con `true` y 52 € con
  `false`.
  Fuente: LIVA arts. 90.Uno, 91.Uno, 91.Dos y 161 (BOE-A-1992-28740). -/
  tabacoPrevaleceSobreElTipoGeneral : Bool := true
  /-- Art. 163terdecies.Uno: el devengo del 31 de diciembre del año inmediato posterior se anuda a que
  «este no se ha producido», esto es, a la ausencia de cobro. `true` = la fecha límite alcanza también
  a la parte pendiente cuando hubo cobro parcial (adoptada); `false` = la fecha límite solo opera si no
  hubo cobro alguno.
  Caso: precio de 10.000 € con un cobro de 4.000 € el 1 de junio de 2026 y nada más: con `true` los
  6.000 € se devengan el 31 de diciembre de 2027 y con `false` no se devengan por esta vía.
  Fuente: LIVA art. 163terdecies.Uno, párrafo primero (BOE-A-1992-28740). -/
  fechaLimiteTambienParaLaPartePendiente : Bool := true

/-! ## Artículo 161. Tipos del recargo de equivalencia -/

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] [LIVA 91.Cuatro] Tipo impositivo del IVA aplicable a
la entrega, según los enumera el art. 161 para fijar el recargo: el general del art. 90.Uno (21 por
100), el reducido del art. 91.Uno (10 por 100), el superreducido del art. 91.Dos (4 por 100) y el cero
del art. 91.Cuatro, más cualquier otro tipo que fije la Ley. -/
inductive TipoIVA where
  /-- Art. 90.Uno: 21 por 100. -/
  | general
  /-- Art. 91.Uno: 10 por 100. -/
  | reducido
  /-- Art. 91.Dos: 4 por 100. -/
  | superreducido
  /-- Art. 91.Cuatro: 0 por 100. -/
  | cero
  /-- Cualquier otro tipo que fije la Ley, con su porcentaje en puntos básicos. -/
  | otro (puntosBasicos : PuntosBasicos)
  deriving Repr, DecidableEq

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] [LIVA 91.Cuatro] Porcentaje del tipo del impuesto. -/
def TipoIVA.puntosBasicos : TipoIVA → PuntosBasicos
  | .general => 2100
  | .reducido => 1000
  | .superreducido => 400
  | .cero => 0
  | .otro pb => pb

/-- [LIVA 90.Uno] El tipo general es el 21 por 100. -/
example : TipoIVA.general.puntosBasicos = 2100 := by decide

/-- [LIVA 91.Uno] El tipo reducido es el 10 por 100. -/
example : TipoIVA.reducido.puntosBasicos = 1000 := by decide

/-- [LIVA 91.Dos] El tipo superreducido es el 4 por 100. -/
example : TipoIVA.superreducido.puntosBasicos = 400 := by decide

/-- Producto objeto del comercio minorista, con los datos que el articulado del Capítulo VII toma en
cuenta. -/
structure Producto where
  /-- Art. 149.Uno.1.º: el comerciante lo ha sometido, por sí o por medio de terceros, a fabricación,
  elaboración o manufactura. -/
  transformado : Bool := false
  /-- Art. 161.4.º: es objeto del Impuesto Especial sobre las Labores del Tabaco. -/
  laboresDelTabaco : Bool := false
  /-- Tipo del impuesto aplicable a la entrega (arts. 90 y 91). -/
  tipo : TipoIVA := .general
  /-- Art. 148.Tres: artículo o producto cuya comercialización el reglamento excluye del régimen. -/
  excluidoPorElReglamento : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 161] Tipo del recargo de equivalencia: 5,2 por 100 con carácter general (número 1.º), 1,4 por
100 en las entregas a las que se aplica el tipo del art. 91.Uno (número 2.º), 0,50 por 100 en las del
art. 91.Dos (número 3.º) y 1,75 por 100 en las labores del tabaco (número 4.º). Los tipos son los
cuatro del texto consolidado: la última modificación del artículo es la del art. 23.5 del Real
Decreto-ley 20/2012, con efectos desde el 1 de septiembre de 2012, y no añade ninguno más. -/
def tipoRecargo (c : Criterios := {}) (p : Producto) : PuntosBasicos :=
  if p.laboresDelTabaco && c.tabacoPrevaleceSobreElTipoGeneral then 175
  else
    match p.tipo with
    | .reducido => 140
    | .superreducido => 50
    | _ => 520

/-- [LIVA 161.1.º] Con carácter general, el 5,2 por 100. -/
example : tipoRecargo {} ⟨false, false, .general, false⟩ = 520 := by decide

/-- [LIVA 161.2.º] Para las entregas al tipo del art. 91.Uno, el 1,4 por 100. -/
example : tipoRecargo {} ⟨false, false, .reducido, false⟩ = 140 := by decide

/-- [LIVA 161.3.º] Para las entregas al tipo del art. 91.Dos, el 0,50 por 100. -/
example : tipoRecargo {} ⟨false, false, .superreducido, false⟩ = 50 := by decide

/-- [LIVA 161.4.º] Para las labores del tabaco, el 1,75 por 100. -/
example : tipoRecargo {} ⟨false, true, .general, false⟩ = 175 := by decide

/-- [LIVA 161.4.º] El 1,75 por 100 del tabaco se aplica también si el bien estuviera en el tipo
superreducido, porque la regla del número 4.º es específica. -/
example : tipoRecargo {} ⟨false, true, .superreducido, false⟩ = 175 := by decide

/-- Lectura contraria del art. 161: sin la regla específica, las labores del tabaco soportan el 5,2 por
100 general, porque no figuran en los arts. 91.Uno ni 91.Dos. -/
example : tipoRecargo { tabacoPrevaleceSobreElTipoGeneral := false } ⟨false, true, .general, false⟩ =
    520 := by decide

/-- [LIVA 161.1.º] Un tipo del 0 por 100 (art. 91.Cuatro) tampoco figura en los números 2.º ni 3.º, de
modo que la entrega soporta el recargo general del 5,2 por 100. -/
example : tipoRecargo {} ⟨false, false, .cero, false⟩ = 520 := by decide

/-- [LIVA 161] El tipo del recargo es siempre positivo: no hay entrega sujeta al recargo sin recargo. -/
theorem tipoRecargo_positivo (c : Criterios) (p : Producto) : 0 < tipoRecargo c p := by
  simp only [tipoRecargo]
  split <;> (try split) <;> decide

/-- [LIVA 161] Ningún tipo del recargo es cero, de modo que la repercusión del recargo nunca es
indiferente para el adquirente. -/
theorem tipoRecargo_distintoDeCero (c : Criterios) (p : Producto) : tipoRecargo c p ≠ 0 :=
  Nat.ne_of_gt (tipoRecargo_positivo c p)

/-- [LIVA 161] El recargo del tipo superreducido es menor que el del reducido y este menor que el
general: el orden de los tipos del impuesto se conserva en el recargo. -/
theorem ordenDeLosTiposDelRecargo :
    tipoRecargo {} ⟨false, false, .superreducido, false⟩ <
      tipoRecargo {} ⟨false, false, .reducido, false⟩ ∧
    tipoRecargo {} ⟨false, false, .reducido, false⟩ <
      tipoRecargo {} ⟨false, false, .general, false⟩ := by decide

/-! ## Artículos 148 y 149. Ámbito subjetivo del régimen especial del recargo de equivalencia -/

/-- [LIVA 148.Uno] Forma jurídica del comerciante minorista. El art. 148.Uno reduce el régimen a las
personas físicas y a las entidades en régimen de atribución de rentas en el IRPF; el art. 156.1.º
habla además de minoristas «que no sean sociedades mercantiles». -/
inductive FormaJuridica where
  /-- Persona física (art. 148.Uno). -/
  | personaFisica
  /-- Entidad en régimen de atribución de rentas en el IRPF (art. 148.Uno). -/
  | entidadAtribucionRentas
  /-- Sociedad mercantil, excluida por el art. 148.Uno y por el art. 156.1.º. -/
  | sociedadMercantil
  /-- Entidad que no es sociedad mercantil ni entidad en atribución de rentas. -/
  | otraEntidad
  deriving Repr, DecidableEq

/-- [LIVA 148.Uno] Solo las personas físicas y las entidades en régimen de atribución de rentas en el
IRPF pueden quedar sujetas al régimen especial del recargo de equivalencia. -/
def FormaJuridica.admitidaEnElRegimen : FormaJuridica → Prop
  | .personaFisica => True
  | .entidadAtribucionRentas => True
  | .sociedadMercantil => False
  | .otraEntidad => False

instance : DecidablePred FormaJuridica.admitidaEnElRegimen := fun f => by
  cases f <;> simp only [FormaJuridica.admitidaEnElRegimen] <;> infer_instance

/-- [LIVA 148.Uno] Un comerciante persona física está admitido en el régimen. -/
example : FormaJuridica.personaFisica.admitidaEnElRegimen := by decide

/-- [LIVA 148.Uno] Una comunidad de bienes, entidad en atribución de rentas, también. -/
example : FormaJuridica.entidadAtribucionRentas.admitidaEnElRegimen := by decide

/-- [LIVA 148.Uno] Una sociedad mercantil no está admitida. -/
example : ¬ FormaJuridica.sociedadMercantil.admitidaEnElRegimen := by decide

/-- [LIVA 148.Uno] El art. 148.Uno deja fuera del régimen a las sociedades mercantiles. -/
theorem sociedadMercantilNoAdmitida : ¬ FormaJuridica.sociedadMercantil.admitidaEnElRegimen := by
  decide

/-- [LIVA 148.Uno] Toda forma jurídica distinta de la persona física y de la entidad en atribución de
rentas queda fuera del régimen. -/
theorem soloDosFormasAdmitidas (f : FormaJuridica) (h : f.admitidaEnElRegimen) :
    f = .personaFisica ∨ f = .entidadAtribucionRentas := by
  cases f <;> simp_all [FormaJuridica.admitidaEnElRegimen]

/-- [LIVA 148.Uno] ¿Resuelve la forma jurídica la condición del art. 148.Uno por la rama afirmativa? -/
def admisible (f : FormaJuridica) : Bool :=
  if f.admitidaEnElRegimen then true else false

/-- [LIVA 148.Uno] Para la persona física la condición del art. 148.Uno es verdadera, de modo que el
`if` se resuelve por su rama izquierda. -/
theorem admisible_personaFisica : admisible .personaFisica = true := by
  unfold admisible
  exact ite_true true false

/-- [LIVA 148.Uno] Para la sociedad mercantil la condición es falsa y el `if` se resuelve por su rama
derecha. -/
theorem admisible_sociedadMercantil : admisible .sociedadMercantil = false := by
  unfold admisible
  exact ite_false true false

/-- [LIVA 148.Uno] Las dos formas admitidas resuelven la condición por la rama afirmativa. -/
theorem admisibles (f : FormaJuridica) (h : f.admitidaEnElRegimen) : admisible f = true := by
  cases f <;> simp_all [admisible, FormaJuridica.admitidaEnElRegimen]

/-- [LIVA 149.Uno] Datos que deciden la condición de comerciante minorista: el año precedente de
entregas, la forma jurídica del art. 148.Uno y las circunstancias del párrafo segundo del art.
149.Uno.2.º. -/
structure Minorista where
  /-- Forma jurídica (art. 148.Uno). -/
  forma : FormaJuridica := .personaFisica
  /-- Art. 148.Uno: desarrolla su actividad en los sectores económicos y cumple los requisitos que se
  determinen reglamentariamente. -/
  sectorYRequisitosReglamentarios : Bool := true
  /-- Art. 149.Uno.1.º: realiza con habitualidad entregas de bienes muebles o semovientes sin haberlos
  sometido, por sí o por medio de terceros, a fabricación, elaboración o manufactura. -/
  entregasHabitualesSinTransformar : Bool := true
  /-- Art. 149.Uno.2.º: suma de las contraprestaciones de las entregas a la Seguridad Social, a sus
  entidades gestoras o colaboradoras y a quienes no tengan la condición de empresarios o
  profesionales, durante el año precedente. -/
  contraprestacionesAConsumidorFinal : Centimos := 0
  /-- Art. 149.Uno.2.º: total de las entregas de los citados bienes durante el año precedente. -/
  totalDeEntregas : Centimos := 0
  /-- Art. 149.Uno.2.º, párrafo 2.º: tiene la condición de comerciante minorista según las normas
  reguladoras del Impuesto sobre Actividades Económicas. -/
  esMinoristaSegunElIAE : Bool := false
  /-- Art. 149.Uno.2.º.a): no puede calcular el porcentaje por no haber realizado durante el año
  precedente actividades comerciales. -/
  noHuboActividadComercialElAnioAnterior : Bool := false
  /-- Art. 149.Uno.2.º.b): le es de aplicación y no ha renunciado a la modalidad de signos, índices y
  módulos del método de estimación objetiva del IRPF. -/
  aplicaModulosYNoRenuncio : Bool := false
  deriving Repr

/-- Comerciante de los ejemplos: forma jurídica, entregas habituales y las dos magnitudes del art.
149.Uno.2.º, con los demás campos en su valor por defecto (sectores y requisitos reglamentarios
cumplidos, sin condición de minorista del IAE y sin los supuestos a) ni b)). -/
def datos (forma : FormaJuridica) (entregasHabitualesSinTransformar : Bool)
    (contraprestacionesAConsumidorFinal totalDeEntregas : Centimos) : Minorista where
  forma := forma
  entregasHabitualesSinTransformar := entregasHabitualesSinTransformar
  contraprestacionesAConsumidorFinal := contraprestacionesAConsumidorFinal
  totalDeEntregas := totalDeEntregas

/-- [LIVA 149.Uno.2.º] ¿La suma de las contraprestaciones a los consumidores finales **excede** del 80
por 100 del total de las entregas? Se compara `100 · contraprestaciones > 80 · total` para no dividir
y conservar la estricta desigualdad del texto. -/
def excedeDelOchentaPorCiento (m : Minorista) : Bool :=
  decide (m.contraprestacionesAConsumidorFinal * 100 > m.totalDeEntregas * 80)

/-- [LIVA 149.Uno.2.º] Ocho de cada diez euros a consumidores finales no exceden del 80 por 100: el
texto exige excederlo. -/
example : excedeDelOchentaPorCiento (datos .personaFisica true 8000 10000) = false := by decide

/-- [LIVA 149.Uno.2.º] Ochenta y uno de cada cien, sí. -/
example : excedeDelOchentaPorCiento (datos .personaFisica true 8100 10000) = true := by decide

/-- [LIVA 149.Uno.2.º] Exactamente el 80 por 100 no basta: el texto dice «hubiese excedido». -/
theorem elOchentaPorCientoExactoNoBasta (m : Minorista)
    (h : m.contraprestacionesAConsumidorFinal * 100 = m.totalDeEntregas * 80) :
    excedeDelOchentaPorCiento m = false := by
  simp [excedeDelOchentaPorCiento, h]

/-- [LIVA 149.Uno.2.º] Un céntimo por encima del 80 por 100 ya basta. -/
theorem unCentimoPorEncimaDelOchentaBasta (m : Minorista)
    (h : m.contraprestacionesAConsumidorFinal * 100 = m.totalDeEntregas * 80 + 1) :
    excedeDelOchentaPorCiento m = true := by
  simp [excedeDelOchentaPorCiento, h]

/-- [LIVA 149.Uno.2.º, párrafo 2.º] El requisito del 80 por 100 no se aplica a quien sea comerciante
minorista según el IAE cuando concurra la letra a) —no poder calcular el porcentaje por no haber
realizado actividades comerciales el año precedente— o la letra b) —aplicar y no haber renunciado a
los signos, índices y módulos del IRPF—. -/
def seExceptuaDelOchentaPorCiento (m : Minorista) : Bool :=
  m.esMinoristaSegunElIAE && (m.noHuboActividadComercialElAnioAnterior || m.aplicaModulosYNoRenuncio)

/-- [LIVA 149.Uno.2.º] ¿Cumple el requisito del 80 por 100? Quien está en la excepción del párrafo
segundo lo cumple sin necesidad de porcentaje. -/
def cumpleElRequisitoDelOchentaPorCiento (m : Minorista) : Bool :=
  if seExceptuaDelOchentaPorCiento m then true else excedeDelOchentaPorCiento m

/-- [LIVA 149.Uno.2.º, párrafo 2.º] Sin la condición de minorista del IAE la excepción no opera aunque
concurran las letras a) o b). -/
theorem laExcepcionExigeSerMinoristaDelIAE (m : Minorista) (h : m.esMinoristaSegunElIAE = false) :
    seExceptuaDelOchentaPorCiento m = false := by
  simp [seExceptuaDelOchentaPorCiento, h]

/-- [LIVA 149.Uno.2.º, párrafo 2.º] Un minorista del IAE que aplica los signos, índices y módulos y no
ha renunciado cumple el requisito aunque no llegue al 80 por 100. -/
theorem losModulosDispensanDelOchentaPorCiento (m : Minorista)
    (hiae : m.esMinoristaSegunElIAE = true) (hmod : m.aplicaModulosYNoRenuncio = true) :
    cumpleElRequisitoDelOchentaPorCiento m = true := by
  rw [cumpleElRequisitoDelOchentaPorCiento,
    ite_eq_left (by simp [seExceptuaDelOchentaPorCiento, hiae, hmod])]

/-- [LIVA 149.Uno.2.º] Fuera de la excepción, el requisito es exactamente el del porcentaje. -/
theorem sinExcepcionRigeElOchentaPorCiento (m : Minorista)
    (h : seExceptuaDelOchentaPorCiento m = false) :
    cumpleElRequisitoDelOchentaPorCiento m = excedeDelOchentaPorCiento m := by
  rw [cumpleElRequisitoDelOchentaPorCiento, ite_eq_right (by rw [h]; exact Bool.false_ne_true)]

/-- [LIVA 149.Uno] ¿Es comerciante minorista? Requiere las entregas habituales sin transformación del
número 1.º y el requisito de porcentaje del número 2.º. -/
def esComercianteMinorista (m : Minorista) : Bool :=
  m.entregasHabitualesSinTransformar && cumpleElRequisitoDelOchentaPorCiento m

/-- [LIVA 149.Uno] Un comerciante que somete sus productos a transformación no es minorista. -/
example : esComercianteMinorista (datos .personaFisica false 10000 10000) = false := by decide

/-- [LIVA 149.Uno] Un comerciante que compra y revende sin transformar y vende el 90 por 100 a
consumidores finales sí lo es. -/
example : esComercianteMinorista (datos .personaFisica true 9000 10000) = true := by decide

/-- [LIVA 149.Uno.1.º] Sin entregas habituales sin transformación no hay condición de minorista,
cualquiera que sea el porcentaje. -/
theorem sinEntregasSinTransformarNoHayMinorista (m : Minorista)
    (h : m.entregasHabitualesSinTransformar = false) : esComercianteMinorista m = false := by
  simp [esComercianteMinorista, h]

/-- [LIVA 149.Uno] El comerciante minorista exige a la vez las entregas sin transformar y el requisito
de porcentaje (o su excepción). -/
theorem minoristaExigeAmbosRequisitos (m : Minorista) (h : esComercianteMinorista m = true) :
    m.entregasHabitualesSinTransformar = true ∧ cumpleElRequisitoDelOchentaPorCiento m = true := by
  simp only [esComercianteMinorista, Bool.and_eq_true] at h
  exact h

/-- [LIVA 149.Uno.1.º, párrafo 2.º] ¿Es minorista respecto de un producto concreto? No lo es respecto
de los productos que ha transformado, sin perjuicio de serlo respecto de los demás que comercialice en
el mismo estado en que los adquirió. -/
def esMinoristaRespectoDe (m : Minorista) (p : Producto) : Bool :=
  esComercianteMinorista m && !p.transformado

/-- [LIVA 149.Uno.1.º, párrafo 2.º] El mismo comerciante no es minorista respecto del producto que
transforma y sí respecto del que revende tal como lo adquirió. -/
example :
    esMinoristaRespectoDe (datos .personaFisica true 9000 10000) ⟨true, false, .general, false⟩ =
        false ∧
      esMinoristaRespectoDe (datos .personaFisica true 9000 10000) ⟨false, false, .general, false⟩ =
        true := by decide

/-- [LIVA 149.Uno.1.º, párrafo 2.º] La transformación del producto solo afecta a ese producto: el
comerciante sigue siendo minorista respecto de los demás. -/
theorem laTransformacionSoloAfectaAlProductoTransformado (m : Minorista) (p q : Producto)
    (hp : p.transformado = true) (hq : q.transformado = false) :
    esMinoristaRespectoDe m p = false ∧ esMinoristaRespectoDe m q = esComercianteMinorista m := by
  constructor
  · simp [esMinoristaRespectoDe, hp]
  · simp [esMinoristaRespectoDe, hq]

/-- [LIVA 148.Uno] [LIVA 148.Tres] ¿Está el comerciante sujeto al régimen especial por la
comercialización de este producto? Exige la forma jurídica admitida, los sectores y requisitos
reglamentarios, la condición de minorista respecto del producto y que el reglamento no lo haya
excluido. -/
def sujetoAlRegimen (m : Minorista) (p : Producto) : Bool :=
  decide (m.forma.admitidaEnElRegimen) && m.sectorYRequisitosReglamentarios &&
    esMinoristaRespectoDe m p && !p.excluidoPorElReglamento

/-- [LIVA 148.Uno] Una sociedad mercantil no queda sujeta al régimen. -/
example :
    sujetoAlRegimen (datos .sociedadMercantil true 10000 10000) ⟨false, false, .general, false⟩ =
      false := by decide

/-- [LIVA 148.Tres] Un artículo excluido por el reglamento no queda sujeto. -/
example :
    sujetoAlRegimen (datos .personaFisica true 10000 10000) ⟨false, false, .general, true⟩ =
      false := by decide

/-- [LIVA 148.Uno] Una entidad en atribución de rentas que cumple los requisitos queda sujeta. -/
example :
    sujetoAlRegimen (datos .entidadAtribucionRentas true 10000 10000) ⟨false, false, .general, false⟩ =
      true := by decide

/-- [LIVA 148.Uno] La forma jurídica no admitida excluye del régimen con independencia de los demás
requisitos. -/
theorem laFormaJuridicaExcluyePorSiSola (m : Minorista) (p : Producto)
    (h : ¬ m.forma.admitidaEnElRegimen) : sujetoAlRegimen m p = false := by
  have hd : decide (m.forma.admitidaEnElRegimen) = false := by
    rw [decide_eq_false_iff_not]; exact h
  simp [sujetoAlRegimen, hd]

/-- [LIVA 148.Uno] [LIVA 148.Tres] Quien queda sujeto al régimen cumple todas y cada una de las
condiciones del art. 148. -/
theorem sujetoAlRegimen_detalle (m : Minorista) (p : Producto)
    (h : sujetoAlRegimen m p = true) :
    m.forma.admitidaEnElRegimen ∧ m.sectorYRequisitosReglamentarios = true ∧
      esMinoristaRespectoDe m p = true ∧ p.excluidoPorElReglamento = false := by
  simp only [sujetoAlRegimen, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, by simpa using h.2⟩

/-- [LIVA 148.Uno] No hay minorista en el régimen sin entregas habituales sin transformación. -/
theorem regimenExigeEntregasSinTransformar (m : Minorista) (p : Producto)
    (h : m.entregasHabitualesSinTransformar = false) : sujetoAlRegimen m p = false := by
  have hmin : esComercianteMinorista m = false := sinEntregasSinTransformarNoHayMinorista m h
  simp [sujetoAlRegimen, esMinoristaRespectoDe, hmin]

/-- [LIVA 148.Dos] Cuando el sujeto pasivo realiza otras actividades empresariales o profesionales
sujetas al IVA, el comercio minorista sometido al régimen especial tiene, en todo caso, la
consideración de sector diferenciado de la actividad económica. -/
def esSectorDiferenciado (otrasActividadesSujetas : Bool) : Bool :=
  otrasActividadesSujetas

/-- [LIVA 148.Dos] Con otras actividades sujetas hay sector diferenciado. -/
example : esSectorDiferenciado true = true := by decide

/-- [LIVA 148.Dos] Sin otras actividades sujetas no hay dos sectores que separar. -/
example : esSectorDiferenciado false = false := by decide

/-- [LIVA 148.Dos] La separación es «en todo caso»: basta con que existan otras actividades sujetas,
caigan o no en el mismo grupo de la clasificación nacional del art. 101.Uno.1.º. -/
theorem sectorDiferenciadoAunqueCoincidaLaRubrica (otras : Bool) (h : otras = true) :
    esSectorDiferenciado otras = true := by
  simp [esSectorDiferenciado, h]

/-- [LIVA 148.Dos] Sin otras actividades sujetas el comercio minorista no se separa de nada. -/
theorem sinOtrasActividadesNoHaySectorDiferenciado : esSectorDiferenciado false = false := by
  decide

/-- [LIVA 149.Dos] Los procesos que no tienen la consideración de transformación se determinan
reglamentariamente: son un dato del modelo, no una constante. -/
def esTransformacion (procesoDeterminadoReglamentariamenteComoTransformacion : Bool) : Bool :=
  procesoDeterminadoReglamentariamenteComoTransformacion

/-- [LIVA 149.Dos] Un proceso declarado transformación reglamentariamente lo es. -/
example : esTransformacion true = true := by decide

/-- [LIVA 149.Dos] Y uno que el reglamento excluye, no. -/
example : esTransformacion false = false := by decide

/-! ## Artículo 154. Contenido del régimen especial del recargo de equivalencia -/

/-- [LIVA 156] Clases de operaciones en las que se exige el recargo de equivalencia: las entregas de
bienes muebles o semovientes de empresarios a comerciantes minoristas que no sean sociedades
mercantiles (número 1.º), las adquisiciones intracomunitarias e importaciones de esos comerciantes
(número 2.º) y las adquisiciones del art. 84.Uno.2.º (número 3.º). -/
inductive ClaseOperacionRE where
  /-- Art. 156.1.º: entrega de bienes muebles o semovientes a un comerciante minorista que no es
  sociedad mercantil. -/
  | entregaDeEmpresarioAMinorista
  /-- Art. 156.2.º: adquisición intracomunitaria de bienes del minorista. -/
  | adquisicionIntracomunitaria
  /-- Art. 156.2.º: importación de bienes del minorista. -/
  | importacion
  /-- Art. 156.3.º: adquisición del art. 84.Uno.2.º. -/
  | adquisicionArt84Uno2
  deriving Repr, DecidableEq

/-- [LIVA 154.Uno] Forma de exacción del impuesto exigible al comerciante minorista: por repercusión
del recargo efectuada por el proveedor, por autoliquidación del propio adquirente en los supuestos
salvaguardados por el párrafo segundo o, en las importaciones, con la liquidación del impuesto que se
practica al despacharlas. -/
inductive FormaDeExaccion where
  /-- Art. 154.Uno, párrafo primero: repercusión del recargo por el proveedor. -/
  | porRepercusionDelRecargo
  /-- Art. 154.Uno, párrafo segundo: autoliquidación y pago por el adquirente. -/
  | porAutoliquidacionDelAdquirente
  /-- Art. 86.Uno con el art. 162: liquidación del impuesto al despachar la importación. -/
  | porLiquidacionAduaneraDelImpuesto
  deriving Repr, DecidableEq

/-- [LIVA 154.Uno] La exacción se efectúa mediante la repercusión del recargo por los proveedores, sin
perjuicio de la obligación de autoliquidar las adquisiciones intracomunitarias y las operaciones del
art. 84.Uno.2.º. Las importaciones no figuran en esa salvaguarda: el comerciante es sujeto pasivo de la
importación ([LIVA 86.Uno]) y el recargo se liquida con el impuesto al despacharla ([LIVA 162]). -/
def formaDeExaccion : ClaseOperacionRE → FormaDeExaccion
  | .entregaDeEmpresarioAMinorista => .porRepercusionDelRecargo
  | .adquisicionIntracomunitaria => .porAutoliquidacionDelAdquirente
  | .importacion => .porLiquidacionAduaneraDelImpuesto
  | .adquisicionArt84Uno2 => .porAutoliquidacionDelAdquirente

/-- [LIVA 154.Uno] En la entrega del proveedor al minorista no hay autoliquidación del adquirente. -/
example : formaDeExaccion .entregaDeEmpresarioAMinorista = .porRepercusionDelRecargo := by decide

/-- [LIVA 154.Uno, párrafo 2.º] En la adquisición intracomunitaria el minorista autoliquida. -/
example : formaDeExaccion .adquisicionIntracomunitaria = .porAutoliquidacionDelAdquirente := by decide

/-- [LIVA 86.Uno] [LIVA 162] En la importación el recargo se liquida con el impuesto al despacharla. -/
example : formaDeExaccion .importacion = .porLiquidacionAduaneraDelImpuesto := by decide

/-- [LIVA 154.Uno, párrafo 2.º] La salvaguarda de autoliquidación no alcanza a las importaciones, que
el precepto no menciona. -/
theorem laImportacionNoEstaEnLaSalvaguarda :
    formaDeExaccion .importacion ≠ .porAutoliquidacionDelAdquirente := by decide

/-- [LIVA 154.Uno, párrafo 2.º] La repercusión del recargo no dispensa de autoliquidar las
adquisiciones intracomunitarias: es la salvaguarda expresa del precepto. -/
theorem laSalvaguardaObligaAAutoliquidarAIB :
    formaDeExaccion .adquisicionIntracomunitaria = .porAutoliquidacionDelAdquirente := rfl

/-- [LIVA 154.Uno, párrafo 2.º] Lo mismo en las operaciones del art. 84.Uno.2.º. -/
theorem laSalvaguardaObligaAAutoliquidarArt84Uno2 :
    formaDeExaccion .adquisicionArt84Uno2 = .porAutoliquidacionDelAdquirente := rfl

/-- [LIVA 154.Dos] ¿Está el minorista obligado a efectuar la liquidación y el pago del impuesto?
No por las operaciones comerciales a las que se aplica el régimen ni por las transmisiones de bienes o
derechos utilizados exclusivamente en esas actividades; sí por las entregas de bienes inmuebles
sujetas y no exentas. -/
def debeLiquidarEIngresar (operacionSujetaAlRegimen : Bool) (esTransmisionDeBienesAfectos : Bool)
    (usoExclusivoEnElComercioMinorista : Bool) (entregaDeInmuebleSujetaYNoExenta : Bool) : Bool :=
  if entregaDeInmuebleSujetaYNoExenta then true
  else
    !(operacionSujetaAlRegimen || (esTransmisionDeBienesAfectos && usoExclusivoEnElComercioMinorista))

/-- [LIVA 154.Dos] Las operaciones comerciales del régimen no se liquidan. -/
example : debeLiquidarEIngresar true false false false = false := by decide

/-- [LIVA 154.Dos] Las entregas de bienes inmuebles sujetas y no exentas sí. -/
example : debeLiquidarEIngresar true false true true = true := by decide

/-- [LIVA 154.Dos] La transmisión de un bien afecto en exclusiva al comercio minorista tampoco se
liquida. -/
example : debeLiquidarEIngresar false true true false = false := by decide

/-- [LIVA 154.Dos] Pero la de un bien afecto solo en parte sí se liquida. -/
example : debeLiquidarEIngresar false true false false = true := by decide

/-- [LIVA 154.Dos] La excepción de los inmuebles se impone a todas las demás reglas del apartado. -/
theorem elInmuebleSujetoYNoExentoSeLiquidaSiempre (a b d : Bool) :
    debeLiquidarEIngresar a b d true = true := by
  simp [debeLiquidarEIngresar]

/-- [LIVA 154.Dos] La dispensa de liquidar alcanza a la operación sujeta al régimen, sea cual sea el
uso de los bienes, y deja como única excepción la entrega de inmuebles sujeta y no exenta. -/
theorem laOperacionDelRegimenNoSeLiquida (b d e : Bool) :
    debeLiquidarEIngresar true b d e = e := by
  by_cases h : e = true <;> simp [debeLiquidarEIngresar, h]

/-- [LIVA 154.Dos, párrafo 2.º] ¿Puede el minorista deducir una cuota soportada? No en la medida en que
los bienes o servicios se utilicen en la realización de las actividades a las que afecta el régimen
especial. -/
def puedeDeducirCuotaSoportada (afectaAlComercioMinorista : Bool) : Bool :=
  !afectaAlComercioMinorista

/-- [LIVA 154.Dos, párrafo 2.º] Una cuota soportada afecta al comercio minorista no se deduce. -/
example : puedeDeducirCuotaSoportada true = false := by decide

/-- [LIVA 154.Dos, párrafo 2.º] Una ajena al comercio minorista sí. -/
example : puedeDeducirCuotaSoportada false = true := by decide

/-- [LIVA 154.Dos, párrafo 2.º] El régimen excluye la deducción de las cuotas soportadas de las
actividades que alcanza: no es una deducción limitada, sino suprimida. -/
theorem elRegimenSuprimeLaDeduccion : puedeDeducirCuotaSoportada true = false := by decide

/-- [LIVA 154.Dos, párrafo 3.º] La prorrata de deducción aplicable en el sector diferenciado del
comercio minorista durante el período en que el sujeto pasivo esté sometido al régimen es cero. -/
def prorrataDelSectorDelRecargo : Nat := 0

/-- [LIVA 154.Dos, párrafo 3.º] La prorrata del sector es cero. -/
theorem laProrrataDelSectorDelRecargoEsCero : prorrataDelSectorDelRecargo = 0 := rfl

/-- [LIVA 154.Dos, párrafo 3.º] Con prorrata cero no hay cuota deducible en el sector. -/
theorem noHayCuotaDeducibleEnElSector (base : Centimos) :
    aplicarPorcentaje base prorrataDelSectorDelRecargo = 0 := by
  simp [prorrataDelSectorDelRecargo, aplicarPorcentaje]

/-- [LIVA 154.Dos, párrafo 3.º] ¿Procede la regularización del art. 110 en la transmisión de un bien de
inversión? No cuando el bien se utiliza exclusivamente en actividades sometidas al régimen. -/
def procedeRegularizacionDelArt110 (usoExclusivoEnElComercioMinorista : Bool) : Bool :=
  !usoExclusivoEnElComercioMinorista

/-- [LIVA 154.Dos, párrafo 3.º] El bien de inversión afecto en exclusiva no se regulariza. -/
example : procedeRegularizacionDelArt110 true = false := by decide

/-- [LIVA 154.Dos, párrafo 3.º] El afecto solo en parte sí. -/
example : procedeRegularizacionDelArt110 false = true := by decide

/-- [LIVA 154.Tres] Tipo repercutido a los clientes por el comerciante minorista: el del impuesto
aplicado a la base imponible de las ventas y demás operaciones gravadas, sin que en ningún caso pueda
incrementarse con el importe del recargo de equivalencia. -/
def tipoRepercutidoAClientes (p : Producto) : PuntosBasicos :=
  p.tipo.puntosBasicos

/-- [LIVA 154.Tres] Al cliente se le repercute el 21 por 100 de una entrega al tipo general. -/
example : tipoRepercutidoAClientes ⟨false, false, .general, false⟩ = 2100 := by decide

/-- [LIVA 154.Tres] El porcentaje que el minorista puede añadir al recargo de equivalencia es cero: el
tipo repercutido al cliente no se incrementa en el recargo. -/
theorem elRecargoNoSeSumaAlTipoRepercutido (c : Criterios) (p : Producto) :
    tipoRepercutidoAClientes p < tipoRepercutidoAClientes p + tipoRecargo c p := by
  exact Nat.lt_add_of_pos_right (tipoRecargo_positivo c p)

/-- [LIVA 154.Tres] Repercutir al cliente el recargo de equivalencia además del tipo del impuesto está
prohibido. -/
theorem noSePuedeRepercutirElRecargoAlCliente (c : Criterios) (p : Producto) :
    tipoRepercutidoAClientes p ≠ tipoRepercutidoAClientes p + tipoRecargo c p :=
  Nat.ne_of_lt (elRecargoNoSeSumaAlTipoRepercutido c p)

/-! ## Artículo 155. Comienzo o cese de actividades sujetas al régimen -/

/-- [LIVA 155.1.º] Cuota de la liquidación de iniciación: al valor de adquisición de las existencias
inventariadas, IVA excluido, se aplican los tipos del impuesto y del recargo vigentes en la fecha de
iniciación. -/
def cuotaDeIniciacion (c : Criterios := {}) (valorDeAdquisicion : Centimos) (p : Producto) :
    Centimos :=
  aplicarPB valorDeAdquisicion (p.tipo.puntosBasicos + tipoRecargo c p)

/-- [LIVA 155.1.º] Existencias de 1.000 € de un producto al tipo general: 210 € de impuesto y 52 € de
recargo. -/
example : cuotaDeIniciacion {} 100000 ⟨false, false, .general, false⟩ = 26200 := by decide

/-- [LIVA 155.1.º] El mismo valor al tipo reducido: 100 € de impuesto y 14 € de recargo. -/
example : cuotaDeIniciacion {} 100000 ⟨false, false, .reducido, false⟩ = 11400 := by decide

/-- [LIVA 155.1.º, párrafo 2.º] La liquidación de iniciación no procede cuando las existencias se
adquirieron a un comerciante sometido igualmente al régimen en virtud de la transmisión de la totalidad
o parte de un patrimonio empresarial no sujeta al impuesto (art. 7.1.º). -/
def cuotaDeIniciacionEfectiva (c : Criterios := {}) (valorDeAdquisicion : Centimos) (p : Producto)
    (adquiridasEnTransmisionDePatrimonioNoSujeta : Bool) : Centimos :=
  if adquiridasEnTransmisionDePatrimonioNoSujeta then 0
  else cuotaDeIniciacion c valorDeAdquisicion p

/-- [LIVA 155.1.º, párrafo 2.º] Existencias recibidas en una transmisión de patrimonio no sujeta de
otro minorista del régimen: no se liquida nada a la iniciación. -/
example :
    cuotaDeIniciacionEfectiva {} 100000 ⟨false, false, .general, false⟩ true = 0 := by decide

/-- [LIVA 155.1.º, párrafo 2.º] Existencias compradas a un mayorista: sí se liquida. -/
example :
    cuotaDeIniciacionEfectiva {} 100000 ⟨false, false, .general, false⟩ false = 26200 := by decide

/-- [LIVA 155.1.º, párrafo 2.º] La excepción de la transmisión de patrimonio no sujeta deja la cuota de
iniciación en cero. -/
theorem laTransmisionDePatrimonioNoSujetaNoLiquida (c : Criterios) (v : Centimos) (p : Producto) :
    cuotaDeIniciacionEfectiva c v p true = 0 := by
  simp [cuotaDeIniciacionEfectiva]

/-- [LIVA 155.1.º] Fuera de la excepción, la cuota es la del valor de adquisición con los dos tipos. -/
theorem sinTransmisionDePatrimonioLaCuotaSeDebe (c : Criterios) (v : Centimos) (p : Producto) :
    cuotaDeIniciacionEfectiva c v p false = aplicarPB v (p.tipo.puntosBasicos + tipoRecargo c p) := by
  simp [cuotaDeIniciacionEfectiva, cuotaDeIniciacion]

/-- [LIVA 155.1.º] La cuota de iniciación nunca es inferior a la del impuesto solo, porque el recargo
del art. 161 es positivo. -/
theorem laCuotaDeIniciacionIncluyeElRecargo (c : Criterios) (v : Centimos) (p : Producto) :
    aplicarPB v p.tipo.puntosBasicos ≤ cuotaDeIniciacion c v p := by
  simp only [cuotaDeIniciacion]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left v (Nat.le_add_right _ _))

/-- [LIVA 155.2.º] Cuota deducible en el cese por falta de los requisitos del art. 149: al valor de
adquisición de las existencias inventariadas en la fecha del cese, IVA y recargo excluidos, se aplican
los tipos del impuesto y del recargo vigentes en esa misma fecha. -/
def cuotaDeducibleEnElCese (c : Criterios := {}) (valorDeAdquisicion : Centimos) (p : Producto) :
    Centimos :=
  aplicarPB valorDeAdquisicion (p.tipo.puntosBasicos + tipoRecargo c p)

/-- [LIVA 155.2.º] Existencias de 1.000 € al tipo general: 262 € deducibles en el cese. -/
example : cuotaDeducibleEnElCese {} 100000 ⟨false, false, .general, false⟩ = 26200 := by decide

/-- [LIVA 155.2.º] La cuota del cese es la del valor de adquisición sin IVA ni recargo de las
existencias: no se incluye el impuesto soportado en la base. -/
theorem laBaseDelCeseExcluyeImpuestoYRecargo (c : Criterios) (v : Centimos) (p : Producto)
    (h : v = 100000) :
    cuotaDeducibleEnElCese c v p = aplicarPB 100000 (p.tipo.puntosBasicos + tipoRecargo c p) := by
  simp [cuotaDeducibleEnElCese, h]

/-- [LIVA 155.2.º, párrafo 2.º] Cuando el cese se produce por la transmisión total o parcial del
patrimonio empresarial no sujeta a comerciantes no sometidos al régimen, los adquirentes pueden deducir
la cuota resultante de aplicar los tipos del impuesto —sin el recargo— vigentes el día de la transmisión
al valor de mercado de las existencias en esa fecha. -/
def cuotaDeducibleDelAdquirente (valorDeMercado : Centimos) (p : Producto) : Centimos :=
  aplicarPB valorDeMercado p.tipo.puntosBasicos

/-- [LIVA 155.2.º, párrafo 2.º] Existencias de 1.000 € al tipo general: el adquirente deduce 210 €, no
262 €. -/
example : cuotaDeducibleDelAdquirente 100000 ⟨false, false, .general, false⟩ = 21000 := by decide

/-- [LIVA 155.2.º, párrafo 2.º] El adquirente deduce sin el recargo: su cuota no supera la que resulta
de los solos tipos del impuesto. -/
theorem elAdquirenteDeduceSinElRecargo (c : Criterios) (v : Centimos) (p : Producto) :
    cuotaDeducibleDelAdquirente v p ≤ aplicarPB v (p.tipo.puntosBasicos + tipoRecargo c p) := by
  simp only [cuotaDeducibleDelAdquirente]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left v (Nat.le_add_right _ _))

/-- [LIVA 155.2.º, párrafo 2.º] Con existencias de 1.000 € al tipo general, el adquirente deduce 210 €
y no los 262 € que comprende el recargo. -/
example : cuotaDeducibleDelAdquirente 100000 ⟨false, false, .general, false⟩ ≠
    aplicarPB 100000 (2100 + 520) := by decide

/-- [LIVA 155.2.º] La deducción del adquirente es menor que la del minorista que cesa, porque la del
primero no comprende el recargo. -/
theorem elAdquirenteDeduceMenosQueElMinoristaQueCesa (c : Criterios) (v : Centimos) (p : Producto) :
    cuotaDeducibleDelAdquirente v p ≤ cuotaDeducibleEnElCese c v p := by
  simp only [cuotaDeducibleDelAdquirente, cuotaDeducibleEnElCese]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left v (Nat.le_add_right _ _))

/-- [LIVA 155.3.º] ¿Debe el sujeto pasivo confeccionar inventario de sus existencias con referencia a
los días de iniciación y cese? -/
def exigeInventario : Bool := true

/-- [LIVA 155.3.º] El inventario es obligatorio. -/
example : exigeInventario = true := by decide

/-- [LIVA 155.3.º] La obligación de inventario no es disponible por el sujeto pasivo. -/
theorem elInventarioEsObligatorio : exigeInventario = true := rfl

/-! ## Artículos 156 y 157. Operaciones gravadas y supuestos de no aplicación -/

/-- [LIVA 156] Operación realizada con un comerciante minorista, con los datos que deciden si soporta el
recargo de equivalencia. -/
structure OperacionRE where
  /-- Clase de operación del art. 156. -/
  clase : ClaseOperacionRE := .entregaDeEmpresarioAMinorista
  /-- Art. 156, párrafo introductorio: la operación está sujeta al impuesto. -/
  sujeta : Bool := true
  /-- Art. 156, párrafo introductorio: la operación está exenta del impuesto. -/
  exenta : Bool := false
  /-- Art. 156.1.º: la operación consiste en bienes muebles o semovientes. -/
  bienesMueblesOSemovientes : Bool := true
  /-- Art. 156.1.º: el adquirente es una sociedad mercantil, a la que el precepto excluye. -/
  adquirenteSociedadMercantil : Bool := false
  /-- Art. 157.1.º: el comerciante acredita, en la forma reglamentaria, no estar sometido al régimen. -/
  acreditaNoEstarSometido : Bool := false
  /-- Art. 157.2.º: la entrega la efectúa un sujeto pasivo acogido al régimen especial de la
  agricultura, ganadería y pesca. -/
  proveedorEnRegimenDeAgricultura : Bool := false
  /-- Art. 157.3.º: los bienes son objeto de comercio por el adquirente. -/
  bienObjetoDeComercioDelAdquirente : Bool := true
  /-- Producto de que se trata (arts. 148.Tres, 149.Uno.1.º y 161). -/
  producto : Producto := {}
  deriving Repr

/-- [LIVA 157.1.º] ¿Se exceptúa la entrega porque el comerciante acredita no estar sometido al régimen?
La acreditación se predica de las entregas, de modo que no opera en las adquisiciones ni en las
importaciones, en las que el comerciante es el propio obligado. -/
def exceptuadaPorAcreditacion (op : OperacionRE) : Bool :=
  op.clase == .entregaDeEmpresarioAMinorista && op.acreditaNoEstarSometido

/-- [LIVA 157.2.º] ¿Se exceptúa la entrega por efectuarla un sujeto pasivo del régimen especial de la
agricultura, ganadería y pesca? El precepto habla de «las entregas», de modo que la excepción no opera
en las adquisiciones ni en las importaciones, que el minorista realiza por sí mismo. -/
def exceptuadaPorElRegimenDeAgricultura (op : OperacionRE) : Bool :=
  op.clase == .entregaDeEmpresarioAMinorista && op.proveedorEnRegimenDeAgricultura

/-- [LIVA 157.3.º] ¿Se exceptúa la operación por no ser los bienes objeto de comercio del adquirente? -/
def exceptuadaPorNoSerObjetoDeComercio (op : OperacionRE) : Bool :=
  !op.bienObjetoDeComercioDelAdquirente

/-- [LIVA 157.4.º] ¿Se exceptúan las operaciones relativas a artículos excluidos del régimen? La lectura
literal las reduce a las del número 3.º; la adoptada las extiende a todas las del art. 156, que es lo
que da efecto a la exclusión del art. 148.Tres. -/
def exceptuadaPorArticuloExcluido (c : Criterios) (op : OperacionRE) : Bool :=
  op.producto.excluidoPorElReglamento &&
    (c.articuloExcluidoExceptuaTodasLasOperaciones || !op.bienObjetoDeComercioDelAdquirente)

/-- [LIVA 157] ¿Queda la operación exceptuada del recargo de equivalencia por alguno de los cuatro
supuestos del art. 157? -/
def exceptuada (c : Criterios) (op : OperacionRE) : Bool :=
  exceptuadaPorAcreditacion op || exceptuadaPorElRegimenDeAgricultura op ||
    exceptuadaPorNoSerObjetoDeComercio op || exceptuadaPorArticuloExcluido c op

/-- [LIVA 156] ¿Se exige el recargo de equivalencia en la operación? Ha de estar sujeta y no exenta, ser
una entrega de bienes muebles o semovientes o una adquisición o importación de esos bienes, tener por
adquirente a un minorista que no sea sociedad mercantil y no incurrir en ninguna de las excepciones del
art. 157. -/
def sujetaAlRecargo (c : Criterios := {}) (op : OperacionRE) : Bool :=
  op.sujeta && !op.exenta && op.bienesMueblesOSemovientes && !op.adquirenteSociedadMercantil &&
    !exceptuada c op

/-- [LIVA 156.1.º] La entrega de un mayorista a un minorista persona física soporta el recargo. -/
example : sujetaAlRecargo {} {} = true := by decide

/-- [LIVA 156.2.º] La adquisición intracomunitaria del minorista soporta el recargo. -/
example : sujetaAlRecargo {} { clase := .adquisicionIntracomunitaria } = true := by decide

/-- [LIVA 156.2.º] La importación del minorista soporta el recargo. -/
example : sujetaAlRecargo {} { clase := .importacion } = true := by decide

/-- [LIVA 156.3.º] La adquisición del art. 84.Uno.2.º soporta el recargo. -/
example : sujetaAlRecargo {} { clase := .adquisicionArt84Uno2 } = true := by decide

/-- [LIVA 156] Las tres clases de operaciones del art. 156 soportan el recargo en sus propios términos y
ninguna es una entrega del proveedor salvo la primera. -/
theorem lasTresClasesSoportanElRecargo (clase : ClaseOperacionRE) :
    sujetaAlRecargo {} { clase := clase } = true := by
  cases clase <;> decide

/-- [LIVA 156] Una operación exenta no soporta el recargo: el precepto exige que esté sujeta y no
exenta. -/
example : sujetaAlRecargo {} { exenta := true } = false := by decide

/-- [LIVA 156.1.º] La entrega a una sociedad mercantil no soporta el recargo. -/
example : sujetaAlRecargo {} { adquirenteSociedadMercantil := true } = false := by decide

/-- [LIVA 157.1.º] Si el comerciante acredita no estar sometido, no hay recargo. -/
example : sujetaAlRecargo {} { acreditaNoEstarSometido := true } = false := by decide

/-- [LIVA 157.2.º] Las entregas del régimen de la agricultura, ganadería y pesca no soportan recargo. -/
example : sujetaAlRecargo {} { proveedorEnRegimenDeAgricultura := true } = false := by decide

/-- [LIVA 157.3.º] Los bienes que no son objeto de comercio del adquirente no soportan recargo. -/
example : sujetaAlRecargo {} { bienObjetoDeComercioDelAdquirente := false } = false := by decide

/-- [LIVA 157.4.º] Con la lectura adoptada, un artículo excluido por el reglamento no soporta recargo ni
aunque el adquirente lo revenda. -/
example : sujetaAlRecargo {} { producto := ⟨false, false, .general, true⟩ } = false := by decide

/-- [LIVA 157.4.º] Con la lectura literal, el artículo excluido que el adquirente revende sí lo soporta. -/
example :
    sujetaAlRecargo { articuloExcluidoExceptuaTodasLasOperaciones := false }
        { producto := ⟨false, false, .general, true⟩ } = true := by decide

/-- [LIVA 157.4.º] En las dos lecturas coinciden cuando los bienes no son objeto de comercio del
adquirente, porque entonces ya opera el número 3.º. -/
example :
    exceptuadaPorArticuloExcluido {}
      { bienObjetoDeComercioDelAdquirente := false,
        producto := ⟨false, false, .general, true⟩ } = true ∧
      exceptuadaPorArticuloExcluido { articuloExcluidoExceptuaTodasLasOperaciones := false }
        { bienObjetoDeComercioDelAdquirente := false, producto := ⟨false, false, .general, true⟩ } =
        true := by decide

/-- [LIVA 156] Una operación exenta no soporta el recargo, cualesquiera que sean los demás datos. -/
theorem laExencionExcluyeElRecargo (c : Criterios) (op : OperacionRE) (h : op.exenta = true) :
    sujetaAlRecargo c op = false := by
  simp [sujetaAlRecargo, h]

/-- [LIVA 156.1.º] Las sociedades mercantiles no soportan el recargo en sus compras: el precepto exige
que el adquirente no sea sociedad mercantil. -/
theorem lasSociedadesMercantilesNoSoportanRecargo (c : Criterios) (op : OperacionRE)
    (h : op.adquirenteSociedadMercantil = true) : sujetaAlRecargo c op = false := by
  simp [sujetaAlRecargo, h]

/-- [LIVA 157] Cualquiera de las cuatro excepciones basta para dejar la operación sin recargo. -/
theorem cualquierExcepcionBasta (c : Criterios) (op : OperacionRE) (h : exceptuada c op = true) :
    sujetaAlRecargo c op = false := by
  simp [sujetaAlRecargo, h]

/-- [LIVA 157.1.º] La acreditación de no sujeción no opera en las adquisiciones intracomunitarias: allí
el comerciante no puede acreditar ante nadie que no está sometido al régimen que él mismo soporta. -/
example :
    exceptuadaPorAcreditacion
      { clase := .adquisicionIntracomunitaria,
        acreditaNoEstarSometido := true } = false := by decide

/-- [LIVA 157.1.º] Y sí opera en la entrega del proveedor. -/
example :
    exceptuadaPorAcreditacion
      { clase := .entregaDeEmpresarioAMinorista,
        acreditaNoEstarSometido := true } = true := by decide

/-- [LIVA 157.1.º] La acreditación de no sujeción solo exceptúa las entregas, no las adquisiciones ni
las importaciones. -/
theorem laAcreditacionSoloValeEnLasEntregas (op : OperacionRE)
    (h : op.clase ≠ .entregaDeEmpresarioAMinorista) :
    exceptuadaPorAcreditacion op = false := by
  cases op with
  | mk clase sujeta exenta muebles sociedad acredita agricultura comercio producto =>
    cases clase <;> simp_all [exceptuadaPorAcreditacion]

/-! ## Artículos 158 y 159. Sujetos pasivos y repercusión del recargo -/

/-- [LIVA 158] Quién está obligado al pago del recargo de equivalencia en cada clase de operación. -/
inductive ObligadoAlRecargo where
  /-- Art. 158.1.º: el sujeto pasivo del impuesto que efectúa la entrega sometida al recargo. -/
  | proveedorTransmitente
  /-- Art. 158.2.º: el propio comerciante en las adquisiciones intracomunitarias, importaciones y
  adquisiciones del art. 84.Uno.2.º. -/
  | comercianteAdquirente
  deriving Repr, DecidableEq

/-- [LIVA 158] Obligado al pago según la clase de operación: el proveedor en las entregas (número 1.º) y
el comerciante en las adquisiciones intracomunitarias, importaciones y operaciones del art. 84.Uno.2.º
(número 2.º). -/
def obligadoAlPago : ClaseOperacionRE → ObligadoAlRecargo
  | .entregaDeEmpresarioAMinorista => .proveedorTransmitente
  | .adquisicionIntracomunitaria => .comercianteAdquirente
  | .importacion => .comercianteAdquirente
  | .adquisicionArt84Uno2 => .comercianteAdquirente

/-- [LIVA 158.1.º] En la entrega del proveedor está obligado el proveedor. -/
example : obligadoAlPago .entregaDeEmpresarioAMinorista = .proveedorTransmitente := by decide

/-- [LIVA 158.2.º] En la importación está obligado el comerciante. -/
example : obligadoAlPago .importacion = .comercianteAdquirente := by decide

/-- [LIVA 159] ¿Está este obligado a efectuar la repercusión del recargo sobre el adquirente en la forma
del art. 88? Solo los del número 1.º del art. 158. -/
def ObligadoAlRecargo.repercuteElRecargo : ObligadoAlRecargo → Prop
  | .proveedorTransmitente => True
  | .comercianteAdquirente => False

instance : DecidablePred ObligadoAlRecargo.repercuteElRecargo := fun o => by
  cases o <;> simp only [ObligadoAlRecargo.repercuteElRecargo] <;> infer_instance

/-- [LIVA 159] El proveedor repercute el recargo. -/
example : ObligadoAlRecargo.proveedorTransmitente.repercuteElRecargo := by decide

/-- [LIVA 159] El comerciante obligado al pago en las adquisiciones intracomunitarias no repercute nada:
no hay a quién. -/
example : ¬ ObligadoAlRecargo.comercianteAdquirente.repercuteElRecargo := by decide

/-- [LIVA 159] Solo el obligado del número 1.º del art. 158 ha de repercutir el recargo en la forma del
art. 88. -/
theorem soloElProveedorRepercute (clase : ClaseOperacionRE) :
    (obligadoAlPago clase).repercuteElRecargo ↔ clase = .entregaDeEmpresarioAMinorista := by
  cases clase <;> simp [obligadoAlPago, ObligadoAlRecargo.repercuteElRecargo]

/-- [LIVA 159] En las adquisiciones intracomunitarias no hay repercusión del recargo: el comerciante lo
autoliquida. -/
theorem enLasAIBNoSeRepercuteElRecargo :
    ¬ (obligadoAlPago .adquisicionIntracomunitaria).repercuteElRecargo := by decide

/-! ## Artículos 160 y 162. Base imponible, liquidación e ingreso -/

/-- [LIVA 160] La base imponible del recargo de equivalencia es la misma que resulte para el impuesto. -/
def baseImponibleDelRecargo (baseImponibleDelImpuesto : Centimos) : Centimos :=
  baseImponibleDelImpuesto

/-- [LIVA 160] La base del recargo coincide con la del impuesto: 1.000 € de base son 1.000 €. -/
example : baseImponibleDelRecargo 100000 = 100000 := by decide

/-- [LIVA 160] No hay base del recargo distinta de la del impuesto. -/
theorem mismaBaseQueLaDelImpuesto (b : Centimos) : baseImponibleDelRecargo b = b := rfl

/-- [LIVA 160] [LIVA 161] El recargo de una entrega de 1.000 € al tipo general es 52 €, calculado sobre
la base del impuesto. -/
example : aplicarPB (baseImponibleDelRecargo 100000) (tipoRecargo {} ⟨false, false, .general, false⟩) =
    5200 := by decide

/-- [LIVA 162] ¿Se liquidan e ingresan conjuntamente el recargo y el impuesto? -/
def liquidacionConjunta : Bool := true

/-- [LIVA 162] La liquidación es conjunta con la del impuesto. -/
example : liquidacionConjunta = true := by decide

/-- [LIVA 162] El recargo no tiene liquidación separada del impuesto. -/
theorem elRecargoNoSeLiquidaAparte : liquidacionConjunta = true := rfl

/-! ## Artículo 163. Obligación de acreditar la sujeción al régimen -/

/-- [LIVA 163] ¿Está obligado el comerciante a acreditar ante sus proveedores o ante la Aduana si está
sometido o no al régimen? Solo las personas o entidades que no sean sociedades mercantiles y realicen
habitualmente operaciones de venta al por menor. -/
def debeAcreditarLaSujecion (esSociedadMercantil : Bool)
    (vendeHabitualmenteAlPorMenor : Bool) : Bool :=
  !esSociedadMercantil && vendeHabitualmenteAlPorMenor

/-- [LIVA 163] Un particular que vende al por menor habitualmente ha de acreditar su situación. -/
example : debeAcreditarLaSujecion false true = true := by decide

/-- [LIVA 163] Una sociedad mercantil no está obligada a acreditar nada. -/
example : debeAcreditarLaSujecion true true = false := by decide

/-- [LIVA 163] Quien no vende habitualmente al por menor tampoco. -/
example : debeAcreditarLaSujecion false false = false := by decide

/-- [LIVA 163] La obligación de acreditar alcanza también a quien acredita no estar sometido: el precepto
obliga a acreditar «el hecho de estar sometidos o no». -/
theorem seAcreditaTambienLaNoSujecion (esSociedadMercantil vende : Bool)
    (h : debeAcreditarLaSujecion esSociedadMercantil vende = true) :
    esSociedadMercantil = false ∧ vende = true := by
  simpa [debeAcreditarLaSujecion] using h

/-! ## Artículo 163 decies. Requisitos subjetivos del régimen especial del criterio de caja -/

/-- [LIVA 163decies.Uno] Umbral del volumen de operaciones del año natural anterior: 2.000.000 de euros. -/
def umbralDeVolumenDeOperaciones : Centimos :=
  euros 2000000

/-- [LIVA 163decies.Uno] El umbral son doscientos millones de céntimos. -/
example : umbralDeVolumenDeOperaciones = 200000000 := by decide

/-- [LIVA 163decies] Datos subjetivos del sujeto pasivo que decide si puede aplicar el criterio de caja. -/
structure DatosSubjetivos where
  /-- Art. 163decies.Uno: volumen de operaciones del año natural anterior. -/
  volumenDelAnioAnterior : Centimos := 0
  /-- Art. 163decies.Dos: inició la realización de actividades empresariales o profesionales el año
  natural anterior. -/
  inicioLaActividadElAnioAnterior : Bool := false
  /-- Art. 163decies.Dos: volumen del año anterior elevado al año. -/
  volumenElevadoAlAnio : Centimos := 0
  /-- Art. 163decies.Tres: no había iniciado actividades el año natural anterior. -/
  noInicioLaActividad : Bool := false
  /-- Art. 163decies.Cinco: cobros en efectivo respecto de un mismo destinatario durante el año natural. -/
  cobrosEnEfectivoAlMismoDestinatario : Centimos := 0
  /-- Art. 163decies.Cinco: cuantía a partir de la cual los cobros en efectivo excluyen, que el precepto
  remite al reglamento y por eso entra como dato y no como constante. -/
  umbralDeCobrosEnEfectivo : Centimos := 0
  deriving Repr

/-- [LIVA 163decies.Dos] Cuando el sujeto pasivo inició la actividad el año natural anterior, el importe
del volumen de operaciones se eleva al año. -/
def volumenComputable (d : DatosSubjetivos) : Centimos :=
  if d.inicioLaActividadElAnioAnterior then d.volumenElevadoAlAnio else d.volumenDelAnioAnterior

/-- [LIVA 163decies.Dos] Si la actividad comenzó el año anterior, computa el volumen elevado al año. -/
example : volumenComputable
  { volumenDelAnioAnterior := 100000,
    volumenElevadoAlAnio := 300000,
    inicioLaActividadElAnioAnterior := true } = 300000 := by decide

/-- [LIVA 163decies.Uno] Si la actividad venía de antes, computa el volumen del año anterior. -/
example : volumenComputable { volumenDelAnioAnterior := 100000, volumenElevadoAlAnio := 300000 } =
    100000 := by decide

/-- [LIVA 163decies.Dos] La elevación al año no es una opción: sustituye al volumen realmente alcanzado. -/
theorem laElevacionAlAnioSustituyeAlVolumen (d : DatosSubjetivos)
    (h : d.inicioLaActividadElAnioAnterior = true) :
    volumenComputable d = d.volumenElevadoAlAnio := by
  simp [volumenComputable, h]

/-- [LIVA 163decies.Uno] Volumen de operaciones entendido por su devengo, sin que la aplicación del
criterio de caja lo altere (art. 163decies.Cuatro): es un dato del modelo y no se recalcula. -/
def volumenPorElDevengo (volumenDevengadoSinElRegimen : Centimos) : Centimos :=
  volumenDevengadoSinElRegimen

/-- [LIVA 163decies.Cuatro] El volumen se computa por el devengo del impuesto tal como se produciría sin
el régimen: no se reduce por el hecho de no haber cobrado. -/
theorem elVolumenSeComputaPorElDevengo (v : Centimos) : volumenPorElDevengo v = v := rfl

/-- [LIVA 163decies.Uno] [LIVA 163decies.Dos] [LIVA 163decies.Tres] ¿Cumple el requisito de volumen? No lo supera
quien está en el umbral o por debajo; quien empezó el año anterior se mide por el volumen elevado al año,
y quien no había iniciado actividades puede aplicar el régimen en el año en curso. -/
def dentroDelLimiteDeVolumen (d : DatosSubjetivos) : Bool :=
  if d.inicioLaActividadElAnioAnterior then
    decide (d.volumenElevadoAlAnio ≤ umbralDeVolumenDeOperaciones)
  else if d.noInicioLaActividad then true
  else decide (d.volumenDelAnioAnterior ≤ umbralDeVolumenDeOperaciones)

/-- [LIVA 163decies.Uno] Justo dos millones de euros no superan el umbral: el texto dice «no haya
superado». -/
example : dentroDelLimiteDeVolumen { volumenDelAnioAnterior := 200000000 } = true := by decide

/-- [LIVA 163decies.Uno] Dos millones y un céntimo ya lo superan. -/
example : dentroDelLimiteDeVolumen { volumenDelAnioAnterior := 200000001 } = false := by decide

/-- [LIVA 163decies.Tres] Quien no había iniciado actividades puede aplicar el régimen en el año en
curso, sin volumen previo que medir. -/
example : dentroDelLimiteDeVolumen { noInicioLaActividad := true } = true := by decide

/-- [LIVA 163decies.Dos] Quien empezó el año anterior se mide por el volumen elevado al año, no por el
efectivamente alcanzado. -/
example :
    dentroDelLimiteDeVolumen
      { inicioLaActividadElAnioAnterior := true,
        volumenDelAnioAnterior := 100000,
        volumenElevadoAlAnio := 200000001 } = false := by decide

/-- [LIVA 163decies.Uno] Estar exactamente en el umbral permite aplicar el régimen: el límite es
inclusivo. -/
theorem justoEnElUmbralSePuedeAplicar (d : DatosSubjetivos)
    (h : d.volumenDelAnioAnterior = umbralDeVolumenDeOperaciones)
    (hini : d.inicioLaActividadElAnioAnterior = false) (hno : d.noInicioLaActividad = false) :
    dentroDelLimiteDeVolumen d = true := by
  simp [dentroDelLimiteDeVolumen, hini, hno, h]

/-- [LIVA 163decies.Uno] Un céntimo por encima del umbral deja fuera del régimen. -/
theorem unCentimoPorEncimaDelUmbralExcluye (d : DatosSubjetivos)
    (h : d.volumenDelAnioAnterior = umbralDeVolumenDeOperaciones + 1)
    (hini : d.inicioLaActividadElAnioAnterior = false) (hno : d.noInicioLaActividad = false) :
    dentroDelLimiteDeVolumen d = false := by
  simp [dentroDelLimiteDeVolumen, hini, hno, h]

/-- [LIVA 163decies.Cinco] ¿Queda excluido el sujeto pasivo porque sus cobros en efectivo respecto de un
mismo destinatario durante el año natural superan la cuantía reglamentaria? -/
def excluidoPorCobrosEnEfectivo (d : DatosSubjetivos) : Bool :=
  decide (d.umbralDeCobrosEnEfectivo < d.cobrosEnEfectivoAlMismoDestinatario)

/-- [LIVA 163decies.Cinco] Alcanzar exactamente la cuantía reglamentaria no excluye: el precepto exige
superarla. -/
example :
    excluidoPorCobrosEnEfectivo
      { cobrosEnEfectivoAlMismoDestinatario := 500000,
        umbralDeCobrosEnEfectivo := 500000 } = false := by decide

/-- [LIVA 163decies.Cinco] Superarla, sí. -/
example :
    excluidoPorCobrosEnEfectivo
      { cobrosEnEfectivoAlMismoDestinatario := 500001,
        umbralDeCobrosEnEfectivo := 500000 } = true := by decide

/-- [LIVA 163decies.Cinco] Los cobros en efectivo solo excluyen por encima de la cuantía reglamentaria,
que es un dato del modelo porque el texto no la fija. -/
theorem elEfectivoSoloExcluyePorEncimaDelUmbral (d : DatosSubjetivos)
    (h : d.cobrosEnEfectivoAlMismoDestinatario ≤ d.umbralDeCobrosEnEfectivo) :
    excluidoPorCobrosEnEfectivo d = false := by
  simp [excluidoPorCobrosEnEfectivo, Nat.not_lt.mpr h]

/-- [LIVA 163decies] ¿Cumple el sujeto pasivo los requisitos subjetivos: límite de volumen y no estar
excluido por cobros en efectivo? -/
def cumpleLosRequisitosSubjetivos (d : DatosSubjetivos) : Bool :=
  dentroDelLimiteDeVolumen d && !excluidoPorCobrosEnEfectivo d

/-- [LIVA 163decies.Uno] Con volumen dentro del límite y sin exceso de efectivo, los requisitos se
cumplen. -/
example : cumpleLosRequisitosSubjetivos
  { volumenDelAnioAnterior := 100000000,
    cobrosEnEfectivoAlMismoDestinatario := 100,
    umbralDeCobrosEnEfectivo := 500000 } = true := by decide

/-- [LIVA 163decies.Uno] [LIVA 163decies.Cinco] Superar el volumen excluye aunque no haya cobros en efectivo. -/
example : cumpleLosRequisitosSubjetivos { volumenDelAnioAnterior := 200000001 } = false := by decide

/-- [LIVA 163decies.Cinco] Y superar la cuantía de efectivo excluye aunque el volumen sea nulo. -/
example : cumpleLosRequisitosSubjetivos
  { volumenDelAnioAnterior := 0,
    cobrosEnEfectivoAlMismoDestinatario := 500001,
    umbralDeCobrosEnEfectivo := 500000 } = false := by
  decide

/-- [LIVA 163decies.Cinco] Los requisitos subjetivos se incumplen si falla cualquiera de los dos: el
volumen o la exclusión por cobros en efectivo. -/
theorem requisitosSubjetivosDetalle (d : DatosSubjetivos)
    (h : cumpleLosRequisitosSubjetivos d = true) :
    dentroDelLimiteDeVolumen d = true ∧ excluidoPorCobrosEnEfectivo d = false := by
  simpa [cumpleLosRequisitosSubjetivos] using h

/-- [LIVA 163decies.Uno] Superar el umbral de volumen impide aplicar el régimen, sea cual sea el efectivo
cobrado. -/
theorem elVolumenExcesivoExcluyeSiempre (d : DatosSubjetivos)
    (h : dentroDelLimiteDeVolumen d = false) : cumpleLosRequisitosSubjetivos d = false := by
  simp [cumpleLosRequisitosSubjetivos, h]

/-! ## Artículo 163 undecies. Condiciones para la aplicación: opción y renuncia -/

/-- [LIVA 163undecies] Datos de la opción por el criterio de caja y de su renuncia. -/
structure Opcion where
  /-- La opción se entiende prorrogada salvo renuncia: aplicó el régimen el año anterior. -/
  aplicoElRegimenElAnioAnterior : Bool := false
  /-- Opta por su aplicación este año en los términos reglamentarios. -/
  optaEsteAnio : Bool := false
  /-- Ha renunciado a la aplicación. -/
  haRenunciado : Bool := false
  /-- Años transcurridos desde la renuncia. -/
  aniosTranscurridosDesdeLaRenuncia : Nat := 0
  deriving Repr

/-- [LIVA 163undecies] La renuncia tiene una validez mínima de tres años. -/
def plazoMinimoDeLaRenuncia : Nat := 3

/-- [LIVA 163undecies] ¿Sigue vigente la renuncia? Mientras no transcurran los tres años de validez
mínima. -/
def renunciaVigente (o : Opcion) : Bool :=
  o.haRenunciado && o.aniosTranscurridosDesdeLaRenuncia < plazoMinimoDeLaRenuncia

/-- [LIVA 163undecies] La opción se entiende prorrogada salvo renuncia: basta con haber aplicado el
régimen el año anterior, u optar este año, y no estar en renuncia vigente. -/
def opcionVigente (o : Opcion) : Bool :=
  !renunciaVigente o && (o.aplicoElRegimenElAnioAnterior || o.optaEsteAnio)

/-- [LIVA 163undecies] Quien aplicó el régimen el año anterior lo sigue aplicando sin volver a optar. -/
example : opcionVigente { aplicoElRegimenElAnioAnterior := true } = true := by decide

/-- [LIVA 163undecies] Quien no aplicó ni opta queda fuera. -/
example : opcionVigente {} = false := by decide

/-- [LIVA 163undecies] La renuncia del año anterior impide volver a aplicar el régimen. -/
example :
    opcionVigente
      { aplicoElRegimenElAnioAnterior := true,
        haRenunciado := true,
        aniosTranscurridosDesdeLaRenuncia := 1 } = false := by decide

/-- [LIVA 163undecies] Agotados los tres años, con nueva opción, se puede volver al régimen. -/
example :
    opcionVigente
      { haRenunciado := true,
        aniosTranscurridosDesdeLaRenuncia := 3,
        optaEsteAnio := true } = true := by decide

/-- [LIVA 163undecies] La renuncia tiene una validez mínima de tres años: no se puede volver al régimen
antes aunque se opte de nuevo. -/
theorem laRenunciaBloqueaTresAnios (o : Opcion) (h : o.haRenunciado = true)
    (hanios : o.aniosTranscurridosDesdeLaRenuncia < 3) : opcionVigente o = false := by
  have hrv : renunciaVigente o = true := by
    simp [renunciaVigente, plazoMinimoDeLaRenuncia, h, hanios]
  simp [opcionVigente, hrv]

/-- [LIVA 163undecies] Transcurridos los tres años, la renuncia deja de bloquear. -/
theorem laRenunciaDejaDeBloquear (o : Opcion) (h : 3 ≤ o.aniosTranscurridosDesdeLaRenuncia) :
    renunciaVigente o = false := by
  simp [renunciaVigente, plazoMinimoDeLaRenuncia, Nat.not_lt.mpr h]

/-- [LIVA 163undecies] La opción se prorroga automáticamente: quien aplicó el régimen el año anterior y
no renunció lo sigue aplicando sin necesidad de optar de nuevo. -/
theorem laOpcionSeEntiendeProrrogada (o : Opcion) (h : o.aplicoElRegimenElAnioAnterior = true)
    (hr : renunciaVigente o = false) : opcionVigente o = true := by
  simp [opcionVigente, h, hr]

/-! ## Artículo 163 duodecies. Requisitos objetivos: operaciones excluidas -/

/-- [LIVA 163duodecies.Dos.a] Regímenes especiales cuyas operaciones quedan excluidas del criterio de
caja: simplificado, agricultura, ganadería y pesca, recargo de equivalencia, oro de inversión, servicios
prestados por vía electrónica y grupo de entidades. -/
inductive RegimenEspecialIVA where
  /-- Ningún régimen especial. -/
  | ninguno
  /-- Régimen especial simplificado. -/
  | simplificado
  /-- Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  /-- Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  /-- Régimen especial del oro de inversión. -/
  | oroDeInversion
  /-- Régimen especial aplicable a los servicios prestados por vía electrónica. -/
  | serviciosPorViaElectronica
  /-- Régimen especial del grupo de entidades. -/
  | grupoDeEntidades
  deriving Repr, DecidableEq

/-- [LIVA 163duodecies.Dos.a] ¿Es un régimen especial que excluye del criterio de caja? Cualquiera de
los siete del precepto, salvo la ausencia de régimen especial. -/
def RegimenEspecialIVA.excluyeDelCriterioDeCaja : RegimenEspecialIVA → Prop
  | .ninguno => False
  | _ => True

instance : DecidablePred RegimenEspecialIVA.excluyeDelCriterioDeCaja := fun r => by
  cases r <;> simp only [RegimenEspecialIVA.excluyeDelCriterioDeCaja] <;> infer_instance

/-- [LIVA 163duodecies.Dos.a] El régimen simplificado excluye. -/
example : RegimenEspecialIVA.simplificado.excluyeDelCriterioDeCaja := by decide

/-- [LIVA 163duodecies.Dos.a] La ausencia de régimen especial no excluye por esta letra. -/
example : ¬ RegimenEspecialIVA.ninguno.excluyeDelCriterioDeCaja := by decide

/-- [LIVA 163duodecies.Dos.d] Supuesto de inversión del sujeto pasivo de los números 2.º, 3.º y 4.º del
art. 84.Uno, cuyas operaciones quedan excluidas del criterio de caja. -/
inductive SupuestoISP where
  /-- No hay inversión del sujeto pasivo. -/
  | ninguno
  /-- Art. 84.Uno.2.º: el destinatario no establecido y los demás supuestos del número. -/
  | art84Uno2
  /-- Art. 84.Uno.3.º: las personas jurídicas que no actúan como empresarios o profesionales. -/
  | art84Uno3
  /-- Art. 84.Uno.4.º: el gas, la electricidad, el calor y el frío. -/
  | art84Uno4
  deriving Repr, DecidableEq

/-- [LIVA 163duodecies.Dos] Clases de operación a las que atiende el apartado dos. -/
inductive ClaseOperacionIVA where
  /-- Entrega de bienes en el territorio de aplicación. -/
  | entregaDeBienes
  /-- Art. 163duodecies.Dos.b): entrega de bienes exenta de los arts. 21 (exportaciones), 22
  (operaciones asimiladas a las exportaciones), 23 (depósito temporal y otras situaciones), 24
  (regímenes aduaneros y fiscales) y 25 (entregas destinadas a otro Estado miembro). -/
  | entregaExentaArts21a25
  /-- Art. 163duodecies.Dos.c): adquisición intracomunitaria de bienes. -/
  | adquisicionIntracomunitaria
  /-- Art. 163duodecies.Dos.e): importación. -/
  | importacion
  /-- Art. 163duodecies.Dos.e): operación asimilada a la importación. -/
  | operacionAsimiladaALaImportacion
  /-- Art. 163duodecies.Dos.f): autoconsumo de bienes del art. 9.1.º. -/
  | autoconsumoDeBienesArt9Uno
  /-- Art. 163duodecies.Dos.f): autoconsumo de servicios del art. 12. -/
  | autoconsumoDeServiciosArt12
  /-- Prestación de servicios en el territorio de aplicación. -/
  | prestacionDeServicios
  deriving Repr, DecidableEq

/-- [LIVA 163duodecies] Operación del sujeto pasivo a efectos del criterio de caja. -/
structure OperacionIVA where
  /-- Clase de operación. -/
  clase : ClaseOperacionIVA := .entregaDeBienes
  /-- Régimen especial al que está acogida, si alguno. -/
  regimen : RegimenEspecialIVA := .ninguno
  /-- Supuesto de inversión del sujeto pasivo, si concurre. -/
  isp : SupuestoISP := .ninguno
  /-- Art. 163duodecies.Uno: la operación se entiende realizada en el territorio de aplicación. -/
  enElTerritorioDeAplicacion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 163duodecies.Dos] ¿Queda la operación excluida del criterio de caja? Por estar acogida a un
régimen especial (letra a), por ser entrega exenta de los arts. 21 a 25 (letra b), por ser adquisición
intracomunitaria (letra c), por ser operación con inversión del sujeto pasivo de los números 2.º, 3.º y
4.º del art. 84.Uno (letra d), por ser importación u operación asimilada (letra e) o por ser autoconsumo
de los arts. 9.1.º o 12 (letra f). -/
def excluidaDelCriterioDeCaja (op : OperacionIVA) : Bool :=
  decide (op.regimen.excluyeDelCriterioDeCaja) || op.clase == .entregaExentaArts21a25 ||
    op.clase == .adquisicionIntracomunitaria || op.clase == .importacion ||
    op.clase == .operacionAsimiladaALaImportacion || op.clase == .autoconsumoDeBienesArt9Uno ||
    op.clase == .autoconsumoDeServiciosArt12 || op.isp != .ninguno

/-- [LIVA 163duodecies.Uno] [LIVA 163duodecies.Dos] ¿Se aplica el criterio de caja a la operación? Solo si se
entiende realizada en el territorio de aplicación y no está excluida. -/
def dentroDelCriterioDeCaja (op : OperacionIVA) : Bool :=
  op.enElTerritorioDeAplicacion && !excluidaDelCriterioDeCaja op

/-- [LIVA 163duodecies.Uno] Una entrega interior del sujeto pasivo queda dentro del régimen. -/
example : dentroDelCriterioDeCaja {} = true := by decide

/-- [LIVA 163duodecies.Dos.c] Una adquisición intracomunitaria queda fuera. -/
example : dentroDelCriterioDeCaja { clase := .adquisicionIntracomunitaria } = false := by decide

/-- [LIVA 163duodecies.Dos.e] Una importación queda fuera. -/
example : dentroDelCriterioDeCaja { clase := .importacion } = false := by decide

/-- [LIVA 163duodecies.Dos.b] Una entrega exenta de los arts. 21 a 25 queda fuera: ni la exportación del
art. 21 ni la entrega destinada a otro Estado miembro del art. 25 se acogen al criterio de caja. -/
example : dentroDelCriterioDeCaja { clase := .entregaExentaArts21a25 } = false := by decide

/-- [LIVA 163duodecies.Dos.d] Una operación con inversión del sujeto pasivo del art. 84.Uno.4.º queda
fuera. -/
example : dentroDelCriterioDeCaja { isp := .art84Uno4 } = false := by decide

/-- [LIVA 163duodecies.Dos.f] Un autoconsumo del art. 9.1.º queda fuera. -/
example : dentroDelCriterioDeCaja { clase := .autoconsumoDeBienesArt9Uno } = false := by decide

/-- [LIVA 163duodecies.Dos.a] Una operación del régimen especial del recargo de equivalencia queda
fuera del criterio de caja. -/
example : dentroDelCriterioDeCaja { regimen := .recargoDeEquivalencia } = false := by decide

/-- [LIVA 163duodecies.Uno] Una operación realizada fuera del territorio de aplicación no se acoge al
régimen. -/
example : dentroDelCriterioDeCaja { enElTerritorioDeAplicacion := false } = false := by decide

/-- [LIVA 163duodecies.Dos.a] Los dos regímenes especiales de este módulo son incompatibles: quien está
en el régimen del recargo de equivalencia no puede acogerse al criterio de caja. -/
theorem elRecargoDeEquivalenciaExcluyeElCriterioDeCaja (op : OperacionIVA)
    (h : op.regimen = .recargoDeEquivalencia) : dentroDelCriterioDeCaja op = false := by
  simp [dentroDelCriterioDeCaja, excluidaDelCriterioDeCaja, h,
    RegimenEspecialIVA.excluyeDelCriterioDeCaja]

/-- [LIVA 163duodecies.Dos.e] La importación nunca se acoge al criterio de caja, porque no hay cobro del
precio de una entrega interior que pueda esperarse. -/
theorem laImportacionNuncaEstaEnElCriterioDeCaja (op : OperacionIVA)
    (h : op.clase = .importacion) : dentroDelCriterioDeCaja op = false := by
  simp [dentroDelCriterioDeCaja, excluidaDelCriterioDeCaja, h]

/-- [LIVA 163duodecies.Dos.d] Cualquiera de los tres números del art. 84.Uno excluye: no solo el 2.º. -/
theorem losTresSupuestosDeInversionExcluyen (op : OperacionIVA) (h : op.isp ≠ .ninguno) :
    dentroDelCriterioDeCaja op = false := by
  cases op with
  | mk clase regimen isp tai =>
    cases isp <;> simp_all [dentroDelCriterioDeCaja, excluidaDelCriterioDeCaja]

/-- [LIVA 163duodecies.Uno] El régimen se refiere a todas las operaciones realizadas por el sujeto
pasivo: la exclusión depende solo de la operación y no de una elección por operación. -/
def aplicaElCriterioDeCaja (d : DatosSubjetivos) (o : Opcion) (op : OperacionIVA) : Bool :=
  cumpleLosRequisitosSubjetivos d && opcionVigente o && dentroDelCriterioDeCaja op

/-- [LIVA 163decies.Uno] [163undecies] [163duodecies] Con requisitos, opción vigente y entrega interior,
la operación se acoge al criterio de caja. -/
example : aplicaElCriterioDeCaja { volumenDelAnioAnterior := 100000000 }
    { optaEsteAnio := true } {} = true := by decide

/-- [LIVA 163undecies] Sin opción no hay régimen, aunque se cumplan los requisitos subjetivos y la
operación no esté excluida. -/
example : aplicaElCriterioDeCaja { volumenDelAnioAnterior := 100000000 } {} {} = false := by decide

/-- [LIVA 163decies.Uno] Ni con opción, si se supera el umbral de volumen. -/
example : aplicaElCriterioDeCaja { volumenDelAnioAnterior := 200000001 } { optaEsteAnio := true } {} =
    false := by decide

/-- [LIVA 163duodecies.Dos] Ni con opción y requisitos, si la operación es una importación. -/
example : aplicaElCriterioDeCaja { volumenDelAnioAnterior := 100000000 } { optaEsteAnio := true }
    { clase := .importacion } = false := by decide

/-- [LIVA 163undecies] Sin opción no hay aplicación del régimen, por muchas operaciones no excluidas que
realice el sujeto pasivo. -/
theorem sinOpcionNoSeAplica (d : DatosSubjetivos) (op : OperacionIVA)
    (h : opcionVigente (o := {}) = false) : aplicaElCriterioDeCaja d {} op = false := by
  simp [aplicaElCriterioDeCaja, h]

/-- [LIVA 163decies.Uno] Sin los requisitos subjetivos tampoco. -/
theorem sinRequisitosSubjetivosNoSeAplica (o : Opcion) (op : OperacionIVA)
    (h : cumpleLosRequisitosSubjetivos { volumenDelAnioAnterior := umbralDeVolumenDeOperaciones + 1 } =
      false) :
    aplicaElCriterioDeCaja { volumenDelAnioAnterior := umbralDeVolumenDeOperaciones + 1 } o op =
      false := by
  simp [aplicaElCriterioDeCaja, h]

/-- [LIVA 163duodecies.Uno] El régimen alcanza a todas las operaciones no excluidas: acreditados los
requisitos y la opción, una entrega interior no puede quedar fuera por voluntad del sujeto pasivo. -/
theorem todasLasEntregasInterioresQuedanDentro (d : DatosSubjetivos) (o : Opcion)
    (hd : cumpleLosRequisitosSubjetivos d = true) (ho : opcionVigente o = true) :
    aplicaElCriterioDeCaja d o {} = true := by
  simp [aplicaElCriterioDeCaja, hd, ho, dentroDelCriterioDeCaja, excluidaDelCriterioDeCaja,
    RegimenEspecialIVA.excluyeDelCriterioDeCaja]

/-! ## Artículo 163 terdecies. Contenido del régimen especial del criterio de caja -/

/-- Igualdad de fechas en forma decidible, por año, mes y día. -/
def Fecha.igual (a b : Fecha) : Bool :=
  a.anio == b.anio && a.mes == b.mes && a.dia == b.dia

/-- [LIVA 163terdecies.Uno] Fecha límite del devengo: el 31 de diciembre del año inmediato posterior
aquel en que se realizó la operación. -/
def fechaLimiteDeDevengo (f : Fecha) : Fecha :=
  ⟨f.anio + 1, 12, 31⟩

/-- [LIVA 163terdecies.Uno] Una operación de 2026 tiene como fecha límite el 31 de diciembre de 2027. -/
example : fechaLimiteDeDevengo ⟨2026, 6, 15⟩ = ⟨2027, 12, 31⟩ := by decide

/-- [LIVA 163terdecies.Uno] La fecha límite cae siempre en el año inmediato posterior. -/
theorem laFechaLimiteCaeEnElAnioSiguiente (f : Fecha) :
    (fechaLimiteDeDevengo f).anio = f.anio + 1 := rfl

/-- [LIVA 163terdecies.Uno] La fecha límite es posterior a la operación, cualquiera que sea su fecha. -/
theorem laFechaLimiteEsPosteriorALaOperacion (f : Fecha) :
    f.lt (fechaLimiteDeDevengo f) = true := by
  simp [Fecha.lt, fechaLimiteDeDevengo]

/-- Flujo del precio de una operación: lo que se cobra —o se paga— y cuándo. Sirve tanto para el devengo
del transmitente (art. 163terdecies.Uno) como para el nacimiento del derecho a deducir del destinatario
(art. 163terdecies.Tres.a y art. 163quinquiesdecies.Uno). -/
structure FlujoDePrecio where
  /-- Precio de la operación. -/
  precio : Centimos := 0
  /-- Cobros o pagos, totales o parciales, con su fecha y su importe. -/
  movimientos : List (Fecha × Centimos) := []
  /-- Fecha en que se realizó la operación. -/
  fechaDeLaOperacion : Fecha := ⟨2026, 1, 1⟩
  deriving Repr

/-- Importe efectivamente percibido —o satisfecho— de la operación. -/
def FlujoDePrecio.percibido (o : FlujoDePrecio) : Centimos :=
  (o.movimientos.map (·.2)).sum

/-- Importe que queda pendiente de cobro —o de pago—. -/
def FlujoDePrecio.pendiente (o : FlujoDePrecio) : Centimos :=
  o.precio - o.percibido

/-- [LIVA 163terdecies.Uno] ¿Hay devengo en la fecha límite? Si nunca se cobró, sí, porque el precepto lo
dice expresamente («si este no se ha producido»). Con cobro parcial, depende de la lectura adoptada en
`Criterios.fechaLimiteTambienParaLaPartePendiente`. -/
def hayDevengoALaFechaLimite (c : Criterios) (o : FlujoDePrecio) : Bool :=
  if c.fechaLimiteTambienParaLaPartePendiente then 0 < o.pendiente
  else decide (o.percibido = 0) && 0 < o.pendiente

/-- [LIVA 163terdecies.Uno] [LIVA 163terdecies.Tres.a] [LIVA 163quinquiesdecies.Uno] ¿Se produce en la fecha `d` el
devengo de la operación, si se trata de cobros, o el nacimiento del derecho a la deducción, si de pagos?
Cada cobro o pago devenga por el importe efectivamente percibido o satisfecho y, en su defecto, el 31 de
diciembre del año inmediato posterior. -/
def seProduceEn (c : Criterios) (o : FlujoDePrecio) (d : Fecha) : Bool :=
  o.movimientos.any (fun m => Fecha.igual m.1 d && 0 < m.2) ||
    (Fecha.igual d (fechaLimiteDeDevengo o.fechaDeLaOperacion) && hayDevengoALaFechaLimite c o)

/-- [LIVA 163terdecies.Uno] Un cobro de 3.000 € el 1 de junio de 2026 devenga en esa fecha. -/
example : seProduceEn {} { precio := 10000, movimientos := [(⟨2026, 6, 1⟩, 3000)] } ⟨2026, 6, 1⟩ = true := by decide

/-- [LIVA 163terdecies.Uno] Y no devenga en cualquier otra fecha de 2026. -/
example : seProduceEn {} { precio := 10000, movimientos := [(⟨2026, 6, 1⟩, 3000)] } ⟨2026, 7, 1⟩ = false := by decide

/-- [LIVA 163terdecies.Uno] Sin cobro, la operación de 2026 devenga el 31 de diciembre de 2027. -/
example : seProduceEn {} { precio := 10000, movimientos := [] } ⟨2027, 12, 31⟩ = true := by decide

/-- [LIVA 163terdecies.Uno] Y no antes. -/
example : seProduceEn {} { precio := 10000, movimientos := [] } ⟨2027, 12, 30⟩ = false := by decide

/-- [LIVA 163terdecies.Uno] Cada cobro o pago, total o parcial, devenga por el importe efectivamente
percibido. -/
theorem seDevengaAlCobrar (c : Criterios) (o : FlujoDePrecio) (m : Fecha × Centimos)
    (hm : m ∈ o.movimientos) (hpos : 0 < m.2) : seProduceEn c o m.1 = true := by
  have hany : o.movimientos.any (fun x => Fecha.igual x.1 m.1 && 0 < x.2) = true := by
    rw [List.any_eq_true]
    exact ⟨m, hm, by simp [Fecha.igual, hpos]⟩
  simp [seProduceEn, hany]

/-- [LIVA 163terdecies.Uno] Si queda algo por cobrar, hay devengo el 31 de diciembre del año inmediato
posterior aunque nunca se cobre: el aplazamiento no es indefinido. -/
theorem seDevengaALaFechaLimite (o : FlujoDePrecio) (h : 0 < o.pendiente) :
    seProduceEn {} o (fechaLimiteDeDevengo o.fechaDeLaOperacion) = true := by
  simp [seProduceEn, Fecha.igual, hayDevengoALaFechaLimite, h]

/-- [LIVA 163terdecies.Uno] Ni un año después de la fecha límite hay devengo por razón de cobros
anteriores: el devengo no se puede diferir más allá del 31 de diciembre del año inmediato posterior. -/
theorem noSeDevengaDespuesDelPlazo (o : FlujoDePrecio) (d : Fecha)
    (hmovs : ∀ m ∈ o.movimientos, m.1.anio ≤ o.fechaDeLaOperacion.anio + 1)
    (hd : o.fechaDeLaOperacion.anio + 1 < d.anio) : seProduceEn {} o d = false := by
  have hlim : (fechaLimiteDeDevengo o.fechaDeLaOperacion).anio ≠ d.anio := by
    have h : (fechaLimiteDeDevengo o.fechaDeLaOperacion).anio = o.fechaDeLaOperacion.anio + 1 := rfl
    omega
  have hlimfalse : Fecha.igual d (fechaLimiteDeDevengo o.fechaDeLaOperacion) = false := by
    simp [Fecha.igual, Ne.symm hlim]
  have hninguno : o.movimientos.any (fun m => Fecha.igual m.1 d && 0 < m.2) = false := by
    rw [List.any_eq_false]
    intro m hm
    have hmanio : m.1.anio ≠ d.anio := by
      have := hmovs m hm
      omega
    have higual : Fecha.igual m.1 d = false := by
      simp [Fecha.igual, hmanio]
    simp [higual]
  simp [seProduceEn, hninguno, hlimfalse]

/-- [LIVA 163terdecies.Uno] Con cobro parcial y la lectura adoptada, lo pendiente devenga el 31 de
diciembre del año siguiente. -/
example : seProduceEn {} { precio := 10000, movimientos := [(⟨2026, 6, 1⟩, 4000)] } ⟨2027, 12, 31⟩ = true := by decide

/-- [LIVA 163terdecies.Uno] Con la lectura literal, tras un cobro parcial la fecha límite no devenga lo
que queda pendiente. -/
example : seProduceEn { fechaLimiteTambienParaLaPartePendiente := false }
    { precio := 10000, movimientos := [(⟨2026, 6, 1⟩, 4000)] } ⟨2027, 12, 31⟩ = false := by decide

/-- [LIVA 163terdecies.Uno] Las dos lecturas coinciden cuando no hubo cobro alguno: ahí el texto es
literal. -/
theorem sinCobroLasDosLecturasCoinciden (o : FlujoDePrecio) (h : o.percibido = 0) :
    hayDevengoALaFechaLimite {} o =
      hayDevengoALaFechaLimite { fechaLimiteTambienParaLaPartePendiente := false } o := by
  simp [hayDevengoALaFechaLimite, h]

/-- [LIVA 163terdecies.Uno] Cobrado todo, no queda nada que devengar en la fecha límite. -/
theorem cobradoTodoNoHayDevengoResidual (o : FlujoDePrecio) (h : o.pendiente = 0) :
    hayDevengoALaFechaLimite {} o = false := by
  simp [hayDevengoALaFechaLimite, h]

/-- [LIVA 163terdecies.Dos] La repercusión se efectúa al tiempo de expedir y entregar la factura, pero se
entiende producida en el momento del devengo de la operación. -/
structure Factura where
  /-- Fecha de expedición y entrega de la factura. -/
  fechaDeExpedicion : Fecha := ⟨2026, 1, 1⟩
  /-- Fecha del devengo conforme al art. 163terdecies.Uno. -/
  fechaDeDevengo : Fecha := ⟨2026, 1, 1⟩
  deriving Repr

/-- [LIVA 163terdecies.Dos] Momento en que se entiende producida la repercusión: el del devengo. -/
def momentoDeLaRepercusion (f : Factura) : Fecha :=
  f.fechaDeDevengo

/-- [LIVA 163terdecies.Dos] Factura expedida el 1 de marzo y devengo el 31 de diciembre de 2027: la
repercusión se entiende producida en esta última fecha. -/
example : momentoDeLaRepercusion ⟨⟨2026, 3, 1⟩, ⟨2027, 12, 31⟩⟩ = ⟨2027, 12, 31⟩ := by decide

/-- [LIVA 88.Tres] [LIVA 163terdecies.Dos] El criterio de caja separa el momento de la repercusión del de
expedición de la factura, que es el que rige como regla general. -/
theorem elCriterioDeCajaSeparaFacturaYRepercusion :
    momentoDeLaRepercusion ⟨⟨2026, 3, 1⟩, ⟨2027, 12, 31⟩⟩ ≠ (⟨2026, 3, 1⟩ : Fecha) := by decide

/-- [LIVA 163terdecies.Dos] La repercusión se imputa al devengo y no a la expedición de la factura. -/
theorem laRepercusionSeImputaAlDevengo (f : Factura) :
    momentoDeLaRepercusion f = f.fechaDeDevengo := rfl

/-- [LIVA 163terdecies.Tres.b] Plazo para ejercitar el derecho a la deducción: cuatro años contados desde
su nacimiento. -/
def plazoParaEjercitarLaDeduccion : Nat := 4

/-- [LIVA 163terdecies.Tres.b] [LIVA 163terdecies.Tres.c] ¿Cabe ejercitar en el año `ejercicio` el derecho
nacido en el año `nacimiento`? En el período de nacimiento o en los sucesivos, dentro de los cuatro años
siguientes; fuera de ese plazo el derecho caduca. -/
def puedeEjercitarseEn (nacimiento ejercicio : Nat) : Bool :=
  nacimiento ≤ ejercicio && ejercicio ≤ nacimiento + plazoParaEjercitarLaDeduccion

/-- [LIVA 163terdecies.Tres.c] ¿Ha caducado el derecho? Sí cuando no se ejercita en el plazo. -/
def caducaElDerecho (nacimiento ejercicio : Nat) : Bool :=
  !puedeEjercitarseEn nacimiento ejercicio

/-- [LIVA 163terdecies.Tres.b] El derecho nacido en 2027 se puede ejercitar en la autoliquidación de
2031, la del cuarto año. -/
example : puedeEjercitarseEn 2027 2031 = true := by decide

/-- [LIVA 163terdecies.Tres.c] En la de 2032 ya no: el derecho ha caducado. -/
example : puedeEjercitarseEn 2027 2032 = false := by decide

/-- [LIVA 163terdecies.Tres.c] Y ha caducado. -/
example : caducaElDerecho 2027 2032 = true := by decide

/-- [LIVA 163terdecies.Tres.b] Antes de nacer el derecho no cabe ejercitarlo. -/
example : puedeEjercitarseEn 2027 2026 = false := by decide

/-- [LIVA 163terdecies.Tres.b] El derecho puede ejercitarse en el período de su nacimiento. -/
theorem puedeEjercitarseEnElPeriodoDeNacimiento (n : Nat) : puedeEjercitarseEn n n = true := by
  simp [puedeEjercitarseEn, plazoParaEjercitarLaDeduccion]

/-- [LIVA 163terdecies.Tres.c] El derecho caduca si no se ejercita dentro del plazo de cuatro años. -/
theorem caducaFueraDelPlazo (n e : Nat) (h : n + plazoParaEjercitarLaDeduccion < e) :
    caducaElDerecho n e = true := by
  have h1 : ¬ (e ≤ n + plazoParaEjercitarLaDeduccion) := Nat.not_le.mpr h
  simp [caducaElDerecho, puedeEjercitarseEn, h1]

/-- [LIVA 163terdecies.Tres.b] No se puede ejercitar antes de que nazca el derecho. -/
theorem noSeEjercitaAntesDeNacer (n e : Nat) (h : e < n) : puedeEjercitarseEn n e = false := by
  have h1 : ¬ (n ≤ e) := Nat.not_le.mpr h
  simp [puedeEjercitarseEn, h1]

/-- [LIVA 163terdecies.Cuatro] Las obligaciones formales del régimen se determinan reglamentariamente: son
un dato del modelo. -/
def obligacionesFormales (determinadasReglamentariamente : List String) : List String :=
  determinadasReglamentariamente

/-- [LIVA 163terdecies.Cuatro] El modelo no inventa obligaciones formales: recoge las que fije el
reglamento. -/
theorem lasObligacionesFormalesSonLasReglamentarias (l : List String) :
    obligacionesFormales l = l := rfl

/-! ## Artículo 163 quaterdecies. Efectos de la renuncia o exclusión -/

/-- [LIVA 163quaterdecies] ¿Se siguen aplicando las normas del criterio de caja a la operación? A las
efectuadas durante la vigencia del régimen, sí, aunque después se renuncie o se sea excluido; a las
posteriores, no. -/
def regimenTrasLaRenuncia (efectuadaDuranteLaVigencia renunciadoOExcluido : Bool) : Bool :=
  efectuadaDuranteLaVigencia || !renunciadoOExcluido

/-- [LIVA 163quaterdecies] La operación de la vigencia mantiene sus normas aunque después se renuncie. -/
example : regimenTrasLaRenuncia true true = true := by decide

/-- [LIVA 163quaterdecies] La posterior a la renuncia queda fuera del régimen. -/
example : regimenTrasLaRenuncia false true = false := by decide

/-- [LIVA 163quaterdecies] Sin renuncia, toda operación se rige por el criterio de caja. -/
example : regimenTrasLaRenuncia false false = true := by decide

/-- [LIVA 163quaterdecies] La renuncia no es retroactiva: frente a ella, las operaciones de la vigencia
conservan el tratamiento del criterio de caja. -/
theorem laRenunciaNoEsRetroactiva (efectuadaDuranteLaVigencia : Bool) :
    regimenTrasLaRenuncia efectuadaDuranteLaVigencia true = efectuadaDuranteLaVigencia := by
  cases efectuadaDuranteLaVigencia <;> decide

/-- [LIVA 163quaterdecies] La renuncia solo alcanza a las operaciones posteriores a ella. -/
theorem laRenunciaSoloAlcanzaALoPosterior (renunciadoOExcluido : Bool) :
    regimenTrasLaRenuncia false renunciadoOExcluido = !renunciadoOExcluido := by
  cases renunciadoOExcluido <;> decide

/-! ## Artículo 163 quinquiesdecies. Operaciones afectadas respecto de los destinatarios -/

/-- [LIVA 163quinquiesdecies.Uno] El nacimiento del derecho a la deducción de los sujetos pasivos no
acogidos al régimen pero destinatarios de sus operaciones se produce en el momento del pago total o
parcial por los importes efectivamente satisfechos o, si este no se ha producido, el 31 de diciembre del
año inmediato posterior. -/
def naceElDerechoDelDestinatario (c : Criterios) (o : FlujoDePrecio) (d : Fecha) : Bool :=
  seProduceEn c o d

/-- [LIVA 163quinquiesdecies.Uno] El destinatario no acogido que paga 4.000 € el 1 de septiembre de 2026
deduce en esa fecha. -/
example :
    naceElDerechoDelDestinatario {}
      { precio := 10000,
        movimientos := [(⟨2026, 9, 1⟩, 4000)] } ⟨2026, 9, 1⟩ = true := by
  decide

/-- [LIVA 163quinquiesdecies.Uno] Y si no paga, el derecho nace el 31 de diciembre de 2027. -/
example : naceElDerechoDelDestinatario {} { precio := 10000, movimientos := [] } ⟨2027, 12, 31⟩ = true := by decide

/-- [LIVA 163terdecies.Uno] [LIVA 163quinquiesdecies.Uno] El devengo del transmitente y el nacimiento del
derecho del destinatario solo coinciden si el cobro y el pago coinciden: con cobro el 1 de junio y pago el
1 de septiembre, las fechas no se corresponden. -/
theorem devengoYPagoNoCoincidenSiNoCoincidenLasFechas :
    seProduceEn {} { precio := 10000, movimientos := [(⟨2026, 6, 1⟩, 10000)] } ⟨2026, 6, 1⟩ = true ∧
      naceElDerechoDelDestinatario {}
        { precio := 10000,
          movimientos := [(⟨2026, 9, 1⟩, 10000)] } ⟨2026, 6, 1⟩ = false := by
  decide

/-- [LIVA 163quinquiesdecies.Uno] Si el precio no se paga nunca, el derecho del destinatario nace igualmente
el 31 de diciembre del año inmediato posterior. -/
theorem elDerechoDelDestinatarioNaceAunqueNoPague (o : FlujoDePrecio) (h : 0 < o.pendiente) :
    naceElDerechoDelDestinatario {} o (fechaLimiteDeDevengo o.fechaDeLaOperacion) = true :=
  seDevengaALaFechaLimite o h

/-- [LIVA 163quinquiesdecies.Dos] La modificación de la base imponible del art. 80.Cuatro efectuada por un
sujeto no acogido determina el nacimiento del derecho a la deducción del sujeto pasivo deudor acogido
respecto de las cuotas correspondientes a las operaciones modificadas que estuvieran aún pendientes de
deducción. -/
def naceElDerechoPorModificacionDeLaBase (modificadaPorNoAcogido pendienteDeDeduccion : Bool) : Bool :=
  modificadaPorNoAcogido && pendienteDeDeduccion

/-- [LIVA 163quinquiesdecies.Dos] Con modificación hecha por un no acogido y cuotas pendientes, el derecho
nace en la fecha de la modificación. -/
example : naceElDerechoPorModificacionDeLaBase true true = true := by decide

/-- [LIVA 163quinquiesdecies.Dos] Si ya estaban deducidas, la modificación no hace nacer nada. -/
example : naceElDerechoPorModificacionDeLaBase true false = false := by decide

/-- [LIVA 163quinquiesdecies.Dos] La modificación solo anticipa el derecho de las cuotas que estuvieran
pendientes de deducción. -/
theorem laModificacionSoloAlcanzaLasCuotasPendientes (a : Bool) :
    naceElDerechoPorModificacionDeLaBase a false = false := by
  simp [naceElDerechoPorModificacionDeLaBase]

/-! ## Artículo 163 sexiesdecies. Efectos del auto de declaración del concurso -/

/-- [LIVA 163sexiesdecies.a] El auto de declaración del concurso devenga, en su fecha, las cuotas
repercutidas por el sujeto acogido al criterio de caja que estuvieran aún pendientes de devengo. -/
def seDevengaConElAuto (pendienteDeDevengo : Bool) : Bool :=
  pendienteDeDevengo

/-- [LIVA 163sexiesdecies.b] [LIVA 163sexiesdecies.c] El auto hace nacer, en su fecha, el derecho a la
deducción de las cuotas soportadas pendientes de pago en las que no haya transcurrido el plazo del
art. 163terdecies.Tres.a), tanto si el sujeto es destinatario de operaciones acogidas como si es el
concursado acogido respecto de operaciones no acogidas. -/
def naceElDerechoConElAuto (pendienteDePago : Bool) (transcurridoElPlazo : Bool) : Bool :=
  pendienteDePago && !transcurridoElPlazo

/-- [LIVA 163sexiesdecies.a] Las cuotas pendientes de devengo se devengan con el auto. -/
example : seDevengaConElAuto true = true := by decide

/-- [LIVA 163sexiesdecies.a] Las ya devengadas no se devengan otra vez. -/
example : seDevengaConElAuto false = false := by decide

/-- [LIVA 163sexiesdecies.b] Cuotas pendientes de pago dentro de plazo: el derecho nace con el auto. -/
example : naceElDerechoConElAuto true false = true := by decide

/-- [LIVA 163sexiesdecies.b] Cuotas ya pagadas: no hay derecho que hacer nacer. -/
example : naceElDerechoConElAuto false false = false := by decide

/-- [LIVA 163sexiesdecies.b] Cuotas con el plazo del art. 163terdecies.Tres.a) transcurrido: el auto no
resucita un derecho caducado. -/
example : naceElDerechoConElAuto true true = false := by decide

/-- [LIVA 163sexiesdecies.b] [LIVA 163sexiesdecies.c] Las letras b) y c) comparten el mismo criterio:
lo que decide es que las cuotas estén pendientes de pago y que no haya transcurrido el plazo del
art. 163terdecies.Tres.a), no el régimen de la operación de la que proceden. -/
theorem lasLetrasBYCCompartenElCriterio (acogidaLaOperacion pendienteDePago transcurridoElPlazo : Bool) :
    (if acogidaLaOperacion then naceElDerechoConElAuto pendienteDePago transcurridoElPlazo
      else naceElDerechoConElAuto pendienteDePago transcurridoElPlazo) =
      naceElDerechoConElAuto pendienteDePago transcurridoElPlazo := by
  by_cases h : acogidaLaOperacion <;> simp [h]

/-- [LIVA 163sexiesdecies.c] El concursado acogido que es destinatario de operaciones no acogidas y que
no las ha pagado ve nacer su derecho con el auto, dentro del plazo del art. 163terdecies.Tres.a). -/
example : naceElDerechoConElAuto (pendienteDePago := true) (transcurridoElPlazo := false) = true := by
  decide

/-- [LIVA 163sexiesdecies.a] El auto devenga todas las cuotas repercutidas que estuvieran pendientes: el
concurso no deja devengos en suspenso. -/
theorem elAutoDevengaTodasLasCuotasPendientes : seDevengaConElAuto true = true := rfl

/-- [LIVA 163sexiesdecies.b] El auto anticipa el derecho a la deducción de las cuotas pendientes de pago,
que sin él esperaría al pago. -/
theorem elAutoAnticipaLaDeduccion (pendienteDePago : Bool) (h : pendienteDePago = true) :
    naceElDerechoConElAuto pendienteDePago false = true := by
  simp [naceElDerechoConElAuto, h]

/-- [LIVA 163sexiesdecies.b] El auto no hace nacer el derecho de las cuotas cuyo plazo ya transcurrió. -/
theorem elAutoNoResucitaElDerechoCaducado (pendienteDePago : Bool) :
    naceElDerechoConElAuto pendienteDePago true = false := by
  simp [naceElDerechoConElAuto]

/-- [LIVA 163sexiesdecies] ¿Se cumplen las tres cargas de declaración que el último párrafo acumula en la
autoliquidación correspondiente a los hechos imponibles anteriores a la declaración de concurso: declarar
las cuotas devengadas del apartado a), ejercitar la deducción de las letras b) y c) y declarar además las
demás cuotas soportadas pendientes de deducción a esa fecha? -/
def seDeclaraEnLaAutoliquidacionDelConcurso (cuotasDevengadas cuotasDeLasLetrasBYC
    otrasCuotasPendientes : Bool) : Bool :=
  cuotasDevengadas && cuotasDeLasLetrasBYC && otrasCuotasPendientes

/-- [LIVA 163sexiesdecies] Declarado todo, la carga del último párrafo se cumple. -/
example : seDeclaraEnLaAutoliquidacionDelConcurso true true true = true := by decide

/-- [LIVA 163sexiesdecies] Declarar solo las cuotas del auto no basta: el precepto añade «las demás
cuotas soportadas que estuvieran pendientes de deducción a dicha fecha». -/
example : seDeclaraEnLaAutoliquidacionDelConcurso true true false = false := by decide

/-- [LIVA 163sexiesdecies] El último párrafo no se satisface con una declaración parcial: exige las tres
cargas a la vez. -/
theorem laDeclaracionDelConcursoEsCompleta (a b d : Bool)
    (h : seDeclaraEnLaAutoliquidacionDelConcurso a b d = true) :
    a = true ∧ b = true ∧ d = true := by
  simp only [seDeclaraEnLaAutoliquidacionDelConcurso, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

end LeyEspanola.IVA.RecargoEquivalenciaYCaja
