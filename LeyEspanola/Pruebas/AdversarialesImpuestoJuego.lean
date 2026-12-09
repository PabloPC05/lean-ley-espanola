import LeyEspanola.OtrosTributos.ImpuestoJuego

/-!
# Pruebas adversariales del Impuesto sobre actividades de juego y de la tasa del juego (Ley 13/2011)

Casos límite y trampas jurídicas sobre `LeyEspanola/OtrosTributos/ImpuestoJuego.lean`, que formaliza
el Título VII de la **Ley 13/2011, de 27 de mayo, de regulación del juego** (`BOE-A-2011-9280`). Los
casos se escriben contra el texto consolidado, no contra los `example` del módulo probado: se busca la
frontera exacta —la actividad de ámbito estatal y la que no lo es, la base que se detiene en cero
cuando los premios superan lo jugado, el operador con residencia fiscal en Ceuta pero sin radicación
real, la cuantía de la tasa que el reglamento no puede rebajar— y la propiedad que debe valer para
todo dato (la reserva foral que desplaza la sujeción en cualquier modalidad, el tipo aplicable que
nunca supera el general, el incremento autonómico que no pasa del 20 por ciento del tipo, la cuota de
la Comunidad que crece con lo que juegan sus residentes).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(22 % = 2200; 0,75 por mil = 75/100000), como en `LeyEspanola.OtrosTributos.Tipos`.

Criterio de las fronteras: la Ley dice «sin perjuicio», «con independencia del operador, público o
privado», «hasta un máximo del 20 por ciento de los tipos establecidos», «tendrán carácter de
mínimas», «0,75 por mil de los ingresos brutos de explotación». Donde el texto acumula condiciones
con «y» —residencia fiscal **y** radicación real en Ceuta o Melilla— hacen falta las dos; donde dice
«sin perjuicio» la reserva desplaza la sujeción en lugar de convivir con ella; donde dice «tendrán
carácter de mínimas» el reglamento puede subir pero no bajar; y donde dice «sin que se consideren (…)
los impuestos indirectos que recaigan sobre las operaciones» la exclusión se aplica solo en la
tarificación adicional.

Cobertura: siete bloques.

1. Hecho imponible, no sujeción y reservas (arts. 48.1 y 48.2): el apartado 1 con sus cuatro
   condiciones, la no sujeción objetiva de la lotería del apartado 2 —que no depende del operador—,
   el párrafo segundo y sus dos reservas.
2. Contribuyentes y responsables solidarios (arts. 48.4 y 48.5): la constatación de los títulos y la
   presunción que solo se exige a la infraestructura.
3. Base imponible (art. 48.6): las letras a) y b), la regla de comisiones, la resta que se detiene en
   cero y la tarificación adicional con sus dos exclusiones.
4. Tipos de gravamen (arts. 48.7.1 y 48.7.2): modalidad por modalidad, con el doble requisito de
   Ceuta y Melilla y la escala de Ceuta que nunca es más gravosa.
5. Cuota íntegra e incremento autonómico (art. 48.7.3): el 20 por ciento del tipo, la parte
   proporcional de los residentes y la cuota con incremento.
6. Tasa por la gestión administrativa del juego (art. 49): fuentes, sujetos pasivos, devengo,
   cuantías, mínimos, 0,75 por mil y el 25 por ciento afectado.
7. Devengo, gestión y distribución (arts. 48.3 y 48.8 a 48.11): autoliquidación, cesión de funciones,
   Ley de Presupuestos, reparto entre Comunidades y afectación del Real Decreto 419/1991.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí porque no se edita el
módulo bajo prueba:

* `baseImponible` y `tipoGeneral` se calculan también para la lotería (los ingresos netos y el tipo
  cero) aunque la actividad no esté sujeta: la cuota sale cero por la no sujeción del art. 48.2 y no
  por esos valores, de modo que quien lea `tipoGeneral .loteria = 0` no debe ver ahí un tipo real.
* `parteProporcional base 0 j` vale 0 por la convención de la división en Lean (dividir por cero da
  cero), no porque el art. 48.7.3 diga nada del supuesto: sin cantidades jugadas totales no hay
  proporción que calcular, y el modelo no lo distingue de una proporción nula.
* `incrementoMaximoAutonomico` trunca al punto básico inferior, así que en un tipo que no sea múltiplo
  de cinco el máximo queda por debajo del 20 por ciento exacto (9999 devuelve 1999 y no 1999,8). No
  cambia ningún tipo legal, que son todos múltiplos de 50.
-/

namespace LeyEspanola.Pruebas.AdversarialesImpuestoJuego

open LeyEspanola.OtrosTributos LeyEspanola.OtrosTributos.ImpuestoJuego

/-! ## 1. Hecho imponible, no sujeción y reservas (art. 48.1 y 48.2) -/

/-- [LJ 48.1] Toda modalidad de juego distinta de la lotería, de ámbito estatal y sin reserva, está
sujeta: las apuestas mutuas, las de contrapartida, las cruzadas, las rifas, los concursos, los otros
juegos y las combinaciones aleatorias. -/
example : Sujeta { modalidad := .apuestasMutuas } := by decide
example : Sujeta { modalidad := .apuestasDeContrapartida } := by decide
example : Sujeta { modalidad := .apuestasCruzadas } := by decide
example : Sujeta { modalidad := .rifa } := by decide
example : Sujeta { modalidad := .concurso } := by decide
example : Sujeta { modalidad := .otrosJuegos } := by decide
example : Sujeta { modalidad := .combinacionAleatoriaPublicitaria } := by decide

/-- [LJ 48.2] La lotería de ámbito estatal no está sujeta, ni siquiera cuando se declara fuera del
ámbito estatal o la organiza el operador designado para ella: la excepción alcanza al juego. -/
example : ¬ Sujeta { modalidad := .loteria } := by decide
example : ¬ Sujeta { modalidad := .loteria, deAmbitoEstatal := false } := by decide
example : ¬ Sujeta { modalidad := .loteria, esOperadorDeLoteria := true } := by decide

/-- [LJ 48.1] El ámbito estatal es condición del hecho imponible: sin él no hay sujeción en ninguna
modalidad. -/
example : ¬ Sujeta { modalidad := .rifa, deAmbitoEstatal := false } := by decide
example : ¬ Sujeta { modalidad := .combinacionAleatoriaPublicitaria, deAmbitoEstatal := false } := by decide

/-- [LJ 48.1] El «sin perjuicio» de los regímenes forales de Concierto y Convenio y de los Tratados
desplaza la sujeción, y lo hace modalidad por modalidad. -/
example : ¬ Sujeta { modalidad := .apuestasDeContrapartida, sujetoARegimenForal := true } := by decide
example : ¬ Sujeta { modalidad := .concurso, excluidaPorTratado := true } := by decide
example : ¬ Sujeta { modalidad := .rifa, sujetoARegimenForal := true, excluidaPorTratado := true } := by
  decide

/-- [LJ 48.7.1.3º] La declaración de utilidad pública o benéfica no saca a la rifa del hecho
imponible: cambia el tipo, no la sujeción. -/
example : Sujeta { modalidad := .rifa, deUtilidadPublicaOBenefica := true } := by decide

