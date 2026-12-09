import LeyEspanola.LGT.ReglamentoRevision

/-!
# Pruebas adversariales del Reglamento general de revisión en vía administrativa (RD 520/2005)

Casos límite y propiedades de seguridad sobre `LeyEspanola/LGT/ReglamentoRevision.lean` en los bloques que
deciden qué procedimiento de revisión se abre, si la deuda queda suspendida, por qué vía se tramita la
reclamación y cómo se ejecuta lo resuelto: los cinco procedimientos especiales de los arts. 4 a 13, la
suspensión del art. 25 y la de los arts. 39 a 47 con la regla del art. 46.4, las cuantías de los arts. 35,
36 y 64 —6.000, 72.000, 150.000 y 1.800.000 euros—, el recurso de alzada de los arts. 60 a 63, las costas del
art. 51 y la ejecución de los arts. 66 a 71.

Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2005-8662`, consolidación de 25/04/2023), no
contra los `example` del módulo probado: se busca la frontera exacta —el 5.999 frente al 6.000 y al 6.001, el
71.999 frente al 72.000, el 149.999 frente al 150.000 y el 150.001, el 1.799.999 frente al 1.800.000 y el
1.800.001— y la propiedad que vale para todo dato (ningún procedimiento especial escapa al inicio de oficio,
sólo la garantía del art. 224.2 es exigible, el periodo ejecutivo no admite suspensión cautelar, el tramo
abreviado queda siempre por debajo del de la alzada, la condena en costas exige la desestimación íntegra).

Los importes van en céntimos de euro (`euros n` = `n * 100`), como en `LeyEspanola.LGT.Tipos`.

Criterio de las fronteras: el reglamento usa «supere», «inferior a» y «no exceda». Donde dice «supere» o
«superior a» el umbral exacto queda fuera y entra un céntimo por encima (arts. 36 y 35.1.b)); donde dice
«inferior a» el umbral exacto queda fuera y entra un céntimo por debajo (art. 64). Cada caso lleva en el
comentario la lectura que aplica.

Criterio del periodo voluntario: la suspensión cautelar de los arts. 44.1 y 46.2 y la retroacción del art.
46.4 dependen de que la deuda estuviera «en periodo voluntario en el momento de su presentación» y de que no
concurra la circunstancia del párrafo segundo del art. 161.2 de la Ley 58/2003. Los casos llevan la situación
de la deuda y, cuando importa, los cuatro campos de la circunstancia.

Cobertura: 235 `example ... := by decide` y 66 teoremas de regresión, en ocho bloques:

1. `arts. 4 a 13` — procedimientos especiales: las tres tablas de los cinco procedimientos (inicio de oficio y
   a instancia, plazo de audiencia, plazo de remisión del expediente), el dictamen del Consejo de Estado frente
   al informe jurídico, la inadmisión del art. 4.2, el papel de cada órgano en la revocación del art. 10.2 y la
   resolución del art. 12.
2. `arts. 23 a 25` — suspensión en el recurso de reposición: los cuatro supuestos del art. 25.1, la garantía
   del 224.2 como única exigible, el archivo del art. 25.5, los meses del depósito de los arts. 25.3 y 41.1 y
   la consecuencia de la denegación del art. 25.10 con la salvedad del art. 161.2.
3. `arts. 39 a 47` — suspensión en vía económico-administrativa: los seis supuestos del art. 39, la
   suspensión cautelar en periodo voluntario, el reparto de trámites del art. 43.6, los dos meses del art. 45 y
   el art. 46.4 —indicios, retroacción, inadmisión y falta de recurso administrativo—.
4. `arts. 35, 36 y 64` — cuantías: los cuatro umbrales y sus fronteras, la cuantía indeterminada, la
   minoración, la sanción sin reducciones, las varias deudas, el desempate del art. 35.1.b) y el reparto entre
   abreviado y alzada.
5. `arts. 60 a 63` — alzada: el inicio del plazo tras el anulación, los meses de la tramitación, la
   unificación de doctrina y los centros directivos legitimados.
6. `art. 51` — costas: la temeridad y la mala fe, las tres condiciones de la condena, la anulación del
   apartado 2 por la STS de 3 de junio de 2019, el apremio y la irrecurribilidad del art. 51.5.
7. `arts. 66 a 71` — ejecución: los propios términos, los dos meses del art. 66.2, la rectificación parcial, la
   retroacción, la confirmación y el devengo de intereses, la reducción proporcional de garantía y la extensión
   de la resolución; y el último domicilio señalado del art. 50.3, que es el que decide dónde se notifica lo
   ejecutado.
8. `fronteras` — los umbrales y las fronteras de los bloques anteriores reunidos, para que una corrección
   futura no desplace una frontera sin que salte una prueba.

Fricción: el art. 25.3 fija en un mes los intereses que cubre el depósito «si cubre sólo el recurso de
reposición» y añade «deberá cubrir además» seis, doce o veinticuatro meses si se extiende a la vía
económico-administrativa, mientras que el art. 41.1 fija para esa misma vía esos mismos seis, doce o
veinticuatro meses sin el mes del recurso. Aquí se comprueba la lectura acumulativa que el módulo adopta y,
con el criterio contrario, la igualdad entre las dos tablas: `el_deposito_igualado_por_el_criterio_contrario`.

Interpretación: donde el reglamento habla de garantía «indicada» o «suficiente» y no da cifra —arts. 43.6,
44.2, 45 y 47.1—, el modelo recibe el juicio ya hecho en el expediente y aquí se prueba sólo lo que el texto
cuantifica: los meses de intereses y los dos meses del art. 45. Caso: sin cifra reglamentaria, dos solicitudes
con garantías distintas comparten tabla de trámites y sólo se separan por la suficiencia que consta. Fuente:
arts. 43.6, 44.2, 45 y 47.1 RGRV (BOE-A-2005-8662).
-/

namespace LeyEspanola.Pruebas.AdversarialesRGRVA

open LeyEspanola.LGT
open LeyEspanola.LGT.ReglamentoRevision

/-! ## 1. Procedimientos especiales de revisión (arts. 4 a 13) -/

/-! ### Art. 4.1 y arts. 7, 10.1, 13 y 17: quién puede iniciarlos -/

/-- [RGRV 4.1] La revisión de nulidad se inicia de oficio. -/
example : ProcedimientoEspecial.nulidad.admiteIniciacionDeOficio = true := by decide

/-- [RGRV 7] La declaración de lesividad se inicia de oficio. -/
example : ProcedimientoEspecial.lesividad.admiteIniciacionDeOficio = true := by decide

/-- [RGRV 10.1] La revocación se inicia de oficio. -/
example : ProcedimientoEspecial.revocacion.admiteIniciacionDeOficio = true := by decide

/-- [RGRV 13.1] La rectificación de errores se inicia de oficio. -/
example : ProcedimientoEspecial.rectificacionDeErrores.admiteIniciacionDeOficio = true := by decide

/-- [RGRV 17.1] La devolución de ingresos indebidos se inicia de oficio. -/
example : ProcedimientoEspecial.devolucionDeIngresosIndebidos.admiteIniciacionDeOficio = true := by
  decide

/-- [RGRV 4.1] La nulidad se inicia a instancia del interesado. -/
example : ProcedimientoEspecial.nulidad.admiteIniciacionAInstancia = true := by decide

/-- [RGRV 7] La lesividad no se inicia a instancia del interesado. -/
example : ProcedimientoEspecial.lesividad.admiteIniciacionAInstancia = false := by decide

/-- [RGRV 10.1] La revocación no se inicia a instancia del interesado. -/
example : ProcedimientoEspecial.revocacion.admiteIniciacionAInstancia = false := by decide

/-- [RGRV 13.2] La rectificación de errores se inicia a instancia del interesado. -/
example : ProcedimientoEspecial.rectificacionDeErrores.admiteIniciacionAInstancia = true := by decide

/-- [RGRV 17.1] La devolución de ingresos indebidos se inicia a instancia del interesado. -/
example : ProcedimientoEspecial.devolucionDeIngresosIndebidos.admiteIniciacionAInstancia = true := by
  decide

/-- [RGRV 4.1] [RGRV 7] [RGRV 10.1] [RGRV 13.1] [RGRV 17.1] Ninguno de los cinco procedimientos especiales
escapa al inicio de oficio: el interesado puede abrir tres, pero la Administración puede abrir los cinco. -/
theorem todo_procedimiento_especial_se_inicia_de_oficio (p : ProcedimientoEspecial) :
    p.admiteIniciacionDeOficio = true := by
  cases p <;> rfl

/-- [RGRV 4.1] [RGRV 7] [RGRV 13.2] [RGRV 17.1] Son tres, y no cinco, los procedimientos que el interesado
puede instar: quedan fuera la lesividad y la revocación. -/
theorem solo_tres_procedimientos_admiten_la_instancia_del_interesado (p : ProcedimientoEspecial) :
    p.admiteIniciacionAInstancia = true ↔
      (p = .nulidad ∨ p = .rectificacionDeErrores ∨ p = .devolucionDeIngresosIndebidos) := by
  cases p <;> decide

/-- [RGRV 7] [RGRV 10.1] La lesividad y la revocación son las dos únicas cerradas al interesado. -/
theorem la_lesividad_y_la_revocacion_son_las_unicas_cerradas_al_interesado
    (p : ProcedimientoEspecial) :
    p.admiteIniciacionAInstancia = false ↔ (p = .lesividad ∨ p = .revocacion) := by
  cases p <;> decide

/-! ### Arts. 5.3, 8.3, 11.3, 13.1 y 18.3: plazo de audiencia -/

/-- [RGRV 5.3] La audiencia de la nulidad es de quince días. -/
example : ProcedimientoEspecial.nulidad.plazoDeAudienciaEnDias = 15 := by decide

/-- [RGRV 8.3] La audiencia de la lesividad es de quince días. -/
example : ProcedimientoEspecial.lesividad.plazoDeAudienciaEnDias = 15 := by decide

/-- [RGRV 11.3] La audiencia de la revocación es de quince días. -/
example : ProcedimientoEspecial.revocacion.plazoDeAudienciaEnDias = 15 := by decide

/-- [RGRV 13.1] La audiencia de la rectificación es de quince días. -/
example : ProcedimientoEspecial.rectificacionDeErrores.plazoDeAudienciaEnDias = 15 := by decide

/-- [RGRV 18.3] La propuesta de resolución de la devolución se somete a diez días, no a quince. -/
example : ProcedimientoEspecial.devolucionDeIngresosIndebidos.plazoDeAudienciaEnDias = 10 := by decide

/-- [RGRV 5.3] [RGRV 8.3] [RGRV 11.3] [RGRV 13.1] [RGRV 18.3] La devolución es el único de los cinco
procedimientos con audiencia de diez días; los otros cuatro dan quince. -/
theorem la_devolucion_es_el_unico_con_audiencia_de_diez_dias (p : ProcedimientoEspecial) :
    p.plazoDeAudienciaEnDias = 15 ↔ p ≠ .devolucionDeIngresosIndebidos := by
  cases p <;> decide

/-! ### Arts. 5.2, 8.2 y 11.2: plazo de remisión de la copia cotejada del expediente -/

/-- [RGRV 5.2] En la nulidad el reglamento no fija plazo de remisión del expediente. -/
example : plazoDeRemisionDelExpediente .nulidad = none := by decide

/-- [RGRV 8.2] En la lesividad el expediente se remite en diez días. -/
example : plazoDeRemisionDelExpediente .lesividad = some 10 := by decide

/-- [RGRV 11.2] En la revocación el expediente se remite en diez días. -/
example : plazoDeRemisionDelExpediente .revocacion = some 10 := by decide

/-- [RGRV 13.1] En la rectificación de errores no hay plazo reglamentario de remisión. -/
example : plazoDeRemisionDelExpediente .rectificacionDeErrores = none := by decide

/-- [RGRV 18.1] En la devolución de ingresos indebidos tampoco lo hay. -/
example : plazoDeRemisionDelExpediente .devolucionDeIngresosIndebidos = none := by decide

/-- [RGRV 5.2] [RGRV 8.2] [RGRV 11.2] Sólo la lesividad y la revocación remiten el expediente con plazo; la
nulidad, la rectificación y la devolución lo dejan sin fijar. -/
theorem solo_la_lesividad_y_la_revocacion_remiten_el_expediente_con_plazo
    (p : ProcedimientoEspecial) :
    (plazoDeRemisionDelExpediente p).isSome = true ↔ (p = .lesividad ∨ p = .revocacion) := by
  cases p <;> decide

/-! ### Arts. 6.2, 8.5 y 11.4: dictamen del Consejo de Estado frente a informe jurídico -/

/-- [RGRV 6.2] La nulidad no exige informe jurídico: exige dictamen del Consejo de Estado. -/
example : ProcedimientoEspecial.nulidad.exigeInformeJuridico = false := by decide

/-- [RGRV 8.5] La lesividad exige informe del órgano con funciones de asesoramiento jurídico. -/
example : ProcedimientoEspecial.lesividad.exigeInformeJuridico = true := by decide

/-- [RGRV 11.4] La revocación exige informe jurídico. -/
example : ProcedimientoEspecial.revocacion.exigeInformeJuridico = true := by decide

/-- [RGRV 13.1] La rectificación de errores no exige informe jurídico. -/
example : ProcedimientoEspecial.rectificacionDeErrores.exigeInformeJuridico = false := by decide

/-- [RGRV 18.1] La devolución de ingresos indebidos no exige informe jurídico. -/
example : ProcedimientoEspecial.devolucionDeIngresosIndebidos.exigeInformeJuridico = false := by
  decide

/-- [RGRV 8.5] [RGRV 11.4] El informe jurídico sólo acompaña a la lesividad y a la revocación. -/
theorem el_informe_juridico_solo_acompana_a_la_lesividad_y_a_la_revocacion
    (p : ProcedimientoEspecial) :
    p.exigeInformeJuridico = true → p = .lesividad ∨ p = .revocacion := by
  cases p <;> decide

/-- [RGRV 6.1] Sin dictamen favorable no hay declaración de nulidad. -/
example : sePuedeDeclararLaNulidad false = false := by decide

/-- [RGRV 6.2] Con dictamen favorable sí la hay. -/
example : sePuedeDeclararLaNulidad true = true := by decide

/-- [RGRV 6.1] [RGRV 6.2] [RGRV 8.5] El dictamen del Consejo de Estado no sustituye al informe jurídico ni al
revés: la nulidad exige dictamen y no informe, y la lesividad informe y no dictamen. -/
theorem el_dictamen_y_el_informe_juridico_no_se_suplen :
    ProcedimientoEspecial.nulidad.exigeInformeJuridico = false ∧
      laNulidadExigeDictamenFavorable = true ∧
        ProcedimientoEspecial.lesividad.exigeInformeJuridico = true := by
  refine ⟨rfl, rfl, rfl⟩

/-! ### Arts. 4.2, 10.2, 10.3 y 12: inadmisión de la nulidad y papel de los órganos -/

/-- [RGRV 4.2] La solicitud con causa del art. 217.3 de la Ley 58/2003 cabe inadmitirla. -/
example : cabeInadmisionATramite .aInstanciaDelInteresado (some .yaSeDesestimoPorElFondo) = true := by
  decide

/-- [RGRV 4.2] La solicitud sin causa no se inadmite. -/
example : cabeInadmisionATramite .aInstanciaDelInteresado none = false := by decide

/-- [RGRV 4.2] El acuerdo de inadmisión es motivado. -/
example : laInadmisionDeLaNulidadEsMotivada = true := by decide

/-- [RGRV 4.2] La revisión de oficio no se inadmite ni aunque esté caducada la acción: se sigue de oficio. -/
example : cabeInadmisionATramite .deOficio (some .accionCaducada) = false := by decide

/-- [RGRV 4.2] La inadmisión no alcanza al inicio de oficio y sólo se abre ante una causa del art. 217.3. -/
theorem la_inadmision_no_alcanza_al_inicio_de_oficio
    (causa : Option CausaDeInadmisionDeLaNulidad) :
    cabeInadmisionATramite .deOficio causa = false ∧
      cabeInadmisionATramite .aInstanciaDelInteresado causa = causa.isSome := by
  cases causa <;> refine ⟨rfl, rfl⟩

/-- [RGRV 10.2] El superior jerárquico del autor acuerda el inicio de la revocación. -/
example : papelEnLaRevocacion true = .acuerda := by decide

/-- [RGRV 10.2] El autor del acto y los demás órganos sólo proponen. -/
example : papelEnLaRevocacion false = .propone := by decide

/-- [RGRV 10.2] Quien no es superior jerárquico del autor no acuerda la revocación. -/
theorem el_autor_no_acuerda_la_revocacion_de_su_acto :
    papelEnLaRevocacion false ≠ .acuerda := by decide

/-- [RGRV 12] Resuelve el director general competente si el acto no lo dictó uno de ellos. -/
example : organoQueResuelveLaRevocacion false = .directorGeneralODirectorDeDepartamento := by decide

/-- [RGRV 12] Si el acto lo dictó un director general, resuelve su superior jerárquico inmediato. -/
example : organoQueResuelveLaRevocacion true = .superiorJerarquicoInmediato := by decide

/-- [RGRV 10.3] Dictada la resolución del tribunal, el acto deja de ser revocable. -/
example : esRevocablePendienteLaImpugnacion true = false := by decide

/-- [RGRV 10.3] Mientras el tribunal no resuelve, la revocación sigue abierta. -/
example : esRevocablePendienteLaImpugnacion false = true := by decide

/-- [RGRV 10.3] Las resoluciones del propio tribunal no son revocables por la Administración. -/
example : sonRevocablesLasResolucionesDelTribunal = false := by decide

/-- [RGRV 10.1] El escrito del interesado obliga a acusar recibo, no a resolver. -/
example : elEscritoSobreLaRevocacionObligaAResolver = false := by decide

/-- [RGRV 13.1] La rectificación de oficio en perjuicio del interesado da quince días para alegar. -/
example : diasParaAlegarSobreLaPropuestaDeRectificacion = 15 := by decide

/-- [RGRV 13.2] Con hechos distintos de los alegados hay que notificar la propuesta. -/
example : sePuedeResolverDirectamente true = false := by decide

/-- [RGRV 13.2] Sin otros hechos se resuelve directamente. -/
example : sePuedeResolverDirectamente false = true := by decide

/-- [RGRV 13.3] La suspensión por error aritmético, material o de hecho no exige garantía. -/
example : seSuspendeSinGarantiaPorError = true := by decide

/-- [RGRV 13.3] La suspensión del art. 13.3 no puede confundirse con la del art. 25.1.a). -/
theorem la_suspension_del_13_3_no_exige_garantia :
    seSuspendeSinGarantiaPorError = true ∧ laSuspensionPorErrorExigeGarantia = false := by
  refine ⟨rfl, rfl⟩

/-! ## 2. Suspensión en el recurso de reposición (arts. 23 a 25) -/

/-! ### Art. 25.1: los cuatro supuestos -/

/-- [RGRV 25.1] La mera interposición del recurso no suspende la ejecución. -/
example : suspendeLaEjecucion .sinSolicitud = false := by decide

/-- [RGRV 25.1.a)] La garantía del art. 224.2 suspende. -/
example : suspendeLaEjecucion .conGarantiaDel224_2 = true := by decide

/-- [RGRV 25.1.b)] El error aritmético, material o de hecho suspende sin garantía. -/
example : suspendeLaEjecucion .porErrorAritmeticoMaterialODeHecho = true := by decide

/-- [RGRV 25.1] La sanción recurrida en periodo voluntario queda suspendida. -/
example : suspendeLaEjecucion .porSancionEnPeriodoVoluntario = true := by decide

/-- [RGRV 25.1] Sólo el supuesto de la letra a) exige la garantía del art. 224.2. -/
theorem solo_la_letra_a_es_el_supuesto_de_garantia (s : SupuestoDeSuspension) :
    elSupuestoExigeGarantia s = true ↔ s = .conGarantiaDel224_2 := by
  cases s <;> decide

/-- [RGRV 25.1] [RGRV 25.5] Donde la garantía es exigible se archiva la solicitud que no la lleva y se
acompaña el documento; donde no lo es, ni se archiva ni hay documento que acompañar. -/
theorem donde_se_exige_la_garantia_se_archiva_y_se_acompana_el_documento
    (s : SupuestoDeSuspension) :
    elSupuestoExigeGarantia s = seArchivaLaSolicitudSinGarantia s ∧
      elSupuestoExigeGarantia s = hayQueAcompanarLaGarantiaAlInterponer s := by
  cases s <;> exact ⟨rfl, rfl⟩

/-! ### Arts. 23.2 y 25.5: la garantía acompañada y el archivo -/

/-- [RGRV 23.2] Pedir la suspensión con la garantía del art. 224.2 obliga a acompañar su documento. -/
example : hayQueAcompanarLaGarantiaAlInterponer .conGarantiaDel224_2 = true := by decide

/-- [RGRV 23.2] Sin petición de suspensión no hay documento que acompañar. -/
example : hayQueAcompanarLaGarantiaAlInterponer .sinSolicitud = false := by decide

/-- [RGRV 25.1.a)] [RGRV 25.5] Pedida con la garantía del 224.2 y no aportada, no hay suspensión. -/
example : suspendeLaEjecucionConLaGarantia .conGarantiaDel224_2 false = false := by decide

/-- [RGRV 25.1.a)] Con la garantía aportada sí la hay. -/
example : suspendeLaEjecucionConLaGarantia .conGarantiaDel224_2 true = true := by decide

/-- [RGRV 25.1.b)] [RGRV 25.5] El error suspende aunque no se aporte garantía. -/
example : suspendeLaEjecucionConLaGarantia .porErrorAritmeticoMaterialODeHecho false = true := by
  decide

/-- [RGRV 25.1] La sanción se suspende sin garantía y su solicitud no se archiva. -/
example : seArchivaLaSolicitudSinGarantia .porSancionEnPeriodoVoluntario = false := by decide

/-- [RGRV 25.1] [RGRV 25.5] Sin petición no hay suspensión ni aunque se aporte garantía: no hay solicitud que
suspender. -/
example : suspendeLaEjecucionConLaGarantia .sinSolicitud true = false := by decide

/-- [RGRV 25.1.b)] [RGRV 25.5] La falta de garantía sólo deja sin suspensión a los dos supuestos que no la
llevan: el error y la sanción suspenden sin ella. -/
theorem la_falta_de_garantia_solo_deja_sin_suspension_al_supuesto_de_la_letra_a
    (s : SupuestoDeSuspension) :
    suspendeLaEjecucionConLaGarantia s false = true ↔
      (s = .porErrorAritmeticoMaterialODeHecho ∨ s = .porSancionEnPeriodoVoluntario) := by
  cases s <;> decide

/-- [RGRV 25.1] La sanción se suspende automáticamente. -/
example : seSuspendeAutomaticamenteLaSancion true false = true := by decide

/-- [RGRV 25.1] La responsabilidad del art. 42.2 por el pago de sanciones no se suspende. -/
example : seSuspendeAutomaticamenteLaSancion true true = false := by decide

/-- [RGRV 25.1] Un acto que no es sanción no se suspende por la regla de las sanciones. -/
example : seSuspendeAutomaticamenteLaSancion false false = false := by decide

/-! ### Arts. 25.3 y 41.1: meses de intereses que cubre el depósito -/

/-- [RGRV 25.3] El depósito limitado al recurso de reposición cubre un mes. -/
example : mesesDeInteresesDelDeposito {} .soloElRecursoDeReposicion = 1 := by decide

/-- [RGRV 25.3] Extendido al abreviado, cubre siete meses: uno más seis. -/
example : mesesDeInteresesDelDeposito {} .abreviado = 7 := by decide

/-- [RGRV 25.3] Extendido al procedimiento general, cubre trece meses. -/
example : mesesDeInteresesDelDeposito {} .general = 13 := by decide

/-- [RGRV 25.3] Extendido hasta la alzada ordinaria, cubre veinticinco meses. -/
example : mesesDeInteresesDelDeposito {} .conAlzadaOrdinaria = 25 := by decide

/-- [RGRV 25.3] Con el criterio contrario el depósito del abreviado cubre seis meses. -/
example : mesesDeInteresesDelDeposito { losMesesDelDepositoSeAcumulan := false } .abreviado = 6 := by
  decide

/-- [RGRV 25.3] Y el del general, doce. -/
example : mesesDeInteresesDelDeposito { losMesesDelDepositoSeAcumulan := false } .general = 12 := by
  decide

/-- [RGRV 41.1] Pedido en la vía económico-administrativa abreviada, el depósito cubre seis meses. -/
example : mesesDelDepositoEnLaViaEconomicoAdministrativa .abreviado = 6 := by decide

/-- [RGRV 41.1] En el general, doce. -/
example : mesesDelDepositoEnLaViaEconomicoAdministrativa .general = 12 := by decide

/-- [RGRV 41.1] Con alzada ordinaria, veinticuatro. -/
example : mesesDelDepositoEnLaViaEconomicoAdministrativa .conAlzadaOrdinaria = 24 := by decide

/-- [RGRV 25.3] [RGRV 41.1] La garantía cubre el importe del acto más los intereses de la suspensión y los
recargos que procederían en la ejecución. -/
example : importeQueDebeCubrirLaGarantia (euros 1000) (euros 50) (euros 100) = euros 1150 := by decide

/-- [RGRV 25.3] Con el criterio contrario, las dos tablas de meses coinciden en todo alcance que llegue a la
vía económico-administrativa: el «además» del art. 25.3 es lo único que las separa. -/
theorem el_deposito_igualado_por_el_criterio_contrario (a : AlcanceEconomicoAdministrativo)
    (h : a ≠ .soloElRecursoDeReposicion) :
    mesesDelDepositoEnElRecursoDeReposicion { losMesesDelDepositoSeAcumulan := false } a =
      mesesDelDepositoEnLaViaEconomicoAdministrativa a := by
  cases a
  · exact absurd rfl h
  · rfl
  · rfl
  · rfl

/-- [RGRV 25.3] El mes del recurso de reposición es lo único que el depósito cubre sin extenderse a más vía:
el mismo depósito pedido ya en la vía económico-administrativa no cubre ningún mes. -/
theorem sin_extension_no_hay_meses_de_la_via_economica :
    mesesDelDepositoEnLaViaEconomicoAdministrativa .soloElRecursoDeReposicion = 0 ∧
      mesesDeInteresesDelDeposito {} .soloElRecursoDeReposicion = 1 := by
  refine ⟨rfl, rfl⟩

/-! ### Art. 161.2, párrafo 2.º, de la Ley 58/2003 y la consecuencia de la denegación -/

/-- [RGRV 25.10] Denegada la suspensión en periodo voluntario, se abre el plazo del art. 62.2. -/
example : consecuenciaDeLaDenegacion {} .enPeriodoVoluntario = .seAbreElPlazoDeIngresoDel62_2 := by
  decide

/-- [RGRV 25.10] Denegada en periodo ejecutivo, procede el apremio. -/
example : consecuenciaDeLaDenegacion {} .enPeriodoEjecutivo = .procedeElApremio := by decide

/-- [RGRV 25.10] Con la circunstancia del art. 161.2 no se abre el art. 62.2 ni en voluntario. -/
example : consecuenciaDeLaDenegacion
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := true,
      seAbrioOtroPlazoDeIngreso := true } .enPeriodoVoluntario =
    .procedeElApremio := by
  decide

/-- [RGRV 25.10] Si en el plazo abierto se ingresó, la circunstancia no concurre y vuelve el art. 62.2. -/
example : consecuenciaDeLaDenegacion
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := true, seAbrioOtroPlazoDeIngreso := true,
      seProdujoElIngreso := true } .enPeriodoVoluntario =
    .seAbreElPlazoDeIngresoDel62_2 := by
  decide

/-- [RGRV 25.10] Una denegación anterior de otra deuda no activa la salvedad del art. 161.2. -/
example : consecuenciaDeLaDenegacion
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := false,
      seAbrioOtroPlazoDeIngreso := true } .enPeriodoVoluntario =
    .seAbreElPlazoDeIngresoDel62_2 := by
  decide

/-- [RGRV 25.10] Sin nuevo plazo de ingreso abierto tampoco concurre la circunstancia. -/
example : consecuenciaDeLaDenegacion
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := true } .enPeriodoVoluntario =
    .seAbreElPlazoDeIngresoDel62_2 := by
  decide

/-- [RGRV 25.10] La denegación en periodo voluntario produce exactamente lo que la circunstancia del art.
161.2 excluye: sin ella el plazo del art. 62.2 se abre, con ella se va al apremio. -/
theorem la_denegacion_en_voluntario_es_el_unico_caso_que_el_161_2_altera
    (x : CircunstanciaDel161_2) :
    consecuenciaDeLaDenegacion x .enPeriodoVoluntario =
      (if x.concurre then .procedeElApremio else .seAbreElPlazoDeIngresoDel62_2) := rfl

/-- [RGRV 25.10] En periodo ejecutivo la circunstancia del art. 161.2 no cambia nada: el apremio procede con
ella y sin ella. -/
theorem en_ejecutivo_el_161_2_no_altera_la_consecuencia (x : CircunstanciaDel161_2) :
    consecuenciaDeLaDenegacion x .enPeriodoEjecutivo = .procedeElApremio := rfl

/-- [RGRV 25.11] La denegación de la suspensión es reclamable en vía económico-administrativa. -/
example : laDenegacionDeLaSuspensionEsReclamable = true := by decide

/-- [RGRV 25.12] La norma específica de suspensión desplaza a la general. -/
example : laNormaEspecificaDeSuspensionPrevalece = true := by decide

/-- [RGRV 25.2] La garantía extendida a la vía económico-administrativa mantiene sus efectos. -/
example : laGarantiaMantieneSusEfectosEnTodasLasInstancias = true := by decide

/-- [RGRV 25.6] Con garantía bastante la suspensión se entiende acordada sin acuerdo expreso. -/
example : suspendeDesdeLaSolicitud true = true := by decide

/-- [RGRV 25.7] Subsanados los defectos, la suspensión se acuerda desde la solicitud. -/
example : resultadoDeLaSubsanacionDeLaGarantia true true = .seAcuerdaLaSuspensionDesdeLaSolicitud := by
  decide

/-- [RGRV 25.7] Contestado el requerimiento sin subsanar, se deniega. -/
example : resultadoDeLaSubsanacionDeLaGarantia true false = .seDeniegaLaSuspension := by decide

/-- [RGRV 2.2] [RGRV 25.7] No contestado el requerimiento, se archiva. -/
example : resultadoDeLaSubsanacionDeLaGarantia false false = .seArchivaPorNoSubsanar := by decide

/-! ## 3. Suspensión en la vía económico-administrativa (arts. 39 a 47) -/

/-! ### Art. 39: los seis supuestos -/

/-- [RGRV 39.1] La mera interposición de la reclamación no suspende. -/
example : suspendeEnLaViaEconomicoAdministrativa .sinSolicitud = false := by decide

/-- [RGRV 39.2.a)] La garantía del art. 233 suspende. -/
example : suspendeEnLaViaEconomicoAdministrativa .conGarantiaDel233 = true := by decide

/-- [RGRV 39.2.b)] La dispensa por perjuicios de imposible o difícil reparación suspende. -/
example : suspendeEnLaViaEconomicoAdministrativa .conDispensaPorPerjuicios = true := by decide

/-- [RGRV 39.2.c)] El error aritmético, material o de hecho suspende sin garantía. -/
example : suspendeEnLaViaEconomicoAdministrativa .porErrorAritmeticoMaterialODeHecho = true := by
  decide

/-- [RGRV 39.2.d)] El acto sin deuda ni cantidad líquida suspende si hay perjuicios. -/
example : suspendeEnLaViaEconomicoAdministrativa .actoSinDeudaConPerjuicios = true := by decide

/-- [RGRV 39.3] La sanción reclamada en periodo voluntario se suspende automáticamente. -/
example : suspendeEnLaViaEconomicoAdministrativa .porSancionEnPeriodoVoluntario = true := by decide

/-- [RGRV 39.2] [RGRV 39.3] En la vía económico-administrativa sólo la falta de solicitud deja el acto sin
suspender: los cinco supuestos restantes suspenden. -/
theorem ningun_otro_supuesto_deja_el_acto_sin_suspender
    (s : SupuestoDeSuspensionEconomicoAdministrativa) :
    suspendeEnLaViaEconomicoAdministrativa s = false ↔ s = .sinSolicitud := by
  cases s <;> decide

/-- [RGRV 39.1] Sin suspensión previa de la reposición, la reclamación no suspende por sí sola. -/
example : suspendeLaMeraInterposicion false = false := by decide

/-- [RGRV 39.1] La suspensión de la reposición se prolonga en la reclamación. -/
example : suspendeLaMeraInterposicion true = true := by decide

/-- [RGRV 39.1] La sola reclamación no suspende; sólo lo hace la suspensión que ya venía acordada. -/
theorem la_reclamacion_no_suspende_por_si_sola :
    suspendeEnLaViaEconomicoAdministrativa .sinSolicitud = false ∧
      suspendeLaMeraInterposicion false = false := by
  refine ⟨rfl, rfl⟩

/-! ### Arts. 40.2, 43.3, 43.6 y 44.2: solicitud, trámite y documentos -/

/-- [RGRV 43.3] Sin el documento de la garantía la solicitud no surte efectos suspensivos. -/
example : laSolicitudSinElDocumentoDeGarantiaSuspende false = false := by decide

/-- [RGRV 43.3] Con el documento, sí. -/
example : laSolicitudSinElDocumentoDeGarantiaSuspende true = true := by decide

/-- [RGRV 43.6] La garantía del art. 233.2 lleva al trámite automático. -/
example : tramiteDeLaSolicitud .garantiaDel233_2 = .suspensionAutomatica := by decide

/-- [RGRV 44.2] Una garantía distinta de las del art. 233.2 va al trámite de otras garantías. -/
example : tramiteDeLaSolicitud .otrasGarantias = .otrasGarantias := by decide

/-- [RGRV 46.1] La dispensa por perjuicios la tramita y resuelve el tribunal. -/
example : tramiteDeLaSolicitud .dispensaPorPerjuicios = .porElTribunal := by decide

/-- [RGRV 46.1] La solicitud fundada en error aritmético, material o de hecho también va al tribunal. -/
example : tramiteDeLaSolicitud .errorAritmeticoMaterialODeHecho = .porElTribunal := by decide

/-- [RGRV 43.6] [RGRV 46.1] Sólo la dispensa y el error pasan por el tribunal: la garantía del 233.2 y las
otras garantías las resuelve el órgano de recaudación. -/
theorem solo_la_dispensa_y_el_error_van_al_tribunal (m : MotivoDeLaSolicitud) :
    tramiteDeLaSolicitud m = .porElTribunal ↔
      (m = .dispensaPorPerjuicios ∨ m = .errorAritmeticoMaterialODeHecho) := by
  cases m <;> decide

/-- [RGRV 43.6] La garantía del 233.2 no pasa por el tribunal: tiene trámite automático propio. -/
theorem la_garantia_del_233_2_no_pasa_por_el_tribunal :
    tramiteDeLaSolicitud .garantiaDel233_2 ≠ .porElTribunal := by decide

/-- [RGRV 40.2] La solicitud se presenta en escrito independiente con copia de la reclamación. -/
example : sePresentaEnEscritoIndependienteConCopia = true := by decide

/-- [RGRV 40.2] El apartado 2 admite cuatro documentaciones distintas. -/
example : ([DocumentoDeLaSolicitud.formalizacionDeLaGarantia,
    DocumentoDeLaSolicitud.justificacionDeLaImposibilidadYValoracion,
    DocumentoDeLaSolicitud.acreditacionDeLosPerjuicios,
    DocumentoDeLaSolicitud.justificacionDelError].length) = 4 := by decide

/-- [RGRV 45] La garantía concedida se formaliza en dos meses. -/
example : mesesParaFormalizarLaGarantia = 2 := by decide

/-- [RGRV 45] Sin formalizar, la concesión no es eficaz. -/
example : laConcesionEsEficazSinFormalizar = false := by decide

/-- [RGRV 45.a)] No formalizar en periodo voluntario abre el ejecutivo al día siguiente. -/
example : consecuenciaDeNoFormalizarLaGarantia .enPeriodoVoluntario =
    .seIniciaElPeriodoEjecutivoAlDiaSiguiente := by
  decide

/-- [RGRV 45.b)] No formalizar en periodo ejecutivo obliga a iniciar el apremio. -/
example : consecuenciaDeNoFormalizarLaGarantia .enPeriodoEjecutivo = .debeIniciarseElApremio := by
  decide

/-- [RGRV 45] El acuerdo de concesión no suple la formalización: el plazo es de dos meses y sin formalizar la
concesión no es eficaz. -/
theorem la_concesion_no_vale_sin_formalizar_la_garantia :
    mesesParaFormalizarLaGarantia = 2 ∧ laConcesionEsEficazSinFormalizar = false := by
  refine ⟨rfl, rfl⟩

/-! ### Arts. 44.1 y 46.2: suspensión cautelar en periodo voluntario -/

/-- [RGRV 44.1] En periodo voluntario la solicitud con otras garantías suspende cautelarmente. -/
example : suspendeCautelarmenteMientrasSeResuelve {} .enPeriodoVoluntario = true := by decide

/-- [RGRV 44.1] En periodo ejecutivo la solicitud no detiene las actuaciones. -/
example : suspendeCautelarmenteMientrasSeResuelve {} .enPeriodoEjecutivo = false := by decide

/-- [RGRV 44.1] Con la circunstancia del art. 161.2 no hay suspensión cautelar ni en voluntario. -/
example : suspendeCautelarmenteMientrasSeResuelve
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := true,
      seAbrioOtroPlazoDeIngreso := true } .enPeriodoVoluntario = false := by
  decide

/-- [RGRV 46.2] En periodo voluntario la presentación al tribunal suspende mientras se decide la admisión. -/
example : suspendeMientrasSeDecideLaAdmision {} .enPeriodoVoluntario = true := by decide

/-- [RGRV 46.2] En periodo ejecutivo no suspende. -/
example : suspendeMientrasSeDecideLaAdmision {} .enPeriodoEjecutivo = false := by decide

/-- [RGRV 46.2] Con la circunstancia del art. 161.2 tampoco suspende en voluntario. -/
example : suspendeMientrasSeDecideLaAdmision
    { seDenegoOtraSolicitud := true, esLaMismaDeuda := true,
      seAbrioOtroPlazoDeIngreso := true } .enPeriodoVoluntario = false := by
  decide

/-- [RGRV 44.1] [RGRV 46.2] Las dos suspensiones cautelares coinciden en todo supuesto y toda situación de la
deuda: la regla es una sola. -/
theorem las_dos_suspensiones_cautelares_son_una_sola_regla (x : CircunstanciaDel161_2)
    (s : SituacionDeLaDeuda) :
    suspendeCautelarmenteMientrasSeResuelve x s = suspendeMientrasSeDecideLaAdmision x s := rfl

/-- [RGRV 44.1] [RGRV 46.2] El periodo ejecutivo nunca suspende cautelarmente, ni con la solicitud de otras
garantías ni con la presentación al tribunal. -/
theorem en_ejecutivo_no_hay_suspension_cautelar_en_ninguna_de_las_dos
    (x : CircunstanciaDel161_2) :
    suspendeCautelarmenteMientrasSeResuelve x .enPeriodoEjecutivo = false ∧
      suspendeMientrasSeDecideLaAdmision x .enPeriodoEjecutivo = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 46.2] En periodo voluntario la suspensión cautelar es exactamente la negación de la concurrencia del
art. 161.2: sólo esa circunstancia la levanta. -/
theorem la_concurrencia_del_161_2_es_lo_unico_que_levanta_la_suspension_cautelar
    (c : CircunstanciaDel161_2) :
    suspendeMientrasSeDecideLaAdmision c .enPeriodoVoluntario = false ↔ c.concurre = true := by
  cases h : c.concurre <;>
    simp [suspendeMientrasSeDecideLaAdmision, suspendeCautelarmenteEnVoluntario, h]

/-- [RGRV 44.1] [RGRV 46.2] Concedida la suspensión, se anulan las actuaciones posteriores a la solicitud. -/
example : seAnulanLasActuacionesPosterioresALaSolicitud true = true := by decide

/-- [RGRV 44.1] [RGRV 46.2] Denegada, no se anula nada. -/
example : seAnulanLasActuacionesPosterioresALaSolicitud false = false := by decide

/-! ### Art. 46.4: indicios, retroacción e inadmisión -/

/-- [RGRV 46.4] Sin indicios de perjuicios ni de error, la solicitud se inadmite. -/
example : seInadmiteLaSolicitudDeSuspension false = true := by decide

/-- [RGRV 46.4] Con indicios, se admite a trámite. -/
example : seInadmiteLaSolicitudDeSuspension true = false := by decide

/-- [RGRV 46.4] Con la deuda en periodo voluntario al presentar, la admisión retrotrae los efectos. -/
example : laAdmisionProduceEfectosDesdeLaPresentacion true = true := by decide

/-- [RGRV 46.4] Con la deuda en ejecutivo, la admisión no retrotrae nada. -/
example : laAdmisionProduceEfectosDesdeLaPresentacion false = false := by decide

/-- [RGRV 46.4] La inadmisión tiene la solicitud por no presentada. -/
example : laInadmitidaSeTienePorNoPresentada = true := by decide

/-- [RGRV 46.4] El acuerdo de inadmisión no se recurre en vía administrativa. -/
example : elAcuerdoDeInadmisionEsRecurribleEnViaAdministrativa = false := by decide

/-- [RGRV 46.4] La admisión a trámite sólo retrotrae en periodo voluntario: en ejecutivo se admite la
solicitud igual, pero no se devuelven los efectos a la presentación. -/
theorem en_ejecutivo_la_admision_no_devuelve_los_efectos_a_la_presentacion :
    laAdmisionProduceEfectosDesdeLaPresentacion false = false ∧
      seInadmiteLaSolicitudDeSuspension true = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 46.4] La retroacción del 46.4 se rige por la misma condición que la suspensión cautelar del 46.2:
la deuda en periodo voluntario al presentar. -/
theorem la_retroaccion_y_la_suspension_cautelar_comparten_condicion :
    laAdmisionProduceEfectosDesdeLaPresentacion true =
        suspendeMientrasSeDecideLaAdmision {} .enPeriodoVoluntario ∧
      laAdmisionProduceEfectosDesdeLaPresentacion false =
        suspendeMientrasSeDecideLaAdmision {} .enPeriodoEjecutivo := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 46.4] El juicio de admisión es la negación de los indicios y no otra cosa. -/
theorem la_inadmision_es_la_falta_de_indicios (i : Bool) :
    seInadmiteLaSolicitudDeSuspension i = !i := rfl

/-- [RGRV 46.4] [RGRV 47.3] El acuerdo de inadmisión cierra la vía administrativa, pero la denegación del
tribunal sí se impugna ante la jurisdicción. -/
theorem la_inadmision_cierra_la_via_y_la_denegacion_abre_la_jurisdiccion :
    elAcuerdoDeInadmisionEsRecurribleEnViaAdministrativa = false ∧
      laDenegacionDelTribunalSeImpugnaEnLaJurisdiccion = true := by
  refine ⟨rfl, rfl⟩

/-! ### Art. 47: informe, dispensa parcial y garantía parcial -/

/-- [RGRV 47.1] El tribunal puede pedir informe sobre la suficiencia de las garantías. -/
example : sePuedePedirInformeSobreLasGarantias = true := by decide

/-- [RGRV 47.2] En la dispensa parcial el acuerdo especifica las garantías a constituir. -/
example : laDispensaParcialEspecificaLasGarantias = true := by decide

/-- [RGRV 47.3] Contra la denegación del tribunal cabe recurso contencioso-administrativo. -/
example : laDenegacionDelTribunalSeImpugnaEnLaJurisdiccion = true := by decide

/-- [RGRV 47.4] La garantía parcial se rige por el art. 45. -/
example : laGarantiaParcialSeRigePorElArt45 = true := by decide

/-! ## 4. Cuantías de los arts. 35, 36 y 64: 6.000, 72.000, 150.000 y 1.800.000 -/

/-! ### Art. 36: umbral de la alzada ordinaria -/

/-- [RGRV 36] El umbral de la alzada de las liquidaciones son 150.000 euros. -/
example : umbralDeLaAlzada false = euros 150000 := by decide

/-- [RGRV 36] El umbral de la alzada de las bases y valoraciones son 1.800.000 euros. -/
example : umbralDeLaAlzada true = euros 1800000 := by decide

/-- [RGRV 36] Una liquidación de 149.999 euros no cruza el umbral. -/
example : cruzaElUmbralDeLaAlzada (euros 149999) false = false := by decide

/-- [RGRV 36] Una liquidación de 150.000 euros exactos tampoco: el precepto exige «supere». -/
example : cruzaElUmbralDeLaAlzada (euros 150000) false = false := by decide

/-- [RGRV 36] Una liquidación de 150.001 euros sí lo cruza. -/
example : cruzaElUmbralDeLaAlzada (euros 150001) false = true := by decide

/-- [RGRV 36] Una base de 1.800.000 euros exactos no cruza su umbral. -/
example : cruzaElUmbralDeLaAlzada (euros 1800000) true = false := by decide

/-- [RGRV 36] Una base de 1.800.001 euros sí. -/
example : cruzaElUmbralDeLaAlzada (euros 1800001) true = true := by decide

/-- [RGRV 36] Una base de 200.000 euros cruza el umbral de las liquidaciones pero no el de las bases. -/
theorem una_base_de_doscientos_mil_no_cruza_su_propio_umbral :
    cruzaElUmbralDeLaAlzada (euros 200000) true = false ∧
      cruzaElUmbralDeLaAlzada (euros 200000) false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGRV 36] El umbral de las bases es doce veces el de las liquidaciones. -/
example : umbralDeLaAlzada true = 12 * umbralDeLaAlzada false := by decide

/-! ### Art. 64: umbral del procedimiento abreviado -/

/-- [RGRV 64] El umbral del abreviado de las liquidaciones son 6.000 euros. -/
example : umbralDelAbreviado false = euros 6000 := by decide

/-- [RGRV 64] El de las bases y valoraciones son 72.000 euros. -/
example : umbralDelAbreviado true = euros 72000 := by decide

/-- [RGRV 64] 5.999 euros entran en el abreviado. -/
example : entraEnElAbreviado (euros 5999) false = true := by decide

/-- [RGRV 64] 6.000 euros exactos no entran: el precepto exige «inferior a». -/
example : entraEnElAbreviado (euros 6000) false = false := by decide

/-- [RGRV 64] 6.001 euros tampoco. -/
example : entraEnElAbreviado (euros 6001) false = false := by decide

/-- [RGRV 64] Una base de 71.999 euros entra en el abreviado. -/
example : entraEnElAbreviado (euros 71999) true = true := by decide

/-- [RGRV 64] Una base de 72.000 euros exactos, no. -/
example : entraEnElAbreviado (euros 72000) true = false := by decide

/-- [RGRV 64] El umbral del abreviado de las bases también es doce veces el de las liquidaciones. -/
theorem el_umbral_del_abreviado_de_las_bases_es_doce_veces_el_de_las_liquidaciones :
    umbralDelAbreviado true = 12 * umbralDelAbreviado false := by decide

/-- [RGRV 36] [RGRV 64] Los dos umbrales crecen en la misma proporción, de modo que la razón entre la alzada
y el abreviado es la misma para las liquidaciones y para las bases. -/
theorem la_misma_razon_para_las_dos_vias :
    umbralDelAbreviado true * umbralDeLaAlzada false =
      umbralDeLaAlzada true * umbralDelAbreviado false := by decide

/-- [RGRV 36] [RGRV 64] Los cuatro umbrales del reglamento, para que un cambio de cifra salte aquí. -/
theorem los_cuatro_umbrales :
    umbralDeLaAlzada false = euros 150000 ∧ umbralDeLaAlzada true = euros 1800000 ∧
      umbralDelAbreviado false = euros 6000 ∧ umbralDelAbreviado true = euros 72000 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### Arts. 35.1 y 64: reparto entre abreviado y alzada -/

/-- [RGRV 64] Una reclamación de 5.999 euros va al abreviado. -/
example : seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 5999)) false = true := by decide

/-- [RGRV 64] Una de 6.000 euros exactos va al general. -/
example : seTramitaPorElProcedimientoAbreviado (cuantiaDe (euros 6000)) false = false := by decide

/-- [RGRV 36] [RGRV 64] El umbral exacto del abreviado no entra en él ni alcanza la alzada: queda en el
general sin alzada por razón de la cuantía. -/
theorem el_umbral_exacto_queda_fuera_de_las_dos_vias (b : Bool) :
    seTramitaPorElProcedimientoAbreviado (cuantiaDe (umbralDelAbreviado b)) b = false ∧
      cabeAlzadaOrdinaria (cuantiaDe (umbralDelAbreviado b)) b = false := by
  cases b <;> refine ⟨by decide, by decide⟩

/-- [RGRV 35.1] [RGRV 64] La cuantía indeterminada no entra en el abreviado. -/
example : seTramitaPorElProcedimientoAbreviado cuantiaIndeterminada false = false := by decide

/-- [RGRV 36] La cuantía indeterminada admite alzada ordinaria. -/
example : cabeAlzadaOrdinaria cuantiaIndeterminada true = true := by decide

/-- [RGRV 36] [RGRV 64] La cuantía indeterminada va al general y admite alzada en las dos vías. -/
theorem la_indeterminada_va_al_general_y_admite_alzada (b : Bool) :
    seTramitaPorElProcedimientoAbreviado cuantiaIndeterminada b = false ∧
      cabeAlzadaOrdinaria cuantiaIndeterminada b = true := by
  cases b <;> refine ⟨by decide, by decide⟩

/-- [RGRV 64] El tramo del abreviado queda siempre por debajo del de la alzada, por su propia vía: ninguna
reclamación que entre en el abreviado alcanza la alzada. -/
theorem el_tramo_abreviado_queda_por_debajo_del_de_la_alzada (i : Centimos) (b : Bool)
    (h : entraEnElAbreviado i b = true) : cruzaElUmbralDeLaAlzada i b = false := by
  unfold entraEnElAbreviado cruzaElUmbralDeLaAlzada at *
  cases b <;>
    (simp only [umbralDelAbreviado, umbralDeLaAlzada, reduceIte, Bool.false_eq_true,
        decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢
     intro h'
     exact absurd (Nat.lt_trans h' h) (by decide))

/-- [RGRV 36] [RGRV 64] Ninguna reclamación tramitada por el abreviado admite alzada ordinaria, tampoco por la
puerta de la cuantía indeterminada, que nunca entra en el abreviado. -/
theorem el_abreviado_nunca_admite_alzada (c : Cuantia) (b : Bool)
    (h : seTramitaPorElProcedimientoAbreviado c b = true) : cabeAlzadaOrdinaria c b = false := by
  unfold seTramitaPorElProcedimientoAbreviado cabeAlzadaOrdinaria entraEnElAbreviado
    umbralDelAbreviado umbralDeLaAlzada at *
  cases b
  · by_cases hind : c.indeterminada = true
    · simp [hind] at h
    · simp [hind, reduceIte, Bool.false_eq_true, decide_eq_true_eq,
        decide_eq_false_iff_not] at h ⊢
      exact Nat.le_trans (Nat.le_of_lt h) (by decide)
  · by_cases hind : c.indeterminada = true
    · simp [hind] at h
    · simp [hind, reduceIte, Bool.false_eq_true, decide_eq_true_eq,
        decide_eq_false_iff_not] at h ⊢
      exact Nat.le_trans (Nat.le_of_lt h) (by decide)

/-! ### Art. 35: la cuantía del acto -/

/-- [RGRV 35.1] El acto sin cuantificación económica es de cuantía indeterminada. -/
example : cuantiaIndeterminada.indeterminada = true := by decide

/-- [RGRV 35.1] Un importe de 1.234 euros da la cuantía de 1.234 euros, determinada. -/
example : cuantiaDe (euros 1234) = { importe := euros 1234, indeterminada := false } := by decide

/-- [RGRV 35.1.a)] Denegada una devolución de 1.000 euros y reconocidos 400, la cuantía es 600. -/
example : cuantiaDeLaMinoracion true (euros 1000) (euros 400) 0 = cuantiaDe (euros 600) := by decide

/-- [RGRV 35.1.a)] Si además resulta un importe a ingresar de 100 euros, la cuantía es 700. -/
example : cuantiaDeLaMinoracion true (euros 1000) (euros 400) (euros 100) = cuantiaDe (euros 700) := by
  decide

/-- [RGRV 35.1.a)] Lo reconocido no puede restar: con 400 solicitados y 1.000 reconocidos la diferencia es
cero y la cuantía no se vuelve negativa. -/
theorem la_minoracion_no_resta_nunca :
    cuantiaDeLaMinoracion true (euros 400) (euros 1000) 0 = cuantiaDe 0 := by decide

/-- [RGRV 35.1.f)] Si la solicitud no permite concretar la cantidad, la cuantía es indeterminada. -/
example : cuantiaDeLaMinoracion false (euros 1000) (euros 400) (euros 100) = cuantiaIndeterminada := by
  decide

/-- [RGRV 35.1.e)] Una sanción de 800 euros reducida en 200 se cuantifica en 800, no en 600. -/
example : cuantiaDeLaSancion (euros 600) (euros 200) = cuantiaDe (euros 800) := by decide

/-- [RGRV 35.1.e)] La sanción se cuantifica sin reducciones: la cuantía no es lo que se ingresa. -/
theorem la_sancion_se_cuantifica_sin_reducciones :
    cuantiaDeLaSancion (euros 600) (euros 200) ≠ cuantiaDe (euros 600) := by decide

/-- [RGRV 35.1.g)] Dos componentes impugnados de 100 y 250 euros dan 350. -/
example : cuantiaDeLosComponentes [euros 100, euros 250] = cuantiaDe (euros 350) := by decide

/-- [RGRV 35.1.g)] Sin componente impugnado la cuantía es cero, no indeterminada. -/
example : cuantiaDeLosComponentes [] = cuantiaDe 0 := by decide

/-- [RGRV 35.1.c)] La diligencia de embargo se cuantifica por el importe de la ejecución. -/
example : cuantiaDeLaDiligenciaDeEmbargo (euros 3000) = cuantiaDe (euros 3000) := by decide

/-- [RGRV 35.1.d)] El acuerdo de derivación se cuantifica por el importe derivado. -/
example : cuantiaDeLaDerivacion (euros 4000) = cuantiaDe (euros 4000) := by decide

/-- [RGRV 35.3] La actuación del particular se cuantifica por su pretensión. -/
example : cuantiaDeLaActuacionDelParticular (euros 800) = cuantiaDe (euros 800) := by decide

/-- [RGRV 35.2] Con dos deudas de 1.000 y 2.000 euros la cuantía es 2.000, no 3.000. -/
example : cuantiaDeVariosActos [euros 1000, euros 2000] = cuantiaDe (euros 2000) := by decide

/-- [RGRV 35.2] Varias deudas no se suman: la cuantía de las dos no es la de 3.000. -/
theorem la_cuantia_de_varias_deudas_no_las_suma :
    cuantiaDeVariosActos [euros 1000, euros 2000] ≠ cuantiaDe (euros 3000) := by decide

/-- [RGRV 35.2] Un acto con varios pronunciamientos del que alguno no es económico es indeterminado. -/
example : cuantiaDeActoConVariosPronunciamientos false (euros 5000) = cuantiaIndeterminada := by
  decide

/-- [RGRV 35.2] Si todos los pronunciamientos son económicos, vale el mayor. -/
example : cuantiaDeActoConVariosPronunciamientos true (euros 5000) = cuantiaDe (euros 5000) := by
  decide

/-- [RGRV 35.1.b)] Base negativa de 1.000.000 y deuda de 200.000: manda la deuda, que cruza el umbral de las
liquidaciones, y no la base, que no cruza el suyo. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 1000000) (euros 200000) = euros 200000 := by
  decide

/-- [RGRV 35.1.b)] Base de 50.000 y deuda de 10.000: manda la deuda, que queda fuera del abreviado, aunque en
términos absolutos sea menor. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 50000) (euros 10000) = euros 10000 := by decide

/-- [RGRV 35.1.b)] Si las dos magnitudes caen en la misma vía, vale la de mayor importe. -/
example : importeDeLaBaseNegativaYDeLaDeuda {} (euros 100000) (euros 20000) = euros 100000 := by
  decide

/-- [RGRV 35.1.b)] Con el criterio contrario, los mismos 50.000 y 10.000 se resuelven por el mayor. -/
example : importeDeLaBaseNegativaYDeLaDeuda { elDesempateSeHacePorLaViaMasGravosa := false }
    (euros 50000) (euros 10000) = euros 50000 := by
  decide

/-- [RGRV 35.1.b)] Suprimida una base de 80.000 y denegada una devolución cuyo párrafo a) da 20.000, manda la
base. -/
example : importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 80000) (euros 20000) = euros 80000 := by
  decide

/-- [RGRV 35.1.b)] Pero si la devolución denegada es de 80.000 y la base de 20.000, manda la devolución. -/
example : importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 20000) (euros 80000) = euros 80000 := by
  decide

/-- [RGRV 35.1.b)] El desempate del párrafo 4.º también rige para la base suprimida y la devolución del
párrafo a): 1.000.000 frente a 200.000 se resuelve por los 200.000, que cruzan el umbral de las
liquidaciones. -/
theorem el_desempate_rige_tambien_para_la_base_suprimida :
    importeDeLaBaseSuprimidaYDeLaDevolucion {} (euros 1000000) (euros 200000) = euros 200000 := by
  decide

/-- [RGRV 35.1.b)] Cuando sólo una de las dos magnitudes entra en el abreviado, la cuantía es la que queda
fuera de él, aunque sea menor en términos absolutos. -/
theorem el_desempate_elige_la_via_mas_gravosa :
    importeDeLaBaseNegativaYDeLaDeuda {} (euros 50000) (euros 10000) < euros 50000 ∧
      entraEnElAbreviado (importeDeLaBaseNegativaYDeLaDeuda {} (euros 50000) (euros 10000)) false =
        false := by
  refine ⟨by decide, by decide⟩

/-- [RGRV 35.1.f)] La rama del art. 35.1.f) no da un importe: hace indeterminada la reclamación y, con ello,
la lleva al general y a la alzada. -/
theorem la_minoracion_indeterminada_cambia_la_via :
    cabeAlzadaOrdinaria (cuantiaDeLaMinoracion false (euros 1000) (euros 400) 0) false = true ∧
      seTramitaPorElProcedimientoAbreviado
          (cuantiaDeLaMinoracion false (euros 1000) (euros 400) 0) false =
        false := by
  refine ⟨by decide, by decide⟩

/-! ## 5. Recurso de alzada (arts. 60 a 63) -/

/-- [RGRV 60.2] Resuelto el anulación, la alzada se cuenta desde su notificación. -/
example : inicioDelPlazoDeLaAlzada true = .desdeLaNotificacionDelAnulacion := by decide

/-- [RGRV 60.2] Sin anulación, desde la notificación de la resolución de la reclamación. -/
example : inicioDelPlazoDeLaAlzada false = .desdeLaNotificacionDeLaReclamacion := by decide

/-- [RGRV 60.3] El anulación extemporáneo no afecta al plazo de la alzada. -/
example : elAnulacionExtemporaneoAfectaALaAlzada = false := by decide

/-- [RGRV 60.4] Dictada fuera de plazo, la resolución del anulación se impugna de forma independiente. -/
example : laResolucionDelAnulacionSeImpugnaDeFormaIndependiente true = true := by decide

/-- [RGRV 60.4] Dictada en plazo, se impugna en el mismo recurso que la resolución de la reclamación. -/
example : laResolucionDelAnulacionSeImpugnaDeFormaIndependiente false = false := by decide

/-- [RGRV 61.1] La alzada se remite al Tribunal Central en un mes. -/
example : mesesParaRemitirLaAlzadaAlCentral = 1 := by decide

/-- [RGRV 61.1] El legitimado no personado alega en un mes. -/
example : mesesParaAlegarElNoPersonado = 1 := by decide

/-- [RGRV 61.1] El traslado al reclamante en primera instancia es de un mes. -/
example : mesesParaElTrasladoAlReclamante = 1 := by decide

/-- [RGRV 61.4] La unificación de doctrina se interpone en tres meses. -/
example : mesesParaLaUnificacionDeDoctrina = 3 := by decide

/-- [RGRV 60.4] La impugnación independiente es la excepción del art. 60.4 y no la regla: sólo una resolución
dictada fuera de plazo abre un recurso propio, y la que se dictó en plazo no lo tiene. -/
theorem solo_el_anulacion_extemporaneo_se_impugna_aparte (d : Bool)
    (h : laResolucionDelAnulacionSeImpugnaDeFormaIndependiente d = true) : d = true := by
  cases d
  · exact absurd h (by decide)
  · rfl

/-- [RGRV 60.3] [RGRV 60.4] El anulación extemporáneo no alarga la alzada, pero su resolución se impugna
aparte: las dos reglas del art. 60 no se contradicen. -/
theorem el_anulacion_extemporaneo_no_alarga_pero_se_impugna :
    elAnulacionExtemporaneoAfectaALaAlzada = false ∧
      laResolucionDelAnulacionSeImpugnaDeFormaIndependiente true = true := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 61.4] La unificación de doctrina triplica el plazo del mes de la alzada. -/
theorem la_unificacion_triplica_el_plazo_de_la_alzada :
    mesesParaLaUnificacionDeDoctrina = 3 * mesesParaRemitirLaAlzadaAlCentral := by decide

/-- [RGRV 61.1] Los tres traslados de la alzada duran un mes cada uno. -/
theorem los_traslados_de_la_alzada_duran_un_mes :
    mesesParaRemitirLaAlzadaAlCentral = mesesParaAlegarElNoPersonado ∧
      mesesParaAlegarElNoPersonado = mesesParaElTrasladoAlReclamante := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 61.2] La alzada de los órganos pide la suspensión con informe de indicios. -/
example : laAlzadaDeLosOrganosPideSuspensionConInformeDeIndicios = true := by decide

/-- [RGRV 61.3] La unificación de criterio se rige por el apartado 1. -/
example : laUnificacionDeCriterioSeRigePorElApartado1 = true := by decide

/-- [RGRV 62] El recurso extraordinario de revisión sigue el procedimiento de primera instancia. -/
example : elRecursoExtraordinarioDeRevisionSigueLaPrimeraInstancia = true := by decide

/-- [RGRV 63] Son tres los centros directivos legitimados. -/
example : centrosDirectivosLegitimados.length = 3 := by decide

/-- [RGRV 63] El Director del Departamento de Recaudación está legitimado. -/
example : CentroDirectivoLegitimado.deRecaudacionDeLaAgencia ∈ centrosDirectivosLegitimados := by
  decide

/-- [RGRV 63] El Director General del Tesoro y Política Financiera está legitimado. -/
example : CentroDirectivoLegitimado.delTesoroYPoliticaFinanciera ∈ centrosDirectivosLegitimados := by
  decide

/-- [RGRV 63] El de Costes de Personal y Pensiones Públicas está legitimado. -/
example :
    CentroDirectivoLegitimado.deCostesDePersonalYPensionesPublicas ∈ centrosDirectivosLegitimados :=
  by decide

/-- [RGRV 63] La lista de legitimados no repite ninguno y tiene tres: la legitimación del art. 63 es tasada. -/
theorem la_legitimacion_del_63_es_tasada :
    centrosDirectivosLegitimados.Nodup ∧ centrosDirectivosLegitimados.length = 3 := by
  refine ⟨by decide, by decide⟩

/-! ## 6. Costas (art. 51) -/

/-- [RGRV 51.1] Sin temeridad ni mala fe no hay conducta que reprochar. -/
example : ConductaProcesal.sinTemeridadNiMalaFe.hayTemeridadOMalaFe = false := by decide

/-- [RGRV 51.1] La temeridad por falta manifiesta de fundamento se aprecia. -/
example : ConductaProcesal.temeridadPorFaltaManifiestaDeFundamento.hayTemeridadOMalaFe = true := by
  decide

/-- [RGRV 51.1] La mala fe por abuso o fraude procedimental se aprecia. -/
example : ConductaProcesal.malaFePorAbusoOFraudeProcedimental.hayTemeridadOMalaFe = true := by decide

/-- [RGRV 51.1] La finalidad exclusivamente dilatoria es mala fe. -/
example : ConductaProcesal.finalidadExclusivamenteDilatoria.hayTemeridadOMalaFe = true := by decide

/-- [RGRV 51.1] La apreciación de la temeridad es potestativa. -/
example : laApreciacionDeLaTemeridadEsPotestativa = true := by decide

/-- [RGRV 51.1] La apreciación debe estar motivada. -/
example : laApreciacionDebeEstarMotivada = true := by decide

/-- [RGRV 51.4] Apreciada la temeridad, acordada la exigencia y desestimado todo: hay costas. -/
example : procedeLaCondenaEnCostas true true false = true := by decide

/-- [RGRV 51.4] Con estimación, aunque sea parcial, no hay costas. -/
example : procedeLaCondenaEnCostas true true true = false := by decide

/-- [RGRV 51.1] Apreciada la temeridad pero sin acuerdo de exigirla, no hay condena. -/
example : procedeLaCondenaEnCostas true false false = false := by decide

/-- [RGRV 51.4] Sin temeridad no hay costas aunque se desestime todo. -/
example : procedeLaCondenaEnCostas false true false = false := by decide

/-- [RGRV 51.2] El apartado que cuantificaba las costas está anulado por la STS de 3 de junio de 2019. -/
example : laCuantiaDeLasCostasEstaFijadaEnElReglamento = false := by decide

/-- [RGRV 51.3] Las costas impagadas se exaccionan por el procedimiento de apremio. -/
example : seExaccionanLasCostasPorElProcedimientoDeApremio true = true := by decide

/-- [RGRV 51.3] Satisfechas en el plazo del art. 62.2, no van al apremio. -/
example : seExaccionanLasCostasPorElProcedimientoDeApremio false = false := by decide

/-- [RGRV 51.5] Contra la condena en costas no cabe recurso administrativo. -/
example : laCondenaEnCostasAdmiteRecursoAdministrativo = false := by decide

/-- [RGRV 51.5] Con alzada, la condena se revisa con ella. -/
example : seRevisaConLaAlzada true = true := by decide

/-- [RGRV 51.5] Sin alzada no hay cauce para revisar la condena. -/
example : seRevisaConLaAlzada false = false := by decide

/-- [RGRV 51.4] La condena exige las tres condiciones: apreciación, acuerdo de exigirla y desestimación
íntegra. Ninguna de las tres basta por sí sola. -/
theorem la_condena_exige_las_tres_condiciones (a b c : Bool) :
    procedeLaCondenaEnCostas a b c = true ↔ (a = true ∧ b = true ∧ c = false) := by
  cases a <;> cases b <;> cases c <;> decide

/-- [RGRV 51.4] La estimación de cualquier alcance excluye las costas, se aprecie o no la temeridad y se
acuerde o no exigirlas. -/
theorem la_estimacion_excluye_las_costas (a b : Bool) :
    procedeLaCondenaEnCostas a b true = false := by
  cases a <;> cases b <;> rfl

/-- [RGRV 51.5] La condena no se recurre sola: sólo la revisa la alzada que proceda, y sin alzada no hay
cauce. -/
theorem la_condena_solo_se_revisa_con_la_alzada :
    laCondenaEnCostasAdmiteRecursoAdministrativo = false ∧
      seRevisaConLaAlzada false = false := by
  refine ⟨rfl, rfl⟩

/-- [RGRV 51.1] Las cuatro conductas del art. 51.1 se reparten en una sin reproche y tres con él. -/
theorem solo_una_conducta_carece_de_temeridad (c : ConductaProcesal) :
    c.hayTemeridadOMalaFe = false ↔ c = .sinTemeridadNiMalaFe := by
  cases c <;> decide

/-- [RGRV 51.2] Sin cuantía reglamentaria, las costas no pueden liquidarse por el apartado anulado: la condena
se acuerda pero su importe se fija fuera del reglamento. -/
theorem la_cuantia_de_las_costas_no_esta_en_el_reglamento :
    laCuantiaDeLasCostasEstaFijadaEnElReglamento = false ∧
      procedeLaCondenaEnCostas true true false = true := by
  refine ⟨rfl, rfl⟩

/-! ## 7. Ejecución de resoluciones (arts. 66 a 71) y notificación (art. 50.3) -/

/-- [RGRV 66.1] Sin suspensión vigente la resolución se ejecuta en sus propios términos. -/
example : seEjecutaEnSusPropiosTerminos false = true := by decide

/-- [RGRV 66.1] Con la suspensión mantenida en otras instancias, no se ejecuta. -/
example : seEjecutaEnSusPropiosTerminos true = false := by decide

/-- [RGRV 66.1] La interposición de la alzada por los órganos no impide la ejecución. -/
example : laAlzadaDeLosOrganosImpideLaEjecucion = false := by decide

/-- [RGRV 66.2] Los actos de ejecución se notifican en un mes. -/
example : mesesParaNotificarLosActosDeEjecucion = 1 := by decide

/-- [RGRV 66.2] La obligación conexa se regulariza en un mes. -/
example : mesesParaRegularizarLaObligacionConexa = 1 := by decide

/-- [RGRV 66.2] Los actos de ejecución no forman parte del procedimiento de origen. -/
example : losActosDeEjecucionFormanParteDelProcedimientoDeOrigen = false := by decide

/-- [RGRV 66.3] La anulación parcial conserva los actos y trámites no afectados. -/
example : seConservanLosActosNoAfectados = true := by decide

/-- [RGRV 66.3] Anuladas las liquidaciones, se exigen intereses sobre la nueva. -/
example : seExigenInteresesSobreLaNuevaLiquidacion = true := by decide

/-- [RGRV 66.3] Con la cuota inalterada se rectifica el acto en lugar de sustituirlo. -/
example : seRectificaParcialmenteElActo true = true := by decide

/-- [RGRV 66.3] Si la cuota cambia, no hay rectificación parcial. -/
example : seRectificaParcialmenteElActo false = false := by decide

/-- [RGRV 66.3] Sin ingreso previo del acto no hay cantidad que compensar. -/
example : procedeLaCompensacionDelArt73_1 false = false := by decide

/-- [RGRV 66.3] Con ingreso previo, procede la compensación del art. 73.1. -/
example : procedeLaCompensacionDelArt73_1 true = true := by decide

/-- [RGRV 66.4] Con vicio de forma y sin resolver el fondo, se retrotraen las actuaciones. -/
example : seOrdenaLaRetroaccion true true = true := by decide

/-- [RGRV 66.4] Resuelto el fondo, no hay retroacción. -/
example : seOrdenaLaRetroaccion true false = false := by decide

/-- [RGRV 66.4] Sin vicio de forma tampoco la hay, aunque no se resuelva el fondo. -/
example : seOrdenaLaRetroaccion false true = false := by decide

/-- [RGRV 66.5] La estimación total sin nuevo acto anula lo que trae causa del acto anulado. -/
example : laEstimacionTotalAnulaLosActosDerivados true = true := by decide

/-- [RGRV 66.5] La estimación parcial, que exige nuevo acto, no anula lo derivado. -/
example : laEstimacionTotalAnulaLosActosDerivados false = false := by decide

/-- [RGRV 66.6] Confirmado el acto en periodo voluntario, se abre el plazo del art. 62.2. -/
example : consecuenciaDeLaConfirmacion .enPeriodoVoluntario true = .seAbreElPlazoDeIngresoDel62_2 := by
  decide

/-- [RGRV 66.6] En ejecutivo con la providencia ya notificada, el apremio continúa. -/
example : consecuenciaDeLaConfirmacion .enPeriodoEjecutivo true = .continuaElApremio := by decide

/-- [RGRV 66.6] En ejecutivo sin providencia notificada antes de la suspensión, el apremio se inicia. -/
example : consecuenciaDeLaConfirmacion .enPeriodoEjecutivo false = .iniciaElApremio := by decide

/-- [RGRV 66.6.a)] En voluntario el devengo empieza al día siguiente del vencimiento. -/
example : inicioDelDevengoEnPeriodoVoluntario 15 = 16 := by decide

/-- [RGRV 66.6.b)] En ejecutivo el devengo empieza el mismo día en que surtió efecto la suspensión. -/
example : inicioDelDevengoEnPeriodoEjecutivo 15 = 15 := by decide

/-- [RGRV 66.6] Del 20 al 30 de un mismo mes hay diez días de intereses. -/
example : diasDeIntereses 20 30 = 10 := by decide

/-- [RGRV 66.6] Si la suspensión surte efecto el día del fin, no hay días de intereses. -/
example : diasDeIntereses 15 15 = 0 := by decide

/-- [RGRV 66.7] La garantía se devuelve de oficio. -/
example : laGarantiaSeDevuelveDeOficio = true := by decide

/-- [RGRV 66.7] La devolución de la garantía no exige solicitud del interesado. -/
example : laDevolucionDeLaGarantiaExigeSolicitud = false := by decide

/-- [RGRV 68] Cabe pedir aclaración al tribunal antes de ejecutar. -/
example : sePuedePedirAclaracionAlTribunal = true := by decide

/-- [RGRV 69.2] El interesado presenta los documentos de los actos idénticos en un mes. -/
example : mesesParaPresentarLosActosIdenticos = 1 := by decide

/-- [RGRV 69.1] Un acto idéntico y ya firme en vía administrativa no recibe la extensión. -/
example : seExtiendeLaResolucion true false = false := by decide

/-- [RGRV 69.1] Un acto idéntico y no firme sí la recibe. -/
example : seExtiendeLaResolucion true true = true := by decide

/-- [RGRV 69.1] Un acto no idéntico no la recibe aunque no sea firme. -/
example : seExtiendeLaResolucion false false = false := by decide

/-- [RGRV 71.2] Sólo la anulación por defecto de tramitación se extiende por el tribunal. -/
example : losTribunalesAtiendenLosRequerimientos true = true := by decide

/-- [RGRV 71.1] La anulación por otra razón no la extiende el tribunal. -/
example : losTribunalesAtiendenLosRequerimientos false = false := by decide

/-- [RGRV DA3.2] Sin las condiciones de admisión no se sustituye la remisión del expediente. -/
example : seSustituyeLaRemisionPorLaPuestaADisposicion false = false := by decide

/-- [RGRV DA3.2] Con ellas, sí. -/
example : seSustituyeLaRemisionPorLaPuestaADisposicion true = true := by decide

/-- [RGRV DT3] En 2006 el abreviado alcanzaba 2.000 euros. -/
example : umbralTransitorioDelAbreviado false = euros 2000 := by decide

/-- [RGRV DT3] Y 24.000 si se impugnaban bases o valoraciones. -/
example : umbralTransitorioDelAbreviado true = euros 24000 := by decide

/-- [RGRV 66.6] En periodo voluntario el inicio del devengo no depende de nada más: es el día siguiente al
vencimiento, de modo que los intereses empiezan después de él. -/
theorem el_devengo_en_voluntario_empieza_despues_del_vencimiento (v : Nat) :
    v < inicioDelDevengoEnPeriodoVoluntario v := by
  exact Nat.lt_succ_self v

/-- [RGRV 66.6] La providencia de apremio sólo decide en periodo ejecutivo: confirmado el acto en voluntario,
el resultado es el mismo con providencia notificada o sin ella. -/
theorem la_providencia_solo_decide_en_ejecutivo (antes : Bool) :
    consecuenciaDeLaConfirmacion .enPeriodoVoluntario antes = .seAbreElPlazoDeIngresoDel62_2 := rfl

/-- [RGRV 66.6] En ejecutivo, la providencia notificada antes de la suspensión separa el apremio que continúa
del que se inicia. -/
theorem la_providencia_separa_continuar_de_iniciar :
    consecuenciaDeLaConfirmacion .enPeriodoEjecutivo true ≠
      consecuenciaDeLaConfirmacion .enPeriodoEjecutivo false := by decide

/-- [RGRV 66.1] La ejecución cede sólo ante una suspensión vigente. -/
theorem la_ejecucion_cede_solo_ante_una_suspension_vigente (m : Bool) :
    seEjecutaEnSusPropiosTerminos m = false ↔ m = true := by
  cases m <;> decide

/-- [RGRV 66.4] Sin vicio de forma nunca hay retroacción, se resuelva o no el fondo. -/
theorem sin_vicio_de_forma_nunca_hay_retroaccion (fondo : Bool) :
    seOrdenaLaRetroaccion false fondo = false := rfl

/-- [RGRV 66.2] La ejecución es un procedimiento nuevo, con dos plazos de un mes propios. -/
theorem la_ejecucion_tiene_plazos_propios :
    mesesParaNotificarLosActosDeEjecucion = 1 ∧ mesesParaRegularizarLaObligacionConexa = 1 ∧
      losActosDeEjecucionFormanParteDelProcedimientoDeOrigen = false := by
  refine ⟨rfl, rfl, rfl⟩

/-- [RGRV 69.1] La extensión de la resolución exige las dos condiciones a la vez: identidad del acto y falta
de firmeza. -/
theorem la_extension_exige_identidad_y_no_firmeza (i f : Bool) :
    seExtiendeLaResolucion i f = true ↔ (i = true ∧ f = true) := by
  cases i <;> cases f <;> decide

/-! ### Art. 67: reducción proporcional de la garantía -/

/-- [RGRV 67.1] Con estimación parcial, solicitud, suspensión mantenida y resolución reducible, procede la
reducción. -/
example : procedeLaReduccionProporcional true true true false = true := by decide

/-- [RGRV 67.1] Si la resolución es de las excluidas del art. 241.3, no procede. -/
example : procedeLaReduccionProporcional true true true true = false := by decide

/-- [RGRV 67.1] Sin estimación parcial no procede. -/
example : procedeLaReduccionProporcional false true true false = false := by decide

/-- [RGRV 67.1] Sin solicitud del interesado tampoco. -/
example : procedeLaReduccionProporcional true false true false = false := by decide

/-- [RGRV 66.1] [RGRV 67.1] Si la resolución se ejecuta en sus propios términos, no se mantiene la suspensión
y no hay reducción. -/
example : procedeLaReduccionProporcional true true false false = false := by decide

/-- [RGRV 67.1] Quince días para que el órgano cuantifique la obligación subsistente. -/
example : diasParaCuantificarLaReduccion = 15 := by decide

/-- [RGRV 67.1] La garantía anterior sigue afecta hasta que se formalice la nueva. -/
example : laGarantiaAnteriorSigueAfectaHastaLaNuevaFormalizacion = true := by decide

/-- [RGRV 67.1] La reducción exige las cuatro condiciones del precepto a la vez. -/
theorem la_reduccion_exige_las_cuatro_condiciones (e s m n : Bool) :
    procedeLaReduccionProporcional e s m n = true ↔
      (e = true ∧ s = true ∧ m = true ∧ n = false) := by
  cases e <;> cases s <;> cases m <;> cases n <;> decide

/-! ### Art. 50.3: el último domicilio señalado -/

/-- [RGRV 50.3] Con varios domicilios señalados se notifica en el último. -/
example : elUltimoDomicilioSenalado [1, 2, 3] = some 3 := by decide

/-- [RGRV 50.3] Sin domicilio señalado no hay domicilio que tomar del expediente. -/
example : elUltimoDomicilioSenalado [] = none := by decide

/-- [RGRV 50.3] El domicilio que vale es el último y no el primero: la notificación practicada en el primero
no vale. -/
theorem el_domicilio_que_vale_es_el_ultimo : elUltimoDomicilioSenalado [7, 9] ≠ some 7 := by decide

/-! ## 8. Fronteras reunidas -/

/-- [RGRV 36] [RGRV 64] Las ocho fronteras de cuantía del reglamento, en un solo enunciado, para que un
cambio de cifra no desplace una sola sin saltar aquí. -/
theorem las_ocho_fronteras_de_cuantia :
    entraEnElAbreviado (euros 5999) false = true ∧
      entraEnElAbreviado (euros 6000) false = false ∧
        entraEnElAbreviado (euros 71999) true = true ∧
          entraEnElAbreviado (euros 72000) true = false ∧
            cruzaElUmbralDeLaAlzada (euros 150000) false = false ∧
              cruzaElUmbralDeLaAlzada (euros 150001) false = true ∧
                cruzaElUmbralDeLaAlzada (euros 1800000) true = false ∧
                  cruzaElUmbralDeLaAlzada (euros 1800001) true = true :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- [RGRV 25.1] [RGRV 39.1] [RGRV 46.4] La falta de solicitud es el único supuesto que no suspende, y la
solicitud sin indicios es la única que se inadmite: la regla es la misma en las dos vías. -/
theorem la_falta_de_solicitud_es_el_unico_supuesto_que_no_suspende :
    suspendeLaEjecucion .sinSolicitud = false ∧
      suspendeEnLaViaEconomicoAdministrativa .sinSolicitud = false ∧
        seInadmiteLaSolicitudDeSuspension false = true := by
  refine ⟨rfl, rfl, rfl⟩

/-- [RGRV 2.2] [RGRV 5.3] [RGRV 18.3] [RGRV 26.1] [RGRV 67.1] Los plazos en días del reglamento: quince para
la audiencia de los procedimientos especiales y la cuantificación de la reducción; diez para la subsanación,
la representación, la propuesta de devolución y las alegaciones del art. 26. -/
theorem los_plazos_de_dias_del_reglamento :
    Tramite.audienciaEnLosProcedimientosEspeciales.plazoEnDias = 15 ∧
      Tramite.cuantificacionDeLaReduccionDeLaGarantia.plazoEnDias = 15 ∧
        Tramite.subsanacionDelEscrito.plazoEnDias = 10 ∧
          Tramite.acreditacionDeLaRepresentacion.plazoEnDias = 10 ∧
            Tramite.propuestaDeResolucionDeLaDevolucion.plazoEnDias = 10 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- [RGRV 36] [RGRV 64] [RGRV DT3] El umbral transitorio de 2006 cabe tres veces en el vigente: el abreviado
pasó de 2.000 a 6.000 euros y de 24.000 a 72.000. -/
theorem el_umbral_transitorio_cabe_tres_veces_en_el_vigente :
    (∀ b : Bool, 3 * umbralTransitorioDelAbreviado b = umbralDelAbreviado b) ∧
      umbralTransitorioDelAbreviado false = euros 2000 := by
  refine ⟨?_, rfl⟩
  intro b
  cases b <;> decide

end LeyEspanola.Pruebas.AdversarialesRGRVA
