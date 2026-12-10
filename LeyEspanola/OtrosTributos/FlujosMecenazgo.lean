import LeyEspanola.OtrosTributos.Mecenazgo

/-!
# Flujos completos del régimen de las entidades sin fines lucrativos y del mecenazgo

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones de `LeyEspanola/OtrosTributos/Mecenazgo.lean` (Ley 49/2002, de 23 de diciembre) para
comprobar que la cadena entera —la entidad verifica los requisitos del artículo 3, tributa al 10 por
100 y el donante deduce en su Impuesto sobre la Renta de las Personas Físicas o en el de
Sociedades— no esconde contradicciones: que cada paso consume de verdad el resultado del anterior y
que una entidad que no es sin fines lucrativos no genera ninguna deducción, por intachable que sea
el donativo.

El flujo es el de una donación a una entidad del artículo 2:

1. **Verificación de la entidad** ([LMec 2], [LMec 3], [LMec 14.1]): clase del artículo 2 sin
   exclusión por jurisdicción no cooperativa, los diez requisitos del artículo 3 —con la base del
   70 % ya depurada de la transmisión onerosa de inmueble afecto reinvertida ([LMec 3.2.b]) y de
   las aportaciones o donaciones en concepto de dotación patrimonial ([LMec 3.2.c]), y con la
   gratuidad de los cargos y la prohibición de participar en los resultados económicos del número
   5.º ([LMec 3.5])—, la opción por el régimen y la ausencia de renuncia.
2. **Entidad beneficiaria del mecenazgo** ([LMec 16.a]): una entidad sin fines lucrativos solo es
   beneficiaria si le es de aplicación el régimen del Título II, que es justo lo que acaba de
   verificarse.
3. **Tributación de la entidad** ([LMec 5], [LMec 8.1], [LMec 10]): base imponible de las rentas de
   explotaciones económicas no exentas y cuota íntegra al 10 por 100, en el Impuesto sobre
   Sociedades o —para las letras f) y g) del artículo 2— en el Impuesto sobre la Renta de no
   Residentes.
4. **Los donativos** ([LMec 17], [LMec 18]): se descartan los que no son irrevocables, puros y
   simples o los que superan la recompensa simbólica, se toma la base del artículo 18 y se le aplica
   el límite del valor normal de mercado ([LMec 18.2]).
5. **Deducción del donante persona física** ([LMec 19.1]): escala del 80 % hasta 250 € y del 40 %
   del resto, con el 45 % en favor de las entidades fidelizadas, y el límite de la base del artículo
   19.2, que se computa a efectos del apartado 1 del artículo 69 de la Ley 35/2006 ([LMec 19.2]).
6. **Deducción del donante persona jurídica** ([LMec 20.1]): 40 % de la base, 50 % por
   fidelización, con la base limitada al 15 % de la base imponible y el excedente arrastrable a los
   diez períodos siguientes ([LMec 20.2]).
7. **Lo que deduce el donante**: la deducción del artículo 19 o la del artículo 20 según sea persona
   física o jurídica, y ninguna cuando la entidad no es beneficiaria.

Las secciones de escenarios comprueban cada paso con `example … := by decide` y los teoremas de
integración demuestran que la cadena no admite atajos: sin artículo 3 no hay ni cuota del 10 % ni
deducción, y el límite del artículo 19.2 se respeta por construcción.

## Desajustes del modelo, interpretaciones y simplificaciones encontrados

Desajuste del modelo: el módulo de la ley da cada paso suelto. `EsEntidadSinFinesLucrativos`,
`cuotaIntegra`, `deduccionIRPF` y `deduccionIS` no se encadenan en ninguna definición, de modo que
nada impide —al componerlos a mano— deducir por un donativo hecho a una entidad que no cumple el
artículo 3 ni aplicar el 10 % a una entidad que no ha optado por el régimen. Este flujo añade la
cadena y la somete a prueba; no toca el otro módulo.
Caso: con un donativo de 1.000 € a una fundación que destina el 60 % de sus rentas, el módulo
devuelve `deduccionIRPF [{ importe := 1000 }] = 500` y `CumpleLosRequisitos = false` por separado,
sin que ninguna definición diga que la segunda anula la primera; el flujo devuelve `none`.
Fuente: [LMec 3], [LMec 16.a], [LMec 19.1] y [LMec 20.1].

Interpretación: [LMec 19.2] y el apartado 1 del artículo 69 de la Ley 35/2006 topan la base de la
deducción con un porcentaje de la base liquidable, pero no dicen a cuál de los donativos se imputa
el recorte cuando el donante ha donado a varias entidades y solo algunas están fidelizadas. Lo
decide `Criterios.recortaEnElOrdenDeclarado`: con `true` el recorte se lleva primero los donativos
declarados en último lugar (lectura adoptada, que es el orden en que se rellena la declaración) y
con `false` los primeros.
Caso: dos donativos de 1.000 €, uno a una entidad fidelizada y otro a una que no lo está, con una
base liquidable de 10.000 € que topa la base en 1.000 €: con `true` sobrevive el fidelizado y la
deducción es 537,50 €; con `false` sobrevive el otro y la deducción es 500 €.
Fuente: [LMec 19.2], que se remite al artículo 69.1 de la Ley 35/2006, de 28 de noviembre
(`fuentes/es/BOE-A-2006-20764.md`), y no fija el reparto.

Interpretación: [LMec 20.1] da el 50 % a «la base de la deducción en favor de esa misma entidad»
fidelizada, de modo que con donativos a varias entidades el porcentaje se aplica entidad por
entidad, mientras que el límite del apartado 2 se refiere a la base del período. El módulo del
artículo 20 recibe un único dato de fidelización; el flujo le pasa «todas las entidades
fidelizadas», de modo que un conjunto mixto deduce al 40 % y uno enteramente fidelizado al 50 %.
Caso: un donante jurídico con 200.000 € de base imponible —de modo que el límite del 15 % no
actúe— y dos donativos de 10.000 € a dos entidades fidelizadas deduce 10.000 € (el 50 % de los
20.000 €) y, si una de ellas no está fidelizada, 8.000 € (el 40 % de los 20.000 €), en vez de los
9.000 € que daría aplicar cada porcentaje a su entidad. El flujo no puede dar esa tercera cifra
sin repartir el límite del 15 % entre entidades, que la ley tampoco resuelve.
Fuente: [LMec 20.1], párrafos primero y segundo, y [LMec 20.2].

Simplificación: la base de los donativos llega valorada. El flujo recibe la base del artículo 18 ya
calculada por la modalidad —importe, valor contable, valoración de la Junta, gastos de la cesión de
uso— porque `LeyEspanola/OtrosTributos/Mecenazgo.lean` la declara para cada letra y este módulo no
la reconstruye desde el bien transmitido.
Caso: un donativo de bienes con 5.000 € de valor contable y 3.000 € de valor normal de mercado
llega al flujo como base 5.000 € con el límite 3.000 €, y deduce sobre 3.000 €.
Fuente: [LMec 18.1], letras a) a g), y [LMec 18.2].

Simplificación: el donante llega con su base liquidable y su base imponible del período como datos,
igual que en los módulos que este flujo compone: el flujo no reconstruye la liquidación del IRPF ni
la del Impuesto sobre Sociedades, y por eso la cuota del artículo 20 sobre la que se deduce no se
comprueba.
Caso: un donante persona física con base liquidable de 30.000 € topa la base de la deducción en
3.000 €, sin que el flujo calcule de dónde salen esos 30.000 €.
Fuente: [LMec 19.2], [LMec 20.1] y [LMec 20.2].

Interpretación: [LMec 20.1] manda deducir de «la cuota íntegra, minorada en las deducciones y
bonificaciones previstas en los Capítulos II, III y IV del Título VI» de la ley del Impuesto sobre
Sociedades: el flujo no reconstruye esa cuota previa y comprueba la deducción contra la base
imponible del período, que es lo que el artículo usa para el límite del apartado 2.
Caso: un donante jurídico con 100.000 € de base imponible y 20.000 € donados deduce 6.000 € (40 %
de los 15.000 € del límite), sin que el flujo reste antes las deducciones del Título VI.
Fuente: [LMec 20.1], primer párrafo, y [LMec 20.2].