/-- [LJ 48.2] El párrafo segundo sujeta al operador de lotería por los juegos distintos de la
lotería; no por la lotería, y no por actividad que no sea de ámbito estatal. -/
example : SujetaPorElParrafoSegundo { modalidad := .concurso, esOperadorDeLoteria := true } := by decide
example : ¬ SujetaPorElParrafoSegundo { modalidad := .concurso } := by decide
example : ¬ SujetaPorElParrafoSegundo { modalidad := .loteria, esOperadorDeLoteria := true } := by decide
example :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := .rifa, esOperadorDeLoteria := true, deAmbitoEstatal := false } := by
  decide
example :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := .rifa, esOperadorDeLoteria := true, sujetoARegimenForal := true } := by
  decide
example :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := .rifa, esOperadorDeLoteria := true, excluidaPorTratado := true } := by
  decide

/-- [LJ 48.1] [LJ 48.2] La reserva foral del apartado 1 alcanza a cualquier modalidad, también a la
lotería: no queda ningún juego en que el Concierto o el Convenio no desplace la sujeción. -/
theorem la_reserva_foral_es_indiferente_a_la_modalidad (m : Modalidad) :
    ¬ Sujeta { modalidad := m, sujetoARegimenForal := true } := by
  cases m <;> decide

/-- [LJ 48.1] Lo mismo el Tratado o Convenio Internacional incorporado al ordenamiento. -/
theorem el_tratado_es_indiferente_a_la_modalidad (m : Modalidad) :
    ¬ Sujeta { modalidad := m, excluidaPorTratado := true } := by
  cases m <;> decide

/-- [LJ 48.1] [LJ 48.2] El párrafo segundo arrastra las reservas del apartado 1: la reserva foral
desplaza también la sujeción que el párrafo segundo impone al operador de lotería. -/
theorem la_reserva_foral_alcanza_al_parrafo_segundo (m : Modalidad) :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := m, esOperadorDeLoteria := true, sujetoARegimenForal := true } := by
  cases m <;> decide

/-- [LJ 48.1] [LJ 48.2] El párrafo segundo no amplía el hecho imponible: lo que sujeta ya estaba
sujeto por el apartado 1, de modo que un lote sujeto por el párrafo segundo lo está también por el
apartado 1 y ninguno de los dos puede contradecir al otro. -/
theorem el_parrafo_segundo_no_amplia_el_hecho_imponible (a : Actividad)
    (h : SujetaPorElParrafoSegundo a) : Sujeta a := by
  obtain ⟨hOperador, hJuego, hAmbito, hForal, hTratado⟩ := h
  exact ⟨hJuego, hAmbito, hForal, hTratado⟩

/-- [LJ 48.1] La sujeción exige que la actividad sea de ámbito estatal: es la condición que el
precepto pone al hecho imponible y la que se cae en todo caso no estatal. -/
theorem la_sujecion_exige_ambito_estatal (a : Actividad) (h : Sujeta a) : a.deAmbitoEstatal = true :=
  h.2.1

/-- [LJ 48.1] [LJ 48.2] La sujeción exige que el juego no sea de lotería: la excepción es del juego y
no del operador, y por eso no la levanta el párrafo segundo. -/
theorem la_sujecion_exige_modalidad_distinta_de_la_loteria (a : Actividad) (h : Sujeta a) :
    a.modalidad ≠ .loteria := h.1

/-- [LJ 48.2] El párrafo segundo solo alcanza al operador designado para la lotería de ámbito
estatal. -/
theorem el_parrafo_segundo_exige_ser_operador_de_loteria (a : Actividad)
    (h : SujetaPorElParrafoSegundo a) : a.esOperadorDeLoteria = true := h.1

/-- [LJ 48.1] La actividad sujeta a un régimen foral no tributa: la cuota es cero para cualquier
operador, ingresos y criterios. -/
theorem el_regimen_foral_deja_la_cuota_en_cero (o : Operador) (i : Ingresos) (c : Criterios) :
    cuotaIntegra { modalidad := .apuestasCruzadas, sujetoARegimenForal := true } o i c = 0 := by
  unfold cuotaIntegra
  exact ite_eq_right (by decide)

/-- [LJ 48.1] Lo mismo la actividad excluida por un Tratado o Convenio Internacional. -/
theorem el_tratado_deja_la_cuota_en_cero (o : Operador) (i : Ingresos) (c : Criterios) :
    cuotaIntegra { modalidad := .apuestasDelEstado, excluidaPorTratado := true } o i c = 0 := by
  unfold cuotaIntegra
  exact ite_eq_right (by decide)

/-- [LJ 48.1] [LJ 48.2] Fuera del hecho imponible no hay cuota, sea cual sea la actividad que no esté
sujeta: la no sujeción se traduce en cero y no en una base menor. -/
theorem lo_no_sujeto_no_tributa (a : Actividad) (o : Operador) (i : Ingresos) (c : Criterios)
    (h : ¬ Sujeta a) : cuotaIntegra a o i c = 0 := by
  unfold cuotaIntegra
  exact ite_eq_right h

/-! ## 2. Contribuyentes y responsables solidarios (arts. 48.4 y 48.5) -/

/-- [LJ 48.4] Es contribuyente quien opera, organiza o desarrolla la actividad, sin distinción de
clase de sujeto. -/
example : EsContribuyente { clase := .personaFisica, operaOrganizaODesarrolla := true } := by decide
example : EsContribuyente { clase := .personaJuridica, operaOrganizaODesarrolla := true } := by decide
example : EsContribuyente { clase := .entidadDelArticulo35_4, operaOrganizaODesarrolla := true } := by
  decide
example : ¬ EsContribuyente { clase := .personaJuridica } := by decide

/-- [LJ 48.5] Responde el que ofrece juego a residentes en España o el que obtiene beneficios, y el
dueño de infraestructuras o prestador de servicios solo si debiera presumir el uso específico. -/
example : EsResponsableSolidario { ofreceJuegoAResidentesEnEspana := true } := by decide
example : EsResponsableSolidario { obtieneBeneficios := true } := by decide
example :
    EsResponsableSolidario
      { esInfraestructuraOServicio := true, debieraPresumirElUsoEspecifico := true } := by
  decide
example : ¬ EsResponsableSolidario { esInfraestructuraOServicio := true } := by decide
example :
    ¬ EsResponsableSolidario
      { esInfraestructuraOServicio := true, debieraPresumirElUsoEspecifico := true,
        constatoLosTitulosHabilitantes := true } := by
  decide

/-- [LJ 48.5] La constatación de los títulos habilitantes libera de la responsabilidad solidaria
cualquiera que sea el otro título por el que se interviniera: la condición es negativa y única. -/
theorem la_constatacion_libera_de_toda_responsabilidad (i : Interviniente)
    (h : i.constatoLosTitulosHabilitantes = true) : ¬ EsResponsableSolidario i := by
  unfold EsResponsableSolidario
  rw [h]
  simp

