import LeyEspanola.OtrosTributos.ImpuestosMedioambientales

/-!
# Pruebas adversariales de los impuestos medioambientales

Casos límite y trampas jurídicas sobre la formalización de los tributos ambientales de la **Ley
7/2022, de 8 de abril, de residuos y suelos contaminados para una economía circular** (en las citas,
[L7/2022]), de la **Ley 15/2012, de 27 de diciembre, de medidas fiscales para la sostenibilidad
energética** (en las citas, [L15/2012]) y de la **Ley 16/2013, de 29 de octubre** (en las citas,
[L16/2013]), en
`LeyEspanola/OtrosTributos/ImpuestosMedioambientales.lean`. Los casos se escriben contra el texto
consolidado de `fuentes/` (`BOE-A-2022-5809.md`, `BOE-A-2012-15649.md`, `BOE-A-2013-11331.md`), no
contra los `example` del módulo probado: se busca la frontera exacta —el gramo que sale de la
exención de 5 kilogramos, el kilogramo de componente inerte que cruza el 75 por ciento, el punto de
potencial de calentamiento que topa el tipo del gas, el año en que el IVPEE deja de liquidarse— y la
propiedad que debe valer para todo dato (la cuota que nunca paga dos veces el mismo céntimo, la
cuota del gas que ya no crece pasada la frontera del tope, la coincineración que no paga nunca).

Criterio de las fronteras: el texto dice «no exceda de», «supera el 75 por ciento», «igual o
inferior a», «con el límite máximo de» y «supera 500.000 euros»; el límite queda dentro del efecto
cuando dice «no exceda de» o «igual o inferior a», y fuera cuando el efecto exige superar
estrictamente («supera el 75 por ciento», «supera 500.000 euros»). Cada caso lleva en el comentario
la lectura que aplica.

Unidades: los importes van en céntimos (`euros n` = `n * 100`, 1 € = 100 céntimos) y los tipos en
puntos básicos (1 % = 100), como en `LeyEspanola/OtrosTributos/Tipos.lean`; el plástico y el gas se
llevan en gramos, el residuo en kilogramos y el tipo del depósito en céntimos por tonelada métrica,
de modo que una tonelada son 1.000 kilogramos exactos.

Cobertura: diez bloques.

1. Envases de plástico: ámbito objetivo y fracción gravable ([L7/2022 68.1], [L7/2022 68.3]), con la
   asimetría entre el semielaborado y el cierre cuando el producto no contiene plástico.
2. Envases de plástico: base imponible y cuota al tipo de 0,45 euros por kilogramo ([L7/2022 77],
   [L7/2022 78], [L7/2022 79]): el total menos el reciclado certificado, el reciclado certificado en
   exceso y la truncación al céntimo.
3. Envases de plástico: la exención de 5 kilogramos al mes ([L7/2022 75.f]), con el escalón de la
   letra f), el cómputo acumulado frente al cómputo por operación y el alcance a los tres hechos
   imponibles.
4. Envases de plástico: deducciones, compensación del exceso en cuatro años y sanciones ([L7/2022
   80], [L7/2022 83.2], [L7/2022 83.3]).
5. Depósito de residuos: líneas de tipo por instalación y clase de residuo ([L7/2022 93.1]), con las
   diecinueve cuantías y las dos de la fracción inerte.
6. Depósito de residuos: la fracción inerte y la frontera del 75 por ciento ([L7/2022 93.1.a.3.º.2.º],
   [L7/2022 93.1.a.4.º.2.º]), incluida la discontinuidad que provoca el escalón.
7. Depósito de residuos: el incremento autonómico del [L7/2022 93.2] sobre las dos mitades de la
   entrega y sobre una tonelada completa.
8. Gases fluorados: devengo, con el descubrimiento de la diferencia en menos de existencias y la
   prueba en contrario ([L16/2013 5.9.1]), el devengo del almacenista ([L16/2013 5.9.4]) y las
   operaciones que no devengan.
9. Gases fluorados: tipo por potencial de calentamiento con el tope de 100 euros por kilogramo y
   cuota íntegra sin doble truncación ([L16/2013 5.12], [L16/2013 5.13]), con la frontera del PCA
   6.667 y el tipo presunto del potencial desconocido.
10. Impuesto sobre el valor de la producción de la energía eléctrica: tramos del tipo, cuota,
    umbral de 500.000 euros de los pagos fraccionados, elevación al año y dispensa desde 2028
    ([L15/2012 8], [L15/2012 9], [L15/2012 10]).

Hallazgos de esta pasada (ninguna discrepancia de derecho: los diez bloques dan el resultado del
BOE). Quedan cinco límites de la representación, que se documentan aquí porque un caso razonable los
roza:

* La exención de 5 kilogramos del [L7/2022 75.f] es un escalón, no un prorrateo: 5.000 gramos están
  exentos y la cuota de 5.000 gramos sin exención son 2,25 euros, mientras que 5.001 gramos —un
  gramo más— no están exentos y pagan exactamente la misma cuota que 5.000, porque la cuota se
  trunca al céntimo y el gramo siguiente no llega a valer un céntimo. Caso: la importación de 5.001
  gramos en un mes pierde los 2,25 euros íntegros por un gramo. Fuente: [L7/2022 75.f] («siempre que
  el peso total del plástico no reciclado contenido en dichos envases ... no exceda de 5 kilogramos
  en un mes») y [L7/2022 79].
* Con la lectura acumulada del umbral (`Criterios.umbralMensualAcumulado := true`), el cómputo no
  mira el peso de la operación sino solo el total del mes: `umbralDeCincoKilogramosCumplido 5001
  3000` da `true`, es decir, una operación de 5.001 gramos queda exenta porque el mes suma 3.000, un
  mes que físicamente no puede ser menor que la operación. No cambia ningún resultado legal —con un
  mes coherente los dos datos son el mismo— pero un caso que pase los dos pesos al revés obtiene la
  exención y no debe leerse como una regla del tributo. Caso: 5.001 gramos de operación y 3.000 de
  mes. Fuente: [L7/2022 75.f].
* `EnElAmbitoObjetivo` ignora el campo `contienePlastico` en los productos semielaborados, de modo
  que un semielaborado declarado sin plástico sigue en el ámbito objetivo, mientras que un cierre
  sin plástico queda fuera. Es fiel a la letra —[L7/2022 68.1.b] habla de «producto plástico
  semielaborado», donde el plástico va en el nombre de la clase, y [L7/2022 68.1.c] de «producto que
  contenga plástico»— pero el módulo no puede expresar un semielaborado no plástico. Caso:
  `EnElAmbitoObjetivo { clase := .semielaborado, contienePlastico := false }` da `true`. Fuente:
  [L7/2022 68.1.b], [L7/2022 68.1.c].
* La regla de la fracción inerte del [L7/2022 93.1.a.3.º.2.º] hace caer la cuota al cruzar el 75 por
  ciento: 1.000 kilogramos de residuos eximidos de tratamiento previo con 750 kilogramos de inerte
  pagan 15 euros —todo al tipo del resto— y con 751 kilogramos de inerte pagan 5,98 euros. La cuota
  no es monótona en la proporción de inerte y no debe «corregirse» buscando continuidad. Caso:
  750 y 751 kilogramos de inerte sobre 1.000. Fuente: [L7/2022 93.1.a.3.º], donde las dos cuantías se
  aplican a partes del mismo residuo.
* La truncación al céntimo deja gratis los tres primeros kilogramos de las líneas más baratas: 1
  kilogramo de inerte a 3 euros por tonelada devenga 0 céntimos, y hacen falta 4 kilogramos para
  devengar el primer céntimo. Caso: `cuotaConTipo 300 1 = 0`. Fuente: [L7/2022 93.1.c.1.º] y la
  simplificación de truncación del docstring del módulo.
-/

namespace LeyEspanola.Pruebas.AdversarialesMedioambientales

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.ImpuestosMedioambientales

/-! ## 1. Envases de plástico: ámbito objetivo y fracción gravable ([L7/2022 68]) -/

-- [L7/2022 68.1.a] El envase no reutilizable que contiene plástico está en el ámbito objetivo.
example : EnElAmbitoObjetivo envaseDePlastico = true := by decide

-- [L7/2022 68.1.a] El envase concebido para múltiples circuitos o rotaciones no está en el ámbito.
example : EnElAmbitoObjetivo envaseReutilizable = false := by decide

-- [L7/2022 68.1.a] El envase que no contiene plástico no está en el ámbito.
example : EnElAmbitoObjetivo envaseSinPlastico = false := by decide

-- [L7/2022 68.1.a] El envase que forma parte integrante del producto durante toda su vida útil
-- queda fuera aunque contenga plástico y no sea reutilizable.
example : EnElAmbitoObjetivo envaseParteIntegrante = false := by decide

-- [L7/2022 68.1.a] El envase reutilizable que además es parte integrante sigue fuera del ámbito.
example : EnElAmbitoObjetivo { noReutilizable := false, parteIntegranteDelProductoFinal := true } =
    false := by decide

