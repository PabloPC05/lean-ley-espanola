import LeyEspanola.Nucleo.Tiempo

/-!
# Estatuto de los Trabajadores, arts. 42 a 44: contrata, cesión ilegal y sucesión

Texto de partida: `fuentes/es/BOE-A-2015-11430.md` (Real Decreto Legislativo 2/2015, de 23 de
octubre), consolidado a 4 de diciembre de 2026. El art. 42 lleva la redacción del art. 1.5 del Real
Decreto-ley 32/2021, de 28 de diciembre, que reescribió el apartado 6 (convenio aplicable a contratas
y subcontratas).

Se formaliza:
* [ET 42.1] el deber de comprobar que la contratista está al corriente en la Seguridad Social, la
  certificación negativa por descubiertos que la Tesorería debe librar en treinta días
  improrrogables y la exoneración de la empresa solicitante por transcurso del término;
* [ET 42.2] la responsabilidad solidaria de la empresa principal: tres años desde la terminación del
  encargo para las obligaciones de Seguridad Social contraídas durante la contrata, un año desde la
  finalización para las salariales, y las dos exclusiones (vivienda del propietario y obra no
  contratada por razón de actividad empresarial);
* [ET 42.3] la información por escrito a las personas trabajadoras de la contratista y la
  comunicación a la Tesorería;
* [ET 42.4] la información a la representación legal sobre la contrata y el libro registro;
* [ET 42.5] la información de la contratista a su propia representación legal;
* [ET 42.6] el convenio aplicable: el del sector de la actividad desarrollada, salvo otro sectorial
  aplicable conforme al título III, y el convenio propio de la contratista en los términos del
  artículo 84;
* [ET 42.7] las cuestiones que las personas trabajadoras sin representación pueden plantear a la
  representación legal de la principal;
* [ET 42.8] las reuniones de coordinación entre representaciones y los términos de la representación;
* [ET 43.1] [ET 43.2] cuándo la cesión de trabajadores es ilegal;
* [ET 43.3] la responsabilidad solidaria de cedente y cesionario;
* [ET 43.4] el derecho de opción por la condición de fijo en la cedente o en la cesionaria y el
  cómputo de la antigüedad;
* [ET 44.1] la no extinción de la relación laboral y la subrogación del nuevo empresario;
* [ET 44.2] el concepto de entidad económica que mantiene su identidad;
* [ET 44.3] la responsabilidad solidaria del cedente y del cesionario;
* [ET 44.4] el mantenimiento del convenio de origen y el pacto en contrario;
* [ET 44.5] el mantenimiento del mandato de la representación legal;
* [ET 44.6] [ET 44.7] [ET 44.8] [ET 44.9] [ET 44.10] las obligaciones de información y consulta.

No formalizado: no queda ningún apartado de los arts. 42 a 44 sin formalizar. Lo que el articulado
remite a una norma de desarrollo se modela como parámetro y se explica en cada declaración: los
términos de la autorización de las empresas de trabajo temporal ([ET 43.1]), la normativa específica
de los compromisos de pensiones ([ET 44.1]), el procedimiento de los arts. 40.2 y 41.4 ([ET 44.9]) y
los términos del art. 84 ([ET 42.6]).

Simplificaciones:
* Los plazos se miden en días contados desde un origen arbitrario (`Dia`) y los que el texto da en
  años se convierten con un parámetro `DiasPorAnio`, porque el precepto no fija la equivalencia.
  Caso: una deuda de Seguridad Social reclamada el día 1195, con el encargo terminado el día 100,
  está en plazo con 365 días por año (100 + 365 es el límite del año; 100 + 1095 el de los tres
  años) y fuera de plazo el día 1196.
  Fuente: art. 42.2, que cuenta «los tres años siguientes a la terminación de su encargo» sin fijar
  cuántos días tiene el año a estos efectos.
* El término de treinta días del art. 42.1 se cuenta en días naturales: el precepto no lo califica de
  hábiles ni remite a otro cómputo, de modo que el modelo no descuenta domingos ni festivos.
  Caso: la solicitud se presenta un viernes y la Tesorería contesta veinticinco días después, un
  jueves: han transcurrido veinticinco días y la certificación está en plazo.
  Fuente: art. 42.1: «en el término de treinta días improrrogables», sin más precisiones.
* «Suficiente antelación» ([ET 44.8] [ET 44.9]) es un parámetro `suficiente`, no una cifra
  inventada: el texto no la cuantifica.
* El periodo de consultas se modela como un conjunto de condiciones que deben cumplirse (inicio,
  antelación y buena fe) más el trámite aplicable; no se reproduce su desarrollo procedimental, que
  remite a los arts. 40.2 y 41.4.

Interpretaciones:
* [ET 42.1] La exoneración se reconoce a «la empresa solicitante», de modo que presupone la solicitud
  por escrito: sin ella no hay exoneración. Se explica en `SolicitudDeCertificacion.Exonerada`.
* [ET 42.2] La responsabilidad salarial se extiende a las obligaciones contraídas durante la contrata,
  por simetría con el párrafo de la Seguridad Social. Es el criterio `salarialesSoloDeLaContrata`.
* [ET 43.2] La «mera puesta a disposición» no se imputa a una empresa de trabajo temporal autorizada
  que ejerce su objeto legal. Es el criterio `laPuestaADisposicionDeLaEttEsIlicita`.
* [ET 43.4] El cómputo de la antigüedad «desde el inicio de la cesión ilegal» se refiere a la empresa
  cesionaria, que es la que el párrafo menciona. Es el criterio `antiguedadEnLaCedenteDesdeLaCesion`.
* [ET 44.2] La identidad de la entidad económica exige el «conjunto de medios organizados» que el
  precepto describe. Es el criterio `laIdentidadExigeMediosOrganizados`.
-/

namespace LeyEspanola.ET.ContrataCesionSucesion

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [ET 42.2] ¿La responsabilidad salarial de la empresa principal se limita a las obligaciones
  contraídas durante la vigencia de la contrata? `true` = sí, por simetría con el párrafo de la
  Seguridad Social, que es la lectura adoptada; `false` = no, porque el párrafo salarial no repite la
  limitación y solo fija el año siguiente a la finalización del encargo.
  Caso: un trabajador de la contratista reclama, un mes después de terminar el encargo, el salario de
  un mes trabajado antes de que empezara la contrata: con `true` la principal no responde; con
  `false`, sí.
  Fuente: art. 42.2, párrafo 1 («contraídas ... durante el periodo de vigencia de la contrata»)
  frente al párrafo 2, que omite esa limitación. -/
  salarialesSoloDeLaContrata : Bool := true
  /-- [ET 43.2] ¿Cuenta como cesión ilegal la «mera puesta a disposición» cuando la cedente es una
  empresa de trabajo temporal debidamente autorizada? `false` = no, porque el art. 43.1 permite
  precisamente esa puesta a disposición a través de una ETT autorizada y el art. 43.2 describe la
  falta de organización empresarial (lectura adoptada); `true` = sí, porque el art. 43.2 no distingue.
  Caso: una ETT autorizada cede a un mozo de almacén con contrato de puesta a disposición: con `false`
  no hay cesión ilegal; con `true`, el art. 43.2 la convertiría en tráfico prohibido y el trabajador
  podría optar a la condición de fijo.
  Fuente: arts. 43.1 y 43.2 del texto consolidado: la cesión «solo podrá efectuarse a través de
  empresas de trabajo temporal debidamente autorizadas». -/
  laPuestaADisposicionDeLaEttEsIlicita : Bool := false
  /-- [ET 43.4] ¿La antigüedad se computa desde el inicio de la cesión ilegal también en la empresa
  cedente? `false` = no, porque el precepto enuncia ese cómputo en la frase que regula la posición del
  trabajador en la cesionaria (lectura adoptada); `true` = sí, por simetría entre las dos opciones.
  Caso: quien fue contratado por la cedente tres años antes de que empezara la cesión ilegal, que duró
  dos años, opta por la cedente: con `false` su antigüedad allí es de cinco años y con `true`, de dos.
  Fuente: art. 43.4: «los derechos y obligaciones del trabajador en la empresa cesionaria ... si bien
  la antigüedad se computará desde el inicio de la cesión ilegal». -/
  antiguedadEnLaCedenteDesdeLaCesion : Bool := false
  /-- [ET 44.2] ¿Exige la identidad de la entidad económica un conjunto de medios organizados?
  `true` = sí, es lo que dice el precepto (lectura adoptada); `false` = basta la continuidad de la
  actividad y de la plantilla, sin transmisión de medios.
  Caso: una empresa de limpieza pierde la contrata y la nueva adjudicataria se queda con toda la
  plantilla y el mismo servicio, sin recibir vehículos ni material: con `true` no hay sucesión del
  art. 44 y la plantilla no conserva antigüedad ni convenio; con `false`, sí.
  Fuente: art. 44.2: «un conjunto de medios organizados a fin de llevar a cabo una actividad
  económica, esencial o accesoria». -/
  laIdentidadExigeMediosOrganizados : Bool := true

/-! ## Vocabulario común: empresas y materias -/

/-- Las dos empresas de una cesión o de una sucesión: la que entrega (cedente) y la que recibe
(cesionario) ([ET 43.3] [ET 44.3]). -/
inductive Empresa where
  | cedente
  | cesionario
  deriving Repr, DecidableEq

/-- Materias de las obligaciones que se comparten o se trasladan ([ET 42.2] [ET 43.3]). -/
inductive Materia where
  | salarial
  | seguridadSocial
  deriving Repr, DecidableEq

/-- Término que la Tesorería General de la Seguridad Social tiene para librar la certificación
negativa por descubiertos: treinta días improrrogables ([ET 42.1]). -/
def diasDeLaCertificacion : Nat := 30

/-! ## Artículo 42. Subcontratación de obras y servicios -/

/-- La obra o servicio que una empresa contrata con otra ([ET 42]). -/
structure Encargo where
  /-- La obra o servicio corresponde a la propia actividad de quien contrata. -/
  dePropiaActividad : Bool
  /-- Se refiere exclusivamente a la construcción o reparación de la vivienda de una persona. -/
  construccionDeVivienda : Bool := false
  /-- El propietario de la obra o industria contrata por razón de una actividad empresarial. -/
  porRazonDeActividadEmpresarial : Bool := true
  deriving Repr, DecidableEq

/-- [ET 42.1] Deber de comprobar que la contratista está al corriente en el pago de las cuotas de la
Seguridad Social: alcanza solo a las obras o servicios correspondientes a la propia actividad de
quien contrata.

Interpretación: el deber se impone a «las empresas que contraten o subcontraten» su propia actividad,
de modo que quien encarga la construcción o reparación de su vivienda sin actividad empresarial no
está sujeto a él; el modelo lo recoge por `dePropiaActividad` en vez de por una exclusión aparte.
Caso: una empresa de limpieza subcontrata la limpieza de sus propias oficinas y debe recabar la
certificación de la subcontrata; una comunidad de propietarios que contrata la pintura del portal no
es titular de ese deber.
Fuente: art. 42.1: «las empresas que contraten o subcontraten con otras la realización de obras o
servicios correspondientes a la propia actividad de aquellas». -/
def DebeComprobarLaSolvencia (e : Encargo) : Prop := e.dePropiaActividad = true