/-- [LJ 48.5] Sin títulos constatados, quien obtiene beneficios responde aunque no ofrezca juego ni
sea infraestructura: las tres vías del precepto son alternativas. -/
theorem obtener_beneficios_basta_para_responder (ofrece infra uso : Bool) :
    EsResponsableSolidario
      { ofreceJuegoAResidentesEnEspana := ofrece, esInfraestructuraOServicio := infra,
        debieraPresumirElUsoEspecifico := uso, obtieneBeneficios := true } := by
  cases ofrece <;> cases infra <;> cases uso <;> decide

/-! ## 3. Base imponible (art. 48.6) -/

/-- [LJ 48.6.a)] Los ingresos brutos son las cantidades dedicadas a la participación más cualquier
otro ingreso derivado de la organización. -/
example : (Ingresos.brutos { jugado := euros 1000, otros := euros 250 }) = euros 1250 := by decide
example : (Ingresos.brutos { otros := euros 250 }) = euros 250 := by decide

/-- [LJ 48.6.b)] Los ingresos netos restan los premios y se detienen en cero: unos premios de 1.250 €
sobre 1.000 € jugados no generan base negativa. -/
example : (Ingresos.netos { jugado := euros 1000, premios := euros 1250 }) = 0 := by decide
example : (Ingresos.netos { jugado := euros 1000, premios := euros 250 }) = euros 750 := by decide

/-- [LJ 48.6.b)] El modelo de la resta es el del apartado 6: cuando los premios superan los brutos, la
base es cero y no un saldo a compensar. -/
theorem los_netos_se_detienen_en_cero (i : Ingresos) (h : i.brutos ≤ i.premios) : i.netos = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [LJ 48.6.a)] En las apuestas deportivas del Estado la base son los ingresos brutos: los 900 € de
premios no se deducen de los 1.200 € jugados, y los otros ingresos sí se suman. -/
example :
    baseImponible { modalidad := .apuestasDelEstado }
        { jugado := euros 1000, otros := euros 200, premios := euros 900 } = euros 1200 := by
  decide

/-- [LJ 48.6.b)] En las apuestas mutuas y de contrapartida la base son los ingresos netos: los mismos
datos dan 300 € y 100 €. -/
example :
    baseImponible { modalidad := .apuestasMutuas }
        { jugado := euros 1000, otros := euros 200, premios := euros 900 } = euros 300 := by
  decide
example :
    baseImponible { modalidad := .apuestasDeContrapartida }
        { jugado := euros 1000, premios := euros 900 } = euros 100 := by
  decide

/-- [LJ 48.6.b)] En las apuestas cruzadas la base son las comisiones y los servicios pagados por los
jugadores: ni lo jugado ni los premios la mueven. -/
example :
    baseImponible { modalidad := .apuestasCruzadas }
        { jugado := euros 1000000, premios := euros 950000, comisionesYServicios := euros 50000 } =
      euros 50000 := by
  decide

/-- [LJ 48.6.b)] La base cruzada es las comisiones aunque el sujeto pasivo perciba los importes
jugados como ingresos propios: la primera rama del precepto no depende de la segunda. -/
example :
    baseImponible { modalidad := .apuestasCruzadas, percibeLosImportesJugadosComoIngresosPropios := true }
        { jugado := euros 1000000, comisionesYServicios := euros 50000 } = euros 50000 := by
  decide

/-- [LJ 48.6.b)] La regla de comisiones no es exclusiva de las apuestas cruzadas: alcanza a cualquier
juego en que el sujeto pasivo no obtenga como ingresos propios los importes jugados. -/
example :
    baseImponible { modalidad := .concurso, percibeLosImportesJugadosComoIngresosPropios := false }
        { jugado := euros 1000000, premios := euros 950000, comisionesYServicios := euros 50000 } =
      euros 50000 := by
  decide
example :
    baseImponible { modalidad := .otrosJuegos, percibeLosImportesJugadosComoIngresosPropios := false }
        { comisionesYServicios := euros 12000, otros := euros 3000 } = euros 12000 := by
  decide

/-- [LJ 48.6.b)] Con la lectura acumulativa, la base de comisiones suma además los otros ingresos
derivados, y la suma alcanza también a los otros juegos en que no se perciben los importes. -/
example :
    baseImponible { modalidad := .apuestasCruzadas }
        { comisionesYServicios := euros 50000, otros := euros 30000 }
        { apuestasCruzadasSumanLosDemasIngresos := true } = euros 80000 := by
  decide
example :
    baseImponible { modalidad := .otrosJuegos, percibeLosImportesJugadosComoIngresosPropios := false }
        { comisionesYServicios := euros 12000, otros := euros 3000 }
        { apuestasCruzadasSumanLosDemasIngresos := true } = euros 15000 := by
  decide

/-- [LJ 48.6.b)] La lectura acumulativa solo puede subir la base: nunca resta. -/
theorem la_lectura_acumulativa_no_reduce_la_base (i : Ingresos) :
    baseImponible { modalidad := .apuestasCruzadas } i ≤
      baseImponible { modalidad := .apuestasCruzadas } i
        { apuestasCruzadasSumanLosDemasIngresos := true } := by
  simp [baseImponible, ReglaDeComisiones]

/-- [LJ 48.6, párrafo segundo] En las combinaciones aleatorias la base es el valor de mercado de los
premios ofrecidos o de las ventajas concedidas: lo jugado y los premios satisfechos no la mueven. -/
example :
    baseImponible { modalidad := .combinacionAleatoriaPublicitaria }
        { jugado := euros 1000000, valorDeMercadoDeLosPremios := euros 300 } = euros 300 := by
  decide
example :
    baseImponible { modalidad := .combinacionAleatoriaPublicitaria }
        { jugado := euros 1000000, premios := euros 900000 } = 0 := by
  decide

/-- [LJ 48.6] La declaración de utilidad pública no cambia la base: una rifa benéfica tributa sobre
los mismos ingresos netos que una ordinaria, solo que a otro tipo. -/
example :
    baseImponible { modalidad := .rifa, deUtilidadPublicaOBenefica := true }
        { jugado := euros 10000, premios := euros 1000 } = euros 9000 := by
  decide

/-- [LJ 48.6] La base imponible se calcula también para la lotería y para la actividad no estatal
—donde no hay cuota—, de modo que el resultado del impuesto nunca depende de la base fuera del
hecho imponible. -/
example : baseImponible { modalidad := .loteria } { jugado := euros 1000 } = euros 1000 := by decide
example :
    baseImponible { modalidad := .apuestasDelEstado, deAmbitoEstatal := false }
        { jugado := euros 1000 } = euros 1000 := by
  decide

/-- [LJ 48.6] Una base de cero no produce cuota. -/
example :
    baseImponible { modalidad := .apuestasMutuas } { jugado := euros 1000, premios := euros 1000 } =
      0 := by
  decide
example :
    baseImponible { modalidad := .apuestasMutuas } { jugado := euros 100, premios := euros 1000 } =
      0 := by
  decide

/-- [LJ 48.6, párrafos cuarto y quinto] En la tarificación adicional la cantidad dedicada excluye el
impuesto indirecto: 1.210 € satisfechos con 210 € de IVA dejan 1.000 €. -/
example :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210 } = euros 1000 := by
  decide

