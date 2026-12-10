import LeyEspanola.IS

/-!
# Pruebas adversariales del Impuesto sobre Sociedades (Ley 27/2014)

Casos límite, trampas jurídicas y propiedades de seguridad sobre los ocho módulos sustantivos de
`LeyEspanola/IS/`. Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2014-12328`,
consolidado a 21/11/2026), no contra los `example` del módulo probado: se busca la frontera exacta
—la entidad que queda justo dentro del beneficio y la que queda justo fuera— y la propiedad que
debe valer para todo dato (la cuota que nunca baja por la tributación mínima, el límite de gastos
financieros que rige para todo beneficio operativo, el exceso de recuperación del coste del leasing
que se arrastra sin perderse).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.IS.Tipos`.

Criterio de las fronteras: la Ley usa «más de la mitad», «no exceda», «inferior a», «a partir de»,
«al menos»; el límite queda dentro del efecto cuando el texto dice «al menos», «igual o superior»,
«a partir de» o «no exceda» y fuera cuando dice «más de», «inferior a» o «supere». Cada caso lleva
en el comentario la lectura que aplica.

Los nombres se citan cualificados por módulo
(`HechoImponibleYContribuyentes.entidadPatrimonial`) porque los ocho módulos declaran sus propios
`Criterios`, que no son el mismo tipo, y porque el nombre `entidadPatrimonial` existe a la vez en
`HechoImponibleYContribuyentes` (art. 5.2) y en `RegimenesEspecialesEmpresas` (art. 101.1).

Cobertura: comprobaciones `example ... := by decide` y teoremas de regresión en 8 bloques, uno por
módulo:

1. `HechoImponibleYContribuyentes` (arts. 1–9): el arrendamiento sin persona empleada que se salva
   por la del grupo del art. 42 del Código de Comercio (5.1, párrafo 3.º), la entidad patrimonial
   con la mitad exacta y con un céntimo más (5.2), y la participación del 10 % con medios
   materiales y personales que la letra d) saca del cómputo.
2. `BaseImponibleYGastos` (arts. 10–16): imputación temporal con desfase contable (11.3), los seis
   meses del deterioro de créditos (13.1.a) con sus dos lecturas, el 1 % de atenciones a clientes
   (15.e), las letras k), l), m) y n) que solo excluyen cuando concurre su supuesto, y el límite del
   30 % del beneficio operativo con suelo —no suma— de un millón (16.1), con la exclusión de los
   dividendos de la participación financiada con deuda del 15.h).
3. `ValoracionYExencionParticipaciones` (arts. 17–22): la exención del 95 % con el 5 % y el año de
   posesión (21.1.a), el tipo nominal del 10 % frente al convenio con cláusula de intercambio
   (21.1.b), el prorrateo del apartado 3.b) y las causas de no aplicación del 21.9, con el impuesto
   de salida del art. 19 en quintas partes.
4. `ReduccionesYCompensacionBIN` (arts. 23–28 y DA 15.ª): el coeficiente de nexo del patent box
   (23.1) y su tope del 60 %, los cuatro tramos de la reserva de capitalización de la Ley 7/2024
   (20 / 23 / 26,5 / 30 %) con el tope del 20 % —25 % en microempresa— y el 50 y el 25 % de la
   DA 15.ª sobre la compensación de bases negativas, con el suelo del millón y la prohibición del
   art. 26.4.
5. `TiposCuotaYDeducciones` (arts. 29–41, DT 44.ª y DA 14.ª): la escala de la microempresa de 2025,
   2026 y 2027, el 24→20 % de la reducida dimensión de la DT 44.ª, la tributación mínima del 15 %
   (30 bis) y los supuestos que la excluyen, la bonificación del 60 % de Ceuta y Melilla, el límite
   conjunto del 25 % elevado al 50 % (39.1) y los pagos fraccionados del 18 % y del cinco séptimos
   con el mínimo de la DA 14.ª.
6. `RegimenesEspecialesEmpresas` (arts. 42–54 y 101–117): las ocho viviendas y la bonificación del
   40 % (48 y 49), el umbral estricto de los 10 millones y la prórroga de tres años (101), la
   reserva de nivelación del 10 % con tope de un millón (105), la duración mínima y el triple del
   coeficiente del leasing (106), las rentas exentas del art. 110 y la obligación de declarar del
   124.3 con sus dos umbrales.
7. `ConsolidacionYReestructuracion` (arts. 55–100 y DA 19.ª): el 75 % —70 % en cotizada— con la
   mayoría estricta de votos y el establecimiento permanente no situado en paraíso (58.2), la
   limitación del 50 % de las bases individuales negativas de la DA 19.ª en 2023-2025 con la
   salvedad de las fundaciones, la cláusula antiabuso con motivos económicos válidos (89.2), la
   pérdida de residencia del socio (81.3) y la transparencia fiscal internacional (100).
8. `GestionYRetenciones` (arts. 118–136 y DA 13.ª): los 25 días naturales siguientes a los seis
   meses (124.1), con el período que concluye el 29 de febrero, el 19 % de retención general con su
   mitad en Ceuta y Melilla (128.6) y la conversión de activos por impuesto diferido del art. 130.
-/

namespace LeyEspanola.Pruebas.AdversarialesIS

open LeyEspanola.IS

/-! ## 1. Hecho imponible y contribuyentes (arts. 1-9) -/

/-- [LIS 2.1] El territorio común entra en el ámbito sin más requisitos. -/
example : HechoImponibleYContribuyentes.enElAmbitoDelImpuesto .territorioComun = true := by decide

/-- [LIS 2.1] El Territorio Histórico del País Vasco está dentro del ámbito del apartado 1, aunque el
apartado 2 remita al concierto económico. -/
example :
    HechoImponibleYContribuyentes.enElAmbitoDelImpuesto .territorioHistoricoDelPaisVasco = true := by
  decide

/-- [LIS 2.2] La Comunidad Foral de Navarra tiene régimen foral y, por la salvedad del apartado 2, no
se le aplica esta Ley directamente. -/
example : HechoImponibleYContribuyentes.tieneRegimenForal .comunidadForalDeNavarra = true := by decide

/-- [LIS 2.1 y 2.2] El territorio común no tiene régimen foral: la Ley se le aplica directamente. -/
example : HechoImponibleYContribuyentes.aplicacionDirectaDeLaLey .territorioComun = true := by decide

/-- [LIS 2.2] En el Territorio Histórico la Ley no se aplica directamente: rige el concierto. -/
example :
    HechoImponibleYContribuyentes.aplicacionDirectaDeLaLey .territorioHistoricoDelPaisVasco =
      false := by decide

/-- [LIS 2.1, párrafo 2.º] La zona adyacente exige los tres requisitos: falta el reconocimiento del
derecho internacional y no hay ámbito. -/
example :
    HechoImponibleYContribuyentes.enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales
      { reconocidaPorElDerechoInternacional := false } = false := by decide

/-- [LIS 2.1, párrafo 2.º] Con los tres requisitos, la zona adyacente está en el ámbito. -/
example :
    HechoImponibleYContribuyentes.enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales =
      true := by decide

/-- [LIS 3] Un tratado que no ha pasado a formar parte del ordenamiento interno no desplaza la Ley. -/
example :
    HechoImponibleYContribuyentes.normaQuePrevalece
      { haPasadoAFormarParteDelOrdenamientoInterno := false } = .leyDelImpuesto := by decide

/-- [LIS 3] El tratado incorporado y que regula la materia prevalece sobre la Ley. -/
example : HechoImponibleYContribuyentes.normaQuePrevalece {} = .tratadoOConvenioInternacional := by
  decide

/-- [LIS 4.1] Una renta negativa realiza el hecho imponible: el artículo grava la obtención de renta,
cualquiera que sea su signo. -/
example : HechoImponibleYContribuyentes.hayHechoImponible true { importe := -euros 500 } = true := by
  decide

/-- [LIS 4.1] Sin la condición de contribuyente no hay hecho imponible. -/
example : HechoImponibleYContribuyentes.hayHechoImponible false {} = false := by decide

/-- [LIS 4.2, párrafo 2.º] La transparencia fiscal internacional no imputa rentas negativas: con un
saldo de -300 € en la no residente se imputa cero. -/
example :
    HechoImponibleYContribuyentes.rentaImputable .transparenciaFiscalInternacional 0
      (-euros 300) = 0 := by decide

/-- [LIS 4.2, párrafo 1.º] La agrupación de interés económico sí imputa los saldos negativos. -/
example :
    HechoImponibleYContribuyentes.rentaImputable .agrupacionDeInteresEconomico (-euros 300) 0 =
      -euros 300 := by decide

/-- [LIS 5.1, párrafo 2.º] El arrendamiento de inmuebles sin persona empleada con contrato laboral y
jornada completa no es actividad económica. -/
example :
    HechoImponibleYContribuyentes.Actividad.esActividadEconomica
      HechoImponibleYContribuyentes.arrendamientoSinEmpleados = false := by decide

/-- [LIS 5.1, párrafo 2.º] Con una persona empleada a jornada completa sí lo es. -/
example :
    HechoImponibleYContribuyentes.Actividad.esActividadEconomica
      HechoImponibleYContribuyentes.arrendamientoConUnEmpleado = true := by decide

/-- [LIS 5.1, párrafo 3.º] La entidad que no emplea a nadie realiza actividad económica porque la
persona empleada del grupo del art. 42 del Código de Comercio computa. -/
example :
    HechoImponibleYContribuyentes.esActividadEconomicaEnElGrupo
      HechoImponibleYContribuyentes.arrendamientoSinEmpleados
      HechoImponibleYContribuyentes.grupoConUnaPersonaEmpleada = true := by decide

/-- [LIS 5.1, párrafos 2.º y 3.º] Con la otra lectura, que exige que la persona empleada sea de la
propia arrendadora, el mismo arrendamiento no es actividad económica. -/
example :
    HechoImponibleYContribuyentes.esActividadEconomicaEnElGrupo
      HechoImponibleYContribuyentes.arrendamientoSinEmpleados
      HechoImponibleYContribuyentes.grupoConUnaPersonaEmpleada
      { personaEmpleadaDelGrupoCuenta := false } = false := by decide

/-- [LIS 5.1, párrafo 3.º] Fuera de un grupo, el arrendamiento sin empleados sigue sin ser actividad
económica. -/
example :
    HechoImponibleYContribuyentes.esActividadEconomicaEnElGrupo
      HechoImponibleYContribuyentes.arrendamientoSinEmpleados {} = false := by decide

/-- [LIS 5.1, párrafo 3.º] Basta con que otra sociedad del grupo realice actividad económica. -/
example :
    HechoImponibleYContribuyentes.esActividadEconomicaEnElGrupo {}
      HechoImponibleYContribuyentes.grupoConOtraSociedadQueActua = true := by decide

/-- [LIS 5.2] Con la mitad exacta del activo en elementos no afectos, la entidad no es patrimonial. -/
example :
    HechoImponibleYContribuyentes.entidadPatrimonial
      (HechoImponibleYContribuyentes.ejercicioDe
        [HechoImponibleYContribuyentes.balanceDe
          [HechoImponibleYContribuyentes.elementoNoAfecto (euros 50),
            HechoImponibleYContribuyentes.elementoAfecto (euros 50)]]) = false := by decide

/-- [LIS 5.2] Con un céntimo más que la mitad, sí es patrimonial. -/
example :
    HechoImponibleYContribuyentes.entidadPatrimonial
      (HechoImponibleYContribuyentes.ejercicioDe
        [HechoImponibleYContribuyentes.balanceDe
          [HechoImponibleYContribuyentes.elementoNoAfecto (eurosC 50 1),
            HechoImponibleYContribuyentes.elementoAfecto (eurosC 49 99)]]) = true := by decide

/-- [LIS 5.2] Una entidad sin balances no es patrimonial: no hay mitad que superar. -/
example :
    HechoImponibleYContribuyentes.entidadPatrimonial
      (HechoImponibleYContribuyentes.ejercicioDe []) = false := by decide

/-- [LIS 5.2, párrafo 2.º] La media de los balances trimestrales se trunca al céntimo: 100, 100 y 101
euros dan 100,33 euros. -/
example :
    HechoImponibleYContribuyentes.media [euros 100, euros 100, euros 101] = eurosC 100 33 := by
  decide

/-- [LIS 5.2.d)] La participación del 10 % con dos años de posesión, finalidad de dirigir y gestionar
y organización de medios materiales y personales no computa como valor. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      HechoImponibleYContribuyentes.participacionDelDiezPorCiento = false := by decide

/-- [LIS 5.2.d)] La misma participación sin la finalidad de dirigir y gestionar vuelve a computar. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      { HechoImponibleYContribuyentes.participacionDelDiezPorCiento with
        conFinalidadDeDirigirYGestionarLaParticipacion := false } = true := by decide

/-- [LIS 5.2.d)] Sin la organización de medios materiales y personales la letra d) no se abre. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.cumpleLaLetraD
      { HechoImponibleYContribuyentes.participacionDelDiezPorCiento with
        organizacionDeMediosMaterialesYPersonales := false } = false := by decide

/-- [LIS 5.2.d)] Con el 4 % del capital no se abre la letra d) y el valor computa. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      HechoImponibleYContribuyentes.participacionDelCuatroPorCiento = true := by decide

/-- [LIS 5.2.d)] Con once meses de posesión tampoco: el año es un requisito autónomo del porcentaje. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.cumpleLaLetraD
      HechoImponibleYContribuyentes.participacionDeOnceMeses = false := by decide

/-- [LIS 5.2.a)] Un valor poseído para cumplir obligaciones legales no computa. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      { esValor := true, obligacionesLegalesYReglamentarias := true } = false := by decide

/-- [LIS 5.2.b)] El derecho de crédito nacido de una actividad económica no computa como valor. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      { esValor := true, derechoDeCreditoDeActividadEconomica := true } = false := by decide

/-- [LIS 5.2.c)] El valor de la sociedad de valores por la actividad de su objeto no computa. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable
      { esValor := true, deSociedadDeValoresPorLaActividadDeSuObjeto := true } = false := by decide

/-- [LIS 5.2, párrafo 2.º] El dinero de la venta de un inmueble afecto cobrado en el propio período no
computa en el numerador. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.computaEnElNumerador
      HechoImponibleYContribuyentes.dineroDeUnaVentaReciente = false := by decide

/-- [LIS 5.2, párrafo 2.º] Pasados cuatro períodos, el mismo dinero ya computa como no afecto. -/
example :
    HechoImponibleYContribuyentes.ElementoDelActivo.computaEnElNumerador
      { HechoImponibleYContribuyentes.dineroDeUnaVentaReciente with
        periodosDesdeLaTransmision := 4 } = true := by decide

/-- [LIS 7.1.a)] La sociedad civil sin objeto mercantil no es contribuyente. -/
example :
    HechoImponibleYContribuyentes.Entidad.esContribuyente { esSociedadCivil := true } = false := by
  decide

/-- [LIS 7.1.a)] Con objeto mercantil, sí lo es. -/
example :
    HechoImponibleYContribuyentes.Entidad.esContribuyente
      { esSociedadCivil := true, tieneObjetoMercantil := true } = true := by decide

/-- [LIS 7.1] Las clases del apartado 1 son doce y no once: la letra e) comprende dos entidades. -/
example : HechoImponibleYContribuyentes.clasesDelApartado1.length = 12 := by decide

/-- [LIS 7.1.j)] La comunidad de montes vecinales no residente en España no es contribuyente. -/
example : HechoImponibleYContribuyentes.comunidadDeMontesNoResidente.esContribuyente = false := by
  decide

/-- [LIS 7.1.i)] El fondo de garantía de inversiones es contribuyente del Impuesto. -/
example :
    HechoImponibleYContribuyentes.Entidad.esContribuyente
      { clase := .fondoDeGarantiaDeInversiones } = true := by decide

/-- [LIS 8.1] Basta con uno de los tres criterios de residencia: haberse constituido conforme a las
leyes españolas. -/
example :
    HechoImponibleYContribuyentes.DatosDeResidencia.esResidente
      { constituidaConformeALeyesEspanolas := true } = true := by decide

/-- [LIS 8.1.c)] La sede de dirección efectiva exige que en España radique la dirección y control del
conjunto de las actividades: sin ese control no hay residencia por la letra c). -/
example : HechoImponibleYContribuyentes.sedeSinDireccionYControl.esResidente = false := by decide

/-- [LIS 8.1, párrafo 3.º] La entidad radicada en territorio de nula tributación con activos
principales en España se presume residente. -/
example :
    HechoImponibleYContribuyentes.PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana
      HechoImponibleYContribuyentes.presuncionConActivosPrincipalesEnEspana = true := by decide

/-- [LIS 8.1, párrafo 3.º] Con las dos acreditaciones de la salvedad, la presunción cede. -/
example :
    HechoImponibleYContribuyentes.PresuncionDeResidencia.puedePresumirseLaResidenciaEnEspana
      HechoImponibleYContribuyentes.presuncionConLasDosAcreditaciones = false := by decide

/-- [LIS 8.2] Con la gestión centralizada en el domicilio social, el domicilio fiscal es el social. -/
example :
    HechoImponibleYContribuyentes.domicilioFiscal
      HechoImponibleYContribuyentes.domicilioConGestionCentralizada = 7 := by decide

/-- [LIS 8.2] Sin centralización, rige el lugar de la gestión. -/
example :
    HechoImponibleYContribuyentes.domicilioFiscal
      HechoImponibleYContribuyentes.domicilioConGestionFuera = 9 := by decide

/-- [LIS 8.2, párrafo 2.º] Si no puede establecerse, rige el mayor valor del inmovilizado. -/
example :
    HechoImponibleYContribuyentes.domicilioFiscal
      HechoImponibleYContribuyentes.domicilioSinLugarEstablecible = 11 := by decide

/-- [LIS 9.1] El Estado está totalmente exento. -/
example :
    HechoImponibleYContribuyentes.claseDeExencion (.delApartado1 .estado) = .total := by decide

/-- [LIS 9.4] El partido político está parcialmente exento, no totalmente. -/
example :
    HechoImponibleYContribuyentes.claseDeExencion .partidoPolitico = .parcialLeyOrganica8_2007 := by
  decide

/-- [LIS 9.1.c)] El fondo de garantía de inversiones está totalmente exento. -/
example :
    HechoImponibleYContribuyentes.estaTotalmenteExento
      (.delApartado1 .fondoDeGarantiaDeInversiones) = true := by decide

/-- [LIS 9.3.c)] El colegio profesional no está totalmente exento. -/
example :
    HechoImponibleYContribuyentes.estaTotalmenteExento (.delApartado3 .colegioProfesional) =
      false := by decide

/-- [LIS 9.3.c)] El sindicato de trabajadores está parcialmente exento. -/
example :
    HechoImponibleYContribuyentes.estaParcialmenteExento (.delApartado3 .sindicatoDeTrabajadores) =
      true := by decide

/-- [LIS 9.1] Los sujetos del apartado 1 son dieciséis: las letras a) a h), con las dos entidades de
derecho público análogo y las dos de la letra e). -/
example : HechoImponibleYContribuyentes.sujetosDelApartado1.length = 16 := by decide

/-- [LIS 9.3] Los sujetos del apartado 3 son nueve. -/
example : HechoImponibleYContribuyentes.sujetosDelApartado3.length = 9 := by decide

