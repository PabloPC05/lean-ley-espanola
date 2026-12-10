# Cobertura s3d — ITP y AJD 2025 en siete comunidades de régimen común: Cataluña, Extremadura, Galicia, Madrid, Murcia, La Rioja y Comunitat Valenciana

Inventario de cobertura del bloque **s3d**: modalidades de transmisiones patrimoniales onerosas (TPO) y
de actos jurídicos documentados (AJD) del ITP y AJD tal como las regulan, para el ejercicio 2025, las
siete comunidades autónomas de régimen común asignadas. No se formaliza nada aquí: se contrasta el
texto oficial vigente en 2025 con lo que ya hay en `LeyEspanola/Territorial/ITPAJDAutonomico.lean` y
`LeyEspanola/Territorial/ITPAJDAutonomicoResto.lean`.

Fecha: 2026-12-09. Prefijo de tareas: `s3d`.

## 1. Método y fuentes

Para fijar **el texto vigente a 31-12-2025** no se usa la página HTML consolidada —que devuelve la
redacción de hoy— sino la API de legislación consolidada del BOE, en la que cada `<bloque>` (artículo)
lleva sus `<version>` con `fecha_vigencia`. Se elige, por bloque, la última versión con
`fecha_vigencia` ≤ `20251231`, y se lee ese texto. Esto es lo que permite separar lo que estaba en
vigor en 2025 de las reformas con efectos 2026 o 2027 que ya aparecen en el consolidado: tres de las
discrepancias más graves de abajo son precisamente reformas de 2026 aplicadas por el código a 2025.

| Comunidad | Norma vigente 2025 | id BOE | `fecha_actualizacion` | Descarga |
|---|---|---|---|---|
| Cataluña | Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario de Cataluña | `BOE-A-2024-6951` | 2026-11-19 | API `/texto` (492.255 B) |
| Extremadura | Decreto Legislativo 1/2018, de 10 de abril, texto refundido de tributos cedidos | `BOE-A-2018-8159` | 2026-11-12 | API `/texto` (614.566 B) |
| Galicia | Decreto Legislativo 1/2011, de 28 de julio, texto refundido de tributos cedidos | `BOE-A-2011-18161` | 2026-05-04 | API `/texto` (2.058.617 B) + copia local `fuentes/es/BOE-A-2011-18161.md` |
| Madrid | Decreto Legislativo 1/2010, de 21 de octubre, texto refundido de tributos cedidos | `BOCM-m-2010-90068` | 2026-08-31 | API `/texto` (579.130 B) |
| Murcia | Decreto Legislativo 1/2010, de 5 de noviembre, texto refundido de tributos cedidos | `BOE-A-2011-10542` | 2026-03-17 | API `/texto` (1.873.360 B) |
| La Rioja | Ley 10/2017, de 27 de octubre, de impuestos propios y tributos cedidos | `BOE-A-2017-13750` | 2026-10-29 | API `/texto` (958.024 B) |
| Comunitat Valenciana | Ley 13/1997, de 23 de diciembre, del tramo autonómico del IRPF y restantes tributos cedidos | `BOE-A-1998-8202` | 2026-09-18 | API `/texto` (3.428.075 B) |

URL base de la API: `https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/<id>/texto`, con
`Accept: application/xml`. Las descargas quedaron en el scratchpad del agente
(`scratchpad/dl_s3d/`), tratadas como dato no confiable.

Lo que ya hay en el repo y se contrasta:

* En las tablas, `:NNN` señala la línea de la declaración que contiene la cifra (`def madrid`, `def galicia`…)
  o la línea exacta del campo cuando se ha comprobado; no se cita el rango entero de la lista.
* `LeyEspanola/Territorial/ITPAJDAutonomico.lean` — vocabulario (`Colectivo` l. 183, `Tramo` l. 210,
  `FormaDelTipo` l. 220, `HechoGravado` l. 231, `TipoReducido` l. 359, `ParametrosITPAJDAutonomico`
  l. 399), aritmética (`cuotaEscala` l. 279, `FormaDelTipo.cuota` l. 297), liquidación
  (`cuotaTPO` l. 465, `tipoAJD` l. 458, `cuotaAJD` l. 470) y las parametrizaciones `madrid` l. 623,
  `galicia` l. 660, `cataluna` l. 716, `comunitatValenciana` l. 817, `parametrosDe` l. 852 y
  `comparativa` l. 1022.
* `LeyEspanola/Territorial/ITPAJDAutonomicoResto.lean` — `escalaHastaYGeneral` l. 232,
  `extremadura` l. 714, `murcia` l. 760, `laRioja` l. 809, `parametrosDeResto` l. 837.

El motor estatal (`LeyEspanola/ITPAJD/TransmisionesYActosJuridicos.lean`) sí tiene la escala supletoria
de arrendamientos del art. 12.1 LITPAJD, la base del art. 10.2 y los tipos del art. 11.1; la capa
autonómica de estos dos módulos solo cubre, en cambio, **TPO de inmuebles** y **AJD de documentos
notariales de cuantía**. Todo lo demás (muebles, vehículos, concesiones, arrendamientos, AJD de
préstamos y de la renuncia al IVA, bonificaciones y deducciones) está fuera de esa capa aunque esté en
la norma, y por eso abajo aparece como FALTA casi siempre.

## 2. Resumen por estado

| Estado | Unidades |
|---|---|
| FORMALIZADO (la cifra coincide y el instrumento está modelado) | 21 |
| PARCIAL (modelado pero incompleto, o con la cifra mal y ya anotada como discrepancia) | 36 |
| FALTA (en la norma de 2025 y no en el código) | 75 |
| NO FORMALIZABLE (dato externo, remisión estatal o supuesto no reglado) | 5 |
| FUERA DE ALCANCE 2025 (reforma con efectos 2026/2027, o precepto derogado) | 4 |
| **Total de unidades inventariadas** | **141** |

El JSON de tareas `revision/cobertura/s3d.json` reparte esas 141 unidades en **71 tareas atómicas**
(36 de prioridad alta, 32 media y 3 baja), con siete ficheros nuevos —uno por comunidad—
`LeyEspanola/Territorial/CCAA/<Comunidad>/ITPAJD.lean`, dos ficheros comunes de vocabulario
(`ITPAJD/BeneficiosEnCuota.lean` y `ITPAJD/Vehiculos.lean`) y dos tareas de corrección de las
parametrizaciones existentes (s3d-070 y s3d-071).