/-- [LJ 48.6, párrafo quinto] El coste de la llamada se excluye solo si resulta de aplicación el
art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades. -/
example :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210, resulteAplicableElArticulo16DelTRLIS := true,
          costeDeLaLlamadaASuValorDeMercado := euros 300 } = euros 700 := by
  decide
example :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210, costeDeLaLlamadaASuValorDeMercado := euros 300 } =
      euros 1000 := by
  decide

/-- [LJ 48.6, párrafos cuarto y quinto] Fuera de la tarificación adicional se computa el importe
satisfecho entero, aunque consten el impuesto indirecto, el art. 16 y el coste de la llamada. -/
example :
    cantidadDedicadaALaParticipacion
        { importeSatisfechoPorElJugador := euros 1210, impuestoIndirecto := euros 210,
          resulteAplicableElArticulo16DelTRLIS := true, costeDeLaLlamadaASuValorDeMercado := euros 300 } =
      euros 1210 := by
  decide

/-- [LJ 48.6, párrafos cuarto y quinto] Las dos exclusiones son restas sucesivas que se detienen en
cero: un impuesto indirecto mayor que el importe satisfecho no genera cantidad dedicada negativa, y un
coste de la llamada mayor que el resto tampoco. -/
example :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 100,
          impuestoIndirecto := euros 210 } = 0 := by
  decide
example :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 500,
          impuestoIndirecto := euros 100, resulteAplicableElArticulo16DelTRLIS := true,
          costeDeLaLlamadaASuValorDeMercado := euros 1000 } = 0 := by
  decide

/-- [LJ 48.6, párrafo cuarto] El cobro por tarificación adicional es un dato, y el art. 16 se exige
además para excluir el coste de la llamada. -/
example : EsTarificacionAdicional { seSatisfacePorTarificacionAdicional := true } := by decide
example : ¬ EsTarificacionAdicional {} := by decide
example :
    ExcluyeElCosteDeLaLlamada
      { seSatisfacePorTarificacionAdicional := true, resulteAplicableElArticulo16DelTRLIS := true } := by
  decide
example :
    ¬ ExcluyeElCosteDeLaLlamada { seSatisfacePorTarificacionAdicional := true } := by decide
example : ¬ ExcluyeElCosteDeLaLlamada { resulteAplicableElArticulo16DelTRLIS := true } := by decide

/-- [LJ 48.6, párrafos cuarto y quinto] La cantidad dedicada nunca supera el importe satisfecho: las
exclusiones solo restan, y por eso la tarificación adicional no puede inflar la base. -/
theorem la_cantidad_dedicada_no_supera_lo_satisfecho (importe iva coste : Centimos) :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := importe,
          impuestoIndirecto := iva, resulteAplicableElArticulo16DelTRLIS := true,
          costeDeLaLlamadaASuValorDeMercado := coste } ≤ importe :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LJ 48.6, párrafo cuarto] Sin el art. 16 la única exclusión es el impuesto indirecto, y la
cantidad dedicada sigue sin superar el importe satisfecho. -/
theorem sin_el_articulo_16_tampoco_se_supera_lo_satisfecho (importe iva : Centimos) :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := importe,
          impuestoIndirecto := iva } ≤ importe := by
  simp [cantidadDedicadaALaParticipacion, EsTarificacionAdicional]

/-- [LJ 48.6] La cantidad dedicada entra en la base como lo jugado: una rifa cuyos 1.210 € de
tarificación dejan 1.000 € declarados tiene 1.000 € de base y no 1.210 €. -/
example :
    baseImponible { modalidad := .rifa }
        { jugado :=
            cantidadDedicadaALaParticipacion
              { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
                impuestoIndirecto := euros 210 } } = euros 1000 := by
  decide

/-! ## 4. Tipos de gravamen (art. 48.7.1 y 48.7.2) -/

/-- [LJ 48.7.1] Los tipos generales, modalidad por modalidad: 22 por ciento para las apuestas
deportivas del Estado; 20 para las mutuas, de contrapartida, cruzadas, rifas, concursos y otros
juegos; 10 para las combinaciones aleatorias. -/
example : tipoGeneral { modalidad := .apuestasDelEstado } = 2200 := by decide
example : tipoGeneral { modalidad := .apuestasMutuas } = 2000 := by decide
example : tipoGeneral { modalidad := .apuestasDeContrapartida } = 2000 := by decide
example : tipoGeneral { modalidad := .apuestasCruzadas } = 2000 := by decide
example : tipoGeneral { modalidad := .rifa } = 2000 := by decide
example : tipoGeneral { modalidad := .concurso } = 2000 := by decide
example : tipoGeneral { modalidad := .otrosJuegos } = 2000 := by decide
example : tipoGeneral { modalidad := .combinacionAleatoriaPublicitaria } = 1000 := by decide
example : tipoGeneral { modalidad := .loteria } = 0 := by decide

/-- [LJ 48.7.1.3º] La utilidad pública o benéfica baja la rifa del 20 al 5 por ciento, y no toca a los
concursos. -/
example : tipoGeneral { modalidad := .rifa, deUtilidadPublicaOBenefica := true } = 500 := by decide
example : tipoGeneral { modalidad := .concurso, deUtilidadPublicaOBenefica := true } = 2000 := by decide
example :
    tipoGeneral { modalidad := .combinacionAleatoriaPublicitaria, deUtilidadPublicaOBenefica := true } =
      1000 := by
  decide

/-- [LJ 48.7.2] Los tipos de Ceuta y Melilla: 22 por ciento para las apuestas deportivas del Estado,
10 para las apuestas, rifas, concursos y otros juegos, 5 para las combinaciones aleatorias. -/
example : tipoCeutaYMelilla { modalidad := .apuestasDelEstado } = 2200 := by decide
example : tipoCeutaYMelilla { modalidad := .apuestasMutuas } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .apuestasDeContrapartida } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .apuestasCruzadas } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .rifa } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .concurso } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .otrosJuegos } = 1000 := by decide
example : tipoCeutaYMelilla { modalidad := .combinacionAleatoriaPublicitaria } = 500 := by decide

/-- [LJ 48.7.2.3º] La rifa declarada de utilidad pública o benéfica tributa al 2,5 por ciento en
Ceuta y Melilla. -/
example : tipoCeutaYMelilla { modalidad := .rifa, deUtilidadPublicaOBenefica := true } = 250 := by decide

/-- [LJ 48.7.2] Hacen falta la residencia fiscal **y** la radicación real: con una sola de las dos el
operador tributa por la escala general. -/
example : territorioDelTipo {} = .restoDelEstado := by decide
example : territorioDelTipo { residenciaFiscalEnCeutaOMelilla := true } = .restoDelEstado := by decide
example : territorioDelTipo { realmenteRadicadaEnCeutaOMelilla := true } = .restoDelEstado := by decide
example :
    territorioDelTipo
      { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } =
      .ceutaYMelilla := by
  decide

/-- [LJ 48.7] El tipo aplicable es el de la escala del territorio del operador. -/
example : tipoDeGravamen { modalidad := .apuestasMutuas } {} = 2000 := by decide
example :
    tipoDeGravamen { modalidad := .apuestasMutuas }
      { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } = 1000 := by
  decide
