import LeyEspanola.FinanciacionCCAA.ConvenioNavarra

/-!
# Pruebas adversariales del Convenio Económico con Navarra

Casos límite y propiedades de seguridad de `LeyEspanola/FinanciacionCCAA/ConvenioNavarra.lean`
(Ley 28/1990, de 26 de diciembre, `BOE-A-1990-31117`), escrito contra el texto del Convenio y no
contra los `example` del módulo probado:

* el **umbral de doce millones de euros** de los arts. 19.1, 19.2, 33.1, 33.2 y la actualización
  quinquenal de la DA2;
* el **volumen de operaciones**: inicio de la actividad (art. 19.3), ejercicio de menos de un año
  (art. 19.4), qué operaciones computan y con qué se mide (arts. 19.5, 20, 33.3 y 33.5);
* la **regla de cierre estatal**: lo que no cae en el art. 19.1 ni en el art. 19.2 corresponde al
  Estado;
* la **aportación económica** del quinquenio 2020-2024 (arts. 52 a 63): índice, aportación íntegra,
  compensaciones, líquida, actualización, traspasos, plazos y liquidación definitiva;
* los **ajustes de la recaudación** del IVA y de los impuestos especiales (arts. 64 a 66) y su
  revisión quinquenal.

## Criterio de las fronteras

Se busca el par mínimo: el caso que queda justo dentro y el que queda justo fuera.

* El art. 19.1.a) dice «no hubiere excedido» y el 19.2 «hubiere excedido», de modo que **doce
  millones exactos se quedan del lado de Navarra** y basta un céntimo más para cambiar el régimen.
  El art. 19.4 solo eleva al año el ejercicio «de duración inferior al año», de modo que el ejercicio
  completo no se eleva y su volumen es el realizado.
* El art. 18.2 habla del «75 por ciento o más» de las operaciones, así que **el 75 por ciento exacto
  cuenta**: la entidad que realiza en el otro territorio justo el 75 por ciento no se queda en la
  normativa de su domicilio.
* El art. 24.1 considera significativa «la alteración de 15 o más puntos porcentuales», que en
  centésimas de punto son 1.500: la variación de exactamente 15 puntos ya lo es.
* El art. 66.2 manda ajustar cuando las recaudaciones difieren «significativamente» de sus índices
  de capacidad recaudatoria, «permitiendo, en todo caso, un margen diferencial». El modelo lee que
  el ajuste procede solo cuando la desviación supera el margen —el margen exacto no ajusta— y el
  bloque 7 prueba las dos orillas de esa lectura.

## Aritmética del ajuste

Las expresiones del art. 65 se evalúan en enteros con signo y el cociente se toma una sola vez, al
final. En Lean la división de `Int` es euclídea —redondea hacia abajo—, no truncamiento hacia cero,
de modo que un ajuste negativo se lleva un céntimo más de lo que daría el truncamiento. El bloque 7
prueba esa asimetría: `+1 / 10 000 = 0` pero `−1 / 10 000 = −1`.

## Cobertura

Ciento veintidós comprobaciones `example … := by decide` y veintisiete teoremas, repartidos en
siete bloques. Los importes van en céntimos (`euros n` = `n * 100`), los índices de imputación y de
actualización en puntos básicos (10.000 = 100 %) y las proporciones de tributación conjunta en
centésimas de punto (10.000 = 100 %), como en `LeyEspanola.FinanciacionCCAA.Tipos`.

## Lo que las pruebas dejan a la vista

Las comprobaciones de arriba señalan tres decisiones del módulo probado que el Convenio no fija y que
aquí se dejan como están, sin corregirlas:

* La división de `Int` del art. 65 es euclídea, no truncamiento hacia cero: un ajuste negativo de
  menos de un céntimo se lleva un céntimo entero, mientras que el mismo ajuste en positivo no suma
  nada. El redondeo separa las dos orillas del ajuste en un céntimo.
* `indiceDeActualizacion` devuelve 10.000 puntos básicos —el 100 por 100, sin actualización— cuando la
  recaudación del año base es cero. Es la salida que evita dividir por cero; el art. 60.1 no prevé el
  caso.
* `proporcionEnCentesimas` redondea cada proporción por separado, de modo que las dos proporciones del
  mismo total pueden sumar 10.001 centésimas. El reparto del art. 22.1.ª no se resiente porque la
  parte del Estado se toma como resto de la cuota, pero quien compare las dos proporciones redondeadas
  encontrará ese céntimo de diferencia.
-/

namespace LeyEspanola.Pruebas.AdversarialesNavarra

open LeyEspanola.FinanciacionCCAA
open LeyEspanola.FinanciacionCCAA.ConvenioNavarra

/-! ## 0. Sujetos de prueba

Se nombran los sujetos que se repiten para que cada caso se lea por su descripción y no por su
registro. -/

/-- Entidad con el domicilio fiscal indicado que opera en los dos territorios con ese volumen de
operaciones del ejercicio anterior. -/
def enLosDosTerritorios (domicilio : Territorio) (volumenDelEjercicioAnterior : Centimos) :
    SujetoPorVolumenDeOperaciones :=
  { domicilio := domicilio, operaEnNavarra := true, operaEnComun := true,
    volumenDelEjercicioAnterior := volumenDelEjercicioAnterior }

/-- Entidad con el domicilio fiscal indicado que solo opera en Navarra. -/
def soloEnNavarra (domicilio : Territorio) (volumenDelEjercicioAnterior : Centimos) :
    SujetoPorVolumenDeOperaciones :=
  { domicilio := domicilio, operaEnNavarra := true, operaEnComun := false,
    volumenDelEjercicioAnterior := volumenDelEjercicioAnterior }

/-- Entidad con el domicilio fiscal indicado que solo opera en territorio común. -/
def soloEnComun (domicilio : Territorio) (volumenDelEjercicioAnterior : Centimos) :
    SujetoPorVolumenDeOperaciones :=
  { domicilio := domicilio, operaEnNavarra := false, operaEnComun := true,
    volumenDelEjercicioAnterior := volumenDelEjercicioAnterior }

/-- Entidad que no realiza operaciones en ninguno de los dos territorios: el caso del art. 33.13
para el IVA y el del sujeto que inicia la actividad sin haber comenzado a entregar bienes. -/
def sinOperaciones (domicilio : Territorio) : SujetoPorVolumenDeOperaciones :=
  { domicilio := domicilio, operaEnNavarra := false, operaEnComun := false }

/-! ## 1. El umbral de doce millones de euros (arts. 19.1, 19.2 y DA2) -/

