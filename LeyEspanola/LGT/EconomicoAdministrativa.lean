import LeyEspanola.LGT.Tipos

/-!
# Título V, capítulo IV LGT: reclamaciones económico-administrativas (arts. 226-249)

Formaliza el capítulo IV del título V (revisión en vía administrativa) de la Ley 58/2003, de 17 de
diciembre, General Tributaria, sobre el texto consolidado del BOE con última actualización de
25/11/2026 (`fuentes/es/BOE-A-2003-23186.md`, arts. 226 a 249).

Se formaliza:
* el ámbito de la vía: qué materias son reclamables y qué administraciones abren la vía
  ([LGT 226.a)], [LGT 226.b)]);
* los actos reclamables por su contenido, las actuaciones de los particulares y las exclusiones
  ([LGT 227.1.a)], [LGT 227.1.b)], [LGT 227.2.a)] a [LGT 227.2.h)], [LGT 227.3], [LGT 227.4.a)] a
  [LGT 227.4.d)], [LGT 227.5.a)] a [LGT 227.5.c)]);
* los órganos económico-administrativos, su exclusividad, la labor unificadora del Estado y la
  indisponibilidad de la competencia ([LGT 228.1], [LGT 228.2.a)], [LGT 228.2.b)], [LGT 228.3],
  [LGT 228.4], [LGT 228.5]);
* la competencia del TEAC en única instancia ([LGT 229.1.a)], [LGT 229.1.b)], [LGT 229.1.e)],
  [LGT 229.1.f)]), en segunda instancia ([LGT 229.1.c)]), la unificación de criterio de oficio
  ([LGT 229.1.d)]), la de los tribunales regionales y locales por cuantía ([LGT 229.2.a)],
  [LGT 229.2.b)], [LGT 229.2.c)]), la fijación de criterio por el Pleno ([LGT 229.3]), la de los
  órganos autonómicos ([LGT 229.4.a)], [LGT 229.4.b)], [LGT 229.4.c)]), la de las actuaciones de
  particulares y la competencia territorial por domicilio fiscal ([LGT 229.5]), la interposición
  directa ante el TEAC ([LGT 229.6]) y la territorialidad de los tribunales ([LGT 229.7]);
* la acumulación obligatoria y facultativa, sus efectos sobre la competencia y la irrecurribilidad
  del acuerdo ([LGT 230.1.a)] a [LGT 230.1.d)], [LGT 230.2], [LGT 230.3], [LGT 230.4]);
* el funcionamiento en Pleno, en Salas y de forma unipersonal ([LGT 231.1], [LGT 231.2],
  [LGT 231.3], [LGT 231.4]; la remisión del [LGT 231.5] queda abajo como no formalizada);
* la legitimación activa y las exclusiones ([LGT 232.1.a)], [LGT 232.1.b)], [LGT 232.2.a)] a
  [LGT 232.2.e)]), la comparecencia ([LGT 232.3]) y la representación ([LGT 232.4]);
* la suspensión del acto impugnado: automática con garantías tasadas y para sanciones
  ([LGT 233.1], [LGT 233.2.a)], [LGT 233.2.b)], [LGT 233.2.c)]), con otras garantías
  ([LGT 233.3]), con dispensa por perjuicios de difícil o imposible reparación ([LGT 233.4]), sin
  garantía por error aritmético, material o de hecho ([LGT 233.5]), la admisión a trámite
  ([LGT 233.6]), la suspensión de la parte reclamada ([LGT 233.7]), la garantía de la devolución
  que deba reintegrarse ([LGT 233.8]), la continuación en período ejecutivo ([LGT 233.9]), el
  mantenimiento en todas las instancias ([LGT 233.10]), en el contencioso-administrativo
  ([LGT 233.11]), el interés de demora de todo el período ([LGT 233.12]), los actos sin deuda ni
  cantidad líquida ([LGT 233.13]), la prohibición de suspender en el recurso extraordinario de
  revisión ([LGT 233.14]); la remisión reglamentaria del art. 233.15 queda registrada abajo como no
  formalizada;
* las normas generales del procedimiento, la representación, el impulso de oficio, la notificación,
  la gratuidad y las costas ([LGT 234.1] a [LGT 234.5]; la remisión del [LGT 234.6] queda registrada
  abajo como no formalizada);
* la iniciación: plazo de un mes y hechos que lo ponen en marcha ([LGT 235.1]), contenido del
  escrito ([LGT 235.2]), remisión del expediente y anulación previa ([LGT 235.3]), escritos de
  retenciones y repercusiones ([LGT 235.4]) y sede electrónica ([LGT 235.5]);
* la tramitación: puesta de manifiesto de un mes ([LGT 236.1]), notificación al recurrido
  ([LGT 236.2]), informe ([LGT 236.3]), pruebas ([LGT 236.4]), supresión de trámites
  ([LGT 236.5]) y cuestiones incidentales ([LGT 236.6]);
* la extensión de la revisión, con la prohibición de empeorar ([LGT 237.1]), la exposición de
  cuestiones no planteadas ([LGT 237.2]) y la cuestión prejudicial ([LGT 237.3]);
* la terminación ([LGT 238.1], [LGT 238.2]);
* la resolución: sentido, anulación por defectos formales y retroacción, ejecución y su plazo
  ([LGT 239.1], [LGT 239.2], [LGT 239.3]), las causas de inadmisibilidad ([LGT 239.4.a)] a
  [LGT 239.4.f)]), la eficacia ([LGT 239.5]), la factura expedida por el reclamante ([LGT 239.6]),
  la obligación conexa ([LGT 239.7]) y la doctrina reiterada ([LGT 239.8]);
* el plazo de un año, el silencio desestimatorio y el cese del devengo de intereses ([LGT 240.1],
  [LGT 240.2]);
* el recurso de alzada ordinario ([LGT 241.1] a [LGT 241.4]), el de anulación ([LGT 241 bis.1.a)] a
  [LGT 241 bis.6]), el recurso contra la ejecución ([LGT 241 ter.1] a [LGT 241 ter.8]), el
  extraordinario de alzada para la unificación de criterio ([LGT 242.1] a [LGT 242.4]), el
  extraordinario para la unificación de doctrina ([LGT 243.1] a [LGT 243.5]) y el extraordinario de
  revisión ([LGT 244.1.a)] a [LGT 244.6]);
* el procedimiento abreviado: ámbito por cuantía y órganos unipersonales ([LGT 245.1], [LGT 245.2];
  la remisión del [LGT 245.3] queda abajo como no formalizada), iniciación ([LGT 246.1.a)],
  [LGT 246.1.b)], [LGT 246.2]), resolución y plazo de seis meses con silencio y cese de intereses
  ([LGT 247.1], [LGT 247.2], [LGT 247.3]) y recursos ([LGT 248]);
* el recurso contencioso-administrativo ([LGT 249]).

Simplificaciones:
* Los importes van en céntimos de euro (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), como en `LeyEspanola/LGT/Tipos.lean`.
  Caso: una deuda de 1.000 € con un tipo de interés de demora del 5 % anual devenga 50 € por año de
  suspensión, es decir 5.000 céntimos.
  Fuente: arts. 26 y 233.12 LGT (BOE-A-2003-23186): el interés de demora se liquida «por todo el
  período de suspensión».
* Los plazos se modelan como cantidad y unidad (`Plazo`) y su comparación con los días transcurridos
  usa una equivalencia mes/día que la ley no fija, recibida como parámetro (`diasPorMes`, 30 por
  defecto). No se modela el calendario de días inhábiles.
  Caso: una reclamación presentada a los 31 días de la notificación está fuera del plazo de un mes
  del art. 235.1; presentada a los 30 días, dentro.
  Fuente: art. 235.1 LGT: «se interpondrá en el plazo de un mes a contar desde el día siguiente al de
  la notificación del acto impugnado».
* El importe que separa la competencia en única instancia de la de primera instancia se recibe como
  dato (`umbralReglamentario`), porque la ley lo remite al reglamento ([LGT 229.2], [LGT 229.4],
  [LGT 245.1]).
  Caso: con un umbral reglamentario de 6.000 €, una reclamación de 5.999 € contra un acto de un
  órgano periférico se resuelve en única instancia por el tribunal regional y una de 6.001 € en
  primera instancia, con alzada ante el TEAC.
  Fuente: art. 229.2.a) LGT: «cuando la cuantía de la reclamación sea igual o inferior al importe que
  se determine reglamentariamente», y art. 245.1 LGT: «cuando sean de cuantía inferior a la que se
  determine reglamentariamente».
* Las valoraciones que la ley deja abiertas («perjuicios de difícil o imposible reparación» del
  art. 233.4, «indicios» del art. 233.6, «error aritmético, material o de hecho» del art. 233.5,
  «gravemente dañosas y erróneas» del art. 242.1, «especial trascendencia» del art. 229.3) se
  reciben como hechos (`Bool`) que el órgano aprecia; la formalización comprueba las consecuencias
  que la ley anuda a cada uno, no la apreciación.
  Caso: acreditados los perjuicios de difícil reparación, el tribunal puede dispensar de garantías
  por el art. 233.4; sin esos perjuicios, la dispensa no procede aunque la ejecución sea gravosa.
  Fuente: art. 233.4 LGT: «cuando dicha ejecución pudiera causar perjuicios de difícil o imposible
  reparación».

Interpretaciones:
* El art. 233.6 obliga a inadmitir la solicitud de suspensión de los apartados 4 y 5 cuando de la
  documentación «no pueda deducirse ... la existencia de indicios»; se modela como requisito de
  admisión y no como motivo de denegación, de modo que la solicitud sin indicios no llega a
  resolverse sobre el fondo.
  Caso: una solicitud de dispensa por perjuicios sin ningún documento que los indique se inadmite;
  la misma solicitud con un informe que acredite el perjuicio se admite y se resuelve.
  Fuente: art. 233.6 LGT: «la inadmitirá cuando no pueda deducirse de la documentación aportada en
  la solicitud de suspensión o existente en el expediente administrativo, la existencia de indicios».
* El art. 240.1 permite al interesado «entender desestimada la reclamación» transcurrido un año y,
  al mismo tiempo, impone al tribunal «resolver expresamente en todo caso»; se modelan las dos cosas
  sin contradicción: el silencio abre la vía del recurso y no extingue el deber de resolver.
  Caso: notificada la resolución expresa al día 400, el interesado puede recurrir en alzada y el
  plazo de un mes del art. 241.1 se cuenta desde esa notificación, no desde el año.
  Fuente: art. 240.1 LGT: «Transcurrido ese plazo el interesado podrá entender desestimada la
  reclamación ... El tribunal deberá resolver expresamente en todo caso».

Criterios:
* Dos bifurcaciones quedan parametrizadas en `Criterios`, cada una con su caso y su fuente: la
  competencia de los órganos autonómicos sobre los actos de sus órganos no superiores (arts. 229.2 y
  229.4) y el cómputo, en días hábiles o naturales, de los plazos señalados en días (art. 241 bis.1
  y art. 7.2).

Fricción: [LGT 229.2] y [LGT 229.4] describen el mismo conjunto de actos —los de los órganos no
comprendidos en el art. 229.1.a)— y atribuyen su conocimiento a tribunales distintos: el regional o
local del Estado «en su caso» y el órgano de la Comunidad Autónoma o Ciudad con Estatuto de
Autonomía. El texto no dice cuál prevalece; la bifurcación queda en
`Criterios.organosAutonomicosPropios`.
Caso: una liquidación de la Comunidad Autónoma de Madrid por 3.000 € la resuelve el órgano autonómico
con el criterio por defecto y el TEAR de Madrid con el alternativo.
Fuente: arts. 229.2.a) y 229.4.a) LGT (BOE-A-2003-23186), y art. 228.4 LGT: «Corresponde a cada
Comunidad Autónoma y cada Ciudad con Estatuto de Autonomía determinar su estructura administrativa
para el ejercicio de la función revisora».

Laguna: [LGT 241 bis.1] fija el plazo del recurso de anulación en «15 días» sin decir si son hábiles
o naturales, y el capítulo no contiene ninguna regla de cómputo; el art. 7.2 remite supletoriamente
al derecho administrativo general.
Caso: presentado el recurso el día 16 natural, con 10 días hábiles transcurridos, procede con el
criterio de días hábiles y no con el de días naturales.
Fuente: arts. 241 bis.1 y 7.2 LGT (BOE-A-2003-23186).

No formalizado:
* [LGT 228.1] no formalizado en parte: la «independencia funcional» de los órganos es una garantía de
  estatuto sin regla comprobable; se formaliza la exclusividad del conocimiento.
* [LGT 231.5] no formalizado: la composición, organización y funcionamiento no previstos se remiten
  al reglamento, que no forma parte de la ley formalizada.
* [LGT 233.15] no formalizado: los requisitos, órganos competentes y procedimiento de las solicitudes
  de suspensión se remiten al reglamento.
* [LGT 234.6] no formalizado en su remisión: el procedimiento se rige además por las disposiciones
  reglamentarias de desarrollo.
* [LGT 237.3] no formalizado en parte: se formalizan el plazo de quince días de alegaciones y la
  suspensión del procedimiento, no el procedimiento de planteamiento ante el Tribunal de Justicia de
  la Unión Europea, que se remite al reglamento.
* [LGT 245.3] no formalizado en su remisión: el procedimiento abreviado se rige, en defecto de norma
  expresa, por las normas de este capítulo.

Notas de concordancia con el texto consolidado de 25/11/2026:
* El mantenimiento de la suspensión en la vía contencioso-administrativa, que algunas versiones
  citan como art. 233.9, es el apartado 11 tras la renumeración del art. 13.23 de la Ley 11/2021: se
  cita [LGT 233.11].
* El plazo máximo de seis meses del procedimiento abreviado está en el apartado 2 del art. 247
  ([LGT 247.2]); el apartado 1 regula la resolución anticipada, sin esperar al expediente.
-/

namespace LeyEspanola.LGT.EconomicoAdministrativa

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 229.2.a) y 229.4.a): ¿conocen los órganos económico-administrativos propios de la
  Comunidad Autónoma o de la Ciudad con Estatuto de Autonomía de las reclamaciones contra los actos
  de sus órganos no superiores? `true` = sí, por el art. 229.4 (lectura adoptada); `false` = no, y
  las conoce el tribunal regional o local del Estado por el art. 229.2, que también los menciona «en
  su caso».
  Caso: una liquidación de 3.000 € de la Comunidad Autónoma de Madrid contra un acto de su órgano
  no superior la resuelve el órgano autonómico con `true` y el TEAR de Madrid con `false`.
  Fuente: arts. 229.2.a) y 229.4.a) LGT (BOE-A-2003-23186), que atribuyen el mismo conjunto de actos
  a tribunales distintos, y art. 228.4 LGT. -/
  organosAutonomicosPropios : Bool := true
  /-- Art. 241 bis.1: los «15 días» del recurso de anulación, ¿son hábiles? `false` = naturales
  (lectura adoptada, que no exige calendario); `true` = hábiles, por la supletoriedad del art. 7.2.
  Caso: presentado el recurso el día 16 natural con 10 días hábiles transcurridos, procede con
  `true` y no con `false`.
  Fuente: art. 241 bis.1 LGT (BOE-A-2003-23186), que no precisa el cómputo, y art. 7.2 LGT: «Tendrán
  carácter supletorio las disposiciones generales del derecho administrativo». -/
  diasHabilesEnLosPlazosPorDias : Bool := false

/-! ## Plazos y cómputo -/

/-- Unidad de un plazo de este capítulo. -/
inductive UnidadPlazo where
  | dias
  | meses
  | anios
  deriving Repr, DecidableEq

/-- Un plazo de este capítulo: cantidad y unidad. -/
structure Plazo where
  cantidad : Nat
  unidad : UnidadPlazo
  deriving Repr, DecidableEq

/-- Plazo de `n` días. -/
def Plazo.dias (n : Nat) : Plazo := ⟨n, .dias⟩

/-- Plazo de `n` meses. -/
def Plazo.meses (n : Nat) : Plazo := ⟨n, .meses⟩

/-- Plazo de `n` años. -/
def Plazo.anios (n : Nat) : Plazo := ⟨n, .anios⟩

/-- Días equivalentes de un plazo, con la equivalencia mes/día recibida como parámetro.

Simplificación: la ley no fija cuántos días tiene un mes a efectos de estos plazos; se recibe
`diasPorMes` (30 por defecto) en lugar de inventar una constante.
Caso: un plazo de un mes son 30 días con el valor por defecto y 31 con `diasPorMes := 31`.
Fuente: art. 235.1 LGT (BOE-A-2003-23186), que cuenta el plazo «de un mes» sin dar la equivalencia. -/
def Plazo.diasEquivalentes (p : Plazo) (diasPorMes : Nat := 30) : Nat :=
  match p.unidad with
  | .dias => p.cantidad
  | .meses => p.cantidad * diasPorMes
  | .anios => p.cantidad * 12 * diasPorMes

/-- El trámite se ha realizado dentro del plazo: los días transcurridos no exceden los que dura. -/
def DentroDelPlazo (p : Plazo) (transcurridos : Nat) (diasPorMes : Nat := 30) : Prop :=
  transcurridos ≤ p.diasEquivalentes diasPorMes

instance (p : Plazo) (transcurridos diasPorMes : Nat) :
    Decidable (DentroDelPlazo p transcurridos diasPorMes) :=
  inferInstanceAs (Decidable (transcurridos ≤ p.diasEquivalentes diasPorMes))

/-- Si un trámite cabe en un plazo, también cabe cualquier número menor de días. -/
theorem DentroDelPlazo.monotono {p : Plazo} {a b diasPorMes : Nat} (hba : b ≤ a)
    (h : DentroDelPlazo p a diasPorMes) : DentroDelPlazo p b diasPorMes :=
  Nat.le_trans hba h

/-- Días transcurridos desde el hecho que abre el plazo, contados por separado como naturales y como
hábiles, para los plazos que la ley señala en días sin precisar el cómputo ([LGT 241 bis.1]). -/
structure ComputoDeDias where
  /-- Días naturales transcurridos. -/
  naturales : Nat := 0
  /-- Días hábiles transcurridos. -/
  habiles : Nat := 0
  deriving Repr, DecidableEq

/-- El plazo de `n` días está cumplido según el criterio de cómputo elegido. -/
def ComputoDeDias.enPlazo (c : ComputoDeDias) (n : Nat) (criterios : Criterios := {}) : Prop :=
  (criterios.diasHabilesEnLosPlazosPorDias = true ∧ c.habiles ≤ n) ∨
  (criterios.diasHabilesEnLosPlazosPorDias = false ∧ c.naturales ≤ n)

instance (c : ComputoDeDias) (n : Nat) (criterios : Criterios) :
    Decidable (c.enPlazo n criterios) := by
  unfold ComputoDeDias.enPlazo; infer_instance

/-- [LGT 241 bis.1] El mismo escrito cabe o no en el plazo de quince días según que el cómputo sea de
días hábiles o de días naturales: la laguna del art. 241 bis.1 cambia el resultado. -/
theorem el_computo_de_los_quince_dias_cambia_el_resultado :
    ({ naturales := 16, habiles := 10 } : ComputoDeDias).enPlazo 15
        { diasHabilesEnLosPlazosPorDias := true } ∧
      ¬ ({ naturales := 16, habiles := 10 } : ComputoDeDias).enPlazo 15
        { diasHabilesEnLosPlazosPorDias := false } := by
  decide

/-- Para el criterio adoptado por defecto (días naturales), basta con que los días naturales
transcurridos no excedan del plazo. -/
theorem en_plazo_por_dias_naturales (n t : Nat) (ht : t ≤ n) :
    ({ naturales := t, habiles := 0 } : ComputoDeDias).enPlazo n :=
  Or.inr ⟨rfl, ht⟩

/-- Con el criterio de días hábiles, el mismo escrito se mide sobre los días hábiles. -/
theorem en_plazo_por_dias_habiles (n t : Nat) (ht : t ≤ n) :
    ({ naturales := 0, habiles := t } : ComputoDeDias).enPlazo n
      { diasHabilesEnLosPlazosPorDias := true } :=
  Or.inl ⟨rfl, ht⟩

/-! ## Sección 1.ª: ámbito de la reclamación (art. 226) -/

/-- [LGT 226.a)] [LGT 226.b)] Materias sobre las que cabe reclamación económico-administrativa. -/
inductive Materia where
  /-- [LGT 226.a)] Aplicación de los tributos del Estado. -/
  | aplicacionDeTributosDelEstado
  /-- [LGT 226.a)] Aplicación de los recargos establecidos sobre los tributos del Estado. -/
  | aplicacionDeRecargosSobreTributosDelEstado
  /-- [LGT 226.a)] Imposición de sanciones tributarias. -/
  | sancionTributaria
  /-- [LGT 226.b)] Cualquier otra materia establecida por precepto legal del Estado expreso. -/
  | otraPrevistaPorLeyDelEstado
  deriving Repr, DecidableEq

/-- [LGT 226.a)] Administraciones cuyos actos de aplicación abren la vía económico-administrativa. -/
inductive Administracion where
  /-- La Administración General del Estado. -/
  | administracionGeneralDelEstado
  /-- Una entidad de derecho público vinculada o dependiente de la Administración General del Estado. -/
  | entidadVinculadaDependienteDeLaAGE
  /-- La Administración tributaria de una Comunidad Autónoma. -/
  | administracionTributariaDeCCAA
  /-- La Administración tributaria de una Ciudad con Estatuto de Autonomía. -/
  | administracionTributariaDeCiudadConEstatuto
  /-- Una Administración local, que no figura en la letra a). -/
  | administracionLocal
  deriving Repr, DecidableEq

/-- [LGT 226.a)] Las administraciones enumeradas en la letra a): la Administración General del Estado
y sus entidades vinculadas o dependientes, y las Administraciones tributarias de las Comunidades
Autónomas y de las Ciudades con Estatuto de Autonomía. -/
def Administracion.comprendida : Administracion → Bool
  | .administracionGeneralDelEstado => true
  | .entidadVinculadaDependienteDeLaAGE => true
  | .administracionTributariaDeCCAA => true
  | .administracionTributariaDeCiudadConEstatuto => true
  | .administracionLocal => false

/-- [LGT 226] ¿Cabe reclamación económico-administrativa por esta materia dictada por esta
administración? La letra a) cubre la aplicación de los tributos del Estado, los recargos establecidos
sobre ellos y las sanciones tributarias de las administraciones que enumera; la letra b) exige un
precepto legal del Estado expreso. -/
def Materia.reclamable (m : Materia) (a : Administracion)
    (preceptoLegalExpreso : Bool := false) : Prop :=
  (a.comprendida = true ∧
      (m = .aplicacionDeTributosDelEstado ∨ m = .aplicacionDeRecargosSobreTributosDelEstado ∨
        m = .sancionTributaria)) ∨
    (m = .otraPrevistaPorLeyDelEstado ∧ preceptoLegalExpreso = true)

instance (m : Materia) (a : Administracion) (preceptoLegalExpreso : Bool) :
    Decidable (m.reclamable a preceptoLegalExpreso) := by
  unfold Materia.reclamable; infer_instance

/-- [LGT 226.a)] La aplicación de un tributo del Estado por la Administración General del Estado abre
la vía. -/
example : Materia.aplicacionDeTributosDelEstado.reclamable
    Administracion.administracionGeneralDelEstado := by decide

/-- [LGT 226.a)] Una sanción tributaria de una Comunidad Autónoma abre la vía. -/
example : Materia.sancionTributaria.reclamable Administracion.administracionTributariaDeCCAA := by
  decide

/-- [LGT 226.a)] La aplicación de un tributo local no abre la vía por la letra a): la letra habla de
los tributos del Estado y de sus recargos. -/
example : ¬ Materia.aplicacionDeTributosDelEstado.reclamable Administracion.administracionLocal := by
  decide

/-- [LGT 226.b)] Una materia distinta de las de la letra a) solo es reclamable si un precepto legal
del Estado lo establece expresamente. -/
example : ¬ Materia.otraPrevistaPorLeyDelEstado.reclamable
    Administracion.administracionGeneralDelEstado := by decide

/-- [LGT 226.b)] Con precepto legal expreso, la materia de la letra b) es reclamable. -/
example : Materia.otraPrevistaPorLeyDelEstado.reclamable
    Administracion.administracionGeneralDelEstado true := by decide

/-- [LGT 226.a)] Los tributos locales quedan fuera de la letra a) aunque los gestione una entidad
vinculada a la Administración General del Estado: lo que la letra enumera son los tributos del Estado
y sus recargos. -/
theorem los_tributos_locales_no_abren_la_via :
    ¬ Materia.aplicacionDeRecargosSobreTributosDelEstado.reclamable
      Administracion.administracionLocal := by
  decide

/-- [LGT 226.b)] La letra b) no depende de la administración que dicte el acto, sino del precepto
legal expreso: sin él, ninguna administración abre la vía por esa letra. -/
theorem la_letra_b_exige_precepto_expreso (a : Administracion) :
    ¬ Materia.otraPrevistaPorLeyDelEstado.reclamable a false := by
  cases a <;> decide

/-! ## Actos susceptibles de reclamación (art. 227) -/

/-- [LGT 227.1] [LGT 227.2] [LGT 227.3] Clases de actos reclamables por su contenido. -/
inductive ClaseActo where
  /-- [LGT 227.1.a)] Acto que provisional o definitivamente reconoce o deniega un derecho. -/
  | reconoceODeniegaDerecho
  /-- [LGT 227.1.a)] Acto que declara una obligación o un deber. -/
  | declaraObligacionODeber
  /-- [LGT 227.1.b)] Acto de trámite que decide, directa o indirectamente, el fondo del asunto. -/
  | tramiteQueDecideElFondo
  /-- [LGT 227.1.b)] Acto de trámite que pone término al procedimiento. -/
  | tramiteQuePoneTermino
  /-- [LGT 227.2.a)] Liquidación provisional o definitiva. -/
  | liquidacion
  /-- [LGT 227.2.b)] Resolución expresa o presunta de una solicitud de rectificación. -/
  | resolucionDeRectificacion
  /-- [LGT 227.2.c)] Comprobación de valor o acto de fijación de valores, rendimientos y bases. -/
  | comprobacionDeValorOFijacionDeBases
  /-- [LGT 227.2.d)] Acto que deniega o reconoce exenciones, beneficios o incentivos fiscales. -/
  | actoDeBeneficioFiscal
  /-- [LGT 227.2.e)] Acto que aprueba o deniega un plan especial de amortización. -/
  | planEspecialDeAmortizacion
  /-- [LGT 227.2.f)] Acto que determina el régimen tributario aplicable, si es determinante de
  futuras obligaciones. -/
  | regimenTributarioDeterminante
  /-- [LGT 227.2.g)] Acto dictado en el procedimiento de recaudación. -/
  | actoDeRecaudacion
  /-- [LGT 227.2.h)] Acto respecto del que la normativa tributaria así lo establece. -/
  | actoPrevistoPorLaNormativaTributaria
  /-- [LGT 227.3] Acto que impone una sanción. -/
  | sancion
  /-- Acto de trámite que ni decide el fondo ni pone término al procedimiento: no es reclamable. -/
  | tramiteQueNoDecideNiPoneTermino
  deriving Repr, DecidableEq

/-- [LGT 227.1] [LGT 227.2] [LGT 227.3] Las clases de actos que el texto declara reclamables. El
acto de trámite que no decide el fondo ni pone término no figura en ninguna letra. -/
def ClaseActo.deContenidoReclamable : ClaseActo → Bool
  | .tramiteQueNoDecideNiPoneTermino => false
  | .reconoceODeniegaDerecho => true
  | .declaraObligacionODeber => true
  | .tramiteQueDecideElFondo => true
  | .tramiteQuePoneTermino => true
  | .liquidacion => true
  | .resolucionDeRectificacion => true
  | .comprobacionDeValorOFijacionDeBases => true
  | .actoDeBeneficioFiscal => true
  | .planEspecialDeAmortizacion => true
  | .regimenTributarioDeterminante => true
  | .actoDeRecaudacion => true
  | .actoPrevistoPorLaNormativaTributaria => true
  | .sancion => true

/-- [LGT 227] Acto de la Administración sometido a la reclamación económico-administrativa, con los
hechos que deciden su admisión. -/
structure Acto where
  /-- Clase del acto por su contenido. -/
  clase : ClaseActo := .liquidacion
  /-- [LGT 227.5.a)] ¿Da lugar a reclamación en vía administrativa previa a la judicial, civil o
  laboral, o pone fin a dicha vía? -/
  viaAdministrativaPreviaALaJudicial : Bool := false
  /-- [LGT 227.5.b)] ¿Se dicta en un procedimiento en el que la resolución que ultima la vía
  administrativa está reservada al Ministro o al Secretario de Estado? -/
  resueltoPorMinistroOSecretarioDeEstado : Bool := false
  /-- [LGT 227.5.c)] ¿Se dicta en virtud de una ley del Estado que lo excluye de la reclamación? -/
  excluidoPorLeyDelEstado : Bool := false
  /-- [LGT 227.4] ¿Es una actuación u omisión de un particular en materia tributaria? -/
  esActuacionDeParticular : Bool := false
  /-- [LGT 227.4] ¿Se han cumplido los requisitos y la forma que se determine reglamentariamente? -/
  requisitosReglamentariosCumplidos : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 227.5] El acto incurre en alguna de las exclusiones: vía administrativa previa a la judicial
civil o laboral, resolución reservada al Ministro o al Secretario de Estado, o exclusión por ley del
Estado. -/
def Acto.excluido (a : Acto) : Bool :=
  a.viaAdministrativaPreviaALaJudicial || a.resueltoPorMinistroOSecretarioDeEstado ||
    a.excluidoPorLeyDelEstado

/-- [LGT 227.4] La actuación de particular es reclamable «previo cumplimiento de los requisitos y en
la forma que se determine reglamentariamente»; la exigencia solo se plantea si el acto es una de esas
actuaciones. -/
def Acto.requisitosDeParticular (a : Acto) : Prop :=
  a.esActuacionDeParticular = false ∨ a.requisitosReglamentariosCumplidos = true

/-- [LGT 227] El acto es reclamable si su clase está en las letras de los apartados 1 a 3, no incurre
en ninguna exclusión del apartado 5 y, cuando es una actuación de particular del apartado 4, cumple
los requisitos reglamentarios. El art. 227.1 exige además que la materia sea de las del art. 226, lo
que formaliza `Materia.reclamable`. -/
def Acto.reclamable (a : Acto) : Prop :=
  a.clase.deContenidoReclamable = true ∧ a.excluido = false ∧ a.requisitosDeParticular

instance (a : Acto) : Decidable a.requisitosDeParticular := by
  unfold Acto.requisitosDeParticular
  infer_instance

instance (a : Acto) : Decidable a.reclamable := by
  unfold Acto.reclamable
  infer_instance

/-- [LGT 227.2.a)] Una liquidación provisional es reclamable. -/
example : ({ clase := .liquidacion } : Acto).reclamable := by decide

/-- [LGT 227.3] Una sanción es reclamable. -/
example : ({ clase := .sancion } : Acto).reclamable := by decide

/-- [LGT 227.1.b)] Un acto de trámite que ni decide el fondo ni pone término no es reclamable. -/
example : ¬ ({ clase := .tramiteQueNoDecideNiPoneTermino } : Acto).reclamable := by decide

/-- [LGT 227.5.a)] Un acto que da lugar a la vía administrativa previa a la judicial no es
reclamable. -/
example : ¬ ({ clase := .liquidacion, viaAdministrativaPreviaALaJudicial := true } : Acto).reclamable := by
  decide

/-- [LGT 227.5.b)] Un acto cuya resolución reservada al Ministro ultima la vía administrativa no es
reclamable. -/
example :
    ¬ ({ clase := .liquidacion, resueltoPorMinistroOSecretarioDeEstado := true } : Acto).reclamable := by
  decide

/-- [LGT 227.4] La actuación de particular sin los requisitos reglamentarios no es reclamable. -/
example :
    ¬ ({ clase := .declaraObligacionODeber,
         esActuacionDeParticular := true,
         requisitosReglamentariosCumplidos := false } : Acto).reclamable := by
  decide

/-- [LGT 227.4] Una actuación de particular sin los requisitos reglamentarios no cumple la exigencia
del apartado 4. -/
example :
    ¬ ({ clase := .declaraObligacionODeber, esActuacionDeParticular := true,
         requisitosReglamentariosCumplidos := false } : Acto).requisitosDeParticular := by
  decide

/-- [LGT 227.4] Un acto que no es actuación de particular cumple la exigencia del apartado 4 sin
necesidad de requisitos reglamentarios. -/
example : ({ clase := .liquidacion } : Acto).requisitosDeParticular := by decide

/-- [LGT 227.4.d)] Una actuación de particular relativa a las relaciones entre el sustituto y el
contribuyente, con los requisitos reglamentarios cumplidos, es reclamable. -/
example :
    ({ clase := .declaraObligacionODeber,
       esActuacionDeParticular := true,
       requisitosReglamentariosCumplidos := true } : Acto).reclamable := by
  decide