example :
    tipoDeGravamen { modalidad := .apuestasMutuas } { residenciaFiscalEnCeutaOMelilla := true } = 2000 := by
  decide

/-- [LJ 48.7.2.1º] Las apuestas deportivas del Estado no mejoran en Ceuta y Melilla: el ordinal 1.º
repite el 22 por ciento, con o sin residencia y radicación. -/
theorem las_apuestas_del_estado_no_mejoran_en_ceuta_y_melilla (o : Operador) :
    tipoDeGravamen { modalidad := .apuestasDelEstado } o = 2200 := by
  obtain ⟨rf, rad⟩ := o
  cases rf <;> cases rad <;> decide

/-- [LJ 48.7] La escala de Ceuta y Melilla no es más gravosa en ninguna modalidad ni con ninguna
declaración de utilidad pública. -/
theorem la_escala_de_ceuta_y_melilla_no_es_mas_gravosa_en_ningun_supuesto (m : Modalidad) (u : Bool) :
    tipoCeutaYMelilla { modalidad := m, deUtilidadPublicaOBenefica := u } ≤
      tipoGeneral { modalidad := m, deUtilidadPublicaOBenefica := u } := by
  cases m <;> cases u <;> decide

/-- [LJ 48.7.2] El tipo aplicable a cualquier operador nunca supera el general: la escala de Ceuta y
Melilla solo puede bajar el tipo, y el doble requisito impide aplicarla a quien no los cumple. -/
theorem el_tipo_aplicable_nunca_supera_el_general (m : Modalidad) (u : Bool) (o : Operador) :
    tipoDeGravamen { modalidad := m, deUtilidadPublicaOBenefica := u } o ≤
      tipoGeneral { modalidad := m, deUtilidadPublicaOBenefica := u } := by
  obtain ⟨rf, rad⟩ := o
  cases m <;> cases u <;> cases rf <;> cases rad <;> decide

/-! ## 5. Cuota íntegra e incremento autonómico (art. 48.7.3) -/

/-- [LJ 48.7] Cuota íntegra al tipo general: 200 € sobre una base de 1.000 € al 20 por ciento, 550 €
sobre 2.500 € al 22 por ciento, 30 € sobre 300 € al 10 por ciento. -/
example :
    cuotaIntegra { modalidad := .apuestasMutuas } {} { jugado := euros 5000, premios := euros 4000 } =
      euros 200 := by
  decide
example : cuotaIntegra { modalidad := .apuestasDelEstado } {} { jugado := euros 2500 } = euros 550 := by
  decide
example :
    cuotaIntegra { modalidad := .combinacionAleatoriaPublicitaria } {}
        { valorDeMercadoDeLosPremios := euros 300 } = euros 30 := by
  decide

/-- [LJ 48.7.1.3º] La rifa benéfica paga 500 € sobre 10.000 € y la ordinaria, 2.000 €: cuatro veces
más por la misma base. -/
example :
    cuotaIntegra { modalidad := .rifa, deUtilidadPublicaOBenefica := true } {}
        { jugado := euros 10000 } = euros 500 := by
  decide
example : cuotaIntegra { modalidad := .rifa } {} { jugado := euros 10000 } = euros 2000 := by decide

/-- [LJ 48.7.2] La cuota en Ceuta y Melilla es la mitad en las apuestas y el mismo 22 por ciento en las
apuestas deportivas del Estado. -/
example :
    cuotaIntegra { modalidad := .apuestasMutuas }
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true }
        { jugado := euros 5000, premios := euros 4000 } = euros 100 := by
  decide
example :
    cuotaIntegra { modalidad := .apuestasDelEstado }
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true }
        { jugado := euros 2500 } = euros 550 := by
  decide

/-- [LJ 48.2] [LJ 48.1] La no sujeción deja la cuota en cero aunque la base sea grande y el tipo
distinto de cero: la lotería con 10.000 € jugados y la actividad no estatal con 5.000 €. -/
example : cuotaIntegra { modalidad := .loteria } {} { jugado := euros 10000 } = 0 := by decide
example :
    cuotaIntegra { modalidad := .apuestasMutuas, deAmbitoEstatal := false } {}
        { jugado := euros 5000 } = 0 := by
  decide
example :
    cuotaIntegra { modalidad := .apuestasCruzadas, sujetoARegimenForal := true } {}
        { comisionesYServicios := euros 50000 } = 0 := by
  decide

/-- [LJ 48.7] La cuota íntegra crece con el tipo y con la base: es la doble monotonía que hace que una
escala más baja nunca pueda dar una cuota mayor sobre la misma base. -/
theorem la_cuota_crece_con_el_tipo {pb pb' : PuntosBasicos} (h : pb ≤ pb') (x : Centimos) :
    aplicarPuntosBasicos x pb ≤ aplicarPuntosBasicos x pb' := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- [LJ 48.7.2] [LJ 48.7.3] Sobre la misma base, la cuota de un operador con residencia y radicación
en Ceuta y Melilla nunca supera la del resto del Estado. -/
theorem la_cuota_en_ceuta_y_melilla_no_supera_la_del_resto (m : Modalidad) (u : Bool) (i : Ingresos)
    (c : Criterios) :
    cuotaIntegra { modalidad := m, deUtilidadPublicaOBenefica := u }
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } i c ≤
      cuotaIntegra { modalidad := m, deUtilidadPublicaOBenefica := u } {} i c := by
  unfold cuotaIntegra
  by_cases hs : Sujeta { modalidad := m, deUtilidadPublicaOBenefica := u }
  · rw [ite_eq_left hs, ite_eq_left hs]
    exact la_cuota_crece_con_el_tipo
      (la_escala_de_ceuta_y_melilla_no_es_mas_gravosa_en_ningun_supuesto m u) _
  · rw [ite_eq_right hs, ite_eq_right hs]
    exact Nat.zero_le 0

/-- [LJ 48.7.3] El incremento máximo es el 20 por ciento del tipo establecido: 440 puntos básicos sobre
el 22 por ciento, 400 sobre el 20, 200 sobre el 10, 100 sobre el 5 y 50 sobre el 2,5. -/
example : incrementoMaximoAutonomico 2200 = 440 := by decide
example : incrementoMaximoAutonomico 2000 = 400 := by decide
example : incrementoMaximoAutonomico 1000 = 200 := by decide
example : incrementoMaximoAutonomico 500 = 100 := by decide
example : incrementoMaximoAutonomico 250 = 50 := by decide

/-- [LJ 48.7.3] El 22 por ciento de las apuestas deportivas del Estado puede subir como máximo al 26,4
por ciento —2.640 puntos básicos— y no al 42 por ciento que daría sumar veinte puntos. -/
example : tipoGeneral { modalidad := .apuestasDelEstado } + incrementoMaximoAutonomico 2200 = 2640 := by
  decide
example : aplicarPuntosBasicos (euros 1000) 2640 = euros 264 := by decide
example : aplicarPuntosBasicos (euros 1000) 4200 = euros 420 := by decide

/-- [LJ 48.7.3] El incremento máximo se trunca al punto básico: en un tipo que no sea múltiplo de
cinco el máximo queda por debajo del 20 por ciento exacto. -/
example : incrementoMaximoAutonomico 9999 = 1999 := by decide

