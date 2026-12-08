# Adversariales B: Títulos IV a IX y disposiciones

Ámbito: `TituloIV`, `TituloV`, `TituloVI`, `TituloVII`, `TituloVIII`, `TituloIX`, `Disposiciones` y lo que usan de `Nucleo/` (`Votacion`, `Quorum`, `Tiempo`, `Calendario`, `TribunalConstitucional`, `Derechos`).

Los casos que el modelo resuelve bien (300 `example` y 19 `theorem`) están en `LeyEspanola/Pruebas/AdversarialesB.lean`. Aquí van solo los que el modelo resuelve mal. Cada uno se comprobó con `lake env lean` sobre un fichero fuera de `LeyEspanola/`: el `decide` falla porque demuestra lo contrario de lo que dice la fuente.

Resumen: 2 ERROR, 9 DUDOSO.

Todos los fragmentos empiezan con:

```lean
import LeyEspanola
open LeyEspanola LeyEspanola.CE
```

---

## ERROR

### E1. [ERROR] Art. 161.1 / LOTC 27.2: los Tratados y los Reglamentos de las Cámaras no son objeto del recurso de inconstitucionalidad

- Definición: `TituloIX.ObjetoDelRecursoDeInconstitucionalidad`, `LeyEspanola/CE/TituloIX.lean:506`.
- Caso:

```lean
example : TituloIX.ObjetoDelRecursoDeInconstitucionalidad .reglamentoParlamentario := by decide
example : TituloIX.ObjetoDelRecursoDeInconstitucionalidad .tratadoInternacional := by decide
```

- Devuelve `False` en los dos; debería devolver `True`.
- Es una contradicción del propio módulo: el docstring de la definición dice «un recurso contra el Reglamento del Congreso se admite aunque no sea ley (LOTC 27.2.d)», pero la definición es `t.rangoDeLey = true` y `rangoDeLey .reglamentoParlamentario = false`.
- Fuente: LOTC 27.2 (`python3 -I scripts/norma.py articulo 27 --norma fuentes/es/BOE-A-1979-23709.md`): «Son susceptibles de declaración de inconstitucionalidad: [...] c) Los Tratados Internacionales. d) Los Reglamentos de las Cámaras y de las Cortes Generales. [...] f) Los Reglamentos de las Asambleas legislativas de las Comunidades Autónomas». Sinopsis art. 161 (STC 226/2004 para los reglamentos parlamentarios). LOTC 32.1 legitima también contra «Tratados Internacionales y Reglamentos de las Cámaras».
- Arreglo: `ObjetoDelRecursoDeInconstitucionalidad t := t.rangoDeLey = true ∨ t = .tratadoInternacional ∨ t = .reglamentoParlamentario`. Los Reglamentos de las Asambleas autonómicas (27.2.f) no tienen constructor en `TipoNorma`: añadirlo o dejarlo anotado como no modelado.

### E2. [ERROR] Art. 113.1: la moción de censura se adopta con una votación incoherente (200 a favor y 200 en contra de 350 miembros)

- Definición: `TituloV.transicion`, `LeyEspanola/CE/TituloV.lean:700` (rama `.presentada, .votar`). Arrastra a `nombramientoTrasVotar`, `efectoTrasVotar` y a los teoremas `aprobada_con_mayoria_absoluta` y `mocion_aprobada_hace_presidente`.
- Caso:

```lean
def mo : TituloV.Mocion :=
  { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := 0, sesion := 1 }
example : TituloV.transicion Calendario.naturales mo mo .presentada
    (.votar 10 { miembros := 350, aFavor := 200, enContra := 200 }) = none := by decide
```

- Devuelve `some .aprobada` (y por tanto `nombramientoTrasVotar = some ⟨1, .mocionDeCensura, .rey⟩`); debería devolver `none`: 400 votos emitidos no caben en un Congreso de 350, no hay votación que contar.
- Causa: `Mayoria.absoluta.Alcanza` solo mira `2 * aFavor > miembros`, y `transicion` no exige `votos.Coherente`. El resto del modelo sí lo exige donde importa (`Coaccion.Habilitada`, `Armonizacion.NecesidadApreciada`, `SuperacionDeLimites.Autorizada`, `TituloIX.Propuesta.Valida`, `DT1`, `DT2`, `DT5`, `Tramite151.Aprobado`), con el mismo `Votacion`.
- Fuente: el propio núcleo (`Nucleo/Votacion.lean`: «una votación es coherente si no votan más personas de las que forman el órgano»); CE 113.1 («mayoría absoluta del Congreso» solo tiene sentido sobre votos reales de miembros reales); Sinopsis art. 113 (la mayoría se calcula sobre diputados de pleno derecho).
- Arreglo: en la rama `.votar`, condicionar a `votos.Coherente` además de `m.BienPropuesta ∧ votacionProcede ...` (o devolver `none` si no es coherente) y añadir la hipótesis `votos.Coherente` a `aprobada_con_mayoria_absoluta`, `rechazada_sin_mayoria_absoluta` y `mocion_aprobada_hace_presidente`. Alternativa de fondo: definir `Mayoria.Alcanza` para la absoluta como `2 * aFavor > miembros ∧ Coherente`.

