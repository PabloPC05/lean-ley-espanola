import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Listas

/-!
# Estatuto de los Trabajadores. Despido colectivo y extinción por causas objetivas (arts. 51 a 53)

RDL 2/2015, texto refundido de la Ley del Estatuto de los Trabajadores, texto consolidado oficial del
BOE a 2026-12-04 (`fuentes/es/BOE-A-2015-11430.md`). El art. 51.2 está en la redacción de la
disposición final 8.2 de la Ley 3/2023 y el art. 53.4.b) en la de la disposición final 26.2 de la Ley
Orgánica 1/2025, con efectos de 3 de abril de 2025.

Se formaliza:
* [ET 51.1] las cuatro causas del despido colectivo (económica, técnica, organizativa y productiva),
  la disminución persistente de ingresos (tres trimestres consecutivos por debajo del mismo trimestre
  del año anterior), los umbrales en noventa días (diez trabajadores por debajo de cien, el diez por
  ciento entre cien y trescientos y treinta por encima de trescientos), el cómputo de las otras
  extinciones cuando son al menos cinco, la cesación total de la actividad con más de cinco
  trabajadores y la nulidad por fraude de ley en periodos sucesivos de noventa días;
* [ET 51.2] la duración máxima del periodo de consultas (treinta días naturales, quince en empresas de
  menos de cincuenta), su contenido mínimo, la comisión negociadora (una sola, trece miembros por
  parte, circunscrita a los centros afectados), la comisión representativa (constitución previa,
  siete o quince días, falta de constitución y constitución tardía), los extremos a) a g) del escrito,
  la memoria y la documentación, el informe de la Inspección en quince días, la buena fe, las dos
  mayorías del acuerdo, la mediación o el arbitraje sustitutorios dentro del mismo plazo, las
  actuaciones de la autoridad laboral sin paralizar el procedimiento, la comunicación del resultado y
  la caducidad a los quince días;
* [ET 51.3] el deber de dar cuenta de la venta de bienes cuando la extinción afecta a más del
  cincuenta por ciento de los trabajadores;
* [ET 51.4] la notificación individual conforme al art. 53.1 y los treinta días mínimos entre la
  apertura del periodo de consultas y la fecha de efectos del despido;
* [ET 51.5] la prioridad de permanencia de los representantes legales y las ampliaciones que admiten
  el convenio colectivo o el acuerdo del periodo de consultas;
* [ET 51.6] la impugnación de la decisión, la paralización de las acciones individuales por la demanda
  de los representantes y la impugnación de los acuerdos por la autoridad laboral;
* [ET 51.7] la fuerza mayor: constatación por la autoridad laboral cualquiera que sea el número de
  afectados, resolución en cinco días, efectos desde el hecho causante y Fondo de Garantía Salarial;
* [ET 51.8] la aplicación de las obligaciones de información aun cuando la decisión la tome la empresa
  dominante, sin que la falta de información exima;
* [ET 51.9] el convenio especial de los trabajadores de cincuenta y cinco o más años no mutualistas el
  1 de enero de 1967 en empresas no incursas en procedimiento concursal;
* [ET 51.10] el plan de recolocación externa: exigible por encima de cincuenta afectados, de seis
  meses como mínimo, con las tres medidas que enumera, sin coste para los trabajadores y no exigible
  en las empresas concursadas;
* [ET 51.11] la aportación económica al Tesoro Público cuando el despido colectivo incluye
  trabajadores de cincuenta o más años;
* [ET 52] la ineptitud conocida o sobrevenida tras la colocación efectiva y su relación con el
  periodo de prueba, la falta de adaptación a modificaciones técnicas razonables con curso previo y
  dos meses de espera, las causas del art. 51.1 en número inferior al umbral con la prioridad de
  permanencia de los representantes y la insuficiencia de consignación en las entidades sin ánimo de
  lucro, más la regla de que en el umbral o por encima de él rige el procedimiento del art. 51;
* [ET 53.1] los tres requisitos del acuerdo extintivo: comunicación escrita con la causa,
  indemnización de veinte días por año con el tope de doce mensualidades —con la excusa de la falta
  de liquidez en la causa económica del art. 52.c)— y preaviso de quince días con copia a la
  representación legal;
* [ET 53.2] la licencia de seis horas semanales sin pérdida de retribución durante el preaviso;
* [ET 53.3] el cauce de impugnación del despido disciplinario;
* [ET 53.4] la nulidad por móvil discriminatorio o violación de derechos fundamentales y los supuestos
  objetivos de las letras a), b) y c) tal como están en el texto consolidado a 2026-12-04 (suspensión
  del art. 45.1.d) y e), permiso parental del art. 48 bis, enfermedad por embarazo, parto o lactancia,
  preaviso que termina dentro de esos periodos, embarazo, permisos del art. 37.3.b), 37.4, 37.5 y
  37.6, adaptaciones del art. 34.8, excedencia del art. 46.3, víctimas de violencia de género o
  sexual y reintegro tras la suspensión del art. 45.1.d) con menos de doce meses), el salvo por
  procedencia por motivos no relacionados, la calificación del resto de los supuestos y el efecto del
  preaviso omitido y del error excusable en el cálculo de la indemnización;
* [ET 53.5] los efectos de la calificación: consolidación de la indemnización y desempleo no imputable
  en la procedencia, reintegro de la indemnización en la readmisión tras la improcedencia y descuento
  en la compensación económica.

No formalizado (y por qué):
- [ET 52] no formalizado en parte: la letra d) está derogada por la Ley 1/2020, de 15 de julio, de
  modo que el catálogo de causas tiene cuatro letras y no cinco; el modelo no la modela y esta lista
  deja constancia de que la ausencia es la del texto consolidado.
- [ET 51.2] no formalizado en parte: la «negociación de buena fe» es un estándar de conducta que el
  expediente no permite comprobar, y el modelo lo recibe como dato declarado (`BuenaFe`); la
  intervención como interlocutores se rige por el art. 41.4, que este módulo no reproduce y que recibe
  como remisión (`Interlocucion`). El resto de los párrafos del apartado tiene regla y está
  formalizado.
- [ET 51.7] no formalizado en parte: el procedimiento reglamentario de constatación de la fuerza mayor
  y los medios de prueba de la solicitud se remiten a «sus disposiciones de desarrollo reglamentario»;
  el modelo comprueba lo que fija el precepto (constatación, plazo de cinco días, efectos y FOGASA).
- [ET 51.11] no formalizado en parte: la cuantía y las condiciones de la aportación al Tesoro se
  remiten a «lo establecido legalmente»; el modelo comprueba el hecho que la activa (trabajadores de
  cincuenta o más años incluidos en el despido colectivo) y su destino, no la cuantía.

Simplificaciones:
* La indemnización del art. 53.1.b) se cuenta en días de salario con división entera: veinte días por
  año de servicio, prorrateados por meses, y un tope de doce mensualidades que se convierte en días
  con `Parametros.diasPorMensualidad`. El texto no dice cuántos días tiene una mensualidad.
  Caso: dieciocho meses de servicio dan treinta días de salario y no veinte; cuarenta años de servicio
  dan trescientos sesenta días de salario porque el tope corta en doce mensualidades.
  Fuente: art. 53.1.b) ET, «veinte días por año de servicio, prorrateándose por meses los periodos de
  tiempo inferiores a un año y con un máximo de doce mensualidades».
* La indemnización se trunca a días enteros de salario en lugar de arrastrar fracciones de día.
  Caso: once meses de servicio dan dieciocho días de salario (220/12) y no dieciocho días y un tercio.
  Fuente: art. 53.1.b) ET, que prorratea «por meses» y no fija la fracción de día.
* Los umbrales de plantilla del art. 51.1 se comprueban sin fracciones: el diez por ciento del tramo
  entre cien y trescientos se contrasta con `plantilla ≤ 10 * afectados`, que es la misma desigualdad
  que «afectados ≥ plantilla/10» redondeando hacia arriba, como exige contar trabajadores enteros.
  Caso: en una plantilla de 105 trabajadores hacen falta once extinciones (el 10 % de 105 es 10,5) y
  con diez no se alcanza el umbral.
  Fuente: art. 51.1.b) ET, «el diez por ciento del número de trabajadores de la empresa».
* Las edades, la plantilla, los afectados y los días son números naturales; no se modelan las
  categorías profesionales, los grupos ni las cuantías en euros, que el texto menciona pero no fija.
  Caso: dos empresas de la misma plantilla y los mismos afectados alcanzan o no el umbral solo por la
  plantilla, sin que importe la clasificación profesional de los afectados.
  Fuente: art. 51.2.b) y c) ET, que exigen consignar la clasificación profesional sin darle efecto
  sobre los umbrales.

Interpretaciones:
* [ET 52] b) El precepto deja pasar dos meses «desde que se introdujo la modificación o desde que
  finalizó la formación dirigida a la adaptación». El modelo mide desde el fin de la formación
  (lectura adoptada, porque el curso es previo y posterior a la modificación) y la lectura alternativa
  —que basta el plazo desde la modificación— queda en `Criterios.dosMesesDesdeElFinDeLaFormacion`.
  Caso: modificación hace seis meses y formación terminada hace un mes: con la lectura adoptada el
  despido no procede todavía; con la otra sí.
  Fuente: art. 52.b) ET, que ordena ofrecer el curso «previamente» y sitúa la espera «desde que se
  introdujo la modificación o desde que finalizó la formación».
