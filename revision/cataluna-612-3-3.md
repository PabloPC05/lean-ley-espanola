# Art. 612-3.3 del Código tributario de Cataluña: en la declaración conjunta, ¿basta una circunstancia?

Informe del átomo **C1** (solo investigación) de la flota W1-C de Cataluña, 10 de diciembre de 2026.
El arreglo lo aplica el átomo **C2** sobre `LeyEspanola/Territorial/DeduccionesIRPFCataluna.lean`.
En esta rama no se ha tocado ningún `.lean`.

- **Duda:** el art. 612-3.3 dice «si alguno de los declarantes se encuentra en alguna de las
  circunstancias especificadas por la letra a del apartado 1 **y** por el apartado 2». ¿La «y»
  enumera dos fuentes de circunstancias (basta una) o exige que concurran las dos (una de la letra a)
  **y** la pertenencia a familia numerosa o monoparental del apartado 2)?
- **Decisión: basta una.** Las tres fuentes coinciden; no hay discrepancia que resolver.
- **Efecto en el caso que pidió el hilo:** matrimonio en conjunta, un cónyuge de 34 años, 40.000 € de
  base imponible general más la del ahorro menos el mínimo, 12.000 € de alquiler. Con «basta una», el
  límite de base es el de la unidad familiar (45.000 €) y la deducción es el tope de **1.000 €**; con
  «hacen falta las dos», el límite sería el individual de 30.000 € y la deducción sería **0 €**.

## 1. La ley

**Texto vigente con efectos de 1 de enero de 2025** — libro sexto del Código tributario de Catalunya,
art. 612-3.3 (`BOE-A-2024-6951`, texto consolidado; última actualización de 13 de julio de 2026):

> «En el caso de tributación conjunta, si alguno de los declarantes se encuentra en alguna de las
> circunstancias especificadas por la letra a del apartado 1 y por el apartado 2, el importe máximo de
> la deducción es de 1.000 euros y el de la suma de la base imponible general y del ahorro, menos el
> mínimo personal y familiar, de la unidad familiar es de 45.000 euros.»

Los dos apartados a los que remite son alternativos por su propia estructura: la letra a) del
apartado 1 son cuatro situaciones personales («Tener 35 años o menos en la fecha de devengo del
impuesto», «Haber estado en paro 183 días o más durante el ejercicio», «Tener un grado de discapacidad
igual o superior al 65 %» y «Ser viudo o viuda y tener 65 años o más») y el apartado 2 es la
pertenencia a familia numerosa o monoparental, que da ya por sí el mismo tope de 1.000 € («Los
contribuyentes pueden deducir el 10 %, hasta un máximo de 1.000 euros anuales, [...] siempre que en la
fecha de devengo pertenezcan a una familia numerosa o monoparental y cumplan el requisito establecido
por la letra b del apartado 1»).

Dato que descarta una lectura histórica: la «y por el apartado 2» **no** la añadió la reforma de 2025.
La redacción original, publicada el 14 de marzo de 2024, ya decía «por la letra a del apartado 1 y por
el apartado 2»; lo que cambió en 2025 fueron solo las cifras (600 € y 30.000 € → 1.000 € y 45.000 €).
Fuente: `BOE-A-2024-6951` en su redacción original,
<https://www.boe.es/buscar/act.php?id=BOE-A-2024-6951&tn=1&p=20240314> (consultado el 10-12-2026).

## 2. La AEAT: Manual práctico de Renta 2025

Manual práctico de Renta 2025, parte 2.ª (deducciones autonómicas), Comunidad Autónoma de Cataluña,
«Por alquiler de la vivienda habitual» (página actualizada el 17 de marzo de 2026):
<https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-cataluna/alquiler-vivienda-habitual.html>

La frase de la tributación conjunta la coloca **dentro del apartado «A. En general»**, es decir,
referida solo a las cuatro situaciones de la letra a) del apartado 1, y no a la familia numerosa:

> «En el caso de tributación conjunta, si alguno de los declarantes se encuentra en alguna de las
> situaciones anteriores, el límite máximo de la deducción será de 1.000 euros anuales.»

Y el límite de base lo da sin condicionarlo a la familia numerosa, con los dos importes del
apartado 3:

