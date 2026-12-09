import LeyEspanola.Subvenciones.LeyGeneralSubvenciones

/-!
# FlujosSubvenciones: el ciclo completo de una subvención, encadenado

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que `LeyEspanola/Subvenciones/LeyGeneralSubvenciones.lean` declara para el ciclo de vida
de una subvención, y comprueba que los pasos encajan: que el resultado de uno alimenta al siguiente y
que ninguno se da por cumplido donde el otro lo niega. Cuando un paso no se puede encadenar con la
definición del módulo que lo formaliza, se dice aquí —y no se toca el otro módulo—.

El ciclo tiene cinco pasos, y cada uno es una `def` sobre el mismo `EscenarioSubvencion`:

1. **Elegibilidad y prohibiciones** ([LGS 13.1], [LGS 13.2], [LGS 13.3], [LGS 13.3bis]): la situación
   del solicitante lleva sus prohibiciones y su importe; del art. 13.3 bis salen el umbral de 30.000
   euros y el nivel de cumplimiento de los plazos de pago que fija la disposición final sexta, letra d),
   apartado segundo, de la Ley 18/2022 —que el módulo base recibe como parámetro—.
2. **Umbral *de minimis* en ventana móvil de tres años** ([Reglamento UE 2023/2831, art. 3.2],
   [art. 3.7], [art. 7.1]): el importe de la ayuda nueva se suma al de las concedidas dentro del
   período móvil de tres años que abre cada una de ellas, con el día del aniversario dentro o fuera
   según `Criterios.elDiaDelAniversarioCuenta`, y el año de la concesión tiene que caer en el período
   de aplicación del Reglamento.
3. **Subcontratación** ([LGS 29.2], [LGS 29.3], [LGS 29.4], [LGS 29.7]): el tope del 50 por ciento
   —o el que fijen las bases—, el contrato escrito y la autorización previa cuando la actividad
   concertada excede del 20 por ciento de una subvención de más de 60.000 euros, la prohibición de
   fraccionar y el destinatario de la letra c) del apartado 7: el intermediario cuyo pago se define
   como un porcentaje del coste total de la operación, que solo puede concertarse si ese pago está
   justificado con referencia al valor de mercado del trabajo o de los servicios prestados.
4. **Reintegro e intereses** ([LGS 37.1], [LGS 37.2], [LGS 38.2], [LGS 39.1], [LGS 42.4]): la causa del
   art. 37.1, la cantidad a reintegrar —total o graduada por el art. 37.2—, el interés de demora sobre el
   tipo del art. 38.2 y los días de devengo, y la prescripción de cuatro años y la caducidad de los doce
   meses.
5. **Sanciones** ([LGS 55], [LGS 56], [LGS 57], [LGS 58], [LGS 59.1], [LGS 59.3], [LGS 60.4],
   [LGS 60.5], [LGS 61.1], [LGS 61.2], [LGS 62.1], [LGS 62.2], [LGS 63.1], [LGS 63.2]): la clase de
   multa según la gravedad, el tope conjunto del art. 60, la exención del párrafo segundo del art. 63.1
   por reintegro sin requerimiento previo y la sanción no pecuniaria accesoria.

`Conforme` es la conjunción de los cinco controles, de modo que un escenario conforme ha pasado por
todos: no le basta con acertar en uno. Cada paso se declara como `def` para que las variantes se
obtengan con `{ … with … }` cambiando solo los campos de un paso, y para que se vea cuál es el que corta
el flujo.

El escenario arrastra el `Criterios` del módulo base, así que las bifurcaciones interpretativas que
éste declara —el incremento multiplicativo del interés legal, el importe de referencia del art. 29.3,
el silencio de la concesión directa y el día del aniversario en la ventana de *minimis*— se propagan
al flujo. Los escenarios concretos usan la lectura adoptada por defecto, y las variantes que dependen
de una lectura lo dicen.

Interpretación: la base del interés de demora es la cantidad a reintegrar que resulta del art. 37.2 y
no el total percibido. El art. 37.1 manda exigir el interés sobre «las cantidades percibidas» y el
art. 37.2 reduce «la cantidad a reintegrar» cuando el cumplimiento se aproxima de modo significativo al
total; se toma como base lo que el beneficiario tiene que devolver, que es lo que devenga el interés
mientras no lo devuelva.
Caso: percibidos 60.000 euros con cumplimiento aproximado del 40 por ciento, la cantidad a reintegrar
son 24.000 y el interés se calcula sobre 24.000; con la otra lectura se calcularía sobre 60.000.
Fuente: texto de los apartados 1 y 2 del art. 37 en `fuentes/es/BOE-A-2003-20977.md`, que hablan de
«las cantidades percibidas» y de «la cantidad a reintegrar».

Simplificación: el tipo del art. 38.2 es anual y el precepto no dice cómo se prorratea por días, así
que el escenario recibe los días del año (`diasDelAnio`, 365 por defecto) y los días de devengo ya
computados (`diasDeDevengo`). El flujo no inventa ni una cifra ni la otra: las pasa como parámetros,
igual que los flujos constitucionales reciben los días hábiles ya contados.
Caso: 60.000 euros al 4,0625 por ciento durante 100 días de un año de 365 dan 667,80 euros, y de un
año de 360, 677,08.
Fuente: texto del art. 38.2 y nota editorial al mismo precepto en `fuentes/es/BOE-A-2003-20977.md`,
que fijan un tipo anual (el 4,0625 por ciento hasta el 31 de diciembre de 2023).

Simplificación: la multa proporcional del art. 62.1 y del art. 63.1 se lleva por su importe máximo —el
doble y el triple de la cantidad indebidamente obtenida—, y el flujo comprueba que ese máximo cabe en
el tope conjunto del art. 60.4 o del art. 60.5. Elegir el importe dentro del rango es la graduación
del art. 60.1, que el módulo base formaliza aparte y que el flujo no recorre.
Caso: 60.000 euros indebidamente obtenidos con una infracción muy grave dan una multa máxima de
180.000 euros, que es exactamente el tope del art. 60.5; una infracción leve de 900 euros sobre una
subvención de 500 no cabe en el tope del art. 60.4 y el flujo la rechaza.
Fuente: texto de los arts. 60.4, 60.5, 61, 62.1 y 63.1 en `fuentes/es/BOE-A-2003-20977.md`.

Simplificación: el flujo no recorre la vía del exceso sobre el coste del art. 37.3, que el módulo base
liga al art. 19.3 con `ReintegroDelExcesoSobreElCoste`: el escenario no lleva la `Financiacion` de la
actividad y su paso del reintegro solo mira las causas del art. 37.1.
Caso: una actividad de 8.000 euros subvencionada con 10.000 reintegra 2.000 por el art. 37.3, y el flujo
no tiene ninguna causa del art. 37.1 que represente ese supuesto.
Fuente: arts. 19.3, 37.1 y 37.3 en `fuentes/es/BOE-A-2003-20977.md`.

Desajuste del modelo: el importe de la subvención vive en dos sitios del módulo base —el campo
`SituacionDelSolicitante.importe`, que decide si el art. 13.3 bis exige acreditar los plazos de pago, y
el campo `Financiacion.importe`, que mide el tope del coste del art. 19.3—, y nada obliga a que
coincidan. El flujo no puede atarlos sin tocar el otro módulo, así que declara el control
`ImportesCoherentes` y lo deja fuera de `Conforme`: se comprueba a mano que el escenario no está
describiendo dos subvenciones distintas.
Caso: un escenario con `SituacionDelSolicitante.importe` de 30.000 euros y una subvención concedida de
50.000: el art. 13.3 bis no exige acreditar los plazos de pago y la multa del art. 61 se calcula sobre
50.000, de modo que el mismo ciclo mide dos importes distintos y `ImportesCoherentes` es falso.
Fuente: texto del art. 13.3 bis, que habla del «importe de la subvención», y del art. 19.3, que habla
del «importe» de la subvención que se suma a las demás aportaciones.