instance (e : Encargo) : Decidable (DebeComprobarLaSolvencia e) :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 42.1] Una contrata de propia actividad está sujeta al deber de comprobar la solvencia; otra
que no lo es, no. -/
example : DebeComprobarLaSolvencia { dePropiaActividad := true } ∧
    ¬ DebeComprobarLaSolvencia { dePropiaActividad := false } := by decide

/-- La solicitud de certificación negativa por descubiertos y su resultado ([ET 42.1]). -/
structure SolicitudDeCertificacion where
  /-- Se recabó por escrito, con identificación de la empresa afectada. -/
  porEscrito : Bool
  /-- La certificación es negativa por descubiertos: no hay deudas. -/
  certificacionNegativa : Bool
  /-- Días transcurridos desde la solicitud. -/
  dias : Nat
  /-- Se pidió una prórroga del término. -/
  prorrogaPedida : Bool := false
  deriving Repr, DecidableEq

/-- [ET 42.1] La certificación negativa por descubiertos se libró dentro del término de treinta días.
No hay certificación en plazo si la que se libró acredita descubiertos, aunque llegue el primer día. -/
def SolicitudDeCertificacion.EnPlazo (s : SolicitudDeCertificacion) : Prop :=
  s.certificacionNegativa = true ∧ s.dias ≤ diasDeLaCertificacion

instance (s : SolicitudDeCertificacion) : Decidable s.EnPlazo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 42.1] Transcurrido el término de treinta días, la empresa solicitante queda exonerada de
responsabilidad por las obligaciones de Seguridad Social.

Interpretación: la exoneración se reconoce a «la empresa solicitante», así que presupone la solicitud
por escrito; quien no la recabó no tiene el beneficio del silencio de la Tesorería.
Caso: la principal pide la certificación por teléfono y la Tesorería no contesta en dos meses: el
modelo no la exonera, porque la petición no consta por escrito.
Fuente: art. 42.1: «recabarán por escrito ... Transcurrido este plazo, quedará exonerada de
responsabilidad la empresa solicitante». -/
def SolicitudDeCertificacion.Exonerada (s : SolicitudDeCertificacion) : Prop :=
  s.porEscrito = true ∧ diasDeLaCertificacion < s.dias

instance (s : SolicitudDeCertificacion) : Decidable s.Exonerada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una solicitud de certificación con su resultado, para los casos del art. 42.1. -/
def solicitud (porEscrito certificacionNegativa : Bool) (dias : Nat) : SolicitudDeCertificacion where
  porEscrito := porEscrito
  certificacionNegativa := certificacionNegativa
  dias := dias

/-- [ET 42.1] A los treinta días la certificación está en plazo; al trigésimo primero, no. -/
example : (solicitud true true 30).EnPlazo := by decide
example : ¬ (solicitud true true 31).EnPlazo := by decide

/-- [ET 42.1] Una certificación que acredita descubiertos no es la certificación negativa que el
precepto exige, aunque llegue al día siguiente de pedirla. -/
example : ¬ (solicitud true false 1).EnPlazo := by decide

/-- [ET 42.1] Con treinta y un días y sin certificación negativa, la empresa queda exonerada; con
treinta días el término todavía no ha transcurrido y no hay exoneración. -/
example : (solicitud true false 31).Exonerada := by decide
example : ¬ (solicitud true false 30).Exonerada := by decide

/-- [ET 42.1] Sin solicitud por escrito no hay exoneración, ni siquiera si la Tesorería nunca
contestó: no se puede ser «empresa solicitante» sin solicitud. -/
theorem sin_solicitud_escrita_no_hay_exoneracion :
    ¬ (solicitud false false 60).Exonerada := by decide

/-- [ET 42.1] El término es improrrogable: pedir la prórroga no cambia la exoneración, porque el
cómputo de los treinta días no depende de ella. -/
theorem la_prorroga_no_amplia_el_termino (s : SolicitudDeCertificacion) :
    s.Exonerada ↔ { s with prorrogaPedida := !s.prorrogaPedida }.Exonerada := by
  simp [SolicitudDeCertificacion.Exonerada]

/-- Estado de una contrata a efectos de la responsabilidad de la empresa principal ([ET 42.2]). -/
structure Contrata where
  encargo : Encargo
  /-- Día en que termina el encargo de la empresa principal. -/
  finDelEncargo : Dia
  /-- Día en que se reclama la obligación. -/
  diaDeLaReclamacion : Dia
  /-- La obligación se contrajo durante la vigencia de la contrata. -/
  contraidaEnLaContrata : Bool
  /-- La obligación sigue sin satisfacerse. -/
  insatisfecha : Bool
  /-- El término de treinta días del art. 42.1 transcurrió sin certificación negativa. -/
  exoneradaPorElPlazo : Bool := false
  deriving Repr, DecidableEq

/-- [ET 42.2] Actividades excluidas de la responsabilidad del empresario principal: la construcción o
reparación de la vivienda que puede contratar una persona, y las obras o industrias cuyo propietario
no contrata por razón de una actividad empresarial. -/
def Encargo.ExcluidoDeResponsabilidad (e : Encargo) : Bool :=
  e.construccionDeVivienda || !e.porRazonDeActividadEmpresarial

/-- [ET 42.2] Responsabilidad solidaria por las obligaciones de Seguridad Social contraídas por las
contratistas y subcontratistas durante el periodo de vigencia de la contrata: dura los tres años
siguientes a la terminación del encargo, exige que la deuda siga sin satisfacerse y no alcanza a las
actividades excluidas ni a los supuestos en que operó la exoneración del art. 42.1. -/
def Contrata.RespondeDeLaSeguridadSocial (c : Contrata) (diasPorAnio : DiasPorAnio) : Prop :=
  c.encargo.ExcluidoDeResponsabilidad = false ∧
    c.exoneradaPorElPlazo = false ∧
      c.contraidaEnLaContrata = true ∧
        c.insatisfecha = true ∧
          c.finDelEncargo ≤ c.diaDeLaReclamacion ∧
            c.diaDeLaReclamacion ≤ c.finDelEncargo + 3 * diasPorAnio

instance (c : Contrata) (diasPorAnio : DiasPorAnio) :
    Decidable (c.RespondeDeLaSeguridadSocial diasPorAnio) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 42.2] Responsabilidad solidaria por las obligaciones de naturaleza salarial contraídas con las
personas trabajadoras al servicio de la contratista: dura el año siguiente a la finalización del
encargo.

Interpretación: el segundo párrafo no limita las obligaciones a las contraídas durante la contrata,
como hace el primero con las de Seguridad Social; el criterio `salarialesSoloDeLaContrata` decide si
se extiende esa limitación (lectura adoptada) o se lee al pie de la letra.
Caso: un trabajador de la contratista reclama el salario de un mes anterior al inicio de la contrata,
un mes después de terminar el encargo: con el criterio por defecto la principal no responde y con
`salarialesSoloDeLaContrata := false`, sí.
Fuente: art. 42.2, párrafos 1 y 2: solo el de la Seguridad Social dice «durante el periodo de vigencia
de la contrata». -/
def Contrata.RespondeDeLoSalarial (c : Contrata) (diasPorAnio : DiasPorAnio)
    (crt : Criterios := {}) : Prop :=
  c.encargo.ExcluidoDeResponsabilidad = false ∧
    c.insatisfecha = true ∧
      (crt.salarialesSoloDeLaContrata = false ∨ c.contraidaEnLaContrata = true) ∧
        c.finDelEncargo ≤ c.diaDeLaReclamacion ∧
          c.diaDeLaReclamacion ≤ c.finDelEncargo + diasPorAnio

instance (c : Contrata) (diasPorAnio : DiasPorAnio) (crt : Criterios) :
    Decidable (c.RespondeDeLoSalarial diasPorAnio crt) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 42.2] La empresa principal responde solidariamente cuando procede alguna de las dos
responsabilidades; cada una lleva ya sus propios requisitos y exclusiones. -/
def Contrata.RespondeSolidariamente (c : Contrata) (diasPorAnio : DiasPorAnio)
    (crt : Criterios := {}) : Prop :=
  c.RespondeDeLaSeguridadSocial diasPorAnio ∨ c.RespondeDeLoSalarial diasPorAnio crt

instance (c : Contrata) (diasPorAnio : DiasPorAnio) (crt : Criterios) :
    Decidable (c.RespondeSolidariamente diasPorAnio crt) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una contrata de propia actividad que termina el día 100, con una deuda de Seguridad Social
insatisfecha contraída durante la contrata, reclamada el día indicado. -/
def contrata (diaDeLaReclamacion : Dia) : Contrata where
  encargo := { dePropiaActividad := true }
  finDelEncargo := 100
  diaDeLaReclamacion := diaDeLaReclamacion
  contraidaEnLaContrata := true
  insatisfecha := true

/-- [ET 42.2] La deuda de Seguridad Social se puede reclamar a la principal durante los tres años
siguientes a la terminación del encargo: el día 100 + 1095 (tres años de 365 días) sí y el 100 + 1096
no. -/
example : (contrata 1195).RespondeDeLaSeguridadSocial 365 := by decide
example : ¬ (contrata 1196).RespondeDeLaSeguridadSocial 365 := by decide

/-- [ET 42.2] La responsabilidad salarial dura un año y la de Seguridad Social tres: a los dos años de
la terminación del encargo la principal responde de las cuotas y no de los salarios. -/
theorem el_plazo_salarial_es_mas_corto_que_el_de_la_seguridad_social :
    (contrata 830).RespondeDeLaSeguridadSocial 365 ∧ ¬ (contrata 830).RespondeDeLoSalarial 365 := by
  decide

/-- [ET 42.2] El plazo corre desde la terminación del encargo: reclamada la deuda antes de que el
encargo termine, no hay responsabilidad. -/
example : ¬ (contrata 50).RespondeSolidariamente 365 := by decide

/-- [ET 42.2] La exoneración del art. 42.1 es «respecto a la Seguridad Social»: no exime de la
responsabilidad salarial, que el párrafo segundo regula sin mencionarla. -/
theorem la_exoneracion_del_42_1_no_exime_de_lo_salarial :
    ¬ ({(contrata 200) with exoneradaPorElPlazo := true }).RespondeDeLaSeguridadSocial 365 ∧
      ({(contrata 200) with exoneradaPorElPlazo := true }).RespondeDeLoSalarial 365 := by
  decide