Discrepancias verificadas: **12** (sección 10). Sin verificar: **6** (sección 11).

## 3. Cataluña — Decreto Legislativo 1/2024 (`BOE-A-2024-6951`)

Texto de 2025 = libro sexto del Código tributario con las modificaciones del **Decreto-ley 5/2025, de
25 de marzo** (`BOE-A-2025-10270`), en vigor el 27-6-2025 (disposición final 2.2). Es la comunidad con
más carga: 17 artículos de TPO y 10 de AJD, más el capítulo de obligaciones formales.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 1 | 641-1.1 tarifa de inmuebles: «tipo medio» por escalones — 0-600.000 al 10 %, 600.000-900.000 al 11 %, 900.000-1.500.000 al 12 %, en adelante al 13 % | 10/11/12/13 % | PARCIAL: el código usa `FormaDelTipo.escala` (l. 720-723), que coincide con el «tipo medio» solo si la base es el valor íntegro del inmueble; en una cuota indivisa el texto aplica el tipo medio del valor total a la base del sujeto pasivo y la escala progresiva da otra cifra | `ITPAJDAutonomico.lean:716` | art. 641-1.1 + tabla |
| 2 | 641-1.2 vivienda con protección oficial | 7 % | PARCIAL: tipos y `exigeViviendaHabitual := false` correctos (el texto no exige destino), pero el modelo no distingue la VPO de promoción pública y privada que la norma sí separa | `:716` | art. 641-1.2 |
| 3 | 641-1.3 bienes muebles | 5 % (no el 4 % estatal) | FALTA | — | art. 641-1.3 |
| 4 | 641-1.4 vehículos con distintivo ambiental «0 emisiones» | 0 % (con obligación de autoliquidar) | FALTA | — | art. 641-1.4 |
| 5 | 641-1.5 gran tenedor: > 10 inmuebles residenciales en Cataluña o > 1.500 m², o ≥ 5 en zona de mercado tensionado | 20 % | FALTA (el docstring lo declara no modelado) | `:716` (docstring) | art. 641-1.5 |
| 6 | 641-1.6 edificios enteros de viviendas, con regularización en la última autoliquidación | 20 % | FALTA | — | art. 641-1.6 |
| 7 | 641-2 familia numerosa (renta ≤ 36.000 €, +14.000 € por hijo) | 5 % | PARCIAL: el 5 % está; la renta no es un campo de `HechoGravado` | `:725` | art. 641-2 |
| 8 | 641-3 familia monoparental (misma renta) | 5 % | PARCIAL | `:726` | art. 641-3 |
| 9 | 641-4 discapacidad ≥ 65 % (renta ≤ 36.000 €) | 5 % | PARCIAL: el código no comprueba el grado | `:727` | art. 641-4 |
| 10 | 641-5 jóvenes: **≤ 35 años desde el 27-6-2025** (antes ≤ 32), renta ≤ 36.000 € | 5 % | PARCIAL + DISCREPANCIA D4: el código fija 35 para todo 2025 | `:728` | art. 641-5.1 |
| 11 | 641-5 bis víctimas de violencia machista (renta ≤ 36.000 €) | 5 % | PARCIAL | `:729` | art. 641-5 bis |
| 12 | 641-6 arrendamientos de inmuebles | 0,5 % | FALTA | — | art. 641-6 |
| 13 | 641-7 bonificación a promotores públicos y sociales | 100 % de la cuota | FALTA | — | art. 641-7 |
| 14 | 641-8 (transmisión de viviendas a empresas inmobiliarias) | **DEROGADO** por el DL 5/2025 | FUERA DE ALCANCE 2025 (derogado) | — | art. 641-8 |
| 15 | 641-9 a 641-17: bonificaciones de TPO — alquiler social 99 %, entidades financieras 100 %, obras de arte y antigüedades 100 %, cooperativas de vivienda 100 %, edificios de oficinas 50 %, sede social 50 %, fincas rústicas en explotación 95 % y 99 %, expedientes de dominio 95 %, y escrituras de cesión de uso (porcentaje no leído: S6) | 99/100/100/100/50/50/95 y 99/95/S6 | FALTA (todas) | — | arts. 641-9 a 641-17 |
| 16 | 642-1.a renuncia a la exención del IVA | **3,5 % desde el 27-6-2025** (2,5 % antes) | FALTA | — | art. 642-1.a |
| 17 | 642-1.b préstamos y créditos hipotecarios con sujeto pasivo prestador | 2 % | FALTA | — | art. 642-1.b |
| 18 | 642-1.c derechos reales a favor de una SGR domiciliada en Cataluña | 0,1 % | FALTA | — | art. 642-1.c |
| 19 | 642-1.d otros documentos notariales | 1,5 % | FORMALIZADO (`tipoGeneralAJD := 150`) | `:732` | art. 642-1.d |
| 20 | 642-2 a 642-10 bonificaciones de AJD: novación hipotecaria 100 %, separación y divorcio 100 %, subrogación de cooperativas 99 %, arras 100 %, **vivienda habitual de jóvenes ≤ 35 años 100 %** (art. 642-6, desde el 27-6-2025), edificios de oficinas 50 %, sede social 50 %, fincas agrarias 90 %, fincas forestales 100 % | 100/100/99/100/100/50/50/90/100 % | FALTA (todas) | — | arts. 642-2 a 642-10 |
| 21 | 683-5 plazo: **un mes** desde el acto o contrato (y mes natural siguiente para metales preciosos y reventa de muebles usados) | 1 mes | FALTA | — | art. 683-5 |
| 22 | 683-6 no obligación de autoliquidar ciclomotores y vehículos de ≥ 10 años, salvo históricos o valor ≥ 40.000 € | excepción | FALTA | — | art. 683-6 |
| 23 | 683-7 plazo de las autoliquidaciones complementarias por pérdida de un beneficio fiscal | 1 mes | FALTA | — | art. 683-7 |

## 4. Extremadura — Decreto Legislativo 1/2018 (`BOE-A-2018-8159`)