/-- [LIS 9.1 y 9.2] Solo la exención total alcanza a toda la renta. -/
example :
    HechoImponibleYContribuyentes.ClaseDeExencion.alcanzaATodaLaRenta .parcialCapituloXIV = false :=
  by decide

/-- [LIS 5.2] La entidad sin balances no es patrimonial: sin activo no hay mitad que superar. -/
theorem sinBalancesNoEsPatrimonial :
    HechoImponibleYContribuyentes.entidadPatrimonial
      (HechoImponibleYContribuyentes.ejercicioDe []) = false := by decide

/-- [LIS 5.2] «Más de la mitad» es estricto: con la mitad exacta del activo en elementos no afectos
la entidad no es patrimonial, y con un céntimo más sí. -/
theorem laMitadExactaNoHacePatrimonialALaEntidad :
    HechoImponibleYContribuyentes.entidadPatrimonial
        (HechoImponibleYContribuyentes.ejercicioDe
          [HechoImponibleYContribuyentes.balanceDe
            [HechoImponibleYContribuyentes.elementoNoAfecto (euros 50),
              HechoImponibleYContribuyentes.elementoAfecto (euros 50)]]) = false ∧
      HechoImponibleYContribuyentes.entidadPatrimonial
        (HechoImponibleYContribuyentes.ejercicioDe
          [HechoImponibleYContribuyentes.balanceDe
            [HechoImponibleYContribuyentes.elementoNoAfecto (eurosC 50 1),
              HechoImponibleYContribuyentes.elementoAfecto (eurosC 49 99)]]) = true := by
  decide

/-- [LIS 5.2.d)] La letra d) saca del cómputo la participación afecta que cumple sus condiciones, por
alto que sea el valor con que figure en el balance. -/
theorem laLetraDExcluyeLaParticipacionAfecta
    (e : HechoImponibleYContribuyentes.ElementoDelActivo) (ha : e.afecto = true)
    (h : e.cumpleLaLetraD = true) : e.computaEnElNumerador = false := by
  simp [HechoImponibleYContribuyentes.ElementoDelActivo.computaEnElNumerador,
    HechoImponibleYContribuyentes.ElementoDelActivo.esValorComputable, ha, h]

/-- [LIS 5.1, párrafos 2.º y 3.º] Cero personas empleadas en el grupo no bastan aunque el
arrendamiento se ordene con recursos humanos: el párrafo 2.º exige una. -/
theorem conCeroPersonasEmpleadasEnElGrupoNoHayActividadEconomica :
    HechoImponibleYContribuyentes.esActividadEconomicaEnElGrupo
      HechoImponibleYContribuyentes.arrendamientoSinEmpleados
      { formaParteDelGrupo := true,
        personasEmpleadasConContratoLaboralYJornadaCompletaEnElGrupo := 0 } = false := by
  decide

/-- [LIS 2.1, párrafo 2.º] Basta con que falle uno de los tres requisitos de la zona adyacente. -/
theorem laZonaAdyacenteExigeElReconocimientoInternacional
    (d : HechoImponibleYContribuyentes.DatosDeLaZonaAdyacente)
    (h : d.reconocidaPorElDerechoInternacional = false) :
    HechoImponibleYContribuyentes.enElAmbitoDelImpuesto .zonaAdyacenteALasAguasTerritoriales d =
      false := by
  simp [HechoImponibleYContribuyentes.enElAmbitoDelImpuesto, h]

/-- [LIS 7.1.a)] La sociedad civil sin objeto mercantil nunca es contribuyente, sea cual sea su
domicilio. -/
theorem laSociedadCivilSinObjetoMercantilNuncaEsContribuyente
    (e : HechoImponibleYContribuyentes.Entidad) (hc : e.clase = .personaJuridica)
    (hs : e.esSociedadCivil = true) (hm : e.tieneObjetoMercantil = false) :
    e.esContribuyente = false := by
  simp [HechoImponibleYContribuyentes.Entidad.esContribuyente,
    HechoImponibleYContribuyentes.Entidad.excluidaPorSociedadCivilSinObjetoMercantil, hc, hs, hm]

/-! ## 2. Base imponible y gastos (arts. 10-16) -/

/-- [LIS 10.2] La estimación indirecta prevalece sobre la objetiva cuando procede. -/
example : BaseImponibleYGastos.metodoAplicable true true = .indirecta := by decide

/-- [LIS 10.2] Sin indirecta y sin previsión legal de la objetiva, rige la directa. -/
example : BaseImponibleYGastos.metodoAplicable false false = .directa := by decide

/-- [LIS 10.1] La compensación de bases negativas reduce la base en su importe exacto: 1.000.000 más
una corrección de -200.000 menos 300.000 compensados da 500.000. -/
example :
    (⟨1000000, [-200000], 300000⟩ : BaseImponibleYGastos.EstimacionDirecta).baseImponible =
      500000 := by decide

/-- [LIS 11.3.1.º] Con desfase contable y sin tributación inferior, la renta se imputa al período de la
imputación contable. -/
example :
    (⟨true, false⟩ : BaseImponibleYGastos.DesfaseContable).periodoDeImputacion =
      .imputacionContable := by decide

/-- [LIS 11.3.1.º] Si de la regla del párrafo segundo deriva una tributación inferior, rige el
devengo. -/
example :
    (⟨true, true⟩ : BaseImponibleYGastos.DesfaseContable).periodoDeImputacion = .devengo := by
  decide

/-- [LIS 11.3.1.º] Sin desfase contable, rige el devengo. -/
example :
    (⟨false, false⟩ : BaseImponibleYGastos.DesfaseContable).periodoDeImputacion = .devengo := by
  decide

/-- [LIS 11.3.2.º] El cargo en reservas de un cambio de criterio ya integrado en períodos anteriores no
se integra de nuevo. -/
example :
    BaseImponibleYGastos.CambioDeCriterioContable.importeIntegrado ⟨-50000, true, false⟩ = 0 := by
  decide

/-- [LIS 11.3.2.º, párrafo segundo] Lo contabilizado de nuevo al devengo tampoco se integra. -/
example :
    BaseImponibleYGastos.CambioDeCriterioContable.importeIntegrado ⟨-50000, false, true⟩ = 0 := by
  decide

/-- [LIS 11.4] Un vencimiento a doce meses no es operación a plazos. -/
example :
    ¬ (⟨12, false, 1000000, 600000, 1000000⟩ : BaseImponibleYGastos.OperacionAPlazos).esAPlazos :=
  by decide

/-- [LIS 11.4] A veinticuatro meses sí, y se imputa la parte proporcional de los cobros exigibles. -/
example :
    (⟨24, false, 1000000, 600000, 1000000⟩ : BaseImponibleYGastos.OperacionAPlazos).rentaImputada =
      600000 := by decide

/-- [LIS 11.4] Si la entidad aplica el criterio del devengo, la renta íntegra se imputa al período. -/
example :
    (⟨24, true, 1000000, 600000, 1000000⟩ : BaseImponibleYGastos.OperacionAPlazos).rentaImputada =
      1000000 := by decide

/-- [LIS 13.1.a)] Con seis meses exactos desde el vencimiento el deterioro es deducible con el cómputo
de fecha a fecha del art. 5.1 CC. -/
example : BaseImponibleYGastos.seisMesesDesdeElVencimiento 6 := by decide

/-- [LIS 13.1.a)] Con cinco meses no lo es. -/
example : ¬ BaseImponibleYGastos.seisMesesDesdeElVencimiento 5 := by decide

/-- [LIS 13.1.a)] Con la otra lectura, que exige superar el día del aniversario, el crédito vencido
hace seis meses no deduce su deterioro. -/
example :
    ¬ BaseImponibleYGastos.creditoVencidoSeisMeses.deterioroDeducible
      { seisMesesSeCumplenElDiaDelAniversario := false } := by decide

/-- [LIS 13.1] El crédito vencido hace seis meses de deudor no vinculado y no público deduce el
deterioro por su importe. -/
example :
    BaseImponibleYGastos.creditoVencidoSeisMeses.importeDeducible (euros 1000) = euros 1000 := by
  decide

/-- [LIS 13.1] El crédito vencido hace cinco meses no deduce nada. -/
example :
    BaseImponibleYGastos.creditoVencidoCincoMeses.importeDeducible (euros 1000) = 0 := by decide

/-- [LIS 13.1, 1.º] El crédito adeudado por una entidad de derecho público sin procedimiento sobre su
existencia o cuantía no es deducible. -/
example :
    ¬ (⟨6, false, false, false, true, false, false, false, false⟩ :
        BaseImponibleYGastos.CreditoPorInsolvencia).deterioroDeducible := by decide

/-- [LIS 13.1, 2.º] El crédito de una entidad vinculada sin liquidación abierta tampoco. -/
example :
    ¬ (⟨6, false, false, false, false, false, true, false, false⟩ :
        BaseImponibleYGastos.CreditoPorInsolvencia).deterioroDeducible := by decide

/-- [LIS 13.1, 3.º] La estimación global del riesgo de insolvencias nunca es deducible. -/
example :
    ¬ (⟨6, false, false, false, false, false, false, false, true⟩ :
        BaseImponibleYGastos.CreditoPorInsolvencia).deterioroDeducible := by decide

/-- [LIS 15.e)] El límite de las atenciones a clientes es el 1 % de la cifra de negocios: 10.000 €
sobre un millón. -/
example :
    BaseImponibleYGastos.limiteDeAtencionesAClientesOProveedores (euros 1000000) = euros 10000 := by
  decide

/-- [LIS 15.e)] Un gasto de 20.000 € en atenciones a clientes se deduce sólo hasta el límite. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .e, subletraE := .atencionAClientesOProveedores, importe := euros 20000 }
      (euros 1000000) = euros 10000 := by decide

/-- [LIS 15.e)] Un gasto de 5.000 € está por debajo del límite y se deduce íntegro. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .e, subletraE := .atencionAClientesOProveedores, importe := euros 5000 }
      (euros 1000000) = euros 5000 := by decide

/-- [LIS 15.e)] El donativo y la liberalidad no se deducen nunca. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .e, importe := euros 5000 } (euros 1000000) =
      0 := by decide

/-- [LIS 15.e), párrafo 3.º] Los gastos con arreglo a los usos y costumbres respecto al personal quedan
fuera de la letra: se deducen íntegros. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .e, subletraE := .usosYCostumbresConElPersonal, importe := euros 9000 } 0 =
      euros 9000 := by decide

/-- [LIS 15.a)] La retribución de los fondos propios no es deducible. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .a, importe := euros 1000 } (euros 500000) =
      0 := by decide

/-- [LIS 15.c)] Las multas y sanciones no son deducibles. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .c, importe := euros 1000 } (euros 500000) =
      0 := by decide

/-- [LIS 15.f)] Los gastos de actuaciones contrarias al ordenamiento jurídico tampoco. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .f, importe := euros 1000 } (euros 500000) =
      0 := by decide

/-- [LIS 15.j)] La letra j) está derogada y ya no excluye ningún gasto: se deduce íntegro. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .j, importe := euros 1000 } (euros 500000) =
      euros 1000 := by decide

/-- [LIS 15.k) 1.º] El deterioro de una participación que cumple los requisitos del art. 21 no es
deducible. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .k, importe := euros 1000, deterioroDeParticipacion := ⟨true, false, false⟩ } 0 =
      0 := by decide

/-- [LIS 15.k) 2.º] El deterioro de una participada no residente sin el requisito del art. 21.1.b)
tampoco. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .k, importe := euros 1000, deterioroDeParticipacion := ⟨false, true, false⟩ } 0 =
      0 := by decide

/-- [LIS 15.k)] Fuera de esos dos supuestos la letra k) no excluye el gasto: el deterioro se deduce (la
pérdida se rige entonces por el art. 20). -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .k, importe := euros 1000, deterioroDeParticipacion := ⟨false, false, false⟩ } 0 =
      euros 1000 := by decide

/-- [LIS 15.l)] El incremento de valor previamente integrado se deduce hasta su importe. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .l, importe := euros 1000, incrementoDeValorPrevioIntegrado := euros 1000 } 0 =
      euros 1000 := by decide

/-- [LIS 15.l)] Si el gasto supera el incremento previamente integrado, no se deduce. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .l, importe := euros 1000, incrementoDeValorPrevioIntegrado := euros 999 } 0 =
      0 := by decide

/-- [LIS 15.m)] La deuda tributaria del Impuesto sobre Transmisiones en el supuesto del párrafo segundo
del art. 29 de su texto refundido no es deducible. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .m, importe := euros 1000, supuestoDelParrafoSegundoDelArt29DeItpAjd := true } 0 =
      0 := by decide

/-- [LIS 15.m)] Fuera de ese supuesto la letra m) no excluye el gasto. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .m, importe := euros 1000 } 0 = euros 1000 :=
  by decide

/-- [LIS 15.n)] El gasto objeto de la deducción del art. 38 bis no es deducible. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .n, importe := euros 1000, objetoDeLaDeduccionDelArt38bis := true } 0 = 0 := by
  decide

/-- [LIS 15.g)] El gasto en paraíso fiscal se deduce si se prueba que la operación se realizó
efectivamente. -/
example :
    BaseImponibleYGastos.importeDeducible
      { letra := .g, importe := euros 1000, operacionEfectivamenteRealizada := true } 0 =
      euros 1000 := by decide

/-- [LIS 15.h)] Sin acreditar motivos económicos válidos, el gasto financiero con entidades del grupo
no es deducible. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .h, importe := euros 1000 } 0 = 0 := by decide

/-- [LIS 15.i)] La indemnización por extinción se deduce hasta el millón de euros. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .i, importe := euros 2000000 } 0 =
      euros 1000000 := by decide

/-- [LIS 15.i)] Por debajo del millón se deduce íntegra. -/
example :
    BaseImponibleYGastos.importeDeducible { letra := .i, importe := euros 700000 } 0 =
      euros 700000 := by decide

/-- [LIS 16.1] Sin margen no consumido, el límite es el mayor entre el 30 % del beneficio operativo y
el millón de euros: con dos millones de beneficio, el millón. -/
example : BaseImponibleYGastos.limiteDelEjercicio (euros 2000000) 0 365 365 = euros 1000000 := by
  decide

/-- [LIS 16.1] Con cuatro millones de beneficio, el 30 % (1.200.000 €) supera el millón y es el
límite. -/
example : BaseImponibleYGastos.limiteDelEjercicio (euros 4000000) 0 365 365 = euros 1200000 := by
  decide

/-- [LIS 16.1] Con la otra lectura, el millón se suma al 30 % y el límite sería 1.600.000 €: la
bifurcación del módulo cambia el resultado. -/
example :
    BaseImponibleYGastos.limiteDelEjercicio (euros 2000000) 0 365 365
      { umbralDelMillonSeSumaAlLimite := true } = euros 1600000 := by decide

/-- [LIS 16.4] El millón se prorratea en los períodos de menos de un año: 73 días dan 200.000 €, y el
límite es el 30 % de dos millones, 600.000 €. -/
example : BaseImponibleYGastos.limiteDelEjercicio (euros 2000000) 0 73 365 = euros 600000 := by decide

/-- [LIS 16.4] El umbral prorrateado a 73 días es 200.000 €. -/
example : BaseImponibleYGastos.umbralMinimoDelPeriodo 73 365 = euros 200000 := by decide

/-- [LIS 16.1] Unos gastos financieros netos de 1.500.000 € con dos millones de beneficio operativo
sólo deducen el millón. -/
example :
    (⟨euros 1500000, 0, 0⟩ : BaseImponibleYGastos.GastosFinancierosNetos).deducibles
      (euros 2000000) 0 365 365 = euros 1000000 := by decide

/-- [LIS 16.1] El exceso, 500.000 €, queda pendiente de deducción en los períodos siguientes. -/
example :
    (⟨euros 1500000, 0, 0⟩ : BaseImponibleYGastos.GastosFinancierosNetos).noDeducidos
      (euros 2000000) 0 365 365 = euros 500000 := by decide

/-- [LIS 16.1] Los gastos financieros netos restan los ingresos por cesión de capitales propios y los
gastos no deducibles del art. 15.g) y h) y del art. 15 bis. -/
example :
    (⟨euros 100000, euros 20000, euros 30000⟩ :
        BaseImponibleYGastos.GastosFinancierosNetos).netos = euros 50000 := by decide

/-- [LIS 16.1, párrafo 3.º] Los dividendos de la participación adquirida con deudas cuyos gastos
financieros no son deducibles por el art. 15.h) no se adicionan al beneficio operativo. -/
example :
    ({ resultadoDeExplotacion := 100000000,
        dividendosDeParticipacionesSignificativas := euros 100000,
        participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h := true } :
        BaseImponibleYGastos.BeneficioOperativo).importePositivo = 100000000 := by decide

/-- [LIS 16.1] Los mismos dividendos sí se adicionan cuando la participación no se adquirió con deuda
del art. 15.h): el beneficio operativo crece en 100.000 €. -/
example :
    ({ resultadoDeExplotacion := 100000000,
        dividendosDeParticipacionesSignificativas := euros 100000,
        participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h := false } :
        BaseImponibleYGastos.BeneficioOperativo).importePositivo = 110000000 := by decide

/-- [LIS 10.4] Con alcance parcial, los módulos se acumulan a la base de la estimación directa. -/
example : BaseImponibleYGastos.baseImponibleObjetiva 500000 1000000 .parcial = 1500000 := by decide

/-- [LIS 10.4] Con alcance total, los módulos sustituyen a esa base. -/
example : BaseImponibleYGastos.baseImponibleObjetiva 500000 1000000 .total = 500000 := by decide

/-- [LIS 15.e)] El donativo y la liberalidad no se deducen nunca, cualquiera que sea la cifra de
negocios. -/
theorem elDonativoNoSeDeduceNunca (importe cifraDeNegocios : Centimos) :
    BaseImponibleYGastos.importeDeducibleLetraE .donativoOLiberalidad importe cifraDeNegocios = 0 :=
  rfl

/-- [LIS 15.e)] La atención a clientes se deduce como máximo el 1 % de la cifra de negocios. -/
theorem laAtencionAClientesSeLimitaAlUnoPorCiento (importe cifraDeNegocios : Centimos) :
    BaseImponibleYGastos.importeDeducibleLetraE .atencionAClientesOProveedores importe
        cifraDeNegocios ≤
      BaseImponibleYGastos.limiteDeAtencionesAClientesOProveedores cifraDeNegocios :=
  minCentimos_le_der _ _

/-- [LIS 15.i)] El límite de la deducción por extinción de la relación nunca baja del millón de
euros. -/
theorem laExtincionDeLaRelacionNuncaBajaDelMillon (g : BaseImponibleYGastos.Gasto) :
    euros 1000000 ≤ BaseImponibleYGastos.limiteDeExtincionDeLaRelacion g :=
  le_maxCentimos_izq _ _

/-- [LIS 16.1] Los gastos financieros netos deducibles nunca exceden de los netos del período. -/
theorem losGastosFinancierosDeduciblesNoExcedenDeLosNetos
    (g : BaseImponibleYGastos.GastosFinancierosNetos)
    (beneficioOperativo margenNoConsumido : Centimos) :
    g.deducibles beneficioOperativo margenNoConsumido 365 365 ≤ g.netos :=
  minCentimos_le_izq _ _