/-- [ET 42.2] Las obras de construcción o reparación de la vivienda de una persona no generan
responsabilidad solidaria, aunque la deuda exista y se reclame en plazo.
Caso: un particular contrata la reforma de su cocina y la empresa contratista deja de ingresar las
cuotas de dos trabajadores: el particular no responde.
Fuente: art. 42.2, párrafo 3. -/
example :
    ¬ ({(contrata 200) with
          encargo := { dePropiaActividad := true, construccionDeVivienda := true } }
        ).RespondeSolidariamente 365 := by
  decide

/-- [ET 42.2] Tampoco responde el propietario de la obra o industria que no contrata por razón de una
actividad empresarial.
Caso: una comunidad de vecinos encarga la pintura del portal: no es actividad empresarial suya.
Fuente: art. 42.2, párrafo 3. -/
example :
    ¬ ({(contrata 200) with
          encargo := { dePropiaActividad := true, porRazonDeActividadEmpresarial := false } }
        ).RespondeSolidariamente 365 := by
  decide

/-- [ET 42.3] Información que la contratista debe facilitar por escrito a sus personas trabajadoras,
antes del inicio de la respectiva prestación, sobre la identidad de la empresa principal, y
comunicación de esa identidad a la Tesorería General de la Seguridad Social. -/
structure IdentificacionDelPrincipal where
  /-- Se facilita por escrito. -/
  porEscrito : Bool
  /-- Se indica el nombre o razón social de la empresa principal. -/
  nombreORazonSocial : Bool
  /-- Se indica su domicilio social. -/
  domicilioSocial : Bool
  /-- Se indica su número de identificación fiscal. -/
  numeroDeIdentificacionFiscal : Bool
  /-- Se facilita antes del inicio de la respectiva prestación de servicios. -/
  antesDelInicioDeLaPrestacion : Bool
  /-- Se comunica también a la Tesorería General de la Seguridad Social. -/
  comunicadaALaTesoreria : Bool
  deriving Repr, DecidableEq

/-- [ET 42.3] La información está completa con los tres datos, por escrito y antes del inicio, y con
la comunicación a la Tesorería. -/
def IdentificacionDelPrincipal.Completa (i : IdentificacionDelPrincipal) : Prop :=
  i.porEscrito = true ∧ i.nombreORazonSocial = true ∧ i.domicilioSocial = true ∧
    i.numeroDeIdentificacionFiscal = true ∧ i.antesDelInicioDeLaPrestacion = true ∧
      i.comunicadaALaTesoreria = true

instance (i : IdentificacionDelPrincipal) : Decidable i.Completa :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una identificación completa del art. 42.3, para variar un solo extremo en los casos. -/
def identificacionCompleta : IdentificacionDelPrincipal where
  porEscrito := true
  nombreORazonSocial := true
  domicilioSocial := true
  numeroDeIdentificacionFiscal := true
  antesDelInicioDeLaPrestacion := true
  comunicadaALaTesoreria := true

/-- [ET 42.3] Con los tres datos, por escrito y antes del inicio de la prestación, y con la
comunicación a la Tesorería, la contratista cumple. -/
example : identificacionCompleta.Completa := by decide

/-- [ET 42.3] Falta el domicilio social: no hay información completa de la identidad del principal. -/
example : ¬ ({ identificacionCompleta with domicilioSocial := false }
    : IdentificacionDelPrincipal).Completa := by
  decide

/-- [ET 42.3] Facilitada después del inicio de la prestación, la información ya no cumple el
precepto. -/
example : ¬ ({ identificacionCompleta with antesDelInicioDeLaPrestacion := false }
    : IdentificacionDelPrincipal).Completa := by
  decide

/-- [ET 42.3] La comunicación a la Tesorería es un deber distinto de informar a las personas
trabajadoras: sin ella no se cumple el apartado. -/
example : ¬ ({ identificacionCompleta with comunicadaALaTesoreria := false }
    : IdentificacionDelPrincipal).Completa := by
  decide

/-- Extremos que la empresa principal comunica a la representación legal de las personas trabajadoras
al concertar la contrata ([ET 42.4]). -/
structure InformacionALaRepresentacion where
  /-- a) Nombre o razón social, domicilio y número de identificación fiscal de la contratista. -/
  identidadDeLaContratista : Bool
  /-- b) Objeto y duración de la contrata. -/
  objetoYDuracion : Bool
  /-- c) Lugar de ejecución de la contrata. -/
  lugarDeEjecucion : Bool
  /-- d) Número de personas trabajadoras que serán ocupadas en el centro de la principal. -/
  personasEnElCentro : Bool
  /-- ¿Hay personas trabajadoras de la contrata en el centro de trabajo de la principal? -/
  hayPersonasEnElCentro : Bool
  /-- e) Medidas previstas para la coordinación de actividades en materia de prevención de riesgos. -/
  coordinacionDePrevencion : Bool
  deriving Repr, DecidableEq

/-- [ET 42.4] La información a la representación legal está completa con los extremos de las letras
a) a c) y e), más el número de personas trabajadoras cuando las haya en el centro de la principal
(«en su caso», letra d)). -/
def InformacionALaRepresentacion.Completa (i : InformacionALaRepresentacion) : Prop :=
  i.identidadDeLaContratista = true ∧ i.objetoYDuracion = true ∧ i.lugarDeEjecucion = true ∧
    (i.hayPersonasEnElCentro = true → i.personasEnElCentro = true) ∧
      i.coordinacionDePrevencion = true

instance (i : InformacionALaRepresentacion) : Decidable i.Completa :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una información completa del art. 42.4, para variar un solo extremo en los casos. -/
def informacionCompleta : InformacionALaRepresentacion where
  identidadDeLaContratista := true
  objetoYDuracion := true
  lugarDeEjecucion := true
  personasEnElCentro := true
  hayPersonasEnElCentro := true
  coordinacionDePrevencion := true

/-- [ET 42.4] La información del apartado está completa. -/
example : informacionCompleta.Completa := by decide

/-- [ET 42.4] La letra d) es «en su caso»: sin personas de la contrata en el centro de la principal
no se echa en falta el número. -/
example : ({ informacionCompleta with personasEnElCentro := false, hayPersonasEnElCentro := false }
    : InformacionALaRepresentacion).Completa := by
  decide

/-- [ET 42.4] Con personas de la contrata en el centro, omitir su número deja la información
incompleta. -/
example : ¬ ({ informacionCompleta with personasEnElCentro := false }
    : InformacionALaRepresentacion).Completa := by
  decide

/-- [ET 42.4] Omitir las medidas de coordinación en materia de prevención deja la información
incompleta: la letra e) no es «en su caso». -/
example : ¬ ({ informacionCompleta with coordinacionDePrevencion := false }
    : InformacionALaRepresentacion).Completa := by
  decide

/-- [ET 42.4] Cuando la principal, la contratista y la subcontratista comparten de forma continuada un
mismo centro de trabajo, la principal debe llevar un libro registro con la información de todas
ellas, a disposición de la representación legal. -/
def DebeLlevarLibroRegistro (compartenCentroDeFormaContinuada : Bool) : Prop :=
  compartenCentroDeFormaContinuada = true

instance (b : Bool) : Decidable (DebeLlevarLibroRegistro b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 42.4] Compartir el centro de forma continuada obliga al libro registro; compartirlo de forma
esporádica, no. -/
example : DebeLlevarLibroRegistro true ∧ ¬ DebeLlevarLibroRegistro false := by decide

/-- [ET 42.5] La contratista o subcontratista informa a su propia representación legal, antes del
inicio de la ejecución de la contrata, de los mismos extremos del apartado 3 y de las letras b) a e)
del apartado 4: no de la letra a), que es su propia identidad.

Interpretación: los «mismos extremos a que se refieren el apartado 3» se toman como los datos de
identificación de la empresa principal (nombre, domicilio y número de identificación fiscal), y no
como el deber de comunicarlos a la Tesorería, que el apartado 3 impone frente a la TGSS y no es
información a la representación.
Caso: una contratista comunica a su comité el objeto y la duración, el lugar, el número de personas y
las medidas de prevención, y además la identidad de la principal, pero no repite sus propios datos
como «letra a)»: cumple el art. 42.5.
Fuente: art. 42.5, que remite a «el apartado 3 y las letras b) a e) del apartado 4». -/
def InformacionDeLaContratista (i : InformacionALaRepresentacion)
    (delPrincipal : IdentificacionDelPrincipal) (antesDeLaEjecucion : Bool) : Prop :=
  antesDeLaEjecucion = true ∧ i.objetoYDuracion = true ∧ i.lugarDeEjecucion = true ∧
    (i.hayPersonasEnElCentro = true → i.personasEnElCentro = true) ∧
      i.coordinacionDePrevencion = true ∧ delPrincipal.nombreORazonSocial = true ∧
        delPrincipal.domicilioSocial = true ∧ delPrincipal.numeroDeIdentificacionFiscal = true

instance (i : InformacionALaRepresentacion) (p : IdentificacionDelPrincipal) (b : Bool) :
    Decidable (InformacionDeLaContratista i p b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 42.5] La contratista cumple sin facilitar la letra a) del apartado 4: el extremo que el
precepto no le exige es precisamente su propia identidad, y tampoco le hace falta haber comunicado
nada a la Tesorería en ese trámite. -/
theorem la_letra_a_no_se_exige_a_la_contratista :
    InformacionDeLaContratista
      { identidadDeLaContratista := false, objetoYDuracion := true, lugarDeEjecucion := true,
        personasEnElCentro := false, hayPersonasEnElCentro := false,
        coordinacionDePrevencion := true }
      { porEscrito := true, nombreORazonSocial := true, domicilioSocial := true,
        numeroDeIdentificacionFiscal := true, antesDelInicioDeLaPrestacion := true,
        comunicadaALaTesoreria := false }
      true := by
  decide

/-- [ET 42.5] Informar después de empezar la ejecución de la contrata no cumple: el precepto exige
hacerlo «antes del inicio de la ejecución». -/
theorem informar_despues_de_empezar_no_cumple :
    ¬ InformacionDeLaContratista informacionCompleta identificacionCompleta false := by decide

/-- Un convenio colectivo, por el nombre con que se identifica su ámbito ([ET 42.6]). -/
structure Convenio where
  nombre : String
  deriving Repr, DecidableEq

/-- Materias del art. 84.2, en las que el convenio de empresa tiene prioridad aplicativa sobre el
sectorial. Se recogen aquí solo para saber cuándo el convenio propio de la contratista desplaza al del
sector, que es lo que el art. 42.6 le encomienda al art. 84.
-- ENLACE: ET art. 84 (concurrencia de convenios), que se formaliza en el módulo de negociación
-- colectiva. Se reproduce la lista de materias porque el art. 42.6 remite a ella y no hay todavía
-- módulo del que importarla. -/
inductive MateriaDel84 where
  | horasExtraYTurnos
  | horarioYVacaciones
  | clasificacionProfesional
  | modalidadesDeContratacion
  | corresponsabilidad
  | otrasDel83_2
  deriving Repr, DecidableEq