/-- [LGT 227.1.b)] El acto de trámite solo es reclamable si decide el fondo o pone término al
procedimiento: el que no hace ni una cosa ni la otra queda fuera. -/
theorem el_tramite_sin_efecto_no_es_reclamable (a : Acto)
    (h : a.clase = .tramiteQueNoDecideNiPoneTermino) : ¬ a.reclamable := by
  unfold Acto.reclamable ClaseActo.deContenidoReclamable
  simp [h]

/-- [LGT 227.5] Cualquier exclusión del apartado 5 basta para que el acto no sea reclamable. -/
theorem la_exclusion_excluye (a : Acto) (h : a.excluido = true) : ¬ a.reclamable := by
  unfold Acto.reclamable
  simp [h]

/-- [LGT 227.4] La actuación de particular reclama el cumplimiento de los requisitos reglamentarios:
un acto que no es actuación de particular no los necesita. -/
theorem el_acto_de_la_administracion_no_necesita_requisitos_de_particular (a : Acto)
    (h : a.esActuacionDeParticular = false) : a.requisitosDeParticular :=
  Or.inl h

/-! ## Órganos económico-administrativos (art. 228) -/

/-- [LGT 228.2] [LGT 228.3] Órganos económico-administrativos y ámbitos en que actúan. -/
inductive OrganoEA where
  /-- [LGT 228.2.a)] Tribunal Económico-Administrativo Central. -/
  | teac
  /-- [LGT 228.2.b)] Tribunal Económico-Administrativo Regional. -/
  | tear
  /-- [LGT 228.2.b)] Tribunal Económico-Administrativo Local. -/
  | teal
  /-- [LGT 228.3] Sala Especial para la Unificación de Doctrina. -/
  | salaEspecialParaLaUnificacionDeDoctrina
  /-- [LGT 228.4] Órgano económico-administrativo propio de una Comunidad Autónoma o Ciudad con
  Estatuto de Autonomía. -/
  | organoDeComunidadOCiudad
  /-- Un órgano que no es económico-administrativo. -/
  | otroOrgano
  deriving Repr, DecidableEq

/-- [LGT 228.2] [LGT 228.3] Son órganos económico-administrativos el TEAC, los tribunales regionales
y locales, la Sala Especial para la Unificación de Doctrina y los órganos propios de las Comunidades
Autónomas y Ciudades con Estatuto de Autonomía que ejercen la función revisora. -/
def OrganoEA.esOrgano : OrganoEA → Bool
  | .teac => true
  | .tear => true
  | .teal => true
  | .salaEspecialParaLaUnificacionDeDoctrina => true
  | .organoDeComunidadOCiudad => true
  | .otroOrgano => false

/-- [LGT 228.2.b)] Los tribunales económico-administrativos regionales y locales. -/
def OrganoEA.esTribunalRegionalOLocal : OrganoEA → Bool
  | .tear => true
  | .teal => true
  | .teac => false
  | .salaEspecialParaLaUnificacionDeDoctrina => false
  | .organoDeComunidadOCiudad => false
  | .otroOrgano => false

/-- [LGT 228.4] La labor unificadora del Estado la ejercen el Tribunal Económico-Administrativo
Central y la Sala Especial para la Unificación de Doctrina. -/
def OrganoEA.ejerceLaborUnificadora : OrganoEA → Bool
  | .teac => true
  | .salaEspecialParaLaUnificacionDeDoctrina => true
  | .tear => false
  | .teal => false
  | .organoDeComunidadOCiudad => false
  | .otroOrgano => false

/-- [LGT 228.1] El conocimiento de las reclamaciones corresponde con exclusividad a los órganos
económico-administrativos: nadie más puede conocer de ellas. -/
def conocimientoExclusivo (o : OrganoEA) (otroOrganoConoce : Bool) : Prop :=
  o.esOrgano = true ∧ otroOrganoConoce = false

instance (o : OrganoEA) (otroOrganoConoce : Bool) :
    Decidable (conocimientoExclusivo o otroOrganoConoce) := by
  unfold conocimientoExclusivo; infer_instance

/-- [LGT 228.1] El TEAC conoce con exclusividad: ningún otro órgano puede sustituirlo. -/
example : conocimientoExclusivo .teac false := by decide

/-- [LGT 228.1] Un órgano que no es económico-administrativo no puede conocer de la reclamación. -/
example : ¬ conocimientoExclusivo .otroOrgano false := by decide

/-- [LGT 228.1] Si además conoce otro órgano, se rompe la exclusividad. -/
example : ¬ conocimientoExclusivo .tear true := by decide

/-- [LGT 228.5] La competencia de los órganos económico-administrativos es irrenunciable e
improrrogable: el acuerdo de las partes no la altera. La función devuelve siempre el órgano que fija
la ley. -/
def organoCompetenteSegunLaLey (o : OrganoEA) (_acuerdoDeLasPartes : OrganoEA) : OrganoEA := o

/-- [LGT 228.5] Ningún acuerdo de los interesados traslada la competencia: aunque las partes pacten
el TEAC, el competente sigue siendo el tribunal regional. -/
theorem la_voluntad_de_los_interesados_no_altera_la_competencia (o acuerdo : OrganoEA) :
    organoCompetenteSegunLaLey o acuerdo = o := rfl

/-- [LGT 228.5] Un pacto que designa el TEAC no convierte al TEAC en competente cuando lo es el TEAR.
-/
example : organoCompetenteSegunLaLey .tear .teac = .tear := by decide

/-- [LGT 228.1] [LGT 228.2] El mismo requisito de exclusividad se comprueba para cualquier órgano
económico-administrativo: si otro órgano conoce, el conocimiento no es exclusivo. -/
theorem ningun_organo_es_exclusivo_si_otro_conoce (o : OrganoEA) :
    ¬ conocimientoExclusivo o true := by
  unfold conocimientoExclusivo
  simp

/-- [LGT 228.2.b)] El TEAC no es un tribunal regional ni local. -/
theorem el_teac_no_es_tribunal_territorial : OrganoEA.esTribunalRegionalOLocal .teac = false := rfl

/-- [LGT 228.3] La Sala Especial no es un tribunal regional ni local, pero sí órgano
económico-administrativo. -/
theorem la_sala_especial_es_organo : OrganoEA.esOrgano .salaEspecialParaLaUnificacionDeDoctrina = true :=
  rfl

/-! ## Recursos de la vía económico-administrativa -/

/-- [LGT 241] [LGT 241 bis] [LGT 241 ter] [LGT 242] [LGT 243] [LGT 244] [LGT 249] Recursos que
caben en la vía económico-administrativa y, al final de ella, ante la jurisdicción
contencioso-administrativa. -/
inductive ClaseRecurso where
  /-- [LGT 241] Recurso de alzada ordinario. -/
  | alzadaOrdinaria
  /-- [LGT 241 bis] Recurso de anulación. -/
  | anulacion
  /-- [LGT 241 ter] Recurso contra la ejecución. -/
  | contraLaEjecucion
  /-- [LGT 242] Recurso extraordinario de alzada para la unificación de criterio. -/
  | extraordinarioDeAlzadaParaUnificacionDeCriterio
  /-- [LGT 243] Recurso extraordinario para la unificación de doctrina. -/
  | extraordinarioParaUnificacionDeDoctrina
  /-- [LGT 244] Recurso extraordinario de revisión. -/
  | extraordinarioDeRevision
  /-- [LGT 249] Recurso contencioso-administrativo. -/
  | contenciosoAdministrativo
  deriving Repr, DecidableEq

/-! ## Competencias de los órganos económico-administrativos (art. 229) -/

/-- [LGT 229] Instancia en la que conoce el órgano económico-administrativo. -/
inductive Instancia where
  /-- Única instancia: la resolución no admite alzada ordinaria ([LGT 229.2.a)]). -/
  | unica
  /-- Primera instancia: la resolución admite alzada ordinaria ante el TEAC ([LGT 229.1.c)]). -/
  | primera
  /-- Segunda instancia. -/
  | segunda
  deriving Repr, DecidableEq

/-- [LGT 229.1] [LGT 229.2] [LGT 229.4] Autor del acto impugnado, por su posición en la
organización. -/
inductive AutorActo where
  /-- [LGT 229.1.a)] Órgano central de un departamento ministerial. -/
  | organoCentralMinisterial
  /-- [LGT 229.1.a)] Órgano central de la Agencia Estatal de Administración Tributaria. -/
  | organoCentralDeLaAgenciaTributaria
  /-- [LGT 229.1.a)] Entidad de derecho público vinculada o dependiente de la Administración General
  del Estado. -/
  | entidadVinculadaCentral
  /-- [LGT 229.1.b)] [LGT 229.2.a)] Órgano periférico de la Administración General del Estado. -/
  | organoPerifericoDeLaAGE
  /-- [LGT 229.1.b)] [LGT 229.2.a)] Órgano periférico de la Agencia Estatal de Administración
  Tributaria. -/
  | organoPerifericoDeLaAgenciaTributaria
  /-- [LGT 229.1.b)] [LGT 229.2.a)] Entidad de derecho público dependiente de la Administración
  General del Estado que actúa en el ámbito periférico. -/
  | entidadVinculadaPeriferica
  /-- [LGT 229.1.a)] Órgano superior de la Administración de una Comunidad Autónoma o de una Ciudad
  con Estatuto de Autonomía. -/
  | organoSuperiorDeComunidadOCiudad
  /-- [LGT 229.2.a)] [LGT 229.4.a)] Órgano de una Comunidad Autónoma no comprendido en la letra a). -/
  | organoNoSuperiorDeComunidad
  /-- [LGT 229.2.a)] [LGT 229.4.a)] Órgano de una Ciudad con Estatuto de Autonomía no comprendido en
  la letra a). -/
  | organoNoSuperiorDeCiudad
  deriving Repr, DecidableEq

/-- [LGT 229.1.a)] Actos de los órganos centrales del Estado y de los órganos superiores de las
Comunidades Autónomas y Ciudades con Estatuto de Autonomía. -/
def AutorActo.esCentralOSuperior : AutorActo → Bool
  | .organoCentralMinisterial => true
  | .organoCentralDeLaAgenciaTributaria => true
  | .entidadVinculadaCentral => true
  | .organoPerifericoDeLaAGE => false
  | .organoPerifericoDeLaAgenciaTributaria => false
  | .entidadVinculadaPeriferica => false
  | .organoSuperiorDeComunidadOCiudad => true
  | .organoNoSuperiorDeComunidad => false
  | .organoNoSuperiorDeCiudad => false

/-- [LGT 229.1.b)] [LGT 229.2.a)] Actos de los órganos periféricos de la Administración General del
Estado y de sus entidades vinculadas o dependientes. -/
def AutorActo.esPerifericoDelEstado : AutorActo → Bool
  | .organoPerifericoDeLaAGE => true
  | .organoPerifericoDeLaAgenciaTributaria => true
  | .entidadVinculadaPeriferica => true
  | .organoCentralMinisterial => false
  | .organoCentralDeLaAgenciaTributaria => false
  | .entidadVinculadaCentral => false
  | .organoSuperiorDeComunidadOCiudad => false
  | .organoNoSuperiorDeComunidad => false
  | .organoNoSuperiorDeCiudad => false

/-- [LGT 229.2.a)] [LGT 229.4.a)] Actos de los órganos de las Comunidades Autónomas y Ciudades con
Estatuto de Autonomía no comprendidos en la letra a) del apartado 1. -/
def AutorActo.esAutonomicoNoSuperior : AutorActo → Bool
  | .organoNoSuperiorDeComunidad => true
  | .organoNoSuperiorDeCiudad => true
  | .organoCentralMinisterial => false
  | .organoCentralDeLaAgenciaTributaria => false
  | .entidadVinculadaCentral => false
  | .organoPerifericoDeLaAGE => false
  | .organoPerifericoDeLaAgenciaTributaria => false
  | .entidadVinculadaPeriferica => false
  | .organoSuperiorDeComunidadOCiudad => false

/-- [LGT 229.7] Ámbito territorial de la función revisora. -/
inductive Ambito where
  /-- Comunidad Autónoma: su tribunal es el regional ([LGT 229.7]). -/
  | comunidadAutonoma
  /-- Ciudad con Estatuto de Autonomía: su tribunal es el local ([LGT 229.7]). -/
  | ciudadConEstatuto
  deriving Repr, DecidableEq

/-- [LGT 229.7] Tribunal que corresponde a cada ámbito: regional en las Comunidades Autónomas y local
en las Ciudades con Estatuto de Autonomía. -/
def tribunalDelAmbito : Ambito → OrganoEA
  | .comunidadAutonoma => .tear
  | .ciudadConEstatuto => .teal

/-- [LGT 229.7] La competencia territorial se determina conforme a la sede del órgano que dictó el
acto: el tribunal ha de cubrir el mismo ámbito. -/
def coincideAmbito (ambitoDelTribunal ambitoDelAutor : Ambito) : Prop :=
  ambitoDelTribunal = ambitoDelAutor

instance (a b : Ambito) : Decidable (coincideAmbito a b) :=
  inferInstanceAs (Decidable (a = b))

/-- [LGT 229.7] En los tribunales regionales pueden crearse salas desconcentradas. -/
def puedeTenerSalasDesconcentradas : OrganoEA → Bool
  | .tear => true
  | .teac => false
  | .teal => false
  | .salaEspecialParaLaUnificacionDeDoctrina => false
  | .organoDeComunidadOCiudad => false
  | .otroOrgano => false

/-- [LGT 229] Datos que determinan el órgano competente y la instancia en única o primera instancia.
-/
structure Competencia where
  /-- Autor del acto impugnado ([LGT 229.1] [LGT 229.2] [LGT 229.4]). -/
  autor : AutorActo := .organoPerifericoDeLaAGE
  /-- [LGT 229.1.a)] ¿Debe oírse o se ha oído como trámite previo al Consejo de Estado? -/
  oidoConsejoDeEstado : Bool := false
  /-- [LGT 229.5] ¿Se reclama contra una actuación u omisión de un particular? -/
  esActuacionDeParticular : Bool := false
  /-- [LGT 229.1.b)] [LGT 229.6] ¿Se interpone la reclamación directamente ante el TEAC? -/
  interpuestaAnteElTEAC : Bool := false
  /-- [LGT 229.2] Cuantía de la reclamación, en céntimos de euro. -/
  cuantia : Centimos := 0
  /-- [LGT 229.2] Importe que se determine reglamentariamente, en céntimos de euro. -/
  umbralReglamentario : Centimos := 0
  /-- [LGT 229.5] ¿El domicilio fiscal del reclamante está fuera de España? -/
  domicilioFueraDeEspana : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 229.7] Tribunal territorial que corresponde al autor del acto: el local en las Ciudades con
Estatuto de Autonomía y el regional en las Comunidades Autónomas. -/
def tribunalTerritorial (k : Competencia) : OrganoEA :=
  if k.autor = .organoNoSuperiorDeCiudad then .teal else .tear

/-- [LGT 229] Órgano competente para resolver en única o primera instancia. El TEAC conoce de los
actos de los órganos centrales y de los órganos superiores autonómicos y de las reclamaciones en que
se oyó al Consejo de Estado ([LGT 229.1.a)]), de las actuaciones de particulares cuyo domicilio
fiscal está fuera de España cualquiera que sea la cuantía ([LGT 229.5]) y de las que se le presentan
directamente ([LGT 229.1.b)]); los tribunales regionales y locales, del resto ([LGT 229.2.a)]), y los
órganos autonómicos, de los actos de sus órganos no superiores ([LGT 229.4.a)]) si el criterio
`organosAutonomicosPropios` los prefiere. El domicilio fiscal fuera de España solo determina la
competencia del TEAC en las reclamaciones contra actuaciones de particulares, que es el único supuesto
en que el art. 229.5 lo usa para fijarla. -/
def organoCompetente (k : Competencia) (c : Criterios := {}) : OrganoEA :=
  if k.oidoConsejoDeEstado || k.autor.esCentralOSuperior then .teac
  else if k.esActuacionDeParticular && k.domicilioFueraDeEspana then .teac
  else if k.interpuestaAnteElTEAC && (k.autor.esPerifericoDelEstado || k.esActuacionDeParticular) then
    .teac
  else if k.autor.esAutonomicoNoSuperior && c.organosAutonomicosPropios then .organoDeComunidadOCiudad
  else tribunalTerritorial k

/-- [LGT 229.2.a)] [LGT 229.2.b)] [LGT 229.4.a)] [LGT 229.4.b)] Instancia: única cuando conoce el
TEAC, cuando el órgano autonómico conoce por cuantía igual o inferior a la reglamentaria o cuando el
tribunal territorial conoce por cuantía igual o inferior a ella; primera cuando la cuantía es
superior. -/
def instanciaCompetente (k : Competencia) (c : Criterios := {}) : Instancia :=
  if organoCompetente k c = .teac then .unica
  else if k.cuantia ≤ k.umbralReglamentario then .unica
  else .primera

/-- [LGT 229.1.c)] [LGT 241.1] El TEAC conoce en segunda instancia de los recursos de alzada
ordinarios contra las resoluciones dictadas en primera instancia por los tribunales regionales y
locales y, en su caso, por los órganos económico-administrativos de las Comunidades Autónomas y
Ciudades con Estatuto de Autonomía. De ahí que la alzada ordinaria solo proceda contra resoluciones de
primera instancia. -/
def conoceTEACEnSegundaInstancia (origen : OrganoEA) (i : Instancia) : Prop :=
  i = .primera ∧ (origen = .tear ∨ origen = .teal ∨ origen = .organoDeComunidadOCiudad)

instance (origen : OrganoEA) (i : Instancia) : Decidable (conoceTEACEnSegundaInstancia origen i) := by
  unfold conoceTEACEnSegundaInstancia; infer_instance

/-- [LGT 229.1.c)] El TEAC conoce en segunda instancia de la resolución de primera instancia del
TEAR. -/
example : conoceTEACEnSegundaInstancia .tear .primera := by decide

/-- [LGT 229.1.c)] El TEAC no revisa sus propias resoluciones. -/
example : ¬ conoceTEACEnSegundaInstancia .teac .primera := by decide

/-- [LGT 229.2.a)] Las resoluciones en única instancia no admiten alzada ordinaria. -/
example : ¬ conoceTEACEnSegundaInstancia .tear .unica := by decide

/-- [LGT 229.1.c)] En primera instancia, la resolución del órgano autonómico sube al TEAC. -/
example : conoceTEACEnSegundaInstancia .organoDeComunidadOCiudad .primera := by decide

/-- [LGT 229.7] El tribunal territorial nunca es el TEAC: es el regional o el local. -/
theorem tribunalTerritorial_no_es_el_teac (k : Competencia) : tribunalTerritorial k ≠ .teac := by
  unfold tribunalTerritorial
  split <;> simp

/-- [LGT 229.1.c)] La resolución de primera instancia de un tribunal territorial sube al TEAC en
alzada ordinaria, y la de única instancia no. -/
theorem la_primera_instancia_sube_al_teac (o : OrganoEA) (h : o = .tear ∨ o = .teal) :
    conoceTEACEnSegundaInstancia o .primera ∧ ¬ conoceTEACEnSegundaInstancia o .unica := by
  rcases h with rfl | rfl <;> decide

/-- [LGT 229.1.a)] Un acto de un órgano central lo resuelve el TEAC en única instancia, cualquiera
que sea su cuantía. -/
theorem el_teac_conoce_de_los_actos_centrales (k : Competencia) (c : Criterios)
    (h : k.autor.esCentralOSuperior = true) :
    organoCompetente k c = .teac ∧ instanciaCompetente k c = .unica := by
  have hteac : organoCompetente k c = .teac := by
    unfold organoCompetente
    rw [ite_eq_left (by simp [h])]
  refine ⟨hteac, ?_⟩
  unfold instanciaCompetente
  rw [ite_eq_left hteac]

/-- [LGT 229.1.a), 2.º párrafo] Basta con que deba oírse al Consejo de Estado para que conozca el
TEAC, aunque el acto sea de un órgano periférico. -/
theorem el_consejo_de_estado_atrae_al_teac (k : Competencia) (c : Criterios)
    (h : k.oidoConsejoDeEstado = true) : organoCompetente k c = .teac := by
  unfold organoCompetente
  rw [ite_eq_left (by simp [h])]

/-- [LGT 229.5] En las reclamaciones contra actuaciones de particulares, si el domicilio fiscal está
fuera de España conoce el TEAC cualquiera que sea la cuantía. -/
theorem el_domicilio_fuera_de_espana_atrae_al_teac (k : Competencia) (c : Criterios)
    (hconsejo : k.oidoConsejoDeEstado = false) (hcentral : k.autor.esCentralOSuperior = false)
    (hpar : k.esActuacionDeParticular = true) (h : k.domicilioFueraDeEspana = true) :
    organoCompetente k c = .teac := by
  unfold organoCompetente
  rw [ite_eq_right (by simp [hconsejo, hcentral]), ite_eq_left (by simp [hpar, h])]

/-- [LGT 229.5] El domicilio fiscal fuera de España no desplaza la competencia cuando no se reclama
contra una actuación de un particular: aquí el acto es de un órgano periférico y conoce el tribunal
regional, no el TEAC. -/
example :
    organoCompetente
        { autor := .organoPerifericoDeLaAGE, domicilioFueraDeEspana := true,
          esActuacionDeParticular := false } =
      .tear := by
  decide

/-- [LGT 229.5] Contra una actuación de un particular con domicilio fiscal fuera de España conoce el
TEAC, cualquiera que sea la cuantía. -/
example :
    organoCompetente
        { autor := .organoPerifericoDeLaAGE, domicilioFueraDeEspana := true,
          esActuacionDeParticular := true, cuantia := 100, umbralReglamentario := 600000 } =
      .teac := by
  decide

/-- [LGT 229.1.b)] La interposición directa ante el TEAC de una reclamación contra un acto de órgano
periférico le atribuye su conocimiento en única instancia. -/
theorem la_interposicion_directa_atrae_al_teac (k : Competencia) (c : Criterios)
    (hconsejo : k.oidoConsejoDeEstado = false) (hcentral : k.autor.esCentralOSuperior = false)
    (hdom : k.domicilioFueraDeEspana = false) (hperi : k.autor.esPerifericoDelEstado = true)
    (hdirecta : k.interpuestaAnteElTEAC = true) : organoCompetente k c = .teac := by
  unfold organoCompetente
  rw [ite_eq_right (by simp [hconsejo, hcentral]), ite_eq_right (by simp [hdom]),
    ite_eq_left (by simp [hperi, hdirecta])]

/-- [LGT 229.2.a)] Por debajo del umbral reglamentario, el tribunal regional conoce en única
instancia. -/
theorem el_tribunal_regional_conoce_en_unica_instancia (k : Competencia) (c : Criterios)
    (hconsejo : k.oidoConsejoDeEstado = false) (hcentral : k.autor.esCentralOSuperior = false)
    (hdom : k.domicilioFueraDeEspana = false) (hdirecta : k.interpuestaAnteElTEAC = false)
    (haut : k.autor.esAutonomicoNoSuperior = false)
    (hcuantia : k.cuantia ≤ k.umbralReglamentario) :
    organoCompetente k c = tribunalTerritorial k ∧ instanciaCompetente k c = .unica := by
  have htri : organoCompetente k c = tribunalTerritorial k := by
    unfold organoCompetente
    rw [ite_eq_right (by simp [hconsejo, hcentral]), ite_eq_right (by simp [hdom]),
      ite_eq_right (by simp [hdirecta]), ite_eq_right (by simp [haut])]
  refine ⟨htri, ?_⟩
  unfold instanciaCompetente
  rw [ite_eq_right (by rw [htri]; exact tribunalTerritorial_no_es_el_teac k), ite_eq_left hcuantia]

/-- [LGT 229.2.b)] Por encima del umbral reglamentario, el tribunal regional conoce en primera
instancia, de modo que su resolución es susceptible de alzada ordinaria ante el TEAC. -/
theorem el_tribunal_regional_conoce_en_primera_instancia (k : Competencia) (c : Criterios)
    (hconsejo : k.oidoConsejoDeEstado = false) (hcentral : k.autor.esCentralOSuperior = false)
    (hdom : k.domicilioFueraDeEspana = false) (hdirecta : k.interpuestaAnteElTEAC = false)
    (haut : k.autor.esAutonomicoNoSuperior = false)
    (hcuantia : ¬ k.cuantia ≤ k.umbralReglamentario) :
    organoCompetente k c = tribunalTerritorial k ∧ instanciaCompetente k c = .primera := by
  have htri : organoCompetente k c = tribunalTerritorial k := by
    unfold organoCompetente
    rw [ite_eq_right (by simp [hconsejo, hcentral]), ite_eq_right (by simp [hdom]),
      ite_eq_right (by simp [hdirecta]), ite_eq_right (by simp [haut])]
  refine ⟨htri, ?_⟩
  unfold instanciaCompetente
  rw [ite_eq_right (by rw [htri]; exact tribunalTerritorial_no_es_el_teac k), ite_eq_right hcuantia]

/-! ### Unificación de criterio de oficio ([LGT 229.1.d)]) -/

/-- [LGT 229.1.d)] Vías de la labor unificadora de criterio del TEAC. -/
inductive ViaDeUnificacion where
  /-- [LGT 229.1.d), 1.º párrafo] Recurso extraordinario de alzada para la unificación de criterio del
  art. 242. -/
  | recursoExtraordinarioDeAlzada
  /-- [LGT 229.1.d), 2.º párrafo] Resolución de unificación de criterio promovida de oficio. -/
  | resolucionPromovidaDeOficio
  deriving Repr, DecidableEq

/-- [LGT 229.1.d), 2.º párrafo] Efecto de la resolución de unificación de criterio: «tendrá los
mismos efectos que la resolución del recurso regulado en el artículo 242», que fija la doctrina
aplicable y vincula ([LGT 242.4]). -/
inductive EfectoDeLaUnificacion where
  /-- Fija doctrina vinculante y respeta la situación jurídica particular ([LGT 242.3], [LGT 242.4]).
  -/
  | fijaDoctrinaVinculante
  /-- No produce efecto alguno. -/
  | sinEfecto
  deriving Repr, DecidableEq

/-- [LGT 229.1.d)] Efecto de cada vía de unificación: las dos fijan doctrina vinculante. -/
def efectoDeLaVia : ViaDeUnificacion → EfectoDeLaUnificacion
  | .recursoExtraordinarioDeAlzada => .fijaDoctrinaVinculante
  | .resolucionPromovidaDeOficio => .fijaDoctrinaVinculante

/-- [LGT 229.1.d)] La resolución promovida de oficio tiene los mismos efectos que la del recurso del
art. 242. -/
theorem la_resolucion_de_oficio_tiene_los_mismos_efectos :
    efectoDeLaVia .resolucionPromovidaDeOficio = efectoDeLaVia .recursoExtraordinarioDeAlzada := rfl

/-- [LGT 229.1.d), 2.º párrafo] Quién puede promover la resolución de unificación de criterio. -/
inductive PromotorDeUnificacion where
  /-- El Presidente del TEAC. -/
  | presidenteDelTEAC
  /-- La Vocalía Coordinadora del TEAC. -/
  | vocaliaCoordinadoraDelTEAC
  /-- Cualquiera de los Vocales del TEAC. -/
  | vocalDelTEAC
  /-- Los Presidentes de los tribunales económico-administrativos regionales o locales. -/
  | presidenteDeTribunalTerritorial
  deriving Repr, DecidableEq

/-- [LGT 229.1.d), 2.º párrafo] La promoción de oficio por el Presidente o la Vocalía Coordinadora
requiere iniciativa propia o propuesta de un Vocal del TEAC o de un Presidente de tribunal regional o
local, y que existan resoluciones con criterios distintos o de especial trascendencia. -/
structure PromocionDeOficio where
  /-- Quién promueve. -/
  promotor : PromotorDeUnificacion := .presidenteDelTEAC
  /-- ¿Por iniciativa propia del Presidente o de la Vocalía Coordinadora? -/
  iniciativaPropia : Bool := true
  /-- ¿A propuesta de cualquiera de los Vocales del TEAC o de los Presidentes de los tribunales
  regionales o locales? -/
  propuestaDeVocalODepresidenteDeTribunal : Bool := false
  /-- ¿Hay resoluciones de tribunales regionales o locales que apliquen criterios distintos? -/
  criteriosDistintos : Bool := false
  /-- ¿Revisten especial trascendencia? -/
  especialTrascendencia : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 229.1.d), 2.º párrafo] ¿Procede promover la resolución de unificación de criterio? -/
def PromocionDeOficio.procede (p : PromocionDeOficio) : Prop :=
  (p.promotor = .presidenteDelTEAC ∨ p.promotor = .vocaliaCoordinadoraDelTEAC) ∧
    (p.iniciativaPropia = true ∨ p.propuestaDeVocalODepresidenteDeTribunal = true) ∧
    (p.criteriosDistintos = true ∨ p.especialTrascendencia = true)

instance (p : PromocionDeOficio) : Decidable p.procede := by
  unfold PromocionDeOficio.procede; infer_instance

/-- [LGT 229.1.d), 2.º párrafo] El Presidente del TEAC puede promover de oficio la unificación cuando
hay criterios distintos. -/
example : ({ criteriosDistintos := true } : PromocionDeOficio).procede := by decide

/-- [LGT 229.1.d), 2.º párrafo] Un Vocal del TEAC no puede promover por sí mismo: su intervención es
a propuesta del Presidente o de la Vocalía Coordinadora. -/
example :
    ¬ ({ promotor := .vocalDelTEAC, iniciativaPropia := true,
         criteriosDistintos := true } : PromocionDeOficio).procede := by
  decide

/-- [LGT 229.1.d), 2.º párrafo] Sin criterios distintos ni especial trascendencia no hay promoción. -/
example : ¬ ({ } : PromocionDeOficio).procede := by decide

/-- [LGT 229.1.d), 2.º párrafo] Trámite de alegaciones por un mes antes de la resolución de
unificación de criterio. -/
def plazoAlegacionesUnificacionDeCriterio : Plazo := .meses 1

/-- [LGT 229.1.d), 2.º párrafo] Las alegaciones presentadas a los veintinueve días están en plazo; a
los treinta y uno, no. -/
example : DentroDelPlazo plazoAlegacionesUnificacionDeCriterio 29 := by decide
example : ¬ DentroDelPlazo plazoAlegacionesUnificacionDeCriterio 31 := by decide

/-- [LGT 229.1.d), 2.º párrafo] Destinatarios del trámite de alegaciones de la resolución de
unificación de criterio. -/
inductive DestinatarioDeAlegaciones where
  /-- Los Directores Generales del Ministerio. -/
  | directorGeneralDelMinisterio
  /-- Los Directores de Departamento de la Agencia Estatal de Administración Tributaria. -/
  | directorDeDepartamentoDeLaAgencia
  /-- Los órganos equivalentes o asimilados de las Comunidades Autónomas y Ciudades con Estatuto de
  Autonomía. -/
  | organoEquivalenteDeComunidadOCiudad
  deriving Repr, DecidableEq

/-- [LGT 229.1.d), 2.º párrafo] Los tres destinatarios del trámite de alegaciones. -/
def destinatariosDeAlegaciones : List DestinatarioDeAlegaciones :=
  [.directorGeneralDelMinisterio, .directorDeDepartamentoDeLaAgencia,
    .organoEquivalenteDeComunidadOCiudad]

/-- [LGT 229.1.d), 2.º párrafo] El trámite de alegaciones se da a los tres destinatarios que la ley
enumera. -/
theorem son_tres_los_destinatarios : destinatariosDeAlegaciones.length = 3 := by decide

/-! ### Restantes competencias del TEAC y de los tribunales ([LGT 229.1.e)], [LGT 229.1.f)],
[LGT 229.2.c)], [LGT 229.3], [LGT 229.4.c)], [LGT 229.6]) -/

/-- [LGT 229.1.e)] [LGT 244.4] El TEAC conoce de los recursos extraordinarios de revisión. -/
def organoCompetenteDeLaRevision : OrganoEA := .teac

/-- [LGT 229.1.f)] [LGT 229.2.c)] [LGT 229.4.c)] La rectificación de los errores de sus propias
resoluciones corresponde al mismo órgano que las dictó, de acuerdo con el art. 220. -/
def organoCompetenteDeLaRectificacion (o : OrganoEA) : OrganoEA := o

/-- [LGT 229.1.f)] [LGT 229.2.c)] La rectificación de errores no cambia de órgano: el TEAR rectifica
los suyos y el TEAC los suyos, aunque para la reclamación fuera competente otro. -/
theorem la_rectificacion_no_cambia_de_organo (o : OrganoEA) :
    organoCompetenteDeLaRectificacion o = o := rfl

/-- [LGT 229.2.c)] Un acuerdo del TEAC no le atribuye la rectificación de un error del TEAR. -/
example : organoCompetenteDeLaRectificacion .tear = .tear := by decide