---

## DUDOSO

### D1. [DUDOSO] Art. 116.4 y art. 102.2: `Sitio.Conforme` y `Acusacion.Procedente` aceptan votaciones incoherentes

- Definiciones: `TituloV.Sitio.Conforme` (`TituloV.lean:1438`), `TituloIV.Acusacion.Procedente` (`TituloIV.lean:1102`). Mismo defecto que E2, pero en preceptos donde el efecto es menos central.
- Caso:

```lean
def sitioIncoherente : TituloV.Sitio :=
  { propuestaExclusivaGobierno := true, determinadosPorElCongreso := true,
    votacion := { miembros := 350, aFavor := 300, enContra := 300 } }
example : ¬ sitioIncoherente.Conforme := by decide

def acusacionIncoherente : TituloIV.Acusacion :=
  { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 88,
    votacion := { miembros := 350, aFavor := 300, enContra := 300 } }
example : ¬ acusacionIncoherente.Procedente {} := by decide
```

- Devuelve: los dos son verdaderos. Debería: falsos (300 + 300 > 350).
- Fuente: `Nucleo/Votacion.lean` (coherencia); CE 116.4 y 102.2 («mayoría absoluta» de los miembros). Es inconsistente con `Coaccion.Habilitada`, que sí lo comprueba (se comprobó: `Coaccion.Habilitada` con 200 a favor y 200 en contra de 265 da `False`).
- Arreglo: añadir `∧ s.votacion.Coherente` en `Sitio.Conforme` y `∧ a.votacion.Coherente` en el consecuente de `Acusacion.Procedente`.

### D2. [DUDOSO] Art. 122.3: un vocal propuesto por una Cámara es válido sin ninguna votación registrada

- Definición: `TituloVI.Vocal.Valido` y el valor por defecto de `Vocal.votacion`, `TituloVI.lean:653` y `:697`.
- Caso:

```lean
def vocalSinVotos : TituloVI.Vocal :=
  { clase := .propuestoCongreso, esJurista := true, aniosEjercicio := 20, aniosMandato := 5 }
example : ¬ vocalSinVotos.Valido := by decide
```

- Devuelve `True` (porque `votacion` vale `{ miembros := 0, aFavor := 0, enContra := 0 }` por defecto y `5 * 0 ≥ 3 * 0`). Debería devolver `False`: nadie lo eligió por tres quintos. Con ello `Consejo.Valido` admite ocho vocales de las Cámaras que nunca fueron votados.
- Fuente: CE 122.3 («elegidos en ambos casos por mayoría de tres quintos de sus miembros»). El Título IX ya lo resolvió para la misma regla: `TituloIX.Propuesta.Valida` exige `0 < p.votacion.miembros ∧ p.votacion.Coherente ∧ tresQuintos`.
- Arreglo: en `Vocal.Valido`, para las clases `propuestoCongreso` y `propuestoSenado` exigir `0 < v.votacion.miembros ∧ v.votacion.Coherente ∧ v.TresQuintos`.

### D3. [DUDOSO] Art. 53.2 / 161.1.b: `AmparoProtege 30` abarca el artículo 30 entero y el amparo solo cubre la objeción de conciencia (30.2)

- Definición: `TituloIX.AmparoProtege`, `TituloIX.lean:567`.
- Caso:

```lean
example : TituloIX.AmparoProtege 30 = amparo { articulo := 30, apartado := some 1 } := by decide
```

- Devuelve: `AmparoProtege 30 = true` mientras `amparo ⟨30, some 1⟩ = false` (el núcleo sí distingue apartados). Debería devolver lo mismo que el núcleo: el art. 30.1 (derecho y deber de defender a España), 30.3 y 30.4 no tienen amparo; solo el 30.2.
- Fuente: CE 53.2 («Este último recurso será aplicable a la objeción de conciencia reconocida en el artículo 30»), y `Nucleo/Derechos.lean`, `amparo`, que lo concreta en `{ articulo := 30, apartado := some 2 }`.
- Arreglo: que `AmparoProtege` y `RecursoDeAmparo.derechoInvocado` usen `Precepto` y se apoyen en `amparo`.

### D4. [DUDOSO] Art. 164.1: la cosa juzgada se pierde si no se publican los votos particulares

