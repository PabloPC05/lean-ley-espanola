# E6 — Los dos mutantes supervivientes del art. 5.Veintidós de Galicia

Informe de diagnóstico del átomo E6. Solo lectura: no se ha tocado código, fichas ni Lean generado.

## Resumen

`pipeline/informes/galicia-mutacion.json` deja dos supervivientes, los dos en
`5.Veintidós/adecuacionInmuebleVacioAlquiler`:

| Mutante | Campo que cambia | Veredicto | Motivo |
|---|---|---|---|
| `baseMaxima+1€` | `cuantia.base_maxima`: 9.000 € → 9.001 € | **equivalente** al original; no falta ningún caso de prueba | solo distingue con 4 o más viviendas, situación que el art. 5.Veintidós.4.g excluye y que el apartado 5 deja sin regular |
| `sin baseMaxima` | `cuantia.base_maxima`: 9.000 € → sin cota | **equivalente** al original; no falta ningún caso de prueba | mismo motivo: la cota global nunca muerde con una, dos o tres viviendas |

Los dos supervivientes no son un hueco de la batería de casos: son el síntoma de una cifra colocada
en un campo donde no puede morder. El 9.000 € del apartado 2 es, en la única lectura coherente con
el apartado 3, el techo **acumulado** de la base por vivienda (coincide con 3 × 3.000 €: el año de
las obras y los dos del arrastre del apartado 3; ver §6), y la plantilla solo tiene una cota **anual
y global**. En un evaluador de un solo ejercicio esa cifra no puede morder nunca. Es el caso que
anticipa la regla 5 del pipeline (`pipeline/README.md`): «Una cifra sin efecto es un error, no un
test que falta».

## 1. Qué se ha ejecutado

```
lake build LeyEspanola.Territorial.Fichas.Galicia      # 13 trabajos, OK, 1 m 22 s
lake env lean /tmp/e6_anexo.lean                       # la sonda del anexo, sin errores
python3 /tmp/e6_sonda.py                               # espejo de modelo.py, mutantes reproducidos
```

No se ha ejecutado `pipeline/ejecutar.sh` (ni la suite completa): el diagnóstico sale del espejo
`pipeline/modelo.py`, de los artefactos ya versionados y de los ficheros de sonda en `/tmp`, que
importan el módulo ya compilado. Las sondas **no** están en el repositorio.

## 2. De dónde salen los dos mutantes

`pipeline/mutar.py:23-38` recorre `CAMPOS_CENT` y, para cada cifra no nula, genera tres mutantes:
`+1€`, `-1€` y `sin <campo>`. `baseMaxima` está en esa lista, así que la ficha produce 9 mutantes
(`baseMaxima` ×3, `baseMaxPorUnidad` ×3, `porcentajePB` ×2 y `prorrateo cambiado` ×1). Siete mueren;
los dos que quedan son los del informe.

La etiqueta «(falta un caso que lo pruebe)» la pone `pipeline/mutar.py:152`. Antes, `mutar.py:147-150`
reserva «CIFRA SIN EFECTO» para cuando el mutante `sin …` tampoco cambia el resultado en una batería
amplia, y esa batería (`mutar.py:138-142`) incluye **`u = 4`** con gasto de un millón de euros. Con
cuatro viviendas el mutante sí cambia el resultado, así que el script no lo puede etiquetar como
cifra sin efecto y cae en el «falta un caso». El diagnóstico automático se queda a medias justo
donde el caso testigo deja de ser jurídicamente posible.

## 3. Cómo evalúa la plantilla esta ficha

La ficha (`pipeline/fichas/galicia/5.Veintidós.json:20` y `:34`) y su traducción a Lean
(`LeyEspanola/Territorial/Fichas/Galicia.lean:1769-1772`):

```lean
def adecuacionInmuebleVacioAlquiler : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 3000) }
```

`Ficha.importe` encadena tres recortes sobre el gasto acreditado:

1. `Ficha.gastoLimitado` (`FichaDeduccion.lean:346-347`): `gasto ↦ min gasto (3.000 × unidades)`.
2. `Cuantia.bruta` → `DeduccionPorcentual.baseAplicable` (`DeduccionesAutonomicasVocabulario.lean:312-313`):
   `min · 9.000`.
3. `aplicarPB` al 15 %.