/-- [LJ 48.7.3] El tipo con el incremento máximo es exactamente el 120 por ciento del tipo
establecido: el incremento es proporcional al tipo y no una suma de puntos. -/
theorem el_tipo_con_el_incremento_maximo_es_el_ciento_veinte (t : PuntosBasicos) :
    t + incrementoMaximoAutonomico t = t * 120 / 100 := by
  unfold incrementoMaximoAutonomico
  have h : t * 120 = t * 100 + t * 20 := by
    have h120 : (120 : Nat) = 100 + 20 := rfl
    rw [h120, Nat.mul_add]
  rw [h]
  rw [Nat.mul_comm t 100, Nat.add_comm (100 * t) (t * 20)]
  rw [Nat.add_mul_div_left (t * 20) t (by decide : 0 < 100)]
  exact Nat.add_comm _ _

/-- [LJ 48.7.3] La Comunidad que eleva los tipos cobra el incremento sobre la parte proporcional de
los residentes: con la mitad de lo jugado por sus residentes, la mitad del incremento. -/
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
        { jugado := euros 5000, premios := euros 4000 } true (euros 5000) = euros 240 := by
  decide
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
        { jugado := euros 5000, premios := euros 4000 } true (euros 2500) = euros 220 := by
  decide
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
        { jugado := euros 5000, premios := euros 4000 } true 0 = euros 200 := by
  decide

/-- [LJ 48.7.3] Sin elevación no hay incremento: la cuota con incremento coincide con la íntegra. -/
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
        { jugado := euros 5000, premios := euros 4000 } false (euros 5000) = euros 200 := by
  decide
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
        { jugado := euros 5000, premios := euros 4000 } false (euros 5000) =
      cuotaIntegra { modalidad := .apuestasMutuas } {} { jugado := euros 5000, premios := euros 4000 } := by
  decide

/-- [LJ 48.7.2] [LJ 48.7.3] El incremento se aplica sobre el tipo que corresponde al operador: en
Ceuta y Melilla, el 20 por ciento de 1.000 puntos básicos son 200. -/
example :
    cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas }
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true }
        { jugado := euros 5000, premios := euros 4000 } true (euros 5000) = euros 120 := by
  decide

/-- [LJ 48.7.3] El incremento autonómico no resucita la actividad no sujeta: la lotería sigue en cero
aunque la Comunidad eleve los tipos. -/
example :
    cuotaConIncrementoAutonomico { modalidad := .loteria } {} { jugado := euros 5000 } true (euros 5000) =
      0 := by
  decide

/-- [LJ 48.7.3] La parte proporcional de los residentes es la base repartida por lo jugado: 250 € de
una base de 1.000 € si los residentes jugaron una cuarta parte del total. -/
example : parteProporcional (euros 1000) (euros 1000) (euros 250) = euros 250 := by decide

/-- [LJ 48.7.3] Sin cantidades jugadas totales no hay proporción que calcular y el modelo devuelve
cero: la división por cero del `Nat` de Lean, no una regla del precepto. -/
example : parteProporcional (euros 1000) 0 (euros 250) = 0 := by decide

/-- [LJ 48.7.3] Si juegan todos los que cuentan como residentes de la Comunidad, la parte proporcional
es la base entera. -/
theorem la_parte_proporcional_de_todos_los_residentes_es_la_base (b j : Centimos) (h : 0 < j) :
    parteProporcional b j j = b := by
  unfold parteProporcional
  rw [Nat.mul_comm b j]
  exact Nat.mul_div_right b h

/-! ## 6. Tasa por la gestión administrativa del juego (art. 49) -/

/-- [LJ 49.1] La tasa se rige por esta Ley y por las demás fuentes normativas establecidas por la
Ley 8/1989; el reglamento que fija el procedimiento de liquidación ([LJ 49.7]) no es fuente normativa
suya en el sentido del apartado 1, que solo nombra esas dos. -/
example : EsFuenteNormativaDeLaTasa .estaLey := by decide
example : EsFuenteNormativaDeLaTasa .leyDeTasasYPreciosPublicos := by decide
example : ¬ EsFuenteNormativaDeLaTasa .reglamentoDeDesarrollo := by decide

/-- [LJ 49.2] Los siete supuestos del hecho imponible, con la letra d) desdoblada en licencia y
autorización. -/
example : cuantiaLegal .certificacionRegistral = some (euros 20) := by decide
example : cuantiaLegal .dictamenTecnico = some (euros 38000) := by decide
example : cuantiaLegal .inscripcionEnElRegistro = some (euros 2500) := by decide
example : cuantiaLegal .licencia = some (euros 10000) := by decide
example : cuantiaLegal .autorizacion = some (euros 100) := by decide
example : cuantiaLegal .actuacionInspectoraODeComprobacion = some (euros 5000) := by decide
example : cuantiaLegal .actuacionRegulatoria = none := by decide

/-- [LJ 49.3] El sujeto pasivo es el solicitante en las letras a) a d), el inspeccionado en la letra
e) y el operador en la letra f). -/
example : EsSujetoPasivoDeLaTasa .certificacionRegistral .solicitante := by decide
example : EsSujetoPasivoDeLaTasa .licencia .solicitante := by decide
example : EsSujetoPasivoDeLaTasa .autorizacion .solicitante := by decide
example : EsSujetoPasivoDeLaTasa .actuacionInspectoraODeComprobacion .inspeccionado := by decide
example : EsSujetoPasivoDeLaTasa .actuacionRegulatoria .operador := by decide
example : ¬ EsSujetoPasivoDeLaTasa .actuacionRegulatoria .solicitante := by decide
example : ¬ EsSujetoPasivoDeLaTasa .actuacionRegulatoria .inspeccionado := by decide

/-- [LJ 49.4] La tasa de la letra f) devenga el 31 de diciembre, salvo pérdida de la habilitación por
causa imputable, que adelanta el devengo al día en que se produce. -/
example : devengoDeLaTasa .actuacionRegulatoria false = .treintaYUnoDeDiciembre := by decide
example : devengoDeLaTasa .actuacionRegulatoria true = .diaEnQueSePierdeLaHabilitacion := by decide

/-- [LJ 49.4] La pérdida de la habilitación no adelanta el devengo de las demás tasas: las letras a)
a d) devengan con la solicitud y la letra e), con la comunicación de la inspección. -/
example : devengoDeLaTasa .inscripcionEnElRegistro true = .conLaSolicitud := by decide
example : devengoDeLaTasa .actuacionInspectoraODeComprobacion true = .conLaComunicacionDeLaInspeccion := by
  decide

/-- [LJ 49.5] Solo las cuantías de las letras b) y e) son mínimas. -/
example : tieneCuantiaMinima .dictamenTecnico = true := by decide
example : tieneCuantiaMinima .actuacionInspectoraODeComprobacion = true := by decide
example : tieneCuantiaMinima .certificacionRegistral = false := by decide
example : tieneCuantiaMinima .licencia = false := by decide
example : tieneCuantiaMinima .actuacionRegulatoria = false := by decide

