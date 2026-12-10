# G2 — Diagnóstico de la discrepancia de Galicia 5.Cinco (`cuidadoHijosMenores`)

Átomo G2, solo lectura. Rama `atomo/g2-diagnostico`. No se ha editado ninguna ficha, plantilla ni
código: este informe es el único fichero que produce el átomo.

## Veredicto

**Caso ciego mal planteado en los seis casos, no extracción y no plantilla.**

Las seis discrepancias que el informe de revisión atribuye a 5.Cinco tienen todas el mismo síntoma
(`obtenido 0.0 €`) y la misma causa: **los casos ciegos no declaran `edad`**, y el arnés la rellena
con el valor por defecto `40`, que incumple la condición del colectivo (`edad ≤ 3`, art. 5.Cinco.a).
La ficha devuelve 0 porque el caso no dice que el hijo tenga tres años o menos, no porque la ficha
tenga mal ninguna cifra.

Repuesto `edad := 2` en los seis casos, **los seis importes coinciden exactamente con lo que calculó
el asesor ciego** (360, 400, 200, 600, 450 y 300 €), comprobado en el kernel de Lean. El detalle, en
la sección 4.

Consecuencias para el recuento del piloto:

- De las 6 discrepancias de 5.Cinco, el árbitro atribuyó 3 a la ficha y 3 al caso. **Las 3 de
  «ficha» son erróneas**: las correcciones que propone ya están aplicadas en la ficha o contradicen
  la plantilla (sección 5). Lo correcto es 0 a la ficha y 6 al caso.
- Eso mueve el marcador global de Galicia de «6 ficha / 3 caso» a «3 ficha / 6 caso», y los
  `prioridad_alta` de 5.Cinco dejan de ser trabajo de ficha.
- La ficha de 5.Cinco **sí usa** lo que la plantilla ofrece: `se_prorratea`, `limite_renta` con
  umbral incluyente y `grupo_exclusion` (que `generar.py` convierte en un grupo `mejorDe`), y
  `reparto_ejercicios: 1` porque 5.Cinco no se reparte entre ejercicios. **No falta ningún
  constructor.**

Queda un hueco real, ajeno a estas seis discrepancias y que sí toca plantilla (sección 6): el tope de
600 € exige «dos o más hijos **de tres o menos años**» y la plantilla solo tiene un `edad` escalar y
un `hijos` sin cualificar. No es la causa del 0 €, pero es la objeción de severidad alta del segundo
modelo y hay que decidirla antes de adoptar 5.Cinco como cerrado.

## 1. El texto

`fuentes/es/BOE-A-2011-18161.md:301-313` (Decreto Legislativo 1/2011, art. 5.Cinco):

> Los contribuyentes que por motivos de trabajo, por cuenta propia o ajena, tengan que dejar a sus
> hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años
> podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período,
> con el límite máximo de 400 euros, y 600 euros si tienen dos o más hijos, siempre que concurran
> los siguientes requisitos:
>
> a) Que en la fecha de devengo del impuesto los hijos tengan tres o menos años de edad.
> […]
> d) Que la base imponible total menos los mínimos personal y familiar para efectos del IRPF no
> exceda 22.000 euros en tributación individual o 31.000 euros en tributación conjunta.
>
> Cuando más de un contribuyente tenga derecho a la aplicación de esa deducción con respecto a los
> mismos descendientes, su importe será prorrateado entre ellos.

Contraste de la AEAT, `fuentes/contraste/aeat-irpf-2025-galicia.md:216-222`:

> El límite máximo de la deducción es de: - 400 euros. - 600 euros si se tienen dos o más hijos de 3
> o menos años de edad.
> […]
> Que los hijos tengan tres o menos años de edad (tanto para generar el derecho a la deducción como
> para hacer cómputo para la deducción incrementada), a la fecha de devengo del impuesto (normalmente,
> el 31 de diciembre).

De ahí salen las cinco piezas que la ficha tiene que recoger: 30 %, tope 400/600, colectivo `edad ≤ 3`,
límite de renta 22.000/31.000 **incluyente** («no exceda») y prorrateo entre cotitulares. Todas están.

## 2. Lo que dice la ficha

`pipeline/fichas/galicia/5.Cinco.json`:

| Campo | `cuidadoHijosMenores` (5) | `cuidadoHijosMenoresDosOMasHijos` (107) |
|---|---|---|
| `cuantia.porcentaje` | 30 | 30 |
| `cuantia.tope_individual` | 400 (l. 16) | 600 (l. 118) |
| `cuantia.tope_conjunta` | `null` | `null` |
| `limite_renta.individual` / `conjunta` | 22.000 / 31.000 | 22.000 / 31.000 |
| `limite_renta.incluye_umbral` | `true` (l. 26) | `true` (l. 128) |
| `limite_renta.desde_incluido` | `true` | `true` |
| `se_prorratea` | `true` (l. 33) | `true` (l. 135) |
| `grupo_exclusion` | `cuidadoHijosMenores` (l. 35) | `cuidadoHijosMenores` + `variante_de` (l. 137) |
| `reparto_ejercicios` | 1 (l. 40) | 1 (l. 142) |
| `condiciones` | `[[edad hasta 3]]` (l. 41) | `[[edad hasta 3], [hijos desde 2]]` (l. 143) |

Ninguna de estas cifras es inventada: cada una lleva su evidencia literal en la ficha (`cuantia.porcentaje`
→ «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»;
`limite_renta.individual` → «no exceda 22.000 euros en tributación individual»; etc.).

La traducción a Lean es fiel y automática (`pipeline/modelo.py:283-346`): `incluye_umbral: true` se
emite como el valor por defecto `incluyeElUmbral := true` (`FichaDeduccion.lean:193`), y
`tope_conjunta: null` se emite como `topeConjunto := none`.

## 3. Lo que hace la plantilla con esos datos

- **Condiciones del colectivo**: `FichaDeduccion.lean:324-326` — se cumplen **todos** los grupos y
  **basta una** condición de cada grupo:
  `f.condiciones.all (fun g => g.any (fun c => c.cumple s))`. Las dos filas de
  `cuidadoHijosMenoresDosOMasHijos` son conjunción, no disyunción.
- **Tope de la declaración**: `DeduccionesAutonomicasVocabulario.lean:323-329` —
  `topeConjunto = none` **no** anula nada: cae a `topeIndividual`.
- **Prorrateo**: `FichaDeduccion.lean:370-373` y `388-391` — se reparte por `cotitulares` y, si no,
  por mitad con `compartida`; después se divide entre `repartoEnEjercicios` (`:320`, por defecto 1).
- **Umbral incluyente**: `FichaDeduccion.lean:227-236` — con `incluyeElUmbral := true` la base
  igual al umbral tiene derecho.
- **Alternativas**: `FichaDeduccion.lean:560` (`mejorDe`) y `pipeline/generar.py:322-342`, que emite
  un grupo por cada `grupo_exclusion` con dos o más miembros →
  `LeyEspanola/Territorial/Fichas/Galicia.lean:1972`
  `def cuidadoHijosMenoresVariantes : List Ficha := [cuidadoHijosMenores, cuidadoHijosMenoresDosOMasHijos]`.
  Es decir, la preocupación de `observaciones_guia` («podría acumularse a los 600, hasta 1.000 €») ya
  está resuelta por la plantilla: el contribuyente aplica **una sola**, la más favorable.

El Lean generado (`Fichas/Galicia.lean:851-861` y `910-922`) reproduce la ficha campo a campo.

## 4. La prueba: los seis casos, en el kernel

Los seis casos de la última ronda (`pipeline/informes/galicia-ciclo.json`, `5.Cinco.ciclo[2]`) y lo
que devuelve la ficha con y sin `edad`:

| `deduccion` | datos del caso ciego | esperado | obtenido (sin `edad`) | obtenido con `edad := 2` |
|---|---|---|---|---|
| `cuidadoHijosMenores` | gasto 1.200, base 22.000 | 360 | **0** | **360** |
| `cuidadoHijosMenores` | gasto 2.000, base 30.000, conjunta | 400 | **0** | **400** |
| `cuidadoHijosMenores` | gasto 1.800, base 21.500, compartida | 200 | **0** | **200** |
| `…DosOMasHijos` | gasto 2.500, base 31.000, conjunta, hijos 2 | 600 | **0** | **600** |
| `…DosOMasHijos` | gasto 1.500, base 21.000, hijos 3 | 450 | **0** | **450** |
| `…DosOMasHijos` | gasto 2.400, base 20.000, compartida, hijos 2 | 300 | **0** | **300** |

Comprobado de dos maneras independientes:

1. **Arnés del pipeline** (`pipeline/ciegos.py:74-91`): `situacion()` toma `edad` con
   `int(datos.get("edad", 40))`. `pipeline/modelo.py:52` da a `Situacion.edad` el mismo defecto 40.
   Reproducido con el propio evaluador de la ficha (`modelo.de_json` + `Ficha.importe`,
   `ciegos.py:122-126`): los seis dan 0,00 € tal cual vinieron y coinciden al céntimo con `edad := 2`.
2. **Kernel de Lean**: `lake build LeyEspanola.Territorial.Fichas.Galicia` termina en 0 y una sonda
   externa al árbol (no versionada; se reproduce en el anexo) con
   `example : cuidadoHijosMenores.importe { edad := 2, gasto := euros 1200, baseImponible := euros 22000, … } = euros 360 := by decide`
   y sus cinco hermanas se acepta sin errores; la misma sonda con el caso sin `edad` prueba
   `= 0`, y con `= euros 361` falla (`decide` demuestra que la proposición es falsa), así que las
   comprobaciones no son vacuas.

Sensibilidad al dato: con `edad := 2` o `edad := 3` la deducción sale; con `edad := 4` sale 0
(`Fichas/Galicia.lean:866-867` ya lo tenía fijado). Basta una edad de 40 implícita para anular los
seis casos.

Por qué el caso ciego no la trae: el prompt de `ciegos.py:47` solo dice «`edad`: años cumplidos de la
persona que la deducción mira (por defecto 40)», y el asesor ciego no ve la ficha, así que no sabe que
en 5.Cinco esa persona es **el hijo** y no el contribuyente. Los seis casos declaran `unidades` y
`base_imponible` (y dos de ellos `hijos`) pero ninguno `edad`.

## 5. Por qué las tres correcciones «ficha» del árbitro son erróneas

`pipeline/informes/galicia-revision.md:24-26`, contrastadas con la plantilla y con el kernel:

1. **Caso 360 € (base 22.000 exactos).** Corrección pedida: «`limite_renta.incluye_umbral` = true».
   La ficha **ya** lo tiene (l. 26) y `generar.py` lo emite como el defecto `incluyeElUmbral := true`.
   El cero no venía del umbral: con umbral incluyente y `edad := 2` el kernel da 360 €. La corrección
   es un no-op y el diagnóstico, inverso al real.
2. **Caso 200 € (`compartida`).** Corrección pedida: «poner `tope_conjunta = 400`: al estar en `null`,
   cuando `compartida = true` el motor aplica tope 0 y anula la deducción». Es falso:
   `compartida` no interviene en el tope, y `topeConjunto = none` cae a `topeIndividual`
   (`DeduccionesAutonomicasVocabulario.lean:323-329`). El propio Lean generado lo tenía ya fijado:
   `Fichas/Galicia.lean:874` prueba `compartida := true` → 150 € (300 € de tope partido por mitad).
   Con `edad := 2` el kernel da 200 €, exactamente el esperado del asesor.
3. **Caso 600 € (dos o más hijos).** La corrección acierta en el fondo (el 600 es un tope condicional,
   no general) pero atribuye el 0 a la ficha. La ficha **sí** condiciona el tope: tiene dos fichas
   dentro del grupo `cuidadoHijosMenores` con `mejorDe` (`Fichas/Galicia.lean:1972`) y la de 600 exige
   `hijos ≥ 2`. Y el propio texto de la corrección lo delata: «siempre que se acredite la edad de los
   hijos, **dato que el caso no aporta**». Reconocer que falta un dato del caso y aun así votar
   «ficha» es el error de atribución.

El árbitro no puede detectarlo porque el prompt de `pipeline/ciclo.py:46-76` solo le ofrece los
veredictos `ficha | caso | ambiguo`, le pasa el `CASO` como los `datos` crudos (`ciclo.py:127-128`) y
no le dice que `situacion()` tiene defectos (`edad = 40`). Con `incluye_umbral: true` y
`condiciones: [[edad hasta 3]]` delante, la conclusión correcta era «el caso no da `edad`».

## 6. Lo único que sí es un hueco de plantilla (y no es la causa del 0 €)

La objeción de severidad **alta** del segundo modelo (`galicia-ciclo.json`,
`control_segundo_modelo.objeciones[0]`) es sustantivamente correcta y hay que resolverla aparte:

- La AEAT exige **dos o más hijos de tres o menos años** para el tope de 600
  (`fuentes/contraste/aeat-irpf-2025-galicia.md:218 y 222`).
- La plantilla tiene un `edad : Nat` escalar y un `hijos : Nat` sin cualificar
  (`FichaDeduccion.lean:103` y `:107`). Con `{edad := 2, hijos := 2}` —un hijo de 2 y otro de
  7— la ficha concede 600 €; el kernel lo confirma (anexo, comprobación 8, y ya estaba en
  `Fichas/Galicia.lean:937` como «ejemplo oficial»). Esa lectura la niega la guía.
- La ficha se salva **solo** por su docstring: el requisito «El número de hijos que cuenta es el de
  hijos con derecho a la deducción (de tres o menos años a la fecha de devengo)» define `hijos` como
  «hijos ≤ 3». Es una garantía de prosa, no comprobable por el kernel, y el prompt de `ciegos.py:49`
  define el campo al revés («número de hijos que la norma cuenta»).
- La versión manual oficial lo resuelve con **dos campos**: `hijos` (los de tres años o menos) y
  `hijosDelContribuyente`, más el `Criterio` `topeCuidadoCuentaTodosLosHijos`
  (`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:459-475, 493-500`).

No es extracción (la ficha refleja el texto) ni la causa de las seis discrepancias; es un límite del
modelo de datos de la plantilla.

## 7. Arreglo propuesto

Ordenado por relación coste/beneficio. Nada de esto se ha aplicado: el átomo es de solo lectura.

**A. Arnés de casos ciegos (`pipeline/ciegos.py`) — el arreglo que cierra las seis discrepancias.**

1. Tras `s = situacion(c.get("datos") or {})` (`ciegos.py:122`), calcular el conjunto de `Dato` que la
   ficha evalúa (los de `f.condiciones`, `f.incrementos` y `f.incLimite`) y, si `datos` no trae
   alguno, marcar el caso `estado: "datos incompletos"` y **no** contarlo como discrepancia. Es
   determinista, no llama al modelo y habría descartado los seis casos de 5.Cinco.
2. En el prompt (`ciegos.py:47`), decir que `edad` es obligatoria cuando la deducción dependa de la
   edad y que, si la norma mira la edad del hijo, `edad` es la del hijo; y quitar el «(por defecto
   40)» que hoy invita a omitirla.

**B. Árbitro (`pipeline/ciclo.py`) — el arreglo que evita el error de atribución.**

3. Añadir un veredicto `caso_incompleto` (o una regla explícita en el prompt: «si `OBTENIDO` es 0
   porque falla una condición sobre un dato que el `CASO` no aporta, el veredicto es `caso`»), y pasar
   al árbitro los valores por defecto de `Situacion`, para que vea el `edad = 40` implícito.
4. No adoptar ninguna de las tres correcciones «ficha» de `galicia-revision.md:24-26`: la 1 ya está
   aplicada, la 2 contradice la plantilla y la 3 confunde el tope condicional con el 0 del caso.

**C. Ficha/plantilla para el tope de 600 (objeción alta del segundo modelo).**

5. Opción mínima, sin tocar Lean: dejar la ficha como está y **documentar en el prompt de casos
   ciegos** que `hijos` son los hijos con derecho (≤ 3), igual que ya dice el docstring generado.
6. Opción correcta: añadir a la plantilla un dato propio para los hijos con derecho —un
   `Dato.hijosTresAniosOMenos` en `FichaDeduccion.lean:121-129`, o un `Situacion.hijosConDerecho`— y
   poner en la ficha `condiciones: [[hijosTresAniosOMenos desde 2]]` en lugar de `[[edad hasta 3],
   [hijos desde 2]]`. Es lo que hace la versión manual con `hijos` / `hijosDelContribuyente`
   (`DeduccionesIRPFGalicia.lean:459-475`), y hace el tope comprobable en vez de confiarlo a la prosa.
   Requiere regenerar y volver a pasar mutación y ciegos.

**D. Ningún cambio en `reparto_ejercicios` ni en `mejorDe`**: 5.Cinco no se reparte entre ejercicios
(`reparto_ejercicios: 1` es correcto, el texto solo habla de prorrateo entre contribuyentes y el
kernel da 200 € y 300 € con `compartida`), y el grupo `cuidadoHijosMenores` ya se resuelve con
`mejorDe` (`Fichas/Galicia.lean:1972`).