-- [L7/2022 68.1.b] El semielaborado destinado a obtener envases no reutilizables está en el ámbito.
example : EnElAmbitoObjetivo semielaboradoParaEnvases = true := by decide

-- [L7/2022 68.1.b] El semielaborado destinado a otro uso no está en el ámbito.
example : EnElAmbitoObjetivo semielaboradoParaOtroUso = false := by decide

-- [L7/2022 68.1.c] El producto destinado al cierre, la comercialización o la presentación de
-- envases no reutilizables está en el ámbito.
example : EnElAmbitoObjetivo cierreDeEnvase = true := by decide

-- [L7/2022 68.1.c] El cierre destinado a otro uso no está en el ámbito.
example : EnElAmbitoObjetivo cierreParaOtroUso = false := by decide

-- [L7/2022 68.1.c] Un cierre que no contiene plástico queda fuera aunque se destine a envases.
example : EnElAmbitoObjetivo { clase := .cierreComercializacionPresentacion, contienePlastico := false } =
    false := by decide

-- [L7/2022 68.1.b] Hallazgo: el semielaborado sin plástico sigue en el ámbito, porque la letra b)
-- pone el plástico en el nombre de la clase y no en un requisito del producto.
example : EnElAmbitoObjetivo { clase := .semielaborado, contienePlastico := false } = true := by decide

-- [L7/2022 68.3] De un producto compuesto se grava solo el plástico que contiene: 300 gramos.
example : FraccionGravableDeUnProductoCompuesto 300 1000 = 300 := by decide

-- [L7/2022 68.3] La fracción gravable no puede exceder el peso del propio producto: 300 gramos.
example : FraccionGravableDeUnProductoCompuesto 1000 300 = 300 := by decide

-- [L7/2022 68.3] Un producto con plástico declarado y peso cero no aporta fracción gravable.
example : FraccionGravableDeUnProductoCompuesto 0 500 = 0 := by decide

/-! ## 2. Envases de plástico: base imponible y cuota ([L7/2022 77], [L7/2022 78], [L7/2022 79]) -/

-- [L7/2022 78] El tipo es de 0,45 euros por kilogramo: 45 céntimos.
example : tipoEnvases = 45 := by decide

-- [L7/2022 78] 0,45 euros por kilogramo son 450 euros por tonelada métrica.
example : tipoEnvases * 1000 = 45000 := by decide

-- [L7/2022 77.1] Sin plástico reciclado certificado la base es todo el plástico.
example : baseImponibleEnvases 1000 0 true = 1000 := by decide

-- [L7/2022 77.1] El plástico reciclado certificado se descuenta: 5.000 menos 2.000.
example : baseImponibleEnvases 5000 2000 true = 3000 := by decide

-- [L7/2022 77.2] El reciclado exacto deja la base en cero.
example : baseImponibleEnvases 5000 5000 true = 0 := by decide

-- [L7/2022 77.2] El reciclado certificado en exceso no genera base negativa: la resta se trunca.
example : baseImponibleEnvases 5000 6000 true = 0 := by decide

-- [L7/2022 77.2] [L7/2022 77.3] Sin certificación acreditada el reciclado no se computa: la base
-- vuelve a ser todo el plástico.
example : baseImponibleEnvases 5000 400 false = 5000 := by decide

-- [L7/2022 77.1] La incorporación posterior de plástico suma a la base del producto: 400 más 100.
example : baseConLaIncorporacionPosterior 400 100 = 500 := by decide

-- [L7/2022 79] Un kilogramo de plástico no reciclado paga 45 céntimos.
example : cuotaEnvases 1000 = 45 := by decide

-- [L7/2022 79] Los 5 kilogramos del umbral de la letra f), ya gravados, son 2,25 euros.
example : cuotaEnvases 5000 = 225 := by decide

-- [L7/2022 79] Cien kilogramos son 45 euros: el tipo se aplica linealmente al peso.
example : cuotaEnvases 100000 = 4500 := by decide

-- [L7/2022 79] 2,25 kilogramos devengan 1,01 euros: 101,25 céntimos truncados.
example : cuotaEnvases 2250 = 101 := by decide

-- [L7/2022 79] 4,5 kilogramos devengan 2,02 euros: 202,5 céntimos truncados, no redondeados.
example : cuotaEnvases 4500 = 202 := by decide

-- [L7/2022 79] 22 gramos valen 0,99 céntimos y no llegan a devengar nada.
example : cuotaEnvases 22 = 0 := by decide

-- [L7/2022 79] 23 gramos ya devengan el primer céntimo.
example : cuotaEnvases 23 = 1 := by decide

-- [L7/2022 79] Base cero, cuota cero.
example : cuotaEnvases 0 = 0 := by decide

-- [L7/2022 79] El gramo que sale del umbral no añade cuota: 5.001 gramos pagan lo mismo que 5.000.
example : cuotaEnvases 5001 = 225 := by decide

/-- [L7/2022 75.f] [L7/2022 79] El umbral de 5 kilogramos es un escalón y no un prorrateo: el gramo
que lo supera no paga cuota adicional —la cuota de 5.000 y la de 5.001 gramos coinciden— pero hace
perder la exención entera, que valía los 2,25 euros de esos 5.000 gramos.
Caso: importar 5.001 gramos en un mes en lugar de 5.000 cuesta 2,25 euros más por un gramo.
Fuente: [L7/2022 75.f], que exime «siempre que ... no exceda de 5 kilogramos en un mes». -/
theorem el_umbral_de_cinco_kilogramos_es_un_escalon :
    cuotaEnvases 5000 = cuotaEnvases 5001 ∧
      Exenta .hastaCincoKilogramosAlMes .importacion 5000 = true ∧
      Exenta .hastaCincoKilogramosAlMes .importacion 5001 = false := by
  decide

/-- [L7/2022 79] La cuota no es lineal en la base por la truncación al céntimo: dos partidas de 22
gramos —0,99 céntimos cada una— no devengan nada y su suma, 44 gramos, devenga un céntimo.
Caso: dos envíos de 22 gramos frente a uno de 44.
Fuente: [L7/2022 79] y la simplificación de truncación del docstring del módulo. -/
theorem la_cuota_de_envases_no_es_lineal_por_la_truncacion :
    cuotaEnvases 22 + cuotaEnvases 22 = 0 ∧ cuotaEnvases 44 = 1 := by
  decide

/-! ## 3. Envases de plástico: la exención de 5 kilogramos al mes ([L7/2022 75]) -/

-- [L7/2022 75.f] El umbral está en 5.000 gramos: 5 kilogramos.
example : umbralDeLaExencionDeEnvases = 5000 := by decide

-- [L7/2022 75.f] El texto dice «no exceda de»: 5.000 gramos entran en la exención.
example : NoExcedeElUmbralDeCincoKilogramos 5000 = true := by decide

-- [L7/2022 75.f] 5.001 gramos quedan fuera.
example : NoExcedeElUmbralDeCincoKilogramos 5001 = false := by decide

-- [L7/2022 75.f] Un mes sin plástico no reciclado no excede el umbral.
example : NoExcedeElUmbralDeCincoKilogramos 0 = true := by decide

-- [L7/2022 75.f] La importación de 5.000 gramos en el mes está exenta.
example : Exenta .hastaCincoKilogramosAlMes .importacion 5000 = true := by decide

-- [L7/2022 75.f] La importación de 5.001 gramos en el mes no está exenta.
example : Exenta .hastaCincoKilogramosAlMes .importacion 5001 = false := by decide

-- [L7/2022 75.f] La adquisición intracomunitaria goza de la misma exención y del mismo umbral.
example : Exenta .hastaCincoKilogramosAlMes .adquisicionIntracomunitaria 5000 = true := by decide

-- [L7/2022 75.f] La fabricación no está en la letra f): 5.000 gramos fabricados no están exentos.
example : Exenta .hastaCincoKilogramosAlMes .fabricacion 5000 = false := by decide

-- [L7/2022 75.f] La introducción irregular tampoco: ninguna exención la alcanza.
example : Exenta .hastaCincoKilogramosAlMes .introduccionIrregular 0 = false := by decide

-- [L7/2022 75.a] La exención sanitaria no tiene umbral: 999.999 gramos fabricados siguen exentos.
example : Exenta .usosSanitarios .fabricacion 999999 = true := by decide

-- [L7/2022 75.c] Los rollos para forrajes están exentos en la fabricación, sin umbral de peso.
example : Exenta .rollosParaForrajes .fabricacion 6000 = true := by decide

-- [L7/2022 75.a] [L7/2022 75.b] La exención de los envases importados para usos sanitarios no
-- alcanza a la fabricación: es una exención de la importación.
example : ExencionAplica .envasesImportadosParaUsosSanitarios .fabricacion = false := by decide

-- [L7/2022 75.g] La exención de semielaborados y cierres para otro uso sí alcanza la fabricación.
example : ExencionAplica .semielaboradosYCierresParaOtroUso .fabricacion = true := by decide

-- [L7/2022 75.f] Con el cómputo acumulado, un mes de 5.000 gramos está en el umbral.
example : umbralDeCincoKilogramosCumplido 3000 5000 = true := by decide