/-- El umbral está en céntimos: doce millones de euros son mil doscientos millones de céntimos. -/
example : umbralDeVolumenDeOperaciones = 1200000000 := by
  decide

/-- `euros` y el umbral coinciden, de modo que las dos formas de escribirlo son la misma cifra. -/
example : euros 12000000 = umbralDeVolumenDeOperaciones := by
  decide

/-- [CEN 19.1.a] «No hubiere excedido»: con doce millones exactos no se supera el umbral. -/
example : superaElUmbral (enLosDosTerritorios .navarra umbralDeVolumenDeOperaciones) = false := by
  decide

/-- [CEN 19.1.a] Un céntimo por debajo del umbral tampoco. -/
example :
    superaElUmbral (enLosDosTerritorios .navarra (umbralDeVolumenDeOperaciones - 1)) = false := by
  decide

/-- [CEN 19.2] «Hubiere excedido»: un céntimo por encima ya lo supera. -/
example :
    superaElUmbral (enLosDosTerritorios .navarra (umbralDeVolumenDeOperaciones + 1)) = true := by
  decide

/-- El umbral es el mismo operando en un solo territorio: el art. 19.1.b) mide lo mismo. -/
example : superaElUmbral (soloEnNavarra .comun umbralDeVolumenDeOperaciones) = false := by
  decide

/-- Con el volumen a cero —sujeto sin operaciones— el umbral no se supera. -/
example : superaElUmbral (sinOperaciones .navarra) = false := by
  decide

/-- [CEN DA2] La cifra se actualiza, al menos, cada cinco años. -/
example : aniosEntreActualizacionesDelUmbral = 5 := by
  decide

/-- [CEN 59.1] El método de la aportación se aplica también cada cinco años. -/
example : aniosDelQuinquenio = 5 := by
  decide

/-- Las dos periodicidades coinciden: la DA2 y el art. 59.1 no se desfasan. -/
example : aniosEntreActualizacionesDelUmbral = aniosDelQuinquenio := by
  decide

/-- [CEN 19.1.a] «No hubiere excedido» es estricto: el umbral no se supera con la cifra exacta. -/
theorem el_umbral_no_se_alcanza_con_doce_millones_exactos (s : SujetoPorVolumenDeOperaciones)
    (h : s.volumenDelEjercicioAnterior = umbralDeVolumenDeOperaciones) :
    superaElUmbral s = false := by
  unfold superaElUmbral
  rw [h]
  simp

/-- [CEN 19.2] «Hubiere excedido»: un céntimo más basta para superar el umbral, con cualquier
domicilio y en cualquier territorio. -/
theorem un_centimo_mas_supera_el_umbral (s : SujetoPorVolumenDeOperaciones)
    (h : s.volumenDelEjercicioAnterior = umbralDeVolumenDeOperaciones + 1) :
    superaElUmbral s = true := by
  unfold superaElUmbral
  rw [h]
  simp

/-- [CEN 19.1] El umbral solo mira el volumen del ejercicio anterior: dos sujetos con el mismo
volumen lo superan o no lo superan igual, aunque tributen en territorios distintos. -/
theorem el_umbral_no_atiende_al_territorio (s t : SujetoPorVolumenDeOperaciones)
    (h : s.volumenDelEjercicioAnterior = t.volumenDelEjercicioAnterior) :
    superaElUmbral s = superaElUmbral t := by
  simp [superaElUmbral, h]

/-! ## 2. El volumen de operaciones (arts. 19.3, 19.4, 19.5, 20, 33.3 y 33.5) -/

/-- [CEN 19.3] En el inicio de la actividad, mientras no se conoce el volumen real, manda la
estimación del sujeto pasivo. -/
example :
    volumenParaElUmbralEnElInicioDeLaActividad false (euros 100) (euros 12000001) =
      euros 12000001 := by
  decide

/-- [CEN 19.3] Conocido el volumen del ejercicio inicial, la estimación deja de contar. -/
example :
    volumenParaElUmbralEnElInicioDeLaActividad true (euros 12000000) (euros 12000001) =
      euros 12000000 := by
  decide

/-- [CEN 19.4] El ejercicio que dura el año entero no se eleva: el volumen realizado es el volumen.
-/
example : volumenElevadoAlAnio (euros 6000000) 365 = euros 6000000 := by
  decide

/-- [CEN 19.4] Sin días de ejercicio no hay elevación que aplicar. -/
example : volumenElevadoAlAnio (euros 6000000) 0 = euros 6000000 := by
  decide

/-- [CEN 19.4] Un ejercicio de un día eleva el volumen por 365. -/
example : volumenElevadoAlAnio (euros 100) 1 = 3650000 := by
  decide

/-- [CEN 19.4] Medio año de 183 días con seis millones de euros eleva a 11.967.213,11 €: por debajo
del umbral. -/
example : volumenElevadoAlAnio (euros 6000000) 183 = 1196721311 := by
  decide

/-- [CEN 19.4] El mismo volumen con un día menos de ejercicio —182 días— se eleva a 12.032.967,03 €:
por encima del umbral. Un solo día separa los dos regímenes. -/
example : volumenElevadoAlAnio (euros 6000000) 182 = 1203296703 := by
  decide

/-- La frontera exacta de la elevación al año con 182 días de ejercicio: un céntimo de volumen más
cambia el lado del umbral. -/
example : volumenElevadoAlAnio 598356164 182 = 1199999999 := by
  decide

/-- El mismo cálculo un céntimo por encima del anterior ya pasa de doce millones. -/
example : volumenElevadoAlAnio 598356165 182 = 1200000001 := by
  decide

/-- [CEN 19.4] Con 183 días los seis millones de euros no superan el umbral. -/
example : superaElUmbral
    { volumenDelEjercicioAnterior := volumenElevadoAlAnio (euros 6000000) 183 } = false := by
  decide

/-- [CEN 19.4] Con 182 días sí lo superan: el ejercicio corto no se mide por lo realizado sino por
lo elevado al año. -/
example : superaElUmbral
    { volumenDelEjercicioAnterior := volumenElevadoAlAnio (euros 6000000) 182 } = true := by
  decide

/-- [CEN 19.5] [CEN 33.3] El volumen se mide sin el IVA repercutido: once millones novecientos mil
euros de contraprestaciones no superan el umbral aunque el IVA las lleve por encima de doce. -/
example : superaElUmbral ({ volumenDelEjercicioAnterior := euros 11900000 } :
    SujetoPorVolumenDeOperaciones) = false := by
  decide