Desajuste del modelo: el módulo base declara los tres catálogos de infracciones ([LGS 56], [LGS 57],
[LGS 58]) y la `Gravedad`, pero no hay función que lleve de un catálogo a su gravedad: las tres
`def` que lo hacen (`GravedadDeLaInfraccionLeve`, `GravedadDeLaInfraccionGrave` y
`GravedadDeLaInfraccionMuyGrave`) son constantes sueltas y nada las ata a su catálogo. El flujo
declara el tipo `Infraccion` con los tres catálogos y deriva la gravedad con `GravedadDeLoImputado`; la
unión debería vivir en el módulo del título.
Caso: imputar la infracción del art. 56.a) y la del art. 58.b) sin el tipo común no permite elegir
entre la multa fija del art. 61.1 y la proporcional del art. 63.1 con una sola expresión.
Fuente: rúbricas de los arts. 56, 57 y 58 y texto de los arts. 61, 62.1 y 63.1 en
`fuentes/es/BOE-A-2003-20977.md`.

Fricción: la ventana de *minimis* dura tres años y se evalúa «de forma continua», mientras que el
derecho a liquidar el reintegro prescribe a los cuatro años desde el vencimiento del plazo para
justificar ([LGS 39.1]). Son dos plazos de relojes distintos sobre la misma ayuda: una ayuda puede
haber salido de la ventana del Reglamento y seguir siendo reintegrable, y al revés, el registro de la
ayuda se conserva diez años ([Reglamento UE 2023/2831, art. 6.4]), más que los cuatro del reintegro.
Caso: ayuda de 100.000 euros concedida el 10/01/2021: no computa en la ventana que abre una ayuda de
2024, y el reintegro de la de 2021 puede liquidarse hasta cuatro años después de que venciera su plazo
de justificación.
Fuente: art. 3.2 y considerando 11 del Reglamento (UE) 2023/2831
(https://eur-lex.europa.eu/eli/reg/2023/2831/oj) y art. 39.1 de la Ley 38/2003 en
`fuentes/es/BOE-A-2003-20977.md`.

Laguna: el art. 13.3 bis fija en diez días el plazo para acreditar el cumplimiento de los plazos de
pago y añade que, si se prescinde del trámite de audiencia, la acreditación se hace en los diez días
siguientes al requerimiento, pero no dice qué ocurre si el plazo pasa sin acreditar ni presentar el
justificante de haberlo solicitado. El módulo base formaliza el plazo por un lado
(`AcreditacionEnPlazo`) y la prohibición por otro (`ConcurreLaProhibicionPorMorosidad`), y el flujo no
puede encadenarlos: la acreditación tardía no se convierte en prohibición del art. 13.2 por ninguna
regla del texto.
Caso: acreditación presentada el undécimo día sin previsión de las bases y con el nivel de
cumplimiento alcanzado: `AcreditacionEnPlazo` es falso y `PuedeObtenerLaCondicion` sigue siendo
verdadero, de modo que el ciclo no se corta.
Fuente: texto del art. 13.3 bis en `fuentes/es/BOE-A-2003-20977.md`.
-/

namespace LeyEspanola.Subvenciones.FlujosSubvenciones

open LeyEspanola.Subvenciones
open LeyEspanola.Subvenciones.LeyGeneralSubvenciones

/-! ## La infracción imputada y su gravedad -/

/-- [LGS 56] [LGS 57] [LGS 58] Infracción imputada al obligado, con el catálogo de que procede.
Simplificación: los tres catálogos de los arts. 56 a 58 se juntan en un solo tipo para que el escenario
reciba «la infracción que se imputa» y derive de ella la gravedad; el módulo base los deja separados y
sin función que los relacione con `Gravedad`.
Caso: la infracción del art. 56.a) —cuentas justificativas fuera de plazo— lleva la multa fija del
art. 61.1, y la del art. 58.b) la proporcional del art. 63.1.
Fuente: rúbricas y catálogos de los arts. 56, 57 y 58 en `fuentes/es/BOE-A-2003-20977.md`. -/
inductive Infraccion where
  /-- [LGS 56] Infracción leve del catálogo del art. 56. -/
  | leve (i : InfraccionLeve)
  /-- [LGS 57] Infracción grave del catálogo del art. 57. -/
  | grave (i : InfraccionGrave)
  /-- [LGS 58] Infracción muy grave del catálogo del art. 58. -/
  | muyGrave (i : InfraccionMuyGrave)
  deriving Repr, DecidableEq

/-- [LGS 56] [LGS 57] [LGS 58] Gravedad de la infracción imputada, según el catálogo del que procede. -/
def GravedadDeLoImputado : Infraccion → Gravedad
  | .leve _ => .leve
  | .grave _ => .grave
  | .muyGrave _ => .muyGrave

example : GravedadDeLoImputado (.leve .cuentasJustificativasFueraDePlazo) = .leve := by decide
example : GravedadDeLoImputado (.grave .faltaDeJustificacionDelEmpleo) = .grave := by decide
example : GravedadDeLoImputado (.muyGrave .noAplicacionDeLasCantidades) = .muyGrave := by decide

/-- [LGS 56] [LGS 57] [LGS 58] La gravedad que declara cada catálogo coincide con la que el módulo
base asigna a ese catálogo en sus tres constantes sueltas. -/
theorem la_gravedad_del_catalogo_coincide_con_la_del_modulo :
    GravedadDeLoImputado (.leve .cuentasJustificativasFueraDePlazo) = GravedadDeLaInfraccionLeve ∧
      GravedadDeLoImputado (.grave .faltaDeJustificacionDelEmpleo) = GravedadDeLaInfraccionGrave ∧
        GravedadDeLoImputado (.muyGrave .noAplicacionDeLasCantidades) =
          GravedadDeLaInfraccionMuyGrave := by
  decide

/-! ## El máximo de los acumulados de las ventanas -/

/-- Un importe inicial nunca supera el máximo de la lista que lo acompaña: es la aritmética con la que se
lee el acumulado máximo de la ventana de *minimis*. -/
theorem le_foldl_max_de_si_mismo (l : List Centimos) (b : Centimos) : b ≤ l.foldl max b := by
  induction l generalizing b with
  | nil => exact Nat.le_refl b
  | cons x xs ih =>
      rw [List.foldl_cons]
      exact Nat.le_trans (Nat.le_max_left b x) (ih (max b x))

/-- Cualquier importe de una lista es menor o igual que su máximo con un importe inicial. -/
theorem le_foldl_max (l : List Centimos) (f a : Centimos) (hm : a ∈ l) : a ≤ l.foldl max f := by
  induction l generalizing f with
  | nil => cases hm
  | cons x xs ih =>
      rw [List.foldl_cons]
      rcases List.mem_cons.1 hm with h | h
      · rw [h]
        exact Nat.le_trans (Nat.le_max_right f x) (le_foldl_max_de_si_mismo xs (max f x))
      · exact ih (max f x) h

/-- Y a la inversa: si todos los importes de la lista y el inicial caben en un tope, el máximo también. -/
theorem foldl_max_le (l : List Centimos) (f b : Centimos) (hl : ∀ a ∈ l, a ≤ b) (hf : f ≤ b) :
    l.foldl max f ≤ b := by
  induction l generalizing f with
  | nil => exact hf
  | cons x xs ih =>
      rw [List.foldl_cons]
      exact ih (max f x) (fun a ha => hl a (List.mem_cons_of_mem x ha))
        (Nat.max_le.2 ⟨hf, hl x List.mem_cons_self⟩)

/-! ## El escenario del ciclo -/

