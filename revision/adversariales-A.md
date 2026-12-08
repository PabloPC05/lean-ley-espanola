# Adversariales A: hallazgos

Ámbito: Título preliminar, Título I (todos los capítulos), Título II, Título III (Cámaras, Leyes,
Tratados) y Título X, más `Nucleo/`. Los casos que el modelo resuelve bien (678 entre `example` y
`theorem`) están en `LeyEspanola/Pruebas/AdversarialesA.lean`. Aquí van los que resuelve mal o de
forma discutible.

Cada caso se ha comprobado con `lake env lean <fichero>` fuera de `LeyEspanola/`. En cada bloque,
`example` sin comentar es lo que el modelo demuestra HOY (lo contrario de lo que dice la fuente), y
la línea comentada es lo que debería poder demostrarse.

Resumen: 3 ERROR, 7 DUDOSO.

| # | Gravedad | Definición | Resumen |
|---|---|---|---|
| 1 | ERROR | `DecretoLey.DentroDelPlazo` (`Leyes.lean:657`) | los treinta días del art. 86.2 se cuentan como naturales; la práctica parlamentaria los cuenta hábiles |
| 2 | ERROR | `TratoDistinto.conforme` (`Capitulo2.lean:361`) | por defecto un trato por razón de sexo es contrario al art. 14 aunque esté justificado (STC 12/2008) |
| 3 | ERROR | `RequisitoDe` / `EjercicioConforme` (`TituloII.lean:1231`, `:1251`) | el Rey disuelve las Cortes, convoca referéndum o nombra al Fiscal General sin propuesta y el ejercicio es «conforme» |
| 4 | DUDOSO | `Mayoria.Alcanza` (`Nucleo/Votacion.lean:49`), `SolicitudReferendum.Valida` (`TituloX.lean:203`) | con cero miembros y cero votos, tres quintos, dos tercios y la solicitud de referéndum «se alcanzan» |
| 5 | DUDOSO | `Mayoria.Alcanza` (`Nucleo/Votacion.lean:49`) | votaciones incoherentes (más votos que miembros) alcanzan cualquier mayoría; solo el quórum exige coherencia |
| 6 | DUDOSO | `HayReferendumOrdinario` (`TituloX.lean:216`), `ProporcionalEnLaCircunscripcion` (`Camaras.lean:458`) | sin instancia `Decidable` (regla 6) |
| 7 | DUDOSO | `Ambito.Vedado` (`Leyes.lean:614`) | no se puede expresar el caso Rumasa (STC 111/1983): citar un artículo del Título I lo veda |
| 8 | DUDOSO | `proporcional` (`Camaras.lean:362`) | la monotonía admite dar 20 puestos a un grupo y 1 a otro de la misma importancia |
| 9 | DUDOSO | `sucesion` (`TituloII.lean:246`) | el orden sale de las rutas del dato, no de sexo y edad: una hija mayor con ruta `[0]` hereda antes que el hijo varón |
| 10 | DUDOSO | `Regulacion.Valida` (`Capitulo4.lean:131`) | la reserva de ley del 53.1 la satisfacen el decreto-ley y la ley autonómica |

---

## 1. ERROR. Los 30 días del decreto-ley son hábiles

- Definición: `DecretoLey.DentroDelPlazo` (`LeyEspanola/CE/TituloIII/Leyes.lean:657`, `d.dias ≤ 30`),
  de la que cuelgan `Tramitado` (`:681`), `Convalidado` (`:689`) y `Vigente` (`:699`).
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloIII.Leyes

-- Decreto-ley promulgado un lunes (día 0) y convalidado seis semanas después (día 42):
-- 42 días naturales = 30 días hábiles contando solo de lunes a viernes.
def dlH : DecretoLey :=
  { urgenteNecesidad := true, dias := 42, congresoReunido := true,
    pronunciamiento := some .convalidacion }

