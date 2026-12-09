import LeyEspanola.IVA.Tipos

/-!
# Título IX, Capítulos XI y XII, de la Ley 37/1992: regímenes de ventanilla única (OSS e IOSS) y
régimen especial de declaración anual para pequeños empresarios y profesionales (arts. 163
septiesdecies a 163 duotricies)

Formaliza los Capítulos XI («Regímenes especiales aplicables a las ventas a distancia y a
determinadas entregas interiores de bienes y prestaciones de servicios», arts. 163 septiesdecies a
163 octovicies) y XII («Régimen especial de declaración anual para pequeños empresarios y
profesionales», arts. 163 novovicies a 163 duotricies) del Título IX de la Ley 37/1992, de 28 de
diciembre, del Impuesto sobre el Valor Añadido, sobre el texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (última actualización de 25/11/2026). El Capítulo XI se modificó,
con efectos de 1 de julio de 2021, por el art. 10.18 a 10.22 del Real Decreto-ley 7/2021, de 27 de
abril, y el Capítulo XII se añadió, con efectos desde el 1 de enero de 2027, por el art. 3.2 del Real
Decreto-ley 43/2026, de 24 de noviembre (BOE-A-2026-24701).

Se formaliza:
* las definiciones y las causas de exclusión de los tres regímenes de ventanilla única: las cinco
  causas del empresario, con la letra e) limitada al régimen de importación con intermediario
  ([LIVA 163 septiesdecies.Dos]), la competencia exclusiva del Estado miembro de identificación para
  decidir la exclusión ([LIVA 163 septiesdecies.Dos]), las tres causas del intermediario, con los
  dos trimestres naturales de inactividad ([LIVA 163 septiesdecies.Tres]) y la baja voluntaria
  ([LIVA 163 septiesdecies.Cuatro]);
* la periodicidad y el plazo de cada régimen —declaración trimestral en los regímenes exterior y de
  la Unión ([LIVA 163 noniesdecies.Uno.c)], [LIVA 163 duovicies.Uno.c)]) y mensual en el de
  importación ([LIVA 163 septvicies.Uno.c)]), siempre «durante el mes siguiente al del período»— con
  la obligación de declarar aunque no haya operaciones ([LIVA 163 noniesdecies.Uno.c)],
  [LIVA 163 duovicies.Uno.c)], [LIVA 163 septvicies.Uno.c)]);
* las seis obligaciones formales de cada sección (NIF, declaración de inicio, modificación y cese,
  declaración-liquidación, ingreso, registro y factura: [LIVA 163 noniesdecies.Uno],
  [LIVA 163 duovicies.Uno], [LIVA 163 septvicies.Uno]), con la conservación del registro durante
  diez años desde el final del año de la operación ([LIVA 163 noniesdecies.Uno.e)],
  [LIVA 163 duovicies.Uno.e)], [LIVA 163 septvicies.Uno.e)]), el plazo de tres años para rectificar
  las cifras ya declaradas ([LIVA 163 noniesdecies.Uno.c)], [LIVA 163 duovicies.Uno.c)],
  [LIVA 163 septvicies.Uno.c)]) y la conversión al tipo de cambio del último día del período;
* el contenido propio de cada declaración-liquidación: los números de identificación de los Estados
  desde los que se expidieron los bienes y el detalle de los establecimientos permanentes, que solo
  exige el régimen de la Unión ([LIVA 163 duovicies.Uno.c)]);
* el ámbito de cada sección: servicios a particulares de empresarios no establecidos en la Comunidad
  ([LIVA 163 octiesdecies.Uno], [LIVA 163 octiesdecies.Dos]), servicios a particulares, ventas a
  distancia intracomunitarias y entregas interiores del art. 8 bis.b) de empresarios establecidos en
  la Comunidad pero no en el Estado miembro de consumo ([LIVA 163 unvicies.Uno],
  [LIVA 163 unvicies.Dos]) y ventas a distancia de bienes importados en envíos de valor intrínseco
  no superior a **150 euros**, salvo los productos objeto de impuestos especiales
  ([LIVA 163 quinvicies.Uno], [LIVA 163 quinvicies.Dos]);
* cuándo el Reino de España es Estado miembro de identificación en cada sección
  ([LIVA 163 unvicies.Tres], [LIVA 163 quinvicies.Tres]), la validez mínima de tres años naturales de
  la opción por un Estado miembro, que la revocación no acorta
  ([LIVA 163 unvicies.Dos.b)], [LIVA 163 quinvicies.Dos.c)]) y cuál es el Estado miembro de consumo de
  cada clase de operación ([LIVA 163 unvicies.Dos.c)]);
* la presentación exclusiva en España de las declaraciones-liquidaciones y del ingreso de todas las
  operaciones del régimen cuando el Reino de España es el Estado miembro de identificación, tanto en el
  régimen de la Unión ([LIVA 163 duovicies.Dos]) como en el de importación ([LIVA 163 septvicies.Dos]);
* el devengo del régimen de importación con la aceptación del pago ([LIVA 163 sexvicies]), la
  exención de la importación del art. 66.4.º con el número de identificación aportado a la Aduana, la
  indisponibilidad de la deducción en la declaración del régimen y las vías de devolución de los
  arts. 117 bis, 119 y 119 bis, así como la deducción por las declaraciones ordinarias de las tres
  secciones ([LIVA 163 vicies.Tres], [LIVA 163 tervicies.Tres], [LIVA 163 octovicies.Tres]);
* la no aplicación del régimen de la Unión a los servicios realizados en el territorio de aplicación
  del impuesto por empresarios establecidos en él ([LIVA 163 quatervicies]);
* el régimen especial de declaración anual: la forma subjetiva —personas físicas y entidades en
  régimen de atribución de rentas con socios personas físicas— y el umbral de **85.000 euros** de
  volumen de operaciones del año anterior, con la elevación al año y el año de inicio
  ([LIVA 163 novovicies.Uno] a [LIVA 163 novovicies.Tres]); la opción prorrogable, la renuncia con
  validez mínima de tres años y sus efectos para el año natural siguiente
  ([LIVA 163 tricies.Uno]); las seis incompatibilidades ([LIVA 163 tricies.Dos.1.º] a
  [LIVA 163 tricies.Dos.6.º]); la exclusión por volumen con efectos del año siguiente
  ([LIVA 163 tricies.Tres]); las operaciones incluidas y las excluidas, con la excepción de los
  regímenes de bienes usados, oro de inversión y agencias de viajes ([LIVA 163 untricies.Uno],
  [LIVA 163 untricies.Dos]); y el contenido: período de liquidación anual, tres pagos a cuenta en
  abril, julio y octubre por un cuarto de la cuota del año anterior y reglas generales del Impuesto
  ([LIVA 163 duotricies.Uno] a [LIVA 163 duotricies.Tres]).

El módulo sigue el orden del texto: disposiciones comunes del Capítulo XI (art. 163 septiesdecies),
Sección 2.ª (arts. 163 octiesdecies a 163 vicies), Sección 3.ª (arts. 163 unvicies a 163 quatervicies),
Sección 4.ª (arts. 163 quinvicies a 163 octovicies) y Capítulo XII (arts. 163 novovicies a 163
duotricies).

Simplificaciones:
* Los importes se reciben en céntimos y los tipos de cambio en puntos básicos, de modo que la
  conversión a euros de la contraprestación fijada en otra moneda se aplica con `aplicarPB` en vez de
  reproducir el tipo publicado por el Banco Central Europeo.
  Caso: 1.000 euros de contraprestación con un tipo de 1,08 se modelan como 108.000 céntimos por
  `aplicarPB 100000 10800`, sin reproducir la cotización del último día del período.
  Fuente: arts. 163 noniesdecies.Uno.c), 163 duovicies.Uno.c) y 163 septvicies.Uno.c) LIVA, que
  remiten al tipo publicado por el Banco Central Europeo para el último día del período.
* Los vencimientos se expresan por año y mes, porque el texto fija solo el mes («durante el mes
  siguiente al del período») y no el día.
  Caso: el cuarto trimestre de 2027 vence en enero de 2028, sin que el modelo fije el día de enero.
  Fuente: arts. 163 noniesdecies.Uno.c), 163 duovicies.Uno.c) y 163 septvicies.Uno.c) LIVA.
* El volumen de operaciones del Capítulo XII se recibe ya calculado «por el total de sus
  actividades», sin reproducir el cómputo del art. 121 LIVA, que este capítulo no cita.
  Caso: un empresario con 90.000 euros de volumen total queda fuera del régimen por el número 6.º del
  art. 163 tricies.Dos, sin que el modelo decida qué operaciones componen esos 90.000 euros.
  Fuente: art. 163 tricies.Dos.6.º y Tres LIVA, que hablan del volumen «por el total de sus
  actividades» sin remitirse al art. 121.

Interpretaciones:
* El art. 163 septiesdecies.Dos.d) y el art. 163 septiesdecies.Tres.c) exigen un «incumplimiento
  reiterado» sin decir cuántos incumplimientos hacen falta: el número es un parámetro
  (`incumplimientoReiterado`), no una constante, y el modelo solo comprueba que, constatada la
  reiteración, hay causa de exclusión.
  Caso: dos requerimientos incumplidos en un trimestre: el modelo no decide por sí mismo si son
  «reiterados»; lo recibe como dato del expediente.
  Fuente: arts. 163 septiesdecies.Dos.d) y 163 septiesdecies.Tres.c) LIVA, que no fijan el número.
* El art. 163 septiesdecies.Tres.a) cuenta la inactividad del intermediario en «dos trimestres
  naturales»; el módulo la cuenta por trimestres completos sin decidir si el trimestre en curso se
  computa.
  Caso: un intermediario que no actúa en el primer y el segundo trimestre de 2027: con dos trimestres
  completos hay causa de exclusión; con uno solo, no.
  Fuente: art. 163 septiesdecies.Tres.a) LIVA (BOE-A-1992-28740).
* El art. 163 septiesdecies.Tres.a) refiere la falta de actuación a la ejercida «como intermediario por
  cuenta de un empresario o profesional acogido al citado régimen especial»: el cómputo es por cada
  operador representado y no por la actividad global del intermediario, de modo que la actuación por
  cuenta de otro representado no interrumpe ni compensa la inactividad respecto del primero.
  Caso: un intermediario que deja de actuar por cuenta del empresario A en el segundo y el tercer
  trimestre de 2027 y sigue actuando por cuenta de B: hay causa de exclusión respecto de A, porque los
  dos trimestres naturales cuentan por operador representado.
  Fuente: art. 163 septiesdecies.Tres.a) LIVA (BOE-A-1992-28740), que no habla de la actividad del
  intermediario en general sino de la actuación por cuenta de un empresario o profesional acogido.

Las demás bifurcaciones que el texto no resuelve se recogen en `Criterios`, cada una con su `Caso:` y su
`Fuente:`: el cómputo del último día del plazo de tres años para rectificar las cifras declaradas
(arts. 163 noniesdecies.Uno.c), 163 duovicies.Uno.c) y 163 septvicies.Uno.c) LIVA), la elevación al año
del volumen del año de inicio (art. 163 novovicies.Dos LIVA) y el alcance del apartado tres de ese mismo
artículo (art. 163 novovicies.Tres LIVA).

No formalizado:
- [LIVA 163 septiesdecies.Uno] no formalizado: define «declaraciones-liquidaciones periódicas de los
  regímenes especiales», «Estado miembro de consumo» y «Estado miembro de identificación» remitiendo
  a la definición de cada régimen especial; el módulo recoge esas definiciones en cada sección y no
  las convierte en dato autónomo.
- [LIVA 163 septiesdecies.Cinco] no formalizado: remite al reglamento las disposiciones de desarrollo
  y aplicación del capítulo, sin fijar ninguna regla comprobable.
- El «período de cuarentena» de dos años tras la exclusión por incumplimiento reiterado que suele
  atribuirse a estos regímenes **no figura** en el Capítulo XI del texto consolidado
  (`BOE-A-1992-28740`, última actualización de 25/11/2026): el art. 163 septiesdecies solo enumera las
  causas de exclusión ([LIVA 163 septiesdecies.Dos], [LIVA 163 septiesdecies.Tres]) y la baja
  voluntaria ([LIVA 163 septiesdecies.Cuatro]), y el resto de las secciones no fija plazo alguno de
  reincorporación. No se formaliza ninguna cifra de cuarentena para no añadir contenido que la Ley no
  tiene; si se quisiera modelar, habría que traerla de la Directiva 2006/112/CE, que la LIVA no
  reproduce en este capítulo.
- [LIVA 163 septiesdecies.Cuatro] no formalizado en su segundo inciso: la baja voluntaria del
  intermediario «o de actuar como tal» no lleva plazo ni forma en la Ley; el módulo registra que la
  baja no exige causa de exclusión y deja el resto al reglamento.
- [LIVA 163 quinvicies.Dos.b)] no formalizado: «reglamentariamente se establecerán las condiciones y
  requisitos para actuar como intermediario»; el módulo formaliza quién puede serlo y qué obligaciones
  asume, y deja las condiciones al reglamento.
- [LIVA 163 tricies.Uno] y [LIVA 163 duotricies.Dos] no formalizados en su parte procedimental: la
  opción, su renuncia y los pagos a cuenta se ejercitan «en los términos y condiciones que se
  establezcan reglamentariamente»; el módulo formaliza el régimen sustantivo —plazos, umbrales e
  importes— y no la forma de ejercitarlos.
-/

namespace LeyEspanola.IVA.VentanillaUnicaYFranquicia

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 163 noniesdecies.Uno.c), 163 duovicies.Uno.c) y 163 septvicies.Uno.c): las cifras se
  pueden modificar «en el plazo máximo de tres años a partir de la fecha en que debía presentarse la
  declaración-liquidación inicial». `true` = el último año entra en el plazo, porque un plazo «a
  partir de» una fecha comprende su último día (lectura adoptada); `false` = el plazo se agota al
  empezar ese año.
  Caso: declaración inicial que debía presentarse en 2027 y rectificación presentada en 2030: con
  `true` está en plazo y con `false` ya no.
  Fuente: arts. 163 noniesdecies.Uno.c), 163 duovicies.Uno.c) y 163 septvicies.Uno.c) LIVA
  (BOE-A-1992-28740), que fijan los tres años pero no el cómputo del último día. -/
  elPlazoDeTresAniosParaRectificarIncluyeElAnioLimite : Bool := true
  /-- Art. 163 novovicies.Dos: el volumen del año de inicio «deberá elevarse al año», sin decir cómo.
  `true` = se eleva por meses de actividad, porque la ley cuenta los períodos por meses y años
  naturales (lectura adoptada); `false` = se eleva por días de actividad sobre 365.
  Caso: 42.300 euros en los seis últimos meses de 2026: por meses se elevan a 84.600 euros y el
  sujeto entra en el régimen; por días se elevan a 85.301 euros y queda fuera del umbral de 85.000.
  Fuente: art. 163 novovicies.Dos LIVA, que ordena elevar el importe al año sin fijar el
  procedimiento, y art. 163 duotricies.Uno LIVA, que cuenta el período de liquidación por años
  naturales. -/
  laElevacionAlAnioUsaMesesYNoDias : Bool := true
  /-- Art. 163 novovicies.Tres: «Cuando el empresario o profesional no hubiera iniciado la realización
  de actividades empresariales o profesionales en el año natural anterior, podrá aplicar este régimen
  especial en el año natural en curso». `true` = el apartado solo alcanza a quien empieza la
  actividad en el año en curso, porque si alcanzase a cualquiera que no la empezó el año anterior el
  umbral del apartado Uno quedaría sin efecto (lectura adoptada); `false` = lectura literal.
  Caso: empresario con 200.000 euros de volumen en 2026 que empezó la actividad en 2015: con `true` no
  puede aplicar el régimen en 2027 y con `false` sí.
  Fuente: arts. 163 novovicies.Uno y 163 novovicies.Tres LIVA (BOE-A-1992-28740). -/
  elApartadoTresSoloAlcanzaAQuienEmpiezaEnElAnioEnCurso : Bool := true

/-! ## Vencimientos de las declaraciones-liquidaciones periódicas -/

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] [LIVA 163 septvicies.Uno.c)] Mes en que
vence la declaración-liquidación de un período: el siguiente al del período. -/
structure Vencimiento where
  /-- Año natural del vencimiento. -/
  anio : Nat
  /-- Mes natural del vencimiento, de 1 a 12. -/
  mes : Nat
  deriving Repr, DecidableEq

/-- Mes siguiente al indicado, con el cambio de año. -/
def mesSiguiente (anio mes : Nat) : Vencimiento :=
  if mes = 12 then ⟨anio + 1, 1⟩ else ⟨anio, mes + 1⟩

/-- [LIVA 163 noniesdecies.Uno.c)] Un período que acaba en diciembre vence en enero del año siguiente
porque la declaración se presenta «durante el mes siguiente al del período». -/
theorem mesSiguiente_diciembre (anio : Nat) : mesSiguiente anio 12 = ⟨anio + 1, 1⟩ :=
  ite_eq_left rfl

/-- [LIVA 163 noniesdecies.Uno.c)] Un período que acaba en un mes distinto de diciembre vence al mes
siguiente del mismo año natural. -/
theorem mesSiguiente_otroMes (anio mes : Nat) (h : mes ≠ 12) :
    mesSiguiente anio mes = ⟨anio, mes + 1⟩ :=
  ite_eq_right h

/-! ### Plazo de los regímenes trimestrales -/

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] Vencimiento de la declaración-liquidación
de un trimestre natural: el mes siguiente al último mes del trimestre. -/
def vencimientoTrimestral (anio trimestre : Nat) : Vencimiento :=
  mesSiguiente anio (3 * trimestre)

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] El primer trimestre vence en abril del
mismo año. -/
theorem elPrimerTrimestreVenceEnAbril (anio : Nat) :
    vencimientoTrimestral anio 1 = ⟨anio, 4⟩ := by
  unfold vencimientoTrimestral
  exact mesSiguiente_otroMes anio 3 (by decide)

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] El cuarto trimestre vence en enero del
año siguiente. -/
theorem elCuartoTrimestreVenceEnEneroDelAnioSiguiente (anio : Nat) :
    vencimientoTrimestral anio 4 = ⟨anio + 1, 1⟩ := by
  unfold vencimientoTrimestral
  exact mesSiguiente_diciembre anio

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] El tercer trimestre vence en octubre del
mismo año. -/
theorem elTercerTrimestreVenceEnOctubre (anio : Nat) :
    vencimientoTrimestral anio 3 = ⟨anio, 10⟩ := by
  unfold vencimientoTrimestral
  exact mesSiguiente_otroMes anio 9 (by decide)

/-! ### Plazo del régimen mensual -/

/-- [LIVA 163 septvicies.Uno.c)] Vencimiento de la declaración-liquidación de un mes natural: el mes
siguiente. -/
def vencimientoMensual (anio mes : Nat) : Vencimiento :=
  mesSiguiente anio mes

/-- [LIVA 163 septvicies.Uno.c)] El período de diciembre vence en enero del año siguiente. -/
theorem diciembreVenceEnEneroDelAnioSiguiente (anio : Nat) :
    vencimientoMensual anio 12 = ⟨anio + 1, 1⟩ :=
  mesSiguiente_diciembre anio

/-- [LIVA 163 septvicies.Uno.c)] El período de enero vence en febrero del mismo año. -/
theorem eneroVenceEnFebrero (anio : Nat) : vencimientoMensual anio 1 = ⟨anio, 2⟩ :=
  mesSiguiente_otroMes anio 1 (by decide)

/-! ### Conservación del registro de operaciones -/

/-- [LIVA 163 noniesdecies.Uno.e)] [LIVA 163 duovicies.Uno.e)] [LIVA 163 septvicies.Uno.e)] Años de
conservación del registro de las operaciones incluidas en el régimen: diez desde el final del año en
que se realizó la operación. -/
def aniosDeConservacionDelRegistro : Nat := 10

/-- [LIVA 163 noniesdecies.Uno.e)] Último año natural en que debe conservarse el registro de una
operación. -/
def ultimoAnioDeConservacion (anioOperacion : Nat) : Nat :=
  anioOperacion + aniosDeConservacionDelRegistro

/-- [LIVA 163 noniesdecies.Uno.e)] ¿Debe conservarse todavía el registro de una operación al llegar
el año `anioConsulta`? -/
def debeConservarseEn (anioOperacion anioConsulta : Nat) : Bool :=
  decide (anioConsulta ≤ ultimoAnioDeConservacion anioOperacion)

/-- [LIVA 163 noniesdecies.Uno.e)] Una operación de 2026 se conserva hasta el final de 2036. -/
theorem elRegistroSeConservaDiezAnios (anio : Nat) : debeConservarseEn anio (anio + 10) = true := by
  unfold debeConservarseEn ultimoAnioDeConservacion aniosDeConservacionDelRegistro
  exact decide_eq_true (Nat.le_refl (anio + 10))