/-- [LIS 13.1.a)] El crédito vencido exactamente hace seis meses deduce el deterioro con la lectura del
cómputo de fecha a fecha del art. 5.1 CC. -/
theorem elCreditoVencidoSeisMesesDeduceElDeterioro :
    BaseImponibleYGastos.creditoVencidoSeisMeses.deterioroDeducible := by decide

/-! ## 3. Valoración y exención de participaciones (arts. 17-22) -/

/-- [LIS 21.1.a)] El año de posesión se completa con la posesión anterior al día en que es exigible el
beneficio o con la posterior. -/
example : ValoracionYExencionParticipaciones.cumpleElRequisitoDePosesion 11 1 = true := by decide

/-- [LIS 21.1.a)] Once meses sin completar el año no bastan. -/
example : ValoracionYExencionParticipaciones.cumpleElRequisitoDePosesion 11 0 = false := by decide

/-- [LIS 21.1.a)] El 5 % exacto abre el requisito de participación. -/
example : ValoracionYExencionParticipaciones.cumpleElRequisitoDeParticipacion 500 = true := by decide

/-- [LIS 21.1.a)] El 4,99 % no lo abre, y sin el régimen transitorio del valor de adquisición no hay
excepción. -/
example : ValoracionYExencionParticipaciones.cumpleElRequisitoDeParticipacion 499 = false := by decide

/-- [LIS DT40] El régimen transitorio de las participaciones de más de 20 millones exige que se
adquirieran en un período iniciado antes del 1 de enero de 2021, y en este caso la participación del
4,99 % sí se tiene por suficiente. -/
example :
    ValoracionYExencionParticipaciones.cumpleElRequisitoDeParticipacion 499
      { adquiridaEnUnPeriodoIniciadoAntesDel1DeEneroDe2021 := true,
        valorDeAdquisicion := euros 25000000 } = true := by decide

/-- [LIS 21.1] El dividendo del 5 % poseído un año, de participada residente y sin gasto deducible en
la pagadora, está exento. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 } = true := by
  decide

/-- [LIS 21.1.a)] Con el 4 % del capital no hay exención. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 400, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12 } = false :=
  by decide

/-- [LIS 21.1.a)] Con once meses de posesión tampoco. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 11 } = false :=
  by decide

/-- [LIS 21.1.b)] De una participada no residente con tipo nominal del 0 % no hay exención. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true } = false := by decide

/-- [LIS 21.1.b)] Con un tipo nominal del 10 % exacto el requisito de tributación se cumple. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero := { tipoNominalDelImpuesto := 1000 } } = true := by decide

/-- [LIS 21.1.b)] Con el 9,99 % nominal no. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero := { tipoNominalDelImpuesto := 999 } } = false := by decide

/-- [LIS 21.1.b), párrafo 3.º] El convenio con cláusula de intercambio de información sustituye al tipo
nominal: aunque el impuesto extranjero sea del 0 %, el requisito se entiende cumplido. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero :=
          { residenteEnUnPaisConConvenioConClausulaDeIntercambioDeInformacion := true } } = true :=
  by decide

/-- [LIS 21.1.b), párrafo 4.º] La participada en paraíso fiscal no cumple el requisito de tributación
aunque figure como sujeta y no exenta con un tipo del 35 %. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero :=
          { situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal := true,
            tipoNominalDelImpuesto := 3500 } } = false := by decide

/-- [LIS 21.1.b), párrafo 4.º] La salvedad del paraíso exige ser Estado miembro de la Unión Europea y
acreditar los motivos económicos y las actividades: con la acreditación sola no basta. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero :=
          { situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal := true,
            acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas := true } } = false := by
  decide

/-- [LIS 21.1.b), párrafo 4.º] Y con las dos condiciones concurrentes, el requisito se entiende
cumplido. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        esEntidadNoResidente := true,
        tributacionEnElExtranjero :=
          { situadaEnUnPaisOTerritorioCalificadoComoParaisoFiscal := true,
            esEstadoMiembroDeLaUnionEuropea := true,
            acreditaMotivosEconomicosValidosYRealizaActividadesEconomicas := true } } = true := by
  decide

/-- [LIS 21.1, párrafo final] El dividendo cuya distribución genera un gasto fiscalmente deducible en
la entidad pagadora no está exento. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        laDistribucionGeneraUnGastoFiscalmenteDeducibleEnLaEntidadPagadora := true } = false := by
  decide

/-- [LIS 21.1.a), párrafo 3.º] Con el 80 % de los ingresos de la participada procedentes de valores, la
participación indirecta del 4 % no llega al 5 % y no hay exención. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        rentasDeValoresDeLaParticipada := euros 80, ingresosTotalesDeLaParticipada := euros 100,
        participacionIndirecta := 400 } = false := by decide

/-- [LIS 21.1.a), párrafo 3.º] La misma participada con las filiales en el grupo y consolidando sí deja
exento el dividendo. -/
example :
    ValoracionYExencionParticipaciones.estaExentoElDividendo
      { participacion := 500, mesesPoseidosAntesDelDiaEnQueEsExigibleElBeneficio := 12,
        rentasDeValoresDeLaParticipada := euros 80, ingresosTotalesDeLaParticipada := euros 100,
        participacionIndirecta := 400, lasFilialesEstanEnElGrupoYConsolidan := true } = true := by
  decide

/-- [LIS 21.1.a), párrafo 3.º] El 70 % exacto no exige la participación indirecta: «más del 70 por
ciento» es estricto. -/
example :
    ValoracionYExencionParticipaciones.seExigeParticipacionIndirecta (euros 70) (euros 100) = false :=
  by decide

/-- [LIS 21.1.a), párrafo 3.º] El 71 % sí. -/
example :
    ValoracionYExencionParticipaciones.seExigeParticipacionIndirecta (euros 71) (euros 100) = true :=
  by decide

/-- [LIS 21.9] Fuera de los supuestos del apartado 9 la exención se aplica. -/
example : ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21 {} = true := by decide

/-- [LIS 21.9.a)] Las rentas del fondo de regulación de carácter público del mercado hipotecario no
están exentas. -/
example :
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
      { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } = false := by decide

/-- [LIS 21.9.b)] La agrupación de interés económico goza de la exención si ningún socio es persona
física... y la pierde si lo hay. -/
example :
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
        { clase := .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal } = true ∧
      ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
        { clase := .rentasDeAgrupacionDeInteresEconomicoOUnionTemporal,
          alMenosUnSocioEsPersonaFisica := true } = false := by decide

/-- [LIS 21.9.c)] Las rentas de fuente extranjera por las que se opta por la deducción de los arts. 31
o 32 no están exentas. -/
example :
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
      { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion,
        seOptaPorLaDeduccionDeLosArticulos31o32 := true } = false := by decide

/-- [LIS 21.9.c)] Sin ejercer la opción, la exención del art. 21 se aplica. -/
example :
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
      { clase := .rentasDeFuenteExtranjeraConOpcionPorLaDeduccion } = true := by decide

/-- [LIS 21.10] La reducción del 5 % por gastos de gestión deja la exención efectiva en el 95 %: 9.500 €
sobre 10.000 €. -/
example :
    ValoracionYExencionParticipaciones.importeExentoConGastosDeGestion (euros 10000) = euros 9500 :=
  by decide

/-- [LIS 21.10 y 21.11] El dividendo que no reúne las circunstancias de la excepción del apartado 11
soporta la reducción del 5 %. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000) {} = euros 9500 := by
  decide

/-- [LIS 21.11.a)] La excepción exige una cifra de negocios inferior a 40 millones: con exactamente 40
millones la reducción del 5 % se aplica. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
      { cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior := euros 40000000,
        fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023 } = euros 9500 := by decide

/-- [LIS 21.11.a)] Justo por debajo de 40 millones, la excepción opera y el dividendo se exime íntegro. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
      { cifraDeNegociosDelPeriodoImpositivoInmediatoAnterior := eurosC 39999999 99,
        fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023 } = euros 10000 := by decide

/-- [LIS 21.11.b)] La entidad que distribuye ha de constituirse con posterioridad al 1 de enero de
2021: constituida ese mismo día no abre la excepción. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2021, 1, 1⟩, anioDeConstitucion := 2021,
        anioDeConclusionDelPeriodoImpositivo := 2022 } = euros 9500 := by decide

/-- [LIS 21.11.c)] Los dividendos de los tres años inmediatos y sucesivos no soportan la reducción; los
del cuarto, sí. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
        { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
          anioDeConclusionDelPeriodoImpositivo := 2025 } = euros 10000 ∧
      ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
        { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
          anioDeConclusionDelPeriodoImpositivo := 2026 } = euros 9500 := by decide

/-- [LIS 21.11.a).iii)] Una participación previa del 5 % en otra entidad impide la excepción. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023, participacionPreviaEnOtraEntidad := 500 } =
      euros 9500 := by decide

/-- [LIS 21.11.a).i)] La entidad beneficiaria patrimonial no goza de la excepción. -/
example :
    ValoracionYExencionParticipaciones.importeExentoDelDividendo (euros 10000)
      { fechaDeConstitucionDeLaEntidadQueDistribuye := ⟨2022, 3, 1⟩, anioDeConstitucion := 2022,
        anioDeConclusionDelPeriodoImpositivo := 2023, esEntidadPatrimonial := true } = euros 9500 :=
  by decide

/-- [LIS 21.3] La renta positiva de la transmisión con el 5 % está exenta, y sin el 5 % no lo está. -/
example :
    ValoracionYExencionParticipaciones.rentaExentaDeLaTransmision (euros 1000) 500 false true =
        euros 1000 ∧
      ValoracionYExencionParticipaciones.rentaExentaDeLaTransmision (euros 1000) 400 false true =
        0 := by decide

/-- [LIS 21.3, párrafo 2.º] Con la lectura por defecto, el porcentaje alcanzado sólo durante el año
anterior no exime la renta positiva. -/
example :
    ValoracionYExencionParticipaciones.rentaExentaDeLaTransmision (euros 1000) 400 true true = 0 :=
  by decide

/-- [LIS 21.6.a)] Si se extiende la relajación a la renta positiva, el mismo supuesto queda exento. -/
example :
    ValoracionYExencionParticipaciones.rentaExentaDeLaTransmision (euros 1000) 400 true true
      { laRelajacionDel21_6TambienEximeLaRentaPositiva := true } = euros 1000 := by decide

/-- [LIS 21.6.a)] La relajación del porcentaje vale en todo caso para la renta negativa. -/
example :
    ValoracionYExencionParticipaciones.cumpleElRequisitoDelPorcentajeEnLaTransmision 400 true true =
      true := by decide

/-- [LIS 21.6.a)] Sin haber alcanzado el porcentaje en el año anterior, la relajación no opera. -/
example :
    ValoracionYExencionParticipaciones.cumpleElRequisitoDelPorcentajeEnLaTransmision 400 true false =
      false := by decide

/-- [LIS 21.3, párrafo 4.º, letra b)] La renta se entiende generada linealmente: dos ejercicios de
cuatro dan la mitad exenta. -/
example :
    ValoracionYExencionParticipaciones.rentaExentaProporcionalAlTiempoDeTenencia (euros 1000) 2 4 =
      euros 500 := by decide

/-- [LIS 21.3, párrafo 3.º] Solo procede prorratear si el requisito de la letra b) del apartado 1 falló
en algún ejercicio de tenencia. -/
example :
    ValoracionYExencionParticipaciones.procedeElProrrateo false = true ∧
      ValoracionYExencionParticipaciones.procedeElProrrateo true = false := by decide

/-- [LIS 21.3] Los ocho supuestos del apartado 3 tienen el mismo régimen que la transmisión, y sin los
requisitos del apartado 1 no hay renta exenta en ninguno. -/
example :
    ValoracionYExencionParticipaciones.tieneElMismoRegimenQueLaTransmision
          .cesionGlobalDeActivoYPasivo = true ∧
      ValoracionYExencionParticipaciones.rentaExentaDelApartado3 .separacionDelSocio (euros 1000)
        false = 0 := by decide

/-- [LIS 19.1] La entidad que traslada su residencia fuera de España integra la diferencia entre valor
de mercado y valor fiscal: 900 − 500 = 400 €. -/
example :
    ValoracionYExencionParticipaciones.rentaDelCambioDeResidencia {} (euros 900) (euros 500) =
      euros 400 := by decide

/-- [LIS 19.1] Con los elementos afectos a un establecimiento permanente en España no se integra nada. -/
example :
    ValoracionYExencionParticipaciones.seIntegraLaDiferenciaDelCambioDeResidencia
      { quedanAfectosAUnEstablecimientoPermanenteEnEspana := true } = false := by decide

/-- [LIS 19.1, párrafo 8.º] La vuelta prevista dentro de los doce meses excluye la integración; a los
trece meses, ya no. -/
example :
    ValoracionYExencionParticipaciones.seIntegraLaDiferenciaDelCambioDeResidencia
        { relacionadosConFinanciacionGarantiasOCapitalPrudencial := true,
          mesesPrevistosParaVolverAAfectarse := 12 } = false ∧
      ValoracionYExencionParticipaciones.seIntegraLaDiferenciaDelCambioDeResidencia
        { relacionadosConFinanciacionGarantiasOCapitalPrudencial := true,
          mesesPrevistosParaVolverAAfectarse := 13 } = true := by decide

/-- [LIS 19.1, párrafo 2.º] El fraccionamiento en quintas partes solo cabe si el destino es un Estado
miembro de la Unión Europea o del Espacio Económico Europeo con acuerdo de asistencia mutua. -/
example :
    ValoracionYExencionParticipaciones.puedeFraccionarElPago .estadoMiembroDeLaUnionEuropea = true ∧
      ValoracionYExencionParticipaciones.puedeFraccionarElPago
        .estadoDelEspacioEconomicoEuropeoConAcuerdoDeAsistenciaMutua = true ∧
        ValoracionYExencionParticipaciones.puedeFraccionarElPago .otroEstado = false := by decide

/-- [LIS 19.1, párrafo 2.º] El fraccionamiento es en cinco partes anuales iguales: 200 € por fracción
sobre 1.000 €. -/
example :
    ValoracionYExencionParticipaciones.numeroDeFraccionesDelFraccionamiento = 5 ∧
      ValoracionYExencionParticipaciones.importeDeCadaFraccion (euros 1000) = euros 200 := by decide

/-- [LIS 19.1, párrafo 9.º] Si el valor del Estado de salida no refleja el de mercado, el valor fiscal
en España es el de mercado. -/
example :
    ValoracionYExencionParticipaciones.valorFiscalEnEspanaTrasLaImposicionDeSalida
      (euros 100) (euros 200) false = euros 200 := by decide

/-- [LIS 19.1, párrafo 9.º] Si lo refleja, se acepta el valor del Estado de salida. -/
example :
    ValoracionYExencionParticipaciones.valorFiscalEnEspanaTrasLaImposicionDeSalida
      (euros 100) (euros 200) true = euros 100 := by decide

/-- [LIS 19.2] La operación con residente en paraíso fiscal se valora por su valor de mercado y exige la
documentación del art. 18.3. -/
example :
    ValoracionYExencionParticipaciones.consecuenciasDeLaOperacionConParaisoFiscal true =
      ⟨true, true⟩ := by decide

/-- [LIS 19.2] Fuera del paraíso fiscal no se anuda ninguna de las dos consecuencias. -/
example :
    ValoracionYExencionParticipaciones.consecuenciasDeLaOperacionConParaisoFiscal false =
      ⟨false, false⟩ := by decide

/-- [LIS 21.10] El porcentaje de reducción por gastos de gestión es el 5 %. -/
example : ValoracionYExencionParticipaciones.porcentajeDeGastosDeGestion = 500 := by decide

/-- [LIS 21.1.a)] El porcentaje de participación que abre la exención es el 5 %. -/
example : ValoracionYExencionParticipaciones.participacionMinimaDelApartado1 = 500 := by decide

/-- [LIS 21.1.b)] El tipo nominal mínimo del impuesto extranjero es el 10 %. -/
example :
    ValoracionYExencionParticipaciones.tipoNominalMinimoDelImpuestoExtranjero = 1000 := by decide

/-- [LIS 17.1, párrafo 2.º] La variación por valor razonable no produce efectos fiscales mientras no
deba imputarse a la cuenta de pérdidas y ganancias ni a una cuenta de reservas. -/
example :
    ValoracionYExencionParticipaciones.laVariacionPorValorRazonableProduceEfectosFiscales false
        false = false ∧
      ValoracionYExencionParticipaciones.laVariacionPorValorRazonableProduceEfectosFiscales false
        true = true := by decide

/-- [LIS 21.3, párrafo 2.º] El apartado 3 exige el porcentaje el día de la transmisión: con el 4,99 %
ese día no hay renta exenta, por holgada que fuera la participación alcanzada después. -/
theorem sinElPorcentajeElDiaDeLaTransmisionNoHayRentaExenta :
    ValoracionYExencionParticipaciones.rentaExentaDeLaTransmision (euros 1000) 499 false true = 0 :=
  by decide

/-- [LIS 21.1, párrafo final] El dividendo de una distribución que genera gasto fiscalmente deducible en
la entidad pagadora no está exento, y el de la que no lo genera sí. -/
theorem elDividendoConGastoDeducibleEnLaPagadoraNoEstaExento (b : Bool) :
    ValoracionYExencionParticipaciones.esExentoElDividendo b = !b := rfl

/-- [LIS 21.9.a)] Las rentas del fondo de regulación de carácter público del mercado hipotecario nunca
gozan de la exención del art. 21. -/
theorem losFondosDeRegulacionNoGozanDeLaExencion :
    ValoracionYExencionParticipaciones.seAplicaLaExencionDelArticulo21
      { clase := .rentasDelFondoDeRegulacionDelMercadoHipotecario } = false := rfl

/-- [LIS 19.1] La afectación de los elementos a un establecimiento permanente en España impide integrar
renta alguna por el cambio de residencia, sea cual sea la diferencia de valoración. -/
theorem elCambioDeResidenciaNoIntegraRentaSiLosElementosQuedanAfectos
    (valorDeMercado valorFiscal : Saldo) :
    ValoracionYExencionParticipaciones.rentaDelCambioDeResidencia
      { quedanAfectosAUnEstablecimientoPermanenteEnEspana := true }
      valorDeMercado valorFiscal = 0 := by
  simp [ValoracionYExencionParticipaciones.rentaDelCambioDeResidencia,
    ValoracionYExencionParticipaciones.seIntegraLaDiferenciaDelCambioDeResidencia]

/-! ## 4. Reducciones y compensación de bases imponibles negativas (arts. 23-28, DA 15.ª) -/

/-- [LIS 23.1] Una patente que deriva de investigación y desarrollo, protegida según la normativa de
propiedad industrial, es reducible. -/
example : ({} : ReduccionesYCompensacionBIN.DatosDelActivo).esReducible = true := by decide

/-- [LIS 23.5] Una marca no abre la reducción, ni aunque derive de investigación y desarrollo y esté
protegida. -/
example :
    ({ activo := .marca } : ReduccionesYCompensacionBIN.DatosDelActivo).esReducible = false := by
  decide

/-- [LIS 23.1, párrafo 4.º] La transmisión del activo a una entidad vinculada no abre la reducción; la
cesión del derecho de uso sí, aunque la contraparte esté vinculada. -/
example :
    ({ via := .transmisionDelActivo, contraparteVinculada := true } :
          ReduccionesYCompensacionBIN.DatosDelActivo).esReducible = false ∧
      ({ via := .cesionDelDerechoDeUsoOExplotacion, contraparteVinculada := true } :
          ReduccionesYCompensacionBIN.DatosDelActivo).esReducible = true := by decide