/-- [LGT 229.3] El Presidente de un tribunal regional promueve la fijación de criterio cuando una Sala
desconcentrada no se adecua a los criterios del Tribunal, dicta resoluciones contrarias a las de otra
Sala desconcentrada del mismo Tribunal o sus resoluciones revisten especial trascendencia. -/
structure FijacionDeCriterio where
  /-- ¿La Sala desconcentrada se aparta de los criterios del Tribunal? -/
  criterioDistintoDelTribunal : Bool := false
  /-- ¿Sus resoluciones son contrarias a las de otra Sala desconcentrada del mismo Tribunal? -/
  contrarioAOtraSalaDesconcentrada : Bool := false
  /-- ¿Revisten especial trascendencia? -/
  especialTrascendencia : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 229.3] ¿Procede la fijación de criterio por el Pleno o por una Sala convocada a tal fin? -/
def FijacionDeCriterio.procede (f : FijacionDeCriterio) : Prop :=
  f.criterioDistintoDelTribunal = true ∨ f.contrarioAOtraSalaDesconcentrada = true ∨
    f.especialTrascendencia = true

instance (f : FijacionDeCriterio) : Decidable f.procede := by
  unfold FijacionDeCriterio.procede; infer_instance

/-- [LGT 229.3] Los criterios fijados vinculan a las Salas y a los órganos unipersonales del
correspondiente Tribunal. -/
inductive DestinatarioDelCriterio where
  /-- Una Sala del tribunal. -/
  | sala
  /-- Un órgano unipersonal del tribunal. -/
  | organoUnipersonal
  /-- Un tribunal distinto. -/
  | otroTribunal
  deriving Repr, DecidableEq

/-- [LGT 229.3] Los criterios del art. 229.3 vinculan a las Salas y a los órganos unipersonales del
mismo Tribunal, no a los demás tribunales (para eso está el art. 242). -/
def DestinatarioDelCriterio.vinculado : DestinatarioDelCriterio → Bool
  | .sala => true
  | .organoUnipersonal => true
  | .otroTribunal => false

/-- [LGT 229.3] La resolución de fijación de criterio no afecta a la situación jurídica particular
derivada de las resoluciones previas: solo vincula hacia delante. -/
def afectaAResolucionesPrevias : Bool := false

/-- [LGT 229.3] Contra la resolución de fijación de criterio se puede interponer el recurso
extraordinario de alzada para la unificación de criterio del art. 242. -/
def recursoContraLaFijacionDeCriterio : ClaseRecurso :=
  .extraordinarioDeAlzadaParaUnificacionDeCriterio

/-- [LGT 229.3] La fijación de criterio se combate con el recurso del art. 242. -/
theorem la_fijacion_de_criterio_se_recurre_en_unificacion :
    recursoContraLaFijacionDeCriterio = .extraordinarioDeAlzadaParaUnificacionDeCriterio := rfl

/-- [LGT 229.3] Un criterio fijado por el Pleno no vincula a otro tribunal, y sí a las Salas del
propio. -/
theorem el_criterio_vincula_dentro_del_tribunal :
    DestinatarioDelCriterio.vinculado .sala = true ∧
      DestinatarioDelCriterio.vinculado .organoUnipersonal = true ∧
        DestinatarioDelCriterio.vinculado .otroTribunal = false := by
  decide

/-- [LGT 229.3] La fijación de criterio procede si se da cualquiera de los tres supuestos. -/
theorem la_fijacion_exige_un_supuesto (f : FijacionDeCriterio)
    (h : f.criterioDistintoDelTribunal = false) (h2 : f.contrarioAOtraSalaDesconcentrada = false)
    (h3 : f.especialTrascendencia = false) : ¬ f.procede := by
  unfold FijacionDeCriterio.procede
  simp [h, h2, h3]

/-- [LGT 229.6] Cabe interponer la reclamación directamente ante el TEAC cuando su resolución sea
susceptible de recurso de alzada ordinario, esto es, cuando se tramite en primera instancia. -/
def cabeInterposicionDirecta (k : Competencia) (c : Criterios := {}) : Prop :=
  instanciaCompetente k c = .primera

instance (k : Competencia) (c : Criterios) : Decidable (cabeInterposicionDirecta k c) := by
  unfold cabeInterposicionDirecta; infer_instance

/-- [LGT 229.6] Con cuantía superior al umbral, la reclamación puede presentarse directamente ante el
TEAC. -/
example :
    cabeInterposicionDirecta
      { autor := .organoPerifericoDeLaAGE, cuantia := 900000, umbralReglamentario := 600000 } := by
  decide

/-- [LGT 229.6] En única instancia no hay interposición directa: no habría alzada ordinaria. -/
example :
    ¬ cabeInterposicionDirecta
      { autor := .organoPerifericoDeLaAGE, cuantia := 100000, umbralReglamentario := 600000 } := by
  decide

/-- [LGT 229.6] La tramitación de la reclamación presentada directamente ante el TEAC corresponde a la
Secretaría del tribunal regional o local, salvo que el interesado solicite que la puesta de manifiesto
tenga lugar ante el TEAC. -/
def tramitacionDeLaInterposicionDirecta (solicitaPuestaDeManifiestoAnteElTEAC : Bool) : OrganoEA :=
  if solicitaPuestaDeManifiestoAnteElTEAC then .teac else .tear

/-- [LGT 229.6] Sin solicitud del interesado, la tramitación sigue en la Secretaría del tribunal
regional aunque resuelva el TEAC. -/
example : tramitacionDeLaInterposicionDirecta false = .tear := by decide

/-- [LGT 229.6] Con solicitud, la puesta de manifiesto tiene lugar ante el TEAC. -/
example : tramitacionDeLaInterposicionDirecta true = .teac := by decide

/-- [LGT 229.6] El traslado de la puesta de manifiesto al TEAC solo se produce a petición del
interesado. -/
theorem la_tramitacion_sigue_en_el_tribunal_salvo_peticion :
    tramitacionDeLaInterposicionDirecta false = .tear ∧
      tramitacionDeLaInterposicionDirecta true = .teac := by
  decide

/-! ## Acumulación de reclamaciones (art. 230) -/

/-- [LGT 230.1] Supuestos de acumulación obligatoria. -/
inductive SupuestoDeAcumulacion where
  /-- [LGT 230.1.a)] Reclamaciones de un mismo interesado relativas al mismo tributo que derivan de un
  mismo procedimiento. -/
  | mismoInteresadoMismoTributoYProcedimiento
  /-- [LGT 230.1.b)] Reclamaciones de varios interesados relativas al mismo tributo que derivan de un
  mismo expediente, plantean idénticas cuestiones y deben resolverlas el mismo órgano. -/
  | variosInteresadosMismoExpediente
  /-- [LGT 230.1.c)] Reclamaciones de varios interesados contra un mismo acto o una misma actuación de
  particulares. -/
  | variosInteresadosMismoActo
  /-- [LGT 230.1.d)] Reclamación contra una sanción y contra la deuda de la que deriva. -/
  | sancionYDeudaDerivada
  deriving Repr, DecidableEq

/-- [LGT 230.1] Hechos de dos reclamaciones que se plantean acumular. -/
structure ParDeReclamaciones where
  /-- ¿Las interpone el mismo interesado? -/
  mismoInteresado : Bool := false
  /-- ¿Se refieren al mismo tributo? -/
  mismoTributo : Bool := false
  /-- ¿Derivan de un mismo procedimiento? -/
  mismoProcedimiento : Bool := false
  /-- ¿Las interponen varios interesados? -/
  variosInteresados : Bool := false
  /-- ¿Derivan de un mismo expediente? -/
  mismoExpediente : Bool := false
  /-- ¿Plantean idénticas cuestiones? -/
  identicasCuestiones : Bool := false
  /-- ¿Debe resolverlas el mismo órgano económico-administrativo? -/
  mismoOrgano : Bool := false
  /-- ¿Se reclama contra un mismo acto administrativo? -/
  mismoActo : Bool := false
  /-- ¿Se reclama contra una misma actuación tributaria de los particulares? -/
  mismaActuacionDeParticular : Bool := false
  /-- ¿Se reclama contra una sanción y contra la deuda de la que deriva? -/
  sancionYDeuda : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 230.1.a)] Acumulación de las reclamaciones de un mismo interesado relativas al mismo tributo
que deriven de un mismo procedimiento. -/
def ParDeReclamaciones.letraA (p : ParDeReclamaciones) : Prop :=
  p.mismoInteresado = true ∧ p.mismoTributo = true ∧ p.mismoProcedimiento = true

instance (p : ParDeReclamaciones) : Decidable p.letraA := by
  unfold ParDeReclamaciones.letraA; infer_instance

/-- [LGT 230.1.b)] Acumulación de las reclamaciones de varios interesados relativas al mismo tributo
que deriven de un mismo expediente, planteen idénticas cuestiones y deban resolverlas el mismo
órgano. -/
def ParDeReclamaciones.letraB (p : ParDeReclamaciones) : Prop :=
  p.variosInteresados = true ∧ p.mismoTributo = true ∧ p.mismoExpediente = true ∧
    p.identicasCuestiones = true ∧ p.mismoOrgano = true

instance (p : ParDeReclamaciones) : Decidable p.letraB := by
  unfold ParDeReclamaciones.letraB; infer_instance

/-- [LGT 230.1.c)] Acumulación de las reclamaciones de varios interesados contra un mismo acto
administrativo o una misma actuación tributaria de los particulares. -/
def ParDeReclamaciones.letraC (p : ParDeReclamaciones) : Prop :=
  p.variosInteresados = true ∧ (p.mismoActo = true ∨ p.mismaActuacionDeParticular = true)

instance (p : ParDeReclamaciones) : Decidable p.letraC := by
  unfold ParDeReclamaciones.letraC; infer_instance

/-- [LGT 230.1.d)] Acumulación de la reclamación contra una sanción a la deuda tributaria de la que
deriva. -/
def ParDeReclamaciones.letraD (p : ParDeReclamaciones) : Prop :=
  p.sancionYDeuda = true

instance (p : ParDeReclamaciones) : Decidable p.letraD := by
  unfold ParDeReclamaciones.letraD; infer_instance

/-- [LGT 230.1] La acumulación es obligatoria en los cuatro supuestos del apartado 1. -/
def ParDeReclamaciones.acumulacionObligatoria (p : ParDeReclamaciones) : Prop :=
  p.letraA ∨ p.letraB ∨ p.letraC ∨ p.letraD

instance (p : ParDeReclamaciones) : Decidable p.acumulacionObligatoria := by
  unfold ParDeReclamaciones.acumulacionObligatoria; infer_instance

/-- [LGT 230.1.a)] Dos reclamaciones del mismo interesado por el mismo tributo y procedimiento se
acumulan. -/
example :
    ({ mismoInteresado := true, mismoTributo := true,
       mismoProcedimiento := true } : ParDeReclamaciones).acumulacionObligatoria := by
  decide

/-- [LGT 230.1.b)] Faltando las idénticas cuestiones, la letra b) no obliga a acumular. -/
example :
    ¬ ({ variosInteresados := true, mismoTributo := true, mismoExpediente := true,
         identicasCuestiones := false, mismoOrgano := true } : ParDeReclamaciones).acumulacionObligatoria := by
  decide

/-- [LGT 230.1.d)] La sanción se acumula a la reclamación de la deuda de la que deriva. -/
example : ({ sancionYDeuda := true } : ParDeReclamaciones).letraD := by decide

/-- [LGT 230.1] Ningún supuesto de acumulación obligatoria se cumple con dos reclamaciones que solo
coinciden en el tributo. -/
theorem la_coincidencia_de_tributo_no_basta :
    ¬ ({ mismoTributo := true } : ParDeReclamaciones).acumulacionObligatoria := by
  decide

/-- [LGT 230.1.d)] La acumulación de la sanción con la deuda exige que exista la reclamación contra la
deuda: sin ella, la letra d) no se activa. -/
theorem la_sancion_sola_no_se_acumula :
    ¬ ({ sancionYDeuda := false } : ParDeReclamaciones).letraD := by
  decide

/-- [LGT 230.2] Acumulación facultativa fuera de los supuestos del apartado 1: exige conexión entre
las reclamaciones y, si son de distintos reclamantes y no la han solicitado ellos, un plazo previo de
cinco días para manifestar lo que estimen conveniente. -/
structure AcumulacionFacultativa where
  /-- ¿Existe conexión entre las reclamaciones? -/
  conexion : Bool := false
  /-- ¿Son de distintos reclamantes? -/
  distintosReclamantes : Bool := false
  /-- ¿La han solicitado los propios reclamantes? -/
  solicitadaPorLosReclamantes : Bool := false
  /-- ¿Se les ha concedido el plazo de cinco días del art. 230.2? -/
  plazoDeCincoDiasConcedido : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 230.2] ¿Procede la acumulación facultativa? -/
def AcumulacionFacultativa.procede (a : AcumulacionFacultativa) : Prop :=
  a.conexion = true ∧
    (a.distintosReclamantes = false ∨ a.solicitadaPorLosReclamantes = true ∨
      a.plazoDeCincoDiasConcedido = true)

instance (a : AcumulacionFacultativa) : Decidable a.procede := by
  unfold AcumulacionFacultativa.procede; infer_instance

/-- [LGT 230.2] Plazo de cinco días para que los distintos reclamantes se manifiesten sobre la
procedencia de la acumulación. -/
def plazoDeAudienciaDeLaAcumulacion : Plazo := .dias 5

/-- [LGT 230.2] Cinco días basta y seis no. -/
example : DentroDelPlazo plazoDeAudienciaDeLaAcumulacion 5 := by decide
example : ¬ DentroDelPlazo plazoDeAudienciaDeLaAcumulacion 6 := by decide

/-- [LGT 230.2] Con conexión y un solo reclamante, la acumulación facultativa procede sin audiencia. -/
example : ({ conexion := true } : AcumulacionFacultativa).procede := by decide

/-- [LGT 230.2] Con distintos reclamantes que no la solicitan, hace falta el plazo de cinco días. -/
example :
    ¬ ({ conexion := true, distintosReclamantes := true,
         plazoDeCincoDiasConcedido := false } : AcumulacionFacultativa).procede := by
  decide

/-- [LGT 230.3] El acuerdo de acumulación y el que la deja sin efecto son actos de trámite no
recurribles. -/
inductive ClaseDeAcuerdo where
  /-- Acuerdo de acumulación. -/
  | acumulacion
  /-- Acuerdo que deja sin efecto una acumulación. -/
  | dejarSinEfectoLaAcumulacion
  /-- Resolución que termina la reclamación. -/
  | resolucionDeLaReclamacion
  deriving Repr, DecidableEq

/-- [LGT 230.3] Los acuerdos sobre acumulación no son recurribles; la resolución que termina la
reclamación, sí. -/
def ClaseDeAcuerdo.recurrible : ClaseDeAcuerdo → Bool
  | .acumulacion => false
  | .dejarSinEfectoLaAcumulacion => false
  | .resolucionDeLaReclamacion => true

/-- [LGT 230.3] El acuerdo de acumulación no se recurre: se discute en el recurso contra la
resolución. -/
example : ¬ ClaseDeAcuerdo.recurrible .acumulacion = true := by decide

/-- [LGT 230.3] Solo la resolución que termina la reclamación es recurrible. -/
theorem solo_la_resolucion_es_recurrible :
    ClaseDeAcuerdo.recurrible .resolucionDeLaReclamacion = true ∧
      ClaseDeAcuerdo.recurrible .acumulacion = false := by
  decide

/-- [LGT 230.4] La acumulación altera la competencia para resolver solo en los supuestos de las
letras a), c) y d) del apartado 1. -/
def SupuestoDeAcumulacion.alteraLaCompetencia : SupuestoDeAcumulacion → Bool
  | .mismoInteresadoMismoTributoYProcedimiento => true
  | .variosInteresadosMismoExpediente => false
  | .variosInteresadosMismoActo => true
  | .sancionYDeudaDerivada => true

/-- [LGT 230.4] Órgano competente para resolver las reclamaciones acumuladas: si el TEAC lo era para
una de ellas, lo es para todas; si no, en las letras a) y c) el de la reclamación interpuesta primero
y, en la letra d), el de la reclamación contra la deuda. -/
def organoDeLaAcumulacion (elTEACEsCompetenteParaUna : Bool) (supuesto : SupuestoDeAcumulacion)
    (organoDeLaPrimera : OrganoEA) (organoDeLaDeuda : OrganoEA) : OrganoEA :=
  if elTEACEsCompetenteParaUna then .teac
  else if supuesto.alteraLaCompetencia then
    (match supuesto with
      | .sancionYDeudaDerivada => organoDeLaDeuda
      | _ => organoDeLaPrimera)
  else organoDeLaPrimera

/-- [LGT 230.4] Si el TEAC es competente para una de las reclamaciones acumuladas, lo es para
todas. -/
theorem el_teac_absorbe_las_acumuladas (supuesto : SupuestoDeAcumulacion) (primera deuda : OrganoEA) :
    organoDeLaAcumulacion true supuesto primera deuda = .teac := by
  unfold organoDeLaAcumulacion
  rw [ite_eq_left rfl]

/-- [LGT 230.4.d)] La sanción acumulada a la deuda la resuelve el órgano competente sobre la deuda. -/
theorem la_sancion_se_resuelve_por_el_organo_de_la_deuda (primera deuda : OrganoEA) :
    organoDeLaAcumulacion false .sancionYDeudaDerivada primera deuda = deuda := by
  unfold organoDeLaAcumulacion SupuestoDeAcumulacion.alteraLaCompetencia
  simp

/-- [LGT 230.4] En la letra a) la competencia pasa al órgano de la reclamación interpuesta primero. -/
theorem la_letra_a_sigue_al_organo_de_la_primera (primera deuda : OrganoEA) :
    organoDeLaAcumulacion false .mismoInteresadoMismoTributoYProcedimiento primera deuda = primera := by
  unfold organoDeLaAcumulacion SupuestoDeAcumulacion.alteraLaCompetencia
  simp

/-- [LGT 230.4] En la letra b) la acumulación no altera la competencia: cada reclamación sigue donde
estaba. -/
theorem la_letra_b_no_altera_la_competencia (primera deuda : OrganoEA) :
    SupuestoDeAcumulacion.alteraLaCompetencia .variosInteresadosMismoExpediente = false ∧
      organoDeLaAcumulacion false .variosInteresadosMismoExpediente primera deuda = primera := by
  refine ⟨rfl, ?_⟩
  unfold organoDeLaAcumulacion SupuestoDeAcumulacion.alteraLaCompetencia
  simp

/-! ## Funcionamiento de los tribunales (art. 231) -/

/-- [LGT 231.1] Formas de funcionamiento de los tribunales económico-administrativos. -/
inductive Formacion where
  /-- En Pleno. -/
  | pleno
  /-- En Salas. -/
  | sala
  /-- De forma unipersonal. -/
  | unipersonal
  deriving Repr, DecidableEq

/-- [LGT 231.1] Las tres formas de funcionamiento del art. 231.1. -/
def formaciones : List Formacion := [.pleno, .sala, .unipersonal]

/-- [LGT 231.1] Son tres: Pleno, Salas y unipersonal. -/
theorem son_tres_formaciones : formaciones.length = 3 := by decide

/-- [LGT 231.2] [LGT 231.3] Composición de un órgano colegiado: Presidente, Vocales y Secretario. -/
structure Composicion where
  /-- Número de Presidentes. -/
  presidente : Nat := 1
  /-- Número de Vocales. -/
  vocales : Nat := 0
  /-- Número de Secretarios. -/
  secretario : Nat := 1
  deriving Repr, DecidableEq

/-- [LGT 231.2] El Pleno está formado por el Presidente, los Vocales y el Secretario: exige Presidente
y Secretario. -/
def Composicion.plenoValido (c : Composicion) : Prop :=
  c.presidente = 1 ∧ c.secretario = 1

instance (c : Composicion) : Decidable c.plenoValido := by
  unfold Composicion.plenoValido; infer_instance

/-- [LGT 231.3] Las Salas están formadas por el Presidente, un Vocal al menos y el Secretario. -/
def Composicion.salaValida (c : Composicion) : Prop :=
  c.presidente = 1 ∧ 1 ≤ c.vocales ∧ c.secretario = 1

instance (c : Composicion) : Decidable c.salaValida := by
  unfold Composicion.salaValida; infer_instance

/-- [LGT 231.2] Un Pleno con Presidente y Secretario es válido aunque no se fije el número de Vocales:
la ley no lo determina. -/
example : ({ vocales := 7 } : Composicion).plenoValido := by decide

/-- [LGT 231.3] Una Sala sin ningún Vocal no es válida. -/
example : ¬ ({ vocales := 0 } : Composicion).salaValida := by decide

/-- [LGT 231.3] Una Sala con un Vocal es válida. -/
example : ({ vocales := 1 } : Composicion).salaValida := by decide

/-- [LGT 231.2] [LGT 231.3] Sin Secretario no hay ni Pleno ni Sala. -/
theorem sin_secretario_no_hay_organo_colegiado (c : Composicion) (h : c.secretario = 0) :
    ¬ c.plenoValido ∧ ¬ c.salaValida := by
  constructor
  · unfold Composicion.plenoValido; simp [h]
  · unfold Composicion.salaValida; simp [h]

/-- [LGT 231.3] El Pleno admite cero Vocales y la Sala no: la Sala exige al menos uno. -/
theorem la_sala_exige_un_vocal_mas_que_el_pleno :
    ({ vocales := 0 } : Composicion).plenoValido ∧ ¬ ({ vocales := 0 } : Composicion).salaValida := by
  decide

/-- [LGT 231.4] Quién puede actuar de forma unipersonal. -/
inductive QuienResuelve where
  /-- El Presidente del tribunal. -/
  | presidenteDelTribunal
  /-- Un Presidente de Sala. -/
  | presidenteDeSala
  /-- Cualquiera de los Vocales. -/
  | vocal
  /-- El Secretario. -/
  | secretario
  /-- Otros órganos unipersonales que se determinen reglamentariamente. -/
  | otroOrganoUnipersonalReglamentario
  deriving Repr, DecidableEq

/-- [LGT 231.4] Pueden actuar de forma unipersonal el Presidente, los Presidentes de Sala, cualquiera
de los Vocales, el Secretario y los demás órganos unipersonales reglamentarios. -/
def QuienResuelve.puedeActuarDeFormaUnipersonal : QuienResuelve → Bool
  | .presidenteDelTribunal => true
  | .presidenteDeSala => true
  | .vocal => true
  | .secretario => true
  | .otroOrganoUnipersonalReglamentario => true

/-- [LGT 231.3, 2.º párrafo] Solo un Vocal puede ser nombrado Presidente de Sala. -/
def QuienResuelve.puedeSerPresidenteDeSala : QuienResuelve → Bool
  | .presidenteDelTribunal => false
  | .presidenteDeSala => false
  | .vocal => true
  | .secretario => false
  | .otroOrganoUnipersonalReglamentario => false

/-- [LGT 231.4] El Vocal puede resolver por sí solo y, además, ser nombrado Presidente de Sala. -/
theorem el_vocal_puede_resolver_y_presidir :
    QuienResuelve.puedeActuarDeFormaUnipersonal .vocal = true ∧
      QuienResuelve.puedeSerPresidenteDeSala .vocal = true := by
  decide

/-- [LGT 231.3, 2.º párrafo] El Secretario puede resolver de forma unipersonal, pero no presidir una
Sala. -/
theorem el_secretario_no_preside_sala :
    QuienResuelve.puedeActuarDeFormaUnipersonal .secretario = true ∧
      QuienResuelve.puedeSerPresidenteDeSala .secretario = false := by
  decide

/-! ## Interesados (art. 232) -/

/-- [LGT 232.1] [LGT 232.2] Sujetos que pueden o no promover la reclamación económico-administrativa.
-/
inductive Sujeto where
  /-- [LGT 232.1.a)] Obligado tributario. -/
  | obligadoTributario
  /-- [LGT 232.1.a)] Sujeto infractor. -/
  | sujetoInfractor
  /-- [LGT 232.1.b)] Cualquier otra persona cuyos intereses legítimos resulten afectados. -/
  | titularDeInteresesLegitimos
  /-- [LGT 232.2.a)] Funcionario o empleado público. -/
  | funcionarioOEmpleadoPublico
  /-- [LGT 232.2.b)] Particular que obra por delegación de la Administración o como agente o
  mandatario de ella. -/
  | particularPorDelegacionOComoAgente
  /-- [LGT 232.2.c)] Denunciante. -/
  | denunciante
  /-- [LGT 232.2.d)] Quien asume obligaciones tributarias en virtud de pacto o contrato. -/
  | obligadoPorPactoOContrato
  /-- [LGT 232.2.e)] Organismo u órgano que dictó el acto impugnado. -/
  | organoQueDictoElActo
  deriving Repr, DecidableEq

/-- [LGT 232] Legitimación para promover la reclamación: el sujeto y, para los funcionarios, el hecho
de que se vulnere un derecho suyo o resulten afectados sus intereses legítimos ([LGT 232.2.a)]). -/
structure Legitimacion where
  /-- Quién reclama. -/
  sujeto : Sujeto := .obligadoTributario
  /-- [LGT 232.2.a)] ¿Se vulnera inmediata y directamente un derecho reconocido en particular al
  funcionario o resultan afectados sus intereses legítimos? -/
  derechoPropioAfectado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 232.1] [LGT 232.2] ¿Está legitimado el sujeto? Lo están los obligados tributarios, los
sujetos infractores y cualquier titular de intereses legítimos afectados ([LGT 232.1.a)] y
[LGT 232.1.b)]); no lo están los funcionarios salvo que se vulnere un derecho propio o resulten
afectados sus intereses ([LGT 232.2.a)]), ni los particulares que obran por delegación
([LGT 232.2.b)]), los denunciantes ([LGT 232.2.c)]), los obligados por pacto o contrato
([LGT 232.2.d)]) ni el órgano que dictó el acto ([LGT 232.2.e)]). -/
def Legitimacion.legitimado (l : Legitimacion) : Prop :=
  l.sujeto = .obligadoTributario ∨ l.sujeto = .sujetoInfractor ∨
    l.sujeto = .titularDeInteresesLegitimos ∨
    (l.sujeto = .funcionarioOEmpleadoPublico ∧ l.derechoPropioAfectado = true)

instance (l : Legitimacion) : Decidable l.legitimado := by
  unfold Legitimacion.legitimado; infer_instance

/-- [LGT 232.1.a)] El obligado tributario está legitimado. -/
example : ({ sujeto := .obligadoTributario } : Legitimacion).legitimado := by decide

/-- [LGT 232.1.a)] El sujeto infractor está legitimado. -/
example : ({ sujeto := .sujetoInfractor } : Legitimacion).legitimado := by decide

/-- [LGT 232.2.c)] El denunciante no está legitimado. -/
example : ¬ ({ sujeto := .denunciante } : Legitimacion).legitimado := by decide

/-- [LGT 232.2.e)] El órgano que dictó el acto no está legitimado. -/
example : ¬ ({ sujeto := .organoQueDictoElActo } : Legitimacion).legitimado := by decide

/-- [LGT 232.2.d)] Quien asume la obligación por pacto o contrato no está legitimado. -/
example : ¬ ({ sujeto := .obligadoPorPactoOContrato } : Legitimacion).legitimado := by decide

/-- [LGT 232.2.a)] El funcionario no está legitimado por su sola condición. -/
example : ¬ ({ sujeto := .funcionarioOEmpleadoPublico } : Legitimacion).legitimado := by decide

/-- [LGT 232.2.a)] El funcionario sí lo está si se vulnera un derecho suyo o resultan afectados sus
intereses legítimos. -/
example :
    ({ sujeto := .funcionarioOEmpleadoPublico, derechoPropioAfectado := true } : Legitimacion).legitimado := by
  decide

/-- [LGT 232.2.a)] La condición de funcionario no legitima por sí sola: hace falta el derecho propio o
el interés afectado. -/
theorem el_funcionario_necesita_derecho_propio (l : Legitimacion)
    (h : l.sujeto = .funcionarioOEmpleadoPublico) (hd : l.derechoPropioAfectado = false) :
    ¬ l.legitimado := by
  unfold Legitimacion.legitimado
  simp [h, hd]

/-- [LGT 232.1.b)] Cualquier titular de intereses legítimos afectados está legitimado, sea o no
obligado tributario. -/
theorem el_titular_de_intereses_esta_legitimado (l : Legitimacion)
    (h : l.sujeto = .titularDeInteresesLegitimos) : l.legitimado := by
  unfold Legitimacion.legitimado
  simp [h]

/-- [LGT 232.2] Ninguna de las exclusiones de la letra b) a la e) alcanza al obligado tributario. -/
theorem las_exclusiones_no_alcanzan_al_obligado :
    ({ sujeto := .obligadoTributario, derechoPropioAfectado := false } : Legitimacion).legitimado ∧
      ¬ ({ sujeto := .particularPorDelegacionOComoAgente } : Legitimacion).legitimado := by
  decide

/-- [LGT 232.3] Comparecencia en el procedimiento ya iniciado de los titulares de derechos o intereses
legítimos que puedan resultar afectados. -/
structure Comparecencia where
  /-- ¿Es titular de derechos o intereses legítimos que puedan resultar afectados? -/
  titularDeDerechosOInteresesAfectados : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 232.3] Puede comparecer quien sea titular de derechos o intereses legítimos que puedan
resultar afectados por la resolución. -/
def Comparecencia.puedeComparecer (c : Comparecencia) : Prop :=
  c.titularDeDerechosOInteresesAfectados = true

instance (c : Comparecencia) : Decidable c.puedeComparecer := by
  unfold Comparecencia.puedeComparecer; infer_instance

/-- [LGT 232.3] La comparecencia no retrotrae la tramitación «en ningún caso». -/
def retrotraeLaTramitacionPorComparecencia : Bool := false

/-- [LGT 232.3] Quien no es titular de derechos o intereses afectados no puede comparecer. -/
example : ¬ ({ titularDeDerechosOInteresesAfectados := false } : Comparecencia).puedeComparecer := by
  decide

/-- [LGT 232.3] El titular de derechos o intereses afectados puede comparecer. -/
example : ({ titularDeDerechosOInteresesAfectados := true } : Comparecencia).puedeComparecer := by
  decide

/-- [LGT 232.3] La comparecencia nunca obliga a retrotraer lo tramitado. -/
theorem la_comparecencia_no_retrotrae : retrotraeLaTramitacionPorComparecencia = false := rfl

/-- [LGT 232.3, 2.º párrafo] Si durante la tramitación se advierte la existencia de otros titulares de
derechos o intereses legítimos que no han comparecido, se les notifica la existencia de la reclamación
para que formulen alegaciones. -/
def notificacionAOtrosTitulares (seAdviertenOtrosTitulares : Bool) : Prop :=
  seAdviertenOtrosTitulares = true

instance (b : Bool) : Decidable (notificacionAOtrosTitulares b) := by
  unfold notificacionAOtrosTitulares; infer_instance

/-- [LGT 232.4] Representación: el documento acreditativo acompaña al primer escrito que no aparece
firmado por el interesado, que no se cursa sin este requisito; la falta o insuficiencia del poder no
impide tener por presentado el escrito si se acompaña el poder, se subsanan los defectos o se ratifican
las actuaciones. -/
structure Representacion where
  /-- ¿El escrito aparece firmado por el interesado? -/
  firmadoPorElInteresado : Bool := false
  /-- ¿Se acompaña el poder o documento acreditativo? -/
  poderAcompanado : Bool := false
  /-- ¿Se subsanan los defectos del poder presentado? -/
  subsanaLosDefectos : Bool := false
  /-- ¿Se ratifican las actuaciones realizadas en su nombre sin poder suficiente? -/
  ratificaLasActuaciones : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 232.4] ¿Se cursa el escrito? Si no lo firma el interesado, hace falta el poder. -/
def Representacion.seCursa (r : Representacion) : Prop :=
  r.firmadoPorElInteresado = true ∨ r.poderAcompanado = true

instance (r : Representacion) : Decidable r.seCursa := by
  unfold Representacion.seCursa; infer_instance

/-- [LGT 232.4] ¿Se tiene por presentado el escrito? Basta con acompañar el poder, subsanar los
defectos o ratificar las actuaciones. -/
def Representacion.seTienePorPresentado (r : Representacion) : Prop :=
  r.firmadoPorElInteresado = true ∨ r.poderAcompanado = true ∨ r.subsanaLosDefectos = true ∨
    r.ratificaLasActuaciones = true

instance (r : Representacion) : Decidable r.seTienePorPresentado := by
  unfold Representacion.seTienePorPresentado; infer_instance

/-- [LGT 232.4] El escrito firmado por el interesado se cursa sin poder. -/
example : ({ firmadoPorElInteresado := true } : Representacion).seCursa := by decide

/-- [LGT 232.4] El escrito no firmado por el interesado no se cursa si no se acompaña el poder. -/
example : ¬ ({ firmadoPorElInteresado := false } : Representacion).seCursa := by decide