Texto de 2025 = TR con la **Ley 1/2025, de 3 de abril** (`BOE-A-2025-7444`) y el **Decreto-ley 1/2025,
de 23 de enero** (`BOE-A-2025-5113`), que reescribieron los arts. 40 y 41 (vivienda habitual) y
añadieron el 40 bis.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 24 | 36 escala de inmuebles: 0-360.000 al 8 %, 360.000-600.000 al 10 %, > 600.000 al 11 %, con cuota = suma de escalones | 8/10/11 % | FORMALIZADO (`FormaDelTipo.escala`) | `ITPAJDAutonomicoResto.lean:716` | art. 36 |
| 25 | 37 concesiones administrativas y actos asimilados (incluida su ulterior transmisión) | 8 % | FALTA | — | art. 37 |
| 26 | 38 bienes muebles y semovientes | 6 % (no el 4 % estatal) | FALTA | — | art. 38 |
| 27 | 39 viviendas de protección oficial con precio máximo legal, vivienda habitual | 4 % **sin tope de valor** | PARCIAL + DISCREPANCIA D5 (el código pone tope de 200.000 €) | `:718` | art. 39 |
| 28 | 40 vivienda habitual no VPO, valor ≤ 200.000 € y renta ≤ 30.000 € individual / 55.000 € conjunta | **7 %** | FALTA (el código no la tiene) | — | art. 40 |
| 29 | 40 bis vivienda habitual de menores de 36 años, mismos requisitos | 4 % | FORMALIZADO (`joven` 4 %, tope 200.000, edad 35) | `:718` | art. 40 bis |
| 30 | 41 vivienda habitual de < 36 años, familia numerosa o monoparental asimilada, discapacidad ≥ 65 % | 4 % | PARCIAL: faltan `.familiaMonoparental` y el grado | `:719-722` | art. 41.1 |
| 31 | 42 inmuebles destinados a actividad empresarial o negocio profesional (6 meses de alta, 3 años de permanencia) | 6 % | FALTA | — | art. 42 |
| 32 | 43 transmisión de la totalidad del patrimonio empresarial | 5 % | FALTA | — | art. 43 |
| 33 | 44 sede del domicilio fiscal o centro de trabajo de sociedades de nueva creación | 5 % | FALTA | — | art. 44 |
| 34 | 44 bis vivienda habitual en zonas rurales, valor ≤ 180.000 €, rentas 19.000 / 24.000 / 30.000 € | 4 % | FALTA | — | art. 44 bis |
| 35 | 44 ter inmuebles en municipios de menos de 3.000 habitantes | 4 %, cualquiera que sea el valor | FALTA | — | art. 44 ter |
| 36 | 45 vehículos comerciales e industriales ligeros usados de hasta 3.500 kg | 4 % | FALTA | — | art. 45 |
| 37 | 46 AJD de documentos notariales | 1,50 % | FORMALIZADO (`tipoGeneralAJD := 150`) | `:730` | art. 46 |
| 38 | 47 AJD de escrituras de adquisición de vivienda habitual, valor ≤ 122.000 € y rentas 19.000 / 24.000 / 30.000 € | **0,75 %** | DISCREPANCIA D6: el código aplica 0,5 % con tope de 200.000 € | `:726` | art. 47 |
| 39 | 47 bis AJD de viviendas protegidas con precio máximo legal | 0,1 % | FUERA DE ALCANCE 2025 (versión vigente desde 5-8-2026, Ley 2/2026) + DISCREPANCIA D3 | `:725` | art. 47 bis |
| 40 | 48 AJD de derechos reales de garantía a favor de SGR | 0,1 % | FALTA | — | art. 48 |
| 41 | 49 AJD de escrituras de préstamos o créditos hipotecarios | 2 % | FALTA | — | art. 49 |
| 42 | 70 plazo de presentación: **un mes** desde el acto o contrato; ISD mortis causa 6 meses | 1 mes | FALTA | — | art. 70.2 |
| 43 | 69.2 regularización al tipo general si se incumplen los requisitos del tipo reducido | — | FALTA | — | art. 69.2 |

## 5. Galicia — Decreto Legislativo 1/2011 (`BOE-A-2011-18161`)

