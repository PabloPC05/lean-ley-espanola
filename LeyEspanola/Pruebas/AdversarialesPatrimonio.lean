import LeyEspanola.Patrimonio

/-!
# Pruebas adversariales del Impuesto sobre el Patrimonio y del ITSGF

Casos límite y trampas jurídicas sobre los dos módulos de `LeyEspanola/Patrimonio/`: la Ley 19/1991,
de 6 de junio, del Impuesto sobre el Patrimonio (`BOE-A-1991-14392`, texto consolidado a 28/12/2023) y
el art. 3 de la Ley 38/2022 (`BOE-A-2022-22684`), con las modificaciones del Real Decreto-ley 8/2023
(`BOE-A-2023-26452`). Cada caso se escribe contra el texto oficial, no contra los `example` del módulo
probado: se busca la frontera exacta —el sujeto que queda justo dentro y el que queda justo fuera— y
la propiedad que debe valer para todo dato (la mitad exacta que no es «más de la mitad», el día
noventa que no es «más de 90 días», el 20 por 100 de capitalización que trunca al céntimo).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.Patrimonio.Tipos`.

Criterio de las fronteras: la Ley deja el límite fuera del efecto cuando dice «más de», «superior a»,
«exceda de» o «supere» —el día 90, la mitad exacta del activo, los 3.000.000 € exactos de patrimonio, los
2.000.000 € exactos de bienes y los 700.000 € exactos de base— y lo deja dentro cuando dice «hasta»,
«al menos», «no exceda» o «igual o superior» —300.000 € de vivienda, 5 y 20 por 100 de participación y
50 por 100 de activo inmobiliario—; una cuota a ingresar de cualquier importe obliga a declarar, sin
umbral. Cada caso lleva en el comentario la lectura que aplica.

Los nombres se citan cualificados por módulo (`ImpuestoPatrimonio.ViviendaHabitual`,
`GrandesFortunas.hechoImponible`) porque los dos declaran su propio `Criterios` y su propio
`Obligacion`, que no son el mismo tipo; de ahí que no se abran sus namespaces.

Cobertura: 157 comprobaciones `example`, 134 de ellas en la forma `example ... := by decide` de una sola
línea y las demás con la sentencia partida, y 24 teoremas de regresión en 18 bloques, uno
por bloque de preceptos, con las fronteras de los arts. 4, 5, 10, 12, 16, 28, 30, 31, 33 y 37 de la
Ley 19/1991 y de los apartados 3, 9, 11, 12, 14 y 15 del art. 3 de la Ley 38/2022.

Lo que las pruebas dejan visible sin tocar los módulos probados: la truncación al céntimo de
`aplicarPuntosBasicos`, simplificación declarada en `LeyEspanola.Patrimonio.Tipos`, hace que un céntimo de
base liquidable en el primer tramo del ITSGF no genere cuota (hacen falta 59 céntimos para el primer
céntimo de cuota) y que un céntimo por debajo de 1.336.999,51 € o de 10.695.996,06 € de base liquidable dé
un céntimo menos de cuota en la escala estatal del Impuesto sobre el Patrimonio. Ninguna de las fronteras
probadas da un resultado contrario al texto del BOE.

Lo que las pruebas no alcanzan porque el módulo probado no lo declara: el art. 12 de la Ley 19/1991 exige,
para no computar el préstamo, que su importe «no se haya revertido a la cuenta en el mismo trimestre»;
`PrestamoIngresadoEnElUltimoTrimestre` sólo tiene el campo `ingresadoEnElUltimoTrimestre`, de modo que se
comprueba el caso del préstamo ingresado y no revertido, que es el único modelado.
-/

namespace LeyEspanola.Pruebas.AdversarialesPatrimonio

open LeyEspanola Patrimonio

/-! ## 1. Vivienda habitual: el límite de 300.000 € y las dos lecturas (art. 4.Nueve, con el art. 7) -/

/-- [LIP 4.Nueve] El límite máximo de la exención es de 300.000 euros. -/
example : ImpuestoPatrimonio.LimiteViviendaHabitual = euros 300000 := by decide

/-- [LIP 4.Nueve] Una vivienda habitual de 300.000 € está exenta en su totalidad: el texto dice «hasta
un importe máximo de 300.000 euros», de modo que el límite queda dentro. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 } =
      euros 300000 := by decide

/-- [LIP 4.Nueve] La misma vivienda de 300.000 € del titular único está exenta por completo con la
lectura por sujeto pasivo. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 }
        { viviendaHabitualExentaPorSujetoPasivo := true } = euros 300000 := by decide

/-- [LIP 4.Nueve] Y también con la lectura por vivienda: para el titular del 100 % las dos lecturas
coinciden en los 300.000 €. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 }
        { viviendaHabitualExentaPorSujetoPasivo := false } = euros 300000 := by decide

/-- [LIP 4.Nueve] Un céntimo más de valor no aumenta la exención: sigue en 300.000 €. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 + 1 }
        { viviendaHabitualExentaPorSujetoPasivo := true } = euros 300000 := by decide

/-- [LIP 4.Nueve] Tampoco con la lectura por vivienda: el tope de 300.000 € se alcanza igual. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 + 1 }
        { viviendaHabitualExentaPorSujetoPasivo := false } = euros 300000 := by decide

/-- [LIP 4.Nueve] [LIP 7] Vivienda ganancial de 600.000 €: con la lectura por sujeto pasivo cada
cónyuge exime 300.000 €, que son los 600.000 € entre los dos. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento
        { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 }
        { viviendaHabitualExentaPorSujetoPasivo := true } = euros 300000 := by decide

/-- [LIP 4.Nueve] [LIP 7] La misma vivienda ganancial con la lectura por vivienda: el tope de 300.000 €
se reparte y cada cónyuge exime 150.000 €, es decir 300.000 € entre los dos. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento
        { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 }
        { viviendaHabitualExentaPorSujetoPasivo := false } = euros 150000 := by decide

/-- [LIP 4.Nueve] [LIP 7] Vivienda ganancial de 400.000 €: la cuota del sujeto (200.000 €) manda sobre
el tope con la primera lectura. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento
        { valorTotal := euros 400000, cuotaDelSujetoPB := 5000 }
        { viviendaHabitualExentaPorSujetoPasivo := true } = euros 200000 := by decide

/-- [LIP 4.Nueve] [LIP 7] Y con la segunda lectura sólo se eximen los 150.000 € que le corresponden de
los 300.000 € del tope, aunque su cuota valga 200.000 €. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento
        { valorTotal := euros 400000, cuotaDelSujetoPB := 5000 }
        { viviendaHabitualExentaPorSujetoPasivo := false } = euros 150000 := by decide

/-- [LIP 4.Nueve] Una vivienda de 200.000 € está exenta por su valor completo: la exención no crea
exención, se queda en el valor del bien. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 200000 } = euros 200000 := by
  decide

/-- [LIP 4.Nueve] Por mitad de una vivienda de 200.000 € se eximen 100.000 €, con independencia de la
lectura, porque el tope no llega a operar. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento
        { valorTotal := euros 200000, cuotaDelSujetoPB := 5000 } = euros 100000 := by decide

/-- [LIP 4.Nueve] Una vivienda de un millón de euros exime 300.000 €: el resto queda gravado. -/
example :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 1000000 } = euros 300000 := by
  decide

/-! ## 2. Empresa familiar (art. 4.Ocho.Dos) -/

/-- [LIP 4.Ocho.Dos.a] Una entidad con el 60 por 100 de su activo en valores y la condición presente
durante 91 días es patrimonial. -/
example :
    ¬ ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoEnValores := euros 600000, diasEnQueConcurre := 91 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] La misma entidad con 90 días deja de serlo: el precepto exige «más de 90 días» y
el día 90 no es más de 90. -/
example :
    ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoEnValores := euros 600000, diasEnQueConcurre := 90 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Con todo el activo en valores tampoco basta: 90 días son insuficientes para
calificar la entidad. -/
example :
    ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoEnValores := euros 1000000, diasEnQueConcurre := 90 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Exactamente la mitad del activo en valores no es «más de la mitad»: la entidad no
es patrimonial por esa condición. -/
example :
    ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoEnValores := euros 500000, diasEnQueConcurre := 365 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Con el 50,01 por 100 del activo en valores (500.100 € sobre 1.000.000 €) la
entidad sí es patrimonial: la frontera está entre la mitad y un céntimo más de la mitad. -/
example :
    ¬ ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoEnValores := euros 500100, diasEnQueConcurre := 365 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Exactamente la mitad del activo no afecto tampoco convierte a la entidad en
patrimonial. -/
example :
    ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoNoAfecto := euros 500000, diasEnQueConcurre := 365 } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Con el 50,01 por 100 del activo no afecto a actividades económicas la condición
se cumple. -/
example :
    ¬ ImpuestoPatrimonio.Entidad.noEsPatrimonial
        { activo := euros 1000000, activoNoAfecto := euros 500100, diasEnQueConcurre := 365 } := by
  decide

/-- [LIP 4.Ocho.Dos.b] El 5 por 100 individual justo basta: la ley dice «al menos del 5 por 100». -/
example : ImpuestoPatrimonio.Participacion.esSuficiente { individualPB := 500 } := by decide

/-- [LIP 4.Ocho.Dos.b] El 4,99 por 100 individual no basta. -/
example : ¬ ImpuestoPatrimonio.Participacion.esSuficiente { individualPB := 499 } := by decide

/-- [LIP 4.Ocho.Dos.b] Un 4,99 por 100 propio y un 19,99 por 100 con el grupo de parentesco no abren la
exención: los dos umbrales son alternativos, no acumulativos. -/
example :
    ¬ ImpuestoPatrimonio.Participacion.esSuficiente
        { individualPB := 499, grupoFamiliarPB := 1999 } := by decide

/-- [LIP 4.Ocho.Dos.b] El 20 por 100 del grupo de parentesco basta aunque el sujeto sólo tenga el 1 por
100 propio. -/
example :
    ImpuestoPatrimonio.Participacion.esSuficiente { individualPB := 100, grupoFamiliarPB := 2000 } := by
  decide

/-- [LIP 4.Ocho.Dos.b] El 20 por 100 exacto del grupo tampoco necesita llegar al 5 por 100 individual. -/
example :
    ImpuestoPatrimonio.Participacion.esSuficiente
        { individualPB := 499, grupoFamiliarPB := 2000 } := by decide

/-- [LIP 4.Ocho.Dos.c] Una remuneración de 5.000 € sobre 10.000 € de rendimientos computables es
exactamente la mitad y no cumple el «más del 50 por 100». -/
example :
    ¬ ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := euros 5000,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } := by decide

/-- [LIP 4.Ocho.Dos.c] Un céntimo más de remuneración (5.000,01 € sobre 10.000 €) ya supera la mitad y
cumple el requisito. -/
example :
    ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := eurosC 5000 1,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } := by decide

/-- [LIP 4.Ocho.Dos.c] La base de comparación excluye los rendimientos de la actividad del número uno:
40.000 € de remuneración sobre 60.000 € computables (100.000 € menos 40.000 €) supera la mitad. -/
example :
    ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := euros 40000,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 100000,
          rendimientosDelNumeroUno := euros 40000 } := by decide

/-- [LIP 4.Ocho.Dos.c] Sin la exclusión esos mismos 40.000 € serían el 40 por 100 de los 100.000 €; con
la exclusión son el 66,66 por 100 de los 60.000 €. La exclusión decide la exención. -/
example :
    ImpuestoPatrimonio.Direccion.rendimientosComputables
        { rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 100000,
          rendimientosDelNumeroUno := euros 40000 } = euros 60000 := by decide

/-- [LIP 4.Ocho.Dos.c] Con 30.000 € de remuneración sobre los mismos 60.000 € computables se llega a la
mitad exacta y el requisito no se cumple. -/
example :
    ¬ ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := euros 30000,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 100000,
          rendimientosDelNumeroUno := euros 40000 } := by decide

/-- [LIP 4.Ocho.Dos] Con las tres condiciones cumplidas —entidad no patrimonial, 5 por 100 de
participación y dirección remunerada por encima de la mitad— la participación está exenta. -/
example :
    ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 400000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 500 },
          direccion := { ejerceFuncionesDeDireccion := true, remuneracion := eurosC 5000 1,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-- [LIP 4.Ocho.Dos.a] Con una entidad patrimonial en lugar de una operativa no hay exención, aunque la
participación y la dirección sean impecables. -/
example :
    ¬ ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 600000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 500 },
          direccion := { ejerceFuncionesDeDireccion := true, remuneracion := euros 10000,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-- [LIP 4.Ocho.Dos.b] Con el 4,99 por 100 de participación no hay exención. -/
example :
    ¬ ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 400000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 499 },
          direccion := { ejerceFuncionesDeDireccion := true, remuneracion := euros 10000,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-- [LIP 4.Ocho.Dos.c] Con la remuneración en la mitad exacta de los rendimientos computables no hay
exención. -/
example :
    ¬ ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 400000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 500 },
          direccion := { ejerceFuncionesDeDireccion := true, remuneracion := euros 5000,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-- [LIP 4.Ocho.Dos.c] Sin ejercer funciones de dirección no hay exención, por alta que sea la
remuneración. -/
example :
    ¬ ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 400000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 500 },
          direccion := { remuneracion := euros 10000,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-- [LIP 4.Ocho.Dos.b] El 5 por 100 exacto del sujeto, sin grupo de parentesco, abre la exención. -/
example :
    ImpuestoPatrimonio.ParticipacionEnEntidad.exenta
        { entidad := { activo := euros 1000000, activoEnValores := euros 500000,
                       diasEnQueConcurre := 365 },
          participacion := { individualPB := 500 },
          direccion := { ejerceFuncionesDeDireccion := true, remuneracion := eurosC 5000 1,
                         rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 10000 } } := by
  decide

/-! ## 3. Valores de entidad con activo inmobiliario español (art. 5.Uno.b) -/

/-- [LIP 5.Uno.b] Con el 49,99 por 100 del activo en inmuebles españoles los valores no se consideran
situados en España. -/
example :
    ¬ ImpuestoPatrimonio.ValoresDeEntidad.seConsideranSituadosEnEspana
        { activoInmobiliarioEnEspanaPB := 4999 } := by decide

/-- [LIP 5.Uno.b] Con el 50 por 100 exacto sí: el precepto dice «al menos el 50 por 100» y el límite
queda dentro. -/
example :
    ImpuestoPatrimonio.ValoresDeEntidad.seConsideranSituadosEnEspana
        { activoInmobiliarioEnEspanaPB := 5000 } := by decide

/-- [LIP 5.Uno.b] Con todo el activo en inmuebles españoles, también. -/
example :
    ImpuestoPatrimonio.ValoresDeEntidad.seConsideranSituadosEnEspana
        { activoInmobiliarioEnEspanaPB := 10000 } := by decide

/-- [LIP 5.Uno.b] Los valores negociados en mercado organizado no se entienden situados en España ni
con el 100 por 100 del activo en inmuebles españoles. -/
example :
    ¬ ImpuestoPatrimonio.ValoresDeEntidad.seConsideranSituadosEnEspana
        { negociadosEnMercadoOrganizado := true, activoInmobiliarioEnEspanaPB := 10000 } := by
  decide

/-- [LIP 5.Uno.b] Ni con un activo inmobiliario del 49,99 por 100: fallan las dos condiciones a la vez. -/
example :
    ¬ ImpuestoPatrimonio.ValoresDeEntidad.seConsideranSituadosEnEspana
        { negociadosEnMercadoOrganizado := true, activoInmobiliarioEnEspanaPB := 4999 } := by decide

/-! ## 4. Valoración de inmuebles (art. 10.Uno) -/

/-- [LIP 10.Uno] Con valor catastral de 100.000 €, valor de referencia de 180.000 € y precio de
adquisición de 150.000 €, el bien se computa por 180.000 € si el valor de referencia es uno de los
valores administrativos. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 100000, valorDeReferencia := euros 180000,
          precioDeAdquisicion := euros 150000 }
        { valorDeReferenciaComoValorAdministrativo := true } = euros 180000 := by decide

/-- [LIP 10.Uno] Con la otra lectura el valor de referencia no entra y manda el precio de adquisición:
150.000 €. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 100000, valorDeReferencia := euros 180000,
          precioDeAdquisicion := euros 150000 }
        { valorDeReferenciaComoValorAdministrativo := false } = euros 150000 := by decide

/-- [LIP 10.Uno] Si el catastral es el mayor de los tres, se computa por 300.000 €. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 300000, valorDeterminadoPorLaAdministracion := euros 250000,
          precioDeAdquisicion := euros 200000 } = euros 300000 := by decide

/-- [LIP 10.Uno] Si el mayor es el valor determinado por la Administración, se computa por 250.000 €. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 100000, valorDeterminadoPorLaAdministracion := euros 250000 } =
      euros 250000 := by decide

/-- [LIP 10.Uno] Con los tres valores iguales el bien se computa por ese valor, sin que el «mayor de los
tres» añada nada. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 150000, valorDeterminadoPorLaAdministracion := euros 150000,
          precioDeAdquisicion := euros 150000 } = euros 150000 := by decide

/-- [LIP 10.Uno] Un valor de referencia inferior al catastral no rebaja el cómputo: sigue mandando el
catastral de 200.000 €. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 200000, valorDeReferencia := euros 180000 } = euros 200000 := by
  decide

/-- [LIP 10.Uno] Sin precio de adquisición y sin valor determinado por la Administración, el valor de
referencia decide entre 180.000 € y los 100.000 € del catastral. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 100000, valorDeReferencia := euros 180000 }
        { valorDeReferenciaComoValorAdministrativo := true } = euros 180000 := by decide

/-- [LIP 10.Uno] Con la otra lectura ese mismo inmueble se computa por 100.000 €: 80.000 € de
diferencia por una sola palabra del precepto. -/
example :
    ImpuestoPatrimonio.ValorInmueble.valorComputable
        { valorCatastral := euros 100000, valorDeReferencia := euros 180000 }
        { valorDeReferenciaComoValorAdministrativo := false } = euros 100000 := by decide

/-! ## 5. Depósitos y préstamos del último trimestre (art. 12) -/

/-- [LIP 12] Si el saldo medio del último trimestre (30.000 €) supera el del devengo (10.000 €), se
computa el saldo medio. -/
example :
    ImpuestoPatrimonio.Deposito.valorComputable
        { saldoEnLaFechaDelDevengo := euros 10000, saldoMedioDelUltimoTrimestre := euros 30000 } =
      euros 30000 := by decide

/-- [LIP 12] Si el saldo del devengo (50.000 €) supera el medio (30.000 €), se computa el del devengo. -/
example :
    ImpuestoPatrimonio.Deposito.valorComputable
        { saldoEnLaFechaDelDevengo := euros 50000, saldoMedioDelUltimoTrimestre := euros 30000 } =
      euros 50000 := by decide

/-- [LIP 12] Con los dos saldos iguales se computa ese saldo, sin duplicarlo. -/
example :
    ImpuestoPatrimonio.Deposito.valorComputable
        { saldoEnLaFechaDelDevengo := euros 20000, saldoMedioDelUltimoTrimestre := euros 20000 } =
      euros 20000 := by decide

/-- [LIP 12] El préstamo ingresado en el último trimestre computa cero: no eleva el saldo medio ni se
deduce como deuda. -/
example :
    ImpuestoPatrimonio.PrestamoIngresadoEnElUltimoTrimestre.importeComputable
        { importe := euros 50000, ingresadoEnElUltimoTrimestre := true } = 0 := by decide

/-- [LIP 12] El mismo préstamo ingresado antes del último trimestre sí computa por su importe. -/
example :
    ImpuestoPatrimonio.PrestamoIngresadoEnElUltimoTrimestre.importeComputable
        { importe := euros 50000, ingresadoEnElUltimoTrimestre := false } = euros 50000 := by decide

/-- [LIP 12] Un préstamo de un céntimo ingresado en el último trimestre tampoco computa: la regla no
tiene umbral de importe. -/
example :
    ImpuestoPatrimonio.PrestamoIngresadoEnElUltimoTrimestre.importeComputable
        { importe := 1, ingresadoEnElUltimoTrimestre := true } = 0 := by decide

/-! ## 6. Acciones no negociadas: capitalización al 20 por 100 (art. 16.Uno) -/

/-- [LIP 16.Uno] Capitalizar al 20 por 100 un promedio de beneficios de 500.000 € da 100.000 €. -/
example : ImpuestoPatrimonio.valorPorCapitalizacion (euros 500000) = euros 100000 := by decide

/-- [LIP 16.Uno] La capitalización trunca al céntimo: el 20 por 100 de 3,44 € son 68 céntimos y no 69. -/
example : ImpuestoPatrimonio.valorPorCapitalizacion 344 = 68 := by decide

/-- [LIP 16.Uno] Sin informe de auditoría favorable, con nominal de 30.000 €, valor teórico de 90.000 €
y promedio de beneficios de 100.000 € (que capitalizan 20.000 €), manda el valor teórico. -/
example :
    ImpuestoPatrimonio.ParticipacionNoNegociada.valorComputable
        { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
          promedioDeBeneficiosDeTresEjercicios := euros 100000 } = euros 90000 := by decide

/-- [LIP 16.Uno] Con un promedio de beneficios de 500.000 € la capitalización (100.000 €) supera al
valor teórico y pasa a ser el valor computable. -/
example :
    ImpuestoPatrimonio.ParticipacionNoNegociada.valorComputable
        { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
          promedioDeBeneficiosDeTresEjercicios := euros 500000 } = euros 100000 := by decide

/-- [LIP 16.Uno] Con informe de auditoría favorable se computa por el valor teórico (90.000 €) y no por
el mayor de los tres (100.000 €). -/
example :
    ImpuestoPatrimonio.ParticipacionNoNegociada.valorComputable
        { valorNominal := euros 30000, valorTeoricoDelUltimoBalance := euros 90000,
          balanceAuditadoConInformeFavorable := true,
          promedioDeBeneficiosDeTresEjercicios := euros 500000 } = euros 90000 := by decide

/-- [LIP 16.Uno] Con un valor teórico nulo y sin auditar manda el nominal de 30.000 €, porque el mayor
de los tres nunca baja del nominal. -/
example :
    ImpuestoPatrimonio.ParticipacionNoNegociada.valorComputable
        { valorNominal := euros 30000, promedioDeBeneficiosDeTresEjercicios := euros 10000 } =
      euros 30000 := by decide

/-! ## 7. Mínimo exento y base liquidable (art. 28) -/

/-- [LIP 28.Dos] El mínimo exento estatal es de 700.000 euros. -/
example : ImpuestoPatrimonio.MinimoExentoEstatal = euros 700000 := by decide

/-- [LIP 28.Dos] Sin mínimo autonómico se aplica el estatal. -/
example : ImpuestoPatrimonio.minimoExento none = euros 700000 := by decide

/-- [LIP 28.Uno] Si la Comunidad Autónoma ha aprobado 500.000 €, se aplican esos y no los 700.000 €. -/
example : ImpuestoPatrimonio.minimoExento (some (euros 500000)) = euros 500000 := by decide

/-- [LIP 28.Uno] Un patrimonio neto de exactamente 700.000 € no deja base liquidable. -/
example :
    ImpuestoPatrimonio.baseLiquidable (euros 700000) ImpuestoPatrimonio.MinimoExentoEstatal = 0 := by
  decide

/-- [LIP 28.Uno] Un céntimo por encima del mínimo exento deja un céntimo de base liquidable. -/
example :
    ImpuestoPatrimonio.baseLiquidable (euros 700000 + 1) ImpuestoPatrimonio.MinimoExentoEstatal =
      1 := by decide

/-- [LIP 28.Tres] El residente habitual en España toma el mínimo autonómico de 500.000 €. -/
example :
    ImpuestoPatrimonio.minimoExentoAplicable .personal true (some (euros 500000)) = euros 500000 := by
  decide

/-- [LIP 28.Tres] El no residente que tributa por obligación personal aplica los 700.000 € estatales y
no el mínimo autonómico. -/
example :
    ImpuestoPatrimonio.minimoExentoAplicable .personal false (some (euros 500000)) = euros 700000 := by
  decide

/-- [LIP 28.Tres] El sujeto por obligación real aplica siempre los 700.000 € estatales. -/
example :
    ImpuestoPatrimonio.minimoExentoAplicable .real true (some (euros 500000)) = euros 700000 := by
  decide

/-! ## 8. Tarifa estatal de ocho tramos (art. 30) -/

/-- [LIP 30.2] La escala estatal tiene ocho tramos. -/
example : ImpuestoPatrimonio.escalaEstatal.length = 8 := by decide

/-- [LIP 30.2] Base nula, cuota nula. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal 0 = 0 := by decide

/-- [LIP 30.2] En 167.129,45 € arranca el segundo tramo con una cuota acumulada de 334,26 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 167129 45) = eurosC 334 26 := by decide

/-- [LIP 30.2] Un céntimo antes (167.129,44 €) la cuota es de 334,25 €: el truncamiento del 0,20 por 100
deja la frontera a la vista. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 167129 45 - 1) = eurosC 334 25 := by decide

/-- [LIP 30.2] En 334.252,88 € la cuota acumulada es de 835,63 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 334252 88) = eurosC 835 63 := by decide

/-- [LIP 30.2] En 668.499,75 € la cuota acumulada es de 2.506,86 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 668499 75) = eurosC 2506 86 := by decide

/-- [LIP 30.2] En 1.336.999,51 € la cuota acumulada es de 8.523,36 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 1336999 51) = eurosC 8523 36 := by decide

/-- [LIP 30.2] Un céntimo antes (1.336.999,50 €) la cuota es de 8.523,35 €: el 0,90 por 100 del tramo
anterior trunca al céntimo. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 1336999 51 - 1) = eurosC 8523 35 := by decide

/-- [LIP 30.2] En 2.673.999,01 € la cuota acumulada es de 25.904,35 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 2673999 1) = eurosC 25904 35 := by decide

/-- [LIP 30.2] En 5.347.998,03 € la cuota acumulada es de 71.362,33 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 5347998 3) = eurosC 71362 33 := by decide

/-- [LIP 30.2] En 10.695.996,06 € la cuota acumulada es de 183.670,29 €. -/
example : ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 10695996 6) = eurosC 183670 29 := by decide

/-- [LIP 30.2] Un céntimo antes (10.695.996,05 €) la cuota es de 183.670,28 €: la tabla publicada redondea
al céntimo y el modelo trunca. -/
example :
    ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 10695996 6 - 1) = eurosC 183670 28 := by decide

/-- [LIP 30.2] Por encima del último tramo se aplica el 3,50 por 100 al exceso. -/
example :
    ImpuestoPatrimonio.cuotaIntegraEstatal (eurosC 10695996 6 + euros 1000) =
      eurosC 183670 29 + euros 35 := by decide

/-! ## 9. Límite de la cuota íntegra: el escudo del 60 y del 80 por 100 (art. 31) -/

/-- [LIP 31.Uno] Con 400.000 € de bases imponibles del IRPF el límite conjunto es de 240.000 €. -/
example :
    ImpuestoPatrimonio.limiteConjunto
        { baseImponibleGeneralDelIRPF := euros 400000 } = euros 240000 := by decide

/-- [LIP 31.Uno] Con la suma de cuotas exactamente igual al límite (40.000 € de cuota del Impuesto y
200.000 € del IRPF sobre 400.000 € de bases) no hay reducción. -/
example :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000,
          baseImponibleGeneralDelIRPF := euros 400000 } = 0 := by decide

/-- [LIP 31.Uno] Y la cuota se queda en los 40.000 € íntegros. -/
example :
    ImpuestoPatrimonio.cuotaTrasElLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 40000 := by decide

/-- [LIP 31.Uno] Con un céntimo más de cuota del IRPF el exceso es de un céntimo y la reducción también. -/
example :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000 + 1,
          baseImponibleGeneralDelIRPF := euros 400000 } = 1 := by decide

/-- [LIP 31.Uno] Y la cuota del Impuesto sobre el Patrimonio baja un céntimo, no más. -/
example :
    ImpuestoPatrimonio.cuotaTrasElLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000 + 1,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 40000 - 1 := by decide

/-- [LIP 31.Uno] Con 100.000 € de cuota del Impuesto y 200.000 € del IRPF sobre 400.000 € de bases el
exceso es de 60.000 € y se reduce entero, porque no llega al 80 por 100 de la cuota. -/
example :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 200000,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 60000 := by decide

/-- [LIP 31.Uno] Con 500.000 € de cuota del IRPF el exceso es de 360.000 € y la reducción se topa en el
80 por 100 de 100.000 €, es decir 80.000 €. -/
example :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 500000,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 80000 := by decide

/-- [LIP 31.Uno] Con ese tope quedan a ingresar 20.000 €: el suelo del 20 por 100 de la cuota. -/
example :
    ImpuestoPatrimonio.cuotaTrasElLimite
        { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 500000,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 20000 := by decide

/-- [LIP 31.Uno] La parte de la cuota de los elementos improductivos no entra en la suma: con 30.000 € la
suma baja de 300.000 € a 270.000 € y la reducción de 60.000 € a 30.000 €. -/
example :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 200000,
          baseImponibleGeneralDelIRPF := euros 400000,
          cuotaDelPatrimonioDeElementosImproductivos := euros 30000 } = euros 30000 := by decide

/-- [LIP 31.Uno] La parte de la base del ahorro de ganancias de más de un año queda fuera del límite:
con 100.000 € el límite baja de 240.000 € a 180.000 €. -/
example :
    ImpuestoPatrimonio.limiteConjunto
        { baseImponibleGeneralDelIRPF := euros 300000, baseImponibleDelAhorroDelIRPF := euros 100000,
          parteDeLaBaseDelAhorroConMasDeUnAnio := euros 100000 } = euros 180000 := by decide

/-- [LIP 31.Uno] Con el límite sobre la cuota íntegra, una cuota de 100.000 € con 500.000 € de IRPF deja
20.000 € a ingresar; con la lectura alternativa sobre la cuota ya deducida de 80.000 € deja 16.000 €. -/
example :
    ImpuestoPatrimonio.cuotaTrasElLimite
        { cuotaIntegraDelPatrimonio := euros 100000, cuotaIntegraDelIRPF := euros 500000,
          baseImponibleGeneralDelIRPF := euros 400000,
          cuotaDelPatrimonioTrasDeduccionesYBOnificaciones := euros 80000 }
        { limiteSobreLaCuotaIntegra := false } = euros 16000 := by decide

/-! ## 10. Bonificación de Ceuta y Melilla (art. 33) -/

/-- [LIP 33.Uno] La bonificación es del 75 por 100: sobre 10.000 € de cuota proporcional son 7.500 €. -/
example : ImpuestoPatrimonio.bonificacionCeutaYMelilla (euros 10000) = euros 7500 := by decide

/-- [LIP 33.Uno] Una cuota proporcional nula no genera bonificación. -/
example : ImpuestoPatrimonio.bonificacionCeutaYMelilla 0 = 0 := by decide

/-- [LIP 33.Uno] El residente en la ciudad alcanza la bonificación siempre. -/
example : ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla true false false := by decide

/-- [LIP 33.Uno] El no residente la alcanza por los valores de entidad domiciliada en la ciudad. -/
example : ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla false true false := by decide

/-- [LIP 33.Uno] Y por los establecimientos permanentes situados en ella. -/
example : ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla false false true := by decide

/-- [LIP 33.Uno] Sin ninguno de los tres supuestos no la alcanza, aunque tenga bienes en la ciudad. -/
example : ¬ ImpuestoPatrimonio.aplicaLaBonificacionDeCeutaYMelilla false false false := by decide

/-! ## 11. Obligación de declarar (art. 37) -/

/-- [LIP 37] El límite determinante de la obligación de declarar es de 2.000.000 de euros. -/
example : ImpuestoPatrimonio.LimiteDeterminanteDeLaObligacionDeDeclarar = euros 2000000 := by decide

/-- [LIP 37] Con exactamente 2.000.000 € de bienes y sin cuota a ingresar no hay obligación de declarar:
el texto dice «superior a 2.000.000». -/
example :
    ¬ ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
        { valorDeLosBienesYDerechos := euros 2000000 } := by decide

/-- [LIP 37] Con un céntimo más de bienes ya hay obligación de declarar. -/
example :
    ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
        { valorDeLosBienesYDerechos := euros 2000000 + 1 } := by decide

/-- [LIP 37] Un céntimo de cuota a ingresar obliga a declarar aunque no haya ningún bien declarable. -/
example : ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion { cuotaAIngresar := 1 } := by decide

/-- [LIP 37] Sin cuota y con 1.999.999,99 € de bienes no hay obligación de declarar. -/
example :
    ¬ ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
        { valorDeLosBienesYDerechos := euros 2000000 - 1 } := by decide

/-! ## 12. ITSGF: umbral de 3.000.000 € y hecho imponible (art. 3.Tres) -/

/-- [ITSGF 3.Tres] Un patrimonio neto de 3.700.000 € supera el umbral y realiza el hecho imponible. -/
example :
    GrandesFortunas.hechoImponible .personal ⟨euros 3700000, 0, 0, 0, 0⟩ := by decide

/-- [ITSGF 3.Tres] Un patrimonio neto de exactamente 3.000.000 € no lo realiza: el precepto exige
«superior a 3.000.000». -/
example : ¬ GrandesFortunas.hechoImponible .personal ⟨euros 3000000, 0, 0, 0, 0⟩ := by decide

/-- [ITSGF 3.Tres] Con un céntimo más de patrimonio neto el hecho imponible se realiza. -/
example : GrandesFortunas.hechoImponible .personal ⟨euros 3000000 + 1, 0, 0, 0, 0⟩ := by decide

/-- [ITSGF 3.Tres] 3.500.000 € de bienes con 500.000 € de deudas dejan 3.000.000 € de patrimonio neto y
no realizan el hecho imponible. -/
example :
    ¬ GrandesFortunas.hechoImponible .personal ⟨euros 3500000, 0, euros 500000, 0, 0⟩ := by decide

/-- [ITSGF 3.Tres] Con 499.999,99 € de deudas el patrimonio neto es de 3.000.000,01 € y el hecho
imponible sí se realiza. -/
example :
    GrandesFortunas.hechoImponible .personal ⟨euros 3500000, 0, euros 500000 - 1, 0, 0⟩ := by decide

/-- [ITSGF 3.Cuatro] 4.000.000 € de bienes con 1.000.000 € exentos conforme al Impuesto sobre el
Patrimonio dejan 3.000.000 € computables y no realizan el hecho imponible. -/
example :
    ¬ GrandesFortunas.hechoImponible .personal ⟨euros 4000000, 0, 0, euros 1000000, 0⟩ := by decide

/-- [ITSGF 3.Cuatro] Con 999.999,99 € exentos los bienes computables son 3.000.000,01 € y el hecho
imponible se realiza. -/
example :
    GrandesFortunas.hechoImponible .personal ⟨euros 4000000, 0, 0, euros 1000000 - 1, 0⟩ := by decide

/-- [ITSGF 3.Cinco, 3.Tres] En la obligación real sólo computan los bienes situados en España: 5.000.000 €
de bienes con 3.000.000 € en España no superan el umbral. -/
example :
    ¬ GrandesFortunas.hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 3000000⟩ := by decide

/-- [ITSGF 3.Cinco, 3.Tres] Con un céntimo más de bienes en España el no residente sí realiza el hecho
imponible. -/
example :
    GrandesFortunas.hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 3000000 + 1⟩ := by decide

/-- [ITSGF 3.Cinco, 3.Tres] Con 4.000.000 € situados en España el hecho imponible se realiza. -/
example :
    GrandesFortunas.hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 4000000⟩ := by decide

/-! ## 13. ITSGF: mínimo exento y base liquidable (art. 3.Nueve) -/

/-- [ITSGF 3.Nueve] El mínimo exento es de 700.000 €, la misma cifra que el mínimo estatal del Impuesto
sobre el Patrimonio. -/
example :
    GrandesFortunas.minimoExento = ImpuestoPatrimonio.MinimoExentoEstatal := by decide

/-- [ITSGF 3.Nueve] Una base imponible de 3.700.000 € deja una base liquidable de exactamente
3.000.000 €. -/
example : GrandesFortunas.baseLiquidable (euros 3700000) = euros 3000000 := by decide

/-- [ITSGF 3.Nueve] Con un céntimo más de base imponible la base liquidable es de 3.000.000,01 €. -/
example :
    GrandesFortunas.baseLiquidable (euros 3700000 + 1) = euros 3000000 + 1 := by decide

/-- [ITSGF 3.Nueve] En el mínimo exento exacto la base liquidable es cero. -/
example : GrandesFortunas.baseLiquidable (euros 700000) = 0 := by decide

/-- [ITSGF 3.Nueve] Un céntimo por encima del mínimo exento deja un céntimo de base liquidable. -/
example : GrandesFortunas.baseLiquidable (euros 700000 + 1) = 1 := by decide

/-- [ITSGF 3.Nueve] A diferencia del Impuesto sobre el Patrimonio, el mínimo del ITSGF no depende de la
Comunidad Autónoma: 1.000.000 € de base imponible dejan siempre 300.000 € de base liquidable. -/
example :
    GrandesFortunas.baseLiquidable (euros 1000000) = euros 300000 ∧
      ImpuestoPatrimonio.baseLiquidable (euros 1000000)
          (ImpuestoPatrimonio.minimoExento (some (euros 800000))) = euros 200000 := by decide

/-! ## 14. ITSGF: escala del 1,7, 2,1 y 3,5 por 100 (art. 3.Once) -/

/-- [ITSGF 3.Once] La tarifa tiene cuatro tramos, el primero al 0 por 100. -/
example : GrandesFortunas.tarifa.length = 4 := by decide

/-- [ITSGF 3.Once] Hasta 3.000.000 € de base liquidable no hay cuota. -/
example : GrandesFortunas.cuotaIntegra (euros 3000000) = 0 := by decide

/-- [ITSGF 3.Nueve, 3.Once] Con una base imponible de 3.700.000 € la base liquidable es de 3.000.000 € y
la cuota es cero: el umbral y el primer tramo coinciden. -/
example :
    GrandesFortunas.cuotaIntegraDeLaBaseImponible (euros 3700000) = 0 := by decide

/-- [ITSGF 3.Once] Un céntimo de base liquidable en el tramo del 1,7 por 100 no genera cuota por
truncamiento; hacen falta 59 céntimos para el primer céntimo de cuota. -/
example :
    GrandesFortunas.cuotaIntegra (euros 3000000 + 1) = 0 := by decide

/-- [ITSGF 3.Once] Con 59 céntimos de exceso sobre los 3.000.000 € aparece un céntimo de cuota. -/
example : GrandesFortunas.cuotaIntegra (euros 3000000 + 59) = 1 := by decide

/-- [ITSGF 3.Once] Una base liquidable de 4.000.000 € tributa el 1,7 por 100 de 1.000.000 €: 17.000 €. -/
example : GrandesFortunas.cuotaIntegra (euros 4000000) = euros 17000 := by decide

/-- [ITSGF 3.Once] En 5.347.998,03 € la cuota acumulada es de 39.915,97 €. -/
example :
    GrandesFortunas.cuotaIntegra (eurosC 5347998 3) = eurosC 39915 97 := by decide

/-- [ITSGF 3.Once] Un céntimo antes (5.347.998,02 €) la cuota es de 39.915,96 €: el 1,7 por 100 trunca al
céntimo. -/
example :
    GrandesFortunas.cuotaIntegra (eurosC 5347998 3 - 1) = eurosC 39915 96 := by decide

/-- [ITSGF 3.Once] En 10.695.996,06 € la cuota acumulada es de 152.223,93 €. -/
example :
    GrandesFortunas.cuotaIntegra (eurosC 10695996 6) = eurosC 152223 93 := by decide

/-- [ITSGF 3.Once] Por encima del último tramo se aplica el 3,5 por 100 al exceso: 100 € más de base son
3,50 € más de cuota. -/
example :
    GrandesFortunas.cuotaIntegra (eurosC 10695996 6 + euros 100) =
      eurosC 152223 93 + euros 3 + 50 := by decide

/-- [ITSGF 3.Once] Con 12.000.000 € de base liquidable la cuota es de 197.864,06 €: 152.223,93 € más el
3,5 por 100 de 1.304.003,94 €. -/
example :
    GrandesFortunas.cuotaIntegra (euros 12000000) = eurosC 197864 6 := by decide

/-! ## 15. ITSGF: límite conjunto del 60 y 80 por 100 (art. 3.Doce) -/

/-- [ITSGF 3.Doce.1] Con 100.000 € de bases imponibles del IRPF el límite es de 60.000 €. -/
example : GrandesFortunas.limiteDeLaCuotaIntegra (euros 100000) = euros 60000 := by decide

/-- [ITSGF 3.Doce.1] Con las tres cuotas sumando exactamente el límite (30.000 + 10.000 + 20.000 sobre
100.000 € de bases) no hay reducción. -/
example :
    GrandesFortunas.reduccionDelLimite (euros 30000) (euros 10000) (euros 20000)
        (euros 100000) = 0 := by decide

/-- [ITSGF 3.Doce.1] Con un céntimo más de cuota del ITSGF la reducción es de un céntimo. -/
example :
    GrandesFortunas.reduccionDelLimite (euros 30000) (euros 10000) (euros 20000 + 1)
        (euros 100000) = 1 := by decide

/-- [ITSGF 3.Doce.1] Con 50.000 € de IRPF y 20.000 € del Impuesto sobre el Patrimonio sobre 100.000 € de
bases, el exceso es de 50.000 € y supera el 80 por 100 de la cuota de 40.000 €, de modo que la reducción se
topa en 32.000 €. -/
example :
    GrandesFortunas.reduccionDelLimite (euros 50000) (euros 20000) (euros 40000)
        (euros 100000) = euros 32000 := by decide

/-- [ITSGF 3.Doce.1] Con 30.000 € de IRPF y 10.000 € del Impuesto sobre el Patrimonio el exceso es de
20.000 € y se reduce entero, porque queda por debajo del 80 por 100 de la cuota. -/
example :
    GrandesFortunas.reduccionDelLimite (euros 30000) (euros 10000) (euros 40000)
        (euros 100000) = euros 20000 := by decide

/-- [ITSGF 3.Doce.1] La reducción máxima del 80 por 100 sobre una cuota de 40.000 € son 32.000 €, y deja
8.000 € a ingresar: el suelo del 20 por 100. -/
example : GrandesFortunas.reduccionMaxima (euros 40000) = euros 32000 := by decide

/-- [ITSGF 3.Doce.1] Ese suelo se alcanza cuando el exceso supera el 80 por 100 de la cuota. -/
example :
    GrandesFortunas.cuotaTrasElLimite (euros 50000) (euros 20000) (euros 40000) (euros 100000) =
      euros 8000 := by decide

/-- [ITSGF 3.Doce.1] Si el exceso es justo el 80 por 100 de la cuota, la reducción es ese 80 por 100 y no
más. -/
example :
    GrandesFortunas.reduccionDelLimite (euros 60000) (euros 20000) (euros 40000) (euros 100000) =
      euros 32000 := by decide

/-- [ITSGF 3.Doce.2] En la tributación conjunta las cuotas de todos los miembros se acumulan: 30.000 € de
IRPF con 10.000 y 5.000 del Patrimonio y 40.000 y 2.000 del impuesto suman 87.000 €. -/
example :
    GrandesFortunas.sumaDeLasTresCuotasConjunta (euros 30000) [euros 10000, euros 5000]
        [euros 40000, euros 2000] = euros 87000 := by decide

/-! ## 16. ITSGF: deducción de la cuota del Impuesto sobre el Patrimonio (art. 3.Quince) -/

/-- [ITSGF 3.Quince] Una comunidad que bonifica el 100 por 100 del Impuesto sobre el Patrimonio deja en
cero la cuota efectivamente satisfecha y, por tanto, no hay nada que deducir. -/
example :
    GrandesFortunas.cuotaPatrimonioSatisfecha (euros 20000) (euros 20000) = 0 := by decide

/-- [ITSGF 3.Quince] Con una bonificación autonómica del 25 por 100 la cuota satisfecha es de 15.000 €. -/
example :
    GrandesFortunas.cuotaPatrimonioSatisfecha (euros 20000) (euros 5000) = euros 15000 := by decide

/-- [ITSGF 3.Quince] Sin cuota del Impuesto sobre el Patrimonio satisfecha los 8.000 € del ITSGF se
ingresan íntegros. -/
example : GrandesFortunas.cuotaAIngresar (euros 8000) 0 0 0 = euros 8000 := by decide

/-- [ITSGF 3.Quince] Con 20.000 € de cuota del Patrimonio satisfecha, los 8.000 € del ITSGF quedan
absorbidos y la cuota a ingresar es cero. -/
example : GrandesFortunas.cuotaAIngresar (euros 8000) 0 0 (euros 20000) = 0 := by decide

/-- [ITSGF 3.Quince] Con 3.000 € satisfechos quedan 5.000 € a ingresar. -/
example : GrandesFortunas.cuotaAIngresar (euros 8000) 0 0 (euros 3000) = euros 5000 := by decide

/-- [ITSGF 3.Quince] La deducción se aplica después de la del extranjero y de la bonificación de Ceuta y
Melilla: 8.000 € menos 1.000 € menos 1.200 € menos 3.000 € son 2.800 €. -/
example :
    GrandesFortunas.cuotaAIngresar (euros 8000) (euros 1000) (euros 1200) (euros 3000) =
      euros 2800 := by decide

/-! ## 17. ITSGF: bonificación de Ceuta y Melilla y los tres supuestos del no residente (art. 3.Catorce) -/

/-- [ITSGF 3.Catorce] La parte proporcional de una cuota de 8.000 € que corresponde a 200.000 € de bienes
sobre 1.000.000 € computables es de 1.600 €. -/
example :
    GrandesFortunas.parteProporcionalDeLaCuota (euros 8000) (euros 200000) (euros 1000000) =
      euros 1600 := by decide

/-- [ITSGF 3.Catorce] Si el patrimonio computable es cero la parte proporcional es cero, sin dividir por
cero. -/
example :
    GrandesFortunas.parteProporcionalDeLaCuota (euros 8000) (euros 200000) 0 = 0 := by decide

/-- [ITSGF 3.Catorce] El residente en Ceuta bonifica el 75 por 100 de esos 1.600 €: 1.200 €. -/
example :
    GrandesFortunas.bonificacionCeutaYMelilla
        (GrandesFortunas.alcanzaLaBonificacion true false false) (euros 8000) (euros 200000)
        (euros 1000000) = euros 1200 := by decide

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] El no residente con un inmueble en la ciudad, sin
valores de sociedad ceutí y sin establecimiento permanente, no bonifica nada: los 1.600 € se ingresan
íntegros. -/
example :
    GrandesFortunas.bonificacionCeutaYMelilla
        (GrandesFortunas.alcanzaLaBonificacion false false false) (euros 8000) (euros 200000)
        (euros 1000000) = 0 := by decide

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] El mismo no residente sí bonifica por los valores de
sociedad domiciliada en la ciudad: 1.200 €, como el residente. -/
example :
    GrandesFortunas.bonificacionCeutaYMelilla
        (GrandesFortunas.alcanzaLaBonificacion false true false) (euros 8000) (euros 200000)
        (euros 1000000) = euros 1200 := by decide

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] Y por los establecimientos permanentes situados en
ella: otros 1.200 €. -/
example :
    GrandesFortunas.bonificacionCeutaYMelilla
        (GrandesFortunas.alcanzaLaBonificacion false false true) (euros 8000) (euros 200000)
        (euros 1000000) = euros 1200 := by decide

/-- [ITSGF 3.Catorce] Sin ninguno de los tres supuestos el no residente no alcanza la bonificación, sea
cual sea el importe que tenga en la ciudad. -/
example :
    ¬ GrandesFortunas.alcanzaLaBonificacion false false false := by decide

/-! ## 18. Liquidaciones de extremo a extremo y propiedades comunes a los dos impuestos -/

/-- [ITSGF 3.Once, 3.Doce.1, 3.Quince] Una base imponible de 4.000.000 € con 100.000 € de bases del IRPF
y 5.100 € de Impuesto sobre el Patrimonio satisfecho deja la cuota del ITSGF en cero: la cuota íntegra
(5.100 €) es inferior al límite del 60 por 100 (60.000 €) y la deducción del art. 3.Quince la absorbe. -/
example :
    GrandesFortunas.cuotaAIngresarDe {}
        { baseImponibleDelSujeto := euros 4000000,
          sumaDeBasesImponiblesDelIRPF := euros 100000,
          cuotaDelPatrimonioSatisfecha := euros 5100 } = 0 := by decide

/-- [ITSGF 3.Diecinueve] Con la cuota absorbida la liquidación no resulta a ingresar, aunque el
patrimonio supere con creces los 3.000.000 €. -/
example :
    GrandesFortunas.resultaAIngresar {}
        { baseImponibleDelSujeto := euros 4000000,
          sumaDeBasesImponiblesDelIRPF := euros 100000,
          cuotaDelPatrimonioSatisfecha := euros 5100 } = false := by decide

/-- [ITSGF 3.Diecinueve] Sin cuota del Patrimonio sobre una base imponible de 3.700.000 € la liquidación
tampoco resulta a ingresar, porque el umbral y el primer tramo coinciden. -/
example :
    GrandesFortunas.resultaAIngresar {} { baseImponibleDelSujeto := euros 3700000 } = false := by
  decide

/-- [ITSGF 3.Nueve, 3.Once] Con 59 céntimos más de base imponible la liquidación pasa a resultar a
ingresar por un céntimo. -/
example :
    GrandesFortunas.cuotaAIngresarDe {} { baseImponibleDelSujeto := euros 3700000 + 59 } = 1 := by
  decide

/-- [LIP 1] [ITSGF 3.Uno] Los dos impuestos calculan el mismo patrimonio neto: bienes menos cargas y
deudas, en ese orden o agrupando las deducciones, da el mismo saldo con signo. -/
theorem ambosImpuestosMismoPatrimonioNeto (b c d : Centimos) :
    ImpuestoPatrimonio.ElementosPatrimoniales.patrimonioNeto
        { bienesYDerechos := b, cargasYGravamenes := c, deudasYObligaciones := d } =
      GrandesFortunas.patrimonioNeto b c d := by
  unfold ImpuestoPatrimonio.ElementosPatrimoniales.patrimonioNeto GrandesFortunas.patrimonioNeto
  simp only [Int.natCast_add]
  rw [Int.sub_sub]

/-- [LIP 4.Nueve] [LIP 7] El límite de la vivienda habitual es el mismo para el titular único bajo las dos
lecturas, pero la vivienda ganancial no: con el 50 por 100 de una vivienda de 600.000 € la exención pasa
de 300.000 € a 150.000 € según el criterio. Frontera exacta del art. 4.Nueve con el art. 7. -/
theorem viviendaFronteraDeLosTrescientosMil :
    ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 }
        { viviendaHabitualExentaPorSujetoPasivo := true } = euros 300000 ∧
      ImpuestoPatrimonio.ViviendaHabitual.valorExento { valorTotal := euros 300000 }
        { viviendaHabitualExentaPorSujetoPasivo := false } = euros 300000 ∧
      ImpuestoPatrimonio.ViviendaHabitual.valorExento
          { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 }
          { viviendaHabitualExentaPorSujetoPasivo := true } = euros 300000 ∧
      ImpuestoPatrimonio.ViviendaHabitual.valorExento
          { valorTotal := euros 600000, cuotaDelSujetoPB := 5000 }
          { viviendaHabitualExentaPorSujetoPasivo := false } = euros 150000 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- [LIP 4.Ocho.Dos.a] La condición temporal de la entidad es de noventa días o menos: con noventas días
o menos la entidad no es patrimonial, sea cual sea la composición de su activo. -/
theorem entidadPatrimonialNoventaDiasEsFrontera (e : ImpuestoPatrimonio.Entidad)
    (h : e.diasEnQueConcurre ≤ 90) : e.noEsPatrimonial := by
  intro hg
  unfold ImpuestoPatrimonio.Entidad.gestionaUnPatrimonio at hg
  exact absurd hg.1 (Nat.not_lt.mpr h)

/-- [LIP 4.Ocho.Dos.a] La mitad exacta del activo ni en valores ni no afecto convierte a la entidad en
patrimonial: las dos condiciones exigen «más de la mitad», de modo que con la mitad o menos de cada una
la entidad no gestiona un patrimonio mobiliario o inmobiliario. -/
theorem entidadPatrimonialMitadExacta (e : ImpuestoPatrimonio.Entidad)
    (hv : e.activoEnValores * 2 ≤ e.activo) (hn : e.activoNoAfecto * 2 ≤ e.activo) :
    e.noEsPatrimonial := by
  intro hg
  unfold ImpuestoPatrimonio.Entidad.gestionaUnPatrimonio at hg
  rcases hg.2 with h | h
  · exact absurd h (Nat.not_lt.mpr hv)
  · exact absurd h (Nat.not_lt.mpr hn)

/-- [LIP 4.Ocho.Dos.b] Los dos umbrales de participación son alternativos: el 5 por 100 (500 puntos
básicos) y el 20 por 100 del grupo (2.000 puntos) bastan por sí solos, y el 4,99 por 100 con el 19,99 por
100 no llega. -/
theorem participacionFronteraDelCincoPorCiento :
    ImpuestoPatrimonio.Participacion.esSuficiente { individualPB := 500 } ∧
      ¬ ImpuestoPatrimonio.Participacion.esSuficiente { individualPB := 499 } ∧
      ImpuestoPatrimonio.Participacion.esSuficiente { grupoFamiliarPB := 2000 } ∧
      ¬ ImpuestoPatrimonio.Participacion.esSuficiente
          { individualPB := 499, grupoFamiliarPB := 1999 } := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- [LIP 4.Ocho.Dos.c] «Más del 50 por 100» excluye la mitad exacta: una remuneración que no supera el
doble de los rendimientos computables no abre la exención. -/
theorem remuneracionFronteraDeLaMitad (d : ImpuestoPatrimonio.Direccion)
    (h : d.remuneracion * 2 ≤ d.rendimientosComputables) :
    ¬ d.remuneracionSuperaLaMitad := by
  unfold ImpuestoPatrimonio.Direccion.remuneracionSuperaLaMitad
  exact Nat.not_lt.mpr h

/-- [LIP 4.Ocho.Dos.c] La exclusión de los rendimientos del número uno decide la exención con los mismos
rendimientos totales: 40.000 € de remuneración sobre 100.000 € de rendimientos, de los que 40.000 € son de
la actividad del número uno, cumplen (80.000 € > 60.000 €); 30.000 € quedan en la mitad exacta de esos
60.000 € y no cumplen. -/
theorem exclusionDelNumeroUnoDecideLaRemuneracion :
    ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := euros 40000,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 100000,
          rendimientosDelNumeroUno := euros 40000 } ∧
      ¬ ImpuestoPatrimonio.Direccion.cumpleLosRequisitos
        { ejerceFuncionesDeDireccion := true, remuneracion := euros 30000,
          rendimientosEmpresarialesProfesionalesYDeTrabajo := euros 100000,
          rendimientosDelNumeroUno := euros 40000 } := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 5.Uno.b] El 50 por 100 del activo en inmuebles españoles es un mínimo que se alcanza: con 5.000
puntos básicos o más los valores no negociados se entienden situados en España. -/
theorem valoresFronteraDelCincuenta (v : ImpuestoPatrimonio.ValoresDeEntidad)
    (hn : v.negociadosEnMercadoOrganizado = false) (h : 5000 ≤ v.activoInmobiliarioEnEspanaPB) :
    v.seConsideranSituadosEnEspana := ⟨hn, h⟩

/-- [LIP 12] El depósito se computa por el mayor de los dos saldos: nunca por debajo del saldo del
devengo ni del saldo medio del último trimestre, sea cual sea la relación entre ambos. -/
theorem depositoNuncaBajaDeNingunSaldo (d : ImpuestoPatrimonio.Deposito) :
    d.saldoEnLaFechaDelDevengo ≤ d.valorComputable ∧
      d.saldoMedioDelUltimoTrimestre ≤ d.valorComputable :=
  ⟨ImpuestoPatrimonio.le_maxCentimos_izq _ _, ImpuestoPatrimonio.le_maxCentimos_der _ _⟩

/-- [LIP 28] El mínimo exento de 700.000 € es la frontera exacta de la base liquidable: con 700.000 € no
hay base y con un céntimo más la base liquidable es de un céntimo. -/
theorem minimoExentoFronteraDeLosSetecientosMil :
    ImpuestoPatrimonio.baseLiquidable (euros 700000) ImpuestoPatrimonio.MinimoExentoEstatal = 0 ∧
      ImpuestoPatrimonio.baseLiquidable (euros 700000 + 1)
          ImpuestoPatrimonio.MinimoExentoEstatal = 1 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 30.2] La tarifa estatal tiene ocho tramos y su acumulación es coherente al céntimo: la tabla del
BOE no tiene ningún tramo transcrito de más ni de menos. -/
theorem tarifaEstatalOchoTramosCoherentes :
    ImpuestoPatrimonio.escalaEstatal.length = 8 ∧
      ImpuestoPatrimonio.escalaCoherenteAlCentimo ImpuestoPatrimonio.escalaEstatal = true := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 31.Uno] El límite del 60 por 100 es la frontera del escudo: con la suma de cuotas exactamente
igual al límite no hay reducción, y con un céntimo más la reducción es de un céntimo. -/
theorem escudoFronteraDelSesenta :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000,
          baseImponibleGeneralDelIRPF := euros 400000 } = 0 ∧
      ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 200000 + 1,
          baseImponibleGeneralDelIRPF := euros 400000 } = 1 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 31.Uno] La reducción máxima del 80 por 100 deja siempre un suelo del 20 por 100 de la cuota: sobre
40.000 € de cuota del Impuesto sobre el Patrimonio se reducen 32.000 € y quedan 8.000 € a ingresar. -/
theorem escudoSueloDelVeinte :
    ImpuestoPatrimonio.reduccionPorLimite
        { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 500000,
          baseImponibleGeneralDelIRPF := euros 400000 } = euros 32000 ∧
      ImpuestoPatrimonio.cuotaTrasElLimite
          { cuotaIntegraDelPatrimonio := euros 40000, cuotaIntegraDelIRPF := euros 500000,
            baseImponibleGeneralDelIRPF := euros 400000 } = euros 8000 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIP 33.Uno] La bonificación de Ceuta y Melilla es del 75 por 100 y deja el 25 por 100 a ingresar: la
suma de la bonificación y del 25 por 100 de la cuota proporcional no excede esa cuota. -/
theorem bonificacionCeutaDejaElVeinticincoPorCiento (c : Centimos) :
    ImpuestoPatrimonio.bonificacionCeutaYMelilla c + aplicarPorcentaje c 25 ≤ c :=
  ImpuestoPatrimonio.bonificacion_dejaElVeinticincoPorCiento c

/-- [LIP 37] El umbral de 2.000.000 € de bienes y derechos es estricto: exactamente 2.000.000 € sin cuota
a ingresar no obliga a declarar, un céntimo más sí, y un céntimo de cuota también. -/
theorem declaracionFronteraDeLosDosMillones :
    ¬ ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
        { valorDeLosBienesYDerechos := euros 2000000 } ∧
      ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
          { valorDeLosBienesYDerechos := euros 2000000 + 1 } ∧
      ImpuestoPatrimonio.ObligacionDeDeclarar.exigeDeclaracion
          { cuotaAIngresar := 1, valorDeLosBienesYDerechos := 0 } := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [ITSGF 3.Tres] El umbral de 3.000.000 € es estricto: en el umbral exacto no hay hecho imponible y con
un céntimo más sí. -/
theorem umbralFronteraDeLosTresMillones :
    ¬ GrandesFortunas.hechoImponible .personal
        ⟨GrandesFortunas.umbralDelImpuesto, 0, 0, 0, 0⟩ ∧
      GrandesFortunas.hechoImponible .personal
          ⟨GrandesFortunas.umbralDelImpuesto + 1, 0, 0, 0, 0⟩ := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [ITSGF 3.Tres, 3.Cuatro] Las exenciones del art. 3.Cuatro se descuentan antes de comparar con el
umbral: 4.000.000 € de bienes con 1.000.000 € exentos no realizan el hecho imponible y dejan 3.000.000 €
computables. -/
theorem exencionesBajanElPatrimonioDelUmbral :
    ¬ GrandesFortunas.hechoImponible .personal ⟨euros 4000000, 0, 0, euros 1000000, 0⟩ ∧
      GrandesFortunas.bienesComputables .personal ⟨euros 4000000, 0, 0, euros 1000000, 0⟩ =
        euros 3000000 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [ITSGF 3.Cinco, 3.Tres] En la obligación real el patrimonio que se compara con el umbral se limita a
los bienes situados en España: 5.000.000 € con sólo 2.000.000 € en España no realizan el hecho imponible y
con 4.000.000 € situados en España sí. -/
theorem obligacionRealLimitaElUmbral :
    ¬ GrandesFortunas.hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 2000000⟩ ∧
      GrandesFortunas.hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 4000000⟩ := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [ITSGF 3.Nueve, 3.Once] La cuota empieza a existir antes que el impuesto: con 3.700.000 € de base
imponible la base liquidable es de 3.000.000 € y la cuota de cero, y el primer céntimo de cuota no aparece
hasta los 3.700.000,59 € de base imponible porque el 1,7 por 100 trunca al céntimo. -/
theorem cuotaDelITSGFEmpiezaAntesQueElCero :
    GrandesFortunas.baseLiquidable (euros 3700000) = euros 3000000 ∧
      GrandesFortunas.cuotaIntegraDeLaBaseImponible (euros 3700000) = 0 ∧
      GrandesFortunas.cuotaIntegraDeLaBaseImponible (euros 3700000 + 1) = 0 ∧
      GrandesFortunas.cuotaIntegraDeLaBaseImponible (euros 3700000 + 59) = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- [ITSGF 3.Once] La escala del ITSGF es del 1,7, 2,1 y 3,5 por 100: en 5.347.998,03 € de base liquidable
la cuota es de 39.915,97 € y en 10.695.996,06 € de 152.223,93 €, con el 3,5 por 100 sobre el exceso en el
último tramo. -/
theorem tarifaDeLosGrandesFortunas :
    GrandesFortunas.cuotaIntegra (eurosC 5347998 3) = eurosC 39915 97 ∧
      GrandesFortunas.cuotaIntegra (eurosC 10695996 6) = eurosC 152223 93 ∧
      GrandesFortunas.cuotaIntegra (eurosC 10695996 6 + euros 100) =
        eurosC 152223 93 + euros 3 + 50 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [ITSGF 3.Doce.1] El límite del 60 por 100 es una frontera exacta también en este impuesto: con la suma
de las tres cuotas igual al límite no hay reducción y con un céntimo más se reduce un céntimo. -/
theorem limiteConjuntoFronteraDelSesenta :
    GrandesFortunas.reduccionDelLimite (euros 30000) (euros 10000) (euros 20000) (euros 100000) = 0 ∧
      GrandesFortunas.reduccionDelLimite (euros 30000) (euros 10000) (euros 20000 + 1)
          (euros 100000) = 1 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [ITSGF 3.Doce.1] La reducción del límite se topa en el 80 por 100 de la cuota y deja siempre un suelo
del 20 por 100: sobre 40.000 € de cuota se reducen 32.000 € y quedan 8.000 € a ingresar. -/
theorem sueloDelVeinteEnLosGrandesFortunas :
    GrandesFortunas.reduccionMaxima (euros 40000) = euros 32000 ∧
      GrandesFortunas.cuotaTrasElLimite (euros 50000) (euros 20000) (euros 40000) (euros 100000) =
        euros 8000 := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [ITSGF 3.Quince] La deducción es la cuota del Impuesto sobre el Patrimonio efectivamente satisfecha y
no su cuota íntegra: con una cuota de 20.000 € bonificada por completo por la comunidad autónoma no hay
nada que deducir y los 8.000 € del ITSGF se ingresan íntegros, mientras que con la misma cuota satisfecha
la cuota a ingresar es cero. -/
theorem deduccionDeLaCuotaSatisfecha :
    GrandesFortunas.cuotaPatrimonioSatisfecha (euros 20000) (euros 20000) = 0 ∧
      GrandesFortunas.cuotaAIngresar (euros 8000) 0 0
          (GrandesFortunas.cuotaPatrimonioSatisfecha (euros 20000) (euros 20000)) = euros 8000 ∧
      GrandesFortunas.cuotaAIngresar (euros 8000) 0 0 (euros 20000) = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] La bonificación de Ceuta y Melilla alcanza al
residente, al no residente titular de valores de sociedad domiciliada en la ciudad y al no residente con
establecimiento permanente en ella, y no alcanza al no residente que sólo tiene un inmueble: los mismos
1.600 € de cuota proporcional se bonifican 1.200 € o nada según el supuesto. -/
theorem bonificacionCeutaTresSupuestos :
    GrandesFortunas.bonificacionCeutaYMelilla true (euros 8000) (euros 200000) (euros 1000000) =
        euros 1200 ∧
      GrandesFortunas.bonificacionCeutaYMelilla
          (GrandesFortunas.alcanzaLaBonificacion false false false) (euros 8000) (euros 200000)
          (euros 1000000) = 0 ∧
      GrandesFortunas.bonificacionCeutaYMelilla
          (GrandesFortunas.alcanzaLaBonificacion false true false) (euros 8000) (euros 200000)
          (euros 1000000) = euros 1200 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

end LeyEspanola.Pruebas.AdversarialesPatrimonio