/-- [CEN 20] Computa como operación lo que la legislación del IVA define como entrega de bienes o
prestación de servicios. -/
example : computaComoOperacion true = true := by
  decide

/-- [CEN 20] Lo que no es entrega ni prestación no computa. -/
example : computaComoOperacion false = false := by
  decide

/-- [CEN 19.4] Cuanto más corto es el ejercicio, mayor es el volumen elevado al año: la elevación no
puede dejar pasar un ejercicio corto con más operaciones de las que el umbral tolera a un año. -/
theorem un_ejercicio_mas_corto_eleva_mas (volumen dias1 dias2 : Nat) (hpos : 0 < dias1)
    (h : dias1 ≤ dias2) :
    volumenElevadoAlAnio volumen dias2 ≤ volumenElevadoAlAnio volumen dias1 := by
  unfold volumenElevadoAlAnio
  rw [ite_eq_right (by omega : ¬(dias2 = 0)), ite_eq_right (by omega : ¬(dias1 = 0))]
  exact Nat.div_le_div_left h hpos

/-- [CEN 19.4] Un solo día de diferencia —182 frente a 183— deja los seis millones de euros a uno y
otro lado del umbral: la elevación al año no es un adorno del cálculo. -/
theorem un_dia_decide_el_lado_del_umbral :
    volumenElevadoAlAnio (euros 6000000) 183 < umbralDeVolumenDeOperaciones ∧
      umbralDeVolumenDeOperaciones < volumenElevadoAlAnio (euros 6000000) 182 := by
  decide

/-- [CEN 19.3] En el inicio de la actividad la estimación del sujeto pasivo decide el régimen: con
doce millones estimados no hay tributación conjunta y con doce millones y un céntimo sí. -/
theorem en_el_inicio_la_estimacion_decide_el_regimen :
    regimenDeExaccion
        { enLosDosTerritorios .comun 0 with
          volumenDelEjercicioAnterior :=
            volumenParaElUmbralEnElInicioDeLaActividad false 0 umbralDeVolumenDeOperaciones } =
        .exclusivaEstado ∧
      regimenDeExaccion
        { enLosDosTerritorios .comun 0 with
          volumenDelEjercicioAnterior :=
            volumenParaElUmbralEnElInicioDeLaActividad false 0
              (umbralDeVolumenDeOperaciones + 1) } =
        .conjunta := by
  decide

/-! ## 3. El régimen de exacción y la regla de cierre estatal (arts. 19.1 y 19.2) -/

/-- [CEN 19.1.a] Domicilio en Navarra y volumen por debajo del umbral: tributación exclusiva a
Navarra aunque se opere en los dos territorios. -/
example : regimenDeExaccion (enLosDosTerritorios .navarra (euros 11999999)) = .exclusivaNavarra := by
  decide

/-- [CEN 19.1.a] Domicilio en Navarra con doce millones exactos: sigue siendo exclusiva de Navarra. -/
example : regimenDeExaccion (enLosDosTerritorios .navarra umbralDeVolumenDeOperaciones) =
    .exclusivaNavarra := by
  decide

/-- [CEN 19.2] Domicilio en Navarra y un céntimo por encima del umbral operando en los dos
territorios: el domicilio ya no basta y la tributación pasa a ser conjunta. -/
example : regimenDeExaccion (enLosDosTerritorios .navarra (umbralDeVolumenDeOperaciones + 1)) =
    .conjunta := by
  decide

/-- [CEN 19.1.a] [CEN 19.2] Domicilio en territorio común con doce millones exactos operando en los
dos territorios: no es letra a) —no está domiciliado en Navarra—, no es letra b) —no opera solo en
Navarra— y no llega al apartado 2. Cierra el Estado. -/
example : regimenDeExaccion (enLosDosTerritorios .comun umbralDeVolumenDeOperaciones) =
    .exclusivaEstado := by
  decide

/-- [CEN 19.2] El mismo sujeto un céntimo por encima del umbral tributa conjuntamente. -/
example : regimenDeExaccion (enLosDosTerritorios .comun (umbralDeVolumenDeOperaciones + 1)) =
    .conjunta := by
  decide

/-- [CEN 19.1.b] Operar solo en Navarra por encima del umbral da tributación exclusiva a Navarra
aunque el domicilio fiscal esté en territorio común. -/
example : regimenDeExaccion (soloEnNavarra .comun (umbralDeVolumenDeOperaciones + 1)) =
    .exclusivaNavarra := by
  decide

/-- [CEN 19.1.b] El umbral de la letra b) es el mismo: con doce millones exactos operando solo en
Navarra desde territorio común no hay operación exclusiva que valga y cierra el Estado. -/
example : regimenDeExaccion (soloEnNavarra .comun umbralDeVolumenDeOperaciones) =
    .exclusivaEstado := by
  decide

/-- [CEN 19.1.a] Operar solo en territorio común por debajo del umbral con domicilio en Navarra da
tributación exclusiva a Navarra: la letra a) atiende al domicilio, no a dónde se opera. -/
example : regimenDeExaccion (soloEnComun .navarra umbralDeVolumenDeOperaciones) =
    .exclusivaNavarra := by
  decide

/-- [CEN 19.1] El mismo sujeto por encima del umbral no cae en ninguna de las dos letras ni en el
apartado 2: cierra el Estado, aunque tenga el domicilio fiscal en Navarra. -/
example : regimenDeExaccion (soloEnComun .navarra (umbralDeVolumenDeOperaciones + 1)) =
    .exclusivaEstado := by
  decide

/-- [CEN 19.1] Un sujeto sin operaciones con domicilio en Navarra tributa solo a Navarra. -/
example : regimenDeExaccion (sinOperaciones .navarra) = .exclusivaNavarra := by
  decide

/-- [CEN 19.1] Un sujeto sin operaciones con domicilio en territorio común tributa solo al Estado. -/
example : regimenDeExaccion (sinOperaciones .comun) = .exclusivaEstado := by
  decide

/-- [CEN 19.2] «Cualquiera que sea el domicilio fiscal»: los dos sujetos con volumen por encima del
umbral que operan en los dos territorios tributan conjuntamente, cambie el domicilio. -/
theorem la_tributacion_conjunta_no_mira_el_domicilio :
    regimenDeExaccion (enLosDosTerritorios .navarra (umbralDeVolumenDeOperaciones + 1)) =
        .conjunta ∧
      regimenDeExaccion (enLosDosTerritorios .comun (umbralDeVolumenDeOperaciones + 1)) =
        .conjunta := by
  decide