/-- [LGT 232.4] La falta de poder no impide tener por presentado el escrito si se ratifican las
actuaciones. -/
example :
    ({ firmadoPorElInteresado := false, ratificaLasActuaciones := true } : Representacion).seTienePorPresentado := by
  decide

/-- [LGT 232.4] Hay escritos que se tienen por presentados y no se cursan: los que ni están firmados
por el interesado ni llevan poder, pero ratifican las actuaciones. -/
theorem se_puede_tener_por_presentado_sin_cursarse :
    ({ ratificaLasActuaciones := true } : Representacion).seTienePorPresentado ∧
      ¬ ({ ratificaLasActuaciones := true } : Representacion).seCursa := by
  decide

/-! ## Suspensión de la ejecución del acto impugnado (art. 233) -/

/-- [LGT 233.2] Garantías que permiten obtener la suspensión automática; el apartado 2 las considera
«exclusivamente» estas. -/
inductive GarantiaTasada where
  /-- [LGT 233.2.a)] Depósito de dinero o valores públicos. -/
  | depositoDeDineroOValoresPublicos
  /-- [LGT 233.2.b)] Aval o fianza de carácter solidario de entidad de crédito o sociedad de garantía
  recíproca, o certificado de seguro de caución. -/
  | avalOFianzaSolidariaOCertificadoDeSeguroDeCaucion
  /-- [LGT 233.2.c)] Fianza personal y solidaria de otros contribuyentes de reconocida solvencia, para
  los supuestos que establezca la normativa tributaria. -/
  | fianzaPersonalYSolidariaDeOtrosContribuyentes
  deriving Repr, DecidableEq

/-- [LGT 233.2] Las tres garantías tasadas. -/
def garantiasTasadas : List GarantiaTasada :=
  [.depositoDeDineroOValoresPublicos, .avalOFianzaSolidariaOCertificadoDeSeguroDeCaucion,
    .fianzaPersonalYSolidariaDeOtrosContribuyentes]

/-- [LGT 233.2] Son exactamente tres las garantías que permiten la suspensión automática. -/
theorem son_tres_las_garantias_tasadas : garantiasTasadas.length = 3 := by decide

/-- [LGT 233] Modalidades de suspensión que la ley regula. -/
inductive ModalidadDeSuspension where
  /-- [LGT 233.1] [LGT 233.2] Con una de las garantías tasadas. -/
  | garantiaTasada
  /-- [LGT 233.3] Con otras garantías que se estimen suficientes, cuando no puedan aportarse las
  tasadas. -/
  | otrasGarantias
  /-- [LGT 233.4] Con dispensa total o parcial de garantías. -/
  | dispensaTotalOParcial
  /-- [LGT 233.5] Sin garantía por error aritmético, material o de hecho. -/
  | sinGarantiaPorError
  deriving Repr, DecidableEq

/-- [LGT 233.1] Importe que ha de garantizarse: el del acto más los intereses de demora que genere la
suspensión y los recargos que procederían en caso de ejecución de la garantía. -/
def importeAGarantizar (importeDelActo interesesDeDemora recargos : Centimos) : Centimos :=
  importeDelActo + interesesDeDemora + recargos

/-- [LGT 233.1] Garantizar solo el importe del acto no basta cuando hay intereses y recargos. -/
theorem el_importe_a_garantizar_supera_el_del_acto (importe i r : Centimos) (h : 0 < i + r) :
    importe < importeAGarantizar importe i r := by
  unfold importeAGarantizar
  rw [Nat.add_assoc]
  exact Nat.lt_add_of_pos_right h

/-- [LGT 233] Hechos de la solicitud de suspensión de la ejecución del acto impugnado. -/
structure Suspension where
  /-- Modalidad solicitada. -/
  modalidad : ModalidadDeSuspension := .otrasGarantias
  /-- [LGT 233.1] Importe del acto impugnado, en céntimos. -/
  importeDelActo : Centimos := 0
  /-- [LGT 233.1] Intereses de demora que genera la suspensión, en céntimos. -/
  interesesDeDemora : Centimos := 0
  /-- [LGT 233.1] Recargos que procederían en caso de ejecución de la garantía, en céntimos. -/
  recargos : Centimos := 0
  /-- [LGT 233.1] Importe efectivamente garantizado, en céntimos. -/
  importeGarantizado : Centimos := 0
  /-- [LGT 233.1, 2.º párrafo] ¿El acto impugnado es una sanción tributaria? -/
  esSancion : Bool := false
  /-- [LGT 233.3] ¿Puede el interesado aportar alguna de las garantías tasadas del apartado 2? -/
  puedeAportarGarantiasTasadas : Bool := true
  /-- [LGT 233.4] ¿La ejecución podría causar perjuicios de difícil o imposible reparación? -/
  perjuiciosDificilOImposibleReparacion : Bool := false
  /-- [LGT 233.6] ¿Se deducen indicios de los perjuicios o del error de la documentación aportada o
  del expediente? -/
  hayIndicios : Bool := false
  /-- [LGT 233.5] ¿Se aprecia error aritmético, material o de hecho? -/
  errorAritmeticoMaterialODeHecho : Bool := false
  /-- [LGT 233.13] ¿El acto tiene por objeto una deuda tributaria o cantidad líquida? -/
  tieneDeudaOCantidadLiquida : Bool := true
  /-- [LGT 233.9] ¿La deuda se encuentra en período ejecutivo? -/
  enPeriodoEjecutivo : Bool := false
  /-- [LGT 233.14] ¿Se impugna mediante el recurso extraordinario de revisión? -/
  esRevision : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 233.1] Importe que ha de cubrir la garantía de esta solicitud. -/
def Suspension.importeNecesario (s : Suspension) : Centimos :=
  importeAGarantizar s.importeDelActo s.interesesDeDemora s.recargos

/-- [LGT 233.1] La garantía es suficiente si cubre el importe del acto, los intereses de demora de la
suspensión y los recargos. -/
def Suspension.garantiaSuficiente (s : Suspension) : Prop :=
  s.importeNecesario ≤ s.importeGarantizado

instance (s : Suspension) : Decidable s.garantiaSuficiente := by
  unfold Suspension.garantiaSuficiente; infer_instance

/-- [LGT 233.1] Suspensión automática: la del acto sancionador, que no exige garantía por remisión al
art. 212.3, y la que se obtiene con una garantía tasada suficiente. -/
def Suspension.automatica (s : Suspension) : Prop :=
  s.esSancion = true ∨ (s.modalidad = .garantiaTasada ∧ s.garantiaSuficiente)

instance (s : Suspension) : Decidable s.automatica := by
  unfold Suspension.automatica; infer_instance

/-- [LGT 233.3] Otras garantías, cuando no puedan aportarse las tasadas, si se estiman suficientes. -/
def Suspension.conOtrasGarantias (s : Suspension) : Prop :=
  s.modalidad = .otrasGarantias ∧ s.puedeAportarGarantiasTasadas = false ∧ s.garantiaSuficiente

instance (s : Suspension) : Decidable s.conOtrasGarantias := by
  unfold Suspension.conOtrasGarantias; infer_instance

/-- [LGT 233.4] Dispensa total o parcial de garantías por perjuicios de difícil o imposible
reparación. -/
def Suspension.conDispensa (s : Suspension) : Prop :=
  s.modalidad = .dispensaTotalOParcial ∧ s.perjuiciosDificilOImposibleReparacion = true

instance (s : Suspension) : Decidable s.conDispensa := by
  unfold Suspension.conDispensa; infer_instance

/-- [LGT 233.5] Suspensión sin garantía por error aritmético, material o de hecho. -/
def Suspension.porError (s : Suspension) : Prop :=
  s.modalidad = .sinGarantiaPorError ∧ s.errorAritmeticoMaterialODeHecho = true

instance (s : Suspension) : Decidable s.porError := by
  unfold Suspension.porError; infer_instance

/-- [LGT 233.4] [LGT 233.5] Solicitudes sujetas a la apreciación de indicios por el tribunal. -/
def Suspension.sujetaAIndicios (s : Suspension) : Prop :=
  s.modalidad = .dispensaTotalOParcial ∨ s.modalidad = .sinGarantiaPorError

instance (s : Suspension) : Decidable s.sujetaAIndicios := by
  unfold Suspension.sujetaAIndicios; infer_instance

/-- [LGT 233.6] El tribunal inadmite la solicitud de los apartados 4 y 5 cuando de la documentación no
puede deducirse la existencia de indicios de los perjuicios o del error. -/
def Suspension.inadmisiblePorFaltaDeIndicios (s : Suspension) : Prop :=
  s.sujetaAIndicios ∧ s.hayIndicios = false

instance (s : Suspension) : Decidable s.inadmisiblePorFaltaDeIndicios := by
  unfold Suspension.inadmisiblePorFaltaDeIndicios; infer_instance

/-- [LGT 233.13] Los actos que no tienen por objeto una deuda tributaria o cantidad líquida solo se
suspenden si el interesado justifica perjuicios de imposible o difícil reparación. -/
def Suspension.sinCuantiaSuspendida (s : Suspension) : Prop :=
  s.tieneDeudaOCantidadLiquida = false ∧ s.perjuiciosDificilOImposibleReparacion = true

instance (s : Suspension) : Decidable s.sinCuantiaSuspendida := by
  unfold Suspension.sinCuantiaSuspendida; infer_instance

/-- [LGT 233] Procede la suspensión de la ejecución del acto impugnado: nunca en el recurso
extraordinario de revisión ([LGT 233.14]); no se admite sin indicios cuando la solicitud se basa en los
apartados 4 y 5 ([LGT 233.6]); con deuda o cantidad líquida, por garantía tasada o sanción
([LGT 233.1]), por otras garantías ([LGT 233.3]), por dispensa ([LGT 233.4]) o por error
([LGT 233.5]); y sin deuda ni cantidad líquida, solo por perjuicios de imposible o difícil reparación
([LGT 233.13]). -/
def Suspension.procede (s : Suspension) : Prop :=
  s.esRevision = false ∧ ¬ s.inadmisiblePorFaltaDeIndicios ∧
    ((s.tieneDeudaOCantidadLiquida = true ∧
        (s.automatica ∨ s.conOtrasGarantias ∨ s.conDispensa ∨ s.porError)) ∨
      (s.tieneDeudaOCantidadLiquida = false ∧ s.sinCuantiaSuspendida))

instance (s : Suspension) : Decidable s.procede := by
  unfold Suspension.procede; infer_instance

/-- [LGT 233.1] [LGT 233.2] Solicitud con garantía tasada que cubre el importe del acto y sus
accesorios: 100.000 céntimos de deuda, 3.000 de intereses y 2.000 de recargos, garantizados con
110.000. -/
def suspensionConGarantiaTasada : Suspension :=
  { modalidad := .garantiaTasada
    importeDelActo := 100000
    interesesDeDemora := 3000
    recargos := 2000
    importeGarantizado := 110000 }

/-- [LGT 233.1] Con garantía tasada suficiente procede la suspensión automática. -/
example : suspensionConGarantiaTasada.procede := by decide

/-- [LGT 233.1] Garantizando solo el importe del acto no procede la suspensión: faltan los intereses y
los recargos. -/
example :
    ¬ ({ suspensionConGarantiaTasada with importeGarantizado := 100000 } : Suspension).procede := by
  decide

/-- [LGT 233.1] La sanción se suspende sin garantía. -/
example :
    ({ modalidad := .otrasGarantias, esSancion := true, importeDelActo := 50000,
       puedeAportarGarantiasTasadas := true } : Suspension).procede := by
  decide

/-- [LGT 233.14] El recurso extraordinario de revisión no suspende ni con garantía tasada. -/
example : ¬ ({ suspensionConGarantiaTasada with esRevision := true } : Suspension).procede := by
  decide

/-- [LGT 233.3] Otras garantías: procede si no pueden aportarse las tasadas y la garantía se estima
suficiente. -/
example :
    ({ modalidad := .otrasGarantias, puedeAportarGarantiasTasadas := false, importeDelActo := 100000,
       importeGarantizado := 100000 } : Suspension).procede := by
  decide

/-- [LGT 233.3] Pudiendo aportar las garantías tasadas, las otras no abren la suspensión. -/
example :
    ¬ ({ modalidad := .otrasGarantias, puedeAportarGarantiasTasadas := true, importeDelActo := 100000,
         importeGarantizado := 100000 } : Suspension).procede := by
  decide

/-- [LGT 233.4] La dispensa por perjuicios de difícil reparación, con indicios, procede. -/
example :
    ({ modalidad := .dispensaTotalOParcial, perjuiciosDificilOImposibleReparacion := true,
       hayIndicios := true } : Suspension).procede := by
  decide

/-- [LGT 233.6] La dispensa sin indicios se inadmite y no procede. -/
example :
    ¬ ({ modalidad := .dispensaTotalOParcial, perjuiciosDificilOImposibleReparacion := true,
         hayIndicios := false } : Suspension).procede := by
  decide

/-- [LGT 233.5] El error aritmético, material o de hecho suspende sin garantía. -/
example :
    ({ modalidad := .sinGarantiaPorError, errorAritmeticoMaterialODeHecho := true,
       hayIndicios := true } : Suspension).procede := by
  decide

/-- [LGT 233.4] Sin perjuicios de difícil o imposible reparación no hay dispensa aunque se pida. -/
example :
    ¬ ({ modalidad := .dispensaTotalOParcial, perjuiciosDificilOImposibleReparacion := false,
         hayIndicios := true } : Suspension).procede := by
  decide

/-- [LGT 233.13] Un acto sin deuda ni cantidad líquida se suspende justificando perjuicios de imposible
o difícil reparación. -/
example :
    ({ modalidad := .otrasGarantias, tieneDeudaOCantidadLiquida := false,
       perjuiciosDificilOImposibleReparacion := true } : Suspension).procede := by
  decide

/-- [LGT 233.13] Sin esa justificación, el acto sin cuantía no se suspende. -/
example :
    ¬ ({ modalidad := .garantiaTasada, tieneDeudaOCantidadLiquida := false,
         perjuiciosDificilOImposibleReparacion := false } : Suspension).procede := by
  decide

/-- [LGT 233.1, 2.º párrafo] La sanción se suspende automáticamente sin necesidad de aportar
garantías. -/
theorem la_sancion_se_suspende_sin_garantia (s : Suspension) (hs : s.esSancion = true)
    (hrev : s.esRevision = false) (hc : s.tieneDeudaOCantidadLiquida = true)
    (hno : ¬ s.inadmisiblePorFaltaDeIndicios) : s.procede := by
  unfold Suspension.procede
  exact ⟨hrev, hno, Or.inl ⟨hc, Or.inl (Or.inl hs)⟩⟩

/-- [LGT 233.14] La ejecución del acto impugnado en el recurso extraordinario de revisión no puede
suspenderse en ningún caso. -/
theorem la_revision_no_se_suspende_nunca (s : Suspension) (h : s.esRevision = true) :
    ¬ s.procede := by
  unfold Suspension.procede
  simp [h]

/-- [LGT 233.1] La garantía ha de cubrir el importe del acto, los intereses de demora y los recargos:
garantizando solo el principal no hay suspensión automática. -/
theorem garantizar_solo_el_principal_no_basta (s : Suspension)
    (h : 0 < s.interesesDeDemora + s.recargos) (hg : s.importeGarantizado = s.importeDelActo) :
    ¬ s.garantiaSuficiente := by
  unfold Suspension.garantiaSuficiente Suspension.importeNecesario
  rw [hg]
  exact Nat.not_le.mpr (el_importe_a_garantizar_supera_el_del_acto _ _ _ h)

/-- [LGT 233.3] Las otras garantías solo proceden si el interesado no puede aportar las tasadas. -/
theorem las_otras_garantias_exigen_no_poder_aportar_las_tasadas (s : Suspension)
    (h : s.puedeAportarGarantiasTasadas = true) : ¬ s.conOtrasGarantias := by
  unfold Suspension.conOtrasGarantias
  simp [h]

/-- [LGT 233.4] La dispensa exige perjuicios de difícil o imposible reparación. -/
theorem la_dispensa_exige_perjuicios (s : Suspension)
    (h : s.perjuiciosDificilOImposibleReparacion = false) : ¬ s.conDispensa := by
  unfold Suspension.conDispensa
  simp [h]

/-- [LGT 233.6] La solicitud de dispensa sin indicios se inadmite. -/
theorem la_dispensa_sin_indicios_se_inadmite (s : Suspension)
    (hm : s.modalidad = .dispensaTotalOParcial) (hi : s.hayIndicios = false) :
    s.inadmisiblePorFaltaDeIndicios := by
  unfold Suspension.inadmisiblePorFaltaDeIndicios Suspension.sujetaAIndicios
  exact ⟨Or.inl hm, hi⟩

/-- [LGT 233.6] La solicitud basada en el error sin indicios también se inadmite. -/
theorem la_solicitud_por_error_sin_indicios_se_inadmite (s : Suspension)
    (hm : s.modalidad = .sinGarantiaPorError) (hi : s.hayIndicios = false) :
    s.inadmisiblePorFaltaDeIndicios := by
  unfold Suspension.inadmisiblePorFaltaDeIndicios Suspension.sujetaAIndicios
  exact ⟨Or.inr hm, hi⟩

/-- [LGT 233.5] El error aritmético, material o de hecho, con indicios, suspende sin garantía. -/
theorem el_error_suspende_sin_garantia (s : Suspension) (hrev : s.esRevision = false)
    (hc : s.tieneDeudaOCantidadLiquida = true) (hm : s.modalidad = .sinGarantiaPorError)
    (herr : s.errorAritmeticoMaterialODeHecho = true) (hind : s.hayIndicios = true) : s.procede := by
  have hno : ¬ s.inadmisiblePorFaltaDeIndicios := by
    unfold Suspension.inadmisiblePorFaltaDeIndicios
    simp [hind]
  refine ⟨hrev, hno, Or.inl ⟨hc, Or.inr (Or.inr (Or.inr ⟨hm, herr⟩))⟩⟩

/-- [LGT 233.13] Un acto sin deuda ni cantidad líquida no se suspende si no se justifican perjuicios de
imposible o difícil reparación. -/
theorem el_acto_sin_cuantia_exige_perjuicios (s : Suspension)
    (h : s.perjuiciosDificilOImposibleReparacion = false) : ¬ s.sinCuantiaSuspendida := by
  unfold Suspension.sinCuantiaSuspendida
  simp [h]

/-- [LGT 233.7] Si la reclamación no afecta a la totalidad de la deuda, la suspensión se refiere a la
parte reclamada y el reclamante queda obligado a ingresar el resto. -/
structure SuspensionParcial where
  /-- Importe de la deuda reclamada, en céntimos. -/
  importeReclamado : Centimos := 0
  /-- Importe de la deuda del acto, en céntimos. -/
  importeDelActo : Centimos := 0
  /-- Importe ingresado de la parte no reclamada, en céntimos. -/
  importeIngresado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 233.7] La suspensión alcanza a la parte reclamada y no más. -/
def SuspensionParcial.limiteDeLaSuspension (p : SuspensionParcial) : Centimos :=
  p.importeReclamado

/-- [LGT 233.7] ¿Se ha ingresado la parte no reclamada? -/
def SuspensionParcial.cumpleElIngresoDelResto (p : SuspensionParcial) : Prop :=
  p.importeDelActo - p.importeReclamado ≤ p.importeIngresado

instance (p : SuspensionParcial) : Decidable p.cumpleElIngresoDelResto := by
  unfold SuspensionParcial.cumpleElIngresoDelResto; infer_instance

/-- [LGT 233.7] Reclamada una parte de 600.000 céntimos de una deuda de 1.000.000, el ingreso de los
400.000 restantes cumple. -/
example :
    ({ importeReclamado := 600000, importeDelActo := 1000000,
       importeIngresado := 400000 } : SuspensionParcial).cumpleElIngresoDelResto := by
  decide

/-- [LGT 233.7] Ingresar solo 300.000 de los 400.000 no reclamados no cumple. -/
example :
    ¬ ({ importeReclamado := 600000, importeDelActo := 1000000,
         importeIngresado := 300000 } : SuspensionParcial).cumpleElIngresoDelResto := by
  decide

/-- [LGT 233.7] Si la reclamación afecta a toda la deuda, la suspensión alcanza a todo el importe y no
queda resto que ingresar. -/
theorem si_se_reclama_todo_se_suspende_todo (p : SuspensionParcial)
    (h : p.importeReclamado = p.importeDelActo) : p.limiteDeLaSuspension = p.importeDelActo := h

/-- [LGT 233.8] En los casos del art. 68.9, las garantías aportadas garantizan también las cantidades
que deban reintegrarse como consecuencia de la estimación de la reclamación. -/
structure DevolucionDerivada where
  /-- ¿La reclamación afecta a una deuda que determinó el reconocimiento de una devolución? -/
  existeDeudaQueDeterminoLaDevolucion : Bool := false
  /-- Cantidad que debería reintegrarse, en céntimos. -/
  cantidadAReintegrar : Centimos := 0
  /-- Importe garantizado, en céntimos. -/
  importeGarantizado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 233.8] La garantía cubre el reintegro de la devolución. -/
def DevolucionDerivada.garantiaCubreElReintegro (d : DevolucionDerivada) : Prop :=
  d.existeDeudaQueDeterminoLaDevolucion = false ∨ d.cantidadAReintegrar ≤ d.importeGarantizado

instance (d : DevolucionDerivada) : Decidable d.garantiaCubreElReintegro := by
  unfold DevolucionDerivada.garantiaCubreElReintegro; infer_instance

/-- [LGT 233.8] Garantizados 50.000 céntimos para una devolución de 40.000 a reintegrar, la garantía
cubre el reintegro. -/
example :
    ({ existeDeudaQueDeterminoLaDevolucion := true, cantidadAReintegrar := 40000,
       importeGarantizado := 50000 } : DevolucionDerivada).garantiaCubreElReintegro := by
  decide

/-- [LGT 233.8] Si la cantidad a reintegrar excede lo garantizado, la garantía no la cubre. -/
example :
    ¬ ({ existeDeudaQueDeterminoLaDevolucion := true, cantidadAReintegrar := 40000,
         importeGarantizado := 30000 } : DevolucionDerivada).garantiaCubreElReintegro := by
  decide

/-- [LGT 233.9] Con la deuda en período ejecutivo, la solicitud con otras garantías, con dispensa o por
error no impide la continuación de las actuaciones de la Administración. -/
def Suspension.continuanLasActuaciones (s : Suspension) : Prop :=
  s.enPeriodoEjecutivo = true ∧
    (s.modalidad = .otrasGarantias ∨ s.modalidad = .dispensaTotalOParcial ∨
      s.modalidad = .sinGarantiaPorError)

instance (s : Suspension) : Decidable s.continuanLasActuaciones := by
  unfold Suspension.continuanLasActuaciones; infer_instance

/-- [LGT 233.9] Si finalmente se concede la suspensión, se anulan las actuaciones posteriores a la
solicitud. -/
def Suspension.anulaLoActuadoDespues (s : Suspension) : Prop :=
  s.continuanLasActuaciones ∧ s.procede

instance (s : Suspension) : Decidable s.anulaLoActuadoDespues := by
  unfold Suspension.anulaLoActuadoDespues; infer_instance

/-- [LGT 233.9] Con garantía tasada, la solicitud detiene la ejecución: no continúan las
actuaciones. -/
theorem la_garantia_tasada_detiene_la_ejecucion (s : Suspension) (hpe : s.enPeriodoEjecutivo = true)
    (hm : s.modalidad = .garantiaTasada) :
    s.enPeriodoEjecutivo = true ∧ ¬ s.continuanLasActuaciones := by
  refine ⟨hpe, ?_⟩
  unfold Suspension.continuanLasActuaciones
  simp [hm]

/-- [LGT 233.9] La dispensa pedida con la deuda en período ejecutivo no impide que la Administración
siga actuando, y si la suspensión se concede se anula lo actuado después. -/
theorem la_dispensa_en_periodo_ejecutivo_no_paraliza (s : Suspension)
    (hpe : s.enPeriodoEjecutivo = true) (hm : s.modalidad = .dispensaTotalOParcial)
    (hproc : s.procede) : s.anulaLoActuadoDespues :=
  ⟨⟨hpe, Or.inr (Or.inl hm)⟩, hproc⟩

/-- [LGT 233.10] La suspensión se mantiene durante la tramitación en todas sus instancias. -/
def seMantieneEnTodasLasInstancias (suspendidoEnPrimeraInstancia : Bool) : Prop :=
  suspendidoEnPrimeraInstancia = true

instance (b : Bool) : Decidable (seMantieneEnTodasLasInstancias b) := by
  unfold seMantieneEnTodasLasInstancias; infer_instance

/-- [LGT 233.10] Lo suspendido en primera instancia sigue suspendido en la alzada. -/
example : seMantieneEnTodasLasInstancias true := by decide

/-- [LGT 233.10] Si no se suspendió en primera instancia, no hay suspensión que mantener. -/
example : ¬ seMantieneEnTodasLasInstancias false := by decide

/-- [LGT 233.11] Mantenimiento de la suspensión en la vía contencioso-administrativa: exige comunicar
la interposición en el plazo del recurso, haber interpuesto y solicitado la suspensión y que la
garantía conserve su vigencia y eficacia; tratándose de sanciones no hace falta garantía. -/
structure MantenimientoEnElContencioso where
  /-- ¿Se comunica a la Administración tributaria en el plazo de interposición del recurso? -/
  comunicaEnElPlazoDeInterposicion : Bool := false
  /-- ¿Se ha interpuesto el recurso contencioso-administrativo? -/
  haInterpuestoElRecurso : Bool := false
  /-- ¿Se ha solicitado la suspensión en el recurso? -/
  haSolicitadoLaSuspension : Bool := false
  /-- ¿La garantía aportada en vía administrativa conserva su vigencia y eficacia? -/
  laGarantiaConservaVigencia : Bool := false
  /-- ¿Se trata de una sanción? -/
  esSancion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 233.11] ¿Se mantiene la suspensión hasta que el órgano judicial decida? -/
def MantenimientoEnElContencioso.procede (m : MantenimientoEnElContencioso) : Prop :=
  m.comunicaEnElPlazoDeInterposicion = true ∧ m.haInterpuestoElRecurso = true ∧
    m.haSolicitadoLaSuspension = true ∧
    (m.esSancion = true ∨ m.laGarantiaConservaVigencia = true)

instance (m : MantenimientoEnElContencioso) : Decidable m.procede := by
  unfold MantenimientoEnElContencioso.procede; infer_instance

/-- [LGT 233.11] La comunicación en plazo, la interposición y la solicitud, con garantía vigente,
mantienen la suspensión. -/
example :
    ({ comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true,
       haSolicitadoLaSuspension := true, laGarantiaConservaVigencia := true } : MantenimientoEnElContencioso).procede := by
  decide

/-- [LGT 233.11] Tratándose de sanciones, la suspensión se mantiene sin necesidad de garantía. -/
example :
    ({ comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true,
       haSolicitadoLaSuspension := true, esSancion := true } : MantenimientoEnElContencioso).procede := by
  decide

/-- [LGT 233.11] Si la garantía pierde su vigencia y no es una sanción, la suspensión no continúa. -/
example :
    ¬ ({ comunicaEnElPlazoDeInterposicion := true, haInterpuestoElRecurso := true,
         haSolicitadoLaSuspension := true, laGarantiaConservaVigencia := false } : MantenimientoEnElContencioso).procede := by
  decide

/-- [LGT 233.11] Sin comunicar la interposición en plazo no hay mantenimiento, ni siquiera en las
sanciones. -/
theorem el_mantenimiento_exige_comunicar (m : MantenimientoEnElContencioso)
    (h : m.comunicaEnElPlazoDeInterposicion = false) : ¬ m.procede := by
  unfold MantenimientoEnElContencioso.procede
  simp [h]

/-- [LGT 233.12] Interés de demora por todo el período de suspensión, con el tipo anual en puntos
básicos. -/
def interesDeDemoraDeLaSuspension (base : Centimos) (tipoAnual : PuntosBasicos) (anios : Nat) :
    Centimos :=
  aplicarPB base (tipoAnual * anios)

/-- [LGT 233.12] Mil euros al 5 % anual devengan 50 € por cada año de suspensión. -/
example : interesDeDemoraDeLaSuspension (euros 1000) 500 1 = euros 50 := by decide

/-- [LGT 233.12] Dos años devengan más que uno. -/
example :
    interesDeDemoraDeLaSuspension (euros 1000) 500 1 <
      interesDeDemoraDeLaSuspension (euros 1000) 500 2 := by
  decide

/-- [LGT 233.12] El interés de demora de la suspensión crece con la base: se liquida sobre el importe
que finalmente resulte exigible. -/
theorem el_interes_de_la_suspension_crece_con_la_base {a b : Centimos} (h : a ≤ b)
    (tipo : PuntosBasicos) (anios : Nat) :
    interesDeDemoraDeLaSuspension a tipo anios ≤ interesDeDemoraDeLaSuspension b tipo anios := by
  unfold interesDeDemoraDeLaSuspension aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right (tipo * anios) h)

/-- [LGT 233.12] Suspensión de un año con tipo cero: no hay interés. -/
theorem sin_tipo_no_hay_interes (base : Centimos) : interesDeDemoraDeLaSuspension base 0 1 = 0 := by
  simp [interesDeDemoraDeLaSuspension, aplicarPB_cero]

/-- [LGT 233.1] [LGT 233.5] Una solicitud de suspensión por error, con indicios, sobre una deuda de
1.000 € sin garantía: procede y no ha de garantizar nada. -/
def suspensionPorError : Suspension :=
  { modalidad := .sinGarantiaPorError
    errorAritmeticoMaterialODeHecho := true
    hayIndicios := true
    importeDelActo := euros 1000 }

/-- [LGT 233.5] La suspensión por error procede sin garantía. -/
example : suspensionPorError.procede := by decide

/-- [LGT 233.1] La misma solicitud con garantía tasada no es automática si no cubre el importe. -/
example : ¬ suspensionPorError.automatica := by decide

/-! ## Plazos del capítulo -/

/-- [LGT 235.1] Plazo de interposición de la reclamación en única o primera instancia: un mes. -/
def plazoDeInterposicion : Plazo := .meses 1

/-- [LGT 235.3] Plazo del órgano que dictó el acto para remitir el escrito y el expediente al tribunal:
un mes. -/
def plazoDeRemisionDelExpediente : Plazo := .meses 1

/-- [LGT 236.1] Puesta de manifiesto del expediente y alegaciones: un mes. -/
def plazoDePuestaDeManifiesto : Plazo := .meses 1

/-- [LGT 237.3] Alegaciones sobre la oportunidad de la cuestión prejudicial: quince días. -/
def plazoDeAlegacionesSobreLaPrejudicial : Plazo := .dias 15

/-- [LGT 239.3] Notificación de los actos resultantes de la ejecución: un mes. -/
def plazoDeNotificacionDeLaEjecucion : Plazo := .meses 1

/-- [LGT 240.1] Duración máxima del procedimiento en cualquiera de sus instancias: un año. -/
def duracionMaximaDelProcedimiento : Plazo := .anios 1

/-- [LGT 241.1] Recurso de alzada ordinario: un mes. -/
def plazoDeAlzadaOrdinaria : Plazo := .meses 1

/-- [LGT 241 bis.1] Recurso de anulación: quince días. -/
def plazoDeAnulacion : Plazo := .dias 15

/-- [LGT 241 bis.4] Resolución del recurso de anulación: un mes. -/
def plazoDeResolucionDeLaAnulacion : Plazo := .meses 1

/-- [LGT 241 ter.4] Recurso contra la ejecución: un mes. -/
def plazoDelRecursoContraLaEjecucion : Plazo := .meses 1

/-- [LGT 242.2] Recurso extraordinario de alzada para la unificación de criterio: tres meses. -/
def plazoDeLaUnificacionDeCriterio : Plazo := .meses 3

/-- [LGT 242.3] Resolución del recurso de unificación de criterio: tres meses. -/
def plazoDeResolucionDeLaUnificacionDeCriterio : Plazo := .meses 3

/-- [LGT 243.4] Resolución del recurso de unificación de doctrina: seis meses. -/
def plazoDeResolucionDeLaUnificacionDeDoctrina : Plazo := .meses 6

/-- [LGT 244.5] Recurso extraordinario de revisión: tres meses. -/
def plazoDelRecursoDeRevision : Plazo := .meses 3

/-- [LGT 244.6] Resolución del recurso extraordinario de revisión: seis meses. -/
def plazoDeResolucionDeLaRevision : Plazo := .meses 6

/-- [LGT 247.2] Resolución del procedimiento abreviado: seis meses. -/
def plazoDeResolucionDelAbreviado : Plazo := .meses 6

/-- [LGT 235.1] [LGT 241.1] La reclamación y la alzada ordinaria comparten el plazo de un mes. -/
theorem la_reclamacion_y_la_alzada_comparten_plazo :
    plazoDeInterposicion = plazoDeAlzadaOrdinaria := rfl