Es decir, la base es `min(gasto, 3.000 × unidades, 9.000)`. La conclusión es aritmética pura: como
`3.000 × u ≤ 9.000` para todo `u ≤ 3`, la tercera cota **no puede morder nunca**; y en el único punto
donde empata (`u = 3`, `gasto ≥ 9.000`, base = 9.000) los tres valores —9.000, 9.001 y sin cota— dan
la misma base.

## 4. Por qué ninguna entrada legal puede distinguirlos

Las únicas situaciones que separan al original de los mutantes son las de **cuatro o más viviendas**.
Ninguna es admisible:

- **Art. 5.Veintidós.4.g** (`fuentes/es/BOE-A-2011-18161.md:615`): «Que el contribuyente sea
  propietario de un máximo de tres viviendas […] que puedan ser destinadas al arrendamiento». Tres es
  el techo por contribuyente.
- **Art. 5.Veintidós.5** (`:617`): para 2 o 3 viviendas la base máxima total **anual** se eleva a
  6.000 €, no a 9.000 €. El texto no regula el supuesto de 4 o más viviendas en la misma declaración.
- La única puerta a 4-6 viviendas es la precisión de la AEAT para la conjunta —«En tributación
  conjunta el cómputo del número máximo de viviendas debe realizarse por contribuyente»
  (`fuentes/contraste/aeat-irpf-2025-galicia.md:932`)—, y precisamente ahí el texto guarda silencio
  sobre la base anual total: es la laguna que la otra ficha del bloque ya documenta en su docstring
  (`Galicia.lean:1802`, «Duda: La base máxima total anual de 6.000 euros del apartado 5 no tiene
  campo propio…»).

Poner un caso con cuatro viviendas no probaría una regla: fijaría en el kernel un número que la ley
no da. Y en el dominio admisible (`u ≤ 3`) los tres valores son indistinguibles, que es exactamente lo
que dice el resultado de la mutación.

## 5. Los dos mutantes, uno a uno

### 5.1 `baseMaxima+1€` (9.000 € → 9.001 €) — equivalente

- **Frontera:** con cuatro viviendas, la base empieza a diferir en 9.000,01 € de gasto y el **importe**
  a partir de 9.000,07 € (el truncamiento a céntimos del 15 % tapa los seis primeros céntimos). Primer
  testigo: `{ gasto := 9.000,07 €, unidades := 4 }`, original 1.350,00 € frente a 1.350,01 €. Con el
  valor de la batería, `{ gasto := 9.100 €, unidades := 4 }`: original 1.350 €, mutante 1.350,15 €.
  Con `unidades = 3` los dos dan 1.350 € en todo el rango.
- **Cobertura legal:** ninguna. Cuatro viviendas choca con el art. 5.Veintidós.4.g y, si se llegara a
  ellas por la conjunta, con la laguna del apartado 5.
- **Por qué sobrevive:** el mutante solo cambia la cota por arriba (9.001 > 9.000) y la cota original
  nunca es la que muerde. No es que falte un caso: no hay situación legal que lo distinga.

### 5.2 `sin baseMaxima` (sin cota global) — equivalente

- **Testigo más cercano:** mismo umbral que el anterior (9.000,07 € de gasto con cuatro viviendas).
  Con `{ gasto := 9.100 €, unidades := 4 }`: original 1.350 €, mutante 1.365 €; y 1.800 € con 12.000 €
  de gasto, porque la base sube hasta el tope por vivienda (3.000 × 4 = 12.000).
- **Cobertura legal:** la misma que el anterior, ninguna.
- **Por qué sobrevive:** suprimir una cota que nunca muerde no cambia ningún resultado.

### 5.3 Contraste: por qué el hermano `baseMaxima-1€` sí muere

El mutante hacia abajo baja la cota por debajo del empate (8.900 < 9.000), y el caso que ya existe
—`Galicia.lean:1780`, `{ gasto := euros 9100, unidades := 3 } = euros 1350`— está justo en el empate
(base 9.000 = 3 × 3.000). Original 1.350 €, mutante 1.335 €. Es decir, la batería tiene un caso
exactamente en el punto donde la cota toca, y eso mata solo la mitad de la mutación: la que baja.
Los dos supervivientes son los que suben o desaparecen, que solo se notan por encima del empate.

## 6. Qué falla de verdad en la ficha