/-- [CEN 19.2] [CEN 27.3] Formar parte de un grupo fiscal no cambia el reparto por volumen: la
entidad del grupo que opera en los dos territorios y supera el umbral sigue tributando conjuntamente.
-/
example : regimenDeExaccion
    { enLosDosTerritorios .comun (umbralDeVolumenDeOperaciones + 1) with
      esParteDeUnGrupoFiscal := true } = .conjunta := by
  decide

/-- [CEN 19.1.a] Por debajo del umbral el domicilio fiscal sí decide: doce millones exactos con
domicilio en Navarra dan Navarra y con domicilio en territorio común dan Estado. -/
theorem el_domicilio_decide_solo_por_debajo_del_umbral :
    regimenDeExaccion (enLosDosTerritorios .navarra umbralDeVolumenDeOperaciones) =
        .exclusivaNavarra ∧
      regimenDeExaccion (enLosDosTerritorios .comun umbralDeVolumenDeOperaciones) =
        .exclusivaEstado := by
  decide

/-- [CEN 19.1] La regla de cierre: la exacción que no es de Navarra ni conjunta es del Estado. El
modelo no deja supuestos sin Administración competente. -/
theorem el_estado_exacciona_lo_que_no_es_de_navarra_ni_conjunto (s : SujetoPorVolumenDeOperaciones)
    (hnavarra : regimenDeExaccion s ≠ .exclusivaNavarra) (hconjunta : regimenDeExaccion s ≠ .conjunta) :
    regimenDeExaccion s = .exclusivaEstado := by
  cases h : regimenDeExaccion s <;> simp_all

/-- [CEN 19.1] [CEN 19.2] El régimen es siempre uno de los tres: no hay exacción sin atribuir ni
atribución parcial fuera del art. 19.2. -/
theorem todo_sujeto_tiene_regimen (s : SujetoPorVolumenDeOperaciones) :
    regimenDeExaccion s = .exclusivaNavarra ∨ regimenDeExaccion s = .conjunta ∨
      regimenDeExaccion s = .exclusivaEstado := by
  cases regimenDeExaccion s <;> simp

/-- [CEN 19.2] La tributación conjunta exige operar en los dos territorios: quien opera en uno solo
nunca reparte la exacción. -/
theorem la_conjunta_exige_operar_en_los_dos_territorios (s : SujetoPorVolumenDeOperaciones)
    (h : regimenDeExaccion s = .conjunta) : operaEnAmbos s = true := by
  revert h
  unfold regimenDeExaccion operaEnAmbos operaSoloEnNavarra
  cases s.domicilio <;> cases s.operaEnNavarra <;> cases s.operaEnComun <;>
    cases hsup : superaElUmbral s <;> simp_all

/-- [CEN 19.2] La tributación conjunta exige superar el umbral: por debajo de doce millones no hay
reparto posible. -/
theorem la_conjunta_exige_superar_el_umbral (s : SujetoPorVolumenDeOperaciones)
    (h : regimenDeExaccion s = .conjunta) : superaElUmbral s = true := by
  by_cases hsup : superaElUmbral s = true
  · exact hsup
  · exfalso
    have hf : superaElUmbral s = false := by simpa using hsup
    revert h
    unfold regimenDeExaccion operaEnAmbos operaSoloEnNavarra
    simp only [hf, Bool.not_false]
    cases s.domicilio <;> cases s.operaEnNavarra <;> cases s.operaEnComun <;> simp_all

/-- [CEN 19.1] Sin superar el umbral, con domicilio fiscal en territorio común y sin operar
exclusivamente en Navarra, la exacción cierra en el Estado: no hay letra del art. 19.1 que la
atribuya a Navarra ni apartado 2 que la reparta. -/
theorem bajo_el_umbral_y_domicilio_comun_no_hay_conjunta (s : SujetoPorVolumenDeOperaciones)
    (hbajo : superaElUmbral s = false) (hd : s.domicilio = .comun) (hsolo : operaSoloEnNavarra s = false) :
    regimenDeExaccion s = .exclusivaEstado := by
  simp [regimenDeExaccion, hbajo, hd, hsolo]

/-- [CEN 19.1.b] Por debajo del umbral, operar solo en Navarra no basta: la letra b) exige exceder
de doce millones, y sin ese exceso el sujeto domiciliado en territorio común queda en el Estado. -/
theorem operar_solo_en_navarra_sin_umbral_no_atrae_el_impuesto :
    regimenDeExaccion (soloEnNavarra .comun umbralDeVolumenDeOperaciones) = .exclusivaEstado ∧
      regimenDeExaccion (soloEnNavarra .navarra umbralDeVolumenDeOperaciones) =
        .exclusivaNavarra := by
  decide

/-! ## 4. La proporción del art. 19.2 y el 75 por ciento de los arts. 18.2 y 23 -/

/-- [CEN 19.2] [CEN 33.2] La proporción se redondea a dos decimales: un tercio es el 33,33 %, no el
33,3333 %. -/
example : proporcionEnCentesimas 1 3 = 3333 := by
  decide

/-- [CEN 19.2] Dos tercios dan el 66,67 %. -/
example : proporcionEnCentesimas 2 3 = 6667 := by
  decide

/-- [CEN 19.2] Un sexto da el 16,67 %. -/
example : proporcionEnCentesimas 1 6 = 1667 := by
  decide

/-- [CEN 19.2] Cinco sextos dan el 83,33 %. -/
example : proporcionEnCentesimas 5 6 = 8333 := by
  decide

/-- [CEN 19.2] Un octavo da el 12,50 % exacto, sin redondeo que aplicar. -/
example : proporcionEnCentesimas 1 8 = 1250 := by
  decide

/-- [CEN 19.2] Siete octavos dan el 87,50 %. -/
example : proporcionEnCentesimas 7 8 = 8750 := by
  decide

/-- [CEN 19.2] Con un total de cero la proporción no está definida y el modelo devuelve cero. -/
example : proporcionEnCentesimas 5 0 = 0 := by
  decide

/-- [CEN 19.2] Doce millones de euros con uno en territorio común dejan a Navarra el 91,67 %. -/
example : proporcionParaNavarra
    { enLosDosTerritorios .navarra (euros 12000000) with
      operacionesRealizadasEnComun := euros 1000000 } = 9167 := by
  decide

/-- [CEN 19.2] La proporción del territorio común, calculada aparte, da el 8,33 %: las dos suman el
cien por cien. -/
example : proporcionEnCentesimas (euros 1000000) (euros 12000000) = 833 := by
  decide

