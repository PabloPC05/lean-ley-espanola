import LeyEspanola.Nucleo.Calendario
import LeyEspanola.OtrosTributos.Tipos

/-!
# Ley Orgánica 12/1995, de 12 de diciembre, de Represión del Contrabando

Se formaliza la ley sobre el texto consolidado de `fuentes/es/BOE-A-1995-26836.md`
(`BOE-A-1995-26836`, consolidado a 18 de diciembre de 2025, con las reformas de la Ley 13/1996, la
Ley 66/1997, la Ley 1/1998, la Ley 50/1998, la LO 6/2011, la LO 10/2015, la Ley 34/2015, la
Ley 11/2021 y la LO 14/2022). Las citas van entre corchetes con la sigla LOC y el precepto:
`[LOC 2.1]`, `[LOC 11.2]`, `[LOC DA3.3]`.

## Qué se formaliza

* el vocabulario del título preliminar que decide los umbrales: mercancía ([LOC 1.1]), géneros
  estancados con las labores del tabaco dentro ([LOC 1.11]), géneros prohibidos con la limitación
  expresa a las actividades y al tiempo que fije la norma prohibitoria ([LOC 1.12]) y mercancías
  sujetas a medidas de política comercial ([LOC 1.19]);
* la frontera entre delito e infracción administrativa: umbral general de 150.000 € ([LOC 2.1]),
  umbral de 50.000 € para los bienes del apartado 2 ([LOC 2.2]), delito con independencia del valor
  para drogas, armas, explosivos, agentes biológicos, sustancias químicas tóxicas y bienes cuya
  tenencia constituya delito, y cuando el contrabando se realiza a través de una organización
  ([LOC 2.3.a]), umbral de 15.000 € para las labores de tabaco ([LOC 2.3.b]), acumulación de
  acciones ([LOC 2.4]), imprudencia grave ([LOC 2.5]) y responsabilidad penal de la persona
  jurídica ([LOC 2.6]);
* la penalidad ([LOC 3.1] a [LOC 3.4]): prisión de uno a cinco años y multa del tanto al séxtuplo,
  mitad inferior o superior según el hecho, un grado menos por imprudencia, un grado más por
  facilidad especial, la pena de la persona jurídica con sus medidas accesorias, y la conspiración y
  proposición para el material de defensa y de doble uso;
* la responsabilidad civil ([LOC 4]), el comiso con sus exclusiones ([LOC 5.1] a [LOC 5.3] y
  [LOC 5.6]), los motivos de la enajenación anticipada ([LOC 7.1]) y la valoración de los bienes
  ([LOC 10.1] a [LOC 10.5]);
* la tipificación de las infracciones ([LOC 11.1]), su graduación por valor con las tres escalas
  —general, bienes del apartado 2 y labores de tabaco— ([LOC 11.2]), las conductas del apartado 3,
  la resistencia del apartado 4 y su clasificación ([LOC 11.3] a [LOC 11.5]);
* las sanciones: multa proporcional con sus nueve parejas de porcentajes y sus tres importes mínimos
  ([LOC 12.1], [LOC 12.2.a]), cierre de establecimiento o suspensión de la actividad con sus
  duraciones y el cierre definitivo por reiteración ([LOC 12.2.b]), el quebrantamiento ([LOC 12.3]),
  la multa fija por resistencia ([LOC 12.4]) y el cumplimiento ininterrumpido ([LOC 12.5]);
* los seis criterios de graduación y la atenuante por naturaleza de los bienes ([LOC 12bis.1],
  [LOC 12bis.2]);
* la competencia y los recursos ([LOC 13.1], [LOC 13.2]), las medidas complementarias
  ([LOC 14.1] a [LOC 14.3]), la no concurrencia de sanciones con la reanudación del cómputo de la
  prescripción ([LOC 14bis.1], [LOC 14bis.2]) y el reconocimiento y registro ([LOC 16.1],
  [LOC 16.2]);
* la prescripción: cuatro años para las infracciones desde el día de su comisión y cuatro para las
  sanciones desde el día siguiente a la firmeza ([LOC 15.1], [LOC 15.2]);
* la conservación de los datos de pasajeros durante noventa días ([LOC DA3.3]), el plazo de tres
  años para liquidar tras la resolución judicial firme ([LOC DA4.2.b]), la retroactividad favorable
  ([LOC DT.1], [LOC DT.2]), el carácter de ley ordinaria de determinados preceptos ([LOC DF2]) y la
  entrada en vigor ([LOC DF3]).

## Simplificaciones

* Los importes van en céntimos (`Centimos`) y los porcentajes en puntos básicos (`PuntosBasicos`,
  100 % = 10000), como en el resto de `OtrosTributos`; la multa trunca al céntimo porque la ley no
  fija regla de redondeo.
* Los umbrales se comparan sin dividir (`euros 150000 ≤ valor`), de modo que la frontera es exacta.
* El tiempo se modela como días de un origen arbitrario y los plazos con `Plazo` y `Calendario`
  (`Nucleo/Tiempo.lean`, `Nucleo/Calendario.lean`): un mes o un año no tienen días fijos, así que la
  conversión se pasa como parámetro en lugar de inventarla.
* El modelo parte de que la conducta realizada es una de las tipificadas en los apartados 1 ó 2 del
  artículo 2: no se formaliza el catálogo de hechos, sino el valor y la clase de bien, que son lo que
  decide el umbral, el tramo y el porcentaje.
* La acumulación del artículo 2.4 se modela sumando el valor de la pluralidad de acciones y
  aplicando el umbral de una sola clase de bien.
* La prescripción se mide con `Calendario.masMeses` desde el día de la comisión (apartado 1) o desde
  el siguiente a la firmeza (apartado 2), que es la única diferencia de cómputo que el texto marca.
* La infracción administrativa se define solo por el valor y por no ser delito: no se modela el grado
  de imputación subjetiva, aunque [LOC 11.1] exija «cualquier grado de negligencia». El dolo y la
  imprudencia grave, que [LOC 2.5] exige para el delito, se clasifican aparte (`CulpableDeDelito`).
* [LOC 10.5] manda tomar el precio medio del «mes natural anterior» a la fecha de valoración; el
  calendario de este repositorio solo avanza meses (`masMeses`), así que se formaliza la fecha de
  valoración y la ventana del mes anterior queda fuera.

## Interpretaciones

* Los grados de la pena se modelan como desplazamiento de nivel (`NivelPena`), no como recorrido de
  las horquillas del artículo 70 del Código Penal: fijar las horquillas de cada grado exige el
  Código Penal, que no es esta ley. Cuando concurren la imprudencia y la facilidad especial el texto
  no dice en qué orden se aplican y el modelo devuelve `indeterminado`.
* La multa es proporcional al valor y la clase de la infracción solo elige la pareja de porcentajes:
  por eso `multa` recibe el porcentaje ya elegido con `porcentajes`.

## No formalizado

- [LOC 1.2] y [LOC 1.3] no formalizados: definen «mercancías comunitarias» y «no comunitarias» por
  remisión a los apartados 18 y 19 del artículo 4 del Reglamento (CE) 450/2008; la clasificación
  aduanera no se reproduce.
- [LOC 1.4] no formalizado: define «recinto aduanero» como lugar habilitado por el Ministerio para
  tres operaciones (letras a, b y c); es una definición territorial que no fija umbral, plazo ni
  consecuencia.
- [LOC 1.5] no formalizado: define «autoridad aduanera» por remisión a las normas de organización de
  la Agencia Estatal de Administración Tributaria.
- [LOC 1.6], [LOC 1.7], [LOC 1.8], [LOC 1.9] y [LOC 1.10] no formalizados: definen «importación»,
  «introducción», «exportación», «expedición» y «áreas exentas» por remisión al territorio aduanero
  y al Reglamento (CE) 450/2008; son presupuestos de hecho, no reglas con umbral.
- [LOC 1.13], [LOC 1.14], [LOC 1.15], [LOC 1.16], [LOC 1.17], [LOC 1.18] y [LOC 1.20] no
  formalizados: definen material de defensa, doble uso, precursores de drogas, sustancias químicas
  tóxicas, agentes biológicos, productos del Reglamento 1236/2005 y deuda aduanera por remisión a la
  Ley 53/2007, a los reglamentos de la Unión y a tratados; la enumeración de sustancias no es
  formalizable sin esos anexos.
- [LOC 2.7] no formalizado: remite a las consecuencias accesorias del artículo 129 del Código Penal
  para las agrupaciones sin personalidad jurídica.
- [LOC 4bis] no formalizado: remite la ejecución de la multa y de la
  responsabilidad civil al procedimiento administrativo de apremio de la Ley General Tributaria.
- [LOC 5.4] no formalizado: la ampliación del comiso a organizaciones y grupos criminales exige el
  Código Penal (artículos 570 bis a 570 quáter) y un juicio de desproporción patrimonial que el
  modelo deja como campo (`desproporcionado`), no como umbral; su segunda frase, sobre el patrimonio
  desproporcionado, es una regla de prueba.
- [LOC 5.5] no formalizado: permite el comiso aunque no se imponga pena por exención o extinción de
  la responsabilidad criminal; es una regla sobre el contenido de la sentencia.
- [LOC 6.1], [LOC 6.2] y [LOC 6.3] no formalizados: regulan la intervención judicial de los bienes,
  el depósito por los presuntos responsables y el uso provisional por las fuerzas de persecución; son
  reglas de custodia sin cuantía.
- [LOC 7.2] y [LOC 7.3] no formalizados: ordenan la valoración previa y el depósito del importe de
  la enajenación a resultas del proceso penal; son actos procesales.
- [LOC 8] no formalizado: adscribe los bienes intervenidos no enajenables a las fuerzas de
  persecución según la legislación específica.
- [LOC 9.1] y [LOC 9.2] no formalizados: remiten el destino de las mercancías de monopolio a las
  disposiciones reguladoras de los monopolios y permiten actos de disposición de las compañías
  gestoras con indemnización.
- [LOC 12bis.3] no formalizado: remite al reglamento la aplicación de cada criterio de graduación.
- [LOC 14.3] no formalizado: remite el control de medios de pago a la legislación de prevención del
  blanqueo de capitales y regula el contenido del acta de intervención.
- [LOC DA1.1], [LOC DA1.2] y [LOC DA1.3] no formalizados: regulan la organización funcional de los
  servicios de persecución del contrabando y el intercambio de información con servicios homólogos.
- [LOC DA2.1] y [LOC DA2.2] no formalizados: permiten consignar partidas confidenciales en los
  presupuestos de la Agencia Tributaria y remiten su fiscalización a la Intervención General; su
  cuantía es presupuestaria.
- [LOC DA3.1], [LOC DA3.2] y [LOC DA3.4] no formalizados: imponen a las compañías de transporte el
  suministro de datos de pasajeros con un contenido tasado y remiten el incumplimiento al artículo
  198 de la Ley General Tributaria; solo se formaliza el plazo de conservación ([LOC DA3.3]).
- [LOC DA4.1] no formalizado: somete la liquidación de la deuda tributaria a las reglas del
  procedimiento y la califica de provisional; el régimen de anulación y rectificación es procesal.
- [LOC DA4.2.a], [LOC DA4.2.c] y [LOC DA4.2.d] no formalizados: remiten el plazo de notificación al
  de prescripción del delito del Código Penal, sujetan las liquidaciones a las normas del
  procedimiento y reiteran el carácter provisional de las practicadas antes de la resolución firme.
- [LOC DA4.3] no formalizado: remite al artículo 81.8 y a la disposición adicional decimonovena de la
  Ley General Tributaria.
- [LOC DD.1] y [LOC DD.2] no formalizados: derogan la LO 7/1982 y el artículo primero de la LO
  3/1992 y mantienen en vigor el Real Decreto 971/1983 en lo que no se oponga a esta ley; la
  derogación no tiene regla comprobable sobre datos.
- [LOC DF1.1] y [LOC DF1.2] no formalizados: establecen la supletoriedad del Código Penal y de la
  Ley General Tributaria; la regla es la remisión, que se formaliza en los módulos de esas normas.

## Lagunas

* [LOC 12.2.b]: para las infracciones leves de bienes del artículo 2.2 distintos de las labores de
  tabaco la ley fija la multa pero no la duración del cierre o de la suspensión; los números 1.º, 2.º
  y 3.º solo cubren el tabaco (1.º) y los tramos grave y muy grave (2.º y 3.º). `rangoCierre` devuelve
  `none` y la duración queda a la discrecionalidad de la Administración.
* [LOC 2.4]: el texto acumula el valor de «una pluralidad de acciones u omisiones» sin decir qué
  ocurre si la pluralidad mezcla bienes del apartado 1 y del apartado 2, que tienen umbrales
  distintos. El modelo aplica el umbral de una sola clase de bien.

## Fricción