El apartado 2 dice «La base máxima de esta deducción ascenderá a 9.000 euros **por vivienda**»
(`:597`); el apartado 3, «La base máxima **anual** de esta deducción será de 3.000 euros por vivienda
[…] Las cantidades satisfechas no deducidas por exceder la base este máximo podrán deducirse con el
mismo límite en los dos ejercicios siguientes» (`:599`). La lectura coherente de los dos apartados es
que el 9.000 € es el techo **acumulado** de la base de una vivienda, y que coincide exactamente con
3.000 € × 3 ejercicios (el de las obras más los dos del arrastre). La lectura alternativa —9.000 €
como tope anual por vivienda— es insostenible: el apartado 3 ya fija 3.000 € anuales para esa misma
vivienda, cifra menor.

Interpretación: el 9.000 € del apartado 2 es un techo **acumulado** de la base por vivienda, no un
tope anual; el tope anual lo fija el apartado 3 (3.000 €) y su arrastre de dos ejercicios suma
exactamente 9.000 €.
Caso: obras de 12.000 € en una vivienda: la base deducible es 3.000 € el año del contrato y 3.000 €
en cada uno de los dos siguientes —9.000 € en total—, y los 3.000 € restantes no se deducen nunca; si
el 9.000 € fuera un tope anual, el apartado 3 (3.000 € anuales para la misma vivienda) no tendría
sentido.
Fuente: [Galicia 5.Veintidós.2] y [Galicia 5.Veintidós.3] (`fuentes/es/BOE-A-2011-18161.md`, líneas 597
y 599); AEAT, Manual práctico de Renta 2025, «La base máxima anual de la deducción ascenderá a 3.000
euros por vivienda […] podrán deducirse con el mismo límite en los 2 ejercicios siguientes»
(`fuentes/contraste/aeat-irpf-2025-galicia.md:888`).

Ese techo acumulado no cabe en `FichaDeduccion.lean`: la plantilla tiene `baseMaximaPorUnidad` (anual,
por unidad) y `baseMaxima` (anual, global), pero ningún acumulador entre ejercicios —`repartoEnEjercicios`
divide, no acumula, y `arrastre_ejercicios: 2` de la ficha solo se documenta en el docstring—. La ficha
metió el 9.000 € en `cuantia.base_maxima`, que es la cota anual global, y ahí no puede morder con
`u ≤ 3`. Es una cifra en el campo equivocado, no un caso que falte.

## 7. Propuestas, de la más correcta a la más rápida

### 7.1 Recomendada: sacar el 9.000 € del campo donde no muerde

En `pipeline/fichas/galicia/5.Veintidós.json`, en `adecuacionInmuebleVacioAlquiler`:

- `cuantia.base_maxima` (línea 20): `9000` → `null`.
- Mantener `base_maxima_por_unidad: 3000` (línea 34) y `arrastre_ejercicios: 2` (línea 33).
- Mover la evidencia de `cuantia.base_maxima` (líneas 57-58) a una nota de la ficha que explique por
  qué no se modela: el 9.000 € del apartado 2 es el techo acumulado de la base por vivienda y equivale
  al límite anual del apartado 3 multiplicado por los tres ejercicios que abarca su arrastre.
- `pipeline/validar.py` no se opone: la comprobación G2 (`validar.py:404-436`) exige evidencia literal
  para las cifras que la ficha **declara**, así que una cifra a `null` no rompe la validación. Habría
  que decidir si la evidencia se conserva como nota o se retira.

Tras regenerar, los dos mutantes dejan de existir (no se genera mutación sobre una cifra nula) y la
ficha gana en fidelidad: no afirma una cota anual que la ley no da. Coste: ninguno sobre los casos ya
compilados, porque la cota nunca muerde.

### 7.2 Si se quiere cubrir el campo en la mutación (solo como sonda aritmética)

La entrada exacta que mata los dos mutantes de una vez, dentro de la batería generada
(`pipeline/generar.py:108-110`, hoy `for u in (1, 2, 3)`):

```lean
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 12100, unidades := 4 } = euros 1350 := by decide
```

Comprobado con el kernel: original 1.350 €, `baseMaxima+1€` 1.350,15 €, `sin baseMaxima` 1.800 €.
**Pero** la situación es imposible: cuatro viviendas contra el art. 5.Veintidós.4.g. Como sonda del
campo vale; como caso de la ley, no: afirmaría un resultado que el texto no autoriza. Si se adopta,
debe ir marcada como tal en el docstring, no como ejemplo oficial.