/-- [LIS 23.1] El software avanzado registrado solo se reduce si deriva de investigación y desarrollo. -/
example :
    ({ activo := .softwareAvanzadoRegistrado, derivaDeInvestigacionYDesarrollo := false } :
        ReduccionesYCompensacionBIN.DatosDelActivo).esReducible = false := by decide

/-- [LIS 23.1.a)] Con todos los gastos propios, el coeficiente de nexo es 1 y el porcentaje de
reducción el 60 %. -/
example :
    (ReduccionesYCompensacionBIN.GastosDelActivo.mk 10000 0 0 0).porcentajeDeReduccion = 6000 := by
  decide

/-- [LIS 23.1] Sin gastos propios y con todo adquirido, el coeficiente de nexo es 0. -/
example :
    (ReduccionesYCompensacionBIN.GastosDelActivo.mk 0 0 0 10000).coeficienteDeNexo = 0 := by decide

/-- [LIS 23.1.a)] El numerador incrementa en un 30 % los gastos propios y la subcontratación no
vinculada, con el tope del denominador: 260 sobre 1.200. -/
example :
    (ReduccionesYCompensacionBIN.GastosDelActivo.mk 100 100 0 1000).numerador = 260 := by decide

/-- [LIS 23.1.a)] El numerador no puede superar al denominador, ni con la subcontratación no vinculada
duplicando el gasto propio. -/
example :
    (ReduccionesYCompensacionBIN.GastosDelActivo.mk 10000 10000 10000 10000).numerador = 26000 := by
  decide

/-- [LIS 23.2] Solo el exceso de los ingresos sobre los gastos no incorporados, las deducciones del
art. 12.2 y los gastos integrados es renta susceptible de reducción. -/
example :
    (ReduccionesYCompensacionBIN.RentasDelIntangible.mk 10000 1000 0 0).rentaSusceptibleDeReduccion =
      9000 := by decide

/-- [LIS 23.2] Cuando la suma alcanza a los ingresos no hay renta susceptible de reducción. -/
example :
    (ReduccionesYCompensacionBIN.RentasDelIntangible.mk 1000 1000 500 0).rentaSusceptibleDeReduccion =
      0 := by decide

/-- [LIS 23.1 y 23.2] Con 100.000 € de renta y 10.000 € de gastos propios, la reducción es de
60.000 €. -/
example :
    ({ rentas := { ingresos := euros 100000 }, gastos := { propios := 10000 } } :
        ReduccionesYCompensacionBIN.OperacionDelArt23).reduccion = euros 60000 := by decide

/-- [LIS 23.1 y 23.2] Con 39.000 € de renta y 5.000 € de gastos propios y 5.000 € adquiridos, el
coeficiente es 0,65 y la reducción de 39.000 €. -/
example :
    ReduccionesYCompensacionBIN.reduccionConElCoeficiente (euros 100000)
      (ReduccionesYCompensacionBIN.GastosDelActivo.mk 5000 0 0 5000) = euros 39000 := by decide

/-- [LIS 23.5] La renta de una marca no se reduce. -/
example :
    ReduccionesYCompensacionBIN.OperacionDelArt23.tieneDerechoALaReduccion
      { datos := { activo := .marca } } = false := by decide

/-- [LIS 23.3.d)] Sin los registros contables por cada activo no nace el derecho a la reducción. -/
example :
    ({ requisitos := { registrosContablesPorCadaActivo := false } } :
        ReduccionesYCompensacionBIN.OperacionDelArt23).tieneDerechoALaReduccion = false := by decide

/-- [LIS 23.3.a)] Entre vinculadas, generar gastos fiscalmente deducibles en el cedente cierra la
letra a). -/
example :
    ({ cesionarioUsaLosDerechosEnUnaActividadEconomica := true,
        losResultadosGeneranGastosDeduciblesEnElCedenteVinculado := true } :
        ReduccionesYCompensacionBIN.RequisitosDelArt23).cumpleLaLetraA true = false := by decide

/-- [LIS 25.1] El incremento de plantilla se mide en puntos básicos: de 100 a 103 personas es el 3 %. -/
example :
    ReduccionesYCompensacionBIN.incrementoDePlantillaEnPuntosBasicos 10000 10300 = 300 := by decide

/-- [LIS 25.1, párrafo 3.º] Una plantilla anterior nula da incremento 0, no infinito. -/
example : ReduccionesYCompensacionBIN.incrementoDePlantillaEnPuntosBasicos 0 500 = 0 := by decide

/-- [LIS 25.1, párrafo 3.º] Una reducción de plantilla no da incremento negativo. -/
example : ReduccionesYCompensacionBIN.incrementoDePlantillaEnPuntosBasicos 10000 9000 = 0 := by decide

/-- [LIS 25.1] Por debajo del 2 % de incremento la reducción es el 20 % general. -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 199).porcentaje = 2000 := by decide

/-- [LIS 25.1, párrafo 3.º] El 2 % exacto abre el tramo del 23 %: el precepto dice «en un mínimo de un
2 por ciento». -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 200).porcentaje = 2300 := by decide

/-- [LIS 25.1, párrafo 3.º] El 5 % exacto cierra el tramo del 23 % con la lectura adoptada. -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 500).porcentaje = 2300 := by decide

/-- [LIS 25.1, párrafo 3.º] Con la otra lectura, el 5 % exacto abre ya el del 26,5 %. -/
example :
    (ReduccionesYCompensacionBIN.tramoDePlantilla 500
      { elCincoPorCientoCierraElTramoDel23 := false }).porcentaje = 2650 := by decide

/-- [LIS 25.1, párrafo 3.º] Un punto básico más abre el del 26,5 %. -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 501).porcentaje = 2650 := by decide

/-- [LIS 25.1, párrafo 3.º] El 10 % exacto sigue en el 26,5 %. -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 1000).porcentaje = 2650 := by decide

/-- [LIS 25.1, párrafo 3.º] Por encima del 10 % la reducción es el 30 %. -/
example : (ReduccionesYCompensacionBIN.tramoDePlantilla 1001).porcentaje = 3000 := by decide

/-- [LIS 25.1] Con 100.000 € de incremento de fondos propios y 1.000.000 € de base positiva previa, la
reducción general es de 20.000 €. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 20000 := by
  decide

/-- [LIS 25.1, párrafo 3.º] Con un incremento de plantilla del 5 % la reducción es del 23 %. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 10500,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 23000 := by
  decide

/-- [LIS 25.1, párrafo 3.º] Con un incremento del 6 % la reducción es del 26,5 %. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 10600,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 26500 := by
  decide

/-- [LIS 25.1, párrafo 3.º] Con un incremento del 15 % la reducción es del 30 %. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 11500,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 30000 := by
  decide

/-- [LIS 25.1, párrafo 5.º] El tope general es el 20 % de la base positiva: 100.000 € sobre 1.000.000 €
recorta la reducción del 30 % (eran 300.000 €) a 200.000 €. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := 0,
                          alCierreSinLosResultadosDelEjercicio := euros 1000000 },
        plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 11500,
        baseImponiblePositivaPrevia := euros 400000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 80000 := by
  decide

/-- [LIS 25.1, párrafo 5.º] El tope de la microempresa es el 25 % de la base positiva: 12.500 € sobre
50.000 €. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        baseImponiblePositivaPrevia := euros 50000,
        importeNetoDeLaCifraDeNegociosInferiorAUnMillon := true } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 12500 := by
  decide

/-- [LIS 25.3] Aplicar el factor de agotamiento en el mismo período impositivo anula la reserva. -/
example :
    ({ aplicaFactorDeAgotamiento := true } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide

/-- [LIS 25.1.a)] Sin mantener el incremento de fondos propios tres años no hay reserva, salvo que
existan pérdidas contables. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        incrementoDeFondosPropiosMantenidoTresAnios := false,
        baseImponiblePositivaPrevia := euros 1000000 } :
          ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = 0 ∧
      ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                            alCierreSinLosResultadosDelEjercicio := euros 200000 },
          incrementoDeFondosPropiosMantenidoTresAnios := false, hayPerdidasContables := true,
          baseImponiblePositivaPrevia := euros 1000000 } :
          ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 20000 := by
  decide

/-- [LIS 25.1, párrafo 3.º] El incremento de plantilla que da un tramo incrementado ha de mantenerse
tres años: sin el mantenimiento, la reserva es cero. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 10600,
        incrementoDePlantillaMantenidoTresAnios := false,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide

/-- [LIS 25.1.b)] Sin dotar la reserva con separación y título apropiado no hay reducción. -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        reservaDotadaConSeparacionYTituloApropiado := false,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide

/-- [LIS 25.1.b), párrafo 2.º] La disposición de la reserva amparada por el párrafo segundo no incumple
la letra b). -/
example :
    ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                          alCierreSinLosResultadosDelEjercicio := euros 200000 },
        reservaIndisponibleDuranteTresAnios := false,
        disposicionAmparadaPorElParrafoSegundo := true,
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = euros 20000 := by
  decide

/-- [LIS 25.1] La entidad que no tributa al tipo de los apartados 1 o 6 del art. 29 no nace el derecho a
la reserva. -/
example :
    ({ tributaAlTipoDeLosApartados1o6DelArt29 := false,
        fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000,
                           alCierreSinLosResultadosDelEjercicio := euros 200000 },
        baseImponiblePositivaPrevia := euros 1000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide

/-- [LIS 25.4] El incumplimiento sobre una reducción ya practicada obliga a regularizar; sin reducción
practicada, no. -/
example :
    ReduccionesYCompensacionBIN.procedeLaRegularizacion
        { incrementoDeFondosPropiosMantenidoTresAnios := false } {} 1000 = true ∧
      ReduccionesYCompensacionBIN.procedeLaRegularizacion
        { incrementoDeFondosPropiosMantenidoTresAnios := false } {} 0 = false := by decide

/-- [LIS 26.1] Por debajo de 20 millones de euros de cifra de negocios el límite es el 70 %. -/
example :
    ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion (euros 19999999) = 7000 := by
  decide

/-- [LIS DA15] A partir de 20 millones exactos el límite baja al 50 %. -/
example :
    ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion (euros 20000000) = 5000 := by
  decide

/-- [LIS DA15] Por debajo de 60 millones sigue en el 50 %. -/
example :
    ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion (euros 59999999) = 5000 := by
  decide

/-- [LIS DA15] A partir de 60 millones exactos el límite es el 25 %. -/
example :
    ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion (euros 60000000) = 2500 := by
  decide

/-- [LIS 26.1] Con 2.000.000 € de base previa y 5.000.000 € de bases negativas pendientes, se compensa
el 70 %: 1.400.000 €. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 1400000 := by decide

/-- [LIS DA15] Con 20 millones de cifra de negocios el 50 % de 2.000.000 € son 1.000.000 €, que es
justamente el tope del art. 26.2. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 20000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 1000000 := by decide

/-- [LIS DA15 y 26.2] Con 60 millones el 25 % daría 500.000 €, pero el tope del millón del art. 26.2 lo
eleva: se compensa 1.000.000 €. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 60000000 } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 1000000 := by decide

/-- [LIS 26.2] El tope del millón se prorratea: 73 días dan 200.000 €. -/
example : ReduccionesYCompensacionBIN.topeMinimoDeCompensacionProrrateado 73 = euros 200000 := by
  decide

/-- [LIS 26.1, párrafo 4.º] La entidad que se extingue no tiene límite, salvo que la extinción sea
consecuencia de una reestructuración del capítulo VII. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000, seExtingueLaEntidad := true } :
          ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 2000000 ∧
      ({ baseImponiblePositivaPrevia := euros 2000000,
          basesImponiblesNegativasPendientes := euros 5000000, seExtingueLaEntidad := true,
          extincionPorReestructuracionDelCapituloVII := true } :
          ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 1400000 := by
  decide

/-- [LIS 26.3] La entidad de nueva creación compensa sin límite en los tres primeros períodos con base
positiva. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva := true } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 2000000 := by decide

/-- [LIS 26.4] Las tres letras concurren: mayoría adquirida después, participación previa inferior al
25 % y entidad patrimonial. No se compensa nada. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        circunstanciasDelApartado4 :=
          { adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true,
            participacionPreviaInferiorAlVeinticincoPorCiento := true,
            esEntidadPatrimonialDelArt5punto2 := true } } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = 0 := by decide

/-- [LIS 26.4] La prohibición del apartado 4 alcanza también a la entidad de nueva creación: no levanta
el límite, prohíbe compensar. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva := true,
        circunstanciasDelApartado4 :=
          { adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true,
            participacionPreviaInferiorAlVeinticincoPorCiento := true,
            sinActividadEconomicaEnLosTresMesesAnteriores := true } } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = 0 := by decide

/-- [LIS 26.4] Con solo la adquisición de la mayoría y la participación previa no se prohíbe compensar:
el precepto exige las tres letras. -/
example :
    ({ baseImponiblePositivaPrevia := euros 2000000,
        basesImponiblesNegativasPendientes := euros 5000000,
        circunstanciasDelApartado4 :=
          { adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true,
            participacionPreviaInferiorAlVeinticincoPorCiento := true } } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 1400000 := by decide

/-- [LIS 26.4.c)] Basta una de las cuatro circunstancias de la letra c). -/
example :
    ({ adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true,
        participacionPreviaInferiorAlVeinticincoPorCiento := true,
        dadaDeBajaEnElIndiceDeEntidades := true } :
        ReduccionesYCompensacionBIN.CircunstanciasDelArt26punto4).impidenLaCompensacion = true := by
  decide

/-- [LIS 26.1, párrafo 3.º] Las rentas de quitas y esperas no soportan la limitación: 50.000 € de rentas
sobre 100.000 € de base compensan las bases negativas sin tope. -/
example :
    ({ baseImponiblePositivaPrevia := euros 100000,
        basesImponiblesNegativasPendientes := euros 500000,
        rentasPorQuitasOEsperasDeAcuerdoConLosAcreedores := euros 50000 } :
        ReduccionesYCompensacionBIN.PeriodoDeCompensacion).compensacion = euros 100000 := by decide

/-- [LIS 25.1] Cada tramo de la reserva de capitalización tiene su porcentaje: 20, 23, 26,5 y 30. -/
theorem losPorcentajesDeLosCuatroTramosSonLosDeLaLey :
    (ReduccionesYCompensacionBIN.tramoDePlantilla 0).porcentaje = 2000 ∧
      (ReduccionesYCompensacionBIN.tramoDePlantilla 200).porcentaje = 2300 ∧
        (ReduccionesYCompensacionBIN.tramoDePlantilla 501).porcentaje = 2650 ∧
          (ReduccionesYCompensacionBIN.tramoDePlantilla 1001).porcentaje = 3000 := by decide

/-- [LIS 23.1] La reducción del patent box llega como máximo al 60 % de la renta: con el coeficiente de
nexo a pleno rendimiento, 100.000 € de renta dan 60.000 €. -/
theorem elPatentBoxNoReduceMasDelSesentaPorCiento :
    ReduccionesYCompensacionBIN.reduccionConElCoeficiente (euros 100000)
      (ReduccionesYCompensacionBIN.GastosDelActivo.mk 10000 0 0 0) = euros 60000 := by decide

/-- [LIS 26.1, párrafo 3.º] La compensación con cargo a las rentas de quitas y esperas no supera nunca la
base imponible positiva previa. -/
theorem laCompensacionPorQuitasNoSuperaLaBase
    (p : ReduccionesYCompensacionBIN.PeriodoDeCompensacion) :
    p.compensacionPorQuitasOEsperas ≤ p.baseImponiblePositivaPrevia :=
  Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)

/-- [LIS 26.2] El tope mínimo de compensación es el millón de euros del período completo y 200.000 € en
un período de 73 días. -/
theorem elTopeDeCompensacionEsElMillonProrrateado :
    ReduccionesYCompensacionBIN.topeMinimoDeCompensacion = euros 1000000 ∧
      ReduccionesYCompensacionBIN.topeMinimoDeCompensacionProrrateado 365 = euros 1000000 ∧
        ReduccionesYCompensacionBIN.topeMinimoDeCompensacionProrrateado 73 = euros 200000 := by
  decide

/-- [LIS 26.1 y DA15] El límite de compensación nunca baja del 25 % ni sube del 70 %. -/
theorem elLimiteDeCompensacionEstaEntreElVeinticincoYElSetentaPorCiento (incn : Centimos) :
    2500 ≤ ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion incn ∧
      ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion incn ≤ 7000 := by
  unfold ReduccionesYCompensacionBIN.porcentajeDelLimiteDeCompensacion
  split
  · decide
  · split
    · decide
    · decide

/-! ## 5. Tipos, cuota y deducciones (arts. 29-41, DT 44.ª y DA 14.ª) -/

/-- [LIS 29.1] El tipo general es el 25 %. -/
example : TiposCuotaYDeducciones.tipoGeneral = 2500 := by decide

/-- [LIS 29.1, párrafo 5.º] El tipo de la entidad de nueva creación es el 15 %. -/
example : TiposCuotaYDeducciones.tipoDeNuevaCreacion = 1500 := by decide

/-- [LIS 29.1, párrafo 4.º] El tipo de la entidad de reducida dimensión es el 20 %. -/
example : TiposCuotaYDeducciones.tipoDeReducidaDimension = 2000 := by decide

/-- [LIS DT44.1.a)] En 2025 la microempresa tributa al 21 % hasta 50.000 € y al 22 % el resto. -/
example : (TiposCuotaYDeducciones.escalaDeMicroempresas 2025).tipoDelPrimerTramo = 2100 := by decide

/-- [LIS DT44.2.a)] En 2026 la escala es 19 % y 21 %. -/
example : (TiposCuotaYDeducciones.escalaDeMicroempresas 2026).tipoDelPrimerTramo = 1900 := by decide

/-- [LIS DT44.2.a)] El segundo tramo de 2026 es el 21 %. -/
example : (TiposCuotaYDeducciones.escalaDeMicroempresas 2026).tipoDelResto = 2100 := by decide

/-- [LIS 29.1.a) y b)] Desde 2027 rige la escala del art. 29.1: 17 % y 20 %. -/
example : (TiposCuotaYDeducciones.escalaDeMicroempresas 2027).tipoDelPrimerTramo = 1700 := by decide

/-- [LIS 29.1] La escala del art. 29.1 sobre 100.000 € da 8.500 + 10.000 = 18.500 €. -/
example : (TiposCuotaYDeducciones.escalaDelArt29).cuota 365 (euros 100000) = euros 18500 := by decide

/-- [LIS DT44.1.a)] La misma base en 2025 paga 21.500 €. -/
example : (TiposCuotaYDeducciones.escalaDe2025).cuota 365 (euros 100000) = euros 21500 := by decide

/-- [LIS DT44.2.a)] Y en 2026, 20.000 €. -/
example : (TiposCuotaYDeducciones.escalaDe2026).cuota 365 (euros 100000) = euros 20000 := by decide

/-- [LIS 29.1] Con la base en el límite del primer tramo, todo tributa al 17 %. -/
example : (TiposCuotaYDeducciones.escalaDelArt29).cuota 365 (euros 50000) = euros 8500 := by decide

/-- [LIS 29.1] Un euro por encima del límite paga 20 céntimos al tipo del resto. -/
example : (TiposCuotaYDeducciones.escalaDelArt29).cuota 365 (euros 50001) = eurosC 8500 20 := by
  decide