* [ET 53.4] El salvo del precepto se refiere a los motivos «no relacionados con el embarazo o con el
  ejercicio del derecho a los permisos y excedencia señalados», y la letra b) protege además a las
  víctimas de violencia de género o sexual, de las que el salvo no dice nada. El modelo aplica el
  salvo a las tres letras («en esos casos») y deja la duda sobre las víctimas en
  `Criterios.elSalvoAlcanzaALasVictimas`.
  Caso: trabajadora víctima de violencia de género a la que se despide acreditando la causa económica y
  un motivo ajeno a la violencia: con la lectura adoptada el despido es procedente y con la otra nulo.
  Fuente: art. 53.4 ET, párrafo cuarto (el salvo) y letra b) (las víctimas), y el mismo esquema en el
  art. 55.5 ET.

Dudas:
* [ET 51.10] El plan de recolocación se exige por «más de cincuenta trabajadores» afectados y el
  art. 51.11 toma como referencia los «trabajadores de cincuenta o más años»: el modelo cuenta
  afectados y edad por separado y no toma la edad como número de afectados.
  Caso: un despido de cincuenta trabajadores, uno de ellos de cincuenta y cinco años, no exige plan de
  recolocación (no pasa de cincuenta) y sí la aportación al Tesoro.
  Fuente: art. 51.10 ET y art. 51.11 ET.

Laguna: [ET 53.2] reconoce la licencia de seis horas «durante el periodo de preaviso» y el art. 53.4
permite no conceder el preaviso abonando los salarios del periodo: el texto no dice si en ese caso
subsiste la licencia. El modelo la anuda al preaviso efectivamente concedido
(`DebeSalariosDelPreaviso`), de modo que quien no lo concede debe los salarios pero el trabajador no
llega a disfrutar de las seis horas.

Fricción: [ET 51.1] y [ET 51.10] usan el mismo número, cincuenta, con significados distintos: en el
art. 51.1 es el límite inferior del tramo del diez por ciento (empresas de menos de cincuenta
trabajadores en el art. 51.2) y en el art. 51.10 es el número de afectados que hace exigible el plan
de recolocación. Una empresa de cuarenta y nueve trabajadores que despide a veintinueve por cesación
total no debe plan de recolocación y una de cincuenta y uno que despide a cincuenta y uno sí.
-/

namespace LeyEspanola.ET.DespidoColectivoYObjetivo

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 52.b): ¿el plazo de dos meses se cuenta desde el fin de la formación (`true`, lectura
  adoptada) o basta con que hayan pasado desde que se introdujo la modificación (`false`)?
  Caso: modificación hace seis meses y formación terminada hace un mes: con `true` no procede el
  despido y con `false` sí.
  Fuente: art. 52.b) ET, «desde que se introdujo la modificación o desde que finalizó la formación
  dirigida a la adaptación». -/
  dosMesesDesdeElFinDeLaFormacion : Bool := true
  /-- Art. 53.4: ¿el salvo por procedencia «por motivos no relacionados con el embarazo o con el
  ejercicio del derecho a los permisos y excedencia» alcanza también al supuesto de las víctimas de
  violencia de género o sexual, que está en la misma letra b)? `true` = sí, el salvo cubre las tres
  letras (lectura adoptada, porque el texto dice «en esos casos»); `false` = no, porque los motivos
  que enumera son solo el embarazo y los permisos y la excedencia.
  Caso: víctima de violencia de género despedida con causa económica acreditada y por un motivo ajeno:
  con `true` procede el despido y con `false` es nulo.
  Fuente: art. 53.4 ET, párrafo cuarto y letra b). -/
  elSalvoAlcanzaALasVictimas : Bool := true

/-! ## Parámetros que el texto no fija -/

/-- Cifras que el texto no da y que el modelo necesita para contar en días. -/
structure Parametros where
  /-- Días de salario que se toman por mensualidad al aplicar el tope de «doce mensualidades» del
  art. 53.1.b).
  Caso: con veinte días por mensualidad el tope son doscientos cuarenta días de salario y con treinta,
  trescientos sesenta.
  Fuente: el art. 53.1.b) ET no dice cuántos días tiene la mensualidad. -/
  diasPorMensualidad : Nat := 30

/-! ## Un periodo de días

Los periodos con inicio y fin que el art. 53.4 compara con el preaviso concedido. -/

/-- Un periodo de días, con su primer y su último día. -/
structure Periodo where
  inicio : Dia := 0
  fin : Dia := 0
  deriving Repr, DecidableEq

/-- El día cae dentro del periodo. -/
def Periodo.Contiene (p : Periodo) (d : Dia) : Prop := p.inicio ≤ d ∧ d ≤ p.fin

instance (p : Periodo) (d : Dia) : Decidable (p.Contiene d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-! ## Art. 51.1. Causas del despido colectivo -/

/-- Causas legales del despido colectivo. El art. 51.1 las enumera y este tipo las agota: una extinción
fundada en otra cosa no es despido colectivo por más que supere los umbrales. -/
inductive CausaColectiva where
  /-- «Cuando de los resultados de la empresa se desprenda una situación económica negativa». -/
  | economica
  /-- «Cambios, entre otros, en el ámbito de los medios o instrumentos de producción». -/
  | tecnica
  /-- «Cambios, entre otros, en el ámbito de los sistemas y métodos de trabajo del personal o en el
  modo de organizar la producción». -/
  | organizativa
  /-- «Cambios, entre otros, en la demanda de los productos o servicios que la empresa pretende
  colocar en el mercado». -/
  | productiva
  deriving Repr, DecidableEq

/-- Un trimestre: ingresos ordinarios o ventas del trimestre y del mismo trimestre del año anterior. -/
structure Trimestre where
  ingresos : Nat := 0
  ingresosDelAnioAnterior : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 51.1] El trimestre registra un nivel de ingresos inferior al del mismo trimestre del año
anterior. -/
def Trimestre.EnDescenso (t : Trimestre) : Prop := t.ingresos < t.ingresosDelAnioAnterior

instance (t : Trimestre) : Decidable t.EnDescenso := inferInstanceAs (Decidable (_ < _))

/-- [ET 51.1] La disminución es persistente «si durante tres trimestres consecutivos el nivel de
ingresos ordinarios o ventas de cada trimestre es inferior al registrado en el mismo trimestre del año
anterior». -/
def DisminucionPersistente (trimestres : List Trimestre) : Prop :=
  3 ≤ trimestres.length ∧ trimestres.all (fun t => decide t.EnDescenso) = true

instance (trimestres : List Trimestre) : Decidable (DisminucionPersistente trimestres) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.1] Dos trimestres en descenso no bastan para la persistencia. -/
example : ¬ DisminucionPersistente [⟨100, 200⟩, ⟨100, 200⟩] := by decide

/-- [ET 51.1] Tres trimestres consecutivos en descenso hacen persistente la disminución, aunque la
caída sea de un solo euro en cada uno. -/
example : DisminucionPersistente [⟨99, 100⟩, ⟨98, 200⟩, ⟨97, 300⟩] := by decide

/-- [ET 51.1] Si uno de los tres trimestres no baja respecto del mismo trimestre del año anterior, la
disminución no es persistente. -/
example : ¬ DisminucionPersistente [⟨99, 100⟩, ⟨300, 200⟩, ⟨97, 300⟩] := by decide

/-- [ET 51.1] La persistencia exige tres trimestres: dos descensos no la producen aunque el tercer
trimestre no exista todavía. -/
theorem dos_trimestres_no_son_persistentes (t₁ t₂ : Trimestre) :
    ¬ DisminucionPersistente [t₁, t₂] := by
  intro h
  have hl := h.1
  simp at hl

/-- Resultados de la empresa: pérdidas y serie de trimestres. -/
structure Resultados where
  /-- Hay pérdidas actuales. -/
  perdidasActuales : Bool := false
  /-- Hay pérdidas previstas. -/
  perdidasPrevistas : Bool := false
  /-- Serie de trimestres, del más antiguo al más reciente. -/
  trimestres : List Trimestre := []
  deriving Repr, DecidableEq

/-- Cambios que el art. 51.1 pone como ejemplo de cada causa no económica. -/
structure Cambios where
  enMediosOInstrumentosDeProduccion : Bool := false
  enSistemasYMetodosDeTrabajo : Bool := false
  enElModoDeOrganizarLaProduccion : Bool := false
  enLaDemandaDeProductosOServicios : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.1] Concurrencia de la causa: la económica, por pérdidas actuales o previstas o por la
disminución persistente de ingresos; la técnica, por cambios en los medios o instrumentos de
producción; la organizativa, por cambios en los sistemas y métodos de trabajo o en el modo de organizar
la producción; la productiva, por cambios en la demanda.

Interpretación: el precepto dice «en casos tales como» y «entre otros», de modo que los enumera como
ejemplos; el modelo toma esos supuestos como suficientes, que es lo que el texto permite comprobar.
Caso: una empresa sin pérdidas y sin tres trimestres en descenso no tiene causa económica aunque su
facturación se haya hundido en dos trimestres.
Fuente: art. 51.1 ET, párrafos segundo, tercero y cuarto. -/
def ConcurreLaCausa (causa : CausaColectiva) (r : Resultados) (k : Cambios) : Prop :=
  match causa with
  | .economica =>
    r.perdidasActuales = true ∨ r.perdidasPrevistas = true ∨
      DisminucionPersistente r.trimestres
  | .tecnica => k.enMediosOInstrumentosDeProduccion = true
  | .organizativa =>
    k.enSistemasYMetodosDeTrabajo = true ∨ k.enElModoDeOrganizarLaProduccion = true
  | .productiva => k.enLaDemandaDeProductosOServicios = true

instance (causa : CausaColectiva) (r : Resultados) (k : Cambios) :
    Decidable (ConcurreLaCausa causa r k) := by
  unfold ConcurreLaCausa
  split <;> infer_instance