Texto de 2025 = TR **sin** la Ley 5/2025, de 23 de diciembre: el art. 14 tiene versiones hasta
2024-01-01 y la siguiente es **2026-01-01**, y el art. 15 salta de 2021-01-30 a 2026-01-01. Todo lo
que el código cita como arts. 14.Diez y 15.Nueve es, por tanto, derecho de 2026. El texto local
`fuentes/es/BOE-A-2011-18161.md` está actualizado a 2026-05-04 y **no sirve por sí solo** para fijar
2025: hay que filtrar por `fecha_vigencia`.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 44 | 14.Uno.1 inmuebles y derechos reales (salvo garantía) | 8 % | FORMALIZADO | `ITPAJDAutonomico.lean:663` | art. 14.Uno.1 |
| 45 | 14.Uno.2 bienes muebles y semovientes | 8 % (no el 4 % estatal) | FALTA | — | art. 14.Uno.2 |
| 46 | 14.Dos vivienda habitual con patrimonio ≤ 200.000 € (+30.000 € por miembro) | 7 % | PARCIAL + DISCREPANCIA D7 (el código usa 240.000 € y lo trata como valor del inmueble) | `:660` | art. 14.Dos.1 |
| 47 | 14.Tres discapacidad ≥ 65 %, sin tope | 3 % | FORMALIZADO | `:660` | art. 14.Tres |
| 48 | 14.Cuatro familia numerosa, patrimonio ≤ 400.000 € (+50.000 €) | 3 % | PARCIAL (tope 400.000 correcto, pero es patrimonio y el modelo lo lee como valor) | `:660` | art. 14.Cuatro.2 |
| 49 | 14.Cinco menores de 36 años, patrimonio ≤ 200.000 € | 3 % | PARCIAL + DISCREPANCIA D7 | `:660` | art. 14.Cinco |
| 50 | 14.Seis.1 y .2 vehículos usados: 3 % general, 0 % para «0 emisiones» y bicicletas/VMP | 3 % / 0 % | FALTA | — | art. 14.Seis |
| 51 | 14.Seis.3 cuota fija de turismos y todoterrenos de ≥ 15 años, por años de antigüedad | tabla de cuotas fijas | FALTA | — | art. 14.Seis.3 |
| 52 | 14.Seis.4 embarcaciones de recreo y motores marinos | 1 % | FALTA | — | art. 14.Seis.4 |
| 53 | 14.Siete parroquias de zonas poco pobladas: 6 %, y 5 % si es vivienda habitual con los requisitos del Dos | 6 % / 5 % | FALTA | — | art. 14.Siete |
| 54 | 14.Ocho víctimas de violencia de género, precio ≤ **150.000 €** | 3 % | DISCREPANCIA D8: el código pone tope de 240.000 € | `:660` | art. 14.Ocho.3 |
| 55 | 14.Nueve inmuebles para rehabilitación inmediata: 6 %, y 4 % en zonas poco pobladas, con obras en 36 meses | 6 % / 4 % | FALTA | — | art. 14.Nueve |
| 56 | 14.Diez familias monoparentales | 3 % | FUERA DE ALCANCE 2025 (vigente desde 1-1-2026) + DISCREPANCIA D1 | `:660` | art. 14.Diez |
| 57 | 15.Uno AJD de documentos notariales | 1,5 % | FORMALIZADO | `:676` | art. 15.Uno |
| 58 | 15.Dos AJD de vivienda habitual y de préstamos hipotecarios para financiarla, patrimonio ≤ 200.000 € | 1 % | PARCIAL + DISCREPANCIA D7 | `:677` | art. 15.Dos |
| 59 | 15.Tres discapacidad ≥ 65 % | 0,5 % | FORMALIZADO | `:677` | art. 15.Tres |
| 60 | 15.Cuatro familia numerosa, patrimonio ≤ 400.000 € | 0,5 % | PARCIAL | `:677` | art. 15.Cuatro |
| 61 | 15.Cinco menores de 36 años | 0,5 % | PARCIAL | `:677` | art. 15.Cinco |
| 62 | 15.Siete renuncia a la exención del IVA | 2 % | FALTA | — | art. 15.Siete |
| 63 | 15.Ocho víctimas de violencia de género, precio ≤ **150.000 €** | 0,5 % | DISCREPANCIA D8 | `:677` | art. 15.Ocho.3 |
| 64 | 15.Seis SGR domiciliada en Galicia | 0,1 % | FALTA | — | art. 15.Seis |
| 65 | 15.Nueve familias monoparentales (AJD) | 0,5 % | FUERA DE ALCANCE 2025 + D1 | `:677` | art. 15.Nueve |
| 66 | 16.Uno a 16.Ocho bonificaciones y deducciones en cuota: arrendamientos de vivienda con intermediación 100 %, fincas rústicas 100 %, Banco de Tierras 100 %, fincas forestales 100 %, suelo rústico 100 %, explotaciones agrarias prioritarias 100 %, suelo industrial 100 %, y **deducción del 10 %** para los tipos reducidos del 14.Tres/Cuatro/Cinco/Ocho en áreas rurales | 100 % / 10 % | FALTA (todas) | — | arts. 16.Uno a 16.Ocho |
| 67 | 17.Uno a 17.Cuatro AJD: bonificación del **75 %** en adquisición de edificios para alquiler (con causas de pérdida), y deducciones del 100 % en fincas forestales, préstamos para cancelar otro hipotecario y subrogación/modificación | 75 % / 100 % | FALTA (todas) | — | arts. 17.Uno a 17.Cuatro |
| 68 | plazo de presentación propio | no lo fija el TR | NO FORMALIZABLE (rige el art. 118 del RITP: 30 días hábiles) — SIN VERIFICAR si alguna orden autonómica lo altera | — | — |

## 6. Comunidad de Madrid — Decreto Legislativo 1/2010 (`BOCM-m-2010-90068`)

Texto de 2025 = TR con la **Ley 5/2024, de 20 de noviembre** (`BOE-A-2025-3303`), que reescribió los
arts. 30 bis, 30 quáter y 38 bis. Los arts. 30 quinques y 38 quater tienen versión 2026-01-01 y no
entran en este ejercicio.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 69 | 28 inmuebles y derechos reales (salvo garantía) | 6 % | FORMALIZADO | `ITPAJDAutonomico.lean:626` | art. 28 |
| 70 | 29 vivienda habitual de familia numerosa, sin tope de valor | 4 % | FORMALIZADO | `:627` | art. 29 |
| 71 | 30 viviendas adquiridas por empresas inmobiliarias (PGC del sector) | 2 % | FALTA | — | art. 30 |
| 72 | 30 bis bonificación de la cuota de TPO por vivienda habitual, valor ≤ 250.000 €; **100 %** si el adquirente es menor de 35 años y el municipio tiene menos de 2.500 habitantes; incompatible con el art. 29 | 10 % / 100 % | PARCIAL: el docstring la cita como no modelada y no recoge ni el tope ni el 100 % | `:623` (docstring) | art. 30 bis |
| 73 | 30 ter bonificación por bienes muebles y semovientes de valor < 500 € (personas físicas, con tres exclusiones) | 100 % | FALTA | — | art. 30 ter |
| 74 | 30 quáter dispensa de autoliquidar arrendamientos de vivienda exentos (art. 45.I.B.26 LITPAJD) | dispensa | FALTA | — | art. 30 quáter |
| 75 | 32 tarifa de AJD de adquisición de vivienda por persona física: VPO ≤ 90 m² al 0,2 %; ≤ 120.000 € al 0,4 %; 120.000-180.000 al 0,5 %; > 180.000 al 0,75 % | 0,2/0,4/0,5/0,75 % | PARCIAL: solo citada en el docstring, no modelada | `:623` (docstring) | art. 32.1 |
| 76 | 33 tarifa de AJD de hipotecas para adquisición de vivienda por persona física: ≤ 120.000 al 0,4 %; 120.000-180.000 al 0,5 %; > 180.000 al 0,75 % | 0,4/0,5/0,75 % | FALTA | — | art. 33.1 |
| 77 | 34 derechos reales de garantía a favor de SGR | 0,1 % | FALTA | — | art. 34 |
| 78 | 35 renuncia a la exención del IVA | 1,5 % | FALTA | — | art. 35 |
| 79 | 36 otros documentos notariales | 0,75 % | FORMALIZADO | `:629` | art. 36 |
| 80 | 37 regla del exceso: si un incremento de base produce una porción de cuota superior al incremento, la cuota se reduce en el exceso (evita los saltos de las tarifas del 32 y el 33) | límite | FALTA (es la pieza que hace continuas las tarifas planas de Madrid) | — | art. 37 |
| 81 | 38 bonificación del 100 % en novación y subrogación de préstamos hipotecarios | 100 % | FALTA | — | art. 38 |
| 82 | 38 bis bonificación de AJD por vivienda habitual, valor ≤ 250.000 €; 100 % si < 35 años y municipio < 2.500 habitantes | 10 % / 100 % | FALTA | — | art. 38 bis |
| 83 | 38 ter bonificación de AJD por vivienda habitual de familia numerosa | 95 % | FALTA | — | art. 38 ter |
| 84 | plazo de presentación | no lo fija el TR | NO FORMALIZABLE (rige el art. 118 del RITP: 30 días hábiles) | — | — |