/-- [CEN 19.2] La proporción de Navarra no reparte el volumen cuando el total es cero. -/
example : proporcionParaNavarra (enLosDosTerritorios .navarra 0) = 0 := by
  decide

/-- [CEN 22.1.ª] [CEN 34.1] El 91,67 % de una cuota de cien mil euros son 91.670 € para Navarra. -/
example : parteDeLaCuotaParaNavarra (euros 100000) 9167 = 9167000 := by
  decide

/-- [CEN 22.1.ª] El resto de la cuota es del Estado: la imputación no deja residuo. -/
example : parteDeLaCuotaParaElEstado (euros 100000) 9167 = 833000 := by
  decide

/-- [CEN 18.2] Sin operaciones en territorio común no se alcanza el 75 por ciento de nada. -/
example : hizoEl75PorCientoEnComun (enLosDosTerritorios .navarra (euros 10000000)) = false := by
  decide

/-- [CEN 18.2] Un céntimo por debajo del 75 por ciento sobre diez millones de euros tampoco. -/
example : hizoEl75PorCientoEnComun
    { enLosDosTerritorios .navarra (euros 10000000) with
      operacionesRealizadasEnComun := euros 7499999 } = false := by
  decide

/-- [CEN 18.2] Justo el 75 por 100 de diez millones de euros son 7.500.000 €, y con ellos se alcanza
el umbral de la norma. -/
example : hizoEl75PorCientoEnComun
    { enLosDosTerritorios .navarra (euros 10000000) with
      operacionesRealizadasEnComun := euros 7500000 } = true := by
  decide

/-- [CEN 18.2] Y al revés: siete millones y medio en Navarra sobre diez son justo el 75 por ciento, de
modo que la entidad domiciliada en territorio común con ese reparto accede a la normativa foral. -/
example : hizoEl75PorCientoEnNavarra
    { enLosDosTerritorios .navarra (euros 10000000) with
      operacionesRealizadasEnComun := euros 2500000 } = true := by
  decide

/-- [CEN 24.1] Una variación de exactamente 15 puntos es significativa. -/
example : variacionSignificativa 5000 6500 = true := by
  decide

/-- [CEN 24.1] Una variación de 14,99 puntos no lo es. -/
example : variacionSignificativa 5000 6499 = false := by
  decide

/-- [CEN 24.1] La variación se mide en valor absoluto: bajar 15 puntos también es significativo. -/
example : variacionSignificativa 6500 5000 = true := by
  decide

/-- [CEN 19.2] Dos proporciones redondeadas por separado pueden pasar del cien por cien: un treinta y
dos avos de punto da 313 centésimas y los treinta y un treinta y dos avos restantes dan 9.688, que
suman 10.001. -/
theorem las_dos_proporciones_pueden_pasar_del_cien_por_cien :
    proporcionEnCentesimas 1 32 + proporcionEnCentesimas 31 32 = 10001 := by
  decide

/-- [CEN 19.2] Pero en el reparto del art. 22.1.ª no se pierde ni se gana nada: la parte de Navarra y
la del Estado suman la cuota aunque la proporción esté redondeada. -/
theorem las_dos_partes_suman_la_cuota_de_un_caso_redondeado :
    parteDeLaCuotaParaNavarra (euros 100000) 9167 +
        parteDeLaCuotaParaElEstado (euros 100000) 9167 = euros 100000 := by
  decide

/-- [CEN 18.2] Alcanzar el 75 por ciento del otro territorio no exige superarlo: la norma dice «el 75
por ciento o más» y el modelo lo cumple con la igualdad. -/
theorem el_setenta_y_cinco_por_ciento_incluye_la_igualdad (s : SujetoPorVolumenDeOperaciones)
    (h : 100 * s.operacionesRealizadasEnComun = 75 * s.volumenDelEjercicioAnterior) :
    hizoEl75PorCientoEnComun s = true := by
  unfold hizoEl75PorCientoEnComun
  simp [h]

/-- [CEN 18.2] [CEN 23] La salvedad del grupo fiscal vale para la normativa aplicable, pero no para
la inspección: la misma entidad queda bajo normativa común y con inspección navarra. -/
theorem el_grupo_fiscal_separa_normativa_e_inspeccion :
    normativaAplicable
        { enLosDosTerritorios .comun (euros 100000000) with
          operacionesRealizadasEnComun := euros 20000000, esParteDeUnGrupoFiscal := true } =
        .deTerritorioComun ∧
      administracionInspectora
        { enLosDosTerritorios .comun (euros 100000000) with
          operacionesRealizadasEnComun := euros 20000000, esParteDeUnGrupoFiscal := true } = .navarra := by
  decide

/-! ## 5. El Impuesto sobre el Valor Añadido (arts. 32 a 34) -/

/-- [CEN 32] El IVA se exacciona con la normativa del Estado: no hay normativa foral propia. -/
example : normativaAplicableDelIva = .deTerritorioComun := by
  decide

/-- [CEN 33.1] [CEN 33.2] El IVA tiene el mismo régimen que el Impuesto sobre Sociedades: con doce
millones exactos y operaciones en los dos territorios cierra el Estado. -/
example : regimenDeExaccionDelIva (enLosDosTerritorios .comun umbralDeVolumenDeOperaciones) =
    .exclusivaEstado := by
  decide

/-- [CEN 33.2] Un céntimo más y el IVA tributa conjuntamente, igual que el Impuesto sobre
Sociedades. -/
example : regimenDeExaccionDelIva (enLosDosTerritorios .comun (umbralDeVolumenDeOperaciones + 1)) =
    .conjunta := by
  decide

/-- [CEN 33.4] La elevación al año del art. 19.4 sirve igual para el umbral del IVA. -/
example : regimenDeExaccionDelIva
    { enLosDosTerritorios .navarra 0 with
      volumenDelEjercicioAnterior := volumenElevadoAlAnio (euros 6000000) 182 } = .conjunta := by
  decide

/-- [CEN 33.13] El sujeto que no realiza operaciones tributa a Navarra si tiene allí su domicilio
fiscal. -/
example : exaccionDelIvaSinOperaciones .navarra = .administracionDeNavarra := by
  decide

/-- [CEN 33.13] Y al Estado si lo tiene en territorio común. -/
example : exaccionDelIvaSinOperaciones .comun = .administracionDelEstado := by
  decide