/-- [LIS 29.1, párrafo 3.º] En un período de 182 días el límite del primer tramo se prorratea: la cuota
baja a 19.252,05 euros. -/
example : (TiposCuotaYDeducciones.escalaDelArt29).cuota 182 (euros 100000) = eurosC 19252 5 := by
  decide

/-- [LIS DT44.1.b) a 4] El tipo de la reducida dimensión baja del 24 % de 2025 al 20 % desde 2029. -/
example :
    TiposCuotaYDeducciones.tipoDeReducidaDimensionEn 2025 = 2400 ∧
      TiposCuotaYDeducciones.tipoDeReducidaDimensionEn 2026 = 2300 ∧
        TiposCuotaYDeducciones.tipoDeReducidaDimensionEn 2027 = 2200 ∧
          TiposCuotaYDeducciones.tipoDeReducidaDimensionEn 2028 = 2100 ∧
            TiposCuotaYDeducciones.tipoDeReducidaDimensionEn 2029 = 2000 := by decide

/-- [LIS 29.2] La minoración de tres puntos no lleva el tipo por encima del 20 %. -/
example : TiposCuotaYDeducciones.tipoMinoradoEnTresPuntos 2500 = 2000 := by decide

/-- [LIS 29.2] Por debajo del 20 % la minoración sí opera: 17 − 3 = 14 %. -/
example : TiposCuotaYDeducciones.tipoMinoradoEnTresPuntos 1700 = 1400 := by decide

/-- [LIS 30bis.1, párrafo 4.º] El redondeo por exceso al punto entero lleva 12,51 % a 13 %. -/
example : TiposCuotaYDeducciones.redondeoPorExcesoAlPuntoEntero 1251 = 1300 := by decide

/-- [LIS 40.3] El redondeo por defecto al punto entero deja 12,59 % en 12 %. -/
example : TiposCuotaYDeducciones.redondeoPorDefectoAlPuntoEntero 1259 = 1200 := by decide

/-- [LIS 29.1] Una entidad con 20 millones de cifra de negocios tributa al tipo general. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2500 := by decide

/-- [LIS 29.1] Una microempresa de 2026 no pasa del 21 %: el 19 % de la escala transitoria no es su
techo. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { incnDelPeriodoAnterior := euros 500000 }).tipoMaximo = 2100 := by decide

/-- [LIS 29.1, párrafo 5.º] La entidad de nueva creación en su primer período con base positiva tributa
al 15 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { esDeNuevaCreacion := true, periodosAnterioresConBaseImponiblePositiva := 0,
        incnDelPeriodoAnterior := euros 200000 }).tipoMaximo = 1500 := by decide

/-- [LIS 29.1, párrafos 5.º y 7.º] En el tercer período con base positiva ya no: vuelve al tipo
general. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { esDeNuevaCreacion := true, periodosAnterioresConBaseImponiblePositiva := 2,
        incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2500 := by decide

/-- [LIS 29.1, párrafo 7.º] La entidad de nueva creación que forma parte de un grupo no accede al
15 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { esDeNuevaCreacion := true, periodosAnterioresConBaseImponiblePositiva := 0,
        formaParteDeUnGrupo := true, incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2500 :=
  by decide

/-- [LIS 29.1, párrafo 6.º] Tampoco si la actividad la realizaba antes una persona física con
participación mayoritaria. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { esDeNuevaCreacion := true, periodosAnterioresConBaseImponiblePositiva := 0,
        laActividadSeHabiaEjercidoAntesPorPersonaFisicaConParticipacionMayoritaria := true,
        incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2500 := by decide

/-- [LIS 29.3] La entidad de la Ley 49/2002 tributa al 10 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .entidadSinFinesLucrativosLey49 }).tipoMaximo = 1000 := by decide

/-- [LIS 29.5] El fondo de pensiones tributa al 0 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {} { clase := .fondoDePensiones }).tipoMaximo = 0 := by
  decide

/-- [LIS 29.6] La entidad de crédito tributa al 30 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {} { clase := .entidadDeCredito }).tipoMaximo = 3000 :=
  by decide

/-- [LIS 29.6, párrafo 3.º] El almacenamiento de hidrocarburos de terceros tributa al 25 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .entidadDeAlmacenamientoDeHidrocarburosDeTerceros }).tipoMaximo = 2500 := by
  decide

/-- [LIS 29.2] La cooperativa fiscalmente protegida, minorada en tres puntos, no supera el 20 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .cooperativaFiscalmenteProtegida,
        incnDelPeriodoAnterior := euros 20000000 }).tipoMaximo = 2000 := by decide

/-- [LIS 29.2, párrafo 2.º] Los resultados extracooperativos de la cooperativa de crédito tributan al
30 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .cooperativaDeCredito, esResultadoExtracooperativo := true }).tipoMaximo = 3000 :=
  by decide

/-- [LIS 29.4.a)] La sociedad de inversión de capital variable con 500 accionistas durante 300 días
tributa al 1 %. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .sociedadDeInversionDeCapitalVariable,
        accionistas := { numeroDeAccionistasComputables := 500,
                         diasEnQueConcurreElNumeroMinimo := 300 } }).tipoMaximo = 100 := by decide

/-- [LIS 29.4.a).2.º] Con el número mínimo concurrente sólo dos tercios del período, vuelve al régimen
del apartado 1. -/
example :
    (TiposCuotaYDeducciones.tipoDeGravamen {}
      { clase := .sociedadDeInversionDeCapitalVariable,
        incnDelPeriodoAnterior := euros 20000000,
        accionistas := { numeroDeAccionistasComputables := 500,
                         diasEnQueConcurreElNumeroMinimo := 200 } }).tipoMaximo = 2500 := by decide

/-- [LIS 30bis.1] Con 20 millones de cifra de negocios y una cuota líquida de 100.000 € sobre una base de
un millón, la tributación mínima del 15 % eleva la cuota a 150.000 €. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente := { incnDelPeriodoAnterior := euros 30000000,
                           incnDeLosDoceMesesAnteriores := euros 20000000 } }
      (euros 100000) = euros 150000 := by decide

/-- [LIS 30bis.1] Si la cuota líquida ya supera el mínimo, no se toca. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente := { incnDelPeriodoAnterior := euros 30000000,
                           incnDeLosDoceMesesAnteriores := euros 20000000 } }
      (euros 200000) = euros 200000 := by decide

/-- [LIS 30bis.1, párrafo 1.º] Por debajo de 20 millones de cifra de negocios y fuera de la
consolidación, la tributación mínima no se aplica. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente := { incnDelPeriodoAnterior := euros 30000000,
                           incnDeLosDoceMesesAnteriores := euros 19999999 } }
      (euros 100000) = euros 100000 := by decide

/-- [LIS 30bis.1, párrafo 1.º] La consolidación fiscal sujeta a la tributación mínima aunque la cifra de
negocios sea pequeña. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente := { incnDelPeriodoAnterior := euros 30000000,
                           tributaEnElRegimenDeConsolidacionFiscal := true } }
      (euros 100000) = euros 150000 := by decide

/-- [LIS 30bis.1, párrafo 1.º] Las SOCIMI están excluidas de la tributación mínima. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente :=
          { clase := .sociedadAnonimaCotizadaDeInversionInmobiliaria,
            incnDelPeriodoAnterior := euros 30000000,
            incnDeLosDoceMesesAnteriores := euros 20000000 } }
      (euros 100000) = euros 100000 := by decide

/-- [LIS 30bis.1, párrafo 2.º] La entidad que tributa al 1 % del art. 29.4 queda excluida de la
tributación mínima. -/
example :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
      { baseImponible := euros 1000000,
        contribuyente := { clase := .fondoDeRegulacionDelMercadoHipotecario,
                           incnDelPeriodoAnterior := euros 30000000,
                           incnDeLosDoceMesesAnteriores := euros 20000000 } }
      (euros 100000) = euros 100000 := by decide

/-- [LIS 30bis.1, párrafo 6.º] La base de la cuota líquida mínima excluye la parte de la Zona Especial
Canaria y la Reserva por Inversiones: 1.000.000 − 200.000 − 300.000 = 500.000 €. -/
example :
    TiposCuotaYDeducciones.TributacionMinima.baseDeLaCuotaLiquidaMinima
      { baseImponible := euros 1000000, baseImponibleDeLaZonaEspecialCanaria := euros 200000,
        reservaPorInversiones := euros 300000 } = euros 500000 := by decide

/-- [LIS 33.1] El porcentaje de la bonificación de Ceuta y Melilla es el 60 % desde 2026 y el 50 %
antes. -/
example :
    TiposCuotaYDeducciones.porcentajeDeLaBonificacionDeCeutaYMelilla 2026 = 6000 ∧
      TiposCuotaYDeducciones.porcentajeDeLaBonificacionDeCeutaYMelilla 2025 = 5000 := by decide

/-- [LIS 33.1] Sobre 100.000 € de rentas al 25 %, la cuota es 25.000 € y la bonificación del 60 %,
15.000 €. -/
example :
    TiposCuotaYDeducciones.bonificacionPorRentasDeCeutaYMelilla
      { rentasObtenidasAlli := euros 100000 } 2500 2026 = euros 15000 := by decide

/-- [LIS 33.1] El mismo supuesto en 2025 bonifica 12.500 €. -/
example :
    TiposCuotaYDeducciones.bonificacionPorRentasDeCeutaYMelilla
      { rentasObtenidasAlli := euros 100000 } 2500 2025 = euros 12500 := by decide

/-- [LIS 33.1] Sin operar efectiva y materialmente no hay bonificación. -/
example :
    TiposCuotaYDeducciones.bonificacionPorRentasDeCeutaYMelilla
      { operaEfectivaYMaterialmente := false, rentasObtenidasAlli := euros 100000 } 2500 2026 =
      0 := by decide

/-- [LIS 33.2, párrafo 3.º] Las operaciones aisladas no determinan rentas obtenidas en Ceuta o Melilla. -/
example :
    TiposCuotaYDeducciones.EntidadEnCeutaOMelilla.rentasObtenidasEnCeutaOMelilla
      { rentasObtenidasAlli := euros 100000, esOperacionAislada := true } = 0 := by decide

/-- [LIS 33.3] El importe presunto por persona empleada es 120.000 € en los dos primeros períodos del
lugar fijo de negocios y 60.000 € después. -/
example :
    TiposCuotaYDeducciones.EntidadEnCeutaOMelilla.importePresuntoPorPersonaEmpleada
        { periodosDesdeElEstablecimientoDelLugarFijo := 1 } = euros 120000 ∧
      TiposCuotaYDeducciones.EntidadEnCeutaOMelilla.importePresuntoPorPersonaEmpleada
        { periodosDesdeElEstablecimientoDelLugarFijo := 2 } = euros 60000 := by decide

/-- [LIS 33.3] La presunción por el lugar fijo de negocios se acota por el importe por persona empleada
y por el total: tres personas en un período ya avanzado dan 180.000 €. -/
example :
    TiposCuotaYDeducciones.EntidadEnCeutaOMelilla.rentasPresuntas
      { personasEmpleadasAJornadaCompleta := 3, periodosDesdeElEstablecimientoDelLugarFijo := 5,
        rentasObtenidasAlli := euros 500000 } = euros 180000 := by decide

/-- [LIS 39.1] Si las deducciones de los arts. 35 y 36 no exceden del 10 % de la cuota, el límite
conjunto es el 25 %. -/
example :
    TiposCuotaYDeducciones.porcentajeDelLimiteConjunto (euros 100000) (euros 10000) = 25 := by
  decide

/-- [LIS 39.1] Un céntimo más sobre el 10 % eleva el límite al 50 %. -/
example :
    TiposCuotaYDeducciones.porcentajeDelLimiteConjunto (euros 100000) (eurosC 10000 1) = 50 := by
  decide

/-- [LIS 39.1] El límite conjunto de 100.000 € de cuota es 25.000 €. -/
example :
    TiposCuotaYDeducciones.limiteConjuntoDeLasDeducciones (euros 100000) 0 = euros 25000 := by
  decide

/-- [LIS 39.1] Con el límite elevado al 50 %, son 50.000 €. -/
example :
    TiposCuotaYDeducciones.limiteConjuntoDeLasDeducciones (euros 100000) (euros 10001) =
      euros 50000 := by decide

/-- [LIS 39.1] Una deducción de 40.000 € sólo se aplica hasta el límite de 25.000 €. -/
example :
    TiposCuotaYDeducciones.deduccionesAplicablesEnElPeriodo (euros 40000) (euros 100000) 0 =
      euros 25000 := by decide

/-- [LIS 39.1] Una de 20.000 € se aplica íntegra. -/
example :
    TiposCuotaYDeducciones.deduccionesAplicablesEnElPeriodo (euros 20000) (euros 100000) 0 =
      euros 20000 := by decide

/-- [LIS 39.1] El plazo de aplicación es de 15 años, y de 18 para la deducción del art. 35. -/
example :
    TiposCuotaYDeducciones.aniosDeAplicacionDeLasDeducciones false = 15 ∧
      TiposCuotaYDeducciones.aniosDeAplicacionDeLasDeducciones true = 18 := by decide

/-- [LIS 40.2] El porcentaje del pago fraccionado del apartado 2 es el 18 %. -/
example : TiposCuotaYDeducciones.porcentajeDel40_2 = 18 := by decide

/-- [LIS 40.2] La base del pago fraccionado resta deducciones, bonificaciones y retenciones del último
período: 100.000 − 20.000 − 10.000 = 70.000 €. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.baseDel40_2
      { cuotaIntegraDelUltimoPeriodo := euros 100000,
        deduccionesYBonificacionesDelUltimoPeriodo := euros 20000,
        retencionesEIngresosACuentaDelUltimoPeriodo := euros 10000 } = euros 70000 := by decide

/-- [LIS 40.2] El pago fraccionado del 18 % sobre esa base es 12.600 €. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.importeDel40_2
      { cuotaIntegraDelUltimoPeriodo := euros 100000,
        deduccionesYBonificacionesDelUltimoPeriodo := euros 20000,
        retencionesEIngresosACuentaDelUltimoPeriodo := euros 10000 } = euros 12600 := by decide

/-- [LIS 40.3] Cinco séptimos del tipo del 25 % son 1.785 puntos básicos. -/
example : TiposCuotaYDeducciones.cincoSeptimosDelTipo 2500 = 1785 := by decide

/-- [LIS 40.3] Con el redondeo por defecto al punto entero, el porcentaje es el 17 %. -/
example : TiposCuotaYDeducciones.porcentajeDel40_3 {} 2500 = 1700 := by decide

/-- [LIS 40.3] Con la otra lectura del redondeo, el 17,85 %. -/
example :
    TiposCuotaYDeducciones.porcentajeDel40_3
      { elRedondeoDelPorcentajeDelPagoFraccionadoAlcanzaAlProducto := false } 2500 = 1785 := by
  decide

/-- [LIS 40.3] Sin mínimo, el pago fraccionado del apartado 3 sobre 100.000 € es 17.000 €. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.importeDel40_3 {}
      { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 100000,
        tipoDeGravamen := 2500 } = euros 17000 := by decide

/-- [LIS DA14.1.a)] El porcentaje del pago fraccionado mínimo es el 23 %, y el 25 % para las entidades
del art. 29.6. -/
example :
    TiposCuotaYDeducciones.porcentajeDelPagoFraccionadoMinimo false = 23 ∧
      TiposCuotaYDeducciones.porcentajeDelPagoFraccionadoMinimo true = 25 := by decide

/-- [LIS DA14.1.b)] Diecinueve veinteavos del 25 % son 2.375 puntos, redondeados por exceso a 2.400. -/
example : TiposCuotaYDeducciones.porcentajeDel40_3ConMinimo {} 2500 = 2400 := by decide

/-- [LIS DA14.1] Con 20 millones de cifra de negocios la entidad está sujeta al mínimo: el 24 % de
100.000 € (24.000 €) supera al 23 % de 50.000 € (11.500 €) y es lo que se ingresa. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.importeDelPagoFraccionadoConMinimo {}
      { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 100000,
        incnDeLosDoceMesesAnteriores := euros 20000000,
        resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 50000 } = euros 24000 := by decide

/-- [LIS DA14.1] Con una base pequeña el mínimo del 23 % sobre el resultado positivo eleva el ingreso:
sobre 10.000 € de base son 2.400 €, y el mínimo, 11.500 €. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.importeDelPagoFraccionadoConMinimo {}
      { modalidad := .baseImponibleDelPeriodo, baseImponibleDelPeriodo := euros 10000,
        incnDeLosDoceMesesAnteriores := euros 20000000,
        resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 50000 } = euros 11500 := by decide

/-- [LIS DA14.1.a)] El resultado positivo computable resta exclusivamente los pagos fraccionados
anteriores: 50.000 − 20.000 = 30.000 €. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.resultadoPositivoComputable
      { resultadoPositivoDeLaCuentaDePerdidasYGanancias := euros 50000,
        pagosFraccionadosAnteriores := euros 20000,
        bonificacionesDelCapituloIII := euros 5000 } = euros 30000 := by decide

/-- [LIS 40.3, párrafo 6.º] La modalidad del apartado 3 es obligatoria por encima de 6 millones de
euros, y no con 6 millones exactos. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.esObligatoriaLaModalidadDel40_3
        { incnDeLosDoceMesesAnteriores := euros 6000000 } = false ∧
      TiposCuotaYDeducciones.PagoFraccionado.esObligatoriaLaModalidadDel40_3
        { incnDeLosDoceMesesAnteriores := euros 6000001 } = true := by decide

/-- [LIS 40.1] El fondo de pensiones no está obligado a efectuar el pago fraccionado. -/
example :
    TiposCuotaYDeducciones.PagoFraccionado.estaObligadaARealizarlo { clase := .fondoDePensiones } =
      false := by decide

/-- [LIS 40.3] Los pagos fraccionados son tres: abril, octubre y diciembre, el día 20. -/
example :
    TiposCuotaYDeducciones.mesesDelPagoFraccionado.length = 3 ∧
      TiposCuotaYDeducciones.esDiaDePagoFraccionado ⟨2026, 4, 20⟩ = true ∧
        TiposCuotaYDeducciones.esDiaDePagoFraccionado ⟨2026, 4, 21⟩ = false := by decide

/-- [LIS DA14.1] El umbral del pago fraccionado mínimo es de 10 millones de euros. -/
example : TiposCuotaYDeducciones.umbralDelPagoFraccionadoMinimo = euros 10000000 := by decide

/-- [LIS 30bis.1] La tributación mínima nunca reduce la cuota líquida: solo la eleva o la deja como
estaba. -/
theorem laTributacionMinimaNuncaReduceLaCuota
    (t : TiposCuotaYDeducciones.TributacionMinima) (cuotaLiquida : Centimos) :
    cuotaLiquida ≤ TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1 t cuotaLiquida := by
  unfold TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1
  split
  · exact le_maxCentimos_izq _ _
  · exact Nat.le_refl cuotaLiquida

/-- [LIS 30bis.1] Fuera de los supuestos del precepto no hay cuota líquida mínima: la cuota queda
intacta. -/
theorem fueraDeLosSupuestosNoHayTributacionMinima
    (t : TiposCuotaYDeducciones.TributacionMinima) (cuotaLiquida : Centimos)
    (h : t.sujetoALaCuotaLiquidaMinima = false) :
    TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1 t cuotaLiquida = cuotaLiquida := by
  simp [TiposCuotaYDeducciones.cuotaLiquidaConMinimoDelApartado1, h]