-- [L7/2022 75.f] Con el cómputo acumulado, un mes de 5.001 gramos sale del umbral.
example : umbralDeCincoKilogramosCumplido 3000 5001 = false := by decide

-- [L7/2022 75.f] Con el cómputo por operación, dos envíos de 3 kilogramos en un mes de 6 kilogramos
-- siguen exentos.
example : umbralDeCincoKilogramosCumplido 3000 6000 { umbralMensualAcumulado := false } = true := by
  decide

-- [L7/2022 75.f] Con el cómputo por operación, un envío de 5.001 gramos no está exento aunque el mes
-- declarado sea de 3.000.
example : umbralDeCincoKilogramosCumplido 5001 3000 { umbralMensualAcumulado := false } = false := by
  decide

/-- [L7/2022 75.f] Con la lectura acumulada el cómputo solo mira el total del mes, de modo que una
operación de 5.001 gramos queda exenta si el mes se declara en 3.000: el módulo no comprueba que el
mes contenga la operación. Es un límite de la representación, no una regla del tributo; con un mes
coherente los dos cómputos coinciden.
Caso: 5.001 gramos de operación y 3.000 de mes.
Fuente: [L7/2022 75.f], que mide el límite «en un mes». -/
theorem el_computo_acumulado_del_umbral_no_mira_la_operacion :
    umbralDeCincoKilogramosCumplido 5001 3000 = true ∧
      umbralDeCincoKilogramosCumplido 5001 3000 { umbralMensualAcumulado := false } = false := by
  decide

/-- [L7/2022 75.f] Los dos envíos de 3 kilogramos del ejemplo del módulo: con la lectura acumulada el
segundo no está exento y con la lectura por operación los dos lo están.
Caso: dos importaciones de 3 kilogramos en el mismo mes.
Fuente: [L7/2022 75.f]. -/
theorem el_segundo_envio_de_tres_kilogramos_depende_de_la_lectura :
    umbralDeCincoKilogramosCumplido 3000 6000 = false ∧
      umbralDeCincoKilogramosCumplido 3000 6000 { umbralMensualAcumulado := false } = true := by
  decide

/-! ## 4. Envases de plástico: deducciones, compensación y sanciones ([L7/2022 80], [L7/2022 83]) -/

-- [L7/2022 80.1.a] La deducción por envío fuera del territorio es de quien adquiere
-- intracomunitariamente.
example : DeduccionAplica .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria =
    true := by decide

-- [L7/2022 80.1] Esa misma deducción no alcanza al fabricante.
example : DeduccionAplica .envioFueraDelTerritorioTrasLaAdquisicion .fabricacion = false := by decide

-- [L7/2022 80.1] Ni al importador.
example : DeduccionAplica .envioFueraDelTerritorioTrasLaAdquisicion .importacion = false := by decide

-- [L7/2022 80.2] La devolución al fabricante tras la primera entrega solo la deduce el fabricante.
example : DeduccionAplica .devolucionAlFabricanteTrasLaPrimeraEntrega .fabricacion = true := by decide

-- [L7/2022 80.2] El adquirente intracomunitario no puede deducir esa devolución.
example : DeduccionAplica .devolucionAlFabricanteTrasLaPrimeraEntrega .adquisicionIntracomunitaria =
    false := by decide

-- [L7/2022 80.1.c] La devolución para destrucción o reincorporación no alcanza a la importación.
example : DeduccionAplica .devolucionParaDestruccionOReincorporacion .importacion = false := by decide

-- [L7/2022 80.1] Con el hecho, la prueba y el pago acreditado la deducción procede.
example : DeduccionProcede .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria
    { pruebaDelHecho := true, pagoAcreditado := true } = true := by decide

-- [L7/2022 80.1] Sin pago acreditado no procede.
example : DeduccionProcede .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria
    { pruebaDelHecho := true } = false := by decide

-- [L7/2022 80.1] Sin prueba del hecho no procede.
example : DeduccionProcede .envioFueraDelTerritorioTrasLaAdquisicion .adquisicionIntracomunitaria
    { pagoAcreditado := true } = false := by decide

-- [L7/2022 80.3] El exceso de deducciones es deducciones menos cuotas devengadas: 1.000 menos 600.
example : excesoDeDeducciones 1000 600 = 400 := by decide

-- [L7/2022 80.3] Si las deducciones no superan las cuotas, no hay exceso que compensar.
example : excesoDeDeducciones 600 1000 = 0 := by decide

-- [L7/2022 80.3] El exceso es compensable en el cuarto año.
example : CompensableEnPlazo 4 = true := by decide

-- [L7/2022 80.3] En el quinto año ya no lo es.
example : CompensableEnPlazo 5 = false := by decide

-- [L7/2022 83.3.b] Hay comisión repetida dentro de los tres años siguientes a la sanción firme.
example : HayComisionRepetida 2 true = true := by decide

-- [L7/2022 83.3.b] A los tres años la comisión ya no es repetida.
example : HayComisionRepetida 3 true = false := by decide

-- [L7/2022 83.3.b] Sin la misma conducta no hay comisión repetida.
example : HayComisionRepetida 2 false = false := by decide

-- [L7/2022 83.3.b] Sin comisión repetida la sanción es el 50 por ciento de lo dejado de ingresar.
example : sancionPorCertificacion (euros 100000) false = euros 50000 := by decide

-- [L7/2022 83.3.b] Con comisión repetida la sanción es el 62,5 por ciento.
example : sancionPorCertificacion (euros 100000) true = euros 62500 := by decide

-- [L7/2022 83.3.b] El mínimo de 1.000 euros muerde cuando el 50 por ciento de 100 euros son 50.
example : sancionPorCertificacion (euros 100) false = euros 1000 := by decide

-- [L7/2022 83.3.b] Con la lectura adoptada, el incremento del 25 por ciento se aplica después del
-- mínimo: 1.000 euros pasan a 1.250.
example : sancionPorCertificacion (euros 100) true = euros 1250 := by decide

-- [L7/2022 83.3.b] Con la otra lectura, el incremento recae sobre el 50 por ciento y el mínimo
-- vuelve a acotar el resultado en 1.000 euros.
example : sancionPorCertificacion (euros 100) true { incrementoSobreElMinimo := false } = euros 1000 := by
  decide

-- [L7/2022 83.3.b] El disfrute indebido de una exención es el 150 por ciento del beneficio.
example : sancionPorDisfruteIndebido (euros 1000) = euros 1500 := by decide

-- [L7/2022 83.3.b] El disfrute indebido de 10 euros no baja del mínimo de 1.000 euros.
example : sancionPorDisfruteIndebido (euros 10) = euros 1000 := by decide

-- [L7/2022 83.3.b] La multa por factura es de 75 euros por cada una: tres facturas, 225 euros.
example : multaPorConsignacionIncorrecta 3 = euros 225 := by decide

-- [L7/2022 83.3.b] Sin facturas mal consignadas no hay multa.
example : multaPorConsignacionIncorrecta 0 = 0 := by decide

/-- [L7/2022 83.3.b] La bifurcación de `Criterios.incrementoSobreElMinimo` solo cambia la sanción
cuando el porcentaje no supera el mínimo: con 100.000 euros de base las dos lecturas dan 62.500 euros
y con 100 euros dan 1.250 frente a 1.000.
Caso: certificación falsa con 100.000 euros y con 100 euros de cuota dejada de ingresar.
Fuente: [L7/2022 83.3.b], donde el incremento recae sobre «la sanción que corresponda». -/
theorem el_incremento_por_comision_repetida_solo_cambia_junto_al_minimo :
    sancionPorCertificacion (euros 100000) true =
        sancionPorCertificacion (euros 100000) true { incrementoSobreElMinimo := false } ∧
      sancionPorCertificacion (euros 100) true ≠
        sancionPorCertificacion (euros 100) true { incrementoSobreElMinimo := false } := by
  decide

/-! ## 5. Depósito de residuos: instalaciones y líneas de tipo ([L7/2022 87], [L7/2022 88],
  [L7/2022 93.1]) -/

-- [L7/2022 87.1.j] El vertedero de inertes es un vertedero.
example : EsVertedero .vertederoDeInertes = true := by decide

-- [L7/2022 87.1.c] La instalación de incineración D10 no es un vertedero.
example : EsVertedero .incineracionD10 = false := by decide

-- [L7/2022 88] La coincineración tiene su propia forma de entrega.
example : FormaDeEntregaDeLaInstalacion .coincineracion =
    .eliminacionOValorizacionEnergeticaEnCoincineracion := by decide

-- [L7/2022 88] El vertedero de peligrosos recibe la entrega para eliminación en vertedero.
example : FormaDeEntregaDeLaInstalacion .vertederoDePeligrosos = .eliminacionEnVertedero := by decide

-- [L7/2022 93.1.a.1.º] Los residuos municipales en vertedero de no peligrosos van a su línea.
example : lineaAplicable .vertederoDeNoPeligrosos .municipales false false =
    .municipalesEnVertederoNoPeligroso := by decide