* La palabra «reiteración» cubre dos requisitos distintos: en [LOC 12bis.1.a] basta **un**
  antecedente firme en los cinco años anteriores por cualquier infracción de contrabando
  (`EsReiteracion`), mientras que el cierre definitivo de [LOC 12.2.b] exige **dos** resoluciones
  firmes por delito de contrabando o por infracción administrativa muy grave
  (`HayReiteracionParaElCierre`, que por eso mira el campo `esMuyGraveOPorDelito` del antecedente). Se
  formalizan separados porque un mismo sujeto con un solo antecedente está reiterado para graduar la
  multa y no está reiterado para cerrar el establecimiento, y porque dos antecedentes leves o graves
  —que sí cuentan para graduar la multa— no permiten el cierre definitivo.
-/

namespace LeyEspanola.OtrosTributos.Contrabando

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 2: el apartado 1 fija el umbral de 150.000 € para sus hechos y el apartado 2 fija el de
  50.000 € (15.000 € para las labores de tabaco) para los suyos, pero un mismo bien del apartado 2
  puede ser objeto de un hecho del apartado 1 —importarlo sin presentarlo en aduana, letra a—.
  `true` = para esos bienes prevalece el umbral específico del apartado 2 (lectura adoptada: el
  apartado 2 tipifica el hecho por razón de la mercancía y su umbral es la regla especial);
  `false` = prevalece el umbral general del apartado 1.
  Caso: importación sin declarar de 60.000 € de marfil de elefante (especie del Convenio de
  Washington). Con `true` es delito ([LOC 2.2.b], umbral 50.000 €); con `false` no llega a delito
  ([LOC 2.1.a], umbral 150.000 €) y queda en infracción administrativa muy grave.
  Fuente: [LOC 2.1] y [LOC 2.2], que enuncian cada uno su propio umbral para «alguno de los
  siguientes hechos». -/
  elUmbralEspecificoPrevalece : Bool := true
  /-- Art. 2.3.a: el delito existe «con independencia del valor» cuando el contrabando «se realice a
  través de una organización», sin que la ley defina «organización» (el artículo 1 no la define).
  `true` = es la organización criminal del artículo 570 bis del Código Penal (lectura adoptada: el
  precepto se remite al Título I del Código Penal por la vía del artículo 2.6); `false` = cualquier
  organización, grupo o entidad con medios personales o materiales organizados.
  Caso: una sociedad mercantil importa 100.000 € de mercancía de lícito comercio sin declararla,
  valiéndose de sus empleados y camiones. Con `true` no hay delito (100.000 < 150.000) y la conducta
  es infracción grave; con `false` hay delito aunque el valor no llegue al umbral.
  Fuente: [LOC 2.3.a] («a través de una organización»), [LOC 1] (definiciones, que no incluye
  «organización») y artículo 570 bis de la LO 10/1995, de 23 de noviembre. -/
  laOrganizacionEsLaDelCodigoPenal : Bool := true
  /-- Art. 15.1: las infracciones prescriben «a contar desde el día de su comisión», mientras que el
  apartado 2 cuenta las sanciones «desde el día siguiente» a la firmeza. `true` = el día de la
  comisión abre el cómputo y cuenta en él (lectura adoptada, que es la que da sentido al contraste
  con el apartado 2); `false` = no cuenta y el plazo vence un día después.
  Caso: infracción cometida el día 0; la Administración notifica el acuerdo sancionador el día 1441
  (cuatro años de 360 días más uno). Con `true` la infracción ya ha prescrito; con `false`, no.
  Fuente: [LOC 15.1] y [LOC 15.2], que distinguen «desde el día de su comisión» de «desde el día
  siguiente a aquel en que adquiera firmeza la resolución». -/
  elDiaDeLaComisionAbreElComputo : Bool := true

/-- Criterios con la lectura amplia de «organización»: cualquier organización suprime el umbral. -/
def organizacionAmplia : Criterios := { laOrganizacionEsLaDelCodigoPenal := false }

/-- Criterios con el umbral general del artículo 2.1 también para los bienes del apartado 2. -/
def umbralGeneralParaTodos : Criterios := { elUmbralEspecificoPrevalece := false }

/-- Criterios en los que el día de la comisión no abre el cómputo de la prescripción. -/
def computoDesdeElDiaSiguiente : Criterios := { elDiaDeLaComisionAbreElComputo := false }

/-! ## Porcentajes, importes y duraciones -/

/-- Porcentaje en puntos básicos: `pb 100` es el 100 %. -/
def pb (n : Nat) : PuntosBasicos := n * 100

/-- [LOC 12] Pareja de porcentajes de la multa proporcional, en puntos básicos. -/
structure Tramos where
  minimo : PuntosBasicos := 0
  maximo : PuntosBasicos := 0
  deriving BEq, DecidableEq, Repr

/-- [LOC 12.2.b] Duración de un cierre o de una suspensión, en meses y días. -/
structure Duracion where
  meses : Nat := 0
  dias : Nat := 0
  deriving BEq, DecidableEq, Repr

/-- Días que duran esos meses y días con el calendario dado. -/
def Duracion.aDias (cal : Calendario) (d : Duracion) : Nat := cal.masMeses 0 d.meses + d.dias

/-- [LOC 12.2.b] Horquilla de duración del cierre o de la suspensión. -/
structure Rango where
  inferior : Duracion := {}
  superior : Duracion := {}
  deriving BEq, DecidableEq, Repr

/-- ¿Cae la duración dentro de la horquilla? -/
def Rango.Contiene (cal : Calendario) (r : Rango) (d : Duracion) : Prop :=
  r.inferior.aDias cal ≤ d.aDias cal ∧ d.aDias cal ≤ r.superior.aDias cal

instance (cal : Calendario) (r : Rango) (d : Duracion) : Decidable (r.Contiene cal d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-! ## Título preliminar: bienes, géneros y mercancías -/

/-- [LOC 1.1] Clases de bien a efectos de la ley. La clase decide el umbral del delito (art. 2), el
tramo de graduación (art. 11.2) y el porcentaje de la multa (art. 12); `politicaComercial` es la
categoría del artículo 1.19 (mercancías sujetas a medidas de política comercial, con requisitos no
tributarios de importación o exportación) y `tenenciaDelictiva` la del artículo 2.3.a (bienes cuya
tenencia constituya delito). -/
inductive Clase where
  | licitoComercio
  | patrimonioHistorico
  | generoEstancado
  | generoProhibido
  | faunaFlora
  | materialDefensa
  | dobleUso
  | productosPenaMuerte
  | precursoresDrogas
  | politicaComercial
  | laboresTabaco
  | drogas
  | armas
  | explosivos
  | agentesBiologicos
  | sustanciasQuimicas
  | tenenciaDelictiva
  deriving BEq, DecidableEq, Repr

/-- [LOC 1.11] «Géneros o efectos estancados»: los que la ley atribuye al Estado con carácter de
monopolio y, expresamente, las labores del tabaco, aunque sean mercancías comunitarias. -/
def Clase.EsGeneroEstancado : Clase → Bool
  | .generoEstancado | .laboresTabaco => true
  | _ => false

/-- [LOC 2.2] Clases enumeradas en el apartado 2 del artículo 2: bienes del Patrimonio Histórico
Español, géneros estancados o prohibidos, especímenes de fauna y flora silvestres, material de
defensa y de doble uso, productos del Reglamento 1236/2005, precursores de drogas y labores de
tabaco. -/
def Clase.EnSupuesto22 : Clase → Bool
  | .patrimonioHistorico | .generoEstancado | .generoProhibido | .faunaFlora
  | .materialDefensa | .dobleUso | .productosPenaMuerte | .precursoresDrogas
  | .laboresTabaco => true
  | _ => false

/-- [LOC 2.3.a] Clases cuyo contrabando es delito «con independencia del valor»: drogas tóxicas,
estupefacientes y sustancias psicotrópicas, armas, explosivos, agentes biológicos o toxinas,
sustancias químicas tóxicas y sus precursores, y cualesquiera otros bienes cuya tenencia constituya
delito. Los precursores que enumera el precepto son los de las sustancias químicas tóxicas, que el
artículo 1.16 define junto a ellas; los precursores de drogas del artículo 2.2.c.3 son otra clase y
tienen el umbral de 50.000 €. -/
def Clase.SinUmbral : Clase → Bool
  | .drogas | .armas | .explosivos | .agentesBiologicos | .sustanciasQuimicas
  | .tenenciaDelictiva => true
  | _ => false

/-- [LOC 1.1] Mercancía objeto del contrabando: todo bien corporal susceptible de ser objeto de
comercio, con su valor y las dos circunstancias que el artículo 2.3.a añade al tipo. -/
structure Mercancia where
  clase : Clase := .licitoComercio
  valor : Centimos := 0
  /-- [LOC 2.3.a] El contrabando se realiza a través de una organización. -/
  porOrganizacion : Bool := false
  /-- [LOC 2.3.a] Esa organización es de las del artículo 570 bis del Código Penal. -/
  organizacionCriminal : Bool := false
  deriving BEq, DecidableEq, Repr

/-- Mercancía de una clase y un valor, sin organización. -/
def mercancia (clase : Clase) (valor : Centimos) : Mercancia := { clase := clase, valor := valor }

/-- Mercancía transportada a través de una organización, criminal o no. -/
def conOrganizacion (clase : Clase) (valor : Centimos) (criminal : Bool) : Mercancia :=
  { clase := clase, valor := valor, porOrganizacion := true, organizacionCriminal := criminal }

/-- [LOC 1.12] Actividades sobre las que puede recaer una prohibición de género. -/
inductive Actividad where
  | importar
  | exportar
  | circular
  | tener
  | comerciar
  | producir
  deriving BEq, DecidableEq, Repr

/-- [LOC 1.12] Género prohibido: la prohibición se limita a las actividades que la norma que la
establece determine expresamente y al tiempo que la misma señale. -/
structure Genero where
  clase : Clase := .generoProhibido
  /-- Actividades expresamente prohibidas por la norma prohibitoria. -/
  actividadesProhibidas : List Actividad := []
  /-- ¿Sigue vigente la prohibición? Dura «el tiempo que la misma [norma] señale». -/
  prohibicionVigente : Bool := false
  deriving BEq, DecidableEq, Repr

/-- [LOC 1.12] El género está prohibido para esa actividad solo si la norma prohibitoria la enumera
expresamente y la prohibición sigue vigente. -/
def Genero.prohibidoPara (g : Genero) (a : Actividad) : Bool :=
  g.prohibicionVigente && g.actividadesProhibidas.contains a

theorem la_prohibicion_exige_vigencia (g : Genero) (a : Actividad)
    (h : g.prohibidoPara a = true) : g.prohibicionVigente = true := by
  unfold Genero.prohibidoPara at h
  by_cases hv : g.prohibicionVigente = true
  · exact hv
  · simp [hv] at h

/-! ## Artículo 2: tipificación del delito -/

/-- [LOC 2.1] Umbral general del delito de contrabando. -/
def umbralGeneral : Centimos := euros 150000

/-- [LOC 2.2] Umbral de los bienes del apartado 2 del artículo 2. -/
def umbralSupuesto22 : Centimos := euros 50000

/-- [LOC 2.3.b] Umbral de las labores de tabaco. -/
def umbralTabaco : Centimos := euros 15000

/-- [LOC 2.3.a] El hecho se comete a través de una organización que suprime el umbral: basta
cualquier organización o, si se adopta la lectura restrictiva, solo la criminal. -/
def SinUmbralPorOrganizacion (m : Mercancia) (c : Criterios := {}) : Bool :=
  m.porOrganizacion &&
    (m.organizacionCriminal || (c.laOrganizacionEsLaDelCodigoPenal == false))

/-- [LOC 2.3] El hecho cae en el apartado 3 del artículo 2, que es el presupuesto de la clausura de
locales del artículo 3.3.b: las clases del apartado 3.a) —drogas, armas, explosivos, agentes
biológicos, sustancias químicas y bienes cuya tenencia constituya delito—, el contrabando realizado a
través de una organización, también del apartado 3.a), y las labores de tabaco, que el apartado 3.b)
tipifica por su umbral de 15.000 €. Un hecho de los apartados 1 ó 2 cometido con alguna de las
circunstancias del apartado 3 es delito por este último —el precepto dice «quienes realicen alguno de
los hechos descritos en los apartados 1 y 2 de este artículo, si concurre alguna de las circunstancias
siguientes»—, de modo que le corresponde la clausura y no la suspensión. El tabaco, además, es la única
clase que está a la vez en el apartado 2.b) y en el apartado 3.b): cuando el hecho es delito lo es por
el apartado 3.b), así que nunca concurre el supuesto del apartado 2 a efectos del artículo 3.3.b). -/
def EnSupuesto23 (m : Mercancia) (c : Criterios := {}) : Bool :=
  SinUmbralPorOrganizacion m c || m.clase.SinUmbral || m.clase == .laboresTabaco