/-- [ET 51.1] Las pérdidas previstas bastan para la causa económica, sin necesidad de que sean
actuales. -/
example : ConcurreLaCausa .economica { perdidasPrevistas := true } {} := by decide

/-- [ET 51.1] Sin pérdidas y sin tres trimestres consecutivos en descenso no hay causa económica. -/
example : ¬ ConcurreLaCausa .economica { trimestres := [⟨100, 200⟩, ⟨100, 200⟩] } {} := by decide

/-- [ET 51.1] Un cambio en los medios de producción da causa técnica aunque no haya ningún cambio
organizativo. -/
example : ConcurreLaCausa .tecnica {} { enMediosOInstrumentosDeProduccion := true } := by decide

/-- [ET 51.1] Un cambio en el modo de organizar la producción es causa organizativa y no técnica. -/
theorem organizar_la_produccion_no_es_causa_tecnica :
    ConcurreLaCausa .organizativa {} { enElModoDeOrganizarLaProduccion := true } ∧
      ¬ ConcurreLaCausa .tecnica {} { enElModoDeOrganizarLaProduccion := true } := by decide

/-- [ET 51.1] La causa productiva exige un cambio en la demanda y no lo suple ningún cambio interno. -/
theorem la_causa_productiva_mira_la_demanda :
    ¬ ConcurreLaCausa .productiva {} { enMediosOInstrumentosDeProduccion := true,
      enSistemasYMetodosDeTrabajo := true, enElModoDeOrganizarLaProduccion := true } ∧
      ConcurreLaCausa .productiva {} { enLaDemandaDeProductosOServicios := true } := by decide

/-! ## Art. 51.1. Umbrales en el periodo de noventa días -/

/-- [ET 51.1] Tramos de plantilla a los que el párrafo primero ata cada umbral: menos de cien
trabajadores, entre cien y trescientos y más de trescientos. -/
inductive Tramo where
  | menosDeCien
  | entreCienYTrescientos
  | masDeTrescientos
  deriving Repr, DecidableEq

/-- [ET 51.1] Tramo de una plantilla. Los límites son los del texto: cien queda en el tramo del diez
por ciento y trescientos también, porque la letra c) empieza en «más de trescientos». -/
def tramo (plantilla : Nat) : Tramo :=
  if plantilla < 100 then .menosDeCien
  else if plantilla ≤ 300 then .entreCienYTrescientos
  else .masDeTrescientos

/-- [ET 51.1] El umbral se alcanza con diez trabajadores en las empresas de menos de cien, con el diez
por ciento entre cien y trescientos —comprobado como `plantilla ≤ 10 * afectados`, sin fracciones— y
con treinta en las de más de trescientos. -/
def AlcanzaElUmbral (plantilla afectados : Nat) : Prop :=
  if plantilla < 100 then 10 ≤ afectados
  else if plantilla ≤ 300 then plantilla ≤ 10 * afectados
  else 30 ≤ afectados

instance (plantilla afectados : Nat) : Decidable (AlcanzaElUmbral plantilla afectados) := by
  unfold AlcanzaElUmbral
  split <;> infer_instance

/-- [ET 51.1] Los límites de los tramos son los del texto. -/
example : tramo 99 = .menosDeCien ∧ tramo 100 = .entreCienYTrescientos ∧
    tramo 300 = .entreCienYTrescientos ∧ tramo 301 = .masDeTrescientos := by decide

/-- [ET 51.1] Con noventa y nueve trabajadores bastan diez; con nueve no se alcanza el umbral. -/
example : AlcanzaElUmbral 99 10 ∧ ¬ AlcanzaElUmbral 99 9 := by decide

/-- [ET 51.1] Con doscientos trabajadores el umbral es el diez por ciento: veinte sí y diecinueve no. -/
example : AlcanzaElUmbral 200 20 ∧ ¬ AlcanzaElUmbral 200 19 := by decide

/-- [ET 51.1] Con cuatrocientos trabajadores bastan treinta y no veintinueve. -/
example : AlcanzaElUmbral 400 30 ∧ ¬ AlcanzaElUmbral 400 29 := by decide

/-- [ET 51.1] El diez por ciento se redondea hacia arriba porque se cuentan trabajadores enteros: en
una plantilla de 105 hacen falta once extinciones. -/
theorem el_diez_por_ciento_redondea_hacia_arriba :
    AlcanzaElUmbral 105 11 ∧ ¬ AlcanzaElUmbral 105 10 := by decide

/-- [ET 51.1] El mismo número —treinta— sirve para una plantilla de trescientos y para una de
trescientos uno, porque el tramo cambia en el trescientos uno y la letra c) fija una cifra y no un
porcentaje. -/
theorem el_umbral_salta_en_el_trescientos_uno :
    AlcanzaElUmbral 300 30 ∧ AlcanzaElUmbral 301 30 ∧ tramo 300 ≠ tramo 301 := by decide

/-- Extinciones de contratos en el periodo de referencia de noventa días. -/
structure Extinciones where
  /-- Trabajadores que ocupa la empresa. -/
  plantilla : Nat := 0
  /-- Extinciones por las causas del art. 51.1 en el periodo. -/
  afectados : Nat := 0
  /-- Otras extinciones por iniciativa del empresario, por motivos no inherentes a la persona del
  trabajador distintos de la expiración del tiempo convenido del art. 49.1.c). -/
  otrasExtinciones : Nat := 0
  /-- La extinción se produce por cesación total de la actividad empresarial. -/
  cesacionTotal : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.1] «Se tendrán en cuenta asimismo cualesquiera otras [extinciones] ... siempre que su
número sea, al menos, de cinco»: por debajo de cinco no se computan en absoluto. -/
def Extinciones.otrasComputables (e : Extinciones) : Nat :=
  if 5 ≤ e.otrasExtinciones then e.otrasExtinciones else 0

/-- [ET 51.1] Número de extinciones que se computan: las de las causas del artículo más las otras,
cuando llegan a cinco. -/
def Extinciones.total (e : Extinciones) : Nat := e.afectados + e.otrasComputables

/-- [ET 51.1] Cuatro otras extinciones no se computan y la quinta abre el cómputo: el párrafo quinto
del apartado pone el mínimo en cinco. -/
theorem las_otras_extinciones_cuentan_desde_cinco :
    (⟨99, 7, 4, false⟩ : Extinciones).total = 7 ∧
      (⟨99, 7, 5, false⟩ : Extinciones).total = 12 ∧
        AlcanzaElUmbral 99 7 ∧ ¬ AlcanzaElUmbral 99 12 := by decide

/-- [ET 51.1] Cesación total de la actividad: extinción de la totalidad de la plantilla, con más de
cinco trabajadores afectados. -/
def EsDespidoColectivoPorCesacion (e : Extinciones) : Prop :=
  e.cesacionTotal = true ∧ e.afectados = e.plantilla ∧ 5 < e.afectados

instance (e : Extinciones) : Decidable (EsDespidoColectivoPorCesacion e) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 51.1] La cesación total de la actividad es despido colectivo con más de cinco trabajadores
afectados aunque la plantilla no llegue al umbral del párrafo primero: seis trabajadores cesados en su
totalidad no alcanzan los diez y sí son despido colectivo por la vía de la cesación. -/
theorem la_cesacion_total_no_necesita_umbral :
    ¬ AlcanzaElUmbral 6 6 ∧
      EsDespidoColectivoPorCesacion { plantilla := 6, afectados := 6, cesacionTotal := true } := by
  decide

/-- [ET 51.1] Cinco trabajadores y cesación total no son despido colectivo: el texto exige «más de
cinco». -/
example : ¬ EsDespidoColectivoPorCesacion { plantilla := 5, afectados := 5, cesacionTotal := true } :=
  by decide

/-- [ET 51.1] Seis trabajadores y cesación total sí lo son. -/
example : EsDespidoColectivoPorCesacion
    { plantilla := 6, afectados := 6, cesacionTotal := true } := by decide

/-- [ET 51.1] La cesación total exige que la extinción afecte a la totalidad de la plantilla: con cien
trabajadores y seis afectados no hay despido colectivo por esa vía. -/
theorem la_cesacion_parcial_no_es_cesacion_total (e : Extinciones) (h : e.afectados < e.plantilla) :
    ¬ EsDespidoColectivoPorCesacion e := by
  intro hc
  have heq := hc.2.1
  rw [heq] at h
  exact Nat.lt_irrefl _ h

/-- [ET 51.1] Despido colectivo por los umbrales del párrafo primero o por cesación total de la
actividad. -/
def EsDespidoColectivo (e : Extinciones) : Prop :=
  AlcanzaElUmbral e.plantilla e.total ∨ EsDespidoColectivoPorCesacion e

instance (e : Extinciones) : Decidable (EsDespidoColectivo e) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 51.1] Un despido fundado en causa económica, técnica, organizativa o productiva que alcanza los
umbrales o cesa la actividad. -/
structure Colectivo where
  extinciones : Extinciones := {}
  causa : CausaColectiva := .economica
  resultados : Resultados := {}
  cambios : Cambios := {}
  deriving Repr, DecidableEq

/-- [ET 51.1] Hay despido colectivo cuando la extinción está «fundada en causas económicas, técnicas,
organizativas o de producción» y además alcanza los umbrales. -/
def Colectivo.Valido (c : Colectivo) : Prop :=
  ConcurreLaCausa c.causa c.resultados c.cambios ∧ EsDespidoColectivo c.extinciones

instance (c : Colectivo) : Decidable c.Valido := by
  unfold Colectivo.Valido
  infer_instance