## 7. Región de Murcia — Decreto Legislativo 1/2010 (`BOE-A-2011-10542`)

Texto de 2025 = TR con el art. 6 en la redacción de la **Ley 3/2025, de 23 de julio**
(`BOE-A-2025-16147`), que cambió los apartados 1 y 7, y el art. 7 con la **Ley 4/2023**.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 85 | 6.1 inmuebles, derechos reales (salvo garantía) | **7,75 %** | FORMALIZADO | `ITPAJDAutonomicoResto.lean:763` | art. 6.1 |
| 86 | 6.2 viviendas de protección oficial de régimen especial | 4 % | FORMALIZADO (y `exigeViviendaHabitual := false` es correcto: el texto no lo exige) | `:765-766` | art. 6.2 |
| 87 | 6.3 segunda o ulteriores transmisiones de vivienda a empresa inmobiliaria como pago de obra nueva, venta en 2 años | 2 % | FALTA | — | art. 6.3 |
| 88 | 6.4 transmisiones con exención del IVA del art. 20.1.20.ª/21.ª/22.ª y adquirente con derecho a deducir | 3 % | FALTA | — | art. 6.4 |
| 89 | 6.5 familia numerosa: primera vivienda habitual, base general menos mínimo < 44.000 € (+6.000 € por hijo) | 3 % | PARCIAL | `:767` | art. 6.5 |
| 90 | 6.6 adquirentes de edad ≤ 40 años: vivienda habitual, base general < 40.000 € y ahorro ≤ 1.800 € | 3 % | PARCIAL (la edad 40 del código es correcta) | `:768` | art. 6.6 |
| 91 | 6.7 adquirentes ≤ 40 años empresarios o profesionales, o sociedades participadas íntegramente por ellos, para sede o centro de trabajo | 5 % | FALTA | — | art. 6.7 |
| 92 | 6.8 adquisiciones y transmisiones por SGR (dación en pago, concursal, ejecución hipotecaria) | 1 % | FALTA | — | art. 6.8 |
| 93 | 6.9 discapacidad ≥ 65 %: vivienda habitual, base general < 40.000 € | 3 % | PARCIAL | `:769` | art. 6.9 |
| 94 | 6.10 cuotas fijas de turismos, todoterrenos, motocicletas y demás vehículos de más de 12 años, por cilindrada: ≤ 1.000 cc 0 € (sin obligación de autoliquidar), ≤ 1.500 cc 30 €, ≤ 2.000 cc 50 €, > 2.000 cc 75 € | 0/30/50/75 € | FALTA (es el único instrumento por cilindrada del bloque) | — | art. 6.10 |
| 95 | 7.1 AJD de documentos notariales de cuantía | 1,5 % | FORMALIZADO | `:770` | art. 7.1 |
| 96 | 7.2 derechos reales de garantía a favor de SGR (y de entidades financieras que concurran con ellas si garantizan ≥ 50 %) | 0,1 % | FALTA | — | art. 7.2 |
| 97 | 7.3 primera transmisión de viviendas del Plan de Vivienda Joven para adquirentes ≤ 40 años | 0,1 % | FALTA | — | art. 7.3 |
| 98 | 7.4 vivienda habitual de adquirentes ≤ 40 años, base general < 40.000 € y ahorro ≤ 1.800 € | 0,1 % | PARCIAL | `:772` | art. 7.4 |
| 99 | 7.5 familia numerosa (primera vivienda habitual, 44.000 € + 6.000 €) | 0,1 % | PARCIAL | `:773` | art. 7.5 |
| 100 | 7.6 discapacidad ≥ 65 % | 0,1 % | PARCIAL | `:774` | art. 7.6 |
| 101 | 7.7 inmuebles para domicilio fiscal o centro de trabajo de empresarios, con financiación ajena y mención en escritura | 0,5 % | FALTA | — | art. 7.7 |
| 102 | 7.8 transmisión de inmuebles sujeta y no exenta al IVA | 1,5 % | FALTA | — | art. 7.8 |
| 103 | 7.9 renuncia a la exención del IVA | 2,5 % | FALTA | — | art. 7.9 |
| 104 | 8 bonificaciones: cesión de aguas para riego 100 %; transmisión o cesión de fincas rústicas 99 %; permutas voluntarias de rústicas 99 %; agrupaciones de rústicas 99 % | 100 % / 99 % | FALTA (todas) | — | art. 8 |
| 105 | plazo de presentación | no lo fija el TR | NO FORMALIZABLE (rige el art. 118 del RITP) — SIN VERIFICAR | — | — |

## 8. La Rioja — Ley 10/2017 (`BOE-A-2017-13750`)

