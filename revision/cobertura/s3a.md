# s3a — ISD y Patrimonio 2025 en ocho CCAA: Andalucía, Aragón, Asturias, Illes Balears, Canarias, Cantabria, Castilla-La Mancha, Castilla y León

Inventario de cobertura (no se formaliza nada). Contraste contra `LeyEspanola/Territorial/ISDyIPAutonomico.lean`
(Andalucía, ISD sucesiones + donaciones e IP) y `LeyEspanola/Territorial/ISDyIPAutonomicoResto.lean`
(las otras siete: **solo sucesiones** en ISD, más IP), sobre los motores estatales
`LeyEspanola/ISD/SucesionesYDonaciones.lean` (arts. 20, 21, 22 LISD), `LeyEspanola/Patrimonio/ImpuestoPatrimonio.lean`
(arts. 28, 30, 31 LIP) y `LeyEspanola/Patrimonio/GrandesFortunas.lean` (ITSGF).

## 0. Cómo se ha fijado el texto de 2025

El BOE consolidado está hoy (2026-12-09) actualizado a 2026. Para cada norma he descargado el texto íntegro de la
API de legislación consolidada y he seleccionado, **bloque a bloque**, la `<version>` con `fecha_vigencia` máxima
**≤ 20251231**:

```
curl -s -H 'Accept: application/xml' \
  https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/<ID>/texto
```

Vista por fecha para lectura humana: `https://www.boe.es/buscar/act.php?id=<ID>&p=20251231&tn=1#<artículo>`.
`fecha_actualizacion` de los metadatos = fecha del consolidado que sirve la API hoy, no la del texto de 2025.

Normas usadas (id BOE, `fecha_actualizacion` de metadatos, URL):

| CCAA | Norma | id | `fecha_actualizacion` | URL |
|---|---|---|---|---|
| Andalucía | Ley 5/2021, de 20 de octubre, de Tributos Cedidos de Andalucía | `BOE-A-2021-17915` | 20260116 | https://www.boe.es/buscar/act.php?id=BOE-A-2021-17915&p=20251231&tn=1 |
| Aragón | DLeg 1/2005, de 26 de septiembre, texto refundido de tributos cedidos | `BOA-d-2005-90006` | 20250717 | https://www.boe.es/buscar/act.php?id=BOA-d-2005-90006&p=20251231&tn=1 |
| Asturias | DLeg 2/2014, de 22 de octubre, texto refundido de tributos cedidos | `BOE-A-2015-945` | 20260209 | https://www.boe.es/buscar/act.php?id=BOE-A-2015-945&p=20251231&tn=1 |
| Illes Balears | DLeg 1/2014, de 6 de junio, texto refundido de tributos cedidos | `BOE-A-2014-6925` | 20260724 | https://www.boe.es/buscar/act.php?id=BOE-A-2014-6925&p=20251231&tn=1 |
| Canarias | DLeg 1/2009, de 21 de abril, texto refundido de tributos cedidos | `BOC-j-2009-90008` | 20260814 | https://www.boe.es/buscar/act.php?id=BOC-j-2009-90008&p=20251231&tn=1 |
| Cantabria | DLeg 62/2008, de 19 de junio, texto refundido de la Ley de Medidas Fiscales | `BOCT-c-2008-90028` | 20260514 | https://www.boe.es/buscar/act.php?id=BOCT-c-2008-90028&p=20251231&tn=1 |
| Castilla-La Mancha | Ley 8/2013, de 21 de noviembre, de Medidas Tributarias | `BOE-A-2014-1368` | 20261110 | https://www.boe.es/buscar/act.php?id=BOE-A-2014-1368&p=20251231&tn=1 |
| Castilla y León | DLeg 1/2013, de 12 de septiembre, texto refundido de tributos cedidos | `BOCL-h-2013-90254` | 20240717 | https://www.boe.es/buscar/act.php?id=BOCL-h-2013-90254&p=20251231&tn=1 |

Nota sobre Andalucía: la disposición derogatoria única de la Ley 5/2021 deroga el DLeg 1/2018 (que sigue
publicado en el BOE con `id=BOJA-b-2018-90363`) salvo sus arts. 34, 35, 39 y 40, ya derogados. La norma vigente
en 2025 es la Ley 5/2021.

## 1. Lo que el repositorio ya modela (y sus límites estructurales)

Ambos módulos autonómicos reducen el ISD a un único eje —el **parentesco**— y dejan fuera, por declaración
expresa en el docstring, el resto de instrumentos (vivienda habitual, empresa familiar, participaciones,
discapacidad, seguros de vida, patrimonio cultural, donaciones en metálico). Además, tres piezas del cálculo
están fijadas a la norma estatal y **no son parámetro** en ninguno de los dos módulos:

- **Tarifa**: siempre `cuotaIntegraEstatal` (art. 21.2 LISD). Ninguna de las ocho escalas autonómicas está
  transcrita, ni siquiera como parámetro.
- **Coeficientes multiplicadores**: `cuotaTributaria` (`LeyEspanola/ISD/SucesionesYDonaciones.lean:1827`) llama
  a `coeficienteEstatal` (art. 22.2 LISD, `:1796`), que es una función total sobre `(TramoPatrimonio × GrupoParentesco)`.
  No hay campo para coeficientes propios: Andalucía (art. 38) y Baleares (art. 34) tienen tabla propia y en ambos
  casos el resultado cambia (ver DISCREPANCIAS).
- **Error de salto** (art. 22.2, párrafo 2.º LISD): no se aplica.

Consecuencia: **toda tarifa propia y todo coeficiente propio es FALTA estructural**, y una tarea que los formalice
tiene que abrir primero un campo en `ParametrosISD` (`escala : Option (List Tramo)` y
`coeficientes : Option (TramoPatrimonio → GrupoParentesco → Diezmilesimas)`), no solo transcribir números.

En el Impuesto sobre el Patrimonio el diseño sí es paramétrico (`ParametrosIP.minimoExento`,
`bonificacionPB`, `escalaAutonomica`; `ParametrosIPResto.regimen`), pero solo se ha transcrito la escala
valenciana: las escalas autonómicas de Andalucía (art. 25) y Asturias (art. 10) están declaradas fuera y las
demás Comunidades de este informe no tienen escala propia vigente en 2025.


---

## 2. Andalucía — Ley 5/2021, de 20 de octubre, de Tributos Cedidos de Andalucía (`BOE-A-2021-17915`)

Vigente en 2025 sin cambios de fondo: el bloque `a2-10` (art. 28) tiene una sola versión (2022-01-01); los
cambios de 2025 afectan a la tasa fiscal sobre el juego (art. 52) y al IP por la DT quinta.