/-- [ET 51.1] Superar los umbrales no basta: sin causa económica, técnica, organizativa o productiva
no hay despido colectivo. -/
theorem sin_causa_no_hay_despido_colectivo (c : Colectivo)
    (h : ¬ ConcurreLaCausa c.causa c.resultados c.cambios) : ¬ c.Valido := by
  intro hv
  exact h hv.1

/-- [ET 51.1] Una empresa de 120 trabajadores que extingue 12 por causa económica: el diez por ciento
justo alcanza el umbral y el despido es colectivo. -/
example : Colectivo.Valido
    { extinciones := { plantilla := 120, afectados := 12 }
      causa := .economica, resultados := { perdidasActuales := true } } := by decide

/-- [ET 51.1] La misma empresa y las mismas extinciones sin causa acreditada no son despido colectivo. -/
example : ¬ Colectivo.Valido
    { extinciones := { plantilla := 120, afectados := 12 }, causa := .economica } := by decide

/-! ## Art. 51.1. Fraude de ley en periodos sucesivos -/

/-- Cada tanda de extinciones al amparo del art. 52.c) en un periodo de noventa días. -/
structure Tanda where
  extinciones : Extinciones := {}
  /-- Las extinciones se hacen al amparo del art. 52.c). -/
  alAmparoDel52c : Bool := false
  deriving Repr, DecidableEq

/-- Tandas sucesivas de noventa días y las circunstancias que el art. 51.1 contrasta. -/
structure Encadenamiento where
  primera : Tanda := {}
  segunda : Tanda := {}
  /-- Concurren causas nuevas que justifican la segunda tanda. -/
  causasNuevas : Bool := false
  /-- La empresa actúa «con el objeto de eludir las previsiones» del artículo. -/
  conObjetoDeEludir : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.1] Extinciones del art. 52.c) en periodos sucesivos de noventa días, por debajo de los
umbrales, sin causas nuevas y con el objeto de eludir el artículo: son nulas por fraude de ley.

Interpretación: el «objeto de eludir» es un elemento subjetivo que el expediente declara; el modelo lo
toma como dato y no lo presume del simple encadenamiento.
Caso: dos tandas de nueve extinciones en una empresa de 300 trabajadores: sin declaración de propósito
no hay fraude y con ella la segunda tanda es nula.
Fuente: art. 51.1 ET, párrafo sexto. -/
def Encadenamiento.EnFraude (e : Encadenamiento) : Prop :=
  e.primera.alAmparoDel52c = true ∧ e.segunda.alAmparoDel52c = true ∧
    ¬ AlcanzaElUmbral e.primera.extinciones.plantilla e.primera.extinciones.total ∧
      ¬ AlcanzaElUmbral e.segunda.extinciones.plantilla e.segunda.extinciones.total ∧
        e.causasNuevas = false ∧ e.conObjetoDeEludir = true

instance (e : Encadenamiento) : Decidable e.EnFraude := by
  unfold Encadenamiento.EnFraude
  infer_instance

/-- [ET 51.1] Las nuevas extinciones en fraude de ley «serán declaradas nulas y sin efecto». -/
def Encadenamiento.SurtenEfecto (e : Encadenamiento) : Prop := ¬ e.EnFraude

instance (e : Encadenamiento) : Decidable e.SurtenEfecto :=
  inferInstanceAs (Decidable ¬_)

/-- [ET 51.1] Dos tandas de nueve extinciones en una empresa de 300 trabajadores, con propósito de
eludir y sin causas nuevas, son fraude de ley: la segunda no surte efecto. -/
example : ¬ (Encadenamiento.SurtenEfecto
    { primera := { extinciones := { plantilla := 300, afectados := 9 }, alAmparoDel52c := true }
      segunda := { extinciones := { plantilla := 300, afectados := 9 }, alAmparoDel52c := true }
      conObjetoDeEludir := true }) := by decide

/-- [ET 51.1] El fraude no exige que la suma de las dos tandas alcance el umbral: dieciocho
extinciones en una plantilla de 300 siguen por debajo de treinta y la segunda tanda es igualmente
nula. -/
theorem el_fraude_no_exige_alcanzar_el_umbral :
    ¬ AlcanzaElUmbral 300 (9 + 9) ∧
      ¬ (Encadenamiento.SurtenEfecto
        { primera := { extinciones := { plantilla := 300, afectados := 9 }, alAmparoDel52c := true }
          segunda := { extinciones := { plantilla := 300, afectados := 9 }, alAmparoDel52c := true }
          conObjetoDeEludir := true }) := by decide

/-- [ET 51.1] Con causas nuevas que justifican la segunda tanda no hay fraude aunque el número sea el
mismo. -/
theorem con_causas_nuevas_no_hay_fraude (e : Encadenamiento) (h : e.causasNuevas = true) :
    e.SurtenEfecto := by
  intro hf
  have hnc := hf.2.2.2.2.1
  rw [h] at hnc
  simp at hnc

/-- [ET 51.1] Sin propósito de eludir tampoco hay fraude: el precepto lo exige expresamente. -/
theorem sin_proposito_no_hay_fraude (e : Encadenamiento) (h : e.conObjetoDeEludir = false) :
    e.SurtenEfecto := by
  intro hf
  have hp := hf.2.2.2.2.2
  rw [h] at hp
  simp at hp

/-- [ET 51.1] El fraude requiere que las extinciones se hagan al amparo del art. 52.c): las que se
hacen por otra vía no encadenan por esta regla. -/
theorem sin_amparo_del_52c_no_hay_fraude (e : Encadenamiento) (h : e.segunda.alAmparoDel52c = false) :
    e.SurtenEfecto := by
  intro hf
  have ha := hf.2.1
  rw [h] at ha
  simp at ha

/-! ## Art. 51.2. El periodo de consultas -/

/-- [ET 51.2] Duración máxima del periodo de consultas: treinta días naturales, o quince en el caso de
empresas de menos de cincuenta trabajadores. -/
def diasMaximosDeConsultas (plantilla : Nat) : Nat := if plantilla < 50 then 15 else 30

/-- Un periodo de consultas de un despido colectivo. -/
structure Consultas where
  /-- Trabajadores que ocupa la empresa. -/
  plantilla : Nat := 0
  /-- Días naturales que ha durado el periodo de consultas. -/
  dias : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 51.2] El periodo de consultas no puede pasar del máximo que el precepto fija según la
plantilla. -/
def Consultas.DentroDelPlazo (c : Consultas) : Prop := c.dias ≤ diasMaximosDeConsultas c.plantilla

instance (c : Consultas) : Decidable c.DentroDelPlazo := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.2] En una empresa de cuarenta y nueve trabajadores el máximo es de quince días naturales. -/
example : Consultas.DentroDelPlazo { plantilla := 49, dias := 15 } := by decide

/-- [ET 51.2] Y dieciséis días se pasan del máximo. -/
example : ¬ Consultas.DentroDelPlazo { plantilla := 49, dias := 16 } := by decide

/-- [ET 51.2] Con cincuenta trabajadores el máximo pasa a treinta días: los dieciséis días de una
empresa de cuarenta y nueve estarían en plazo en una de cincuenta. -/
theorem el_maximo_salta_en_los_cincuenta :
    diasMaximosDeConsultas 49 = 15 ∧ diasMaximosDeConsultas 50 = 30 ∧
      Consultas.DentroDelPlazo { plantilla := 50, dias := 16 } ∧
        ¬ Consultas.DentroDelPlazo { plantilla := 49, dias := 16 } := by decide

/-- [ET 51.2] Con treinta días naturales el periodo está en plazo y con treinta y uno no. -/
example : Consultas.DentroDelPlazo { plantilla := 500, dias := 30 } ∧
    ¬ Consultas.DentroDelPlazo { plantilla := 500, dias := 31 } := by decide

/-- Contenido mínimo de la consulta: evitar o reducir los despidos y atenuar sus consecuencias con
medidas sociales de acompañamiento. -/
structure ObjetoDeLaConsulta where
  /-- Se ha tratado de las posibilidades de evitar o reducir los despidos colectivos. -/
  posibilidadesDeEvitarOReducir : Bool := false
  /-- Se ha tratado de atenuar sus consecuencias con medidas sociales de acompañamiento (recolocación,
  formación o reciclaje). -/
  medidasSocialesDeAcompanamiento : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.2] La consulta «deberá versar, como mínimo, sobre las posibilidades de evitar o reducir los
despidos colectivos y de atenuar sus consecuencias mediante el recurso a medidas sociales de
acompañamiento». -/
def ObjetoDeLaConsulta.CumpleElMinimo (o : ObjetoDeLaConsulta) : Prop :=
  o.posibilidadesDeEvitarOReducir = true ∧ o.medidasSocialesDeAcompanamiento = true

instance (o : ObjetoDeLaConsulta) : Decidable o.CumpleElMinimo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.2] Una consulta que solo habla de recolocaciones cumple el mínimo; la que solo habla de
evitar despidos, no. -/
example : ObjetoDeLaConsulta.CumpleElMinimo { medidasSocialesDeAcompanamiento := true } ∧
    ¬ ObjetoDeLaConsulta.CumpleElMinimo { posibilidadesDeEvitarOReducir := true } := by decide

/-- [ET 51.2] La comisión negociadora: una sola, con un máximo de trece miembros por cada parte y
circunscrita a los centros de trabajo afectados. -/
structure ComisionNegociadora where
  /-- Miembros que designa cada una de las dos partes. -/
  miembrosPorParte : Nat := 0
  /-- Centros de trabajo a los que se circunscribe la consulta. -/
  centrosDeLaConsulta : Nat := 0
  /-- Centros de trabajo afectados por el procedimiento. -/
  centrosAfectados : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 51.2] La composición se ajusta al precepto: hasta trece miembros por parte y sin salir de los