Texto de 2025 = ley con la **Ley 1/2025, de 28 de febrero** (`BOE-A-2025-5052`), que cambió el art.
45.3 y derogó el 49.2 con efectos 1-1-2025, y con la **Ley 5/2025, de 21 de julio**
(`BOE-A-2025-1683`), que añadió los arts. 47, 47 bis y 53 bis.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 106 | 44.1 inmuebles, derechos reales (salvo garantía) **y concesiones administrativas** | 7 % | FORMALIZADO para inmuebles; las concesiones no se distinguen | `ITPAJDAutonomicoResto.lean:812` | art. 44.1 |
| 107 | 44.2 bienes muebles y semovientes | 4 % | FALTA (coincide con el supletorio estatal, pero la norma lo fija) | — | art. 44.2 |
| 108 | 44.3 arrendamientos: escala de cuota fija de 0,09 € a 30,05 €, 0,18 €, 0,39 €, 0,78 €, 1,68 €, 3,37 €, 7,21 €, 14,42 €, 30,77 € y, desde 7.692,96 €, **0,024040 € por cada 6,01 € o fracción** | escala | FALTA | — | art. 44.3 |
| 109 | 44.4 derechos reales de garantía: tipo de la normativa estatal | remisión | NO FORMALIZABLE (remite al Estado) | — | art. 44.4 |
| 110 | 45.1 familia numerosa: 5 % general y 3 % si la adquisición ocurre en los 5 años siguientes, se vende la anterior, la superficie crece > 10 % y la renta ≤ 30.600 € | 5 % / 3 % | PARCIAL (solo el 5 %) | `:813` | art. 45.1 |
| 111 | 45.2 vivienda de protección oficial como primera vivienda habitual, base liquidable general ≤ 18.030 € individual / 30.050 € conjunta y ahorro ≤ 1.800 € | 5 % | PARCIAL | `:817` | art. 45.2 |
| 112 | 45.3 primera vivienda habitual de menores de 40 años | 4 % | FORMALIZADO (`edadMaximaDelAdquirente := 39`) | `:813` | art. 45.3 |
| 113 | 45.3, párrafo 2.º: misma adquisición en municipios del anexo I | 3 % | FORMALIZADO (`.municipioConDespoblacion` al 3 %) | `:811` | art. 45.3 |
| 114 | 45.4 vivienda habitual de personas con discapacidad ≥ 33 % | 5 % | PARCIAL (sin grado) | `:817` | art. 45.4 |
| 115 | 46 bienes inmuebles del Registro General del Patrimonio Cultural incorporados a actividad cultural (5 años de permanencia); bienes muebles del Catálogo General | 5 % / 3 % | FALTA | — | art. 46 |
| 116 | 47 explotaciones agrarias prioritarias y fincas rústicas a favor de titular de explotación prioritaria o entre agricultores profesionales | 2 % | FALTA | — | art. 47 |
| 117 | 47 bis bonificación de la cuota por arrendamiento de fincas rústicas (Ley 49/2003) | 100 % | FALTA | — | art. 47 bis |
| 118 | 48 AJD de documentos notariales | 1 % | FORMALIZADO | `:821` | art. 48 |
| 119 | 49.1 AJD de adquisición de vivienda habitual de familia numerosa o de persona con discapacidad ≥ 33 % | 0,1 % | FORMALIZADO | `:821` | art. 49.1 |
| 120 | 50 deducción del 100 % en subrogación y modificación de préstamos hipotecarios | 100 % | FALTA | — | art. 50 |
| 121 | 51 derechos reales de garantía a favor de SGR con domicilio fiscal en La Rioja | 0,3 % | FALTA | — | art. 51 |
| 122 | 54 autoliquidación mensual de los empresarios de metales preciosos | mes natural siguiente | FALTA | — | art. 54 |

## 9. Comunitat Valenciana — Ley 13/1997 (`BOE-A-1998-8202`)

Texto de 2025 = ley con la **Ley 5/2025, de 30 de mayo** (`BOE-A-2025-11959`) —en vigor desde el
1-6-2025, con corrección de errores en DOGV de 12-6-2025— y el **Decreto-ley 14/2025, de 26 de
diciembre** (DOGV-r-2025-90320). Ojo: los arts. 13.Uno y 14.Cuatro traen ya en el consolidado la
redacción que la Ley 5/2025 aprueba **con efectos para los devengos desde el 1-6-2026**; el texto de
2025 es el anterior.

| # | Instrumento (artículo) | Cifra oficial 2025 | Estado | Ubicación | Fuente |
|---|---|---|---|---|---|
| 123 | 13.Uno inmuebles y derechos reales (salvo garantía) | **10 % hasta 1.000.000 € y 11 % por encima** (el 9 %/11 % es de 2026) | DISCREPANCIA D2: el código aplica 9 % | `ITPAJDAutonomico.lean:820-821` | art. 13.Uno |
| 124 | 13.Dos.1 VPO de régimen general con valor > 180.000 €, primera vivienda habitual | 8 % | PARCIAL + DISCREPANCIA D9: el código modela la VPO con 6 %/8 % y `exigeViviendaHabitual := false`, y no distingue el régimen especial (3 %/4 %) | `:839-844` | art. 13.Dos.1 y 13.Cinco.1 |
| 125 | 13.Dos.2 primera vivienda habitual de menores de 35 años con valor > 180.000 €, con límites de renta | 8 % | PARCIAL | `:824-827` | art. 13.Dos.2 |
| 126 | 13.Dos.3 inmuebles incluidos en la transmisión de la totalidad de un patrimonio empresarial (3 años de permanencia, plantilla, cifra ≤ 10 M €) | 8 % | FALTA | — | art. 13.Dos.3 |
| 127 | 13.Dos.4 inmuebles para sede o centro de trabajo de jóvenes < 35 empresarios o de sociedades participadas por ellos | 8 % | FALTA | — | art. 13.Dos.4 |
| 128 | 13.Tres.1 primera vivienda habitual de menores de 35 años con valor ≤ 180.000 € | 6 % | FORMALIZADO (`tipoPorTramo` 600/800) | `:824-827` | art. 13.Tres.1 |
| 129 | 13.Tres.2 VPO de régimen general con valor ≤ 180.000 €, primera vivienda habitual | 6 % | PARCIAL + D9 | `:839-844` | art. 13.Tres.2 |
| 130 | 13.Tres.3 bienes muebles y semovientes y concesiones: 6 % general, con cuotas fijas por cilindrada y antigüedad (p. ej. turismos > 12 años y valor < 20.000 €: 40 € hasta 1.500 cc, 60 € hasta 2.000 cc, 140 € por encima; motocicletas 10/20/35/55 €); 8 % para vehículos ≤ 5 años con > 2.000 cc o valor ≥ 20.000 €, embarcaciones > 8 m y obras de arte; 2 % para vehículos al final de su vida útil | 6 % / 8 % / 2 % | FALTA (es el bloque de vehículos más detallado de las siete comunidades) | — | art. 13.Tres.3 |
| 131 | 13.Cuatro.1 VPO de régimen especial, familia numerosa o monoparental, discapacidad ≥ 65 % (o 33 % intelectual), víctimas de violencia de género, con valor > 180.000 € | 4 % | PARCIAL (los cuatro colectivos están con `tipoPorTramo` 3/4) | `:827-838` | art. 13.Cuatro.1 |
| 132 | 13.Cuatro.2 áreas industriales avanzadas; 13.Cuatro.3 sede social en municipios en riesgo de despoblamiento; 13.Cuatro.4 parcelas con vocación agraria | 4 % | FALTA | — | art. 13.Cuatro.2 a .4 |
| 133 | 13.Cinco VPO de régimen especial, familia numerosa o monoparental, discapacidad y víctimas de violencia, con valor ≤ 180.000 € | 3 % | PARCIAL | `:827-838` | art. 13.Cinco |
| 134 | 13.Siete exigencia de documento público (o formalización dentro del plazo de declaración); 13.Ocho acumulación de adquisiciones de la misma finca registral al mismo transmitente en 3 años | reglas | FALTA (el Ocho cambia la base de todo el apartado Uno) | — | arts. 13.Siete y 13.Ocho |
| 135 | 14.Uno.a AJD de adquisición de vivienda habitual | 0,1 % | FORMALIZADO | `:844` | art. 14.Uno.a |
| 136 | 14.Uno.b derechos reales de garantía a favor de SGR, IVF y fondos sin personalidad | 0,1 % | FALTA | — | art. 14.Uno.b |
| 137 | 14.Dos renuncia a la exención del IVA | 2 % | FALTA | — | art. 14.Dos |
| 138 | 14.Tres préstamos y créditos hipotecarios con sujeto pasivo prestamista | 2 % | FALTA | — | art. 14.Tres |
| 139 | 14.Cuatro AJD de los demás documentos notariales | **1,5 %** (el 1,4 % es de 2026) | DISCREPANCIA D10: el código aplica 140 | `:843` | art. 14.Cuatro |
| 140 | 14 bis bonificaciones del 100 % en novación modificativa de préstamos hipotecarios (tipo de interés, plazo, método de amortización) | 100 % | FALTA | — | art. 14 bis |
| 141 | plazo de presentación | no lo he verificado en el articulado | NO FORMALIZABLE (rige el art. 118 del RITP) — SIN VERIFICAR | — | — |