-- Debería ser cierto: example : dlH.DentroDelPlazo := ...  y  example : dlH.Convalidado := ...
example : ¬ dlH.DentroDelPlazo := by decide          -- HOY
example : ¬ dlH.Convalidado := by decide             -- HOY
example : Calendario.conFinesDeSemana.DentroDeHabiles 0 42 30 := by decide  -- el cómputo hábil existe
```

- Qué devuelve y qué debería devolver: devuelve «fuera de plazo» y «no convalidado» para un
  decreto-ley convalidado en el día 30 hábil; debería aceptarlo. Con `dias` en naturales, además,
  `DentroDelPlazo` y `DentroDeHabiles` (que el mismo módulo usa en el art. 90.3) usan dos
  convenciones distintas para el mismo tipo de plazo.
- Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el
  Congreso debe pronunciarse «dentro de los 30 días siguientes a su promulgación», y por el art. 90.1
  del Reglamento los días se computan como hábiles «sin excluir del cómputo los períodos entre
  sesiones». RC art. 90.1 (`python3 -I scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md`):
  «los plazos señalados por días en este Reglamento se computarán en días hábiles». RC art. 151.1
  repite los «treinta días siguientes a su promulgación».
- Arreglo: que `DentroDelPlazo` reciba un `Calendario` y use
  `cal.DentroDeHabiles promulgacion dia 30` (como `IntervencionSenado.EnPlazoEntre`), o documentar que
  `dias` ya son los días hábiles que cuenta el Reglamento y llamar al campo `diasHabiles`. Añadir
  el `Caso` del Reglamento al docstring.

## 2. ERROR. Art. 14: un trato por razón de sexo justificado es contrario a la Constitución por defecto

- Definición: `TratoDistinto.conforme` (`LeyEspanola/CE/TituloI/Capitulo2.lean:361`) con el valor por
  defecto `Criterios.motivoEnumeradoAdmiteJustificacion := false` (`:242`).
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloI.Capitulo2

-- Debería ser cierto: example : ({ motivo := .sexo, justificacionObjetiva := true } : TratoDistinto).conforme := ...
example : ¬ ({ motivo := .sexo, justificacionObjetiva := true } : TratoDistinto).conforme := by decide  -- HOY
```

- Qué devuelve y qué debería devolver: devuelve «no conforme» para cualquier trato basado en un motivo
  enumerado aunque tenga justificación objetiva, razonable y proporcionada; con el valor por defecto
  ni siquiera `justificacionObjetiva := true` lo salva. La doctrina del TC admite el trato distinto
  por esos motivos cuando es una medida justificada (acción positiva, paridad electoral).