> «Que la suma de las bases imponibles general y del ahorro del contribuyente menos el mínimo personal
> y familiar [...] no supere las siguientes cuantías: 30.000 euros, en tributación individual. 45.000
> euros, en tributación conjunta.»

**Precedente del mismo manual con la redacción anterior del precepto** (manual de Renta 2023,
«10.9.4. Per lloguer de l'habitatge habitual»,
<https://sede.agenciatributaria.gob.es/Sede/ca_es/ayuda/manuales-videos-folletos/manuales-ayuda-presentacion/irpf-2023/10-cumplimentacion-irpf-deducciones-autonomicas/10_9-cataluna/10_9_4-alquiler-vivienda-habitual.html>),
que resolvía la misma «y» sin ambigüedad:

> «En tributació conjunta n'hi haurà prou que un dels cònjuges compleixi els requisits exigits.»

y, para el apartado 2, con todas las letras:

> «l'import màxim deduïble s'elevarà a 600 euros, sense que sigui necessari, en aquest cas, que es
> compleixin cap de les situacions establertes en el punt 1 anterior.»

## 3. La ATC: Agència Tributària de Catalunya

«Deduccions del tram autonòmic de l'IRPF», deducciones para el ejercicio 2025, «3. Per lloguer de
l'habitatge habitual»: <https://atc.gencat.cat/ca/tributs/irpf/deduccions-tram-irpf/> (consultado el
10-12-2026).

Su «3.1 Règim general» da el tope y el límite de base conjuntos como el régimen de las situaciones de
la letra a), sin pedir familia numerosa:

> «En cas de lloguer de l'habitatge habitual les persones contribuents poden deduir el 10 %, fins a un
> màxim de 500 euros anuals (1.000 euros en cas de declaració conjunta), [...] sempre que compleixin
> els requisits següents: a. Que es trobin en alguna de les situacions següents: [...] b. Que llur
> base imposable total, menys el mínim personal i familiar no sigui superior a 30.000 euros anuals
> (45.000 euros anuals en cas de declaració conjunta).»

Y el «3.2 Famílies nombroses i famílies monoparentals» es un apartado propio, que no exige las
situaciones de la letra a):

> «En el cas de famílies nombroses i famílies monoparentals, les persones contribuents poden deduir el
> 10 %, fins a un màxim de 1.000 euros anuals, [...] sempre que en la data de meritació llur base
> imposable total, menys el mínim personal i familiar no sigui superior a 30.000 euros anuals.»

## 4. Por qué «basta una»

1. **Gramática.** «Alguna de las circunstancias» cuantifica la enumeración entera: si se pidieran las
   dos ramas a la vez, el texto tendría que decir «y además pertenezca a una familia numerosa», no
   «alguna de las circunstancias especificadas por … y por …». Y el apartado 2 ya se basta solo para
   dar los 1.000 €, de modo que la lectura conjuntiva no restringiría nada que el apartado 2 no diera
   ya, salvo el 45.000 €.
2. **Práctica administrativa.** Los dos organismos que liquidan el tributo leen la frase como
   disyuntiva y colocan el par (1.000 €, 45.000 €) en el régimen de la letra a) del apartado 1: la
   AEAT en el apartado «A. En general» de su manual y la ATC en su «3.1 Règim general».
3. **Efecto útil.** Con la lectura conjuntiva, el 45.000 € del apartado 3 no se aplicaría nunca a la
   pareja joven sin hijos, que es justo el supuesto al que el apartado 3 quiere responder, y quedaría
   reservado a las familias numerosas, que ya tienen los 1.000 € por el apartado 2.
4. **Discrepancias entre fuentes: ninguna en esta pregunta.** Las tres coinciden. (Hay una
   discrepancia menor, ajena a esta duda, en el apartado 6.)

Lectura adoptada: **`false`** en el criterio del modelo, es decir, basta una de las dos fuentes de
circunstancias.

## 5. Estado del modelo y cambio exacto que debe aplicar C2

El módulo **ya toma la lectura correcta**: `Criterios.condicionConjuntaExigeAmbasCircunstancias : Bool
:= false` (línea 202) y `DatosAlquiler.circunstanciaConjunta` (líneas 350-355) resuelven con
`d.cumpleCircunstancia p || d.familiaNumerosaOMonoparental`. Con 40.000 € de base y 12.000 € de
alquiler el modelo ya da 1.000 €, y con el criterio contrario, 0 € (caso que ya existe en la
línea 445). **No hay cambio de semántica**: lo que falta es (a) que el docstring diga que la duda está
resuelta y con qué fuentes, y (b) el caso de regresión con el importe resultante.