Simplificación: los importes van en céntimos (`Centimos`) y los porcentajes en puntos básicos, con
el truncamiento al céntimo que fija `aplicarPuntosBasicos`. El truncamiento hace que las dos
lecturas del 50 % del artículo 20 —el 50 % directo o el 40 % más diez puntos— puedan diferir en un
céntimo, y el flujo usa siempre el 50 % del módulo.
Caso: una base de 7 céntimos deduce 3 céntimos con el 50 % directo y 2 céntimos sumando el 40 % y el
10 % por separado.
Fuente: [LMec 20.1]; `LeyEspanola/OtrosTributos/Tipos.lean` (`aplicarPuntosBasicos`).
-/

namespace LeyEspanola.OtrosTributos.FlujosMecenazgo

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.Mecenazgo

/-! ## Criterios interpretativos

Los del propio flujo y los que hereda el módulo que compone, que se pasan juntos para que un
escenario se declare una sola vez. -/

/-- Bifurcaciones interpretativas de este módulo y del de la Ley 49/2002. -/
structure Criterios where
  /-- Criterios del módulo de la ley: los artículos 3.2, 19.1 y 20.1. -/
  delMecenazgo : Mecenazgo.Criterios := {}
  /-- [LMec 19.2] El límite topa la base de la deducción en un porcentaje de la base liquidable sin
  decir a qué donativos se imputa el recorte cuando hay varios y solo algunos son fidelizados. `true` = el recorte se lleva primero los donativos declarados en último lugar, de
  modo que sobreviven los primeros (lectura adoptada); `false` = se lleva primero los primeros.
  Caso: dos donativos de 1.000 €, uno a una entidad fidelizada y otro no, con la base topada en
  1.000 €: con `true` la deducción es 537,50 € y con `false` 500 €.
  Fuente: [LMec 19.2] y el artículo 69.1 de la Ley 35/2006, de 28 de noviembre
  (`fuentes/es/BOE-A-2006-20764.md`), que fijan el tope pero no el reparto. -/
  recortaEnElOrdenDeclarado : Bool := true

/-! ## El escenario

Los datos de una donación: la entidad receptora con sus requisitos, sus rentas, el donante con su
base liquidable o imponible y los donativos recibidos. -/

/-- [LMec 17] [LMec 18] [LMec 19.1] Un donativo recibido: sus caracteres del artículo 17, la base
del artículo 18 ya valorada, el valor normal de mercado que la limita y el historial de donativos a
la misma entidad, del que sale la fidelización. -/
structure DonativoRecibido where
  /-- Caracteres del donativo: modalidad, irrevocabilidad, pureza, simplicidad y recompensa
  simbólica. -/
  donativo : Donativo := {}
  /-- [LMec 18.1] Base de la deducción, valorada según la modalidad del donativo. -/
  base : Centimos := 0
  /-- [LMec 18.2] Valor normal en el mercado del bien o derecho transmitido, que limita la base;
  `none` en los donativos dinerarios, que no tienen ese límite. -/
  valorNormalDeMercado : Option Centimos := none
  /-- [LMec 19.1] [LMec 20.1] Importes donados a esta misma entidad en el ejercicio y en los dos
  períodos impositivos inmediatos anteriores. -/
  historial : Historial := {}
  deriving Repr, DecidableEq

/-- Persona que dona, que es lo que decide si la deducción es la del artículo 19 o la del 20. -/
inductive TipoDeDonante where
  /-- [LMec 19.1] Contribuyente del Impuesto sobre la Renta de las Personas Físicas. -/
  | personaFisica
  /-- [LMec 20.1] Sujeto pasivo del Impuesto sobre Sociedades. -/
  | personaJuridica
  deriving Repr, DecidableEq

/-- Datos de una donación a una entidad sin fines lucrativos. -/
structure Escenario where
  /-- [LMec 2] Clase de entidad a la que pertenece la receptora y datos que la excluyen. -/
  entidad : Entidad := { clase := .fundacion }
  /-- [LMec 3] Los diez requisitos del artículo 3. -/
  datos : DatosEntidad := {}
  /-- [LMec 8.1] Rentas del ejercicio con su marca de exención, de las que sale la base imponible
  del Impuesto sobre Sociedades. -/
  rentasSujetas : List (Centimos × Bool) := []
  /-- [LMec 14.1] La entidad ha optado por el régimen del Título II. -/
  optaPorElRegimen : Bool := true
  /-- [LMec 14.1] La entidad ha renunciado a él. -/
  renunciaAlRegimen : Bool := false
  /-- El donante es persona física o jurídica. -/
  donante : TipoDeDonante := .personaFisica
  /-- [LMec 17] [LMec 18] Los donativos recibidos. -/
  donativos : List DonativoRecibido := []
  /-- [LMec 19.2] Base liquidable del donante persona física. -/
  baseLiquidableDelDonante : Centimos := 0
  /-- [LMec 19.2] Porcentaje del límite de la base de la deducción: el del apartado 1 del artículo
  69 de la Ley 35/2006, que esta ley no cifra y llega como dato. -/
  limiteDeLaBaseLiquidable : PuntosBasicos := Mecenazgo.limiteBaseLiquidablePorDefecto
  /-- [LMec 20.2] Base imponible del donante persona jurídica en el período. -/
  baseImponibleDelDonante : Centimos := 0
  /-- [LMec 20.2] Años transcurridos desde el período en que se generó el excedente que se
  arrastra. -/
  aniosDelExcedente : Nat := 0
  deriving Repr, DecidableEq

/-! ## Paso 1: la entidad sin fines lucrativos (arts. 2, 3 y 14) -/

/-- [LMec 3.2.b] [LMec 3.2.c] Base sobre la que se comprueba el 70 %: las rentas de las tres clases
del artículo 3.2, ya descontada la transmisión onerosa de inmueble afecto reinvertida y la dotación
patrimonial. -/
def baseDelSetentaPorCiento (e : Escenario) : Centimos := e.datos.rentas.total

/-- [LMec 3.2] Cumplimiento del destino de al menos el 70 % de las rentas e ingresos a los fines,
dentro del plazo que va del ejercicio en que se obtienen a los cuatro años siguientes a su cierre. -/
def cumpleElDestinoDeLasRentas (e : Escenario) (c : Criterios := {}) : Bool :=
  CumpleDestinoDeRentas e.datos.rentas e.datos.destinos c.delMecenazgo

/-- [LMec 3.5] Cumplimiento del número 5.º: los cargos son gratuitos, el reembolso de gastos no
pasa de los límites de las dietas del Impuesto sobre la Renta de las Personas Físicas, los
administradores que representan a la entidad en sociedades mercantiles reintegran su retribución y
nadie participa en los resultados económicos de la entidad. -/
def cumpleElNumeroQuinto (e : Escenario) : Bool :=
  e.datos.CumpleGratuidadDeLosCargos && e.datos.NoParticipaEnLosResultadosEconomicos

/-- [LMec 3] Verificación de los requisitos de la entidad receptora: los diez números del artículo,
con las exclusiones del 70 % de las letras b) y c) del apartado 2 y la exención del número 5.º de
las federaciones y asociaciones del artículo 2.e). -/
def verificaElArticuloTres (e : Escenario) (c : Criterios := {}) : Bool :=
  CumpleLosRequisitos e.datos c.delMecenazgo

/-- [LMec 2] [LMec 3] [LMec 14.1] La entidad es sin fines lucrativos y está vinculada al régimen:
pertenece a una clase del artículo 2 sin exclusión por jurisdicción no cooperativa, cumple el
artículo 3, ha optado por el régimen y no ha renunciado. -/
def esEntidadSinFinesLucrativos (e : Escenario) (c : Criterios := {}) : Bool :=
  VinculacionIndefinida e.optaPorElRegimen
    (Mecenazgo.EsEntidadSinFinesLucrativos e.entidad e.datos c.delMecenazgo)
    e.renunciaAlRegimen