- Fuente: STC 12/2008, de 29 de enero, FJ 5 (https://www.boe.es/buscar/doc.php?id=BOE-T-2008-3852):
  la composición equilibrada por sexos de las listas del art. 44 bis LOREG (40 %) no es contraria al
  art. 14 CE. Sinopsis del art. 14 (https://constitucion.congreso.es/detalle-articulo?numero=14):
  es «constitucionalmente admisible» adoptar medidas a favor de grupos en desventaja si son
  congruentes y proporcionadas, y las SSTC 63/2011 y 79/2020 exigen «justificación objetiva y
  razonable» de la diferencia.
- Arreglo: poner `motivoEnumeradoAdmiteJustificacion := true` por defecto (la doctrina asentada se
  modela, no se deja en `Criterios`, regla 3) y exigir que la justificación sea de las categorías
  sospechosas con un escrutinio reforzado: campo `medidaProporcionada` además de
  `justificacionObjetiva`. Si se mantiene la lectura estricta como criterio, que sea la rama `true`
  del criterio.

## 3. ERROR. El Rey ejerce sin propuesta las funciones cuyo requisito está fuera del art. 62

- Definición: `RequisitoDe` (`LeyEspanola/CE/TituloII.lean:1231`) y `EjercicioConforme` (`:1251`).
  `FuncionDelRey` registra funciones de los arts. 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160
  (con `preceptoQueLaAtribuye`), pero `RequisitoDe` las deja en `.ninguno` (rama `_`), de modo que
  `EjercicioConforme` es verdadero sin ningún requisito.
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloII

-- Deberían ser falsos (sin propuesta/autorización previa no es conforme):
example : EjercicioConforme { funcion := .disolverCortesAnticipadamente, requisitoCumplido := false } := by decide  -- HOY
example : EjercicioConforme { funcion := .convocarReferendum, requisitoCumplido := false } := by decide             -- HOY
example : EjercicioConforme { funcion := .nombrarFiscalGeneralDelEstado, requisitoCumplido := false } := by decide -- HOY
example : EjercicioConforme { funcion := .nombrarPresidenteDelTribunalSupremo, requisitoCumplido := false } := by decide -- HOY
```

- Qué devuelve y qué debería devolver: devuelve «conforme» para decretar la disolución anticipada
  sin propuesta del Presidente del Gobierno, para convocar un referéndum sin propuesta ni
  autorización del Congreso y para nombrar al Fiscal General sin propuesta del Gobierno ni audiencia
  del CGPJ; debería devolver «no conforme». El docstring de `FuncionDelRey.disolverCortesAnticipadamente`
  dice «a propuesta del Presidente del Gobierno» y el modelo no lo exige. El teorema
  `sin_requisito_no_hay_nada_que_acreditar` consagra la omisión.
- Fuente: CE 115.1 («El Presidente del Gobierno, previa deliberación del Consejo de Ministros, y bajo
  su exclusiva responsabilidad, podrá proponer la disolución ... que será decretada por el Rey»);
  CE 92.2 («mediante propuesta del Presidente del Gobierno, previamente autorizada por el Congreso»);
  CE 124.4 («a propuesta del Gobierno, oído el Consejo General del Poder Judicial»); CE 123.2
  («a propuesta del Consejo General del Poder Judicial»); CE 160 («a propuesta del Pleno»).
  `python3 -I scripts/norma.py articulo 115 92 123 124 160`.
- Arreglo: añadir a `Requisito` constructores `propuestaDelPresidenteConDeliberacion` (115.1),
  `propuestaDelPresidenteYAutorizacionDelCongreso` (92.2), `propuestaDelGobiernoOidoElCGPJ` (124.4),
  `propuestaDelCGPJ` (123.2), `propuestaDelPleno` (160) y completar `RequisitoDe`; o, si no se
  quieren modelar, quitar esas funciones de `EjercicioConforme` y decir en el docstring que no
  tienen regla comprobable.

## 4. DUDOSO. Cero miembros: tres quintos y dos tercios «se alcanzan», y también la solicitud de referéndum

- Definición: `Mayoria.Alcanza` (`LeyEspanola/Nucleo/Votacion.lean:49`, rama `cualificada`:
  `d * aFavor ≥ n * miembros`) y `SolicitudReferendum.Valida` (`LeyEspanola/CE/TituloX.lean:203`,
  `10 * solicitantes ≥ miembros`).
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloX

-- Deberían ser falsos (nadie ha votado ni pedido nada); la absoluta y la simple sí lo niegan:
example : Mayoria.tresQuintos.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide  -- HOY
example : Mayoria.dosTercios.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide   -- HOY
example : ({ camara := .congreso, solicitantes := 0, miembros := 0, dias := 3 } : SolicitudReferendum).Valida := by decide  -- HOY
example : ¬ Mayoria.absoluta.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide
```

- Qué devuelve y qué debería devolver: con cero miembros devuelve verdadero para las mayorías
  cualificadas, mientras que la absoluta y la simple devuelven falso (incoherencia interna), y una
  solicitud de referéndum de cero solicitantes sobre cero miembros es válida. Una Cámara sin miembros
  no puede aprobar una reforma ni pedir un referéndum.
- Fuente: CE 167.1 («tres quintos de cada una de las Cámaras»), 167.3 («una décima parte de los
  miembros»): un órgano con cero miembros no tiene mayorías. El modelo ya lo trata así para la
  absoluta (`2 * 0 > 0` es falso); el teorema general `cualificada_no_se_alcanza_con_cero_votos` de
  `AdversarialesA.lean` solo vale con `0 < miembros`.
- Arreglo: añadir `0 < v.miembros` a la rama `cualificada` (`0 < v.miembros ∧ ...`) y a
  `SolicitudReferendum.Valida` (`0 < s.solicitantes` o `0 < s.miembros`).

## 5. DUDOSO. Las mayorías no exigen que la votación sea coherente

- Definición: `Mayoria.Alcanza` (`LeyEspanola/Nucleo/Votacion.lean:49`). `Votacion.Coherente` existe
  (`:24`) y solo la usa `ConQuorum`.
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloX

-- Deberían ser falsos (hay más votos a favor que miembros: la votación es imposible):
example : Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 400, enContra := 0 } := by decide      -- HOY
example : Mayoria.tresQuintos.Alcanza { miembros := 350, aFavor := 400, enContra := 0 } := by decide   -- HOY
example : AprobadaOrdinaria ⟨{ miembros := 350, aFavor := 4000, enContra := 0 },
                             { miembros := 265, aFavor := 4000, enContra := 0 }⟩ := by decide           -- HOY
example : ¬ ({ miembros := 350, aFavor := 4000, enContra := 0 } : Votacion).Coherente := by decide
example : ¬ ({ miembros := 350, aFavor := 400, enContra := 0 } : Votacion).ConQuorum := by decide     -- el quórum sí lo detecta
```

- Qué devuelve y qué debería devolver: una reforma constitucional «queda aprobada» con 4000 votos a
  favor sobre 350 miembros; en cambio el quórum del art. 79.1 rechaza la misma votación. Debería
  rechazarse en las dos, o dejar constancia de que quien llama a `Alcanza` debe comprobar
  `Coherente` antes.
- Fuente: no hay precepto que lo diga: es un invariante de cualquier votación (RC art. 79.1,
  «miembros presentes»; el propio modelo lo exige en `ConQuorum`).
- Arreglo: poner `v.Coherente ∧` delante de cada rama de `Alcanza`, o añadir el requisito a
  `AprobadaOrdinaria`, `AprobadaLeyOrganica`, etc. Alternativa: un teorema que declare que `Alcanza`
  solo se usa con votaciones coherentes y un `Decidable` que lo compruebe.

## 6. DUDOSO. Dos predicados sin instancia `Decidable` (regla 6)

- Definiciones: `HayReferendumOrdinario` (`LeyEspanola/CE/TituloX.lean:216`, `∃ s ∈ solicitudes, ...`)
  y `ProporcionalEnLaCircunscripcion` (`LeyEspanola/CE/TituloIII/Camaras.lean:458`,
  `proporcional ... = true`).
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloX LeyEspanola.CE.TituloIII.Camaras

-- Ambos fallan con «failed to synthesize Decidable»:
-- example : ¬ HayReferendumOrdinario [] := by decide
-- example : ProporcionalEnLaCircunscripcion [(100, 5), (50, 3)] := by decide
```

- Qué devuelve y qué debería devolver: `decide` no puede comprobar casos sobre listas de datos
  finitos, contra la regla 6 del `CLAUDE.md`. El resto de las definiciones `Prop` del ámbito sí tienen
  instancia. En `AdversarialesA.lean` se prueban a mano.
- Fuente: `CLAUDE.md`, regla 6 («Todo predicado sobre datos finitos lleva instancia `Decidable`»).
- Arreglo: `instance : Decidable (HayReferendumOrdinario l) := inferInstanceAs (Decidable (∃ s ∈ l, s.Valida))`
  (hay instancia para `∃ x ∈ l`), y `instance : Decidable (ProporcionalEnLaCircunscripcion v) :=
  inferInstanceAs (Decidable (_ = true))`.

## 7. DUDOSO. El caso Rumasa no se puede expresar: citar un artículo del Título I veda el decreto-ley

- Definición: `Ambito.AfectaDerechosDelTituloI` (`LeyEspanola/CE/TituloIII/Leyes.lean:586`) y
  `Ambito.Vedado` (`:614`), con `Criterios.tituloIEnteroEnElDecretoLey := true` por defecto.
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloIII.Leyes

-- RDL 2/1983 (expropiación de Rumasa, art. 33) y un decreto-ley que toca un tributo (art. 31):
-- por la STC 111/1983 el primero no vulnera el art. 86.1; por la STC 182/1997 el segundo tampoco
-- si no regula el régimen general. Deberían ser ciertos:
-- example : ({ urgenteNecesidad := true, ambito := { articulos := [33] }, dias := 0 } : DecretoLey).Permitido := ...
example : ¬ ({ urgenteNecesidad := true, ambito := { articulos := [33] }, dias := 0 } : DecretoLey).Permitido := by decide  -- HOY
example : ¬ ({ urgenteNecesidad := true, ambito := { articulos := [31] }, dias := 0 } : DecretoLey).Permitido := by decide  -- HOY
```

- Qué devuelve y qué debería devolver: devuelve «vedado» siempre que `articulos` contenga un artículo
  del Título I. El campo `Ambito` no distingue «incide en un derecho» de «regula su régimen general»,
  que es lo que prohíbe el 86.1 según la doctrina. Si quien usa el modelo mete el 33 porque el decreto
  incide en la propiedad, el modelo lo veda; si no lo mete, el modelo no registra que incide.
  El docstring del criterio cita justo esas dos STC («la afectación se mide por la configuración
  constitucional del derecho ... no por capítulos») pero el predicado mide por artículo.
- Fuente: STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826):
  «afectar» «no excluye toda incidencia» sobre los derechos del Título I, y el RDL 2/1983 no fue
  declarado inconstitucional por el art. 86.1. Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86): el decreto-ley no puede «realizar
  una regulación general ni sentar las líneas esenciales», pero sí tratar aspectos parciales y
  concretos; SSTC 182/1997 y 137/2003.
- Arreglo: añadir a `Ambito` un campo `regulaElRegimenGeneralDeUnDerechoDelTituloI : Bool` (o la lista
  de derechos cuyo régimen general se regula) y vedar solo con él, dejando `articulos` para el
  Título VIII y las demás remisiones por artículo.

## 8. DUDOSO. `proporcional` admite 20 puestos para un grupo y 1 para otro del mismo tamaño

- Definición: `proporcional` (`LeyEspanola/CE/TituloIII/Camaras.lean:362`), de la que cuelgan
  `RepartoProporcionalAutonomico`, `DiputacionPermanente.ComposicionValida` (`:1839`),
  `RepartoCongreso.ProporcionalALaPoblacion` y `ProporcionalEnLaCircunscripcion`.
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloIII.Camaras

-- Dos grupos de importancia 100 con 20 y 1 puestos en una Diputación Permanente de 21 miembros:
-- debería ser falso (la proporción es 20 a 1 entre iguales).
example : ({ miembros := 21, repartoPorGrupos := [(100, 20), (100, 1)] } : DiputacionPermanente).ComposicionValida := by decide  -- HOY
example : proporcional [(100, 5), (100, 0)] = true := by decide                                                                   -- HOY
```

- Qué devuelve y qué debería devolver: la monotonía solo compara grupos de importancia estrictamente
  distinta, así que los de igual importancia pueden recibir cualquier reparto. Por el método de
  cocientes dos candidaturas con los mismos votos se diferencian como máximo en un escaño.
- Fuente: CE 78.1 («en proporción a su importancia numérica»); LOREG art. 163.1.c y d
  (`python3 -I scripts/norma.py articulo 163 --norma fuentes/es/BOE-A-1985-11672.md`): los escaños van a
  los cocientes mayores y, si coinciden dos, a la candidatura con más votos; así dos candidaturas
  iguales difieren como máximo en uno.
- Arreglo: añadir a `proporcional` la condición simétrica: si `p.1 = q.1` entonces `p.2 ≤ q.2 + 1`
  (y `q.2 ≤ p.2 + 1`). El docstring ya reconoce que la monotonía es un mínimo; esto es el mínimo
  que sí discrimina.

## 9. DUDOSO. `sucesion` y `heredero` no usan sexo ni edad

- Definición: `sucesion` (`LeyEspanola/CE/TituloII.lean:246`) y `heredero`. Ordenan por la `ruta`
  de cada descendiente; el criterio varón antes que mujer y mayor antes que menor solo lo comprueba
  `RutasConformes`, aparte.
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloII

-- Hija mayor con ruta [0] e hijo varón menor con ruta [1]: el art. 57.1 prefiere al varón.
def mala : List Descendiente :=
  [descendiente "Elena" .mujer 15 [0], descendiente "Felipe" .varon 10 [1]]

-- Debería devolver Felipe; con las rutas contradictorias solo `RutasConformes` lo delata:
example : (heredero mala).map (·.nombre) = some "Elena" := by decide  -- HOY
example : ¬ RutasConformes mala := by decide
```

- Qué devuelve y qué debería devolver: devuelve a Elena como heredera. Con rutas conformes
  (`Felipe [0]`, `Elena [1]`) devuelve bien, y el orden real de la Casa Real sale correcto en
  `AdversarialesA.lean`; el riesgo es que quien use `heredero` olvide `RutasConformes`.
- Fuente: CE 57.1 («en el mismo grado, el varón a la mujer, y en el mismo sexo, la persona de más
  edad»).
- Arreglo: que `sucesion` ordene entre hermanos por sexo y edad (calculando la posición) en vez de
  recibirla en la ruta, o que `heredero`/`via` exijan `RutasConformes l` como hipótesis o la
  devuelvan en `Option`.

## 10. DUDOSO. La reserva de ley del art. 53.1 la cumplen el decreto-ley y la ley autonómica

- Definición: `Regulacion.Valida` (`LeyEspanola/CE/TituloI/Capitulo4.lean:131`,
  `norma.rangoDeLey = true ∧ contenidoEsencial = true`).
- Caso:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE.TituloI.Capitulo4

-- Ambos deberían ser falsos: el decreto-ley no puede afectar a los derechos del Título I (86.1) y
-- la regulación del ejercicio de los derechos fundamentales es materia de ley estatal.
example : ({ norma := .decretoLey, contenidoEsencial := true } : Regulacion).Valida := by decide        -- HOY
example : ({ norma := .leyAutonomica, contenidoEsencial := true } : Regulacion).Valida := by decide    -- HOY
```

- Qué devuelve y qué debería devolver: devuelve «regulación válida» para un decreto-ley (cuando el
  mismo modelo veda al decreto-ley los derechos del Título I en `Ambito.Vedado`) y para una ley
  autonómica. Debería matizarse: decreto-ley solo para aspectos parciales (STC 111/1983) y ley
  autonómica solo para lo que no sea el régimen general del derecho.
- Fuente: CE 53.1 («sólo por ley») con CE 86.1 y 149.1.1; Sinopsis del art. 53
  (https://constitucion.congreso.es/detalle-articulo?numero=53).
- Arreglo: reutilizar `EsLeyEstatal` de `Nucleo/Fuentes.lean` (que ya excluye decreto-ley y ley
  autonómica) y dejar el decreto-ley como caso con campo `aspectoParcial : Bool`.