### 2.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 26 equiparaciones (parejas de hecho inscritas ≡ cónyuge; acogimiento permanente ≡ adoptado/adoptante) | **FALTA** | — (`Parentesco` de `ISDyIPAutonomico.lean:145` no tiene caso de equiparación) | art. 26 |
| Art. 27 vivienda habitual *mortis causa*: 99 % (estatal 95 %) | **FALTA** | — | art. 27 |
| Art. 28.1.a) y b) parentesco Grupos I y II: 1.000.000 € | **FORMALIZADO** | `ISDyIPAutonomico.lean:708` `andaluciaSucesiones` (`importe := euros 1000000`, `sustituyeALaEstatal := true`) | art. 28.1 |
| Art. 28.1.c) Grupo III: 10.000 € | **PARCIAL / DISCREPANCIA** | `andaluciaSucesiones` no asigna `reduccionColateral`: aplica 7.993,46 € estatales | art. 28.1.c) |
| Art. 29 discapacidad: 250.000 € (33-64 %) / 500.000 € (≥ 65 %), compatible con el art. 28 | **FALTA** | — | art. 29 |
| Art. 30 empresa individual / negocio profesional 99 % (Grupos I-IV, con requisito laboral para el IV) | **FALTA** | — | art. 30 |
| Art. 31 participaciones en entidades 99 % (5 % individual / 20 % familiar, funciones de dirección) | **FALTA** | — | art. 31 |
| Art. 32 donación de dinero a descendientes para vivienda habitual: 99 %, base máx. 150.000 € (250.000 € discapacidad) | **FALTA** | — | art. 32 |
| Art. 33 donación de vivienda habitual: 99 %, base máx. 150.000 € (250.000 €) | **FALTA** | — | art. 33 |
| Art. 34 donación de dinero para constituir/ampliar empresa: 99 %, tope 1.000.000 € | **FALTA** | — | art. 34 |
| Art. 35 empresa individual / negocio profesional *inter vivos* 99 % | **FALTA** | — | art. 35 |
| Art. 36 participaciones *inter vivos* 99 % | **FALTA** | — | art. 36 |
| Art. 37 **tarifa propia** (11 tramos, 7 % → 26 %; cuota 0 / 560 / 1.120 / 2.620 / 5.020 / 7.820 / 12.620 / 21.620 / 31.620 / 75.620 / 171.620) | **FALTA** | `ISDyIPAutonomico.lean:413` liquida con `cuotaIntegraEstatal` | art. 37 |
| Art. 38 **coeficientes propios** I-II 1,0 / III 1,5 / IV 1,9, sin tramos de patrimonio preexistente | **FALTA / DISCREPANCIA** | `ISDyIPAutonomico.lean:417` usa `coeficienteEstatal` | art. 38 |
| Art. 39 bonificación 99 % de la cuota tributaria *mortis causa*, Grupos I y II | **FORMALIZADO** | `andaluciaSucesiones` (`bonificacionMenor21/Mayor21/Conyuge/Ascendiente := { pb := 9900 }`) | art. 39 |
| Art. 40 bonificación 99 % *inter vivos*, Grupos I y II, con documento público y justificación de fondos | **PARCIAL** | `andaluciaDonaciones:725` aplica el 99 %, pero sin el requisito de documento público ni el de origen de fondos, y con la reducción del art. 28 (ver DISCREPANCIA s3a-D1) | art. 40 |
| Art. 68 plazo de autoliquidación en **donaciones**: 2 meses desde el día siguiente al devengo | **FALTA** | — | art. 68 |

### 2.2 Impuesto sobre el Patrimonio

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 24 mínimo exento del contribuyente con discapacidad: 1.250.000 € (33-64 %) / 1.500.000 € (≥ 65 %) | **FALTA** | `ISDyIPAutonomico.lean:813` `parametrosIPAndalucia.minimoExento := none` | art. 24 |
| Art. 25 **escala propia** de 8 tramos, 0,20 % → 2,50 % (cuotas 334,30 / 835,60 / 2.506,85 / 8.523,35 / 25.904,35 / 71.362,35 / 183.670,35) | **FALTA** | `parametrosIPAndalucia.escalaAutonomica := none` | art. 25 |
| Art. 25 bis bonificación general del 100 % (Decreto-ley 7/2022) | **FORMALIZADO** | `parametrosIPAndalucia.bonificacionPB := 10000` | art. 25 bis |
| **DT quinta** (redacción de la DF 5.4 de la Ley 7/2024): mientras esté vigente el ITSGF quedan sin efecto el art. 25 (escala) y el art. 25 bis (100 %), y en su lugar se bonifica la diferencia entre la cuota del IP y la del ITSGF | **FALTA / DISCREPANCIA** | el modelo aplica el 100 % del art. 25 bis, que en 2025 no rige; `ParametrosIPResto` sí tiene `regimen := .nivelacionConITSGF` para Cantabria, Murcia y La Rioja | DT quinta |

### 2.3 Discrepancias de Andalucía

- **s3a-D1.** `andaluciaDonaciones` (`ISDyIPAutonomico.lean:725`) hereda de `andaluciaSucesiones` la reducción
  de 1.000.000 € del art. 28. El art. 28 se titula «por la adquisición *mortis causa* por personas con
  parentesco» y su apartado 1 dice «en el supuesto de adquisiciones *mortis causa*»: **no alcanza a las
  donaciones**. Caso: donación de 200.000 € de un padre a un hijo en escritura pública. Oficial: base 200.000 €,
  sin reducción por parentesco, tarifa del art. 37 → 31.620 € (hasta 200.000) × coeficiente 1,0 = 31.620 €, menos
  la bonificación del 99 % del art. 40 → **316,20 €**. Modelo: reduce 1.000.000 € > base, base liquidable 0 →
  **0 €**.
- **s3a-D2.** Grupo III (colateral de 2.º/3.er grado). Caso: herencia de 300.000 € a un hermano, patrimonio
  preexistente 100.000 €. Oficial: reducción 10.000 € (art. 28.1.c), tarifa propia (hasta 200.000 → 31.620 + 22 %
  de 90.000 = 19.800) = 51.420 €, coeficiente 1,5 (art. 38) → **77.130,00 €**. Modelo: reducción estatal
  7.993,46 €, tarifa estatal (hasta 239.389,13 → 40.011,04 + 25,50 % de 52.617,41 = 13.417,44) = 53.428,48 €,
  coeficiente estatal 1,5882 → **84.855,11 €**. Diferencia 7.725,11 € de más en el modelo.
- **s3a-D3.** IP: la DT quinta desplaza en 2025 la bonificación del 100 % del art. 25 bis por la nivelación con el
  ITSGF. La carga conjunta coincide (por eso el modelo «no se equivoca» en la suma), pero atribuye al Patrimonio
  una cuota de 0 € cuando en 2025 el contribuyente paga el IP y el ITSGF por diferencia. Es el mismo defecto que
  el docstring de `ISDyIPAutonomicoResto` reconoce para el diseño de nivelación, aquí no aplicado a Andalucía.

---

## 3. Aragón — DLeg 1/2005, de 26 de septiembre, texto refundido de tributos cedidos (`BOA-d-2005-90006`)

Ojo: **diez bloques** del texto refundido tienen una versión con efectos **2025-07-08** (Ley 3/2025, de 27 de junio, `BOE-A-2025-14790`). El texto
extraído es el de 31-12-2025; los arts. 131-3, 131-4, 131-6, 132-1, 132-3 y 133-3 cambiaron dentro de 2025. El
cambio de 2025 en el 131-6 y el 133-3 es de redacción de requisitos (trabajador a jornada completa, cinco años de
plantilla); no altera importes. El art. 131-13 (**Condiciones de aplicación de los beneficios fiscales en
Sucesiones**) quedó **derogado** por la DD única.2 de la Ley 3/2025, con efectos 8-7-2025: quien formalice los
beneficios aragoneses no debe exigir el requisito de permanencia que imponía.

