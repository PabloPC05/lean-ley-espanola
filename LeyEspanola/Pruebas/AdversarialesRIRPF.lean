import LeyEspanola.IRPF.ReglamentoIRPF

/-!
# Pruebas adversariales del Reglamento del IRPF (RD 439/2007)

Casos límite y trampas jurídicas sobre `LeyEspanola/IRPF/ReglamentoIRPF.lean`, escritos contra el
texto consolidado del Real Decreto 439/2007 (`BOE-A-2007-6820`), no contra los `example` del módulo
probado. Se busca la frontera exacta —el kilómetro y el euro que quedan justo dentro y justo fuera—,
el defecto de cálculo que produciría una lectura errónea del precepto y la propiedad que debe valer
para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`, `eurosC e c` = `e * 100 + c`) y los
tipos en puntos básicos (`1 % = 100`), como en `LeyEspanola.IRPF.Tipos` y en el módulo probado. Se
abre el espacio de nombres `Reglamento` para citar las definiciones sin prefijo; los nombres que
también existen en otros módulos del IRPF se citan cualificados cuando la lectura no es obvia.

Criterio de las fronteras: cuando el precepto dice «no exceda de» o «hasta», el límite queda dentro
del beneficio; cuando dice «exceda de», «superior a» o «inferior a», el límite queda fuera. Cada
caso lleva en su comentario la lectura que aplica y, cuando el módulo lo resuelve con un criterio
interpretativo, la cita `[RIRPF …]` correspondiente.

Cobertura: 179 comprobaciones en diez bloques, 151 de ellas cerradas con `decide`, y 28 teoremas de
propiedad que fijan las reglas que un revisor de la AEAT comprobaría: la cuantía de 0,26 euros por
kilómetro, la manutención diaria con y sin pernocta, la amortización del inmueble sin descontar dos
veces el suelo, el 5 por ciento de difícil justificación con su tope de 2.000 euros, los dos plazos
de reinversión y las retenciones de los arts. 80 a 89.

Lo que estas pruebas no alcanzan, por no estar declarado en el módulo probado:
* El art. 30.2.ª limita a 2.000 euros «el conjunto de sus provisiones deducibles y los gastos de
  difícil justificación»; el módulo recibe la provisión ya calculada y aplica el tope al 5 por
  ciento solo, de modo que aquí se comprueba el tope sobre ese concepto y no sobre el conjunto.
* Los coeficientes de la tabla de amortización simplificada del art. 30.1.ª y los módulos
  retributivos del art. 9.A.3.b) se reciben como datos, según la lista «No formalizado» del módulo.
-/

namespace LeyEspanola.Pruebas.AdversarialesRIRPF

open LeyEspanola IRPF Reglamento

/-! ## Artículo 9.A.2: locomoción por kilómetro recorrido, peajes y aparcamiento -/

/-- [RIRPF 9.A.2.b)] La cuantía vigente supera en siete céntimos a la que figura en el texto del
Reglamento: 0,26 frente a 0,19 euros por kilómetro. -/
example : eurosPorKilometroVigente - eurosPorKilometroReglamento = 7 := by decide

/-- [RIRPF 9.A.2.b)] Un solo kilómetro exceptúa 26 céntimos de euro. -/
example : ({ locomocionCienKilometros with kilometros := 1 }).importePorKilometros = 26 := by decide

/-- [RIRPF 9.A.2.b)] Cien kilómetros en vehículo privado, sin peajes ni aparcamiento, exceptúan 26
euros exactos. -/
example :
    ({ locomocionCienKilometros with peajesYAparcamiento := 0 }).exceptuada = euros 26 := by decide

/-- [RIRPF 9.A.2.b)] 350 kilómetros a 0,26 euros más 12 euros de peaje y aparcamiento: 91 + 12 = 103
euros exceptuados. -/
example :
    ({ locomocionCienKilometros with kilometros := 350, peajesYAparcamiento := euros 12
      }).exceptuada = euros 103 := by decide

/-- [RIRPF 9.A.2.b)] Los mismos 350 kilómetros con la cuantía del texto del Reglamento (0,19 euros)
exceptúan 66,50 + 12 = 78,50 euros: 24,50 euros de diferencia. -/
example :
    ({ locomocionCienKilometros with kilometros := 350, peajesYAparcamiento := euros 12
      }).exceptuada { aplicaLaRevisionDeDietas := false } = eurosC 78 50 := by decide

/-- [RIRPF 9.A.2.a)] Con transporte público se exceptúa el gasto justificado y el kilometraje es
irrelevante: 5.000 kilómetros con 100 euros de billete exceptúan 100 euros, no 1.300. -/
example :
    ({ locomocionCienKilometros with
        medio := .transportePublico, kilometros := 5000,
        importeJustificado := euros 100 }).exceptuada = euros 100 := by decide

/-- [RIRPF 9.A.2.a)] Sin factura del transporte público no hay cantidad justificada que exceptuar,
aunque el módulo reciba cero kilómetros. -/
example :
    ({ locomocionCienKilometros with
        medio := .transportePublico, kilometros := 0, importeJustificado := 0
      }).exceptuada = 0 := by decide

/-- [RIRPF 9.A.2.b)] Sin kilómetros solo se exceptúan los peajes y el aparcamiento justificados: 5
euros. -/
example :
    ({ locomocionCienKilometros with kilometros := 0 }).exceptuada = euros 5 := by decide

/-- [RIRPF 9.A.2] El desplazamiento dentro de la propia fábrica, taller, oficina o centro de trabajo
no genera gasto exceptuado, aunque haya kilómetros y peajes. -/
example :
    ({ locomocionCienKilometros with fueraDelCentroDeTrabajo := false }).exceptuada = 0 := by decide

/-- [RIRPF 9.A.2.b)] Sin justificar la realidad del desplazamiento no se exceptúa nada: los 31 euros
de la cuantía por kilómetro más peajes quedan íntegramente sujetos. -/
example :
    ({ locomocionCienKilometros with seJustificaElDesplazamiento := false }).exceptuada = 0 := by
  decide

/-- [RIRPF 9.A.6] El exceso de la asignación sobre la cantidad exceptuada es renta sujeta: 150 euros
percibidos con 103 exceptuados dejan 47 euros sujetos. -/
example : excesoSujetoAGravamen (euros 103) (euros 150) = euros 47 := by decide

/-- [RIRPF 9.A.6] Si la asignación iguala la cantidad exceptuada no hay renta sujeta. -/
example : excesoSujetoAGravamen (euros 103) (euros 103) = 0 := by decide

/-- [RIRPF 9.A.6] Percibir menos de lo exceptuado no genera exceso negativo: la resta se trunca en
cero. -/
example : excesoSujetoAGravamen (euros 103) (euros 50) = 0 := by decide

/-- [RIRPF 9.A.5] Revisar la cuantía de 26,67 euros en un 2 por ciento la eleva a 27,20 euros. -/
example : revisarCuantia (eurosC 26 67) 200 = eurosC 27 20 := by decide

/-- [RIRPF 9.A.5] Revisar la manutención con pernocta en un 10 por ciento la eleva de 53,34 a 58,67
euros, con el céntimo truncado. -/
example : revisarCuantia (eurosC 53 34) 1000 = eurosC 58 67 := by decide

/-- [RIRPF 9.A.2.b)] El importe por kilómetro es lineal: duplicar los kilómetros duplica el importe
exceptuado. -/
theorem duplicar_los_kilometros_duplica_el_importe (g : GastosLocomocion) (c : Criterios) :
    ({ g with kilometros := 2 * g.kilometros }).importePorKilometros c =
      2 * g.importePorKilometros c := by
  unfold GastosLocomocion.importePorKilometros
  rw [Nat.mul_assoc]

/-- [RIRPF 9.A.2.b)] Con la cuantía del texto del Reglamento se exceptúa estrictamente menos que con
la cuantía vigente en todo desplazamiento de al menos un kilómetro. -/
theorem con_la_cuantia_del_reglamento_se_exceptua_menos (km : Nat) (h : 0 < km) :
    km * eurosPorKilometroReglamento < km * eurosPorKilometroVigente :=
  Nat.mul_lt_mul_of_pos_left (by decide) h

/-- [RIRPF 9.A.2.a)] Con transporte público el kilometraje no interviene: la cantidad exceptuada es
el gasto justificado, sea cual sea el número de kilómetros. -/
theorem el_transporte_publico_ignora_los_kilometros (g : GastosLocomocion) (c : Criterios)
    (hf : g.fueraDelCentroDeTrabajo = true) (hm : g.medio = .transportePublico) :
    g.exceptuada c = g.importeJustificado := by
  simp [GastosLocomocion.exceptuada, hf, hm]

/-- [RIRPF 9.A.2.b)] Los peajes y el aparcamiento se suman íntegros a la cuantía por kilómetro
recorrido, sin el límite de 0,26 euros por kilómetro y sin prorrateo. -/
theorem los_peajes_no_los_limita_el_kilometraje (g : GastosLocomocion) (c : Criterios)
    (hf : g.fueraDelCentroDeTrabajo = true) (hm : g.medio = .otroMedio)
    (hj : g.seJustificaElDesplazamiento = true) :
    g.exceptuada c = g.kilometros * eurosPorKilometro c + g.peajesYAparcamiento := by
  simp [GastosLocomocion.exceptuada, GastosLocomocion.importePorKilometros, hf, hm, hj]

/-! ## Artículo 9.A.3: dieta de manutención y estancia -/

/-- [RIRPF 9.A.3.a).1.º] La pernocta eleva la manutención exceptuada en 26,67 euros diarios en
España: 53,34 − 26,67. -/
example :
    manutencionDiariaExceptuada .espana true - manutencionDiariaExceptuada .espana false =
      eurosC 26 67 := by decide

/-- [RIRPF 9.A.3.a).2.º] Sin pernocta en el extranjero la manutención exceptuada es de 48,08 euros
diarios: por debajo de los 53,34 de España con pernocta. -/
example :
    manutencionDiariaExceptuada .extranjero false < manutencionDiariaExceptuada .espana true := by
  decide

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] La cuantía del personal de vuelo sin pernocta (36,06 euros) supera
en 9,39 euros la general sin pernocta (26,67), y queda 17,28 por debajo de la general con pernocta. -/
example :
    manutencionDiariaPersonalDeVuelo .espana - manutencionDiariaExceptuada .espana false =
      eurosC 9 39 := by decide

/-- [RIRPF 9.A.3] Cuatro días a 27 euros diarios de manutención sin pernocta: el límite es 4 × 26,67 =
106,68 euros. -/
example :
    ({ dietaSinPernocta with dias := 4, manutencionDiaria := eurosC 27 0 }).limiteDeManutencion =
      eurosC 106 68 := by decide

/-- [RIRPF 9.A.3] Los cuatro días a 27 euros suponen 108 euros percibidos, de los que se exceptúan
106,68. -/
example :
    ({ dietaSinPernocta with dias := 4, manutencionDiaria := eurosC 27 0 }).importePercibido =
      eurosC 108 0 := by decide

/-- [RIRPF 9.A.6] El exceso sobre el límite diario está sujeto: 1,32 euros en cuatro días a 27
euros. -/
example :
    ({ dietaSinPernocta with dias := 4, manutencionDiaria := eurosC 27 0 }).sujetaAGravamen =
      eurosC 1 32 := by decide

/-- [RIRPF 9.A.3.a)] Una dieta de un solo día a 60 euros con pernocta en España exceptúa los 53,34
del límite y deja 6,66 sujetos. -/
example :
    ({ dietaSinPernocta with dias := 1, manutencionDiaria := euros 60, desp.pernocta := true
      }).sujetaAGravamen = eurosC 6 66 := by decide

/-- [RIRPF 9.A.3.a).2.º] Cinco días a 30 euros sin pernocta en España: el límite de 133,35 euros deja
16,65 euros sujetos de los 150 percibidos. -/
example :
    ({ dietaSinPernocta with dias := 5, manutencionDiaria := euros 30 }).sujetaAGravamen =
      eurosC 16 65 := by decide

/-- [RIRPF 9.A.3.a).2.º] Los mismos cinco días de 30 euros al extranjero quedan íntegramente
exceptuados: el límite de 48,08 euros diarios cubre la asignación. -/
example :
    ({ dietaSinPernocta with dias := 5, manutencionDiaria := euros 30, desp.ambito := .extranjero
      }).exceptuada = euros 150 := by decide

/-- [RIRPF 9.A.3.a).2.º] Con 26,67 euros diarios exactos no hay exceso: la dieta de tres días queda
íntegramente exceptuada. -/
example :
    ({ dietaSinPernocta with manutencionDiaria := eurosC 26 67 }).sujetaAGravamen = 0 := by
  decide

/-- [RIRPF 9.A.3.a).2.º] Un céntimo más por día (26,68 euros) ya deja sujetos tres céntimos en los
tres días. -/
example :
    ({ dietaSinPernocta with manutencionDiaria := eurosC 26 68 }).sujetaAGravamen = 3 := by decide

/-- [RIRPF 9.A.3.a).1.º] La estancia justificada no eleva la dieta sin pernocta: con 45 euros de
factura y 60 euros diarios de manutención, solo se exceptúan los 80,01 euros de manutención y los
144,99 euros restantes de los 225 percibidos quedan sujetos. -/
example :
    ({ dietaSinPernocta with
        dias := 3, manutencionDiaria := euros 60, estanciaJustificada := some (euros 45)
      }).sujetaAGravamen = eurosC 144 99 := by decide

/-- [RIRPF 9.A.3] La manutención percibida es el producto de los días por la asignación diaria: tres
días a 30 euros son 90 euros. -/
example : dietaSinPernocta.manutencionPercibida = euros 90 := by decide

/-- [RIRPF 9.A.3] La dieta de tres días a 30 euros sin pernocta deja 9,99 euros sujetos: los 90
percibidos menos los 80,01 del límite. -/
example : dietaSinPernocta.sujetaAGravamen = eurosC 9 99 := by decide

/-- [RIRPF 9.A.3] La misma dieta con pernocta queda íntegramente exceptuada y sin renta sujeta. -/
example :
    ({ dietaSinPernocta with desp.pernocta := true }).sujetaAGravamen = 0 := by decide

/-- [RIRPF 9.A.3] El desplazamiento al municipio de residencia del perceptor no genera dieta
exceptuada, aunque haya pernocta y la asignación esté dentro del límite. -/
example :
    ({ dietaSinPernocta with desp.municipioDistintoDelDeResidencia := false }).exceptuada = 0 := by
  decide

/-- [RIRPF 9.A.3] La dieta del trabajador desplazado a un municipio distinto del de su trabajo
habitual, pero que es el de su residencia, queda íntegramente sujeta: 90 euros. -/
example :
    ({ dietaSinPernocta with desp.municipioDistintoDelDeResidencia := false }).sujetaAGravamen =
      euros 90 := by decide

/-- [RIRPF 9.A.3] Nueve meses de permanencia continuada no excluyen la dieta: la dieta se exceptúa
íntegra dentro del límite diario. -/
example :
    ({ dietaSinPernocta with desp.mesesDePermanencia := 9 }).exceptuada = eurosC 80 1 := by decide

/-- [RIRPF 9.A.3] Diez meses de permanencia excluyen la dieta por completo: los 90 euros quedan
sujetos. -/
example :
    ({ dietaSinPernocta with desp.mesesDePermanencia := 10 }).exceptuada = 0 := by decide

/-- [RIRPF 9.A.3] Diez meses de permanencia con el régimen de excesos del art. 9.A.3.b) vuelven a
exceptuar la dieta: 80,01 euros. -/
example :
    ({ dietaSinPernocta with
        desp.mesesDePermanencia := 10, desp.regimenDeExcesosDelApartado3B := true
      }).exceptuada = eurosC 80 1 := by decide

/-- [RIRPF 9.A.4] El trabajador de un centro de trabajo móvil o itinerante desplazado a un municipio
que es su lugar de trabajo habitual, pero no su residencia, exceptúa la dieta: 80,01 euros. -/
example :
    ({ dietaSinPernocta with
        desp := { desplazamientoBase with
          centroDeTrabajoMovil := true, municipioDistintoDelTrabajoHabitual := false }
      }).exceptuada = eurosC 80 1 := by decide

/-- [RIRPF 9.A.4] Sin embargo, el centro de trabajo móvil no dispensa del municipio distinto del de
residencia: sin él la dieta queda sujeta. -/
example :
    ({ dietaSinPernocta with
        desp := { desplazamientoBase with
          centroDeTrabajoMovil := true, municipioDistintoDelDeResidencia := false }
      }).exceptuada = 0 := by decide

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] Con el mismo número de vuelos en España y al extranjero manda la
cuantía española: un vuelo en cada territorio aplica 36,06 euros. -/
example :
    ({ desplazamientoBase with
        personalDeVuelo := true, vuelosEnEspana := 1, vuelosEnExtranjero := 1
      }).limiteManutencionDiaria = eurosC 36 6 := by decide

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] Un solo vuelo al extranjero, sin vuelos en España, ya aplica la
cuantía del extranjero: 66,11 euros. -/
example :
    ({ desplazamientoBase with personalDeVuelo := true, vuelosEnExtranjero := 1
      }).limiteManutencionDiaria = eurosC 66 11 := by decide

/-- [RIRPF 9.A.3.a).1.º] Con pernocta, el personal de vuelo no aplica sus cuantías del número 2.º: en
el extranjero exceptúa los 91,35 euros generales aunque acumule cinco vuelos al extranjero. -/
example :
    ({ vueloConPernocta with ambito := .extranjero, vuelosEnExtranjero := 5
      }).limiteManutencionDiaria = eurosC 91 35 := by decide

/-- [RIRPF 9.A.3.a).2.º] Sin pernocta en España el límite general de manutención es 26,67 euros. -/
example :
    ({ desplazamientoBase with pernocta := false }).limiteManutencionDiaria = eurosC 26 67 := by
  decide

/-- [RIRPF 9.A.3.a).1.º] Tres días de estancia sin factura de un conductor de transporte de
mercancías en España: 45 euros. -/
example : estanciaExceptuada .espana 3 true true none = euros 45 := by decide

/-- [RIRPF 9.A.3.a).1.º] Cuatro días de estancia sin factura del mismo conductor en el extranjero:
100 euros, al doble de cuantía diaria. -/
example : estanciaExceptuada .extranjero 4 true true none = euros 100 := by decide

/-- [RIRPF 9.A.3.a).1.º] Con factura, el conductor exceptúa el importe acreditado aunque supere la
cuantía diaria de 15 euros: 59,99 euros frente a los 45 que exceptuaría sin justificante. -/
example : estanciaExceptuada .espana 3 true true (some (eurosC 59 99)) = eurosC 59 99 := by
  decide

/-- [RIRPF 9.A.3.a).1.º] Un comercial sin factura no exceptúa estancia alguna, ni siquiera la cuantía
diaria del conductor. -/
example : estanciaExceptuada .espana 3 true false none = 0 := by decide

/-- [RIRPF 9.A.3.a).2.º] Sin pernocta, la estancia justificada queda íntegramente sujeta aunque
exista factura de 100 euros. -/
example : estanciaExceptuada .extranjero 4 false true (some (euros 100)) = 0 := by decide

/-- [RIRPF 9.A.3.b)] Con destino en el extranjero solo se exceptúa el exceso sobre las retribuciones
que se obtendrían en España: 15.000 euros. -/
example :
    (DestinoEnElExtranjero.mk (euros 45000) (euros 60000) false).excesoExceptuado = euros 15000 := by
  decide

/-- [RIRPF 9.A.3.b)] Acogerse a la exención del art. 6 deja el exceso íntegramente sujeto: el régimen
de excesos y esa exención son incompatibles. -/
example :
    (DestinoEnElExtranjero.mk (euros 45000) (euros 60000) true).excesoExceptuado = 0 := by decide

/-- [RIRPF 9.A.3] Sin pernocta la estancia no suma a la dieta, ni siquiera justificada: la dieta
exceptuada se queda en la manutención. -/
theorem sin_pernocta_la_estancia_no_suma (a : AsignacionDeDieta) (h : a.desp.pernocta = false) :
    a.exceptuada ≤ a.manutencionPercibida := by
  unfold AsignacionDeDieta.exceptuada
  split
  · have he : estanciaExceptuada a.desp.ambito a.dias a.desp.pernocta
        a.esConductorDeTransporteDeMercancias a.estanciaJustificada = 0 := by
      simp [estanciaExceptuada, h]
    rw [he, Nat.add_zero]
    exact minCentimos_le_izquierda _ _
  · exact Nat.zero_le _

/-- [RIRPF 9.A.3.a).2.º] Cuando el presupuesto del art. 9.A.3 concurre y la asignación diaria supera
la cuantía exceptuada, sin pernocta la dieta exceptuada es exactamente el límite diario multiplicado
por los días, sin la estancia. -/
theorem la_dieta_se_limita_a_los_dias_por_la_cuantia_diaria (a : AsignacionDeDieta)
    (he : a.desp.enMunicipioDistinto = true) (hp : a.desp.excedeLaPermanencia = false)
    (hn : a.desp.pernocta = false) (h : a.limiteDeManutencion < a.manutencionPercibida) :
    a.exceptuada = a.limiteDeManutencion := by
  unfold AsignacionDeDieta.exceptuada minCentimos estanciaExceptuada
  simp [he, hp, hn, Nat.not_le.mpr h]

/-- [RIRPF 9.A.3.a).1.º] Con pernocta, el personal de vuelo aplica la cuantía general del número 1.º
y no las suyas del número 2.º, sea cual sea el número de vuelos del día. -/
theorem el_personal_de_vuelo_con_pernocta_no_usa_sus_cuantias (d : Desplazamiento)
    (h : d.pernocta = true) :
    d.limiteManutencionDiaria = manutencionDiariaExceptuada d.ambito d.pernocta := by
  unfold Desplazamiento.limiteManutencionDiaria
  simp [h]

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] `Laguna` del precepto: el empate en el número de vuelos entre
España y el extranjero se resuelve siempre por la cuantía española, para cualquier número de vuelos. -/
theorem el_empate_de_vuelos_se_resuelve_en_espana (n : Nat) :
    ({ desplazamientoBase with
        vuelosEnEspana := n, vuelosEnExtranjero := n
      }).ambitoDelMayorNumeroDeVuelos = .espana := by
  unfold Desplazamiento.ambitoDelMayorNumeroDeVuelos
  simp

/-- [RIRPF 9.A.4] En un centro de trabajo móvil o itinerante el único municipio que debe ser distinto
es el de residencia habitual del trabajador: el del lugar de trabajo habitual no se exige. -/
theorem el_centro_movil_solo_exige_el_municipio_de_residencia (d : Desplazamiento)
    (h : d.centroDeTrabajoMovil = true) :
    d.enMunicipioDistinto = d.municipioDistintoDelDeResidencia := by
  by_cases hr : d.municipioDistintoDelDeResidencia = true <;>
    simp [Desplazamiento.enMunicipioDistinto, Desplazamiento.aplicaElRegimenDeCentroMovil, h, hr]

/-! ## Artículo 9.B: relaciones laborales especiales, traslado de puesto y dietas propias -/

/-- [RIRPF 9.B.1] Minoración de 250 kilómetros y cinco días de manutención en España: 65 euros de
locomoción más 133,35 de manutención, 198,35 euros. -/
example : (RelacionLaboralEspecial.mk true true true 5 .espana 250).minoracion = eurosC 198 35 := by
  decide

/-- [RIRPF 9.B.1.b)] La misma relación laboral especial con el desplazamiento al extranjero minora
305,40 euros: 65 de locomoción más 240,40 de manutención. -/
example :
    (RelacionLaboralEspecial.mk true true true 5 .extranjero 250).minoracion = eurosC 305 40 := by
  decide

/-- [RIRPF 9.B.1] Sin justificar los desplazamientos la minoración es nula. -/
example : (RelacionLaboralEspecial.mk true false true 5 .espana 250).minoracion = 0 := by decide

/-- [RIRPF 9.B.1] Si la empresa no resarce la estancia, la minoración es nula aunque se justifiquen
los desplazamientos. -/
example : (RelacionLaboralEspecial.mk true true false 5 .espana 250).minoracion = 0 := by decide

/-- [RIRPF 9.B.1.a)] Con gastos resarcidos específicamente por la empresa no hay minoración: el
presupuesto de la letra a) es la ausencia de resarcimiento específico. -/
example : (RelacionLaboralEspecial.mk false true true 5 .espana 250).minoracion = 0 := by decide

/-- [RIRPF 9.B.2] El traslado a municipio distinto que no exige cambio de residencia no queda
exceptuado. -/
example : (TrasladoDePuesto.mk true false true).exceptuado = false := by decide

/-- [RIRPF 9.B.2] El traslado que exige cambio de residencia pero incluye cantidades ajenas a la
locomoción, manutención y mobiliario del traslado tampoco queda exceptuado. -/
example : (TrasladoDePuesto.mk true true false).exceptuado = false := by decide

/-- [RIRPF 9.B.3] El jurado suplente tiene dieta exceptuada por su régimen retributivo propio. -/
example : PerceptorDeDietaPropia.juradoSuplente.exceptuada = true := by decide

/-- [RIRPF 9.B.3] Los candidatos a jurado también quedan exceptuados por este apartado. -/
example : PerceptorDeDietaPropia.candidatoAJurado.exceptuada = true := by decide

/-! ## Artículo 14.2.a): amortización del inmueble sin descontar dos veces el suelo -/

/-- [RIRPF 14.2.a)] Inmueble de 300.000 euros de coste con 20.000 de suelo conocido y valor catastral
de 400.000 (100.000 de suelo y 300.000 de construcción): el coste sin suelo es 280.000 euros. -/
example :
    ({ costeDeAdquisicion := euros 300000, sueloEnElCoste := euros 20000,
       valorCatastral := euros 400000, valorCatastralDelSuelo := euros 100000,
       valorCatastralDeLaConstruccion := euros 300000 : InmuebleCedido }).costeSinElSuelo =
      euros 280000 := by decide

/-- [RIRPF 14.2.a)] Del valor catastral se descuenta su propio suelo: 400.000 − 100.000 = 300.000
euros. -/
example :
    ({ costeDeAdquisicion := euros 300000, sueloEnElCoste := euros 20000,
       valorCatastral := euros 400000, valorCatastralDelSuelo := euros 100000,
       valorCatastralDeLaConstruccion := euros 300000 : InmuebleCedido }).valorCatastralSinElSuelo =
      euros 300000 := by decide

/-- [RIRPF 14.2.a)] La base es el mayor de los dos valores ya minorados en su propio suelo: 300.000
euros catastrales frente a 280.000 de coste. -/
example :
    ({ costeDeAdquisicion := euros 300000, sueloEnElCoste := euros 20000,
       valorCatastral := euros 400000, valorCatastralDelSuelo := euros 100000,
       valorCatastralDeLaConstruccion := euros 300000 : InmuebleCedido }).baseDeAmortizacion =
      euros 300000 := by decide

/-- [RIRPF 14.2.a)] Trampa de la doble deducción: si al valor catastral se le descontara el suelo del
coste (400.000 − 20.000) la base sería 380.000 euros y no los 300.000 que resulta de descontar a cada
magnitud su propio suelo. -/
example :
    ({ costeDeAdquisicion := euros 300000, sueloEnElCoste := euros 20000,
       valorCatastral := euros 400000, valorCatastralDelSuelo := euros 100000,
       valorCatastralDeLaConstruccion := euros 300000 : InmuebleCedido }).baseDeAmortizacion ≠
      euros 380000 := by decide

/-- [RIRPF 14.2.a)] La amortización del inmueble anterior es de 9.000 euros: el 3 por ciento de
300.000. -/
example :
    ({ costeDeAdquisicion := euros 300000, sueloEnElCoste := euros 20000,
       valorCatastral := euros 400000, valorCatastralDelSuelo := euros 100000,
       valorCatastralDeLaConstruccion := euros 300000 : InmuebleCedido }).amortizacion =
      euros 9000 := by decide

/-- [RIRPF 14.2.a)] Lectura descartada: descontar el suelo prorrateado del coste (30.000) también del
valor catastral daría 370.000 euros de base; el módulo compara 270.000 con 360.000 y toma 360.000. -/
example : inmuebleConSueloDesconocido.baseDeAmortizacion ≠ euros 370000 := by decide

/-- [RIRPF 14.2.a)] Lectura descartada: amortizar el valor catastral sin descontar suelo alguno daría
12.000 euros; el módulo amortiza 10.800 sobre 360.000. -/
example : inmuebleConSueloDesconocido.amortizacion ≠ euros 12000 := by decide

/-- [RIRPF 14.2.a), párrafo 2] Con el suelo del coste desconocido el prorrateo usa los valores
catastrales: 200.000 × 50.000 / 100.000 = 100.000 euros de suelo imputado al coste. -/
example :
    ({ inmuebleConSueloConocido with
        seConoceElValorDelSuelo := false, valorCatastralDelSuelo := euros 50000,
        valorCatastralDeLaConstruccion := euros 50000
      }).sueloProrrateado = euros 100000 := by decide

/-- [RIRPF 14.2.a)] Pero con el suelo conocido no se prorratea: se descuentan los 80.000 euros
declarados y no los 100.000 que saldrían del reparto catastral. -/
example :
    ({ inmuebleConSueloConocido with
        valorCatastralDelSuelo := euros 50000, valorCatastralDeLaConstruccion := euros 50000
      }).sueloDelCoste = euros 80000 := by decide

/-- [RIRPF 14.2.a)] La base del inmueble anterior es 120.000 euros (coste sin suelo) frente a los
50.000 del catastral sin suelo. -/
example :
    ({ inmuebleConSueloConocido with
        valorCatastralDelSuelo := euros 50000, valorCatastralDeLaConstruccion := euros 50000
      }).baseDeAmortizacion = euros 120000 := by decide

/-- [RIRPF 14.2.a), párrafo 2] Sin valores catastrales de suelo ni de construcción el prorrateo da
cero y no un reparto indeterminado: el suelo imputado al coste es nulo. -/
example :
    ({ inmuebleConSueloConocido with
        seConoceElValorDelSuelo := false, valorCatastral := 0,
        valorCatastralDelSuelo := 0, valorCatastralDeLaConstruccion := 0
      }).sueloProrrateado = 0 := by decide

/-- [RIRPF 14.2.a)] Sin valor catastral la base es el coste íntegro (200.000 euros) y la amortización
6.000 euros. -/
example :
    ({ inmuebleConSueloConocido with
        seConoceElValorDelSuelo := false, valorCatastral := 0,
        valorCatastralDelSuelo := 0, valorCatastralDeLaConstruccion := 0
      }).amortizacion = euros 6000 := by decide

/-- [RIRPF 14.2.a)] El porcentaje anual máximo de amortización del inmueble es el 3 por ciento. -/
example : porcentajeAmortizacionInmueble = 300 := by decide

/-- [RIRPF 14.2.b)] Amoblamiento cedido con el inmueble por 4.000 euros y coeficiente del 12,5 por
ciento: 500 euros de amortización anual. -/
example : amortizacionDeMobiliario (euros 4000) 1250 = euros 500 := by decide

/-- [RIRPF 14.3.a)] Un derecho de uso de 120.000 euros con diez años de duración se amortiza a razón
de 12.000 euros al año. -/
example : amortizacionDeDerechoConPlazo (euros 120000) 10 = euros 12000 := by decide

/-- [RIRPF 14.3.b)] El derecho de uso vitalicio de 120.000 euros se amortiza al 3 por ciento: 3.600
euros al año. -/
example : amortizacionDeDerechoVitalicio (euros 120000) = euros 3600 := by decide

/-- [RIRPF 14.3] La amortización del derecho se limita a los rendimientos íntegros del derecho: con
2.400 euros de rendimientos, la cuota de 12.000 se reduce a 2.400. -/
example : amortizacionDeDerecho (euros 120000) (euros 2400) (some 10) = euros 2400 := by decide

/-- [RIRPF 14.2.a)] El suelo del coste se descuenta solo de la magnitud del coste: la base es el mayor
entre el coste y el valor catastral minorados cada uno en su propio suelo, nunca una magnitud con dos
suelos descontados. -/
theorem el_suelo_del_coste_no_minora_el_catastral_ajeno (i : InmuebleCedido) :
    i.baseDeAmortizacion = maxCentimos (i.costeDeAdquisicion - i.sueloDelCoste)
      (i.valorCatastral - i.valorCatastralDelSuelo) := rfl

/-- [RIRPF 14.2.a)] La base nunca supera el mayor entre el coste y el valor catastral íntegros: la
doble deducción del suelo rompería esta cota y permitiría amortizar de menos, no de más. -/
theorem el_suelo_no_se_descuenta_dos_veces (i : InmuebleCedido) :
    i.baseDeAmortizacion ≤ maxCentimos i.costeDeAdquisicion i.valorCatastral := by
  unfold InmuebleCedido.baseDeAmortizacion InmuebleCedido.costeSinElSuelo
    InmuebleCedido.valorCatastralSinElSuelo
  exact maxCentimos_le (Nat.le_trans (Nat.sub_le _ _) (le_maxCentimos_izquierda _ _))
    (Nat.le_trans (Nat.sub_le _ _) (le_maxCentimos_derecha _ _))

/-- [RIRPF 14.2.a)] El suelo del coste no puede arrastrar la base por debajo del valor catastral ya
minorado en su propio suelo: el mayor de los dos valores nunca queda por debajo del segundo. -/
theorem la_base_no_baja_del_catastral_sin_suelo (i : InmuebleCedido) :
    i.valorCatastralSinElSuelo ≤ i.baseDeAmortizacion :=
  le_maxCentimos_derecha _ _

/-- [RIRPF 14.2.a), párrafo 2] Con el suelo del coste conocido no hay prorrateo que aplicar. -/
theorem con_el_suelo_conocido_no_se_prorratea (i : InmuebleCedido)
    (h : i.seConoceElValorDelSuelo = true) : i.sueloDelCoste = i.sueloEnElCoste := by
  unfold InmuebleCedido.sueloDelCoste
  simp [h]

/-- [RIRPF 14.2.a)] Sin coste ni valor catastral no hay base ni amortización: el 3 por ciento de cero
es cero. -/
theorem sin_valor_no_hay_amortizacion (i : InmuebleCedido) (hc : i.costeDeAdquisicion = 0)
    (hv : i.valorCatastral = 0) (hs : i.valorCatastralDelSuelo = 0) : i.amortizacion = 0 := by
  unfold InmuebleCedido.amortizacion InmuebleCedido.baseDeAmortizacion
    InmuebleCedido.costeSinElSuelo InmuebleCedido.valorCatastralSinElSuelo
    porcentajeAmortizacionInmueble
  simp [hc, hv, hs, aplicarPB, maxCentimos]

/-- [RIRPF 14.2.b)] La amortización del mobiliario cedido crece con el coeficiente que apruebe el
Ministro: nunca un coeficiente mayor amortiza menos. -/
theorem la_amortizacion_del_mobiliario_crece_con_el_coeficiente (coste : Centimos)
    (a b : PuntosBasicos) (h : a ≤ b) :
    amortizacionDeMobiliario coste a ≤ amortizacionDeMobiliario coste b := by
  unfold amortizacionDeMobiliario aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left coste h)

/-! ## Artículo 30.2.ª: provisiones deducibles y gastos de difícil justificación -/

/-- [RIRPF 30.2.ª] El 5 por ciento de un euro de rendimiento neto son cinco céntimos. -/
example : gastosDeDificilJustificacion (euros 1) = 5 := by decide

/-- [RIRPF 30.2.ª] Un céntimo de rendimiento no genera gasto de difícil justificación: el 5 por
ciento de 1 céntimo trunca a cero. -/
example : gastosDeDificilJustificacion 1 = 0 := by decide

/-- [RIRPF 30.2.ª] Con 39.999,99 euros de rendimiento el 5 por ciento da 1.999,99 euros, un céntimo
por debajo del tope, por la división entera truncada. -/
example : gastosDeDificilJustificacion (eurosC 39999 99) = 199999 := by decide

/-- [RIRPF 30.2.ª] Con 39.998 euros el 5 por ciento da 1.999,90 euros. -/
example : gastosDeDificilJustificacion (euros 39998) = eurosC 1999 90 := by decide

/-- [RIRPF 30.2.ª] Con 40.000 euros de rendimiento se alcanza exactamente el tope de 2.000 euros. -/
example : gastosDeDificilJustificacion (euros 40000) = euros 2000 := by decide

/-- [RIRPF 30.2.ª] Un céntimo más de rendimiento no eleva el gasto: el tope de 2.000 euros ya estaba
alcanzado. -/
example : gastosDeDificilJustificacion (eurosC 40000 1) = euros 2000 := by decide

/-- [RIRPF 30.2.ª] El gasto de difícil justificación es el 5 por ciento del rendimiento neto excluido
el propio concepto: 20.001 euros de base dan 1.000,05 euros. -/
example : gastosDeDificilJustificacion (euros 20001) = eurosC 1000 5 := by decide

/-- [RIRPF 30.2.ª] Optar por la reducción del art. 26.1 de la Ley excluye el 5 por ciento: con la
misma base de 20.000 euros el gasto es nulo. -/
example : gastosDeDificilJustificacion (euros 20000) true = 0 := by decide

/-- [RIRPF 30.2.ª] Rendimiento neto nulo: no hay gasto que deducir. -/
example : gastosDeDificilJustificacion 0 = 0 := by decide

/-- [RIRPF 30.1.ª] Amortización lineal de un elemento de 6.000 euros con seis años de vida útil:
1.000 euros al año. -/
example : amortizacionLineal (euros 6000) 6 = euros 1000 := by decide

/-- [RIRPF 30.1.ª] El mismo elemento con cuatro años de vida útil se amortiza a 1.500 euros al año. -/
example : amortizacionLineal (euros 6000) 4 = euros 1500 := by decide

/-- [RIRPF 30.2.ª] El gasto de difícil justificación nunca supera el rendimiento neto del que se
calcula, sea cual sea su cuantía. -/
theorem el_gasto_no_supera_el_rendimiento (r : Centimos) :
    gastosDeDificilJustificacion r false ≤ r := by
  unfold gastosDeDificilJustificacion
  simp
  refine Nat.le_trans (minCentimos_le_izquierda _ _) ?_
  unfold aplicarPB porcentajeGastosDificilJustificacion
  rw [Nat.mul_comm r 500]
  exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right r (by decide : 500 ≤ 10000))

/-! ## Artículo 41: exención por reinversión -/

/-- [RIRPF 41.1] El importe total obtenido es el valor de transmisión minorado en el principal del
préstamo pendiente: 100.000 − 30.000 = 70.000 euros. -/
example : importeTotalObtenido (euros 100000) (euros 30000) = euros 70000 := by decide

/-- [RIRPF 41.1] Si el principal pendiente supera el valor de transmisión, el importe total obtenido
se trunca en cero y no hay base sobre la que reinvertir. -/
example : importeTotalObtenido (euros 50000) (euros 60000) = 0 := by decide

/-- [RIRPF 41.4] Con 70.000 euros de importe total y 60.000 reinvertidos, la ganancia excluida es
20.000 × 60.000 / 70.000 = 17.142,85 euros. -/
example :
    ({ reinversionParcial with
        principalPendienteDeAmortizar := euros 30000, importeReinvertido := euros 60000
      }).gananciaExcluida = eurosC 17142 85 := by decide

/-- [RIRPF 41.1] La deuda pendiente reduce el importe que hay que reinvertir: con 30.000 euros de
principal vivo, 60.000 reinvertidos excluyen la ganancia íntegra de 20.000. -/
example :
    ({ reinversionParcial with
        principalPendienteDeAmortizar := euros 30000, importeReinvertido := euros 70000
      }).gananciaExcluida = euros 20000 := by decide

/-- [RIRPF 41.3] Dos años exactos desde la transmisión siguen dentro del plazo: 10 de marzo de 2020 a
10 de marzo de 2022. -/
example :
    ({ reinversionParcial with fechaDeLaReinversion := ⟨2022, 3, 10⟩ }).gananciaExcluida =
      euros 12000 := by decide

/-- [RIRPF 41.3] Un día después del plazo de dos años ya no hay exclusión: 11 de marzo de 2022. -/
example :
    ({ reinversionParcial with fechaDeLaReinversion := ⟨2022, 3, 11⟩ }).gananciaExcluida = 0 := by
  decide

/-- [RIRPF 41.3] El plazo corre también hacia atrás: la adquisición dos años antes de la transmisión,
el 10 de marzo de 2018, excluye la ganancia. -/
example :
    ({ reinversionParcial with fechaDeLaReinversion := ⟨2018, 3, 10⟩ }).gananciaExcluida =
      euros 12000 := by decide

/-- [RIRPF 41.3] Un día antes del límite anterior, 9 de marzo de 2018, ya está fuera del plazo de dos
años en ambos sentidos. -/
example :
    ({ reinversionParcial with fechaDeLaReinversion := ⟨2018, 3, 9⟩ }).gananciaExcluida = 0 := by
  decide

/-- [RIRPF 41.3] En la venta a plazos, cada plazo debe destinarse a la reinversión en el mismo
ejercicio en que se percibe: si no, la venta no cumple las condiciones y no se excluye nada. -/
example :
    ({ reinversionParcial with
        ventaAPlazos := true, cadaPlazoSeDestinaEnSuEjercicio := false
      }).gananciaExcluida = 0 := by decide

/-- [RIRPF 41.3] La venta a plazos cuyos plazos sí se destinan en su ejercicio vuelve a excluir los
12.000 euros. -/
example :
    ({ reinversionParcial with
        ventaAPlazos := true, cadaPlazoSeDestinaEnSuEjercicio := true
      }).gananciaExcluida = euros 12000 := by decide

/-- [RIRPF 41.3] La reinversión en otro ejercicio exige hacer constar la intención en la declaración
del ejercicio de la ganancia: sin esa constancia no se excluye nada. -/
example :
    ({ reinversionParcial with
        laReinversionEsEnOtroEjercicio := true, haceConstarLaIntencionDeReinvertir := false
      }).gananciaExcluida = 0 := by decide

/-- [RIRPF 41.4] Reinvertir la totalidad del importe obtenido excluye la ganancia íntegra: 20.000
euros. -/
example :
    ({ reinversionParcial with importeReinvertido := euros 100000 }).gananciaExcluida =
      euros 20000 := by decide

/-- [RIRPF 41.4] Sin reinvertir nada no se excluye nada, aunque se cumplan las demás condiciones. -/
example : ({ reinversionParcial with importeReinvertido := 0 }).gananciaExcluida = 0 := by decide

/-- [RIRPF 41.1.b)] El 25 por ciento del coste de las obras se mide sobre la base de comparación,
descontada la parte proporcional del suelo. Sin adquisición en los dos años anteriores la base es el
valor de mercado menos el suelo (100.000 euros) y 25.000 de obras no llegan al umbral. -/
example :
    esRehabilitacion (euros 25000)
      (baseDeComparacionDeLaRehabilitacion (euros 20000) none (euros 120000)) = false := by
  decide

/-- [RIRPF 41.1.b)] Un euro más de obras (25.001 sobre 100.000) ya es rehabilitación asimilada a la
adquisición de vivienda. -/
example :
    esRehabilitacion (euros 25001)
      (baseDeComparacionDeLaRehabilitacion (euros 20000) none (euros 120000)) = true := by
  decide

/-- [RIRPF 41.1.b)] Sin adquisición en los dos años anteriores al inicio de las obras la comparación
se hace con el valor de mercado, también descontado el suelo: 120.000 − 20.000 = 100.000 euros. -/
example : baseDeComparacionDeLaRehabilitacion (euros 20000) none (euros 120000) = euros 100000 := by
  decide

/-- [RIRPF 41.1.b)] Con adquisición en los dos años anteriores la base es el precio de adquisición sin
el suelo: 130.000 − 25.000 = 105.000 euros, y el valor de mercado no se usa. -/
example : baseDeComparacionDeLaRehabilitacion (euros 25000) (some (euros 130000)) (euros 400000) =
    euros 105000 := by decide

/-- [RIRPF 41.3] Doce meses exactos desde la transmisión siguen dentro del año para reinvertir en
entidades de nueva o reciente creación. -/
example :
    ({ reinversionEnEntidadNueva with fechaDeLaReinversion := ⟨2022, 2, 1⟩ }).gananciaExcluida =
      euros 12000 := by
  decide

/-- [RIRPF 41.3] Un día más de un año ya queda fuera del plazo de la reinversión en entidades de
nueva o reciente creación. -/
example :
    ({ reinversionEnEntidadNueva with fechaDeLaReinversion := ⟨2022, 2, 2⟩ }).gananciaExcluida =
      0 := by
  decide

/-- [RIRPF 41.2] Si las participaciones adquiridas no cumplen los números 2.º, 3.º y 5.º del art.
68.1 de la Ley, la reinversión no excluye ganancia alguna. -/
example :
    ({ reinversionEnEntidadNueva with
        accionesCumplenLosRequisitos := false }).gananciaExcluida = 0 := by
  decide

/-- [RIRPF 41.4] Reinvertir más nunca excluye menos: la parte proporcional de la ganancia crece con el
importe reinvertido. -/
theorem reinvertir_mas_nunca_excluye_menos (g t i1 i2 : Centimos) (h : i1 ≤ i2) :
    gananciaExcluidaProporcional g t i1 ≤ gananciaExcluidaProporcional g t i2 := by
  unfold gananciaExcluidaProporcional
  by_cases h0 : t = 0
  · simp [h0]
  · simp only [h0, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left g h)

/-- [RIRPF 41.4] Sin reinversión no hay ganancia excluida, cumplan o no las demás condiciones. -/
theorem sin_reinversion_no_hay_exclusion (r : ReinversionEnViviendaHabitual)
    (h : r.importeReinvertido = 0) : r.gananciaExcluida = 0 := by
  unfold ReinversionEnViviendaHabitual.gananciaExcluida gananciaExcluidaProporcional
  by_cases hc : r.condicionesCumplidas = true
  · by_cases h0 : r.importeTotal = 0
    · simp [hc, h0]
    · simp [hc, h0, h]
  · simp [hc]

/-- [RIRPF 41.1.b)] La rehabilitación se mide sobre el precio de adquisición ya minorado en el suelo:
la base de comparación nunca es el precio íntegro. -/
theorem la_rehabilitacion_se_mide_sin_el_suelo (suelo precio valorDeMercado : Centimos) :
    baseDeComparacionDeLaRehabilitacion suelo (some precio) valorDeMercado = precio - suelo := rfl

/-! ## Artículos 80.1 y 80.2: tipos fijos y reducción de Ceuta y Melilla -/

/-- [RIRPF 80.1.3.º] Los administradores de una entidad con cifra de negocios de 100.000 euros
exactos tributan al 35 por ciento: el umbral es estricto. -/
example : tipoDeAdministradores (euros 100000) = 3500 := by decide

/-- [RIRPF 80.1.3.º] Un céntimo menos de cifra de negocios rebaja el tipo al 19 por ciento. -/
example : tipoDeAdministradores (eurosC 99999 99) = 1900 := by decide

/-- [RIRPF 80.1.3.º] Medio año con 50.000 euros de cifra de negocios se eleva al año (100.000) y no
rebaja el tipo: 35 por ciento. -/
example : tipoDeAdministradores (euros 50000) 6 = 3500 := by decide

/-- [RIRPF 80.1.3.º] Medio año con 39.999,99 euros se anualiza en 79.999,98 y sí rebaja el tipo al 19
por ciento. -/
example : tipoDeAdministradores (eurosC 39999 99) 6 = 1900 := by decide

/-- [RIRPF 80.1.4.º] El tipo reducido del 7 por ciento exige rendimientos inferiores a 15.000 euros:
con 14.999 euros y más del 75 por ciento del total se aplica. -/
example : tipoDeObrasLiterarias (euros 14999) (euros 19998) = 700 := by decide

/-- [RIRPF 80.1.4.º] Con los mismos 14.999 euros pero representando menos del 75 por ciento del total
(14.999 sobre 19.999) vuelve el tipo general del 15 por ciento. -/
example : tipoDeObrasLiterarias (euros 14999) (euros 19999) = 1500 := by decide

/-- [RIRPF 80.1.4.º] El 75 por ciento de 12.000 euros son 9.000: esa parte exacta no llega al umbral
del tipo reducido. -/
example : representaMasDelPorcentaje (euros 9000) (euros 12000) 7500 = false := by decide

/-- [RIRPF 80.1.4.º] Un euro más (9.001 sobre 12.000) ya supera el 75 por ciento. -/
example : representaMasDelPorcentaje (euros 9001) (euros 12000) 7500 = true := by decide

/-- [RIRPF 80.2] La reducción del 60 por ciento se aplica al tipo realmente calculado: un 14,87 por
ciento queda en 5,94, sin redondeo al alza. -/
example : tipoConLaReduccionDeCeutaYMelilla 1487 true = 594 := by decide

/-- [RIRPF 80.2] Fuera de Ceuta y Melilla el tipo no se toca. -/
example : tipoConLaReduccionDeCeutaYMelilla 1487 false = 1487 := by decide

/-- [RIRPF 80.1.5.º] Los atrasos imputables a ejercicios anteriores soportan el tipo fijo del 15 por
ciento. -/
example : tipoFijoDeRetencion .atrasos = some 1500 := by decide

/-- [RIRPF 80.1.3.º] Los administradores de entidad reducida soportan el 19 por ciento fijo. -/
example : tipoFijoDeRetencion .administradoresDeEntidadReducida = some 1900 := by decide

/-! ## Artículos 81 y 82: límite excluyente y procedimiento general -/

/-- [RIRPF 81.2] Con pensión y subsidio de desempleo a la vez el límite sube 1.200 euros y no 1.800:
los incrementos del art. 81.2 no se acumulan, a diferencia de los del art. 83.3.e). -/
example : limiteExcluyenteConIncrementos .otras 0 true true = some (euros 17076) := by decide

/-- [RIRPF 81.2] Si los incrementos se acumularan, el límite de la situación 3.ª subiría a 17.676
euros. -/
example :
    limiteExcluyenteConIncrementos .otras 0 true true { incrementosDel81SeAcumulan := true } =
      some (euros 17676) := by decide

/-- [RIRPF 81.1] Con 15.876 euros exactos, el límite de la situación 3.ª sin hijos, no procede
retener. -/
example : procedeRetener .general .ordinaria .otras 0 false false (euros 15876) = false := by
  decide

/-- [RIRPF 81.1] Un euro más de retribución supera el límite y obliga a retener. -/
example : procedeRetener .general .ordinaria .otras 0 false false (euros 15877) = true := by decide

/-- [RIRPF 81.2] Con subsidio de desempleo el límite sube a 17.076 euros: esa misma cuantía ya no
obliga a retener. -/
example : procedeRetener .general .ordinaria .otras 0 false true (euros 17076) = false := by
  decide

/-- [RIRPF 81.2] Un euro por encima de los 17.076 vuelve a obligar a retener. -/
example : procedeRetener .general .ordinaria .otras 0 false true (euros 17077) = true := by decide

/-- [RIRPF 81.3] El límite excluyente no se aplica a las relaciones laborales especiales de artistas,
que tienen tipo mínimo propio del art. 86.2: 100 euros de retribución ya obligan a retener. -/
example : procedeRetener .general .especialDeArtistas .otras 0 false false (euros 100) = true := by
  decide

/-- [RIRPF 81.3] Cuatro mil euros por un curso no quedan cubiertos por el límite: el tipo fijo del 15
por ciento obliga a retener. -/
example : procedeRetener .cursosYConferencias .ordinaria .otras 0 false false (euros 4000) = true := by
  decide

/-- [RIRPF 81.1] La situación 1.ª sin descendientes no tiene límite en el cuadro: procede retener
cualquier cuantía, incluso cero. -/
example :
    procedeRetener .general .ordinaria .solteroViudoDivorciadoOSeparado 0 false false 0 = true := by
  decide

/-- [RIRPF 81.3] El límite no se aplica cuando corresponden los tipos mínimos del art. 86.2, como la
relación laboral especial de carácter dependiente. -/
example :
    seAplicaElLimiteExcluyente .general .otrasEspecialesDeCaracterDependiente = false := by decide

/-- [RIRPF 81.3] Los penados en instituciones penitenciarias no tienen tipo mínimo del art. 86.2, de
modo que su límite excluyente sí se aplica. -/
example : seAplicaElLimiteExcluyente .general .penadosEnInstitucionesPenitenciarias = true := by
  decide

/-- [RIRPF 85.1.1.º] La escala de retención es continua en los escalones: un euro más sobre los 12.450
euros añade el 24 por ciento de cien céntimos, 24 céntimos. -/
example : cuotaSegunLaEscalaDeRetencion (euros 12451) = eurosC 2365 74 := by decide

/-- [RIRPF 85.1.2.º] Con base de 21.000 euros y mínimo de 5.550 la cuota de retención es 3.411
euros. -/
example : cuotaDeRetencion (euros 21000) (euros 5550) = eurosC 3411 0 := by decide

/-- [RIRPF 85.1.2.º] Cuando el mínimo iguala la base la cuota de retención es cero. -/
example : cuotaDeRetencion (euros 20000) (euros 20000) = 0 := by decide

/-- [RIRPF 85.2] Con anualidades por alimentos de 6.000 euros la escala se aplica por separado y la
cuota es 5.074,80 euros. -/
example :
    cuotaDeRetencionConAnualidades (euros 30000) (euros 5550) (euros 6000) = eurosC 5074 80 := by
  decide

/-- [RIRPF 85.2] Si las anualidades igualan la base se aplica el procedimiento general. -/
example :
    cuotaDeRetencionConAnualidades (euros 30000) (euros 5550) (euros 30000) =
      cuotaDeRetencion (euros 30000) (euros 5550) := by decide

/-! ## Artículos 83, 84 y 85: base, reducciones y cuota -/

/-- [RIRPF 83.3.d).1.º] Hasta 14.852 euros de rendimiento neto la reducción por rendimientos del
trabajo es la máxima: 7.302 euros. -/
example : reduccionPorRendimientosDelTrabajo (euros 14852) = euros 7302 := by decide

/-- [RIRPF 83.3.d).2.º] Un euro de exceso sobre 14.852 minora la reducción en 1,75 euros: 7.300,25
euros. -/
example : reduccionPorRendimientosDelTrabajo (euros 14853) = eurosC 7300 25 := by decide

/-- [RIRPF 83.3.d).2.º] En el umbral intermedio de 17.673,52 euros la reducción todavía es 2.364,34
euros: el límite queda dentro. -/
example : reduccionPorRendimientosDelTrabajo (eurosC 17673 52) = eurosC 2364 34 := by decide

/-- [RIRPF 83.3.d).3.º] Un céntimo más de rendimiento ya minora la reducción del tercer tramo: 2.364,33
euros. -/
example : reduccionPorRendimientosDelTrabajo (eurosC 17673 53) = eurosC 2364 33 := by decide

/-- [RIRPF 83.3.d).3.º] En el último céntimo antes del umbral superior (19.747,49 euros) la reducción
queda en dos céntimos de euro. -/
example : reduccionPorRendimientosDelTrabajo (eurosC 19747 49) = 2 := by decide

/-- [RIRPF 83.3.d)] En 19.747,50 euros de rendimiento neto la reducción es nula: el umbral superior
queda fuera. -/
example : reduccionPorRendimientosDelTrabajo (eurosC 19747 50) = 0 := by decide

/-- [RIRPF 84.2.º] El mínimo por descendientes se computa por mitad cuando no hay derecho exclusivo:
4.800 euros de mínimo familiar se reducen a 2.400 para el tipo. -/
example : minimoPorDescendientesParaElTipo (euros 4800) false = euros 2400 := by decide

/-- [RIRPF 84.1.º] La circunstancia del art. 61.2.ª de la Ley no se computa: el mínimo para el tipo no
cambia por declararla. -/
example :
    (MinimoParaElTipo.mk (euros 10350) (euros 4800) false true).paraElTipo =
      (MinimoParaElTipo.mk (euros 10350) (euros 4800) false false).paraElTipo := by decide

/-- [RIRPF 85.3.a)] Hasta 18.004 euros de retribuciones de la relación laboral la minoración de la
cuota es la máxima: 1.033,58 euros. -/
example : reduccionDel85Tres (euros 18004) = eurosC 1033 58 := by decide

/-- [RIRPF 85.3] Un euro por encima de 18.004 minora la reducción en 0,20 euros: 1.033,38. -/
example : reduccionDel85Tres (euros 18005) = eurosC 1033 38 := by decide

/-- [RIRPF 85.3.b)] En el último céntimo del tramo (23.171,88 euros) la minoración es de un céntimo de
euro. -/
example : reduccionDel85Tres (eurosC 23171 88) = 1 := by decide

/-- [RIRPF 85.3.b)] Con 23.172 euros la minoración desaparece. -/
example : reduccionDel85Tres (euros 23172) = 0 := by decide

/-- [RIRPF 85.3] La minoración se prorratea por el peso de las retribuciones de la relación laboral:
1.033,58 × 18.004 / 30.000 = 620,28 euros. -/
example : minoracionDel85Tres (euros 18004) (euros 30000) = eurosC 620 28 := by decide

/-- [RIRPF 85.4] El precepto limita la cuota cuando la cuantía total de retribución es «no superior a
35.200 euros anuales», de modo que en esa cuantía exacta el límite del 43 por ciento todavía se
aplica: la cuota de 20.000 euros se rebaja a 8.309,32. -/
example : cuotaConElLimiteDel85Cuatro (euros 20000) (euros 35200) (euros 15876) = eurosC 8309 32 := by
  decide

/-- [RIRPF 85.4] Un euro por encima de los 35.200 ya queda fuera del supuesto «no superior a»: la
cuota de 20.000 euros se mantiene íntegra, sin el límite del 43 por ciento. -/
example : cuotaConElLimiteDel85Cuatro (euros 20000) (euros 35201) (euros 15876) = euros 20000 := by
  decide

/-- [RIRPF 85.4] El límite del 43 por ciento de 30.000 − 15.876 es 6.073,32 euros. -/
example : limiteDel85Cuatro (euros 30000) (euros 15876) = eurosC 6073 32 := by decide

/-! ## Artículos 86 a 89: tipo, regularización, comunicaciones y procedimiento especial -/

/-- [RIRPF 86.1] El tipo de retención es la cuota entre la cuantía total, en puntos básicos: 1.500
sobre 10.000 es el 15 por ciento. -/
example : tipoDeRetencion (euros 1500) (euros 10000) = 1500 := by decide

/-- [RIRPF 86.1, párrafo 3] El precepto exige que la cuantía total «sea inferior a 33.007,2 euros»: en
esa cuantía exacta no se reduce el tipo por vivienda habitual y se mantiene el 14,87 por ciento. -/
example : tipoConLaReduccionPorViviendaHabitual 1487 true (eurosC 33007 20) = 1487 := by decide

/-- [RIRPF 86.1, párrafo 3] Un céntimo por debajo de 33.007,20 euros sí reduce el tipo en dos enteros:
12,87 por ciento. -/
example : tipoConLaReduccionPorViviendaHabitual 1487 true (eurosC 33007 19) = 1287 := by decide

/-- [RIRPF 86.1, párrafo 3] Sin la comunicación del contribuyente el tipo no se reduce, por debajo del
umbral que sea. -/
example : tipoConLaReduccionPorViviendaHabitual 1487 false (euros 21000) = 1487 := by decide

/-- [RIRPF 86.2] Los contratos de duración inferior al año tienen un tipo mínimo del 2 por ciento, que
en Ceuta y Melilla baja al 0,8. -/
example : tipoMinimoDeRetencion .duracionInferiorAlAnio true = 80 := by decide

/-- [RIRPF 86.2] El tipo mínimo eleva el tipo calculado: un 1 por ciento no se aplica a una relación
laboral especial de carácter dependiente, que retiene al menos el 15. -/
example : tipoConElMinimo 100 .otrasEspecialesDeCaracterDependiente false = 1500 := by decide

/-- [RIRPF 86.2] En Ceuta y Melilla el mínimo de las relaciones especiales de carácter dependiente es
el 6 por ciento. -/
example : tipoConElMinimo 100 .otrasEspecialesDeCaracterDependiente true = 600 := by decide

/-- [RIRPF 86.2] Los penados en instituciones penitenciarias no tienen tipo mínimo: el tipo calculado
se aplica tal cual. -/
example : tipoConElMinimo 100 .penadosEnInstitucionesPenitenciarias false = 100 := by decide

/-- [RIRPF 87.3.c)] Nuevo tipo de regularización: (10.000 − 2.000) × 10.000 / 30.000 = 2.666 puntos
básicos. -/
example :
    ({ regularizacionDeUnTrabajador with
        nuevaCuota := euros 10000, retencionesPracticadas := euros 2000,
        retribucionesQueRestan := euros 30000 }).nuevoTipo = 2666 := by decide

/-- [RIRPF 87.3.b)] Si lo ya retenido supera la nueva cuota, el nuevo tipo es cero y no negativo. -/
example :
    ({ regularizacionDeUnTrabajador with
        nuevaCuota := euros 1000, retencionesPracticadas := euros 2000 }).nuevoTipo = 0 := by
  decide

/-- [RIRPF 87.5] En Ceuta y Melilla el nuevo tipo de regularización no pasa del 19 por ciento. -/
example :
    ({ regularizacionDeUnTrabajador with
        nuevaCuota := euros 50000, retencionesPracticadas := 0,
        retribucionesQueRestan := euros 10000, enCeutaYMelilla := true }).nuevoTipo = 1900 := by
  decide

/-- [RIRPF 87.2] Las once causas del apartado 2 obligan a regularizar el tipo: la variación de los
ascendientes es la décima y está en la lista. -/
example : esCausaDeRegularizacion .variacionDeLosAscendientes = true := by decide

/-- [RIRPF 88.3] Una comunicación que llega el décimo día y con cinco días de antelación a la nómina
surte efecto. -/
example : comunicacionSurteEfecto 10 5 = true := by decide

/-- [RIRPF 88.4] La comunicación del undécimo día ya no surte efecto: el plazo es de diez días. -/
example : comunicacionSurteEfecto 11 5 = false := by decide

/-- [RIRPF 88.3] Con cuatro días de antelación a la nómina tampoco surte efecto, aunque la variación se
comunique el mismo día. -/
example : comunicacionSurteEfecto 0 4 = false := by decide

/-- [RIRPF 88.5] El contribuyente puede solicitar un tipo superior al que resulta del procedimiento si
lo hace con cinco días de antelación. -/
example : solicitudDeTipoDeRetencionSuperior 1487 2000 5 = true := by decide

/-- [RIRPF 88.1] Las cantidades destinadas a la construcción o ampliación de la vivienda nunca permiten
comunicar la reducción por vivienda habitual, aunque la cuantía sea pequeña. -/
example : puedeComunicarLaViviendaHabitual (euros 20000) false true = false := by decide

/-- [RIRPF 88.1] Con varios pagadores la comunicación exige que la cuantía total quede por debajo de
33.007,20 euros: 33.008 euros la impiden. -/
example : puedeComunicarLaViviendaHabitual (euros 33008) true false = false := by decide

/-- [RIRPF 89.A.1] Las prestaciones pasivas de 22.000 euros íntegros anuales exactos reúnen el
requisito del procedimiento especial: el umbral es inclusivo. -/
example : (PrestacionPasiva.mk true (euros 22000) 2 true).reuneLosRequisitos = true := by decide

/-- [RIRPF 89.A.1] Un euro más de prestación deja fuera del procedimiento especial. -/
example : (PrestacionPasiva.mk true (euros 22001) 2 true).reuneLosRequisitos = false := by decide

/-- [RIRPF 89.A.1] Con un solo pagador no hay procedimiento especial: la comunicación de retenciones
exige más de uno. -/
example : (PrestacionPasiva.mk true (euros 20000) 1 true).reuneLosRequisitos = false := by decide

/-- [RIRPF 89.A.2.a)] La solicitud presentada en febrero está en plazo. -/
example : (PrestacionPasiva.mk true (euros 20000) 2 true).solicitudEnPlazo 2 = true := by decide

/-- [RIRPF 89.A.2.a)] La solicitud presentada en marzo ya está fuera de plazo. -/
example : (PrestacionPasiva.mk true (euros 20000) 2 true).solicitudEnPlazo 3 = false := by decide

/-- [RIRPF 89.A.2.b)] El traslado de las comunicaciones a los pagadores cabe hasta el 30 de abril
incluido. -/
example : trasladoDentroDelPlazo 4 30 = true := by decide

/-- [RIRPF 89.A.2.b)] El 31 de abril, fecha imposible pero que el módulo admite como día del mes, queda
fuera del plazo. -/
example : trasladoDentroDelPlazo 4 31 = false := by decide

/-- [RIRPF 89.A.2.c)] Tipo sobre las prestaciones pendientes: (3.000 − 2.000) × 10.000 / 4.000 = 2.500
puntos básicos. -/
example :
    tipoSobreLasPrestacionesPendientes (euros 3000) (euros 2000) (euros 4000) = 2500 := by decide

/-- [RIRPF 89.A.4.b)] Una diferencia de 300 euros exactos no es relevante: la tolerancia es inclusiva. -/
example : existeDiferenciaRelevante (euros 10000) (euros 10300) = false := by decide

/-- [RIRPF 89.A.4.b)] Un céntimo por encima de los 300 euros ya es diferencia relevante. -/
example : existeDiferenciaRelevante (euros 10000) (eurosC 10300 1) = true := by decide

/-- [RIRPF 89.B.1] Con 183 días de permanencia previsible no nace la condición de contribuyente: el
precepto exige más de 183. -/
example : permanenciaPrevisibleSuficiente 183 = false := by decide

/-- [RIRPF 89.B.1] Con 184 días ya se cumple la permanencia previsible. -/
example : permanenciaPrevisibleSuficiente 184 = true := by decide

/-- [RIRPF 80.1] Los tipos fijos del art. 80.1.3.º a 5.º no admiten el límite excluyente del art. 81:
la clase de relación laboral es indiferente para ellos. -/
theorem los_tipos_fijos_no_admiten_el_limite_excluyente (clase : ClaseDeRetencion)
    (relacion : ClaseDeRelacionLaboral) (h : tipoFijoDeRetencion clase ≠ none) :
    seAplicaElLimiteExcluyente clase relacion = false := by
  unfold seAplicaElLimiteExcluyente
  cases hf : tipoFijoDeRetencion clase with
  | some v => rfl
  | none => exact absurd hf h

/-- [RIRPF 81.1] [RIRPF 81.3] Cuando el límite excluyente no se aplica, procede retener sea cual sea
la cuantía de los rendimientos, incluso cero euros. -/
theorem sin_limite_excluyente_siempre_se_retiene (clase : ClaseDeRetencion)
    (relacion : ClaseDeRelacionLaboral) (s : SituacionFamiliar) (hijos : Nat)
    (pension desempleo : Bool) (cuantia : Centimos) (c : Criterios)
    (h : seAplicaElLimiteExcluyente clase relacion = false) :
    procedeRetener clase relacion s hijos pension desempleo cuantia c = true := by
  unfold procedeRetener
  simp [h]

/-- [RIRPF 86.2] Los tipos mínimos de Ceuta y Melilla son exactamente el 40 por ciento de los del
territorio común, en todas las clases de relación laboral. -/
theorem el_minimo_de_ceuta_es_el_cuarenta_por_ciento (clase : ClaseDeRelacionLaboral) :
    tipoMinimoDeRetencion clase true * 10000 = 4000 * tipoMinimoDeRetencion clase false := by
  cases clase <;> decide

/-- [RIRPF 87.5] Con todos los rendimientos obtenidos en Ceuta o Melilla, el nuevo tipo de
regularización nunca supera el 19 por ciento. -/
theorem el_tipo_regularizado_en_ceuta_no_pasa_del_diecinueve (r : RegularizacionDelTipo)
    (h : r.enCeutaYMelilla = true) : r.nuevoTipo ≤ 1900 := by
  unfold RegularizacionDelTipo.nuevoTipo
  split
  · exact Nat.zero_le _
  · refine Nat.le_trans (minCentimos_le_derecha _ _) ?_
    unfold RegularizacionDelTipo.porcentajeMaximo
      porcentajeMaximoTrasLaRegularizacionEnCeutaYMelilla
    simp [h]

/-- [RIRPF 88.3] Sin los cinco días de antelación a la confección de la nómina, la comunicación no
surte efecto por pronto que llegue. -/
theorem sin_cinco_dias_de_antelacion_no_surte_efecto (diasDesdeLaVariacion diasHastaLaNomina : Nat)
    (h : diasHastaLaNomina < diasDeAntelacionANominas) :
    comunicacionSurteEfecto diasDesdeLaVariacion diasHastaLaNomina = false := by
  have hq : decide (diasDeAntelacionANominas ≤ diasHastaLaNomina) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_le.mpr h
  unfold comunicacionSurteEfecto
  rw [hq]
  simp

/-- [RIRPF 89.A.4.b)] Una diferencia de exactamente 300 euros anuales, en cualquier sentido y sobre
cualquier importe, no es diferencia relevante. -/
theorem la_tolerancia_no_es_diferencia_relevante (importe : Centimos) :
    existeDiferenciaRelevante importe (importe + 30000) = false := by
  unfold existeDiferenciaRelevante
  have hd : diferenciaAbsoluta importe (importe + 30000) = 30000 := by
    show maxCentimos (importe - (importe + 30000)) ((importe + 30000) - importe) = 30000
    rw [Nat.sub_eq_zero_of_le (Nat.le_add_right importe 30000), Nat.add_sub_cancel_left]
    exact Nat.max_eq_right (Nat.zero_le 30000)
  simp only [toleranciaDeLasPrestaciones, euros, Nat.reduceMul]
  rw [hd]
  decide

/-- [RIRPF 89.A.1] El procedimiento especial exige más de un pagador: con uno solo no se reúnen los
requisitos. -/
theorem el_procedimiento_especial_exige_varios_pagadores (p : PrestacionPasiva)
    (h : p.numeroDePagadores ≤ 1) : p.reuneLosRequisitos = false := by
  unfold PrestacionPasiva.reuneLosRequisitos
  simp [Nat.not_lt.mpr h]

/-- [RIRPF 86.1, párrafo 3] El umbral de 33.007,20 euros es estricto: en él mismo no se reduce el tipo
en dos enteros. -/
theorem el_umbral_de_la_vivienda_es_estricto (tipo : PuntosBasicos) :
    tipoConLaReduccionPorViviendaHabitual tipo true umbralDeLaReduccionPorViviendaHabitual = tipo := by
  unfold tipoConLaReduccionPorViviendaHabitual umbralDeLaReduccionPorViviendaHabitual
  simp

/-- [RIRPF 85.1.2.º] La cuota de retención nunca supera la escala aplicada a la base: la minoración
del mínimo solo resta. -/
theorem la_cuota_no_supera_la_escala_de_la_base (base minimo : Centimos) :
    cuotaDeRetencion base minimo ≤ cuotaSegunLaEscalaDeRetencion base := by
  unfold cuotaDeRetencion restarSinNegativo
  exact Nat.sub_le _ _

end LeyEspanola.Pruebas.AdversarialesRIRPF