/-- [LOC 2] Umbral del delito de contrabando en céntimos; `0` significa delito con independencia del
valor, que es lo que el artículo 2.3.a establece para ciertas clases y para el contrabando realizado
a través de una organización. -/
def umbralDelito (m : Mercancia) (c : Criterios := {}) : Centimos :=
  if m.clase.SinUmbral || SinUmbralPorOrganizacion m c then 0
  else if m.clase == .laboresTabaco then umbralTabaco
  else if m.clase.EnSupuesto22 && c.elUmbralEspecificoPrevalece then umbralSupuesto22
  else umbralGeneral

/-- [LOC 2] Es delito de contrabando cuando el valor alcanza el umbral de su clase. -/
def EsDelito (m : Mercancia) (c : Criterios := {}) : Prop := umbralDelito m c ≤ m.valor

instance (m : Mercancia) (c : Criterios) : Decidable (EsDelito m c) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LOC 2.3.b] Las labores de tabaco tienen umbral propio, más bajo que el del apartado 2. -/
theorem el_umbral_del_tabaco (c : Criterios) (v : Centimos) :
    umbralDelito { clase := .laboresTabaco, valor := v } c = umbralTabaco := rfl

/-- [LOC 2.3.a] Las drogas no tienen umbral: el delito existe con independencia del valor. -/
theorem las_drogas_no_tienen_umbral (c : Criterios) (v : Centimos) :
    umbralDelito { clase := .drogas, valor := v } c = 0 := rfl

/-- [LOC 2.1] El umbral general no depende de la lectura que se adopte para los bienes del apartado 2
ni de la organización. -/
theorem el_umbral_general_es_el_de_la_letra_a (c : Criterios) (v : Centimos) :
    umbralDelito (mercancia .licitoComercio v) c = umbralGeneral := rfl

/-- Los tres umbrales, ordenados de menor a mayor. -/
theorem umbrales_ordenados :
    umbralTabaco < umbralSupuesto22 ∧ umbralSupuesto22 < umbralGeneral := by decide

example : EsDelito (mercancia .licitoComercio (euros 150000)) := by decide
example : ¬ EsDelito (mercancia .licitoComercio (euros 149999)) := by decide
example : EsDelito (mercancia .generoEstancado (euros 50000)) := by decide
example : ¬ EsDelito (mercancia .generoEstancado (euros 49999)) := by decide
example : EsDelito (mercancia .generoProhibido (euros 50000)) := by decide
example : EsDelito (mercancia .laboresTabaco (euros 15000)) := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 14999)) := by decide
example : EsDelito (mercancia .drogas 0) := by decide
example : EsDelito (mercancia .armas 1) := by decide
example : EsDelito (conOrganizacion .licitoComercio 0 true) := by decide
example : ¬ EsDelito (conOrganizacion .licitoComercio 0 false) := by decide
example : EsDelito (conOrganizacion .licitoComercio 0 false) organizacionAmplia := by decide
example : ¬ EsDelito (mercancia .politicaComercial (euros 149999)) := by decide
example : EsDelito (mercancia .politicaComercial (euros 150000)) := by decide
example : ¬ EsDelito (mercancia .faunaFlora (euros 60000)) umbralGeneralParaTodos := by decide
example : EsDelito (mercancia .faunaFlora (euros 60000)) := by decide

/-- [LOC 2.4] Valor acumulado de una pluralidad de acciones u omisiones. -/
def valorAcumulado (ms : List Mercancia) : Centimos := (ms.map (fun m => m.valor)).sum

/-- [LOC 2.4] Pluralidad de acciones en ejecución de un plan preconcebido o aprovechando idéntica
ocasión: es delito si el valor acumulado alcanza el umbral de la clase. -/
def EsDelitoAcumulado (clase : Clase) (ms : List Mercancia) (c : Criterios := {}) : Prop :=
  EsDelito { clase := clase, valor := valorAcumulado ms } c

instance (clase : Clase) (ms : List Mercancia) (c : Criterios) :
    Decidable (EsDelitoAcumulado clase ms c) :=
  inferInstanceAs
    (Decidable (umbralDelito { clase := clase, valor := valorAcumulado ms } c ≤ valorAcumulado ms))

example : EsDelitoAcumulado .licitoComercio
    [mercancia .licitoComercio (euros 100000), mercancia .licitoComercio (euros 50000)] := by
  decide
example : ¬ EsDelitoAcumulado .licitoComercio
    [mercancia .licitoComercio (euros 100000), mercancia .licitoComercio (euros 49999)] := by
  decide
example : EsDelitoAcumulado .laboresTabaco
    [mercancia .laboresTabaco (euros 8000), mercancia .laboresTabaco (euros 8000)] := by decide
example : ¬ EsDelitoAcumulado .laboresTabaco
    [mercancia .laboresTabaco (euros 8000), mercancia .laboresTabaco (euros 6999)] := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 8000)) := by decide

/-- [LOC 2.5] Grados de imputación subjetiva. -/
inductive GradoDeCulpa where
  | dolo
  | imprudenciaGrave
  | imprudenciaLeve
  deriving BEq, DecidableEq, Repr

/-- [LOC 2.5] El delito solo se comete por dolo o por imprudencia grave. -/
def CulpableDeDelito : GradoDeCulpa → Bool
  | .dolo | .imprudenciaGrave => true
  | .imprudenciaLeve => false

example : CulpableDeDelito .imprudenciaGrave = true := by decide
example : CulpableDeDelito .imprudenciaLeve = false := by decide

/-- [LOC 2.5] La imprudencia leve no permite imputar el delito: la ley exige dolo o imprudencia grave. -/
theorem la_imprudencia_leve_no_es_culpable : CulpableDeDelito .imprudenciaLeve = false := rfl

/-- [LOC 2.6] La persona jurídica responde penalmente si concurren las circunstancias del artículo
31 bis del Código Penal. -/
def RespondeLaPersonaJuridica (circunstanciasDelArticulo31bis : Bool) : Prop :=
  circunstanciasDelArticulo31bis = true

instance (b : Bool) : Decidable (RespondeLaPersonaJuridica b) :=
  inferInstanceAs (Decidable (_ = _))

example : RespondeLaPersonaJuridica true := by decide
example : ¬ RespondeLaPersonaJuridica false := by decide

/-! ## Artículo 3: penalidad -/

/-- [LOC 3.1] Pena de prisión en años. -/
structure PenaDePrision where
  minimo : Nat := 0
  maximo : Nat := 0
  deriving BEq, DecidableEq, Repr

/-- [LOC 3.1] Prisión de uno a cinco años. -/
def penaBase : PenaDePrision := { minimo := 1, maximo := 5 }

/-- [LOC 3.1] Punto medio de la pena: 3 años en la pena base. -/
def PenaDePrision.puntoMedio (p : PenaDePrision) : Nat := (p.minimo + p.maximo) / 2

/-- [LOC 3.1] Mitad inferior de la pena. -/
def PenaDePrision.mitadInferior (p : PenaDePrision) : PenaDePrision :=
  { minimo := p.minimo, maximo := p.puntoMedio }

/-- [LOC 3.1] Mitad superior de la pena. -/
def PenaDePrision.mitadSuperior (p : PenaDePrision) : PenaDePrision :=
  { minimo := p.puntoMedio, maximo := p.maximo }

example : penaBase.mitadInferior = { minimo := 1, maximo := 3 } := by decide
example : penaBase.mitadSuperior = { minimo := 3, maximo := 5 } := by decide

/-- [LOC 3.1] La multa del delito va del tanto al séxtuplo del valor. -/
def multaDelDelito : Tramos := { minimo := pb 100, maximo := pb 600 }

/-- [LOC 3.1] Hechos típicos del contrabando, que deciden la mitad de la pena. -/
inductive Hecho where
  | importarSinPresentar
  | comercioSinRequisitos
  | consumoDeMercanciaEnTransito
  | politicaComercial
  | levanteIlicito
  | buqueDePorteMenor
  | alijoOTransbordo
  | patrimonioHistorico
  | generosEstancadosOProhibidos
  | faunaFlora
  | materialDeDefensa
  | levanteIlicitoDeBienes22
  deriving BEq, DecidableEq, Repr

/-- [LOC 3.1] Las penas se imponen en su mitad inferior en los hechos de las letras a), b) y e) del
artículo 2.1 —salvo en la letra e) para los productos de la letra d), que son las mercancías sujetas
a medidas de política comercial— y en su mitad superior en los demás. -/
def MitadInferior (h : Hecho) (m : Mercancia) : Prop :=
  h = .importarSinPresentar ∨ h = .comercioSinRequisitos ∨
    (h = .levanteIlicito ∧ m.clase ≠ .politicaComercial)

instance (h : Hecho) (m : Mercancia) : Decidable (MitadInferior h m) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [LOC 3.1] La mitad aplicable, como dato. -/
def mitadDeLaPena (h : Hecho) (m : Mercancia) : PenaDePrision :=
  if MitadInferior h m then penaBase.mitadInferior else penaBase.mitadSuperior

example : mitadDeLaPena .importarSinPresentar (mercancia .licitoComercio 0) =
    { minimo := 1, maximo := 3 } := by decide
example : mitadDeLaPena .alijoOTransbordo (mercancia .licitoComercio 0) =
    { minimo := 3, maximo := 5 } := by decide
example : mitadDeLaPena .levanteIlicito (mercancia .licitoComercio 0) =
    { minimo := 1, maximo := 3 } := by decide
example : mitadDeLaPena .levanteIlicito (mercancia .politicaComercial 0) =
    { minimo := 3, maximo := 5 } := by decide

/-- [LOC 3.1] La letra e) del artículo 2.1 va a la mitad superior cuando los productos son los de la
letra d): mercancías sujetas a medidas de política comercial. -/
theorem el_levante_de_politica_comercial_va_a_la_mitad_superior (v : Centimos) :
    mitadDeLaPena .levanteIlicito (mercancia .politicaComercial v) = penaBase.mitadSuperior := by
  unfold mitadDeLaPena
  have h : ¬ MitadInferior .levanteIlicito (mercancia .politicaComercial v) := by
    unfold MitadInferior mercancia
    simp
  simp [h]

/-- [LOC 3.1] y [LOC 3.2] Nivel de la pena: la imprudencia baja un grado y la facilidad especial sube
uno; cuando concurren las dos el texto no fija el orden. -/
inductive NivelPena where
  | base
  | unGradoInferior
  | unGradoSuperior
  | indeterminado
  deriving BEq, DecidableEq, Repr

/-- [LOC 3.1], [LOC 3.2] Desplazamiento de grado de la pena. -/
def nivelPena (imprudente facilidadEspecial : Bool) : NivelPena :=
  if imprudente && facilidadEspecial then .indeterminado
  else if imprudente then .unGradoInferior
  else if facilidadEspecial then .unGradoSuperior
  else .base

example : nivelPena false false = .base := by decide
example : nivelPena true false = .unGradoInferior := by decide
example : nivelPena false true = .unGradoSuperior := by decide
example : nivelPena true true = .indeterminado := by decide

/-- [LOC 3.3.b] Medida accesoria de la persona jurídica. -/
inductive MedidaAccesoria where
  /-- [LOC 3.3.b] Art. 2.2: suspensión de las actividades de importación, exportación o comercio. -/
  | suspensionDeLaActividad
  /-- [LOC 3.3.b] Art. 2.3: clausura de los locales o establecimientos. -/
  | clausuraDeLosLocales
  deriving BEq, DecidableEq, Repr

/-- [LOC 3.3] Pena de la persona jurídica: multa del duplo al cuádruplo del valor, prohibición de
obtener subvenciones y ayudas públicas entre uno y tres años y la medida accesoria del apartado 3.b).
-/
structure PenaDeLaPersonaJuridica where
  multa : Tramos := { minimo := pb 200, maximo := pb 400 }
  prohibicionMinimaAnios : Nat := 1
  prohibicionMaximaAnios : Nat := 3
  medidaAccesoria : Option MedidaAccesoria := none
  /-- Duración de la medida accesoria; `none` si la ley no la fija. -/
  duracionAccesoria : Option Rango := none
  deriving BEq, DecidableEq, Repr

/-- [LOC 3.3.b] La suspensión de actividades del artículo 2.2 dura entre seis meses y dos años. -/
def duracionSuspensionDeLaPersonaJuridica : Rango :=
  { inferior := { meses := 6 }, superior := { meses := 24 } }