/-- [LGT 241.1] [LGT 242.2] El recurso de unificación de criterio tiene tres veces el plazo de la
alzada ordinaria. -/
theorem la_unificacion_de_criterio_triplica_el_plazo_de_la_alzada :
    plazoDeLaUnificacionDeCriterio.diasEquivalentes = 3 * plazoDeAlzadaOrdinaria.diasEquivalentes := by
  decide

/-- [LGT 241 bis.1] [LGT 241.1] El recurso de anulación tiene quince días, la mitad del mes de la
alzada. -/
theorem la_anulacion_tiene_medio_plazo :
    plazoDeAnulacion.diasEquivalentes < plazoDeAlzadaOrdinaria.diasEquivalentes := by
  decide

/-! ## Normas generales del procedimiento (art. 234) -/

/-- [LGT 234.1] Las reclamaciones se tramitan en única o primera instancia, con los recursos que la ley
establece. -/
def seTramitaEnUnicaOPrimeraInstancia (i : Instancia) : Prop := i = .unica ∨ i = .primera

instance (i : Instancia) : Decidable (seTramitaEnUnicaOPrimeraInstancia i) := by
  unfold seTramitaEnUnicaOPrimeraInstancia; infer_instance

/-- [LGT 234.1] La segunda instancia no es la de la reclamación, sino la del recurso. -/
example : ¬ seTramitaEnUnicaOPrimeraInstancia .segunda := by decide

/-- [LGT 234.1] Tanto la única como la primera instancia tramitan la reclamación. -/
theorem la_reclamacion_se_tramita_en_unica_o_en_primera :
    seTramitaEnUnicaOPrimeraInstancia .unica ∧ seTramitaEnUnicaOPrimeraInstancia .primera := by
  decide

/-- [LGT 234.2] Representación voluntaria: se tiene por acreditada, sin necesidad de aportar uno de
los medios del art. 46.2, cuando la Administración tributaria la admitió en el procedimiento en que se
dictó el acto impugnado. -/
structure RepresentacionVoluntaria where
  /-- ¿La admitió la Administración tributaria en el procedimiento en que se dictó el acto? -/
  admitidaPorLaAdministracionEnElProcedimiento : Bool := false
  /-- ¿Se aporta uno de los medios de acreditación del art. 46.2? -/
  aportaMedioDeAcreditacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 234.2] La representación está acreditada si la Administración ya la admitió o si se aporta el
medio de acreditación. -/
def RepresentacionVoluntaria.acreditada (r : RepresentacionVoluntaria) : Prop :=
  r.admitidaPorLaAdministracionEnElProcedimiento = true ∨ r.aportaMedioDeAcreditacion = true

instance (r : RepresentacionVoluntaria) : Decidable r.acreditada := by
  unfold RepresentacionVoluntaria.acreditada; infer_instance

/-- [LGT 234.2] Admitida antes por la Administración, no hace falta el documento del art. 46.2. -/
theorem no_hace_falta_el_documento_si_ya_se_admitio (r : RepresentacionVoluntaria)
    (h : r.admitidaPorLaAdministracionEnElProcedimiento = true) : r.acreditada :=
  Or.inl h

/-- [LGT 234.2] Sin admisión previa ni medio de acreditación, la representación no está acreditada. -/
example : ¬ ({ } : RepresentacionVoluntaria).acreditada := by decide

/-- [LGT 234.3] Los plazos del procedimiento no son susceptibles de prórroga: pedirla no los amplía. -/
def aplicarProrroga (p _prorroga : Plazo) : Plazo := p

/-- [LGT 234.3] La prórroga pedida no altera el plazo. -/
theorem la_prorroga_no_amplia_el_plazo (p prorroga : Plazo) : aplicarProrroga p prorroga = p := rfl

/-- [LGT 234.3] Pedir tres meses de prórroga sobre el mes de interposición sigue dejando un mes. -/
example : aplicarProrroga plazoDeInterposicion (.meses 3) = .meses 1 := by decide

/-- [LGT 234.4] Notificación de los actos y resoluciones que afecten a los interesados o pongan término
a la reclamación: ha de expresar si el acto es definitivo en vía económico-administrativa y, en su
caso, los recursos, el órgano y el plazo. -/
structure Notificacion where
  /-- ¿Se practica por medios electrónicos, cuando es obligatorio? -/
  porMediosElectronicos : Bool := true
  /-- ¿Expresa si el acto o resolución es o no definitivo en vía económico-administrativa? -/
  expresaSiEsDefinitivo : Bool := true
  /-- ¿Indica los recursos que procedan, el órgano y el plazo? -/
  indicaRecursosOrganoYPlazo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 234.4] La notificación es válida si expresa la definitividad y los recursos con su órgano y
plazo. -/
def Notificacion.valida (n : Notificacion) : Prop :=
  n.expresaSiEsDefinitivo = true ∧ n.indicaRecursosOrganoYPlazo = true

instance (n : Notificacion) : Decidable n.valida := by
  unfold Notificacion.valida; infer_instance

/-- [LGT 234.4] Una notificación que no indica los recursos no es válida. -/
example : ¬ ({ indicaRecursosOrganoYPlazo := false } : Notificacion).valida := by decide

/-- [LGT 234.4] La notificación que expresa la definitividad y los recursos es válida. -/
example : ({ } : Notificacion).valida := by decide

/-- [LGT 234.4] [LGT 234.5] Condena en costas: solo si la reclamación o el recurso se desestima o
inadmite y se aprecia temeridad o mala fe. -/
structure Costas where
  /-- ¿Se ha desestimado o inadmitido la reclamación o el recurso? -/
  desestimadoOInadmitido : Bool := false
  /-- ¿Se aprecia temeridad o mala fe? -/
  temeridadOMalaFe : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 234.5] ¿Procede la condena en costas? -/
def Costas.procede (c : Costas) : Prop := c.desestimadoOInadmitido = true ∧ c.temeridadOMalaFe = true

instance (c : Costas) : Decidable c.procede := by unfold Costas.procede; infer_instance

/-- [LGT 234.5] El procedimiento es gratuito: sin temeridad o mala fe no hay costas. -/
theorem el_procedimiento_es_gratuito (c : Costas) (h : c.temeridadOMalaFe = false) : ¬ c.procede := by
  unfold Costas.procede
  simp [h]

/-- [LGT 234.5] Una reclamación estimada no genera costas aunque se aprecie mala fe. -/
theorem la_estimacion_no_genera_costas (c : Costas) (h : c.desestimadoOInadmitido = false) :
    ¬ c.procede := by
  unfold Costas.procede
  simp [h]

/-- [LGT 234.5] Con desestimación y temeridad hay costas. -/
example : ({ desestimadoOInadmitido := true, temeridadOMalaFe := true } : Costas).procede := by decide

/-- [LGT 234.5, 3.er párrafo] La eficacia de la condena en costas de primera instancia queda supeditada
a su confirmación en la alzada ordinaria. -/
def eficaciaDeLaCondenaEnCostas (hayAlzada confirmadaEnLaAlzada : Bool) : Prop :=
  hayAlzada = false ∨ confirmadaEnLaAlzada = true

instance (a b : Bool) : Decidable (eficaciaDeLaCondenaEnCostas a b) := by
  unfold eficaciaDeLaCondenaEnCostas; infer_instance

/-- [LGT 234.5] Condenado en costas en primera instancia y revocado en alzada, no hay costas eficaces.
-/
example : ¬ eficaciaDeLaCondenaEnCostas true false := by decide

/-- [LGT 234.5] Sin alzada, la condena de primera instancia es eficaz. -/
example : eficaciaDeLaCondenaEnCostas false false := by decide

/-! ## Iniciación del procedimiento (art. 235) -/

/-- [LGT 235.1] Hechos desde los que se cuenta el plazo de interposición. -/
inductive HechoQueAbreElPlazo where
  /-- [LGT 235.1, 1.er párrafo] Notificación del acto impugnado. -/
  | notificacionDelActo
  /-- [LGT 235.1, 1.er párrafo] Constancia de la realización u omisión de la retención, del ingreso a
  cuenta, de la repercusión o de la sustitución. -/
  | constanciaDeLaRetencionORepercusion
  /-- [LGT 235.1, 2.º párrafo] Producción de los efectos del silencio administrativo. -/
  | efectosDelSilencioAdministrativo
  /-- [LGT 235.1, 5.º párrafo] Requerimiento formal del cumplimiento de la obligación de expedir
  factura, más un mes. -/
  | requerimientoDeLaFactura
  /-- [LGT 235.1, 6.º párrafo] Fin del período voluntario de pago, en las deudas de vencimiento
  periódico y notificación colectiva. -/
  | finDelPeriodoVoluntarioDePago
  deriving Repr, DecidableEq

/-- [LGT 235.1] El plazo es de un mes cualquiera que sea el hecho que lo pone en marcha. -/
def plazoDeInterposicionDesde : HechoQueAbreElPlazo → Plazo
  | .notificacionDelActo => .meses 1
  | .constanciaDeLaRetencionORepercusion => .meses 1
  | .efectosDelSilencioAdministrativo => .meses 1
  | .requerimientoDeLaFactura => .meses 1
  | .finDelPeriodoVoluntarioDePago => .meses 1

/-- [LGT 235.1] Los cinco hechos abren el mismo plazo de un mes. -/
theorem los_cinco_hechos_abren_el_mismo_plazo (h : HechoQueAbreElPlazo) :
    plazoDeInterposicionDesde h = plazoDeInterposicion := by
  cases h <;> rfl

/-- [LGT 235.2] Contenido del escrito de interposición. -/
structure EscritoDeInterposicion where
  /-- ¿Identifica al reclamante? -/
  identificaAlReclamante : Bool := false
  /-- ¿Identifica el acto o actuación contra el que se reclama? -/
  identificaElActo : Bool := false
  /-- ¿Señala domicilio para notificaciones? -/
  senalaDomicilio : Bool := false
  /-- ¿Indica el tribunal ante el que se interpone? -/
  indicaElTribunal : Bool := false
  /-- ¿Acompaña las alegaciones en que basa su derecho? -/
  acompanaAlegaciones : Bool := false
  /-- ¿Es una reclamación de retenciones, ingresos a cuenta, repercusiones, factura o relaciones entre
  sustituto y contribuyente? -/
  esDeRetencionORepercusion : Bool := false
  /-- ¿Identifica a la persona recurrida y su domicilio? -/
  identificaAlRecurridoYSuDomicilio : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 235.2, 1.er párrafo] Contenido mínimo del escrito: reclamante, acto, domicilio y tribunal. Las
alegaciones son potestativas. -/
def EscritoDeInterposicion.contenidoMinimo (e : EscritoDeInterposicion) : Prop :=
  e.identificaAlReclamante = true ∧ e.identificaElActo = true ∧ e.senalaDomicilio = true ∧
    e.indicaElTribunal = true

instance (e : EscritoDeInterposicion) : Decidable e.contenidoMinimo := by
  unfold EscritoDeInterposicion.contenidoMinimo; infer_instance

/-- [LGT 235.2, 2.º párrafo] En las reclamaciones de retenciones, repercusiones, factura y sustituto,
el escrito ha de identificar además a la persona recurrida y su domicilio. -/
def EscritoDeInterposicion.contenidoDelSegundoParrafo (e : EscritoDeInterposicion) : Prop :=
  e.esDeRetencionORepercusion = false ∨ e.identificaAlRecurridoYSuDomicilio = true

instance (e : EscritoDeInterposicion) : Decidable e.contenidoDelSegundoParrafo := by
  unfold EscritoDeInterposicion.contenidoDelSegundoParrafo; infer_instance

/-- [LGT 235.2] El escrito puede limitarse a los cuatro datos del primer párrafo, sin alegaciones. -/
example :
    ({ identificaAlReclamante := true, identificaElActo := true, senalaDomicilio := true,
       indicaElTribunal := true } : EscritoDeInterposicion).contenidoMinimo := by
  decide

/-- [LGT 235.2] Sin identificar el acto no hay contenido mínimo. -/
example :
    ¬ ({ identificaAlReclamante := true, identificaElActo := false, senalaDomicilio := true,
         indicaElTribunal := true } : EscritoDeInterposicion).contenidoMinimo := by
  decide

/-- [LGT 235.2] En las reclamaciones de retenciones hay que identificar al recurrido. -/
example :
    ¬ ({ esDeRetencionORepercusion := true,
         identificaAlRecurridoYSuDomicilio := false } : EscritoDeInterposicion).contenidoDelSegundoParrafo := by
  decide

/-- [LGT 235.2, 2.º párrafo] Fuera de esos casos, no hace falta identificar a ningún recurrido. -/
theorem el_acto_propio_no_exige_identificar_recurrido (e : EscritoDeInterposicion)
    (h : e.esDeRetencionORepercusion = false) : e.contenidoDelSegundoParrafo := Or.inl h

/-- [LGT 235.3] Remisión del escrito y del expediente al tribunal competente en el plazo de un mes. -/
structure RemisionDelExpediente where
  /-- Días transcurridos desde la presentación del escrito. -/
  diasTranscurridos : Nat := 0
  /-- ¿El escrito incluye alegaciones? -/
  incluyeAlegaciones : Bool := false
  /-- ¿Se presentó previamente recurso de reposición? -/
  huboRecursoDeReposicionPrevio : Bool := false
  /-- ¿El órgano administrativo ha remitido el escrito al tribunal? -/
  seHaRemitido : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 235.3] ¿Se remite el expediente dentro del mes? -/
def RemisionDelExpediente.enPlazo (r : RemisionDelExpediente) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDeRemisionDelExpediente r.diasTranscurridos diasPorMes

instance (r : RemisionDelExpediente) (diasPorMes : Nat) : Decidable (r.enPlazo diasPorMes) := by
  unfold RemisionDelExpediente.enPlazo; infer_instance

/-- [LGT 235.3, 2.º párrafo] El órgano puede anular el acto antes de remitir el expediente si el
escrito incluye alegaciones y no se presentó recurso de reposición previo. -/
def RemisionDelExpediente.puedeAnularElActo (r : RemisionDelExpediente) : Prop :=
  r.incluyeAlegaciones = true ∧ r.huboRecursoDeReposicionPrevio = false

instance (r : RemisionDelExpediente) : Decidable r.puedeAnularElActo := by
  unfold RemisionDelExpediente.puedeAnularElActo; infer_instance

/-- [LGT 235.3, 3.er párrafo] Si el órgano no remitió el escrito, basta la copia sellada presentada ante
el tribunal para que la reclamación se tramite. -/
def bastaLaCopiaSellada (seHaRemitido presentaCopiaSellada : Bool) : Prop :=
  seHaRemitido = true ∨ presentaCopiaSellada = true

instance (a b : Bool) : Decidable (bastaLaCopiaSellada a b) := by
  unfold bastaLaCopiaSellada; infer_instance

/-- [LGT 235.3] Con reposición previa el órgano ya no puede anular el acto. -/
theorem con_reposicion_previa_no_hay_anulacion (r : RemisionDelExpediente)
    (h : r.huboRecursoDeReposicionPrevio = true) : ¬ r.puedeAnularElActo := by
  unfold RemisionDelExpediente.puedeAnularElActo
  simp [h]

/-- [LGT 235.3, 2.º párrafo] Con alegaciones y sin reposición, el órgano puede anular. -/
example :
    ({ incluyeAlegaciones := true, huboRecursoDeReposicionPrevio := false } : RemisionDelExpediente).puedeAnularElActo := by
  decide

/-- [LGT 235.3] La copia sellada permite tramitar aunque el órgano no haya remitido el escrito. -/
example : bastaLaCopiaSellada false true := by decide

/-- [LGT 235.1] [LGT 235.3] La reclamación presentada el día 30 está en plazo y no lo está la presentada
el día 31. -/
example : DentroDelPlazo plazoDeInterposicion 30 := by decide
example : ¬ DentroDelPlazo plazoDeInterposicion 31 := by decide

/-- [LGT 235.3] El órgano que recibe el escrito a los 31 días se ha pasado del mes de remisión. -/
example : ¬ ({ diasTranscurridos := 31 } : RemisionDelExpediente).enPlazo := by decide

/-- [LGT 235.4] Destinatario del escrito: el tribunal competente en las reclamaciones de retenciones,
ingresos a cuenta, repercusiones, factura y relaciones entre sustituto y contribuyente; en los demás
casos, el órgano que dictó el acto. -/
inductive DestinatarioDelEscrito where
  /-- El órgano administrativo que dictó el acto. -/
  | organoQueDictoElActo
  /-- El tribunal competente para resolver. -/
  | tribunalCompetente
  deriving Repr, DecidableEq

/-- [LGT 235.3] [LGT 235.4] Destinatario del escrito de interposición. -/
def destinatarioDelEscrito (esDeRetencionORepercusion : Bool) : DestinatarioDelEscrito :=
  if esDeRetencionORepercusion then .tribunalCompetente else .organoQueDictoElActo

/-- [LGT 235.4] Las reclamaciones de retenciones se dirigen directamente al tribunal. -/
example : destinatarioDelEscrito true = .tribunalCompetente := by decide

/-- [LGT 235.3] Las demás se dirigen al órgano que dictó el acto. -/
example : destinatarioDelEscrito false = .organoQueDictoElActo := by decide

/-- [LGT 235.4] El destinatario depende solo de que la reclamación sea de retenciones o repercusiones.
-/
theorem las_reclamaciones_de_retenciones_van_al_tribunal :
    destinatarioDelEscrito true = .tribunalCompetente ∧
      destinatarioDelEscrito false = .organoQueDictoElActo := by
  decide

/-- [LGT 235.5] La interposición es obligatoriamente electrónica cuando el reclamante está obligado a
recibir por medios electrónicos las comunicaciones y notificaciones. -/
def interposicionPorSedeElectronica (obligadoAMediosElectronicos : Bool) : Prop :=
  obligadoAMediosElectronicos = true

instance (b : Bool) : Decidable (interposicionPorSedeElectronica b) := by
  unfold interposicionPorSedeElectronica; infer_instance

/-- [LGT 235.5] El obligado a medios electrónicos interpone por la sede electrónica. -/
example : interposicionPorSedeElectronica true := by decide

/-- [LGT 235.5] Quien no está obligado puede interponer por otras vías. -/
example : ¬ interposicionPorSedeElectronica false := by decide

/-! ## Tramitación (art. 236) -/

/-- [LGT 236.1] Puesta de manifiesto del expediente por plazo común de un mes a los interesados que
comparecieron y no alegaron en la interposición o que alegaron pidiendo expresamente el trámite. -/
structure PuestaDeManifiesto where
  /-- ¿Compareció en la reclamación? -/
  comparecio : Bool := false
  /-- ¿Presentó alegaciones en la interposición? -/
  alegoEnLaInterposicion : Bool := false
  /-- ¿Solicitó expresamente el trámite de puesta de manifiesto? -/
  solicitoElTramite : Bool := false
  /-- Días transcurridos del plazo común. -/
  diasTranscurridos : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 236.1] ¿Procede la puesta de manifiesto? -/
def PuestaDeManifiesto.procede (p : PuestaDeManifiesto) : Prop :=
  p.comparecio = true ∧ (p.alegoEnLaInterposicion = false ∨ p.solicitoElTramite = true)

instance (p : PuestaDeManifiesto) : Decidable p.procede := by
  unfold PuestaDeManifiesto.procede; infer_instance

/-- [LGT 236.1] ¿Se presentan las alegaciones dentro del mes? -/
def PuestaDeManifiesto.enPlazo (p : PuestaDeManifiesto) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDePuestaDeManifiesto p.diasTranscurridos diasPorMes

instance (p : PuestaDeManifiesto) (diasPorMes : Nat) : Decidable (p.enPlazo diasPorMes) := by
  unfold PuestaDeManifiesto.enPlazo; infer_instance

/-- [LGT 236.1] Quien no compareció no tiene puesta de manifiesto. -/
example : ¬ ({ comparecio := false } : PuestaDeManifiesto).procede := by decide

/-- [LGT 236.1] Quien compareció sin alegar tiene puesta de manifiesto. -/
example : ({ comparecio := true } : PuestaDeManifiesto).procede := by decide

/-- [LGT 236.1] Quien alegó en la interposición solo la tiene si pidió el trámite. -/
example :
    ¬ ({ comparecio := true, alegoEnLaInterposicion := true,
         solicitoElTramite := false } : PuestaDeManifiesto).procede := by
  decide

/-- [LGT 236.1] El plazo de la puesta de manifiesto es de un mes. -/
example : ({ diasTranscurridos := 30 } : PuestaDeManifiesto).enPlazo := by decide
example : ¬ ({ diasTranscurridos := 31 } : PuestaDeManifiesto).enPlazo := by decide

/-- [LGT 236.1] Quien alegó pidiendo el trámite lo tiene. -/
theorem quien_alego_y_pidio_el_tramite_lo_tiene (p : PuestaDeManifiesto)
    (hc : p.comparecio = true) (hs : p.solicitoElTramite = true) : p.procede :=
  ⟨hc, Or.inr hs⟩

/-- [LGT 236.2] En las reclamaciones de retenciones, ingresos a cuenta, repercusiones, factura y
relaciones entre sustituto y contribuyente, el tribunal notifica la interposición a la persona recurrida
para que comparezca. -/
def procedeNotificarAlRecurrido (esDeRetencionORepercusion : Bool) : Prop :=
  esDeRetencionORepercusion = true

instance (b : Bool) : Decidable (procedeNotificarAlRecurrido b) := by
  unfold procedeNotificarAlRecurrido; infer_instance

/-- [LGT 236.2] En las reclamaciones de repercusiones se notifica al recurrido. -/
example : procedeNotificarAlRecurrido true := by decide

/-- [LGT 236.2] En las demás no hay persona recurrida a la que notificar. -/
example : ¬ procedeNotificarAlRecurrido false := by decide

/-- [LGT 236.3] El tribunal puede pedir informe al órgano que dictó el acto y debe dar traslado de él al
reclamante para que alegue. -/
def procedeElTrasladoDelInforme (seHaSolicitadoInforme : Bool) : Prop :=
  seHaSolicitadoInforme = true

instance (b : Bool) : Decidable (procedeElTrasladoDelInforme b) := by
  unfold procedeElTrasladoDelInforme; infer_instance

/-- [LGT 236.3] Pedido el informe, hay que darle traslado al reclamante. -/
example : procedeElTrasladoDelInforme true := by decide

/-- [LGT 236.4] Prueba relativa a hechos relevantes: no cabe denegarla. -/
structure Prueba where
  /-- ¿Se refiere a hechos relevantes? -/
  relativaAHechosRelevantes : Bool := false
  /-- ¿Se ha denegado su práctica? -/
  denegada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 236.4] La denegación de una prueba sobre hechos relevantes es improcedente. -/
def Prueba.denegacionImprocedente (p : Prueba) : Prop :=
  p.relativaAHechosRelevantes = true ∧ p.denegada = true

instance (p : Prueba) : Decidable p.denegacionImprocedente := by
  unfold Prueba.denegacionImprocedente; infer_instance

/-- [LGT 236.4] Denegar una prueba sobre hechos relevantes es improcedente. -/
example : ({ relativaAHechosRelevantes := true, denegada := true } : Prueba).denegacionImprocedente := by
  decide

/-- [LGT 236.4] Denegar una prueba impertinente no es improcedente por esta razón. -/
example : ¬ ({ relativaAHechosRelevantes := false, denegada := true } : Prueba).denegacionImprocedente := by
  decide

/-- [LGT 236.5] El tribunal puede prescindir de los trámites cuando de las alegaciones o documentos
resulten acreditados todos los datos necesarios, puedan tenerse por ciertos o resulte evidente un motivo
de inadmisibilidad. -/
structure SupresionDeTramites where
  /-- ¿Resultan acreditados todos los datos necesarios para resolver? -/
  datosAcreditados : Bool := false
  /-- ¿Pueden tenerse por ciertos? -/
  datosPuedenTenersePorCiertos : Bool := false
  /-- ¿Resulta evidente un motivo de inadmisibilidad? -/
  motivoEvidenteDeInadmisibilidad : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 236.5] ¿Puede prescindirse de los trámites? -/
def SupresionDeTramites.procede (s : SupresionDeTramites) : Prop :=
  s.datosAcreditados = true ∨ s.datosPuedenTenersePorCiertos = true ∨
    s.motivoEvidenteDeInadmisibilidad = true

instance (s : SupresionDeTramites) : Decidable s.procede := by
  unfold SupresionDeTramites.procede; infer_instance

/-- [LGT 236.5] Sin datos acreditados ni motivo evidente no se prescinde de los trámites. -/
example : ¬ ({ } : SupresionDeTramites).procede := by decide

/-- [LGT 236.5] Con un motivo evidente de inadmisibilidad se prescinde de los trámites. -/
example : ({ motivoEvidenteDeInadmisibilidad := true } : SupresionDeTramites).procede := by decide

/-- [LGT 236.6] Cuestión incidental: la que, sin constituir el fondo, es requisito previo y necesario
para tramitar la reclamación y no puede aplazarse al acuerdo sobre el fondo. -/
structure CuestionIncidental where
  /-- ¿Su resolución es requisito previo y necesario para la tramitación? -/
  esRequisitoPrevioNecesario : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 236.6] ¿Se plantea como cuestión incidental? -/
def CuestionIncidental.procede (c : CuestionIncidental) : Prop := c.esRequisitoPrevioNecesario = true

instance (c : CuestionIncidental) : Decidable c.procede := by
  unfold CuestionIncidental.procede; infer_instance

/-- [LGT 236.6] La resolución del incidente no es recurrible: se discute en el recurso contra la
resolución. -/
def laResolucionDelIncidenteEsRecurrible : Bool := false

/-- [LGT 236.6] Para resolver las cuestiones incidentales el tribunal «podrá actuar de forma
unipersonal»: la unipersonalidad está permitida, no impuesta. -/
def elIncidentePuedeResolverseDeFormaUnipersonal : Bool := true

/-- [LGT 236.6] Un incidente que es requisito previo y necesario se plantea como tal. -/
example : ({ esRequisitoPrevioNecesario := true } : CuestionIncidental).procede := by decide

/-- [LGT 236.6] Sin ese carácter previo no hay cuestión incidental. -/
example : ¬ ({ esRequisitoPrevioNecesario := false } : CuestionIncidental).procede := by decide

/-- [LGT 236.6] La resolución del incidente no se recurre por separado y el tribunal puede resolverlo
de forma unipersonal. -/
theorem el_incidente_no_se_recurre_por_separado :
    laResolucionDelIncidenteEsRecurrible = false ∧
      elIncidentePuedeResolverseDeFormaUnipersonal = true := by
  decide

/-! ## Extensión de la revisión (art. 237) -/

/-- [LGT 237.1] La resolución empeora la situación inicial del reclamante cuando la cuota que resulta es
mayor que la que había. -/
def empeoraLaSituacionInicial (cuotaInicial cuotaResultante : Centimos) : Prop :=
  cuotaInicial < cuotaResultante

instance (a b : Centimos) : Decidable (empeoraLaSituacionInicial a b) :=
  inferInstanceAs (Decidable (a < b))

/-- [LGT 237.1] Bajar la cuota nunca empeora la situación inicial. -/
theorem bajar_la_cuota_nunca_empeora (i r : Centimos) (h : r ≤ i) :
    ¬ empeoraLaSituacionInicial i r :=
  Nat.not_lt.mpr h

/-- [LGT 237.1] Subir la cuota de 1.000 € a 1.200 € empeora la situación inicial. -/
example : empeoraLaSituacionInicial (euros 1000) (euros 1200) := by decide

/-- [LGT 237.1] Mantener la cuota no la empeora. -/
example : ¬ empeoraLaSituacionInicial (euros 1000) (euros 1000) := by decide

/-- [LGT 237.2] El tribunal puede examinar cuestiones no planteadas por los interesados, pero ha de
exponérselas para que aleguen. -/
structure CuestionNoPlanteada where
  /-- ¿Estima el tribunal pertinente examinarla y resolverla? -/
  laEstimaPertinente : Bool := false
  /-- ¿Se ha expuesto al interesado para que formule alegaciones? -/
  seExponeAlInteresado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 237.2] ¿Puede el tribunal resolverla? Si la estima pertinente, ha de haberla expuesto. -/
def CuestionNoPlanteada.puedeResolverse (c : CuestionNoPlanteada) : Prop :=
  c.laEstimaPertinente = false ∨ c.seExponeAlInteresado = true

instance (c : CuestionNoPlanteada) : Decidable c.puedeResolverse := by
  unfold CuestionNoPlanteada.puedeResolverse; infer_instance

/-- [LGT 237.2] Estimada pertinente y expuesta al interesado, la cuestión se puede resolver. -/
example : ({ laEstimaPertinente := true, seExponeAlInteresado := true } : CuestionNoPlanteada).puedeResolverse := by
  decide

/-- [LGT 237.2] Estimada pertinente y no expuesta, no se puede resolver. -/
example : ¬ ({ laEstimaPertinente := true, seExponeAlInteresado := false } : CuestionNoPlanteada).puedeResolverse := by
  decide

/-- [LGT 237.2] Si el tribunal no la estima pertinente, no hay nada que exponer ni que resolver. -/
theorem sin_pertinencia_no_hay_exposicion (c : CuestionNoPlanteada)
    (h : c.laEstimaPertinente = false) : c.puedeResolverse := Or.inl h

/-- [LGT 237.3] Cuestión prejudicial ante el Tribunal de Justicia de la Unión Europea: si no la han
solicitado los interesados, se les concede un plazo de quince días para alegar sobre su oportunidad y,
en todo caso, se da el mismo plazo a la Administración autora del acto. -/
structure CuestionPrejudicial where
  /-- ¿La han solicitado los interesados en la reclamación o el recurso? -/
  solicitadaPorLosInteresados : Bool := true
  /-- ¿Se les ha concedido el plazo de quince días para alegar sobre la oportunidad? -/
  seHaConcedidoElPlazoALosInteresados : Bool := false
  /-- ¿Se ha dado el plazo de quince días a la Administración autora del acto? -/
  seHaDadoTrasladoALaAdministracion : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 237.3] ¿Puede plantearse la cuestión prejudicial? -/
def CuestionPrejudicial.puedePlantearse (c : CuestionPrejudicial) : Prop :=
  c.seHaDadoTrasladoALaAdministracion = true ∧
    (c.solicitadaPorLosInteresados = true ∨ c.seHaConcedidoElPlazoALosInteresados = true)

instance (c : CuestionPrejudicial) : Decidable c.puedePlantearse := by
  unfold CuestionPrejudicial.puedePlantearse; infer_instance

/-- [LGT 237.3] Sin el traslado a la Administración no puede plantearse, aunque la hayan pedido los
interesados. -/
theorem sin_traslado_a_la_administracion_no_hay_prejudicial (c : CuestionPrejudicial)
    (h : c.seHaDadoTrasladoALaAdministracion = false) : ¬ c.puedePlantearse := by
  unfold CuestionPrejudicial.puedePlantearse
  simp [h]

/-- [LGT 237.3] Pedida por los interesados y con traslado a la Administración, puede plantearse. -/
example :
    ({ solicitadaPorLosInteresados := true,
       seHaDadoTrasladoALaAdministracion := true } : CuestionPrejudicial).puedePlantearse := by
  decide

/-- [LGT 237.3] No pedida por los interesados ni oídos, no puede plantearse. -/
example :
    ¬ ({ solicitadaPorLosInteresados := false, seHaConcedidoElPlazoALosInteresados := false,
         seHaDadoTrasladoALaAdministracion := true } : CuestionPrejudicial).puedePlantearse := by
  decide

/-- [LGT 237.3, 3.er párrafo] El planteamiento de la cuestión prejudicial suspende el procedimiento
económico-administrativo hasta que se reciba la resolución, y con él el cómputo del plazo de prescripción
del art. 66. -/
def laPrejudicialSuspendeElProcedimiento : Bool := true

/-- [LGT 237.3] La prejudicial suspende el procedimiento y el cómputo de la prescripción. -/
theorem la_prejudicial_suspende : laPrejudicialSuspendeElProcedimiento = true := rfl

/-- [LGT 237.3] Quince días para alegar sobre la oportunidad de la prejudicial: el día 15 está en plazo
y el 16 no. -/
example : DentroDelPlazo plazoDeAlegacionesSobreLaPrejudicial 15 := by decide
example : ¬ DentroDelPlazo plazoDeAlegacionesSobreLaPrejudicial 16 := by decide

/-! ## Terminación del procedimiento (art. 238) -/

/-- [LGT 238.1] Causas de terminación del procedimiento económico-administrativo. -/
inductive CausaDeTerminacion where
  /-- Renuncia al derecho en que la reclamación se funda. -/
  | renunciaAlDerecho
  /-- Desistimiento de la petición o instancia. -/
  | desistimientoDeLaPeticion
  /-- Caducidad de la instancia. -/
  | caducidadDeLaInstancia
  /-- Satisfacción extraprocesal. -/
  | satisfaccionExtraprocesal
  /-- Resolución. -/
  | resolucion
  deriving Repr, DecidableEq