/-- [CEN 33.7.d] La matriculación manda para los medios de transporte nuevos de particulares. -/
example : exaccionDeLaAdquisicionIntracomunitaria
    { sonMediosDeTransporteNuevosDeParticulares := true, seMatriculaEnNavarra := true } =
      .administracionDeNavarra := by
  decide

/-- [CEN 33.7] La regla de los medios de transporte nuevos es la primera que se aplica: un sujeto
que tributa exclusivamente a Navarra pero matricula el vehículo en territorio común deja la
adquisición en el Estado. -/
example : exaccionDeLaAdquisicionIntracomunitaria
    { elSujetoTributaSoloANavarra := true, sonMediosDeTransporteNuevosDeParticulares := true,
      seMatriculaEnNavarra := false } = .administracionDelEstado := by
  decide

/-- [CEN 33.7.b] Quien tributa a las dos Administraciones reparte la adquisición en proporción. -/
example : exaccionDeLaAdquisicionIntracomunitaria { elSujetoTributaAAmbas := true } =
    .deAmbasEnProporcion := by
  decide

/-- [CEN 33.8] En el régimen simplificado y en el de recargo de equivalencia exacciona la
Administración del domicilio fiscal. -/
example : exaccionDeLaAdquisicionIntracomunitariaEspecial .comun = .administracionDelEstado := by
  decide

/-- [CEN 33.9 bis] Si el no establecido es sujeto pasivo de la operación, exacciona el Estado. -/
example : exaccionDeLasEntregasDeNoEstablecidos true = .administracionDelEstado := by
  decide

/-- [CEN 33.12] La ventanilla única sigue a la competencia inspectora sobre el establecido. -/
example : exaccionDeLosRegimenesDeVentanillaUnica .navarra = .administracionDeNavarra := by
  decide

/-- [CEN 34.2] En el primer año de actividad la proporción provisional es la que el sujeto fija
según lo que prevé, no la del año precedente. -/
example : proporcionProvisional 1234 2500 true = 2500 := by
  decide

/-- [CEN 34.3] En la última declaración-liquidación del año hay que regularizar. -/
example : procedeRegularizar true = true := by
  decide

/-- [CEN 34.3] En las anteriores no. -/
example : procedeRegularizar false = false := by
  decide

/-- [CEN 33.1] [CEN 33.2] El IVA no tiene un umbral propio: el régimen de exacción del IVA es, para
todo sujeto, el del Impuesto sobre Sociedades. -/
theorem el_iva_no_tiene_umbral_propio (s : SujetoPorVolumenDeOperaciones) :
    regimenDeExaccionDelIva s = regimenDeExaccion s := rfl

/-! ## 6. La aportación económica del quinquenio 2020-2024 (arts. 52 a 63) -/

/-- [CEN 57] El índice del quinquenio 2020-2024 es del 1,60 por 100, en puntos básicos. -/
example : indiceDeImputacionDelQuinquenio2020a2024 = 160 := by
  decide

/-- [CEN 59.1] El quinquenio 2020-2024 tiene cinco años. -/
example : 2024 - 2020 + 1 = aniosDelQuinquenio := by
  decide

/-- [CEN 59.1] El último año del quinquenio es el año base más cuatro. -/
example : 2020 + (aniosDelQuinquenio - 1) = 2024 := by
  decide

/-- [CEN 53] [CEN 55] Con el índice del quinquenio, diez mil millones de euros de cargas no asumidas
dan una aportación íntegra de ciento sesenta millones. -/
example : aportacionIntegra
    { indiceDeImputacion := indiceDeImputacionDelQuinquenio2020a2024,
      cargasNoAsumidas := euros 10000000000 } = euros 160000000 := by
  decide

/-- [CEN 53] El céntimo se trunca: el 1,60 por 100 de un euro es un céntimo, no dos. -/
example : aportacionIntegra { indiceDeImputacion := 160, cargasNoAsumidas := 100 } = 1 := by
  decide

/-- [CEN 56.1] [CEN 56.2] Con el índice del quinquenio, ochocientos millones de euros de conceptos
compensables (500 de tributos no convenidos, 100 de ingresos no tributarios y 200 de déficit) dan
12,8 millones de compensaciones imputables. -/
example : compensacionesImputables
    { indiceDeImputacion := indiceDeImputacionDelQuinquenio2020a2024,
      tributosNoConvenidos := euros 500000000,
      ingresosDeNaturalezaNoTributaria := euros 100000000,
      deficitPresupuestario := euros 200000000 } = euros 12800000 := by
  decide

/-- [CEN 58] La aportación líquida del año base: 160 millones de íntegra menos 12,8 de compensaciones
dan 147,2 millones. -/
example : aportacionLiquida
    { indiceDeImputacion := indiceDeImputacionDelQuinquenio2020a2024,
      cargasNoAsumidas := euros 10000000000, tributosNoConvenidos := euros 500000000,
      ingresosDeNaturalezaNoTributaria := euros 100000000,
      deficitPresupuestario := euros 200000000 } = euros 147200000 := by
  decide

/-- [CEN 56] [CEN 58] Si las compensaciones cubren la aportación íntegra no hay nada que ingresar:
mil euros de cargas frente a diez millones de tributos no convenidos dejan la aportación líquida en
cero, no en negativo. -/
example : aportacionLiquida
    { indiceDeImputacion := 160, cargasNoAsumidas := euros 1000,
      tributosNoConvenidos := euros 10000000 } = 0 := by
  decide

/-- [CEN 57] Un índice nulo no deja aportación: sin participación en las cargas no hay ingreso. -/
example : aportacionIntegra { indiceDeImputacion := 0, cargasNoAsumidas := euros 10000000000 } = 0 := by
  decide

/-- [CEN 59.2] El año base no se actualiza contra sí mismo: se repite. -/
example : aportacionLiquidaDelAnio (euros 147200000) 10000 = euros 147200000 := by
  decide

/-- [CEN 59.2] [CEN 60.1] Un año en que la recaudación crece un 3 por 100 (índice 10.300) lleva la
aportación de 160 a 164,8 millones de euros. -/
example : aportacionLiquidaDelAnio (euros 160000000) (indiceDeActualizacion (euros 103) (euros 100)) =
    euros 164800000 := by
  decide

/-- [CEN 60.1] Una recaudación de 103 sobre una base de 100 da un índice de 10.300 puntos básicos:
el cociente se expresa en puntos básicos, no en porcentaje entero. -/
example : indiceDeActualizacion (euros 103) (euros 100) = 10300 := by
  decide

/-- [CEN 60.1] La recaudación que baja un 20 por 100 deja el índice en 8.000 puntos básicos. -/
example : indiceDeActualizacion (euros 800) (euros 1000) = 8000 := by
  decide