-- [L7/2022 93.1.a.2.º] Los rechazos de municipales tienen línea propia.
example : lineaAplicable .vertederoDeNoPeligrosos .rechazosDeMunicipales false false =
    .rechazosEnVertederoNoPeligroso := by decide

-- [L7/2022 93.1.a.3.º] Los residuos eximidos de tratamiento previo, en su línea.
example : lineaAplicable .vertederoDeNoPeligrosos .inertes true false =
    .eximidosEnVertederoNoPeligroso := by decide

-- [L7/2022 93.1.a.4.º] Los demás residuos en vertedero de no peligrosos, en la suya.
example : lineaAplicable .vertederoDeNoPeligrosos .distintosDeLosMunicipales false false =
    .otrosEnVertederoNoPeligroso := by decide

-- [L7/2022 93.1.c.2.º] Trampa: los residuos municipales depositados en un vertedero de inertes no
-- van a la línea de los municipales, que es la más cara, sino a la del vertedero de inertes.
example : lineaAplicable .vertederoDeInertes .municipales false false = .otrosEnVertederoInerte := by
  decide

-- [L7/2022 93.1.b.2.º] Trampa: los municipales en vertedero de peligrosos pagan 5 euros y no 40.
example : lineaAplicable .vertederoDePeligrosos .municipales false false =
    .otrosEnVertederoPeligroso := by decide

-- [L7/2022 93.1.b.1.º] Los eximidos de tratamiento previo en vertedero de peligrosos van a 8 euros.
example : lineaAplicable .vertederoDePeligrosos .distintosDeLosMunicipales true false =
    .eximidosEnVertederoPeligroso := by decide

-- [L7/2022 93.1.d.3.º] Los residuos distintos en D10 van a 7 euros.
example : lineaAplicable .incineracionD10 .inertes false false = .distintosEnD10 := by decide

-- [L7/2022 93.1.e.1.º] La operación R01 tiene su propia línea para los municipales.
example : lineaAplicable .incineracionR01 .municipales false false = .municipalesEnR01 := by decide

-- [L7/2022 93.1.f.3.º] En otras instalaciones el residuo distinto sin operaciones de tratamiento
-- R02 a R09, R12, D08, D09, D13 y D14 va a la línea de 5 euros.
example : lineaAplicable .otraIncineracion .distintosDeLosMunicipales false false =
    .distintosSinTratamientoEnOtraIncineracion := by decide

-- [L7/2022 93.1.f.4.º] Sometido a esas operaciones, va a la de 3 euros.
example : lineaAplicable .otraIncineracion .distintosDeLosMunicipales false true =
    .otrosEnOtraIncineracion := by decide

-- [L7/2022 93.1.g] La coincineración va siempre a su línea, de tipo cero.
example : lineaAplicable .coincineracion .municipales false false = .coincinerados := by decide

-- [L7/2022 93.1.a.1.º] La cuantía más alta del artículo: 40 euros por tonelada.
example : tipoDeResiduos .municipalesEnVertederoNoPeligroso = 4000 := by decide

-- [L7/2022 93.1.a.2.º] Los rechazos de municipales en vertedero de no peligrosos: 30 euros.
example : tipoDeResiduos .rechazosEnVertederoNoPeligroso = 3000 := by decide

-- [L7/2022 93.1.a.3.º] Los eximidos de tratamiento previo en vertedero de no peligrosos: 15 euros.
example : tipoDeResiduos .eximidosEnVertederoNoPeligroso = 1500 := by decide

-- [L7/2022 93.1.a.4.º] Los demás en vertedero de no peligrosos: 10 euros.
example : tipoDeResiduos .otrosEnVertederoNoPeligroso = 1000 := by decide

-- [L7/2022 93.1.b.1.º] Los eximidos en vertedero de peligrosos: 8 euros.
example : tipoDeResiduos .eximidosEnVertederoPeligroso = 800 := by decide

-- [L7/2022 93.1.b.2.º] Los demás en vertedero de peligrosos: 5 euros.
example : tipoDeResiduos .otrosEnVertederoPeligroso = 500 := by decide

-- [L7/2022 93.1.c.1.º] Los eximidos en vertedero de inertes: 3 euros.
example : tipoDeResiduos .eximidosEnVertederoInerte = 300 := by decide

-- [L7/2022 93.1.c.2.º] Los demás en vertedero de inertes: 1,5 euros.
example : tipoDeResiduos .otrosEnVertederoInerte = 150 := by decide

-- [L7/2022 93.1.d.1.º] Los municipales en incineración D10: 20 euros.
example : tipoDeResiduos .municipalesEnD10 = 2000 := by decide

-- [L7/2022 93.1.d.2.º] Los rechazos en D10: 15 euros.
example : tipoDeResiduos .rechazosEnD10 = 1500 := by decide

-- [L7/2022 93.1.d.3.º] Los residuos distintos en D10: 7 euros.
example : tipoDeResiduos .distintosEnD10 = 700 := by decide

-- [L7/2022 93.1.e.1.º] Los municipales en R01: 15 euros.
example : tipoDeResiduos .municipalesEnR01 = 1500 := by decide

-- [L7/2022 93.1.e.2.º] Los rechazos en R01: 10 euros.
example : tipoDeResiduos .rechazosEnR01 = 1000 := by decide

-- [L7/2022 93.1.e.3.º] Los residuos distintos en R01: 4 euros.
example : tipoDeResiduos .distintosEnR01 = 400 := by decide

-- [L7/2022 93.1.f.1.º] Los municipales en otras instalaciones de incineración: 20 euros.
example : tipoDeResiduos .municipalesEnOtraIncineracion = 2000 := by decide

-- [L7/2022 93.1.f.2.º] Los rechazos en otras instalaciones: 15 euros.
example : tipoDeResiduos .rechazosEnOtraIncineracion = 1500 := by decide

-- [L7/2022 93.1.f.3.º] Los distintos sin tratamiento en otras instalaciones: 5 euros.
example : tipoDeResiduos .distintosSinTratamientoEnOtraIncineracion = 500 := by decide

-- [L7/2022 93.1.f.4.º] Otro tipo de residuos en otras instalaciones: 3 euros.
example : tipoDeResiduos .otrosEnOtraIncineracion = 300 := by decide

-- [L7/2022 93.1.g] La coincineración: cero euros.
example : tipoDeResiduos .coincinerados = 0 := by decide

-- [L7/2022 93.1] Las cuantías son veintiuna: diecinueve líneas y los dos tipos de la fracción inerte.
example : cuantiasDelArt93.length = 21 := by decide

/-! ## 6. Depósito de residuos: base, fracción inerte y la frontera del 75 por ciento
  ([L7/2022 92], [L7/2022 93.1]) -/

-- [L7/2022 92.1] Una tonelada métrica son 1.000 kilogramos exactos.
example : kgDeUnaTonelada = 1000 := by decide

-- [L7/2022 92.1] 1,001 toneladas métricas son 1.001 kilogramos: la tercera decimal es un kilogramo.
example : PesoEnToneladas.kilogramos { milesimasDeTonelada := 1001 } = 1001 := by decide

-- [L7/2022 92.2] La base se acumula por instalación: 1.001 más 999 kilogramos.
example : baseImponiblePorInstalacion
    [{ milesimasDeTonelada := 1001 }, { milesimasDeTonelada := 999 }] = 2000 := by decide

-- [L7/2022 92.3] La estimación indirecta solo se aplica cuando no puede determinarse la directa.
example : DeterminacionAplicable true = .estimacionDirecta := by decide

-- [L7/2022 92.3] Sin datos de pesaje, la base se determina por estimación indirecta.
example : DeterminacionAplicable false = .estimacionIndirecta := by decide

-- [L7/2022 93.1] Una tonelada de residuos municipales en vertedero de no peligrosos: 40 euros.
example : cuotaConTipo 4000 1000 = 4000 := by decide

-- [L7/2022 93.1] 1,001 toneladas de municipales en vertedero de no peligrosos: 40,04 euros.
example : cuotaConTipo 4000 1001 = 4004 := by decide

-- [L7/2022 93.1.a.1.º] 999 kilogramos de municipales: 39,96 euros, sin redondeo de la tonelada.
example : cuotaDeResiduos .municipalesEnVertederoNoPeligroso 999 0 = 3996 := by decide

-- [L7/2022 93.1.b.2.º] 1.000 kilogramos en vertedero de peligrosos a 5 euros: 5 euros.
example : cuotaDeResiduos .otrosEnVertederoPeligroso 1000 0 = 500 := by decide

-- [L7/2022 93.1] Hallazgo: 1 kilogramo de inerte a 3 euros por tonelada devenga 0 céntimos; la
-- truncación hace gratis los tres primeros kilogramos de cada periodo.
example : cuotaConTipo 300 1 = 0 := by decide

-- [L7/2022 93.1] Con 4 kilogramos a 3 euros por tonelada ya se devenga 1 céntimo de euro: los tres
-- primeros son gratis por la truncación.
example : cuotaConTipo 300 4 = 1 := by decide