Aviso de mecánica: `generar.py:casos` es también la batería de `mutar.py` (`mutar.py:20` y `:134`), así
que ampliar el bucle `for u in (1, 2, 3)` cambia a la vez el Lean generado y el recuento de mutantes.
Es un cambio de código del pipeline, no de la ficha, y no lo he hecho.

### 7.3 La solución de fondo, fuera del alcance de la plantilla actual

Modelar la base acumulada por vivienda y el arrastre de los apartados 3 y 5 (2 ejercicios para una
vivienda; 4 y base total anual de 6.000 € para dos o tres). Es lo que `pipeline/README.md` ya lista
en «Límites conocidos y siguiente extensión de la plantilla» («Bases máximas por unidad y por
ejercicio con arrastre a ejercicios siguientes […] hoy van a revisión»). Mientras no exista ese campo,
ninguna ficha de este bloque podrá distinguir el 9.000 € de su ausencia.

## 8. Lo que queda abierto

- **Laguna del apartado 5 para 4 o más viviendas** (posible en conjunta por la precisión de la AEAT):
  el texto no dice cuál es la base máxima total anual. No es un hueco del pipeline, es del texto.
- **El 6.000 € del apartado 5** no está en esta ficha sino en `…VariasViviendas`, cuyo
  `base_maxima_por_unidad` es `null` (ya señalado por el segundo modelo, `galicia-revision.md:130`).
  Si se toca el 9.000 € de esta ficha, conviene revisar las dos a la vez.
- **El arrastre de 2 ejercicios** (apartado 3) no se modela: `reparto_ejercicios: 1` en la ficha y
  `reparto` en la plantilla solo divide. Ya está en la cola de revisión (`galicia-revision.md:61`).
- **El dominio `unidades`** de esta ficha es problemático de origen: sus casos usan 1, 2 y 3 viviendas,
  pero la regla de 2-3 viviendas es el apartado 5 y la modela la otra ficha. Con `unidades = 1` —el
  dominio propio de la deducción— la cota de 9.000 € tampoco muerde.
- **La versión a mano no formaliza 5.Veintidós**: `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:181-183`
  lo declara no formalizado, así que no hay referencia oficial contra la que contrastar los casos de
  esta ficha.

## 9. Fuentes

- **Norma:** Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales
  de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado, art. 5.Veintidós,
  en `fuentes/es/BOE-A-2011-18161.md` (BOE-A-2011-18161; corte de vigencia 2025-12-31;
  SHA-256 `6271fa5f0821fba76cde4f51f68321bc5ae1a150ecc53f6f7754fa68256f51ea`):
  - apartado 1, 15 % — línea 595;
  - apartado 2, base máxima de 9.000 € **por vivienda** — línea 597;
  - apartado 3, base máxima **anual** de 3.000 € por vivienda y arrastre de dos ejercicios — línea 599;
  - apartado 4.g, máximo de tres viviendas — línea 615;
  - apartado 5, 6.000 € de base máxima total anual y arrastre de cuatro ejercicios para 2 o 3
    viviendas — línea 617.
- **Contraste AEAT:** Manual práctico de Renta 2025, «Por gastos derivados de la adecuación de un
  inmueble vacío con destino al arrendamiento como vivienda»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html,
  consultado el 2026-12-10; `fuentes/contraste/aeat-irpf-2025-galicia.md`, SHA-256
  `b4f6aba573b8bcbb4d28a65b7a152299e228a93de019139be3590ba65e327ca4`):
  - base máxima de 9.000 € por vivienda — línea 880;
  - base máxima anual de 3.000 € y arrastre de 2 ejercicios — línea 888;
  - prorrateo de las dos bases entre titulares — línea 890;
  - 6.000 € de base máxima total anual y arrastre de 4 ejercicios — línea 892;
  - cómputo del máximo de viviendas por contribuyente en conjunta — línea 932.

## Anexo — la sonda que da los números

`/tmp/e6_anexo.lean`, transcrito entero (no versionado; se compila con `lake env lean` sobre el
módulo ya construido y termina **sin errores** tal como está):