### 3.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 131-1 hijos del causante **menores de edad**: 100 % de la base, tope 3.000.000 € | **FALTA** | — (el modelo solo aplica a los menores el art. 131-5) | art. 131-1 |
| Art. 131-2 discapacidad ≥ 65 %: 100 % de la base, sin tope | **FALTA** | — | art. 131-2 |
| Art. 131-3 empresa individual / negocio profesional *mortis causa*: 99 % (cónyuge y descendientes) | **FALTA** | — | art. 131-3 |
| Art. 131-4 participaciones *mortis causa*: 99 % (participación 10 % individual / 20 % familiar) | **FALTA** | — | art. 131-4 |
| Art. 131-5 cónyuge, ascendientes y descendientes: **100 % de la base** con doble límite — solo si el resto de reducciones < 500.000 € y tope conjunto 500.000 €, con el carácter de **propia** (art. 48 Ley 22/2009) | **PARCIAL** | `ISDyIPAutonomicoResto.lean:843` `reduccionAragonesa` (`porcentajePB := 10000`, `topeConjunto := some 500000`) | art. 131-5.1 |
| Art. 131-5.2 +150.000 € por cada hijo menor que conviva con el cónyuge | **FALTA** | — | art. 131-5.2 |
| Art. 131-5.3 límite conjunto por línea recta descendente, en proporción a las bases liquidables previas | **FALTA** | — | art. 131-5.3 |
| Art. 131-5.4 hijos del cónyuge | **FALTA** | — | art. 131-5.4 |
| Art. 131-5.5 discapacidad 33-64 %: límites de 575.000 € | **FALTA** | — | art. 131-5.5 |
| Art. 131-5.6/7 minoraciones por donaciones previas (arts. 132-2 y 132-8, y 65 % de las bases bonificadas del art. 132-6) | **FALTA** | — (declarado en «No formalizado») | art. 131-5.6 y .7 |
| Art. 131-6 empresa/participaciones para causahabientes distintos del cónyuge y descendientes: 99 % | **FALTA** | — | art. 131-6 |
| Art. 131-7 creación de empresas y empleo: 99 % | **FALTA** | — | art. 131-7 |
| Art. 131-8 vivienda habitual *mortis causa*: **100 %** (estatal 95 %), límite 200.000 €, permanencia 5 años | **FALTA** | — | art. 131-8 |
| Art. 131-9 hermanos: 15.000 € (mejora del art. 20.2.a LISD) | **FORMALIZADO** | `aragonSucesiones:852` (`reduccionHermano := { importe := euros 15000, sustituyeALaEstatal := true }`) | art. 131-9 |
| Art. 131-10 bonificación del **65 %** de la cuota por la vivienda habitual, si el valor ≤ 300.000 € | **FALTA** | — | art. 131-10 |
| Art. 131-11 víctimas de terrorismo o violencia de género: 100 % | **FALTA** | — | art. 131-11 |
| Art. 131-12 bonificación del **99 %** de la cuota, Grupo I (menores de 21) | **FORMALIZADO** | `aragonSucesiones` (`bonificacionMenor21 := { pb := 9900 }`) | art. 131-12 |
| Art. 132-1 empresa / negocio profesional *inter vivos*: 99 % | **FALTA** | — (`ISDyIPAutonomicoResto` no modela donaciones en ninguna CCAA) | art. 132-1 |
| Art. 132-2 **cónyuge e hijos**: 100 % de la base, tope 100.000 € en cinco años; nietos si premuere el progenitor | **FALTA** | — | art. 132-2 |
| Art. 132-3 / 132-4 participaciones *inter vivos*: 99 % | **FALTA** | — | arts. 132-3, 132-4 |
| Art. 132-5 creación de empresas y empleo *inter vivos*: 99 % | **FALTA** | — | art. 132-5 |
| Art. 132-6 bonificación del **99 %**, Grupo II, si la base imponible ≤ 500.000 € (cómputo de cinco años) | **FALTA** | — | art. 132-6 |
| Art. 132-8 hijos: donación de dinero o inmueble para **primera vivienda habitual** en Aragón: 100 %, tope 300.000 €, patrimonio preexistente ≤ 100.000 € | **FALTA** | — | art. 132-8 |
| Art. 132-9 bonificación del 99 %, Grupo I *inter vivos* | **FALTA** | — | art. 132-9 |
| Art. 133-1.3 plazo: **6 meses** *mortis causa*; **1 mes** donaciones, con prórroga al primer día hábil | **FALTA** | — | art. 133-1.3 |
| Art. 133-4 opción expresa por el régimen de reducciones estatal o el autonómico en período voluntario | **FALTA** | — | art. 133-4 |

Tarifa y coeficientes: **Aragón no tiene escala ni coeficientes propios** (no hay precepto en el texto refundido;
búsqueda de «tarifa» y «coeficiente multiplicador» en el capítulo III sin resultados). Se liquidan con los del
Estado, como hace el modelo. **Sin discrepancia.**

### 3.2 Impuesto sobre el Patrimonio (capítulo V, arts. 150-1 y 150-2)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 150-1 bonificación del 99 % de la parte de cuota del patrimonio protegido de personas con discapacidad, límite 300.000 € | **FALTA** | — (declarado en «No formalizado» del docstring) | art. 150-1 |
| Art. 150-2 mínimo exento: **700.000 €** en obligación personal (idéntico al estatal) | **FORMALIZADO por equivalencia** | `ISDyIPAutonomicoResto.lean:1094` `parametrosIPAragon` (`minimoExento := none` → 700.000 € estatales), pero **sin citar el art. 150-2** | art. 150-2 |

No hay escala ni bonificación general aragonesa: el modelo acierta el resultado, pero la norma propia que fija el
mínimo (art. 150-2) no se cita, y la única bonificación real (art. 150-1) falta.

### 3.3 Discrepancia de Aragón

- **s3a-D4.** Los hijos **menores de edad** del causante no reciben en el modelo la reducción del art. 131-1.
  Caso: herencia de 1.000.000 € a un hijo de 10 años, sin más reducciones. Oficial: art. 131-1 → 100 % de la base
  con tope 3.000.000 €, luego la base liquidable es **0** (y el art. 131-5 no añade nada porque el resto de
  reducciones ya supera su límite). Modelo: aplica el art. 131-5 (500.000 €) → base liquidable **500.000 €**,
  cuota con la tarifa estatal ≈ 110.768,76 €, sin bonificación (la del art. 131-12 es solo para el Grupo I…
  que es este caso, así que pagaría el 1 % ≈ 1.107,69 €, todavía muy lejos de 0).

---

## 4. Principado de Asturias — DLeg 2/2014, de 22 de octubre, texto refundido de tributos cedidos (`BOE-A-2015-945`)

Asturias es la Comunidad con más instrumentos propios y la que más lejos está del modelo: **tres tarifas** y
coeficientes propios para el Grupo I. Los arts. 18 y 19 se reescribieron con efectos **2025-01-01**.

### 4.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 17 Grupos I y II: **300.000 €** en lugar de los 15.956,87 € del art. 20.2.a) LISD | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:864` `reduccionAsturiana` (`importe := euros 300000`, `sustituyeALaEstatal := true`), instanciada en `asturiasSucesiones:870` | art. 17 |
| Art. 17 bis vivienda habitual *mortis causa*: escala por valor real — 99 % hasta 90.000 €, 98 % hasta 120.000, 97 % hasta 180.000, 96 % hasta 240.000, 95 % por encima | **FALTA** | — | art. 17 bis |
| Art. 18 empresa individual, negocio profesional y participaciones *mortis causa*: reducción **propia del 4 %** adicional, compatible con el art. 20.2.c) LISD y aplicada después, con exención del art. 4.Ocho LIP, domicilio fiscal en Asturias y permanencia de cinco años | **FALTA** | — | art. 18 |
| Art. 18 bis explotaciones agrarias *mortis causa*: **99 %** y **95 %** según el supuesto | **FALTA** | — | art. 18 bis |
| Art. 18 ter empresa/participaciones *mortis causa* para otros causahabientes: **95 %** | **FALTA** | — | art. 18 ter |
| Art. 18 quáter bienes destinados a constituir/ampliar empresa *mortis causa*: **95 %** y **4 %** | **FALTA** | — | art. 18 quáter |
| Art. 19 / 19 bis / 19 ter / 19 quáter los mismos cuatro bloques en adquisiciones *inter vivos* | **FALTA** | — | arts. 19-19 quáter |
| Art. 20 donaciones dinerarias de ascendientes a descendientes para **primera vivienda protegida**: 95 %, base máx. 60.000 € (120.000 € si discapacidad ≥ 65 %) | **FALTA** | — | art. 20 |
| Art. 21.1 **tarifa general** propia: 7,65 % → 36,50 %, tramos de 8.000 € hasta 80.000 y cuotas 612,00 / 1.292,00 / 2.040,00 / 2.856,00 / 3.740,00 / 4.692,00 / 5.712,00 / 6.800,00 / 7.956,00 / 9.180,00 / 15.640,00 / 23.120,00 / 40.120,00 / 80.920,00 / 205.920,00 | **FALTA** | `ISDyIPAutonomicoResto` liquida con `cuotaIntegraEstatal` (art. 21.2 LISD) | art. 21.1 |
| Art. 21.2 **tarifa reducida para sucesiones de los Grupos I y II**: 21,25 % hasta 56.000 (11.900,00), 25,50 % hasta 216.000 (52.700,00), 31,25 % hasta 616.000 (177.700,00), 36,50 % en adelante | **FALTA** | — | art. 21.2 |
| Art. 21.3 **tarifa de donaciones para los Grupos I y II**: 2 % hasta 150.000 (3.000,00), 15 % hasta 300.000 (25.500,00), 25 % hasta 450.000 (63.000,00), 30 % hasta 600.000 (108.000,00), 36,50 % en adelante; exige documento público antes del plazo de autoliquidación y patrimonio del donatario ≤ 402.678,11 € (sin la vivienda habitual) | **FALTA** | — | art. 21.3 |
| Art. 22 **coeficientes propios del Grupo I**: 0,0000 / 0,0200 / 0,0300 / 0,0400 según patrimonio preexistente (es decir, 1,0000 / 1,0200 / 1,0300 / 1,0400); en lo demás, art. 22 LISD | **FALTA / DISCREPANCIA** | `cuotaTributaria` usa `coeficienteEstatal` (1,0000 / 1,0500 / 1,1000 / 1,1200 para el Grupo I) | art. 22 |
| Art. 23 bonificación del **100 %** de la cuota para contribuyentes con discapacidad ≥ 65 % en *mortis causa*, si el patrimonio preexistente ≤ 402.678,11 € | **FALTA** | — | art. 23 |
| Art. 24 equiparaciones (parejas estables de la Ley 4/2002 ≡ cónyuges; acogimiento permanente o preadoptivo ≡ adoptados/adoptantes), extensivas a los coeficientes del art. 22 LISD | **FALTA** | — | art. 24 |