/-- Datos del ciclo completo de una subvención: quién la pide con qué prohibiciones, qué ayudas
*de minimis* lleva acumuladas la única empresa, qué actividad se subcontrata con quién, qué causa de
reintegro concurre con cuántos días de interés y qué infracción se imputa con qué sanción accesoria.
Los pasos se calculan sobre este dato con las definiciones del módulo base, de modo que una variante se
obtiene cambiando un solo campo. -/
structure EscenarioSubvencion where
  /-- Bifurcaciones interpretativas del módulo base que el flujo arrastra: el incremento multiplicativo
  del interés legal ([LGS 38.2]), el importe de referencia del art. 29.3, el silencio de la concesión
  directa y el día del aniversario en la ventana de *minimis* ([Reglamento UE 2023/2831, art. 3.2]). -/
  criterios : Criterios := {}
  /-- [LGS 13.2] [LGS 13.3] [LGS 13.3bis] Situación del solicitante: prohibiciones, importe de la
  subvención, sujeción a la Ley 3/2004 y nivel de cumplimiento de los plazos de pago. -/
  solicitante : SituacionDelSolicitante := {}
  /-- [LGS 13.3bis] Nivel de cumplimiento que exige la disposición final sexta, letra d), apartado
  segundo, de la Ley 18/2022, en puntos básicos. -/
  nivelExigido : PuntosBasicos := 0
  /-- [Reglamento UE 2023/2831, art. 3.2] Ayudas *de minimis* ya concedidas a la única empresa. -/
  ayudasPrevias : List AyudaDeMinimis := []
  /-- [Reglamento UE 2023/2831, art. 3.2] Ayuda *de minimis* que se concede ahora, con su fecha. -/
  ayudaNueva : AyudaDeMinimis := {}
  /-- [LGS 29.2] [LGS 29.3] La actividad subcontratada con su importe y sus requisitos. -/
  subcontratacion : Subcontratacion := {}
  /-- [LGS 29.7] Destinatario con el que se concierta la actividad. -/
  destinatario : DestinatarioDeLaSubcontratacion := .incursoEnLasProhibicionesDelArt13
  /-- [LGS 29.7.d] Datos de la entidad vinculada, cuando el destinatario lo es. -/
  vinculada : EntidadVinculada := {}
  /-- [LGS 37.1] Causas de reintegro que concurren. -/
  causasDeReintegro : List CausaDeReintegro := []
  /-- [LGS 37.2] Cumplimiento aproximado al total y graduación de la cantidad a reintegrar. -/
  cumplimiento : CumplimientoAproximado := {}
  /-- [LGS 38.2] Interés legal del dinero, en centésimas de punto básico. -/
  interesLegal : CentiPuntosBasicos := 0
  /-- [LGS 38.2] Tipo que, en su caso, fija la Ley de Presupuestos Generales del Estado. -/
  tipoDeLaLeyDePresupuestos : Option CentiPuntosBasicos := none
  /-- [LGS 37.1] Días de devengo del interés, desde el pago hasta la resolución de reintegro o el
  ingreso si es anterior. -/
  diasDeDevengo : Nat := 0
  /-- Días del año con que se prorratea el tipo anual del art. 38.2. -/
  diasDelAnio : Nat := 365
  /-- [LGS 39.1] [LGS 39.2] [LGS 39.3] Cómputo de la prescripción del derecho a liquidar el reintegro. -/
  prescripcion : ComputoDeLaPrescripcion := {}
  /-- [LGS 42.4] Procedimiento de reintegro: meses transcurridos y resolución notificada. -/
  procedimiento : ProcedimientoDeReintegro := {}
  /-- [LGS 55] Situación de la conducta ante el orden jurisdiccional penal. -/
  situacionPenal : SituacionPenal := .noSeAprecioDelito
  /-- [LGS 56] [LGS 57] [LGS 58] Infracción imputada; `none` cuando no se imputa ninguna. -/
  infraccion : Option Infraccion := none
  /-- [LGS 63.1, párrafo 2.º] Que el infractor haya reintegrado las cantidades y los intereses sin
  requerimiento previo. -/
  reintegroSinRequerimiento : Bool := false
  /-- [LGS 62.2] [LGS 63.2] Sanción no pecuniaria accesoria que se propone. -/
  sancionAccesoria : SancionNoPecuniaria := {}
  /-- [LGS 13.3bis] [LGS 19.3] Importe de la subvención concedida. -/
  importeDeLaSubvencionConcedida : Centimos := 0
  /-- [LGS 62.1] [LGS 63.1] Cantidad indebidamente obtenida, aplicada o no justificada, que es la base
  de la multa proporcional. -/
  importeIndebidamenteObtenido : Centimos := 0

namespace EscenarioSubvencion

/-- [LGS 13.3bis] [LGS 19.3] Importe de la subvención tal como lo mide el art. 13.3 bis, que lo lleva en
la situación del solicitante; `ImportesCoherentes` lo contrasta con el importe concedido. -/
def ImporteDeLaSubvencion (e : EscenarioSubvencion) : Centimos := e.solicitante.importe

/-! ### Paso 1. Elegibilidad y prohibiciones ([LGS 13]) -/

/-- [LGS 13.1] [LGS 13.2] [LGS 13.3] [LGS 13.3bis] El solicitante puede obtener la condición de
beneficiario: no concurre ninguna prohibición del apartado 2 —salvo que la naturaleza de la subvención
la exceptúe—, ni del apartado 3, ni del apartado 3 bis, que alcanza a quien supera los 30.000 euros,
está sujeto a la Ley 3/2004 y no alcanza el nivel de cumplimiento de los plazos de pago que exige la
disposición final sexta, letra d), apartado segundo, de la Ley 18/2022. -/
def PasoElegibilidad (e : EscenarioSubvencion) : Bool :=
  PuedeObtenerLaCondicion e.nivelExigido e.solicitante

/-- [LGS 13.3bis] La acreditación de los plazos de pago es exigible en este escenario: más de 30.000
euros y sujeto a la Ley 3/2004. -/
def ExigeAcreditar (e : EscenarioSubvencion) : Bool :=
  ExigeAcreditarLosPlazosDePago e.solicitante

/-! ### Paso 2. Umbral *de minimis* en ventana móvil de tres años -/

/-- [Reglamento UE 2023/2831, art. 7.1] [art. 8] El año de la concesión cae en el período de aplicación
del Reglamento, del 1 de enero de 2024 al 31 de diciembre de 2030. -/
def PasoAplicacionTemporal (e : EscenarioSubvencion) : Bool :=
  EstaEnVigorElReglamento e.ayudaNueva.fecha.anio