/-- [LGT 238.2] Las cuatro primeras causas dan lugar al archivo de las actuaciones; la resolución no. -/
def CausaDeTerminacion.archivaLasActuaciones : CausaDeTerminacion → Bool
  | .renunciaAlDerecho => true
  | .desistimientoDeLaPeticion => true
  | .caducidadDeLaInstancia => true
  | .satisfaccionExtraprocesal => true
  | .resolucion => false

/-- [LGT 238.2] Solo la resolución termina sin archivo. -/
theorem solo_la_resolucion_no_archiva :
    CausaDeTerminacion.archivaLasActuaciones .resolucion = false ∧
      CausaDeTerminacion.archivaLasActuaciones .renunciaAlDerecho = true := by
  decide

/-- [LGT 238.2] El acuerdo de archivo ha de ser motivado y puede adoptarse por órganos unipersonales. -/
structure AcuerdoDeArchivo where
  /-- ¿Está motivado? -/
  motivado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 238.2] El acuerdo de archivo es válido si está motivado. -/
def AcuerdoDeArchivo.valido (a : AcuerdoDeArchivo) : Prop := a.motivado = true

instance (a : AcuerdoDeArchivo) : Decidable a.valido := by
  unfold AcuerdoDeArchivo.valido; infer_instance

/-- [LGT 238.2] El acuerdo de archivo sin motivar no es válido. -/
example : ¬ ({ motivado := false } : AcuerdoDeArchivo).valido := by decide

/-- [LGT 238.2] El archivo se revisa por el recurso de anulación del art. 241 bis. -/
def recursoContraElAcuerdoDeArchivo : ClaseRecurso := .anulacion

/-- [LGT 238.2] El acuerdo de archivo se combate con el recurso de anulación. -/
theorem el_archivo_se_revisa_por_el_recurso_de_anulacion :
    recursoContraElAcuerdoDeArchivo = .anulacion := rfl

/-! ## Resolución (art. 239) -/

/-- [LGT 239.1] Excusas que el tribunal podría alegar para no resolver. -/
inductive ExcusaParaNoResolver where
  /-- Duda racional. -/
  | dudaRacional
  /-- Deficiencia en los preceptos legales. -/
  | deficienciaEnLosPreceptosLegales
  /-- Ninguna excusa. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LGT 239.1] Ninguna de las excusas del texto exime al tribunal de resolver. -/
def ExcusaParaNoResolver.exime : ExcusaParaNoResolver → Bool
  | .dudaRacional => false
  | .deficienciaEnLosPreceptosLegales => false
  | .ninguna => false

/-- [LGT 239.1] Ni la duda racional ni la deficiencia de los preceptos legales eximen de resolver. -/
theorem ninguna_excusa_exime (e : ExcusaParaNoResolver) : e.exime = false := by
  cases e <;> rfl

/-- [LGT 239.2] Contenido que ha de tener la resolución. -/
structure ContenidoDeLaResolucion where
  /-- ¿Contiene los antecedentes de hecho? -/
  antecedentesDeHecho : Bool := false
  /-- ¿Contiene los fundamentos de derecho? -/
  fundamentosDeDerecho : Bool := false
  /-- ¿Decide todas las cuestiones suscitadas en el expediente? -/
  decideTodasLasCuestiones : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 239.2] La resolución está completa si contiene antecedentes, fundamentos y decide todas las
cuestiones. -/
def ContenidoDeLaResolucion.completo (c : ContenidoDeLaResolucion) : Prop :=
  c.antecedentesDeHecho = true ∧ c.fundamentosDeDerecho = true ∧ c.decideTodasLasCuestiones = true

instance (c : ContenidoDeLaResolucion) : Decidable c.completo := by
  unfold ContenidoDeLaResolucion.completo; infer_instance

/-- [LGT 239.2] Una resolución que no decide todas las cuestiones no está completa. -/
example :
    ¬ ({ antecedentesDeHecho := true, fundamentosDeDerecho := true,
         decideTodasLasCuestiones := false } : ContenidoDeLaResolucion).completo := by
  decide

/-- [LGT 239.2] La resolución completa decide las cuestiones aunque no las hayan planteado los
interesados. -/
example :
    ({ antecedentesDeHecho := true, fundamentosDeDerecho := true,
       decideTodasLasCuestiones := true } : ContenidoDeLaResolucion).completo := by
  decide

/-- [LGT 239.3] Sentido de la resolución. -/
inductive SentidoDeLaResolucion where
  /-- Estimatoria. -/
  | estimatoria
  /-- Desestimatoria. -/
  | desestimatoria
  /-- Declaratoria de inadmisibilidad. -/
  | inadmisibilidad
  deriving Repr, DecidableEq

/-- [LGT 239.3] Motivo por el que se anula el acto impugnado. -/
inductive MotivoDeLaAnulacion where
  /-- Razón de derecho sustantivo. -/
  | razonDeDerechoSustantivo
  /-- Defecto formal que ha disminuido las posibilidades de defensa del reclamante. -/
  | defectoFormalQueDisminuyeLaDefensa
  /-- Defecto formal que no ha disminuido las posibilidades de defensa. -/
  | defectoFormalQueNoDisminuyeLaDefensa
  deriving Repr, DecidableEq

/-- [LGT 239.3] Solo el defecto formal que disminuye las posibilidades de defensa ordena la retroacción
de actuaciones al momento en que se produjo. -/
def MotivoDeLaAnulacion.ordenaRetroaccion : MotivoDeLaAnulacion → Bool
  | .razonDeDerechoSustantivo => false
  | .defectoFormalQueDisminuyeLaDefensa => true
  | .defectoFormalQueNoDisminuyeLaDefensa => false

/-- [LGT 239.3] Resolución de la reclamación. -/
structure Resolucion where
  /-- Sentido de la resolución. -/
  sentido : SentidoDeLaResolucion := .desestimatoria
  /-- Motivo por el que se anula el acto, si se anula. -/
  motivo : MotivoDeLaAnulacion := .razonDeDerechoSustantivo
  /-- Cuota antes de la resolución, en céntimos. -/
  cuotaInicial : Centimos := 0
  /-- Cuota que resulta de la resolución, en céntimos. -/
  cuotaResultante : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 239.3] La resolución estimatoria anula total o parcialmente el acto. -/
def Resolucion.anulaElActo (r : Resolucion) : Prop := r.sentido = .estimatoria

instance (r : Resolucion) : Decidable r.anulaElActo := by
  unfold Resolucion.anulaElActo; infer_instance

/-- [LGT 239.3] La resolución que anula por un defecto formal que disminuyó la defensa ordena la
retroacción de actuaciones. -/
def Resolucion.ordenaRetroaccion (r : Resolucion) : Prop :=
  r.anulaElActo ∧ r.motivo.ordenaRetroaccion = true

instance (r : Resolucion) : Decidable r.ordenaRetroaccion := by
  unfold Resolucion.ordenaRetroaccion; infer_instance

/-- [LGT 239.3] ¿Empeora la resolución la situación inicial del reclamante? -/
def Resolucion.empeora (r : Resolucion) : Prop :=
  empeoraLaSituacionInicial r.cuotaInicial r.cuotaResultante

instance (r : Resolucion) : Decidable r.empeora := by
  unfold Resolucion.empeora; infer_instance

/-- [LGT 239.3] Una estimatoria por defecto formal que disminuyó la defensa ordena retroaccionar. -/
example :
    ({ sentido := .estimatoria, motivo := .defectoFormalQueDisminuyeLaDefensa } : Resolucion).ordenaRetroaccion := by
  decide

/-- [LGT 239.3] Una estimatoria por defecto formal que no disminuyó la defensa no retroacciona. -/
example :
    ¬ ({ sentido := .estimatoria, motivo := .defectoFormalQueNoDisminuyeLaDefensa } : Resolucion).ordenaRetroaccion := by
  decide

/-- [LGT 239.3] Una desestimatoria no anula ni retroacciona. -/
example :
    ¬ ({ sentido := .desestimatoria, motivo := .defectoFormalQueDisminuyeLaDefensa } : Resolucion).ordenaRetroaccion := by
  decide

/-- [LGT 239.3] La retroacción solo se ordena en la estimación por defecto formal que disminuyó la
defensa. -/
theorem la_retroaccion_exige_defecto_que_disminuyo_la_defensa (r : Resolucion)
    (h : r.motivo = .razonDeDerechoSustantivo) : ¬ r.ordenaRetroaccion := by
  unfold Resolucion.ordenaRetroaccion MotivoDeLaAnulacion.ordenaRetroaccion
  simp [h]

/-- [LGT 239.3, 4.º párrafo] Salvo en los casos de retroacción, los actos de ejecución se notifican en el
mes siguiente a la entrada de la resolución en el registro y no se exigen intereses de demora desde que
la Administración incumple ese plazo. -/
def seExigenInteresesDeDemoraEnLaEjecucion (hayRetroaccion : Bool) (diasHastaLaNotificacion : Nat)
    (diasPorMes : Nat := 30) : Prop :=
  hayRetroaccion = false ∧
    ¬ DentroDelPlazo plazoDeNotificacionDeLaEjecucion diasHastaLaNotificacion diasPorMes

instance (b : Bool) (dias diasPorMes : Nat) :
    Decidable (seExigenInteresesDeDemoraEnLaEjecucion b dias diasPorMes) := by
  unfold seExigenInteresesDeDemoraEnLaEjecucion; infer_instance

/-- [LGT 239.3] Notificada la ejecución a los 40 días, se devengan intereses de demora. -/
example : seExigenInteresesDeDemoraEnLaEjecucion false 40 := by decide

/-- [LGT 239.3] Notificada dentro del mes, no se devengan. -/
example : ¬ seExigenInteresesDeDemoraEnLaEjecucion false 30 := by decide

/-- [LGT 239.3] Tras la retroacción, el plazo de un mes de la ejecución no juega. -/
example : ¬ seExigenInteresesDeDemoraEnLaEjecucion true 40 := by decide

/-- [LGT 239.4] Causas de inadmisibilidad de la reclamación. -/
inductive MotivoDeInadmisibilidad where
  /-- [LGT 239.4.a)] Se impugnan actos no susceptibles de reclamación o recurso. -/
  | actoNoSusceptible
  /-- [LGT 239.4.b)] La reclamación se presenta fuera de plazo. -/
  | fueraDePlazo
  /-- [LGT 239.4.c)] Falta la identificación del acto o actuación. -/
  | faltaDeIdentificacionDelActo
  /-- [LGT 239.4.d)] La petición no guarda relación con el acto recurrido. -/
  | peticionSinRelacionConElActo
  /-- [LGT 239.4.e)] Concurren defectos de legitimación o de representación. -/
  | defectosDeLegitimacionORepresentacion
  /-- [LGT 239.4.f)] Existe acto firme y consentido, reproducción o confirmación de otro firme, o cosa
  juzgada. -/
  | actoFirmeOCosaJuzgada
  deriving Repr, DecidableEq

/-- [LGT 235] [LGT 239.4] Datos de la reclamación que deciden su admisión y su resolución en única o
primera instancia. -/
structure Reclamacion where
  /-- [LGT 235.1] Días transcurridos desde el día siguiente al hecho que abre el plazo. -/
  diasDesdeLaNotificacion : Nat := 0
  /-- [LGT 227] ¿Es el acto susceptible de reclamación? -/
  actoSusceptible : Bool := true
  /-- [LGT 235.2] ¿Identifica el escrito al reclamante? -/
  identificaAlReclamante : Bool := true
  /-- [LGT 235.2] [LGT 239.4.c)] ¿Identifica el escrito el acto o actuación? -/
  identificaElActo : Bool := true
  /-- [LGT 235.2] ¿Señala domicilio para notificaciones? -/
  senalaDomicilio : Bool := true
  /-- [LGT 235.2] ¿Indica el tribunal ante el que se interpone? -/
  indicaElTribunal : Bool := true
  /-- [LGT 239.4.d)] ¿Guarda relación la petición con el acto recurrido? -/
  peticionRelacionada : Bool := true
  /-- [LGT 232] [LGT 239.4.e)] ¿Está legitimado el reclamante? -/
  legitimado : Bool := true
  /-- [LGT 232.4] [LGT 234.2] [LGT 239.4.e)] ¿Está acreditada la representación, si se actúa por ella? -/
  representacionAcreditada : Bool := true
  /-- [LGT 239.4.f)] ¿Concurre acto firme y consentido, reproducción o confirmación de otro firme, o
  cosa juzgada? -/
  actoFirmeOCosaJuzgada : Bool := false
  /-- [LGT 233] ¿Se ha acordado la suspensión del acto reclamado? -/
  suspendido : Bool := false
  /-- [LGT 239.5] ¿Se ha notificado la existencia de la reclamación al interesado? -/
  notificadaLaExistencia : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 235.1] La reclamación está en plazo si los días transcurridos no exceden del mes. -/
def Reclamacion.enPlazo (r : Reclamacion) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDeInterposicion r.diasDesdeLaNotificacion diasPorMes

instance (r : Reclamacion) (diasPorMes : Nat) : Decidable (r.enPlazo diasPorMes) := by
  unfold Reclamacion.enPlazo; infer_instance

/-- [LGT 235.2] La reclamación tiene el contenido mínimo del escrito de interposición. -/
def Reclamacion.contenidoMinimo (r : Reclamacion) : Prop :=
  r.identificaAlReclamante = true ∧ r.identificaElActo = true ∧ r.senalaDomicilio = true ∧
    r.indicaElTribunal = true

instance (r : Reclamacion) : Decidable r.contenidoMinimo := by
  unfold Reclamacion.contenidoMinimo; infer_instance

/-- [LGT 239.4.a)] Se inadmite por impugnar un acto no susceptible de reclamación. -/
def Reclamacion.inadmisiblePorActoNoSusceptible (r : Reclamacion) : Prop := r.actoSusceptible = false

instance (r : Reclamacion) : Decidable r.inadmisiblePorActoNoSusceptible :=
  inferInstanceAs (Decidable (r.actoSusceptible = false))

/-- [LGT 239.4.b)] Se inadmite por presentarse fuera de plazo. -/
def Reclamacion.inadmisiblePorFueraDePlazo (r : Reclamacion) (diasPorMes : Nat := 30) : Prop :=
  ¬ r.enPlazo diasPorMes

instance (r : Reclamacion) (diasPorMes : Nat) : Decidable (r.inadmisiblePorFueraDePlazo diasPorMes) :=
  inferInstanceAs (Decidable (¬ r.enPlazo diasPorMes))

/-- [LGT 239.4.c)] Se inadmite por falta de identificación del acto o actuación. -/
def Reclamacion.inadmisiblePorFaltaDeIdentificacion (r : Reclamacion) : Prop :=
  r.identificaElActo = false

instance (r : Reclamacion) : Decidable r.inadmisiblePorFaltaDeIdentificacion :=
  inferInstanceAs (Decidable (r.identificaElActo = false))

/-- [LGT 239.4.d)] Se inadmite porque la petición no guarda relación con el acto recurrido. -/
def Reclamacion.inadmisiblePorPeticionSinRelacion (r : Reclamacion) : Prop :=
  r.peticionRelacionada = false

instance (r : Reclamacion) : Decidable r.inadmisiblePorPeticionSinRelacion :=
  inferInstanceAs (Decidable (r.peticionRelacionada = false))

/-- [LGT 239.4.e)] Se inadmite por defectos de legitimación o de representación. -/
def Reclamacion.inadmisiblePorDefectosDeLegitimacion (r : Reclamacion) : Prop :=
  r.legitimado = false ∨ r.representacionAcreditada = false

instance (r : Reclamacion) : Decidable r.inadmisiblePorDefectosDeLegitimacion := by
  unfold Reclamacion.inadmisiblePorDefectosDeLegitimacion; infer_instance

/-- [LGT 239.4.f)] Se inadmite por acto firme y consentido, por recurrir contra la reproducción de otro
definitivo y firme o contra un confirmatorio de consentido, o por cosa juzgada. -/
def Reclamacion.inadmisiblePorActoFirmeOCosaJuzgada (r : Reclamacion) : Prop :=
  r.actoFirmeOCosaJuzgada = true

instance (r : Reclamacion) : Decidable r.inadmisiblePorActoFirmeOCosaJuzgada :=
  inferInstanceAs (Decidable (r.actoFirmeOCosaJuzgada = true))

/-- [LGT 239.4] La reclamación es inadmisible si concurre cualquiera de las causas de las letras a) a
f). -/
def Reclamacion.inadmisible (r : Reclamacion) (diasPorMes : Nat := 30) : Prop :=
  r.inadmisiblePorActoNoSusceptible ∨ r.inadmisiblePorFueraDePlazo diasPorMes ∨
    r.inadmisiblePorFaltaDeIdentificacion ∨ r.inadmisiblePorPeticionSinRelacion ∨
    r.inadmisiblePorDefectosDeLegitimacion ∨ r.inadmisiblePorActoFirmeOCosaJuzgada

instance (r : Reclamacion) (diasPorMes : Nat) : Decidable (r.inadmisible diasPorMes) := by
  unfold Reclamacion.inadmisible; infer_instance

/-- [LGT 239.4] La reclamación se admite si no concurre ninguna causa de inadmisibilidad. -/
def Reclamacion.admitida (r : Reclamacion) (diasPorMes : Nat := 30) : Prop :=
  ¬ r.inadmisible diasPorMes

instance (r : Reclamacion) (diasPorMes : Nat) : Decidable (r.admitida diasPorMes) :=
  inferInstanceAs (Decidable (¬ r.inadmisible diasPorMes))

/-- [LGT 239.4.b)] Presentada el día 31, la reclamación es inadmisible por fuera de plazo. -/
example : ({ diasDesdeLaNotificacion := 31 } : Reclamacion).inadmisible := by decide

/-- [LGT 239.4.b)] Presentada el día 30, se admite. -/
example : ({ diasDesdeLaNotificacion := 30 } : Reclamacion).admitida := by decide

/-- [LGT 239.4.a)] La reclamación contra un acto no susceptible es inadmisible. -/
example : ({ actoSusceptible := false } : Reclamacion).inadmisible := by decide

/-- [LGT 239.4.e)] El defecto de representación hace inadmisible la reclamación. -/
example : ({ representacionAcreditada := false } : Reclamacion).inadmisible := by decide

/-- [LGT 239.4.f)] El acto firme y consentido hace inadmisible la reclamación. -/
example : ({ actoFirmeOCosaJuzgada := true } : Reclamacion).inadmisible := by decide

/-- [LGT 239.4.d)] La petición sin relación con el acto hace inadmisible la reclamación. -/
example : ({ peticionRelacionada := false } : Reclamacion).inadmisible := by decide

/-- [LGT 239.4.c)] La falta de identificación del acto hace inadmisible la reclamación. -/
theorem la_falta_de_identificacion_del_acto_es_inadmisibilidad (r : Reclamacion)
    (h : r.identificaElActo = false) : r.inadmisible := by
  exact Or.inr (Or.inr (Or.inl h))

/-- [LGT 239.4.b)] Una reclamación en plazo, con todos los presupuestos, se admite. -/
theorem la_reclamacion_completa_se_admite (r : Reclamacion) (diasPorMes : Nat)
    (ha : r.actoSusceptible = true) (hp : r.enPlazo diasPorMes) (hi : r.identificaElActo = true)
    (hr : r.peticionRelacionada = true) (hl : r.legitimado = true)
    (hrep : r.representacionAcreditada = true) (hf : r.actoFirmeOCosaJuzgada = false) :
    r.admitida diasPorMes := by
  unfold Reclamacion.admitida Reclamacion.inadmisible
  simp [Reclamacion.inadmisiblePorActoNoSusceptible, Reclamacion.inadmisiblePorFueraDePlazo,
    Reclamacion.inadmisiblePorFaltaDeIdentificacion, Reclamacion.inadmisiblePorPeticionSinRelacion,
    Reclamacion.inadmisiblePorDefectosDeLegitimacion, Reclamacion.inadmisiblePorActoFirmeOCosaJuzgada,
    ha, hp, hi, hr, hl, hrep, hf]

/-- [LGT 239.5] La resolución tiene plena eficacia respecto de los interesados a quienes se notificó la
existencia de la reclamación y, tratándose de actuaciones de particulares, una vez firme vincula a la
Administración en la calificación jurídica de los hechos. -/
structure EficaciaDeLaResolucion where
  /-- ¿Se notificó la existencia de la reclamación al interesado? -/
  notificadaLaExistencia : Bool := false
  /-- ¿La reclamación es de las relativas a actuaciones u omisiones de los particulares del art. 227.4? -/
  esDeActuacionDeParticular : Bool := false
  /-- ¿Ha adquirido firmeza la resolución? -/
  haAdquiridoFirmeza : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 239.5] ¿Tiene plena eficacia respecto del interesado? -/
def EficaciaDeLaResolucion.plenaEficacia (e : EficaciaDeLaResolucion) : Prop :=
  e.notificadaLaExistencia = true

instance (e : EficaciaDeLaResolucion) : Decidable e.plenaEficacia := by
  unfold EficaciaDeLaResolucion.plenaEficacia; infer_instance

/-- [LGT 239.5] ¿Vincula a la Administración la calificación jurídica de los hechos? -/
def EficaciaDeLaResolucion.vinculaALaAdministracion (e : EficaciaDeLaResolucion) : Prop :=
  e.esDeActuacionDeParticular = true ∧ e.haAdquiridoFirmeza = true

instance (e : EficaciaDeLaResolucion) : Decidable e.vinculaALaAdministracion := by
  unfold EficaciaDeLaResolucion.vinculaALaAdministracion; infer_instance

/-- [LGT 239.5] La resolución sobre una actuación de particular vincula a la Administración una vez
firme. -/
example :
    ({ esDeActuacionDeParticular := true, haAdquiridoFirmeza := true } : EficaciaDeLaResolucion).vinculaALaAdministracion := by
  decide

/-- [LGT 239.5] Sin firmeza, la resolución sobre una actuación de particular todavía no vincula. -/
example :
    ¬ ({ esDeActuacionDeParticular := true, haAdquiridoFirmeza := false } : EficaciaDeLaResolucion).vinculaALaAdministracion := by
  decide

/-- [LGT 239.6] Reglas del art. 239.6 para que el reclamante expida la factura en nombre del reclamado
cuando la resolución que impone la obligación de expedirla no se cumple en plazo. -/
structure FacturaDelReclamante where
  /-- 1.ª) ¿Se comunica por escrito al tribunal que el fallo no se ha cumplido y que se va a emitir la
  factura? -/
  comunicaAlTribunal : Bool := false
  /-- 1.ª) ¿Se comunica al reclamado por medio que deje constancia de su recepción? -/
  comunicaAlReclamado : Bool := false
  /-- 2.ª) ¿Figura el reclamante como destinatario y el incumplidor como expedidor? -/
  figuraComoDestinatarioYElIncumplidorComoExpedidor : Bool := false
  /-- 3.ª) ¿Se remite copia al reclamado y a la Agencia Estatal de Administración Tributaria? -/
  remiteCopiaAlReclamadoYALaAgencia : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 239.6] La factura expedida por el reclamante cumple las tres reglas si cumple todas sus
exigencias. -/
def FacturaDelReclamante.cumpleLasReglas (f : FacturaDelReclamante) : Prop :=
  f.comunicaAlTribunal = true ∧ f.comunicaAlReclamado = true ∧
    f.figuraComoDestinatarioYElIncumplidorComoExpedidor = true ∧
      f.remiteCopiaAlReclamadoYALaAgencia = true

instance (f : FacturaDelReclamante) : Decidable f.cumpleLasReglas := by
  unfold FacturaDelReclamante.cumpleLasReglas; infer_instance

/-- [LGT 239.6] La factura que cumple las tres reglas es válida. -/
example :
    ({ comunicaAlTribunal := true, comunicaAlReclamado := true,
       figuraComoDestinatarioYElIncumplidorComoExpedidor := true,
       remiteCopiaAlReclamadoYALaAgencia := true } : FacturaDelReclamante).cumpleLasReglas := by
  decide

/-- [LGT 239.6] Sin comunicar al tribunal no se puede expedir la factura. -/
example :
    ¬ ({ comunicaAlTribunal := false, comunicaAlReclamado := true,
         figuraComoDestinatarioYElIncumplidorComoExpedidor := true,
         remiteCopiaAlReclamadoYALaAgencia := true } : FacturaDelReclamante).cumpleLasReglas := by
  decide

/-- [LGT 239.7] En ejecución de una resolución estimatoria contra la liquidación de una obligación
conexa, se regulariza la obligación conexa distinta de la recurrida. -/
def seRegularizaLaObligacionConexa (estimacionTotalOParcial esDelArt68_9 : Bool) : Prop :=
  estimacionTotalOParcial = true ∧ esDelArt68_9 = true

instance (a b : Bool) : Decidable (seRegularizaLaObligacionConexa a b) := by
  unfold seRegularizaLaObligacionConexa; infer_instance

/-- [LGT 239.7] Estimada la reclamación contra una obligación conexa, se regulariza la otra. -/
example : seRegularizaLaObligacionConexa true true := by decide

/-- [LGT 239.7] Desestimada la reclamación no hay nada que regularizar. -/
example : ¬ seRegularizaLaObligacionConexa false true := by decide

/-- [LGT 239.8] Destinatarios de la doctrina de los tribunales económico-administrativos. -/
inductive DestinatarioDeLaDoctrina where
  /-- Un tribunal económico-administrativo regional. -/
  | tribunalRegional
  /-- Un tribunal económico-administrativo local. -/
  | tribunalLocal
  /-- Un órgano económico-administrativo de una Comunidad Autónoma o Ciudad con Estatuto de Autonomía. -/
  | organoAutonomico
  /-- El resto de la Administración tributaria del Estado y de las Comunidades Autónomas y Ciudades. -/
  | restoDeLaAdministracion
  /-- Una Sala del propio tribunal. -/
  | salaDelPropioTribunal
  /-- Un órgano unipersonal del propio tribunal. -/
  | organoUnipersonalDelPropioTribunal
  deriving Repr, DecidableEq

/-- [LGT 239.8] La doctrina reiterada del TEAC vincula a todos los tribunales y al resto de la
Administración tributaria. -/
def DestinatarioDeLaDoctrina.vinculadoPorLaDoctrinaReiteradaDelTEAC :
    DestinatarioDeLaDoctrina → Bool
  | .tribunalRegional => true
  | .tribunalLocal => true
  | .organoAutonomico => true
  | .restoDeLaAdministracion => true
  | .salaDelPropioTribunal => true
  | .organoUnipersonalDelPropioTribunal => true

/-- [LGT 239.8] El criterio sentado por el Pleno de cada tribunal vincula a sus Salas y, con el de
ambos, a los órganos unipersonales; no alcanza a otros tribunales. -/
def DestinatarioDeLaDoctrina.vinculadoPorElCriterioDelPleno :
    DestinatarioDeLaDoctrina → Bool
  | .tribunalRegional => false
  | .tribunalLocal => false
  | .organoAutonomico => false
  | .restoDeLaAdministracion => false
  | .salaDelPropioTribunal => true
  | .organoUnipersonalDelPropioTribunal => true

/-- [LGT 239.8] La doctrina reiterada del TEAC no deja fuera a ningún destinatario. -/
theorem la_doctrina_reiterada_vincula_a_todos (d : DestinatarioDeLaDoctrina) :
    d.vinculadoPorLaDoctrinaReiteradaDelTEAC = true := by
  cases d <;> rfl

/-- [LGT 239.8] El criterio del Pleno no sale del tribunal que lo sienta. -/
theorem el_criterio_del_pleno_no_sale_del_tribunal (d : DestinatarioDeLaDoctrina)
    (h : d.vinculadoPorElCriterioDelPleno = true) :
    d = .salaDelPropioTribunal ∨ d = .organoUnipersonalDelPropioTribunal := by
  cases d <;> simp_all [DestinatarioDeLaDoctrina.vinculadoPorElCriterioDelPleno]

/-! ## Plazo de resolución (art. 240) -/

/-- [LGT 240.1] Transcurrido un año desde la interposición sin notificarse resolución expresa, el
interesado puede entender desestimada la reclamación al objeto de interponer el recurso procedente. -/
def silencioDesestimatorio (diasTranscurridos : Nat) (notificada : Bool)
    (diasPorMes : Nat := 30) : Prop :=
  notificada = false ∧ ¬ DentroDelPlazo duracionMaximaDelProcedimiento diasTranscurridos diasPorMes

instance (dias : Nat) (notificada : Bool) (diasPorMes : Nat) :
    Decidable (silencioDesestimatorio dias notificada diasPorMes) := by
  unfold silencioDesestimatorio; infer_instance

/-- [LGT 240.2] Transcurrido un año desde la iniciación de la instancia sin notificación expresa y
siempre que se haya acordado la suspensión del acto, deja de devengarse el interés de demora. -/
def cesaElDevengoDeIntereses (suspensionAcordada notificada : Bool) (diasTranscurridos : Nat)
    (diasPorMes : Nat := 30) : Prop :=
  suspensionAcordada = true ∧ notificada = false ∧
    ¬ DentroDelPlazo duracionMaximaDelProcedimiento diasTranscurridos diasPorMes

instance (a b : Bool) (dias diasPorMes : Nat) :
    Decidable (cesaElDevengoDeIntereses a b dias diasPorMes) := by
  unfold cesaElDevengoDeIntereses; infer_instance

/-- [LGT 240.1] Con la reclamación sin resolver al año, el interesado puede tenerla por desestimada. -/
example : silencioDesestimatorio 361 false := by decide

/-- [LGT 240.1] Notificada la resolución dentro del año, no hay silencio. -/
example : ¬ silencioDesestimatorio 300 true := by decide

/-- [LGT 240.1] El día en que se cumple el año todavía no hay silencio. -/
example : ¬ silencioDesestimatorio 360 false := by decide

/-- [LGT 240.2] Un año sin notificar y con suspensión acordada: cesa el devengo de intereses. -/
example : cesaElDevengoDeIntereses true false 361 := by decide

/-- [LGT 240.2] Sin suspensión acordada no cesa el devengo. -/
example : ¬ cesaElDevengoDeIntereses false false 360 := by decide

/-- [LGT 240.2] Sin un año transcurrido no cesa el devengo. -/
example : ¬ cesaElDevengoDeIntereses true false 360 := by decide

/-- [LGT 240.2] El cese del devengo exige la suspensión del acto: sin ella, los intereses de demora
siguen su curso aunque el tribunal se retrase. -/
theorem el_cese_exige_suspension (notificada : Bool) (dias diasPorMes : Nat) :
    ¬ cesaElDevengoDeIntereses false notificada dias diasPorMes := by
  unfold cesaElDevengoDeIntereses
  simp

/-- [LGT 240.1] El silencio desestimatorio no extingue el deber de resolver: el tribunal ha de dictar
resolución expresa en todo caso. -/
theorem el_silencio_no_exime_de_resolver (dias : Nat) (diasPorMes : Nat)
    (h : silencioDesestimatorio dias false diasPorMes) :
    silencioDesestimatorio dias false diasPorMes ∧
      (∀ e : ExcusaParaNoResolver, e.exime = false) :=
  ⟨h, ninguna_excusa_exime⟩