-- [L7/2022 93.1] El componente inerte debe superar estrictamente el 75 por ciento: 750 de 1.000 no.
example : ComponenteInerteSuperaElSetentaYCinco 750 1000 = false := by decide

-- [L7/2022 93.1] 751 de 1.000 sí supera el 75 por ciento.
example : ComponenteInerteSuperaElSetentaYCinco 751 1000 = true := by decide

-- [L7/2022 93.1] Tres de cuatro es exactamente el 75 por ciento y no lo supera.
example : ComponenteInerteSuperaElSetentaYCinco 3 4 = false := by decide

-- [L7/2022 93.1] Cuatro de cinco lo supera.
example : ComponenteInerteSuperaElSetentaYCinco 4 5 = true := by decide

-- [L7/2022 93.1] Una entrega de peso cero no tiene componente inerte que superar.
example : ComponenteInerteSuperaElSetentaYCinco 0 0 = false := by decide

-- [L7/2022 93.1.a.3.º.2.º] Con el 75 por ciento exacto no se reparte: todo va al tipo del resto, 15
-- euros.
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 750 = 1500 := by decide

-- [L7/2022 93.1.a.3.º.2.º] Un kilogramo más de inerte reparte la entrega: 0,751 toneladas a 3 euros y
-- 0,249 a 15, que son 5,98 euros.
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 751 = 598 := by decide

-- [L7/2022 93.1.a.3.º.2.º] Con 800 kilogramos de inerte: 0,8 toneladas a 3 euros y 0,2 a 15, 5,40
-- euros.
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 800 = 540 := by decide

-- [L7/2022 93.1.a.3.º.2.º] Todo inerte: 1 tonelada a 3 euros.
example : cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 = 300 := by decide

-- [L7/2022 93.1.a.4.º.2.º] En la línea del resto, la fracción inerte va a 1,5 euros: 0,8 a 1,5 y 0,2
-- a 10, 3,20 euros.
example : cuotaDeResiduos .otrosEnVertederoNoPeligroso 1000 800 = 320 := by decide

-- [L7/2022 93.1.a.4.º.2.º] Todo inerte en la línea del resto: 1 tonelada a 1,5 euros.
example : cuotaDeResiduos .otrosEnVertederoNoPeligroso 1000 1000 = 150 := by decide

-- [L7/2022 93.1.d.1.º] La regla de la fracción inerte no alcanza a la incineración: 1.000 kilogramos
-- municipales en D10 pagan 20 euros aunque sean inertes.
example : cuotaDeResiduos .municipalesEnD10 1000 1000 = 2000 := by decide

-- [L7/2022 93.1.g] La coincineración no paga nada, sea cual sea el peso.
example : cuotaDeResiduos .coincinerados 5000000 0 = 0 := by decide

/-- [L7/2022 93.1.a.3.º.2.º] La cuota no es monótona en el componente inerte: 750 kilogramos de
inerte sobre 1.000 pagan 15 euros —todo al tipo del resto— y 751 pagan 5,98 euros. Cruzar el 75 por
ciento hace caer la cuota, que es justo el incentivo que el precepto quiere dar; el escalón es del
texto y no un defecto de la formalización.
Caso: 750 y 751 kilogramos de inerte sobre 1.000, en la línea de los eximidos.
Fuente: [L7/2022 93.1.a.3.º], que grava «la parte del residuo inerte» a 3 euros y «el resto» a 15
cuando el componente inerte supera el 75 por ciento. -/
theorem la_fraccion_inerte_hunde_la_cuota_al_cruzar_el_setenta_y_cinco :
    cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 750 = 1500 ∧
      cuotaDeResiduos .eximidosEnVertederoNoPeligroso 1000 751 = 598 := by
  decide

/-- [L7/2022 93.1] Solo las dos líneas del vertedero de no peligrosos reparten la fracción inerte:
en la incineración el componente inerte no cambia la cuota y la fracción vale cero.
Caso: 1.001 kilogramos de municipales en D10 con 1.001 y con 0 kilogramos de inerte.
Fuente: [L7/2022 93.1.a.3.º.2.º], [L7/2022 93.1.a.4.º.2.º], [L7/2022 93.1.d]. -/
theorem solo_dos_lineas_reparten_la_fraccion_inerte :
    TieneFraccionInerte .eximidosEnVertederoNoPeligroso = true ∧
      TieneFraccionInerte .otrosEnVertederoNoPeligroso = true ∧
      TieneFraccionInerte .municipalesEnD10 = false ∧
      tipoDeLaFraccionInerte .municipalesEnD10 = 0 ∧
      cuotaDeResiduos .municipalesEnD10 1001 1001 =
        cuotaDeResiduos .municipalesEnD10 1001 0 := by
  decide

/-- [L7/2022 93.1.g] La coincineración no paga nunca, ni con el tipo del apartado 1 ni con un
incremento autonómico del cero por ciento.
Caso: 5.000 toneladas coincineradas.
Fuente: [L7/2022 93.1.g], que fija el tipo de la coincineración en cero. -/
theorem la_coincineracion_no_paga_nunca (kilogramos kilogramosInertes : Kilogramos) :
    cuotaDeResiduos .coincinerados kilogramos kilogramosInertes = 0 ∧
      cuotaAutonomicaDeResiduos .coincinerados 0 kilogramos kilogramosInertes = 0 := by
  simp [cuotaDeResiduos, cuotaAutonomicaDeResiduos, TieneFraccionInerte, cuotaConTipo,
    tipoDeResiduos, tipoConIncrementoAutonomico]

/-! ## 7. Depósito de residuos: el incremento autonómico ([L7/2022 93.2]) -/

-- [L7/2022 93.2] El incremento se suma al tipo estatal: 40 euros más 10 son 50 euros.
example : tipoConIncrementoAutonomico 4000 1000 = 5000 := by decide

-- [L7/2022 93.2] Sin incremento autonómico la cuota es la estatal: 40 euros por tonelada.
example : cuotaAutonomicaDeResiduos .municipalesEnVertederoNoPeligroso 0 1000 0 = 4000 := by decide

-- [L7/2022 93.2] Con 5 euros por tonelada de incremento, la tonelada de municipales pasa a 45 euros.
example : cuotaAutonomicaDeResiduos .municipalesEnVertederoNoPeligroso 500 1000 0 = 4500 := by decide

-- [L7/2022 93.2] El incremento alcanza también la fracción inerte: 540 céntimos pasan a 1.540 con
-- 10 euros por tonelada —0,8 a 13 euros y 0,2 a 25—.
example : cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 800 = 1540 := by decide

-- [L7/2022 93.2] Lo mismo con 751 kilogramos de inerte: 976 más 622, 15,98 euros.
example : cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 1000 1000 751 = 1598 := by decide

-- [L7/2022 93.2] En la línea del resto: 0,8 a 6,5 euros y 0,2 a 15, 8,20 euros.
example : cuotaAutonomicaDeResiduos .otrosEnVertederoNoPeligroso 500 1000 800 = 820 := by decide

-- [L7/2022 93.2] Con incremento cero, la cuota autonómica reproduce la estatal también con fracción
-- inerte.
example : cuotaAutonomicaDeResiduos .eximidosEnVertederoNoPeligroso 0 1000 800 = 540 := by decide

-- [L7/2022 93.2] El incremento también se aplica a la línea de la incineración D10: 20 más 2 euros.
example : cuotaAutonomicaDeResiduos .municipalesEnD10 200 1000 0 = 2200 := by decide

-- [L7/2022 93.2] Una comunidad que incremente 100 euros por tonelada grava la tonelada coincinerada
-- con esos 100 euros, porque el incremento se suma al tipo cero.
example : cuotaAutonomicaDeResiduos .coincinerados 10000 1000 0 = 10000 := by decide

-- [L7/2022 93.2] El tipo autonómico nunca queda por debajo del estatal: la suma no resta.
example : tipoConIncrementoAutonomico 300 0 = 300 := by decide

/-- [L7/2022 93.2] Sobre una tonelada métrica y en una línea sin fracción inerte, el incremento
autonómico se traslada íntegro a la cuota: lo que se suma al tipo por tonelada es lo que se suma a
la cuota de una tonelada.
Caso: una tonelada de municipales en una comunidad que incremente 10 euros paga 40 más 10 euros.
Fuente: [L7/2022 93.2], que permite a las comunidades «incrementar los tipos impositivos recogidos
en el apartado anterior». -/
theorem una_tonelada_con_incremento_autonomico_suma_el_incremento (l : Linea)
    (incrementoAutonomico : CentimosPorTonelada) (h : TieneFraccionInerte l = false) :
    cuotaAutonomicaDeResiduos l incrementoAutonomico 1000 0 =
      cuotaDeResiduos l 1000 0 + incrementoAutonomico := by
  unfold cuotaAutonomicaDeResiduos cuotaDeResiduos
  rw [h]
  show (tipoDeResiduos l + incrementoAutonomico) * 1000 / 1000 =
    tipoDeResiduos l * 1000 / 1000 + incrementoAutonomico
  rw [Nat.mul_div_cancel (tipoDeResiduos l + incrementoAutonomico) (by decide : 0 < 1000),
    Nat.mul_div_cancel (tipoDeResiduos l) (by decide : 0 < 1000)]