/-- [LIVA 163 noniesdecies.Uno.e)] El año undécimo ya no alcanza la obligación de conservar. -/
theorem elRegistroNoSeConservaEnElAnioUndecimo (anio : Nat) :
    debeConservarseEn anio (anio + 11) = false := by
  unfold debeConservarseEn ultimoAnioDeConservacion aniosDeConservacionDelRegistro
  exact decide_eq_false (by omega)

example : debeConservarseEn 2026 2036 = true := by decide
example : debeConservarseEn 2026 2037 = false := by decide

/-! ### Rectificación de las cifras declaradas -/

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] [LIVA 163 septvicies.Uno.c)] Plazo
máximo para modificar las cifras de una declaración-liquidación ya presentada: tres años desde que
debía presentarse la inicial. -/
def aniosParaRectificarLasCifras : Nat := 3

/-- [LIVA 163 noniesdecies.Uno.c)] ¿Cabe todavía rectificar las cifras de la declaración inicial en el
año `anioRectificacion`? -/
def cabeRectificarEn (c : Criterios) (anioInicial anioRectificacion : Nat) : Bool :=
  if c.elPlazoDeTresAniosParaRectificarIncluyeElAnioLimite then
    decide (anioRectificacion ≤ anioInicial + aniosParaRectificarLasCifras)
  else decide (anioRectificacion < anioInicial + aniosParaRectificarLasCifras)

/-- [LIVA 163 noniesdecies.Uno.c)] La rectificación dentro de los tres años está en plazo. -/
theorem laRectificacionDentroDeLosTresAniosEstaEnPlazo (anio : Nat) :
    cabeRectificarEn {} anio (anio + 3) = true := by
  unfold cabeRectificarEn aniosParaRectificarLasCifras
  rw [ite_eq_left rfl]
  exact decide_eq_true (by omega)

/-- [LIVA 163 noniesdecies.Uno.c)] Pasados los tres años ya no cabe rectificar por esta vía. -/
theorem laRectificacionFueraDeLosTresAniosNoCabe (anio : Nat) :
    cabeRectificarEn {} anio (anio + 4) = false := by
  unfold cabeRectificarEn aniosParaRectificarLasCifras
  rw [ite_eq_left rfl]
  exact decide_eq_false (by omega)

/-- [LIVA 163 noniesdecies.Uno.c)] Con la lectura que deja fuera el último año, la rectificación del
tercer año tampoco cabe. -/
theorem sinElAnioLimiteNoCabeLaRectificacionDelTercerAnio (anio : Nat) :
    cabeRectificarEn { elPlazoDeTresAniosParaRectificarIncluyeElAnioLimite := false } anio (anio + 3) =
      false := by
  unfold cabeRectificarEn aniosParaRectificarLasCifras
  rw [ite_eq_right (by decide)]
  exact decide_eq_false (by omega)

example : cabeRectificarEn {} 2027 2030 = true := by decide
example : cabeRectificarEn {} 2027 2031 = false := by decide

/-! ### Conversión de la contraprestación fijada en otra moneda -/

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] [LIVA 163 septvicies.Uno.c)] Momento
del tipo de cambio aplicable a la contraprestación fijada en moneda distinta del euro. -/
inductive DiaDelTipoDeCambio where
  /-- El último día del período de liquidación, cuando hay publicación del Banco Central Europeo. -/
  | ultimoDiaDelPeriodo
  /-- El día siguiente, cuando no hay publicación correspondiente al último día del período. -/
  | diaSiguiente
  deriving Repr, DecidableEq

/-- [LIVA 163 noniesdecies.Uno.c)] Tipo de cambio aplicable: el del último día del período o, si no
hay publicación de ese día, el del día siguiente. -/
def diaDelTipoDeCambio (hayPublicacionElUltimoDia : Bool) : DiaDelTipoDeCambio :=
  if hayPublicacionElUltimoDia then .ultimoDiaDelPeriodo else .diaSiguiente

/-- [LIVA 163 noniesdecies.Uno.c)] Con publicación del último día se aplica la de ese día. -/
theorem conPublicacionSeAplicaElUltimoDia : diaDelTipoDeCambio true = .ultimoDiaDelPeriodo :=
  ite_eq_left rfl

/-- [LIVA 163 noniesdecies.Uno.c)] Sin publicación del último día se aplica la del día siguiente. -/
theorem sinPublicacionSeAplicaElDiaSiguiente : diaDelTipoDeCambio false = .diaSiguiente :=
  ite_eq_right (by decide)

/-- [LIVA 163 noniesdecies.Uno.c)] Conversión de la contraprestación a euros con el tipo expresado en
puntos básicos (`1,08` = `10800`). -/
def convertirAEuros (importe : Centimos) (tipoDeCambio : PuntosBasicos) : Centimos :=
  aplicarPB importe tipoDeCambio

example : convertirAEuros (euros 1000) 10800 = euros 1080 := by decide
example : convertirAEuros (euros 1000) 10000 = euros 1000 := by decide

/-- [LIVA 163 noniesdecies.Uno.c)] Con un tipo de cambio inferior a la unidad la contraprestación en
euros no supera el importe de partida. -/
theorem laConversionNoAumentaConTipoInferiorOIgualALaUnidad (importe : Centimos)
    (tipo : PuntosBasicos) (h : tipo ≤ 10000) : convertirAEuros importe tipo ≤ importe :=
  aplicarPB_le_self importe tipo h

/-! ## Capítulo XI. Sección 1.ª: disposiciones comunes (art. 163 septiesdecies) -/

/-! ### Los tres regímenes del capítulo -/

/-- [LIVA 163 septiesdecies] Los tres regímenes de ventanilla única del Capítulo XI, en el orden de
sus secciones. -/
inductive RegimenVentanillaUnica where
  /-- Sección 2.ª: régimen exterior de la Unión (art. 163 octiesdecies), para los servicios a
  particulares de empresarios no establecidos en la Comunidad. -/
  | exteriorDeLaUnion
  /-- Sección 3.ª: régimen de la Unión (art. 163 unvicies), para los servicios a particulares, las
  ventas a distancia intracomunitarias y las entregas interiores del art. 8 bis.b). -/
  | deLaUnion
  /-- Sección 4.ª: régimen de importación (art. 163 quinvicies), para las ventas a distancia de bienes
  importados de países o territorios terceros. -/
  | deImportacion
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies] Número de la sección que regula cada régimen. -/
def RegimenVentanillaUnica.seccion : RegimenVentanillaUnica → Nat
  | .exteriorDeLaUnion => 2
  | .deLaUnion => 3
  | .deImportacion => 4

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] [LIVA 163 septvicies.Uno.c)]
Periodicidad de la declaración-liquidación. -/
inductive Periodicidad where
  /-- Cada trimestre natural. -/
  | trimestral
  /-- Cada mes natural. -/
  | mensual
  deriving Repr, DecidableEq

/-- [LIVA 163 noniesdecies.Uno.c)] [LIVA 163 duovicies.Uno.c)] [LIVA 163 septvicies.Uno.c)] Los
regímenes de servicios se declaran por trimestres naturales y el de importación por meses naturales. -/
def RegimenVentanillaUnica.periodicidad : RegimenVentanillaUnica → Periodicidad
  | .exteriorDeLaUnion => .trimestral
  | .deLaUnion => .trimestral
  | .deImportacion => .mensual

/-- [LIVA 163 septvicies.Uno.c)] Número de declaraciones-liquidaciones de cada régimen en un año
natural. -/
def RegimenVentanillaUnica.declaracionesAlAnio : RegimenVentanillaUnica → Nat
  | .exteriorDeLaUnion => 4
  | .deLaUnion => 4
  | .deImportacion => 12

/-- [LIVA 163 septvicies.Uno.c)] El régimen de importación es el único que se declara por meses. -/
theorem soloElRegimenDeImportacionEsMensual (r : RegimenVentanillaUnica) :
    r.periodicidad = .mensual ↔ r = .deImportacion := by
  cases r <;> simp [RegimenVentanillaUnica.periodicidad]

/-- [LIVA 163 noniesdecies.Uno.c)] Los dos regímenes de servicios se declaran cuatro veces al año. -/
theorem losRegimenesDeServiciosDeclaranCuatroVeces (r : RegimenVentanillaUnica)
    (h : r ≠ .deImportacion) : r.declaracionesAlAnio = 4 := by
  cases r
  · rfl
  · rfl
  · exact absurd rfl h

/-- [LIVA 163 septvicies.Uno.c)] El régimen de importación se declara doce veces al año. -/
theorem elRegimenDeImportacionDeclaraDoceVeces :
    RegimenVentanillaUnica.deImportacion.declaracionesAlAnio = 12 := rfl

example : RegimenVentanillaUnica.exteriorDeLaUnion.seccion = 2 := by decide
example : RegimenVentanillaUnica.deImportacion.seccion = 4 := by decide
example : RegimenVentanillaUnica.deImportacion.periodicidad = .mensual := by decide
example : RegimenVentanillaUnica.deLaUnion.periodicidad = .trimestral := by decide

/-! ### Obligaciones formales comunes -/

/-- [LIVA 163 noniesdecies.Uno] [LIVA 163 duovicies.Uno] [LIVA 163 septvicies.Uno] Obligaciones
formales del sujeto acogido cuando el Reino de España es el Estado miembro de identificación, letras
a) a f). -/
inductive ObligacionFormal where
  /-- Letra a): disponer del número de identificación fiscal del art. 164.Uno.2.º. -/
  | disponerDelNif
  /-- Letra b): declarar por vía electrónica el inicio, la modificación o el cese de las operaciones. -/
  | declararInicioModificacionOCese
  /-- Letra c): presentar por vía electrónica la declaración-liquidación periódica. -/
  | presentarLaDeclaracionLiquidacion
  /-- Letra d): ingresar el impuesto de cada declaración-liquidación. -/
  | ingresarElImpuesto
  /-- Letra e): mantener el registro de las operaciones del régimen. -/
  | mantenerElRegistro
  /-- Letra f): expedir y entregar factura. -/
  | expedirYEntregarFactura
  deriving Repr, DecidableEq

/-- [LIVA 163 noniesdecies.Uno] Las seis obligaciones de las letras a) a f) son las mismas en las tres
secciones del capítulo. -/
def obligacionesFormales : RegimenVentanillaUnica → List ObligacionFormal
  | _ =>
      [.disponerDelNif, .declararInicioModificacionOCese, .presentarLaDeclaracionLiquidacion,
       .ingresarElImpuesto, .mantenerElRegistro, .expedirYEntregarFactura]

/-- [LIVA 163 noniesdecies.Uno] Las tres secciones imponen exactamente las mismas obligaciones
formales. -/
theorem lasTresSeccionesImponenLasMismasObligaciones (r s : RegimenVentanillaUnica) :
    obligacionesFormales r = obligacionesFormales s := rfl

/-- [LIVA 163 noniesdecies.Uno] Son seis obligaciones. -/
theorem haySeisObligacionesFormales (r : RegimenVentanillaUnica) :
    (obligacionesFormales r).length = 6 := rfl

/-- [LIVA 163 noniesdecies.Uno] ¿Figura una obligación entre las del régimen? -/
def incluyeLaObligacion (r : RegimenVentanillaUnica) (o : ObligacionFormal) : Bool :=
  decide (o ∈ obligacionesFormales r)

example : incluyeLaObligacion .deImportacion .mantenerElRegistro = true := by decide
example : incluyeLaObligacion .deLaUnion .disponerDelNif = true := by decide

/-- [LIVA 163 noniesdecies.Uno.c)] La declaración se presenta «independientemente de que haya
suministrado o no servicios cubiertos por este régimen»: no hay dispensa por falta de operaciones. -/
def hayQueDeclarar (_huboOperaciones : Bool) : Bool := true

/-- [LIVA 163 noniesdecies.Uno.c)] Sin operaciones también hay que declarar. -/
theorem hayQueDeclararSinOperaciones : hayQueDeclarar false = true := rfl

/-- [LIVA 163 noniesdecies.Uno.c)] Con operaciones también. -/
theorem hayQueDeclararConOperaciones : hayQueDeclarar true = true := rfl

/-- [LIVA 163 octiesdecies.Uno] [LIVA 163 unvicies.Uno] [LIVA 163 quinvicies.Uno] ¿Puede el sujeto
acogerse solo a una parte de las operaciones comprendidas en el ámbito del régimen —por ejemplo, solo a
las ventas de un Estado miembro de consumo—? El texto impone la aplicación a todas las prestaciones, a
todas las entregas y a todas las ventas a distancia del empresario: nunca. -/
def cabeAcogerseSoloAUnaParteDeLasOperaciones : RegimenVentanillaUnica → Bool
  | _ => false

/-- [LIVA 163 octiesdecies.Uno] En los tres regímenes la aplicación es íntegra: no hay acogimiento
parcial. -/
theorem noCabeAcogerseSoloAUnaParteDeLasOperaciones (r : RegimenVentanillaUnica) :
    cabeAcogerseSoloAUnaParteDeLasOperaciones r = false := by
  cases r <;> rfl

/-! ### Contenido propio de la declaración-liquidación -/

/-- [LIVA 163 duovicies.Uno.c)] ¿Exige la declaración-liquidación los números de identificación de los
Estados miembros desde los que se expidieron o transportaron los bienes? Solo el régimen de la Unión,
que es el único que comprende entregas de bienes expedidos desde otros Estados miembros. -/
def exigeLosNumerosDeLosEstadosDeExpedicion : RegimenVentanillaUnica → Bool
  | .deLaUnion => true
  | _ => false

/-- [LIVA 163 duovicies.Uno.c)] ¿Exige la declaración-liquidación el detalle de las prestaciones
realizadas desde establecimientos permanentes en otros Estados miembros? Solo el régimen de la Unión. -/
def exigeElDetalleDeLosEstablecimientosPermanentes : RegimenVentanillaUnica → Bool
  | .deLaUnion => true
  | _ => false

/-- [LIVA 163 duovicies.Uno.c)] El régimen de la Unión es el único que exige los números de los Estados
de expedición. -/
theorem soloElRegimenDeLaUnionExigeLosNumerosDeExpedicion (r : RegimenVentanillaUnica)
    (h : exigeLosNumerosDeLosEstadosDeExpedicion r = true) : r = .deLaUnion := by
  cases r <;> simp_all [exigeLosNumerosDeLosEstadosDeExpedicion]

/-- [LIVA 163 duovicies.Uno.c)] El régimen exterior y el de importación no exigen el detalle de los
establecimientos permanentes. -/
theorem losRegimenesExteriorYDeImportacionNoExigenElDetalleDeEstablecimientos :
    exigeElDetalleDeLosEstablecimientosPermanentes .exteriorDeLaUnion = false ∧
      exigeElDetalleDeLosEstablecimientosPermanentes .deImportacion = false := by
  constructor <;> rfl

example : exigeLosNumerosDeLosEstadosDeExpedicion .deLaUnion = true := by decide
example : exigeLosNumerosDeLosEstadosDeExpedicion .deImportacion = false := by decide

/-! ### Causas de exclusión del empresario o profesional -/

/-- [LIVA 163 septiesdecies.Dos] Causas de exclusión de los empresarios o profesionales acogidos a
los regímenes de ventanilla única, letras a) a e). -/
inductive CausaExclusionEmpresario where
  /-- Letra a): la presentación de la declaración de cese de las operaciones. -/
  | declaracionDeCese
  /-- Letra b): la existencia de hechos que permitan presumir que las operaciones han concluido. -/
  | hechosQuePermitenPresumirLaConclusion
  /-- Letra c): el incumplimiento de los requisitos necesarios para acogerse al régimen. -/
  | incumplimientoDeLosRequisitos
  /-- Letra d): el incumplimiento reiterado de las obligaciones del régimen. -/
  | incumplimientoReiterado
  /-- Letra e): que el intermediario notifique que ha dejado de representar al empresario, solo para
  el régimen de importación con intermediario. -/
  | notificacionDelIntermediarioDeCese
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies.Dos] Circunstancias concurrentes que el expediente constata. Los
incumplimientos «reiterados» se reciben ya calificados, porque el texto no fija cuántos hacen falta. -/
structure CircunstanciasExclusion where
  /-- [LIVA 163 septiesdecies.Dos.a)] Se ha presentado la declaración de cese. -/
  declaracionDeCesePresentada : Bool := false
  /-- [LIVA 163 septiesdecies.Dos.b)] Hay hechos que permiten presumir que las operaciones han
  concluido. -/
  hechosQuePermitenPresumirLaConclusion : Bool := false
  /-- [LIVA 163 septiesdecies.Dos.c)] Se han incumplido los requisitos del régimen. -/
  requisitosIncumplidos : Bool := false
  /-- [LIVA 163 septiesdecies.Dos.d)] Se han incumplido reiteradamente las obligaciones del régimen. -/
  incumplimientoReiterado : Bool := false
  /-- [LIVA 163 septiesdecies.Dos.e)] El intermediario ha notificado que deja de representar al
  empresario. -/
  elIntermediarioNotificaElCese : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies.Dos] Causas de exclusión aplicables a cada régimen: las cuatro primeras en
todos y la letra e) solo en el régimen de importación. -/
def causasAplicables : RegimenVentanillaUnica → List CausaExclusionEmpresario
  | .exteriorDeLaUnion =>
      [.declaracionDeCese, .hechosQuePermitenPresumirLaConclusion, .incumplimientoDeLosRequisitos,
       .incumplimientoReiterado]
  | .deLaUnion =>
      [.declaracionDeCese, .hechosQuePermitenPresumirLaConclusion, .incumplimientoDeLosRequisitos,
       .incumplimientoReiterado]
  | .deImportacion =>
      [.declaracionDeCese, .hechosQuePermitenPresumirLaConclusion, .incumplimientoDeLosRequisitos,
       .incumplimientoReiterado, .notificacionDelIntermediarioDeCese]

/-- [LIVA 163 septiesdecies.Dos] ¿Se da la causa `k` en las circunstancias constatadas? -/
def seDaLaCausa (c : CircunstanciasExclusion) : CausaExclusionEmpresario → Bool
  | .declaracionDeCese => c.declaracionDeCesePresentada
  | .hechosQuePermitenPresumirLaConclusion => c.hechosQuePermitenPresumirLaConclusion
  | .incumplimientoDeLosRequisitos => c.requisitosIncumplidos
  | .incumplimientoReiterado => c.incumplimientoReiterado
  | .notificacionDelIntermediarioDeCese => c.elIntermediarioNotificaElCese

/-- [LIVA 163 septiesdecies.Dos] ¿Queda excluido el empresario acogido al régimen con estas
circunstancias? Basta una causa de las aplicables al régimen. -/
def excluido (r : RegimenVentanillaUnica) (c : CircunstanciasExclusion) : Bool :=
  c.declaracionDeCesePresentada || c.hechosQuePermitenPresumirLaConclusion ||
    c.requisitosIncumplidos || c.incumplimientoReiterado ||
    (decide (r = .deImportacion) && c.elIntermediarioNotificaElCese)

/-- [LIVA 163 septiesdecies.Dos] Sin ninguna de las circunstancias del apartado dos no hay exclusión. -/
theorem ningunaCircunstanciaExcluye (r : RegimenVentanillaUnica) : excluido r {} = false := by
  cases r <;> rfl

/-- [LIVA 163 septiesdecies.Dos.d)] El incumplimiento reiterado de las obligaciones excluye en los tres
regímenes. -/
theorem elIncumplimientoReiteradoExcluye (r : RegimenVentanillaUnica) (c : CircunstanciasExclusion)
    (h : c.incumplimientoReiterado = true) : excluido r c = true := by
  unfold excluido
  rw [h]
  simp

/-- [LIVA 163 septiesdecies.Dos.c)] El incumplimiento de los requisitos excluye en los tres regímenes. -/
theorem elIncumplimientoDeRequisitosExcluye (r : RegimenVentanillaUnica) (c : CircunstanciasExclusion)
    (h : c.requisitosIncumplidos = true) : excluido r c = true := by
  unfold excluido
  rw [h]
  simp

/-- [LIVA 163 septiesdecies.Dos.a)] La presentación de la declaración de cese excluye en los tres
regímenes. -/
theorem laDeclaracionDeCeseExcluye (r : RegimenVentanillaUnica) (c : CircunstanciasExclusion)
    (h : c.declaracionDeCesePresentada = true) : excluido r c = true := by
  unfold excluido
  rw [h]
  simp

/-- [LIVA 163 septiesdecies.Dos.e)] La notificación del intermediario no pesa en el régimen de la
Unión: añadirla no cambia nada. -/
theorem elIntermediarioNoPesaEnElRegimenDeLaUnion (c : CircunstanciasExclusion) :
    excluido .deLaUnion { c with elIntermediarioNotificaElCese := true } = excluido .deLaUnion c :=
  rfl

/-- [LIVA 163 septiesdecies.Dos.e)] En el régimen de importación la notificación del intermediario sí
excluye. -/
theorem elIntermediarioExcluyeEnElRegimenDeImportacion (c : CircunstanciasExclusion)
    (h : c.elIntermediarioNotificaElCese = true) : excluido .deImportacion c = true := by
  unfold excluido
  rw [h]
  simp