/-- [CEN 60.1] Si no hay recaudación en el año base el modelo fija el índice en el 100 por 100: es
la lectura que evita dividir por cero, no una regla del texto. -/
example : indiceDeActualizacion (euros 1000) 0 = 10000 := by
  decide

/-- [CEN 60.3] La recaudación computable es la certificada por la Intervención General: el año del
devengo no la altera. -/
example : recaudacionLiquidaComputable (euros 1000) (euros 800) = euros 800 := by
  decide

/-- [CEN 61.1] El traspaso de un servicio con efectos desde el 1 de julio reduce la aportación por
medio año de coste: 1.200 € al 1,60 por 100 dan 9,60 €. -/
example : reduccionPorTraspasoDeServicios (euros 1200) 6 160 = 960 := by
  decide

/-- [CEN 61.1] El traspaso con efectos desde el 31 de diciembre no reduce nada. -/
example : reduccionPorTraspasoDeServicios (euros 1200) 0 160 = 0 := by
  decide

/-- [CEN 63.1] La aportación provisional de 164,8 millones se reparte en cuatro plazos de 41,2
millones. -/
example : plazosDelIngreso (euros 164800000) =
    [4120000000, 4120000000, 4120000000, 4120000000] := by
  decide

/-- [CEN 63.1] El resto de la división entre cuatro se ingresa en el plazo de diciembre: 1.000,01 €
dan 250,00 € en marzo, junio y septiembre y 250,01 € en diciembre. -/
example : plazosDelIngreso 100001 = [25000, 25000, 25000, 25001] := by
  decide

/-- [CEN 63.1] Los cuatro plazos suman exactamente la aportación provisional: el céntimo del resto no
se pierde. -/
example : sumaDeImportes (plazosDelIngreso 100001) = 100001 := by
  decide

/-- [CEN 63.1] Con la lectura alternativa —dejar el resto sin ingresar, `restoEnElUltimoPlazo` en
`false`— los cuatro plazos suman un céntimo menos que la aportación. -/
example : sumaDeImportes (plazosDelIngreso 100001 { restoEnElUltimoPlazo := false }) = 100000 := by
  decide

/-- [CEN 63.2] Si no se ha fijado la aportación del ejercicio, el plazo se ingresa con la cuarta
parte de la última conocida. -/
example : importeDelPlazoSiNoSeHaFijadoLaAportacion 100001 = 25000 := by
  decide

/-- [CEN 62.2] La liquidación definitiva se practica en marzo. -/
example : mesDeLaLiquidacionDefinitiva = .marzo := by
  decide

/-- [CEN 62.2] Y en el ejercicio siguiente al liquidado. -/
example : ejercicioDeLaLiquidacionDefinitiva 2021 = 2022 := by
  decide

/-- [CEN 59.4] La aportación del año base y las provisionales van las dos a los presupuestos. -/
example : seIncluyeEnLosPresupuestosDelEjercicio .delAnioBase = true := by
  decide

/-- [CEN 54.2] Las cargas expresas del apartado 2 son tres. -/
example : cargasNoAsumidasExpresas.length = 3 := by
  decide

/-- [CEN 56.1] Los conceptos compensables son tres. -/
example : conceptosCompensables.length = 3 := by
  decide

/-- [CEN 55] Con un índice que no pasa del 100 por 100 la aportación íntegra nunca excede de las
cargas no asumidas: Navarra no paga por más cargas de las que existen. -/
theorem la_aportacion_integra_no_excede_las_cargas (a : Aportacion)
    (h : a.indiceDeImputacion ≤ 10000) : aportacionIntegra a ≤ a.cargasNoAsumidas := by
  unfold aportacionIntegra aplicarPuntosBasicos
  calc a.cargasNoAsumidas * a.indiceDeImputacion / 10000
      ≤ a.cargasNoAsumidas * 10000 / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    _ = a.cargasNoAsumidas := Nat.mul_div_left _ (by decide : 0 < 10000)

/-- [CEN 58] La aportación líquida más las compensaciones imputables devuelven la íntegra siempre que
las compensaciones no la superen. -/
theorem la_liquida_mas_las_compensaciones_dan_la_integra (a : Aportacion)
    (h : compensacionesImputables a ≤ aportacionIntegra a) :
    aportacionLiquida a + compensacionesImputables a = aportacionIntegra a := by
  unfold aportacionLiquida
  exact Nat.sub_add_cancel h

/-- [CEN 59.2] [CEN 60.1] La aportación de los años restantes crece con el índice de actualización:
una recaudación mayor no puede dar una aportación menor. -/
theorem la_aportacion_del_anio_crece_con_el_indice (x indice1 indice2 : Nat)
    (h : indice1 ≤ indice2) :
    aportacionLiquidaDelAnio x indice1 ≤ aportacionLiquidaDelAnio x indice2 := by
  unfold aportacionLiquidaDelAnio aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- [CEN 57] El índice del quinquenio 2020-2024 es del 1,60 por 100: aplicado a las cargas deja la
aportación íntegra en el 1,60 por 100 de ellas, muy por debajo del total. -/
theorem el_indice_del_quinquenio_deja_la_aportacion_en_el_uno_coma_seis :
    indiceDeImputacionDelQuinquenio2020a2024 = 160 ∧
      aportacionIntegra
          { indiceDeImputacion := indiceDeImputacionDelQuinquenio2020a2024,
            cargasNoAsumidas := euros 1000000000 } = euros 16000000 := by
  decide

/-! ## 7. Los ajustes de la recaudación del IVA y de los impuestos especiales (arts. 64 a 66) -/

/-- [CEN 65.2] Los ocho impuestos con ajuste son el IVA, cinco especiales y dos más sin expresión
formalizada. -/
example : impuestosSujetosAAjuste.length = 8 := by
  decide

/-- [CEN 65.1] El ajuste del IVA con coeficientes iguales es el coeficiente por las recaudaciones de
importaciones y de regímenes especiales: 400 puntos básicos sobre 150.000 céntimos dan 6.000. -/
example : ajusteDelIva 400 400 100000 50000 0 = 6000 := by
  decide

/-- [CEN 65.1] El término en `H` aparece cuando los coeficientes difieren: 400 frente a 200 sobre
100.000 céntimos dan 2.000 aunque no haya importaciones. -/
example : ajusteDelIva 400 200 0 0 100000 = 2000 := by
  decide