/-- [Reglamento UE 2023/2831, art. 3.2] [art. 3.7] [art. 7.1] La ayuda nueva cabe en el umbral de 300.000
euros por única empresa en cualquier período móvil de tres años: la suma de las concedidas dentro de la
ventana que abre cada una —con su importe bruto, sin restar deducciones— no supera el umbral, y la ayuda
no se prorratea: si hace superar el umbral, no se ampara ni por la parte que no excede. Se exige además
que la concesión caiga en el período de aplicación del Reglamento.
Simplificación: basta con mirar las ventanas que abren las fechas en que se concede alguna ayuda, porque
desplazar el inicio hasta la primera ayuda que la ventana contiene no pierde ninguna y adelanta el
vencimiento; el módulo base lo deja dicho en `fechasConAyuda`.
Caso: 200.000 euros el 15/06/2024 y 150.000 el 10/01/2027 no caben, y las mismas 150.000 el 20/06/2027 sí.
Fuente: arts. 3.2 y 3.7, art. 7.1 y considerando 11 del Reglamento (UE) 2023/2831
(https://eur-lex.europa.eu/eli/reg/2023/2831/oj). -/
def PasoMinimis (e : EscenarioSubvencion) : Bool :=
  PasoAplicacionTemporal e && AyudaAdmisibleComoMinimis e.criterios e.ayudasPrevias e.ayudaNueva

/-- [Reglamento UE 2023/2831, art. 3.2] Acumulado máximo de la única empresa en cualquier período móvil
de tres años: el mayor de los acumulados de las ventanas que abren las fechas en que se concede alguna
ayuda, que es el importe que el art. 3.2 confronta con el umbral. Basta con mirar esas ventanas —el
módulo base lo justifica en `fechasConAyuda`— y el máximo es el que manda cuando las ayudas no caen todas
dentro del mismo período.
Caso: con 120.000 euros el 10/01/2024 y 100.000 el 15/06/2024 el máximo son 220.000, porque la ventana
de la primera los recoge a los dos y la de la segunda solo 100.000.
Fuente: art. 3.2 y considerando 11 del Reglamento (UE) 2023/2831
(https://eur-lex.europa.eu/eli/reg/2023/2831/oj). -/
def AcumuladoMaximoEnUnaVentana (e : EscenarioSubvencion) : Centimos :=
  ((fechasConAyuda (e.ayudaNueva :: e.ayudasPrevias)).map
    (fun f => AcumuladoEnLaVentana e.criterios (e.ayudaNueva :: e.ayudasPrevias) f)).foldl max 0

/-- [Reglamento UE 2023/2831, art. 3.2] El acumulado máximo domina el de cualquier ventana que abra una
fecha con ayuda: si el máximo cabe en el umbral, caben todos. -/
theorem el_acumulado_de_cada_ventana_no_supera_el_maximo (e : EscenarioSubvencion) (f : Fecha)
    (hf : f ∈ fechasConAyuda (e.ayudaNueva :: e.ayudasPrevias)) :
    AcumuladoEnLaVentana e.criterios (e.ayudaNueva :: e.ayudasPrevias) f
      ≤ e.AcumuladoMaximoEnUnaVentana := by
  unfold AcumuladoMaximoEnUnaVentana
  exact le_foldl_max _ 0 _ (List.mem_map_of_mem hf)

/-- [Reglamento UE 2023/2831, art. 3.2] Y el recíproco: si el paso *de minimis* se cumple, el acumulado
máximo de la única empresa no supera los 300.000 euros en ningún período móvil de tres años. Es lo que
ata el dato calculado con la comprobación del módulo base. -/
theorem el_paso_de_minimis_acota_el_acumulado (e : EscenarioSubvencion)
    (h : e.PasoMinimis = true) : e.AcumuladoMaximoEnUnaVentana ≤ umbralDeMinimis := by
  unfold PasoMinimis at h
  rw [Bool.and_eq_true] at h
  obtain ⟨-, hminimis⟩ := h
  unfold AcumuladoMaximoEnUnaVentana
  refine foldl_max_le _ 0 _ (fun a ha => ?_) (Nat.zero_le _)
  rw [List.mem_map] at ha
  obtain ⟨f, hf, rfl⟩ := ha
  have htodos := List.all_eq_true.1 hminimis
  exact of_decide_eq_true (htodos f hf)

/-! ### Paso 3. Subcontratación ([LGS 29]) -/

/-- [LGS 29.2] [LGS 29.3] [LGS 29.4] La subcontratación es posible: la prevé la normativa reguladora, no
aumenta el coste sin valor añadido, no se ha fraccionado para eludir requisitos, no excede del tope de
las bases o del 50 por ciento y, cuando la actividad concertada pasa del 20 por ciento de una subvención
de más de 60.000 euros, constan el contrato escrito y la autorización previa. -/
def SubcontratacionValida (e : EscenarioSubvencion) : Bool :=
  SubcontratacionPermitida e.criterios e.subcontratacion

/-- [LGS 29.7] El destinatario de la concertación no está en ninguno de los supuestos del apartado 7: en
particular, el intermediario o asesor de la letra c) solo se admite si su pago porcentual está
justificado con referencia al valor de mercado del trabajo realizado o de los servicios prestados. -/
def DestinatarioAdmitido (e : EscenarioSubvencion) : Bool :=
  !ConcertacionProhibida e.destinatario e.vinculada

/-- [LGS 29.2] [LGS 29.3] [LGS 29.4] [LGS 29.7] El paso de la subcontratación: la actividad puede
concertarse y el destinatario está admitido. -/
def PasoSubcontratacion (e : EscenarioSubvencion) : Bool :=
  SubcontratacionValida e && DestinatarioAdmitido e

/-! ### Paso 4. Reintegro e intereses ([LGS 37] a [LGS 39] y [LGS 42.4]) -/

/-- [LGS 37.1] Concurre alguna de las causas de reintegro del apartado 1. -/
def HayCausaDeReintegro (e : EscenarioSubvencion) : Bool :=
  ProcedeElReintegro e.causasDeReintegro

/-- [LGS 37.1] [LGS 37.2] Cantidad a reintegrar: cero si no concurre ninguna causa del art. 37.1; si
concurre, el importe total percibido, salvo que el cumplimiento se aproxime de modo significativo al total
y se acredite la actuación inequívoca, en cuyo caso se aplican los criterios de graduación del art. 17.3.n). -/
def CuantiaDelReintegro (e : EscenarioSubvencion) : Centimos :=
  if ProcedeElReintegro e.causasDeReintegro then
    CantidadAReintegrar e.importeIndebidamenteObtenido e.cumplimiento
  else 0

/-- [LGS 38.2] Tipo de interés de demora: el interés legal del dinero incrementado en un 25 por ciento
—leído como multiplicación por 1,25—, salvo que la Ley de Presupuestos Generales del Estado fije otro. -/
def TipoDeInteresDeDemora (e : EscenarioSubvencion) : CentiPuntosBasicos :=
  InteresDeDemoraEnCentiPuntosBasicos e.criterios e.interesLegal e.tipoDeLaLeyDePresupuestos

/-- [LGS 37.1] [LGS 38.2] Interés de demora devengado sobre la cantidad a reintegrar durante los días de
devengo, al tipo del art. 38.2 y prorrateado por los días del año que recibe el escenario.
Interpretación: la base es la cantidad a reintegrar del art. 37.2 y no el total percibido.
Simplificación: el año se lleva como parámetro `diasDelAnio` porque el precepto fija un tipo anual.
Caso: 60.000 euros al 4,0625 por ciento durante 100 días de 365 devengan 667,80 euros.
Fuente: texto de los arts. 37.1 y 38.2 en `fuentes/es/BOE-A-2003-20977.md`. -/
def InteresesDeDemora (e : EscenarioSubvencion) : Centimos :=
  CuantiaDelReintegro e * TipoDeInteresDeDemora e * e.diasDeDevengo / (1000000 * e.diasDelAnio)

/-- [LGS 37.1] [LGS 38.2] Deuda de reintegro: la cantidad a reintegrar más el interés de demora
devengado. -/
def DeudaDeReintegro (e : EscenarioSubvencion) : Centimos :=
  CuantiaDelReintegro e + InteresesDeDemora e

/-- [LGS 39.1] Transcurridos cuatro años sin interrupción, ha prescrito el derecho a liquidar el
reintegro. -/
def Prescrita (e : EscenarioSubvencion) : Bool :=
  Prescrito e.prescripcion

/-- [LGS 42.4] Transcurridos doce meses desde el acuerdo de iniciación sin resolución expresa notificada,
el procedimiento ha caducado. -/
def Caducada (e : EscenarioSubvencion) : Bool :=
  Caducado e.procedimiento

/-- [LGS 37.1] [LGS 39.1] La deuda sigue siendo exigible mientras no prescriba: la caducidad del
procedimiento no la extingue, porque no interrumpe la prescripción. -/
def ReintegroExigible (e : EscenarioSubvencion) : Bool :=
  HayCausaDeReintegro e && !Prescrita e

/-- [LGS 39.1] [LGS 42.4] El paso del reintegro: si concurre una causa, la deuda no ha prescrito y el
procedimiento no ha caducado. Se deja fuera la extinción por el pago, que el módulo base no modela. -/
def PasoReintegro (e : EscenarioSubvencion) : Bool :=
  !HayCausaDeReintegro e || (!Prescrita e && !Caducada e)

/-! ### Paso 5. Sanciones ([LGS 55] a [LGS 63]) -/

/-- [LGS 56] [LGS 57] [LGS 58] Gravedad de la infracción imputada, si se imputa alguna. -/
def GravedadImputada (e : EscenarioSubvencion) : Option Gravedad :=
  e.infraccion.map GravedadDeLoImputado