/-- [LMec 16.a] La entidad receptora es beneficiaria del mecenazgo: como entidad sin fines
lucrativos lo es solo si le es de aplicación el régimen del Título II. -/
def esBeneficiaria (e : Escenario) (c : Criterios := {}) : Bool :=
  Beneficiario.EsBeneficiario .entidadSinFinesLucrativos (esEntidadSinFinesLucrativos e c)

/-- [LMec 3.2.c] Una renta que entra a la vez como ingreso y como partida excluida no mueve la base
del 70 %: la exclusión y su renta se anulan. -/
theorem la_dotacion_patrimonial_no_es_base_del_setenta (x : Centimos) (r : Rentas) :
    (Rentas.mk r.deExplotaciones r.deTransmisiones (r.deOtrosIngresos + x)
        r.transmisionDeInmuebleAfectoReinvertida (r.dotacionPatrimonial + x)).total = r.total := by
  simp [Rentas.total, Rentas.importe, Nat.add_sub_add_right]

/-- [LMec 3.2.b] Lo mismo con la transmisión onerosa de un inmueble afecto cuyo importe se
reinvierte: no aumenta la base del 70 %. -/
theorem la_transmision_reinvertida_no_es_base_del_setenta (x : Centimos) (r : Rentas) :
    (Rentas.mk r.deExplotaciones (r.deTransmisiones + x) r.deOtrosIngresos
        (r.transmisionDeInmuebleAfectoReinvertida + x) r.dotacionPatrimonial).total = r.total := by
  simp [Rentas.total, Rentas.importe, Nat.add_sub_add_right]

/-- [LMec 3.5] La exención de la gratuidad de los cargos que el párrafo segundo concede a las
entidades del artículo 2.e) no alcanza a la prohibición de participar en los resultados económicos
del párrafo cuarto: quien participa en ellos incumple el número 5.º sea cual sea su clase. -/
theorem la_participacion_en_los_resultados_incumple_el_numero_quinto (e : Escenario)
    (h : e.datos.participaEnLosResultadosEconomicos = true) : cumpleElNumeroQuinto e = false := by
  simp [cumpleElNumeroQuinto, DatosEntidad.NoParticipaEnLosResultadosEconomicos, h]

/-- [LMec 3] [LMec 14.1] El incumplimiento del artículo 3 impide la vinculación al régimen: la
entidad no es sin fines lucrativos aunque haya optado por él. -/
theorem sin_el_articulo_tres_no_hay_regimen (e : Escenario) (c : Criterios)
    (h : verificaElArticuloTres e c = false) : esEntidadSinFinesLucrativos e c = false := by
  unfold esEntidadSinFinesLucrativos VinculacionIndefinida verificaElArticuloTres at *
  simp [Mecenazgo.EsEntidadSinFinesLucrativos, h]

/-- [LMec 16.a] Sin artículo 3 la entidad no es beneficiaria del mecenazgo. -/
theorem sin_el_articulo_tres_no_hay_beneficiaria (e : Escenario) (c : Criterios)
    (h : verificaElArticuloTres e c = false) : esBeneficiaria e c = false := by
  unfold esBeneficiaria
  rw [sin_el_articulo_tres_no_hay_regimen e c h]
  rfl

/-- [LMec 14.1] La renuncia desvincula del régimen aunque la entidad cumpla el artículo 3 y haya
optado por él. -/
example : esEntidadSinFinesLucrativos { renunciaAlRegimen := true } = false := by decide

/-! ## Paso 2: la entidad beneficiaria (art. 16.a) -/

/-- [LMec 16.a] La verificación del artículo 3 y la condición de beneficiaria son el mismo hecho:
no hay beneficiaria sin artículo 3 y no hay artículo 3 sin beneficiaria. -/
theorem la_beneficiaria_es_la_que_cumple_el_articulo_tres (e : Escenario) (c : Criterios) :
    esBeneficiaria e c = esEntidadSinFinesLucrativos e c := by
  unfold esBeneficiaria
  cases esEntidadSinFinesLucrativos e c <;> rfl

/-! ## Paso 3: tributación de la entidad (arts. 5, 8.1 y 10) -/

/-- [LMec 8.1] Base imponible: solo las rentas derivadas de explotaciones económicas no exentas. -/
def baseImponibleDelImpuesto (e : Escenario) : Centimos := BaseImponible e.rentasSujetas

/-- [LMec 5] Impuesto por el que tributa la entidad receptora: el de Sociedades o, para las letras
f) y g) del artículo 2, el de la Renta de no Residentes. -/
def impuestoDeLaEntidad (e : Escenario) : Impuesto := ImpuestoAplicable e.entidad.clase

/-- [LMec 5] [LMec 10] [LMec 14.1] Cuota íntegra del régimen: la base imponible positiva gravada al
10 por 100, que se aplica igual en el Impuesto sobre Sociedades y en el de la Renta de no
Residentes. `none` cuando la entidad no está vinculada al régimen, porque entonces no hay tipo del
10 por 100 que aplicar. -/
def cuotaDelImpuesto (e : Escenario) (c : Criterios := {}) : Option Centimos :=
  if esEntidadSinFinesLucrativos e c then some (cuotaIntegra (baseImponibleDelImpuesto e)) else none

/-- [LMec 10] La cuota del régimen es el 10 por 100 de la base imponible de las rentas no exentas:
sin vinculación al régimen no hay cuota del 10 por 100. -/
theorem la_cuota_del_regimen_es_el_diez_por_ciento (e : Escenario) (c : Criterios)
    (h : esEntidadSinFinesLucrativos e c = true) :
    cuotaDelImpuesto e c = some (aplicarPuntosBasicos (baseImponibleDelImpuesto e) 1000) := by
  simp [cuotaDelImpuesto, h, cuotaIntegra, tipoImpositivo]

/-- [LMec 14.1] Sin vinculación al régimen no hay cuota del 10 por 100. -/
theorem sin_regimen_no_hay_cuota (e : Escenario) (c : Criterios)
    (h : esEntidadSinFinesLucrativos e c = false) : cuotaDelImpuesto e c = none := by
  simp [cuotaDelImpuesto, h]

/-- [LMec 8.1] Una renta exenta no entra en la base imponible del régimen. -/
theorem las_rentas_exentas_no_tributan (e : Escenario) (importe : Centimos) :
    baseImponibleDelImpuesto { e with rentasSujetas := (importe, true) :: e.rentasSujetas } =
      baseImponibleDelImpuesto e := by
  simpa [baseImponibleDelImpuesto] using la_renta_exenta_no_entra_en_la_base importe e.rentasSujetas

/-- [LMec 5] [LMec 10] Las entidades no residentes del artículo 2.f) tributan por el Impuesto sobre
la Renta de no Residentes y no por el de Sociedades, y su cuota es la misma del 10 por 100: el
régimen del Título II no cambia de impuesto, solo de nombre. -/
theorem la_no_residente_tributa_por_el_irnr_con_el_mismo_tipo (e : Escenario) (c : Criterios)
    (hclase : e.entidad.clase = .noResidenteConEstablecimientoPermanente)
    (h : esEntidadSinFinesLucrativos e c = true) :
    impuestoDeLaEntidad e = .noResidentes ∧
      cuotaDelImpuesto e c = some (aplicarPuntosBasicos (baseImponibleDelImpuesto e) 1000) := by
  constructor
  · unfold impuestoDeLaEntidad
    rw [hclase]
    rfl
  · exact la_cuota_del_regimen_es_el_diez_por_ciento e c h

/-! ## Paso 4: los donativos (arts. 17 y 18) -/