/-- [LOC 3.3] Pena de la persona jurídica, con la accesoria que corresponde al supuesto del artículo
2 en que se comete el hecho: en los supuestos del apartado 3 —las clases sin umbral, el contrabando a
través de una organización y las labores de tabaco— clausura de los locales, y en los del apartado 2
suspensión de las actividades de importación, exportación o comercio. Supone que concurre el delito,
que es cuando procede esta pena; por eso el tabaco recibe la accesoria del apartado 3 sin volver a
mirar su umbral, y los demás bienes del apartado 2 solo cuando no concurre ninguna circunstancia del
apartado 3. -/
def penaPersonaJuridica (m : Mercancia) (c : Criterios := {}) : PenaDeLaPersonaJuridica :=
  if EnSupuesto23 m c then
    { multa := { minimo := pb 200, maximo := pb 400 }, prohibicionMinimaAnios := 1,
      prohibicionMaximaAnios := 3, medidaAccesoria := some .clausuraDeLosLocales }
  else if m.clase.EnSupuesto22 then
    { multa := { minimo := pb 200, maximo := pb 400 }, prohibicionMinimaAnios := 1,
      prohibicionMaximaAnios := 3, medidaAccesoria := some .suspensionDeLaActividad,
      duracionAccesoria := some duracionSuspensionDeLaPersonaJuridica }
  else
    { multa := { minimo := pb 200, maximo := pb 400 }, prohibicionMinimaAnios := 1,
      prohibicionMaximaAnios := 3 }

example : (penaPersonaJuridica (mercancia .faunaFlora 0)).medidaAccesoria =
    some .suspensionDeLaActividad := by decide
example : (penaPersonaJuridica (mercancia .drogas 0)).medidaAccesoria =
    some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).medidaAccesoria =
    some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco (euros 16000))).medidaAccesoria =
    some .clausuraDeLosLocales := by decide
example :
    (penaPersonaJuridica (conOrganizacion .licitoComercio (euros 100000) true)).medidaAccesoria =
      some .clausuraDeLosLocales := by decide
example :
    (penaPersonaJuridica (conOrganizacion .licitoComercio (euros 100000) false)).medidaAccesoria =
      none := by decide
example : (penaPersonaJuridica (conOrganizacion .licitoComercio (euros 100000) false)
    organizacionAmplia).medidaAccesoria = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .licitoComercio 0)).medidaAccesoria = none := by decide
example : (penaPersonaJuridica (mercancia .licitoComercio 0)).multa = { minimo := pb 200, maximo := pb 400 } :=
  by decide
example : (penaPersonaJuridica (mercancia .faunaFlora 0)).prohibicionMinimaAnios = 1 := by decide
example : (penaPersonaJuridica (mercancia .faunaFlora 0)).prohibicionMaximaAnios = 3 := by decide

/-- [LOC 3.3.b] Las labores de tabaco llevan clausura de los locales y no suspensión de actividades,
porque el hecho es delito por el apartado 3.b) del artículo 2 y no por el apartado 2. -/
theorem el_tabaco_lleva_clausura_y_no_suspension (v : Centimos) (c : Criterios) :
    (penaPersonaJuridica (mercancia .laboresTabaco v) c).medidaAccesoria =
      some .clausuraDeLosLocales := by
  have h : EnSupuesto23 (mercancia .laboresTabaco v) c = true := by
    unfold EnSupuesto23 SinUmbralPorOrganizacion mercancia Clase.SinUmbral
    rfl
  unfold penaPersonaJuridica
  simp [h]

/-- [LOC 3.3.b] El contrabando a través de una organización criminal lleva clausura de los locales
aunque el bien sea de lícito comercio: el supuesto es el del artículo 2.3.a, no el del artículo 2.2.
Caso: una sociedad importa 100.000 € de mercancía de lícito comercio por medio de una organización
criminal; es delito sin necesidad de umbral ([LOC 2.3.a]) y la pena accesoria es la clausura. -/
theorem la_organizacion_criminal_lleva_clausura (clase : Clase) (v : Centimos) (c : Criterios) :
    (penaPersonaJuridica (conOrganizacion clase v true) c).medidaAccesoria =
      some .clausuraDeLosLocales := by
  have h : EnSupuesto23 (conOrganizacion clase v true) c = true := by
    unfold EnSupuesto23 SinUmbralPorOrganizacion conOrganizacion
    rfl
  unfold penaPersonaJuridica
  simp [h]

/-- [LOC 3.4] La conspiración y la proposición solo son punibles en el contrabando de material de
defensa o de productos y tecnologías de doble uso. -/
def EsConspiracionPunible (clase : Clase) : Prop :=
  clase = .materialDefensa ∨ clase = .dobleUso

instance (clase : Clase) : Decidable (EsConspiracionPunible clase) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LOC 3.4] Grados que se bajan por conspiración o proposición: uno o dos. -/
def gradosDeLaConspiracion (dosGrados : Bool) : Nat := if dosGrados then 2 else 1

example : EsConspiracionPunible .dobleUso := by decide
example : ¬ EsConspiracionPunible .laboresTabaco := by decide
example : ¬ EsConspiracionPunible .drogas := by decide
example : gradosDeLaConspiracion true = 2 := by decide
example : gradosDeLaConspiracion false = 1 := by decide

/-! ## Artículos 4 y 5: responsabilidad civil y comiso -/

/-- [LOC 4] La responsabilidad civil del delito comprende la deuda tributaria no ingresada y sus
intereses de demora. -/
def responsabilidadCivil (deudaNoIngresada interesesDeDemora : Centimos) : Centimos :=
  deudaNoIngresada + interesesDeDemora

example : responsabilidadCivil (euros 100000) (euros 5000) = euros 105000 := by decide

/-- [LOC 5.1] Bienes, efectos e instrumentos que lleva consigo la pena de comiso. -/
inductive BienDecomisable where
  | mercancia
  | materialesOInstrumentos
  | mediosDeTransporte
  | ganancias
  | instrumentos
  deriving BEq, DecidableEq, Repr

/-- [LOC 5.1.c], [LOC 5.3] Circunstancias que excluyen el comiso. -/
structure Comiso where
  bien : BienDecomisable := .mercancia
  /-- ¿Es de lícito comercio? -/
  licitoComercio : Bool := false
  /-- ¿Es de un tercero de buena fe o lo ha adquirido de buena fe? -/
  terceroDeBuenaFe : Bool := false
  /-- [LOC 5.1.c] El medio de transporte pertenece a un tercero sin participación. -/
  terceroSinParticipacion : Bool := false
  /-- [LOC 5.1.c] El juez estima desproporcionada la pena accesoria. -/
  desproporcionado : Bool := false
  deriving BEq, DecidableEq, Repr

/-- [LOC 5.3] No se procede al comiso de bienes de lícito comercio de un tercero de buena fe. -/
def ExcluidoPorTerceroDeBuenaFe (c : Comiso) : Prop :=
  c.licitoComercio = true ∧ c.terceroDeBuenaFe = true

instance (c : Comiso) : Decidable (ExcluidoPorTerceroDeBuenaFe c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOC 5.1.c] No se procede al comiso del medio de transporte del tercero sin participación cuando
el juez estima desproporcionada la pena accesoria. -/
def ExcluidoPorDesproporcion (c : Comiso) : Prop :=
  c.bien = .mediosDeTransporte ∧ c.terceroSinParticipacion = true ∧ c.desproporcionado = true

instance (c : Comiso) : Decidable (ExcluidoPorDesproporcion c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LOC 5.1], [LOC 5.3] Procede el comiso salvo las dos exclusiones. -/
def ProcedeElComiso (c : Comiso) : Prop :=
  ¬ ExcluidoPorTerceroDeBuenaFe c ∧ ¬ ExcluidoPorDesproporcion c

instance (c : Comiso) : Decidable (ProcedeElComiso c) := inferInstanceAs (Decidable (_ ∧ _))

example : ¬ ProcedeElComiso { licitoComercio := true, terceroDeBuenaFe := true } := by decide
example : ProcedeElComiso { licitoComercio := false, terceroDeBuenaFe := true } := by decide
example : ProcedeElComiso { bien := .mediosDeTransporte, terceroSinParticipacion := true } := by
  decide
example : ¬ ProcedeElComiso { bien := .mediosDeTransporte, terceroSinParticipacion := true, desproporcionado := true } := by
  decide

/-- [LOC 5.3] La buena fe del tercero solo excluye el comiso si el bien es de lícito comercio: un
género prohibido se decomisa aunque sea de un tercero de buena fe. -/
theorem el_bien_ilicito_se_decomisa_aunque_sea_de_un_tercero
    (c : Comiso) (h : c.licitoComercio = false) :
    ¬ ExcluidoPorTerceroDeBuenaFe c := by
  unfold ExcluidoPorTerceroDeBuenaFe
  simp [h]

/-- [LOC 5.2] Si no es posible el comiso de los bienes, se acuerda por valor equivalente de otros
bienes del responsable. -/
def ComisoPorValorEquivalente (valor : Centimos) (valorDeOtrosBienes : Centimos) : Prop :=
  valor ≤ valorDeOtrosBienes

instance (valor otros : Centimos) : Decidable (ComisoPorValorEquivalente valor otros) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ComisoPorValorEquivalente (euros 1000) (euros 1000) := by decide
example : ¬ ComisoPorValorEquivalente (euros 1001) (euros 1000) := by decide

/-- [LOC 5.6] Los bienes de lícito comercio decomisados se adjudican al Estado y los enajena la
Agencia Estatal de Administración Tributaria; los de drogas o precursores, la Mesa de Coordinación de
Adjudicaciones. -/
inductive Adjudicatario where
  | agenciaTributaria
  | mesaDeCoordinacionDeAdjudicaciones
  deriving BEq, DecidableEq, Repr

/-- [LOC 5.6] Quién enajena los bienes decomisados según la clase. -/
def adjudicatario (clase : Clase) : Adjudicatario :=
  if clase == .drogas || clase == .precursoresDrogas then .mesaDeCoordinacionDeAdjudicaciones
  else .agenciaTributaria

example : adjudicatario .drogas = .mesaDeCoordinacionDeAdjudicaciones := by decide
example : adjudicatario .precursoresDrogas = .mesaDeCoordinacionDeAdjudicaciones := by decide
example : adjudicatario .laboresTabaco = .agenciaTributaria := by decide

/-! ## Artículo 7: enajenación anticipada -/

/-- [LOC 7.1] Motivos que permiten enajenar antes del pronunciamiento o firmeza del fallo. -/
inductive MotivoDeEnajenacion where
  | abandonoDelPropietario
  | peligroParaLaSaludOSeguridadPublica
  | depreciacionPorElTranscursoDelTiempo
  deriving BEq, DecidableEq, Repr

/-- [LOC 7.1] Sin motivo hay que esperar al pronunciamiento o a la firmeza del fallo; con motivo, la
enajenación anticipada procede. -/
def RequiereEsperarLaFirmeza (motivo : Option MotivoDeEnajenacion) : Prop := motivo = none

instance (motivo : Option MotivoDeEnajenacion) : Decidable (RequiereEsperarLaFirmeza motivo) :=
  inferInstanceAs (Decidable (_ = none))

example : ¬ RequiereEsperarLaFirmeza (some .abandonoDelPropietario) := by decide
example : ¬ RequiereEsperarLaFirmeza (some .peligroParaLaSaludOSeguridadPublica) := by decide
example : RequiereEsperarLaFirmeza none := by decide

/-! ## Artículo 10: valoración de los bienes -/

/-- [LOC 10] Reglas de valoración del artículo 10. -/
inductive ReglaDeValoracion where
  | precioMaximoDeVentaAlPublico
  | precioMedioDeclaradoEnAduanas
  | precioOficialOMedioDeMercado
  deriving BEq, DecidableEq, Repr

/-- [LOC 6], [LOC 10.1], [LOC 10.3], [LOC 10.4] Regla de valoración: los géneros estancados por el
precio máximo de venta al público; las operaciones de importación o exportación no comprendidas en el
apartado 1, por el precio medio declarado en aduanas de la subpartida; el resto, por su precio
oficial o el precio medio de mercado. -/
def reglaDeValoracion (m : Mercancia) (esImportacionOExportacion : Bool) : ReglaDeValoracion :=
  if m.clase.EsGeneroEstancado then .precioMaximoDeVentaAlPublico
  else if esImportacionOExportacion then .precioMedioDeclaradoEnAduanas
  else .precioOficialOMedioDeMercado

/-- [LOC 10.2] Además, en los bienes de las letras a) y b) del artículo 2.2 y en los delitos de
lícito comercio el juez recaba asesoramiento e informes de las Administraciones competentes. -/
def Clase.RecabaInformes : Clase → Bool
  | .patrimonioHistorico | .generoEstancado | .generoProhibido | .faunaFlora | .laboresTabaco
  | .licitoComercio => true
  | _ => false

/-- [LOC 10.2] Propiedad «el juez recaba asesoramiento e informes». -/
def RecabaInformes (m : Mercancia) : Prop := m.clase.RecabaInformes = true

instance (m : Mercancia) : Decidable (RecabaInformes m) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LOC 10.1] Las labores de tabaco, aunque se importen, se valoran por el precio máximo de venta al
público. -/
theorem el_tabaco_se_valora_por_el_precio_maximo (v : Centimos) :
    reglaDeValoracion (mercancia .laboresTabaco v) true = .precioMaximoDeVentaAlPublico := by
  unfold reglaDeValoracion Clase.EsGeneroEstancado mercancia
  simp