/-- [LGS 55.1] [LGS 55.2] [LGS 55.3] Solo procede la sanción administrativa cuando los tribunales no
apreciaron delito: la pena excluye la sanción y, mientras no haya sentencia firme, la Administración se
abstiene. -/
def ProcedeEnViaAdministrativa (e : EscenarioSubvencion) : Bool :=
  ProcedeLaSancionAdministrativa e.situacionPenal

/-- [LGS 55] [LGS 56] [LGS 57] [LGS 58] [LGS 63.1, párrafo 2.º] Procede la sanción: hay una infracción
imputada, no la excluye una pena y, en las muy graves, no la exime el reintegro sin requerimiento de las
letras que el párrafo segundo del art. 63.1 ampara. -/
def ProcedeLaSancion (e : EscenarioSubvencion) : Bool :=
  match e.infraccion with
  | none => false
  | some (.muyGrave i) => ProcedeEnViaAdministrativa e
      && ProcedeLaSancionMuyGrave i e.reintegroSinRequerimiento
  | some (.grave _) => ProcedeEnViaAdministrativa e
  | some (.leve _) => ProcedeEnViaAdministrativa e

/-- [LGS 61.1] [LGS 61.2] [LGS 62.1] [LGS 63.1] Importe máximo de la multa según la gravedad: el máximo
del rango fijo de 75 a 900 o de 150 a 6.000 euros en las leves, el doble de la cantidad indebidamente
obtenida en las graves y el triple en las muy graves. -/
def MultaMaxima (e : EscenarioSubvencion) : Centimos :=
  match e.infraccion with
  | none => 0
  | some (.leve i) => (RangoDeLaMultaLeve i).maximo
  | some (.grave _) => MultaProporcionalMaxima .grave e.importeIndebidamenteObtenido
  | some (.muyGrave _) => MultaProporcionalMaxima .muyGrave e.importeIndebidamenteObtenido

/-- [LGS 60.4] [LGS 60.5] Tope conjunto de las sanciones por cada subvención: el importe de la
subvención inicialmente concedida en las leves y el triple de la cantidad indebidamente obtenida,
aplicada o no justificada, en las graves y muy graves. -/
def TopeConjunto (e : EscenarioSubvencion) : Centimos :=
  match e.infraccion with
  | some (.leve _) => TopeConjuntoDeLasSancionesLeves e.importeDeLaSubvencionConcedida
  | _ => TopeConjuntoDeLasSancionesGraves e.importeIndebidamenteObtenido

/-- [LGS 60.4] [LGS 60.5] La multa máxima del rango cabe en el tope conjunto que el art. 60 pone a las
sanciones de un mismo infractor por cada subvención. -/
def CabeEnElTopeConjunto (e : EscenarioSubvencion) : Bool :=
  MultaMaxima e ≤ TopeConjunto e

/-- [LGS 59.1] [LGS 59.3] [LGS 62.2] [LGS 63.2] La sanción no pecuniaria accesoria, cuando procede, recae
sobre la misma gravedad que la infracción imputada y esa gravedad la admite: las clases del art. 59.1 solo
incluyen la no pecuniaria en las infracciones graves y muy graves. -/
def SancionAccesoriaCoherente (e : EscenarioSubvencion) : Bool :=
  !ProcedeLaSancionNoPecuniaria e.sancionAccesoria
    || decide (e.GravedadImputada = some e.sancionAccesoria.gravedad
        ∧ ClaseDeSancion.noPecuniaria ∈ ClasesDeSancionAplicables e.sancionAccesoria.gravedad)

/-- [LGS 59.3] [LGS 62.2] [LGS 63.2] Duración máxima de la sanción no pecuniaria accesoria que el
escenario admite, en años: tres en las graves y cinco en las muy graves. -/
def DuracionMaximaDeLaSancionAccesoria (e : EscenarioSubvencion) : Nat :=
  DuracionMaximaEnAnios e.sancionAccesoria.gravedad

/-- [LGS 55] [LGS 59.3] [LGS 60.4] [LGS 60.5] [LGS 62.2] [LGS 63.1] [LGS 63.2] El paso de la sanción:
si procede, la multa máxima cabe en el tope conjunto y la sanción no pecuniaria accesoria es coherente
con la gravedad. -/
def PasoSancion (e : EscenarioSubvencion) : Bool :=
  !ProcedeLaSancion e || (CabeEnElTopeConjunto e && SancionAccesoriaCoherente e)

/-! ### La coherencia de los importes y el ciclo completo -/

/-- [LGS 13.3bis] [LGS 19.3] [LGS 62.1] [LGS 63.1] Control de coherencia que el módulo base no puede
hacer: el importe con el que el art. 13.3 bis mide el umbral de 30.000 euros y la subvención concedida
son el mismo dinero, y la cantidad indebidamente obtenida no puede superar lo concedido.
Desajuste del modelo: `SituacionDelSolicitante.importe` y `importeDeLaSubvencionConcedida` son campos
independientes y nada obliga a que coincidan; este control lo detecta, pero se deja fuera de `Conforme`
para no confundir el desajuste del modelo con un incumplimiento del escenario.
Caso: solicitante de 30.000 euros y subvención concedida de 50.000: el art. 13.3 bis no exige acreditar
los plazos de pago y la multa del art. 61 se calcula sobre 50.000.
Fuente: texto de los arts. 13.3 bis, 19.3, 62.1 y 63.1 en `fuentes/es/BOE-A-2003-20977.md`. -/
def ImportesCoherentes (e : EscenarioSubvencion) : Bool :=
  e.ImporteDeLaSubvencion = e.importeDeLaSubvencionConcedida
    && e.importeIndebidamenteObtenido ≤ e.importeDeLaSubvencionConcedida

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] [LGS 29.7.c] [LGS 37.1] [LGS 38.2] [LGS 60.5]
[LGS 63.1] El ciclo completo es conforme cuando pasa los cinco controles: la elegibilidad del art. 13,
el umbral *de minimis* en su ventana, la subcontratación con su destinatario, el reintegro con su
prescripción y su caducidad, y la sanción con su tope conjunto y su accesoria. La conjunción no admite
ningún paso saltado: cada campo se evalúa con la definición del módulo base que lo formaliza. -/
def Conforme (e : EscenarioSubvencion) : Prop :=
  e.PasoElegibilidad = true ∧ e.PasoMinimis = true ∧ e.PasoSubcontratacion = true ∧
    e.PasoReintegro = true ∧ e.PasoSancion = true

instance (e : EscenarioSubvencion) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioSubvencion

open EscenarioSubvencion

/-! ## El ciclo completo: un escenario de extremo a extremo -/

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] [LGS 29.7.c] [LGS 37.1] [LGS 38.2] [LGS 60.5]
[LGS 63.1] El ciclo entero de una subvención: un solicitante sujeto a la Ley 3/2004 que pide 100.000
euros con un nivel de cumplimiento de los plazos de pago del 60 por ciento frente al 50 exigido; una
ayuda *de minimis* de 100.000 euros concedida el 15/06/2024 sobre 120.000 ya percibidos el 10/01/2024
—220.000 en la ventana, por debajo de 300.000—; una actividad de 100.000 euros de la que se
subcontratan 40.000 con un intermediario cuyo pago porcentual está justificado por el valor de mercado,
con contrato escrito y autorización previa por pasar del 20 por ciento de 100.000; un incumplimiento
total del objetivo con 60.000 euros indebidamente obtenidos, 100 días de devengo al 3,25 por ciento de
interés legal y la acción de la Administración a los dos años; y una infracción muy grave del art. 58.b)
con un perjuicio de 40.000 euros sobre los 100.000 concedidos, que habilita la sanción no pecuniaria
accesoria de cinco años. -/
def cicloCompleto : EscenarioSubvencion where
  solicitante :=
    { importe := euros 100000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 6000 }
  nivelExigido := 5000
  ayudasPrevias := [ayudaEl 10 1 2024 (euros 120000)]
  ayudaNueva := ayudaEl 15 6 2024 (euros 100000)
  subcontratacion :=
    { importeDeLaActividadSubvencionada := euros 100000
      importeDeLaSubvencion := euros 100000
      importeConcertado := euros 40000
      contratoPorEscrito := true
      autorizadaPreviamentePorLaEntidadConcedente := true }
  destinatario := .intermediarioConPagoPorcentual true
  causasDeReintegro := [.incumplimientoDelObjetivo]
  interesLegal := 32500
  diasDeDevengo := 100
  prescripcion := { aniosHastaLaAccionDeLaAdministracion := 2 }
  procedimiento := { mesesTranscurridos := 6, resueltaYNotificada := true }
  infraccion := some (.muyGrave .noAplicacionDeLasCantidades)
  sancionAccesoria :=
    { gravedad := .muyGrave, importeDelPerjuicio := euros 40000,
      importeDeLaSubvencionConcedida := euros 100000, concurreCircunstanciaDeLosParrafosBYC := true }
  importeDeLaSubvencionConcedida := euros 100000
  importeIndebidamenteObtenido := euros 60000

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] [LGS 29.7.c] [LGS 37.1] [LGS 38.2] [LGS 60.5]
[LGS 63.1] El escenario del ciclo completo pasa los cinco controles. -/
example : cicloCompleto.Conforme := by decide