Plazos: el texto refundido **no fija plazos propios** para el ISD (el capítulo III, arts. 17-24, no tiene precepto
de presentación). Rigen los estatales: seis meses *mortis causa* y treinta días en donaciones.

### 4.2 Impuesto sobre el Patrimonio (arts. 15 y 16)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 15 **escala propia** de 8 tramos: 0,22 % / 0,33 % / 0,56 % / 1,02 % / 1,48 % / 1,97 % / 2,48 % / 3,00 %, con cuotas 367,68 / 919,19 / 2.790,97 / 9.609,67 / 29.397,26 / 82.075,05 / 214.705,40 | **FALTA** | `ISDyIPAutonomicoResto.lean:1101` `parametrosIPAsturias` no fija escala (`none` → escala estatal) | art. 15 |
| Art. 16 bonificación del 99 % de la parte de cuota del patrimonio protegido de personas con discapacidad, **sin límite** (a diferencia de Aragón, que lo limita a 300.000 €) | **FALTA** | — | art. 16 |
| Mínimo exento: **no hay precepto autonómico**; rige el estatal de 700.000 € | **FORMALIZADO por omisión** | `parametrosIPAsturias.minimoExento := none` | LIP art. 28 |

### 4.3 Discrepancia de Asturias

- **s3a-D5.** Tarifa. Caso: un hijo de 30 años (Grupo II) hereda 500.000 € con patrimonio preexistente nulo.
  Oficial: art. 17 → reducción 300.000 €, base liquidable 200.000 €; tarifa del art. 21.2 → 11.900,00 + 25,50 % de
  144.000 = **48.620,00 €** (coeficiente estatal 1,0000). Modelo: base liquidable 200.000 €, tarifa estatal
  (hasta 159.634,83 → 23.063,25 + 21,25 % de 40.365,17 = 8.577,60) = **31.640,85 €**. El modelo deja de ingresar
  16.979,15 €.
- **s3a-D6.** Coeficientes del Grupo I: con un patrimonio preexistente de 500.000 €, el art. 22 asturiano da
  1,0200 y el modelo aplica 1,0500 (art. 22.2 LISD). Caso: cuota íntegra de 10.000 € → 10.200,00 € oficiales
  frente a 10.500,00 € del modelo.

---

## 5. Illes Balears — DLeg 1/2014, de 6 de junio, texto refundido de tributos cedidos (`BOE-A-2014-6925`)

Es el régimen más completo de los ocho: reducciones por parentesco, discapacidad, vivienda, seguros, empresa,
participaciones, patrimonio cultural, **dos tarifas** y **coeficientes propios por grupo y tramo**. El bloque
`a1315`/`a2-9` no cambia en 2025; el art. 36 bis sigue en la redacción de la DF 2.9 de la Ley 6/2025 (cambio de
2025 que solo afecta al requisito de valoración del inmueble).

### 5.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 21.a) Grupo I: 25.000 € + 6.250 € por año menor de 21, tope 50.000 € | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:889` `balearsSucesiones.reduccionMenor21` | art. 21.a) |
| Art. 21.b) Grupo II: 25.000 € | **FORMALIZADO** | `balearsSucesiones.reduccionMayor21/RestoDescendientes/Conyuge/Ascendiente` | art. 21.b) |
| Art. 21.c) Grupo III: 8.000 € | **FORMALIZADO** | `balearsSucesiones.reduccionHermano/ColateralTercerGrado/Afin` | art. 21.c) |
| Art. 21.d) **Grupo IV: 1.000 €** | **FALTA** | — (`Parentesco` de `ISDyIPAutonomico.lean` no tiene Grupo IV) | art. 21.d) |
| Art. 22 reducción por discapacidad | **FALTA** | — | art. 22 |
| Art. 23 reducción por vivienda habitual | **FALTA** | — | art. 23 |
| Art. 24 reducción por seguros sobre la vida | **FALTA** | — | art. 24 |
| Art. 25 bienes y derechos afectos a actividades económicas | **FALTA** | — | art. 25 |
| Art. 26 participaciones sociales en entidades | **FALTA** | — | art. 26 |
| Art. 27 regla de mantenimiento de la adquisición | **FALTA** | — | art. 27 |
| Art. 28 / 28 bis / 28 ter creación de empresas (dinero), empresas culturales, empresas deportivas | **FALTA** | — | arts. 28-28 ter |
| Art. 29 / 30 / 31 / 32 / 32 bis patrimonio histórico y cultural, transmisión consecutiva, explotación agraria, vehículos | **FALTA** | — | arts. 29-32 bis |
| Art. 33.1 **tarifa general *mortis causa***: 7,65 % → 34,00 %, con cuotas 612 / 1.292 / 2.040 / 2.856 / 3.740 / 4.692 / 5.712 / 6.800 / 7.956 / 9.180 / 15.640 / 23.120 / 40.120 / 80.920 / 199.920 | **FALTA** | liquida con `cuotaIntegraEstatal` | art. 33.1 |
| Art. 33.2 **tarifa de los Grupos I y II**: 1 % hasta 700.000 (7.000), 8 % hasta 1.000.000 (31.000), 11 % hasta 2.000.000 (141.000), 15 % hasta 3.000.000 (291.000), 20 % en adelante | **FALTA** | — | art. 33.2 |
| Art. 34 **cuota íntegra corregida**: coeficientes propios con tramos 400.000 / 2.000.000 / 4.000.000 y cuatro columnas — I y II 1,0000 / 1,0500 / 1,1000 / 1,2000; III consanguíneos 1,2706 / 1,3341 / 1,3977 / 1,5247; III por afinidad 1,6575 / 1,7000 / 1,7850 / 1,9550; IV 1,7000 / 1,7850 / 1,8700 / 2,0400 | **FALTA / DISCREPANCIA** | `cuotaTributaria` (art. 22.2 LISD: 1,0000 / 1,5882 / 2,0000, tramos 402.678,11 / 2.007.380,43 / 4.020.770,98) | art. 34.1 |
| Art. 34.2 **corrección del error de salto** sobre la cuota íntegra corregida | **FALTA** | — (el modelo no aplica el error de salto ni el estatal) | art. 34.2 |
| Art. 34.3 coeficiente aplicable a los seguros de vida según el patrimonio del beneficiario | **FALTA** | — | art. 34.3 |
| Art. 36 bonificación del **100 %** de la cuota íntegra corregida, Grupos I y II | **FORMALIZADO** | `balearsSucesiones` (`bonificacionMenor21/Mayor21/Cono... := { pb := 10000 }`) | art. 36 |
| Art. 36 bis bonificación del **60 %** (colaterales de 2.º/3.er grado por consanguinidad) y del **35 %** (resto del Grupo III) | **PARCIAL** | `balearsSucesiones` (60 % y 35 %), pero sin el requisito de no concurrencia con descendientes (declarado en el docstring) | art. 36 bis |
| Art. 38 deducción autonómica Grupos I y II | **NO FORMALIZABLE** | — | **derogado** por la DD única.b) de la Ley 12/2015 |
| Art. 39 cuota a ingresar | **FALTA** | — | art. 39 |
| Art. 41-44 reducciones *inter vivos* (actividades económicas, participaciones, mantenimiento) | **FALTA** | — | arts. 41-44 |
| Art. 45 / 45 bis / 45 ter donaciones dinerarias para crear empresas: 50 % | **FALTA** | — | arts. 45-45 ter |
| Art. 48 reducción por vivienda habitual en donaciones | **FALTA** | — | art. 48 |
| Art. 49 donaciones a patrimonios protegidos de personas con discapacidad | **FALTA** | — | art. 49 |
| Art. 50 donaciones dinerarias a hijos para la **primera vivienda habitual**: 100 %, con límites e incompatibilidad con el art. 48 | **FALTA** | — | art. 50 |
| Art. 51 tarifa de donaciones: idéntica a la del art. 33.1 | **FALTA** | — | art. 51 |
| Art. 52 cuota íntegra corregida en donaciones; 53 cuota bonificada; 53 bis cesión de inmuebles a cambio de pensión | **FALTA** | — | arts. 52-53 bis |
| Art. 54 deducción del **100 %** de la cuota líquida (Grupos I y II *inter vivos*), **60 %** (colaterales por consanguinidad) y **35 %** (resto del Grupo III) | **FALTA** | — | art. 54 |
| Art. 60 tratamiento fiscal de las **parejas estables** | **FALTA** | — | art. 60 |
| Plazos | Los estatales: la sección balear de ISD no fija plazo propio de autoliquidación | — | — |