/-- [CEN 65.1] Con coeficientes iguales la recaudación interior no entra en el ajuste del IVA:
100.000 céntimos de `H` no cambian los 6.000. -/
example : ajusteDelIva 400 400 100000 50000 100000 = 6000 := by
  decide

/-- [CEN 65.1] Si el coeficiente del apartado 2 supera al del 1, el ajuste resta: 200 frente a 400
sobre 100.000 céntimos dan −2.000. -/
example : ajusteDelIva 200 400 0 0 100000 = -2000 := by
  decide

/-- [CEN 65.1] El ajuste del IVA es cero si no hay recaudación ni término en `H`. -/
example : ajusteDelIva 400 300 0 0 0 = 0 := by
  decide

/-- [CEN 65.2] El ajuste de alcohol, cerveza, hidrocarburos y líquidos para cigarrillos usa la misma
expresión: 500 puntos básicos sobre 100.000 céntimos de importaciones dan 5.000. -/
example : ajusteConImportaciones 500 500 100000 0 = 5000 := by
  decide

/-- [CEN 65.2] Con coeficientes iguales el término en `H` desaparece: da igual la recaudación
interior. -/
example : ajusteConImportaciones 500 500 100000 100000 = 5000 := by
  decide

/-- [CEN 65.2] Ese ajuste también puede restar: 300 frente a 500 sobre 100.000 céntimos de `H` dan
−2.000. -/
example : ajusteConImportaciones 300 500 0 100000 = -2000 := by
  decide

/-- [CEN 65] La división de `Int` redondea hacia abajo: un céntimo de ajuste positivo se queda en
cero y uno negativo se lleva ya un céntimo. -/
example : ajusteConImportaciones 1 1 1 0 = 0 := by
  decide

/-- [CEN 65] La otra cara de la asimetría: el ajuste negativo de un céntimo se lleva uno. -/
example : ajusteConImportaciones 1 2 0 1 = -1 := by
  decide

/-- [CEN 65] La misma asimetría en el ajuste del IVA. -/
example : ajusteDelIva 1 2 0 0 1 = -1 := by
  decide

/-- [CEN 65.2.d] Las labores del tabaco llevan expresión propia, sin término en `H`: con el
coeficiente a la mitad y 100.000 céntimos en territorio común, el ajuste es 50.000. -/
example : ajusteDeLasLaboresDelTabaco 5000 100000 0 = 50000 := by
  decide

/-- [CEN 65.2.d] El ajuste del tabaco puede restar: la misma recaudación en Navarra y nada en
territorio común dan −50.000. -/
example : ajusteDeLasLaboresDelTabaco 5000 0 100000 = -50000 := by
  decide

/-- [CEN 65.2.d] Con las dos recaudaciones iguales y el coeficiente a la mitad el ajuste se anula. -/
example : ajusteDeLasLaboresDelTabaco 5000 100000 100000 = 0 := by
  decide

/-- [CEN 65.2.d] Con coeficiente nulo el ajuste se lleva íntegra la recaudación navarra. -/
example : ajusteDeLasLaboresDelTabaco 0 0 100000 = -100000 := by
  decide

/-- [CEN 65.2.d] Con el coeficiente entero reproduce la recaudación de territorio común. -/
example : ajusteDeLasLaboresDelTabaco 10000 100000 0 = 100000 := by
  decide

/-- [CEN 65.2.d] Con un coeficiente de una centésima de punto, el ajuste del tabaco pierde casi toda
la recaudación navarra: −9.999 céntimos. -/
example : ajusteDeLasLaboresDelTabaco 1 1 10000 = -9999 := by
  decide

/-- [CEN 66.1] La revisión de los ajustes es quinquenal. -/
example : aniosDeRevisionDeLosAjustes = 5 := by
  decide

/-- [CEN 66.1] A los cuatro años no toca revisar. -/
example : tocaRevisarLosAjustes 4 = false := by
  decide

/-- [CEN 66.1] A los cinco sí. -/
example : tocaRevisarLosAjustes 5 = true := by
  decide

/-- [CEN 66.1] A los seis también: la regla es un mínimo, no una fecha única. -/
example : tocaRevisarLosAjustes 6 = true := by
  decide

/-- [CEN 66.2] Con una desviación de seis puntos y un margen de cinco, procede ajustar. -/
example : procedeAjustarPorDesviacion 6 5 = true := by
  decide

/-- [CEN 66.2] En el margen exacto no procede: la desviación igual no es «más» que el margen. -/
example : procedeAjustarPorDesviacion 5 5 = false := by
  decide

/-- [CEN 66.2] Por debajo del margen tampoco. -/
example : procedeAjustarPorDesviacion 4 5 = false := by
  decide

/-- [CEN 66.2] Solo se ajusta cuando la desviación supera el margen diferencial: dentro del margen el
ajuste no procede. -/
theorem mas_alla_del_margen_se_ajusta (desviacion margen : Porcentaje)
    (h : margen < desviacion) :
    procedeAjustarPorDesviacion desviacion margen = true := by
  unfold procedeAjustarPorDesviacion
  simp [h]

/-- [CEN 66.1] La revisión de los ajustes es monótona: si a los `n` años tocaba revisar, a los `m`
años con `m ≥ n` también. -/
theorem la_revision_de_los_ajustes_es_monotona (n m : Nat) (h : n ≤ m) :
    tocaRevisarLosAjustes n = true → tocaRevisarLosAjustes m = true := by
  unfold tocaRevisarLosAjustes
  simp only [decide_eq_true_eq]
  intro hn
  omega

/-- [CEN 64] [CEN 66.1] [CEN DA2] La revisión de los ajustes, el quinquenio de la aportación y la
actualización del umbral van al mismo paso de cinco años. -/
theorem las_tres_periodicidades_coinciden :
    aniosDeRevisionDeLosAjustes = aniosDelQuinquenio ∧
      aniosDelQuinquenio = aniosEntreActualizacionesDelUmbral := by
  decide

/-- [CEN 65.2.d] La expresión del tabaco es la única de las tres que resta la recaudación del propio
territorio; con el coeficiente a la mitad, dos recaudaciones iguales se compensan exactamente. -/
theorem el_ajuste_del_tabaco_compensa_las_dos_recaudaciones (x : Centimos) :
    ajusteDeLasLaboresDelTabaco 5000 x x = 0 := by
  unfold ajusteDeLasLaboresDelTabaco
  rw [show (10000 : Nat) - 5000 = 5000 from rfl, Int.sub_self]
  simp

end LeyEspanola.Pruebas.AdversarialesNavarra