/-- [LMec 18.2] Base de la deducción del donativo: la del artículo 18 con el límite máximo del
valor normal en el mercado del bien o derecho. -/
def DonativoRecibido.baseDeLaDeduccion (d : DonativoRecibido) : Centimos :=
  match d.valorNormalDeMercado with
  | none => d.base
  | some valor => BaseConElLimiteDelValorDeMercado d.base valor

/-- [LMec 17] Donativos con derecho a deducción: los irrevocables, puros y simples, que no son
cuotas de afiliación con derecho a prestación y cuya recompensa simbólica respeta el 15 % y los
25.000 €. -/
def donativosDeducibles (e : Escenario) : List DonativoRecibido :=
  e.donativos.filter (fun d => d.donativo.DaDerechoADeduccion)

/-- [LMec 17] [LMec 18] [LMec 19.1] [LMec 20.1] El donativo como base de la deducción ya valorada y
con la fidelización que resulta de su historial. -/
def DonativoRecibido.declarado (d : DonativoRecibido) (c : Criterios := {}) : DonativoDeclarado :=
  { importe := d.baseDeLaDeduccion, fidelizada := d.historial.Fidelizada c.delMecenazgo }

/-- [LMec 17] [LMec 18] Los donativos que llegan a la escala de los artículos 19 y 20. -/
def donativosDeclarados (e : Escenario) (c : Criterios := {}) : List DonativoDeclarado :=
  (donativosDeducibles e).map (fun d => d.declarado c)

/-- [LMec 17] Un donativo que no es irrevocable no llega a la escala: no da base. -/
theorem el_donativo_no_irrevocable_no_llega_a_la_escala (c : Criterios) (d : DonativoRecibido)
    (h : d.donativo.irrevocable = false) :
    d.declarado c ∉ donativosDeclarados { donativos := [d] } c := by
  simp [donativosDeclarados, donativosDeducibles, Donativo.DaDerechoADeduccion,
    Donativo.EsIrrevocablePuroYSimple, h]

/-- [LMec 17.2] La recompensa simbólica que pasa del 15 % del valor deja el donativo sin derecho a
deducción. -/
example : DonativoRecibido.declarado
    { donativo := { valor := euros 10000, valorDeLoRecibido := euros 2000 }, base := euros 10000 } ∉
      donativosDeclarados { donativos :=
        [{ donativo := { valor := euros 10000, valorDeLoRecibido := euros 2000 },
           base := euros 10000 }] } := by decide

/-- [LMec 18.2] La base de un donativo de bienes nunca supera el valor normal de mercado. -/
theorem la_base_del_donativo_no_supera_el_valor_de_mercado (d : DonativoRecibido)
    (valor : Centimos) (h : d.valorNormalDeMercado = some valor) :
    d.baseDeLaDeduccion ≤ valor := by
  simp [DonativoRecibido.baseDeLaDeduccion, h]
  exact la_base_no_supera_el_valor_de_mercado d.base valor

/-! ## Paso 5: la deducción del donante persona física (art. 19) -/

/-- [LMec 19.1] Base de la deducción del conjunto de donativos con derecho a deducción. -/
def baseDelIRPF (e : Escenario) (c : Criterios := {}) : Centimos :=
  baseDelConjunto (donativosDeclarados e c)

/-- [LMec 19.2] Base computable a efectos del límite del apartado 1 del artículo 69 de la Ley
35/2006: no puede exceder del porcentaje de la base liquidable que el escenario trae como dato. -/
def baseComputableDelIRPF (e : Escenario) (c : Criterios := {}) : Centimos :=
  baseComputableIRPF (baseDelIRPF e c) e.baseLiquidableDelDonante e.limiteDeLaBaseLiquidable

/-- [LMec 19.2] Donativos en el orden en que el límite los recorta: el declarado o el inverso,
según `Criterios.recortaEnElOrdenDeclarado`. -/
def donativosEnElOrdenDelRecorte (e : Escenario) (c : Criterios := {}) : List DonativoDeclarado :=
  if c.recortaEnElOrdenDeclarado then donativosDeclarados e c else (donativosDeclarados e c).reverse

/-- [LMec 19.2] Recorte de la base al límite: cada donativo conserva su importe mientras quede base
disponible y el siguiente solo toma lo que queda. -/
def acotarALaBaseComputable : Centimos → List DonativoDeclarado → List DonativoDeclarado
  | _, [] => []
  | disponible, d :: ds =>
    { d with importe := min d.importe disponible } ::
      acotarALaBaseComputable (disponible - min d.importe disponible) ds

/-- [LMec 19.2] Los donativos con la base ya recortada por el límite. -/
def donativosAcotados (e : Escenario) (c : Criterios := {}) : List DonativoDeclarado :=
  let acotados :=
    acotarALaBaseComputable (baseComputableDelIRPF e c) (donativosEnElOrdenDelRecorte e c)
  if c.recortaEnElOrdenDeclarado then acotados else acotados.reverse

/-- [LMec 19.1] [LMec 19.2] Deducción de la cuota íntegra del Impuesto sobre la Renta de las
Personas Físicas: la escala del 80 %, el 40 % y el 45 % aplicada a la base ya topada por el límite
del apartado 2. -/
def deduccionEnElIRPF (e : Escenario) (c : Criterios := {}) : Centimos :=
  deduccionIRPF (donativosAcotados e c) c.delMecenazgo

/-- La suma de los importes de una lista de donativos no cambia al invertirla. -/
theorem baseDelConjunto_reverse (ds : List DonativoDeclarado) :
    baseDelConjunto ds.reverse = baseDelConjunto ds := by
  simp [baseDelConjunto, List.map_reverse, List.sum_reverse]

/-- [LMec 19.2] El recorte reparte como mucho la base computable: la suma de lo que sobrevive no la
excede. -/
theorem el_recorte_no_supera_lo_disponible (disponible : Centimos) (ds : List DonativoDeclarado) :
    baseDelConjunto (acotarALaBaseComputable disponible ds) ≤ disponible := by
  induction ds generalizing disponible with
  | nil => simp [acotarALaBaseComputable, baseDelConjunto]
  | cons d ds ih =>
    have hle : min d.importe disponible ≤ disponible := Nat.min_le_right _ _
    have h := ih (disponible - min d.importe disponible)
    have hsum : baseDelConjunto (acotarALaBaseComputable disponible (d :: ds)) =
        min d.importe disponible +
          baseDelConjunto (acotarALaBaseComputable (disponible - min d.importe disponible) ds) := by
      simp [acotarALaBaseComputable, baseDelConjunto, List.sum_cons]
    rw [hsum]
    calc min d.importe disponible +
          baseDelConjunto (acotarALaBaseComputable (disponible - min d.importe disponible) ds)
        ≤ min d.importe disponible + (disponible - min d.importe disponible) :=
          Nat.add_le_add_left h _
      _ = disponible := Nat.add_sub_of_le hle

/-- [LMec 19.2] Si la base del conjunto cabe en el límite, el recorte no toca ningún donativo. -/
theorem sin_recorte_la_lista_no_cambia (disponible : Centimos) (ds : List DonativoDeclarado)
    (h : baseDelConjunto ds ≤ disponible) : acotarALaBaseComputable disponible ds = ds := by
  induction ds generalizing disponible with
  | nil => simp [acotarALaBaseComputable]
  | cons d ds ih =>
    have hsum : baseDelConjunto (d :: ds) = d.importe + baseDelConjunto ds := by
      simp [baseDelConjunto, List.sum_cons]
    have h1 : d.importe ≤ disponible := by
      rw [hsum] at h
      exact Nat.le_trans (Nat.le_add_right _ _) h
    have h2 : baseDelConjunto ds ≤ disponible - d.importe := by
      rw [hsum] at h
      exact Nat.le_sub_of_add_le (by rwa [Nat.add_comm] at h)
    rw [acotarALaBaseComputable, Nat.min_eq_left h1, ih _ h2]