/-- [LIVA 163 septiesdecies.Dos.e)] La letra e) solo está entre las causas del régimen de importación. -/
theorem laNotificacionDelIntermediarioSoloEsCausaEnElRegimenDeImportacion
    (r : RegimenVentanillaUnica) (h : r ≠ .deImportacion) :
    CausaExclusionEmpresario.notificacionDelIntermediarioDeCese ∉ causasAplicables r := by
  cases r
  · decide
  · decide
  · exact absurd rfl h

/-- [LIVA 163 septiesdecies.Dos.e)] Los dos regímenes de servicios no admiten la letra e): sus listas de
causas tienen cuatro elementos, frente a los cinco del régimen de importación. -/
theorem losRegimenesDeServiciosTienenCuatroCausasYElDeImportacionCinco :
    (causasAplicables .exteriorDeLaUnion).length = 4 ∧
      (causasAplicables .deLaUnion).length = 4 ∧
        (causasAplicables .deImportacion).length = 5 :=
  ⟨rfl, rfl, rfl⟩

example : excluido .deLaUnion {} = false := by decide
example : excluido .deLaUnion { declaracionDeCesePresentada := true } = true := by decide
example : excluido .deLaUnion { elIntermediarioNotificaElCese := true } = false := by decide
example : excluido .deImportacion { elIntermediarioNotificaElCese := true } = true := by decide
example : excluido .deImportacion { hechosQuePermitenPresumirLaConclusion := true } = true := by decide

/-! ### Competencia para decidir la exclusión -/

/-- [LIVA 163 septiesdecies.Dos] Posición del Estado miembro respecto de la decisión de exclusión. -/
inductive RolDelEstadoMiembro where
  /-- Estado miembro de identificación. -/
  | identificacion
  /-- Estado miembro de consumo. -/
  | consumo
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies.Dos] «La decisión de exclusión será competencia exclusiva del Estado
miembro de identificación». -/
def decideLaExclusion : RolDelEstadoMiembro → Bool
  | .identificacion => true
  | .consumo => false

/-- [LIVA 163 septiesdecies.Dos] El Estado miembro de consumo no puede decidir la exclusión. -/
theorem elEstadoDeConsumoNoDecideLaExclusion : decideLaExclusion .consumo = false := rfl

/-- [LIVA 163 septiesdecies.Dos] Solo el Estado miembro de identificación es competente. -/
theorem soloElEstadoDeIdentificacionDecideLaExclusion (r : RolDelEstadoMiembro)
    (h : decideLaExclusion r = true) : r = .identificacion := by
  cases r <;> simp_all [decideLaExclusion]

/-! ### Causas de exclusión del intermediario -/

/-- [LIVA 163 septiesdecies.Tres] Causas de exclusión del intermediario del régimen de importación,
letras a) a c). -/
inductive CausaExclusionIntermediario where
  /-- Letra a): la falta de actuación durante dos trimestres naturales. -/
  | faltaDeActuacionDuranteDosTrimestresNaturales
  /-- Letra b): el incumplimiento de los requisitos para actuar como intermediario. -/
  | incumplimientoDeLosRequisitosParaActuar
  /-- Letra c): el incumplimiento reiterado de las obligaciones del régimen. -/
  | incumplimientoReiterado
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies.Tres.a)] Trimestres naturales de inactividad que hacen incurrir al
intermediario en causa de exclusión: dos. -/
def trimestresNaturalesDeInactividadQueExcluyen : Nat := 2

/-- [LIVA 163 septiesdecies.Tres] Circunstancias del intermediario constatadas en el expediente. -/
structure CircunstanciasDelIntermediario where
  /-- Trimestres naturales completos en que el intermediario no ha actuado como tal «por cuenta de un
  empresario o profesional acogido al citado régimen especial». El cómputo es por cada operador
  representado: la actuación por cuenta de otro empresario no interrumpe la inactividad respecto del
  primero, porque la letra a) no atiende a la actividad global del intermediario. -/
  trimestresNaturalesSinActuarPorCadaOperador : Nat := 0
  /-- Ha incumplido los requisitos para actuar como intermediario. -/
  requisitosIncumplidos : Bool := false
  /-- Ha incumplido reiteradamente las obligaciones del régimen. -/
  incumplimientoReiterado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 septiesdecies.Tres] ¿Queda excluido el intermediario con estas circunstancias? La inactividad
se mide por cada empresario o profesional representado, junto con el incumplimiento de los requisitos para
actuar y el incumplimiento reiterado de las obligaciones del régimen. -/
def elIntermediarioQuedaExcluido (c : CircunstanciasDelIntermediario) : Bool :=
  decide (trimestresNaturalesDeInactividadQueExcluyen ≤ c.trimestresNaturalesSinActuarPorCadaOperador) ||
    c.requisitosIncumplidos || c.incumplimientoReiterado

/-- [LIVA 163 septiesdecies.Tres.a)] Dos trimestres naturales sin actuar por cuenta del operador
representado excluyen al intermediario. -/
theorem dosTrimestresDeInactividadExcluyen :
    elIntermediarioQuedaExcluido { trimestresNaturalesSinActuarPorCadaOperador := 2 } = true := rfl

/-- [LIVA 163 septiesdecies.Tres.a)] Un solo trimestre sin actuar por cuenta del operador representado no
excluye: la letra a) exige dos. -/
theorem unTrimestreDeInactividadNoExcluye :
    elIntermediarioQuedaExcluido { trimestresNaturalesSinActuarPorCadaOperador := 1 } = false := rfl

/-- [LIVA 163 septiesdecies.Tres.a)] Alcanzados los dos trimestres naturales de inactividad por cuenta del
empresario o profesional representado, el intermediario incurre en causa de exclusión: basta la inactividad
respecto de ese operador, sin que la actuación por cuenta de otros la compense, porque el precepto no habla
de la actividad global del intermediario sino de la ejercida «por cuenta de un empresario o profesional
acogido al citado régimen especial». -/
theorem laInactividadSuficienteExcluye (c : CircunstanciasDelIntermediario)
    (h : trimestresNaturalesDeInactividadQueExcluyen ≤ c.trimestresNaturalesSinActuarPorCadaOperador) :
    elIntermediarioQuedaExcluido c = true := by
  unfold elIntermediarioQuedaExcluido trimestresNaturalesDeInactividadQueExcluyen at *
  rw [decide_eq_true h]
  simp

/-- [LIVA 163 septiesdecies.Tres.c)] El incumplimiento reiterado excluye al intermediario. -/
theorem elIncumplimientoReiteradoExcluyeAlIntermediario (c : CircunstanciasDelIntermediario)
    (h : c.incumplimientoReiterado = true) : elIntermediarioQuedaExcluido c = true := by
  unfold elIntermediarioQuedaExcluido
  rw [h]
  simp

example : elIntermediarioQuedaExcluido {} = false := by decide
example : elIntermediarioQuedaExcluido { trimestresNaturalesSinActuarPorCadaOperador := 3 } = true := by
  decide
example : elIntermediarioQuedaExcluido { requisitosIncumplidos := true } = true := by decide

/-! ### Baja voluntaria -/

/-- [LIVA 163 septiesdecies.Cuatro] El empresario o el intermediario puede darse de baja voluntaria
del régimen o de actuar como tal, sin necesidad de que concurra causa de exclusión. -/
def saleDelRegimen (bajaVoluntaria hayCausaDeExclusion : Bool) : Bool :=
  bajaVoluntaria || hayCausaDeExclusion

/-- [LIVA 163 septiesdecies.Cuatro] La baja voluntaria basta para salir del régimen. -/
theorem laBajaVoluntariaBastaParaSalir : saleDelRegimen true false = true := rfl

/-- [LIVA 163 septiesdecies.Cuatro] Sin baja voluntaria y sin causa de exclusión se sigue en el
régimen. -/
theorem sinBajaNiCausaSeSigueEnElRegimen : saleDelRegimen false false = false := rfl

/-- [LIVA 163 septiesdecies.Dos] Una causa de exclusión también saca del régimen, sin baja voluntaria. -/
theorem laCausaDeExclusionSacaDelRegimenSinBaja : saleDelRegimen false true = true := rfl

/-- [LIVA 163 septiesdecies.Dos] ¿Sale del régimen el empresario con estas circunstancias, aun cuando solo se
dé una causa aplicable a su régimen? -/
theorem laExclusionSacaDelRegimen (r : RegimenVentanillaUnica) (c : CircunstanciasExclusion)
    (h : excluido r c = true) : saleDelRegimen false (excluido r c) = true := by
  rw [h]
  rfl

/-! ### Vencimiento según el régimen -/

/-- [LIVA 163 noniesdecies.Uno.c)] Vencimiento de la declaración-liquidación de un período de cada
régimen: trimestre natural en los regímenes de servicios y mes natural en el de importación. -/
def vencimientoDelPeriodo (r : RegimenVentanillaUnica) (anio periodo : Nat) : Vencimiento :=
  match r.periodicidad with
  | .trimestral => vencimientoTrimestral anio periodo
  | .mensual => vencimientoMensual anio periodo

/-- [LIVA 163 duovicies.Uno.c)] El último trimestre del régimen de la Unión vence en enero del año
siguiente. -/
theorem elUltimoTrimestreDeLaUnionVenceEnEnero (anio : Nat) :
    vencimientoDelPeriodo .deLaUnion anio 4 = ⟨anio + 1, 1⟩ :=
  elCuartoTrimestreVenceEnEneroDelAnioSiguiente anio

/-- [LIVA 163 septvicies.Uno.c)] El mes de diciembre del régimen de importación vence en enero del año
siguiente. -/
theorem diciembreDelRegimenDeImportacionVenceEnEnero (anio : Nat) :
    vencimientoDelPeriodo .deImportacion anio 12 = ⟨anio + 1, 1⟩ :=
  diciembreVenceEnEneroDelAnioSiguiente anio

example : vencimientoDelPeriodo .exteriorDeLaUnion 2027 2 = ⟨2027, 7⟩ := by decide
example : vencimientoDelPeriodo .deImportacion 2027 3 = ⟨2027, 4⟩ := by decide

/-! ## Capítulo XI. Sección 2.ª: régimen exterior de la Unión (arts. 163 octiesdecies a 163 vicies) -/

/-! ### Vínculos del sujeto con los Estados miembros -/

/-- [LIVA 163 octiesdecies.Dos] [LIVA 163 unvicies.Dos] [LIVA 163 quinvicies.Dos] Situación del
empresario o profesional —o del intermediario— por razón de la sede de su actividad económica, de sus
establecimientos permanentes, de su opción por España y del inicio de la expedición de los bienes. -/
structure VinculosDelSujeto where
  /-- Tiene la sede de su actividad económica en el territorio de aplicación del impuesto. -/
  sedeEnTai : Bool := false
  /-- Tiene la sede de su actividad económica en otro Estado miembro. -/
  sedeEnOtroEstadoMiembro : Bool := false
  /-- Tiene uno o varios establecimientos permanentes en el territorio de aplicación del impuesto. -/
  establecimientoPermanenteEnTai : Bool := false
  /-- Tiene uno o varios establecimientos permanentes en otro Estado miembro. -/
  establecimientoPermanenteEnOtroEstadoMiembro : Bool := false
  /-- Ha optado por el Reino de España como Estado miembro de identificación. -/
  optaPorEspana : Bool := false
  /-- El inicio de la expedición o transporte de los bienes es exclusivamente el territorio de
  aplicación del impuesto. -/
  inicioDeLaExpedicionSoloEnTai : Bool := false
  /-- El inicio de la expedición o transporte de los bienes se ha producido en varios Estados miembros. -/
  inicioDeLaExpedicionEnVariosEstados : Bool := false
  /-- Tiene la sede de su actividad económica en las Islas Canarias, Ceuta o Melilla. -/
  sedeEnCanariasCeutaOMelilla : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 octiesdecies.Dos.a)] ¿Está la sede de la actividad económica en la Comunidad? -/
def VinculosDelSujeto.sedeEnLaComunidad (v : VinculosDelSujeto) : Bool :=
  v.sedeEnTai || v.sedeEnOtroEstadoMiembro

/-- [LIVA 163 octiesdecies.Dos.a)] ¿Posee algún establecimiento permanente en la Comunidad? -/
def VinculosDelSujeto.establecimientoEnLaComunidad (v : VinculosDelSujeto) : Bool :=
  v.establecimientoPermanenteEnTai || v.establecimientoPermanenteEnOtroEstadoMiembro

/-- [LIVA 163 octiesdecies.Dos.a)] Una sede en el territorio de aplicación del impuesto es una sede en
la Comunidad. -/
theorem laSedeEnElTaiEsSedeEnLaComunidad (v : VinculosDelSujeto) (h : v.sedeEnTai = true) :
    v.sedeEnLaComunidad = true := by
  unfold VinculosDelSujeto.sedeEnLaComunidad
  rw [h]
  simp

/-- [LIVA 163 octiesdecies.Dos.a)] Un establecimiento permanente en el territorio de aplicación del
impuesto es un establecimiento en la Comunidad. -/
theorem elEstablecimientoEnElTaiEstaEnLaComunidad (v : VinculosDelSujeto)
    (h : v.establecimientoPermanenteEnTai = true) : v.establecimientoEnLaComunidad = true := by
  unfold VinculosDelSujeto.establecimientoEnLaComunidad
  rw [h]
  simp

/-! ### Ámbito de aplicación y definiciones -/

/-- [LIVA 163 octiesdecies.Dos.a)] «Empresario o profesional no establecido en la Comunidad»: tiene la
sede de su actividad económica fuera de la Comunidad y no posee en ella establecimiento permanente. -/
def esNoEstablecidoEnLaComunidad (v : VinculosDelSujeto) : Bool :=
  !v.sedeEnLaComunidad && !v.establecimientoEnLaComunidad

/-- [LIVA 163 octiesdecies.Uno] Datos del destinatario de los servicios. -/
structure DestinatarioDeLosServicios where
  /-- Es empresario o profesional actuando como tal. -/
  esEmpresarioOProfesional : Bool := false
  /-- Está establecido en la Comunidad. -/
  establecidoEnLaComunidad : Bool := false
  /-- Tiene su domicilio o residencia habitual en la Comunidad. -/
  domicilioOResidenciaHabitualEnLaComunidad : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 octiesdecies.Uno] El régimen exterior solo alcanza a destinatarios que no sean empresarios
ni profesionales actuando como tales y que estén establecidos en la Comunidad o tengan en ella su
domicilio o residencia habitual. -/
def esDestinatarioDelRegimenExterior (d : DestinatarioDeLosServicios) : Bool :=
  !d.esEmpresarioOProfesional &&
    (d.establecidoEnLaComunidad || d.domicilioOResidenciaHabitualEnLaComunidad)

/-- [LIVA 163 octiesdecies.Uno] Un destinatario empresario o profesional queda fuera del régimen
exterior, aunque esté establecido en la Comunidad. -/
theorem elDestinatarioEmpresarioQuedaFuera :
    esDestinatarioDelRegimenExterior
      { esEmpresarioOProfesional := true, establecidoEnLaComunidad := true } = false := rfl

/-- [LIVA 163 octiesdecies.Uno] El particular con domicilio en la Comunidad también es destinatario del
régimen, aunque no esté «establecido» en ella. -/
theorem elParticularConDomicilioEnLaComunidadEsDestinatario :
    esDestinatarioDelRegimenExterior
      { domicilioOResidenciaHabitualEnLaComunidad := true } = true := rfl

/-- [LIVA 163 octiesdecies.Uno] El régimen exterior exige, además, que el prestador sea no establecido en
la Comunidad y que preste servicios a destinatarios del régimen. -/
def puedeAcogerseAlRegimenExterior (v : VinculosDelSujeto) (d : DestinatarioDeLosServicios) : Bool :=
  esNoEstablecidoEnLaComunidad v && esDestinatarioDelRegimenExterior d

/-- [LIVA 163 octiesdecies.Dos.a)] La sede en la Comunidad impide ser «no establecido en la Comunidad»
y, con ello, acogerse al régimen exterior. -/
theorem laSedeEnLaComunidadImpideElRegimenExterior (v : VinculosDelSujeto)
    (h : v.sedeEnTai = true) (d : DestinatarioDeLosServicios) :
    puedeAcogerseAlRegimenExterior v d = false := by
  unfold puedeAcogerseAlRegimenExterior esNoEstablecidoEnLaComunidad
  rw [laSedeEnElTaiEsSedeEnLaComunidad v h]
  simp

/-- [LIVA 163 octiesdecies.Dos.a)] El establecimiento permanente en la Comunidad también lo impide. -/
theorem elEstablecimientoEnLaComunidadImpideElRegimenExterior (v : VinculosDelSujeto)
    (h : v.establecimientoPermanenteEnOtroEstadoMiembro = true) (d : DestinatarioDeLosServicios) :
    puedeAcogerseAlRegimenExterior v d = false := by
  unfold puedeAcogerseAlRegimenExterior esNoEstablecidoEnLaComunidad
    VinculosDelSujeto.establecimientoEnLaComunidad
  rw [h]
  simp

/-- [LIVA 163 octiesdecies.Uno] Sin sede ni establecimiento permanente en la Comunidad, el que presta
servicios a un particular establecido en ella puede acogerse. -/
theorem elNoEstablecidoQuePrestaServiciosPuedeAcogerse (v : VinculosDelSujeto)
    (hs : v.sedeEnLaComunidad = false) (he : v.establecimientoEnLaComunidad = false) :
    puedeAcogerseAlRegimenExterior v { establecidoEnLaComunidad := true } = true := by
  unfold puedeAcogerseAlRegimenExterior esNoEstablecidoEnLaComunidad
    esDestinatarioDelRegimenExterior
  rw [hs, he]
  rfl

example : puedeAcogerseAlRegimenExterior { optaPorEspana := true }
    { establecidoEnLaComunidad := true } = true := by decide
example : puedeAcogerseAlRegimenExterior { optaPorEspana := true }
    { esEmpresarioOProfesional := true, establecidoEnLaComunidad := true } = false := by decide
example : puedeAcogerseAlRegimenExterior { sedeEnTai := true }
    { establecidoEnLaComunidad := true } = false := by decide
example : puedeAcogerseAlRegimenExterior {} {} = false := by decide

/-- [LIVA 163 octiesdecies.Dos.b)] «Estado miembro de identificación»: el Estado miembro por el que
haya optado el empresario no establecido para declarar el inicio de su actividad en la Comunidad. -/
def espanaEsEstadoDeIdentificacionExterior (v : VinculosDelSujeto) : Bool :=
  v.optaPorEspana

/-- [LIVA 163 octiesdecies.Dos.b)] En el régimen exterior España solo es Estado miembro de
identificación si el empresario ha optado por ella. -/
theorem enElRegimenExteriorEspanaRequiereLaOpcion (v : VinculosDelSujeto)
    (h : v.optaPorEspana = false) : espanaEsEstadoDeIdentificacionExterior v = false := h

/-- [LIVA 163 noniesdecies.Uno] Las obligaciones del apartado uno se exigen «en caso de que el Reino de
España sea el Estado miembro de identificación elegido». -/
def seExigenLasObligacionesEnEspana (v : VinculosDelSujeto) : Bool :=
  espanaEsEstadoDeIdentificacionExterior v

/-- [LIVA 163 noniesdecies.Dos] Si el empresario eligió otro Estado miembro, cumple allí las
obligaciones del apartado uno —y en particular la del registro— y no en España. -/
theorem conOtroEstadoElegidoLasObligacionesNoSeCumplenEnEspana (v : VinculosDelSujeto)
    (h : v.optaPorEspana = false) : seExigenLasObligacionesEnEspana v = false := h

/-- [LIVA 163 octiesdecies.Dos.c)] [LIVA 163 octiesdecies.Uno] ¿Alcanza el régimen exterior a los
servicios que, conforme a la Ley, deben entenderse efectuados fuera de la Comunidad? El Estado miembro de
consumo es el del lugar de la prestación, no el del domicilio del cliente, y el régimen solo se aplica a
las prestaciones que se entiendan efectuadas en la Comunidad. -/
def puedeAcogerseElServicioAlRegimenExterior (v : VinculosDelSujeto) (d : DestinatarioDeLosServicios)
    (seEntiendeEfectuadoEnLaComunidad : Bool) : Bool :=
  puedeAcogerseAlRegimenExterior v d && seEntiendeEfectuadoEnLaComunidad

/-- [LIVA 163 octiesdecies.Dos.c)] Un servicio que se entiende efectuado fuera de la Comunidad no se acoge,
aunque el prestador sea no establecido y el destinatario un particular: el Estado miembro de consumo es el
del lugar de la prestación y no el del domicilio del cliente. -/
theorem elServicioEfectuadoFueraDeLaComunidadNoSeAcoge (v : VinculosDelSujeto)
    (d : DestinatarioDeLosServicios) :
    puedeAcogerseElServicioAlRegimenExterior v d false = false := by
  unfold puedeAcogerseElServicioAlRegimenExterior
  simp