/-- [LIS 39.1] Sin deducciones de los arts. 35 y 36 por encima del 10 % de la cuota, el límite conjunto de
las deducciones del capítulo IV es el 25 % de la cuota íntegra minorada. -/
theorem elLimiteConjuntoEsElVeinticincoPorCiento
    (cuotaIntegraMinorada deduccionesDelPeriodo : Centimos)
    (h : deduccionesDelPeriodo ≤ aplicarPorcentaje cuotaIntegraMinorada 10) :
    TiposCuotaYDeducciones.limiteConjuntoDeLasDeducciones cuotaIntegraMinorada
        deduccionesDelPeriodo =
      aplicarPorcentaje cuotaIntegraMinorada 25 := by
  have h' : ¬ aplicarPorcentaje cuotaIntegraMinorada 10 < deduccionesDelPeriodo := Nat.not_lt.mpr h
  simp [TiposCuotaYDeducciones.limiteConjuntoDeLasDeducciones,
    TiposCuotaYDeducciones.porcentajeDelLimiteConjunto, h']

/-- [LIS 40.2] El pago fraccionado del apartado 2 es exactamente el 18 % de su base. -/
theorem elPagoFraccionadoDelApartado2EsElDieciochoPorCiento
    (p : TiposCuotaYDeducciones.PagoFraccionado) :
    p.importeDel40_2 = aplicarPorcentaje p.baseDel40_2 18 := rfl

/-- [LIS DA14.1] Sujeta la entidad al pago fraccionado mínimo y elegida la modalidad del apartado 3, la
cantidad a ingresar nunca es inferior a la del pago fraccionado ordinario. -/
theorem elMinimoDeLaDaCatorceNoReduceElPagoFraccionado
    (cr : TiposCuotaYDeducciones.Criterios) (p : TiposCuotaYDeducciones.PagoFraccionado)
    (h : p.sujetoAlPagoFraccionadoMinimo = true) (hm : p.modalidad = .baseImponibleDelPeriodo) :
    p.importeDel40_3 cr ≤ p.importeDelPagoFraccionadoConMinimo cr := by
  unfold TiposCuotaYDeducciones.PagoFraccionado.importeDelPagoFraccionadoConMinimo
  rw [ite_eq_left (by simp [h, hm])]
  exact le_maxCentimos_izq _ _

/-- [LIS DA14.1.a)] Para la entidad que no aplica el tipo del primer párrafo del apartado 6 del art. 29,
el pago fraccionado mínimo es el 23 % del resultado positivo computable. -/
theorem elPagoFraccionadoMinimoEsElVeintitresPorCiento
    (p : TiposCuotaYDeducciones.PagoFraccionado)
    (h : p.esEntidadDelApartado6DelArt29 = false) :
    p.importeDelPagoFraccionadoMinimo =
      aplicarPorcentaje p.resultadoPositivoComputable 23 := by
  simp [TiposCuotaYDeducciones.PagoFraccionado.importeDelPagoFraccionadoMinimo,
    TiposCuotaYDeducciones.porcentajeDelPagoFraccionadoMinimo, h]

/-- [LIS 33.1] La bonificación de Ceuta y Melilla es del 60 % desde 2026 y del 50 % antes. -/
theorem laBonificacionDeCeutaYMelillaDependeDelAnio :
    TiposCuotaYDeducciones.porcentajeDeLaBonificacionDeCeutaYMelilla 2026 = 6000 ∧
      TiposCuotaYDeducciones.porcentajeDeLaBonificacionDeCeutaYMelilla 2025 = 5000 := by decide

/-! ## 6. Regímenes especiales de las empresas (arts. 42-54 y 101-117) -/

/-- [LIS 48.2.a)] El régimen del arrendamiento de vivienda exige ocho viviendas arrendadas u ofrecidas en
todo momento. -/
example :
    RegimenesEspecialesEmpresas.EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo
      { viviendas := List.replicate 8 {} } = true := by decide

/-- [LIS 48.2.a)] Con siete no se alcanza el mínimo. -/
example :
    RegimenesEspecialesEmpresas.EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo
      { viviendas := List.replicate 7 {} } = false := by decide

/-- [LIS 48.2.d)] El 55 % exacto de las rentas basta: la frontera está dentro. -/
example : RegimenesEspecialesEmpresas.representaAlMenosEl55PorCiento 55 100 = true := by decide

/-- [LIS 48.2.d)] El 54 % no basta. -/
example : RegimenesEspecialesEmpresas.representaAlMenosEl55PorCiento 54 100 = false := by decide

/-- [LIS 49.1] Ocho viviendas de 800 € de renta bonificable al 25 % dan una cuota de 1.600 € y una
bonificación del 40 %, 640 €. -/
example :
    RegimenesEspecialesEmpresas.bonificacionDelPeriodo 2500
      RegimenesEspecialesEmpresas.entidadConOchoViviendas = euros 640 := by decide

/-- [LIS 48.2.a)] Con siete viviendas no hay bonificación, por mucha cuota que corresponda. -/
example :
    RegimenesEspecialesEmpresas.bonificacionDelPeriodo 2500
      { RegimenesEspecialesEmpresas.entidadConOchoViviendas with
        viviendas := RegimenesEspecialesEmpresas.ochoViviendas.drop 1 } = 0 := by decide

/-- [LIS 48.2] La entidad con ocho viviendas cumple el doble porcentaje del 55 %, por las rentas (8.000
sobre 8.000) y por el activo (1.600.000 sobre 2.000.000). -/
example :
    RegimenesEspecialesEmpresas.EntidadArrendadoraDeVivienda.cumpleElRequisitoDeLosPorcentajes
      RegimenesEspecialesEmpresas.entidadConOchoViviendas = true := by decide

/-- [LIS 48.2.d)] Por la vía del activo también se cumple: 1.200.000 sobre 2.000.000 es el 60 %,
aunque las rentas bonificables sean nulas. -/
example :
    RegimenesEspecialesEmpresas.EntidadArrendadoraDeVivienda.cumpleElRequisitoDeLosPorcentajes
      { RegimenesEspecialesEmpresas.entidadConOchoViviendas with
        rentasSusceptiblesDeBonificacion := 0 } = true := by decide

/-- [LIS 48.4] El régimen de consolidación fiscal no impide optar por el del arrendamiento de vivienda;
cualquier otro régimen del título VII sí. -/
example :
    RegimenesEspecialesEmpresas.impideOptarPorElArrendamientoDeVivienda .consolidacionFiscal =
        false ∧
      RegimenesEspecialesEmpresas.impideOptarPorElArrendamientoDeVivienda .otroDeLosDelTituloVII =
        true := by decide

/-- [LIS 48.2.b)] La permanencia mínima de tres años se cumple con tres exactos y no con dos. -/
example :
    RegimenesEspecialesEmpresas.Vivienda.cumpleLaPermanencia
        { aniosDePermanenciaComputables := 3 } = true ∧
      RegimenesEspecialesEmpresas.Vivienda.cumpleLaPermanencia
        { aniosDePermanenciaComputables := 2 } = false := by decide

/-- [LIS 49.2] La renta bonificable de cada vivienda es el ingreso íntegro menos los gastos directamente
relacionados y la parte proporcional de los generales: 1.000 − 200 − 100 = 700 €. -/
example : RegimenesEspecialesEmpresas.viviendaDeEjemplo.rentaBonificable = euros 700 := by decide

/-- [LIS 49.1, párrafo 2.º] La renta bonificada no puede ser base de la reserva de capitalización. -/
example :
    RegimenesEspecialesEmpresas.reservaDeCapitalizacionSobreLaRenta true (euros 10000) = 0 := by
  decide

/-- [LIS 49.3] Los dividendos distribuidos con cargo a rentas bonificadas gozan de la exención del art.
21 sólo sobre el 50 % de su importe; el primer beneficio distribuido se rige por la regla general. -/
example :
    RegimenesEspecialesEmpresas.exencionDelDividendo false (euros 10000) = euros 5000 ∧
      RegimenesEspecialesEmpresas.exencionDelDividendo true (euros 10000) = euros 10000 := by decide

/-- [LIS 48.2.b)] El incumplimiento de la permanencia obliga a ingresar todas las bonificaciones
aplicadas. -/
example :
    RegimenesEspecialesEmpresas.importeAIngresarPorIncumplimientoDeLaPermanencia (euros 640) =
      euros 640 := by decide

/-- [LIS 101.1] El umbral de los 10 millones es estricto: una cifra de exactamente 10 millones no da
acceso a los incentivos. -/
example : RegimenesEspecialesEmpresas.entidadEnElUmbral.cumpleElUmbral = false := by decide

/-- [LIS 101.1] Justo por debajo del umbral, la entidad sí accede. -/
example : RegimenesEspecialesEmpresas.entidadBajoElUmbral.cumpleElUmbral = true := by decide

/-- [LIS 101.3] Dentro de un grupo se computa la cifra del conjunto: la del grupo pequeño sí está por
debajo del umbral. -/
example : RegimenesEspecialesEmpresas.entidadDeUnGrupoPequenio.cumpleElUmbral = true := by decide

/-- [LIS 101.2] Elevar al año una cifra de medio año la duplica: 5 millones en medio año computan como
10 millones y no dan acceso. -/
example :
    RegimenesEspecialesEmpresas.elevarAlAnioLaCifraDeNegocios (euros 5000000) 5000 =
      euros 10000000 := by decide

/-- [LIS 101.4] La prórroga de tres períodos alcanza al segundo y al tercero siguientes al del umbral,
no al cuarto. -/
example :
    RegimenesEspecialesEmpresas.entidadEnLaProrroga.esEntidadDeReducidaDimension = true ∧
      RegimenesEspecialesEmpresas.entidadFueraDeLaProrroga.esEntidadDeReducidaDimension = false := by
  decide

/-- [LIS 101.1, párrafo 2.º] La entidad patrimonial no es de reducida dimensión aunque su cifra sea de 5
millones. -/
example :
    RegimenesEspecialesEmpresas.entidadPatrimonial.esEntidadDeReducidaDimension = false := by decide

/-- [LIS 105.1] La reserva de nivelación es el 10 % de la base positiva: 100.000 € sobre un millón. -/
example : RegimenesEspecialesEmpresas.minoracionEfectiva (euros 1000000) 10000 = euros 100000 := by
  decide

/-- [LIS 105.1, párrafo 2.º] El tope de un millón recorta la minoración: el 10 % de 20 millones serían
dos millones. -/
example :
    RegimenesEspecialesEmpresas.minoracionEfectiva (euros 20000000) 10000 = euros 1000000 := by
  decide

/-- [LIS 105.1, párrafo 2.º] El tope se prorratea en los períodos de menos de un año: medio período da
500.000 €. -/
example :
    RegimenesEspecialesEmpresas.minoracionEfectiva (euros 20000000) 5000 = euros 500000 := by decide

/-- [LIS 105.1] La entidad que no aplica el tipo del primer párrafo del art. 29.1 no minora su base. -/
example :
    RegimenesEspecialesEmpresas.minoracionEfectiva (euros 1000000) 10000
      (aplicaElTipoDelArt29_1 := false) = 0 := by decide

/-- [LIS 105.1] La entidad que no es de reducida dimensión tampoco. -/
example :
    RegimenesEspecialesEmpresas.minoracionEfectiva (euros 1000000) 10000
      (esEntidadDeReducidaDimension := false) = 0 := by decide

/-- [LIS 105.1, párrafo 2.º] El tope de la minoración de un período completo es un millón de euros. -/
example : RegimenesEspecialesEmpresas.topeDeLaMinoracion 10000 = euros 1000000 := by decide

/-- [LIS 105.2] La reserva de nivelación se consume en las bases negativas de los cinco años: con 40.000
y 30.000 de bases negativas, quedan 30.000 € por adicionar. -/
example :
    RegimenesEspecialesEmpresas.adicionAlConcluirElPlazo (euros 100000)
      [-euros 40000, -euros 30000] = euros 30000 := by decide

/-- [LIS 105.2] En los períodos con base positiva no se consume nada de la reserva: se adiciona
íntegra. -/
example :
    RegimenesEspecialesEmpresas.adicionAlConcluirElPlazo (euros 100000)
      [euros 50000, euros 40000] = euros 100000 := by decide

/-- [LIS 106.1] Solo la entidad de crédito y el establecimiento financiero de crédito son arrendadores
del art. 106; cualquier otro queda fuera. -/
example :
    RegimenesEspecialesEmpresas.esArrendadorDelArt106_1 .entidadDeCredito = true ∧
      RegimenesEspecialesEmpresas.esArrendadorDelArt106_1
        .establecimientoFinancieroDeCredito = true ∧
        RegimenesEspecialesEmpresas.esArrendadorDelArt106_1 .otro = false := by decide

/-- [LIS 106.2] La duración mínima es de dos años para bienes muebles y de diez para inmuebles o
establecimientos industriales. -/
example :
    RegimenesEspecialesEmpresas.cumpleLaDuracionMinima .bienMueble 2 = true ∧
      RegimenesEspecialesEmpresas.cumpleLaDuracionMinima .bienMueble 1 = false ∧
        RegimenesEspecialesEmpresas.cumpleLaDuracionMinima
          .bienInmuebleOEstablecimientoIndustrial 9 = false ∧
          RegimenesEspecialesEmpresas.cumpleLaDuracionMinima
            .bienInmuebleOEstablecimientoIndustrial 10 = true := by decide

/-- [LIS 106.6] El límite de la recuperación del coste es el duplo del coeficiente lineal máximo, y el
triple en la entidad de reducida dimensión. -/
example :
    RegimenesEspecialesEmpresas.coeficienteLimiteDeLaRecuperacion 2000 false = 4000 ∧
      RegimenesEspecialesEmpresas.coeficienteLimiteDeLaRecuperacion 2000 true = 6000 := by decide

/-- [LIS 106.6] Sobre un coste de 10.000 €, la entidad de reducida dimensión deduce hasta 6.000 € y la
que no lo es, 4.000 €. -/
example :
    RegimenesEspecialesEmpresas.limiteDeLaRecuperacionDelCoste (euros 10000) 2000 true =
        euros 6000 ∧
      RegimenesEspecialesEmpresas.limiteDeLaRecuperacionDelCoste (euros 10000) 2000 false =
        euros 4000 := by decide

/-- [LIS 106.6] Lo deducido en el período más el exceso arrastrado es la recuperación íntegra. -/
example :
    RegimenesEspecialesEmpresas.recuperacionDeducibleEnElPeriodo (euros 6000) (euros 4000) =
        euros 4000 ∧
      RegimenesEspecialesEmpresas.excesoPendienteDeDeduccion (euros 6000) (euros 4000) =
        euros 2000 := by decide

/-- [LIS 106.3] Las cuotas han de desglosar recuperación del coste, valor de la opción de compra y carga
financiera. -/
example :
    RegimenesEspecialesEmpresas.lasCuotasDiferencianLaRecuperacionDelCoste (euros 1000) (euros 700)
        (euros 100) (euros 200) = true ∧
      RegimenesEspecialesEmpresas.lasCuotasDiferencianLaRecuperacionDelCoste (euros 1000) (euros 700)
        (euros 100) (euros 100) = false := by decide

/-- [LIS 106.4] Las recuperaciones del coste han de ser iguales o crecientes: 100, 100 y 120 sí; 100,
120 y 110 no. -/
example :
    RegimenesEspecialesEmpresas.recuperacionesIgualesOCrecientes [100, 100, 120] = true ∧
      RegimenesEspecialesEmpresas.recuperacionesIgualesOCrecientes [100, 120, 110] = false := by
  decide

/-- [LIS 109] El régimen de las entidades parcialmente exentas se aplica a las del art. 9.3. -/
example :
    RegimenesEspecialesEmpresas.seAplicaElRegimenDeParcialmenteExentas true = true ∧
      RegimenesEspecialesEmpresas.seAplicaElRegimenDeParcialmenteExentas false = false := by decide

/-- [LIS 110.1 y 110.2] Las cuotas de asociados están exentas y los rendimientos de actividades
económicas no. -/
example :
    RegimenesEspecialesEmpresas.RentaDeEntidadParcialmenteExenta.estaExenta
        .cuotasDeAsociadosColaboradoresOBenefactores = true ∧
      RegimenesEspecialesEmpresas.RentaDeEntidadParcialmenteExenta.estaExenta
        .rendimientosDeActividadesEconomicas = false := by decide

/-- [LIS 110.2] Las rentas derivadas del patrimonio de la entidad parcialmente exenta no están exentas. -/
example :
    RegimenesEspecialesEmpresas.RentaDeEntidadParcialmenteExenta.estaExenta
      .rentasDerivadasDelPatrimonio = false := by decide

/-- [LIS 110.2] Las rentas de las transmisiones distintas de las del apartado 1 tampoco. -/
example :
    RegimenesEspecialesEmpresas.RentaDeEntidadParcialmenteExenta.estaExenta
      .rentasDeOtrasTransmisiones = false := by decide

/-- [LIS 110.1.a)] La cuota del asociado que da derecho a una prestación de una actividad económica no
está exenta. -/
example :
    RegimenesEspecialesEmpresas.cuotaDeAsociado false = true ∧
      RegimenesEspecialesEmpresas.cuotaDeAsociado true = false := by decide

/-- [LIS 110.1.c)] El plazo de reinversión va del año anterior a la entrega a los tres años siguientes. -/
example :
    RegimenesEspecialesEmpresas.estaDentroDelPlazoDeReinversion (-1) = true ∧
      RegimenesEspecialesEmpresas.estaDentroDelPlazoDeReinversion 3 = true ∧
        RegimenesEspecialesEmpresas.estaDentroDelPlazoDeReinversion 4 = false ∧
          RegimenesEspecialesEmpresas.estaDentroDelPlazoDeReinversion (-2) = false := by decide

/-- [LIS 110.1.c)] El mantenimiento exigido son siete años, y la vida útil cuando es inferior. -/
example :
    RegimenesEspecialesEmpresas.aniosDeMantenimientoExigidos 10 = 7 ∧
      RegimenesEspecialesEmpresas.aniosDeMantenimientoExigidos 4 = 4 := by decide

/-- [LIS 124.3] La entidad del art. 9.3 con 75.000 € de ingresos totales, 2.000 € de rentas no exentas y
todas sometidas a retención no está obligada a declarar. -/
example :
    ({ ingresosTotales := euros 75000, ingresosPorRentasNoExentas := euros 2000 } :
        RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar).noEstaObligadaADeclarar =
      true := by decide