/-- Situación convencional de una contrata ([ET 42.6]). -/
structure ContrataConvencional where
  /-- Convenio del sector de la actividad desarrollada en la contrata o subcontrata. -/
  delSectorDeLaActividad : Convenio
  /-- Otro convenio sectorial aplicable conforme a lo dispuesto en el título III. -/
  otroSectorialAplicable : Option Convenio := none
  /-- Convenio propio de la empresa contratista o subcontratista. -/
  convenioPropio : Option Convenio := none
  /-- Objeto social de la contratista. -/
  objetoSocial : String := ""
  /-- Forma jurídica de la contratista. -/
  formaJuridica : String := ""
  deriving Repr, DecidableEq

/-- [ET 42.6] Convenio aplicable a la contrata: el del sector de la actividad desarrollada en ella,
salvo que exista otro convenio sectorial aplicable conforme al título III; y, en las materias del
art. 84.2, el convenio propio de la contratista cuando lo tenga, porque el apartado 6 lo aplica «en
los términos que resulten del artículo 84». -/
def convenioAplicable (delSector : Convenio) (otroSectorial : Option Convenio)
    (propio : Option Convenio) (materia : Option MateriaDel84) : Convenio :=
  match propio, materia with
  | some p, some _ => p
  | _, _ => otroSectorial.getD delSector

/-- [ET 42.6] Convenio aplicable a una contrata concreta. -/
def ContrataConvencional.convenioAplicable (c : ContrataConvencional)
    (materia : Option MateriaDel84 := none) : Convenio :=
  convenioAplicable c.delSectorDeLaActividad c.otroSectorialAplicable c.convenioPropio materia

/-- [ET 42.6] El convenio es el del sector de la actividad desarrollada en la contrata, con
independencia del objeto social y de la forma jurídica de la contratista: cambiar esos dos datos no
cambia el resultado. -/
theorem el_objeto_social_y_la_forma_juridica_no_cambian_el_convenio (c : ContrataConvencional)
    (materia : Option MateriaDel84) (objetoSocial formaJuridica : String) :
    ({ c with objetoSocial := objetoSocial, formaJuridica := formaJuridica }
      : ContrataConvencional).convenioAplicable materia = c.convenioAplicable materia := by
  rfl

/-- [ET 42.6] Sin convenio propio y sin otro sectorial aplicable, rige el del sector de la actividad
desarrollada en la contrata, sea cual sea la materia. -/
theorem sin_otro_convenio_rige_el_del_sector (delSector : Convenio)
    (materia : Option MateriaDel84) :
    convenioAplicable delSector none none materia = delSector := by
  cases materia <;> rfl

/-- [ET 42.6] El «otro convenio sectorial aplicable conforme a lo dispuesto en el título III» se
aplica en lugar del de la actividad desarrollada. -/
theorem otro_sectorial_aplicable (delSector otro : Convenio) (materia : Option MateriaDel84) :
    convenioAplicable delSector (some otro) none materia = otro := by
  cases materia <;> rfl

/-- [ET 42.6] En las materias del art. 84.2 el convenio propio de la contratista se aplica incluso
cuando hay otro convenio sectorial aplicable: el «no obstante» del apartado 6 va por delante de la
regla del primer párrafo. -/
theorem el_convenio_propio_desplaza_en_las_materias_del_84 (delSector otro propio : Convenio)
    (materia : MateriaDel84) :
    convenioAplicable delSector (some otro) (some propio) (some materia) = propio := by
  rfl

/-- [ET 42.6] Fuera de las materias del art. 84.2 el convenio propio no desplaza al sectorial: sigue
rigiendo el del sector de la actividad (o el otro sectorial aplicable), porque el precepto lo aplica
«en los términos que resulten del artículo 84». -/
theorem fuera_de_las_materias_del_84_rige_el_sectorial (delSector otro propio : Convenio) :
    convenioAplicable delSector (some otro) (some propio) none = otro := by
  rfl

/-- [ET 42.6] Caso del precepto: una empresa de catering subcontrata el servicio de comedor de un
hospital. En horario y vacaciones rige su convenio propio; en las demás materias, el de hostelería
—el de la actividad desarrollada—; y si hay otro convenio sectorial aplicable conforme al título III,
es ese el que rige. -/
example :
    (convenioAplicable ⟨"hostelería"⟩ none (some ⟨"catering de empresa"⟩)
        (some .horarioYVacaciones) = ⟨"catering de empresa"⟩) ∧
      (convenioAplicable ⟨"hostelería"⟩ (some ⟨"siderometalurgia"⟩) none none
        = ⟨"siderometalurgia"⟩) := by
  decide

/-- [ET 42.7] Consulta de una persona trabajadora de la contratista a la representación legal de la
empresa principal. -/
structure ConsultaALaPrincipal where
  /-- La persona trabajadora tiene representación legal en su propia empresa. -/
  tieneRepresentacionLegal : Bool
  /-- Comparte centro de trabajo con la empresa principal. -/
  comparteCentroDeTrabajo : Bool
  /-- La cuestión es una reclamación frente a la empresa de la que depende. -/
  esReclamacionFrenteASuEmpresa : Bool := false
  deriving Repr, DecidableEq

/-- [ET 42.7] La cuestión puede plantearse a la representación legal de la principal mientras se
comparta centro de trabajo y se carezca de representación propia; no alcanza a las reclamaciones de la
persona trabajadora frente a la empresa de la que depende. -/
def ConsultaALaPrincipal.Admisible (q : ConsultaALaPrincipal) : Prop :=
  q.tieneRepresentacionLegal = false ∧ q.comparteCentroDeTrabajo = true ∧
    q.esReclamacionFrenteASuEmpresa = false

instance (q : ConsultaALaPrincipal) : Decidable q.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 42.7] Sin representación propia y compartiendo centro, la cuestión se plantea a la principal. -/
example : ConsultaALaPrincipal.Admisible
    { tieneRepresentacionLegal := false, comparteCentroDeTrabajo := true } := by decide

/-- [ET 42.7] Con representación propia no hay derecho a plantearla a la principal. -/
example : ¬ ConsultaALaPrincipal.Admisible
    { tieneRepresentacionLegal := true, comparteCentroDeTrabajo := true } := by decide

/-- [ET 42.7] La reclamación frente a la propia empresa queda fuera del precepto, aunque se comparta
centro y no haya representación. -/
theorem las_reclamaciones_frente_a_la_propia_empresa_quedan_fuera :
    ¬ ConsultaALaPrincipal.Admisible
      { tieneRepresentacionLegal := false, comparteCentroDeTrabajo := true,
        esReclamacionFrenteASuEmpresa := true } := by
  decide

/-- [ET 42.8] La representación legal de la principal y la de las contratistas que compartan de forma
continuada centro de trabajo pueden reunirse para coordinarse y tratar las condiciones de ejecución de
la actividad, en los términos del art. 81. -/
def PuedenReunirseParaCoordinarse (compartenCentroDeFormaContinuada : Bool) : Prop :=
  compartenCentroDeFormaContinuada = true