Diff propuesto, compilado y revertido en esta rama (`git apply` sobre el commit 6ca928b):

```diff
--- a/LeyEspanola/Territorial/DeduccionesIRPFCataluna.lean
+++ b/LeyEspanola/Territorial/DeduccionesIRPFCataluna.lean
@@ -189,16 +189,20 @@ structure Criterios where
   /-- Art. 612-3.3: «si alguno de los declarantes se encuentra en alguna de las circunstancias
   especificadas por la letra a del apartado 1 y por el apartado 2, el importe máximo de la deducción
   es de 1.000 euros, y el de la suma de la base imponible general y del ahorro, menos el mínimo
-  personal y familiar, de la unidad familiar es de 45.000 euros». El texto no aclara si la «y» exige
-  que concurran una circunstancia de la letra a) y otra del apartado 2, o si solo enumera las dos
-  fuentes de circunstancias. `false` = basta una de las dos (lectura adoptada); `true` = exige que
-  concurran ambas.
+  personal y familiar, de la unidad familiar es de 45.000 euros». La «y» no dice si exige que
+  concurran una circunstancia de la letra a) y otra del apartado 2 o si solo enumera las dos fuentes
+  de circunstancias. `false` = basta una de las dos (lectura adoptada, que es la de la AEAT y la de la
+  Agència Tributària de Catalunya); `true` = exige que concurran ambas.
   Caso: matrimonio en declaración conjunta, un cónyuge de 34 años, sin familia numerosa ni
-  monoparental y con una base imponible menos el mínimo de 40.000 €: con `false` el límite de base es
-  el de 45.000 € de la unidad familiar y la deducción alcanza el 10 % del alquiler con el tope de
-  1.000 €; con `true` el límite sigue siendo el individual de 30.000 €, la base lo supera y la
-  deducción es cero.
-  Fuente: [Cataluña 612-3.3] y [Cataluña 612-3.1.b)] (BOE-A-2024-6951). -/
+  monoparental, con 12.000 € de alquiler y una base imponible menos el mínimo de 40.000 €: con
+  `false` el límite de base es el de 45.000 € de la unidad familiar y la deducción es de 1.000 €; con
+  `true` el límite sigue siendo el individual de 30.000 €, la base lo supera y la deducción es cero.
+  Fuente: [Cataluña 612-3.3] (BOE-A-2024-6951); Manual práctico de Renta 2025 de la AEAT, Cataluña,
+  «Por alquiler de la vivienda habitual»: «En el caso de tributación conjunta, si alguno de los
+  declarantes se encuentra en alguna de las situaciones anteriores, el límite máximo de la deducción
+  será de 1.000 euros anuales»; Agència Tributària de Catalunya, «Deduccions del tram autonòmic de
+  l'IRPF», «3.1 Règim general»: «fins a un màxim de 500 euros anuals (1.000 euros en cas de declaració
+  conjunta)». -/
   condicionConjuntaExigeAmbasCircunstancias : Bool := false
   /-- Art. 612-1.3: «La deducción por adopción es incompatible con la deducción por acogimiento». El
   precepto no dice qué ocurre cuando en el período concurren un hijo adoptado y otro acogido.
@@ -346,7 +350,12 @@ def DatosAlquiler.tieneDerecho (d : DatosAlquiler) (p : ParametrosAlquiler) : Bo
 
 /-- [Cataluña 612-3.3] ¿Concurre en la unidad familiar alguna de las circunstancias que elevan el tope
 y el límite de base en la tributación conjunta? La «y» del precepto se resuelve con
-`Criterios.condicionConjuntaExigeAmbasCircunstancias`. -/
+`Criterios.condicionConjuntaExigeAmbasCircunstancias`, y en la lectura adoptada basta una de las dos
+fuentes de circunstancias: el Manual práctico de Renta 2025 de la AEAT sitúa la frase «si alguno de
+los declarantes se encuentra en alguna de las situaciones anteriores» en el régimen general de la
+letra a) del apartado 1, y la Agència Tributària de Catalunya da el tope de 1.000 € y la base de
+45.000 € como el régimen de esa misma letra en la declaración conjunta, con el apartado 2 en un
+apartado propio para las familias numerosas y monoparentales. -/
 def DatosAlquiler.circunstanciaConjunta (d : DatosAlquiler) (c : Criterios)
     (p : ParametrosAlquiler) : Bool :=
   if c.condicionConjuntaExigeAmbasCircunstancias then
@@ -445,6 +454,18 @@ example :
         tributacionConjunta := true } { condicionConjuntaExigeAmbasCircunstancias := true } =
       0 := by decide
 
+/-- [Cataluña 612-3.3] En la declaración conjunta basta con que uno de los declarantes esté en alguna
+de las circunstancias de la letra a) del apartado 1: el matrimonio de 40.000 € de base imponible menos
+el mínimo, con un cónyuge de 34 años y 12.000 € de alquiler, tiene el límite de base de 45.000 € de la
+unidad familiar y deduce el tope de 1.000 €, sin pertenecer a una familia numerosa ni monoparental.
+Fuente: [Cataluña 612-3.3] (BOE-A-2024-6951); Manual práctico de Renta 2025 de la AEAT, Cataluña, «Por
+alquiler de la vivienda habitual»; Agència Tributària de Catalunya, «Deduccions del tram autonòmic de
+l'IRPF», «3.1 Règim general». -/
+example :
+    importeAlquiler
+      { edad := 34, gastoAlquiler := euros 12000, baseImponibleMenosMinimo := euros 40000,
+        tributacionConjunta := true } = euros 1000 := by decide
+
 /-- [Cataluña 612-3] La reforma de 2025 elevó los topes: con 8.000 € de alquiler y familia numerosa,
 la redacción de 2024 se queda en 600 € y la vigente da los 800 € del 10 %. -/
 example :
```