/-- [LIS 124.3] Un euro más de ingresos totales obliga a declarar. -/
example :
    ({ ingresosTotales := euros 75001 } :
        RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar =
      true := by decide

/-- [LIS 124.3] Un euro más de rentas no exentas también. -/
example :
    ({ ingresosTotales := euros 40000, ingresosPorRentasNoExentas := euros 2001 } :
        RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar =
      true := by decide

/-- [LIS 124.3] Y una renta no exenta sin retención, aunque los ingresos sean mínimos. -/
example :
    ({ ingresosTotales := euros 40000,
        todasLasRentasNoExentasEstanSometidasARetencion := false } :
        RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar).estaObligadaADeclarar =
      true := by decide

/-- [LIS 48.2.a)] Con siete viviendas no se alcanza el mínimo de ocho del régimen. -/
theorem conSieteViviendasNoSeAlcanzaElMinimo :
    RegimenesEspecialesEmpresas.EntidadArrendadoraDeVivienda.cumpleElNumeroMinimo
      { viviendas := List.replicate 7 {} } = false := by decide

/-- [LIS 49.1] La bonificación del régimen de arrendamiento de vivienda es el 40 % de la cuota íntegra de
las viviendas bonificables: 1.600 € de cuota dan 640 €. -/
theorem laBonificacionDeViviendasEsElCuarentaPorCiento :
    RegimenesEspecialesEmpresas.bonificacionDelPeriodo 2500
      RegimenesEspecialesEmpresas.entidadConOchoViviendas = euros 640 := by decide

/-- [LIS 101.1] El umbral de los 10 millones es estricto: exactamente 10 millones no dan acceso a los
incentivos de la entidad de reducida dimensión. -/
theorem elUmbralDeLosDiezMillonesEsEstricto :
    RegimenesEspecialesEmpresas.entidadEnElUmbral.cumpleElUmbral = false := by decide

/-- [LIS 106.2] Un contrato de arrendamiento financiero sobre bien inmueble necesita diez años: con nueve
no cumple, aunque supere con creces la duración de los bienes muebles. -/
theorem elInmuebleDelLeasingNecesitaDiezAnios :
    RegimenesEspecialesEmpresas.cumpleLaDuracionMinima
        .bienInmuebleOEstablecimientoIndustrial 9 = false ∧
      RegimenesEspecialesEmpresas.cumpleLaDuracionMinima
        .bienInmuebleOEstablecimientoIndustrial 10 = true := by decide

/-- [LIS 101.4] La prórroga no alcanza al cuarto período impositivo siguiente a aquel en que se alcanzó
la cifra de 10 millones. -/
theorem laProrrogaNoAlcanzaAlCuartoPeriodo :
    ({ RegimenesEspecialesEmpresas.entidadEnLaProrroga with
        periodosDesdeQueSeAlcanzoElUmbral := 4 } :
        RegimenesEspecialesEmpresas.SituacionDeLaEntidad).seAplicaLaProrroga = false := by decide

/-- [LIS 124.3] Si la entidad del art. 9.3 no está obligada a declarar, el deber de declarar es negativo:
no hay término medio. -/
theorem laEntidadDelApartado3NoDeclaraSiCumpleLosRequisitos
    (d : RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar)
    (h : d.noEstaObligadaADeclarar = true) : d.estaObligadaADeclarar = false := by
  simp [RegimenesEspecialesEmpresas.DatosParaLaObligacionDeDeclarar.estaObligadaADeclarar, h]

/-! ## 7. Consolidación y reestructuración (arts. 55-100, DA 19.ª) -/

/-- [LIS 58.2.b)] Con el 75 % del capital y el 50,01 % de los votos se cumple la participación. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7500, pbDerechosDeVoto := 5001 } = true := by decide

/-- [LIS 58.2.b)] Con el 74,99 % del capital no. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7499, pbDerechosDeVoto := 5001 } = false := by decide

/-- [LIS 58.2.b)] «La mayoría de los derechos de voto» es más de la mitad: el 50 % exacto no basta. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7500, pbDerechosDeVoto := 5000 } = false := by decide

/-- [LIS 58.2.b), párrafo 2.º] Con acciones que se negocian en un mercado regulado el umbral baja
al 70 %. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001,
        accionesDeLaParticipadaEnMercadoRegulado := true } = true := by decide

/-- [LIS 58.2.b), párrafo 2.º] El 70 % vale también cuando la participación indirecta se alcanza a
través de entidades cotizadas. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001,
        participacionIndirectaATravesDeEntidadesCotizadas := true } = true := by decide

/-- [LIS 58.2.b)] Sin la circunstancia de mercado regulado, el 70 % no basta. -/
example :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b
      { pbCapitalSocial := 7000, pbDerechosDeVoto := 5001 } = false := by decide

/-- [LIS 58.2.b)] El umbral ordinario de capital social es el 75 %; con la participada cotizada, el
70 %. -/
example :
    ConsolidacionYReestructuracion.umbralDeCapitalSocial {} = 7500 ∧
      ConsolidacionYReestructuracion.umbralDeCapitalSocial
        { accionesDeLaParticipadaEnMercadoRegulado := true } = 7000 := by decide

/-- [LIS 58.2.b)] El 50 % de los derechos de voto no es mayoría. -/
example : ConsolidacionYReestructuracion.hayMayoriaDeDerechosDeVoto 5000 = false := by decide

/-- [LIS 58.2.b)] El 50,01 % sí. -/
example : ConsolidacionYReestructuracion.hayMayoriaDeDerechosDeVoto 5001 = true := by decide

/-- [LIS 58.2.f)] El establecimiento permanente de una entidad no residente que no está en paraíso
fiscal puede ser dominante. -/
example :
    ConsolidacionYReestructuracion.cumpleElRequisitoDelApartado2f
      { esEstablecimientoPermanenteDeEntidadNoResidente := true } = true := by decide

/-- [LIS 58.2.f)] Si la entidad no residente reside en paraíso fiscal, no puede serlo. -/
example :
    ConsolidacionYReestructuracion.cumpleElRequisitoDelApartado2f
      { esEstablecimientoPermanenteDeEntidadNoResidente := true,
        entidadNoResidenteResideEnParaisoFiscal := true } = false := by decide

/-- [LIS 58.2.f)] Ni si es dependiente de otra entidad que reúne los requisitos para ser dominante. -/
example :
    ConsolidacionYReestructuracion.cumpleElRequisitoDelApartado2f
      { esEstablecimientoPermanenteDeEntidadNoResidente := true,
        esDependienteDeOtraEntidadDominante := true } = false := by decide

/-- [LIS 58.2.c)] Sin mantener la participación todo el período impositivo no se es dominante, salvo
disolución de la participada. -/
example :
    ConsolidacionYReestructuracion.cumpleElRequisitoDeMantenimiento
        { participacionMantenidaDuranteTodoElPeriodoImpositivo := false } = false ∧
      ConsolidacionYReestructuracion.cumpleElRequisitoDeMantenimiento
        { participacionMantenidaDuranteTodoElPeriodoImpositivo := false,
          entidadParticipadaDisuelta := true } = true := by decide

/-- [LIS 58.2] La entidad con todos los requisitos, participación al 100 % y sin tacha, es dominante. -/
example : ConsolidacionYReestructuracion.esEntidadDominante {} = true := by decide

/-- [LIS 58.2.a)] La dominante residente en paraíso fiscal no lo es. -/
example :
    ConsolidacionYReestructuracion.esEntidadDominante { residenteEnParaisoFiscal := true } = false :=
  by decide

/-- [LIS 58.2.e)] La entidad sometida al régimen de las agrupaciones o uniones temporales no puede ser
dominante. -/
example :
    ConsolidacionYReestructuracion.esEntidadDominante { sometidaARegimenEspecialDeAIEoUTE := true } =
      false := by decide

/-- [LIS 58.2.d)] La entidad dependiente de otra dominante tampoco. -/
example :
    ConsolidacionYReestructuracion.esEntidadDominante
      { esDependienteDeOtraEntidadDominante := true } = false := by decide

/-- [LIS 58.2.a)] Sin personalidad jurídica no hay dominante. -/
example :
    ConsolidacionYReestructuracion.esEntidadDominante { tienePersonalidadJuridica := false } = false :=
  by decide

/-- [LIS DA19.1] La limitación del 50 % de las bases individuales negativas se aplica en 2023, 2024 y
2025. -/
example :
    ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2023 false = true ∧
      ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2024 false = true ∧
        ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2025 false = true := by
  decide

/-- [LIS DA19.1] En 2026 ya no se aplica, ni se aplicó en 2022. -/
example :
    ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2026 false = false ∧
      ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2022 false = false := by
  decide

/-- [LIS DA19.1, párrafo 2.º] La salvedad de las fundaciones solo opera en 2024 y 2025: en 2023 la
limitación sí les alcanza. -/
example :
    ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2023 true = true ∧
      ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2024 true = false ∧
        ConsolidacionYReestructuracion.limiteDelCincuentaPorCientoAplicable 2025 true = false := by
  decide

/-- [LIS DA19.1] Una base individual negativa de 400 € se integra al 50 %: 200 €. -/
example :
    ConsolidacionYReestructuracion.baseIndividualIntegrable
      { baseImponibleIndividual := -(euros 400 : Int) } 2023 = -(euros 200 : Int) := by decide

/-- [LIS DA19.1] En 2026 se integra por su importe íntegro. -/
example :
    ConsolidacionYReestructuracion.baseIndividualIntegrable
      { baseImponibleIndividual := -(euros 400 : Int) } 2026 = -(euros 400 : Int) := by decide

/-- [LIS DA19.1] Las bases positivas no se tocan. -/
example :
    ConsolidacionYReestructuracion.baseIndividualIntegrable
      { baseImponibleIndividual := euros 1000 } 2023 = euros 1000 := by decide

/-- [LIS DA19.1] La base individual negativa de la fundación en 2024 se integra íntegra: la limitación no
le alcanza. -/
example :
    ConsolidacionYReestructuracion.baseIndividualIntegrable
      { baseImponibleIndividual := -(euros 400 : Int), esFundacionSometidaAlRegimenGeneral := true }
      2024 = -(euros 400 : Int) := by decide

/-- [LIS DA19.2] El importe no incluido se reparte en diez anualidades: 100 € por anualidad sobre
1.000 €. -/
example :
    ConsolidacionYReestructuracion.anualidadOrdinariaDeLaDa19 (euros 1000) = euros 100 ∧
      ConsolidacionYReestructuracion.ultimaAnualidadDeLaDa19 (euros 1000) = euros 100 := by decide

/-- [LIS DA19.2] La décima anualidad absorbe el resto de la división: sobre 1.005 céntimos, 105. -/
example : ConsolidacionYReestructuracion.ultimaAnualidadDeLaDa19 1005 = 105 := by decide

/-- [LIS DA19.2] La entidad que ha quedado excluida del grupo integra en la décima anualidad el mismo
importe que la que permanece. -/
example :
    ConsolidacionYReestructuracion.decimaAnualidadDeLaEntidadExcluidaDelGrupo 1005 = 105 := by decide

/-- [LIS DA19.2] El importe se integra en los diez períodos siguientes al de aplicación, y no en el
propio ni en el undécimo. -/
example :
    ConsolidacionYReestructuracion.primerAnioDeIntegracionDeLaDa19 2023 = 2024 ∧
      ConsolidacionYReestructuracion.seIntegraEnElAnioDeLaDa19 2023 2024 = true ∧
        ConsolidacionYReestructuracion.seIntegraEnElAnioDeLaDa19 2023 2033 = true ∧
          ConsolidacionYReestructuracion.seIntegraEnElAnioDeLaDa19 2023 2034 = false := by decide

/-- [LIS 89.1] El régimen de las reestructuraciones se aplica sin necesidad de optar por él. -/
example :
    ConsolidacionYReestructuracion.seAplicaElRegimenSalvoIndicacionContraria false = true := by decide

/-- [LIS 89.1] Se inaplica solo si se indica expresamente. -/
example :
    ConsolidacionYReestructuracion.seAplicaElRegimenSalvoIndicacionContraria true = false := by decide

/-- [LIS 89.2] La operación con motivos económicos válidos y sin ánimo de fraude no incurre en la
cláusula antiabuso. -/
example : ConsolidacionYReestructuracion.seInaplicaElRegimenFiscalEspecial {} = false := by decide

/-- [LIS 89.2] Si el principal objetivo es el fraude o la evasión fiscal, el régimen se inaplica. -/
example :
    ConsolidacionYReestructuracion.seInaplicaElRegimenFiscalEspecial
      { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true } = true := by decide

/-- [LIS 89.2] Y también si la mera finalidad es conseguir una ventaja fiscal sin motivos económicos
válidos. -/
example :
    ConsolidacionYReestructuracion.seInaplicaElRegimenFiscalEspecial
      { laOperacionSeEfectuaPorMotivosEconomicosValidos := false,
        laMeraFinalidadEsConseguirUnaVentajaFiscal := true } = true := by decide

/-- [LIS 89.2] La mera finalidad de ventaja fiscal con motivos económicos válidos no basta para
inaplicar el régimen con la lectura adoptada. -/
example :
    ConsolidacionYReestructuracion.seInaplicaElRegimenFiscalEspecial
      { laMeraFinalidadEsConseguirUnaVentajaFiscal := true } = false := by decide

/-- [LIS 89.2, párrafo 2.º] La inaplicación elimina solo los efectos de la ventaja fiscal: se integran
100 € y no los 900 € que el régimen dejaba fuera. -/
example :
    ConsolidacionYReestructuracion.rentaQueSeIntegraPorLaClausulaAntiabuso
      { elPrincipalObjetivoEsElFraudeOLaEvasionFiscal := true, ventajaFiscalObtenida := euros 100,
        rentaQueElRegimenDejabaFueraDeLaBaseImponible := euros 900 } = euros 100 := by decide

/-- [LIS 89.2] Sin cláusula no se integra renta alguna. -/
example :
    ConsolidacionYReestructuracion.rentaQueSeIntegraPorLaClausulaAntiabuso
      { ventajaFiscalObtenida := euros 100,
        rentaQueElRegimenDejabaFueraDeLaBaseImponible := euros 900 } = 0 := by decide

/-- [LIS 81.3] El socio que pierde la condición de residente integra la diferencia entre valor de mercado
y el valor del apartado 2: 900 − 500 = 400 €. -/
example :
    ConsolidacionYReestructuracion.rentaPorPerdidaDeLaCualidadDeResidente
      { valorDeMercadoDeLasAcciones := euros 900, valorDelApartado2 := euros 500 } = euros 400 := by
  decide

/-- [LIS 81.3] Si las acciones quedan afectas a un establecimiento permanente en España, no se integra
nada. -/
example :
    ConsolidacionYReestructuracion.rentaPorPerdidaDeLaCualidadDeResidente
      { valorDeMercadoDeLasAcciones := euros 900, valorDelApartado2 := euros 500,
        quedanAfectasAUnEstablecimientoPermanenteEnEspanol := true } = 0 := by decide

/-- [LIS 81.3, párrafo 2.º] El aplazamiento se concede a solicitud del socio que adquiere residencia en un
Estado con intercambio de información; sin solicitud no hay aplazamiento. -/
example :
    ConsolidacionYReestructuracion.seAplazaElPagoDeLaDeuda
        { adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion := true,
          solicitaElAplazamientoDelPago := true } = true ∧
      ConsolidacionYReestructuracion.seAplazaElPagoDeLaDeuda
        { adquiereLaResidenciaEnUnEstadoConEfectivoIntercambioDeInformacion := true } =
        false := by decide

/-- [LIS 81.3, párrafo 3.º] La rectificación para obtener la devolución exige readquirir la condición de
contribuyente sin haber transmitido la titularidad. -/
example :
    ConsolidacionYReestructuracion.procedeLaRectificacionParaObtenerLaDevolucion
        { readquiereLaCondicionDeContribuyenteSinTransmitirLaTitularidad := true } = true ∧
      ConsolidacionYReestructuracion.procedeLaRectificacionParaObtenerLaDevolucion {} = false := by
  decide

/-- [LIS 82.1] Con el 5 % de participación no se integra la renta de la anulación; con el 4,99 %, sí. -/
example :
    ConsolidacionYReestructuracion.laParticipacionAlcanzaElCincoPorCiento 500 = true ∧
      ConsolidacionYReestructuracion.seIntegraLaRentaPorLaAnulacionDeLaParticipacion 499 = true := by
  decide

/-- [LIS 86.2] El socio persona jurídica menciona en la memoria anual dos datos: el valor contable y
fiscal de los valores entregados y el valor por el que se contabilizaron los recibidos. -/
example :
    ConsolidacionYReestructuracion.mencionesQueDebeIncluirElSocioPersonaJuridica.length = 2 := by
  decide

/-- [LIS 86.3, párrafo 2.º] La remisión a la primera memoria anual solo cabe desde la segunda: en la
primera no hay nada a lo que remitirse. -/
example :
    ConsolidacionYReestructuracion.seRemiteALaPrimeraMemoria true true = false ∧
      ConsolidacionYReestructuracion.seRemiteALaPrimeraMemoria false true = true := by decide

/-- [LIS 100.1.a)] La participación del 50 % en el capital es suficiente; el 49,99 % no lo es. -/
example :
    ConsolidacionYReestructuracion.hayParticipacionSuficiente { pbCapital := 5000 } = true ∧
      ConsolidacionYReestructuracion.hayParticipacionSuficiente { pbCapital := 4999 } = false := by
  decide

/-- [LIS 100.1.a)] Basta con alcanzar el 50 % en cualquiera de las cuatro magnitudes: los resultados
sirven. -/
example :
    ConsolidacionYReestructuracion.hayParticipacionSuficiente
      { pbCapital := 4999, pbResultados := 5000 } = true := by decide

/-- [LIS 100.1.a)] La participación ha de poseerse a la fecha del cierre del ejercicio social de la no
residente. -/
example :
    ConsolidacionYReestructuracion.hayParticipacionSuficiente
      { pbCapital := 5000, sePoseeALaFechaDeCierreDelEjercicioSocial := false } = false := by decide

/-- [LIS 100.1.b)] Tributar por debajo del 75 % de lo que correspondería en España abre la imputación: 74
sobre 100 sí, 75 sobre 100 no. -/
example :
    ConsolidacionYReestructuracion.tributaPorDebajoDelSetentaYCincoPorCiento (euros 74)
        (euros 100) = true ∧
      ConsolidacionYReestructuracion.tributaPorDebajoDelSetentaYCincoPorCiento (euros 75)
        (euros 100) = false := by decide

/-- [LIS 100.1] Sin participación suficiente no procede la imputación, por baja que sea la tributación
extranjera. -/
example : ConsolidacionYReestructuracion.procedeLaImputacion {} = false := by decide

/-- [LIS 100.1] Con la participación suficiente y tributación extranjera nula, procede la imputación. -/
example :
    ConsolidacionYReestructuracion.procedeLaImputacion
      { participacion := { pbCapital := 10000 }, impuestoSatisfecho := 0,
        impuestoQueHubieraCorrespondidoEnEspana := euros 100 } = true := by decide

/-- [LIS 100.15] La exclusión de la Unión Europea exige acreditar las actividades económicas o ser una
institución de inversión colectiva regulada. -/
example :
    ConsolidacionYReestructuracion.noSeAplicaPorResidenciaEnLaUnionEuropea
        { resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo := true,
          acreditaQueRealizaActividadesEconomicas := true } = true ∧
      ConsolidacionYReestructuracion.noSeAplicaPorResidenciaEnLaUnionEuropea
        { resideEnLaUnionEuropeaOEnElEspacioEconomicoEuropeo := true } = false := by decide

/-- [LIS 100.4] Con rentas del apartado 3 muy por debajo del 15 % de la renta total se aplica la regla de
minimis. -/
example :
    ConsolidacionYReestructuracion.seAplicaLaReglaDeMinimis
      { rentaDeBienesInmuebles := euros 10, rentaTotal := euros 1000 } = true := by decide