### 5.2 Impuesto sobre el Patrimonio (arts. 8, 9 y 9 bis)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 8 mínimo exento: **3.000.000 €**, solo para sujetos por obligación personal residentes en las islas (DF 2.13 Ley 12/2023) | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:1110` `parametrosIPBalears.minimoExento := some (euros 3000000)` | art. 8 |
| Art. 9 **escala propia**: 0,28 % / 0,41 % / 0,69 % / 1,24 % / 1,79 % / 2,35 % / 2,90 % / 3,45 %, cuotas 477,32 / 1.176,23 / 3.528,67 / 11.649,06 / 36.543,30 / 100.639,06 / 258.832,84 | **FALTA** | — (declarado en «Simplificaciones» del docstring) | art. 9 |
| Art. 9 bis bonificación del **90 %** de la parte de cuota de los bienes de consumo cultural (Ley 3/2015) | **FALTA** | — (declarado en «No formalizado») | art. 9 bis |

### 5.3 Discrepancia de Illes Balears

- **s3a-D7.** Coeficientes. Caso: herencia de 300.000 € a un hermano (colateral de 2.º grado por
  consanguinidad), patrimonio preexistente 100.000 €, sin concurrencia con descendientes. Oficial: art. 21.c)
  → 8.000 €, base liquidable 292.000 €; art. 33.1 → 40.120 + 25,50 % de 52.000 = 53.380,00 €; art. 34.1 →
  53.380,00 × **1,2706** = 67.824,63 €; art. 36 bis → 60 % de bonificación → **27.129,85 €**. Modelo:
  53.426,81 × 1,5882 = 84.852,46 €, menos el 60 % → **33.940,98 €**. El modelo cobra 6.811,13 € de más.
- **s3a-D8.** El límite superior del primer tramo de patrimonio preexistente también difiere: Baleares usa
  400.000 € / 2.000.000 € / 4.000.000 € y el Estado 402.678,11 € / 2.007.380,43 € / 4.020.770,98 €. Con un
  patrimonio preexistente de 401.000 €, Baleares ya aplica 1,0500 (Grupos I y II) y el modelo sigue en 1,0000.

---

## 6. Canarias — DLeg 1/2009, de 21 de abril, texto refundido de tributos cedidos (`BOC-j-2009-90008`)

### 6.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 20.a) Grupo I: **100 % de la base con tope por edad** — 138.650 € (< 10 años), 92.150 € (10-14), 57.650 € (15-17), 40.400 € (18-20) | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:919` `canariasSucesiones.reduccionMenor21` con `topesPorEdad`; `topePorEdad` (`:302`) elige el primer tramo cuya edad supera la del causahabiente | art. 20.a) |
| Art. 20.b) Grupo II: cónyuge 40.400 €, hijos o adoptados 23.125 €, resto de descendientes 18.500 €, ascendientes 18.500 € | **FORMALIZADO** | `canariasSucesiones.reduccionConyuge/Mayor21/RestoDescendientes/Ascendiente` | art. 20.b) |
| Art. 20.c) Grupo III: 9.300 € | **FORMALIZADO** | `canariasSucesiones.reduccionHermano/ColateralTercerGrado/Afin` | art. 20.c) |
| Art. 20.d) Grupo IV: **sin reducción por parentesco** | **FORMALIZABLE por ausencia** | `Parentesco` no tiene Grupo IV; el modelo no aplica reducción autonómica en ese caso | art. 20.d) |
| Art. 20 bis discapacidad: 72.000 € (33-64 %) y 400.000 € (≥ 65 %), **compatible** con la de parentesco | **FALTA** | — | art. 20 bis |
| Art. 20 ter **reducción por edad**: 125.000 € para causahabientes de 75 años o más | **FALTA** | — | art. 20 ter |
| Art. 21 seguros de vida: 100 % con límite de 23.150 € | **FALTA** | — (el modelo solo tiene la reducción estatal del art. 20.2.c LISD, «Simplificación» del docstring) | art. 21 |
| Art. 22 / 22 bis empresa individual, negocio profesional y participaciones | **FALTA** | — | arts. 22, 22 bis |
| Art. 22 ter vivienda habitual del causante: 99 % (cónyuge y descendientes) | **FALTA** | — | art. 22 ter |
| Art. 23 / 23 bis patrimonio histórico, cultural y natural | **FALTA** | — | arts. 23, 23 bis |
| Art. 24 reducción por **sobreimposición decenal** | **FALTA** | — | art. 24 |
| Art. 24 bis disposiciones comunes (límites, incompatibilidades) | **FALTA** | — | art. 24 bis |
| Art. 24 ter bonificación del **99,9 %** de la cuota tributaria, Grupos I, II y III, *mortis causa* | **FORMALIZADO** | `canariasSucesiones` (`bonificacion... := { pb := 9990 }` en los ocho vínculos) | art. 24 ter |
| Art. 26 / 26 bis / 26 ter / 26 quáter / 26 quinquies reducciones en donaciones (empresa, participaciones, metálico para vivienda, metálico para empresa, patrimonios protegidos) | **FALTA** | — | arts. 26-26 quinquies |
| Art. 26 sexies bonificación del **99,9 %** en adquisiciones *inter vivos* de los Grupos I y II, con documento público y regla antiabuso de tres años | **FALTA** | — | art. 26 sexies |
| Art. 27 plazos: **6 meses** *mortis causa* y **1 mes** en los demás supuestos | **FALTA** | — | art. 27 |

Canarias **no tiene tarifa ni coeficientes propios** (ni una sola mención de «tarifa» o «coeficiente
multiplicador» en el texto refundido): liquida con los estatales, como hace el modelo. Sin discrepancia.

### 6.2 Impuesto sobre el Patrimonio (arts. 28, 29 y 29 bis)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 29 mínimo exento: **700.000 €** en obligación personal (idéntico al estatal) | **FORMALIZADO por equivalencia** | `ISDyIPAutonomicoResto.lean:1117` `parametrosIPCanarias` (`minimoExento := none`), sin citar el art. 29 | art. 29 |
| Art. 29 bis **exención** de los bienes del patrimonio especialmente protegido de contribuyentes con discapacidad | **FALTA** | — | art. 29 bis |
| Sin escala ni bonificación general propia | **FORMALIZADO por omisión** | `parametrosIPCanarias` sin escala ni bonificación | — |

Canarias no bonifica la cuota del Patrimonio: **exime** los bienes (art. 29 bis), que es un instrumento
distinto y no se puede modelar con `regimen := .porcentaje`. La tarea debe ir por la base imponible.

### 6.3 Observaciones de Canarias

