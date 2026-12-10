import LeyEspanola.LGT.ReglamentoRecaudacion

/-!
# Pruebas adversariales del Reglamento General de Recaudación (RD 939/2005)

Casos límite y propiedades de seguridad sobre `LeyEspanola/LGT/ReglamentoRecaudacion.lean` en los bloques
que deciden si el apremio entra en los bienes del obligado y cómo los realiza: el embargo del art. 75.1
cuando la garantía no cubre la deuda, la notificación de la diligencia del art. 76.3, la prelación del
art. 77, las clases de embargo de los arts. 78 a 96, el aplazamiento y el fraccionamiento de los arts. 44 a
54 y la enajenación de los arts. 97 a 107.

Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2005-14803`), no contra los `example` del
módulo probado: se busca la frontera exacta —el 5 frente al 4 en los vencimientos del calendario, el 24,9 % de carga
frente al 25 % exacto, el 50 % justo del tipo frente al 49,99 %, el 20 % de discrepancia justo frente a un
céntimo más— y
la propiedad que vale para todo dato (quien embarga ha agotado el plazo del 62.5, la preferencia es
asimétrica, la notificación no repite destinatarios, la garantía cubre siempre la deuda y los intereses).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos (`1 % = 100`),
como en `LeyEspanola.LGT.Tipos`.

Criterio de las fronteras: el reglamento usa «transcurrido», «exceda de», «superior o igual»,
«previsiblemente insuficiente» y «el más antiguo»; el límite entra en el supuesto cuando el texto dice
«transcurrido», «igual o superior» o «no exceda» y queda fuera cuando dice «antes de», «exceda de» o
«superior a». Cada caso lleva en el comentario la lectura que aplica.

Criterio de las fechas: los días se cuentan como un natural desde un origen común y se comparan entre sí,
como en el módulo.

Cobertura: 336 `example` (282 de ellos `example ... := by decide` de una línea) y 42 teoremas de
regresión, en siete bloques:

1. `art. 75` — embargo con insuficiencia previsible de la garantía: las ocho filas de la tabla, el plazo del
   62.5 como condición necesaria, la ejecución de la garantía que paga, la acumulación de deudas del mismo
   obligado y la diligencia como documento de cada actuación.
2. `art. 76.3` — notificación de la diligencia: la lista completa, el cónyuge que sólo comparece con
   gananciales o vivienda habitual, el tercero que sólo comparece si existe, las cargas posteriores de los
   bienes inscritos, los condueños, el pro indiviso y el levantamiento del 76.4.
3. `art. 77` — prelación: la antelación estricta de la diligencia, la asimetría, la transitividad y la
   irreflexividad de la preferencia, la subrogación del 77.2 y el embargo por el precio de la expropiación
   del 77.3.
4. `arts. 78 a 96` — embargos en particular: dinero y su duplicado, cuentas con retención en cinco días e
   ingreso a los veinte, efectos desde la presentación de la diligencia, valores, sueldos con acumulación de
   percepciones, inmuebles y anotación, rentas, establecimientos, vehículos, créditos a largo plazo y el
   depósito.
5. `arts. 44 a 54` — aplazamiento y fraccionamiento: deudas aplazables, plazo de la solicitud, datos y
   documentación, inadmisión frente a denegación, garantía del 25 % frente al 5 %, vigencia, complemento,
   formalización, medidas cautelares, dispensa, silencio, intereses y falta de pago con garantías parciales.
6. `arts. 97 a 107` — enajenación: el 20 % de discrepancia, el orden legal, el tipo de subasta y las cargas,
   los coeficientes de las subastas sucesivas, el depósito del 10 % y del 5 %, la puja mínima, el umbral del
   50 %, el concurso y la adjudicación directa.
7. `fronteras` — los umbrales de los bloques anteriores reunidos, para que una corrección futura no
   desplace una frontera sin que salte una prueba.

Fricción: el art. 75.1 dice «siempre que no se hubiese pagado la deuda por la ejecución de garantías o
fuese previsible ... que de dicha ejecución no resultará líquido suficiente». El módulo lo traduce como una
disyunción de dos indicadores independientes, de modo que el par «garantía que ya pagó» e «insuficiencia
previsible» da embargo. Ese par es contradictorio en los hechos —si la garantía pagó íntegramente no hay
déficit que prever—, así que aquí se comprueba la fila tal como está, pero los casos que un jurista
plantearía son los que tienen un solo indicador activo: garantía que no paga o insuficiencia previsible con
deuda pendiente.

Interpretación: el «motivado» del art. 75.1 («fuese previsible de forma motivada») no es un campo del
modelo; el indicador `previsibleInsuficienciaDeLaGarantia` representa ya el juicio motivado que consta en el
expediente. Caso: sin acuerdo motivado no hay insuficiencia previsible que alegar y rige el art. 74.7, que
exige acuerdo motivado para continuar el apremio con garantía insuficiente. Fuente: arts. 75.1 y 74.7 RGR
(BOE-A-2005-14803).
-/

namespace LeyEspanola.Pruebas.AdversarialesRGR

open LeyEspanola.LGT
open LeyEspanola.LGT.ReglamentoRecaudacion

/-! ## 1. Art. 75 — embargo e insuficiencia previsible de la garantía -/

/-! ### Art. 75.1: las ocho filas de la tabla -/

/-- [RGR 75.1] Transcurrido el plazo del 62.5, sin pago de la garantía y sin prever insuficiencia: se
embarga. Es el supuesto ordinario, en el que no hay garantía que ejecutar. -/
example : procedeElEmbargo75_1 true false false = true := by decide

/-- [RGR 75.1] Transcurrido el plazo, sin pago y con insuficiencia previsible: se embarga igual. Una deuda
de 12.000 € con una garantía de la que se prevén 4.000 € sí se embarga. -/
example : procedeElEmbargo75_1 true false true = true := by decide

/-- [RGR 75.1] Transcurrido el plazo y pagada la deuda por la ejecución de la garantía: no hay nada que
embargar. -/
example : procedeElEmbargo75_1 true true false = false := by decide

/-- [RGR 75.1] El par «garantía que ya pagó» e «insuficiencia previsible» es contradictorio en los hechos;
el modelo lo resuelve por la disyunción del texto y da embargo. Se comprueba la fila tal como está, no como
caso jurídico (ver «Fricción» en la cabecera). -/
example : procedeElEmbargo75_1 true true true = true := by decide

/-- [RGR 75.1] Antes de que transcurra el plazo del 62.5 no se embarga aunque la garantía no haya pagado. -/
example : procedeElEmbargo75_1 false false false = false := by decide

/-- [RGR 75.1] La insuficiencia previsible no adelanta el embargo: sin transcurso del plazo, no procede. -/
example : procedeElEmbargo75_1 false false true = false := by decide

/-- [RGR 75.1] El pago por la garantía impide el embargo también antes del plazo. -/
example : procedeElEmbargo75_1 false true false = false := by decide

/-- [RGR 75.1] Sin plazo y con las dos banderas activas, tampoco: el transcurso del plazo del 62.5 es
condición de todo el apremio. -/
example : procedeElEmbargo75_1 false true true = false := by decide

/-- [RGR 75.1] Propiedad de seguridad: si se embarga, el plazo del 62.5 ha transcurrido. La insuficiencia
previsible no sustituye al transcurso del plazo. -/
theorem si_se_embarga_ha_transcurrido_el_plazo (t p i : Bool)
    (h : procedeElEmbargo75_1 t p i = true) : t = true := by
  cases t <;> cases p <;> cases i <;> simp [procedeElEmbargo75_1] at h ⊢

/-- [RGR 75.1] Sin transcurso del plazo no hay embargo, con cualquier combinación de pago y previsión: el
plazo no es un dato que la insuficiencia pueda suplir. -/
theorem el_plazo_del_62_5_no_se_puede_suplir (p i : Bool) :
    procedeElEmbargo75_1 false p i = false := by
  cases p <;> cases i <;> rfl

/-- [RGR 75.1] Con la garantía sin pagar, la previsión de insuficiencia es irrelevante: se embarga en todo
caso, se prevea o no líquido suficiente. -/
theorem la_falta_de_pago_basta_para_embargar (t i : Bool) :
    procedeElEmbargo75_1 t false i = procedeElEmbargo75_1 t false false := by
  cases t <;> cases i <;> rfl

/-- [RGR 75.1] La insuficiencia previsible sólo desplaza a la garantía que no paga: con la deuda satisfecha
por la ejecución no habilita el embargo si no se ha previsto el déficit. -/
theorem la_insuficiencia_no_suplir_a_la_garantia_que_paga :
    procedeElEmbargo75_1 true true false = false ∧
      procedeElEmbargo75_1 true false false = true := by
  refine ⟨by decide, by decide⟩

/-! ### Arts. 75.2 y 75.3: diligencia y acumulación -/

/-- [RGR 75.2] Toda actuación de embargo se documenta en diligencia. -/
example : exigeDiligencia true = true := by decide

/-- [RGR 75.2] Cuando no se practica embargo no hay diligencia que extender. -/
example : exigeDiligencia false = false := by decide

/-- [RGR 75.3] Las deudas de un mismo obligado se acumulan en una sola diligencia. -/
example : admiteAcumulacion true = true := by decide

/-- [RGR 75.3] Las deudas de obligados distintos no se acumulan: cada uno responde de las suyas. -/
example : admiteAcumulacion false = false := by decide

/-- [RGR 75.3] Propiedad de seguridad: la acumulación sólo une deudas del mismo obligado. -/
theorem la_acumulacion_solo_une_al_mismo_obligado (a : Bool) (h : admiteAcumulacion a = true) :
    a = true := by
  unfold admiteAcumulacion at h
  exact h

/-- [RGR 75.2] [RGR 75.3] Embargo sin diligencia no es una actuación del procedimiento: las dos exigencias
del art. 75 concurren en la misma diligencia. -/
theorem embargo_y_diligencia_van_juntos :
    exigeDiligencia true = true ∧ admiteAcumulacion true = true := by
  refine ⟨by decide, by decide⟩

/-! ## 2. Art. 76.3 — notificación de la diligencia de embargo -/

/-- [RGR 76.3] Sin tercero, sin gananciales, sin condueños y sin cargas posteriores, sólo se notifica al
obligado: la lista tiene un destinatario. -/
example : (destinatariosDeLaNotificacion false false false false).length = 1 := by decide

/-- [RGR 76.3] Con bienes gananciales se añade el cónyuge: dos destinatarios. -/
example : (destinatariosDeLaNotificacion false true false false).length = 2 := by decide

/-- [RGR 76.3] La vivienda habitual se notifica al cónyuge aunque el bien sea privativo: el módulo no
distingue el título del bien y el texto tampoco. -/
example : DestinatarioEmbargo.conyuge ∈ destinatariosDeLaNotificacion false true false false := by decide

/-- [RGR 76.3] Con bienes privativos que no son vivienda habitual no hay notificación al cónyuge, aunque
haya tercero, condueños y cargas posteriores. -/
example : DestinatarioEmbargo.conyuge ∉ destinatariosDeLaNotificacion true false true true := by decide

/-- [RGR 76.3] Sin tercero titular, poseedor o depositario no se le notifica, aunque concurran el resto de
las circunstancias. -/
example : DestinatarioEmbargo.terceroTitularPoseedorODepositario ∉
    destinatariosDeLaNotificacion false true true true := by decide

/-- [RGR 76.3] Con tercero se le notifica si no se hicieron con él las actuaciones. -/
example : DestinatarioEmbargo.terceroTitularPoseedorODepositario ∈
    destinatariosDeLaNotificacion true false false false := by decide

/-- [RGR 76.3] Los condueños o cotitulares se notifican cuando los bienes están en copropiedad. -/
example : DestinatarioEmbargo.condueñosOCotitulares ∈
    destinatariosDeLaNotificacion false false true false := by decide

/-- [RGR 76.3] Sin copropiedad no hay condueños a quienes notificar. -/
example : DestinatarioEmbargo.condueñosOCotitulares ∉
    destinatariosDeLaNotificacion true true false true := by decide

/-- [RGR 76.3, párrafo 2.º] En bienes inscritos en un registro público se notifica a los titulares de
cargas posteriores a la anotación y anteriores a la nota marginal. -/
example : DestinatarioEmbargo.titularesDeCargasPosteriores ∈
    destinatariosDeLaNotificacion false false false true := by decide

/-- [RGR 76.3, párrafo 2.º] Sin bienes inscritos no hay cargas posteriores que notificar. -/
example : DestinatarioEmbargo.titularesDeCargasPosteriores ∉
    destinatariosDeLaNotificacion true true true false := by decide

/-- [RGR 76.3] La lista completa, en el orden del precepto: obligado, tercero, cónyuge, condueños y
titulares de cargas posteriores. -/
example : destinatariosDeLaNotificacion true true true true =
    [DestinatarioEmbargo.obligado, DestinatarioEmbargo.terceroTitularPoseedorODepositario,
      DestinatarioEmbargo.conyuge, DestinatarioEmbargo.condueñosOCotitulares,
      DestinatarioEmbargo.titularesDeCargasPosteriores] := by decide

/-- [RGR 76.3] Propiedad de seguridad: la notificación no repite destinatarios. Ninguna circunstancia del
embargo hace que se notifique dos veces a la misma persona. -/
theorem la_notificacion_no_repite_destinatarios (t g c k : Bool) :
    (destinatariosDeLaNotificacion t g c k).Nodup := by
  cases t <;> cases g <;> cases c <;> cases k <;> decide

/-- [RGR 76.3] Propiedad de seguridad: el cónyuge sólo comparece con bienes gananciales o vivienda
habitual. -/
theorem el_conyuge_exige_gananciales_o_vivienda (t c k : Bool) :
    DestinatarioEmbargo.conyuge ∉ destinatariosDeLaNotificacion t false c k := by
  cases t <;> cases c <;> cases k <;> decide

/-- [RGR 76.3] Propiedad de seguridad: si comparece el tercero es porque hay tercero titular, poseedor o
depositario de los bienes. -/
theorem el_tercero_exige_que_exista (t g c k : Bool)
    (h : DestinatarioEmbargo.terceroTitularPoseedorODepositario ∈
      destinatariosDeLaNotificacion t g c k) : t = true := by
  cases t <;> cases g <;> cases c <;> cases k <;> simp [destinatariosDeLaNotificacion] at h ⊢

/-- [RGR 76.3] Propiedad de seguridad: el obligado al pago aparece siempre en la notificación, sea cual sea
la naturaleza de los bienes. -/
theorem el_obligado_comparece_siempre (t g c k : Bool) :
    DestinatarioEmbargo.obligado ∈ destinatariosDeLaNotificacion t g c k := by
  cases t <;> cases g <;> cases c <;> cases k <;> decide

/-- [RGR 76.3] En bienes en pro indiviso el embargo se limita a la cuota de participación del obligado. -/
example : seEmbargaLaCuotaDeParticipacion true = true := by decide

/-- [RGR 76.3] En bienes privativos no hay cuota que limitar. -/
example : seEmbargaLaCuotaDeParticipacion false = false := by decide

/-- [RGR 76.3] Propiedad de seguridad: la cuota de participación sólo se limita si el bien está en pro
indiviso. -/
theorem la_cuota_exige_pro_indiviso (b : Bool) (h : seEmbargaLaCuotaDeParticipacion b = true) :
    b = true := by
  unfold seEmbargaLaCuotaDeParticipacion at h
  exact h

/-- [RGR 76.4] Concurriendo las circunstancias del art. 169.5 de la Ley 58/2003 se levanta el embargo. -/
example : seLevantaElEmbargo true = true := by decide

/-- [RGR 76.4] Sin esas circunstancias el embargo se mantiene. -/
example : seLevantaElEmbargo false = false := by decide

/-! ## 3. Art. 77 — prelación de embargos y concurrencia -/

/-- [RGR 77.1] Con la diligencia del apremio un día antes que el otro proceso, el apremio es preferente. -/
example : esPreferenteElApremio 10 11 = true := by decide

/-- [RGR 77.1] Con la diligencia del apremio un día después, no lo es: la preferencia se pierde por un
día. -/
example : esPreferenteElApremio 11 10 = false := by decide

/-- [RGR 77.1] Con la misma fecha no se acredita que el embargo del apremio sea «el más antiguo». -/
example : esPreferenteElApremio 10 10 = false := by decide

/-- [RGR 77.1] La primera diligencia posible es preferente frente a cualquier otra: día 1 frente a día 2. -/
example : esPreferenteElApremio 1 2 = true := by decide

/-- [RGR 77.1] La diligencia del día 1 no es preferente frente a la del día 0 de otro proceso. -/
example : esPreferenteElApremio 1 0 = false := by decide

/-- [RGR 77.1] Propiedad de seguridad: la preferencia es asimétrica; dos procedimientos no pueden ser
preferentes el uno frente al otro. -/
theorem la_preferencia_es_asimetrica (a b : Nat) (h : esPreferenteElApremio a b = true) :
    esPreferenteElApremio b a = false := by
  unfold esPreferenteElApremio at *
  rw [decide_eq_true_iff] at h
  exact decide_eq_false (by omega)

/-- [RGR 77.1] Propiedad de seguridad: la preferencia es transitiva, como lo es la antelación de la
diligencia. -/
theorem la_preferencia_es_transitiva (a b c : Nat) (h1 : esPreferenteElApremio a b = true)
    (h2 : esPreferenteElApremio b c = true) : esPreferenteElApremio a c = true := by
  unfold esPreferenteElApremio at *
  rw [decide_eq_true_iff] at *
  omega

/-- [RGR 77.1] Propiedad de seguridad: ningún procedimiento es preferente frente a sí mismo; con la misma
fecha de diligencia hay que acudir a otra regla. -/
theorem el_apremio_no_es_preferente_frente_a_si_mismo (a : Nat) :
    esPreferenteElApremio a a = false := by
  unfold esPreferenteElApremio
  exact decide_eq_false (by omega)

/-- [RGR 77.1] Propiedad de seguridad: la preferencia implica antelación estricta de la fecha de la
diligencia de embargo. -/
theorem la_preferencia_implica_antelacion (a b : Nat) (h : esPreferenteElApremio a b = true) :
    a < b := by
  unfold esPreferenteElApremio at h
  exact decide_eq_true_iff.mp h

/-- [RGR 77.2] Con derechos inscritos con anterioridad sustancialmente inferiores al producto previsible de
la enajenación, la Hacienda pública puede subrogarse. -/
example : procedeLaSubrogacion true true = true := by decide

/-- [RGR 77.2] Sin derechos inscritos con anterioridad no hay nada en qué subrogarse, aunque el crédito sea
de cuantía inferior. -/
example : procedeLaSubrogacion false true = false := by decide

/-- [RGR 77.2] Con derechos anteriores que no son sustancialmente inferiores no procede la subrogación: el
acreedor anterior cobra el suyo. -/
example : procedeLaSubrogacion true false = false := by decide

/-- [RGR 77.2] Propiedad de seguridad: la subrogación exige derechos inscritos con anterioridad; sin ellos
no hay subrogación posible. -/
theorem la_subrogacion_exige_derechos_anteriores (a b : Bool) (h : procedeLaSubrogacion a b = true) :
    a = true := by
  cases a <;> cases b <;> simp [procedeLaSubrogacion] at h ⊢

/-- [RGR 77.2] Lo abonado por la subrogación es costa del procedimiento. -/
example : sonCostasDelProcedimiento true = true := by decide

/-- [RGR 77.2] Lo que no se abona en la subrogación no es costa del procedimiento. -/
example : sonCostasDelProcedimiento false = false := by decide

/-- [RGR 77.3] Con precio firme, el embargo se entiende realizado por ese precio y no por la parte acordada
ni por el precio ofrecido. -/
example : importeDelEmbargoEnLaExpropiacion true (euros 900) true (euros 100) (euros 200) = euros 900 := by
  decide

/-- [RGR 77.3] Sin precio firme y con acuerdo, rige la parte acordada, no el precio ofrecido por la
Administración expropiante. -/
example : importeDelEmbargoEnLaExpropiacion false 0 true (euros 600) (euros 800) = euros 600 := by decide

/-- [RGR 77.3] Sin precio firme ni acuerdo, rige el precio ofrecido por la Administración expropiante. -/
example : importeDelEmbargoEnLaExpropiacion false 0 false 0 (euros 800) = euros 800 := by decide

/-- [RGR 77.3] Propiedad de seguridad: con precio firme, el acuerdo entre las partes no altera el importe por
el que se entiende realizado el embargo. -/
theorem el_precio_firme_no_admite_acuerdo (p a b : Centimos) :
    importeDelEmbargoEnLaExpropiacion true p true a b = p := rfl

/-- [RGR 77.3] Con expropiación forzosa se paralizan las actuaciones sobre los bienes afectados. -/
example : seParalizaLaEjecucionPorExpropiacion true = true := by decide

/-- [RGR 77.3] Sin expropiación la ejecución sigue su curso sobre los bienes. -/
example : seParalizaLaEjecucionPorExpropiacion false = false := by decide

/-! ## 4. Arts. 78 a 96 — embargos en particular -/

/-! ### Art. 78: dinero en efectivo -/

/-- [RGR 78.1] El embargo de dinero exige diligencia, duplicado e ingreso inmediato en el Tesoro. -/
example : DiligenciaDeDinero.esCorrecta
    { constaEnDiligencia := true, seEmiteDuplicado := true, seIngresaEnElTesoro := true } = true := by
  decide

/-- [RGR 78.1] Sin el duplicado que queda en poder del obligado, la diligencia de dinero no es correcta. -/
example : DiligenciaDeDinero.esCorrecta
    { constaEnDiligencia := true, seEmiteDuplicado := false, seIngresaEnElTesoro := true } = false := by
  decide

/-- [RGR 78.1] Sin el ingreso de la suma en el Tesoro el embargo de dinero no está terminado. -/
example : DiligenciaDeDinero.esCorrecta
    { constaEnDiligencia := true, seEmiteDuplicado := true, seIngresaEnElTesoro := false } = false := by
  decide

/-- [RGR 78.2] De la recaudación de cajas y taquillas de una empresa en funcionamiento se exceptúa lo
necesario para no paralizarla. -/
example : seExceptuaLaCantidadParaNoParalizar true = true := by decide

/-- [RGR 78.2] En una empresa que no se paraliza no se exceptúa cantidad alguna. -/
example : seExceptuaLaCantidadParaNoParalizar false = false := by decide

/-! ### Art. 79: dinero en cuentas de entidades de crédito -/

/-- [RGR 79.3] La retención de los fondos se hace como máximo en cinco días. -/
example : diasParaLaRetencionDeFondos = 5 := by decide

/-- [RGR 79.6] El ingreso de lo retenido se hace veinte días naturales después de la traba. -/
example : diasParaElIngresoDeLoRetenido = 20 := by decide

/-- [RGR 79.6] Traba el día 100: el ingreso vence el día 121, porque los veinte días se cuentan desde el
siguiente a la traba. -/
example : diaDeIngresoDeLoRetenido 100 = 121 := by decide

/-- [RGR 79.3] El embargo surte efectos legales desde el día de presentación de la diligencia, no desde la
retención. -/
example : diaDeEfectosDelEmbargo 7 = 7 := by decide

/-- [RGR 79.6] En cuentas a plazo, el ingreso se hace en la fecha del párrafo anterior o al día siguiente
del fin del plazo, la posterior: traba el día 0 y vencimiento el día 30, se ingresa el día 31. -/
example : diaDeIngresoEnCuentaAPlazo 0 30 = 31 := by decide

/-- [RGR 79.6] En cuentas a plazo que vencen antes de los veinte días rige la regla general: día 21. -/
example : diaDeIngresoEnCuentaAPlazo 0 5 = 21 := by decide

/-- [RGR 79.3] Los efectos del embargo nunca se retrasan hasta la retención: la retención puede tardar cinco
días y los efectos son inmediatos. -/
theorem los_efectos_preceden_a_la_retencion (d : Nat) :
    diaDeEfectosDelEmbargo d ≤ diaDeIngresoDeLoRetenido d := by
  unfold diaDeEfectosDelEmbargo diaDeIngresoDeLoRetenido
  omega

/-- [RGR 79.1] Conocida al menos una cuenta, el embargo se extiende al resto de bienes de la entidad. -/
example : seExtiendeALosDemasBienesDeLaEntidad true = true := by decide

/-- [RGR 79.1] Sin ninguna cuenta conocida no hay diligencia que extender: hace falta identificar una. -/
example : seExtiendeALosDemasBienesDeLaEntidad false = false := by decide

/-- [RGR 79.5] La entidad depositaria no puede ampliar ni reducir el embargo. -/
example : laEntidadPuedeModificarElEmbargo = false := by decide

/-! ### Arts. 80 y 81: valores y créditos a corto plazo -/

/-- [RGR 80.2] Con concordancia confirmada y valores suficientes, el resultado es de concordancia. -/
example : resultadoEnLaEntidadDepositaria true false = ResultadoDeLaPresentacion.concordancia := by decide

/-- [RGR 80.2] Con valores insuficientes hay discordancia con relación, aunque se confirme la concordancia.
-/
example : resultadoEnLaEntidadDepositaria true true =
    ResultadoDeLaPresentacion.discordanciaConRelacion := by decide

/-- [RGR 80.2] Sin concordancia confirmada hay discordancia con relación. -/
example : resultadoEnLaEntidadDepositaria false false =
    ResultadoDeLaPresentacion.discordanciaConRelacion := by decide

/-- [RGR 80.2] La relación de valores se emite en cinco días. -/
example : diasParaLaRelacionDeValores = 5 := by decide

/-- [RGR 80.2] Los valores se consideran trabados el mismo día de la presentación de la diligencia. -/
example : diaDeLaTrabaDeValores 12 = 12 := by decide

/-- [RGR 80.5] Notificada la diligencia al deudor, el pago a este ya no libera al obligado. -/
example : elPagoAlObligadoSigueSiendoLiberatorio true = false := by decide

/-- [RGR 80.5] Sin notificar al deudor, el pago a este sigue liberando. -/
example : elPagoAlObligadoSigueSiendoLiberatorio false = true := by decide

/-! ### Art. 82: sueldos, salarios y pensiones -/

/-- [RGR 82.1] Con una parte inembargable de 1.000 €, un sueldo de 1.600 € deja 600 € embargables. -/
example : embargableDelSueldo (fun _ => 1000) 1600 = 600 := by decide

/-- [RGR 82.1] Un sueldo íntegramente inembargable no deja nada que embargar. -/
example : embargableDelSueldo (fun p => p) (euros 2000) = 0 := by decide

/-- [RGR 82.2] La acumulación de dos percepciones de 600 € con 1.000 € inembargables hace embargables 200 €
que por separado no lo serían. -/
example : embargableSobreLaSuma (fun _ => 1000) [600, 600] = 200 := by decide

/-- [RGR 82.2] Percibidas por separado, esas mismas dos percepciones no dejan nada embargable. -/
example : embargablePorPercepcion (fun _ => 1000) [600, 600] = 0 := by decide

/-- [RGR 82.2] Propiedad de seguridad: lo embargable sobre la suma nunca excede de la suma de las
percepciones. -/
theorem lo_embargable_no_excede_de_lo_percibido (p1 p2 : Centimos) :
    embargableSobreLaSuma (fun _ => 1000) [p1, p2] ≤ p1 + p2 := by
  unfold embargableSobreLaSuma restarSinNegativo
  rw [sumaDos]
  exact Nat.sub_le _ _

/-- [RGR 82.3] La propuesta de pagos del obligado se acepta si no obstaculiza el cobro. -/
example : seAceptaLaPropuestaDelObligado false = true := by decide

/-- [RGR 82.3] Si la propuesta obstaculiza el cobro, no se acepta. -/
example : seAceptaLaPropuestaDelObligado true = false := by decide

/-- [RGR 82.3] Con percepciones futuras y otros bienes, una vez cobradas las vencidas se pueden embargar
esos otros bienes sin esperar a los devengos. -/
example : sePuedeEmbargarOtrosBienes true true = true := by decide

/-- [RGR 82.3] Mientras no estén cobradas las percepciones vencidas no se acude a los demás bienes. -/
example : sePuedeEmbargarOtrosBienes true false = false := by decide

/-- [RGR 82.4] Cubierto el débito, se notifica la finalización de las retenciones. -/
example : seNotificaLaFinalizacionDeLasRetenciones true = true := by decide

/-! ### Art. 83 y anotación: inmuebles, mandamiento de anotación y registradores -/

/-- [RGR 83.1] La diligencia de un inmueble exige los datos del titular, la descripción de la finca, los
derechos del obligado, el importe y su responsabilidad, la advertencia de anotación y el estado civil. -/
example : DiligenciaInmueble.esCompleta
    { datosDelTitularYPoseedor := true, descripcionDeLaFinca := true, derechosDelObligado := true,
      importeYResponsabilidad := true, advertenciaDeAnotacion := true, estadoCivilYRegimen := true } =
    true := by
  decide

/-- [RGR 83.1] Sin el estado civil y el régimen económico matrimonial la diligencia del inmueble está
incompleta: de ellos depende la notificación al cónyuge del art. 76.3. -/
example : DiligenciaInmueble.esCompleta
    { datosDelTitularYPoseedor := true, descripcionDeLaFinca := true, derechosDelObligado := true,
      importeYResponsabilidad := true, advertenciaDeAnotacion := true, estadoCivilYRegimen := false } =
    false := by
  decide

/-- [RGR 83.3] El deslinde se practica en quince días. -/
example : diasParaElDeslinde = 15 := by decide

/-- [RGR 83.2] Los títulos de propiedad se reclaman ya en la notificación de la diligencia. -/
example : seRequierenLosTitulosEnLaDiligencia = true := by decide

/-- [RGR 84] La anotación preventiva se solicita cuando el bien es inscribible en el Registro de la
Propiedad. -/
example : seSolicitaAnotacionPreventiva true = true := by decide

/-- [RGR 84] Sobre bienes no inscribibles no hay anotación preventiva que pedir. -/
example : seSolicitaAnotacionPreventiva false = false := by decide

/-- [RGR 84] Antes de anotar hay que haber practicado todas las notificaciones del art. 76.3. -/
example : hayQueNotificarAntesDeAnotar false = true := by decide

/-- [RGR 84] Practicadas todas las notificaciones, ya se puede anotar. -/
example : hayQueNotificarAntesDeAnotar true = false := by decide

/-- [RGR 84] Un mandamiento de anotación con sus seis extremos está completo. -/
example : MandamientoDeAnotacion.esCompleto
    { certificacionDeProvidenciaYDiligencia := true, descripcionDelDerecho := true,
      datosDelPoseedor := true, importeYResponsabilidad := true, anotacionAFavorDelAcreedor := true,
      noHayMasDatosQueLosDelMandamiento := true } = true := by
  decide

/-- [RGR 86.1] El mandamiento se presenta por triplicado. -/
example : ejemplaresDelMandamiento = 3 := by decide

/-- [RGR 86.4] Cuando lo exigen las actuaciones se presenta mandamiento de prórroga. -/
example : procedeProrrogaDeLaAnotacion true = true := by decide

/-- [RGR 87.1] Sin defecto subsanable no hay nada que subsanar. -/
example : seSubsanaElDefecto false = false := by decide

/-- [RGR 88.1] El registrador no puede dilatar los asientos: los practica en los plazos de la legislación
hipotecaria. -/
example : elRegistradorPuedeDilatarLosAsientos = false := by decide

/-! ### Arts. 89 a 92: rentas, establecimientos, metales y muebles -/

/-- [RGR 89.1] Notificada la diligencia, el pagador de las rentas retiene e ingresa hasta cubrir la deuda.
-/
example : elPagadorRetieneLasRentas true = true := by decide

/-- [RGR 89.1] Sin notificación, el pagador de las rentas no retiene. -/
example : elPagadorRetieneLasRentas false = false := by decide

/-- [RGR 89.2] Con frutos de una empresa o actividad puede nombrarse interventor. -/
example : sePuedeNombrarInterventorEnLosFrutos true = true := by decide

/-- [RGR 89.3] Con frutos asegurados se notifica a la aseguradora. -/
example : seNotificaALaAseguradora true = true := by decide

/-- [RGR 90.1] El establecimiento mercantil se embarga en sus cinco clases de bienes. -/
example : bienesDelEstablecimiento.length = 5 := by decide

/-- [RGR 90.2] El nombramiento de administrador o interventor exige audiencia previa. -/
example : exigeAudienciaPrevia MedidaEnElEstablecimiento.nombramientoDeAdministradorOInterventor = true := by
  decide

/-- [RGR 90.2] El precinto del local no exige audiencia previa. -/
example : exigeAudienciaPrevia MedidaEnElEstablecimiento.precintoDelLocal = false := by decide

/-- [RGR 90] Con el inmueble arrendado se notifica al arrendador. -/
example : seNotificaAlArrendador true = true := by decide

/-- [RGR 91] Los metales, piedras, joyas y antigüedades se depositan en establecimiento adecuado. -/
example : seDepositanLosObjetosDeValor true = true := by decide

/-- [RGR 91] Un bien mueble ordinario no exige ese depósito. -/
example : seDepositanLosObjetosDeValor false = false := by decide

/-- [RGR 92.4] El vehículo se pone a disposición en cinco días. -/
example : diasParaPonerElVehiculoADisposicion = 5 := by decide

/-- [RGR 92.4] Localizado y no puesto a disposición, se ordena la captura del vehículo. -/
example : seOrdenaLaCapturaDelVehiculo false true = true := by decide

/-- [RGR 92.4] Puesto a disposición, no hay captura que ordenar aunque estuviera localizado. -/
example : seOrdenaLaCapturaDelVehiculo true true = false := by decide

/-- [RGR 92.2] Sobre bien inscribible en el Registro de Bienes Muebles se expide mandamiento. -/
example : seExpideMandamientoDeBienesMuebles true = true := by decide

/-! ### Arts. 93 a 96: créditos a largo plazo y depósito -/

/-- [RGR 93.1] El embargo del plan de pensiones se ejecuta cuando se ha causado el derecho a la prestación.
-/
example : seEjecutaElEmbargoDelPlanDePensiones true = true := by decide

/-- [RGR 93.1] Sin derecho causado no se ejecuta el embargo del plan. -/
example : seEjecutaElEmbargoDelPlanDePensiones false = false := by decide

/-- [RGR 93.2] Las entidades gestoras dan traslado del embargo en diez días. -/
example : diasParaElTrasladoDelEmbargoDelPlan = 10 := by decide

/-- [RGR 94] El obligado no puede oponerse al depósito en sus propios locales. -/
example : elObligadoPuedeOponerseAlDepositoEnSusLocales = false := by decide

/-- [RGR 94] El depósito en locales del obligado exige precinto. -/
example : elDepositoEnLocalesDelObligadoExigePrecinto = true := by decide

/-- [RGR 95] El depositario cumple con custodia, devolución a requerimiento y diligencia debida. -/
example : DeberesDelDepositario.cumple
    { custodiaYConservacion := true, devolucionCuandoSeLeRequiera := true, diligenciaDebida := true } =
    true := by
  decide

/-- [RGR 95] Sin diligencia debida el depositario no cumple sus deberes. -/
example : DeberesDelDepositario.cumple
    { custodiaYConservacion := true, devolucionCuandoSeLeRequiera := true, diligenciaDebida := false } =
    false := by
  decide

/-- [RGR 96] Los actos que exceden la mera custodia precisan autorización del órgano de recaudación. -/
example : precisaAutorizacion true = true := by decide

/-- [RGR 96.1] El depositario que no es el propio obligado tiene derecho a retribución. -/
example : tieneDerechoARetribucion false = true := by decide

/-- [RGR 96.1] El obligado que custodia sus propios bienes no cobra por ello. -/
example : tieneDerechoARetribucion true = false := by decide

/-- [RGR 96.2] El depositario rinde las cuentas que le ordene el órgano de recaudación. -/
example : debeRendirCuentas true = true := by decide

/-- [RGR 96.3] El depositario que incumple puede ser responsable solidario de lo no justificado. -/
example : puedeSerResponsableSolidario true = true := by decide

/-- [RGR 96.3] El depositario que cumple no responde solidariamente. -/
example : puedeSerResponsableSolidario false = false := by decide

/-! ## 5. Arts. 44 a 54 — aplazamiento y fraccionamiento -/

/-! ### Arts. 44 a 47: deuda aplazable, solicitud, documentación e inadmisión -/

/-- [RGR 44.2] Una deuda de titularidad de la Hacienda pública sin excepción legal es aplazable. -/
example : esAplazable true false = true := by decide

/-- [RGR 44.2] Una deuda excluida por la ley no es aplazable aunque sea de la Hacienda pública. -/
example : esAplazable true true = false := by decide

/-- [RGR 44.2] Una deuda ajena a la Hacienda pública no se rige por este reglamento. -/
example : esAplazable false false = false := by decide

/-- [RGR 44.2] Propiedad de seguridad: la excepción legal sólo excluye si la deuda es de la Hacienda
pública; sobre deuda ajena la excepción es irrelevante. -/
theorem la_excepcion_legal_no_altera_la_deuda_ajena (e : Bool) : esAplazable false e = false := by
  cases e <;> rfl

/-- [RGR 46.1] En periodo voluntario la solicitud está en plazo siempre. -/
example : solicitudEnPlazo PeriodoDeIngreso.voluntario true = true := by decide

/-- [RGR 46.1] En periodo ejecutivo la solicitud es extemporánea si ya se notificó el acuerdo de
enajenación. -/
example : solicitudEnPlazo PeriodoDeIngreso.ejecutivo true = false := by decide

/-- [RGR 46.1] En periodo ejecutivo, presentada antes del acuerdo de enajenación, la solicitud está en
plazo. -/
example : solicitudEnPlazo PeriodoDeIngreso.ejecutivo false = true := by decide

/-- [RGR 46.1] Propiedad de seguridad: en periodo voluntario la solicitud nunca es extemporánea, se haya
notificado o no el acuerdo de enajenación. -/
theorem en_voluntario_nunca_es_extemporanea (n : Bool) :
    solicitudEnPlazo PeriodoDeIngreso.voluntario n = true := by
  cases n <;> rfl

/-- [RGR 46.1] La autoliquidación extemporánea sólo se tiene por presentada en periodo voluntario si va
junto con la solicitud. -/
example : autoliquidacionExtemporaneaEstaEnVoluntario true = true := by decide

/-- [RGR 46.1] Presentada por separado, la autoliquidación extemporánea no abre el periodo voluntario. -/
example : autoliquidacionExtemporaneaEstaEnVoluntario false = false := by decide

/-- [RGR 46.2] La solicitud con todos los datos está completa fuera del concurso y sin domiciliación
obligatoria. -/
example : datosCompletosDeLaSolicitud.esCompleta false false = true := by decide

/-- [RGR 46.2.c)] Sin las causas que motivan la solicitud, esta está incompleta. -/
example : ({ datosCompletosDeLaSolicitud with causas := false }).esCompleta false false = false := by
  decide

/-- [RGR 46.2.e)] Sin la garantía que se ofrece, la solicitud está incompleta. -/
example : ({ datosCompletosDeLaSolicitud with garantiaOfrecida := false }).esCompleta false false = false := by
  decide

/-- [RGR 46.2.f)] Cuando la Administración exige orden de domiciliación, sin ella la solicitud está
incompleta. -/
example : ({ datosCompletosDeLaSolicitud with ordenDeDomiciliacion := false }).esCompleta true false =
    false := by
  decide

/-- [RGR 46.2.f)] Si la domiciliación no es obligatoria, su ausencia no vicia la solicitud. -/
example : ({ datosCompletosDeLaSolicitud with ordenDeDomiciliacion := false }).esCompleta false false =
    true := by
  decide

/-- [RGR 46.2.h)] En concurso, sin la indicación de que la deuda no es crédito contra la masa, la solicitud
está incompleta. -/
example : ({ datosCompletosDeLaSolicitud with noEsCreditoContraLaMasa := false }).esCompleta false true =
    false := by
  decide

/-- [RGR 46.2.h)] Fuera del concurso esa indicación no se exige. -/
example : ({ datosCompletosDeLaSolicitud with noEsCreditoContraLaMasa := false }).esCompleta false false =
    true := by
  decide

/-- [RGR 46.3] El aval solidario no exige la documentación de bienes del art. 46.4. -/
example : exigeDocumentacionDeBienes GarantiaOfrecida.avalSolidario = false := by decide

/-- [RGR 46.4] La garantía sobre otros bienes sí exige la documentación del art. 46.4. -/
example : exigeDocumentacionDeBienes GarantiaOfrecida.otrosBienes = true := by decide

/-- [RGR 46.4] La documentación completa basta para el obligado que lleva contabilidad. -/
example : DocumentacionGarantia.esSuficiente
    { declaracionDeImposibilidad := true, valoracionIndependiente := true,
      balanceDelUltimoEjercicio := true } true = true := by
  decide

/-- [RGR 46.4.c)] Al obligado a llevar contabilidad se le exige el balance del último ejercicio. -/
example : DocumentacionGarantia.esSuficiente
    { declaracionDeImposibilidad := true, valoracionIndependiente := true,
      balanceDelUltimoEjercicio := false } true = false := by
  decide

/-- [RGR 46.4.c)] Al obligado que no lleva contabilidad no se le exige el balance. -/
example : DocumentacionGarantia.esSuficiente
    { declaracionDeImposibilidad := true, valoracionIndependiente := true,
      balanceDelUltimoEjercicio := false } false = true := by
  decide

/-- [RGR 46.4.a)] Sin la declaración de imposibilidad de obtener aval o seguro no hay garantía de
bienes. -/
example : DocumentacionGarantia.esSuficiente
    { declaracionDeImposibilidad := false, valoracionIndependiente := true,
      balanceDelUltimoEjercicio := true } false = false := by
  decide

/-- [RGR 46.5] La dispensa exige tres ejercicios de balance. -/
example : aniosDeBalanceExigidos GarantiaOfrecida.dispensa = 3 := by decide

/-- [RGR 46.4.c)] La garantía sobre bienes exige un ejercicio de balance. -/
example : aniosDeBalanceExigidos GarantiaOfrecida.otrosBienes = 1 := by decide

/-- [RGR 46.3] Ni el aval ni el seguro de caución exigen balance del solicitante. -/
example : aniosDeBalanceExigidos GarantiaOfrecida.avalSolidario = 0 ∧
    aniosDeBalanceExigidos GarantiaOfrecida.seguroDeCaucion = 0 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 46.5] Propiedad de seguridad: la dispensa es la que más ejercicios de balance exige, por ser la que
aparta la garantía. -/
theorem la_dispensa_exige_mas_balances (g : GarantiaOfrecida) :
    aniosDeBalanceExigidos g ≤ aniosDeBalanceExigidos GarantiaOfrecida.dispensa := by
  cases g <;> decide

/-- [RGR 46.6] La subsanación de la solicitud tiene diez días. -/
example : diasSubsanacionSolicitud = 10 := by decide

/-- [RGR 46.6] En periodo voluntario, si no se subsana y el plazo de subsanación termina después del de
ingreso, se inicia el apremio. -/
example : seIniciaElApremioTrasLaSubsanacionNoAtendida PeriodoDeIngreso.voluntario true false = true := by
  decide

/-- [RGR 46.6] Si el plazo de subsanación termina antes que el de ingreso, no se abre el apremio: el
obligado aún puede ingresar. -/
example : seIniciaElApremioTrasLaSubsanacionNoAtendida PeriodoDeIngreso.voluntario false false = false := by
  decide

/-- [RGR 46.6] En periodo ejecutivo el apremio ya está abierto, se subsane o no. -/
example : seIniciaElApremioTrasLaSubsanacionNoAtendida PeriodoDeIngreso.ejecutivo false true = true := by
  decide

/-- [RGR 47.1] La falta de autoliquidación obliga a inadmitir la solicitud. -/
example : procedeInadmisionSolicitud { faltaLaAutoliquidacion := true } = true := by decide

/-- [RGR 47.1] La autoliquidación presentada tras la remisión al fiscal obliga a inadmitir. -/
example : procedeInadmisionSolicitud { autoliquidacionTrasRemisionAlFiscal := true } = true := by decide

/-- [RGR 47.1] La reiteración de la solicitud obliga a inadmitir. -/
example : procedeInadmisionSolicitud { reiterativaSinModificacionSustancial := true } = true := by decide

/-- [RGR 47.1] Sin causa de inadmisión, la solicitud no se inadmite. -/
example : procedeInadmisionSolicitud {} = false := by decide

/-- [RGR 47.3] La inadmisión tiene por no presentada la solicitud: no abre el plazo de ingreso del
art. 62.2. -/
example : abreElPlazoDeIngresoDel62_2 ResultadoDeLaSolicitud.inadmitida = false := by decide

/-- [RGR 52.4.a)] La denegación sí abre el plazo de ingreso del art. 62.2. -/
example : abreElPlazoDeIngresoDel62_2 ResultadoDeLaSolicitud.denegada = true := by decide

/-- [RGR 52.1] La concesión no abre plazo de ingreso: lo que hay es calendario de pagos. -/
example : abreElPlazoDeIngresoDel62_2 ResultadoDeLaSolicitud.concedida = false := by decide

/-- [RGR 47.4] La inadmisión es recurrible. -/
example : admiteRecurso ResultadoDeLaSolicitud.inadmitida = true := by decide

/-- [RGR 52.1] La concesión no es recurrible: satisface la pretensión. -/
example : admiteRecurso ResultadoDeLaSolicitud.concedida = false := by decide

/-- [RGR 47.3] [RGR 52.4] Propiedad de seguridad: sólo la denegación abre plazo de ingreso; la inadmisión,
que deja la solicitud por no presentada, no. -/
theorem la_inadmision_no_abre_plazo_de_ingreso :
    abreElPlazoDeIngresoDel62_2 ResultadoDeLaSolicitud.inadmitida = false ∧
      abreElPlazoDeIngresoDel62_2 ResultadoDeLaSolicitud.denegada = true := by
  refine ⟨rfl, rfl⟩

/-! ### Arts. 48 a 50: garantías y dispensa -/

/-- [RGR 48.1] Al solicitante que es Administración pública no se le exige garantía. -/
example : exigeGarantia true = false := by decide

/-- [RGR 48.1] Al particular sí se le exige. -/
example : exigeGarantia false = true := by decide

/-- [RGR 48.2] En periodo voluntario la garantía es la deuda más los intereses más el 25 %: 1.000 € sin
intereses exigen 1.250 €. -/
example : garantiaEnPeriodoVoluntario (euros 1000) 0 = euros 1250 := by decide

/-- [RGR 48.2] Con 100 € de intereses: 1.100 € más el 25 %, es decir 1.375 €. -/
example : garantiaEnPeriodoVoluntario (euros 1000) (euros 100) = euros 1375 := by decide

/-- [RGR 48.3] En periodo ejecutivo el porcentaje es el 5 %: 1.200 € sin intereses exigen 1.260 €. -/
example : garantiaEnPeriodoEjecutivo (euros 1200) 0 = euros 1260 := by decide

/-- [RGR 48.3] Con 100 € de intereses: 1.100 € más el 5 %, es decir 1.155 €. -/
example : garantiaEnPeriodoEjecutivo (euros 1000) (euros 100) = euros 1155 := by decide

/-- [RGR 48.2] En periodo voluntario el importe a garantizar es la deuda más los intereses, sin recargo. -/
example : importeDeLaGarantia PeriodoDeIngreso.voluntario (euros 1000) (euros 200) 0 = euros 1250 := by
  decide

/-- [RGR 48.3] En periodo ejecutivo el importe incluye el recargo y sobre esa suma se aplica el 5 %. -/
example : importeDeLaGarantia PeriodoDeIngreso.ejecutivo (euros 1000) (euros 200) 0 = euros 1260 := by
  decide

/-- [RGR 48.2] Propiedad de seguridad: la garantía del periodo voluntario cubre siempre la deuda y los
intereses; nunca se constituye por menos de lo que se debe. -/
theorem la_garantia_cubre_la_deuda_y_los_intereses (d i : Centimos) :
    d + i ≤ garantiaEnPeriodoVoluntario d i := by
  unfold garantiaEnPeriodoVoluntario
  exact Nat.le_add_right _ _

/-- [RGR 48.3] Propiedad de seguridad: la garantía del periodo ejecutivo cubre también el importe aplazado
con su recargo y los intereses. -/
theorem la_garantia_del_ejecutivo_cubre_el_importe (d i : Centimos) :
    d + i ≤ garantiaEnPeriodoEjecutivo d i := by
  unfold garantiaEnPeriodoEjecutivo
  exact Nat.le_add_right _ _

/-- [RGR 48.2] [RGR 48.3] Propiedad de seguridad: sobre la misma base, el 25 % del periodo voluntario nunca
deja menos cobertura que el 5 % del ejecutivo. -/
theorem el_veinticinco_por_ciento_no_baja_del_cinco (s : Centimos) :
    s + aplicarPorcentaje s 5 ≤ s + aplicarPorcentaje s 25 := by
  unfold aplicarPorcentaje
  exact Nat.add_le_add_left (Nat.div_le_div_right (Nat.mul_le_mul_left s (by omega))) s

/-- [RGR 48.3] La garantía única alcanza a todas las fracciones. -/
example : alcanzaTodasLasFracciones ModalidadGarantia.unicaParaTodas = true := by decide

/-- [RGR 48.3] Las garantías parciales e independientes no alcanzan a las demás fracciones. -/
example : alcanzaTodasLasFracciones ModalidadGarantia.parcialesEIndependientes = false := by decide

/-- [RGR 48.5] Con vencimientos al mes 12 y al mes 24, la garantía debe vivir hasta el mes 30. -/
example : vigenciaMinimaDeLaGarantia {} 12 24 = 30 := by decide

/-- [RGR 48.5] Con la otra lectura, la vigencia se mide por el primer plazo: hasta el mes 18. -/
example : vigenciaMinimaDeLaGarantia { vigenciaGarantiaSeMideRespectoDelUltimoPlazo := false } 12 24 = 18 := by
  decide

/-- [RGR 48.5] Propiedad de seguridad: con un solo plazo las dos lecturas dan la misma vigencia; la
discrepancia sólo aparece con varios vencimientos. -/
theorem las_dos_lecturas_coinciden_con_un_solo_plazo (p : Nat) :
    vigenciaMinimaDeLaGarantia {} p p =
      vigenciaMinimaDeLaGarantia { vigenciaGarantiaSeMideRespectoDelUltimoPlazo := false } p p := by
  simp [vigenciaMinimaDeLaGarantia]

/-- [RGR 48.5] Propiedad de seguridad: la vigencia mínima excede en seis meses al plazo garantizado que se
tome como referencia. -/
theorem la_vigencia_excede_al_plazo_garantizado (c : Criterios) (p u : Nat) (h : u ≤ p) :
    u ≤ vigenciaMinimaDeLaGarantia c p u := by
  unfold vigenciaMinimaDeLaGarantia
  split <;> omega

/-- [RGR 48.4] La valoración insuficiente obliga a requerir complemento de garantía. -/
example : procedeRequerirComplemento true false = true := by decide

/-- [RGR 48.4] En los supuestos de dispensa no se requiere complemento. -/
example : procedeRequerirComplemento true true = false := by decide

/-- [RGR 48.4] Con garantía suficiente no hay nada que complementar. -/
example : procedeRequerirComplemento false false = false := by decide

/-- [RGR 48.4] El complemento de garantía se aporta en diez días. -/
example : diasComplementoDeGarantia = 10 := by decide

/-- [RGR 48.6] La garantía se formaliza en dos meses. -/
example : mesesFormalizacionGarantia = 2 := by decide

/-- [RGR 48.6] Sin formalización la concesión no despliega efectos. -/
example : laConcesionEsEficaz false = false := by decide

/-- [RGR 48.6] Formalizada la garantía, la concesión es eficaz. -/
example : laConcesionEsEficaz true = true := by decide

/-- [RGR 48.7] No formalizar en periodo voluntario abre el periodo ejecutivo con recargo. -/
example : consecuenciaDeNoFormalizar PeriodoDeIngreso.voluntario =
    ConsecuenciaNoFormalizar.periodoEjecutivoYRecargo := by decide

/-- [RGR 48.7.b)] No formalizar en periodo ejecutivo sólo hace continuar el apremio ya abierto. -/
example : consecuenciaDeNoFormalizar PeriodoDeIngreso.ejecutivo =
    ConsecuenciaNoFormalizar.continuaElApremio := by decide

/-- [RGR 48.9] La garantía se libera con el pago total de la deuda garantizada. -/
example : procedeLiberarLaGarantia true = true := by decide

/-- [RGR 48.9] Sin pago total no se libera la garantía. -/
example : procedeLiberarLaGarantia false = false := by decide

/-- [RGR 48.9] Con garantías parciales e independientes el pago de una fracción no libera las demás. -/
example : seLiberaTodaLaGarantiaAlPagar ModalidadGarantia.parcialesEIndependientes = false := by decide

/-- [RGR 49.1] Si es posible el embargo conforme a los arts. 75 a 93, se deniega la medida cautelar en
sustitución, aunque el bien sea inscribible e inscrito. -/
example : procedeMedidaCautelarEnSustitucion true true true = false := by decide

/-- [RGR 49.1] Sobre bien inscribible y no inscrito, tampoco procede la medida cautelar. -/
example : procedeMedidaCautelarEnSustitucion false true false = false := by decide

/-- [RGR 49.1] Sin embargo posible y con el bien inscrito, procede la medida cautelar. -/
example : procedeMedidaCautelarEnSustitucion false true true = true := by decide

/-- [RGR 49.1] Sobre bienes no inscribibles y sin embargo posible, procede sin más. -/
example : procedeMedidaCautelarEnSustitucion false false false = true := by decide

/-- [RGR 49.1] Propiedad de seguridad: siempre que sea posible el embargo, la medida cautelar se deniega,
sean cuales sean las circunstancias del bien. -/
theorem con_embargo_posible_no_hay_medida_cautelar (b i : Bool) :
    procedeMedidaCautelarEnSustitucion true b i = false := by
  cases b <;> cases i <;> rfl

/-- [RGR 50.1] Si aparecen bienes en la investigación, se requiere al solicitante que los aporte. -/
example : procedeRequerirBienesTrasLaInvestigacion true = true := by decide

/-- [RGR 50.1] Sin bienes que aparezcan no hay requerimiento de aportación. -/
example : procedeRequerirBienesTrasLaInvestigacion false = false := by decide

/-- [RGR 50.2] El trámite de alegaciones de la dispensa tiene quince días. -/
example : diasAlegacionesDispensa = 15 := by decide

/-- [RGR 50.1] Concedida la dispensa, el solicitante debe comunicar las variaciones patrimoniales. -/
example : debeComunicarVariaciones true = true := by decide

/-- [RGR 50.1] Sin dispensa no hay deber de comunicar variaciones. -/
example : debeComunicarVariaciones false = false := by decide

/-- [RGR 50.2] Antes del reparto de beneficios hay que garantizar la deuda. -/
example : exigeGarantiaAntesDelRepartoDeBeneficios true = true := by decide

/-- [RGR 50.3] La dispensa parcial extiende la garantía a todas las fracciones. -/
example : laGarantiaParcialAlcanzaTodasLasFracciones true = true := by decide

/-! ### Arts. 51 a 54: tramitación, intereses y falta de pago -/

/-- [RGR 51.1] La tramitación exige examen de liquidez, valoración de la garantía y propuesta de
resolución. -/
example : Tramitacion.esCompleta
    { examenDeLiquidezYCapacidad := true, valoracionDeLaGarantia := true, propuestaDeResolucion := true } =
    true := by
  decide

/-- [RGR 51.1] Sin propuesta de resolución la tramitación está incompleta. -/
example : Tramitacion.esCompleta
    { examenDeLiquidezYCapacidad := true, valoracionDeLaGarantia := true, propuestaDeResolucion := false } =
    false := by
  decide

/-- [RGR 51.1] El incumplimiento de alguno de los pagos propuestos permite denegar por dificultades
estructurales de tesorería. -/
example : permiteDenegarPorDificultadesEstructurales true = true := by decide

/-- [RGR 51.2] El ingreso durante la tramitación devenga intereses desde el fin del plazo voluntario. -/
example : diasDeInteresPorIngresoDuranteLaTramitacion 100 130 = 30 := by decide

/-- [RGR 52.1] Imputación del pago al principal pendiente: 300 € de deuda menos 100 € pagados dejan 200 €.
-/
example : imputacionDelPagoDelCalendario (euros 100) (euros 300) = euros 200 := by decide

/-- [RGR 52.1] Un pago mayor que el principal pendiente deja saldo cero: no hay saldo negativo. -/
example : imputacionDelPagoDelCalendario (euros 500) (euros 300) = 0 := by decide

/-- [RGR 52.2] Los vencimientos se fijan en los días 5 y 20 de cada mes. -/
example : esDiaDeVencimiento 5 = true := by decide

/-- [RGR 52.2] El día 20 también es vencimiento. -/
example : esDiaDeVencimiento 20 = true := by decide

/-- [RGR 52.2] El día 4 no es vencimiento. -/
example : esDiaDeVencimiento 4 = false := by decide

/-- [RGR 52.2] El día 21 no es vencimiento. -/
example : esDiaDeVencimiento 21 = false := by decide

/-- [RGR 52.2] Propiedad de seguridad: los únicos vencimientos posibles del calendario son el 5 y el 20. -/
theorem solo_el_cinco_y_el_veinte_son_vencimiento (d : Nat) (h : esDiaDeVencimiento d = true) :
    d = 5 ∨ d = 20 := by
  unfold esDiaDeVencimiento at h
  simpa only [Bool.or_eq_true, beq_iff_eq] using h

/-- [RGR 52.2] No se acumulan en la misma fracción deudas de distinto periodo. -/
example : sePuedenAcumularEnLaMismaFraccion true = false := by decide

/-- [RGR 52.2] Las deudas del mismo periodo sí se acumulan en una fracción. -/
example : sePuedenAcumularEnLaMismaFraccion false = true := by decide

/-- [RGR 52.2] Las fracciones del periodo ejecutivo van primero. -/
example : ordenDeLasFracciones PeriodoDeIngreso.ejecutivo = 1 := by decide

/-- [RGR 52.2] Las del periodo voluntario van después. -/
example : ordenDeLasFracciones PeriodoDeIngreso.voluntario = 2 := by decide

/-- [RGR 52.2] La solicitud se resuelve en seis meses. -/
example : mesesResolucionSolicitud = 6 := by decide

/-- [RGR 52.5] A los seis meses exactos todavía no hay silencio. -/
example : silencioDeLaSolicitudEsDesestimatorio 6 = false := by decide

/-- [RGR 52.5] Al séptimo mes la solicitud se entiende desestimada. -/
example : silencioDeLaSolicitudEsDesestimatorio 7 = true := by decide

/-- [RGR 52.5] El silencio es desestimatorio y nunca concede lo pedido. -/
example : elSilencioConcedeLaSolicitud = false := by decide

/-- [RGR 52.4] La denegación en periodo voluntario abre el plazo del 62.2 y luego el apremio. -/
example : consecuenciaDeLaDenegacion PeriodoDeIngreso.voluntario =
    ConsecuenciaDenegacion.plazoDeIngreso62_2YDespuesApremio := by decide

/-- [RGR 52.4.b)] La denegación en periodo ejecutivo inicia o continúa el apremio. -/
example : consecuenciaDeLaDenegacion PeriodoDeIngreso.ejecutivo =
    ConsecuenciaDenegacion.seIniciaOContinuaElApremio := by decide

/-- [RGR 52.3] La notificación de la concesión advierte de los arts. 48 y 54 y calcula los intereses. -/
example : NotificacionDeLaConcesion.esCompleta
    { advertenciaDel48 := true, advertenciaDel54 := true, calculoDeIntereses := true } = true := by
  decide

/-- [RGR 52.3] Sin el cálculo de intereses de cada plazo, la notificación de la concesión está incompleta.
-/
example : NotificacionDeLaConcesion.esCompleta
    { advertenciaDel48 := true, advertenciaDel54 := true, calculoDeIntereses := false } = false := by
  decide

/-- [RGR 52.3] La modificación del acuerdo no tiene efectos suspensivos. -/
example : laModificacionTieneEfectosSuspensivos = false := by decide

/-- [RGR 53.1] La base de los intereses excluye el recargo del periodo ejecutivo: es el principal. -/
example : baseDeLosIntereses PeriodoDeIngreso.ejecutivo (euros 1000) (euros 200) = euros 1000 := by decide

/-- [RGR 53.1] En periodo voluntario la base es el principal, como en el ejecutivo. -/
example : baseDeLosIntereses PeriodoDeIngreso.voluntario (euros 1000) (euros 200) = euros 1000 := by decide

/-- [RGR 53.1] Los días de interés de un aplazamiento se cuentan desde el fin del plazo voluntario. -/
example : diasDeInteresDelAplazamiento 100 465 = 365 := by decide

/-- [RGR 53.1] La fracción que vence a los 365 días devenga el interés de un año: 1.000 € sobre 10.000 € al
10 %. -/
example : interesDeLaFraccion (euros 10000) 1000 100 465 = euros 1000 := by decide

/-- [RGR 53.1] Una fracción de 5.000 € al mismo vencimiento devenga 500 €. -/
example : interesDeLaFraccion (euros 5000) 1000 100 465 = euros 500 := by decide

/-- [RGR 53.2] Los intereses de las fracciones se suman: una de 10.000 € y otra de 5.000 € al mismo
vencimiento son 1.500 €. -/
example : interesesDeLasFracciones [(euros 10000, 465), (euros 5000, 465)] 1000 100 = euros 1500 := by
  decide

/-- [RGR 53.1] Propiedad de seguridad: cuanto más tarde vence la fracción, más intereses devenga. -/
theorem la_fraccion_que_vence_despues_devenga_mas (base : Centimos) (tipo : PuntosBasicos) (f : Nat)
    {d1 d2 : Nat} (h : d1 ≤ d2) :
    interesDeLaFraccion base tipo f d1 ≤ interesDeLaFraccion base tipo f d2 := by
  unfold interesDeLaFraccion diasDeInteresDelAplazamiento
  exact interesDemora_monoDias base tipo (by omega)

/-- [RGR 53.3] El recargo del art. 54 se calcula sobre principal más intereses: 1.100 € al 10 % son 110 €.
-/
example : recargoDel54SobrePrincipalEIntereses (euros 1000) (euros 100) 1000 = euros 110 := by decide

/-- [RGR 54.1] El impago del aplazamiento en periodo voluntario abre el ejecutivo con principal, intereses y
recargo. -/
example : efectoDelImpagoDeUnAplazamiento PeriodoDeIngreso.voluntario =
    EfectoDelImpago.periodoEjecutivoConPrincipalInteresesYRecargo := by decide

/-- [RGR 54.1] El impago en periodo ejecutivo sólo hace continuar el apremio ya abierto. -/
example : efectoDelImpagoDeUnAplazamiento PeriodoDeIngreso.ejecutivo =
    EfectoDelImpago.continuaElApremio := by decide

/-- [RGR 54.2] Con garantía única para todas las fracciones, el impago de una hace vencer las restantes en
periodo voluntario. -/
example : alcanceDelImpagoDeUnaFraccion ModalidadGarantia.unicaParaTodas
    PeriodoDeIngreso.voluntario false = AlcanceDelImpago.vencenLasRestantesFracciones := by
  decide

/-- [RGR 54.3] Con garantías parciales e independientes, el impago no alcanza a las fracciones no
garantizadas: sólo vencen las de su garantía. -/
example : alcanceDelImpagoDeUnaFraccion ModalidadGarantia.parcialesEIndependientes
    PeriodoDeIngreso.voluntario false = AlcanceDelImpago.vencenLasFraccionesDeLaGarantiaParcial := by
  decide

/-- [RGR 54.3] Con garantías parciales y deudas en ejecutivo, vencen sólo las fracciones garantizadas. -/
example : alcanceDelImpagoDeUnaFraccion ModalidadGarantia.parcialesEIndependientes
    PeriodoDeIngreso.ejecutivo false = AlcanceDelImpago.vencenLasFraccionesDeLaGarantiaParcial := by
  decide

/-- [RGR 54.4] Del líquido obtenido, lo que excede de la deuda pendiente va al garante: 1.000 € menos 300 €
dejan 700 €. -/
example : (aplicarLiquido (euros 1000) (euros 300)).sobrante = euros 700 := by decide

/-- [RGR 54.4] Si el líquido no cubre la deuda, se aplica entero y no hay sobrante. -/
example : (aplicarLiquido (euros 300) (euros 1000)).sobrante = 0 := by decide

/-- [RGR 54.4] El líquido se aplica a la deuda hasta donde alcance: 300 € sobre 1.000 € dejan 300 €. -/
example : (aplicarLiquido (euros 300) (euros 1000)).aplicadoADeuda = euros 300 := by decide

/-- [RGR 54.5] Con dispensa parcial o insuficiencia sobrevenida no se espera a la ejecución de la
garantía. -/
example : hayQueEsperarALaEjecucionDeLaGarantia true = false := by decide

/-- [RGR 54.5] Con garantía suficiente se espera a su ejecución antes de seguir con otros bienes. -/
example : hayQueEsperarALaEjecucionDeLaGarantia false = true := by decide

/-- [RGR 54.2] [RGR 54.3] Propiedad de seguridad: sólo la garantía única hace vencer todas las fracciones;
con garantías parciales el impago se queda en las garantizadas. -/
theorem la_garantia_parcial_limita_el_vencimiento :
    alcanceDelImpagoDeUnaFraccion ModalidadGarantia.unicaParaTodas PeriodoDeIngreso.voluntario false =
        AlcanceDelImpago.vencenLasRestantesFracciones ∧
      alcanceDelImpagoDeUnaFraccion ModalidadGarantia.parcialesEIndependientes
          PeriodoDeIngreso.voluntario false ≠ AlcanceDelImpago.vencenLasRestantesFracciones := by
  refine ⟨by decide, by decide⟩

/-- [RGR 54.4] Propiedad de seguridad: lo aplicado a la deuda nunca excede de lo que se debía; el exceso
se devuelve como sobrante al garante. -/
theorem el_liquido_aplicado_no_excede_la_deuda (liquido deuda : Centimos) :
    (aplicarLiquido liquido deuda).aplicadoADeuda ≤ deuda :=
  minCentimos_le_derecha _ _

/-! ## 6. Arts. 97 a 107 — enajenación de los bienes embargados -/

/-! ### Arts. 97 y 98: valoración contradictoria y títulos -/

/-- [RGR 97.3] El umbral de discrepancia es el 20 % de la valoración menor: 200 € sobre 1.000 €. -/
example : umbralDeDiscrepancia (euros 1000) = euros 200 := by decide

/-- [RGR 97.3] Una diferencia de 300 € entre 1.000 € y 1.300 € supera el umbral del 20 %. -/
example : excedeElUmbral (euros 1000) (euros 1300) = true := by decide

/-- [RGR 97.3] El 20 % exacto no lo supera: 1.000 € frente a 1.200 € dejan la valoración como está. -/
example : excedeElUmbral (euros 1000) (euros 1200) = false := by decide

/-- [RGR 97.3] Un céntimo más que el 20 % ya abre la tasación contradictoria. -/
example : excedeElUmbral (euros 1000) (euros 1201) = true := by decide

/-- [RGR 97.3] La diferencia se mide en valor absoluto: 1.300 € frente a 1.000 € son 300 €. -/
example : diferenciaDeValoraciones (euros 1300) (euros 1000) = euros 300 := by decide

/-- [RGR 97.3] Sin superar el umbral, el valor aplicable es el mayor de los dos. -/
example : valorAplicable (euros 1000) (euros 1200) none = some (euros 1200) := by decide

/-- [RGR 97.3] Superado el umbral y sin valor acordado no hay valor aplicable: hace falta la tasación
contradictoria. -/
example : valorAplicable (euros 1000) (euros 1500) none = none := by decide

/-- [RGR 97.3] Superado el umbral y con valor acordado, rige el acuerdo. -/
example : valorAplicable (euros 1000) (euros 1500) (some (euros 1600)) = some (euros 1600) := by decide

/-- [RGR 97.3] La valoración contradictoria tiene quince días. -/
example : diasParaLaValoracionContradictoria = 15 := by decide

/-- [RGR 97.4] La nueva valoración del perito tiene otros quince días. -/
example : diasParaLaNuevaValoracion = 15 := by decide

/-- [RGR 97.4] La nueva valoración queda entre las dos anteriores: 1.100 € entre 1.000 € y 1.200 €. -/
example : laNuevaValoracionEstaEntreLosLimites (euros 1100) (euros 1000) (euros 1200) = true := by decide

/-- [RGR 97.4] Una valoración fuera del intervalo no es admisible. -/
example : laNuevaValoracionEstaEntreLosLimites (euros 1300) (euros 1000) (euros 1200) = false := by decide

/-- [RGR 97.3] Propiedad de seguridad: el umbral del 20 % se mide sobre la valoración menor, de modo que
superarlo exige una diferencia mayor que la quinta parte de esa menor. -/
theorem el_umbral_se_mide_sobre_la_menor (a b : Centimos) (h : excedeElUmbral a b = true) :
    aplicarPorcentaje (minCentimos a b) 20 < maxCentimos a b - minCentimos a b := by
  unfold excedeElUmbral umbralDeDiscrepancia diferenciaDeValoraciones at *
  exact decide_eq_true_iff.mp h

/-- [RGR 98.1] Los títulos se aportan en tres días si se reside en la localidad. -/
example : diasParaAportarLosTitulos true = 3 := by decide

/-- [RGR 98.1] Fuera de la localidad, el plazo es de quince días. -/
example : diasParaAportarLosTitulos false = 15 := by decide

/-! ### Art. 99: orden legal de enajenación y lotes -/

/-- [RGR 99.4] El dinero en efectivo abre el orden legal. -/
example : ClaseBien.dineroEnEfectivo.escalonLegal = 1 := by decide

/-- [RGR 99.4] Los créditos a largo plazo cierran el orden legal. -/
example : ClaseBien.creditosLargoPlazo.escalonLegal = 9 := by decide

/-- [RGR 78] [RGR 99.4] El dinero en efectivo se regula en el art. 78. -/
example : ClaseBien.dineroEnEfectivo.articuloDelReglamento = 78 := by decide

/-- [RGR 82] [RGR 99.4] Los sueldos se regulan en el art. 82. -/
example : ClaseBien.sueldosSalariosYPensiones.articuloDelReglamento = 82 := by decide

/-- [RGR 99.4] El dinero en efectivo se enajena antes que los inmuebles. -/
example : seEnajenaAntes { clase := ClaseBien.dineroEnEfectivo } { clase := ClaseBien.inmuebles } = true := by
  decide

/-- [RGR 99.4] Los inmuebles se enajenan antes que los metales preciosos. -/
example : seEnajenaAntes { clase := ClaseBien.inmuebles } { clase := ClaseBien.metalesPreciosos } = true := by
  decide

/-- [RGR 99.4] Los créditos a largo plazo no se enajenan antes que los muebles. -/
example : seEnajenaAntes { clase := ClaseBien.creditosLargoPlazo }
    { clase := ClaseBien.bienesMueblesYSemovientes } = false := by
  decide

/-- [RGR 99.4] El bien cuya traba exige entrar en el domicilio va al final, sea cual sea su clase. -/
example : seEnajenaAntes { clase := ClaseBien.creditosLargoPlazo }
    { clase := ClaseBien.dineroEnEfectivo, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [RGR 99.4] Entre dos bienes con entrada en el domicilio vuelve a regir el escalón legal. -/
example : seEnajenaAntes { clase := ClaseBien.dineroEnCuentas, exigeEntradaEnElDomicilio := true }
    { clase := ClaseBien.inmuebles, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [RGR 99.4] La aparición posterior de bienes anteriores en el orden no invalida lo ya enajenado. -/
example : laAparicionPosteriorInvalidaLoEnajenado = false := by decide

/-- [RGR 99.1] Los bienes de análoga naturaleza se agrupan en lotes. -/
example : seFormanLotes true = true := by decide

/-- [RGR 99.3] Los bienes gravados con una misma carga real forman un solo lote. -/
example : seFormaUnSoloLotePorCargaComun true = true := by decide

/-- [RGR 99.4] Propiedad de seguridad: ningún bien se enajena antes que sí mismo; el orden es estricto. -/
theorem ningun_bien_va_antes_que_si_mismo (clase : ClaseBien) (entrada : Bool) :
    seEnajenaAntes { clase := clase, exigeEntradaEnElDomicilio := entrada }
      { clase := clase, exigeEntradaEnElDomicilio := entrada } = false := by
  unfold seEnajenaAntes
  rw [ite_eq_right (by simp)]
  exact decide_eq_false (by omega)

/-- [RGR 99.4] Propiedad de seguridad: quien exige entrar en el domicilio nunca se enajena antes que quien
no lo exige. -/
theorem la_entrada_en_el_domicilio_va_siempre_al_final (c1 c2 : ClaseBien) :
    seEnajenaAntes { clase := c2, exigeEntradaEnElDomicilio := false }
      { clase := c1, exigeEntradaEnElDomicilio := true } = true := by
  unfold seEnajenaAntes
  rfl

/-! ### Arts. 97.6 y 97.7: tipo de subasta y subastas sucesivas -/

/-- [RGR 97.6] Sin cargas, el tipo de subasta es la valoración. -/
example : tipoDeSubasta (euros 1000) 0 (euros 900) = euros 1000 := by decide

/-- [RGR 97.6] Con cargas anteriores menores que la valoración, el tipo es la valoración menos la carga:
1.000 € menos 200 € son 800 €. -/
example : tipoDeSubasta (euros 1000) (euros 200) (euros 900) = euros 800 := by decide

/-- [RGR 97.6] Cuando las cargas absorben la valoración, el tipo es el menor entre los débitos y costas y la
valoración: 900 €. -/
example : tipoDeSubasta (euros 1000) (euros 1500) (euros 900) = euros 900 := by decide

/-- [RGR 97.7] La primera subasta se convoca por el valor sin corregir. -/
example : coeficienteCorrector 1 = 10000 := by decide

/-- [RGR 97.7] La segunda corrige con el 0,8. -/
example : coeficienteCorrector 2 = 8000 := by decide

/-- [RGR 97.7] La tercera corrige con el 0,6. -/
example : coeficienteCorrector 3 = 6000 := by decide

/-- [RGR 97.7] La quinta sigue corrigiendo con el 0,6: el coeficiente no baja de ahí. -/
example : coeficienteCorrector 5 = 6000 := by decide

/-- [RGR 97.7] El tipo de la segunda subasta sobre 1.000 € es 800 €. -/
example : tipoDeSubastaPosterior 2 (euros 1000) = euros 800 := by decide

/-- [RGR 97.7] El tipo de la tercera subasta sobre 1.000 € es 600 €. -/
example : tipoDeSubastaPosterior 3 (euros 1000) = euros 600 := by decide

/-- [RGR 97.7.b).1.º] Si la valoración corregida cubre la carga, el tipo la descuenta: 800 € menos 200 €. -/
example : tipoConCargasQueNoExceden 2 (euros 1000) (euros 200) = some (euros 600) := by decide

/-- [RGR 97.7.b).1.º] Si la valoración corregida no cubre la carga, no hay tipo de subasta. -/
example : tipoConCargasQueNoExceden 2 (euros 1000) (euros 900) = none := by decide

/-- [RGR 97.7] Propiedad de seguridad: el coeficiente corrector nunca sube el valor de la primera
convocatoria. -/
theorem el_coeficiente_no_sube_el_valor (n : Nat) : coeficienteCorrector n ≤ 10000 := by
  unfold coeficienteCorrector
  split
  · decide
  · split <;> decide

/-- [RGR 97.7] Propiedad de seguridad: el tipo de una subasta posterior no excede nunca de la valoración. -/
theorem la_subasta_posterior_no_sube_el_tipo (n : Nat) (v : Centimos) :
    tipoDeSubastaPosterior n v ≤ v := by
  unfold tipoDeSubastaPosterior
  exact aplicarPB_le_self v (coeficienteCorrector n) (el_coeficiente_no_sube_el_valor n)

/-! ### Arts. 100 y 101: formas de enajenación, anuncio y apertura -/

/-- [RGR 100.2] La subasta ordinaria se celebra en el Portal de Subastas. -/
example : seCelebraEnElPortalDeSubastas false = true := by decide

/-- [RGR 100.2] La subasta encargada a una empresa especializada no se celebra en el Portal. -/
example : seCelebraEnElPortalDeSubastas true = false := by decide

/-- [RGR 101.2] Entre las notificaciones y la subasta transcurren quince días como mínimo. -/
example : diasMinimosTrasLasNotificaciones = 15 := by decide

/-- [RGR 101.3] Y al menos veinticuatro horas desde la publicación del anuncio. -/
example : horasMinimasTrasElAnuncio = 24 := by decide

/-- [RGR 101.3] Con el anuncio publicado el día 40 y la última notificación el día 0, la subasta se abre el
día 41: rige el mínimo más tardío. -/
example : diaDeAperturaDeLaSubasta {} 0 40 = 41 := by decide

/-- [RGR 101.2] Con el anuncio publicado el mismo día 0, rige el plazo de quince días: día 15. -/
example : diaDeAperturaDeLaSubasta {} 0 0 = 15 := by decide

/-- [RGR 101.3] Con la otra lectura, el día 40 del anuncio no desplaza la apertura: día 15. -/
example : diaDeAperturaDeLaSubasta { plazoSubastaSeCuentaDesdeElAnuncio := false } 0 40 = 15 := by decide

/-- [RGR 101.2] Propiedad de seguridad: la subasta nunca se abre antes de que transcurran los quince días
desde la última notificación, con ninguna de las dos lecturas. -/
theorem la_apertura_nunca_adelanta_las_notificaciones (c : Criterios) (u a : Nat) :
    u + diasMinimosTrasLasNotificaciones ≤ diaDeAperturaDeLaSubasta c u a := by
  unfold diaDeAperturaDeLaSubasta diasMinimosTrasLasNotificaciones
  split
  · exact maxCentimos_ge_izquierda _ _
  · exact Nat.le_refl _

/-- [RGR 101.3] Propiedad de seguridad: con la lectura adoptada, la subasta tampoco se abre en el mismo día
de la publicación del anuncio. -/
theorem la_apertura_espera_al_menos_un_dia (u a : Nat) :
    a < diaDeAperturaDeLaSubasta {} u a := by
  unfold diaDeAperturaDeLaSubasta
  exact Nat.lt_of_lt_of_le (by omega) (maxCentimos_ge_derecha _ _)

/-! ### Arts. 103 a 104 bis: depósito, puja mínima y adjudicación -/

/-- [RGR 103 bis.1] El depósito de los inmuebles es el 5 % del tipo. -/
example : porcentajeDelDeposito true = 500 := by decide

/-- [RGR 103 bis.1] El de los bienes muebles es el 10 %. -/
example : porcentajeDelDeposito false = 1000 := by decide

/-- [RGR 103 bis.1] Sobre un tipo de 10.000 €, el depósito de un inmueble es 500 €. -/
example : depositoObligatorio (euros 10000) true = euros 500 := by decide

/-- [RGR 103 bis.1] Sobre el mismo tipo, el depósito de un bien mueble es 1.000 €. -/
example : depositoObligatorio (euros 10000) false = euros 1000 := by decide

/-- [RGR 103 bis.4] El depósito del mejor postor queda reservado a la adjudicación. -/
example : quedaReservadoElDeposito true = true := by decide

/-- [RGR 103 bis.4] El de los demás licitadores se devuelve. -/
example : quedaReservadoElDeposito false = false := by decide

/-- [RGR 103 bis.2] El licitador puede reservarse voluntariamente el depósito declarándolo al pujar. -/
example : seReservaVoluntariamenteElDeposito true = true := by decide

/-- [RGR 103 ter.1] La mesa está constituida con presidente, secretario y al menos un vocal. -/
example : ({ presidente := true, secretario := true, vocales := 1 } : MesaDeSubasta).estaConstituida = true := by
  decide

/-- [RGR 103 ter.1] Sin vocales la mesa no está válidamente constituida. -/
example : ({ presidente := true, secretario := true, vocales := 0 } : MesaDeSubasta).estaConstituida = false := by
  decide

/-- [RGR 103 ter.1] Sin presidente tampoco. -/
example : ({ presidente := false, secretario := true, vocales := 3 } : MesaDeSubasta).estaConstituida =
    false := by
  decide

/-- [RGR 103.1] El licitador con capacidad de obrar, identificado y sin impedimento es admisible. -/
example : licitadorAdmisible.esAdmisible = true := by decide

/-- [RGR 103.1] El personal del órgano de recaudación no puede pujar. -/
example : ({ licitadorAdmisible with personalDelOrganoDeRecaudacion := true }).esAdmisible = false := by
  decide

/-- [RGR 103.1] El tasador tampoco. -/
example : ({ licitadorAdmisible with tasador := true }).esAdmisible = false := by decide

/-- [RGR 103.1] El depositario de los bienes tampoco. -/
example : ({ licitadorAdmisible with depositario := true }).esAdmisible = false := by decide

/-- [RGR 103.1] Sin capacidad de obrar no se puede pujar. -/
example : ({ licitadorAdmisible with capacidadDeObrar := false }).esAdmisible = false := by decide

/-- [RGR 103.1] Con un impedimento legal no se puede pujar. -/
example : ({ licitadorAdmisible with impedimentoLegal := true }).esAdmisible = false := by decide

/-- [RGR 104.1] Las pujas duran veinte días naturales. -/
example : diasDePujas = 20 := by decide

/-- [RGR 104.3] Una puja en la última hora amplía el cierre una hora: la puja de la hora 481 cierra a la
482. -/
example : cierreDeLaSubasta 481 = 482 := by decide

/-- [RGR 104.3] Sin pujas al final manda el plazo inicial: cierre a las 480 horas. -/
example : cierreDeLaSubasta 400 = 480 := by decide

/-- [RGR 104.3] La ampliación nunca pasa de veinticuatro horas: una puja en la hora 510 cierra a la 504. -/
example : cierreDeLaSubasta 510 = 504 := by decide

/-- [RGR 104.3] La puja mínima es el 10 % del tipo: 100 € sobre 1.000 €. -/
example : pujaMinima (euros 1000) = euros 100 := by decide

/-- [RGR 104.3] La división trunca: el 10 % de 333 céntimos son 33. -/
example : pujaMinima 333 = 33 := by decide

/-- [RGR 104.3] Con carga del 25 % de la valoración se exceptúa la puja mínima del 10 %. -/
example : laCargaAlcanzaElVeinticincoPorCiento (euros 250) (euros 1000) = true := by decide

/-- [RGR 104.3] Con carga del 24,99 % no se exceptúa. -/
example : laCargaAlcanzaElVeinticincoPorCiento (euros 249) (euros 1000) = false := by decide

/-- [RGR 104.3] Con carga superior al 25 % tampoco se aplica el 10 %. -/
example : laCargaAlcanzaElVeinticincoPorCiento (euros 300) (euros 1000) = true := by decide

/-- [RGR 104.3] Con carga alta rige el importe de salida que se fije. -/
example : pujaMinimaAplicable (euros 400) (euros 1000) true = euros 400 := by decide

/-- [RGR 104.3] Sin carga alta, la puja mínima es el 10 % del tipo. -/
example : pujaMinimaAplicable (euros 400) (euros 1000) false = euros 100 := by decide

/-- [RGR 104 bis.1] El umbral de adjudicación es el 50 % del tipo. -/
example : umbralDeAdjudicacion (euros 10000) = euros 5000 := by decide

/-- [RGR 104 bis.1.a)] La oferta del 50 % exacto obliga a adjudicar aunque la mesa no la considere
suficiente. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 5000) false = true := by decide

/-- [RGR 104 bis.1.b)] Con el 49,99 % y sin conformidad de la mesa no hay adjudicación. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 4999) false = false := by decide

/-- [RGR 104 bis.1.b)] Con el 49,99 % y conformidad de la mesa sí la hay. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 4999) true = true := by decide

/-- [RGR 104 bis.1.a)] Una oferta por encima del tipo también se adjudica. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 12000) false = true := by decide

/-- [RGR 104 bis.1] Propiedad de seguridad: alcanzada la mitad del tipo, la opinión de la mesa es
irrelevante; el adjudicatario no depende de ella. -/
theorem con_la_mitad_del_tipo_no_decide_la_mesa (t : Centimos) :
    seAdjudicaLaSubasta t (umbralDeAdjudicacion t) false = true ∧
      seAdjudicaLaSubasta t (umbralDeAdjudicacion t) true = true := by
  have h : decide (umbralDeAdjudicacion t ≤ umbralDeAdjudicacion t) = true :=
    decide_eq_true (Nat.le_refl _)
  refine ⟨?_, ?_⟩ <;> (unfold seAdjudicaLaSubasta; rw [ite_eq_left h])

/-- [RGR 104 bis.3.b)] La diferencia hasta el precio de remate se paga en quince días. -/
example : diasParaPagarLaDiferencia = 15 := by decide

/-- [RGR 104 bis.3.b)] Si no se ingresa la diferencia en plazo, se pierde el depósito. -/
example : pierdeElDeposito true = true := by decide

/-- [RGR 104 bis.3.f)] El sobrante se deposita en diez días. -/
example : diasParaDepositarElSobrante = 10 := by decide

/-- [RGR 104 bis.3.f)] Hay sobrante cuando el precio de remate supera la deuda con costas y recargos. -/
example : haySobranteEnLaSubasta (euros 1200) (euros 1000) = true := by decide

/-- [RGR 104 bis.3.f)] Si el precio de remate iguala la deuda, no hay sobrante. -/
example : haySobranteEnLaSubasta (euros 1000) (euros 1000) = false := by decide

/-- [RGR 105.2.b)] La subasta por empresa especializada no exige el depósito previsto para la electrónica. -/
example : exigeDepositoPrevisto true = false := by decide

/-- [RGR 103 bis.1] La subasta electrónica sí lo exige. -/
example : exigeDepositoPrevisto false = true := by decide

/-- [RGR 104 bis.3.a)] Con titulares de tanteo la adjudicación queda en suspenso. -/
example : quedaEnSuspensoPorDerechoDeAdquisicion true = true := by decide

/-- [RGR 104 bis.3.a)] Sin titulares de tanteo no hay suspenso. -/
example : quedaEnSuspensoPorDerechoDeAdquisicion false = false := by decide

/-- [RGR 105.2.e)] Pagadas las cantidades del art. 169.1 de la Ley 58/2003 se suspende la licitación. -/
example : seSuspendeLaLicitacion true = true := by decide

/-! ### Arts. 106 y 107: concurso y adjudicación directa -/

/-- [RGR 106.1] Sin supuesto de concurso no hay concurso. -/
example : procedeElConcurso none true = false := by decide

/-- [RGR 106.2] Con supuesto y autorización del órgano competente, el concurso procede. -/
example : procedeElConcurso (some SupuestoDeConcurso.interesPublico) true = true := by decide

/-- [RGR 106.2] Con supuesto pero sin autorización, no procede. -/
example : procedeElConcurso (some SupuestoDeConcurso.perturbacionDelMercado) false = false := by decide

/-- [RGR 106.3] El concurso se resuelve en cinco días. -/
example : diasParaResolverElConcurso = 5 := by decide

/-- [RGR 107.1] Declarado desierto el concurso, procede la adjudicación directa. -/
example : trasElConcursoDesiertoProcedeLaAdjudicacionDirecta true = true := by decide

/-- [RGR 107.1] La urgencia justificada en el expediente permite la adjudicación directa. -/
example : procedeLaAdjudicacionDirecta SupuestoDeAdjudicacionDirecta.urgencia = true := by decide

/-- [RGR 107.5] Tras concurso, el precio mínimo de la adjudicación directa es el tipo del concurso. -/
example : precioMinimoDeLaAdjudicacionDirecta true (euros 800) (euros 1000) = euros 800 := by decide

/-- [RGR 107.5] Sin concurso previo, el precio mínimo es la valoración. -/
example : precioMinimoDeLaAdjudicacionDirecta false (euros 800) (euros 1000) = euros 1000 := by decide

/-- [RGR 107.3] Las gestiones de la adjudicación directa duran un mes. -/
example : mesesParaLasGestionesDeLaAdjudicacionDirecta = 1 := by decide

/-- [RGR 107.6] Transcurrido el mes, se da por concluido el trámite. -/
example : seDaPorConcluidoElTramite true = true := by decide

/-- [RGR 107.10] Se adjudica a un tercero que paga el tipo antes de la adjudicación a la Hacienda pública. -/
example : seAdjudicaAUnTerceroQuePaga true true = true := by decide

/-- [RGR 107.10] Si el pago es posterior a la adjudicación a la Hacienda pública, no hay adjudicación al
tercero. -/
example : seAdjudicaAUnTerceroQuePaga true false = false := by decide

/-- [RGR 107.8] Los bienes se entregan una vez hecho efectivo el importe. -/
example : seEntreganLosBienes true = true := by decide

/-- [RGR 107.8] Sin pago efectivo no hay entrega: el adjudicatario no toma los bienes antes de pagar. -/
example : seEntreganLosBienes false = false := by decide

/-- [RGR 107.8] Propiedad de seguridad: la entrega exige el pago; no hay entrega sin importe hecho
efectivo. -/
theorem sin_pago_no_hay_entrega (pago : Bool) (h : seEntreganLosBienes pago = true) : pago = true := by
  unfold seEntreganLosBienes at h
  exact h

/-! ## 7. Fronteras del reglamento, reunidas -/

/-- [RGR 75.1] Frontera del embargo: con el plazo vencido, la garantía que no paga habilita el embargo tanto
si se prevé insuficiencia como si no. -/
example : procedeElEmbargo75_1 true false true = true ∧
    procedeElEmbargo75_1 true false false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 77.1] Frontera de la preferencia: el día anterior gana, el mismo día no. -/
example : esPreferenteElApremio 9 10 = true ∧ esPreferenteElApremio 10 10 = false ∧
    esPreferenteElApremio 11 10 = false := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 48.2] [RGR 48.3] Frontera de la garantía: el 25 % del voluntario frente al 5 % del ejecutivo sobre
la misma base sin intereses. -/
example : garantiaEnPeriodoVoluntario (euros 4000) 0 = euros 5000 ∧
    garantiaEnPeriodoEjecutivo (euros 4000) 0 = euros 4200 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 52.5] Frontera del silencio: seis meses no, siete sí. -/
example : silencioDeLaSolicitudEsDesestimatorio 6 = false ∧
    silencioDeLaSolicitudEsDesestimatorio 7 = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 79.3] [RGR 79.6] Frontera de la cuenta embargada: cinco días para retener, veinte para ingresar y
efectos desde la presentación. -/
example : diasParaLaRetencionDeFondos = 5 ∧ diasParaElIngresoDeLoRetenido = 20 ∧
    diaDeIngresoDeLoRetenido 0 = 21 ∧ diaDeEfectosDelEmbargo 0 = 0 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- [RGR 97.3] Frontera de la valoración: el 20 % exacto no obliga a tasación contradictoria. -/
example : excedeElUmbral (euros 1000) (euros 1200) = false ∧
    excedeElUmbral (euros 1000) (euros 1201) = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 103 bis.1] Frontera del depósito: 5 % para inmuebles y 10 % para muebles sobre el mismo tipo. -/
example : depositoObligatorio (euros 2000) true = euros 100 ∧
    depositoObligatorio (euros 2000) false = euros 200 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104 bis.1] Frontera de la adjudicación: el 50 % adjudica, el 49,99 % deja la decisión a la mesa. -/
example : seAdjudicaLaSubasta (euros 20000) (euros 10000) false = true ∧
    seAdjudicaLaSubasta (euros 20000) (euros 9999) false = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104.3] Frontera de la carga: el 25 % exacto exceptúa la puja mínima del 10 %, el 24,99 % no. -/
example : laCargaAlcanzaElVeinticincoPorCiento (euros 500) (euros 2000) = true ∧
    laCargaAlcanzaElVeinticincoPorCiento (euros 499) (euros 2000) = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 101.2] [RGR 101.3] Frontera de la subasta: quince días desde la última notificación y una hora
desde el anuncio. -/
example : diaDeAperturaDeLaSubasta {} 0 10 = 15 ∧ diaDeAperturaDeLaSubasta {} 0 16 = 17 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 46.6] Frontera de la subsanación: diez días para subsanar y apremio sólo si el plazo de
subsanación termina después del de ingreso. -/
example : diasSubsanacionSolicitud = 10 ∧
    seIniciaElApremioTrasLaSubsanacionNoAtendida PeriodoDeIngreso.voluntario false false = false ∧
      seIniciaElApremioTrasLaSubsanacionNoAtendida PeriodoDeIngreso.voluntario true false = true := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 52.2] Frontera del calendario: sólo el 5 y el 20 son días de vencimiento. -/
example : esDiaDeVencimiento 5 = true ∧ esDiaDeVencimiento 20 = true ∧
    esDiaDeVencimiento 4 = false ∧ esDiaDeVencimiento 21 = false := by
  refine ⟨by decide, by decide, by decide, by decide⟩

end LeyEspanola.Pruebas.AdversarialesRGR