## 8. Lo que queda abierto

- **Recontar el piloto**: con este diagnóstico, 5.Cinco pasa de 3 ficha / 3 caso a 0 ficha / 6 caso.
  El titular de `pipeline/README.md` («6 a la ficha y 3 al caso») incluye tres atribuciones que no se
  sostienen. No lo he tocado porque está fuera de mi alcance.
- **Re-ejecución de los casos ciegos de 5.Cinco**: no la he hecho (prohibido ejecutar
  `pipeline/ejecutar.sh`; los casos viven en la caché del modelo). Los seis importes correctos están
  demostrados con los datos originales más `edad`, pero la cifra 163/172 no se mueve hasta que el
  arnés descarte o repita esos casos.
- **Objeción media del segundo modelo** (la ficha no recoge los requisitos b) y c): es coherente con
  el diseño de la plantilla («los requisitos que no son cifras se dan por acreditados con
  `Situacion.requisitos`», `FichaDeduccion.lean:89-90`), pero la versión manual los modela como
  campos (`ambosProgenitoresDeAlta`, `empleadaDeAlta`). Decisión de profundidad de modelado, no
  discrepancia numérica.
- **El mismo patrón puede repetirse fuera de 5.Cinco**: solo cuatro fichas más de Galicia usan `edad`
  como condición de colectivo, y tres de ellas fallan con el defecto 40 —
  `5.Seis/discapacidadMayores65AyudaTercerasPersonas` (`edad ≥ 65`),
  `5.Siete/alquilerViviendaHabitual` y `5.Siete/alquilerViviendaHabitualDosOMasHijosMenores`
  (`edad ≤ 35`). No he podido comprobar si sus casos ciegos declaran `edad`, porque el informe solo
  guarda los casos discrepantes (`galicia-ciclo.json` da el número de casos, no su contenido, y no hay
  `galicia-ciegos.json`). Queda abierto; el arreglo A lo detectaría en toda la comunidad.

## Anexo: cómo se reproduce

Sonda en `/tmp`, fuera del árbol versionado (no se ha añadido ningún fichero Lean al repo):

```bash
cd <worktree>
lake build LeyEspanola.Territorial.Fichas.Galicia
cat > /tmp/g2/probe.lean <<'LEAN'
import LeyEspanola.Territorial.Fichas.Galicia
open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.Fichas.Galicia
namespace LeyEspanola.Territorial.Fichas.Galicia
example : cuidadoHijosMenores.importe
    { edad := 2, gasto := euros 1200, baseImponible := euros 22000,
      cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
-- … las cinco restantes, con los datos de la tabla de la sección 4
example : cuidadoHijosMenores.importe
    { gasto := euros 1200, baseImponible := euros 22000,
      cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = 0 := by decide
end LeyEspanola.Territorial.Fichas.Galicia
LEAN
lake env lean /tmp/g2/probe.lean   # sin salida y código 0 = las ocho comprobaciones pasan
```

Y en Python, con el propio evaluador del pipeline (sin llamar a ningún modelo):

```bash
cd <worktree>/pipeline
python3 -c "
import json, sys; sys.path.insert(0, '.')
from modelo import de_json; from ciegos import situacion
d = {x['id']: de_json(x) for x in json.load(open('fichas/galicia/5.Cinco.json'))['deducciones']}
caso = {'gasto': 1200, 'unidades': 1, 'base_imponible': 22000}
print(d['cuidadoHijosMenores'].importe(situacion(caso)) / 100)              # 0.0
print(d['cuidadoHijosMenores'].importe(situacion({**caso, 'edad': 2})) / 100)  # 360.0
"
```

## Fuentes citadas

- Norma: Decreto Legislativo 1/2011, de 28 de julio (texto refundido de tributos cedidos de Galicia),
  art. 5.Cinco — `fuentes/es/BOE-A-2011-18161.md:301-313`, corte de vigencia 2025-12-31,
  SHA-256 `6271fa5f…`.
- AEAT, Manual práctico de Renta 2025, «Por cuidado de hijos menores» —
  `fuentes/contraste/aeat-irpf-2025-galicia.md:205-230` (SHA-256 `b4f6aba5…`, descargado 2026-12-10).
- Versión oficial hecha a mano: `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean:455-545` y
  `:960-1000` (`criterioDeLaAEATPorDefecto`, `criterioDeLaAEAT_frenteALasLecturasExtensivas`).