/-- [LMec 19.2] La base sobre la que se aplica la escala del artículo 19 nunca supera el límite de
la base liquidable. -/
theorem la_base_de_la_deduccion_no_supera_el_limite (e : Escenario) (c : Criterios) :
    baseDelConjunto (donativosAcotados e c) ≤
      aplicarPuntosBasicos e.baseLiquidableDelDonante e.limiteDeLaBaseLiquidable := by
  have hrecorte := el_recorte_no_supera_lo_disponible (baseComputableDelIRPF e c)
    (donativosEnElOrdenDelRecorte e c)
  have hlimite := la_base_no_supera_el_limite_de_la_base_liquidable (baseDelIRPF e c)
    e.baseLiquidableDelDonante e.limiteDeLaBaseLiquidable
  unfold donativosAcotados
  split
  · exact Nat.le_trans hrecorte hlimite
  · rw [baseDelConjunto_reverse]
    exact Nat.le_trans hrecorte hlimite

/-- [LMec 19.2] Cuando la base del conjunto cabe en el límite, la deducción es exactamente la del
módulo de la ley: el flujo no cambia la escala del artículo 19. -/
theorem sin_recorte_la_deduccion_es_la_del_modulo (e : Escenario) (c : Criterios)
    (h : baseDelIRPF e c ≤ aplicarPuntosBasicos e.baseLiquidableDelDonante e.limiteDeLaBaseLiquidable) :
    deduccionEnElIRPF e c = deduccionIRPF (donativosDeclarados e c) c.delMecenazgo := by
  have hcomputable : baseComputableDelIRPF e c = baseDelIRPF e c := by
    simp [baseComputableDelIRPF, baseComputableIRPF, Nat.min_eq_left h]
  have hcabe : baseDelConjunto (donativosEnElOrdenDelRecorte e c) ≤ baseComputableDelIRPF e c := by
    rw [hcomputable]
    unfold donativosEnElOrdenDelRecorte
    split
    · exact Nat.le_refl _
    · rw [baseDelConjunto_reverse]
      exact Nat.le_refl _
  unfold deduccionEnElIRPF donativosAcotados
  rw [sin_recorte_la_lista_no_cambia _ _ hcabe]
  unfold donativosEnElOrdenDelRecorte
  split
  · rfl
  · simp [List.reverse_reverse]

/-- [LMec 17] [LMec 19.1] Sin donativos con derecho a deducción no hay deducción. -/
theorem sin_donativos_con_derecho_no_hay_deduccion (e : Escenario) (c : Criterios)
    (h : donativosDeducibles e = []) : deduccionEnElIRPF e c = 0 := by
  have hdeclarados : donativosDeclarados e c = [] := by
    simp [donativosDeclarados, h]
  have hbase : baseDelIRPF e c = 0 := by
    simp [baseDelIRPF, hdeclarados, baseDelConjunto]
  have hcomputable : baseComputableDelIRPF e c = 0 := by
    simp [baseComputableDelIRPF, baseComputableIRPF, hbase]
  unfold deduccionEnElIRPF donativosAcotados donativosEnElOrdenDelRecorte
  rw [hcomputable, hdeclarados]
  split <;> simp [acotarALaBaseComputable, sin_donativos_no_hay_deduccion]

/-! ## Paso 6: la deducción del donante persona jurídica (art. 20) -/

/-- [LMec 20.1] Base de la deducción del donante sujeto pasivo del Impuesto sobre Sociedades: el
conjunto de sus donativos con derecho a deducción, valorados según el artículo 18. -/
def baseDelIS (e : Escenario) (c : Criterios := {}) : Centimos :=
  baseDelConjunto (donativosDeclarados e c)

/-- [LMec 20.2] Base deducible: la que no excede del 15 % de la base imponible del período. -/
def baseDeducibleDelIS (e : Escenario) (c : Criterios := {}) : Centimos :=
  baseDeducibleEnElIS (baseDelIS e c) e.baseImponibleDelDonante

/-- [LMec 20.1] Fidelización del donante jurídico: el 50 % alcanza a la base en favor de una misma
entidad fidelizada, de modo que el flujo lo aplica cuando todos sus donativos van a entidades que lo
están. -/
def estaFidelizadoElDonanteJuridico (e : Escenario) (c : Criterios := {}) : Bool :=
  decide ((donativosDeclarados e c).all (fun d => d.fidelizada))

/-- [LMec 20.1] [LMec 20.2] Deducción de la cuota íntegra del Impuesto sobre Sociedades: el 40 % de
la base deducible, o el 50 % si las entidades están fidelizadas, con la base ya topada en el 15 % de
la base imponible. -/
def deduccionEnElIS (e : Escenario) (c : Criterios := {}) : Centimos :=
  deduccionIS (baseDelIS e c) e.baseImponibleDelDonante (estaFidelizadoElDonanteJuridico e c)

/-- [LMec 20.2] Cantidades de la base que no caben en el límite y se arrastran. -/
def excedenteDelIS (e : Escenario) (c : Criterios := {}) : Centimos :=
  excedenteArrastrable (baseDelIS e c) e.baseImponibleDelDonante

/-- [LMec 20.2] El excedente se aplica en los períodos que concluyan en los diez años inmediatos y
sucesivos. -/
def seAplicaElExcedente (e : Escenario) : Bool := AplicableEnElAnio e.aniosDelExcedente

/-- [LMec 20.2] La base deducible del donante jurídico no excede del 15 % de su base imponible. -/
theorem la_base_del_is_no_supera_el_quince_por_ciento (e : Escenario) (c : Criterios) :
    baseDeducibleDelIS e c ≤ aplicarPuntosBasicos e.baseImponibleDelDonante limiteDeLaBaseEnElIS :=
  la_base_no_excede_del_quince_por_ciento (baseDelIS e c) e.baseImponibleDelDonante

/-- [LMec 20.2] Si la base cabe en el límite del 15 % no hay excedente que arrastrar. -/
theorem el_is_no_arrastra_si_la_base_cabe (e : Escenario) (c : Criterios)
    (h : baseDelIS e c ≤ aplicarPuntosBasicos e.baseImponibleDelDonante limiteDeLaBaseEnElIS) :
    excedenteDelIS e c = 0 :=
  sin_excedente_si_la_base_cabe (baseDelIS e c) e.baseImponibleDelDonante h

/-- [LMec 20.2] El excedente deja de aplicarse pasados los diez años. -/
theorem el_excedente_caduca_a_los_diez_anios (e : Escenario) (h : 10 < e.aniosDelExcedente) :
    seAplicaElExcedente e = false :=
  fuera_del_plazo_de_arrastre_no_se_aplica e.aniosDelExcedente h

/-- [LMec 20.1] El 50 % por fidelización no rebaja la deducción del donante jurídico. -/
theorem la_fidelizacion_no_rebaja_la_deduccion_del_is (e : Escenario) (c : Criterios) :
    deduccionIS (baseDelIS e c) e.baseImponibleDelDonante false ≤ deduccionEnElIS e c := by
  unfold deduccionEnElIS
  cases estaFidelizadoElDonanteJuridico e c
  · exact Nat.le_refl _
  · exact la_fidelizacion_aumenta_la_deduccion_del_is _ _

/-! ## Paso 7: lo que deduce el donante -/

/-- [LMec 19] [LMec 20] Deducción del donante: la del artículo 19 si es persona física y la del 20
si es jurídica, y ninguna si la entidad no es beneficiaria del mecenazgo. -/
def deduccionDelDonante (e : Escenario) (c : Criterios := {}) : Option Centimos :=
  if esBeneficiaria e c then
    match e.donante with
    | .personaFisica => some (deduccionEnElIRPF e c)
    | .personaJuridica => some (deduccionEnElIS e c)
  else none

/-- [LMec 16.a] Sin entidad beneficiaria no hay deducción para el donante, sea persona física o
jurídica: el artículo 16 condiciona todos los incentivos del Título III. -/
theorem sin_beneficiaria_no_hay_deduccion (e : Escenario) (c : Criterios)
    (h : esBeneficiaria e c = false) : deduccionDelDonante e c = none := by
  simp [deduccionDelDonante, h]