instance (b : Bool) : Decidable (PuedenReunirseParaCoordinarse b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [ET 42.8] Compartir el centro de forma continuada habilita la reunión; compartirlo de forma
ocasional, no. -/
example : PuedenReunirseParaCoordinarse true ∧ ¬ PuedenReunirseParaCoordinarse false := by decide

/-- Términos de la representación legal: capacidad, ámbito de actuación y crédito horario
([ET 42.8]). -/
structure TerminosDeRepresentacion where
  capacidad : Nat
  ambito : String
  creditoHorario : Nat
  deriving Repr, DecidableEq

/-- [ET 42.8] La capacidad de representación, su ámbito de actuación y el crédito horario vienen
determinados por la legislación vigente y, en su caso, por los convenios colectivos de aplicación: si
hay convenio, sus términos son los que rigen. -/
def terminosAplicables (legislacion : TerminosDeRepresentacion)
    (convenio : Option TerminosDeRepresentacion) : TerminosDeRepresentacion :=
  convenio.getD legislacion

/-- [ET 42.8] Con convenio de aplicación, el crédito horario es el del convenio y no el de la
legislación. -/
theorem el_convenio_fija_el_credito_horario (legislacion delConvenio : TerminosDeRepresentacion) :
    (terminosAplicables legislacion (some delConvenio)).creditoHorario = delConvenio.creditoHorario :=
  rfl

/-- [ET 42.8] Sin convenio de aplicación rigen los términos de la legislación vigente. -/
theorem sin_convenio_rige_la_legislacion (legislacion : TerminosDeRepresentacion) :
    terminosAplicables legislacion none = legislacion := rfl

/-! ## Artículo 43. Cesión de trabajadores -/

/-- Una puesta a disposición de personas trabajadoras de una empresa a otra ([ET 43]). -/
structure Cesion where
  /-- La cedente es una empresa de trabajo temporal debidamente autorizada. -/
  cedenteEsEttAutorizada : Bool
  /-- El objeto de los contratos de servicios se limita a una mera puesta a disposición. -/
  soloPuestaADisposicion : Bool
  /-- La cedente carece de una actividad o de una organización propia y estable. -/
  careceDeActividadUOrganizacion : Bool
  /-- La cedente no cuenta con los medios necesarios para el desarrollo de su actividad. -/
  careceDeMedios : Bool
  /-- La cedente no ejerce las funciones inherentes a su condición de empresario. -/
  noEjerceFuncionesDeEmpresario : Bool
  deriving Repr, DecidableEq

/-- [ET 43.2] Circunstancias que hacen ilegal la cesión en todo caso: que el objeto de los contratos
de servicios se limite a una mera puesta a disposición, que la cedente carezca de actividad u
organización propia y estable, que no cuente con los medios necesarios o que no ejerza las funciones
inherentes a su condición de empresario. Basta una de ellas, de modo que la falta de medios hace
ilegal la cesión aunque la cedente tenga organización y ejerza como empresario.

Interpretación: la primera circunstancia no se imputa a una empresa de trabajo temporal autorizada,
porque el art. 43.1 permite precisamente esa puesta a disposición; el criterio
`laPuestaADisposicionDeLaEttEsIlicita` decide si se le imputa.
Caso: una ETT autorizada, con organización y medios propios, cede a un mozo de almacén: no hay tráfico
prohibido; la misma puesta a disposición por una sociedad sin organización ni medios, sí.
Fuente: art. 43.1: la cesión «solo podrá efectuarse a través de empresas de trabajo temporal
debidamente autorizadas en los términos que legalmente se establezcan». -/
def Cesion.TraficoProhibido (x : Cesion) (crt : Criterios := {}) : Bool :=
  (x.soloPuestaADisposicion &&
      (crt.laPuestaADisposicionDeLaEttEsIlicita || !x.cedenteEsEttAutorizada)) ||
    x.careceDeActividadUOrganizacion || x.careceDeMedios || x.noEjerceFuncionesDeEmpresario

/-- [ET 43.1] [ET 43.2] La cesión es ilegal cuando no se hace a través de una empresa de trabajo
temporal debidamente autorizada o cuando incurre en alguna de las circunstancias del apartado 2. Las
cuatro circunstancias del apartado 2 son concluyentes («en todo caso»), pero no exhaustivas: el
apartado 1 ya declara ilícita cualquier cesión que no sea de una ETT autorizada. -/
def Cesion.Ilegal (x : Cesion) (crt : Criterios := {}) : Prop :=
  x.cedenteEsEttAutorizada = false ∨ x.TraficoProhibido crt = true

instance (x : Cesion) (crt : Criterios) : Decidable (x.Ilegal crt) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una ETT autorizada que pone a sus trabajadores a disposición con organización y medios propios y
ejerciendo las funciones de empresario, que es su objeto legal ([ET 43.1]). -/
def ettAutorizada : Cesion where
  cedenteEsEttAutorizada := true
  soloPuestaADisposicion := true
  careceDeActividadUOrganizacion := false
  careceDeMedios := false
  noEjerceFuncionesDeEmpresario := false

/-- [ET 43.1] Una ETT debidamente autorizada que ejerce su objeto no incurre en cesión ilegal. -/
theorem la_ett_autorizada_no_cede_ilegalmente : ¬ ettAutorizada.Ilegal := by decide

/-- [ET 43.1] La misma puesta a disposición hecha por una empresa que no es una ETT autorizada es
cesión ilegal, aunque tenga organización y medios: el apartado 1 solo permite el cauce de la ETT. -/
theorem sin_ett_no_hay_cesion_licita :
    ({ ettAutorizada with cedenteEsEttAutorizada := false }).Ilegal := by decide

/-- [ET 43.2] Basta carecer de los medios necesarios, aunque la cedente tenga actividad y organización
propia y ejerza funciones de empresario. -/
theorem basta_carecer_de_medios : ({ ettAutorizada with careceDeMedios := true }).Ilegal := by decide

/-- [ET 43.2] Basta no ejercer las funciones inherentes a la condición de empresario, aunque se tengan
medios y organización. -/
theorem basta_no_ejercer_de_empresario :
    ({ ettAutorizada with noEjerceFuncionesDeEmpresario := true }).Ilegal := by decide

/-- [ET 43.2] Con la lectura al pie de la letra del apartado 2, la puesta a disposición de una ETT
autorizada sería tráfico prohibido. -/
theorem la_ett_es_ilegal_si_se_lee_al_pie_de_la_letra :
    ettAutorizada.Ilegal { laPuestaADisposicionDeLaEttEsIlicita := true } := by decide

/-- [ET 43.2] El criterio decide el resultado: el mismo supuesto es o no cesión ilegal según cómo se
lea la primera circunstancia del apartado 2. -/
theorem la_ett_depende_del_criterio (crt : Criterios) :
    ettAutorizada.Ilegal crt ↔ crt.laPuestaADisposicionDeLaEttEsIlicita = true := by
  cases crt with
  | mk salariales del43 antiguedad medios => cases del43 <;> decide

/-- [ET 43.3] Responsabilidad solidaria de cedente y cesionario por las obligaciones contraídas con las
personas trabajadoras y con la Seguridad Social cuando infringen los apartados anteriores: los pares
empresa-materia de los que responden solidariamente. -/
def Cesion.ResponsablesSolidarios (x : Cesion) (crt : Criterios := {}) : List (Empresa × Materia) :=
  if x.Ilegal crt then
    [(.cedente, .salarial), (.cedente, .seguridadSocial), (.cesionario, .salarial),
      (.cesionario, .seguridadSocial)]
  else []

/-- [ET 43.3] En la cesión ilegal responden los dos empresarios y por las dos materias: la solidaridad
no es parcial ni se limita a los salarios. -/
theorem responden_los_dos_y_por_las_dos_materias (x : Cesion) (crt : Criterios) (h : x.Ilegal crt) :
    (.cedente, .salarial) ∈ x.ResponsablesSolidarios crt ∧
      (.cedente, .seguridadSocial) ∈ x.ResponsablesSolidarios crt ∧
        (.cesionario, .salarial) ∈ x.ResponsablesSolidarios crt ∧
          (.cesionario, .seguridadSocial) ∈ x.ResponsablesSolidarios crt := by
  simp [Cesion.ResponsablesSolidarios, h]

/-- [ET 43.3] Sin infracción de los apartados anteriores no hay responsabilidad solidaria: la lista de
obligados en solidaridad está vacía. -/
theorem sin_cesion_ilegal_no_hay_solidaridad (x : Cesion) (crt : Criterios)
    (h : ¬ x.Ilegal crt) : x.ResponsablesSolidarios crt = [] := by
  simp [Cesion.ResponsablesSolidarios, h]

/-- Las responsabilidades en que puede incurrir quien cede ilegalmente ([ET 43.3]). -/
structure Responsabilidades where
  /-- Responsabilidad solidaria por las obligaciones contraídas con las personas trabajadoras y con la
  Seguridad Social. -/
  solidaria : Bool
  /-- Responsabilidad penal. -/
  penal : Bool
  deriving Repr, DecidableEq

/-- [ET 43.3] Las responsabilidades de los empresarios que ceden ilegalmente: la solidaria del apartado
3 y, «sin perjuicio de las demás responsabilidades, incluso penales, que procedan», la penal. -/
def Responsabilidades.del43_3 (hayInfraccion hayDelito : Bool) : Responsabilidades where
  solidaria := hayInfraccion
  penal := hayDelito

/-- [ET 43.3] El «sin perjuicio» no hace de la penal una alternativa: con infracción y con delito,
concurren las dos responsabilidades. -/
theorem concurren_la_solidaria_y_la_penal :
    (Responsabilidades.del43_3 true true).solidaria = true ∧
      (Responsabilidades.del43_3 true true).penal = true := by
  decide

/-- [ET 43.3] La responsabilidad solidaria no se convierte en penal: sin delito, la penal no procede. -/
example : (Responsabilidades.del43_3 true false).penal = false := by decide

/-- Condición que se adquiere al ejercitar la opción del art. 43.4. -/
inductive Condicion where
  | temporal
  | fijo
  deriving Repr, DecidableEq

/-- [ET 43.4] La opción del trabajador sometido a tráfico prohibido: la empresa cedente o la
cesionaria. -/
inductive Opcion where
  | cedente
  | cesionaria
  deriving Repr, DecidableEq

/-- [ET 43.4] Elegida una u otra empresa, la condición adquirida es la de fijo: la opción decide la
empresa, no la condición. -/
def condicionAdquirida : Opcion → Condicion
  | .cedente => .fijo
  | .cesionaria => .fijo

/-- [ET 43.4] Las dos opciones dan la condición de fijo. -/
theorem las_dos_opciones_dan_la_condicion_de_fijo (o : Opcion) :
    condicionAdquirida o = .fijo := by
  cases o <;> rfl

/-- [ET 43.4] La opción no exige cambiar de empresa: elegir la cedente da la misma condición que
elegir la cesionaria. -/
theorem la_opcion_no_exige_cambiar_de_empresa :
    condicionAdquirida .cedente = condicionAdquirida .cesionaria := rfl

/-- El trabajador sometido a la cesión ilegal y el ejercicio de su opción ([ET 43.4]). -/
structure TrabajadorCedido where
  /-- Día en que comenzó la cesión ilegal. -/
  inicioDeLaCesion : Dia
  /-- Día en que se ejercita la opción. -/
  diaDeLaOpcion : Dia
  /-- Día en que se le dio de alta en la empresa cedente. -/
  altaEnLaCedente : Dia
  deriving Repr, DecidableEq

/-- [ET 43.4] En la empresa cesionaria la antigüedad se computa desde el inicio de la cesión ilegal, no
desde el día en que se ejercita la opción. -/
def TrabajadorCedido.antiguedadEnLaCesionaria (t : TrabajadorCedido) : Nat :=
  t.diaDeLaOpcion - t.inicioDeLaCesion

/-- [ET 43.4] En la empresa cedente, la antigüedad depende del criterio: la letra del precepto enuncia
el cómputo desde el inicio de la cesión ilegal en la frase que regula la posición del trabajador en la
cesionaria.

Interpretación: `antiguedadEnLaCedenteDesdeLaCesion` decide si ese cómputo se aplica también en la
cedente (lectura simétrica) o si allí rige la antigüedad del alta formal (lectura literal, adoptada).
Caso: contratado por la cedente tres años antes de una cesión ilegal que duró dos, el trabajador opta
por la cedente: con `false` su antigüedad allí es de cinco años; con `true`, de dos.
Fuente: art. 43.4: «los derechos y obligaciones del trabajador en la empresa cesionaria ... si bien la
antigüedad se computará desde el inicio de la cesión ilegal». -/
def TrabajadorCedido.antiguedadEnLaCedente (t : TrabajadorCedido) (crt : Criterios := {}) : Nat :=
  if crt.antiguedadEnLaCedenteDesdeLaCesion then t.diaDeLaOpcion - t.inicioDeLaCesion
  else t.diaDeLaOpcion - t.altaEnLaCedente

/-- Un trabajador dado de alta en la cedente tres años antes de una cesión ilegal de dos años, que
ejercita la opción al terminar. -/
def trabajadorCedido : TrabajadorCedido where
  inicioDeLaCesion := 500
  diaDeLaOpcion := 800
  altaEnLaCedente := 100

/-- [ET 43.4] La antigüedad en la cesionaria se cuenta desde el inicio de la cesión ilegal, aunque el
alta en la cedente sea muy anterior: trescientos días, no setecientos. -/
theorem la_antiguedad_en_la_cesionaria_no_depende_del_alta :
    trabajadorCedido.antiguedadEnLaCesionaria = 300 := by decide

/-- [ET 43.4] Con la lectura literal, la antigüedad en la cedente es la del alta formal: setecientos
días. -/
theorem la_antiguedad_en_la_cedente_con_la_lectura_literal :
    trabajadorCedido.antiguedadEnLaCedente = 700 := by decide

/-- [ET 43.4] Con la lectura simétrica, la antigüedad en la cedente es la de la cesión: trescientos
días. -/
theorem la_antiguedad_en_la_cedente_con_la_lectura_simetrica :
    trabajadorCedido.antiguedadEnLaCedente { antiguedadEnLaCedenteDesdeLaCesion := true } = 300 := by
  decide

/-- [ET 43.4] Las dos lecturas solo coinciden cuando el alta en la cedente es el inicio de la cesión
ilegal. -/
theorem las_dos_antiguedades_coinciden_si_el_alta_es_el_inicio (t : TrabajadorCedido)
    (h : t.altaEnLaCedente = t.inicioDeLaCesion) (crt : Criterios) :
    t.antiguedadEnLaCedente crt = t.antiguedadEnLaCesionaria := by
  cases crt with
  | mk salariales del43 antiguedad medios =>
    cases antiguedad <;>
      simp [TrabajadorCedido.antiguedadEnLaCedente, TrabajadorCedido.antiguedadEnLaCesionaria, h]

/-- Condiciones de un puesto de trabajo ([ET 43.4]). -/
structure Condiciones where
  salario : Nat
  jornada : Nat
  deriving Repr, DecidableEq

/-- [ET 43.4] En la cesionaria el trabajador tiene las condiciones ordinarias de quien preste servicios
en el mismo o equivalente puesto, no las que le venía pagando la cedente. -/
def condicionesEnLaCesionaria (puestoIgualOEquivalente _lasDeLaCedente : Condiciones) : Condiciones :=
  puestoIgualOEquivalente

/-- [ET 43.4] Las condiciones de la cedente no se trasladan a la cesionaria: las fija el puesto
igual o equivalente. -/
theorem las_condiciones_de_la_cedente_no_pasan_a_la_cesionaria (puesto lasDeLaCedente : Condiciones) :
    condicionesEnLaCesionaria puesto lasDeLaCedente = puesto := rfl

/-- [ET 43.4] Ni el salario ni la jornada que pagaba la cedente pasan a la cesionaria. -/
example : condicionesEnLaCesionaria ⟨2000, 40⟩ ⟨1500, 20⟩ = ⟨2000, 40⟩ := by decide

/-! ## Artículo 44. La sucesión de empresa -/

/-- Objeto de la transmisión ([ET 44.1]): la empresa, un centro de trabajo o una unidad productiva
autónoma. -/
inductive ObjetoTransmitido where
  | empresa
  | centroDeTrabajo
  | unidadProductivaAutonoma
  deriving Repr, DecidableEq

/-- Materias en las que el nuevo empresario se subroga ([ET 44.1]): las laborales, las de Seguridad
Social, los compromisos de pensiones y la protección social complementaria. -/
inductive MateriaSubrogada where
  | laboral
  | seguridadSocial
  | compromisosDePensiones
  | proteccionSocialComplementaria
  deriving Repr, DecidableEq

/-- Una entidad económica: un conjunto de medios organizados a fin de llevar a cabo una actividad
económica, esencial o accesoria ([ET 44.2]). -/
structure EntidadEconomica where
  /-- Hay un conjunto de medios organizados. -/
  mediosOrganizados : Bool := true
  /-- Los medios se organizan para llevar a cabo una actividad económica. -/
  actividadEconomica : Bool
  /-- La actividad es accesoria de otra; el precepto equipara la esencial y la accesoria. -/
  actividadAccesoria : Bool := false
  /-- La transmisión afecta a la entidad, que mantiene su identidad. -/
  mantieneSuIdentidad : Bool
  deriving Repr, DecidableEq

/-- [ET 44.2] Hay sucesión de empresa cuando la transmisión afecta a una entidad económica que mantiene
su identidad: un conjunto de medios organizados para llevar a cabo una actividad económica, esencial o
accesoria.

Interpretación: el criterio `laIdentidadExigeMediosOrganizados` decide si el conjunto de medios es
requisito (lectura literal, adoptada) o si basta la continuidad de la actividad y de la plantilla.
Caso: la nueva adjudicataria de un servicio de limpieza se queda con toda la plantilla y el mismo
servicio, sin recibir vehículos ni material: con el criterio por defecto no hay sucesión del art. 44 y
la plantilla no conserva la antigüedad ni el convenio de origen; con
`laIdentidadExigeMediosOrganizados := false`, sí.
Fuente: art. 44.2: «un conjunto de medios organizados a fin de llevar a cabo una actividad económica,
esencial o accesoria». -/
def EntidadEconomica.HaySucesion (e : EntidadEconomica) (crt : Criterios := {}) : Prop :=
  e.actividadEconomica = true ∧
    (crt.laIdentidadExigeMediosOrganizados = false ∨ e.mediosOrganizados = true) ∧
      e.mantieneSuIdentidad = true

instance (e : EntidadEconomica) (crt : Criterios) : Decidable (e.HaySucesion crt) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 44.2] Con medios organizados, actividad económica y unidad de la entidad hay sucesión; sin los
medios, con la lectura literal, no la hay. -/
example : ({ actividadEconomica := true, mantieneSuIdentidad := true } :
      EntidadEconomica).HaySucesion ∧
    ¬ ({ actividadEconomica := true, mantieneSuIdentidad := true ,
        mediosOrganizados := false } : EntidadEconomica).HaySucesion := by
  decide