/-- [LIS 100.4] Aplicada la regla de minimis, se imputa en todo caso la renta de la letra i). -/
example :
    ConsolidacionYReestructuracion.rentaPasivaImputable
      { rentaDeBienesInmuebles := euros 10, rentaDeActividadesConResidentesVinculadas := euros 20,
        rentaTotal := euros 1000 } = euros 20 := by decide

/-- [LIS 100.2] La entidad sin organización de medios materiales y personales que no acredita ninguna de
las dos salvedades soporta la imputación de la renta total. -/
example :
    ConsolidacionYReestructuracion.seImputaLaRentaTotal
        { disponeDeOrganizacionDeMediosMaterialesYPersonales := false } = true ∧
      ConsolidacionYReestructuracion.seImputaLaRentaTotal
        { disponeDeOrganizacionDeMediosMaterialesYPersonales := false,
          acreditaMotivosEconomicosValidos := true } = false := by decide

/-- [LIS 58.2.b)] «La mayoría de los derechos de voto» no incluye el 50 % exacto: es más de la mitad. -/
theorem elCincuentaPorCientoExactoNoEsMayoria :
    ConsolidacionYReestructuracion.hayMayoriaDeDerechosDeVoto 5000 = false := by decide

/-- [LIS 58.2.b)] Sin la mayoría de los derechos de voto no se cumple la participación, aunque se alcance
el 75 % del capital social. -/
theorem sinMayoriaDeDerechosDeVotoNoSeCumpleLaParticipacion
    (p : ConsolidacionYReestructuracion.Participacion)
    (h : p.pbDerechosDeVoto ≤ ConsolidacionYReestructuracion.mitadDeLosDerechosDeVoto) :
    ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b p = false := by
  simp [ConsolidacionYReestructuracion.cumpleLaParticipacionDelApartado2b,
    ConsolidacionYReestructuracion.hayMayoriaDeDerechosDeVoto, Nat.not_lt.mpr h]

/-- [LIS 58.2.f)] El establecimiento permanente de una entidad no residente en paraíso fiscal no puede ser
dominante del grupo fiscal. -/
theorem elEstablecimientoPermanenteEnParaisoNoEsDominante :
    ConsolidacionYReestructuracion.cumpleElRequisitoDelApartado2f
      { esEstablecimientoPermanenteDeEntidadNoResidente := true,
        entidadNoResidenteResideEnParaisoFiscal := true } = false := by decide

/-- [LIS 58.2.a)] La entidad residente en paraíso fiscal no reúne los requisitos de dominante, aunque
cumpla todos los demás. -/
theorem laEntidadResidenteEnParaisoFiscalNoEsDominante
    (e : ConsolidacionYReestructuracion.EntidadDominante)
    (h : e.residenteEnParaisoFiscal = true) :
    ConsolidacionYReestructuracion.esEntidadDominante e = false := by
  simp [ConsolidacionYReestructuracion.esEntidadDominante, h]

/-- [LIS DA19.2] El importe no incluido no se integra en el propio período de aplicación de la limitación:
la serie empieza el año siguiente. -/
theorem laDa19NoSeIntegraEnElAnioDeAplicacion (anioDeAplicacion : Nat) :
    ConsolidacionYReestructuracion.seIntegraEnElAnioDeLaDa19 anioDeAplicacion anioDeAplicacion =
      false := by
  unfold ConsolidacionYReestructuracion.seIntegraEnElAnioDeLaDa19
  simp

/-- [LIS 81.3] Si las acciones quedan afectas a un establecimiento permanente situado en territorio
español, el socio que pierde la condición de residente no integra renta alguna. -/
theorem laPerdidaDeResidenciaNoIntegraRentaConAfectacionEnEspana
    (valorDeMercado : Centimos) (valorDelApartado2 : Saldo) :
    ConsolidacionYReestructuracion.rentaPorPerdidaDeLaCualidadDeResidente
      { valorDeMercadoDeLasAcciones := valorDeMercado,
        valorDelApartado2 := valorDelApartado2,
        quedanAfectasAUnEstablecimientoPermanenteEnEspanol := true } = 0 := by
  simp [ConsolidacionYReestructuracion.rentaPorPerdidaDeLaCualidadDeResidente]

/-! ## 8. Gestión y retenciones (arts. 118-136, DA 13.ª) -/

/-- [LIS 124.1] El plazo empieza al día siguiente de los seis meses posteriores a la conclusión del
período: un período que concluye el 31 de diciembre de 2026 abre el plazo el 1 de julio de 2027. -/
example : GestionYRetenciones.inicioDelPlazoDeDeclaracion ⟨2026, 12, 31⟩ = ⟨2027, 7, 1⟩ := by decide

/-- [LIS 124.1] Y termina a los veinticinco días naturales: el 25 de julio de 2027. -/
example : GestionYRetenciones.finDelPlazoDeDeclaracion ⟨2026, 12, 31⟩ = ⟨2027, 7, 25⟩ := by decide

/-- [LIS 124.1] El primer día del plazo está dentro. -/
example : GestionYRetenciones.declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ = true := by decide

/-- [LIS 124.1] El vigésimo quinto día natural también. -/
example : GestionYRetenciones.declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 25⟩ = true := by decide

/-- [LIS 124.1] El vigésimo sexto, no: veinticinco días naturales y no veintiséis. -/
example : GestionYRetenciones.declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 26⟩ = false := by decide

/-- [LIS 124.1] El día anterior al inicio del plazo tampoco. -/
example : GestionYRetenciones.declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = false := by decide

/-- [LIS 124.1] Un período que concluye el 29 de febrero de 2024 tiene los seis meses el 29 de agosto de
2024 y el plazo del 30 de agosto al 23 de septiembre. -/
example :
    GestionYRetenciones.inicioDelPlazoDeDeclaracion ⟨2024, 2, 29⟩ = ⟨2024, 8, 30⟩ ∧
      GestionYRetenciones.finDelPlazoDeDeclaracion ⟨2024, 2, 29⟩ = ⟨2024, 9, 23⟩ := by decide

/-- [LIS 124.1] El 24 de septiembre de 2024 ya está fuera del plazo. -/
example : GestionYRetenciones.declaracionEnPlazo ⟨2024, 2, 29⟩ ⟨2024, 9, 24⟩ = false := by decide

/-- [LIS 124.1] La forma de presentación determinada al inicio del plazo no deja plazo extraordinario. -/
example :
    GestionYRetenciones.plazoExtraordinarioDeDeclaracion GestionYRetenciones.formaYaDeterminada =
      none := by decide

/-- [LIS 124.1, párrafo 3.º] Con la forma determinada por una norma de 1 de mayo de 2027, el plazo
extraordinario es del 2 al 26 de mayo de 2027. -/
example :
    GestionYRetenciones.plazoExtraordinarioDeDeclaracion
      GestionYRetenciones.formaDeterminadaPorNormaDeMayoDe2027 =
        some (⟨2027, 5, 2⟩, ⟨2027, 5, 26⟩) := by decide

/-- [LIS 124.1, párrafo 3.º] Con la forma determinada tarde, la declaración presentada el 20 de mayo de
2027 cabe en el plazo extraordinario; la del 27 de mayo, no. -/
example :
    GestionYRetenciones.cabePresentarEl GestionYRetenciones.formaDeterminadaPorNormaDeMayoDe2027
        ⟨2026, 12, 31⟩ ⟨2027, 5, 20⟩ = true ∧
      GestionYRetenciones.cabePresentarEl GestionYRetenciones.formaDeterminadaPorNormaDeMayoDe2027
        ⟨2026, 12, 31⟩ ⟨2027, 5, 27⟩ = false := by decide

/-- [LIS 124.2] El contribuyente del art. 9.3 pequeño no está obligado a declarar. -/
example :
    GestionYRetenciones.estaObligadoADeclarar GestionYRetenciones.entidadDel9_3Pequenia = false :=
  by decide

/-- [LIS 124.3] La entidad del art. 9.2 declara siempre, aunque sus ingresos sean mínimos. -/
example :
    GestionYRetenciones.estaObligadoADeclarar GestionYRetenciones.entidadDel9_2Pequenia = true := by
  decide

/-- [LIS 124.2] El contribuyente del art. 9.1 no declara ni con ingresos millonarios. -/
example :
    GestionYRetenciones.estaObligadoADeclarar
      { clase := .totalmenteExenta, ingresosTotales := euros 1000000,
        ingresosPorRentasNoExentas := euros 1000000,
        todasLasRentasNoExentasSometidasARetencion := false } = false := by decide

/-- [LIS 124.3] Los tres requisitos del apartado 3 se cumplen con 75.000 € y 2.000 € exactos. -/
example :
    GestionYRetenciones.cumpleLosRequisitosParaNoDeclarar
      { clase := .parcialCapituloXIV, ingresosTotales := euros 75000,
        ingresosPorRentasNoExentas := euros 2000,
        todasLasRentasNoExentasSometidasARetencion := true } = true := by decide

/-- [LIS 124.3] Superados los umbrales, la declaración alcanza a todas las rentas, exentas y no
exentas. -/
example :
    GestionYRetenciones.alcanceDeLaDeclaracion
      { clase := .parcialCapituloXIV, ingresosTotales := euros 80000,
        ingresosPorRentasNoExentas := 0,
        todasLasRentasNoExentasSometidasARetencion := true } = .todasLasRentasExentasYNoExentas :=
  by decide

/-- [LIS 128.6.a)] El porcentaje general de retención es el 19 %. -/
example : GestionYRetenciones.porcentajeDeRetencion .general = 1900 := by decide

/-- [LIS 128.6.a), párrafo segundo] En Ceuta y Melilla el porcentaje general se divide por dos: 9,5 %. -/
example : GestionYRetenciones.porcentajeDeRetencion .arrendamientoEnCeutaOMelilla = 950 := by decide

/-- [LIS 128.6.b)] La cesión del derecho a la imagen soporta el 24 %. -/
example : GestionYRetenciones.porcentajeDeRetencion .cesionDelDerechoALaImagen = 2400 := by decide

/-- [LIS 128.6.c)] Los premios de loterías sujetos y no exentos soportan el 20 %. -/
example : GestionYRetenciones.porcentajeDeRetencion .premiosDeLoteriaSujetosYNoExentos = 2000 := by
  decide

/-- [LIS 128.1] La retención general sobre 10.000 € es de 1.900 €. -/
example : GestionYRetenciones.retencionPracticada .general (euros 10000) = euros 1900 := by decide

/-- [LIS 128.6.a), párrafo segundo] La retención del arrendamiento en Ceuta es de 950 € sobre los mismos
10.000 €. -/
example :
    GestionYRetenciones.retencionPracticada .arrendamientoEnCeutaOMelilla (euros 10000) =
      euros 950 := by decide

/-- [LIS 128.6] Sin modificación reglamentaria rige el tipo legal. -/
example : GestionYRetenciones.porcentajeAplicable .general none = 1900 := by decide

/-- [LIS 128.6, último párrafo] Con modificación reglamentaria rige la del reglamento. -/
example : GestionYRetenciones.porcentajeAplicable .general (some 2000) = 2000 := by decide

/-- [LIS 130.1] El deterioro de un crédito frente a deudor no vinculado, no adeudado con entidades de
derecho público y no deducible por el art. 13.1.a) es convertible. -/
example :
    GestionYRetenciones.esConvertible GestionYRetenciones.deterioroConvertibleDeDiezMil = true := by
  decide

/-- [LIS 130.1] El mismo deterioro frente a un deudor vinculado no se convierte. -/
example :
    GestionYRetenciones.esConvertible GestionYRetenciones.deterioroDeDeudorVinculado = false := by
  decide

/-- [LIS 130.1] Ni si la deuda es con entidades de derecho público. -/
example :
    GestionYRetenciones.esConvertible
      { GestionYRetenciones.deterioroConvertibleDeDiezMil with
        adeudadaConEntidadesDeDerechoPublico := true } = false := by decide

/-- [LIS 130.1] Ni si la deducibilidad ya viene del art. 13.1.a). -/
example :
    GestionYRetenciones.esConvertible
      { GestionYRetenciones.deterioroConvertibleDeDiezMil with
        deduciblePorElArt13_1a := true } = false := by decide

/-- [LIS 130.2, párrafo tercero] La base imponible negativa consecuencia de integrar las dotaciones sí se
convierte; la que no lo es, no. -/
example :
    GestionYRetenciones.esConvertible GestionYRetenciones.binConsecuenciaDeDotaciones = true ∧
      GestionYRetenciones.esConvertible
        { GestionYRetenciones.deterioroConvertibleDeDiezMil with
          clase := .baseImponibleNegativa } = false := by decide

/-- [LIS 130.1] El crédito se calcula sobre los activos convertibles: dos activos, uno convertible y otro
no, dan 10.000 €. -/
example :
    GestionYRetenciones.importeDeLosActivosConvertibles
      [GestionYRetenciones.deterioroConvertibleDeDiezMil,
        GestionYRetenciones.deterioroDeDeudorVinculado] = euros 10000 := by decide

/-- [LIS 130.1] El crédito no excede de la cuota líquida positiva del período de generación: 70.000 € de
activos frente a 100.000 € de cuota dan 70.000 €. -/
example :
    GestionYRetenciones.importeDelCredito (euros 100000) (euros 40000) (euros 30000) = euros 70000 :=
  by decide

/-- [LIS 130.1] Y si los activos superan la cuota, el crédito se corta en la cuota. -/
example :
    GestionYRetenciones.importeDelCredito (euros 100000) (euros 40000) (euros 300000) =
      euros 100000 := by decide

/-- [LIS 130.2] El derecho a la conversión nace con cualquiera de las dos circunstancias del apartado 2, y
sin ninguna no nace. -/
example :
    GestionYRetenciones.hayDerechoALaConversion [.perdidasContables] = true ∧
      GestionYRetenciones.hayDerechoALaConversion
          [.liquidacionOInsolvenciaJudicialmenteDeclarada] = true ∧
        GestionYRetenciones.hayDerechoALaConversion [] = false := by decide

/-- [LIS 130.2.a)] Con 50 € de pérdidas sobre 200 € de capital y reservas, el porcentaje es el 25 % y la
conversión de 100 € de activos, 25 €. -/
example :
    GestionYRetenciones.porcentajeDeConversion 50 200 = 2500 ∧
      GestionYRetenciones.importeObjetoDeConversion 100 50 200 = 25 := by decide

/-- [LIS 130.2.a)] El porcentaje se corta en el 100 % con la lectura adoptada: 300 de pérdidas sobre 200
de capital y reservas dan el 100 % y no el 150 %. -/
example :
    GestionYRetenciones.porcentajeDeConversion 300 200 = 10000 ∧
      GestionYRetenciones.importeObjetoDeConversion 100 300 200 = 100 := by decide

/-- [LIS 130.2.a)] Sin el tope, el mismo supuesto convertiría 150 € de activos sobre 100 existentes. -/
example :
    GestionYRetenciones.importeObjetoDeConversion 100 300 200
      { porcentajeDePerdidasSeLimitaAl100 := false } = 150 := by decide

/-- [LIS 130.2.a)] Sin capital ni reservas no hay porcentaje que aplicar. -/
example : GestionYRetenciones.porcentajeDeConversion 50 0 = 0 := by decide

/-- [LIS 130.2.b)] La liquidación o insolvencia judicialmente declarada convierte el total de los activos,
sin prorrateo. -/
example :
    GestionYRetenciones.importeConvertibleSegunLaCircunstancia
      .liquidacionOInsolvenciaJudicialmenteDeclarada 100 50 200 = 100 := by decide

/-- [LIS 124.1] 2024 es bisiesto, 2026 no y 2100 tampoco: la regla de los siglos es la del calendario
gregoriano. -/
example :
    GestionYRetenciones.bisiesto 2024 = true ∧ GestionYRetenciones.bisiesto 2100 = false ∧
      GestionYRetenciones.bisiesto 2000 = true ∧ GestionYRetenciones.bisiesto 2026 = false := by
  decide

/-- [LIS DA13] Los períodos posteriores para el exceso son dos. -/
example : GestionYRetenciones.periodosPosterioresDelExceso = 2 := by decide

/-- [LIS 130.5] El canje por Deuda Pública exige que hayan transcurrido dieciocho años desde el último día
del período de registro: el 30 de junio de 2044 aún no y el 1 de julio de 2044 sí. -/
example :
    GestionYRetenciones.haTranscurridoElPlazoDeCanje ⟨2044, 6, 30⟩ ⟨2026, 6, 30⟩ = false ∧
      GestionYRetenciones.haTranscurridoElPlazoDeCanje ⟨2044, 7, 1⟩ ⟨2026, 6, 30⟩ = true :=
  by decide

/-- [LIS 130.1] El crédito por conversión de activos por impuesto diferido no puede exceder de la cuota
líquida positiva del período de generación. -/
theorem elCreditoNoExcedeDeLaCuotaLiquidaPositiva
    (cuotaLiquidaPositiva activosDelPeriodo activosDeOtrosPeriodos : Centimos) :
    GestionYRetenciones.importeDelCredito cuotaLiquidaPositiva activosDelPeriodo
        activosDeOtrosPeriodos ≤ cuotaLiquidaPositiva :=
  minCentimos_le_izq _ _

/-- [LIS 130.1] El deterioro de un crédito frente a un deudor vinculado no se convierte en ningún caso. -/
theorem elDeterioroDeDeudorVinculadoNoSeConvierte
    (a : GestionYRetenciones.ActivoPorImpuestoDiferido)
    (hc : a.clase = .deterioroDeCreditosPorPosiblesInsolvencias)
    (h : a.deudorVinculadoConElContribuyente = true) :
    GestionYRetenciones.esConvertible a = false := by
  simp [GestionYRetenciones.esConvertible, hc, h]

/-- [LIS 130.2] Sin ninguna de las dos circunstancias del apartado 2 no nace el derecho a la conversión,
por muchos activos que haya. -/
theorem sinCircunstanciaNoHayDerechoALaConversion :
    GestionYRetenciones.hayDerechoALaConversion [] = false := by decide

/-- [LIS 128.6.a), párrafo segundo] En Ceuta y Melilla el porcentaje de retención es exactamente la mitad
del general, porque el precepto dice que «dicho porcentaje se dividirá por dos». -/
theorem enCeutaYMelillaElTipoEsLaMitadDelGeneral :
    2 * GestionYRetenciones.porcentajeDeRetencion .arrendamientoEnCeutaOMelilla =
      GestionYRetenciones.porcentajeDeRetencion .general := by decide

/-- [LIS 124.2] La entidad totalmente exenta del art. 9.1 no está obligada a declarar ni con ingresos
millonarios y rentas no exentas sin retención. -/
theorem laEntidadTotalmenteExentaNoDeclara :
    GestionYRetenciones.estaObligadoADeclarar
      { clase := .totalmenteExenta, ingresosTotales := euros 5000000,
        ingresosPorRentasNoExentas := euros 5000000,
        todasLasRentasNoExentasSometidasARetencion := false } = false := by decide

/-- [LIS 130.2.a)] Sin pérdidas contables la conversión por la letra a) es de cero euros, sea cual sea el
capital y las reservas. -/
theorem sinPerdidasContablesNoSeConvierteNada (capitalYReservas : Centimos) :
    GestionYRetenciones.importeObjetoDeConversion 100 0 capitalYReservas = 0 := by
  simp [GestionYRetenciones.importeObjetoDeConversion, GestionYRetenciones.porcentajeDeConversion,
    aplicarPuntosBasicos]

end LeyEspanola.Pruebas.AdversarialesIS