/-- [LMec 3] [LMec 10] [LMec 16.a] El incumplimiento del artículo 3 apaga a la vez la tributación
de la entidad al 10 por 100 y la deducción del donante: los dos incentivos cuelgan del mismo
requisito. -/
theorem el_incumplimiento_del_articulo_tres_lo_apaga_todo (e : Escenario) (c : Criterios)
    (h : verificaElArticuloTres e c = false) :
    cuotaDelImpuesto e c = none ∧ deduccionDelDonante e c = none :=
  ⟨sin_regimen_no_hay_cuota e c (sin_el_articulo_tres_no_hay_regimen e c h),
    sin_beneficiaria_no_hay_deduccion e c (sin_el_articulo_tres_no_hay_beneficiaria e c h)⟩

/-- [LMec 19] El donante persona física deduce por el artículo 19. -/
theorem el_donante_fisico_deduce_por_el_articulo_19 (e : Escenario) (c : Criterios)
    (h : esBeneficiaria e c = true) (hd : e.donante = .personaFisica) :
    deduccionDelDonante e c = some (deduccionEnElIRPF e c) := by
  simp [deduccionDelDonante, h, hd]

/-- [LMec 20] El donante persona jurídica deduce por el artículo 20. -/
theorem el_donante_juridico_deduce_por_el_articulo_20 (e : Escenario) (c : Criterios)
    (h : esBeneficiaria e c = true) (hd : e.donante = .personaJuridica) :
    deduccionDelDonante e c = some (deduccionEnElIS e c) := by
  simp [deduccionDelDonante, h, hd]

/-! ## Escenarios

Cada escenario es un `def` para que las variantes se obtengan con `{ … with … }` de un solo campo.
-/

/-- Escenario 1: una fundación que destina el 70 % de sus 200.000 € de rentas de explotación a sus
fines, con 50.000 € de cifra de negocios no exenta (el 25 %, por debajo del 40 % del artículo 3.3) y
150.000 € de rentas exentas, que recibe un donativo dinerario de 1.000 € de un donante que solo le ha
donado este ejercicio. -/
def escenarioFundacion : Escenario where
  datos :=
    { rentas := { deExplotaciones := euros 200000 }
      destinos := [{ clase := .explotaciones, importe := euros 140000 }]
      cifraDeNegociosNoExentas := euros 50000
      ingresosTotales := euros 200000 }
  rentasSujetas := [(euros 50000, false), (euros 150000, true)]
  donativos :=
    [{ donativo := { valor := euros 1000 }
       base := euros 1000
       historial := { esteEjercicio := euros 1000 } }]
  baseLiquidableDelDonante := euros 30000
  baseImponibleDelDonante := euros 100000

/-- Escenario 2: el escenario 1 con un donante sujeto pasivo del Impuesto sobre Sociedades. -/
def escenarioFundacionConDonanteJuridico : Escenario :=
  { escenarioFundacion with donante := .personaJuridica }

/-- Escenario 3: una fundación con 50.000 € de rentas de explotación y 150.000 € de otros ingresos,
de los que 100.000 € son aportaciones en concepto de dotación patrimonial que el artículo 3.2.c)
excluye del 70 %; destina 70.000 €. -/
def escenarioConDotacionPatrimonial : Escenario where
  datos :=
    { rentas := { deExplotaciones := euros 50000, deOtrosIngresos := euros 150000
                  dotacionPatrimonial := euros 100000 }
      destinos := [{ clase := .otrosIngresos, importe := euros 70000 }]
      ingresosTotales := euros 200000 }
  rentasSujetas := [(euros 50000, false)]
  donativos := [{ donativo := { valor := euros 1000 }, base := euros 1000 }]
  baseLiquidableDelDonante := euros 30000

/-- Escenario 4: la misma fundación si esos 100.000 € no fueran dotación patrimonial. -/
def escenarioSinDotacionPatrimonial : Escenario :=
  { escenarioConDotacionPatrimonial with
    datos := { escenarioConDotacionPatrimonial.datos with
      rentas := { escenarioConDotacionPatrimonial.datos.rentas with dotacionPatrimonial := 0 } } }

/-- Escenario 5: una fundación que transmite un inmueble afecto por 200.000 € y reinvierte el
importe, de modo que el artículo 3.2.b) lo excluye del 70 %: la base son los 100.000 € de rentas de
explotación y destina 100.000 €. -/
def escenarioConTransmisionReinvertida : Escenario where
  datos :=
    { rentas := { deExplotaciones := euros 100000, deTransmisiones := euros 200000
                  transmisionDeInmuebleAfectoReinvertida := euros 200000 }
      destinos := [{ clase := .explotaciones, importe := euros 100000 }]
      ingresosTotales := euros 300000 }
  rentasSujetas := [(euros 100000, false)]
  donativos := [{ donativo := { valor := euros 1000 }, base := euros 1000 }]
  baseLiquidableDelDonante := euros 30000

/-- Escenario 6: la misma transmisión sin reinvertir el importe, que entonces sí computa. -/
def escenarioSinReinversion : Escenario :=
  { escenarioConTransmisionReinvertida with
    datos := { escenarioConTransmisionReinvertida.datos with
      rentas := { escenarioConTransmisionReinvertida.datos.rentas with
        transmisionDeInmuebleAfectoReinvertida := 0 } } }

/-- Escenario 7: una federación del artículo 2.e), exenta de la gratuidad de los cargos, que los
retribuye pero en la que nadie participa en los resultados económicos. -/
def escenarioFederacion : Escenario where
  entidad := { clase := .federacionOAsociacionDeEntidades }
  datos :=
    { rentas := { deExplotaciones := euros 200000 }
      destinos := [{ importe := euros 140000 }]
      ingresosTotales := euros 200000
      exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false }
  rentasSujetas := [(euros 50000, false)]
  donativos := [{ donativo := { valor := euros 1000 }, base := euros 1000 }]
  baseLiquidableDelDonante := euros 30000

/-- Escenario 8: la misma federación con patronos que participan en los resultados de una
explotación no exenta. -/
def escenarioFederacionConParticipacion : Escenario :=
  { escenarioFederacion with
    datos := { escenarioFederacion.datos with participaEnLosResultadosEconomicos := true } }

/-- Escenario 9: un donativo de bienes de 5.000 € de valor contable con 3.000 € de valor normal en
el mercado. -/
def escenarioConDonativoDeBienes : Escenario :=
  { escenarioFundacion with
    donativos :=
      [{ donativo := { aportacion := .deBienesODerechos, valor := euros 5000 }
         base := euros 5000
         valorNormalDeMercado := some (euros 3000) }] }

/-- Escenario 10: un donante jurídico que dona 20.000 € sobre una base imponible de 100.000 €, con
un excedente que arrastra desde hace once años. -/
def escenarioConLimiteDelQuincePorCiento : Escenario :=
  { escenarioFundacion with
    donante := .personaJuridica
    donativos := [{ donativo := { valor := euros 20000 }, base := euros 20000 }]
    baseImponibleDelDonante := euros 100000
    aniosDelExcedente := 11 }

/-- Escenario 11: el escenario 10 con las entidades fidelizadas. -/
def escenarioConLimiteYFidelizacion : Escenario :=
  { escenarioConLimiteDelQuincePorCiento with
    donativos :=
      [{ donativo := { valor := euros 20000 }
         base := euros 20000
         historial := { esteEjercicio := euros 20000, haceUnEjercicio := euros 20000
                        haceDosEjercicios := euros 20000 } }] }

/-- Escenario 12: dos donativos de 1.000 €, el primero a una entidad fidelizada y el segundo no, con
una base liquidable de 10.000 € que topa la base de la deducción en 1.000 €. -/
def escenarioConDosEntidadesAlLimite : Escenario :=
  { escenarioFundacion with
    donativos :=
      [{ donativo := { valor := euros 1000 }
         base := euros 1000
         historial := { esteEjercicio := euros 1000, haceUnEjercicio := euros 1000
                        haceDosEjercicios := euros 1000 } },
       { donativo := { valor := euros 1000 }, base := euros 1000 }]
    baseLiquidableDelDonante := euros 10000 }