El `example` nuevo es el caso del hilo: 10 % de 12.000 € son 1.200 €, y el tope de 1.000 € del
apartado 3 se aplica porque el cónyuge de 34 años está en la letra a) del apartado 1 y la base de la
unidad familiar (40.000 €) no supera los 45.000 €. El contraste con la otra lectura ya está en la
línea 445 (`{ condicionConjuntaExigeAmbasCircunstancias := true }` → 0 €), así que las dos ramas
quedan probadas por el kernel.

**Verificación hecha:** con el diff aplicado, `lake build
LeyEspanola.Territorial.DeduccionesIRPFCataluna` «Build completed successfully (7 jobs)»; después se
revirtió el fichero y el árbol quedó limpio.

## 6. Lo que C2 tiene que arrastrar, y un cabo suelto que no debe tocar

- **`auditoria/CE.md` hay que regenerarlo.** El informe se genera de los docstrings y del recuento de
  `example`, así que cualquier cambio en este módulo lo deja desfasado: comprobado con el diff
  aplicado, `python3 -I scripts/auditoria.py --check --ley CE` falla con 10 líneas de diferencia
  (`Casos (example)`: 29304 → 29305; fila del módulo `| 43 | 90 |` → `| 43 | 91 |`; y cuatro
  referencias `Dónde:` que se mueven: `:203` → `:207`, `:373` → `:382`, `:568` → `:589` y una más).
  Se arregla con `python3 -I scripts/auditoria.py --ley CE`. Sin eso, `scripts/comprobar.sh
  LeyEspanola.Territorial.DeduccionesIRPFCataluna` no acaba en `OK` por el paso «Auditoría
  sincronizada con los docstrings».
- **`revision/decisiones-pendientes-flota2.md` §4.3 (línea 147)** puede cerrarse: la recomendación era
  mantener `false`, y ahora tiene respaldo documental (AEAT y ATC) en vez de ser solo una preferencia.
  `revision/cobertura/a5.md:138` cita el mismo criterio y no necesita cambio.
- **Cabo suelto, fuera del alcance de C2:** la ATC da para las familias numerosas o monoparentales, en
  la declaración conjunta, el límite de base de **30.000 €** (su «3.2»), mientras que el art. 612-3.3
  literal da **45.000 €** a la unidad familiar siempre que alguno de los declarantes esté en las
  circunstancias «del apartado 2». El modelo sigue la ley (45.000 €). Es una divergencia de resumen
  administrativo, no afecta a esta duda y no conviene tocarla sin abrir otro átomo.