Sin discrepancias de cifra. El único defecto de fidelidad es de cita: `parametrosIPCanarias` no cita el art. 29
que fija los 700.000 €, y el docstring atribuye el mínimo al «Manual práctico de Patrimonio 2025» cuando el
precepto autonómico existe y coincide.

---

## 7. Cantabria — DLeg 62/2008, de 19 de junio, texto refundido de la Ley de Medidas Fiscales (`BOCT-c-2008-90028`)

El bloque del art. 5 tiene una sola versión con efectos **2025-01-01** (los importes que se transcriben son los de esa versión).

### 7.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 5.A).1.a) Grupo I: 50.000 € + 5.000 € por año menor de 21 | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:952` `cantabriaSucesiones.reduccionMenor21` | art. 5.A).1.a) |
| Art. 5.A).1.b) Grupo II: 50.000 € | **FORMALIZADO** | `cantabriaSucesiones.reduccionMayor21/RestoDescendientes/Conyuge/Ascendiente` | art. 5.A).1.b) |
| Art. 5.A).1.c) Grupo III: 25.000 € colaterales de 2.º grado por consanguinidad y 8.000 € el resto | **FORMALIZADO** | `cantabriaSucesiones.reduccionHermano` (25.000) y `reduccionColateralTercerGrado/Afin` (8.000) | art. 5.A).1.c) |
| Art. 5.A).1 *in fine*: asimilación a descendientes del Grupo II de tutores, curadores y guardadores de hecho | **FALTA** | — | art. 5.A).1 |
| Art. 5.A).5 párrafo final: el colateral debe ser **mayor de 65 años** y haber convivido dos años con el causante | **PARCIAL** | `cantabriaSucesiones` lleva `requisitoDeEdad := some 66` pero **no la convivencia** (declarado en el docstring) | art. 5.A).5 |
| Art. 5.A).2 seguros de vida: 100 % con límite de 50.000 € | **FALTA** | — | art. 5.A).2 |
| Art. 5.A).3 discapacidad: 50.000 €, **compatible** con la de parentesco | **FALTA** | — | art. 5.A).3 |
| Art. 5.A).4 empresa, negocio o participaciones *mortis causa* | **FALTA** | — | art. 5.A).4 |
| Art. 5.A).5 vivienda habitual: **95 %**, límite 125.000 € por sujeto pasivo, permanencia 5 años | **FALTA** | — | art. 5.A).5 |
| Art. 5.A).6 patrimonio histórico y cultural | **FALTA** | — | art. 5.A).6 |
| Art. 5.A).7 reversión de bienes aportados a patrimonios protegidos: 100 % | **FALTA** | — | art. 5.A).7 |
| Art. 5.A).8 requisito de mantenimiento de los apartados 4, 5 y 6 | **FALTA** | — | art. 5.A).8 |
| Art. 5.B).1 empresa, negocio o participaciones *inter vivos* (donante ≥ 65 años o incapacitado) | **FALTA** | — | art. 5.B).1 |
| Art. 5.B).2 patrimonio histórico en donaciones | **FALTA** | — | art. 5.B).2 |
| Art. 5.B).3 aportaciones a patrimonios protegidos de personas con discapacidad | **FALTA** | — | art. 5.B).3 |
| Art. 6.1 tarifa: reproduce **exactamente** la estatal del art. 21.2 LISD (7.993,46 / 611,50 / 8,50 …) | **FORMALIZADO por equivalencia** | `cuotaIntegraEstatal` | art. 6.1 |
| Art. 7 coeficientes del patrimonio preexistente: I y II 1,0000 / 1,0500 / 1,1000 / 1,2000; III 1,5882 / 1,6676 / 1,7471 / 1,9059; IV 2,0000 / 2,1000 / 2,2000 / 2,4000, con **tramos 403.000 / 2.007.000 / 4.020.000** (el Estado usa 402.678,11 / 2.007.380,43 / 4.020.770,98) y corrección del error de salto | **PARCIAL / DISCREPANCIA** | `cuotaTributaria` reproduce los mismos coeficientes pero con los umbrales estatales, y no corrige el salto | art. 7 |
| Art. 8.1 bonificación del **100 %** *mortis causa* Grupos I y II | **FORMALIZADO** | `cantabriaSucesiones` (`bonificacion... := { pb := 10000 }`) | art. 8.1 |
| Art. 8.1 bonificación del **50 %** para colaterales de 2.º grado por consanguinidad | **FORMALIZADO** | `cantabriaSucesiones.bonificacionHermano := { pb := 5000 }` | art. 8.1 |
| Art. 8.2 asimilación a descendientes del Grupo II de tutores y guardadores (a efectos de la bonificación) | **FALTA** | — | art. 8.2 |
| Art. 8.3 bonificación del **100 %** en **donaciones** entre los Grupos I y II | **FALTA** | — | art. 8.3 |
| Art. 8.4 deducción de la tasa por valoración previa | **NO FORMALIZABLE** | — | depende de una tasa cuya cuantía fija la ley de tasas |
| Plazos | Rigen los estatales; el texto refundido no fija plazo propio | — | — |

### 7.2 Impuesto sobre el Patrimonio (arts. 3, 4, 4 bis y DA tercera)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 3 mínimo exento: **700.000 €** con carácter general | **FORMALIZADO por equivalencia** | `ISDyIPAutonomicoResto.lean:1126` `parametrosIPCantabria` (`minimoExento := none`) | art. 3 |
| Art. 4 **escala propia** de 8 tramos: 0,24 % / 0,36 % / 0,61 % / 1,09 % / 1,57 % / 2,06 % / 2,54 % / 3,03 %, con cuotas 401,11 / 1.002,75 / 3.041,66 / 10.328,31 / 31.319,20 / 86.403,58 / 222.242,73 | **FALTA** | `parametrosIPCantabria` no fija escala, y `ParametrosIPResto` **no tiene campo de escala**: el tipo solo distingue el régimen de bonificación | art. 4 |
| Art. 4 bis bonificación general del **100 %** de la cuota (Ley 3/2023) | **PARCIAL** | `parametrosIPCantabria.regimen := .nivelacionConITSGF` reproduce la DA tercera, no el art. 4 bis | art. 4 bis |
| **DA tercera** bonificación por diferencia con el ITSGF cuando el patrimonio neto, descontado el mínimo, supera 3.000.000 € | **FORMALIZADO** | `regimen := .nivelacionConITSGF`, con la equivalencia explicada en el docstring | DA tercera |

### 7.3 Discrepancias de Cantabria

- **s3a-D9.** Umbrales del patrimonio preexistente. Caso: cuota íntegra de 10.000 € y patrimonio preexistente
  de 402.678,12 € (un céntimo por encima del umbral estatal), Grupo III. Oficial: el art. 7 mantiene el tramo
  «de 0 a 403.000» → coeficiente **1,5882** → 15.882,00 €. Modelo: con el umbral estatal ya ha cambiado de tramo
  → 1,6676 → 16.676,00 €. Diferencia de 794 €. En los tramos altos pasa lo mismo (2.007.000 frente a
  2.007.380,43; 4.020.000 frente a 4.020.770,98).
- **s3a-D10.** El art. 7, párrafo final, incorpora la **corrección del error de salto** y el modelo no la aplica
  (es la misma carencia declarada para el art. 22.2 LISD, pero aquí la norma autonómica la reitera).

---

## 8. Castilla-La Mancha — Ley 8/2013, de 21 de noviembre, de Medidas Tributarias (`BOE-A-2014-1368`)

Castilla-La Mancha **no tiene reducción propia por parentesco**: aplica la estatal del art. 20.2.a) LISD y
desfiscaliza por la vía de la bonificación escalonada de la cuota. Tampoco tiene tarifa ni coeficientes propios
(el texto no contiene escala de ISD) ni regulación propia del Impuesto sobre el Patrimonio.