/-- [LGT 240.1, 3.er párrafo] Los plazos de los recursos se cuentan desde el día siguiente a la
notificación de la resolución expresa, no desde el año del silencio. -/
def plazoDelRecursoDesdeLaNotificacion (diasDesdeLaNotificacion : Nat) (p : Plazo)
    (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo p diasDesdeLaNotificacion diasPorMes

instance (dias : Nat) (p : Plazo) (diasPorMes : Nat) :
    Decidable (plazoDelRecursoDesdeLaNotificacion dias p diasPorMes) := by
  unfold plazoDelRecursoDesdeLaNotificacion; infer_instance

/-- [LGT 240.1] Notificada la resolución expresa al día 400, el mes de la alzada vuelve a contarse desde
la notificación: a los diez días de ella el recurso está en plazo. -/
example : plazoDelRecursoDesdeLaNotificacion 10 plazoDeAlzadaOrdinaria := by decide

/-- [LGT 240.1] Pasado el mes desde la notificación, la alzada está fuera de plazo. -/
example : ¬ plazoDelRecursoDesdeLaNotificacion 31 plazoDeAlzadaOrdinaria := by decide

/-- [LGT 240.1] El silencio desestimatorio y la resolución expresa posterior conviven: aquel abre la vía
del recurso y esta reabre el cómputo del plazo. -/
theorem el_silencio_y_la_resolucion_expresa_conviven :
    silencioDesestimatorio 361 false ∧
      plazoDelRecursoDesdeLaNotificacion 10 plazoDeAlzadaOrdinaria := by
  decide

/-- [LGT 240.1] La duración máxima del procedimiento es de un año en cualquiera de sus instancias. -/
theorem la_duracion_maxima_no_distingue_instancias :
    duracionMaximaDelProcedimiento = Plazo.anios 1 := rfl

/-! ## Procedimiento aplicable y silencio -/

/-- [LGT 234] [LGT 245] Procedimiento por el que se tramita la reclamación. -/
inductive Procedimiento where
  /-- Procedimiento general de la sección 2.ª. -/
  | general
  /-- Procedimiento abreviado de la sección 3.ª. -/
  | abreviado
  deriving Repr, DecidableEq

/-- Silencio desestimatorio de un plazo: no se ha notificado la resolución y el plazo se ha agotado. -/
def silencioDesestimatorioDe (p : Plazo) (diasTranscurridos : Nat) (notificada : Bool)
    (diasPorMes : Nat := 30) : Prop :=
  notificada = false ∧ ¬ DentroDelPlazo p diasTranscurridos diasPorMes

instance (p : Plazo) (dias : Nat) (notificada : Bool) (diasPorMes : Nat) :
    Decidable (silencioDesestimatorioDe p dias notificada diasPorMes) := by
  unfold silencioDesestimatorioDe; infer_instance

/-! ## Recurso de alzada ordinario (art. 241) -/

/-- [LGT 241.1] ¿Procede el recurso de alzada ordinario? Solo contra las resoluciones dictadas en
primera instancia por los tribunales regionales y locales y por los órganos autonómicos, y nunca contra
las del procedimiento abreviado ([LGT 248]). -/
def procedeLaAlzadaOrdinaria (origen : OrganoEA) (i : Instancia) (esAbreviado : Bool) : Prop :=
  conoceTEACEnSegundaInstancia origen i ∧ esAbreviado = false

instance (origen : OrganoEA) (i : Instancia) (a : Bool) :
    Decidable (procedeLaAlzadaOrdinaria origen i a) := by
  unfold procedeLaAlzadaOrdinaria; infer_instance

/-- [LGT 241.1] La resolución de primera instancia del TEAR se recurre en alzada ordinaria ante el
TEAC. -/
example : procedeLaAlzadaOrdinaria .tear .primera false := by decide

/-- [LGT 241.1] La resolución en única instancia no admite alzada. -/
example : ¬ procedeLaAlzadaOrdinaria .tear .unica false := by decide

/-- [LGT 248] La resolución del procedimiento abreviado no admite alzada ordinaria. -/
example : ¬ procedeLaAlzadaOrdinaria .tear .primera true := by decide

/-- [LGT 241.1] Recurso de alzada ordinario con sus datos de admisión. -/
structure AlzadaOrdinaria where
  /-- Tribunal que dictó la resolución recurrida. -/
  origen : OrganoEA := .tear
  /-- Instancia en que se dictó. -/
  instancia : Instancia := .primera
  /-- ¿Se dictó en el procedimiento abreviado? -/
  esAbreviado : Bool := false
  /-- Días transcurridos desde la notificación de la resolución. -/
  diasDesdeLaNotificacion : Nat := 0
  /-- ¿Estuvo personado el recurrente en primera instancia? -/
  estuvoPersonado : Bool := false
  /-- ¿Aporta pruebas que no pudo aportar en primera instancia? -/
  pruebasNoAportadasEnPrimera : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 241.1] ¿Se interpone dentro del mes? -/
def AlzadaOrdinaria.enPlazo (a : AlzadaOrdinaria) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDeAlzadaOrdinaria a.diasDesdeLaNotificacion diasPorMes

instance (a : AlzadaOrdinaria) (diasPorMes : Nat) : Decidable (a.enPlazo diasPorMes) := by
  unfold AlzadaOrdinaria.enPlazo; infer_instance

/-- [LGT 241.1] [LGT 248] El recurso se admite si procede y se interpone en plazo. -/
def AlzadaOrdinaria.admitida (a : AlzadaOrdinaria) (diasPorMes : Nat := 30) : Prop :=
  procedeLaAlzadaOrdinaria a.origen a.instancia a.esAbreviado ∧ a.enPlazo diasPorMes

instance (a : AlzadaOrdinaria) (diasPorMes : Nat) : Decidable (a.admitida diasPorMes) := by
  unfold AlzadaOrdinaria.admitida; infer_instance

/-- [LGT 241.2] Las pruebas solo son admisibles si no pudieron aportarse en primera instancia. -/
def AlzadaOrdinaria.pruebaAdmisible (a : AlzadaOrdinaria) : Prop :=
  a.pruebasNoAportadasEnPrimera = true

instance (a : AlzadaOrdinaria) : Decidable a.pruebaAdmisible := by
  unfold AlzadaOrdinaria.pruebaAdmisible; infer_instance

/-- [LGT 241.2] El recurrente personado en primera instancia ha de alegar en el escrito de alzada. -/
def AlzadaOrdinaria.exigeAlegaciones (a : AlzadaOrdinaria) : Prop := a.estuvoPersonado = true

instance (a : AlzadaOrdinaria) : Decidable a.exigeAlegaciones :=
  inferInstanceAs (Decidable (a.estuvoPersonado = true))

/-- [LGT 241.1] La alzada interpuesta a los 30 días está en plazo y a los 31 no. -/
example : ({ diasDesdeLaNotificacion := 30 } : AlzadaOrdinaria).enPlazo := by decide
example : ¬ ({ diasDesdeLaNotificacion := 31 } : AlzadaOrdinaria).enPlazo := by decide

/-- [LGT 241.1] [LGT 248] La alzada contra una resolución del abreviado no se admite. -/
example : ¬ ({ esAbreviado := true } : AlzadaOrdinaria).admitida := by decide

/-- [LGT 241.1] La alzada contra la resolución de primera instancia, en plazo, se admite. -/
example : ({ diasDesdeLaNotificacion := 10 } : AlzadaOrdinaria).admitida := by decide

/-- [LGT 241.2] El recurrente personado en primera instancia ha de alegar en la alzada. -/
example : ({ estuvoPersonado := true } : AlzadaOrdinaria).exigeAlegaciones := by decide

/-- [LGT 241.2] El que no estuvo personado no tiene esa carga. -/
example : ¬ ({ estuvoPersonado := false } : AlzadaOrdinaria).exigeAlegaciones := by decide

/-- [LGT 241.2] La prueba que pudo aportarse en primera instancia no es admisible en la alzada. -/
theorem la_prueba_nueva_solo_si_no_pudo_aportarse (a : AlzadaOrdinaria)
    (h : a.pruebasNoAportadasEnPrimera = false) : ¬ a.pruebaAdmisible := by
  unfold AlzadaOrdinaria.pruebaAdmisible
  simp [h]

/-- [LGT 241.3] Legitimados para interponer la alzada ordinaria. -/
inductive RecurrenteDeLaAlzada where
  /-- Los interesados. -/
  | interesado
  /-- Los Directores Generales del Ministerio de Economía y Hacienda. -/
  | directorGeneralDelMinisterio
  /-- Los Directores de Departamento de la Agencia Estatal de Administración Tributaria. -/
  | directorDeDepartamentoDeLaAgencia
  /-- Los órganos equivalentes o asimilados de las Comunidades Autónomas y Ciudades con Estatuto de
  Autonomía. -/
  | organoEquivalenteDeComunidadOCiudad
  deriving Repr, DecidableEq

/-- [LGT 241.3] Los interesados y los titulares de los órganos de la Administración que enumera el
apartado 3 están legitimados. -/
def RecurrenteDeLaAlzada.legitimado : RecurrenteDeLaAlzada → Bool
  | .interesado => true
  | .directorGeneralDelMinisterio => true
  | .directorDeDepartamentoDeLaAgencia => true
  | .organoEquivalenteDeComunidadOCiudad => true

/-- [LGT 241.3] Los cuatro legitimados del art. 241.3 pueden recurrir en alzada. -/
theorem los_cuatro_recurrentes_estan_legitimados (r : RecurrenteDeLaAlzada) :
    r.legitimado = true := by
  cases r <;> rfl

/-- [LGT 241.3] Suspensión de la ejecución de la resolución impugnada solicitada por los órganos de la
Administración: se fundamenta en indicios racionales de que el cobro se frustraría o dificultaría
gravemente y no exige garantía. -/
structure SuspensionDeLaAlzada where
  /-- ¿La solicita un órgano de la Administración con el escrito de interposición? -/
  solicitadaPorLosOrganosDeLaAdministracion : Bool := false
  /-- ¿Hay indicios racionales de que el cobro se frustraría o dificultaría gravemente? -/
  indiciosDeFrustracionDelCobro : Bool := false
  /-- ¿Se motiva suficientemente la concurrencia de esas situaciones? -/
  motivadaSuficientemente : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 241.3] ¿Procede la suspensión pedida por los órganos de la Administración? -/
def SuspensionDeLaAlzada.procede (s : SuspensionDeLaAlzada) : Prop :=
  s.solicitadaPorLosOrganosDeLaAdministracion = true ∧ s.indiciosDeFrustracionDelCobro = true ∧
    s.motivadaSuficientemente = true

instance (s : SuspensionDeLaAlzada) : Decidable s.procede := by
  unfold SuspensionDeLaAlzada.procede; infer_instance

/-- [LGT 241.3] Esta suspensión no exige la aportación de garantía. -/
def exigeGarantiaLaSuspensionDeLaAlzada : Bool := false

/-- [LGT 241.3] La suspensión de la alzada procede sin garantía. -/
theorem la_suspension_de_la_alzada_no_exige_garantia :
    exigeGarantiaLaSuspensionDeLaAlzada = false := rfl

/-- [LGT 241.3] Sin indicios de frustración del cobro no procede la suspensión pedida por la
Administración. -/
theorem sin_indicios_no_hay_suspension_de_la_alzada (s : SuspensionDeLaAlzada)
    (h : s.indiciosDeFrustracionDelCobro = false) : ¬ s.procede := by
  unfold SuspensionDeLaAlzada.procede
  simp [h]

/-- [LGT 241.3] Con la solicitud de los órganos, los indicios y la motivación, procede. -/
example :
    ({ solicitadaPorLosOrganosDeLaAdministracion := true, indiciosDeFrustracionDelCobro := true,
       motivadaSuficientemente := true } : SuspensionDeLaAlzada).procede := by
  decide

/-- [LGT 241.4] A la resolución de la alzada le es aplicable el art. 240: un año de duración máxima. -/
def plazoDeResolucionDeLaAlzada : Plazo := duracionMaximaDelProcedimiento

/-- [LGT 241.4] La alzada se resuelve en el mismo plazo de un año que la reclamación. -/
theorem la_alzada_se_resuelve_en_un_anio :
    plazoDeResolucionDeLaAlzada = duracionMaximaDelProcedimiento := rfl

/-! ## Recurso de anulación (art. 241 bis) -/

/-- [LGT 241 bis.1] Causas tasadas del recurso de anulación. -/
inductive CausaDeAnulacion where
  /-- [LGT 241 bis.1.a)] Se declaró incorrectamente la inadmisibilidad de la reclamación. -/
  | inadmisibilidadDeclaradaIncorrectamente
  /-- [LGT 241 bis.1.b)] Se declararon inexistentes las alegaciones o pruebas oportunamente
  presentadas. -/
  | alegacionesOPruebasDeclaradasInexistentes
  /-- [LGT 241 bis.1.c)] Se alega incongruencia completa y manifiesta de la resolución. -/
  | incongruenciaCompletaYManifiesta
  deriving Repr, DecidableEq

/-- [LGT 241 bis] Recurso de anulación. -/
structure RecursoDeAnulacion where
  /-- Causa que se alega. -/
  causa : CausaDeAnulacion := .inadmisibilidadDeclaradaIncorrectamente
  /-- ¿Se alega una circunstancia distinta de las tres tasadas? -/
  alegaCausaDistinta : Bool := false
  /-- ¿Se dirige contra el acuerdo de archivo de actuaciones del art. 238? -/
  contraElAcuerdoDeArchivo : Bool := false
  /-- ¿Se dirige contra la resolución de un recurso extraordinario de revisión? -/
  contraLaResolucionDeRevision : Bool := false
  /-- ¿Se dirige contra la resolución de otro recurso de anulación? -/
  contraLaResolucionDeOtraAnulacion : Bool := false
  /-- Días transcurridos desde la notificación. -/
  computo : ComputoDeDias := {}
  deriving Repr, DecidableEq

/-- [LGT 241 bis.1] [LGT 241 bis.2] [LGT 241 bis.3] ¿Procede el recurso de anulación? Solo por las tres
causas tasadas o contra el acuerdo de archivo, y nunca contra la resolución de la revisión ni contra la
de otro recurso de anulación. -/
def RecursoDeAnulacion.procede (a : RecursoDeAnulacion) : Prop :=
  a.contraLaResolucionDeRevision = false ∧ a.contraLaResolucionDeOtraAnulacion = false ∧
    (a.contraElAcuerdoDeArchivo = true ∨ a.alegaCausaDistinta = false)

instance (a : RecursoDeAnulacion) : Decidable a.procede := by
  unfold RecursoDeAnulacion.procede; infer_instance

/-- [LGT 241 bis.1] El recurso se interpone en el plazo de quince días. -/
def RecursoDeAnulacion.enPlazo (a : RecursoDeAnulacion) (c : Criterios := {}) : Prop :=
  a.computo.enPlazo 15 c

instance (a : RecursoDeAnulacion) (c : Criterios) : Decidable (a.enPlazo c) :=
  inferInstanceAs (Decidable (a.computo.enPlazo 15 c))

/-- [LGT 241 bis.1] Con una de las tres causas y en plazo, el recurso procede. -/
example :
    ({ causa := .incongruenciaCompletaYManifiesta, computo := { naturales := 10, habiles := 7 } } : RecursoDeAnulacion).procede := by
  decide

/-- [LGT 241 bis.2] El recurso procede también contra el acuerdo de archivo de actuaciones. -/
example : ({ contraElAcuerdoDeArchivo := true } : RecursoDeAnulacion).procede := by
  decide

/-- [LGT 241 bis.3] El recurso no procede frente a la resolución del extraordinario de revisión. -/
example : ¬ ({ contraLaResolucionDeRevision := true } : RecursoDeAnulacion).procede := by
  decide

/-- [LGT 241 bis.3] El recurso no se deduce de nuevo frente a su propia resolución. -/
example : ¬ ({ contraLaResolucionDeOtraAnulacion := true } : RecursoDeAnulacion).procede := by
  decide

/-- [LGT 241 bis.1] Alegar una causa distinta de las tasadas impide el recurso. -/
example : ¬ ({ alegaCausaDistinta := true } : RecursoDeAnulacion).procede := by
  decide

/-- [LGT 241 bis.1] El plazo es de quince días: a los 15 está en plazo y a los 16 no. -/
example : ({ computo := { naturales := 15, habiles := 10 } } : RecursoDeAnulacion).enPlazo := by
  decide

example : ¬ ({ computo := { naturales := 16, habiles := 10 } } : RecursoDeAnulacion).enPlazo := by
  decide

/-- [LGT 241 bis.1] Con el criterio de días hábiles, el mismo escrito de 16 días naturales y 10 hábiles
sí está en plazo. -/
theorem con_dias_habiles_el_mismo_escrito_entra :
    ({ computo := { naturales := 16, habiles := 10 } } : RecursoDeAnulacion).enPlazo
      { diasHabilesEnLosPlazosPorDias := true } := by
  decide

/-- [LGT 241 bis.4] El tribunal resuelve sin más trámite en el plazo de un mes y se entiende desestimado
en caso contrario. -/
def RecursoDeAnulacion.silencioDesestimatorio (_a : RecursoDeAnulacion) (diasTranscurridos : Nat)
    (notificada : Bool) (diasPorMes : Nat := 30) : Prop :=
  silencioDesestimatorioDe plazoDeResolucionDeLaAnulacion diasTranscurridos notificada diasPorMes

instance (a : RecursoDeAnulacion) (dias : Nat) (notificada : Bool) (diasPorMes : Nat) :
    Decidable (a.silencioDesestimatorio dias notificada diasPorMes) :=
  inferInstanceAs (Decidable (silencioDesestimatorioDe plazoDeResolucionDeLaAnulacion dias notificada diasPorMes))

/-- [LGT 241 bis.4] Sin resolver al mes, el recurso de anulación se entiende desestimado. -/
example : ({ } : RecursoDeAnulacion).silencioDesestimatorio 31 false := by decide

/-- [LGT 241 bis.4] Resuelto dentro del mes, no hay silencio. -/
example : ¬ ({ } : RecursoDeAnulacion).silencioDesestimatorio 30 false := by decide

/-- [LGT 241 bis.5] La interposición del recurso de anulación suspende el plazo de la alzada ordinaria,
que se reinicia al día siguiente de la notificación de la resolución desestimatoria. -/
def suspendeElPlazoDeLaAlzada (seInterponeAnulacion seNotificaLaDesestimacion : Bool) : Prop :=
  seInterponeAnulacion = true ∧ seNotificaLaDesestimacion = true

instance (a b : Bool) : Decidable (suspendeElPlazoDeLaAlzada a b) := by
  unfold suspendeElPlazoDeLaAlzada; infer_instance

/-- [LGT 241 bis.5] Solo cuando la anulación se desestima se reinicia el plazo de la alzada. -/
example : suspendeElPlazoDeLaAlzada true true := by decide
example : ¬ suspendeElPlazoDeLaAlzada true false := by decide

/-- [LGT 241 bis.6] Desestimada la anulación, el recurso posterior impugna tanto la resolución de la
anulación como la dictada antes por el tribunal. -/
def impugnaAmbasResoluciones (seDesestimaLaAnulacion : Bool) : Prop :=
  seDesestimaLaAnulacion = true

instance (b : Bool) : Decidable (impugnaAmbasResoluciones b) := by
  unfold impugnaAmbasResoluciones; infer_instance

/-- [LGT 241 bis.6] Desestimada la anulación, el recurso alcanza a las dos resoluciones. -/
theorem desestimada_la_anulacion_se_impugnan_las_dos :
    impugnaAmbasResoluciones true ∧ ¬ impugnaAmbasResoluciones false := by
  decide

/-! ## Recurso contra la ejecución (art. 241 ter) -/

/-- [LGT 241 ter.1] Los actos de ejecución se ajustan exactamente a los pronunciamientos de la
resolución. -/
structure ActoDeEjecucion where
  /-- Importe que ordena el pronunciamiento, en céntimos. -/
  importeDelPronunciamiento : Centimos := 0
  /-- Importe que liquida el acto de ejecución, en céntimos. -/
  importeDelActo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 241 ter.1] ¿Se ajusta el acto de ejecución al pronunciamiento? -/
def ActoDeEjecucion.seAjusta (a : ActoDeEjecucion) : Prop :=
  a.importeDelActo = a.importeDelPronunciamiento

instance (a : ActoDeEjecucion) : Decidable a.seAjusta :=
  inferInstanceAs (Decidable (a.importeDelActo = a.importeDelPronunciamiento))

/-- [LGT 241 ter.1] La ejecución que liquida más de lo ordenado no se ajusta al pronunciamiento. -/
example :
    ¬ ({ importeDelPronunciamiento := 100000, importeDelActo := 120000 } : ActoDeEjecucion).seAjusta := by
  decide

/-- [LGT 241 ter.1] La ejecución que liquida exactamente lo ordenado se ajusta. -/
example :
    ({ importeDelPronunciamiento := 100000, importeDelActo := 100000 } : ActoDeEjecucion).seAjusta := by
  decide

/-- [LGT 241 ter] Recurso contra la ejecución de las resoluciones económico-administrativas. -/
structure RecursoContraLaEjecucion where
  /-- Días transcurridos desde la notificación del acto de ejecución. -/
  diasDesdeLaNotificacion : Nat := 0
  /-- ¿Plantea cuestiones nuevas respecto de la resolución que se ejecuta? -/
  planteaCuestionesNuevas : Bool := false
  /-- ¿Se refiere a temas ya decididos por la resolución que se ejecuta? -/
  seRefiereATemasYaDecididos : Bool := false
  /-- ¿Pudo plantearse en la reclamación cuya resolución se ejecuta? -/
  pudoPlantearseEnLaReclamacion : Bool := false
  /-- ¿La resolución ordenó la retroacción de actuaciones? -/
  huboRetroaccion : Bool := false
  /-- Cuantía de la reclamación inicial, en céntimos. -/
  cuantia : Centimos := 0
  /-- Umbral reglamentario de la reclamación inicial, en céntimos. -/
  umbralReglamentario : Centimos := 0
  /-- ¿Concurre alguna de las causas de inadmisibilidad del art. 239.4? -/
  concurreCausaDeInadmisibilidad : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 241 ter.4] ¿Se interpone dentro del mes siguiente a la notificación del acto? -/
def RecursoContraLaEjecucion.enPlazo (r : RecursoContraLaEjecucion) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDelRecursoContraLaEjecucion r.diasDesdeLaNotificacion diasPorMes

instance (r : RecursoContraLaEjecucion) (diasPorMes : Nat) : Decidable (r.enPlazo diasPorMes) := by
  unfold RecursoContraLaEjecucion.enPlazo; infer_instance

/-- [LGT 241 ter.5] El recurso se tramita por el procedimiento abreviado, salvo que la resolución haya
ordenado la retroacción, en cuyo caso se sigue el abreviado o el general según la cuantía de la
reclamación inicial. -/
def RecursoContraLaEjecucion.procedimiento (r : RecursoContraLaEjecucion) : Procedimiento :=
  if r.huboRetroaccion && r.umbralReglamentario ≤ r.cuantia then .general else .abreviado

/-- [LGT 241 ter.5] Sin retroacción, el recurso va por el abreviado aunque la cuantía sea alta. -/
example : ({ cuantia := 900000, umbralReglamentario := 600000 } : RecursoContraLaEjecucion).procedimiento = .abreviado := by
  decide

/-- [LGT 241 ter.5] Con retroacción y cuantía superior al umbral, va por el general. -/
example :
    ({ huboRetroaccion := true, cuantia := 900000,
       umbralReglamentario := 600000 } : RecursoContraLaEjecucion).procedimiento = .general := by
  decide

/-- [LGT 241 ter.5] Con retroacción y cuantía inferior al umbral, sigue el abreviado. -/
example :
    ({ huboRetroaccion := true, cuantia := 100000,
       umbralReglamentario := 600000 } : RecursoContraLaEjecucion).procedimiento = .abreviado := by
  decide

/-- [LGT 241 ter.6] No se admite la suspensión del acto recurrido cuando no se plantean cuestiones
nuevas respecto de la resolución que se ejecuta. -/
def RecursoContraLaEjecucion.admiteSuspension (r : RecursoContraLaEjecucion) : Prop :=
  r.planteaCuestionesNuevas = true

instance (r : RecursoContraLaEjecucion) : Decidable r.admiteSuspension :=
  inferInstanceAs (Decidable (r.planteaCuestionesNuevas = true))

/-- [LGT 241 ter.6] Sin cuestiones nuevas no hay suspensión. -/
example : ¬ ({ planteaCuestionesNuevas := false } : RecursoContraLaEjecucion).admiteSuspension := by
  decide

/-- [LGT 241 ter.6] Con cuestiones nuevas, la suspensión es posible. -/
example : ({ planteaCuestionesNuevas := true } : RecursoContraLaEjecucion).admiteSuspension := by
  decide

/-- [LGT 241 ter.7] No cabe recurso de reposición previo al recurso contra la ejecución. -/
def cabeReposicionPreviaAlRecursoContraLaEjecucion : Bool := false

/-- [LGT 241 ter.7] La reposición previa no cabe. -/
theorem no_cabe_reposicion_previa_contra_la_ejecucion :
    cabeReposicionPreviaAlRecursoContraLaEjecucion = false := rfl

/-- [LGT 241 ter.8] Se declara la inadmisibilidad respecto de las cuestiones ya decididas, de las que
pudieron plantearse en la reclamación y de las que incurren en el art. 239.4. -/
def RecursoContraLaEjecucion.inadmisible (r : RecursoContraLaEjecucion) : Prop :=
  r.seRefiereATemasYaDecididos = true ∨ r.pudoPlantearseEnLaReclamacion = true ∨
    r.concurreCausaDeInadmisibilidad = true

instance (r : RecursoContraLaEjecucion) : Decidable r.inadmisible := by
  unfold RecursoContraLaEjecucion.inadmisible; infer_instance

/-- [LGT 241 ter.8] Las cuestiones ya decididas no se vuelven a plantear. -/
example : ({ seRefiereATemasYaDecididos := true } : RecursoContraLaEjecucion).inadmisible := by
  decide

/-- [LGT 241 ter.8] Las cuestiones que pudieron plantearse antes tampoco. -/
example : ({ pudoPlantearseEnLaReclamacion := true } : RecursoContraLaEjecucion).inadmisible := by
  decide

/-- [LGT 241 ter.4] Un recurso con cuestiones nuevas y en plazo no es inadmisible. -/
example :
    ¬ ({ diasDesdeLaNotificacion := 10, planteaCuestionesNuevas := true } : RecursoContraLaEjecucion).inadmisible := by
  decide

/-- [LGT 241 ter.3] Es competente el órgano del tribunal que hubiera dictado la resolución que se
ejecuta. -/
def organoCompetenteDelRecursoContraLaEjecucion (o : OrganoEA) : OrganoEA := o

/-- [LGT 241 ter.3] El recurso contra la ejecución no cambia de tribunal. -/
theorem el_recurso_contra_la_ejecucion_no_cambia_de_tribunal (o : OrganoEA) :
    organoCompetenteDelRecursoContraLaEjecucion o = o := rfl

/-! ## Recurso extraordinario de alzada para la unificación de criterio (art. 242) -/

/-- [LGT 242.1] Legitimados para el recurso extraordinario de alzada para la unificación de criterio: los
Directores Generales del Ministerio de Economía y Hacienda, los Directores de Departamento de la Agencia
Estatal de Administración Tributaria y los órganos equivalentes o asimilados de las Comunidades
Autónomas y Ciudades con Estatuto de Autonomía. Los interesados no lo están. -/
inductive RecurrenteDeLaUnificacion where
  /-- Un Director General del Ministerio de Economía y Hacienda. -/
  | directorGeneralDelMinisterio
  /-- Un Director de Departamento de la Agencia Estatal de Administración Tributaria. -/
  | directorDeDepartamentoDeLaAgencia
  /-- Un órgano equivalente o asimilado de una Comunidad Autónoma o Ciudad con Estatuto de Autonomía. -/
  | organoEquivalenteDeComunidadOCiudad
  /-- Un interesado. -/
  | interesado
  deriving Repr, DecidableEq

/-- [LGT 242.1] Solo los órganos de la Administración que enumera el apartado 1 están legitimados. -/
def RecurrenteDeLaUnificacion.legitimado : RecurrenteDeLaUnificacion → Bool
  | .directorGeneralDelMinisterio => true
  | .directorDeDepartamentoDeLaAgencia => true
  | .organoEquivalenteDeComunidadOCiudad => true
  | .interesado => false

/-- [LGT 242.1] Recurso extraordinario de alzada para la unificación de criterio. -/
structure UnificacionDeCriterio where
  /-- Tribunal que dictó la resolución. -/
  origen : OrganoEA := .tear
  /-- Instancia en que se dictó. -/
  instancia : Instancia := .unica
  /-- ¿Es la resolución susceptible de recurso de alzada ordinario? -/
  susceptibleDeAlzadaOrdinaria : Bool := false
  /-- Quién recurre. -/
  recurrente : RecurrenteDeLaUnificacion := .directorGeneralDelMinisterio
  /-- ¿Estima el órgano que la resolución es gravemente dañosa y errónea? -/
  gravementeDanosaYErronea : Bool := false
  /-- ¿Aplica la resolución criterios distintos a los de otras resoluciones? -/
  aplicaCriteriosDistintos : Bool := false
  /-- Días desde la notificación o, en su defecto, desde el conocimiento del contenido esencial. -/
  diasDesdeLaNotificacion : Nat := 0
  /-- ¿Se ha notificado la resolución al órgano legitimado? -/
  notificadaAlOrganoLegitimado : Bool := true
  /-- ¿Se acompaña el documento acreditativo de la notificación o del conocimiento? -/
  acompaniaDocumentoAcreditativo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 242.1] ¿Procede el recurso? Solo contra resoluciones de los tribunales regionales y locales y
de los órganos autonómicos que no sean susceptibles de alzada ordinaria —o dictadas en única instancia
por los autonómicos—, por un órgano legitimado y por ser la resolución gravemente dañosa y errónea o
aplicar criterios distintos. La resolución autonómica dictada en primera instancia sí es susceptible de
alzada ordinaria ([LGT 229.1.c)]), de modo que se combate por esa vía y no por la de unificación. -/
def UnificacionDeCriterio.procede (u : UnificacionDeCriterio) : Prop :=
  u.recurrente.legitimado = true ∧
    (u.origen = .tear ∨ u.origen = .teal ∨ u.origen = .organoDeComunidadOCiudad) ∧
    (u.susceptibleDeAlzadaOrdinaria = false ∨
      (u.origen = .organoDeComunidadOCiudad ∧ u.instancia = .unica)) ∧
    (u.gravementeDanosaYErronea = true ∨ u.aplicaCriteriosDistintos = true)

instance (u : UnificacionDeCriterio) : Decidable u.procede := by
  unfold UnificacionDeCriterio.procede; infer_instance

/-- [LGT 242.2] El plazo es de tres meses. -/
def UnificacionDeCriterio.enPlazo (u : UnificacionDeCriterio) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDeLaUnificacionDeCriterio u.diasDesdeLaNotificacion diasPorMes

instance (u : UnificacionDeCriterio) (diasPorMes : Nat) : Decidable (u.enPlazo diasPorMes) := by
  unfold UnificacionDeCriterio.enPlazo; infer_instance

/-- [LGT 242.2] ¿Se aporta el documento acreditativo de la notificación o del conocimiento? -/
def UnificacionDeCriterio.acreditado (u : UnificacionDeCriterio) : Prop :=
  u.acompaniaDocumentoAcreditativo = true

instance (u : UnificacionDeCriterio) : Decidable u.acreditado :=
  inferInstanceAs (Decidable (u.acompaniaDocumentoAcreditativo = true))

/-- [LGT 242.1] La resolución gravemente dañosa y errónea de un TEAR, recurrida por un Director General,
da lugar al recurso. -/
example :
    ({ gravementeDanosaYErronea := true } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] Los interesados no pueden interponer este recurso extraordinario. -/
example : ¬ ({ recurrente := .interesado, gravementeDanosaYErronea := true } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] Sin criterios distintos ni el carácter gravemente dañoso y erróneo no procede. -/
example : ¬ ({ } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] Una resolución susceptible de alzada ordinaria no se combate por esta vía. -/
example :
    ¬ ({ susceptibleDeAlzadaOrdinaria := true, gravementeDanosaYErronea := true } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] La resolución del órgano autonómico en única instancia sí, aunque no sea susceptible de
alzada ordinaria. -/
example :
    ({ origen := .organoDeComunidadOCiudad, instancia := .unica,
       aplicaCriteriosDistintos := true } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] La resolución autonómica dictada en primera instancia es susceptible de alzada ordinaria
([LGT 229.1.c)]): se recurre por esa vía y no por la unificación de criterio. -/
example :
    ¬ ({ origen := .organoDeComunidadOCiudad, instancia := .primera,
         susceptibleDeAlzadaOrdinaria := true,
         aplicaCriteriosDistintos := true } : UnificacionDeCriterio).procede := by
  decide

/-- [LGT 242.1] [LGT 229.1.c)] La resolución autonómica de primera instancia susceptible de alzada
ordinaria queda fuera del recurso de unificación de criterio. -/
theorem la_resolucion_autonomica_de_primera_instancia_va_a_la_alzada (u : UnificacionDeCriterio)
    (horigen : u.origen = .organoDeComunidadOCiudad) (hinstancia : u.instancia = .primera)
    (halzada : u.susceptibleDeAlzadaOrdinaria = true) : ¬ u.procede := by
  unfold UnificacionDeCriterio.procede
  simp [horigen, hinstancia, halzada]

/-- [LGT 242.2] Tres meses: el día 90 está en plazo y el 91 no. -/
example : ({ diasDesdeLaNotificacion := 90 } : UnificacionDeCriterio).enPlazo := by decide
example : ¬ ({ diasDesdeLaNotificacion := 91 } : UnificacionDeCriterio).enPlazo := by decide

/-- [LGT 242.2] Hecho desde el que se cuenta el plazo de tres meses del recurso de unificación de
criterio. -/
inductive HechoQueAbreElPlazoDeLaUnificacion where
  /-- La notificación de la resolución al órgano legitimado. -/
  | notificacionDeLaResolucion
  /-- El conocimiento del contenido esencial de la resolución por cualquier medio, cuando no se notificó
  al órgano legitimado. -/
  | conocimientoDelContenidoEsencial
  deriving Repr, DecidableEq

/-- [LGT 242.2] El plazo se cuenta desde la notificación y, si la resolución no se notificó al órgano
legitimado, desde que tuvo conocimiento de su contenido esencial. -/
def inicioDelPlazoDeLaUnificacion (notificadaAlOrganoLegitimado : Bool) :
    HechoQueAbreElPlazoDeLaUnificacion :=
  if notificadaAlOrganoLegitimado then .notificacionDeLaResolucion
  else .conocimientoDelContenidoEsencial