/-- [ET 44.2] Sin la exigencia de medios, la misma entidad sin medios sí sería sucesión. -/
theorem sin_medios_depende_del_criterio :
    ({ actividadEconomica := true, mantieneSuIdentidad := true,
        mediosOrganizados := false } : EntidadEconomica).HaySucesion
      { laIdentidadExigeMediosOrganizados := false } := by
  decide

/-- [ET 44.2] Que la actividad sea accesoria no excluye la sucesión: el precepto equipara la actividad
esencial y la accesoria. -/
theorem la_actividad_accesoria_tambien_cuenta :
    ({ actividadEconomica := true, mantieneSuIdentidad := true,
        actividadAccesoria := true } : EntidadEconomica).HaySucesion := by
  decide

/-- [ET 44.2] Basta con que la entidad no conserve su identidad para que no haya sucesión, aunque
tenga medios y actividad. -/
example : ¬ ({ actividadEconomica := true, mantieneSuIdentidad := false } :
    EntidadEconomica).HaySucesion := by
  decide

/-- Una transmisión de empresa, centro de trabajo o unidad productiva autónoma ([ET 44]). -/
structure Transmision where
  /-- Lo que se transmite. -/
  objeto : ObjetoTransmitido := .empresa
  /-- La entidad económica transmitida. -/
  entidad : EntidadEconomica := { actividadEconomica := true, mantieneSuIdentidad := true }
  /-- El cambio de titularidad se ha consumado. -/
  consumada : Bool := true
  /-- El acto es inter vivos (frente a la transmisión mortis causa). -/
  interVivos : Bool := true
  /-- Día de la transmisión. -/
  diaDeLaTransmision : Dia := 0
  /-- Día en que se reclama la obligación. -/
  diaDeLaReclamacion : Dia := 0
  /-- La cesión fue declarada delito. -/
  cesionDeclaradaDelito : Bool := false
  deriving Repr, DecidableEq

/-- Causas de extinción de la relación laboral distintas del cambio de titularidad ([ET 44.1]). -/
inductive CausaDeExtincion where
  | ninguna
  | despido
  | dimision
  | finDelContrato
  deriving Repr, DecidableEq

/-- [ET 44.1] La relación laboral no se extingue por el cambio de titularidad: la transmisión no es
causa de extinción, y solo una causa distinta (despido, dimisión, fin del contrato) la termina. -/
def ContinuaLaRelacion (t : Transmision) (causa : CausaDeExtincion) : Prop :=
  t.consumada = true ∧ causa = .ninguna

instance (t : Transmision) (causa : CausaDeExtincion) : Decidable (ContinuaLaRelacion t causa) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 44.1] Consumada la transmisión, la relación laboral continúa si no media otra causa. -/
theorem la_transmision_no_extingue_por_si_misma (t : Transmision) (h : t.consumada = true) :
    ContinuaLaRelacion t .ninguna := ⟨h, rfl⟩

/-- [ET 44.1] El despido sí extingue, y no por la transmisión: el cambio de titularidad no es la causa
de la extinción. -/
example : ¬ ContinuaLaRelacion { consumada := true } .despido := by decide

/-- [ET 44.1] El nuevo empresario se subroga en los derechos y obligaciones laborales y de Seguridad
Social del anterior, incluidos los compromisos de pensiones y, en general, cuantas obligaciones de
protección social complementaria hubiere adquirido el cedente.

Interpretación: los compromisos de pensiones se subrogan «en los términos previstos en su normativa
específica», normativa que aquí es un parámetro y no se reproduce.
Caso: el cedente tenía concertado un plan de pensiones y una mejora voluntaria de la prestación por
incapacidad temporal: las dos obligaciones pasan al cesionario.
Fuente: art. 44.1: «incluyendo los compromisos de pensiones, en los términos previstos en su normativa
específica, y, en general, cuantas obligaciones en materia de protección social complementaria hubiere
adquirido el cedente». -/
def obligadoPor (_ : ObjetoTransmitido) (_ : MateriaSubrogada) : Empresa := .cesionario

/-- [ET 44.1] La subrogación alcanza a todas las materias y a los tres objetos que el precepto enumera:
no hay obligación que se quede en el cedente por el mero cambio de titularidad. -/
theorem la_subrogacion_alcanza_a_todo (o : ObjetoTransmitido) (m : MateriaSubrogada) :
    obligadoPor o m = .cesionario := rfl

/-- Obligación laboral o de Seguridad Social de la empresa transmitida ([ET 44.3]). -/
structure Obligacion where
  /-- La obligación nació antes de la transmisión. -/
  anteriorALaTransmision : Bool
  /-- La obligación sigue sin satisfacerse. -/
  satisfecha : Bool
  deriving Repr, DecidableEq

/-- [ET 44.3] Responsabilidad solidaria del cedente durante los tres años siguientes a la transmisión,
por las obligaciones laborales nacidas antes de ella y no satisfechas cuando el acto es inter vivos; y
por las nacidas después cuando la cesión fue declarada delito. -/
def Transmision.RespondeElCedente (t : Transmision) (o : Obligacion)
    (diasPorAnio : DiasPorAnio) : Prop :=
  o.satisfecha = false ∧
    ((o.anteriorALaTransmision = true ∧ t.interVivos = true ∧
        t.diaDeLaTransmision ≤ t.diaDeLaReclamacion ∧
          t.diaDeLaReclamacion ≤ t.diaDeLaTransmision + 3 * diasPorAnio) ∨
      (o.anteriorALaTransmision = false ∧ t.cesionDeclaradaDelito = true))

instance (t : Transmision) (o : Obligacion) (diasPorAnio : DiasPorAnio) :
    Decidable (t.RespondeElCedente o diasPorAnio) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 44.1] [ET 44.3] Empresas obligadas por una obligación de la empresa transmitida: el cesionario
responde siempre, porque se subroga; el cedente se suma solidariamente en los supuestos del apartado
3. -/
def Transmision.obligados (t : Transmision) (o : Obligacion) (diasPorAnio : DiasPorAnio) :
    List Empresa :=
  if t.RespondeElCedente o diasPorAnio then [.cedente, .cesionario] else [.cesionario]

/-- [ET 44.1] El cesionario responde de todas las obligaciones del anterior: la subrogación no depende
de que se den los supuestos del apartado 3. -/
theorem el_cesionario_responde_siempre (t : Transmision) (o : Obligacion)
    (diasPorAnio : DiasPorAnio) : .cesionario ∈ t.obligados o diasPorAnio := by
  unfold Transmision.obligados
  split <;> decide

/-- [ET 44.3] El cedente responde exactamente cuando se dan los supuestos del apartado 3: la
solidaridad no es una regla general de la sucesión. -/
theorem el_cedente_responde_ssi_es_solidario (t : Transmision) (o : Obligacion)
    (diasPorAnio : DiasPorAnio) :
    .cedente ∈ t.obligados o diasPorAnio ↔ t.RespondeElCedente o diasPorAnio := by
  unfold Transmision.obligados
  split <;> simp_all