centros afectados. -/
def ComisionNegociadora.Cumple (c : ComisionNegociadora) : Prop :=
  c.miembrosPorParte ≤ 13 ∧ c.centrosDeLaConsulta ≤ c.centrosAfectados

instance (c : ComisionNegociadora) : Decidable c.Cumple :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.2] Trece miembros por parte cumplen; catorce no. -/
example : ComisionNegociadora.Cumple { miembrosPorParte := 13, centrosDeLaConsulta := 2,
    centrosAfectados := 2 } ∧
    ¬ ComisionNegociadora.Cumple { miembrosPorParte := 14, centrosDeLaConsulta := 2,
      centrosAfectados := 2 } := by decide

/-- [ET 51.2] La consulta no puede extenderse a centros que no están afectados por el procedimiento. -/
example : ¬ ComisionNegociadora.Cumple { miembrosPorParte := 5, centrosDeLaConsulta := 3,
    centrosAfectados := 2 } := by decide

/-- [ET 51.2] Constitución de la comisión representativa de los trabajadores. -/
structure Constitucion where
  /-- Alguno de los centros que va a estar afectado no cuenta con representantes legales. -/
  hayCentroSinRepresentantesLegales : Bool := false
  /-- Día de la comunicación fehaciente de la intención de iniciar el procedimiento. -/
  comunicacion : Dia := 0
  /-- Día en que la comisión queda constituida. -/
  constitucion : Dia := 0
  deriving Repr, DecidableEq

/-- [ET 51.2] Plazo máximo para constituir la comisión representativa: siete días desde la
comunicación, o quince si alguno de los centros afectados no tiene representantes legales. -/
def diasParaConstituirLaComision (hayCentroSinRepresentantesLegales : Bool) : Nat :=
  if hayCentroSinRepresentantesLegales then 15 else 7

/-- [ET 51.2] La comisión queda constituida dentro del plazo máximo. -/
def Constitucion.EnPlazo (c : Constitucion) : Prop :=
  c.constitucion ≤ c.comunicacion + diasParaConstituirLaComision c.hayCentroSinRepresentantesLegales

instance (c : Constitucion) : Decidable c.EnPlazo := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.2] Con todos los centros representados el plazo es de siete días: el séptimo vale y el
octavo no. -/
example : Constitucion.EnPlazo { comunicacion := 100, constitucion := 107 } ∧
    ¬ Constitucion.EnPlazo { comunicacion := 100, constitucion := 108 } := by decide

/-- [ET 51.2] Si un centro afectado no tiene representantes, el plazo es de quince días. -/
example : Constitucion.EnPlazo { hayCentroSinRepresentantesLegales := true, comunicacion := 100,
    constitucion := 115 } ∧
    ¬ Constitucion.EnPlazo { hayCentroSinRepresentantesLegales := true, comunicacion := 100,
      constitucion := 116 } := by decide

/-- [ET 51.2] El plazo de constitución depende de si algún centro afectado carece de representación,
no del número de centros ni de la plantilla. -/
theorem el_plazo_de_la_comision_lo_fija_la_representacion :
    diasParaConstituirLaComision false = 7 ∧ diasParaConstituirLaComision true = 15 := by decide

/-- [ET 51.2] Transcurrido el plazo máximo de constitución, la empresa puede comunicar formalmente el
inicio del periodo de consultas, se haya constituido o no la comisión. -/
def PuedeComunicarElInicio (c : Constitucion) (inicio : Dia) : Prop :=
  c.comunicacion + diasParaConstituirLaComision c.hayCentroSinRepresentantesLegales ≤ inicio

instance (c : Constitucion) (inicio : Dia) : Decidable (PuedeComunicarElInicio c inicio) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.2] Al octavo día de la comunicación ya se puede abrir el periodo de consultas. -/
example : PuedeComunicarElInicio { comunicacion := 100 } 107 := by decide

/-- [ET 51.2] Al séptimo todavía no: el plazo de constitución no ha transcurrido. -/
example : ¬ PuedeComunicarElInicio { comunicacion := 100 } 106 := by decide

/-- [ET 51.2] La falta de constitución de la comisión no impide el inicio ni el transcurso del periodo
de consultas, y su constitución posterior no amplía su duración: el máximo sigue siendo el de la
plantilla. -/
theorem la_comision_no_alarga_las_consultas (c : Consultas) (k : Constitucion)
    (h : ¬ k.EnPlazo) : c.DentroDelPlazo ↔ c.dias ≤ diasMaximosDeConsultas c.plantilla :=
  Iff.rfl

/-- Extremos que el art. 51.2 exige consignar en el escrito de comunicación de la apertura. -/
inductive ExtremoDelEscrito where
  /-- a) Especificación de las causas del despido colectivo conforme al apartado 1. -/
  | especificacionDeLasCausas
  /-- b) Número y clasificación profesional de los trabajadores afectados. -/
  | numeroYClasificacionDeLosAfectados
  /-- c) Número y clasificación profesional de los trabajadores empleados habitualmente en el último
  año. -/
  | numeroYClasificacionDeLosEmpleados
  /-- d) Periodo previsto para la realización de los despidos. -/
  | periodoPrevisto
  /-- e) Criterios tenidos en cuenta para la designación de los afectados. -/
  | criteriosDeDesignacion
  /-- f) Copia de la comunicación de la intención de iniciar el procedimiento. -/
  | copiaDeLaComunicacionPrevia
  /-- g) Representantes que integrarán la comisión negociadora o indicación de su falta de
  constitución. -/
  | representantesDeLaComision
  deriving Repr, DecidableEq

/-- [ET 51.2] Los siete extremos del escrito, en el orden de las letras a) a g). -/
def extremosDelEscrito : List ExtremoDelEscrito :=
  [.especificacionDeLasCausas, .numeroYClasificacionDeLosAfectados,
   .numeroYClasificacionDeLosEmpleados, .periodoPrevisto, .criteriosDeDesignacion,
   .copiaDeLaComunicacionPrevia, .representantesDeLaComision]

/-- [ET 51.2] Escrito de comunicación de la apertura del periodo de consultas. -/
structure Escrito where
  /-- Extremos consignados. -/
  extremos : List ExtremoDelEscrito := []
  /-- Acompaña memoria explicativa de las causas y de los restantes extremos. -/
  memoriaExplicativa : Bool := false
  /-- Acompaña la documentación contable y fiscal. -/
  documentacionContableYFiscal : Bool := false
  /-- Acompaña los informes técnicos. -/
  informesTecnicos : Bool := false
  /-- Se ha remitido copia a la autoridad laboral. -/
  copiaALaAutoridadLaboral : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.2] El escrito consigna todos los extremos y va acompañado de la memoria y de la
documentación. -/
def Escrito.Completo (e : Escrito) : Prop :=
  contieneATodos e.extremos extremosDelEscrito = true ∧ e.memoriaExplicativa = true ∧
    e.documentacionContableYFiscal = true ∧ e.informesTecnicos = true

instance (e : Escrito) : Decidable e.Completo := by
  unfold Escrito.Completo
  infer_instance

/-- [ET 51.2] Un escrito con los siete extremos, memoria, contabilidad e informes es completo. -/
example : Escrito.Completo { extremos := extremosDelEscrito, memoriaExplicativa := true,
    documentacionContableYFiscal := true, informesTecnicos := true } := by decide

/-- [ET 51.2] Sin la especificación de las causas el escrito no vale, aunque lleve los otros seis
extremos. -/
example : ¬ Escrito.Completo
    { extremos := [.numeroYClasificacionDeLosAfectados, .numeroYClasificacionDeLosEmpleados,
        .periodoPrevisto, .criteriosDeDesignacion, .copiaDeLaComunicacionPrevia,
        .representantesDeLaComision]
      memoriaExplicativa := true, documentacionContableYFiscal := true,
      informesTecnicos := true } := by decide

/-- [ET 51.2] Sin la memoria explicativa tampoco, aunque los extremos estén todos. -/
theorem sin_memoria_no_hay_escrito_completo (e : Escrito) (h : e.memoriaExplicativa = false) :
    ¬ e.Completo := by
  intro hc
  have hm := hc.2.1
  rw [h] at hm
  simp at hm

/-- [ET 51.2] Acuerdo del periodo de consultas, con sus dos mayorías. -/
structure Acuerdo where
  /-- Miembros de la representación de los trabajadores (o de la comisión representativa). -/
  miembros : Nat := 0
  /-- Miembros que prestan su conformidad. -/
  miembrosAFavor : Nat := 0
  /-- Trabajadores a los que representan esos miembros. -/
  trabajadoresRepresentados : Nat := 0
  /-- Trabajadores de los centros afectados. -/
  trabajadoresAfectados : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 51.2] El acuerdo requiere la conformidad de la mayoría de los representantes y, además, que
representen a la mayoría de los trabajadores de los centros afectados. -/
def Acuerdo.Valido (a : Acuerdo) : Prop :=
  2 * a.miembrosAFavor > a.miembros ∧ 2 * a.trabajadoresRepresentados > a.trabajadoresAfectados

instance (a : Acuerdo) : Decidable a.Valido := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.2] Siete votos de trece miembros y 120 trabajadores de 200: el acuerdo es válido con las
dos mayorías. -/
example : Acuerdo.Valido { miembros := 13, miembrosAFavor := 7, trabajadoresRepresentados := 120,
    trabajadoresAfectados := 200 } := by decide

/-- [ET 51.2] Seis votos de trece no son la mayoría de la representación, aunque representen a más de
la mitad de los trabajadores. -/
example : ¬ Acuerdo.Valido { miembros := 13, miembrosAFavor := 6, trabajadoresRepresentados := 200,
    trabajadoresAfectados := 200 } := by decide