/-- [LJ 49.5] El mínimo es un suelo y no un techo: el reglamento no baja de 38.000 € ni de 5.000 €,
pero sí puede especificar al alza. -/
example : cuantiaExigible .dictamenTecnico (euros 30000) = euros 38000 := by decide
example : cuantiaExigible .actuacionInspectoraODeComprobacion (euros 2000) = euros 5000 := by decide
example : cuantiaExigible .dictamenTecnico (euros 40000) = euros 40000 := by decide
example : cuantiaExigible .actuacionInspectoraODeComprobacion (euros 8000) = euros 8000 := by decide

/-- [LJ 49.5] En las cuantías que no son mínimas la especificación reglamentaria por horas y personal
puede quedar por debajo de la cifra legal. -/
example : cuantiaExigible .certificacionRegistral (euros 15) = euros 15 := by decide
example : cuantiaExigible .licencia (euros 9000) = euros 9000 := by decide

/-- [LJ 49.5.f)] La letra f) no tiene cuantía legal fija: se exige la que fije el reglamento. -/
example : cuantiaExigible .actuacionRegulatoria (euros 999) = euros 999 := by decide

/-- [LJ 49.5] Con la lectura flexible el reglamento podría rebajar el mínimo legal; con la adoptada,
no. -/
example :
    cuantiaExigible .dictamenTecnico (euros 30000) { reglamentoPuedeBajarDelMinimo := true } =
      euros 30000 := by
  decide
example :
    cuantiaExigible .actuacionInspectoraODeComprobacion (euros 2000)
      { reglamentoPuedeBajarDelMinimo := true } = euros 2000 := by
  decide

/-- [LJ 49.5] La cuantía exigible de las letras que son mínimas nunca queda por debajo de la legal,
cualquiera que sea la cifra que fije el reglamento. -/
theorem los_minimos_de_la_tasa_no_bajan (r : Centimos) :
    euros 38000 ≤ cuantiaExigible .dictamenTecnico r := by
  unfold cuantiaExigible cuantiaLegal tieneCuantiaMinima
  simp
  exact Nat.le_max_right _ _

/-- [LJ 49.5.f)] El 0,75 por mil de los ingresos brutos de explotación: 750 € sobre 1.000.000 €,
2,25 € sobre 3.000 € y nada sobre 1 €, porque el truncado al céntimo inferior deja 0. -/
example : tasaRegulatoria (euros 1000000) = euros 750 := by decide
example : tasaRegulatoria (euros 3000) = 225 := by decide
example : tasaRegulatoria (euros 1) = 0 := by decide
example : tasaRegulatoria 0 = 0 := by decide

/-- [LJ 49.5.f)] El 25 por ciento de la cuota se afecta a la lucha contra el fraude y al juego
responsable: 200 € sobre una tasa de 800 €. -/
example : parteAfectada (euros 800) = euros 200 := by decide
example : parteAfectada (tasaRegulatoria (euros 1000000)) = 18750 := by decide

/-- [LJ 49.5, párrafo quinto] Los ingresos brutos de explotación son las cantidades dedicadas a la
participación y, solo en las apuestas cruzadas, lo ganado por los jugadores. -/
example :
    ingresosBrutosDeExplotacion { modalidad := .apuestasCruzadas }
        { jugado := euros 1000000, ganadoPorLosJugadores := euros 950000 } = euros 950000 := by
  decide
example :
    ingresosBrutosDeExplotacion { modalidad := .apuestasMutuas }
        { jugado := euros 1000000, ganadoPorLosJugadores := euros 950000 } = euros 1000000 := by
  decide
example :
    ingresosBrutosDeExplotacion { modalidad := .apuestasCruzadas }
        { jugado := euros 1000000, comisionesYServicios := euros 50000,
          ganadoPorLosJugadores := euros 950000 } = euros 950000 := by
  decide

/-- [LJ 49.5, párrafo quinto] Solo la apuesta cruzada se mide por lo ganado por los jugadores: en las
demás modalidades ese dato no altera los ingresos brutos de explotación. -/
theorem fuera_de_las_apuestas_cruzadas_lo_ganado_no_altera (a : Actividad)
    (h : a.modalidad ≠ .apuestasCruzadas) (i : Ingresos) (g : Centimos) :
    ingresosBrutosDeExplotacion a { i with ganadoPorLosJugadores := g } =
      ingresosBrutosDeExplotacion a i := by
  unfold ingresosBrutosDeExplotacion
  rw [ite_eq_right h, ite_eq_right h]

/-- [LJ 49.5.f)] La tasa de la apuesta cruzada se calcula sobre lo ganado por los jugadores: 712,50 €
sobre 950.000 € ganados, y no sobre las comisiones del impuesto. -/
example :
    tasaRegulatoria
        (ingresosBrutosDeExplotacion { modalidad := .apuestasCruzadas }
          { ganadoPorLosJugadores := euros 950000 }) = 71250 := by
  decide

/-- [LJ 48.6.b)] [LJ 49.5.f)] La base del impuesto y la de la tasa no coinciden en las apuestas
cruzadas: el impuesto grava las comisiones y la tasa, lo ganado por los jugadores. -/
example :
    baseImponible { modalidad := .apuestasCruzadas }
        { jugado := euros 1000000, premios := euros 950000, comisionesYServicios := euros 50000,
          ganadoPorLosJugadores := euros 950000 } ≠
      ingresosBrutosDeExplotacion { modalidad := .apuestasCruzadas }
        { jugado := euros 1000000, premios := euros 950000, comisionesYServicios := euros 50000,
          ganadoPorLosJugadores := euros 950000 } := by
  decide

/-- [LJ 49.7] [LJ 49.8] La tasa se liquida por el procedimiento reglamentario y su rendimiento se
ingresa en las cuentas de la Comisión Nacional del Juego. -/
example : afectacionDelRendimiento = .cuentasDeLaComisionNacionalDelJuego := rfl
example : FormaDeLiquidacionDeLaTasa.reglamentaria = .reglamentaria := rfl

/-! ## 7. Devengo, gestión y distribución (arts. 48.3 y 48.8 a 48.11) -/

/-- [LJ 48.3] El devengo: puntual con la autorización, celebración u organización; el primer día de
cada año natural en las autorizaciones que se extienden a periodos; y en la fecha de la autorización
el año en que se obtiene. -/
example : devengo {} = .conLaAutorizacionCelebracionUOrganizacion := by decide
example : devengo { seExtiendeAPeriodos := true } = .elPrimerDiaDeCadaAnioNatural := by decide
example : devengo { seExtiendeAPeriodos := true, anioEnQueSeObtieneLaAutorizacion := true } =
    .enLaFechaDeLaAutorizacion := by
  decide

/-- [LJ 48.3] La excepción del año de la autorización no se aplica fuera de las autorizaciones que se
extienden a periodos: sin esa extensión, el dato es irrelevante. -/
example :
    devengo { anioEnQueSeObtieneLaAutorizacion := true } =
      .conLaAutorizacionCelebracionUOrganizacion := by
  decide