/-- [LOC 10.3] La importación de un bien de lícito comercio se valora por el precio medio declarado en
aduanas, y no por el precio de mercado. -/
theorem la_importacion_se_valora_en_aduanas (v : Centimos) :
    reglaDeValoracion (mercancia .licitoComercio v) true = .precioMedioDeclaradoEnAduanas := by
  unfold reglaDeValoracion Clase.EsGeneroEstancado mercancia
  simp

/-- [LOC 10.5] El valor se determina en relación con la fecha de realización del ilícito o, de no
conocerse ésta, con la del descubrimiento del ilícito o la aprehensión de los bienes. -/
def fechaDeLaValoracion (fechaDelIlicito : Option Nat) (descubrimiento : Nat) : Nat :=
  match fechaDelIlicito with
  | some f => f
  | none => descubrimiento

theorem la_valoracion_usa_la_fecha_del_ilicito (f descubrimiento : Nat) :
    fechaDeLaValoracion (some f) descubrimiento = f := rfl

theorem sin_fecha_del_ilicito_se_usa_el_descubrimiento (descubrimiento : Nat) :
    fechaDeLaValoracion none descubrimiento = descubrimiento := rfl

example : fechaDeLaValoracion (some 40) 90 = 40 := by decide
example : fechaDeLaValoracion none 90 = 90 := by decide

example : reglaDeValoracion (mercancia .licitoComercio 0) false =
    .precioOficialOMedioDeMercado := by decide
example : RecabaInformes (mercancia .faunaFlora 0) := by decide
example : RecabaInformes (mercancia .generoProhibido 0) := by decide
example : ¬ RecabaInformes (mercancia .drogas 0) := by decide

/-! ## Artículo 11: infracciones administrativas -/

/-- [LOC 11.2] Clases de infracción administrativa de contrabando. -/
inductive ClaseInfraccion where
  | leve
  | grave
  | muyGrave
  deriving BEq, DecidableEq, Repr

/-- [LOC 11.2] Tramos de graduación por valor de la escala general: leve por debajo de 37.500 €. -/
def tramoGeneralLeve : Centimos := euros 37500

/-- [LOC 11.2] Límite superior del tramo grave de la escala general. -/
def tramoGeneralGrave : Centimos := euros 112500

/-- [LOC 11.2] Tramos de la escala de los bienes del artículo 2.2: leve por debajo de 6.000 €. -/
def tramo22Leve : Centimos := euros 6000

/-- [LOC 11.2] Límite superior del tramo grave de la escala del artículo 2.2. -/
def tramo22Grave : Centimos := euros 18000

/-- [LOC 11.2] Tramos de la escala de las labores de tabaco: leve por debajo de 1.000 €. -/
def tramoTabacoLeve : Centimos := euros 1000

/-- [LOC 11.2] Límite superior del tramo grave de la escala de las labores de tabaco. -/
def tramoTabacoGrave : Centimos := euros 6000

/-- [LOC 11.2] Límites de la escala de graduación que corresponde a la clase de bien. -/
def limitesDeGraduacion (clase : Clase) : Centimos × Centimos :=
  if clase == .laboresTabaco then (tramoTabacoLeve, tramoTabacoGrave)
  else if clase.EnSupuesto22 then (tramo22Leve, tramo22Grave)
  else (tramoGeneralLeve, tramoGeneralGrave)

/-- [LOC 11.2] Graduación de la infracción por el valor: leve si es inferior al primer límite, grave
si está entre los dos —ambos incluidos— y muy grave si supera el segundo. -/
def claseInfraccion (m : Mercancia) : ClaseInfraccion :=
  let l := limitesDeGraduacion m.clase
  if m.valor < l.1 then .leve else if m.valor ≤ l.2 then .grave else .muyGrave

/-- [LOC 11.1] La conducta solo es infracción administrativa cuando no constituye delito. -/
def EsInfraccionAdministrativa (m : Mercancia) (c : Criterios := {}) : Prop := ¬ EsDelito m c

instance (m : Mercancia) (c : Criterios) : Decidable (EsInfraccionAdministrativa m c) :=
  inferInstanceAs (Decidable (¬ _))

example : claseInfraccion (mercancia .licitoComercio (euros 37499)) = .leve := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 37500)) = .grave := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 112500)) = .grave := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 112501)) = .muyGrave := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 149999)) = .muyGrave := by decide
example : claseInfraccion (mercancia .generoEstancado (euros 5999)) = .leve := by decide
example : claseInfraccion (mercancia .generoEstancado (euros 6000)) = .grave := by decide
example : claseInfraccion (mercancia .generoEstancado (euros 18000)) = .grave := by decide
example : claseInfraccion (mercancia .generoEstancado (euros 18001)) = .muyGrave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 999)) = .leve := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 1000)) = .grave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 6000)) = .grave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 6001)) = .muyGrave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 14999)) = .muyGrave := by decide
example : claseInfraccion (mercancia .politicaComercial (euros 37499)) = .leve := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 14999)) := by decide
example : EsInfraccionAdministrativa (mercancia .laboresTabaco (euros 14999)) := by decide
example : ¬ EsInfraccionAdministrativa (mercancia .licitoComercio (euros 150000)) := by decide
example : EsInfraccionAdministrativa (mercancia .licitoComercio (euros 149999)) := by decide

example : claseInfraccion (mercancia .laboresTabaco (euros 6001)) = .muyGrave := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 6001)) := by decide
example : EsInfraccionAdministrativa (mercancia .laboresTabaco (euros 6001)) := by decide

/-- [LOC 11.3] y [LOC 11.4] Conductas típicas distintas de las del artículo 2: rotura de precintos,
resistencia, negativa u obstrucción. -/
inductive Conducta where
  | roturaDePrecintoDeMaquina
  | roturaDePrecintoDeCierre
  | noFacilitarDocumentacion
  | noAtenderRequerimiento
  | incomparecencia
  | negarEntradaOReconocimiento
  | coacciones
  | otraObstruccion
  deriving BEq, DecidableEq, Repr

/-- [LOC 11.5] Son muy graves las conductas del apartado 3; graves las letras d) y e) del apartado 4;
leves el resto de las del apartado 4. -/
def claseDeConducta : Conducta → ClaseInfraccion
  | .roturaDePrecintoDeMaquina | .roturaDePrecintoDeCierre => .muyGrave
  | .negarEntradaOReconocimiento | .coacciones => .grave
  | .noFacilitarDocumentacion | .noAtenderRequerimiento | .incomparecencia | .otraObstruccion =>
    .leve

example : claseDeConducta .roturaDePrecintoDeMaquina = .muyGrave := by decide
example : claseDeConducta .roturaDePrecintoDeCierre = .muyGrave := by decide
example : claseDeConducta .negarEntradaOReconocimiento = .grave := by decide
example : claseDeConducta .coacciones = .grave := by decide
example : claseDeConducta .noAtenderRequerimiento = .leve := by decide
example : claseDeConducta .otraObstruccion = .leve := by decide

/-- [LOC 11.1] Presunción de destino al consumo de las mercancías en tránsito, que admite prueba en
contrario. -/
def DestinoAlConsumoPresunto (intactas medidasRespetadas pruebaEnContrario : Bool) : Prop :=
  (intactas = false ∨ medidasRespetadas = false) ∧ pruebaEnContrario = false

instance (intactas medidas prueba : Bool) :
    Decidable (DestinoAlConsumoPresunto intactas medidas prueba) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DestinoAlConsumoPresunto false true false := by decide
example : DestinoAlConsumoPresunto true false false := by decide
example : ¬ DestinoAlConsumoPresunto false true true := by decide
example : ¬ DestinoAlConsumoPresunto true true false := by decide

/-! ## Artículo 12: sanciones -/

/-- [LOC 12] Escala de la multa a la que pertenece la clase de bien. -/
inductive Regimen where
  | general
  | supuesto22
  | tabaco
  deriving BEq, DecidableEq, Repr

/-- [LOC 12.1], [LOC 12.2.a] Escala aplicable: la del apartado 2.a) para los bienes del artículo 2.2
—con escala propia para las labores de tabaco— y la del apartado 1 en los demás casos. -/
def regimenDeMulta (clase : Clase) : Regimen :=
  if clase == .laboresTabaco then .tabaco
  else if clase.EnSupuesto22 then .supuesto22
  else .general

/-- [LOC 12.1] y [LOC 12.2.a] Porcentajes de la multa: 100–150, 150–250 y 250–350 % en la escala
general; 200–225, 225–275 y 275–350 % para los bienes del artículo 2.2; y 200–300, 300–450 y
450–600 % para las labores de tabaco. -/
def porcentajesDe : Regimen → ClaseInfraccion → Tramos
  | .general, .leve => { minimo := pb 100, maximo := pb 150 }
  | .general, .grave => { minimo := pb 150, maximo := pb 250 }
  | .general, .muyGrave => { minimo := pb 250, maximo := pb 350 }
  | .supuesto22, .leve => { minimo := pb 200, maximo := pb 225 }
  | .supuesto22, .grave => { minimo := pb 225, maximo := pb 275 }
  | .supuesto22, .muyGrave => { minimo := pb 275, maximo := pb 350 }
  | .tabaco, .leve => { minimo := pb 200, maximo := pb 300 }
  | .tabaco, .grave => { minimo := pb 300, maximo := pb 450 }
  | .tabaco, .muyGrave => { minimo := pb 450, maximo := pb 600 }

/-- [LOC 12] Porcentajes aplicables a la multa de una infracción sobre bienes de esa clase. -/
def porcentajes (clase : Clase) (cl : ClaseInfraccion) : Tramos :=
  porcentajesDe (regimenDeMulta clase) cl

/-- [LOC 12.1] y [LOC 12.2.a] Importes mínimos de la multa: 500 € en la escala general, 1.000 € en la
del artículo 2.2 y 2.000 € para las labores de tabaco. -/
def importeMinimoDe : Regimen → Centimos
  | .general => euros 500
  | .supuesto22 => euros 1000
  | .tabaco => euros 2000

/-- [LOC 12] Importe mínimo de la multa de una infracción sobre bienes de esa clase. -/
def importeMinimoDeLaMulta (clase : Clase) : Centimos := importeMinimoDe (regimenDeMulta clase)

/-- Máximo de dos importes. -/
def maxImporte (a b : Centimos) : Centimos := if a ≤ b then b else a

/-- [LOC 12.1] Multa proporcional al valor de los bienes, con el importe mínimo de su escala. -/
def multa (m : Mercancia) (porcentaje : PuntosBasicos) : Centimos :=
  maxImporte (aplicarPuntosBasicos m.valor porcentaje) (importeMinimoDeLaMulta m.clase)

theorem le_maxImporte_derecha (a b : Nat) : b ≤ maxImporte a b := by
  unfold maxImporte
  by_cases h : a ≤ b
  · simp only [h, ite_true]
    exact Nat.le_refl b
  · simp only [h, ite_false]
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