/-- [LIVA 163 octiesdecies.Uno] Con las demás condiciones, el servicio efectuado en la Comunidad sí se
acoge. -/
theorem elServicioEfectuadoEnLaComunidadSiSeAcoge :
    puedeAcogerseElServicioAlRegimenExterior {} { establecidoEnLaComunidad := true } true = true := rfl

/-! ### Datos de la declaración de inicio -/

/-- [LIVA 163 noniesdecies.Uno.b)] Datos de identificación que se facilitan al declarar el inicio de
las actividades gravadas. -/
inductive DatoDeIdentificacion where
  /-- Nombre. -/
  | nombre
  /-- Direcciones postales. -/
  | direccionesPostales
  /-- Dirección de correo electrónico. -/
  | direccionDeCorreoElectronico
  /-- Direcciones electrónicas de los sitios de internet a través de los que opere. -/
  | direccionesElectronicasDeLosSitiosDeInternet
  /-- Número con el que está identificado ante la Administración fiscal del país tercero de la sede. -/
  | numeroDeIdentificacionEnElPaisTercero
  /-- Declaración de no haber situado la sede en la Comunidad y de no poseer establecimiento en ella. -/
  | declaracionDeNoTenerSedeNiEstablecimientoEnLaComunidad
  /-- Número de identificación a efectos del impuesto sobre el valor añadido. -/
  | numeroDeIdentificacionAFectosDelIva
  /-- Número de identificación fiscal asignado por la Administración tributaria española. -/
  | numeroDeIdentificacionFiscalEspanol
  deriving Repr, DecidableEq

/-- [LIVA 163 noniesdecies.Uno.b)] Datos exigidos al empresario no establecido en la Comunidad. -/
def datosDelNoEstablecido : List DatoDeIdentificacion :=
  [.nombre, .direccionesPostales, .direccionDeCorreoElectronico,
   .direccionesElectronicasDeLosSitiosDeInternet, .numeroDeIdentificacionEnElPaisTercero,
   .declaracionDeNoTenerSedeNiEstablecimientoEnLaComunidad]

/-- [LIVA 163 noniesdecies.Uno.b)] Datos exigidos al establecido en Canarias, Ceuta o Melilla: se
sustituye el número del país tercero y la declaración de no establecimiento por el NIF español. -/
def datosDelEstablecidoEnCanariasCeutaOMelilla : List DatoDeIdentificacion :=
  [.nombre, .direccionesPostales, .direccionDeCorreoElectronico,
   .direccionesElectronicasDeLosSitiosDeInternet, .numeroDeIdentificacionFiscalEspanol]

/-- [LIVA 163 noniesdecies.Uno.b)] Datos que debe facilitar el sujeto según su lugar de establecimiento. -/
def datosExigidosAlDeclararElInicio (v : VinculosDelSujeto) : List DatoDeIdentificacion :=
  if v.sedeEnCanariasCeutaOMelilla then datosDelEstablecidoEnCanariasCeutaOMelilla
  else datosDelNoEstablecido

/-- [LIVA 163 noniesdecies.Uno.b)] ¿Se exige un dato concreto al declarar el inicio? -/
def exigeElDato (v : VinculosDelSujeto) (d : DatoDeIdentificacion) : Bool :=
  decide (d ∈ datosExigidosAlDeclararElInicio v)

/-- [LIVA 163 noniesdecies.Uno.b)] Al no establecido se le pide el número del país tercero. -/
theorem alNoEstablecidoSeLePideElNumeroDelPaisTercero :
    exigeElDato {} .numeroDeIdentificacionEnElPaisTercero = true := by decide

/-- [LIVA 163 noniesdecies.Uno.b)] Al establecido en Canarias, Ceuta o Melilla no se le pide la
declaración de no establecimiento en la Comunidad. -/
theorem alEstablecidoEnCanariasNoSeLePideLaDeclaracionDeNoEstablecimiento :
    exigeElDato { sedeEnCanariasCeutaOMelilla := true }
        .declaracionDeNoTenerSedeNiEstablecimientoEnLaComunidad = false := by decide

/-- [LIVA 163 noniesdecies.Uno.b)] En cambio se le pide el NIF español. -/
theorem alEstablecidoEnCanariasSeLePideElNifEspanol :
    exigeElDato { sedeEnCanariasCeutaOMelilla := true } .numeroDeIdentificacionFiscalEspanol = true := by
  decide

/-! ### Deducción y devolución de las cuotas soportadas (art. 163 vicies) -/

/-- [LIVA 163 vicies.Uno] Vía por la que se solicita la devolución de las cuotas soportadas en
adquisiciones destinadas a los servicios acogidos al régimen. -/
inductive ViaDeDevolucion where
  /-- Procedimiento del art. 117 bis LIVA. -/
  | art117bis
  /-- Procedimiento del art. 119 LIVA. -/
  | art119
  /-- Procedimiento del art. 119 bis LIVA. -/
  | art119bis
  /-- Procedimiento del Estado miembro de consumo (Directiva 86/560/CEE). -/
  | delEstadoDeConsumo
  deriving Repr, DecidableEq

/-- [LIVA 163 vicies.Uno] Los acogidos al régimen no deducen cantidad alguna en la declaración-liquidación
del régimen: las cuotas soportadas se devuelven. -/
def seDeduceEnLaDeclaracionDelRegimen : Bool := false

/-- [LIVA 163 vicies.Uno] No se admite deducción alguna en la declaración del régimen. -/
theorem enLaDeclaracionDelRegimenNoSeDeduce : seDeduceEnLaDeclaracionDelRegimen = false := rfl

/-- [LIVA 163 vicies.Uno] El establecido en Canarias, Ceuta o Melilla solicita la devolución de las
cuotas soportadas —excepto las del territorio de aplicación del impuesto— por el art. 117 bis. -/
def viaDeDevolucionDeLasCuotasSoportadas (v : VinculosDelSujeto) : ViaDeDevolucion :=
  if v.sedeEnCanariasCeutaOMelilla then .art117bis else .delEstadoDeConsumo

/-- [LIVA 163 vicies.Uno] El establecido en Canarias, Ceuta o Melilla va por el art. 117 bis. -/
theorem elCanarioCeutiOMelillenseVaPorEl117bis :
    viaDeDevolucionDeLasCuotasSoportadas { sedeEnCanariasCeutaOMelilla := true } = .art117bis :=
  ite_eq_left rfl

/-- [LIVA 163 vicies.Uno] Los demás acuden al procedimiento del Estado miembro de consumo. -/
theorem elNoEstablecidoVaAlProcedimientoDelEstadoDeConsumo :
    viaDeDevolucionDeLasCuotasSoportadas {} = .delEstadoDeConsumo :=
  ite_eq_right (by decide)

/-- [LIVA 163 vicies.Dos] Situación del sujeto a efectos de la devolución de las cuotas soportadas en
el territorio de aplicación del impuesto. -/
structure SujetoDeLaDevolucion where
  /-- Está establecido en el territorio de aplicación del impuesto. -/
  establecidoEnTai : Bool := false
  /-- Está establecido en las Islas Canarias, Ceuta o Melilla. -/
  establecidoEnCanariasCeutaOMelilla : Bool := false
  /-- Está establecido en otro Estado miembro. -/
  establecidoEnOtroEstadoMiembro : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 vicies.Dos] Cuando el Reino de España es el Estado miembro de consumo, la devolución de
las cuotas soportadas en el territorio de aplicación del impuesto se pide por el art. 119 bis si el
sujeto no está establecido en la Comunidad, por el art. 119 si está establecido en otro Estado miembro
o en Canarias, Ceuta o Melilla, y no procede si está establecido en el propio territorio de aplicación
del impuesto, que deduce por el régimen general. -/
def viaDeDevolucionEnEspana (s : SujetoDeLaDevolucion) : Option ViaDeDevolucion :=
  if s.establecidoEnTai then none
  else if s.establecidoEnOtroEstadoMiembro || s.establecidoEnCanariasCeutaOMelilla then some .art119
  else some .art119bis

/-- [LIVA 163 vicies.Dos] El establecido en el territorio de aplicación del impuesto no tiene devolución
por esta vía: deduce conforme al régimen general. -/
theorem elEstablecidoEnElTaiNoPideDevolucion :
    viaDeDevolucionEnEspana { establecidoEnTai := true } = none := by
  unfold viaDeDevolucionEnEspana
  exact ite_eq_left rfl

/-- [LIVA 163 vicies.Dos] El establecido en otro Estado miembro pide la devolución por el art. 119. -/
theorem elEstablecidoEnOtroEstadoMiembroVaPorEl119 :
    viaDeDevolucionEnEspana { establecidoEnOtroEstadoMiembro := true } = some .art119 := by
  unfold viaDeDevolucionEnEspana
  rw [ite_eq_right (by decide), ite_eq_left (by decide)]

/-- [LIVA 163 vicies.Dos] El no establecido en la Comunidad pide la devolución por el art. 119 bis. -/
theorem elNoEstablecidoVaPorEl119bis :
    viaDeDevolucionEnEspana {} = some .art119bis := by
  unfold viaDeDevolucionEnEspana
  rw [ite_eq_right (by decide), ite_eq_right (by decide)]

/-- [LIVA 163 vicies.Dos] «No se exigirá que esté reconocida la existencia de reciprocidad de trato» ni
será obligatorio nombrar representante ante la Administración tributaria a estos efectos. -/
def seExigeReciprocidadNiRepresentante : Bool := false

/-- [LIVA 163 vicies.Dos] Ni reciprocidad ni representante. -/
theorem noSeExigeReciprocidadNiRepresentante : seExigeReciprocidadNiRepresentante = false := rfl

/-- [LIVA 163 vicies.Tres] [LIVA 163 tervicies.Tres] [LIVA 163 octovicies.Tres] Si el acogido realiza en el
territorio de aplicación del impuesto operaciones a las que se refiere el régimen conjuntamente con otras
distintas que determinan la obligación de registrarse y de presentar declaraciones-liquidaciones allí,
deduce las cuotas soportadas en ese territorio —las utilizadas en las operaciones del régimen— a través de
esas declaraciones-liquidaciones ordinarias. La regla es la misma en las tres secciones; en el régimen de la
Unión alcanza a todas sus operaciones y no solo a las prestaciones de servicios. -/
def deduceEnLasDeclaracionesOrdinarias (realizaOtrasOperacionesEnElTai : Bool) : Bool :=
  realizaOtrasOperacionesEnElTai

/-- [LIVA 163 vicies.Tres] Con otras operaciones en el territorio de aplicación del impuesto hay
deducción en las declaraciones ordinarias. -/
theorem conOtrasOperacionesSeDeduceEnLasOrdinarias :
    deduceEnLasDeclaracionesOrdinarias true = true := rfl

/-- [LIVA 163 tervicies.Tres] En el régimen de la Unión la deducción por las declaraciones ordinarias no es
potestativa: quien realiza en el territorio de aplicación del impuesto operaciones del régimen junto con
otras que le obligan a registrarse y a presentar declaraciones-liquidaciones allí «deberá deducir» las
cuotas soportadas en ese territorio por esas declaraciones. -/
theorem elRegimenDeLaUnionObligaADeducirEnLasOrdinarias (realizaOtrasOperacionesEnElTai : Bool)
    (h : realizaOtrasOperacionesEnElTai = true) :
    deduceEnLasDeclaracionesOrdinarias realizaOtrasOperacionesEnElTai = true := h

/-- [LIVA 163 vicies.Tres] Sin otras operaciones no hay deducción por esa vía. -/
theorem sinOtrasOperacionesNoHayDeduccionOrdinaria :
    deduceEnLasDeclaracionesOrdinarias false = false := rfl

/-! ## Capítulo XI. Sección 3.ª: régimen de la Unión (arts. 163 unvicies a 163 quatervicies) -/

/-! ### Ámbito de aplicación y definiciones -/

/-- [LIVA 163 unvicies.Dos.a)] «Empresario o profesional no establecido en el Estado miembro de
consumo»: tiene la sede o un establecimiento permanente en la Comunidad, pero no en el Estado miembro
de consumo. -/
def esNoEstablecidoEnElEstadoMiembroDeConsumo (sedeEnLaComunidad establecimientoEnLaComunidad
    sedeEnElEstadoDeConsumo establecimientoEnElEstadoDeConsumo : Bool) : Bool :=
  (sedeEnLaComunidad || establecimientoEnLaComunidad) && !sedeEnElEstadoDeConsumo &&
    !establecimientoEnElEstadoDeConsumo

/-- [LIVA 163 unvicies.Dos.a)] Sin sede ni establecimiento permanente en la Comunidad el sujeto no es
del régimen de la Unión: lo será del régimen exterior. -/
theorem sinEstablecimientoEnLaComunidadNoEsDelRegimenDeLaUnion (sedeConsumo estConsumo : Bool) :
    esNoEstablecidoEnElEstadoMiembroDeConsumo false false sedeConsumo estConsumo = false := rfl

/-- [LIVA 163 unvicies.Dos.a)] Con sede en el Estado miembro de consumo tampoco. -/
theorem conSedeEnElEstadoDeConsumoNoEsDelRegimenDeLaUnion (establecimientoComunidad estConsumo : Bool) :
    esNoEstablecidoEnElEstadoMiembroDeConsumo true establecimientoComunidad true estConsumo = false :=
  rfl

/-- [LIVA 163 unvicies.Dos.a)] Con sede en la Comunidad y sin ella en el Estado miembro de consumo, sí. -/
theorem conSedeEnLaComunidadSinEstarEnElDeConsumo (establecimientoComunidad : Bool) :
    esNoEstablecidoEnElEstadoMiembroDeConsumo true establecimientoComunidad false false = true := rfl

example : esNoEstablecidoEnElEstadoMiembroDeConsumo true false false false = true := by decide
example : esNoEstablecidoEnElEstadoMiembroDeConsumo false false false false = false := by decide

/-- [LIVA 163 unvicies.Uno] Clases de operación comprendidas en el régimen de la Unión. -/
inductive ClaseDeOperacionDeLaUnion where
  /-- Servicios prestados a destinatarios que no son empresarios ni profesionales, considerados
  realizados en un Estado miembro distinto del de la sede o el establecimiento permanente. -/
  | prestacionDeServicios
  /-- Venta a distancia intracomunitaria de bienes. -/
  | ventaADistanciaIntracomunitaria
  /-- Entrega interior de bienes realizada en las condiciones del art. 8 bis.b) LIVA. -/
  | entregaInteriorDel8bisB
  deriving Repr, DecidableEq

/-- [LIVA 163 unvicies.Uno] ¿Comprende el régimen de la Unión esta clase de operación? Las tres, sin
excepción. -/
def ClaseDeOperacionDeLaUnion.estaEnElRegimen : ClaseDeOperacionDeLaUnion → Bool
  | .prestacionDeServicios => true
  | .ventaADistanciaIntracomunitaria => true
  | .entregaInteriorDel8bisB => true

/-- [LIVA 163 unvicies.Uno] El régimen de la Unión cubre servicios, ventas a distancia
intracomunitarias y entregas interiores del art. 8 bis.b). -/
theorem lasTresClasesDeOperacionEstanEnElRegimen (k : ClaseDeOperacionDeLaUnion) :
    k.estaEnElRegimen = true := by
  cases k <;> rfl

/-- [LIVA 163 unvicies.Dos.c)] ¿Qué dato determina el Estado miembro de consumo? -/
inductive DatoQueDeterminaElEstadoDeConsumo where
  /-- El Estado miembro en el que se considera realizada la prestación de servicios. -/
  | lugarDeLaPrestacion
  /-- El Estado miembro de llegada de la expedición o transporte con destino al cliente. -/
  | lugarDeLlegadaDeLaExpedicion
  /-- El Estado miembro en que comienzan y acaban la expedición y el transporte. -/
  | estadoDeInicioYFinDeLaExpedicion
  deriving Repr, DecidableEq

/-- [LIVA 163 unvicies.Dos.c)] Dato que fija el Estado miembro de consumo en cada clase de operación,
letras a’), b’) y c’). -/
def ClaseDeOperacionDeLaUnion.datoDelEstadoDeConsumo :
    ClaseDeOperacionDeLaUnion → DatoQueDeterminaElEstadoDeConsumo
  | .prestacionDeServicios => .lugarDeLaPrestacion
  | .ventaADistanciaIntracomunitaria => .lugarDeLlegadaDeLaExpedicion
  | .entregaInteriorDel8bisB => .estadoDeInicioYFinDeLaExpedicion

/-- [LIVA 163 unvicies.Dos.c)] En la venta a distancia intracomunitaria el Estado miembro de consumo es
el de llegada, no el del lugar de la prestación de servicios. -/
theorem laVentaADistanciaSeTributaEnElEstadoDeLlegada :
    ClaseDeOperacionDeLaUnion.ventaADistanciaIntracomunitaria.datoDelEstadoDeConsumo =
      .lugarDeLlegadaDeLaExpedicion :=
  rfl

/-- [LIVA 163 unvicies.Dos.c)] La entrega interior del art. 8 bis.b) se tributa en el Estado en que
comienzan y acaban la expedición y el transporte. -/
theorem laEntregaInteriorSeTributaDondeEmpiezaYAcabaLaExpedicion :
    ClaseDeOperacionDeLaUnion.entregaInteriorDel8bisB.datoDelEstadoDeConsumo =
      .estadoDeInicioYFinDeLaExpedicion :=
  rfl

example : ClaseDeOperacionDeLaUnion.prestacionDeServicios.datoDelEstadoDeConsumo =
    .lugarDeLaPrestacion := by decide

/-! ### Opción por un Estado miembro y su validez temporal -/

/-- [LIVA 163 unvicies.Dos.b)] Validez mínima de la opción por un Estado miembro como Estado de
identificación: tres años naturales, incluido el año natural a que se refiere la opción ejercitada. -/
def aniosDeValidezDeLaOpcion : Nat := 3

/-- [LIVA 163 unvicies.Dos.b)] Último año natural vinculado por la opción: el de la opción y los dos
siguientes, que son los tres años naturales de validez mínima. -/
def ultimoAnioVinculadoPorLaOpcion (anioOpcion : Nat) : Nat :=
  anioOpcion + (aniosDeValidezDeLaOpcion - 1)

/-- [LIVA 163 unvicies.Dos.b)] ¿Vincula la opción por el Estado miembro de identificación en el año
`anioConsulta`? La opción tiene una validez mínima de tres años naturales —el año de la opción y los dos
siguientes—, de modo que la revocación no libera dentro de ese período; agotado el mínimo, la opción
vincula al sujeto «en tanto no sea revocada». -/
def laOpcionVincula (revocada : Bool) (anioOpcion anioConsulta : Nat) : Bool :=
  if anioConsulta ≤ ultimoAnioVinculadoPorLaOpcion anioOpcion then decide (anioOpcion ≤ anioConsulta)
  else !revocada

/-- [LIVA 163 unvicies.Dos.b)] La opción vincula el año de la opción y los dos siguientes. -/
theorem laOpcionVinculaTresAniosNaturales (anio : Nat) :
    laOpcionVincula false anio anio = true ∧ laOpcionVincula false anio (anio + 1) = true ∧
      laOpcionVincula false anio (anio + 2) = true := by
  refine ⟨?_, ?_, ?_⟩ <;>
    · unfold laOpcionVincula ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
      rw [ite_eq_left (by omega)]
      exact decide_eq_true (by omega)

/-- [LIVA 163 unvicies.Dos.b)] La opción no vincula en un año anterior al de la opción. -/
theorem laOpcionNoVinculaAntesDeEjercitarse (revocada : Bool) (anioOpcion anioConsulta : Nat)
    (h : anioConsulta < anioOpcion) : laOpcionVincula revocada anioOpcion anioConsulta = false := by
  unfold laOpcionVincula ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
  rw [ite_eq_left (by omega)]
  exact decide_eq_false (by omega)

/-- [LIVA 163 unvicies.Dos.b)] Agotada la validez mínima, la opción revocada ya no vincula al cuarto año
natural. -/
theorem laOpcionNoVinculaAlCuartoAnio (anio : Nat) :
    laOpcionVincula true anio (anio + 3) = false := by
  unfold laOpcionVincula ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
  rw [ite_eq_right (by omega)]
  rfl

/-- [LIVA 163 unvicies.Dos.b)] La revocación no libera antes de cumplirse los tres años naturales: mientras
el año consultado esté entre el de la opción y el último año vinculado, la opción vincula aunque el sujeto
la haya revocado. -/
theorem laRevocacionNoLiberaAntesDeLosTresAnios (anioOpcion anioConsulta : Nat)
    (h1 : anioOpcion ≤ anioConsulta) (h2 : anioConsulta ≤ ultimoAnioVinculadoPorLaOpcion anioOpcion) :
    laOpcionVincula true anioOpcion anioConsulta = true := by
  unfold laOpcionVincula
  rw [ite_eq_left h2]
  exact decide_eq_true h1