/-- Una transmisión el día 1000 con una obligación anterior, reclamada el día indicado. -/
def transmision (diaDeLaReclamacion : Dia) : Transmision where
  diaDeLaTransmision := 1000
  diaDeLaReclamacion := diaDeLaReclamacion

/-- [ET 44.3] La obligación anterior no satisfecha se puede reclamar al cedente durante los tres años
siguientes a la transmisión: el día 1000 + 1095 sí y el 1000 + 1096 no. -/
example : (transmision 2095).RespondeElCedente ⟨true, false⟩ 365 := by decide
example : ¬ (transmision 2096).RespondeElCedente ⟨true, false⟩ 365 := by decide

/-- [ET 44.3] Una obligación ya satisfecha no genera solidaridad: el precepto dice «y que no hubieran
sido satisfechas». -/
theorem lo_satisfecho_no_genera_solidaridad :
    ¬ (transmision 1100).RespondeElCedente ⟨true, true⟩ 365 := by decide

/-- [ET 44.3] La solidaridad por obligaciones anteriores exige un acto inter vivos: en una transmisión
mortis causa no se aplica el apartado 3. -/
theorem la_solidaridad_exige_acto_inter_vivos :
    ¬ ({(transmision 1100) with interVivos := false }).RespondeElCedente ⟨true, false⟩ 365 := by
  decide

/-- [ET 44.3] Las obligaciones nacidas después de la transmisión solo hacen responder al cedente cuando
la cesión fue declarada delito. -/
theorem despues_de_la_transmision_solo_con_delito :
    ¬ (transmision 1100).RespondeElCedente ⟨false, false⟩ 365 ∧
      ({(transmision 1100) with cesionDeclaradaDelito := true }).RespondeElCedente
        ⟨false, false⟩ 365 := by
  decide

/-- [ET 44.4] Pacto en contrario al mantenimiento del convenio de origen: acuerdo de empresa entre el
cesionario y la representación legal de las personas trabajadoras, una vez consumada la sucesión. -/
structure Pacto where
  /-- Se adoptó mediante acuerdo de empresa. -/
  acuerdoDeEmpresa : Bool
  /-- Lo celebró el cesionario. -/
  porElCesionario : Bool
  /-- Lo celebró la representación legal de los trabajadores. -/
  porLaRepresentacionLegal : Bool
  /-- Se celebró una vez consumada la sucesión. -/
  trasLaSucesion : Bool
  deriving Repr, DecidableEq

/-- [ET 44.4] El pacto en contrario exige las cuatro notas del precepto: acuerdo de empresa, celebrado
por el cesionario con la representación de los trabajadores y una vez consumada la sucesión. -/
def Pacto.Valido (p : Pacto) : Prop :=
  p.acuerdoDeEmpresa = true ∧ p.porElCesionario = true ∧ p.porLaRepresentacionLegal = true ∧
    p.trasLaSucesion = true

instance (p : Pacto) : Decidable p.Valido := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 44.4] ¿Hay pacto en contrario válido? Se calcula sobre el pacto, si lo hay. -/
def hayPactoEnContrario : Option Pacto → Bool
  | none => false
  | some p => p.acuerdoDeEmpresa && p.porElCesionario && p.porLaRepresentacionLegal &&
      p.trasLaSucesion

/-- [ET 44.4] El cálculo del pacto en contrario coincide con su validez. -/
theorem hay_pacto_ssi_es_valido (p : Pacto) : hayPactoEnContrario (some p) = true ↔ p.Valido := by
  simp [hayPactoEnContrario, Pacto.Valido, Bool.and_eq_true]

/-- Situación del convenio de origen ([ET 44.4]). -/
inductive SituacionDelConvenio where
  | vigente
  | expirado
  | sustituidoPorOtro
  deriving Repr, DecidableEq

/-- [ET 44.4] Salvo pacto en contrario válido, las relaciones laborales afectadas por la sucesión
siguen rigiéndose por el convenio colectivo que era de aplicación en la empresa, centro de trabajo o
unidad productiva transmitida, y esa aplicación se mantiene hasta la expiración del convenio de origen
o hasta la entrada en vigor de otro convenio nuevo que resulte aplicable a la entidad económica
transmitida. -/
def SigueRigiendoElConvenioDeOrigen (pacto : Option Pacto) (s : SituacionDelConvenio) : Prop :=
  hayPactoEnContrario pacto = false ∧ s = .vigente

instance (pacto : Option Pacto) (s : SituacionDelConvenio) :
    Decidable (SigueRigiendoElConvenioDeOrigen pacto s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 44.4] Sin pacto y con el convenio vigente, sigue rigiendo el de origen. -/
example : SigueRigiendoElConvenioDeOrigen none .vigente := by decide

/-- [ET 44.4] El convenio de origen deja de aplicarse cuando expira: «hasta la fecha de expiración del
convenio colectivo de origen». -/
example : ¬ SigueRigiendoElConvenioDeOrigen none .expirado := by decide

/-- [ET 44.4] Y también cuando entra en vigor otro convenio nuevo aplicable a la entidad transmitida. -/
example : ¬ SigueRigiendoElConvenioDeOrigen none .sustituidoPorOtro := by decide

/-- [ET 44.4] Un pacto válido desplaza el convenio de origen, aunque esté vigente. -/
example :
    ¬ SigueRigiendoElConvenioDeOrigen
      (some { acuerdoDeEmpresa := true, porElCesionario := true, porLaRepresentacionLegal := true,
              trasLaSucesion := true }) .vigente := by
  decide

/-- [ET 44.4] El pacto alcanzado antes de consumarse la sucesión no desplaza el convenio de origen: el
precepto lo quiere «una vez consumada la sucesión». -/
theorem un_pacto_anterior_a_la_sucesion_no_desplaza_el_convenio :
    SigueRigiendoElConvenioDeOrigen
      (some { acuerdoDeEmpresa := true, porElCesionario := true, porLaRepresentacionLegal := true,
              trasLaSucesion := false }) .vigente := by
  decide

/-- [ET 44.4] Un acuerdo que no se cierra con la representación legal no es el pacto en contrario del
precepto. -/
theorem un_acuerdo_sin_la_representacion_no_es_pacto (acuerdoDeEmpresa trasLaSucesion : Bool) :
    hayPactoEnContrario
      (some { acuerdoDeEmpresa := acuerdoDeEmpresa, porElCesionario := true,
              porLaRepresentacionLegal := false, trasLaSucesion := trasLaSucesion }) = false := by
  cases acuerdoDeEmpresa <;> cases trasLaSucesion <;> decide

/-- Mandato de la representación legal en la entidad transmitida ([ET 44.5]). -/
structure Mandato where
  /-- La empresa, el centro de trabajo o la unidad productiva conserva su autonomía. -/
  conservaAutonomia : Bool
  /-- Número de representantes. -/
  representantes : Nat
  /-- Crédito horario. -/
  creditoHorario : Nat
  deriving Repr, DecidableEq

/-- [ET 44.5] Si la entidad transmitida conserva su autonomía, el cambio de titularidad no extingue el
mandato de la representación legal: sigue en los mismos términos y bajo las mismas condiciones, que es
lo que el modelo devuelve al dar el mismo mandato. -/
def mandatoTrasLaTransmision (m : Mandato) : Option Mandato :=
  if m.conservaAutonomia then some m else none

/-- [ET 44.5] Con autonomía, el mandato subsiste sin cambios: mismos representantes y mismo crédito
horario. -/
theorem el_mandato_sigue_igual_si_hay_autonomia (m : Mandato) (h : m.conservaAutonomia = true) :
    mandatoTrasLaTransmision m = some m := by
  simp [mandatoTrasLaTransmision, h]

/-- [ET 44.5] El mandato que subsiste es el mismo: no cambia el número de representantes ni el crédito
horario. -/
theorem el_mandato_no_cambia_de_terminos (m : Mandato) (h : m.conservaAutonomia = true) :
    ∃ m', mandatoTrasLaTransmision m = some m' ∧ m'.representantes = m.representantes ∧
      m'.creditoHorario = m.creditoHorario :=
  ⟨m, el_mandato_sigue_igual_si_hay_autonomia m h, rfl, rfl⟩

/-- [ET 44.5] Sin autonomía, el precepto no garantiza el mantenimiento del mandato: el modelo no lo
conserva. -/
example : mandatoTrasLaTransmision
    { conservaAutonomia := false, representantes := 5, creditoHorario := 40 } = none := by decide

/-- Extremos de la información que cedente y cesionario deben facilitar ([ET 44.6]). -/
structure InformacionDeLaSucesion where
  /-- a) Fecha prevista de la transmisión. -/
  fechaPrevista : Bool
  /-- b) Motivos de la transmisión. -/
  motivos : Bool
  /-- c) Consecuencias jurídicas, económicas y sociales para las personas trabajadoras. -/
  consecuencias : Bool
  /-- d) Medidas previstas respecto de las personas trabajadoras. -/
  medidas : Bool
  deriving Repr, DecidableEq

/-- [ET 44.6] La información a la representación legal de las personas trabajadoras de cedente y
cesionario comprende los cuatro extremos del apartado: fecha prevista, motivos, consecuencias y
medidas. -/
def InformacionDeLaSucesion.Completa (i : InformacionDeLaSucesion) : Prop :=
  i.fechaPrevista = true ∧ i.motivos = true ∧ i.consecuencias = true ∧ i.medidas = true

instance (i : InformacionDeLaSucesion) : Decidable i.Completa :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una información completa del art. 44.6, para variar un solo extremo en los casos. -/
def informacionDeLaSucesionCompleta : InformacionDeLaSucesion where
  fechaPrevista := true
  motivos := true
  consecuencias := true
  medidas := true

/-- [ET 44.6] Con los cuatro extremos, la información está completa. -/
example : informacionDeLaSucesionCompleta.Completa := by decide

/-- [ET 44.6] Omitir los motivos de la transmisión deja la información incompleta. -/
example : ¬ ({ informacionDeLaSucesionCompleta with motivos := false }
    : InformacionDeLaSucesion).Completa := by
  decide

/-- [ET 44.6] Las dos empresas están obligadas a informar: cada una, a la representación legal de sus
respectivas personas trabajadoras afectadas. -/
def ObligadosAInformar : List Empresa := [.cedente, .cesionario]

/-- [ET 44.6] El deber de informar recae sobre el cedente y sobre el cesionario, no solo sobre uno de
ellos. -/
theorem informan_el_cedente_y_el_cesionario :
    .cedente ∈ ObligadosAInformar ∧ .cesionario ∈ ObligadosAInformar := by decide

/-- Destinatario de la información ([ET 44.6] [ET 44.7]). -/
inductive Destinatario where
  | representacionLegal
  | personasTrabajadorasAfectadas
  deriving Repr, DecidableEq