/-- [LJ 48.8] La actividad periódica autoliquida trimestralmente y no exige provisional; la puntual que
devenga al celebrarse sí. -/
example : AutoliquidaTrimestralmente { seExtiendeAPeriodos := true } := by decide
example : ¬ AutoliquidaTrimestralmente {} := by decide
example : ExigeLiquidacionProvisionalACuenta { devengaConLaCelebracionUOrganizacion := true } := by decide
example : ExigeLiquidacionProvisionalACuenta { esPosibleLaLiquidacionDefinitiva := false } := by decide
example : ¬ ExigeLiquidacionProvisionalACuenta {} := by decide

/-- [LJ 48.8] El plazo para acreditar el importe definitivo de los ingresos es de veinte días, y la
autoliquidación es trimestral: cuatro plazos de un mes al año. -/
example : diasParaAcreditarLosIngresos = 20 := rfl
example : periodosDeAutoliquidacion = 4 := rfl
example : mesesParaAutoliquidar = 1 := rfl

/-- [LJ 48.8] La actividad que se extiende a periodos nunca exige liquidación provisional a cuenta,
porque autoliquida. -/
theorem la_autoliquidacion_trimestral_excluye_la_provisional (e : Ejercicio)
    (h : e.seExtiendeAPeriodos = true) : ¬ ExigeLiquidacionProvisionalACuenta e := by
  unfold ExigeLiquidacionProvisionalACuenta
  rw [h]
  simp

/-- [LJ 48.9] La Agencia Estatal de Administración Tributaria ejerce las cuatro funciones salvo que la
cesión alcance a esa función. -/
example : LaAgenciaEjerce .gestion {} = true := by decide
example : LaAgenciaEjerce .recaudacion {} = true := by decide
example : LaAgenciaEjerce .liquidacion {} = true := by decide
example : LaAgenciaEjerce .inspeccion {} = true := by decide
example : LaAgenciaEjerce .gestion { gestion := true } = false := by decide
example : LaAgenciaEjerce .inspeccion { gestion := true } = true := by decide

/-- [LJ 48.10] [LJ 49.6] La Ley de Presupuestos puede tocar la base imponible, los tipos y las
cuantías de la tasa, pero no el hecho imponible ni los sujetos pasivos. -/
example : ModificablePorLaLeyDePresupuestos .baseImponibleDelImpuesto = true := by decide
example : ModificablePorLaLeyDePresupuestos .tiposDelImpuesto = true := by decide
example : ModificablePorLaLeyDePresupuestos .cuantiasDeLaTasa = true := by decide
example : ModificablePorLaLeyDePresupuestos .hechoImponible = false := by decide
example : ModificablePorLaLeyDePresupuestos .sujetosPasivos = false := by decide

/-- [LJ 48.11] Las apuestas mutuas deportivo-benéficas y las hípicas estatales quedan en el Estado
aunque se realicen por medios electrónicos; las electrónicas no reservadas se distribuyen. -/
example :
    destino { modalidad := .apuestasMutuas, reservadaAlEstado := true, porMediosElectronicos := true } =
      .exclusivamenteElEstado := by
  decide
example :
    destino { modalidad := .apuestasMutuas, porMediosElectronicos := true } =
      .comunidadesAutonomas := by
  decide
example :
    destino { modalidad := .apuestasCruzadas, porMediosElectronicos := true } =
      .comunidadesAutonomas := by
  decide

/-- [LJ 48.11] Con la lectura literal, la actividad presencial queda en el Estado; con la amplia, se
distribuye. -/
example : destino { modalidad := .apuestasMutuas } = .exclusivamenteElEstado := by decide
example :
    destino { modalidad := .apuestasMutuas } { distribucionSoloDeLaRecaudacionElectronica := false } =
      .comunidadesAutonomas := by
  decide
example :
    destino { modalidad := .apuestasMutuas, reservadaAlEstado := true }
      { distribucionSoloDeLaRecaudacionElectronica := false } = .exclusivamenteElEstado := by
  decide

/-- [LJ 48.11] La reserva del párrafo segundo se impone a cualquier lectura de la distribución
electrónica: lo reservado al Estado no se reparte. -/
theorem lo_reservado_al_estado_se_queda_en_el_estado (a : Actividad) (c : Criterios)
    (h : a.reservadaAlEstado = true) : destino a c = .exclusivamenteElEstado := by
  unfold destino
  rw [ite_eq_left h]

/-- [LJ 48.11] La cuota de cada Comunidad se reparte en proporción a las cantidades jugadas por sus
residentes: 250 € de 1.000 € si jugaron una cuarta parte. -/
example : cuotaDeLaComunidad (euros 1000) (euros 250) (euros 1000) = euros 250 := by decide
example : cuotaDeLaComunidad (euros 1000) 0 (euros 1000) = 0 := by decide

/-- [LJ 48.11] Si todos los que jugaron son residentes de la Comunidad, recibe toda la recaudación
distribuible. -/
theorem la_comunidad_con_todos_los_jugadores_recibe_toda_la_recaudacion (r j : Centimos) (h : 0 < j) :
    cuotaDeLaComunidad r j j = r := by
  unfold cuotaDeLaComunidad
  rw [Nat.mul_comm r j]
  exact Nat.mul_div_right r h

/-- [LJ 48.11] Los pagos a las Comunidades son trimestrales: cuatro operaciones de tesorería al año. -/
example : pagosALasComunidadesAlAnio = 4 := rfl

/-- [LJ 48.11, párrafo tercero] La afectación alcanza a las obligaciones de las letras b), c) y d) del
art. 1 del Real Decreto 419/1991, y no a la de la letra a). -/
example : EsObligacionAfectada .b := by decide
example : EsObligacionAfectada .c := by decide
example : EsObligacionAfectada .d := by decide
example : ¬ EsObligacionAfectada .a := by decide

/-- [LJ 48.11, párrafo tercero] La apuesta mutua deportivo-benéfica se afecta cuando tributa por la
escala general del apartado 7.1, y no cuando tributa por la de Ceuta y Melilla del 7.2. -/
example : AfectadaALasObligacionesDelRealDecreto419 { esApuestaDeportivoBenefica := true } {} := by decide
example :
    ¬ AfectadaALasObligacionesDelRealDecreto419 { esApuestaDeportivoBenefica := true }
      { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } := by
  decide
example : ¬ AfectadaALasObligacionesDelRealDecreto419 {} {} := by decide
example :
    AfectadaALasObligacionesDelRealDecreto419
      { modalidad := .apuestasDelEstado, esApuestaDeportivoBenefica := true } {} := by
  decide

/-- [LJ 48.11, párrafo tercero] La afectación se anuda al origen de la apuesta, no al ordinal por el
que tributa: la misma apuesta deportivo-benéfica se afecta en cualquier modalidad. -/
theorem la_afectacion_no_depende_del_ordinal (m : Modalidad) :
    AfectadaALasObligacionesDelRealDecreto419
      { modalidad := m, esApuestaDeportivoBenefica := true } {} := by
  cases m <;> decide

/-- [LJ 48.11, párrafo tercero] La apuesta que no es deportivo-benéfica no se afecta aunque esté
reservada al Estado. -/
theorem la_apuesta_hipica_estatal_no_se_afecta :
    ¬ AfectadaALasObligacionesDelRealDecreto419
        { modalidad := .apuestasMutuas, reservadaAlEstado := true } {} :=
  by decide

end LeyEspanola.Pruebas.AdversarialesImpuestoJuego