/-- [LIVA 163 unvicies.Dos.b)] Cumplido el mínimo de tres años naturales, la revocación libera: pasado el
último año vinculado, la opción no vincula al sujeto que la revocó y sigue vinculando al que no la revocó,
porque solo entonces rige la fórmula «en tanto no sea revocada». -/
theorem laRevocacionLiberaTrasElMinimo (anioOpcion anioConsulta : Nat)
    (h : ultimoAnioVinculadoPorLaOpcion anioOpcion < anioConsulta) :
    laOpcionVincula true anioOpcion anioConsulta = false ∧
      laOpcionVincula false anioOpcion anioConsulta = true := by
  have h' : ¬ anioConsulta ≤ ultimoAnioVinculadoPorLaOpcion anioOpcion := Nat.not_le.mpr h
  constructor
  · unfold laOpcionVincula
    rw [ite_eq_right h']
    rfl
  · unfold laOpcionVincula
    rw [ite_eq_right h']
    rfl

example : laOpcionVincula false 2027 2029 = true := by decide
example : laOpcionVincula false 2027 2030 = true := by decide
example : laOpcionVincula true 2027 2027 = true := by decide
example : laOpcionVincula true 2027 2030 = false := by decide

/-! ### Cuándo el Reino de España es el Estado miembro de identificación -/

/-- [LIVA 163 unvicies.Tres.a)] [LIVA 163 quinvicies.Tres.a)] España es el Estado miembro de
identificación si la sede está en el territorio de aplicación del impuesto, o si no habiéndolo estado en
la Comunidad se tienen establecimientos permanentes exclusivamente en él. -/
def identificacionPorSedeOEstablecimientosEnElTai (v : VinculosDelSujeto) : Bool :=
  v.sedeEnTai ||
    (!v.sedeEnLaComunidad && v.establecimientoPermanenteEnTai &&
      !v.establecimientoPermanenteEnOtroEstadoMiembro)

/-- [LIVA 163 unvicies.Tres.b)] [LIVA 163 quinvicies.Tres.b)] España es el Estado miembro de
identificación si, sin sede en la Comunidad y con establecimientos permanentes en el territorio de
aplicación del impuesto y en otro Estado miembro, se ha optado por España. -/
def identificacionPorOpcionConEstablecimientosEnVariosEstados (v : VinculosDelSujeto) : Bool :=
  !v.sedeEnLaComunidad && v.establecimientoPermanenteEnTai &&
    v.establecimientoPermanenteEnOtroEstadoMiembro && v.optaPorEspana

/-- [LIVA 163 unvicies.Tres.c)] España es el Estado miembro de identificación si, sin sede ni
establecimiento permanente en la Comunidad, el inicio de la expedición o transporte es exclusivamente el
territorio de aplicación del impuesto o si, habiéndose iniciado dicha expedición o transporte en varios
Estados miembros, se ha optado por España. La opción no basta por sí sola: una expedición iniciada solo en
otro Estado miembro deja a España fuera. -/
def identificacionPorElInicioDeLaExpedicion (v : VinculosDelSujeto) : Bool :=
  !v.sedeEnLaComunidad && !v.establecimientoEnLaComunidad &&
    (v.inicioDeLaExpedicionSoloEnTai ||
      (v.inicioDeLaExpedicionEnVariosEstados && v.optaPorEspana))

/-- [LIVA 163 unvicies.Tres] El Reino de España es el «Estado miembro de identificación» del régimen de
la Unión en los tres supuestos de las letras a), b) y c). -/
def espanaEsEstadoDeIdentificacionDeLaUnion (v : VinculosDelSujeto) : Bool :=
  identificacionPorSedeOEstablecimientosEnElTai v ||
    identificacionPorOpcionConEstablecimientosEnVariosEstados v ||
      identificacionPorElInicioDeLaExpedicion v

/-- [LIVA 163 unvicies.Tres.a)] «En todo caso», la sede en el territorio de aplicación del impuesto hace
a España Estado miembro de identificación del régimen de la Unión. -/
theorem laSedeEnElTaiHaceAEspanaEstadoDeIdentificacionDeLaUnion (v : VinculosDelSujeto)
    (h : v.sedeEnTai = true) : espanaEsEstadoDeIdentificacionDeLaUnion v = true := by
  unfold espanaEsEstadoDeIdentificacionDeLaUnion identificacionPorSedeOEstablecimientosEnElTai
  rw [h]
  simp

/-- [LIVA 163 unvicies.Tres] Sin vínculos con España y sin optar por ella, España no es el Estado miembro
de identificación del régimen de la Unión. -/
theorem sinVinculosNiOpcionEspanaNoEsEstadoDeIdentificacionDeLaUnion :
    espanaEsEstadoDeIdentificacionDeLaUnion {} = false := by decide

/-- [LIVA 163 unvicies.Tres.c)] El inicio de la expedición exclusivamente en el territorio de aplicación
del impuesto basta para que España sea Estado miembro de identificación, sin necesidad de opción. -/
theorem elInicioDeLaExpedicionBastaSinOpcion :
    espanaEsEstadoDeIdentificacionDeLaUnion { inicioDeLaExpedicionSoloEnTai := true } = true := by decide

/-- [LIVA 163 unvicies.Tres.c)] Si la expedición o transporte se ha iniciado en varios Estados miembros, la
opción por España basta para que sea Estado miembro de identificación. -/
theorem elInicioDeLaExpedicionEnVariosEstadosConOpcionBasta :
    espanaEsEstadoDeIdentificacionDeLaUnion
      { inicioDeLaExpedicionEnVariosEstados := true, optaPorEspana := true } = true := by decide

/-- [LIVA 163 unvicies.Tres.c)] La expedición iniciada solo en otro Estado miembro no hace a España Estado
miembro de identificación, aunque el empresario haya optado por ella: la letra c) solo admite la opción
«habiéndose iniciado dicha expedición o transporte en varios Estados miembros», de modo que la opción no
suple la falta de inicio de la expedición en el territorio de aplicación del impuesto. -/
theorem elInicioDeLaExpedicionSoloEnOtroEstadoNoBastaAunqueSeOpte :
    espanaEsEstadoDeIdentificacionDeLaUnion { optaPorEspana := true } = false := by decide

/-- [LIVA 163 unvicies.Tres.c)] Con la expedición iniciada en varios Estados miembros sin optar por España,
tampoco es España el Estado miembro de identificación: hace falta la opción. -/
theorem elInicioDeLaExpedicionEnVariosEstadosSinOpcionNoBasta :
    espanaEsEstadoDeIdentificacionDeLaUnion { inicioDeLaExpedicionEnVariosEstados := true } = false := by
  decide

/-- [LIVA 163 unvicies.Tres.b)] La opción por España con establecimientos permanentes en varios Estados
miembros basta para que lo sea. -/
theorem laOpcionConEstablecimientosEnVariosEstadosBasta :
    espanaEsEstadoDeIdentificacionDeLaUnion
      { establecimientoPermanenteEnTai := true, establecimientoPermanenteEnOtroEstadoMiembro := true,
        optaPorEspana := true } = true := by decide

/-- [LIVA 163 unvicies.Tres.a)] Tener establecimientos permanentes en el territorio de aplicación del
impuesto y en otro Estado miembro sin sede en la Comunidad no basta sin la opción: la letra a) exige que
sean «exclusivamente» del territorio de aplicación del impuesto. -/
theorem conEstablecimientosEnVariosEstadosSinOpcionNoEsEstadoDeIdentificacion :
    espanaEsEstadoDeIdentificacionDeLaUnion
      { establecimientoPermanenteEnTai := true, establecimientoPermanenteEnOtroEstadoMiembro := true } =
        false := by decide

example : espanaEsEstadoDeIdentificacionDeLaUnion { sedeEnOtroEstadoMiembro := true } = false := by decide
example : espanaEsEstadoDeIdentificacionDeLaUnion
    { establecimientoPermanenteEnTai := true } = true := by decide
example : espanaEsEstadoDeIdentificacionDeLaUnion
    { inicioDeLaExpedicionEnVariosEstados := true, optaPorEspana := true } = true := by decide
example : espanaEsEstadoDeIdentificacionDeLaUnion
    { inicioDeLaExpedicionSoloEnTai := false, optaPorEspana := true } = false := by decide

/-! ### Presentación exclusiva en España -/

/-- [LIVA 163 duovicies.Dos] El sujeto que considera a España su Estado miembro de identificación presenta
«exclusivamente en España» las declaraciones-liquidaciones e ingresa el impuesto de todas las operaciones
realizadas en todos los Estados miembros de consumo. El régimen de importación impone la misma regla en su
propia sección ([LIVA 163 septvicies.Dos]), que se formaliza en `seDeclaraExclusivamenteEnEspanaLaImportacion`. -/
def seDeclaraExclusivamenteEnEspana (v : VinculosDelSujeto) : Bool :=
  espanaEsEstadoDeIdentificacionDeLaUnion v

/-- [LIVA 163 duovicies.Dos] Con la sede en el territorio de aplicación del impuesto se declara solo en
España. -/
theorem conSedeEnElTaiSeDeclaraSoloEnEspana (v : VinculosDelSujeto) (h : v.sedeEnTai = true) :
    seDeclaraExclusivamenteEnEspana v = true :=
  laSedeEnElTaiHaceAEspanaEstadoDeIdentificacionDeLaUnion v h

/-- [LIVA 163 duovicies.Dos] Si España no es el Estado miembro de identificación, no se declara aquí. -/
theorem sinEspanaComoIdentificacionNoSeDeclaraAqui :
    seDeclaraExclusivamenteEnEspana {} = false := by decide

/-! ### Deducción y devolución de las cuotas soportadas (art. 163 tervicies) -/

/-- [LIVA 163 tervicies.Uno] Los acogidos al régimen de la Unión tampoco deducen en la declaración del
régimen. -/
def seDeduceEnLaDeclaracionDelRegimenDeLaUnion : Bool := false

/-- [LIVA 163 tervicies.Uno] Sin deducción en la declaración del régimen de la Unión. -/
theorem enLaDeclaracionDelRegimenDeLaUnionNoSeDeduce :
    seDeduceEnLaDeclaracionDelRegimenDeLaUnion = false := rfl

/-- [LIVA 163 tervicies.Dos] Vía de devolución de las cuotas soportadas en el territorio de aplicación del
impuesto cuando España es el Estado miembro de consumo: el art. 119 para los establecidos en otro Estado
miembro o en Canarias, Ceuta o Melilla, el art. 119 bis para los no establecidos en la Comunidad y
ninguna para los establecidos en el propio territorio de aplicación del impuesto, que deducen por el
régimen general. -/
def viaDeDevolucionDelRegimenDeLaUnion (s : SujetoDeLaDevolucion) : Option ViaDeDevolucion :=
  if s.establecidoEnTai then none
  else if s.establecidoEnOtroEstadoMiembro || s.establecidoEnCanariasCeutaOMelilla then some .art119
  else some .art119bis

/-- [LIVA 163 tervicies.Dos] El establecido en otro Estado miembro va por el art. 119. -/
theorem enLaUnionElEstablecidoEnOtroEstadoMiembroVaPorEl119 :
    viaDeDevolucionDelRegimenDeLaUnion { establecidoEnOtroEstadoMiembro := true } = some .art119 := by
  unfold viaDeDevolucionDelRegimenDeLaUnion
  rw [ite_eq_right (by decide), ite_eq_left (by decide)]

/-- [LIVA 163 tervicies.Dos] El establecido en Canarias, Ceuta o Melilla también va por el art. 119. -/
theorem enLaUnionElCanarioCeutiOMelillenseVaPorEl119 :
    viaDeDevolucionDelRegimenDeLaUnion { establecidoEnCanariasCeutaOMelilla := true } = some .art119 := by
  unfold viaDeDevolucionDelRegimenDeLaUnion
  rw [ite_eq_right (by decide), ite_eq_left (by decide)]

/-- [LIVA 163 tervicies.Dos] El establecido en el territorio de aplicación del impuesto deduce por el
régimen general y no pide devolución. -/
theorem enLaUnionElEstablecidoEnElTaiDeducePorElRegimenGeneral :
    viaDeDevolucionDelRegimenDeLaUnion { establecidoEnTai := true } = none := by
  unfold viaDeDevolucionDelRegimenDeLaUnion
  exact ite_eq_left rfl

example : viaDeDevolucionDelRegimenDeLaUnion {} = some .art119bis := by decide
example : viaDeDevolucionDelRegimenDeLaUnion { establecidoEnTai := true } = none := by decide

/-- [LIVA 163 tervicies.Dos] Tampoco en el régimen de la Unión se exige reciprocidad ni representante. -/
theorem enLaUnionNoSeExigeReciprocidadNiRepresentante :
    seExigeReciprocidadNiRepresentante = false := rfl

/-- [LIVA 163 tervicies.Uno] Vía de devolución de las cuotas soportadas **fuera** del territorio de
aplicación del impuesto: el art. 117 bis para los establecidos en ese territorio o en Canarias, Ceuta o
Melilla, el art. 119 para los establecidos en otro Estado miembro y el procedimiento del Estado miembro de
consumo para los demás. -/
def viaDeDevolucionDeLasCuotasSoportadasFueraDelTai (s : SujetoDeLaDevolucion) : ViaDeDevolucion :=
  if s.establecidoEnTai || s.establecidoEnCanariasCeutaOMelilla then .art117bis
  else if s.establecidoEnOtroEstadoMiembro then .art119
  else .delEstadoDeConsumo

/-- [LIVA 163 tervicies.Uno] El establecido en el territorio de aplicación del impuesto solicita la
devolución de las cuotas soportadas fuera de él por el art. 117 bis. -/
theorem elEstablecidoEnElTaiVaPorEl117bis :
    viaDeDevolucionDeLasCuotasSoportadasFueraDelTai { establecidoEnTai := true } = .art117bis :=
  ite_eq_left rfl

/-- [LIVA 163 tervicies.Uno] El establecido en otro Estado miembro va por el art. 119. -/
theorem elEstablecidoEnOtroEstadoMiembroVaPorEl119FueraDelTai :
    viaDeDevolucionDeLasCuotasSoportadasFueraDelTai { establecidoEnOtroEstadoMiembro := true } =
      .art119 := by
  unfold viaDeDevolucionDeLasCuotasSoportadasFueraDelTai
  rw [ite_eq_right (by decide), ite_eq_left rfl]

/-- [LIVA 163 tervicies.Uno] El no establecido en la Comunidad acude al procedimiento del Estado miembro de
consumo. -/
theorem elNoEstablecidoVaAlProcedimientoDelEstadoDeConsumoEnLaUnion :
    viaDeDevolucionDeLasCuotasSoportadasFueraDelTai {} = .delEstadoDeConsumo := by
  unfold viaDeDevolucionDeLasCuotasSoportadasFueraDelTai
  rw [ite_eq_right (by decide), ite_eq_right (by decide)]

/-! ### Servicios realizados en el territorio de aplicación del impuesto (art. 163 quatervicies) -/

/-- [LIVA 163 quatervicies] El régimen de la Unión no se aplica a los servicios realizados en el
territorio de aplicación del impuesto por empresarios que tienen allí la sede o un establecimiento
permanente: esos servicios van por el régimen general. -/
def aplicaElRegimenDeLaUnion (v : VinculosDelSujeto) (servicioRealizadoEnElTai : Bool) : Bool :=
  !(servicioRealizadoEnElTai && (v.sedeEnTai || v.establecimientoPermanenteEnTai))

/-- [LIVA 163 quatervicies] Los servicios realizados en el territorio de aplicación del impuesto por un
establecido en él quedan fuera del régimen de la Unión. -/
theorem losServiciosEnElTaiDelEstablecidoVanAlRegimenGeneral (v : VinculosDelSujeto)
    (h : v.sedeEnTai = true) : aplicaElRegimenDeLaUnion v true = false := by
  unfold aplicaElRegimenDeLaUnion
  rw [h]
  simp

/-- [LIVA 163 quatervicies] El mismo servicio realizado por quien no está establecido en el territorio de
aplicación del impuesto sí se acoge al régimen. -/
theorem elServicioEnElTaiDelNoEstablecidoSiSeAcoge (v : VinculosDelSujeto)
    (h : v.sedeEnTai = false) (h2 : v.establecimientoPermanenteEnTai = false) :
    aplicaElRegimenDeLaUnion v true = true := by
  unfold aplicaElRegimenDeLaUnion
  rw [h, h2]
  rfl

example : aplicaElRegimenDeLaUnion { sedeEnTai := true } true = false := by decide
example : aplicaElRegimenDeLaUnion {} true = true := by decide
example : aplicaElRegimenDeLaUnion { sedeEnTai := true } false = true := by decide

/-! ## Capítulo XI. Sección 4.ª: régimen de importación (arts. 163 quinvicies a 163 octovicies) -/

/-! ### Ámbito de aplicación: el límite de 150 euros -/

/-- [LIVA 163 quinvicies.Uno] Valor intrínseco máximo de los envíos acogidos al régimen de importación:
**150 euros**. -/
def valorIntrinsecoMaximoDelEnvio : Centimos := euros 150

/-- [LIVA 163 quinvicies.Uno] ¿No excede el envío el valor intrínseco de 150 euros? -/
def envioDentroDelLimite (valorIntrinseco : Centimos) : Bool :=
  decide (valorIntrinseco ≤ valorIntrinsecoMaximoDelEnvio)

/-- [LIVA 163 quinvicies.Uno] Un envío de exactamente 150 euros está dentro del límite: el precepto dice
«no exceda de 150 euros». -/
theorem elEnvioDeCientoCincuentaEurosEstaDentro : envioDentroDelLimite (euros 150) = true := by decide

/-- [LIVA 163 quinvicies.Uno] Un envío de 150,01 euros queda fuera del régimen de importación. -/
theorem elEnvioDeCientoCincuentaEurosYUnCentimoQuedaFuera :
    envioDentroDelLimite 15001 = false := by decide

/-- [LIVA 163 quinvicies.Uno] Todo envío de valor intrínseco superior a 150 euros queda fuera. -/
theorem losEnviosSuperioresAlLimiteQuedanFuera (valor : Centimos)
    (h : valorIntrinsecoMaximoDelEnvio < valor) : envioDentroDelLimite valor = false := by
  unfold envioDentroDelLimite
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [LIVA 163 quinvicies.Uno] Clases de empresarios o profesionales que pueden acogerse al régimen de
importación. -/
inductive ClaseDeVendedor where
  /-- Establecidos en la Comunidad, Islas Canarias, Ceuta o Melilla. -/
  | establecidoEnLaComunidadOTai
  /-- Establecidos o no en la Comunidad, representados por un intermediario establecido en ella. -/
  | representadoPorIntermediario
  /-- Establecidos en un país tercero con acuerdo de asistencia mutua, vendiendo bienes procedentes de
  ese país. -/
  | establecidoEnPaisTerceroConAcuerdoDeAsistenciaMutua
  deriving Repr, DecidableEq

/-- [LIVA 163 quinvicies.Uno] Datos de una venta a distancia de bienes importados que pretende acogerse
al régimen de importación. -/
structure DatosDelRegimenDeImportacion where
  /-- Clase de vendedor a la que pertenece el sujeto. -/
  clase : ClaseDeVendedor := .establecidoEnLaComunidadOTai
  /-- Número de intermediarios designados a la vez: el precepto no permite más de uno. -/
  intermediariosDesignadosALaVez : Nat := 0
  /-- Las ventas son de bienes procedentes del país tercero con el que se celebró el acuerdo. -/
  bienesProcedentesDelPaisTerceroDelAcuerdo : Bool := false
  /-- El producto es objeto de impuestos especiales. -/
  productoObjetoDeImpuestosEspeciales : Bool := false
  /-- Valor intrínseco del envío. -/
  valorIntrinseco : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 163 quinvicies.Uno] ¿Se cumple alguno de los tres requisitos subjetivos del precepto? -/
def cumpleLosRequisitosSubjetivos (d : DatosDelRegimenDeImportacion) : Bool :=
  match d.clase with
  | .establecidoEnLaComunidadOTai => true
  | .representadoPorIntermediario => decide (d.intermediariosDesignadosALaVez ≤ 1)
  | .establecidoEnPaisTerceroConAcuerdoDeAsistenciaMutua =>
      d.bienesProcedentesDelPaisTerceroDelAcuerdo

/-- [LIVA 163 quinvicies.Uno] El régimen de importación exige estar en una de las tres clases, que el
producto no sea objeto de impuestos especiales y que el envío no exceda de 150 euros. -/
def puedeAcogerseAlRegimenDeImportacion (d : DatosDelRegimenDeImportacion) : Bool :=
  cumpleLosRequisitosSubjetivos d && !d.productoObjetoDeImpuestosEspeciales &&
    envioDentroDelLimite d.valorIntrinseco