/-- [ET 51.2] Ocho votos de trece, pero representando solo a 80 de 200 trabajadores: falta la segunda
mayoría. -/
example : ¬ Acuerdo.Valido { miembros := 13, miembrosAFavor := 8, trabajadoresRepresentados := 80,
    trabajadoresAfectados := 200 } := by decide

/-- [ET 51.2] Hacen falta las dos mayorías: la de los representantes no suple la de los trabajadores
representados. -/
theorem el_acuerdo_necesita_las_dos_mayorias (a : Acuerdo)
    (h : 2 * a.trabajadoresRepresentados ≤ a.trabajadoresAfectados) : ¬ a.Valido := by
  intro hv
  exact absurd hv.2 (Nat.not_lt.mpr h)

/-- [ET 51.2] Un acuerdo sin representantes que lo respalden no es válido: cero votos de cero
miembros no es mayoría de nada. -/
theorem sin_miembros_no_hay_acuerdo : ¬ (⟨0, 0, 100, 100⟩ : Acuerdo).Valido := by decide

/-- [ET 51.2] Sustitución del periodo de consultas por la mediación o el arbitraje. -/
inductive Sustituto where
  | mediacion
  | arbitraje
  deriving Repr, DecidableEq

/-- [ET 51.2] La mediación o el arbitraje sustitutorios, que deben desarrollarse dentro del plazo
máximo del periodo de consultas. -/
structure Sustitucion where
  sustituto : Sustituto := .mediacion
  /-- Días que dura el procedimiento sustitutorio. -/
  dias : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 51.2] El sustituto se desarrolla dentro del plazo máximo señalado para el periodo de
consultas. -/
def Sustitucion.DentroDelPlazo (s : Sustitucion) (plantilla : Nat) : Prop :=
  s.dias ≤ diasMaximosDeConsultas plantilla

instance (s : Sustitucion) (plantilla : Nat) : Decidable (s.DentroDelPlazo plantilla) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.2] Una mediación de veinte días en una empresa de cuarenta trabajadores se pasa del plazo
de quince que tenía el periodo de consultas. -/
theorem la_mediacion_no_alarga_el_plazo :
    ¬ (⟨.mediacion, 20⟩ : Sustitucion).DentroDelPlazo 40 ∧
      (⟨.mediacion, 15⟩ : Sustitucion).DentroDelPlazo 40 := by decide

/-- Actuaciones de la autoridad laboral durante el periodo de consultas. -/
structure ActuacionDeLaAutoridadLaboral where
  /-- Remite advertencias y recomendaciones a las partes. -/
  advertenciasYRecomendaciones : Bool := false
  /-- Realiza actuaciones de mediación a petición conjunta de las partes. -/
  mediacionAPeticionConjunta : Bool := false
  /-- Realiza funciones de asistencia a petición de una parte o por propia iniciativa. -/
  asistencia : Bool := false
  /-- La actuación paraliza o suspende el procedimiento. -/
  paralizaElProcedimiento : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.2] Las advertencias y recomendaciones «no supondrán, en ningún caso, la paralización ni la
suspensión del procedimiento»; la mediación y la asistencia tampoco lo paralizan. -/
def ActuacionDeLaAutoridadLaboral.Permitida (a : ActuacionDeLaAutoridadLaboral) : Prop :=
  a.paralizaElProcedimiento = false

instance (a : ActuacionDeLaAutoridadLaboral) : Decidable a.Permitida :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.2] La autoridad laboral puede advertir, mediar y asistir sin detener el procedimiento. -/
example : ActuacionDeLaAutoridadLaboral.Permitida
    { advertenciasYRecomendaciones := true, mediacionAPeticionConjunta := true,
      asistencia := true } := by decide

/-- [ET 51.2] Una advertencia que paralizase el procedimiento no cabe en el precepto. -/
example : ¬ ActuacionDeLaAutoridadLaboral.Permitida
    { advertenciasYRecomendaciones := true, paralizaElProcedimiento := true } := by decide

/-- [ET 51.2] La potestad de la autoridad laboral no incluye paralizar: cualquier actuación que lo
haga queda fuera del apartado. -/
theorem la_autoridad_laboral_no_paraliza (a : ActuacionDeLaAutoridadLaboral)
    (h : a.paralizaElProcedimiento = true) : ¬ a.Permitida := by
  intro hp
  rw [h] at hp
  simp at hp

/-- [ET 51.2] Resultado del periodo de consultas que se comunica a la autoridad laboral. -/
structure ResultadoDeLasConsultas where
  /-- Se alcanzó acuerdo. -/
  acuerdo : Bool := false
  /-- Se traslada copia íntegra del acuerdo. -/
  copiaIntegraDelAcuerdo : Bool := false
  /-- Se remite la decisión final de despido y sus condiciones. -/
  decisionFinalYCondiciones : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.2] Con acuerdo se traslada copia íntegra; sin acuerdo se remite la decisión final y sus
condiciones. -/
def ResultadoDeLasConsultas.Comunicado (r : ResultadoDeLasConsultas) : Prop :=
  (r.acuerdo = true → r.copiaIntegraDelAcuerdo = true) ∧
    (r.acuerdo = false → r.decisionFinalYCondiciones = true)

instance (r : ResultadoDeLasConsultas) : Decidable r.Comunicado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.2] Con acuerdo y copia íntegra, el resultado está comunicado. -/
example : ResultadoDeLasConsultas.Comunicado { acuerdo := true, copiaIntegraDelAcuerdo := true } :=
  by decide

/-- [ET 51.2] Sin acuerdo hace falta la decisión final: no basta con no haber acordado. -/
example : ¬ ResultadoDeLasConsultas.Comunicado {} := by decide

/-- [ET 51.2] Con acuerdo pero sin copia íntegra la comunicación es incompleta, aunque se remita la
decisión final. -/
theorem con_acuerdo_hace_falta_la_copia (r : ResultadoDeLasConsultas) (ha : r.acuerdo = true)
    (hc : r.copiaIntegraDelAcuerdo = false) : ¬ r.Comunicado := by
  intro h
  have h1 := h.1 ha
  rw [hc] at h1
  simp at h1

/-- [ET 51.2] Caducidad del procedimiento: pasados quince días desde la última reunión sin que el
empresario comunique su decisión sobre el despido colectivo. -/
def Caducado (diasDesdeLaUltimaReunion : Nat) : Prop := 15 < diasDesdeLaUltimaReunion

instance (diasDesdeLaUltimaReunion : Nat) : Decidable (Caducado diasDesdeLaUltimaReunion) :=
  inferInstanceAs (Decidable (_ < _))

/-- [ET 51.2] Al decimoquinto día el procedimiento no ha caducado y al decimosexto sí. -/
example : ¬ Caducado 15 ∧ Caducado 16 := by decide

/-- [ET 51.2] «Negociar de buena fe» no se puede comprobar con los datos del expediente: el modelo lo
recibe como dato declarado de la negociación. -/
def NegociacionDeBuenaFe (negociaronDeBuenaFe : Bool) : Prop := negociaronDeBuenaFe = true

instance (negociaronDeBuenaFe : Bool) : Decidable (NegociacionDeBuenaFe negociaronDeBuenaFe) :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.2] La buena fe se declara, no se deduce del resultado: un acuerdo sin conformidad de la
mayoría no es buena fe ni deja de serlo por ello. -/
example : NegociacionDeBuenaFe true ∧ ¬ NegociacionDeBuenaFe false := by decide

/-! ## Art. 51.3. Venta de bienes -/

/-- [ET 51.3] La extinción afecta a más del cincuenta por ciento de los trabajadores. -/
def Extinciones.SuperaElCincuentaPorCiento (e : Extinciones) : Prop := 2 * e.afectados > e.plantilla

instance (e : Extinciones) : Decidable e.SuperaElCincuentaPorCiento :=
  inferInstanceAs (Decidable (_ < _))

/-- [ET 51.3] Seis de diez trabajadores pasan del cincuenta por ciento; cinco no. -/
example : Extinciones.SuperaElCincuentaPorCiento { plantilla := 10, afectados := 6 } ∧
    ¬ Extinciones.SuperaElCincuentaPorCiento { plantilla := 10, afectados := 5 } := by decide

/-- [ET 51.3] El deber de dar cuenta de la venta de bienes no depende de los umbrales del art. 51.1:
una empresa de mil trabajadores que extingue quinientos uno supera el cincuenta por ciento sin llegar
al tres por ciento de la plantilla. -/
theorem el_cincuenta_por_ciento_no_es_el_umbral_del_51_1 :
    Extinciones.SuperaElCincuentaPorCiento { plantilla := 1000, afectados := 501 } ∧
      ¬ AlcanzaElUmbral 1000 501 := by decide

/-! ## Art. 51.4. Notificación individual y fecha de efectos -/

/-- [ET 51.4] Deben haber transcurrido como mínimo treinta días entre la comunicación de la apertura
del periodo de consultas a la autoridad laboral y la fecha de efectos del despido. -/
def RespetoElPlazoDeEfectos (comunicacionApertura efectos : Dia) : Prop :=
  AlMenosDias comunicacionApertura efectos 30

instance (comunicacionApertura efectos : Dia) : Decidable (RespetoElPlazoDeEfectos comunicacionApertura efectos) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.4] Treinta días justos cumplen el mínimo y veintinueve no. -/
example : RespetoElPlazoDeEfectos 0 30 ∧ ¬ RespetoElPlazoDeEfectos 0 29 := by decide