/-- [LGS 13.3bis] El primer paso se cumple por el nivel de cumplimiento y no por no ser exigible la
acreditación: la subvención pasa de 30.000 euros y el solicitante está sujeto a la Ley 3/2004. -/
example : cicloCompleto.ExigeAcreditar = true ∧ cicloCompleto.PasoElegibilidad = true := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] La ventana móvil de la única empresa acumula 220.000 euros —la
ayuda nueva y los 120.000 percibidos cinco meses antes— y deja 80.000 de margen hasta el umbral. -/
example : cicloCompleto.AcumuladoMaximoEnUnaVentana = euros 220000 := by decide

/-- [LGS 29.3] La actividad concertada pasa del 20 por ciento de la subvención y ésta de 60.000 euros, de
modo que el contrato escrito y la autorización previa son requisito y no un adorno del escenario. -/
example : ExigeAutorizacionPrevia cicloCompleto.criterios cicloCompleto.subcontratacion = true := by decide

/-- [LGS 37.1] [LGS 37.2] Sin cumplimiento aproximado se reintegra el total percibido: 60.000 euros. -/
example : cicloCompleto.CuantiaDelReintegro = euros 60000 := by decide

/-- [LGS 38.2] Con un interés legal del 3,25 por ciento, el de demora es el 4,0625 por ciento. -/
example : cicloCompleto.TipoDeInteresDeDemora = 40625 := by decide

/-- [LGS 37.1] [LGS 38.2] Cien días al 4,0625 por ciento sobre 60.000 euros devengan 667,80 euros, y la
deuda con ellos 60.667,80. -/
example : cicloCompleto.InteresesDeDemora = 66780 ∧ cicloCompleto.DeudaDeReintegro = 6066780 := by decide

/-- [LGS 63.1] La multa máxima de la infracción muy grave es el triple de lo indebidamente obtenido, y es
exactamente el tope conjunto del art. 60.5. -/
example : cicloCompleto.MultaMaxima = euros 180000 ∧ cicloCompleto.TopeConjunto = euros 180000 := by
  decide

/-- [LGS 62.2] [LGS 63.2] La sanción no pecuniaria accesoria procede con un perjuicio de 40.000 euros
sobre una subvención de 100.000 y su duración máxima es de cinco años por ser muy grave. -/
example : ProcedeLaSancionNoPecuniaria cicloCompleto.sancionAccesoria = true
    ∧ cicloCompleto.DuracionMaximaDeLaSancionAccesoria = 5 := by decide

/-- [LGS 13.3bis] [LGS 19.3] El escenario no describe dos subvenciones distintas: el importe del
art. 13.3 bis y el concedido coinciden y lo indebido no supera lo concedido. -/
example : cicloCompleto.ImportesCoherentes = true := by decide

/-! ## Variantes con un solo fallo -/

/-- [LGS 13.3bis] Variante con un solo fallo: el mismo solicitante con un nivel de cumplimiento de los
plazos de pago del 40 por ciento, por debajo del 50 que se le exige, con la acreditación exigible por
superar los 30.000 euros. -/
def conMorosidad : EscenarioSubvencion :=
  { cicloCompleto with
    solicitante :=
      { importe := euros 100000, sujetoALaLey3_2004 := true, nivelDeCumplimiento := 4000 } }

/-- [LGS 13.3bis] El paso que corta el flujo es el primero: por debajo del nivel exigido concurre la
prohibición y el ciclo no se completa, aunque el de *minimis* se cumpliera. -/
example : conMorosidad.PasoElegibilidad = false ∧ conMorosidad.PasoMinimis = true
    ∧ ¬ conMorosidad.Conforme := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] Variante con un solo fallo: la única empresa ya había percibido
250.000 euros el mismo día en que se concede la nueva ayuda de 100.000. -/
def conExcesoDeMinimis : EscenarioSubvencion :=
  { cicloCompleto with ayudasPrevias := [ayudaEl 15 6 2024 (euros 250000)] }

/-- [Reglamento UE 2023/2831, art. 3.2] [art. 3.7] Concurren 350.000 euros en la ventana de tres años y la
ayuda no se ampara ni por los 50.000 que no exceden: el paso *de minimis* corta el ciclo aunque la
elegibilidad del art. 13 se cumpla. -/
example : conExcesoDeMinimis.AcumuladoMaximoEnUnaVentana = euros 350000
    ∧ conExcesoDeMinimis.PasoMinimis = false ∧ conExcesoDeMinimis.PasoElegibilidad = true
      ∧ ¬ conExcesoDeMinimis.Conforme := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] Variante: la ayuda de 150.000 euros se concede exactamente el día
en que vence el período de tres años que abre la de 200.000 del 15/06/2024. -/
def conAyudaEnElAniversario : EscenarioSubvencion :=
  { cicloCompleto with
    ayudasPrevias := [ayudaEl 15 6 2024 (euros 200000)]
    ayudaNueva := ayudaEl 15 6 2027 (euros 150000) }

/-- [Reglamento UE 2023/2831, art. 3.2] Con la lectura adoptada —el día del vencimiento cuenta— las dos
ayudas suman 350.000 dentro del mismo período y no caben. -/
example : conAyudaEnElAniversario.PasoMinimis = false := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] La misma ayuda cinco días después del vencimiento cae fuera de la
ventana de la primera: el acumulado máximo baja a los 200.000 de esa ventana y la ayuda cabe. -/
def conAyudaFueraDeLaVentana : EscenarioSubvencion :=
  { conAyudaEnElAniversario with ayudaNueva := ayudaEl 20 6 2027 (euros 150000) }

/-- [Reglamento UE 2023/2831, art. 3.2] [Considerando 11] El período es continuo y no se cierra con el año
natural: 200.000 el 15/06/2024 y 150.000 el 20/06/2027 se llevan tres años y cinco días y caben —el
acumulado máximo se queda en los 200.000 de la ventana que abre la primera—, mientras que las mismas el
15/06/2027 no caben. -/
example : conAyudaFueraDeLaVentana.PasoMinimis = true
    ∧ conAyudaFueraDeLaVentana.AcumuladoMaximoEnUnaVentana = euros 200000 := by decide

/-- [Reglamento UE 2023/2831, art. 7.1] Variante: la ayuda se concede en 2031, fuera del período de
aplicación del Reglamento. -/
def conAyudaFueraDelPeriodoDeAplicacion : EscenarioSubvencion :=
  { cicloCompleto with
    ayudasPrevias := []
    ayudaNueva := ayudaEl 10 1 2031 (euros 100000) }

/-- [Reglamento UE 2023/2831, art. 7.1] [art. 8] Caber en el umbral no basta si la concesión cae fuera del
período de aplicación: sin ayudas previas la suma no llega a 100.000 euros y, sin embargo, el paso
*de minimis* corta el ciclo. -/
example : conAyudaFueraDelPeriodoDeAplicacion.PasoAplicacionTemporal = false
    ∧ conAyudaFueraDelPeriodoDeAplicacion.AcumuladoMaximoEnUnaVentana = euros 100000
      ∧ ¬ conAyudaFueraDelPeriodoDeAplicacion.Conforme := by decide