/-- [LIVA 163 quinvicies.Uno] Los productos objeto de impuestos especiales nunca se acogen al régimen de
importación. -/
theorem losImpuestosEspecialesQuedanFuera (d : DatosDelRegimenDeImportacion)
    (h : d.productoObjetoDeImpuestosEspeciales = true) :
    puedeAcogerseAlRegimenDeImportacion d = false := by
  unfold puedeAcogerseAlRegimenDeImportacion
  rw [h]
  simp

/-- [LIVA 163 quinvicies.Uno] Designar dos intermediarios a la vez impide acogerse al régimen: «no será
posible designar más de un intermediario a la vez». -/
theorem dosIntermediariosImpidenAcogerse (d : DatosDelRegimenDeImportacion)
    (h : d.intermediariosDesignadosALaVez = 2) :
    puedeAcogerseAlRegimenDeImportacion { d with clase := .representadoPorIntermediario } = false := by
  unfold puedeAcogerseAlRegimenDeImportacion cumpleLosRequisitosSubjetivos
  rw [h]
  simp

/-- [LIVA 163 quinvicies.Uno] Un solo intermediario basta, si el envío está dentro del límite y no es
objeto de impuestos especiales. -/
theorem unIntermediarioBasta :
    puedeAcogerseAlRegimenDeImportacion
      { clase := .representadoPorIntermediario, intermediariosDesignadosALaVez := 1,
        valorIntrinseco := euros 100 } = true := by decide

/-- [LIVA 163 quinvicies.Uno] El establecido en el país tercero con acuerdo solo se acoge si sus ventas
son de bienes procedentes de ese país. -/
theorem elPaisTerceroExigeBienesDeEsePais :
    puedeAcogerseAlRegimenDeImportacion
      { clase := .establecidoEnPaisTerceroConAcuerdoDeAsistenciaMutua, valorIntrinseco := euros 80 } =
        false := by decide

/-- [LIVA 163 quinvicies.Uno] El establecido en la Comunidad, Canarias, Ceuta o Melilla no necesita
intermediario ni acuerdo. -/
theorem elEstablecidoEnLaComunidadNoNecesitaIntermediario :
    puedeAcogerseAlRegimenDeImportacion { valorIntrinseco := euros 150 } = true := by decide

example : puedeAcogerseAlRegimenDeImportacion { valorIntrinseco := euros 200 } = false := by decide
example : puedeAcogerseAlRegimenDeImportacion
    { valorIntrinseco := euros 100, productoObjetoDeImpuestosEspeciales := true } = false := by decide
example : puedeAcogerseAlRegimenDeImportacion
    { clase := .establecidoEnPaisTerceroConAcuerdoDeAsistenciaMutua,
      bienesProcedentesDelPaisTerceroDelAcuerdo := true, valorIntrinseco := euros 100 } = true := by decide

/-- [LIVA 163 quinvicies.Uno] «El presente régimen especial se aplicará a todas las ventas a distancia de
bienes importados de países o territorios terceros efectuadas por el empresario o profesional»: tampoco en
este régimen cabe acogerse solo a una parte de las ventas. -/
theorem noCabeAcogerseSoloAUnaParteDeLasVentas :
    cabeAcogerseSoloAUnaParteDeLasOperaciones .deImportacion = false := rfl

/-! ### Definiciones del régimen de importación -/

/-- [LIVA 163 quinvicies.Dos.b)] «Intermediario»: persona establecida en la Comunidad a la que el
vendedor designa y que, en nombre y por cuenta de este, queda obligada al cumplimiento de las
obligaciones materiales y formales del régimen y es titular de las relaciones jurídico-tributarias. -/
structure Intermediario where
  /-- Está establecida en la Comunidad. -/
  establecidoEnLaComunidad : Bool := true
  /-- Ha sido designada por el empresario o profesional que realiza las ventas. -/
  designadoPorElVendedor : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 163 quinvicies.Dos.b)] ¿Es un intermediario del régimen? -/
def esIntermediarioDelRegimen (i : Intermediario) : Bool :=
  i.establecidoEnLaComunidad && i.designadoPorElVendedor

/-- [LIVA 163 quinvicies.Dos.b)] El intermediario tiene que estar establecido en la Comunidad. -/
theorem elIntermediarioDebeEstarEnLaComunidad (i : Intermediario)
    (h : i.establecidoEnLaComunidad = false) : esIntermediarioDelRegimen i = false := by
  unfold esIntermediarioDelRegimen
  rw [h]
  rfl

/-- [LIVA 163 quinvicies.Dos.b)] Y tiene que haber sido designado por el vendedor. -/
theorem elIntermediarioDebeEstarDesignado (i : Intermediario) (h : i.designadoPorElVendedor = false) :
    esIntermediarioDelRegimen i = false := by
  unfold esIntermediarioDelRegimen
  rw [h]
  simp

example : esIntermediarioDelRegimen {} = true := by decide
example : esIntermediarioDelRegimen { establecidoEnLaComunidad := false } = false := by decide

/-! ### Cuándo el Reino de España es el Estado miembro de identificación del régimen de importación -/

/-- [LIVA 163 quinvicies.Dos.c) a')] España es el Estado miembro de identificación cuando el empresario
no establecido en la Comunidad opta por ella. -/
def identificacionDeImportacionPorOpcion (v : VinculosDelSujeto) : Bool :=
  !v.sedeEnLaComunidad && !v.establecimientoEnLaComunidad && v.optaPorEspana

/-- [LIVA 163 quinvicies.Dos] Vínculos del empresario y del intermediario con los Estados miembros. -/
structure VinculosDeImportacion where
  /-- Vínculos del empresario o profesional que realiza las ventas. -/
  sujeto : VinculosDelSujeto := {}
  /-- Vínculos del intermediario, si lo hay. -/
  intermediario : VinculosDelSujeto := {}
  /-- Hay un intermediario establecido en la Comunidad. -/
  hayIntermediarioEstablecidoEnLaComunidad : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 quinvicies.Tres] El Reino de España es el «Estado miembro de identificación» del régimen de
importación en los supuestos de las letras a), b) y c): sede o establecimientos permanentes
exclusivamente en el territorio de aplicación del impuesto —del empresario o del intermediario—, opción
por España con establecimientos permanentes en varios Estados miembros, opción por España sin sede ni
establecimiento permanente en la Comunidad y, en todo caso, sede en Canarias, Ceuta o Melilla sin
intermediario establecido en la Comunidad. -/
def espanaEsEstadoDeIdentificacionDeImportacion (v : VinculosDeImportacion) : Bool :=
  identificacionPorSedeOEstablecimientosEnElTai v.sujeto ||
    identificacionPorSedeOEstablecimientosEnElTai v.intermediario ||
      identificacionPorOpcionConEstablecimientosEnVariosEstados v.sujeto ||
        identificacionPorOpcionConEstablecimientosEnVariosEstados v.intermediario ||
          identificacionDeImportacionPorOpcion v.sujeto ||
            (v.sujeto.sedeEnCanariasCeutaOMelilla && !v.hayIntermediarioEstablecidoEnLaComunidad)

/-- [LIVA 163 quinvicies.Tres.a)] La sede del intermediario en el territorio de aplicación del impuesto
hace a España Estado miembro de identificación. -/
theorem laSedeDelIntermediarioEnElTaiHaceAEspanaEstadoDeIdentificacion :
    espanaEsEstadoDeIdentificacionDeImportacion { intermediario := { sedeEnTai := true } } = true := by
  decide

/-- [LIVA 163 quinvicies.Tres.c)] La sede en Canarias, Ceuta o Melilla sin intermediario establecido en
la Comunidad hace a España Estado miembro de identificación «en todo caso». -/
theorem laSedeEnCanariasSinIntermediarioHaceAEspanaEstadoDeIdentificacion :
    espanaEsEstadoDeIdentificacionDeImportacion
      { sujeto := { sedeEnCanariasCeutaOMelilla := true } } = true := by decide

/-- [LIVA 163 quinvicies.Tres.c)] Con intermediario establecido en la Comunidad, la cláusula de Canarias,
Ceuta y Melilla no opera. -/
theorem conIntermediarioComunitarioNoOperaLaClausulaDeCanarias :
    espanaEsEstadoDeIdentificacionDeImportacion
      { sujeto := { sedeEnCanariasCeutaOMelilla := true },
        hayIntermediarioEstablecidoEnLaComunidad := true } = false := by decide

/-- [LIVA 163 quinvicies.Tres.c)] El inicio de la expedición exclusivamente en el territorio de aplicación
del impuesto no basta en el régimen de importación: su letra c) exige la opción por España, a diferencia
de la letra c) del art. 163 unvicies.Tres. -/
theorem enElRegimenDeImportacionElInicioDeLaExpedicionNoBasta :
    espanaEsEstadoDeIdentificacionDeImportacion
      { sujeto := { inicioDeLaExpedicionSoloEnTai := true } } = false := by decide

/-- [LIVA 163 quinvicies.Tres.c)] Sin vínculos ni opción, España no es el Estado miembro de
identificación del régimen de importación. -/
theorem sinVinculosEspanaNoEsEstadoDeIdentificacionDeImportacion :
    espanaEsEstadoDeIdentificacionDeImportacion {} = false := by decide

/-- [LIVA 163 quinvicies.Tres.c)] La opción por España sin sede ni establecimiento permanente en la
Comunidad basta en el régimen de importación. -/
theorem laOpcionPorEspanaBastaEnElRegimenDeImportacion :
    espanaEsEstadoDeIdentificacionDeImportacion { sujeto := { optaPorEspana := true } } = true := by
  decide

/-- [LIVA 163 quinvicies.Dos.c) b')] La opción del régimen de importación vincula «el año natural a que se
refiere la opción ejercitada y los dos siguientes» con la misma validez mínima que la de la Unión: revocada
en el año de la opción, sigue vinculando ese año y los dos siguientes y solo deja de hacerlo al cuarto. -/
theorem laOpcionDeImportacionVinculaLosMismosAniosQueLaDeLaUnion (anio : Nat) :
    laOpcionVincula true anio anio = true ∧ laOpcionVincula true anio (anio + 1) = true ∧
      laOpcionVincula true anio (anio + 2) = true ∧ laOpcionVincula true anio (anio + 3) = false := by
  refine ⟨?_, ?_, ?_, laOpcionNoVinculaAlCuartoAnio anio⟩
  · refine laRevocacionNoLiberaAntesDeLosTresAnios anio anio (Nat.le_refl anio) ?_
    unfold ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
    omega
  · refine laRevocacionNoLiberaAntesDeLosTresAnios anio (anio + 1) (by omega) ?_
    unfold ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
    omega
  · refine laRevocacionNoLiberaAntesDeLosTresAnios anio (anio + 2) (by omega) ?_
    unfold ultimoAnioVinculadoPorLaOpcion aniosDeValidezDeLaOpcion
    omega

example : espanaEsEstadoDeIdentificacionDeImportacion
    { sujeto := { sedeEnTai := true } } = true := by decide
example : espanaEsEstadoDeIdentificacionDeImportacion
    { sujeto := { sedeEnOtroEstadoMiembro := true } } = false := by decide

/-! ### Presentación exclusiva en España del régimen de importación (art. 163 septvicies.Dos) -/

/-- [LIVA 163 septvicies.Dos] El empresario o profesional que considera al Reino de España como Estado
miembro de identificación presenta «exclusivamente en España» las declaraciones-liquidaciones del régimen de
importación e ingresa el importe del impuesto correspondiente a todas las operaciones del régimen realizadas
en todos los Estados miembros de consumo, sin presentarlas en ningún otro Estado. Es la regla gemela del
art. 163 duovicies.Dos para la Sección 4.ª -/
def seDeclaraExclusivamenteEnEspanaLaImportacion (v : VinculosDeImportacion) : Bool :=
  espanaEsEstadoDeIdentificacionDeImportacion v

/-- [LIVA 163 septvicies.Dos] Con la sede del empresario en el territorio de aplicación del impuesto, el
régimen de importación se declara y se ingresa solo en España. -/
theorem conSedeEnElTaiSeDeclaraSoloEnEspanaLaImportacion :
    seDeclaraExclusivamenteEnEspanaLaImportacion { sujeto := { sedeEnTai := true } } = true := by decide

/-- [LIVA 163 septvicies.Dos] Como la sede del intermediario en el territorio de aplicación del impuesto
hace a España Estado miembro de identificación, el empresario representado presenta «exclusivamente en
España» las declaraciones-liquidaciones de todas las operaciones del régimen. -/
theorem conSedeDelIntermediarioEnElTaiSeDeclaraSoloEnEspanaLaImportacion :
    seDeclaraExclusivamenteEnEspanaLaImportacion { intermediario := { sedeEnTai := true } } = true := by
  decide

/-- [LIVA 163 septvicies.Dos] Si España no es el Estado miembro de identificación del régimen de
importación, no se presenta aquí la declaración-liquidación de todas las operaciones del régimen. -/
theorem sinEspanaComoIdentificacionNoSeDeclaraAquiLaImportacion :
    seDeclaraExclusivamenteEnEspanaLaImportacion {} = false := by decide

example : seDeclaraExclusivamenteEnEspanaLaImportacion
    { sujeto := { sedeEnCanariasCeutaOMelilla := true } } = true := by decide
example : seDeclaraExclusivamenteEnEspanaLaImportacion
    { sujeto := { sedeEnOtroEstadoMiembro := true } } = false := by decide

/-! ### Devengo (art. 163 sexvicies) -/

/-- [LIVA 163 sexvicies] Datos de una entrega acogida al régimen de importación. -/
structure EntregaAcogidaAlRegimenDeImportacion where
  /-- El bien se ha entregado materialmente. -/
  bienEntregado : Bool := false
  /-- El cliente ha aceptado el pago. -/
  pagoAceptadoPorElCliente : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 sexvicies] «El devengo del impuesto se producirá en el momento de la entrega, que se
entenderá producida con la aceptación del pago del cliente». -/
def seDevengaElRegimenDeImportacion (e : EntregaAcogidaAlRegimenDeImportacion) : Bool :=
  e.pagoAceptadoPorElCliente

/-- [LIVA 163 sexvicies] Sin aceptación del pago no hay devengo, aunque el bien se haya entregado. -/
theorem sinAceptacionDelPagoNoHayDevengo (e : EntregaAcogidaAlRegimenDeImportacion)
    (h : e.pagoAceptadoPorElCliente = false) : seDevengaElRegimenDeImportacion e = false := h

/-- [LIVA 163 sexvicies] Con aceptación del pago se devenga el impuesto. -/
theorem conAceptacionDelPagoSeDevenga (e : EntregaAcogidaAlRegimenDeImportacion)
    (h : e.pagoAceptadoPorElCliente = true) : seDevengaElRegimenDeImportacion e = true := h

/-- [LIVA 163 sexvicies] La entrega material por sí sola no hace devengado el impuesto: lo decisivo es la
aceptación del pago. -/
theorem laEntregaMaterialNoBastaParaElDevengo :
    seDevengaElRegimenDeImportacion { bienEntregado := true } = false := by decide

example : seDevengaElRegimenDeImportacion { pagoAceptadoPorElCliente := true } = true := by decide

/-! ### Obligaciones formales del régimen de importación (art. 163 septvicies) -/

/-- [LIVA 163 septvicies.Uno.b)] Datos que el intermediario debe facilitar a la Administración tributaria
antes de iniciar su actividad de intermediación. -/
def datosDelIntermediarioDelRegimenDeImportacion : List DatoDeIdentificacion :=
  [.nombre, .direccionesPostales, .direccionDeCorreoElectronico,
   .direccionesElectronicasDeLosSitiosDeInternet, .numeroDeIdentificacionAFectosDelIva]

/-- [LIVA 163 septvicies.Uno.b)] Datos que el intermediario debe facilitar por cada empresario o
profesional por cuyo nombre y cuenta actúa, antes del inicio de las actividades gravadas. -/
def datosDeCadaEmpresarioRepresentado : List DatoDeIdentificacion :=
  [.nombre, .direccionesPostales, .direccionDeCorreoElectronico,
   .direccionesElectronicasDeLosSitiosDeInternet, .numeroDeIdentificacionAFectosDelIva,
   .numeroDeIdentificacionFiscalEspanol]

/-- [LIVA 163 septvicies.Uno.b)] Por cada empresario representado se facilita además su número de
identificación fiscal, que no se exige en los datos del propio intermediario. -/
theorem porCadaRepresentadoSeFacilitaSuNumeroFiscal :
    DatoDeIdentificacion.numeroDeIdentificacionFiscalEspanol ∈ datosDeCadaEmpresarioRepresentado ∧
      DatoDeIdentificacion.numeroDeIdentificacionFiscalEspanol ∉
        datosDelIntermediarioDelRegimenDeImportacion := by
  constructor <;> decide

/-- [LIVA 163 septvicies.Uno.b)] Los números de identificación del régimen son «de uso exclusivo a efectos
de este régimen especial»: ¿sirven para otros fines? No. -/
def sirvenParaOtrosFinesLosNumerosDelRegimen : Bool := false

/-- [LIVA 163 septvicies.Uno.b)] Los números de identificación del régimen solo valen para él. -/
theorem losNumerosSoloValenParaElRegimenDeImportacion :
    sirvenParaOtrosFinesLosNumerosDelRegimen = false := rfl

/-- [LIVA 66.4.º] [LIVA 163 septvicies.Uno.b)] Exención de la importación de los bienes cuyo IVA se
declara por el régimen de importación: se exige que el impuesto se declare por el régimen y que se aporte
a la Aduana el número de identificación asignado, a más tardar al presentar la declaración aduanera de
importación. -/
def importacionExenta (seDeclaraPorElRegimen numeroAportadoEnLaAduana : Bool) : Bool :=
  seDeclaraPorElRegimen && numeroAportadoEnLaAduana

/-- [LIVA 66.4.º] Con el régimen y el número aportado, la importación está exenta. -/
theorem laImportacionEstaExentaConRegimenYNumero : importacionExenta true true = true := rfl

/-- [LIVA 66.4.º] Sin aportar el número a la Aduana no hay exención, aunque el IVA se declare por el
régimen. -/
theorem sinNumeroEnLaAduanaNoHayExencion : importacionExenta true false = false := rfl

/-- [LIVA 66.4.º] Sin acogerse al régimen tampoco hay exención. -/
theorem sinRegimenNoHayExencion : importacionExenta false true = false := rfl

/-- [LIVA 66.4.º] La exención exige las dos condiciones a la vez. -/
theorem laExencionExigeRegimenYNumero (a b : Bool) :
    importacionExenta a b = true → a = true ∧ b = true := by
  intro h
  unfold importacionExenta at h
  exact Bool.and_eq_true_iff.mp h

/-- [LIVA 163 septvicies.Uno.e)] El registro del régimen de importación se conserva también diez años. -/
theorem elRegistroDelRegimenDeImportacionSeConservaDiezAnios (anio : Nat) :
    debeConservarseEn anio (anio + 10) = true :=
  elRegistroSeConservaDiezAnios anio

/-! ### Deducción y devolución en el régimen de importación (art. 163 octovicies) -/

/-- [LIVA 163 octovicies.Uno] Los acogidos al régimen de importación no deducen en la declaración del
régimen. -/
def seDeduceEnLaDeclaracionDelRegimenDeImportacion : Bool := false

/-- [LIVA 163 octovicies.Uno] Sin deducción en la declaración del régimen de importación. -/
theorem enLaDeclaracionDelRegimenDeImportacionNoSeDeduce :
    seDeduceEnLaDeclaracionDelRegimenDeImportacion = false := rfl

/-- [LIVA 163 octovicies.Uno] [LIVA 163 octovicies.Dos] Las tres secciones coinciden en que no se deduce
en la declaración del régimen. -/
theorem lasTresSeccionesProhibenLaDeduccionEnLaDeclaracion :
    seDeduceEnLaDeclaracionDelRegimen = false ∧
      seDeduceEnLaDeclaracionDelRegimenDeLaUnion = false ∧
        seDeduceEnLaDeclaracionDelRegimenDeImportacion = false :=
  ⟨rfl, rfl, rfl⟩

/-- [LIVA 163 octovicies.Dos] Vía de devolución de las cuotas soportadas cuando España es el Estado miembro
de consumo: art. 119 para los establecidos en otro Estado miembro o en Canarias, Ceuta o Melilla, art. 119
bis para los no establecidos en la Comunidad y ninguna para los establecidos en el territorio de aplicación
del impuesto. -/
def viaDeDevolucionDelRegimenDeImportacion (s : SujetoDeLaDevolucion) : Option ViaDeDevolucion :=
  viaDeDevolucionDelRegimenDeLaUnion s

/-- [LIVA 163 octovicies.Dos] El régimen de importación comparte la vía de devolución del régimen de la
Unión. -/
theorem elRegimenDeImportacionComparteLaViaDeDevolucion (s : SujetoDeLaDevolucion) :
    viaDeDevolucionDelRegimenDeImportacion s = viaDeDevolucionDelRegimenDeLaUnion s := rfl

/-- [LIVA 163 octovicies.Tres] También en el régimen de importación las cuotas soportadas en el territorio
de aplicación del impuesto se deducen por las declaraciones ordinarias cuando se realizan allí otras
operaciones. -/
theorem elRegimenDeImportacionDeduceEnLasOrdinarias :
    deduceEnLasDeclaracionesOrdinarias true = true := rfl