### 8.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 14 reducción **propia del 4 %** adicional sobre el valor neto, en *mortis causa* de empresa, negocio o participaciones a las que ya se aplica el art. 20.2.c) LISD | **FALTA** | — | art. 14 |
| Art. 15 discapacidad: **125.000 €** (33-64 %) y **225.000 €** (≥ 65 %), **adicionales** a la reducción por parentesco y con el carácter de mejora estatal | **FALTA** | — | art. 15 |
| Art. 16 reducción **propia del 4 %** adicional en *inter vivos* de empresa, negocio o participaciones (art. 20.6 LISD) | **FALTA** | — | art. 16 |
| Art. 16 bis cesión de bienes del Catálogo del Patrimonio Cultural de Castilla-La Mancha | **FALTA** | — | art. 16 bis |
| Art. 17.1) bonificación escalonada de la **cuota tributaria**, Grupos I y II: **100 %** si la base liquidable < 175.000 €, **95 %** si 175.000 ≤ base < 225.000, **90 %** si 225.000 ≤ base < 275.000, **85 %** si 275.000 ≤ base < 300.000 y **80 %** si base ≥ 300.000 | **FORMALIZADO** | `ISDyIPAutonomicoResto.lean:977` `bonificacionCastellanoManchega` y `:987` `castillaLaManchaSucesiones`; `bonificacionPorTramo` (`:476`) implanta los intervalos semiabiertos | art. 17.1 |
| Art. 17.2) bonificación del **95 %** para contribuyentes con discapacidad ≥ 65 % y para aportaciones al patrimonio protegido, **compatible y posterior** a la del 17.1 | **FALTA** | — (declarado en «No formalizado») | art. 17.2 |
| Art. 17 bis) bonificaciones *inter vivos*: **95 %** si base < 120.000 €, **90 %** si 120.000 ≤ base < 240.000 y **85 %** si base ≥ 240.000 | **FALTA** | — | art. 17 bis |
| Art. 18.1 parejas de hecho (dos años de convivencia e inscripción) ≡ cónyuges a efectos de las bonificaciones | **FALTA** | — | art. 18.1 |
| Art. 18.2-4 asimilaciones (acogimiento, tutela) y reglas de aplicación | **FALTA** | — | art. 18 |
| Tarifa y coeficientes | Sin escala ni coeficientes propios: rigen los estatales; el modelo acierta | — | — |
| Plazos | Los estatales; la ley no fija plazo propio de ISD | — | — |

### 8.2 Impuesto sobre el Patrimonio

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Sin regulación autonómica propia: mínimo exento de **700.000 €**, escala estatal, sin bonificación | **FORMALIZADO por omisión** | `ISDyIPAutonomicoResto.lean:1132` `parametrosIPCastillaLaMancha` (sin mínimo, sin escala, sin bonificación) | LIP arts. 28 y 30 |

### 8.3 Observaciones de Castilla-La Mancha

Sin discrepancias de cifra. Un defecto de **documentación**: el docstring de `bonificacionPorTramo`
(`ISDyIPAutonomicoResto.lean:471`) dice «se toma el porcentaje del primer escalón cuyo límite superior **no
alcanza** la base liquidable», que es lo contrario de lo que hace el código —`if base < f then pb`, esto es, el
primer escalón cuyo límite superior **sí** alcanza la base— y de lo que explica la frase siguiente del mismo
docstring. El código es correcto; la primera frase, no. Caso: base liquidable de 175.000 € exactos → 95 % (lo
que hace el código y lo que dice la letra b) del art. 17.1), y no 100 %.

---

## 9. Castilla y León — DLeg 1/2013, de 12 de septiembre, texto refundido de tributos cedidos (`BOCL-h-2013-90254`)

Ojo: `fecha_actualizacion` de los metadatos es **2024-07-17**, la más antigua de las ocho. No hay reforma de
2025 en el ISD ni en el IP; los arts. 13 y 17 bis están en la redacción de 2018 y de la Ley 3/2021.

### 9.1 ISD

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 12 discapacidad: **125.000 €** (33-64 %) y **225.000 €** (≥ 65 %), **además** de la reducción por parentesco, con el carácter de mejora sustitutiva (art. 21) | **FALTA** | — | art. 12; art. 21 |
| Art. 13.1.a) descendientes y adoptados de 21 o más años, cónyuges, ascendientes y adoptantes: **60.000 €** | **FORMALIZADO** (colapsado en la letra c) | `ISDyIPAutonomicoResto.lean:998` `reduccionCastellanoLeonesa` (400.000 € con `topeConjunto := some (euros 400000)`), instanciada en `castillaYLeonSucesiones:1010` | art. 13.1.a) |
| Art. 13.1.b) descendientes y adoptados menores de 21: **60.000 € + 6.000 €** por cada año menos de veintiuno | **FORMALIZADO** (colapsado en la letra c) | el docstring explica que a)+b)+c) = 400.000 €, que es lo que calcula el modelo | art. 13.1.b) |
| Art. 13.1.c) **reducción variable** = 400.000 € − (reducciones estatales + letras a) y b) + arts. 12, 14, 15, 16 y 17), con la regla del art. 13.2 si la diferencia es cero o negativa | **PARCIAL** | `reduccionCastellanoLeonesa` resta solo la reducción estatal: **no resta las reducciones de los arts. 12, 14, 15, 16 y 17** | art. 13.1.c) y 13.2 |
| Art. 14 bienes muebles integrantes del patrimonio cultural | **FALTA** | — | art. 14 |
| Art. 15 víctimas del terrorismo y de violencia de género | **FALTA** | — | art. 15 |
| Art. 16 explotaciones agrarias | **FALTA** | — | art. 16 |
| Art. 17 empresas individuales, negocios profesionales y participaciones | **FALTA** | — | art. 17 |
| Art. 17 bis bonificación del **99 %** de la cuota *mortis causa* para cónyuge, descendiente o adoptado y ascendiente o adoptante (Ley 3/2021) | **FORMALIZADO** | `castillaYLeonSucesiones` (`bonificacion... := { pb := 9900 }` para los cinco vínculos) | art. 17 bis |
| Art. 18 donaciones al patrimonio especialmente protegido de contribuyentes con discapacidad | **FALTA** | — | art. 18 |
| Art. 18 bis donaciones a víctimas del terrorismo | **FALTA** | — | art. 18 bis |
| Art. 19 donaciones de dinero de ascendientes para la **primera vivienda habitual**: 99 %, con requisitos (donatario < 36 años o discapacidad ≥ 65 %) | **FALTA** | — | art. 19 |
| Art. 20 donaciones para constituir o ampliar empresa o negocio profesional | **FALTA** | — | art. 20 |
| Art. 20 bis bonificación del **99 %** *inter vivos* para cónyuge, descendiente o adoptado y ascendiente o adoptante, con documento público y justificación del origen de los fondos en las donaciones en metálico | **FALTA** | — | art. 20 bis |
| Art. 21 carácter de **mejora sustitutiva** de las reducciones de los arts. 12 y 13.1.a) y b) | **PARCIAL** | el modelo lo aplica a la letra c) —que es adicional— y no distingue | art. 21 |
| Art. 22 reglas de aplicación: parejas de hecho (dos años e inscripción) ≡ cónyuges; asimilaciones | **FALTA** | — | art. 22 |
| Art. 23 cuota tributaria | **FALTA** | — | art. 23 |
| Tarifa y coeficientes | Sin escala ni coeficientes propios: rigen los estatales | — | — |
| Plazos | Los estatales; el texto refundido no fija plazo propio de ISD | — | — |

### 9.2 Impuesto sobre el Patrimonio (capítulo II, art. 11)

| Instrumento | Estado | Repo | Fuente |
|---|---|---|---|
| Art. 11 **exención** de los bienes del patrimonio especialmente protegido de contribuyentes con discapacidad | **FALTA** | — | art. 11 |
| Sin mínimo exento, escala ni bonificación propios: rige la normativa estatal | **FORMALIZADO por omisión** | `ISDyIPAutonomicoResto.lean:1137` `parametrosIPCastillaYLeon` | LIP arts. 28 y 30 |

### 9.3 Observaciones de Castilla y León

- **s3a-D11.** El art. 13.1.c) resta del tope de 400.000 € **también** las reducciones de los arts. 12, 14, 15,
  16 y 17. El modelo solo resta la estatal, de modo que con una reducción por discapacidad del art. 12 acumulada
  el total reducido oficial sigue siendo 400.000 € y el del modelo 525.000 € (400.000 + 125.000). Caso: herencia
  a un hijo de 30 años con discapacidad del 40 %, base imponible 600.000 €. Oficial: 400.000 € en total → base
  liquidable 200.000 €; modelo: 525.000 € → base liquidable 75.000 €.