- Definición: `TituloIX.Sentencia.CosaJuzgada`, `TituloIX.lean:1038` (exige `PublicacionConforme`, que incluye `publicadosConLaSentencia`).
- Caso:

```lean
def sentenciaSinVotos : TituloIX.Sentencia :=
  { publicadaEnElBoletinOficial := true, hayVotosParticulares := true,
    publicadosConLaSentencia := false, diasDesdeLaPublicacion := 5 }
example : sentenciaSinVotos.CosaJuzgada := by decide
```

- Devuelve `False`; debería devolver `True`: la sentencia publicada en el BOE «tiene el valor de cosa juzgada a partir del día siguiente de su publicación»; que se haya omitido el voto particular es un defecto de la publicación, no condición de la cosa juzgada.
- Fuente: CE 164.1 (el valor de cosa juzgada se liga a la publicación, no a la forma de esta).
- Arreglo: `CosaJuzgada s := s.publicadaEnElBoletinOficial = true ∧ 1 ≤ s.diasDesdeLaPublicacion`, dejando `PublicacionConforme` como regla aparte.

### D5. [DUDOSO] Art. 99.5: la disolución por plazo agotado vale aunque solo afecte al Congreso

- Definición: `TituloV.Disolucion.Requisitos`, `TituloV.lean:1017`.
- Caso:

```lean
def disolucionSoloCongreso : TituloV.Disolucion :=
  { objeto := .congreso, causa := .porAgotamientoDelPlazo, quienPropone := .rey,
    deliberacionConsejo := false, fechaEleccionesFijada := true, refrendoPresidenteCongreso := true }
example : ¬ disolucionSoloCongreso.Requisitos := by decide
```

- Devuelve `True`; debería devolver `False`: el art. 99.5 dice que «el Rey disolverá ambas Cámaras». Con `Posible` y el contexto de agotamiento, el modelo permite además esquivar la regla del año del 115.3 disolviendo solo el Congreso «por el 99.5».
- Fuente: CE 99.5 («el Rey disolverá ambas Cámaras y convocará nuevas elecciones»); RD 184/2016 y RD 551/2019 disolvieron Congreso y Senado.
- Arreglo: añadir a `Requisitos` `d.causa = .porAgotamientoDelPlazo → d.objeto = .cortesGenerales`.

### D6. [DUDOSO] DT9: se declara aplicable el art. 159.3 aunque el segundo sorteo no sea conforme

- Definición: `Disposiciones.RenovacionTC.ReglaAPartirDeEntonces`, `Disposiciones.lean:804` (usa `0 < aniosHastaElSegundoSorteo` en vez de `SegundoSorteoConforme`).
- Caso:

```lean
example : Disposiciones.RenovacionTC.ReglaAPartirDeEntonces ⟨3, .congreso, 6, .congreso⟩ ≠ .articulo159_3 := by
  decide
```

- Devuelve `.articulo159_3`; debería devolver `.sorteoDeLaDT9`: el segundo sorteo repite el grupo del primero (la DT9 exige hacerlo «entre los dos grupos no afectados por el sorteo anterior»), así que no se ha hecho en forma y no puede decirse que se haya pasado al régimen del 159.3.
- Fuente: DT9 (`python3 -I scripts/norma.py articulo DT9`): «A partir de entonces se estará a lo establecido en el número 3 del artículo 159», tras «transcurridos otros tres años entre los dos grupos no afectados por el sorteo anterior».
- Arreglo: `ReglaAPartirDeEntonces r := reglaDeRenovacion (decide (r.PrimerSorteoConforme ∧ r.SegundoSorteoConforme))`.

### D7. [DUDOSO] Art. 149.1.12.ª y 32.ª: el modelo da al Estado toda la legislación, y la Sinopsis dice que solo se reserva funciones ejecutivas

- Definición: `TituloVIII.alcance149`, `TituloVIII.lean:1382` (`pesasYMedidas`) y `:1411` (`consultasPopulares`), ambas `.exclusivaPlena`.
- Caso:

```lean
example : TituloVIII.titular ⟨.del149 .consultasPopulares, true, false⟩ .legislacion = .comunidad := by decide
example : TituloVIII.titular ⟨.del149 .pesasYMedidas, true, false⟩ .legislacion = .comunidad := by decide
```

- Devuelve `.estado` en ambas; la lectura de la Sinopsis llevaría a `.comunidad` (si el Estatuto la asume).
- Fuente: Sinopsis art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): entre las divisiones funcionales de carácter parcial cita «ap. 12 y 32: el Estado se reserva solo funciones ejecutivas específicas (la hora oficial y la autorización de consultas populares)». El docstring de `alcance149` cita esa misma Sinopsis para otra cosa. Es una lectura discutible (la jurisprudencia puede extender lo estatal a la regulación del referéndum), por eso DUDOSO y no ERROR.
- Arreglo: dar a esas dos letras un alcance propio («solo ejecución estatal») o declarar la simplificación en el docstring con una nota `Caso:`.