/-! ## Capítulo XII. Régimen especial de declaración anual para pequeños empresarios y profesionales
(arts. 163 novovicies a 163 duotricies), con efectos desde el 1 de enero de 2027 -/

/-! ### Requisitos subjetivos (art. 163 novovicies) -/

/-- [LIVA 163 novovicies.Uno] [LIVA 163 tricies.Dos.6.º] Umbral de volumen de operaciones del año
natural anterior: **85.000 euros**. -/
def umbralVolumenDeOperacionesDelRegimenAnual : Centimos := euros 85000

/-- [LIVA 163 novovicies.Uno] Forma jurídica del sujeto que puede aplicar el régimen. -/
inductive FormaDelSujeto where
  /-- Persona física. -/
  | personaFisica
  /-- Entidad en régimen de atribución de rentas en el Impuesto sobre la Renta de las Personas
  Físicas. -/
  | entidadEnAtribucionDeRentasEnIrpf
  /-- Cualquier otra entidad, incluidas las sociedades mercantiles. -/
  | otraEntidad
  deriving Repr, DecidableEq

/-- [LIVA 163 novovicies.Uno] Datos subjetivos del posible acogido al régimen de declaración anual. -/
structure SujetoDelRegimenAnual where
  /-- Forma jurídica del sujeto. -/
  forma : FormaDelSujeto := .personaFisica
  /-- En las entidades en atribución de rentas, todos los socios, herederos, comuneros o partícipes son
  personas físicas. -/
  todosLosSociosHerederosOComunerosSonPersonasFisicas : Bool := false
  /-- Volumen de operaciones del año natural anterior. -/
  volumenDelAnioAnterior : Centimos := 0
  /-- Inició la actividad en el año natural anterior. -/
  inicioDeActividadEnElAnioAnterior : Bool := false
  /-- Meses de actividad en el año natural anterior. -/
  mesesDeActividadEnElAnioAnterior : Nat := 12
  /-- Días de actividad en el año natural anterior. -/
  diasDeActividadEnElAnioAnterior : Nat := 365
  /-- Empieza la actividad en el año natural en curso, sin haberla iniciado antes. -/
  empiezaLaActividadEnElAnioEnCurso : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 novovicies.Uno] ¿Cumple el sujeto la forma subjetiva exigida? Las personas físicas siempre;
las entidades en atribución de rentas solo si todos sus socios, herederos, comuneros o partícipes son
personas físicas; las demás entidades nunca. -/
def cumpleLaFormaSubjetiva (s : SujetoDelRegimenAnual) : Bool :=
  match s.forma with
  | .personaFisica => true
  | .entidadEnAtribucionDeRentasEnIrpf => s.todosLosSociosHerederosOComunerosSonPersonasFisicas
  | .otraEntidad => false

/-- [LIVA 163 novovicies.Uno] Las sociedades mercantiles no pueden aplicar el régimen: no son personas
físicas ni entidades en régimen de atribución de rentas en el IRPF. -/
theorem lasSociedadesNoPuedenAplicarElRegimen :
    cumpleLaFormaSubjetiva { forma := .otraEntidad } = false := rfl

/-- [LIVA 163 novovicies.Uno] La entidad en atribución de rentas con algún socio que no es persona física
tampoco. -/
theorem laEntidadEnAtribucionConSociosQueNoSonPersonasFisicasNoPuede :
    cumpleLaFormaSubjetiva { forma := .entidadEnAtribucionDeRentasEnIrpf } = false := rfl

/-- [LIVA 163 novovicies.Uno] La entidad en atribución de rentas con todos sus socios personas físicas sí
puede. -/
theorem laEntidadEnAtribucionConSociosPersonasFisicasSiPuede :
    cumpleLaFormaSubjetiva
      { forma := .entidadEnAtribucionDeRentasEnIrpf,
        todosLosSociosHerederosOComunerosSonPersonasFisicas := true } = true := rfl

/-- [LIVA 163 novovicies.Uno] La persona física cumple la forma subjetiva. -/
theorem laPersonaFisicaCumpleLaFormaSubjetiva : cumpleLaFormaSubjetiva {} = true := rfl

example : cumpleLaFormaSubjetiva { forma := .personaFisica } = true := by decide
example : cumpleLaFormaSubjetiva { forma := .otraEntidad } = false := by decide

/-- [LIVA 163 novovicies.Dos] Elevación al año del volumen del año de inicio por meses de actividad. -/
def elevarAlAnioPorMeses (volumen : Centimos) (meses : Nat) : Centimos :=
  if meses = 0 then 0 else volumen * 12 / meses

/-- [LIVA 163 novovicies.Dos] Elevación al año del volumen del año de inicio por días de actividad. -/
def elevarAlAnioPorDias (volumen : Centimos) (dias : Nat) : Centimos :=
  if dias = 0 then 0 else volumen * 365 / dias

/-- [LIVA 163 novovicies.Dos] Volumen de operaciones que se compara con el umbral: el del año anterior,
elevado al año si la actividad se inició ese año. -/
def volumenElevadoAlAnio (c : Criterios) (s : SujetoDelRegimenAnual) : Centimos :=
  if s.inicioDeActividadEnElAnioAnterior then
    (if c.laElevacionAlAnioUsaMesesYNoDias then
      elevarAlAnioPorMeses s.volumenDelAnioAnterior s.mesesDeActividadEnElAnioAnterior
     else elevarAlAnioPorDias s.volumenDelAnioAnterior s.diasDeActividadEnElAnioAnterior)
  else s.volumenDelAnioAnterior

/-- [LIVA 163 novovicies.Tres] ¿Alcanza al sujeto el apartado tres, que permite aplicar el régimen en el
año natural en curso? -/
def leAlcanzaElApartadoTres (c : Criterios) (s : SujetoDelRegimenAnual) : Bool :=
  !s.inicioDeActividadEnElAnioAnterior &&
    (s.empiezaLaActividadEnElAnioEnCurso || !c.elApartadoTresSoloAlcanzaAQuienEmpiezaEnElAnioEnCurso)

/-- [LIVA 163 novovicies] ¿Cumple el sujeto los requisitos subjetivos del artículo? -/
def cumpleLosRequisitosSubjetivosDelRegimenAnual (c : Criterios) (s : SujetoDelRegimenAnual) : Bool :=
  cumpleLaFormaSubjetiva s &&
    if leAlcanzaElApartadoTres c s then true
    else decide (volumenElevadoAlAnio c s ≤ umbralVolumenDeOperacionesDelRegimenAnual)

/-- [LIVA 163 novovicies.Uno] Con 85.000 euros de volumen en el año anterior se cumple el umbral: el
precepto exige que no se haya «superado» esa cifra. -/
theorem elVolumenDeOchentaYCincoMilEurosCumpleElUmbral :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
      { volumenDelAnioAnterior := euros 85000 } = true := by decide

/-- [LIVA 163 novovicies.Uno] Con 85.001 euros ya se ha superado el umbral y no se cumplen los
requisitos. -/
theorem elVolumenDeOchentaYCincoMilYUnEurosNoCumpleElUmbral :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
      { volumenDelAnioAnterior := 8500100 } = false := by decide

/-- [LIVA 163 novovicies.Dos] Si la actividad se inició el año anterior, el volumen se eleva al año y por
ello puede superarse el umbral aunque el volumen efectivo no llegue a 85.000 euros. -/
theorem elInicioDeActividadObligaAElevarElVolumenAlAnio :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
      { volumenDelAnioAnterior := euros 50000, inicioDeActividadEnElAnioAnterior := true,
        mesesDeActividadEnElAnioAnterior := 6 } = false := by decide

/-- [LIVA 163 novovicies.Dos] Elevar al año con doce meses de actividad no altera el volumen. -/
theorem elevarAlAnioPorMesesConDoceMeses (volumen : Centimos) :
    elevarAlAnioPorMeses volumen 12 = volumen := by
  unfold elevarAlAnioPorMeses
  rw [ite_eq_right (by decide : ¬ 12 = 0)]
  exact Nat.mul_div_left volumen (by decide : 0 < 12)

/-- [LIVA 163 novovicies.Dos] Elevar al año un volumen obtenido en menos de doce meses nunca lo reduce. -/
theorem elevarAlAnioPorMesesNoReduce (volumen : Centimos) (meses : Nat) (h0 : 0 < meses)
    (h : meses ≤ 12) : volumen ≤ elevarAlAnioPorMeses volumen meses := by
  unfold elevarAlAnioPorMeses
  rw [ite_eq_right (by omega : ¬ meses = 0)]
  calc volumen = volumen * meses / meses := (Nat.mul_div_left volumen h0).symm
    _ ≤ volumen * 12 / meses := Nat.div_le_div_right (Nat.mul_le_mul_left volumen h)

/-- [LIVA 163 novovicies.Dos] La elevación al año por meses y por días da resultados distintos y el
criterio decide cuál se aplica: con 42.300 euros en seis meses, por meses se elevan a 84.600 y el sujeto
entra en el régimen; por días (181) se elevan a 85.301 y queda fuera. -/
theorem laElevacionPorMesesODiasCambiaElResultado :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
        { volumenDelAnioAnterior := euros 42300, inicioDeActividadEnElAnioAnterior := true,
          mesesDeActividadEnElAnioAnterior := 6, diasDeActividadEnElAnioAnterior := 181 } = true ∧
      cumpleLosRequisitosSubjetivosDelRegimenAnual { laElevacionAlAnioUsaMesesYNoDias := false }
        { volumenDelAnioAnterior := euros 42300, inicioDeActividadEnElAnioAnterior := true,
          mesesDeActividadEnElAnioAnterior := 6, diasDeActividadEnElAnioAnterior := 181 } = false := by
  constructor <;> decide

/-- [LIVA 163 novovicies.Tres] Quien empieza la actividad en el año en curso puede aplicar el régimen sin
que se le compare con el umbral del año anterior. -/
theorem quienEmpiezaEnElAnioEnCursoPuedeAplicarlo :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
      { volumenDelAnioAnterior := 0, empiezaLaActividadEnElAnioEnCurso := true } = true := by decide

/-- [LIVA 163 novovicies.Tres] Con la lectura literal del apartado tres, también el que ya venía ejerciendo
—y supera el umbral— podría aplicar el régimen. -/
theorem conLaLecturaLiteralElVeteranoTambienPodria :
    cumpleLosRequisitosSubjetivosDelRegimenAnual
      { elApartadoTresSoloAlcanzaAQuienEmpiezaEnElAnioEnCurso := false }
      { volumenDelAnioAnterior := euros 200000 } = true := by decide

/-- [LIVA 163 novovicies.Uno] Con la lectura adoptada, el que ya venía ejerciendo y supera 85.000 euros
queda fuera. -/
theorem elVeteranoQueSuperaElUmbralQuedaFuera :
    cumpleLosRequisitosSubjetivosDelRegimenAnual {}
      { volumenDelAnioAnterior := euros 200000 } = false := by decide

example : cumpleLosRequisitosSubjetivosDelRegimenAnual {} {} = true := by decide
example : cumpleLosRequisitosSubjetivosDelRegimenAnual {}
    { forma := .entidadEnAtribucionDeRentasEnIrpf,
      todosLosSociosHerederosOComunerosSonPersonasFisicas := true } = true := by decide

/-! ### Condiciones de la aplicación (art. 163 tricies) -/

/-- [LIVA 163 tricies.Uno] La opción por el régimen se entiende prorrogada salvo renuncia. -/
def seAplicaElRegimenAnual (opto renuncio : Bool) : Bool :=
  opto && !renuncio

/-- [LIVA 163 tricies.Uno] Quien optó sigue en el régimen mientras no renuncie. -/
theorem laOpcionSeEntiendeProrrogadaSalvoRenuncia : seAplicaElRegimenAnual true false = true := rfl

/-- [LIVA 163 tricies.Uno] La renuncia impide seguir aplicando el régimen. -/
theorem laRenunciaImpideAplicarElRegimen : seAplicaElRegimenAnual true true = false := rfl

/-- [LIVA 163 tricies.Uno] Sin opción no se aplica el régimen. -/
theorem sinOpcionNoSeAplicaElRegimen : seAplicaElRegimenAnual false false = false := rfl

/-- [LIVA 163 tricies.Uno] Validez mínima de la renuncia: **tres años**. -/
def aniosDeValidezDeLaRenuncia : Nat := 3

/-- [LIVA 163 tricies.Uno] Último año natural de la renuncia: el de la renuncia y los dos siguientes. -/
def ultimoAnioDeLaRenuncia (anioRenuncia : Nat) : Nat :=
  anioRenuncia + 2

/-- [LIVA 163 tricies.Uno] ¿Sigue vigente la renuncia en el año `anioConsulta`? -/
def laRenunciaSigueVigente (anioRenuncia anioConsulta : Nat) : Bool :=
  decide (anioConsulta ≤ ultimoAnioDeLaRenuncia anioRenuncia)

/-- [LIVA 163 tricies.Uno] La renuncia vale tres años naturales como mínimo. -/
theorem laRenunciaValeTresAniosNaturales (anio : Nat) :
    laRenunciaSigueVigente anio (anio + 2) = true := by
  unfold laRenunciaSigueVigente ultimoAnioDeLaRenuncia
  exact decide_eq_true (by omega)

/-- [LIVA 163 tricies.Uno] Al cuarto año la renuncia ya no vincula. -/
theorem laRenunciaNoValeAlCuartoAnio (anio : Nat) :
    laRenunciaSigueVigente anio (anio + 3) = false := by
  unfold laRenunciaSigueVigente ultimoAnioDeLaRenuncia
  exact decide_eq_false (by omega)

example : laRenunciaSigueVigente 2027 2029 = true := by decide
example : laRenunciaSigueVigente 2027 2030 = false := by decide

/-- [LIVA 163 tricies.Uno] Régimen aplicable tras la renuncia o la exclusión. -/
inductive RegimenAplicable where
  /-- El propio régimen especial de declaración anual. -/
  | declaracionAnual
  /-- El régimen general del Impuesto. -/
  | regimenGeneral
  /-- Otro régimen especial del Título IX. -/
  | otroRegimenEspecial
  deriving Repr, DecidableEq

/-- [LIVA 163 tricies.Uno] La renuncia o exclusión determina el régimen general salvo que resulte de
aplicación otro régimen especial. -/
def regimenAplicableTrasLaSalida (hayOtroRegimenEspecial : Bool) : RegimenAplicable :=
  if hayOtroRegimenEspecial then .otroRegimenEspecial else .regimenGeneral

/-- [LIVA 163 tricies.Uno] Tras la renuncia o exclusión rige el régimen general si no hay otro régimen
especial. -/
theorem trasLaSalidaRigeElRegimenGeneral : regimenAplicableTrasLaSalida false = .regimenGeneral :=
  ite_eq_right (by decide)

/-- [LIVA 163 tricies.Uno] Si hay otro régimen especial, es él el aplicable. -/
theorem conOtroRegimenEspecialNoRigeElGeneral :
    regimenAplicableTrasLaSalida true = .otroRegimenEspecial :=
  ite_eq_left rfl

/-- [LIVA 163 tricies.Uno] Año natural en que producen efectos la renuncia y la exclusión: el siguiente. -/
def anioDeEfectosDeLaSalida (anio : Nat) : Nat :=
  anio + 1

/-- [LIVA 163 tricies.Uno] Los efectos son para el año natural siguiente. -/
theorem losEfectosDeLaSalidaSonDelAnioSiguiente (anio : Nat) :
    anioDeEfectosDeLaSalida anio = anio + 1 := rfl

/-- [LIVA 163 tricies.Uno] La renuncia no despliega efectos en el mismo año en que se presenta. -/
theorem laRenunciaNoRigeElMismoAnio (anio : Nat) : anioDeEfectosDeLaSalida anio ≠ anio := by
  unfold anioDeEfectosDeLaSalida
  omega

/-- [LIVA 163 tricies.Dos] Incompatibilidades del régimen de declaración anual, números 1.º a 6.º. -/
structure IncompatibilidadesDelRegimenAnual where
  /-- 1.º Está acogido al régimen simplificado. -/
  acogidoAlRegimenSimplificado : Bool := false
  /-- 2.º Está acogido al régimen especial del grupo de entidades. -/
  acogidoAlRegimenDelGrupoDeEntidades : Bool := false
  /-- 3.º Está acogido al régimen especial del criterio de caja. -/
  acogidoAlRegimenDelCriterioDeCaja : Bool := false
  /-- 4.º Su período de liquidación coincide con el mes natural conforme al art. 71.3 del Reglamento del
  Impuesto. -/
  periodoDeLiquidacionMensualDelArt71_3 : Bool := false
  /-- 4.º Ese período mensual deriva exclusivamente del art. 30 del Reglamento (registro de devolución
  mensual). -/
  liquidacionMensualSoloPorElArt30DelReglamento : Bool := false
  /-- 5.º Está acogido al sistema de cuenta corriente en materia tributaria de los arts. 138 a 143 del
  Reglamento General de las actuaciones y los procedimientos de gestión e inspección tributaria. -/
  acogidoAlSistemaDeCuentaCorrienteTributaria : Bool := false
  /-- 6.º Volumen de operaciones del año inmediato anterior por el total de sus actividades. -/
  volumenDelAnioInmediatoAnterior : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 163 tricies.Dos] ¿Concurre alguna de las seis incompatibilidades que impiden optar por el
régimen? La del número 4.º no opera si la liquidación mensual deriva exclusivamente del art. 30 del
Reglamento. -/
def impideOptarPorElRegimenAnual (i : IncompatibilidadesDelRegimenAnual) : Bool :=
  i.acogidoAlRegimenSimplificado || i.acogidoAlRegimenDelGrupoDeEntidades ||
    i.acogidoAlRegimenDelCriterioDeCaja ||
      (i.periodoDeLiquidacionMensualDelArt71_3 && !i.liquidacionMensualSoloPorElArt30DelReglamento) ||
        i.acogidoAlSistemaDeCuentaCorrienteTributaria ||
          decide (umbralVolumenDeOperacionesDelRegimenAnual < i.volumenDelAnioInmediatoAnterior)

/-- [LIVA 163 tricies.Dos.1.º] El régimen simplificado es incompatible. -/
theorem elRegimenSimplificadoImpideOptar :
    impideOptarPorElRegimenAnual { acogidoAlRegimenSimplificado := true } = true := rfl

/-- [LIVA 163 tricies.Dos.2.º] El régimen del grupo de entidades es incompatible. -/
theorem elGrupoDeEntidadesImpideOptar :
    impideOptarPorElRegimenAnual { acogidoAlRegimenDelGrupoDeEntidades := true } = true := rfl

/-- [LIVA 163 tricies.Dos.3.º] El criterio de caja es incompatible. -/
theorem elCriterioDeCajaImpideOptar :
    impideOptarPorElRegimenAnual { acogidoAlRegimenDelCriterioDeCaja := true } = true := rfl

/-- [LIVA 163 tricies.Dos.5.º] El sistema de cuenta corriente en materia tributaria es incompatible. -/
theorem laCuentaCorrienteTributariaImpideOptar :
    impideOptarPorElRegimenAnual { acogidoAlSistemaDeCuentaCorrienteTributaria := true } = true := rfl

/-- [LIVA 163 tricies.Dos.4.º] La liquidación mensual del art. 71.3 del Reglamento impide optar cuando no
deriva exclusivamente del art. 30. -/
theorem laLiquidacionMensualImpideOptar :
    impideOptarPorElRegimenAnual { periodoDeLiquidacionMensualDelArt71_3 := true } = true := rfl

/-- [LIVA 163 tricies.Dos.4.º] Pero si deriva exclusivamente del art. 30 del Reglamento, la
incompatibilidad no opera: el precepto exceptúa ese supuesto. -/
theorem laLiquidacionMensualDelArt30NoImpideOptar :
    impideOptarPorElRegimenAnual
      { periodoDeLiquidacionMensualDelArt71_3 := true,
        liquidacionMensualSoloPorElArt30DelReglamento := true } = false := rfl

/-- [LIVA 163 tricies.Dos.4.º] La opción en ese supuesto del art. 30 determina la baja en el registro de
devolución mensual. -/
def produceBajaEnElRegistroDeDevolucionMensual (i : IncompatibilidadesDelRegimenAnual) : Bool :=
  i.periodoDeLiquidacionMensualDelArt71_3 && i.liquidacionMensualSoloPorElArt30DelReglamento

/-- [LIVA 163 tricies.Dos.4.º] Con la liquidación mensual del art. 30, la opción da de baja en el
registro. -/
theorem laOpcionDelArt30DaDeBajaEnElRegistro :
    produceBajaEnElRegistroDeDevolucionMensual
      { periodoDeLiquidacionMensualDelArt71_3 := true,
        liquidacionMensualSoloPorElArt30DelReglamento := true } = true := rfl