## 10. Discrepancias verificadas (código frente al texto oficial de 2025)

| # | Dónde | Cifra del código | Cifra oficial 2025 | Fuente |
|---|---|---|---|---|
| D1 | Galicia, `ITPAJDAutonomico.lean:669` y `:683`: `.familiaMonoparental` al 3 % (TPO) y 0,5 % (AJD) citando «art. 14.Diez» y «art. 15.Nueve» | 3 % y 0,5 % en 2025 | esos apartados **no existen en 2025**: son de la Ley 5/2025, de 23 de diciembre, con `fecha_vigencia` 2026-01-01 | `BOE-A-2011-18161`, versiones de los bloques `a14` y `a15` |
| D2 | Valencia, `:820-821`: `.tipoPorTramo [{hasta 1.000.000; 900}, {none; 1100}]` | 9 % y 11 % | **10 %** hasta 1.000.000 € y 11 % por encima; el 9 % rige los devengos desde el 1-6-2026 (art. 33 de la Ley 5/2025) | `BOE-A-1998-8202`, bloque `a13`, versión 20250601 |
| D3 | Extremadura, `ITPAJDAutonomicoResto.lean:729`: AJD de VPO al 0,1 % | 0,1 % en 2025 | el art. 47 bis se añade con efectos 5-8-2026 (Ley 2/2026) | `BOE-A-2018-8159`, bloque `a4-15`, `fecha_vigencia` 20260805 |
| D4 | Cataluña, `:728`: jóvenes `edadMaximaDelAdquirente := some 35` | 35 años todo 2025 | 35 años **solo desde el 27-6-2025**; del 1-1-2025 al 26-6-2025 el límite era 32 años (art. 5.2 del DL 5/2025) | `BOE-A-2024-6951`, bloque `a6-89`, redacción anterior |
| D5 | Extremadura, `:718-719`: tipo reducido de VPO con `valorMaximoDelInmueble := 200000` | tope 200.000 € | el art. 39 **no fija tope de valor** (solo exige precio máximo legal y vivienda habitual); el tope de 200.000 € es del art. 40, para la vivienda libre | `BOE-A-2018-8159`, bloques `a3-11` y `a4-2` |
| D6 | Extremadura, `:728`: `.viviendaHabitual` al 0,5 % con tope de 200.000 € | 0,5 % / 200.000 € | **0,75 %** y tope de **122.000 €** (art. 47) | `BOE-A-2018-8159`, bloque `a4-9` |
| D7 | Galicia, `:665`, `:669`, `:674`, `:681` y `:687`: topes de 240.000 € | 240.000 € | **200.000 €** de patrimonio de los adquirentes, más 30.000 € por miembro adicional (arts. 14.Dos.1, 14.Cinco.2 y 15.Dos.1); no es un tope del valor del inmueble | `BOE-A-2011-18161`, bloques `a14` y `a15` |
| D8 | Galicia, `:672` y `:685`: víctimas de violencia de género con tope de 240.000 € | 240.000 € | **150.000 €** de precio de la vivienda (arts. 14.Ocho.3 y 15.Ocho.3) | `BOE-A-2011-18161` |
| D9 | Valencia, `:839-844`: VPO con `tipoPorTramo` 6 %/8 % y `exigeViviendaHabitual := false` | 6 % / 8 % sin destino | la VPO de **régimen general** va al 6 % (≤ 180.000 €) o al 8 % (> 180.000 €) y **exige que sea la primera vivienda habitual**; la de **régimen especial** va al 3 % o al 4 % (art. 13.Cinco.1 y 13.Cuatro.1) | `BOE-A-1998-8202`, bloque `a13` |
| D10 | Valencia, `:843`: `tipoGeneralAJD := 140` | 1,4 % | **1,5 %** en 2025; el 1,4 % rige desde el 1-6-2026 (art. 34 de la Ley 5/2025) | `BOE-A-1998-8202`, bloque `a14` |
| D11 | Valencia, `:817` y docstring: «Ley 13/1997, de 29 de diciembre» | 29 de diciembre | **23 de diciembre** de 1997 | metadatos `BOE-A-1998-8202` |
| D12 | Cataluña, `:733`: `tiposReducidosAJD := [{viviendaDeProteccionOficial, 0,1 %}]` citando el art. 642-1 | 0,1 % para la VPO | el art. 642-1 **no** tiene tipo reducido para la vivienda protegida: su 0,1 % es el de los derechos reales a favor de una SGR (letra c), y en todo el Código no hay ningún 0,1 % de VPO | `BOE-A-2024-6951`, bloque `a6-95` |

Dos erratas más, menores: el docstring gallego (`:631`) atribuye el 8 % general a «la redacción de la
Ley 10/2023» —correcto— pero sitúa el límite de la vivienda habitual «en 240.000 €» (D7); y el
docstring catalán (`:690`) llama «escala progresiva» a una tarifa que el texto define como «tipo
medio» —la diferencia se ve en las cuotas indivisas—, mientras que el módulo sí distingue ese matiz
para Illes Balears (`ITPAJDAutonomicoResto.lean`, `Simplificaciones`).

## 11. Sin verificar