/-- [ET 51.4] El plazo se cuenta desde la comunicación a la autoridad laboral: un despido con efectos
al día siguiente de la apertura no lo respeta aunque el acuerdo se firmase el mismo día. -/
theorem los_treinta_dias_se_cuentan_desde_la_autoridad_laboral (d : Dia)
    (h : d < 30) : ¬ RespetoElPlazoDeEfectos 0 d := by
  intro hp
  exact absurd hp (Nat.not_le.mpr h)

/-- [ET 51.4] Notificación individual de los despidos del despido colectivo. -/
structure NotificacionIndividual where
  /-- La notificación observa los requisitos del art. 53.1, a los que el apartado remite. -/
  observaEl53_1 : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.4] «El empresario podrá notificar los despidos individualmente a los trabajadores afectados,
lo que deberá realizar conforme a lo establecido en el artículo 53.1.» -/
def NotificacionIndividual.ObservaEl53_1 (n : NotificacionIndividual) : Prop :=
  n.observaEl53_1 = true

instance (n : NotificacionIndividual) : Decidable n.ObservaEl53_1 :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.4] La notificación que no observa el art. 53.1 no cumple el apartado. -/
example : ¬ NotificacionIndividual.ObservaEl53_1 {} := by decide

/-! ## Art. 51.5. Prioridad de permanencia -/

/-- Colectivos a favor de los que puede establecerse prioridad de permanencia. -/
inductive ColectivoDePermanencia where
  /-- Representantes legales de los trabajadores. -/
  | representantesLegales
  /-- Trabajadores con cargas familiares. -/
  | cargasFamiliares
  /-- Mayores de determinada edad. -/
  | mayoresDeDeterminadaEdad
  /-- Personas con discapacidad. -/
  | personasConDiscapacidad
  deriving Repr, DecidableEq

/-- [ET 51.5] Prioridades de permanencia: los representantes legales las tienen por el precepto y el
convenio colectivo o el acuerdo del periodo de consultas pueden añadir otros colectivos. -/
def colectivosConPrioridad (viaConvenioOAcuerdo : List ColectivoDePermanencia) :
    List ColectivoDePermanencia :=
  .representantesLegales :: viaConvenioOAcuerdo

/-- [ET 51.5] Los representantes legales tienen prioridad de permanencia siempre. -/
theorem los_representantes_siempre_tienen_prioridad (l : List ColectivoDePermanencia) :
    estaEn .representantesLegales (colectivosConPrioridad l) = true := by
  unfold colectivosConPrioridad estaEn
  simp [List.any_cons]

/-- [ET 51.5] El convenio añade colectivos: con cargas familiares y mayores de edad hay tres
colectivos protegidos y el orden no quita a los representantes. -/
example : estaEn .cargasFamiliares
    (colectivosConPrioridad [.cargasFamiliares, .mayoresDeDeterminadaEdad]) = true ∧
    estaEn .representantesLegales
      (colectivosConPrioridad [.cargasFamiliares]) = true := by decide

/-- [ET 51.5] Sin convenio ni acuerdo la lista se queda en los representantes legales. -/
example : colectivosConPrioridad [] = [.representantesLegales] := by decide

/-! ## Art. 51.6. Impugnación -/

/-- [ET 51.6] Impugnación de la decisión empresarial. -/
structure Impugnacion where
  /-- Los representantes de los trabajadores interponen demanda. -/
  demandaDeLosRepresentantes : Bool := false
  /-- Hay acciones individuales ya iniciadas. -/
  accionesIndividualesEnCurso : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.6] «La interposición de la demanda por los representantes de los trabajadores paralizará la
tramitación de las acciones individuales iniciadas, hasta la resolución de aquella.» -/
def Impugnacion.ParalizaLasIndividuales (i : Impugnacion) : Prop :=
  i.demandaDeLosRepresentantes = true ∧ i.accionesIndividualesEnCurso = true

instance (i : Impugnacion) : Decidable i.ParalizaLasIndividuales :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.6] Con demanda colectiva y acciones individuales en curso, estas se paralizan. -/
example : Impugnacion.ParalizaLasIndividuales
    { demandaDeLosRepresentantes := true, accionesIndividualesEnCurso := true } := by decide

/-- [ET 51.6] Sin acciones individuales iniciadas no hay nada que paralizar. -/
example : ¬ Impugnacion.ParalizaLasIndividuales { demandaDeLosRepresentantes := true } := by decide

/-- [ET 51.6] Solo la demanda de los representantes paraliza: la individual no suspende nada. -/
example : ¬ Impugnacion.ParalizaLasIndividuales { accionesIndividualesEnCurso := true } := by decide

/-- Acuerdo del periodo de consultas que la autoridad laboral puede impugnar. -/
structure AcuerdoImpugnable where
  /-- La autoridad laboral estima que el acuerdo se alcanzó mediante fraude, dolo, coacción o abuso de
  derecho. -/
  fraudeDoloCoaccionOAbuso : Bool := false
  /-- La entidad gestora informa de que la decisión persigue la obtención indebida de prestaciones por
  inexistencia de la causa. -/
  informeDeLaEntidadGestora : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.6] La autoridad laboral puede impugnar el acuerdo por vicio en su formación o cuando la
entidad gestora informe de la obtención indebida de prestaciones. -/
def AcuerdoImpugnable.ProcedeLaImpugnacion (a : AcuerdoImpugnable) : Prop :=
  a.fraudeDoloCoaccionOAbuso = true ∨ a.informeDeLaEntidadGestora = true

instance (a : AcuerdoImpugnable) : Decidable a.ProcedeLaImpugnacion :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 51.6] El fraude en el acuerdo abre la impugnación; un acuerdo limpio, sin informe de la
entidad gestora, no. -/
example : AcuerdoImpugnable.ProcedeLaImpugnacion { fraudeDoloCoaccionOAbuso := true } ∧
    ¬ AcuerdoImpugnable.ProcedeLaImpugnacion {} := by decide

/-- [ET 51.6] El informe de la entidad gestora basta por sí solo, sin que la autoridad laboral aprecie
vicio alguno. -/
example : AcuerdoImpugnable.ProcedeLaImpugnacion { informeDeLaEntidadGestora := true } := by decide

/-! ## Art. 51.7. Fuerza mayor -/

/-- [ET 51.7] Extinción por fuerza mayor y su constatación por la autoridad laboral. -/
structure FuerzaMayor where
  /-- La autoridad laboral constata la fuerza mayor alegada. -/
  constatada : Bool := false
  /-- Día de la solicitud de la empresa. -/
  fechaDeLaSolicitud : Dia := 0
  /-- Días que tarda la resolución. -/
  diasHastaLaResolucion : Nat := 0
  /-- Día del hecho causante de la fuerza mayor. -/
  fechaDelHechoCausante : Dia := 0
  /-- Día en que surte efectos la extinción. -/
  fechaDeEfectos : Dia := 0
  /-- La autoridad laboral acuerda que el Fondo de Garantía Salarial satisfaga toda o parte de la
  indemnización. -/
  fogasaAsumeLaIndemnizacion : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.7] La extinción por fuerza mayor procede cuando la autoridad laboral la ha constatado,
«cualquiera que sea el número de los trabajadores afectados». -/
def FuerzaMayor.ProcedeLaExtincion (f : FuerzaMayor) : Prop := f.constatada = true

instance (f : FuerzaMayor) : Decidable f.ProcedeLaExtincion :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.7] La resolución se dicta en el plazo de cinco días desde la solicitud. -/
def FuerzaMayor.ResolucionEnPlazo (f : FuerzaMayor) : Prop := f.diasHastaLaResolucion ≤ 5

instance (f : FuerzaMayor) : Decidable f.ResolucionEnPlazo := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 51.7] La extinción «surtirá efectos desde la fecha del hecho causante de la fuerza mayor». -/
def FuerzaMayor.EfectosDesdeElHechoCausante (f : FuerzaMayor) : Prop :=
  f.fechaDeEfectos = f.fechaDelHechoCausante

instance (f : FuerzaMayor) : Decidable f.EfectosDesdeElHechoCausante :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.7] La constatación de la fuerza mayor no mira el número de trabajadores: tres afectados
bastan, aunque la plantilla no llegue a los umbrales del art. 51.1, y setecientos también. -/
theorem la_fuerza_mayor_no_necesita_umbral :
    ¬ AlcanzaElUmbral 3 3 ∧ ¬ EsDespidoColectivo { plantilla := 3, afectados := 3 } ∧
      FuerzaMayor.ProcedeLaExtincion { constatada := true } := by decide

/-- [ET 51.7] Sin constatación de la autoridad laboral no hay extinción por fuerza mayor, ni con toda
la plantilla afectada. -/
theorem sin_constatacion_no_hay_fuerza_mayor (f : FuerzaMayor) (h : f.constatada = false) :
    ¬ f.ProcedeLaExtincion := by
  intro hf
  rw [h] at hf
  simp at hf

/-- [ET 51.7] Los efectos de la extinción se producen desde el hecho causante y por tanto antes de la
resolución administrativa, que solo constata. -/
theorem los_efectos_no_esperan_a_la_resolucion (f : FuerzaMayor)
    (h : f.fechaDelHechoCausante ≤ f.fechaDeLaSolicitud)
    (he : f.EfectosDesdeElHechoCausante) : f.fechaDeEfectos ≤ f.fechaDeLaSolicitud := by
  unfold FuerzaMayor.EfectosDesdeElHechoCausante at he
  rw [he]
  exact h

/-- [ET 51.7] Cinco días para resolver están en plazo y seis no. -/
example : FuerzaMayor.ResolucionEnPlazo { diasHastaLaResolucion := 5 } ∧
    ¬ FuerzaMayor.ResolucionEnPlazo { diasHastaLaResolucion := 6 } := by decide

/-! ## Art. 51.8. Decisiones de la empresa dominante -/