/-- [LIVA 163 tricies.Dos.6.º] Superar los 85.000 euros de volumen en el año inmediato anterior impide
optar. -/
theorem elVolumenSuperiorAlUmbralImpideOptar :
    impideOptarPorElRegimenAnual { volumenDelAnioInmediatoAnterior := euros 90000 } = true := by decide

/-- [LIVA 163 tricies.Dos.6.º] Con 85.000 euros exactos no se supera el umbral y no hay incompatibilidad. -/
theorem elVolumenDeOchentaYCincoMilEurosNoImpideOptar :
    impideOptarPorElRegimenAnual { volumenDelAnioInmediatoAnterior := euros 85000 } = false := by decide

/-- [LIVA 163 tricies.Tres] ¿Queda excluido del régimen quien supera los 85.000 euros de volumen en el año
inmediato anterior? -/
def quedaExcluidoPorVolumen (volumen : Centimos) : Bool :=
  decide (umbralVolumenDeOperacionesDelRegimenAnual < volumen)

/-- [LIVA 163 tricies.Dos.6.º] [LIVA 163 tricies.Tres] El número 6.º del apartado dos y la causa de
exclusión del apartado tres comparten umbral y año de referencia: superar los 85.000 euros del año
inmediato anterior. -/
theorem elUmbralDeLaIncompatibilidadCoincideConElDeLaExclusion (volumen : Centimos) :
    impideOptarPorElRegimenAnual { volumenDelAnioInmediatoAnterior := volumen } =
      quedaExcluidoPorVolumen volumen := rfl

/-- [LIVA 163 tricies.Tres] Superar los 85.000 euros excluye del régimen. -/
theorem superarLosOchentaYCincoMilEurosExcluye : quedaExcluidoPorVolumen (euros 90000) = true := by
  decide

/-- [LIVA 163 tricies.Tres] No superarlos no excluye. -/
theorem noSuperarLosOchentaYCincoMilEurosNoExcluye :
    quedaExcluidoPorVolumen (euros 85000) = false := by decide

/-- [LIVA 163 tricies.Dos.6.º] [LIVA 163 tricies.Tres] «Los efectos de esta causa de exclusión tendrán lugar
en el año inmediato posterior a aquel en que se produzca»: superado el umbral, la exclusión se ancla al
volumen del año inmediato anterior —que además impide volver a optar por el régimen— y despliega sus efectos
en el año siguiente, de modo que el año en que el volumen se supera el régimen se aplica todavía. -/
theorem laExclusionPorVolumenRigeElAnioSiguiente (volumen : Centimos) (anio : Nat)
    (h : quedaExcluidoPorVolumen volumen = true) :
    anioDeEfectosDeLaSalida anio = anio + 1 ∧
      impideOptarPorElRegimenAnual { volumenDelAnioInmediatoAnterior := volumen } = true := by
  refine ⟨rfl, ?_⟩
  rw [elUmbralDeLaIncompatibilidadCoincideConElDeLaExclusion]
  exact h

example : quedaExcluidoPorVolumen (euros 85001) = true := by decide
example : quedaExcluidoPorVolumen (euros 10000) = false := by decide

/-- [LIVA 163 tricies.Uno] ¿Puede un sujeto aplicar el régimen de declaración anual? Hacen falta los
requisitos subjetivos del art. 163 novovicies, que no concurra ninguna de las seis incompatibilidades y
que haya optado sin renunciar. -/
def puedeAplicarElRegimenAnual (c : Criterios) (s : SujetoDelRegimenAnual)
    (i : IncompatibilidadesDelRegimenAnual) (haOptado renuncio : Bool) : Bool :=
  cumpleLosRequisitosSubjetivosDelRegimenAnual c s && !impideOptarPorElRegimenAnual i &&
    seAplicaElRegimenAnual haOptado renuncio

/-- [LIVA 163 tricies.Uno] Con los requisitos subjetivos, sin incompatibilidades y con opción vigente se
puede aplicar el régimen. -/
theorem conLosRequisitosYLaOpcionSeAplicaElRegimen :
    puedeAplicarElRegimenAnual {} {} {} true false = true := by decide

/-- [LIVA 163 tricies.Dos.1.º] El acogido al régimen simplificado no puede aplicar el de declaración anual,
aunque cumpla los requisitos y haya optado. -/
theorem elAcogidoAlSimplificadoNoPuedeAplicarElAnual :
    puedeAplicarElRegimenAnual {} {} { acogidoAlRegimenSimplificado := true } true false = false := by
  decide

/-- [LIVA 163 tricies.Uno] La renuncia impide aplicar el régimen aunque se cumplan los requisitos y no haya
incompatibilidades. -/
theorem laRenunciaImpideAplicarElRegimenAnual :
    puedeAplicarElRegimenAnual {} {} {} true true = false := by decide

/-- [LIVA 163 novovicies.Uno] Una sociedad mercantil no puede aplicar el régimen aunque haya optado y no
incurra en incompatibilidad alguna. -/
theorem laSociedadMercantilNoPuedeAplicarElRegimenAnual :
    puedeAplicarElRegimenAnual {} { forma := .otraEntidad } {} true false = false := by decide

/-- [LIVA 163 tricies.Uno] Basta con que falle uno de los tres requisitos para que el régimen no se aplique. -/
theorem bastaUnFalloParaNoAplicarElRegimen (c : Criterios) (s : SujetoDelRegimenAnual)
    (i : IncompatibilidadesDelRegimenAnual) (haOptado renuncio : Bool)
    (h : cumpleLosRequisitosSubjetivosDelRegimenAnual c s = false) :
    puedeAplicarElRegimenAnual c s i haOptado renuncio = false := by
  unfold puedeAplicarElRegimenAnual
  rw [h]
  rfl

/-! ### Requisitos objetivos y operaciones cubiertas (art. 163 untricies)

Observación: el apartado uno extiende el régimen a **todas** las operaciones realizadas en el territorio
de aplicación del impuesto, y el apartado dos exceptúa dos grupos. Fricción: el apartado dos excluye «las
operaciones acogidas a cualquiera de los demás regímenes especiales» y, en el mismo número, salva tres de
ellos (bienes usados, oro de inversión y agencias de viajes), de modo que el término «demás regímenes
especiales» no cubre el mismo conjunto en el número 1.º que en la enumeración del art. 120.Uno.
Caso: una entrega de un bien usado acogida al régimen especial de bienes usados queda dentro del régimen
de declaración anual; la misma entrega acogida al régimen simplificado queda fuera.
Fuente: art. 163 untricies.Uno y Dos.1.º LIVA (BOE-A-1992-28740). -/

/-- [LIVA 163 untricies.Dos] Régimen bajo el que se realiza cada operación, a efectos de su inclusión en
el régimen de declaración anual. -/
inductive RegimenDeLaOperacion where
  /-- Régimen general del Impuesto. -/
  | regimenGeneral
  /-- Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de colección. -/
  | bienesUsados
  /-- Régimen especial del oro de inversión. -/
  | oroDeInversion
  /-- Régimen especial de las agencias de viajes. -/
  | agenciasDeViajes
  /-- Cualquier otro régimen especial, como el simplificado, el del grupo de entidades o el del criterio
  de caja. -/
  | otroRegimenEspecial
  /-- Importación o operación asimilada a la importación. -/
  | importacion
  deriving Repr, DecidableEq

/-- [LIVA 163 untricies.Dos] ¿Queda la operación dentro del régimen de declaración anual? Se excluyen las
acogidas a otros regímenes especiales —salvo bienes usados, oro de inversión y agencias de viajes— y las
importaciones y operaciones asimiladas. -/
def RegimenDeLaOperacion.estaDentroDelRegimenAnual : RegimenDeLaOperacion → Bool
  | .regimenGeneral => true
  | .bienesUsados => true
  | .oroDeInversion => true
  | .agenciasDeViajes => true
  | .otroRegimenEspecial => false
  | .importacion => false

/-- [LIVA 163 untricies.Dos.2.º] Las importaciones y las operaciones asimiladas quedan fuera del régimen. -/
theorem lasImportacionesQuedanFuera :
    RegimenDeLaOperacion.importacion.estaDentroDelRegimenAnual = false := rfl

/-- [LIVA 163 untricies.Dos.1.º] Los bienes usados quedan dentro, aunque sean un régimen especial. -/
theorem losBienesUsadosQuedanDentro :
    RegimenDeLaOperacion.bienesUsados.estaDentroDelRegimenAnual = true := rfl

/-- [LIVA 163 untricies.Dos.1.º] El oro de inversión queda dentro. -/
theorem elOroDeInversionQuedaDentro :
    RegimenDeLaOperacion.oroDeInversion.estaDentroDelRegimenAnual = true := rfl

/-- [LIVA 163 untricies.Dos.1.º] Las agencias de viajes quedan dentro. -/
theorem lasAgenciasDeViajesQuedanDentro :
    RegimenDeLaOperacion.agenciasDeViajes.estaDentroDelRegimenAnual = true := rfl

/-- [LIVA 163 untricies.Dos.1.º] Los demás regímenes especiales quedan fuera. -/
theorem losDemasRegimenesEspecialesQuedanFuera :
    RegimenDeLaOperacion.otroRegimenEspecial.estaDentroDelRegimenAnual = false := rfl

/-- [LIVA 163 untricies.Dos.1.º] Solo cuatro regímenes de operación quedan dentro del régimen de
declaración anual. -/
theorem soloCuatroRegimenesDeOperacionQuedanDentro (r : RegimenDeLaOperacion)
    (h : r.estaDentroDelRegimenAnual = true) :
    r = .regimenGeneral ∨ r = .bienesUsados ∨ r = .oroDeInversion ∨ r = .agenciasDeViajes := by
  cases r <;> simp_all [RegimenDeLaOperacion.estaDentroDelRegimenAnual]

example : RegimenDeLaOperacion.importacion.estaDentroDelRegimenAnual = false := by decide
example : RegimenDeLaOperacion.regimenGeneral.estaDentroDelRegimenAnual = true := by decide

/-- [LIVA 163 untricies.Uno] ¿Queda una operación sujeta al régimen especial de declaración anual? Hace
falta cumplir los requisitos subjetivos, haber optado, que la operación se entienda realizada en el
territorio de aplicación del impuesto y que no esté excluida por el apartado dos. -/
def seAplicaElRegimenAnualALaOperacion (requisitosSubjetivosCumplidos haOptado operacionEnElTai : Bool)
    (regimen : RegimenDeLaOperacion) : Bool :=
  requisitosSubjetivosCumplidos && haOptado && operacionEnElTai && regimen.estaDentroDelRegimenAnual

/-- [LIVA 163 untricies.Uno] Una importación no se acoge al régimen de declaración anual. -/
theorem unaImportacionNoSeAcogeAlRegimenAnual :
    seAplicaElRegimenAnualALaOperacion true true true .importacion = false := rfl

/-- [LIVA 163 untricies.Uno] Una operación realizada fuera del territorio de aplicación del impuesto no se
acoge. -/
theorem unaOperacionFueraDelTaiNoSeAcoge :
    seAplicaElRegimenAnualALaOperacion true true false .regimenGeneral = false := rfl

/-- [LIVA 163 tricies.Uno] Sin haber optado por el régimen no se acoge ninguna operación. -/
theorem sinOpcionNoSeAcogeNingunaOperacion :
    seAplicaElRegimenAnualALaOperacion true false true .regimenGeneral = false := rfl

/-- [LIVA 163 untricies.Uno] Una operación del régimen general realizada en el territorio de aplicación
del impuesto por un sujeto que cumple los requisitos y ha optado sí se acoge. -/
theorem laOperacionDelRegimenGeneralSiSeAcoge :
    seAplicaElRegimenAnualALaOperacion true true true .regimenGeneral = true := rfl

/-- [LIVA 163 untricies.Uno] El régimen «se referirá a todas las operaciones realizadas por el empresario
o profesional, sin perjuicio de lo establecido en el apartado siguiente»: no cabe acogerse solo a una
parte de ellas. -/
theorem elRegimenAnualNoAdmiteAcogerseSoloAUnaParte (r : RegimenDeLaOperacion)
    (h : r.estaDentroDelRegimenAnual = true) :
    seAplicaElRegimenAnualALaOperacion true true true r = true := by
  unfold seAplicaElRegimenAnualALaOperacion
  rw [h]
  rfl

/-! ### Contenido del régimen (art. 163 duotricies) -/

/-- [LIVA 163 duotricies.Uno] Número de períodos de liquidación de los acogidos en un año natural: uno. -/
def periodosDeLiquidacionAlAnio : Nat := 1

/-- [LIVA 163 duotricies.Uno] Meses de cada período de liquidación: doce. -/
def mesesDelPeriodoDeLiquidacion : Nat := 12

/-- [LIVA 163 duotricies.Uno] El período de liquidación coincide con el año natural: un solo período de
doce meses. -/
theorem elPeriodoDeLiquidacionEsElAnioNatural :
    periodosDeLiquidacionAlAnio * mesesDelPeriodoDeLiquidacion = 12 := rfl

/-- [LIVA 163 duotricies.Uno] Frente al período anual, los regímenes de ventanilla única tienen cuatro o
doce períodos: el de declaración anual es el único que liquida una sola vez al año. -/
theorem elRegimenAnualLiquidaUnaSolaVez (r : RegimenVentanillaUnica) :
    periodosDeLiquidacionAlAnio < r.declaracionesAlAnio := by
  cases r <;> decide

/-- [LIVA 163 duotricies.Dos] Meses en que se efectúan los tres pagos a cuenta: abril, julio y octubre. -/
def mesesDeLosPagosACuenta : List Nat := [4, 7, 10]

/-- [LIVA 163 duotricies.Dos] Número de pagos a cuenta de cada año natural: tres. -/
def numeroDePagosACuenta : Nat := 3

/-- [LIVA 163 duotricies.Dos] Los pagos a cuenta son tres al año. -/
theorem hayTresPagosACuenta : numeroDePagosACuenta = 3 := rfl

/-- [LIVA 163 duotricies.Dos] Los pagos a cuenta se efectúan en abril, julio y octubre. -/
theorem losPagosACuentaSonEnAbrilJulioYOctubre : mesesDeLosPagosACuenta = [4, 7, 10] := rfl

/-- [LIVA 163 duotricies.Dos] La lista de meses de los pagos a cuenta tiene tres elementos. -/
theorem laListaDeMesesTieneTresElementos : mesesDeLosPagosACuenta.length = 3 := rfl

/-- [LIVA 163 duotricies.Dos] Importe de cada pago a cuenta: la cuarta parte de la cuota anual de
referencia; si esa cuota no es positiva, el pago es cero. -/
def pagoACuenta (cuotaAnualDeReferencia : Saldo) : Centimos :=
  if cuotaAnualDeReferencia ≤ 0 then 0 else cuotaAnualDeReferencia.toNat / 4

/-- [LIVA 163 duotricies.Dos] Pago a cuenta del período: cero en el año de inicio de la actividad acogida. -/
def pagoACuentaDelPeriodo (inicioDeLaActividadAcogida : Bool)
    (cuotaAnualDeReferencia : Saldo) : Centimos :=
  if inicioDeLaActividadAcogida then 0 else pagoACuenta cuotaAnualDeReferencia

/-- [LIVA 163 duotricies.Dos] Con una cuota anual de referencia de 1.000 euros el pago a cuenta es de 250. -/
theorem elPagoACuentaEsLaCuartaParte : pagoACuenta 100000 = 25000 := by decide

/-- [LIVA 163 duotricies.Dos] Si la cuota de referencia es cero, el pago a cuenta es cero. -/
theorem sinCuotaDeReferenciaNoHayPagoACuenta : pagoACuenta 0 = 0 := ite_eq_left (by decide)

/-- [LIVA 163 duotricies.Dos] Si la cuota de referencia no hubiera resultado positiva, el pago a cuenta es
cero: un resultado negativo no genera pago a cuenta. -/
theorem conCuotaDeReferenciaNegativaNoHayPagoACuenta : pagoACuenta (-250000) = 0 := by
  unfold pagoACuenta
  exact ite_eq_left (by decide)

/-- [LIVA 163 duotricies.Dos] En el año de inicio de la actividad acogida el pago a cuenta es cero. -/
theorem alIniciarLaActividadNoHayPagoACuenta :
    pagoACuentaDelPeriodo true 400000 = 0 := ite_eq_left rfl

/-- [LIVA 163 duotricies.Dos] Fuera del año de inicio, el pago a cuenta se calcula sobre la cuota de
referencia. -/
theorem fueraDelAnioDeInicioSeCalculaSobreLaReferencia :
    pagoACuentaDelPeriodo false 400000 = 100000 := by
  unfold pagoACuentaDelPeriodo
  rw [ite_eq_right (by decide)]
  decide

/-- [LIVA 163 duotricies.Dos] Los tres pagos a cuenta de un año no superan la cuota anual de referencia. -/
theorem losTresPagosNoSuperanLaCuotaAnual (cuota : Centimos) : (cuota / 4) * 3 ≤ cuota := by
  calc (cuota / 4) * 3 ≤ (cuota / 4) * 4 := Nat.mul_le_mul_left _ (by decide)
    _ ≤ cuota := Nat.div_mul_le_self cuota 4

/-- [LIVA 163 duotricies.Dos] Con una cuota anual de 1.000 euros los tres pagos suman 750 y dejan 250 a
ingresar con la declaración anual. -/
theorem losTresPagosDejanUnCuartoParaLaDeclaracionAnual :
    pagoACuenta 100000 * 3 = 75000 ∧ 100000 - pagoACuenta 100000 * 3 = 25000 := by decide

/-- [LIVA 163 duotricies.Dos] Cuota de referencia del primer año de aplicación: la suma de las cuotas de las
autoliquidaciones del conjunto del año natural inmediato anterior. -/
def cuotaDeReferenciaDelPrimerAnio (cuotasDelAnioAnterior : List Centimos) : Centimos :=
  cuotasDelAnioAnterior.sum

/-- [LIVA 163 duotricies.Dos] Pago a cuenta del primer año de aplicación, calculado sobre la suma de las
autoliquidaciones del año anterior. -/
def pagoACuentaDelPrimerAnio (cuotasDelAnioAnterior : List Centimos) : Centimos :=
  pagoACuenta (cuotaDeReferenciaDelPrimerAnio cuotasDelAnioAnterior : Saldo)

/-- [LIVA 163 duotricies.Dos] Con cuatro autoliquidaciones trimestrales de 200, 300, 100 y 400 euros, la
cuota de referencia del primer año es 1.000 euros y el pago a cuenta, 250. -/
theorem elPrimerAnioSumaTodasLasAutoliquidaciones :
    pagoACuentaDelPrimerAnio [euros 200, euros 300, euros 100, euros 400] = 25000 := by decide

/-- [LIVA 163 duotricies.Dos] Sin autoliquidaciones previas, el pago a cuenta del primer año es cero. -/
theorem sinAutoliquidacionesPreviasElPagoEsCero : pagoACuentaDelPrimerAnio [] = 0 := by decide

/-- [LIVA 163 duotricies.Dos] Fin del primer trimestre natural del año: los importes declarados antes de
que termine son los que sirven de referencia. -/
def finDelPrimerTrimestreNatural : Nat := 3

/-- [LIVA 163 duotricies.Dos] ¿Se declaró el importe antes de terminar el primer trimestre natural? -/
def seDeclaroAntesDelFinDelPrimerTrimestre (mesDeDeclaracion : Nat) : Bool :=
  decide (mesDeDeclaracion ≤ finDelPrimerTrimestreNatural)

/-- [LIVA 163 duotricies.Dos] Lo declarado en marzo sirve de referencia para los pagos a cuenta. -/
theorem loDeclaradoEnMarzoSirveDeReferencia :
    seDeclaroAntesDelFinDelPrimerTrimestre 3 = true := by decide

/-- [LIVA 163 duotricies.Dos] Lo declarado en abril ya no. -/
theorem loDeclaradoEnAbrilYaNoSirveDeReferencia :
    seDeclaroAntesDelFinDelPrimerTrimestre 4 = false := by decide

/-- [LIVA 163 duotricies.Tres] «Salvo lo previsto en este capítulo», los acogidos aplican las reglas
generales del Impuesto: ¿rige una regla general cuando el Capítulo XII prevé otra cosa? No. -/
def rigeLaReglaGeneralDelImpuesto (elCapituloXIIPreveOtraCosa : Bool) : Bool :=
  !elCapituloXIIPreveOtraCosa

/-- [LIVA 163 duotricies.Tres] Sin previsión especial del capítulo, rige la regla general. -/
theorem sinPrevisionDelCapituloRigeLaReglaGeneral : rigeLaReglaGeneralDelImpuesto false = true := rfl

/-- [LIVA 163 duotricies.Tres] Cuando el Capítulo XII prevé otra cosa, su regla especial desplaza a la
general: por ejemplo, el período de liquidación es el año natural y no el trimestral del art. 71 del
Reglamento. -/
theorem laReglaEspecialDelCapituloDesplazaALaGeneral : rigeLaReglaGeneralDelImpuesto true = false := rfl