/-- Escenario 13: un donativo revocable, que el artículo 17.1 deja fuera de la deducción. -/
def escenarioSinIrrevocabilidad : Escenario :=
  { escenarioFundacion with
    donativos :=
      [{ donativo := { valor := euros 1000, irrevocable := false }, base := euros 1000 }] }

/-- Escenario 14: una entidad no residente con establecimiento permanente del artículo 2.f), que
tributa por el Impuesto sobre la Renta de no Residentes. -/
def escenarioEntidadNoResidente : Escenario :=
  { escenarioFundacion with entidad := { clase := .noResidenteConEstablecimientoPermanente } }

/-- Escenario 15: el escenario 1 con una entidad que renuncia al régimen. -/
def escenarioConRenuncia : Escenario := { escenarioFundacion with renunciaAlRegimen := true }

/-! ## Escenario 1: la fundación que cumple el artículo 3

El recorrido completo en un solo escenario: la verificación del artículo 3, la cuota del 10 por 100
de las rentas no exentas y la deducción del donante persona física. -/

example : baseDelSetentaPorCiento escenarioFundacion = euros 200000 := by decide
example : cumpleElDestinoDeLasRentas escenarioFundacion = true := by decide
example : verificaElArticuloTres escenarioFundacion = true := by decide
example : esEntidadSinFinesLucrativos escenarioFundacion = true := by decide
example : esBeneficiaria escenarioFundacion = true := by decide
example : impuestoDeLaEntidad escenarioFundacion = .sociedades := by decide
example : baseImponibleDelImpuesto escenarioFundacion = euros 50000 := by decide
example : cuotaDelImpuesto escenarioFundacion = some (euros 5000) := by decide
example : donativosDeducibles escenarioFundacion =
    [{ donativo := { valor := euros 1000 }
       base := euros 1000
       historial := { esteEjercicio := euros 1000 } }] := by decide
example : donativosDeclarados escenarioFundacion =
    [{ importe := euros 1000, fidelizada := false }] := by decide
example : baseDelIRPF escenarioFundacion = euros 1000 := by decide
example : baseComputableDelIRPF escenarioFundacion = euros 1000 := by decide
example : baseDelConjunto (donativosAcotados escenarioFundacion) = euros 1000 := by decide
example : deduccionEnElIRPF escenarioFundacion = euros 500 := by decide
example : deduccionDelDonante escenarioFundacion = some (euros 500) := by decide

/-- [LMec 3] [LMec 10] [LMec 19.1] El flujo completo de la fundación: cumple el artículo 3, tributa
5.000 € por el 10 por 100 de sus 50.000 € de rentas no exentas y su donante deduce 500 € de los
1.000 € donados. -/
theorem el_flujo_completo_de_la_fundacion :
    verificaElArticuloTres escenarioFundacion = true ∧
      cuotaDelImpuesto escenarioFundacion = some (euros 5000) ∧
        deduccionDelDonante escenarioFundacion = some (euros 500) := by decide

/-- [LMec 8.1] De las 200.000 € de rentas, las 150.000 € exentas no entran en la base imponible: la
cuota sale solo de las 50.000 € de la explotación no exenta. -/
theorem la_cuota_sale_solo_de_las_rentas_no_exentas :
    baseImponibleDelImpuesto escenarioFundacion = euros 50000 ∧
      baseImponibleDelImpuesto { escenarioFundacion with rentasSujetas := [] } = 0 := by decide

/-! ## Escenario 2: el mismo donativo a un donante sujeto pasivo del Impuesto sobre Sociedades

La misma donación de 1.000 € deduce por el artículo 20 y no por el 19, y sin fidelización el
porcentaje es el 40 %. -/

example : baseDelIS escenarioFundacionConDonanteJuridico = euros 1000 := by decide
example : baseDeducibleDelIS escenarioFundacionConDonanteJuridico = euros 1000 := by decide
example : estaFidelizadoElDonanteJuridico escenarioFundacionConDonanteJuridico = false := by decide
example : deduccionEnElIS escenarioFundacionConDonanteJuridico = euros 400 := by decide
example : excedenteDelIS escenarioFundacionConDonanteJuridico = 0 := by decide
example : deduccionDelDonante escenarioFundacionConDonanteJuridico = some (euros 400) := by decide

/-- [LMec 19.1] [LMec 20.1] El mismo donativo de 1.000 € a la misma fundación deduce 500 € si el
donante es persona física y 400 € si es persona jurídica y no está fidelizado. -/
theorem el_donante_fisico_deduce_mas_que_el_juridico :
    deduccionEnElIRPF escenarioFundacion = euros 500 ∧
      deduccionEnElIS escenarioFundacionConDonanteJuridico = euros 400 := by decide

/-! ## Escenarios 3 y 4: la dotación patrimonial del artículo 3.2.c)

La misma fundación con 100.000 € de aportaciones en concepto de dotación patrimonial: con la
exclusión cumple el 70 % y sin ella no lo cumple, de modo que la deducción desaparece. -/

example : baseDelSetentaPorCiento escenarioConDotacionPatrimonial = euros 100000 := by decide
example : baseDelSetentaPorCiento escenarioSinDotacionPatrimonial = euros 200000 := by decide
example : cumpleElDestinoDeLasRentas escenarioConDotacionPatrimonial = true := by decide
example : cumpleElDestinoDeLasRentas escenarioSinDotacionPatrimonial = false := by decide
example : verificaElArticuloTres escenarioSinDotacionPatrimonial = false := by decide
example : deduccionDelDonante escenarioConDotacionPatrimonial = some (euros 500) := by decide
example : deduccionDelDonante escenarioSinDotacionPatrimonial = none := by decide

/-- [LMec 3.2.c] La exclusión de la dotación patrimonial es lo que sostiene el 70 %: sin ella la
entidad incumple el artículo 3 y el donante no deduce nada. -/
theorem la_dotacion_patrimonial_sostiene_el_flujo :
    verificaElArticuloTres escenarioConDotacionPatrimonial = true ∧
      verificaElArticuloTres escenarioSinDotacionPatrimonial = false ∧
        deduccionDelDonante escenarioSinDotacionPatrimonial = none := by decide

/-! ## Escenarios 5 y 6: la transmisión onerosa de inmueble afecto reinvertida del artículo 3.2.b) -/

example : baseDelSetentaPorCiento escenarioConTransmisionReinvertida = euros 100000 := by decide
example : baseDelSetentaPorCiento escenarioSinReinversion = euros 300000 := by decide
example : verificaElArticuloTres escenarioConTransmisionReinvertida = true := by decide
example : verificaElArticuloTres escenarioSinReinversion = false := by decide
example : deduccionDelDonante escenarioSinReinversion = none := by decide

/-- [LMec 3.2.b] Sin la reinversión del importe de la transmisión la entidad no llega al 70 % y deja
de ser beneficiaria del mecenazgo. -/
theorem la_reinversion_del_inmueble_sostiene_el_flujo :
    verificaElArticuloTres escenarioConTransmisionReinvertida = true ∧
      verificaElArticuloTres escenarioSinReinversion = false := by decide

/-! ## Escenarios 7 y 8: la federación del artículo 3.5

La exención del párrafo segundo cubre la gratuidad de los cargos, no la prohibición de participar en
los resultados económicos. -/

example : cumpleElNumeroQuinto escenarioFederacion = true := by decide
example : verificaElArticuloTres escenarioFederacion = true := by decide
example : cumpleElNumeroQuinto escenarioFederacionConParticipacion = false := by decide
example : verificaElArticuloTres escenarioFederacionConParticipacion = false := by decide
example : deduccionDelDonante escenarioFederacion = some (euros 500) := by decide
example : deduccionDelDonante escenarioFederacionConParticipacion = none := by decide