/-- [ET 51.8] Obligaciones de información y documentación cuando la decisión la toma la empresa que
ejerce el control. -/
structure ObligacionesDeInformacion where
  /-- La decisión la tomó la empresa que ejerce el control sobre el empresario. -/
  decididaPorLaEmpresaQueControla : Bool := false
  /-- El empresario alega que la empresa que tomó la decisión no le facilitó la información. -/
  alegaFaltaDeInformacion : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.8] La falta de información de la empresa dominante no exime: «cualquier justificación ...
no podrá ser tomada en consideración». -/
def ObligacionesDeInformacion.Exime (_ : ObligacionesDeInformacion) : Prop := False

instance (o : ObligacionesDeInformacion) : Decidable o.Exime :=
  inferInstanceAs (Decidable False)

/-- [ET 51.8] Ninguna alegación de falta de información exime de las obligaciones. -/
theorem la_falta_de_informacion_no_exime (o : ObligacionesDeInformacion) : ¬ o.Exime :=
  fun h => h

/-- [ET 51.8] Ni siquiera cuando la decisión la tomó la dominante y la información no llegó. -/
example : ¬ (ObligacionesDeInformacion.Exime
    { decididaPorLaEmpresaQueControla := true, alegaFaltaDeInformacion := true }) := by decide

/-! ## Art. 51.9. Convenio especial de los mayores de cincuenta y cinco años -/

/-- Trabajador afectado por el despido colectivo, con su edad y su condición de mutualista. -/
structure TrabajadorAfectado where
  /-- Edad en años. -/
  edad : Nat := 0
  /-- Tenía la condición de mutualista el 1 de enero de 1967. -/
  mutualistaEn1967 : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.9] El trabajador da derecho al convenio especial si tiene cincuenta y cinco o más años y no
era mutualista el 1 de enero de 1967. -/
def TrabajadorAfectado.DaDerechoAlConvenioEspecial (t : TrabajadorAfectado) : Prop :=
  55 ≤ t.edad ∧ t.mutualistaEn1967 = false

instance (t : TrabajadorAfectado) : Decidable t.DaDerechoAlConvenioEspecial :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.9] La obligación de abonar las cuotas del convenio especial, en las empresas no incursas en
procedimiento concursal. -/
def DebeConvenioEspecial (enProcedimientoConcursal : Bool) (t : TrabajadorAfectado) : Prop :=
  enProcedimientoConcursal = false ∧ t.DaDerechoAlConvenioEspecial

instance (enProcedimientoConcursal : Bool) (t : TrabajadorAfectado) :
    Decidable (DebeConvenioEspecial enProcedimientoConcursal t) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.9] Con cincuenta y cinco años y sin ser mutualista hay convenio especial. -/
example : DebeConvenioEspecial false ⟨55, false⟩ := by decide

/-- [ET 51.9] Con cincuenta y cuatro años no lo hay. -/
example : ¬ DebeConvenioEspecial false ⟨54, false⟩ := by decide

/-- [ET 51.9] En una empresa incursa en procedimiento concursal no hay obligación de convenio especial,
aunque el trabajador tenga la edad. -/
example : ¬ DebeConvenioEspecial true ⟨60, false⟩ := by decide

/-- [ET 51.9] Al mutualista el 1 de enero de 1967 no le alcanza la obligación. -/
example : ¬ DebeConvenioEspecial false ⟨60, true⟩ := by decide

/-- [ET 51.9] La edad se cuenta desde cincuenta y cinco años cumplidos: cincuenta y cinco sí y
cincuenta y cuatro no. -/
theorem el_convenio_especial_empieza_a_los_cincuenta_y_cinco :
    (⟨55, false⟩ : TrabajadorAfectado).DaDerechoAlConvenioEspecial ∧
      ¬ (⟨54, false⟩ : TrabajadorAfectado).DaDerechoAlConvenioEspecial := by decide

/-! ## Art. 51.10. Plan de recolocación externa -/

/-- Medidas que el plan de recolocación externa debe incluir. -/
inductive MedidaDelPlan where
  /-- Medidas de formación y orientación profesional. -/
  | formacionYOrientacionProfesional
  /-- Atención personalizada al trabajador afectado. -/
  | atencionPersonalizada
  /-- Búsqueda activa de empleo. -/
  | busquedaActivaDeEmpleo
  deriving Repr, DecidableEq

/-- [ET 51.10] Las tres medidas que el plan «deberá incluir». -/
def medidasDelPlan : List MedidaDelPlan :=
  [.formacionYOrientacionProfesional, .atencionPersonalizada, .busquedaActivaDeEmpleo]

/-- [ET 51.10] Plan de recolocación externa ofrecido a los trabajadores afectados. -/
structure PlanDeRecolocacion where
  /-- Meses que cubre el plan. -/
  meses : Nat := 0
  /-- Medidas que incluye. -/
  medidas : List MedidaDelPlan := []
  /-- El coste de elaboración e implantación recae sobre los trabajadores. -/
  costeSobreLosTrabajadores : Bool := false
  deriving Repr, DecidableEq

/-- [ET 51.10] El plan cumple si se diseña para un periodo mínimo de seis meses, incluye las tres
medidas y su coste no recae en los trabajadores. -/
def PlanDeRecolocacion.Cumple (p : PlanDeRecolocacion) : Prop :=
  6 ≤ p.meses ∧ contieneATodos p.medidas medidasDelPlan = true ∧
    p.costeSobreLosTrabajadores = false

instance (p : PlanDeRecolocacion) : Decidable p.Cumple := by
  unfold PlanDeRecolocacion.Cumple
  infer_instance

/-- [ET 51.10] Un plan de seis meses con las tres medidas y a cargo de la empresa cumple. -/
example : PlanDeRecolocacion.Cumple { meses := 6, medidas := medidasDelPlan } := by decide

/-- [ET 51.10] Un plan de cinco meses no llega al mínimo. -/
example : ¬ PlanDeRecolocacion.Cumple { meses := 5, medidas := medidasDelPlan } := by decide

/-- [ET 51.10] Un plan de seis meses al que le falta la atención personalizada no cumple. -/
example : ¬ PlanDeRecolocacion.Cumple
    { meses := 6, medidas := [.formacionYOrientacionProfesional, .busquedaActivaDeEmpleo] } :=
  by decide

/-- [ET 51.10] Ni el que pasa su coste a los trabajadores. -/
example : ¬ PlanDeRecolocacion.Cumple { meses := 6, medidas := medidasDelPlan,
    costeSobreLosTrabajadores := true } := by decide

/-- [ET 51.10] El plan es exigible cuando el despido colectivo afecta a más de cincuenta trabajadores y
la empresa no se ha sometido a un procedimiento concursal. -/
def PlanExigible (afectados : Nat) (enProcedimientoConcursal : Bool) : Prop :=
  50 < afectados ∧ enProcedimientoConcursal = false

instance (afectados : Nat) (enProcedimientoConcursal : Bool) :
    Decidable (PlanExigible afectados enProcedimientoConcursal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 51.10] Cincuenta afectados no exigen plan y cincuenta y uno sí: el texto dice «más de
cincuenta». -/
theorem el_plan_empieza_en_cincuenta_y_uno :
    ¬ PlanExigible 50 false ∧ PlanExigible 51 false := by decide

/-- [ET 51.10] En las empresas concursadas no hay plan de recolocación, ni con cien afectados. -/
example : ¬ PlanExigible 100 true := by decide

/-- [ET 51.10] El coste del plan no recae en ningún caso sobre los trabajadores: un plan que lo traslada
a ellos no cumple aunque cubra el periodo y las medidas. -/
theorem el_coste_del_plan_no_es_del_trabajador (p : PlanDeRecolocacion)
    (h : p.costeSobreLosTrabajadores = true) : ¬ p.Cumple := by
  intro hc
  have hc2 := hc.2.2
  rw [h] at hc2
  simp at hc2

/-! ## Art. 51.11. Aportación al Tesoro Público -/

/-- [ET 51.11] La aportación económica al Tesoro Público se debe cuando el despido colectivo incluye
trabajadores de cincuenta o más años de edad. La cuantía y las condiciones quedan para «lo establecido
legalmente», que el modelo no reproduce. -/
def DebeAportacionAlTesoro (afectados : List TrabajadorAfectado) : Prop :=
  afectados.any (fun t => decide (50 ≤ t.edad)) = true

instance (afectados : List TrabajadorAfectado) : Decidable (DebeAportacionAlTesoro afectados) :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 51.11] Con un trabajador de cincuenta años hay aportación y con uno de cuarenta y nueve no. -/
theorem la_aportacion_empieza_a_los_cincuenta :
    DebeAportacionAlTesoro [⟨50, false⟩] ∧ ¬ DebeAportacionAlTesoro [⟨49, false⟩] := by decide

/-- [ET 51.11] Basta un trabajador de cincuenta o más años en la lista de afectados. -/
theorem basta_un_trabajador_de_cincuenta (l : List TrabajadorAfectado) :
    DebeAportacionAlTesoro (⟨50, true⟩ :: l) := by
  unfold DebeAportacionAlTesoro
  simp

/-- [ET 51.9] [ET 51.11] La aportación al Tesoro y el convenio especial tienen umbrales de edad
distintos: un trabajador de cincuenta y dos años obliga a la aportación y no al convenio especial. -/
theorem los_dos_umbrales_de_edad_no_coinciden :
    DebeAportacionAlTesoro [⟨52, false⟩] ∧ ¬ DebeConvenioEspecial false ⟨52, false⟩ ∧
      DebeConvenioEspecial false ⟨55, false⟩ ∧ ¬ DebeAportacionAlTesoro [⟨49, false⟩] := by decide