/-! ## 8. Gases fluorados: el devengo y el descubrimiento de existencias ([L16/2013 5.9]) -/

-- [L16/2013 5.9.1] La diferencia en menos de existencias se presume utilización, entrega o puesta a
-- disposición, salvo prueba en contrario.
example : DiferenciaEnMenosDeGasesPresumeUso false = true := by decide

-- [L16/2013 5.9.1] Con prueba en contrario la presunción cede.
example : DiferenciaEnMenosDeGasesPresumeUso true = false := by decide

-- [L16/2013 5.6.1] La fabricación, la importación, la adquisición intracomunitaria y la tenencia
-- irregular están sujetas.
example : SujetaAlImpuestoDeGases .fabricacion = true := by decide

-- [L16/2013 5.6.1] La tenencia irregular está sujeta.
example : SujetaAlImpuestoDeGases .tenenciaIrregular = true := by decide

-- [L16/2013 5.5.5] El reciclaje no está sujeto.
example : SujetaAlImpuestoDeGases .reciclaje = false := by decide

-- [L16/2013 5.5.5] La regeneración no está sujeta.
example : SujetaAlImpuestoDeGases .regeneracion = false := by decide

-- [L16/2013 5.5.5] La obtención de mezclas no está sujeta.
example : SujetaAlImpuestoDeGases .obtencionDeMezclas = false := by decide

-- [L16/2013 5.9.1] La fabricación sin cobro anticipado devenga en la primera entrega o puesta a
-- disposición.
example : devengoDeGases .fabricacion false false =
    some .primeraEntregaOUtilizacionPorElFabricante := by decide

-- [L16/2013 5.9.1] El cobro anticipado adelanta el devengo.
example : devengoDeGases .fabricacion true false = some .cobroAnticipado := by decide

-- [L16/2013 5.9.1] El descubrimiento de una diferencia en menos devenga antes que la entrega.
example : devengoDeGases .fabricacion false false true =
    some .descubrimientoDeLaDiferenciaEnMenos := by decide

-- [L16/2013 5.9.1] El descubrimiento devenga también antes que el cobro anticipado.
example : devengoDeGases .fabricacion true false true =
    some .descubrimientoDeLaDiferenciaEnMenos := by decide

-- [L16/2013 5.9.1] Con prueba en contrario y cobro anticipado, el devengo vuelve al cobro.
example : devengoDeGases .fabricacion true false true true = some .cobroAnticipado := by decide

-- [L16/2013 5.9.1] Con prueba en contrario y sin cobro, el devengo vuelve a la primera entrega.
example : devengoDeGases .fabricacion false false true true =
    some .primeraEntregaOUtilizacionPorElFabricante := by decide

-- [L16/2013 5.9.2] La importación devenga cuando habrían devengado los derechos de importación.
example : devengoDeGases .importacion false false = some .devengoDeLosDerechosDeImportacion := by
  decide

-- [L16/2013 5.9.3] La adquisición intracomunitaria devenga el día 15 del mes siguiente.
example : devengoDeGases .adquisicionIntracomunitaria false false = some .diaQuinceDelMesSiguiente := by
  decide

-- [L16/2013 5.9.3] Si la factura se expide antes del día 15, devenga en la fecha de la factura.
example : devengoDeGases .adquisicionIntracomunitaria false true = some .fechaDeLaFactura := by decide

-- [L16/2013 5.9.5] La tenencia irregular devenga cuando se constata.
example : devengoDeGases .tenenciaIrregular false false = some .constatacionDeLaTenenciaIrregular := by
  decide

-- [L16/2013 5.9] El reciclaje no devenga el impuesto.
example : devengoDeGases .reciclaje false false = none := by decide

-- [L16/2013 5.9] La regeneración no devenga el impuesto.
example : devengoDeGases .regeneracion false false = none := by decide

-- [L16/2013 5.9] La obtención de mezclas no devenga el impuesto.
example : devengoDeGases .obtencionDeMezclas false false = none := by decide

-- [L16/2013 5.9.4] La entrega al almacenista no devenga nada por sí sola.
example : DevengoDelAlmacenista false false = false := by decide

-- [L16/2013 5.9.4] Devenga la entrega del almacenista a quien no es almacenista.
example : DevengoDelAlmacenista true false = true := by decide

-- [L16/2013 5.9.4] Devenga la utilización por el propio almacenista.
example : DevengoDelAlmacenista false true = true := by decide

-- [L16/2013 5.10.3] En la tenencia irregular paga quien posee, comercializa, transporta o utiliza.
example : contribuyenteDeGases .tenenciaIrregular true true =
    .quienPoseeComercializaTransportaOUtiliza := by decide

-- [L16/2013 5.10.2] Si el adquirente es almacenista, paga el almacenista.
example : contribuyenteDeGases .importacion true false = .almacenista := by decide

-- [L16/2013 5.10.4] Sin recepción justificada paga el contribuyente que entregó los gases.
example : contribuyenteDeGases .fabricacion false false = .contribuyenteHastaLaRecepcion := by decide

-- [L16/2013 5.10.4] Justificada la recepción, paga el adquirente.
example : contribuyenteDeGases .fabricacion false true = .adquirenteDesdeLaRecepcion := by decide

-- [L16/2013 5.7.a] Un potencial de calentamiento de 150 entra en la no sujeción: el texto dice
-- «igual o inferior a 150».
example : NoSuperaElUmbralDePotencialDeCalentamiento 150 = true := by decide

-- [L16/2013 5.7.a] Un potencial de 151 queda fuera de la no sujeción.
example : NoSuperaElUmbralDePotencialDeCalentamiento 151 = false := by decide

-- [L16/2013 5.7.a] La no sujeción por potencial alcanza a la fabricación.
example : NoSujetaDeGases .potencialDeCalentamientoIgualOInferiorA150 .fabricacion false = true := by
  decide

-- [L16/2013 5.7.b] La fabricación para enviar fuera del territorio exige acreditar la salida: sin
-- acreditarla, la operación está sujeta.
example : NoSujetaDeGases .fabricacionParaEnviarFueraDelTerritorio .fabricacion false = false := by
  decide

-- [L16/2013 5.7.b] Acreditada la salida, la fabricación para enviar fuera no está sujeta.
example : NoSujetaDeGases .fabricacionParaEnviarFueraDelTerritorio .fabricacion true = true := by
  decide

/-- [L16/2013 5.9.1] El descubrimiento de la diferencia en menos solo anticipa el devengo de la
fabricación: en la importación y en la adquisición intracomunitaria el módulo devuelve el momento que
fija su letra, tenga o no descubierta una diferencia, porque el párrafo tercero del art. 5.9.1 habla
de «gases ... fabricados».
Caso: una importación con 100 kilogramos menos en existencias devenga cuando devengarían los derechos
de importación, no antes.
Fuente: [L16/2013 5.9.1] y [L16/2013 5.9.2]. -/
theorem el_descubrimiento_no_devenga_la_importacion (pago factura prueba : Bool) :
    devengoDeGases .importacion pago factura (diferenciaEnMenosDescubierta := true)
        (pruebaEnContrario := prueba) = some .devengoDeLosDerechosDeImportacion := by
  rfl

/-- [L16/2013 5.9.1] Sin descubrimiento, la prueba en contrario no cambia nada: el devengo de la
fabricación es el de la entrega o el del cobro, con la prueba o sin ella.
Caso: un fabricante que entrega y no cobra por anticipado.
Fuente: [L16/2013 5.9.1]. -/
theorem la_prueba_en_contrario_sin_diferencia_no_adelanta_el_devengo (pago factura : Bool) :
    devengoDeGases .fabricacion pago factura true true =
      devengoDeGases .fabricacion pago factura := by
  cases pago <;> cases factura <;> rfl

/-! ## 9. Gases fluorados: tipo con tope y cuota sin doble truncación ([L16/2013 5.12],
  [L16/2013 5.13]) -/

-- [L16/2013 5.12] El tope del tipo es de 100 euros por kilogramo: 10.000 céntimos.
example : topeDelTipoDeGases = 10000 := by decide

-- [L16/2013 5.12] Un gas de potencial cero no paga tipo.
example : tipoDeGases 0 = 0 := by decide

-- [L16/2013 5.12] Un potencial de 1 da 1,5 céntimos, truncados a 1.
example : tipoDeGases 1 = 1 := by decide

-- [L16/2013 5.12] Un potencial de 150 —el umbral de la no sujeción— da 2,25 euros por kilogramo.
example : tipoDeGases 150 = 225 := by decide

-- [L16/2013 5.12] Un potencial de 675 da 10,125 euros, truncados a 10,12 euros por kilogramo.
example : tipoDeGases 675 = 1012 := by decide

-- [L16/2013 5.12] Un potencial de 1.430 da 21,45 euros por kilogramo.
example : tipoDeGases 1430 = 2145 := by decide