/-- [LGT 242.2] Notificada la resolución al órgano legitimado, el plazo corre desde la notificación. -/
example : inicioDelPlazoDeLaUnificacion true = .notificacionDeLaResolucion := by decide

/-- [LGT 242.2] Sin notificación al órgano legitimado, el plazo corre desde el conocimiento del
contenido esencial. -/
example : inicioDelPlazoDeLaUnificacion false = .conocimientoDelContenidoEsencial := by decide

/-- [LGT 242.2] El documento acreditativo de la notificación o del conocimiento se acompaña al escrito. -/
theorem el_documento_acreditativo_se_acompana (u : UnificacionDeCriterio)
    (h : u.acompaniaDocumentoAcreditativo = true) : u.acreditado := h

/-- [LGT 242.2] Sin el documento acreditativo el escrito no está completo. -/
example : ¬ ({ acompaniaDocumentoAcreditativo := false } : UnificacionDeCriterio).acreditado := by decide

/-- [LGT 242.3] La resolución se dicta en el plazo de tres meses, respeta la situación jurídica
particular derivada de la resolución recurrida y fija la doctrina aplicable. -/
def respetaLaSituacionJuridicaParticular : Bool := true

/-- [LGT 242.3] La resolución del recurso respeta la situación jurídica particular. -/
theorem la_unificacion_respeta_la_situacion_particular :
    respetaLaSituacionJuridicaParticular = true := rfl

/-- [LGT 242.3] El plazo para resolver es de tres meses. -/
theorem la_unificacion_de_criterio_se_resuelve_en_tres_meses :
    plazoDeResolucionDeLaUnificacionDeCriterio = Plazo.meses 3 := rfl

/-- [LGT 242.4] Los criterios establecidos en estas resoluciones son vinculantes para los tribunales
económico-administrativos, para los órganos autonómicos y para el resto de la Administración tributaria.
-/
def RecursoDeUnificacionDeCriterio.vinculante : Bool := true

/-- [LGT 242.4] Los criterios de la unificación vinculan a todos los tribunales y a la Administración. -/
theorem los_criterios_de_la_unificacion_vinculan :
    RecursoDeUnificacionDeCriterio.vinculante = true := rfl

/-! ## Recurso extraordinario para la unificación de doctrina (art. 243) -/

/-- [LGT 243.1] Legitimados para el recurso extraordinario para la unificación de doctrina contra las
resoluciones del TEAC. -/
inductive RecurrenteDeLaDoctrina where
  /-- El Director General de Tributos del Ministerio de Economía y Hacienda. -/
  | directorGeneralDeTributosDelMinisterio
  /-- Los Directores Generales de Tributos de las Comunidades Autónomas y Ciudades con Estatuto de
  Autonomía, cuando el recurso tenga su origen en una resolución de un órgano dependiente de ellas. -/
  | directorGeneralDeTributosDeComunidadOCiudad
  /-- Un interesado. -/
  | interesado
  deriving Repr, DecidableEq

/-- [LGT 243.1] Solo los Directores Generales de Tributos están legitimados; los interesados no. -/
def RecurrenteDeLaDoctrina.legitimado : RecurrenteDeLaDoctrina → Bool
  | .directorGeneralDeTributosDelMinisterio => true
  | .directorGeneralDeTributosDeComunidadOCiudad => true
  | .interesado => false

/-- [LGT 243.1] ¿Procede el recurso? Solo contra resoluciones en materia tributaria del TEAC, por un
Director General de Tributos en desacuerdo con su contenido y, si es el de una Comunidad Autónoma o
Ciudad con Estatuto de Autonomía, solo cuando el recurso tenga su origen en una resolución de un órgano
dependiente de ella. -/
def procedeLaUnificacionDeDoctrina (origen : OrganoEA) (recurrente : RecurrenteDeLaDoctrina)
    (enDesacuerdoConElContenido : Bool) (origenEnOrganoDeLaComunidad : Bool := false) : Prop :=
  origen = .teac ∧ recurrente.legitimado = true ∧ enDesacuerdoConElContenido = true ∧
    (recurrente ≠ .directorGeneralDeTributosDeComunidadOCiudad ∨ origenEnOrganoDeLaComunidad = true)

instance (origen : OrganoEA) (recurrente : RecurrenteDeLaDoctrina) (b c : Bool) :
    Decidable (procedeLaUnificacionDeDoctrina origen recurrente b c) := by
  unfold procedeLaUnificacionDeDoctrina; infer_instance

/-- [LGT 243.1] El Director General de Tributos del Ministerio, en desacuerdo con una resolución del
TEAC, puede interponer el recurso. -/
example :
    procedeLaUnificacionDeDoctrina .teac .directorGeneralDeTributosDelMinisterio true := by
  decide

/-- [LGT 243.1] El recurso se dirige contra resoluciones del TEAC: la del TEAR no abre esta vía. -/
example :
    ¬ procedeLaUnificacionDeDoctrina .tear .directorGeneralDeTributosDelMinisterio true := by
  decide

/-- [LGT 243.1] Los interesados no pueden interponer el recurso de unificación de doctrina. -/
example : ¬ procedeLaUnificacionDeDoctrina .teac .interesado true := by
  decide

/-- [LGT 243.1] Sin desacuerdo con el contenido de la resolución no hay recurso. -/
example :
    ¬ procedeLaUnificacionDeDoctrina .teac .directorGeneralDeTributosDelMinisterio false := by
  decide

/-- [LGT 243.1] El Director General de Tributos de una Comunidad Autónoma necesita que el recurso tenga
su origen en una resolución de un órgano dependiente de ella. -/
example :
    ¬ procedeLaUnificacionDeDoctrina .teac .directorGeneralDeTributosDeComunidadOCiudad true false := by
  decide

/-- [LGT 243.1] Con ese origen, el Director General autonómico puede recurrir. -/
example :
    procedeLaUnificacionDeDoctrina .teac .directorGeneralDeTributosDeComunidadOCiudad true true := by
  decide

/-- [LGT 243.1] El recurso exige desacuerdo con el contenido de una resolución del TEAC. -/
theorem el_recurso_de_doctrina_exige_el_teac (origen : OrganoEA) (recurrente : RecurrenteDeLaDoctrina)
    (b c : Bool) (h : origen ≠ .teac) : ¬ procedeLaUnificacionDeDoctrina origen recurrente b c := by
  unfold procedeLaUnificacionDeDoctrina
  simp [h]

/-- [LGT 243.2] Composición de la Sala Especial para la Unificación de Doctrina. -/
structure SalaEspecial where
  /-- Presidentes del TEAC que la presiden. -/
  presidenteDelTEAC : Nat := 1
  /-- Vocales del TEAC. -/
  vocalesDelTEAC : Nat := 3
  /-- Directores Generales de Tributos del Ministerio. -/
  directorGeneralDeTributos : Nat := 1
  /-- Directores Generales de la Agencia Estatal de Administración Tributaria. -/
  directorGeneralDeLaAgencia : Nat := 1
  /-- Director General o Director del Departamento del que dependa el órgano autor del acto. -/
  directorDelDepartamento : Nat := 1
  /-- Presidentes del Consejo para la Defensa del Contribuyente. -/
  presidenteDelConsejoParaLaDefensaDelContribuyente : Nat := 1
  deriving Repr, DecidableEq

/-- [LGT 243.2] Número de integrantes de la Sala Especial. -/
def SalaEspecial.miembros (s : SalaEspecial) : Nat :=
  s.presidenteDelTEAC + s.vocalesDelTEAC + s.directorGeneralDeTributos +
    s.directorGeneralDeLaAgencia + s.directorDelDepartamento +
      s.presidenteDelConsejoParaLaDefensaDelContribuyente

/-- [LGT 243.2] La composición legal de la Sala Especial: un Presidente del TEAC, tres vocales del TEAC
y los cuatro cargos que el apartado 2 enumera. -/
def SalaEspecial.completa (s : SalaEspecial) : Prop :=
  s.presidenteDelTEAC = 1 ∧ s.vocalesDelTEAC = 3 ∧ s.directorGeneralDeTributos = 1 ∧
    s.directorGeneralDeLaAgencia = 1 ∧ s.directorDelDepartamento = 1 ∧
      s.presidenteDelConsejoParaLaDefensaDelContribuyente = 1

instance (s : SalaEspecial) : Decidable s.completa := by
  unfold SalaEspecial.completa; infer_instance

/-- [LGT 243.2] La Sala Especial tiene ocho miembros: el Presidente del TEAC, tres vocales y los cuatro
cargos del apartado 2. -/
theorem la_sala_especial_tiene_ocho_miembros : ({ } : SalaEspecial).miembros = 8 := by decide

/-- [LGT 243.2] La composición legal es la de ocho miembros. -/
example : ({ } : SalaEspecial).completa := by decide

/-- [LGT 243.2] Con dos vocales en lugar de tres la Sala no está completa. -/
example : ¬ ({ vocalesDelTEAC := 2 } : SalaEspecial).completa := by decide

/-- [LGT 243.3] Votación de la Sala Especial. -/
structure VotacionDeLaSala where
  /-- Votos a favor de la doctrina propuesta. -/
  aFavor : Nat := 0
  /-- Votos en contra. -/
  enContra : Nat := 0
  /-- ¿Vota a favor el Presidente, que tiene voto de calidad? -/
  elPresidenteVotaAFavor : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 243.3] La resolución se adopta por decisión mayoritaria y, en caso de empate, decide el voto de
calidad del Presidente. -/
def VotacionDeLaSala.aprueba (v : VotacionDeLaSala) : Bool :=
  if v.enContra < v.aFavor then true
  else if v.aFavor < v.enContra then false
  else v.elPresidenteVotaAFavor

/-- [LGT 243.3] Cinco votos contra tres: la doctrina se aprueba. -/
example : ({ aFavor := 5, enContra := 3 } : VotacionDeLaSala).aprueba = true := by decide

/-- [LGT 243.3] Tres votos contra cinco: la doctrina no se aprueba. -/
example : ({ aFavor := 3, enContra := 5 } : VotacionDeLaSala).aprueba = false := by decide

/-- [LGT 243.3] En caso de empate decide el voto de calidad del Presidente. -/
theorem el_empate_lo_decide_el_presidente (aFavor : Nat) :
    ({ aFavor := aFavor, enContra := aFavor, elPresidenteVotaAFavor := true } : VotacionDeLaSala).aprueba = true ∧
      ({ aFavor := aFavor, enContra := aFavor, elPresidenteVotaAFavor := false } : VotacionDeLaSala).aprueba = false := by
  unfold VotacionDeLaSala.aprueba
  simp

/-- [LGT 243.4] La resolución se dicta en el plazo de seis meses, respeta la situación jurídica
particular derivada de la resolución recurrida y establece la doctrina aplicable. -/
theorem la_unificacion_de_doctrina_se_resuelve_en_seis_meses :
    plazoDeResolucionDeLaUnificacionDeDoctrina = Plazo.meses 6 := rfl

/-- [LGT 243.4] La doctrina de la Sala Especial respeta la situación jurídica particular. -/
theorem la_doctrina_respeta_la_situacion_particular :
    respetaLaSituacionJuridicaParticular = true := rfl

/-- [LGT 243.5] La doctrina establecida es vinculante para los tribunales económico-administrativos, para
los órganos autonómicos y para el resto de la Administración tributaria. -/
def RecursoDeUnificacionDeDoctrina.vinculante : Bool := true

/-- [LGT 243.5] La doctrina de la unificación vincula a todos los tribunales y a la Administración. -/
theorem la_doctrina_de_la_unificacion_vincula :
    RecursoDeUnificacionDeDoctrina.vinculante = true := rfl

/-! ## Recurso extraordinario de revisión (art. 244) -/

/-- [LGT 244.1] Causas tasadas del recurso extraordinario de revisión. -/
inductive CausaDeRevision where
  /-- [LGT 244.1.a)] Aparición de documentos de valor esencial posteriores al acto o de imposible
  aportación al tiempo de dictarse, que evidencien el error cometido. -/
  | documentosEsencialesPosterioresODeImposibleAportacion
  /-- [LGT 244.1.b)] Documentos o testimonios declarados falsos por sentencia judicial firme. -/
  | documentosOTestimoniosDeclaradosFalsos
  /-- [LGT 244.1.c)] Acto dictado como consecuencia de prevaricación, cohecho, violencia, maquinación
  fraudulenta u otra conducta punible declarada por sentencia judicial firme. -/
  | prevaricacionCohechoViolenciaOMaquinacion
  deriving Repr, DecidableEq

/-- [LGT 244] Recurso extraordinario de revisión. -/
structure Revision where
  /-- Causa que se alega. -/
  causa : CausaDeRevision := .documentosEsencialesPosterioresODeImposibleAportacion
  /-- ¿Se interpone contra un acto firme de la Administración o una resolución firme de un órgano
  económico-administrativo? -/
  actoFirme : Bool := true
  /-- ¿Se alega una circunstancia distinta de las tres tasadas? -/
  alegaCircunstanciaDistinta : Bool := false
  /-- ¿Hay sentencia judicial firme que declare los hechos de las letras b) y c)? -/
  sentenciaJudicialFirme : Bool := true
  /-- Días desde el conocimiento de los documentos o desde que quedó firme la sentencia. -/
  diasDesdeElConocimientoOFirmeza : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 244.1] [LGT 244.3] ¿Procede el recurso? Contra actos y resoluciones firmes, por una de las tres
causas; alegar circunstancias distintas determina la inadmisibilidad. Las causas de las letras b) y c)
exigen además sentencia judicial firme que declare los hechos: la falsedad de los documentos o
testimonios ([LGT 244.1.b)]) o la prevaricación, el cohecho, la violencia, la maquinación fraudulenta u
otra conducta punible ([LGT 244.1.c)]). -/
def Revision.procede (r : Revision) : Prop :=
  r.actoFirme = true ∧ r.alegaCircunstanciaDistinta = false ∧
    (r.causa = .documentosEsencialesPosterioresODeImposibleAportacion ∨
      r.sentenciaJudicialFirme = true)

instance (r : Revision) : Decidable r.procede := by
  unfold Revision.procede; infer_instance

/-- [LGT 244.3] El recurso es inadmisible cuando se alegan circunstancias distintas de las del apartado
1. -/
def Revision.inadmisible (r : Revision) : Prop := r.alegaCircunstanciaDistinta = true

instance (r : Revision) : Decidable r.inadmisible :=
  inferInstanceAs (Decidable (r.alegaCircunstanciaDistinta = true))

/-- [LGT 244.5] El recurso se interpone en el plazo de tres meses desde el conocimiento de los documentos
o desde que quedó firme la sentencia. -/
def Revision.enPlazo (r : Revision) (diasPorMes : Nat := 30) : Prop :=
  DentroDelPlazo plazoDelRecursoDeRevision r.diasDesdeElConocimientoOFirmeza diasPorMes

instance (r : Revision) (diasPorMes : Nat) : Decidable (r.enPlazo diasPorMes) := by
  unfold Revision.enPlazo; infer_instance

/-- [LGT 244.4] El TEAC es el competente para resolver el recurso de revisión. -/
theorem el_teac_resuelve_la_revision : organoCompetenteDeLaRevision = .teac := rfl

/-- [LGT 244.6] La resolución se dicta en el plazo de seis meses y, transcurrido sin notificación, el
interesado puede entenderlo desestimado. -/
theorem la_revision_se_resuelve_en_seis_meses :
    plazoDeResolucionDeLaRevision = Plazo.meses 6 := rfl

/-- [LGT 244.6] Sin resolver a los seis meses, el recurso de revisión se entiende desestimado. -/
example : silencioDesestimatorioDe plazoDeResolucionDeLaRevision 181 false := by decide

/-- [LGT 244.6] Resuelto dentro de los seis meses, no hay silencio. -/
example : ¬ silencioDesestimatorioDe plazoDeResolucionDeLaRevision 180 false := by decide

/-- [LGT 244.1.a)] La aparición de documentos esenciales posteriores da lugar al recurso. -/
example :
    ({ causa := .documentosEsencialesPosterioresODeImposibleAportacion } : Revision).procede := by
  decide

/-- [LGT 244.1.b)] Con sentencia judicial firme que declare falsos los documentos o testimonios, el
recurso procede. -/
example :
    ({ causa := .documentosOTestimoniosDeclaradosFalsos, sentenciaJudicialFirme := true } :
        Revision).procede := by
  decide

/-- [LGT 244.1.c)] Sin sentencia judicial firme que declare la prevaricación, el cohecho, la violencia o
la maquinación fraudulenta, el recurso no procede. -/
example :
    ¬ ({ causa := .prevaricacionCohechoViolenciaOMaquinacion, sentenciaJudicialFirme := false } :
        Revision).procede := by
  decide

/-- [LGT 244.3] Alegar circunstancias distintas de las tasadas es motivo de inadmisibilidad. -/
example : ({ alegaCircunstanciaDistinta := true } : Revision).inadmisible := by
  decide

/-- [LGT 244.1] El recurso exige acto o resolución firme. -/
theorem la_revision_exige_acto_firme (r : Revision) (h : r.actoFirme = false) : ¬ r.procede := by
  unfold Revision.procede
  simp [h]

/-- [LGT 244.1.b)] [LGT 244.1.c)] Las causas de las letras b) y c) exigen sentencia judicial firme: sin
ella el recurso no procede aunque el acto sea firme y no se alegue circunstancia distinta. -/
theorem la_sentencia_judicial_firme_es_presupuesto_de_las_causas_b_y_c (r : Revision)
    (hcausa : r.causa = .documentosOTestimoniosDeclaradosFalsos ∨
      r.causa = .prevaricacionCohechoViolenciaOMaquinacion)
    (hsentencia : r.sentenciaJudicialFirme = false) : ¬ r.procede := by
  unfold Revision.procede
  rcases hcausa with hcausa | hcausa <;> simp [hcausa, hsentencia]

/-- [LGT 244.3] La circunstancia distinta de las tasadas hace inadmisible el recurso, y con ello no
procede. -/
theorem la_circunstancia_distinta_no_procede (r : Revision)
    (h : r.alegaCircunstanciaDistinta = true) : r.inadmisible ∧ ¬ r.procede := by
  refine ⟨h, ?_⟩
  unfold Revision.procede
  simp [h]

/-- [LGT 244.5] Tres meses: el día 90 está en plazo y el 91 no. -/
example : ({ diasDesdeElConocimientoOFirmeza := 90 } : Revision).enPlazo := by decide
example : ¬ ({ diasDesdeElConocimientoOFirmeza := 91 } : Revision).enPlazo := by decide

/-! ## Procedimiento abreviado: ámbito de aplicación (art. 245) -/

/-- [LGT 245.1] El procedimiento abreviado se aplica a las reclamaciones de cuantía inferior a la que se
determine reglamentariamente. -/
def procedeElAbreviado (cuantia umbralReglamentario : Centimos) : Prop :=
  cuantia < umbralReglamentario

instance (a b : Centimos) : Decidable (procedeElAbreviado a b) :=
  inferInstanceAs (Decidable (a < b))

/-- [LGT 245.1] Con una cuantía inferior al umbral, la reclamación va por el abreviado. -/
example : procedeElAbreviado 599999 600000 := by decide

/-- [LGT 245.1] La cuantía igual al umbral no es «inferior»: va por el procedimiento general. -/
example : ¬ procedeElAbreviado 600000 600000 := by decide

/-- [LGT 245.1] [LGT 229.2.a)] El mismo importe igual al umbral se tramita por el procedimiento general
pero se resuelve en única instancia: el art. 229.2.a) dice «igual o inferior» y el art. 245.1 solo
«inferior». -/
theorem el_importe_igual_al_umbral_va_al_general_pero_a_unica_instancia :
    ¬ procedeElAbreviado 600000 600000 ∧
      instanciaCompetente
        { autor := .organoPerifericoDeLaAGE, cuantia := 600000, umbralReglamentario := 600000 } =
        .unica := by
  decide

/-- [LGT 245.2] Las reclamaciones tramitadas por el abreviado se resuelven en única instancia por los
tribunales económico-administrativos. -/
def instanciaDelAbreviado : Instancia := .unica

/-- [LGT 245.2] Para resolver, los tribunales pueden actuar de forma unipersonal. -/
def elAbreviadoAdmiteOrganoUnipersonal : Bool := true

/-- [LGT 245.2] El abreviado se resuelve en única instancia y admite órgano unipersonal. -/
theorem el_abreviado_es_de_unica_instancia_y_admite_unipersonal :
    instanciaDelAbreviado = .unica ∧ elAbreviadoAdmiteOrganoUnipersonal = true := by
  decide

/-- [LGT 245.2] La única instancia del abreviado no admite alzada ordinaria ([LGT 248]). -/
theorem el_abreviado_no_tiene_alzada :
    ¬ procedeLaAlzadaOrdinaria .tear instanciaDelAbreviado true := by
  decide

/-! ## Procedimiento abreviado: iniciación (art. 246) -/

/-- [LGT 246.1] Contenido del escrito de interposición del procedimiento abreviado. -/
structure EscritoDelAbreviado where
  /-- [LGT 246.1.a)] ¿Identifica al reclamante y el acto o actuación? -/
  identificaAlReclamanteYElActo : Bool := false
  /-- [LGT 246.1.a)] ¿Señala domicilio para notificaciones? -/
  senalaDomicilio : Bool := false
  /-- [LGT 246.1.a)] ¿Indica el tribunal ante el que se interpone? -/
  indicaElTribunal : Bool := false
  /-- [LGT 246.1.b)] ¿Formula alegaciones? -/
  incluyeAlegaciones : Bool := false
  /-- ¿Adjunta copia del acto que se impugna? -/
  adjuntaCopiaDelActo : Bool := false
  /-- ¿Adjunta las pruebas que estima pertinentes? -/
  adjuntaPruebas : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 246.1] El escrito cumple si identifica al reclamante y el acto, señala domicilio, indica el
tribunal y adjunta copia del acto; las alegaciones y las pruebas son potestativas. -/
def EscritoDelAbreviado.cumple (e : EscritoDelAbreviado) : Prop :=
  e.identificaAlReclamanteYElActo = true ∧ e.senalaDomicilio = true ∧ e.indicaElTribunal = true ∧
    e.adjuntaCopiaDelActo = true

instance (e : EscritoDelAbreviado) : Decidable e.cumple := by
  unfold EscritoDelAbreviado.cumple; infer_instance

/-- [LGT 246.1] El escrito con los cuatro datos y sin alegaciones cumple. -/
example :
    ({ identificaAlReclamanteYElActo := true, senalaDomicilio := true, indicaElTribunal := true,
       adjuntaCopiaDelActo := true } : EscritoDelAbreviado).cumple := by
  decide

/-- [LGT 246.1] Sin copia del acto impugnado el escrito no cumple. -/
example :
    ¬ ({ identificaAlReclamanteYElActo := true, senalaDomicilio := true, indicaElTribunal := true,
         adjuntaCopiaDelActo := false } : EscritoDelAbreviado).cumple := by
  decide

/-- [LGT 246.1.b)] El reclamante que precisa del expediente para formular sus alegaciones comparece ante
el órgano que dictó el acto durante el plazo de interposición para que se le ponga de manifiesto. -/
def procedeLaPuestaDeManifiestoEnElAbreviado (precisaDelExpediente : Bool) : Prop :=
  precisaDelExpediente = true

instance (b : Bool) : Decidable (procedeLaPuestaDeManifiestoEnElAbreviado b) := by
  unfold procedeLaPuestaDeManifiestoEnElAbreviado; infer_instance

/-- [LGT 246.1.b)] Quien precisa del expediente tiene derecho a que se le ponga de manifiesto. -/
example : procedeLaPuestaDeManifiestoEnElAbreviado true := by decide

/-- [LGT 246.1.b)] Quien no lo precisa no tiene ese trámite en la interposición. -/
example : ¬ procedeLaPuestaDeManifiestoEnElAbreviado false := by decide

/-- [LGT 246.2] El escrito del abreviado se dirige al mismo órgano que el del procedimiento general: el
órgano que dictó el acto y, en las reclamaciones de retenciones o repercusiones, el tribunal competente.
-/
theorem el_abreviado_se_dirige_al_mismo_organo (b : Bool) :
    destinatarioDelEscrito b = (if b then .tribunalCompetente else .organoQueDictoElActo) := by
  unfold destinatarioDelEscrito
  split <;> rfl

/-! ## Procedimiento abreviado: tramitación y resolución (art. 247) -/

/-- [LGT 247.1] El órgano económico-administrativo puede dictar resolución incluso con anterioridad a
recibir el expediente, siempre que de la documentación presentada por el reclamante resulten acreditados
todos los datos necesarios. -/
def puedeResolverSinElExpediente (datosAcreditados : Bool) : Prop := datosAcreditados = true

instance (b : Bool) : Decidable (puedeResolverSinElExpediente b) := by
  unfold puedeResolverSinElExpediente; infer_instance

/-- [LGT 247.1] Con todos los datos acreditados se resuelve sin esperar al expediente. -/
example : puedeResolverSinElExpediente true := by decide

/-- [LGT 247.1] Sin ellos hay que esperar al expediente. -/
example : ¬ puedeResolverSinElExpediente false := by decide

/-- [LGT 247.2] Transcurridos seis meses desde la interposición sin notificarse resolución expresa, el
interesado puede considerar desestimada la reclamación. -/
def silencioDesestimatorioDelAbreviado (diasTranscurridos : Nat) (notificada : Bool)
    (diasPorMes : Nat := 30) : Prop :=
  silencioDesestimatorioDe plazoDeResolucionDelAbreviado diasTranscurridos notificada diasPorMes

instance (dias : Nat) (notificada : Bool) (diasPorMes : Nat) :
    Decidable (silencioDesestimatorioDelAbreviado dias notificada diasPorMes) :=
  inferInstanceAs (Decidable (silencioDesestimatorioDe plazoDeResolucionDelAbreviado dias notificada diasPorMes))

/-- [LGT 247.2] Sin resolver a los seis meses, la reclamación del abreviado se entiende desestimada. -/
example : silencioDesestimatorioDelAbreviado 181 false := by decide

/-- [LGT 247.2] Resuelta dentro de los seis meses, no hay silencio. -/
example : ¬ silencioDesestimatorioDelAbreviado 180 false := by decide

/-- [LGT 247.2] El plazo del abreviado es menor que el año del procedimiento general. -/
theorem el_abreviado_resuelve_antes_que_el_general :
    plazoDeResolucionDelAbreviado.diasEquivalentes < duracionMaximaDelProcedimiento.diasEquivalentes := by
  decide

/-- [LGT 247.2] El plazo máximo del abreviado es de seis meses. -/
theorem el_abreviado_tiene_seis_meses : plazoDeResolucionDelAbreviado = Plazo.meses 6 := rfl

/-- [LGT 247.3] Transcurrido el plazo del apartado 2 sin resolución expresa y siempre que se haya
acordado la suspensión, deja de devengarse el interés de demora. -/
def cesaElDevengoDeInteresesEnElAbreviado (suspensionAcordada notificada : Bool)
    (diasTranscurridos : Nat) (diasPorMes : Nat := 30) : Prop :=
  suspensionAcordada = true ∧
    silencioDesestimatorioDe plazoDeResolucionDelAbreviado diasTranscurridos notificada diasPorMes

instance (a b : Bool) (dias diasPorMes : Nat) :
    Decidable (cesaElDevengoDeInteresesEnElAbreviado a b dias diasPorMes) := by
  unfold cesaElDevengoDeInteresesEnElAbreviado; infer_instance

/-- [LGT 247.3] Seis meses sin notificar y con suspensión: cesa el devengo de intereses. -/
example : cesaElDevengoDeInteresesEnElAbreviado true false 181 := by decide

/-- [LGT 247.3] Sin suspensión acordada no cesa el devengo en el abreviado. -/
example : ¬ cesaElDevengoDeInteresesEnElAbreviado false false 181 := by decide

/-- [LGT 247.3] El cese exige la suspensión del acto reclamado. -/
theorem el_cese_en_el_abreviado_exige_suspension (notificada : Bool) (dias diasPorMes : Nat) :
    ¬ cesaElDevengoDeInteresesEnElAbreviado false notificada dias diasPorMes := by
  unfold cesaElDevengoDeInteresesEnElAbreviado
  simp

/-! ## Recursos contra las resoluciones del abreviado (art. 248) -/

/-- [LGT 248] Contra las resoluciones del procedimiento abreviado no puede interponerse recurso de
alzada ordinario, pero proceden los demás recursos de la sección 2.ª -/
def recursoProcedenteTrasElAbreviado : ClaseRecurso → Bool
  | .alzadaOrdinaria => false
  | .anulacion => true
  | .contraLaEjecucion => true
  | .extraordinarioDeAlzadaParaUnificacionDeCriterio => true
  | .extraordinarioParaUnificacionDeDoctrina => true
  | .extraordinarioDeRevision => true
  | .contenciosoAdministrativo => true

/-- [LGT 248] La alzada ordinaria no procede contra las resoluciones del abreviado. -/
example : recursoProcedenteTrasElAbreviado .alzadaOrdinaria = false := by decide

/-- [LGT 248] El resto de los recursos sí procede. -/
example : recursoProcedenteTrasElAbreviado .extraordinarioDeRevision = true := by decide

/-- [LGT 248] Solo la alzada ordinaria queda excluida tras el procedimiento abreviado. -/
theorem solo_la_alzada_queda_excluida (r : ClaseRecurso) :
    recursoProcedenteTrasElAbreviado r = false → r = .alzadaOrdinaria := by
  cases r <;> simp [recursoProcedenteTrasElAbreviado]

/-! ## Recurso contencioso-administrativo (art. 249) -/

/-- [LGT 249] ¿Pone fin a la vía económico-administrativa la resolución? La dictada en única instancia, la
que resuelve una alzada ordinaria —segunda instancia— y la del procedimiento abreviado, que no admite
alzada ([LGT 248]). -/
def poneFinALaViaEconomicoAdministrativa (i : Instancia) (esAbreviado : Bool) : Prop :=
  i = .unica ∨ i = .segunda ∨ esAbreviado = true

instance (i : Instancia) (a : Bool) : Decidable (poneFinALaViaEconomicoAdministrativa i a) := by
  unfold poneFinALaViaEconomicoAdministrativa; infer_instance

/-- [LGT 249] Las resoluciones que ponen fin a la vía económico-administrativa son susceptibles de
recurso contencioso-administrativo ante el órgano jurisdiccional competente. -/
def procedeElContenciosoAdministrativo (i : Instancia) (esAbreviado : Bool) : Prop :=
  poneFinALaViaEconomicoAdministrativa i esAbreviado

instance (i : Instancia) (a : Bool) : Decidable (procedeElContenciosoAdministrativo i a) :=
  inferInstanceAs (Decidable (poneFinALaViaEconomicoAdministrativa i a))

/-- [LGT 249] La resolución en única instancia pone fin a la vía y abre el contencioso. -/
example : procedeElContenciosoAdministrativo .unica false := by decide

/-- [LGT 249] La resolución de la alzada pone fin a la vía y abre el contencioso. -/
example : procedeElContenciosoAdministrativo .segunda false := by decide

/-- [LGT 249] [LGT 248] La resolución del abreviado abre directamente el contencioso. -/
example : procedeElContenciosoAdministrativo .primera true := by decide

/-- [LGT 249] La resolución de primera instancia del procedimiento general no cierra la vía: antes hay
alzada ordinaria. -/
example : ¬ procedeElContenciosoAdministrativo .primera false := by decide

/-- [LGT 249] Lo que decide el acceso al contencioso es que la resolución cierre la vía
económico-administrativa, no la instancia en que se dicte. -/
theorem el_contencioso_exige_cerrar_la_via (i : Instancia) (esAbreviado : Bool)
    (h : ¬ procedeElContenciosoAdministrativo i esAbreviado) :
    procedeLaAlzadaOrdinaria .tear i esAbreviado ∨ i = .primera := by
  cases i <;> cases esAbreviado <;> simp_all [procedeElContenciosoAdministrativo,
    poneFinALaViaEconomicoAdministrativa, procedeLaAlzadaOrdinaria, conoceTEACEnSegundaInstancia]

/-! ## Propuestas para el núcleo

`Plazo`, `UnidadPlazo`, `Plazo.diasEquivalentes`, `DentroDelPlazo`, `ComputoDeDias` y
`silencioDesestimatorioDe` los necesita cualquier módulo de la LGT que cuente plazos, y este capítulo
usa diecisiete. Propuesta: moverlos a `LeyEspanola/LGT/Tipos.lean`, junto a `Centimos` y `Fecha`, para
que todos los títulos cuenten igual y no haya dos definiciones de «mes» en la misma ley. Se dejan aquí
mientras ese fichero no los tenga, porque este módulo solo puede importar `LeyEspanola.LGT.Tipos`.
-/

end LeyEspanola.LGT.EconomicoAdministrativa