/-- [LGS 29.7.c] Variante con un solo fallo: se concierta con un intermediario cuyo pago se define como un
porcentaje del coste total de la operación, sin justificación por el valor de mercado. -/
def conIntermediarioSinJustificar : EscenarioSubvencion :=
  { cicloCompleto with destinatario := .intermediarioConPagoPorcentual false }

/-- [LGS 29.7.c] La actividad pasaría el tope del art. 29.2 y tiene contrato y autorización, pero el
destinatario está en la letra c) del apartado 7: el ciclo no se completa. -/
example : conIntermediarioSinJustificar.SubcontratacionValida = true
    ∧ conIntermediarioSinJustificar.DestinatarioAdmitido = false
      ∧ ¬ conIntermediarioSinJustificar.Conforme := by decide

/-- [LGS 29.3] Variante con un solo fallo: la actividad concertada pasa del 20 por ciento de una
subvención de 100.000 euros y falta el contrato escrito. -/
def conSubcontratacionSinContratoEscrito : EscenarioSubvencion :=
  { cicloCompleto with
    subcontratacion := { cicloCompleto.subcontratacion with contratoPorEscrito := false } }

/-- [LGS 29.3] Sin contrato escrito no hay subcontratación válida aunque la autorización previa conste. -/
example : conSubcontratacionSinContratoEscrito.PasoSubcontratacion = false := by decide

/-- [LGS 39.1] Variante con un solo fallo: la Administración liquida el reintegro a los cinco años. -/
def conReintegroPrescrito : EscenarioSubvencion :=
  { cicloCompleto with prescripcion := { aniosHastaLaAccionDeLaAdministracion := 5 } }

/-- [LGS 39.1] [LGS 42.4] A los cinco años el derecho ha prescrito y el paso del reintegro corta el
ciclo, aunque la causa del art. 37.1 concurra y el procedimiento esté en plazo. -/
example : conReintegroPrescrito.Prescrita = true ∧ conReintegroPrescrito.Caducada = false
    ∧ conReintegroPrescrito.PasoReintegro = false := by decide

/-- [LGS 42.4] Variante con un solo fallo: el procedimiento de reintegro se resuelve a los dieciocho
meses. -/
def conProcedimientoCaducado : EscenarioSubvencion :=
  { cicloCompleto with procedimiento := { mesesTranscurridos := 18 } }

/-- [LGS 42.4] La caducidad corta el paso del reintegro y, sin embargo, la deuda sigue siendo exigible
porque la caducidad no interrumpe la prescripción. -/
example : conProcedimientoCaducado.PasoReintegro = false
    ∧ conProcedimientoCaducado.ReintegroExigible = true := by decide

/-- [LGS 63.1, párrafo 2.º] Variante: el infractor reintegra las cantidades y los intereses sin
requerimiento previo y la infracción es la del art. 58.b). -/
def conReintegroSinRequerimiento : EscenarioSubvencion :=
  { cicloCompleto with reintegroSinRequerimiento := true }

/-- [LGS 63.1, párrafo 2.º] El reintegro sin requerimiento exime de la sanción muy grave de la letra b),
pero no extingue la deuda de reintegro: el flujo conserva la una y retira la otra. -/
example : conReintegroSinRequerimiento.ProcedeLaSancion = false
    ∧ conReintegroSinRequerimiento.PasoSancion = true
      ∧ conReintegroSinRequerimiento.DeudaDeReintegro = cicloCompleto.DeudaDeReintegro := by decide

/-- [LGS 58.a] [LGS 63.1, párrafo 2.º] Variante: la misma infracción del art. 58.a) con reintegro sin
requerimiento. El párrafo segundo solo ampara las letras b) y d), así que la sanción sigue procediendo. -/
def conFalseamientoYSinRequerimiento : EscenarioSubvencion :=
  { conReintegroSinRequerimiento with
    infraccion := some (.muyGrave .obtencionFalseandoLasCondiciones) }

/-- [LGS 63.1, párrafo 2.º] [LGS 58.a] Obtener la subvención falseando las condiciones no se exime por
reintegrar sin requerimiento: la sanción procede. -/
example : conFalseamientoYSinRequerimiento.ProcedeLaSancion = true := by decide

/-- [LGS 60.4] Variante con un solo fallo: una infracción leve de las del art. 56, sancionada con la multa
ordinaria de 75 a 900 euros, sobre una subvención de 500 euros. -/
def conMultaPorEncimaDelTope : EscenarioSubvencion :=
  { cicloCompleto with
    infraccion := some (.leve .cuentasJustificativasFueraDePlazo)
    importeDeLaSubvencionConcedida := euros 500 }

/-- [LGS 60.4] Los 900 euros de multa máxima superan el importe de la subvención concedida, que es el tope
conjunto de las sanciones leves: el paso de la sanción corta el ciclo. -/
example : conMultaPorEncimaDelTope.MultaMaxima = euros 900
    ∧ conMultaPorEncimaDelTope.TopeConjunto = euros 500
      ∧ conMultaPorEncimaDelTope.PasoSancion = false := by decide

/-- [LGS 59.3] [LGS 62.2] Variante con un solo fallo: se propone una sanción no pecuniaria accesoria de
gravedad grave —40.000 euros de perjuicio sobre 60.000 de subvención, más de la mitad— para una
infracción muy grave. -/
def conAccesoriaDesajustada : EscenarioSubvencion :=
  { cicloCompleto with
    sancionAccesoria :=
      { gravedad := .grave, importeDelPerjuicio := euros 40000,
        importeDeLaSubvencionConcedida := euros 60000, concurreCircunstanciaDeLosParrafosBYC := true } }

/-- [LGS 62.2] [LGS 63.2] La accesoria procede por superar los 30.000 euros de perjuicio y el 50 por
ciento de la subvención, pero su gravedad no es la de la infracción imputada: el paso de la sanción
corta el ciclo. -/
example : ProcedeLaSancionNoPecuniaria conAccesoriaDesajustada.sancionAccesoria = true
    ∧ conAccesoriaDesajustada.SancionAccesoriaCoherente = false
      ∧ ¬ conAccesoriaDesajustada.Conforme := by decide

/-! ## Teoremas del ciclo -/

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] La ventana móvil corta el paso *de minimis* por sí
sola: con la elegibilidad del art. 13 cumplida, el exceso de 350.000 euros en el período de tres años
basta para que el ciclo no se complete. -/
theorem el_exceso_en_la_ventana_movil_corta_el_ciclo :
    conExcesoDeMinimis.PasoElegibilidad = true ∧ conExcesoDeMinimis.PasoMinimis = false
      ∧ ¬ conExcesoDeMinimis.Conforme := by decide

/-- [LGS 29.7.c] El pago porcentual a un intermediario o asesor sin justificación por el valor de mercado
cierra la concertación: el destinatario de la letra c) no se admite con independencia de lo que digan el
tope del art. 29.2 y los requisitos del art. 29.3, que `DestinatarioAdmitido` no mira. Como el paso de la
subcontratación exige las dos condiciones, ese solo fallo basta para cortarlo. -/
theorem el_pago_porcentual_sin_justificar_cierra_la_concertacion (e : EscenarioSubvencion)
    (hd : e.destinatario = .intermediarioConPagoPorcentual false) : e.DestinatarioAdmitido = false := by
  unfold DestinatarioAdmitido
  rw [hd]
  rw [la_justificacion_por_el_valor_de_mercado_decide_la_prohibicion false e.vinculada]
  rfl

/-- [LGS 29.7.c] Y con la justificación por el valor de mercado el mismo destinatario se admite: la letra
c) del apartado 7 no prohíbe el pago porcentual, solo el que no está justificado. -/
theorem el_pago_porcentual_justificado_admite_al_intermediario (e : EscenarioSubvencion)
    (hd : e.destinatario = .intermediarioConPagoPorcentual true) : e.DestinatarioAdmitido = true := by
  unfold DestinatarioAdmitido
  rw [hd]
  rw [la_justificacion_por_el_valor_de_mercado_decide_la_prohibicion true e.vinculada]
  rfl