-- [L16/2013 5.12] Con 6.666 el producto es de 99,99 euros: el tope todavía no muerde.
example : tipoDeGases 6666 = 9999 := by decide

-- [L16/2013 5.12] Con 6.667 el producto es de 100,005 euros y el tipo llega justo al tope.
example : tipoDeGases 6667 = 10000 := by decide

-- [L16/2013 5.12] Con 6.668 el tope acota el resultado en 100 euros.
example : tipoDeGases 6668 = 10000 := by decide

-- [L16/2013 5.12] Con 20.000 el tipo sigue en 100 euros: el tope no crece con el potencial.
example : tipoDeGases 20000 = 10000 := by decide

-- [L16/2013 5.12] Si se desconoce el potencial, el tipo presunto es el máximo.
example : tipoPresuntoDeGases = 10000 := by decide

-- [L16/2013 5.13] Un kilogramo de un gas de potencial 675 devenga 10,12 euros.
example : cuotaDeGases 1000 675 = 1012 := by decide

-- [L16/2013 5.13] Tres kilogramos del mismo gas devengan 30,37 euros: el producto se hace con el
-- tipo sin truncar y se trunca una sola vez.
example : cuotaDeGases 3000 675 = 3037 := by decide

-- [L16/2013 5.13] La cuenta con el tipo ya truncado da 30,36 euros: un céntimo menos.
example : 3000 * tipoDeGases 675 / 1000 = 3036 := by decide

-- [L16/2013 5.13] Con un potencial de 3 —tipo truncado de 4 céntimos— la cuota de 3 kilogramos es de
-- 13 céntimos y no de 12.
example : cuotaDeGases 3000 3 = 13 := by decide

-- [L16/2013 5.13] La misma cuenta con el tipo truncado da 12.
example : 3000 * tipoDeGases 3 / 1000 = 12 := by decide

-- [L16/2013 5.13] Una tonelada de potencial 675 devenga 10.125 euros.
example : cuotaDeGases 1000000 675 = 1012500 := by decide

-- [L16/2013 5.13] Medio kilogramo de potencial 1.430 devenga 10,72 euros: 1.072,5 truncados.
example : cuotaDeGases 500 1430 = 1072 := by decide

-- [L16/2013 5.13] En el tope la cuota es la del tipo máximo: 1 kilogramo, 100 euros.
example : cuotaDeGases 1000 6667 = 10000 := by decide

-- [L16/2013 5.13] 999 gramos en el tope devengan 9.990 céntimos.
example : cuotaDeGases 999 6667 = 9990 := by decide

-- [L16/2013 5.13] Un gas de potencial cero no devenga cuota.
example : cuotaDeGases 0 1430 = 0 := by decide

-- [L16/2013 5.12] Con potencial desconocido, 3 kilogramos devengan 300 euros.
example : cuotaDeGasesConPotencialDesconocido 3000 = 30000 := by decide

-- [L16/2013 5.13] El potencial desconocido se grava como el tope: 1 kilogramo, 100 euros.
example : cuotaDeGasesConPotencialDesconocido 1000 = 10000 := by decide

/-- [L16/2013 5.13] La cuota no parte del tipo truncado: con 3 kilogramos de potencial 675 la cuota
es de 3.037 céntimos y la cuenta que multiplica por el tipo ya truncado da 3.036. La truncación se
hace una sola vez, sobre el producto.
Caso: 3 kilogramos de un gas de potencial 675 frente a 3 kilogramos de uno de potencial 3.
Fuente: [L16/2013 5.12] y [L16/2013 5.13]. -/
theorem la_cuota_no_parte_del_tipo_truncado :
    cuotaDeGases 3000 675 = 3037 ∧
      3000 * tipoDeGases 675 / 1000 = 3036 ∧
      cuotaDeGases 3000 3 = 13 ∧ 3000 * tipoDeGases 3 / 1000 = 12 := by
  decide

/-- [L16/2013 5.13] Con kilogramos enteros, la cuota trunca una sola vez: el peso de una tonelada
desaparece del divisor y queda el producto de los kilogramos por el tipo sin truncar partido por
diez.
Caso: 3 kilogramos de potencial 675 dan 3 veces 10.125 partido por 10, 3.037 céntimos.
Fuente: [L16/2013 5.12], [L16/2013 5.13]. -/
theorem la_cuota_por_kilogramos_enteros_trunca_una_sola_vez (kilogramos pca : Nat) :
    cuotaDeGases (1000 * kilogramos) pca =
      kilogramos * min (pca * 15) (topeDelTipoDeGases * 10) / 10 := by
  unfold cuotaDeGases
  have h1000 : 1000 * kilogramos * min (pca * 15) (topeDelTipoDeGases * 10) =
      (kilogramos * min (pca * 15) (topeDelTipoDeGases * 10)) * 1000 := by
    rw [Nat.mul_assoc, Nat.mul_comm 1000 (kilogramos * min (pca * 15) (topeDelTipoDeGases * 10))]
  rw [h1000]
  exact Nat.mul_div_mul_right _ 10 (by decide : 0 < 1000)

/-- [L16/2013 5.12] Pasado el tope la cuota ya no crece con el potencial: de 6.667 en adelante todas
las cuotas son la del tipo máximo.
Caso: un gas de potencial 20.000 paga lo mismo que uno de 6.667.
Fuente: [L16/2013 5.12], «con el límite máximo de 100 euros por kilogramo». -/
theorem desde_el_tope_la_cuota_ya_no_crece (gramos pca : Gramos) (h : 6667 ≤ pca) :
    cuotaDeGases gramos pca = cuotaDeGases gramos 6667 := by
  unfold cuotaDeGases
  have htope : min (pca * 15) (topeDelTipoDeGases * 10) = topeDelTipoDeGases * 10 :=
    Nat.min_eq_right (Nat.le_trans (by decide) (Nat.mul_le_mul_right 15 h))
  have hfrontera : min (6667 * 15) (topeDelTipoDeGases * 10) = topeDelTipoDeGases * 10 :=
    Nat.min_eq_right (by decide)
  rw [htope, hfrontera]

/-- [L16/2013 5.12] Ningún gas se grava por encima del tope: la cuota multiplicada por diez mil no
excede el peso por cien veces el tope, que es el producto sin truncar del tipo máximo.
Caso: 1.000 kilogramos de potencial 20.000 no pasan de 100 euros por kilogramo.
Fuente: [L16/2013 5.12], [L16/2013 5.13]. -/
theorem la_cuota_no_excede_el_tope_por_kilogramo (gramos pca : Gramos) :
    cuotaDeGases gramos pca * 10000 ≤ gramos * (topeDelTipoDeGases * 10) := by
  unfold cuotaDeGases
  exact Nat.le_trans (Nat.div_mul_le_self _ _)
    (Nat.mul_le_mul_left gramos (Nat.min_le_right _ _))

/-! ## 10. Impuesto sobre el valor de la producción de la energía eléctrica ([L15/2012 4] a
  [L15/2012 10]) -/

-- [L15/2012 8] El año 2026 cae en el tramo anterior a 2027, cuyo tipo el texto consolidado ya no
-- recoge.
example : tramoDelTipoDelIVPEE 2026 = .anteriorADosMilVeintisiete := by decide

-- [L15/2012 8] 2027 tiene tramo propio.
example : tramoDelTipoDelIVPEE 2027 = .dosMilVeintisiete := by decide

-- [L15/2012 8] Desde 2028 el tramo es el del tipo cero con vigencia indefinida.
example : tramoDelTipoDelIVPEE 2028 = .desdeDosMilVeintiocho := by decide

-- [L15/2012 8] Un año lejano sigue en el tramo del cero: la vigencia es indefinida.
example : tramoDelTipoDelIVPEE 2050 = .desdeDosMilVeintiocho := by decide

-- [L15/2012 8] Cualquier año distinto de 2027 y anterior a 2028 cae en el tramo anterior, también uno
-- absurdo como 1900.
example : tramoDelTipoDelIVPEE 1900 = .anteriorADosMilVeintisiete := by decide

-- [L15/2012 8] El tipo del tramo anterior es el 7 por ciento de la redacción original, tomado de
-- `Criterios`.
example : tipoDelIVPEEEn 2026 = 700 := by decide

-- [L15/2012 8] El tipo de 2027 es el 3,5 por ciento.
example : tipoDelIVPEEEn 2027 = 350 := by decide

-- [L15/2012 8] Desde 2028 el tipo es cero.
example : tipoDelIVPEEEn 2028 = 0 := by decide

-- [L15/2012 8] El criterio del tipo anterior se puede fijar en cero: el módulo lo recibe, no lo
-- impone.
example : tipoDelIVPEEEn 2026 { tipoIVPEEAnteriorA2027 := 0 } = 0 := by decide

-- [L15/2012 9] Un millón de euros de base en 2026 devenga 70.000 euros al 7 por ciento.
example : cuotaIntegraDelIVPEE (euros 1000000) 2026 = euros 70000 := by decide