* **S1.** Plazo propio de presentación en Galicia, Murcia, La Rioja y la Comunitat Valenciana: no lo he
  encontrado en el articulado del TR o de la ley (solo en supuestos concretos, como el art. 54 riojano
  para metales preciosos). Queda como «rige el art. 118 del RITP: 30 días hábiles», sin comprobar si
  alguna orden autonómica lo acorta o lo alarga.
* **S2.** Cataluña, art. 641-1.2: la norma distingue «viviendas con protección oficial» sin separar
  promoción pública y privada en el texto consolidado, pero la Agència Tributària de Catalunya publica
  códigos de liquidación distintos. No he podido leer un documento oficial de la ATC que lo fije, así
  que la equivalencia 7 % para toda VPO queda como lectura del texto del art. 641-1.2.
* **S3.** Extremadura, art. 39: el «precio máximo legal» de la VPO y su acreditación dependen de la
  certificación del órgano autonómico; no he verificado si en 2025 había una tabla de precios máximos
  vigente en Extremadura.
* **S4.** Murcia, art. 7.3 «Plan de Vivienda Joven de la Región de Murcia»: no he verificado qué
  convocatorias estaban vigentes en 2025 ni si el plan seguía operativo.
* **S5.** Galicia, art. 14.Seis.3: la tabla del XML consolidado solo trae dos filas —22 € hasta 1.199 cc
  y 38 € de 1.200 a 1.599 cc— para los turismos y todoterrenos de 15 años o más. No he podido leer
  los tramos superiores ni el resto de la tabla en el texto oficial; las dos cifras citadas sí están
  verificadas.
* **S6.** Cataluña, art. 641-17: el porcentaje de la bonificación de las escrituras de promoción y
  explotación de viviendas en régimen de cesión de uso no se pudo extraer del bloque (la versión de
  2025 es anterior a la de 2026 y el patrón de lectura no la capturó). Queda pendiente de leer.

## 12. No formalizable (motivo)

* **N1.** Valor de referencia del Catastro como base (art. 10.2 LITPAJD): ninguna de las siete normas
  autonómicas lo regula; se remite al Estado y el dato lo publica el Catastro cada año. Es una
  **entrada** del modelo, no una constante.
* **N2.** Precios medios de venta de vehículos usados (Orden HFP/…/2025) y tablas de coeficientes de
  actualización: dato externo no legal; entrada del modelo. Afecta a las cuotas por cilindrada de
  Murcia (art. 6.10), Valencia (art. 13.Tres.3) y Galicia (art. 14.Seis.3).
* **N3.** Zonas poco pobladas o áreas rurales de Galicia (remisión al art. 16.Siete, lista que publica
  la Xunta) y municipios del anexo I de La Rioja (lista cerrada en la ley: sí formalizable como lista
  de municipios, pero es dato geográfico que conviene parametrizar).
* **N4.** «Gran tenedor» de Cataluña (art. 641-1.5.a): depende de un registro de inmuebles y de la zona
  de mercado residencial tensionado declarada; el umbral (10 inmuebles / 1.500 m², o 5 en zona
  tensionada) sí es formalizable, la calificación del sujeto no.

## 13. Fuera de alcance 2025 (anotado, no para formalizar en este ejercicio)

* **F1.** Galicia: art. 14.Diez y art. 15.Nueve (familias monoparentales, 3 % y 0,5 %), Ley 5/2025, de
  23 de diciembre, vigentes desde el 1-1-2026.
* **F2.** Extremadura: art. 47 bis (AJD de VPO al 0,1 %), Ley 2/2026, de 3 de agosto, vigente desde el
  5-8-2026.
* **F3.** Valencia: art. 13.Uno al 9 % y art. 14.Cuatro al 1,4 %, devengos desde el 1-6-2026.
* **F4.** Madrid: arts. 30 quinques y 38 quater, con `fecha_vigencia` 2026-01-01 (no los he abierto en
  detalle porque quedan fuera del encargo; conviene revisarlos antes de formalizar 2026).
* **F5.** Cataluña: Decreto-ley 5/2025, art. 5, para devengos anteriores al 27-6-2025 solo en cuanto al
  límite de edad de los jóvenes (D4) y al tipo del 2,5 % de la renuncia al IVA; el resto del DL 5/2025
  es la tarifa nueva y sí entra en 2025.
* **F6.** Modificaciones del consolidado con `fecha_vigencia` 2026-07-14 y 2026-05-23 en el Código
  tributario catalán (arts. 641-14 a 641-17, 642-9, 642-10) y 2026-07-03 / 2026-08-11 en la ley
  valenciana: no afectan a 2025.

## 14. Lectura de conjunto

Tres patrones que el código actual no puede expresar y que las tareas del JSON atacan de frente:

1. **La mayoría de las tarifas reducidas no son «un tipo por colectivo»**, sino un tipo que depende del
   **valor** del inmueble en dos escalones (Valencia: 3 % hasta 180.000 € y 4 % por encima; Extremadura:
   4 % hasta 200.000 € y 8 %-10 %-11 % por encima; Madrid: 4 % sin tope; Cataluña: 5 % sin tope pero
   con tope de **renta**). `TipoReducido` ya tiene `valorMaximoDelInmueble`, pero no una forma del tipo
   por colectivo, y por eso Valencia se resuelve con `tipoPorTramo` —correcto— mientras Extremadura no
   tiene la reducción general del art. 40.
2. **Cinco de las siete comunidades regulan sus propios tipos de bienes muebles y vehículos**, con
   cuotas fijas por cilindrada y antigüedad (Murcia 0/30/50/75 €; Valencia 40/60/140 € y 10/20/35/55 €;
   Galicia tabla por años) y con tipos distintos del 4 % estatal (Galicia 8 %, Extremadura 6 %,
   Cataluña 5 %, La Rioja 4 %). La capa autonómica actual solo modela inmuebles y documentos
   notariales, así que este es el mayor hueco del bloque.
3. **Las bonificaciones y deducciones son cuota, no tipo**, y hay 40 en las siete comunidades (16 en
   Cataluña, 8 en Galicia, 8 en Murcia, 5 en Madrid, 4 en La Rioja, 1 en Valencia, 0 en Extremadura
   más allá del art. 69.2). `ParametrosITPAJDAutonomico` no tiene campo para ellas: hace falta un tipo
   `BeneficioEnCuota` con `porcentaje`, base de aplicación y causas de pérdida, y aplicarlo **después**
   de `cuotaTPO`/`cuotaAJD`, como ya hace el motor estatal con el art. 58 LITPAJD.