theorem maxImporte_monotona {a a' b b' : Nat} (ha : a ≤ a') (hb : b ≤ b') :
    maxImporte a b ≤ maxImporte a' b' := by
  unfold maxImporte
  by_cases h : a ≤ b
  · simp only [h, ite_true]
    by_cases h' : a' ≤ b'
    · simp only [h', ite_true]
      exact hb
    · simp only [h', ite_false]
      exact Nat.le_trans hb (Nat.le_of_lt (Nat.lt_of_not_le h'))
  · simp only [h, ite_false]
    by_cases h' : a' ≤ b'
    · simp only [h', ite_true]
      exact Nat.le_trans ha h'
    · simp only [h', ite_false]
      exact ha

theorem multa_no_baja_del_minimo (m : Mercancia) (porcentaje : PuntosBasicos) :
    importeMinimoDeLaMulta m.clase ≤ multa m porcentaje := by
  unfold multa
  exact le_maxImporte_derecha _ _

theorem aplicarPuntosBasicos_monotona (importe : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPuntosBasicos importe p ≤ aplicarPuntosBasicos importe q := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

theorem multa_crece_con_el_porcentaje (m : Mercancia) {p q : PuntosBasicos} (h : p ≤ q) :
    multa m p ≤ multa m q := by
  unfold multa
  exact maxImporte_monotona (aplicarPuntosBasicos_monotona m.valor h) (Nat.le_refl _)

/-- [LOC 12] Los tramos de porcentajes de cada escala están encadenados: el máximo de un tramo no pasa
del mínimo del siguiente, de modo que la cuantía no depende de la etiqueta del tramo. -/
theorem tramos_encadenados (r : Regimen) :
    (porcentajesDe r .leve).maximo ≤ (porcentajesDe r .grave).minimo ∧
      (porcentajesDe r .grave).maximo ≤ (porcentajesDe r .muyGrave).minimo := by
  cases r <;> decide

/-- [LOC 12] Ningún tramo de porcentajes está vacío. -/
theorem tramos_no_vacios (r : Regimen) (cl : ClaseInfraccion) :
    (porcentajesDe r cl).minimo ≤ (porcentajesDe r cl).maximo := by
  cases cl <;> cases r <;> decide

/-- [LOC 12] Las multas mínimas de las tres escalas, ordenadas de menor a mayor. -/
theorem minimos_ordenados :
    importeMinimoDe .general < importeMinimoDe .supuesto22 ∧
      importeMinimoDe .supuesto22 < importeMinimoDe .tabaco := by decide

example : multa (mercancia .licitoComercio (euros 100000)) (pb 100) = euros 100000 := by decide
example : multa (mercancia .licitoComercio 0) (pb 100) = euros 500 := by decide
example : multa (mercancia .generoEstancado 0) (pb 100) = euros 1000 := by decide
example : multa (mercancia .laboresTabaco 0) (pb 100) = euros 2000 := by decide
example : multa (mercancia .laboresTabaco (euros 10000)) (pb 450) = euros 45000 := by decide
example : porcentajes .laboresTabaco .muyGrave = { minimo := pb 450, maximo := pb 600 } := by decide
example : porcentajes .generoProhibido .leve = { minimo := pb 200, maximo := pb 225 } := by decide
example : porcentajes .licitoComercio .muyGrave = { minimo := pb 250, maximo := pb 350 } := by decide
example : porcentajes .generoEstancado .grave = { minimo := pb 225, maximo := pb 275 } := by decide
example : porcentajes .laboresTabaco .grave = { minimo := pb 300, maximo := pb 450 } := by decide

/-- [LOC 12.2.b] Labores de tabaco, infracción leve: de siete días a seis meses. -/
def rangoTabacoLeve : Rango := { inferior := { dias := 7 }, superior := { meses := 6 } }

/-- [LOC 12.2.b] Labores de tabaco, infracción grave: de seis meses y un día a doce meses. -/
def rangoTabacoGrave : Rango := { inferior := { meses := 6, dias := 1 }, superior := { meses := 12 } }

/-- [LOC 12.2.b] Labores de tabaco, infracción muy grave: de doce meses y un día a veinticuatro
meses. -/
def rangoTabacoMuyGrave : Rango :=
  { inferior := { meses := 12, dias := 1 }, superior := { meses := 24 } }

/-- [LOC 12.2.b] Resto de bienes del artículo 2.2, infracción grave: de cuatro días a seis meses. -/
def rango22Grave : Rango := { inferior := { dias := 4 }, superior := { meses := 6 } }

/-- [LOC 12.2.b] Resto de bienes del artículo 2.2, infracción muy grave: de seis meses y un día a doce
meses. -/
def rango22MuyGrave : Rango := { inferior := { meses := 6, dias := 1 }, superior := { meses := 12 } }

/-- [LOC 12.2.b] Duraciones de las labores de tabaco. -/
def rangoCierreTabaco : ClaseInfraccion → Option Rango
  | .leve => some rangoTabacoLeve
  | .grave => some rangoTabacoGrave
  | .muyGrave => some rangoTabacoMuyGrave

/-- [LOC 12.2.b] Duraciones del resto de bienes del artículo 2.2. -/
def rangoCierre22 : ClaseInfraccion → Option Rango
  | .leve => none
  | .grave => some rango22Grave
  | .muyGrave => some rango22MuyGrave

/-- [LOC 12.2.b] Horquilla del cierre o de la suspensión; `none` cuando la ley no fija duración. -/
def rangoCierre (m : Mercancia) (cl : ClaseInfraccion) : Option Rango :=
  if m.clase == .laboresTabaco then rangoCierreTabaco cl
  else if m.clase.EnSupuesto22 then rangoCierre22 cl
  else none

/-- [LOC 12.2.b] Para las labores de tabaco el cierre se impone; en el resto de supuestos la sanción
puede consistir en el cierre o en la suspensión del ejercicio de la actividad. -/
def CierreObligatorio (m : Mercancia) : Prop := m.clase = .laboresTabaco

instance (m : Mercancia) : Decidable (CierreObligatorio m) :=
  inferInstanceAs (Decidable (_ = _))

/-- Antecedente del sujeto infractor: resolución firme, años transcurridos y si la resolución lo fue
por delito de contrabando o por infracción administrativa muy grave. -/
structure Antecedente where
  firme : Bool := false
  anios : Nat := 0
  /-- [LOC 12.2.b] La resolución lo fue por delito de contrabando o por infracción administrativa muy
  grave. Es `false` en las infracciones graves y leves, que no cuentan para el cierre definitivo. -/
  esMuyGraveOPorDelito : Bool := false
  deriving BEq, DecidableEq, Repr

/-- [LOC 12bis.1.a] Reiteración para graduar la sanción: basta **un** antecedente firme dentro de los
cinco años anteriores a la comisión de la infracción, cualquiera que sea la gravedad de la resolución
—el precepto admite «cualquier infracción administrativa de contrabando»—. -/
def EsReiteracion (a : Antecedente) : Prop := a.firme = true ∧ a.anios ≤ 5

instance (a : Antecedente) : Decidable (EsReiteracion a) := inferInstanceAs (Decidable (_ ∧ _))

/-- [LOC 12.2.b] Antecedente que cuenta para el cierre definitivo: además de firme y dentro de los
cinco años, la resolución ha de ser por delito de contrabando o por infracción administrativa muy
grave. -/
def CuentaParaElCierre (a : Antecedente) : Prop :=
  EsReiteracion a ∧ a.esMuyGraveOPorDelito = true

instance (a : Antecedente) : Decidable (CuentaParaElCierre a) := inferInstanceAs (Decidable (_ ∧ _))

/-- [LOC 12.2.b] Reiteración para el cierre definitivo: **dos** resoluciones firmes por delito de
contrabando o por infracción administrativa muy grave dentro de los cinco años anteriores a la
comisión de la infracción muy grave. Las infracciones graves y leves no cuentan, aunque sean firmes y
recientes. -/
def HayReiteracionParaElCierre (primero segundo : Antecedente) : Prop :=
  CuentaParaElCierre primero ∧ CuentaParaElCierre segundo

instance (primero segundo : Antecedente) : Decidable (HayReiteracionParaElCierre primero segundo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsReiteracion { firme := true, anios := 5 } := by decide
example : ¬ EsReiteracion { firme := true, anios := 6 } := by decide
example : ¬ EsReiteracion { firme := false, anios := 1 } := by decide
example : EsReiteracion { firme := true, anios := 1 } := by decide
example : CuentaParaElCierre { firme := true, anios := 1, esMuyGraveOPorDelito := true } := by decide
example : ¬ CuentaParaElCierre { firme := true, anios := 1 } := by decide
example : ¬ CuentaParaElCierre { firme := true, anios := 6, esMuyGraveOPorDelito := true } := by
  decide
example : HayReiteracionParaElCierre { firme := true, anios := 1, esMuyGraveOPorDelito := true }
    { firme := true, anios := 4, esMuyGraveOPorDelito := true } := by decide
example : ¬ HayReiteracionParaElCierre { firme := true, anios := 1 } { firme := false } := by decide

/-- [LOC 12.2.b] El cierre definitivo exige labores de tabaco, infracción muy grave y reiteración:
dos resoluciones firmes por delito de contrabando o por infracción administrativa muy grave en los
cinco años anteriores. -/
def CierreDefinitivo (m : Mercancia) (cl : ClaseInfraccion) (primero segundo : Antecedente) : Prop :=
  m.clase = .laboresTabaco ∧ cl = .muyGrave ∧ HayReiteracionParaElCierre primero segundo

instance (m : Mercancia) (cl : ClaseInfraccion) (primero segundo : Antecedente) :
    Decidable (CierreDefinitivo m cl primero segundo) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem el_cierre_definitivo_solo_para_muy_graves (m : Mercancia) (cl : ClaseInfraccion)
    (primero segundo : Antecedente) (h : CierreDefinitivo m cl primero segundo) :
    cl = .muyGrave := h.2.1

theorem el_cierre_definitivo_exige_reiteracion (m : Mercancia) (cl : ClaseInfraccion)
    (primero segundo : Antecedente) (h : CierreDefinitivo m cl primero segundo) :
    HayReiteracionParaElCierre primero segundo := h.2.2

/-- [LOC 12.2.b] Los dos antecedentes que permiten el cierre definitivo han de ser por delito de
contrabando o por infracción administrativa muy grave: dos infracciones leves, aunque sean firmes y
estén dentro de los cinco años, no lo permiten. -/
theorem el_cierre_definitivo_no_se_apoya_en_leves (m : Mercancia) (cl : ClaseInfraccion)
    (primero segundo : Antecedente) (h : CierreDefinitivo m cl primero segundo) :
    primero.esMuyGraveOPorDelito = true ∧ segundo.esMuyGraveOPorDelito = true :=
  ⟨h.2.2.1.2, h.2.2.2.2⟩

theorem el_cierre_definitivo_solo_para_el_tabaco (m : Mercancia) (cl : ClaseInfraccion)
    (primero segundo : Antecedente) (h : CierreDefinitivo m cl primero segundo) :
    m.clase = .laboresTabaco := h.1

example : CierreObligatorio (mercancia .laboresTabaco 0) := by decide
example : ¬ CierreObligatorio (mercancia .generoEstancado 0) := by decide
example : CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    { firme := true, anios := 1, esMuyGraveOPorDelito := true }
    { firme := true, anios := 4, esMuyGraveOPorDelito := true } := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .grave
    { firme := true, anios := 1, esMuyGraveOPorDelito := true }
    { firme := true, anios := 4, esMuyGraveOPorDelito := true } := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    { firme := true, anios := 1, esMuyGraveOPorDelito := false }
    { firme := true, anios := 4, esMuyGraveOPorDelito := false } := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    { firme := true, anios := 1, esMuyGraveOPorDelito := true }
    { firme := true, anios := 4, esMuyGraveOPorDelito := false } := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    { firme := true, anios := 1, esMuyGraveOPorDelito := true } { firme := false } := by decide
example : ¬ CierreDefinitivo (mercancia .generoEstancado 0) .muyGrave
    { firme := true, anios := 1, esMuyGraveOPorDelito := true }
    { firme := true, anios := 4, esMuyGraveOPorDelito := true } := by decide
example : rangoCierre (mercancia .generoEstancado 0) .leve = none := by decide
example : rangoCierre (mercancia .laboresTabaco 0) .leve = some rangoTabacoLeve := by decide
example : rangoCierre (mercancia .laboresTabaco 0) .muyGrave = some rangoTabacoMuyGrave := by decide
example : rangoCierre (mercancia .generoProhibido 0) .muyGrave = some rango22MuyGrave := by decide

/-- [LOC 12.2.b] Las horquillas de duración del tabaco no se solapan: la leve acaba antes de que
empiece la grave, y la grave antes de que empiece la muy grave. -/
theorem las_horquillas_del_tabaco_no_se_solapan :
    rangoTabacoLeve.superior.aDias Calendario.naturales <
      rangoTabacoGrave.inferior.aDias Calendario.naturales ∧
    rangoTabacoGrave.superior.aDias Calendario.naturales <
      rangoTabacoMuyGrave.inferior.aDias Calendario.naturales := by decide

example : ¬ rangoTabacoGrave.Contiene Calendario.naturales { meses := 6 } := by decide
example : rangoTabacoGrave.Contiene Calendario.naturales { meses := 6, dias := 1 } := by decide
example : rangoTabacoMuyGrave.Contiene Calendario.naturales { meses := 12, dias := 1 } := by decide
example : ¬ rangoTabacoMuyGrave.Contiene Calendario.naturales { meses := 12 } := by decide
example : rangoTabacoLeve.Contiene Calendario.naturales { dias := 7 } := by decide
example : ¬ rangoTabacoLeve.Contiene Calendario.naturales { dias := 6 } := by decide
example : rango22Grave.Contiene Calendario.naturales { dias := 4 } := by decide

/-- [LOC 12.3] El quebrantamiento se sanciona con el doble de la multa acordada en el expediente
quebrantado. -/
def multaPorQuebrantamiento (multaQuebrantada : Centimos) : Centimos := 2 * multaQuebrantada

/-- [LOC 12.3.b.1.º] Periodo adicional de cierre: igual al quebrantado y el doble si se prueba
actividad económica en el establecimiento. -/
def periodoAdicionalDeCierre (periodoQuebrantado : Duracion) (actividadProbada : Bool) : Duracion :=
  if actividadProbada then
    { meses := 2 * periodoQuebrantado.meses, dias := 2 * periodoQuebrantado.dias }
  else periodoQuebrantado

example : multaPorQuebrantamiento (euros 5000) = euros 10000 := by decide
example : periodoAdicionalDeCierre { meses := 6 } false = { meses := 6 } := by decide
example : periodoAdicionalDeCierre { meses := 6 } true = { meses := 12 } := by decide

/-- [LOC 12.4] Multa fija por resistencia: 1.000 € las leves, 3.000 € las graves y 5.000 € las
coacciones del artículo 11.4.e cuando no tengan la consideración de delito. -/
def multaPorResistencia (co : Conducta) (esDelito : Bool) : Option Centimos :=
  match claseDeConducta co with
  | .leve => some (euros 1000)
  | .grave =>
    if co == .coacciones then (if esDelito then none else some (euros 5000))
    else some (euros 3000)
  | .muyGrave => none

example : multaPorResistencia .incomparecencia false = some (euros 1000) := by decide
example : multaPorResistencia .noAtenderRequerimiento false = some (euros 1000) := by decide
example : multaPorResistencia .negarEntradaOReconocimiento false = some (euros 3000) := by decide
example : multaPorResistencia .coacciones false = some (euros 5000) := by decide
example : multaPorResistencia .coacciones true = none := by decide
example : multaPorResistencia .roturaDePrecintoDeCierre false = none := by decide

/-- [LOC 12.5] El cierre o la suspensión se cumple de forma ininterrumpida: desde el inicio hasta el
cese transcurren exactamente los días de la duración impuesta. -/
def CumplidoIninterrumpidamente (cal : Calendario) (d : Duracion) (inicio cese : Dia) : Prop :=
  cese = inicio + d.aDias cal

instance (cal : Calendario) (d : Duracion) (inicio cese : Dia) :
    Decidable (CumplidoIninterrumpidamente cal d inicio cese) :=
  inferInstanceAs (Decidable (_ = _))

example : CumplidoIninterrumpidamente Calendario.naturales { dias := 7 } 0 7 := by decide
example : ¬ CumplidoIninterrumpidamente Calendario.naturales { dias := 7 } 0 8 := by decide

/-- [LOC 12.5] Una interrupción de un día alarga el cierre: el cese se desplaza y ya no se ha cumplido
ininterrumpidamente en la fecha prevista. -/
theorem la_interrupcion_alarga_el_cierre (d : Duracion) (inicio interrupcion : Nat)
    (h : 0 < interrupcion) :
    ¬ CumplidoIninterrumpidamente Calendario.naturales d inicio
        (inicio + d.aDias Calendario.naturales + interrupcion) := by
  intro hcumplido
  unfold CumplidoIninterrumpidamente at hcumplido
  have hlt : inicio + d.aDias Calendario.naturales <
      inicio + d.aDias Calendario.naturales + interrupcion := Nat.lt_add_of_pos_right h
  rw [hcumplido] at hlt
  exact Nat.lt_irrefl _ hlt

/-! ## Artículo 12 bis: graduación de las sanciones -/

/-- [LOC 12bis.1] Criterios de graduación. -/
inductive CriterioDeGraduacion where
  | reiteracion
  | resistencia
  | mediosFraudulentos
  | facilidadEspecial
  | simplificacionAduanera
  | naturalezaDeLosBienes
  deriving BEq, DecidableEq, Repr

/-- [LOC 12bis.1], [LOC 12bis.2] Los seis criterios, que se aplican simultáneamente. -/
def criteriosDeGraduacion : List CriterioDeGraduacion :=
  [.reiteracion, .resistencia, .mediosFraudulentos, .facilidadEspecial, .simplificacionAduanera,
   .naturalezaDeLosBienes]

/-- [LOC 12bis.2] Los criterios son aplicables simultáneamente. -/
def SeAplicanSimultaneamente (cs : List CriterioDeGraduacion) : Prop :=
  cs = criteriosDeGraduacion

instance (cs : List CriterioDeGraduacion) : Decidable (SeAplicanSimultaneamente cs) :=
  inferInstanceAs (Decidable (_ = _))

example : SeAplicanSimultaneamente [.reiteracion, .resistencia, .mediosFraudulentos,
    .facilidadEspecial, .simplificacionAduanera, .naturalezaDeLosBienes] := by decide
example : ¬ SeAplicanSimultaneamente [.reiteracion] := by decide

/-- [LOC 12bis.2] La letra f) opera como atenuante cuando los bienes son de lícito comercio y no están
en ninguna de las categorías que el precepto excluye. -/
def ProcedeLaAtenuante (m : Mercancia) : Prop := m.clase = .licitoComercio

instance (m : Mercancia) : Decidable (ProcedeLaAtenuante m) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeLaAtenuante (mercancia .licitoComercio 0) := by decide
example : ¬ ProcedeLaAtenuante (mercancia .laboresTabaco 0) := by decide
example : ¬ ProcedeLaAtenuante (mercancia .generoProhibido 0) := by decide
example : ¬ ProcedeLaAtenuante (mercancia .materialDefensa 0) := by decide
example : ¬ ProcedeLaAtenuante (mercancia .politicaComercial 0) := by decide
example : ¬ ProcedeLaAtenuante (mercancia .patrimonioHistorico 0) := by decide

/-! ## Artículos 13, 14, 14 bis y 16: competencia, medidas complementarias y no concurrencia -/

/-- [LOC 13.1] Órganos a los que la ley atribuye competencias en materia de contrabando. -/
inductive Organo where
  | administracionAduaneraDeLaAgencia
  | servicioDeVigilanciaAduanera
  | mesaDeCoordinacionDeAdjudicaciones
  deriving BEq, DecidableEq, Repr

/-- [LOC 13.1] Conocen de las infracciones los órganos de la Administración aduanera de la Agencia
Estatal de Administración Tributaria. -/
def organoCompetenteParaSancionar : Organo := .administracionAduaneraDeLaAgencia

/-- [LOC 13.2] Vías de impugnación, en su orden. -/
inductive ViaDeRecurso where
  | economicoAdministrativa
  | contenciosoAdministrativa
  deriving BEq, DecidableEq, Repr

/-- [LOC 13.2] Contra la resolución del expediente se recurre en vía económico-administrativa y,
después, ante la jurisdicción contencioso-administrativa. -/
def viasDeImpugnacion : List ViaDeRecurso := [.economicoAdministrativa, .contenciosoAdministrativa]

example : viasDeImpugnacion = [.economicoAdministrativa, .contenciosoAdministrativa] := by decide

/-- [LOC 14.1] Preceptos del Título I que se aplican a las infracciones administrativas. -/
inductive Precepto where
  | articulo5
  | articulo6apartado1
  | articulo6apartado2
  | articulo6apartado3
  | articulo7
  | articulo8
  | articulo9
  | articulo10
  deriving BEq, DecidableEq, Repr

/-- [LOC 14.1] La lista de preceptos que se aplican a las infracciones, sin el apartado 3 del artículo
6. -/
def preceptosQueSeAplicanALasInfracciones : List Precepto :=
  [.articulo5, .articulo6apartado1, .articulo6apartado2, .articulo7, .articulo8, .articulo9,
   .articulo10]

/-- [LOC 14.1] ¿Se aplica este precepto a las infracciones administrativas? -/
def SeAplicaALasInfracciones (p : Precepto) : Prop :=
  preceptosQueSeAplicanALasInfracciones.contains p = true

instance (p : Precepto) : Decidable (SeAplicaALasInfracciones p) :=
  inferInstanceAs (Decidable (_ = true))

example : SeAplicaALasInfracciones .articulo5 := by decide
example : SeAplicaALasInfracciones .articulo6apartado1 := by decide
example : SeAplicaALasInfracciones .articulo6apartado2 := by decide
example : ¬ SeAplicaALasInfracciones .articulo6apartado3 := by decide

/-- [LOC 14.2] Antes de iniciar el procedimiento se aprehenden cautelarmente los bienes que puedan
resultar decomisados. -/
def AprehensionCautelar (hayConductaQuePuedeSerInfraccion : Bool) : Prop :=
  hayConductaQuePuedeSerInfraccion = true

instance (b : Bool) : Decidable (AprehensionCautelar b) := inferInstanceAs (Decidable (_ = _))

example : AprehensionCautelar true := by decide
example : ¬ AprehensionCautelar false := by decide

/-- [LOC 14 bis.1] Estado del procedimiento sancionador cuando la conducta puede ser delito. -/
inductive EstadoDelProcedimiento where
  /-- Se pasó el tanto de culpa o se remitió el expediente al Ministerio Fiscal: queda suspendido. -/
  | suspendidoALaEsperaDeSentencia
  /-- Sentencia condenatoria: impide la sanción administrativa. -/
  | cerradoPorSentenciaCondenatoria
  /-- Sentencia sin delito: la Administración continúa con los hechos probados. -/
  | reanudado
  /-- No hay indicio de delito: sigue el procedimiento ordinario. -/
  | ordinario
  deriving BEq, DecidableEq, Repr

/-- [LOC 14 bis.1] Estado que corresponde según lo que decida la jurisdicción. -/
def estadoDelProcedimiento (hayIndicioDeDelito sentenciaCondenatoria sentenciaSinDelito : Bool) :
    EstadoDelProcedimiento :=
  if hayIndicioDeDelito && sentenciaCondenatoria then .cerradoPorSentenciaCondenatoria
  else if hayIndicioDeDelito && sentenciaSinDelito then .reanudado
  else if hayIndicioDeDelito then .suspendidoALaEsperaDeSentencia
  else .ordinario

example : estadoDelProcedimiento true true false = .cerradoPorSentenciaCondenatoria := by decide
example : estadoDelProcedimiento true false true = .reanudado := by decide
example : estadoDelProcedimiento true false false = .suspendidoALaEsperaDeSentencia := by decide
example : estadoDelProcedimiento false false false = .ordinario := by decide

/-- [LOC 14 bis.1] La sentencia condenatoria impide la sanción administrativa, y la sentencia sin
delito no la impide. -/
def impideLaSancionAdministrativa : EstadoDelProcedimiento → Bool
  | .cerradoPorSentenciaCondenatoria => true
  | _ => false

/-- [LOC 14 bis.1] Propiedad «el estado del procedimiento impide sancionar». -/
def ImpideLaSancionAdministrativa (e : EstadoDelProcedimiento) : Prop :=
  impideLaSancionAdministrativa e = true

instance (e : EstadoDelProcedimiento) : Decidable (ImpideLaSancionAdministrativa e) :=
  inferInstanceAs (Decidable (_ = true))

theorem la_condena_cierra_el_expediente :
    ImpideLaSancionAdministrativa (estadoDelProcedimiento true true false) := by decide

theorem sin_condena_sigue_el_expediente :
    ¬ ImpideLaSancionAdministrativa (estadoDelProcedimiento true false true) := by decide

/-- [LOC 14 bis.2] Conceptos que se exigen al responsable de una infracción administrativa. -/
inductive ConceptoExigible where
  | sancion
  | deudaTributaria
  | deudaAduanera
  | interesDeDemora
  deriving BEq, DecidableEq, Repr

/-- [LOC 14 bis.2] La sanción es compatible con la deuda tributaria y aduanera y con el interés de
demora: los cuatro conceptos se exigen conjuntamente y ninguno absorbe a los demás. -/
def conceptosExigibles : List ConceptoExigible :=
  [.sancion, .deudaTributaria, .deudaAduanera, .interesDeDemora]

/-- [LOC 14 bis.2] ¿Se exige ese concepto? Todos los de la lista, también la sanción junto a la deuda. -/
def CompatibleConLaDeuda (co : ConceptoExigible) : Prop :=
  conceptosExigibles.contains co = true

instance (co : ConceptoExigible) : Decidable (CompatibleConLaDeuda co) :=
  inferInstanceAs (Decidable (_ = true))

example : CompatibleConLaDeuda .sancion := by decide
example : CompatibleConLaDeuda .deudaAduanera := by decide
example : CompatibleConLaDeuda .interesDeDemora := by decide

/-- [LOC 14 bis.2] La sanción no sustituye a la deuda: los dos conceptos figuran en la lista de
exigibles, cosa que no ocurre con la condena penal del artículo 14 bis.1, que impide sancionar. -/
theorem la_sancion_no_sustituye_a_la_deuda :
    CompatibleConLaDeuda .sancion ∧ CompatibleConLaDeuda .deudaTributaria := by
  constructor <;> decide

/-- [LOC 16.1] Objetos que los servicios de aduanas pueden reconocer y registrar. -/
inductive ObjetoDeRegistro where
  | vehiculo
  | medioDeTransporte
  | caravana
  | paqueteOBulto
  deriving BEq, DecidableEq, Repr

/-- [LOC 16.1] La enumeración de objetos sujetos a reconocimiento y registro. -/
def objetosRegistrables : List ObjetoDeRegistro :=
  [.vehiculo, .medioDeTransporte, .caravana, .paqueteOBulto]

/-- [LOC 16.1] ¿Es registrable? Todos los de la enumeración lo son. -/
def Registrable (o : ObjetoDeRegistro) : Prop := objetosRegistrables.contains o = true

instance (o : ObjetoDeRegistro) : Decidable (Registrable o) := inferInstanceAs (Decidable (_ = true))

example : Registrable .caravana := by decide
example : Registrable .vehiculo := by decide
example : Registrable .paqueteOBulto := by decide

/-- [LOC 16.2] Los funcionarios de la aduana tienen acceso libre, directo e inmediato a las
instalaciones del recinto, previa identificación. -/
def AccesoLibreAlRecinto (previaIdentificacion : Bool) : Prop := previaIdentificacion = true

instance (b : Bool) : Decidable (AccesoLibreAlRecinto b) := inferInstanceAs (Decidable (_ = _))

example : AccesoLibreAlRecinto true := by decide
example : ¬ AccesoLibreAlRecinto false := by decide

/-! ## Artículo 15: prescripción -/

/-- Meses que duran los plazos escritos en años, doce por año, o en meses. -/
def mesesDelPlazo (p : Plazo) : Nat :=
  match p.unidad with
  | .anios => 12 * p.cantidad
  | .meses => p.cantidad
  | .dias => 0

/-- [LOC 15.1] Las infracciones prescriben a los cuatro años. -/
def plazoPrescripcionDeLaInfraccion : Plazo := Plazo.anios 4

/-- [LOC 15.2] Las sanciones prescriben a los cuatro años. -/
def plazoPrescripcionDeLaSancion : Plazo := Plazo.anios 4

/-- [LOC 15.1] Meses del plazo de prescripción de la infracción. -/
def mesesPrescripcionDeLaInfraccion : Nat := mesesDelPlazo plazoPrescripcionDeLaInfraccion

/-- [LOC 15.2] Meses del plazo de prescripción de la sanción. -/
def mesesPrescripcionDeLaSancion : Nat := mesesDelPlazo plazoPrescripcionDeLaSancion

/-- [LOC 15] Los dos plazos son iguales: cuatro años. -/
theorem los_dos_plazos_son_de_cuatro_anios :
    mesesPrescripcionDeLaInfraccion = mesesPrescripcionDeLaSancion := rfl

/-- [LOC 15.1] Día en que se abre el cómputo de la infracción: el de la comisión si cuenta, o el
siguiente. -/
def inicioDelComputo (comision : Dia) (c : Criterios := {}) : Dia :=
  if c.elDiaDeLaComisionAbreElComputo then comision else comision + 1

/-- [LOC 15.1] La infracción ha prescrito cuando ha pasado el último día del plazo de cuatro años
contado desde el día de su comisión. -/
def PrescritaLaInfraccion (cal : Calendario) (comision hoy : Dia) (c : Criterios := {}) : Prop :=
  cal.masMeses (inicioDelComputo comision c) (mesesPrescripcionDeLaInfraccion) < hoy

instance (cal : Calendario) (comision hoy : Dia) (c : Criterios) :
    Decidable (PrescritaLaInfraccion cal comision hoy c) :=
  inferInstanceAs
    (Decidable (cal.masMeses (inicioDelComputo comision c) (mesesPrescripcionDeLaInfraccion) < hoy))

/-- [LOC 15.2] La sanción ha prescrito cuando ha pasado el último día del plazo de cuatro años contado
desde el día siguiente a la firmeza de la resolución. -/
def PrescritaLaSancion (cal : Calendario) (firmeza hoy : Dia) : Prop :=
  cal.masMeses (firmeza + 1) (mesesPrescripcionDeLaSancion) < hoy

instance (cal : Calendario) (firmeza hoy : Dia) : Decidable (PrescritaLaSancion cal firmeza hoy) :=
  inferInstanceAs (Decidable (cal.masMeses (firmeza + 1) (mesesPrescripcionDeLaSancion) < hoy))

example : ¬ PrescritaLaInfraccion Calendario.naturales 0 1440 := by decide
example : PrescritaLaInfraccion Calendario.naturales 0 1441 := by decide
example : PrescritaLaInfraccion Calendario.naturales 0 1442 computoDesdeElDiaSiguiente := by decide
example : ¬ PrescritaLaInfraccion Calendario.naturales 0 1441 computoDesdeElDiaSiguiente := by
  decide
example : ¬ PrescritaLaSancion Calendario.naturales 0 1441 := by decide
example : PrescritaLaSancion Calendario.naturales 0 1442 := by decide
example : PrescritaLaSancion Calendario.naturales 365 1807 := by decide

/-- [LOC 15.1] La infracción no ha prescrito el mismo día de su comisión, cualquiera que sea el día
del calendario y la lectura que se adopte sobre el cómputo. -/
theorem no_prescribe_el_dia_de_la_comision (d : Nat) (c : Criterios) :
    ¬ PrescritaLaInfraccion Calendario.naturales d d c := by
  unfold PrescritaLaInfraccion inicioDelComputo
  simp only [Calendario.naturales, mesesPrescripcionDeLaInfraccion, mesesDelPlazo,
    plazoPrescripcionDeLaInfraccion, Plazo.anios]
  by_cases h : c.elDiaDeLaComisionAbreElComputo = true
  · simp only [h, ite_true]
    exact Nat.not_lt_of_le (Nat.le_add_right d (12 * 4 * 30))
  · simp only [h, ite_false, Bool.false_eq_true]
    exact Nat.not_lt_of_le (Nat.le_add_right d (1 + 12 * 4 * 30))

/-- [LOC 15] La sanción vence un día después que la infracción si la resolución adquiere firmeza el
mismo día de la comisión, porque su cómputo empieza al día siguiente. -/
theorem la_sancion_vence_un_dia_despues (f : Nat) :
    Calendario.naturales.masMeses (f + 1) (mesesPrescripcionDeLaSancion) =
      Calendario.naturales.masMeses f (mesesPrescripcionDeLaInfraccion) + 1 := by
  unfold mesesPrescripcionDeLaSancion mesesPrescripcionDeLaInfraccion mesesDelPlazo
    plazoPrescripcionDeLaSancion plazoPrescripcionDeLaInfraccion Plazo.anios
  simp [Calendario.naturales]

/-- [LOC 14 bis.1] Vencimiento del plazo de prescripción de la infracción cuando el procedimiento se
suspende por el traslado a la jurisdicción: el cómputo se reanuda en el punto en que estaba. -/
def vencimientoTrasSuspension (cal : Calendario) (comision suspension reanudacion : Dia) : Dia :=
  reanudacion + (cal.masMeses comision (mesesPrescripcionDeLaInfraccion) - suspension)

/-- [LOC 14 bis.1] La suspensión desplaza el vencimiento exactamente los días que duró: sin ella el
plazo habría vencido antes. -/
theorem la_suspension_desplaza_el_vencimiento (comision suspension reanudacion : Nat)
    (h2 : suspension ≤ comision + 30 * 48) (h3 : suspension ≤ reanudacion) :
    vencimientoTrasSuspension Calendario.naturales comision suspension reanudacion =
      comision + 30 * 48 + (reanudacion - suspension) := by
  unfold vencimientoTrasSuspension
  simp only [Calendario.naturales, mesesPrescripcionDeLaInfraccion, mesesDelPlazo,
    plazoPrescripcionDeLaInfraccion, Plazo.anios]
  rw [← Nat.add_sub_assoc h2, ← Nat.add_sub_assoc h3, Nat.add_comm reanudacion (comision + 30 * 48)]

/-- [LOC 14 bis.1] Con la suspensión, el plazo vence más tarde que los cuatro años contados desde la
comisión, y lo hace exactamente en la fecha del apartado anterior. -/
theorem sin_suspension_el_plazo_vence_a_los_cuatro_anios (comision : Nat) :
    Calendario.naturales.masMeses comision 48 = comision + 30 * 48 := by
  simp [Calendario.naturales]

/-! ## Disposiciones -/

/-- [LOC DA3.3] Plazo de conservación de los datos de los pasajeros: noventa días. -/
def plazoDeConservacionDeDatosDePasajeros : Plazo := Plazo.dias 90

/-- [LOC DA3.3] Los datos se eliminan dentro de los noventa días, salvo que se haya iniciado un
procedimiento judicial o administrativo sobre determinados viajeros. -/
def SeEliminanLosDatos (dias : Nat) (procedimientoIniciado : Bool) : Prop :=
  procedimientoIniciado = false → dias ≤ 90

instance (dias : Nat) (procedimientoIniciado : Bool) :
    Decidable (SeEliminanLosDatos dias procedimientoIniciado) :=
  inferInstanceAs (Decidable (_ = false → _ ≤ 90))

example : SeEliminanLosDatos 90 false := by decide
example : ¬ SeEliminanLosDatos 91 false := by decide
example : SeEliminanLosDatos 300 true := by decide

/-- [LOC DA4.2] y [LOC DA4.2.b] Cuando la Administración no puede liquidar, el plazo es de tres años
desde la notificación de la resolución judicial firme. -/
def plazoDeLiquidacionTrasResolucionFirme : Plazo := Plazo.anios 3

/-- [LOC DA4.2.b] Meses de ese plazo. -/
def mesesDeLiquidacionTrasResolucionFirme : Nat :=
  mesesDelPlazo plazoDeLiquidacionTrasResolucionFirme

/-- [LOC DA4.2.b] La liquidación cabe dentro de los tres años siguientes a la notificación. -/
def LiquidacionEnPlazo (cal : Calendario) (notificacion liquidacion : Dia) : Prop :=
  liquidacion ≤ cal.masMeses notificacion (mesesDeLiquidacionTrasResolucionFirme)

instance (cal : Calendario) (notificacion liquidacion : Dia) :
    Decidable (LiquidacionEnPlazo cal notificacion liquidacion) :=
  inferInstanceAs
    (Decidable (_ ≤ cal.masMeses notificacion (mesesDeLiquidacionTrasResolucionFirme)))

example : LiquidacionEnPlazo Calendario.naturales 0 1080 := by decide
example : ¬ LiquidacionEnPlazo Calendario.naturales 0 1081 := by decide

/-- [LOC DT.1] Ley aplicable: la posterior solo rige el hecho anterior si le favorece. -/
inductive LeyAplicable where
  | laVigenteAlTiempoDelHecho
  | laPosterior
  deriving BEq, DecidableEq, Repr

/-- [LOC DT.1] Retroactividad solo en cuanto favorezca al responsable. -/
def leyAplicable (laPosteriorFavorece : Bool) : LeyAplicable :=
  if laPosteriorFavorece then .laPosterior else .laVigenteAlTiempoDelHecho

example : leyAplicable true = .laPosterior := by decide
example : leyAplicable false = .laVigenteAlTiempoDelHecho := by decide

/-- [LOC DT.2] Las disposiciones sancionadoras tienen la misma eficacia retroactiva, conforme al
artículo 128.2 de la Ley 30/1992: rige la misma regla de favorabilidad que en el apartado 1. -/
def RetroactividadDeLasSanciones (laPosteriorFavorece : Bool) : LeyAplicable :=
  leyAplicable laPosteriorFavorece

example : RetroactividadDeLasSanciones false = .laVigenteAlTiempoDelHecho := by decide

/-- [LOC DF2] Preceptos a los que la disposición final segunda atribuye carácter de ley ordinaria, y
otros dos que la ley no incluye. -/
inductive PreceptoPorSuCaracter where
  | articulo4TituloI
  | tituloII
  | disposicionAdicionalPrimeraApartado2
  | disposicionAdicionalPrimeraApartado3
  | disposicionAdicionalCuarta
  | disposicionTransitoriaUnicaApartado2
  | disposicionFinalPrimeraApartado2
  | articulo3
  | disposicionAdicionalSegunda
  deriving BEq, DecidableEq, Repr

/-- [LOC DF2] Los siete preceptos que la ley declara de carácter ordinario. -/
def preceptosDeLeyOrdinaria : List PreceptoPorSuCaracter :=
  [.articulo4TituloI, .tituloII, .disposicionAdicionalPrimeraApartado2,
   .disposicionAdicionalPrimeraApartado3, .disposicionAdicionalCuarta,
   .disposicionTransitoriaUnicaApartado2, .disposicionFinalPrimeraApartado2]

/-- [LOC DF2] ¿Tiene este precepto carácter de ley ordinaria? -/
def EsLeyOrdinaria (p : PreceptoPorSuCaracter) : Prop := preceptosDeLeyOrdinaria.contains p = true

instance (p : PreceptoPorSuCaracter) : Decidable (EsLeyOrdinaria p) :=
  inferInstanceAs (Decidable (_ = true))

example : EsLeyOrdinaria .tituloII := by decide
example : EsLeyOrdinaria .disposicionAdicionalCuarta := by decide
example : EsLeyOrdinaria .disposicionTransitoriaUnicaApartado2 := by decide
example : ¬ EsLeyOrdinaria .articulo3 := by decide
example : ¬ EsLeyOrdinaria .disposicionAdicionalSegunda := by decide

/-- [LOC DF3] Entrada en vigor el día siguiente al de la publicación. -/
def entradaEnVigor (publicacion : Dia) : Dia := publicacion + 1

example : entradaEnVigor 0 = 1 := by decide
example : ¬ entradaEnVigor 0 = 0 := by decide

end LeyEspanola.OtrosTributos.Contrabando