/-- [LGS 37.1] [LGS 38.2] La deuda de reintegro nunca es menor que la cantidad a reintegrar: el interés de
demora se suma a lo que hay que devolver. -/
theorem la_deuda_comprende_la_cantidad_a_reintegrar (e : EscenarioSubvencion) :
    e.CuantiaDelReintegro ≤ e.DeudaDeReintegro := by
  unfold DeudaDeReintegro
  exact Nat.le_add_right (CuantiaDelReintegro e) (InteresesDeDemora e)

/-- [LGS 37.1] [LGS 38.2] El interés de demora crece con los días de devengo: alargar el período que va
del pago a la resolución de reintegro nunca reduce lo que se debe. -/
theorem los_intereses_crecen_con_los_dias (e : EscenarioSubvencion) (d d' : Nat) (h : d ≤ d') :
    CuantiaDelReintegro e * TipoDeInteresDeDemora e * d / (1000000 * e.diasDelAnio)
      ≤ CuantiaDelReintegro e * TipoDeInteresDeDemora e * d' / (1000000 * e.diasDelAnio) := by
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- [LGS 37.1] Sin causa del art. 37.1 no hay deuda de reintegro ni intereses que la acompañen: la deuda
entera vale cero. -/
theorem sin_causa_del_art37_1_no_hay_deuda (e : EscenarioSubvencion)
    (h : ProcedeElReintegro e.causasDeReintegro = false) : e.DeudaDeReintegro = 0 := by
  unfold DeudaDeReintegro InteresesDeDemora CuantiaDelReintegro
  rw [h]
  simp

/-- [LGS 38.2] La Ley de Presupuestos Generales del Estado desplaza al interés legal incrementado también
en el flujo: con un tipo del 3,75 por ciento, el interés de demora es ese y no el 4,0625 por ciento del
incremento. -/
theorem la_ley_de_presupuestos_desplaza_el_tipo_del_flujo (e : EscenarioSubvencion)
    (t : CentiPuntosBasicos) : { e with tipoDeLaLeyDePresupuestos := some t }.TipoDeInteresDeDemora
      = t := rfl

/-- [LGS 39.1] [LGS 42.4] La caducidad del procedimiento de reintegro corta el paso del reintegro y no
extingue la deuda: como no interrumpe la prescripción, la deuda sigue siendo exigible. -/
theorem la_caducidad_corta_el_procedimiento_pero_no_la_deuda (e : EscenarioSubvencion)
    (hc : e.HayCausaDeReintegro = true) (hp : e.Prescrita = false) (hcad : e.Caducada = true) :
    e.PasoReintegro = false ∧ e.ReintegroExigible = true := by
  refine ⟨?_, ?_⟩
  · unfold PasoReintegro
    rw [hc]
    simp [hcad]
  · unfold ReintegroExigible
    rw [hc]
    simp [hp]

/-- [LGS 60.4] [LGS 60.5] La multa máxima de una infracción grave o muy grave nunca supera el tope conjunto
del art. 60.5: del tanto al doble y del doble al triple caben siempre en el triple de la cantidad
indebidamente obtenida. -/
theorem la_multa_proporcional_cabe_en_el_tope_conjunto (g : Gravedad) (i : Centimos)
    (h : g ≠ .leve) : MultaProporcionalMaxima g i ≤ TopeConjuntoDeLasSancionesGraves i := by
  cases g with
  | leve => exact absurd rfl h
  | grave =>
      rw [la_multa_grave_llega_al_doble]
      unfold TopeConjuntoDeLasSancionesGraves
      rw [aplicarPuntosBasicos_30000]
      exact Nat.mul_le_mul_left i (by decide : 2 ≤ 3)
  | muyGrave =>
      rw [la_multa_muy_grave_llega_al_triple]
      unfold TopeConjuntoDeLasSancionesGraves
      rw [aplicarPuntosBasicos_30000]
      exact Nat.le_refl _

/-- [LGS 60.4] [LGS 60.5] Por eso un escenario con una infracción muy grave y ningún otro defecto cabe en
el tope: el máximo del art. 63.1 coincide con el del art. 60.5. -/
theorem el_tope_conjunto_no_reduce_la_multa_muy_grave (e : EscenarioSubvencion) (i : InfraccionMuyGrave)
    (hi : e.infraccion = some (.muyGrave i)) : e.CabeEnElTopeConjunto = true := by
  have h := la_multa_proporcional_cabe_en_el_tope_conjunto .muyGrave e.importeIndebidamenteObtenido
    (by decide)
  unfold CabeEnElTopeConjunto MultaMaxima TopeConjunto
  rw [hi]
  simpa using h

/-- [LGS 63.1, párrafo 2.º] El reintegro sin requerimiento solo exime de la sanción muy grave cuando la
infracción es de las letras b) o d) del art. 58: si la sanción deja de proceder por esa vía, la
infracción tiene que estar en el catálogo de las exentas. -/
theorem el_reintegro_sin_requerimiento_solo_exime_dos_letras (i : InfraccionMuyGrave)
    (h : ProcedeLaSancionMuyGrave i true = false) :
    ExentaSiHayReintegroSinRequerimiento i = true := by
  cases i <;>
    simp [ProcedeLaSancionMuyGrave, ExentaSiHayReintegroSinRequerimiento] at h ⊢

/-- [LGS 62.1] [LGS 63.1] La base de la multa proporcional es la cantidad indebidamente obtenida y no la
deuda de reintegro: sumarle los intereses del art. 38.2 subiría la multa por un concepto que no es el
que el precepto mide. -/
theorem el_interes_de_demora_no_es_base_de_la_multa :
    MultaProporcionalMaxima .muyGrave cicloCompleto.importeIndebidamenteObtenido
      < MultaProporcionalMaxima .muyGrave cicloCompleto.DeudaDeReintegro := by decide

/-- [Reglamento UE 2023/2831, art. 3.2] [LGS 37.1] Caber en el umbral *de minimis* no impide el reintegro
del art. 37.1: son dos regímenes independientes y el ciclo completo pasa por los dos. -/
theorem caber_en_minimis_no_impide_el_reintegro :
    cicloCompleto.PasoMinimis = true ∧ cicloCompleto.ReintegroExigible = true := by decide

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] [LGS 29.7.c] [LGS 37.1] [LGS 38.2] [LGS 60.5]
[LGS 63.1] Un escenario conforme ha pasado por los cinco controles del ciclo: la conjunción de
`Conforme` no deja ninguna vía en la que se conceda sin elegibilidad, sin *minimis* o con una
subcontratación prohibida, ni en la que se liquide un reintegro prescrito o una sanción fuera del tope. -/
theorem el_ciclo_conforme_ha_pasado_por_los_cinco_controles (e : EscenarioSubvencion)
    (h : e.Conforme) :
    e.PasoElegibilidad = true ∧ e.PasoMinimis = true ∧ e.PasoSubcontratacion = true ∧
      e.PasoReintegro = true ∧ e.PasoSancion = true := by
  unfold Conforme at h
  exact h

/-- [LGS 13.3bis] [Reglamento UE 2023/2831, art. 3.2] [LGS 29.7.c] [LGS 37.1] [LGS 38.2] [LGS 60.5]
[LGS 63.1] Y ninguno de los defectos de las variantes convive con un ciclo conforme: cada variante con un
solo fallo corta el flujo en su paso. -/
theorem ninguna_variante_con_un_fallo_es_conforme :
    ¬ conMorosidad.Conforme ∧ ¬ conExcesoDeMinimis.Conforme
      ∧ ¬ conIntermediarioSinJustificar.Conforme ∧ ¬ conReintegroPrescrito.Conforme
        ∧ ¬ conAccesoriaDesajustada.Conforme := by decide

end LeyEspanola.Subvenciones.FlujosSubvenciones