### D8. [DUDOSO] STC 148/2021: el recurso de inconstitucionalidad contra el Real Decreto 463/2020 no se puede expresar

- Definición: `TituloIX.ObjetoDelRecursoDeInconstitucionalidad` (`TituloIX.lean:506`) sobre `TipoNorma` (`Nucleo/Normas.lean`), que no tiene constructor para el decreto de declaración de alarma.
- Caso:

```lean
example : TituloIX.ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide
```

- Devuelve `False` para un Real Decreto (que el modelo solo puede clasificar como `.reglamento`); el Tribunal Constitucional resolvió en la STC 148/2021 un recurso de inconstitucionalidad (de 52 diputados, dato que sí admite el modelo) contra el RD 463/2020 y declaró nulos los apartados 1, 3 y 5 del art. 7.
- Fuente: Sinopsis art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116): el TC considera que el decreto de alarma, aunque se formalice por Real Decreto, tiene «rango o valor de ley» (STC 83/2016) y por eso es revisable por recurso de inconstitucionalidad; la STC 148/2021 estimó parcialmente ese recurso.
- Arreglo: añadir a `TipoNorma` un constructor (p. ej. `decretoDeEstadoExcepcional`) con `rangoDeLey = true`, o un campo `valorDeLey : Bool` en lo que se impugna. Hoy el docstring de la definición afirma que un reglamento del Gobierno no es impugnable, sin salvedad.

### D9. [DUDOSO] Art. 116.2: la prórroga del estado de alarma solo pide «autorización», sin duración ni control del Congreso (STC 183/2021)

- Definición: `TituloV.Alarma.Prorrogable`, `TituloV.lean:1315`, y la estructura `Alarma` (campo `autorizoProrroga : Bool`, sin duración de la prórroga).
- Caso (no puede escribirse como `example` que falle, porque la estructura no tiene dónde ponerlo; se muestra que el tipo no lo contempla):

```lean
#print TituloV.Alarma
example : TituloV.Alarma.Prorrogable ⟨true, 15, true, true, true⟩ := by decide
```

- Devuelve `True` para cualquier prórroga autorizada, sea de 15 días o de seis meses delegada en el Gobierno; el TC declaró nula la prórroga del RD 926/2020 de 9-XI-2020 a 9-V-2021 (STC 183/2021) porque el Congreso no había controlado su duración. El modelo no puede distinguir esa prórroga de la de 25-III-2020.
- Fuente: Sinopsis art. 116 (STC 183/2021: la prórroga de 9-XI-2020 a 9-V-2021 se declaró nula porque el Congreso no controló su duración).
- Arreglo: dar a la prórroga su propia estructura (días, si fija el Congreso la duración, si delega en el Gobierno), como ya se hizo con `ProrrogaExcepcion`.

---

## Qué se probó y está bien

Todo lo siguiente compila en `LeyEspanola/Pruebas/AdversarialesB.lean`:

- Umbrales: 176/350 y 175/349 (absoluta), 8/12, 12/20, 13/21 (tres quintos), 35 frente a 34 firmantes (con 350 y con 349 diputados), 50 frente a 49 diputados o senadores, 88 firmantes del art. 102.2, 2/3 de 10 y de 9 municipios, 75 % de municipios del art. 151.1.
- Plazos: 48 horas (dos días) del 99.3, cinco días hábiles con fin de semana (25-V-2018 a 1-VI-2018; 23 a 30-III-1987), dos meses de fecha a fecha (2-III a 2-V-2016; 23-VII a 23-IX-2019), 15 y 30 días del 116, 30 + 30 de la excepción, cinco meses del 161.2 (7-IX-2017 a 7-II-2018: 153 días), el año del 115.3 con 2024 bisiesto, tres meses del 134.3, seis meses del 143.2, treinta días de la DT8.2 y 15-VI-1981 de la DT8.1.
- Mociones de censura de 1980, 1987, 2017, 2018, 2020 y 2023 con fechas de la Sinopsis y votos del Diario de Sesiones; la de 2018 hace Presidente a Sánchez y las demás no cambian el Gobierno.
- Investiduras de 2016 y 2019, disoluciones por el 99.5 (RD 184/2016, RD 551/2019), investidura de Rajoy de octubre de 2016, art. 155 de 2017, alarma de 2020, STC 148/2021 (a través de `Capitulo5.suspendibleEn`).
- Reparto de competencias: carretera íntegramente autonómica frente a la interautonómica, bases de la sanidad frente a sanidad exterior, cláusula residual del 149.3, y teoremas generales.