/-- [ET 44.7] De no haber representantes legales, cedente y cesionario facilitan la información del
apartado 6 a las personas trabajadoras que pudieren resultar afectadas por la transmisión. -/
def destinatario (hayRepresentacionLegal : Bool) : Destinatario :=
  if hayRepresentacionLegal then .representacionLegal else .personasTrabajadorasAfectadas

/-- [ET 44.7] Sin representación legal, la información va a las personas trabajadoras afectadas. -/
theorem sin_representacion_informa_a_los_trabajadores :
    destinatario false = .personasTrabajadorasAfectadas := rfl

/-- [ET 44.6] Con representación legal, la información va a ella. -/
theorem con_representacion_informa_a_la_representacion :
    destinatario true = .representacionLegal := rfl

/-- Aviso de la información: día en que se facilita y día del hecho que marca el plazo ([ET 44.8]). -/
structure Aviso where
  /-- Día en que se facilita la información. -/
  diaDeLaInformacion : Dia
  /-- Día del hecho del que se cuenta la antelación: la transmisión, la afectación de las condiciones de
  trabajo o, en fusiones y escisiones, la publicación de la convocatoria de las juntas generales. -/
  diaDelHecho : Dia
  /-- Antelación que se considera «suficiente», en días. El texto no la cuantifica: es un parámetro. -/
  suficiente : Nat
  deriving Repr, DecidableEq

/-- [ET 44.8] La información se facilita con la suficiente antelación: el cedente, antes de la
realización de la transmisión; el cesionario, antes de que sus personas trabajadoras se vean afectadas
en sus condiciones de empleo y de trabajo. -/
def Aviso.ConSuficienteAntelacion (a : Aviso) : Prop :=
  a.diaDeLaInformacion + a.suficiente ≤ a.diaDelHecho

instance (a : Aviso) : Decidable a.ConSuficienteAntelacion :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 44.8] En los supuestos de fusión y escisión de sociedades, la información se proporciona en
todo caso al tiempo de publicarse la convocatoria de las juntas generales que han de adoptar los
respectivos acuerdos. -/
def Aviso.EnFusionOEscision (a : Aviso) : Prop := a.diaDeLaInformacion ≤ a.diaDelHecho

instance (a : Aviso) : Decidable a.EnFusionOEscision := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 44.8] Facilitada sesenta días antes de la transmisión, la información llega con antelación si
se tienen por suficientes treinta días; facilitada la víspera, no. -/
example : ({ diaDeLaInformacion := 900, diaDelHecho := 960, suficiente := 30 } :
        Aviso).ConSuficienteAntelacion ∧
      ¬ ({ diaDeLaInformacion := 959, diaDelHecho := 960, suficiente := 30 } :
          Aviso).ConSuficienteAntelacion := by
  decide

/-- [ET 44.8] En fusiones y escisiones la información se da el mismo día de la publicación de la
convocatoria, sin la antelación que se exige en los demás casos: las dos reglas no coinciden. -/
theorem en_fusion_basta_el_dia_de_la_convocatoria :
    ({ diaDeLaInformacion := 500, diaDelHecho := 500, suficiente := 30 } :
        Aviso).EnFusionOEscision ∧
      ¬ ({ diaDeLaInformacion := 500, diaDelHecho := 500, suficiente := 30 } :
          Aviso).ConSuficienteAntelacion := by
  decide

/-- Medidas laborales que el cedente o el cesionario prevén adoptar con motivo de la transmisión
([ET 44.9]). -/
inductive MedidaPrevista where
  | ninguna
  | trasladoColectivo
  | modificacionSustancialColectiva
  | otraMedidaLaboral
  deriving Repr, DecidableEq

/-- [ET 44.9] Hay periodo de consultas cuando se prevé adoptar alguna medida laboral con motivo de la
transmisión; no lo hay si no se prevé ninguna. -/
def MedidaPrevista.ExigeConsultas : MedidaPrevista → Prop
  | .ninguna => False
  | _ => True

instance : DecidablePred MedidaPrevista.ExigeConsultas := fun m => by
  cases m <;> simp only [MedidaPrevista.ExigeConsultas] <;> infer_instance

/-- Trámite del periodo de consultas ([ET 44.9]). -/
inductive Tramite where
  | ordinario
  | articulos40_2Y41_4
  deriving Repr, DecidableEq

/-- [ET 44.9] Los traslados colectivos y las modificaciones sustanciales de las condiciones de trabajo
de carácter colectivo se tramitan por los arts. 40.2 y 41.4; las demás medidas, por el trámite
ordinario del art. 44.9. -/
def tramiteDeLasConsultas : MedidaPrevista → Tramite
  | .trasladoColectivo => .articulos40_2Y41_4
  | .modificacionSustancialColectiva => .articulos40_2Y41_4
  | _ => .ordinario

/-- [ET 44.9] Traslados y modificaciones sustanciales colectivas van a los arts. 40.2 y 41.4. -/
theorem traslados_y_modificaciones_van_a_los_arts_40_2_y_41_4 :
    tramiteDeLasConsultas .trasladoColectivo = .articulos40_2Y41_4 ∧
      tramiteDeLasConsultas .modificacionSustancialColectiva = .articulos40_2Y41_4 ∧
        tramiteDeLasConsultas .otraMedidaLaboral = .ordinario := by
  decide

/-- Un periodo de consultas ([ET 44.9]). -/
structure Consultas where
  medida : MedidaPrevista
  /-- Se inició el periodo de consultas. -/
  iniciado : Bool
  /-- Se inició con la suficiente antelación, antes de que las medidas se lleven a efecto. -/
  antesDeLasMedidas : Bool
  /-- Las partes negociaron de buena fe, con vistas a la consecución de un acuerdo. -/
  buenaFe : Bool
  /-- Días de antelación con que se inició respecto de la adopción de las medidas. -/
  antelacion : Nat
  /-- Antelación que se considera «suficiente»: parámetro, el texto no la cuantifica. -/
  suficiente : Nat
  deriving Repr, DecidableEq

/-- [ET 44.9] El periodo de consultas es correcto cuando no hace falta (no se prevé ninguna medida) o
cuando se inicia con la suficiente antelación antes de que las medidas se lleven a efecto y en él se
negocia de buena fe con vistas a un acuerdo. -/
def Consultas.Correcto (q : Consultas) : Prop :=
  (¬ q.medida.ExigeConsultas) ∨
    (q.iniciado = true ∧ q.antesDeLasMedidas = true ∧ q.buenaFe = true ∧
      q.suficiente ≤ q.antelacion)

instance (q : Consultas) : Decidable q.Correcto := inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 44.9] Sin medidas previstas no hay periodo de consultas que cumplir. -/
example : ({ medida := .ninguna, iniciado := false, antesDeLasMedidas := false, buenaFe := false,
    antelacion := 0, suficiente := 30 } : Consultas).Correcto := by decide

/-- [ET 44.9] Con un traslado colectivo previsto y sin iniciar el periodo de consultas, el procedimiento
no es correcto. -/
example : ¬ ({ medida := .trasladoColectivo, iniciado := false, antesDeLasMedidas := true,
    buenaFe := true, antelacion := 30, suficiente := 30 } : Consultas).Correcto := by decide

/-- [ET 44.9] La buena fe es requisito: «las partes deberán negociar de buena fe, con vistas a la
consecución de un acuerdo». -/
theorem sin_buena_fe_no_hay_consultas_correctas :
    ¬ ({ medida := .otraMedidaLaboral, iniciado := true, antesDeLasMedidas := true,
        buenaFe := false, antelacion := 30, suficiente := 30 } : Consultas).Correcto := by decide

/-- [ET 44.9] Iniciado con menos antelación que la tenida por suficiente, el periodo no cumple el
requisito de celebrarse «con la suficiente antelación». -/
theorem sin_antelacion_suficiente_no_hay_consultas_correctas :
    ¬ ({ medida := .otraMedidaLaboral, iniciado := true, antesDeLasMedidas := true,
        buenaFe := true, antelacion := 10, suficiente := 30 } : Consultas).Correcto := by decide

/-- Quién adoptó la decisión de transmitir ([ET 44.10]). -/
inductive Decisor where
  | cedenteYCesionario
  | empresaQueEjerceElControl
  deriving Repr, DecidableEq

/-- [ET 44.10] Las obligaciones de información y consulta se aplican con independencia de que la
decisión relativa a la transmisión la hayan adoptado el cedente y el cesionario o las empresas que
ejerzan el control sobre ellos. -/
def obligadosAInformarYConsultar (_ : Decisor) : List Empresa := [.cedente, .cesionario]

/-- [ET 44.10] El decisor no altera quién está obligado a informar y consultar. -/
theorem el_decisor_no_altera_los_obligados (d : Decisor) :
    obligadosAInformarYConsultar d = [.cedente, .cesionario] := by
  cases d <;> rfl

/-- [ET 44.10] Incumplimiento de las obligaciones de información y consulta, que se imputa a cedente y
cesionario con independencia del decisor. -/
def incumplen (_ : Decisor) (informanYConsultan : Bool) : Prop := informanYConsultan = false

instance (d : Decisor) (b : Bool) : Decidable (incumplen d b) := inferInstanceAs (Decidable (_ = _))

/-- [ET 44.10] Que la decisión la adoptara una empresa que ejerce el control no traslada el
incumplimiento a esa empresa: siguen incumpliendo cedente y cesionario. -/
theorem el_decisor_no_asume_el_incumplimiento (d : Decisor) :
    incumplen d false ∧ ¬ incumplen d true := by
  cases d <;> decide

/-- [ET 44.10] Justificación que el cedente o el cesionario podrían alegar por no haber recibido la
información de quien decidió la transmisión. -/
def justificacionAdmisible (_ : Decisor) (_facilitoLaInformacionElControlador : Bool) : Prop := False

instance (d : Decisor) (b : Bool) : Decidable (justificacionAdmisible d b) :=
  inferInstanceAs (Decidable False)

/-- [ET 44.10] La falta de información del controlador no excusa: «cualquier justificación de aquellos
basada en el hecho de que la empresa que tomó la decisión no les ha facilitado la información
necesaria no podrá ser tomada en consideración». -/
theorem la_falta_de_informacion_del_controlador_no_excusa (d : Decisor) (facilito : Bool) :
    ¬ justificacionAdmisible d facilito := fun h => h

/-! ## Propuestas para el núcleo -/

/-!
`Empresa` (cedente/cesionario) y `Materia` (salarial/Seguridad Social) son vocabulario que comparten
los arts. 42 a 44 y que volverá a aparecer en los módulos de despido objetivo, modificación de
condiciones y convenios. Cuando haya un segundo módulo del Estatuto que los use, deberían pasar a
`LeyEspanola/Nucleo/Trabajo.lean` y los dos importarlo. `diasDeLaCertificacion` es propio del
art. 42.1 y por eso se queda aquí.
-/

end LeyEspanola.ET.ContrataCesionSucesion