---

## 10. Resumen del inventario

Unidades contadas por instrumento (artículo o grupo de apartados afín) y estado:

| CCAA | unidades | FORMALIZADO | PARCIAL | FALTA | NO FORMALIZABLE |
|---|---|---|---|---|---|
| Andalucía | 21 (ISD 17 + IP 4) | 3 | 2 | 16 | 0 |
| Aragón | 28 (ISD 26 + IP 2) | 3 | 1 | 24 | 0 |
| Principado de Asturias | 17 (ISD 14 + IP 3) | 2 | 0 | 15 | 0 |
| Illes Balears | 33 (ISD 30 + IP 3) | 5 | 1 | 26 | 1 |
| Canarias | 18 (ISD 15 + IP 3) | 6 | 0 | 12 | 0 |
| Cantabria | 26 (ISD 22 + IP 4) | 8 | 3 | 14 | 1 |
| Castilla-La Mancha | 10 (ISD 9 + IP 1) | 2 | 0 | 8 | 0 |
| Castilla y León | 19 (ISD 17 + IP 2) | 4 | 2 | 13 | 0 |
| **Total** | **172** | **33** | **9** | **128** | **2** |

Tareas atómicas en `revision/cobertura/s3a.json`: **111** (44 de prioridad alta, 47 media, 20 baja). Cobertura por
Comunidad: Andalucía 18, Aragón 18, Asturias 12, Illes Balears 19, Canarias 12, Cantabria 11, Castilla-La Mancha 8
y Castilla y León 13.

### Las diez tareas más prioritarias

1. **s3a-001** — Andalucía, art. 37: tarifa propia y, con ella, el campo `escala` de `ParametrosISD`, del que
   dependen las tres tarifas de Asturias y las dos de Baleares.
2. **s3a-037** — Asturias, art. 21.1: tarifa general (7,65 % → 36,50 %).
3. **s3a-038** — Asturias, art. 21.2: tarifa reducida de los Grupos I y II (21,25 % → 36,50 %); es la que produce
   la mayor desviación del modelo (16.979,15 € en el caso de s3a-D5).
4. **s3a-039** — Asturias, art. 21.3: tarifa de donaciones de los Grupos I y II (2 % → 36,50 %).
5. **s3a-049** — Illes Balears, art. 33.1: tarifa general «mortis causa» (7,65 % → 34,00 %).
6. **s3a-050** — Illes Balears, art. 33.2: tarifa de los Grupos I y II (1 % hasta 700.000 €).
7. **s3a-051** — Illes Balears, art. 34.1: coeficientes propios por grupo y tramo (1,2706 para el colateral
   consanguíneo frente al 1,5882 estatal).
8. **s3a-002** — Andalucía, art. 38: coeficientes propios (1,0 / 1,5 / 1,9), campo del que depende s3a-040.
9. **s3a-003** — Andalucía, art. 28.1.c): el Grupo III andaluz reduce 10.000 € y hoy el modelo le da 7.993,46 €.
10. **s3a-020** — Aragón, art. 131-1: 100 % para los hijos menores de edad con tope de 3.000.000 €; hoy el modelo
    los deja con la reducción del art. 131-5 y tributan de más.

### Todas las DISCREPANCIAS detectadas

| id | CCAA | qué | cifra oficial | cifra del repo |
|---|---|---|---|---|
| s3a-D1 | Andalucía | reducción por parentesco en **donaciones** | art. 28 solo *mortis causa*: donación de 200.000 a un hijo → 316,20 € | reduce 1.000.000 → 0 € |
| s3a-D2 | Andalucía | Grupo III: reducción, tarifa y coeficiente | 10.000 € + tarifa propia + 1,5 → 77.130,00 € | 7.993,46 € + tarifa estatal + 1,5882 → 84.855,11 € |
| s3a-D3 | Andalucía | IP 2025: DT quinta | nivelación con el ITSGF; la cuota del IP no es 0 | bonificación del 100 % (art. 25 bis) → 0 € |
| s3a-D4 | Aragón | hijos menores de edad | art. 131-1: 100 % con tope 3.000.000 → base liquidable 0 | solo art. 131-5 (500.000) → base liquidable 500.000 |
| s3a-D5 | Asturias | tarifa | art. 21.2 → 48.620,00 € | tarifa estatal → 31.640,85 € |
| s3a-D6 | Asturias | coeficiente del Grupo I | 1,0200 con patrimonio de 500.000 | 1,0500 |
| s3a-D7 | Illes Balears | coeficiente del Grupo III consanguíneo | 1,2706 → 27.129,85 € tras el 60 % | 1,5882 → 33.940,98 € |
| s3a-D8 | Illes Balears | tramos del patrimonio preexistente | 400.000 / 2.000.000 / 4.000.000 | 402.678,11 / 2.007.380,43 / 4.020.770,98 |
| s3a-D9 | Cantabria | tramos del patrimonio preexistente | 403.000 / 2.007.000 / 4.020.000 | 402.678,11 / 2.007.380,43 / 4.020.770,98 |
| s3a-D10 | Cantabria | error de salto | art. 7, párrafo final: sí se corrige | no se corrige |
| s3a-D11 | Castilla y León | tope de 400.000 € | resta también los arts. 12, 14, 15, 16 y 17 → base liquidable 200.000 | no los resta → base liquidable 75.000 |

Ninguna de las once es un error de transcripción: las once son consecuencia de las tres rigideces estructurales
descritas en el apartado 1 (tarifa estatal, coeficientes estatales, y el modelo de parentesco sin Grupo IV ni
equiparaciones) o de una omisión declarada en un docstring.

### SIN VERIFICAR

- **Ninguna cifra de este informe está sin verificar**: todas salen de un texto oficial descargado de la API de
  legislación consolidada del BOE en su versión con `fecha_vigencia` ≤ 20251231, con el artículo citado. Lo que
  sigue son las limitaciones de esa verificación.
- **Fuentes no usadas.** No he consultado los boletines autonómicos (BOJA, BOA, BOPA, BOIB, BOC, BOCCE, DOCM,
  BOCYL) ni las webs tributarias de las Comunidades: el informe se apoya solo en el texto consolidado del BOE. Si
  alguna Comunidad hubiera publicado en 2025 una norma que el BOE aún no ha incorporado a su consolidado, este
  inventario no la recoge. El indicio en contra es que `fecha_actualizacion` de las ocho normas es posterior al
  1 de enero de 2026 en siete de los ocho casos (Castilla y León, 2024-07-17, es la excepción).
- **Manuales de la AEAT.** No he abierto el Manual práctico de Patrimonio 2025 ni el de Sucesiones 2025, que el
  docstring del módulo `Resto` cita como fuente del mínimo exento. Cuando el texto autonómico existe (Aragón
  art. 150-2, Canarias art. 29, Cantabria art. 3) he verificado el dato contra él y coincide con los 700.000 €.
- **Práctica administrativa.** Las tareas s3a-018 (DT quinta andaluza) y s3a-108 (art. 4 bis cántabro frente a su
  DA tercera) se apoyan en el texto de los preceptos; no he verificado con una fuente doctrinal o de la
  Administración cómo se aplican en las autoliquidaciones de 2025.
- **Cuantías que la ley remite a otra norma.** El IPREM del art. 20 asturiano (donaciones para vivienda
  protegida) y el valor de referencia del Catastro (art. 36.2 balear) son datos externos anuales: van como
  parámetro de entrada, no como constante, y no se han fijado aquí.
- **Artículos identificados pero no transcritos.** De los arts. 22 a 32 bis baleares, 22 a 26 quinquies canarios,
  18 a 19 quáter asturianos y 14 a 17 de Castilla y León he verificado la existencia, la rúbrica y el porcentaje
  cuando lo afirmo, pero no he reproducido todos sus requisitos; las tareas correspondientes dicen «con los
  requisitos de cada precepto» y no inventan cifras.