/-- [LMec 3.5] La federación que retribuye a sus patronos cumple el número 5.º y la que además les
deja participar en los resultados no: la exención del párrafo segundo no alcanza al párrafo
cuarto. -/
theorem la_federacion_cumple_el_numero_quinto_salvo_en_los_resultados :
    cumpleElNumeroQuinto escenarioFederacion = true ∧
      cumpleElNumeroQuinto escenarioFederacionConParticipacion = false ∧
        deduccionDelDonante escenarioFederacionConParticipacion = none := by decide

/-! ## Escenario 9: el donativo de bienes con el límite del valor de mercado (art. 18.2) -/

example : baseDelIRPF escenarioConDonativoDeBienes = euros 3000 := by decide
example : deduccionEnElIRPF escenarioConDonativoDeBienes = euros 1300 := by decide
example : deduccionDelDonante escenarioConDonativoDeBienes = some (euros 1300) := by decide

/-- [LMec 18.2] El donativo de bienes llega con 5.000 € de valor contable y 3.000 € de valor normal
de mercado: la base se queda en los 3.000 € del límite y la deducción en el 80 % de los primeros
250 € y el 40 % del resto. -/
theorem el_valor_de_mercado_recorta_la_base_de_los_bienes :
    DonativoRecibido.baseDeLaDeduccion
        { donativo := { aportacion := .deBienesODerechos, valor := euros 5000 }
          base := euros 5000
          valorNormalDeMercado := some (euros 3000) } = euros 3000 ∧
      deduccionEnElIRPF escenarioConDonativoDeBienes = euros 1300 := by decide

/-! ## Escenario 10: el límite del 15 % y el arrastre de diez años (art. 20.2) -/

example : baseDelIS escenarioConLimiteDelQuincePorCiento = euros 20000 := by decide
example : baseDeducibleDelIS escenarioConLimiteDelQuincePorCiento = euros 15000 := by decide
example : deduccionEnElIS escenarioConLimiteDelQuincePorCiento = euros 6000 := by decide
example : excedenteDelIS escenarioConLimiteDelQuincePorCiento = euros 5000 := by decide
example : seAplicaElExcedente escenarioConLimiteDelQuincePorCiento = false := by decide
example : seAplicaElExcedente { escenarioConLimiteDelQuincePorCiento with aniosDelExcedente := 10 } =
    true := by decide

/-- [LMec 20.2] De los 20.000 € donados solo caben 15.000 € —el 15 % de 100.000 € de base
imponible—, de modo que la deducción es de 6.000 € y quedan 5.000 € que ya no se aplican pasados los
diez años. -/
theorem el_limite_del_quince_por_ciento_y_su_arrastre :
    baseDeducibleDelIS escenarioConLimiteDelQuincePorCiento = euros 15000 ∧
      deduccionEnElIS escenarioConLimiteDelQuincePorCiento = euros 6000 ∧
        excedenteDelIS escenarioConLimiteDelQuincePorCiento = euros 5000 ∧
          seAplicaElExcedente escenarioConLimiteDelQuincePorCiento = false := by decide

/-! ## Escenario 11: la fidelización del artículo 20.1 -/

example : estaFidelizadoElDonanteJuridico escenarioConLimiteYFidelizacion = true := by decide
example : baseDeducibleDelIS escenarioConLimiteYFidelizacion = euros 15000 := by decide
example : deduccionEnElIS escenarioConLimiteYFidelizacion = euros 7500 := by decide
example : deduccionDelDonante escenarioConLimiteYFidelizacion = some (euros 7500) := by decide

/-- [LMec 20.1] La fidelización sube el porcentaje del 40 % al 50 % sobre la misma base deducible de
15.000 €: el donante que repite pasa de 6.000 € a 7.500 €. -/
theorem la_fidelizacion_sube_la_deduccion_del_is :
    deduccionEnElIS escenarioConLimiteDelQuincePorCiento = euros 6000 ∧
      deduccionEnElIS escenarioConLimiteYFidelizacion = euros 7500 := by decide

/-! ## Escenario 12: el límite de la base liquidable y el reparto del recorte (art. 19.2) -/

example : baseDelIRPF escenarioConDosEntidadesAlLimite = euros 2000 := by decide
example : baseComputableDelIRPF escenarioConDosEntidadesAlLimite = euros 1000 := by decide
example : donativosAcotados escenarioConDosEntidadesAlLimite =
    [{ importe := euros 1000, fidelizada := true }, { importe := 0, fidelizada := false }] := by
  decide
example : deduccionEnElIRPF escenarioConDosEntidadesAlLimite = euros 537 + 50 := by decide
example : deduccionEnElIRPF escenarioConDosEntidadesAlLimite
    { recortaEnElOrdenDeclarado := false } = euros 500 := by decide

/-- [LMec 19.2] El criterio del reparto cambia la deducción: con el recorte en el orden declarado
sobrevive el donativo fidelizado y la deducción es 537,50 €; recortando por el otro extremo
sobrevive el no fidelizado y es 500 €. -/
theorem el_criterio_del_recorte_cambia_la_deduccion :
    deduccionEnElIRPF escenarioConDosEntidadesAlLimite = euros 537 + 50 ∧
      deduccionEnElIRPF escenarioConDosEntidadesAlLimite { recortaEnElOrdenDeclarado := false } =
        euros 500 := by decide

/-- [LMec 19.2] Con la base ya topada en 1.000 € la escala del artículo 19 no puede pasar de ese
límite: deducir sobre 2.000 € daría 900 €, que el flujo no alcanza. -/
theorem el_limite_recorta_la_base_de_la_deduccion :
    baseDelConjunto (donativosAcotados escenarioConDosEntidadesAlLimite) = euros 1000 ∧
      baseDelIRPF escenarioConDosEntidadesAlLimite = euros 2000 := by decide

/-! ## Escenarios 13, 14 y 15: lo que apaga el flujo

Un donativo revocable (art. 17.1), una entidad no residente (arts. 2.f y 5) y una renuncia al
régimen (art. 14.1). -/

example : donativosDeducibles escenarioSinIrrevocabilidad = [] := by decide
example : baseDelIRPF escenarioSinIrrevocabilidad = 0 := by decide
example : deduccionEnElIRPF escenarioSinIrrevocabilidad = 0 := by decide
example : deduccionDelDonante escenarioSinIrrevocabilidad = some 0 := by decide
example : impuestoDeLaEntidad escenarioEntidadNoResidente = .noResidentes := by decide
example : baseImponibleDelImpuesto escenarioEntidadNoResidente = euros 50000 := by decide
example : cuotaDelImpuesto escenarioEntidadNoResidente = some (euros 5000) := by decide
example : esEntidadSinFinesLucrativos escenarioConRenuncia = false := by decide
example : cuotaDelImpuesto escenarioConRenuncia = none := by decide
example : deduccionDelDonante escenarioConRenuncia = none := by decide

/-- [LMec 17.1] El donativo que no es irrevocable no da base: la deducción del donante es cero
aunque la entidad cumpla el artículo 3 y tribute al 10 por 100. -/
theorem el_donativo_revocable_no_deduce :
    verificaElArticuloTres escenarioSinIrrevocabilidad = true ∧
      cuotaDelImpuesto escenarioSinIrrevocabilidad = some (euros 5000) ∧
        deduccionEnElIRPF escenarioSinIrrevocabilidad = 0 := by decide

/-- [LMec 14.1] La renuncia al régimen apaga los dos incentivos sin cambiar la base imponible: la
entidad sigue teniendo 50.000 € de rentas no exentas y ya no tributa al 10 por 100 ni genera
deducción. -/
theorem la_renuncia_apaga_los_dos_incentivos :
    baseImponibleDelImpuesto escenarioConRenuncia = euros 50000 ∧
      cuotaDelImpuesto escenarioConRenuncia = none ∧
        deduccionDelDonante escenarioConRenuncia = none := by decide

end LeyEspanola.OtrosTributos.FlujosMecenazgo