```lean
import LeyEspanola.Territorial.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)
open LeyEspanola.Territorial.Fichas.Galicia

namespace E6

def original : Ficha := adecuacionInmuebleVacioAlquiler
def masUno : Ficha :=
  { original with
    cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (eurosConCentimos 9001 0) } }
def sinBase : Ficha :=
  { original with cuantia := .porcentual { porcentajePB := 1500, baseMaxima := none } }

theorem minCentimos_eq_min (a b : Centimos) : minCentimos a b = min a b := rfl

theorem limitarBase_some (g m : Centimos) : limitarBase g (some m) = min g m := by
  simp [limitarBase, minCentimos_eq_min]

-- El caso que ya existe en la batería: indistinguible con tres viviendas.
example : original.importe { gasto := eurosConCentimos 9100 0, unidades := 3 } =
    eurosConCentimos 1350 0 := by decide
example : masUno.importe   { gasto := eurosConCentimos 9100 0, unidades := 3 } =
    eurosConCentimos 1350 0 := by decide
example : sinBase.importe  { gasto := eurosConCentimos 9100 0, unidades := 3 } =
    eurosConCentimos 1350 0 := by decide

-- Con cuatro viviendas (fuera del art. 5.Veintidós.4.g) ya se separan.
example : masUno.importe   { gasto := eurosConCentimos 9100 0, unidades := 4 } =
    eurosConCentimos 1350 15 := by decide
example : sinBase.importe  { gasto := eurosConCentimos 9100 0, unidades := 4 } =
    eurosConCentimos 1365 0 := by decide

-- La frontera exacta: 9.000,07 € de gasto.
example : original.importe { gasto := eurosConCentimos 9000 7, unidades := 4 } =
    eurosConCentimos 1350 0 := by decide
example : masUno.importe   { gasto := eurosConCentimos 9000 7, unidades := 4 } =
    eurosConCentimos 1350 1 := by decide

/-- Con una, dos o tres viviendas la base por vivienda (3.000 €) no supera la base máxima global
(9.000 €): subirla a 9.001 € no cambia la base aplicable. -/
theorem base_masUno_igual (u g : Centimos) (hu : u ≤ 3) :
    limitarBase (limitarBase g (some (3000 * u))) (some 9001) =
      limitarBase (limitarBase g (some (3000 * u))) (some 9000) := by
  have h : 3000 * u ≤ 9000 := by
    have := Nat.mul_le_mul_left 3000 hu
    omega
  simp only [limitarBase_some]
  have h2 : min g (3000 * u) ≤ 9000 := Nat.le_trans (Nat.min_le_right g (3000 * u)) h
  rw [Nat.min_eq_left h2]
  exact Nat.min_eq_left (Nat.le_trans h2 (by omega))

/-- Y suprimir la base máxima global tampoco cambia la base aplicable. -/
theorem base_sinCota_igual (u g : Centimos) (hu : u ≤ 3) :
    limitarBase g (some (3000 * u)) =
      limitarBase (limitarBase g (some (3000 * u))) (some 9000) := by
  have h : 3000 * u ≤ 9000 := by
    have := Nat.mul_le_mul_left 3000 hu
    omega
  simp only [limitarBase_some]
  have h2 : min g (3000 * u) ≤ 9000 := Nat.le_trans (Nat.min_le_right g (3000 * u)) h
  exact (Nat.min_eq_left h2).symm

/-- Barrido dirigido sobre los bordes de las tres cotas (3.000, 6.000 y 9.000 €), con 0 a 3
viviendas: los tres valores dan lo mismo en todos los puntos. -/
example : [0, 1, 299999, 300000, 300001, 599999, 600000, 600001, 899999, 900000, 900001, 1200000,
    2500000].all (fun g =>
      (List.range 4).all (fun u =>
        (masUno.importe { gasto := g, unidades := u } ==
          original.importe { gasto := g, unidades := u }) &&
        (sinBase.importe { gasto := g, unidades := u } ==
          original.importe { gasto := g, unidades := u }))) = true := by decide

end E6
```

Los dos teoremas valen para toda `u ≤ 3` y todo gasto `g`: no hace falta enumerar casos para saber
que los mutantes son equivalentes en el dominio legal. El barrido confirma además que el importe —con
el truncamiento del 15 % incluido— coincide en los bordes de 3.000, 6.000 y 9.000 € con una, dos y
tres viviendas.

Todos los valores citados en el informe (1.350 €, 1.350,15 €, 1.350,01 €, 1.365 €, 1.800 €, 1.335 €)
están comprobados por el kernel en esta sonda o en `/tmp/e6_check.lean`.