-- [L15/2012 9] El mismo millón en 2027 devenga 35.000 euros al 3,5 por ciento.
example : cuotaIntegraDelIVPEE (euros 1000000) 2027 = euros 35000 := by decide

-- [L15/2012 9] En 2028 la cuota es cero.
example : cuotaIntegraDelIVPEE (euros 1000000) 2028 = 0 := by decide

-- [L15/2012 9] Un euro de base al 3,5 por ciento son 3 céntimos: 3,5 truncados.
example : cuotaIntegraDelIVPEE (euros 1) 2027 = 3 := by decide

-- [L15/2012 10.3] Con 500.000 euros justos solo se presenta el pago de noviembre.
example : pagosFraccionadosExigibles (euros 500000) = [11] := by decide

-- [L15/2012 10.3] Un céntimo más y se presentan los cuatro pagos.
example : pagosFraccionadosExigibles (euros 500001) = [5, 9, 11, 2] := by decide

-- [L15/2012 10.3] Sin producción el año anterior, solo el pago de noviembre.
example : pagosFraccionadosExigibles 0 = [11] := by decide

-- [L15/2012 10.2] Los pagos fraccionados son de mayo, septiembre, noviembre y febrero.
example : mesesDeLosPagosFraccionadosDelIVPEE = [5, 9, 11, 2] := by decide

-- [L15/2012 10.2] Son cuatro al año.
example : mesesDeLosPagosFraccionadosDelIVPEE.length = 4 := by decide

-- [L15/2012 10.1] El devengo de junio se autoliquida en el noviembre del mismo año.
example : anioDeLaAutoliquidacionDelIVPEE 2026 6 = 2026 := by decide

-- [L15/2012 10.1] El devengo de noviembre se autoliquida en el noviembre del año siguiente.
example : anioDeLaAutoliquidacionDelIVPEE 2026 11 = 2027 := by decide

-- [L15/2012 10.1] El devengo de 31 de diciembre se autoliquida en el noviembre siguiente.
example : anioDeLaAutoliquidacionDelIVPEE 2026 12 = 2027 := by decide

-- [L15/2012 10.3] Setenta y tres días de actividad con 1.000 euros se elevan al año: 5.000 euros.
example : elevarAlAnio (euros 1000) 73 365 = euros 5000 := by decide

-- [L15/2012 10.3] Cero días de actividad no se elevan a nada.
example : elevarAlAnio (euros 1000) 0 365 = 0 := by decide

-- [L15/2012 10.3] Un año completo no se altera al elevarse.
example : elevarAlAnio (euros 1000) 365 365 = euros 1000 := by decide

-- [L15/2012 10.3] El primer pago fraccionado de 2026 sobre un millón de euros: 70.000 euros.
example : pagoFraccionadoDelIVPEE (euros 1000000) 0 2026 = euros 70000 := by decide

-- [L15/2012 10.3] Los pagos ya realizados se deducen del cálculo acumulado.
example : pagoFraccionadoDelIVPEE (euros 1000000) (euros 70000) 2026 = 0 := by decide

-- [L15/2012 10.3] Si lo ya pagado supera el cálculo acumulado, el pago fraccionado es cero y no
-- negativo.
example : pagoFraccionadoDelIVPEE (euros 1000000) (euros 100000) 2026 = 0 := by decide

-- [L15/2012 10.4] El primer trimestre que supera los 500.000 euros es el segundo.
example : primerTrimestreQueSuperaElUmbral [euros 100000, euros 600000] = some 2 := by decide

-- [L15/2012 10.4] Si el primero ya los supera, el pago es el del primer trimestre.
example : primerTrimestreQueSuperaElUmbral [euros 600000, euros 700000] = some 1 := by decide

-- [L15/2012 10.4] Con valores por debajo del umbral no hay primer trimestre.
example : primerTrimestreQueSuperaElUmbral [euros 100000, euros 200000, euros 300000] = none := by
  decide

-- [L15/2012 10.4] Sin datos no hay trimestre que señalar.
example : primerTrimestreQueSuperaElUmbral [] = none := by decide

-- [L15/2012 10.5] Conocido el importe, se usa el importe.
example : valorProvisionalDeLaProduccionDelIVPEE (some (euros 100000)) (euros 90000) = euros 100000 := by
  decide

-- [L15/2012 10.5] Desconocido, se usa la última liquidación provisional del operador del sistema.
example : valorProvisionalDeLaProduccionDelIVPEE none (euros 90000) = euros 90000 := by decide

-- [L15/2012 10.6] En 2027 hay que autoliquidar.
example : hayQueLiquidarElIVPEE 2027 = true := by decide

-- [L15/2012 10.6] Desde 2028 no hay que autoliquidar.
example : hayQueLiquidarElIVPEE 2028 = false := by decide

-- [L15/2012 10.1] La autoliquidación se presenta en noviembre.
example : mesDeLaAutoliquidacionDelIVPEE = 11 := by decide

-- [L15/2012 4.2] La producción en barras de central descuenta consumos auxiliares y pérdidas.
example : produccionEnBarrasDeCentral 1000 50 25 = 925 := by decide

-- [L15/2012 4.2] Sin consumos ni pérdidas, la producción en barras es la medida en bornes.
example : produccionEnBarrasDeCentral 1000 0 0 = 1000 := by decide

-- [L15/2012 4.2] Los consumos mayores que la medida no generan producción negativa.
example : produccionEnBarrasDeCentral 100 200 0 = 0 := by decide

-- [L15/2012 4.1] Producir e incorporar energía está sujeto.
example : SujetaAlIVPEE 1 true = true := by decide

-- [L15/2012 4.1] Producir cero no está sujeto aunque se incorpore al sistema.
example : SujetaAlIVPEE 0 true = false := by decide

-- [L15/2012 4.1] Producir sin incorporar al sistema no está sujeto.
example : SujetaAlIVPEE 1000 false = false := by decide

-- [L15/2012 6.1] En operaciones vinculadas la retribución computable es la de mercado si es mayor.
example : retribucionComputable true (euros 100) (euros 200) = euros 200 := by decide

-- [L15/2012 6.1] Si la pactada es mayor que la de mercado, se computa la pactada.
example : retribucionComputable true (euros 300) (euros 200) = euros 300 := by decide

-- [L15/2012 6.1] Entre no vinculadas se computa la pactada, sea cual sea el valor de mercado.
example : retribucionComputable false (euros 100) (euros 200) = euros 100 := by decide

-- [L15/2012 7.1] Sin cese el periodo impositivo es el año natural, bisiesto incluido.
example : diasDelPeriodoImpositivoDelIVPEE 366 false 0 = 366 := by decide

-- [L15/2012 7.1] Con cese, el periodo termina el día del cese.
example : diasDelPeriodoImpositivoDelIVPEE 365 true 100 = 100 := by decide

-- [L15/2012 7.2] Sin cese el devengo es el último día del año natural.
example : diaDeDevengoDelIVPEE 365 false 0 = 365 := by decide

-- [L15/2012 7.2] Con cese el devengo es el día del cese.
example : diaDeDevengoDelIVPEE 365 true 100 = 100 := by decide

/-- [L15/2012 10.3] El umbral de 500.000 euros no prorratea los pagos fraccionados: quien ingresa
justo 500.000 euros presenta uno y quien ingresa un céntimo más presenta cuatro. Es un escalón en el
número de entregas, no en la cuota.
Caso: dos instalaciones con 500.000 y 500.001 euros de valor de producción el año anterior.
Fuente: [L15/2012 10.3], que exige los cuatro pagos cuando el valor «supere» 500.000 euros. -/
theorem el_umbral_de_los_pagos_fraccionados_cuadruplica_las_entregas :
    pagosFraccionadosExigibles (euros 500000) = [11] ∧
      pagosFraccionadosExigibles (euros 500001) = [5, 9, 11, 2] := by
  decide

/-- [L15/2012 10.1] El devengo del último día del año natural —el del art. 7.2 para quien no cesa—
obliga a autoliquidar en el noviembre del año siguiente, porque ese noviembre es posterior al
devengo.
Caso: una instalación con el periodo impositivo de todo 2026 autoliquida en noviembre de 2027.
Fuente: [L15/2012 10.1] y [L15/2012 7.2]. -/
theorem el_devengo_de_diciembre_traslada_la_autoliquidacion (anio : Nat) :
    anioDeLaAutoliquidacionDelIVPEE anio 12 = anio + 1 := by
  unfold anioDeLaAutoliquidacionDelIVPEE mesDeLaAutoliquidacionDelIVPEE
  rfl

/-- [L15/2012 4.1] Sin producción no hay sujeción, se incorpore o no la energía al sistema: la
sujeción exige producción positiva e incorporación.
Caso: una instalación parada que vierte cero megavatios-hora a la red.
Fuente: [L15/2012 4.1]. -/
theorem la_produccion_cero_no_esta_sujeta (incorporada : Bool) :
    SujetaAlIVPEE 0 incorporada = false := by
  cases incorporada <;> rfl

end LeyEspanola.Pruebas.AdversarialesMedioambientales
