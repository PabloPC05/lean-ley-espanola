# Modelos de autoliquidación de la AEAT fuera del IRPF/IVA: 714, 718, 650, 651, 600, 620, 630 (y los que no son de la AEAT)

Inventario de cobertura casilla por casilla de los modelos de declaración del Impuesto sobre el Patrimonio,
del Impuesto Temporal de Solidaridad de las Grandes Fortunas (ITSGF), del Impuesto sobre Sucesiones y
Donaciones (ISD) y del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (ITP y AJD).
Estado del repo a la fecha del inventario (2026-12-09), sobre el árbol de trabajo `irpf`.

Prefijo de las tareas de este informe: `s3m`.

## De dónde sale cada dato (y con qué fiabilidad)

| Modelo | Qué he descargado | Nivel de detalle alcanzado |
| --- | --- | --- |
| 714 | Diseño de registro oficial «Ejercicio 2025 — 04/03/2026» (`DR714_2025.xls`, 12 hojas, 1.164 filas con descripción) | **Casilla** (`[01]`–`[62]`, `[TM]`, `[a]`, `[b]`, `[I]`) |
| 718 | Diseño de registro oficial «Ejercicios 2025» (`DR718_2025.xlsx`, 5 hojas) | **Casilla** (`[100]`–`[147]`, `[210]`, `[212]`, `[I]`) |
| 650 | Instrucciones oficiales del modelo de la AEAT, que numeran las casillas 01–63 | **Casilla** (sin diseño lógico: la AEAT no publica diseño de registro del 650) |
| 651 | Instrucciones oficiales del modelo de la AEAT, casillas 01–44 | **Casilla** (ídem) |
| 600, 620, 630 | Instrucciones oficiales «Normas para cumplimentar» (recuadros y corchetes) | **Recuadro/casilla** (sin diseño de registro) |
| 601, 652, 653, 660, 661, 670 | La norma de la Comunidad o del Territorio Foral que los aprueba (del 652 y del 653 solo la página oficial de la ATC que los enumera y describe) | **No son modelos de la AEAT** (ver §5) |

Fuentes, por modelo (todas leídas; fechas de la página o del BOE tal como aparecen):

- 714, ficha del procedimiento: `https://sede.agenciatributaria.gob.es/Sede/procedimientoini/G611.shtml`
  — cita como normativa la **Orden HAC/277/2026, de 25 de marzo** (BOE de 27-03-2026), «por la que se aprueban
  los modelos de declaración del IRPF y del Impuesto sobre el Patrimonio, ejercicio 2025…», y la
  **Ley 19/1991** (BOE de 07-06-1991) y el **RDL 13/2011** (BOE de 17-09-2011).
- 714, diseño de registro: `https://sede.agenciatributaria.gob.es/static_files/Sede/Disenyo_registro/DR_Resto_Mod/DR714_2025.xls`
  (enlazado desde `https://sede.agenciatributaria.gob.es/Sede/ayuda/disenos-registro/resto-modelos.html`).
- 714, ayuda 2025: `https://sede.agenciatributaria.gob.es/Sede/Ayuda/25Presentacion/714.html` («Patrimonio 2025»,
  «carácter provisional y efectos meramente informativos»).
- 718, ficha del procedimiento: `https://sede.agenciatributaria.gob.es/Sede/procedimientoini/GC62.shtml`
  — normativa: art. 3 de la **Ley 38/2022** (BOE de 28-12-2022), **Orden HFP/587/2023, de 9 de junio**
  (BOE de 12-06-2023) y **Orden HAC/652/2026, de 26 de junio** (BOE de 29-06-2026), que la modifica.
- 718, diseño de registro: `https://sede.agenciatributaria.gob.es/static_files/Sede/Disenyo_registro/DR_Resto_Mod/archivos/DR718_2025.xlsx`.
- 650: `https://sede.agenciatributaria.gob.es/Sede/procedimientoini/G702.shtml`; instrucciones
  `https://sede.agenciatributaria.gob.es/static_files/Sede/Procedimiento_ayuda/G702/Instrucciones_mod650_es_es.pdf`
  — normativa: **Ley 29/1987** (BOE de 19-12-1987), **RD 1629/1991** (BOE de 16-11-1991),
  **Orden HAP/2488/2014, de 29 de diciembre** (BOE de 31-12-2014) y **Orden HAP/258/2015** (BOE de 19-02-2015).
- 651: `https://sede.agenciatributaria.gob.es/Sede/procedimientoini/G703.shtml`; instrucciones
  `https://sede.agenciatributaria.gob.es/static_files/Sede/Procedimiento_ayuda/G703/Instrucciones_mod651.pdf`.
- 600, 620, 630: `https://sede.agenciatributaria.gob.es/Sede/procedimientoini/GC12.shtml` («Modelos
  600-610-615-620-630… tramitación ante la AEAT: Ceuta y Melilla y otros supuestos») — normativa:
  **Orden de 4 de julio de 2001** (BOE de 07-07-2001) y **Orden HAC/1927/2002, de 24 de julio** (BOE de 30-07-2002);
  instrucciones 600 `…/static_files/Sede/Tema/Impuestos_Tasas/ITPAJD_CyM/Instrucciones_600CM.pdf`,
  620 `…/Procedimiento_ayuda/GC12/620/instrucciones620.pdf`, 630 `…/Procedimiento_ayuda/GC12/630/ayu630e.htm`.
- Textos legales: los del repo, `fuentes/es/BOE-A-1991-14392.md` (LIP), `BOE-A-2022-22684.md` (Ley 38/2022),
  `BOE-A-1987-28141.md` (LISD) y `BOE-A-1993-25359.md` (LITPAJD).

## Lo que ya hay en el repo (leído, no compilado)

Motores: `LeyEspanola/Patrimonio/ImpuestoPatrimonio.lean` (LIP arts. 1–40 y DA 4.ª, con las valoraciones de
los arts. 10–24), `Patrimonio/GrandesFortunas.lean` (art. 3 de la Ley 38/2022), `ISD/SucesionesYDonaciones.lean`
(LISD arts. 1–27), `ITPAJD/TransmisionesYActosJuridicos.lean` (LITPAJD arts. 1–58) y la capa autonómica
`Territorial/ISDyIPAutonomico*.lean` e `ITPAJDAutonomico*.lean`.

Proyección a casillas: **no existe ninguna** para estos modelos. `LeyEspanola/AEAT/` solo tiene
`CasillasModelo100.lean`, `CasillasModelo303Y130.lean` y `VerificacionBorradorRenta.lean`, y un
`grep -rn "714\|718\|650\|651\|600\|601\|620\|621\|630" LeyEspanola/ --include=*.lean` solo devuelve
coincidencias numéricas ajenas (importes, artículos de la LGT, `71890` de una escala, etc.): ninguna
referencia a estos modelos. Por eso, en las tablas siguientes, «regla» puede estar FORMALIZADA mientras
la «casilla» está FALTA: son dos cosas distintas y se califican por separado.

## 1. Modelo 714 — Impuesto sobre el Patrimonio, ejercicio 2025

Declaración anual del patrimonio neto a 31 de diciembre ([LIP 29]), con obligación de declarar por cuota a
ingresar o por patrimonio bruto superior a 2.000.000 € ([LIP 37]). El modelo tiene 10 páginas de contenido más
una de ingreso: la 1 identifica y clasifica el sujeto pasivo, la 2 recoge los inmuebles (bloques A1, A2 y B), las
páginas 3 a 8 los bloques C a P, la 9 el resumen de bienes exentos y el patrimonio exento con progresividad,
y la 10 la liquidación y la regularización de la declaración complementaria.

Casillas por página (según el diseño de registro; los números entre corchetes son los del formulario):

| Casilla | Contenido del formulario | Regla de ley que la llena | Ubicación en el repo | Estado de la casilla |
| --- | --- | --- | --- | --- |
| pág. 1 | NIF, nombre, sexo, estado civil, fecha de nacimiento, régimen económico, domicilio, nacionalidad, representante, `[10]` complementaria | [LIP 6.Uno], [LIP 7] (régimen matrimonial) | `Patrimonio/ImpuestoPatrimonio.lean:422` (`ElementoPresunto`), `:281` | PARCIAL: el régimen matrimonial y la representación existen como predicados; las casillas de identificación no tienen regla aritmética (NO FORMALIZABLE como casilla de importe) |
| A1, `[60]` `[61]` `[62]` | Vivienda habitual: valor total susceptible de exención, valor exento, valor no exento | [LIP 4.Nueve] (300.000 €), [LIP 10.Uno] (mayor de catastral, administrativo y precio), [LIP 7] si es ganancial | `ImpuestoPatrimonio.lean` art. 4.Nueve y 10; `FlujosPatrimonio.lean:escenarioViviendaHabitual` | FALTA la proyección; la regla está FORMALIZADA |
| A2, `[01]` | Otros inmuebles urbanos | [LIP 10.Uno], [LIP 10.Dos] (en construcción), [LIP 10.Tres] (multipropiedad) | `ImpuestoPatrimonio.lean` art. 10 | FALTA la proyección |
| B, `[02]` | Inmuebles rústicos | [LIP 10.Uno] | `ImpuestoPatrimonio.lean` art. 10 | FALTA la proyección |
| C1/C2, `[a]` `[b]` `[03]` | Bienes y derechos **no exentos** afectos a actividades empresariales y profesionales (C1 sin inmuebles, C2 inmuebles; suman `[03]`) | [LIP 11] (valor contable), [LIP 15], [LIP 16] según el tipo de participación | `ImpuestoPatrimonio.lean` art. 11 | FALTA la proyección |
| D, `[04]` | Bienes y derechos **exentos** afectos a la actividad (neto de deudas) | [LIP 4.Ocho] (empresa familiar, tres números), [LIP 4.Ocho.Dos] | `ImpuestoPatrimonio.lean` arts. 4.Ocho y 11; `FlujosPatrimonio.lean` (`exencionEmpresaFamiliar`) | FALTA la proyección; la exención está FORMALIZADA |
| E, `[05]` | Depósitos en cuenta corriente, ahorro, cuentas financieras e imposiciones | [LIP 12] (mayor entre saldo al devengo y saldo medio del último trimestre) | `ImpuestoPatrimonio.lean` art. 12 | FALTA la proyección |
| F1 `[06]`, F2 `[07]` | Valores de cesión a terceros: negociados (F1) y no negociados (F2) | [LIP 13] (negociados), [LIP 14] (no negociados, por nominal) | `ImpuestoPatrimonio.lean` arts. 13 y 14 | FALTA la proyección |
| G1 `[08]`, G2 `[09]`, G3 `[10]`, G4 `[11]` | Participaciones en fondos propios: IIC negociadas (G1), otras negociadas (G2), IIC no negociadas (G3), otras no negociadas incluidas cooperativas (G4) | [LIP 15.Uno] a [LIP 15.Tres], [LIP 16.Uno] (valor teórico del último balance auditado o el mayor de nominal, teórico y capitalización al 20 %), [LIP 16.Dos] (IIC), [LIP 16.Tres] (cooperativas) | `ImpuestoPatrimonio.lean` arts. 15 y 16 | FALTA la proyección |
| H1 `[12]`, H2 `[13]` | Valores **exentos** de participaciones, negociados (H1) y no negociados (H2), netos de deudas | [LIP 4.Ocho], [LIP 15], [LIP 16] | `ImpuestoPatrimonio.lean` arts. 4.Ocho y 16 | FALTA la proyección |
| I, `[14]` | Seguros de vida (valor de rescate o provisión matemática) | [LIP 17.Uno] (excluye los temporales de riesgo) | `ImpuestoPatrimonio.lean` art. 17.Uno | FALTA la proyección |
| J, `[15]` | Rentas temporales o vitalicias | [LIP 17.Dos] | `ImpuestoPatrimonio.lean` art. 17.Dos | FALTA la proyección |
| K, `[16]` | Vehículos, joyas, pieles suntuarias, embarcaciones y aeronaves | [LIP 18] | `ImpuestoPatrimonio.lean` art. 18 | FALTA la proyección |
| L, `[17]` | Objetos de arte y antigüedades | [LIP 19.Uno], [LIP 19.Dos], con la exención de [LIP 4.Tres] | `ImpuestoPatrimonio.lean` arts. 19 y 4.Tres | FALTA la proyección |
| M, `[18]` | Derechos reales de uso y disfrute (excluidos los de la vivienda habitual) | [LIP 20] | `ImpuestoPatrimonio.lean` art. 20 | FALTA la proyección |
| N, `[19]` | Concesiones administrativas | [LIP 21] | `ImpuestoPatrimonio.lean` art. 21 | FALTA la proyección |
| O, `[20]` | Derechos de propiedad intelectual e industrial | [LIP 22], con [LIP 4.Seis] | `ImpuestoPatrimonio.lean` arts. 22 y 4.Seis | FALTA la proyección |
| P, `[21]` | Opciones contractuales | [LIP 23] | `ImpuestoPatrimonio.lean` art. 23 | FALTA la proyección |
| — | **No hay casilla `[22]`, ni bloques Q ni R** | — | — | Ver DISCREPANCIA 1 |
| `[23]` | Total bienes y derechos no exentos | [LIP 9.Uno] (concepto de base imponible) | `ImpuestoPatrimonio.lean:269` (`patrimonioNeto`) | FALTA la proyección |
| `[24]` | Total deudas deducibles | [LIP 25.Uno] a [LIP 25.Tres] | `ImpuestoPatrimonio.lean` art. 25 | FALTA la proyección |
| `[25]` | Base imponible (`[23]` − `[24]`) | [LIP 9.Dos], [LIP 9.Cuatro] (perímetro de la obligación real) | `ImpuestoPatrimonio.lean:269` | FALTA la proyección; la regla está FORMALIZADA |
| `[26]` | Reducción por mínimo exento | [LIP 28.Uno] (autonómico), [LIP 28.Dos] (700.000 €), [LIP 28.Tres] (no residentes y obligación real) | `ImpuestoPatrimonio.lean:2493` (`minimoExento`), `:2501` (`minimoExentoAplicable`) | PARCIAL: el mínimo está formalizado; falta la casilla |
| `[27]` | Base liquidable (`[25]` − `[26]`) | [LIP 28] | `ImpuestoPatrimonio.lean:2522` (`baseLiquidable`) | PARCIAL: la función existe; falta la casilla |
| `[28]` | Patrimonio exento con progresividad (bienes exentos, «excepto para determinar el tipo de gravamen aplicable al resto del patrimonio») | **Ningún precepto de la LIP lo dice con estas palabras** | — | FALTA y con la base discutida: ver SIN VERIFICAR 1 |
| `[29]` | Cuota íntegra | [LIP 30.Uno] (escala autonómica), [LIP 30.Dos] (escala estatal supletoria), [LIP 30.Tres] | `ImpuestoPatrimonio.lean:2591` (`escalaEstatal`), `:2701` (`cuotaIntegra`), `:2705` (`cuotaIntegraEstatal`) | PARCIAL: la escala de ocho tramos está verificada contra el BOE; falta la casilla |
| `[30]` | Suma de las bases imponibles del IRPF | [LIP 31.Uno], párrafo primero | `ImpuestoPatrimonio.lean:2778` y siguientes | PARCIAL |
| `[31]` | Dividendos y participaciones de la DT 10.ª de la LIS no integrados en el IRPF | [LIP 31.Uno] (segundo inciso) | `FlujosPatrimonio.lean` (escenario del límite) | PARCIAL |
| `[32]` | Parte de la base imponible del ahorro del IRPF de ganancias con más de un año | [LIP 31.Uno.a] | `ImpuestoPatrimonio.lean:2881` | PARCIAL |
| `[33]` `[34]` `[35]` `[36]` `[37]` `[38]` `[39]` `[40]` | Límite conjunto del 60 %, cuotas del IRPF, parte de la cuota del patrimonio susceptible de limitación, exceso, 80 % de la cuota del patrimonio y total de la cuota íntegra | [LIP 31.Uno] y [LIP 31.Uno.c] (reducción máxima del 80 %), [LIP 31.Dos] (unidad familiar) | `ImpuestoPatrimonio.lean` arts. 31 (límite, improductivos y tope del 80 %) y `FlujosPatrimonio.lean` (`cuotaTrasElLimite`) | PARCIAL: el límite está formalizado con sus dos excepciones; faltan las casillas |
| `[TM]` `[a]` `[b]` `[41]` | Deducción por impuestos satisfechos en el extranjero: tipo medio efectivo, importe satisfecho, base gravada fuera e importe de la deducción | [LIP 32.1], [LIP 32.2] (tipo medio con dos decimales) | `ImpuestoPatrimonio.lean:2951` (`tipoMedioEfectivoPB`), art. 32.1 | PARCIAL |
| `[42]` `[43]` `[44]` | Bonificación de Ceuta y Melilla: valor neto de los bienes, parte proporcional de la cuota e importe («75 % de `[43]`») | [LIP 33.Uno], con la exclusión de los no residentes | `ImpuestoPatrimonio.lean:3031` (`bonificacionCeutaYMelilla`) | PARCIAL |
| `[45]` | Cuota minorada (`[40]` − `[41]` − `[44]`) | [LIP 31.Uno.c], [LIP 32.1] y [LIP 33.Uno] encadenados | `FlujosPatrimonio.lean` (`cuotaAIngresar`, añadida allí porque el módulo de la LIP no la cierra) | PARCIAL: es el «desajuste del modelo» ya documentado en `FlujosPatrimonio.lean:47-55` |
| `[55]` | Cuota a ingresar | [LIP 36.Uno] (autoliquidación), [LIP 32.3] y [LIP 33.Dos] (deducciones autonómicas) | `ImpuestoPatrimonio.lean:3011` (`cuotaTrasLasDeducciones`) | PARCIAL |
| `[57]` | Diferencia a ingresar de la declaración complementaria | [LGT 122.2] (no es precepto de la LIP) | `LGT/` (no se ha localizado una `def` de la complementaria aplicada a este modelo) | FALTA |
| `[I]` | Importe del ingreso | — | — | NO FORMALIZABLE (es el mismo importe que `[55]` o `[57]`) |

### Discrepancias y avisos del 714

- **DISCREPANCIA 1 (bloques Q y R desaparecidos del diseño, no de la ayuda).** La ayuda **de 2025**
  (`…/Sede/Ayuda/25Presentacion/714.html`, «Patrimonio 2025») mantiene los apartados «4.2.16 P) Opciones
  contractuales», «4.2.17 Q) Saldos en monedas virtuales», «4.2.18 R) Demás bienes y derechos de contenido
  económico», «4.2.19 Reglas para la valoración de los elementos patrimoniales adquiridos, situados o
  depositados en el extranjero» y «4.2.20 Deudas». El diseño de registro **del mismo ejercicio 2025** no tiene
  ni casilla `[22]` ni bloques Q ni R: pasa de P) opciones contractuales `[21]` al total `[23]`. El patrimonio en monedas virtuales ([LIP 24], «demás bienes
  y derechos» por precio de mercado) no tiene casilla propia en el formulario de 2025 y solo puede ir en el
  total. Ambas fuentes son de la AEAT y las dos se han leído: no se resuelve aquí cuál es la buena, se deja
  constancia. Consecuencia práctica: **no crear casillas `[22]`, `[Q]` ni `[R]`**; modelar el patrimonio en
  monedas virtuales como un elemento de `[23]`.
- **DISCREPANCIA 2 (numeración de los campos de la página 1 frente a las casillas).** En el diseño de registro,
  los corchetes de la página 1 (`[15]` tipo de vía, `[16]` nombre de la vía, `[22]` escalera, `[24]` puerta,
  `[10]` complementaria…) numeran **campos del fichero**, no casillas del formulario, y colisionan con la
  numeración de casillas de importe (`[10]` es también G3, `[15]` es también J, `[24]` es también el total de
  deudas). Al proyectar, hay que usar el nombre del campo, nunca el número del corchete de la página 1.
- **SIN VERIFICAR 1 (casilla `[28]`, «patrimonio exento con progresividad»).** La regla de computar los bienes
  exentos para determinar el tipo aplicable al resto del patrimonio figura en la ayuda del modelo
  («4.3.3.10 Cuota íntegra. Regla especial: bienes y derechos exentos con progresividad») pero **no aparece en
  el texto de la LIP**: se han leído los arts. 28 a 33 de `fuentes/es/BOE-A-1991-14392.md` y ninguno la
  contiene, y tampoco la contiene el art. 3 de la Ley 38/2022 (se han leído sus apartados Cuatro y Nueve a
  Quince). No he podido descargar la página concreta del apartado 4.3.3.10 (la URL
  `…/Sede/Ayuda/25Presentacion/714_4_3_3_10.html` devuelve 404). Conclusión: la casilla existe y hay que
  modelarla, pero su anclaje legal queda **SIN VERIFICAR**; se propone recibirla como criterio con la fuente
  «ayuda del modelo 714, apartado 4.3.3.10» y no imputarle un artículo de la LIP.
- **SIN VERIFICAR 2 (importes de la tarifa y del mínimo).** La escala de ocho tramos del art. 30.Dos y el
  mínimo de 700.000 € del art. 28.Dos están en el repo verificados contra el BOE, pero la Comunidad Autónoma
  puede sustituirlos cada año: el 714 de 2025 toma la escala y el mínimo **autonómicos**, que en el repo
  entran como parámetro de `cuotaIntegra` (`escala : List Tramo`) y de `minimoExento (some …)`. No se ha comprobado en este informe
  ninguno de los 15 mínimos ni de las 15 escalas autonómicas vigentes en 2025: eso corresponde a la capa
  `Territorial/ISDyIPAutonomico*.lean` y no se ha auditado aquí.

## 2. Modelo 718 — ITSGF, ejercicio 2025

Declaración del impuesto creado por el art. 3 de la Ley 38/2022: patrimonio neto superior a 3.000.000 €
([ITSGF 3.Uno], [ITSGF 3.Tres]), con las exenciones de la LIP recibidas en bloque ([ITSGF 3.Cuatro]).
Formulario de cuatro páginas: identificación (718-01), bienes y liquidación (718-02), y la página de ingreso.

| Casilla | Contenido | Regla de ley | Ubicación en el repo | Estado |
| --- | --- | --- | --- | --- |
| 718-01, `[51]` `[52]` `[53]` | Modalidades especiales: obligación real, no residente que tributa por obligación personal tras dejar de ser residente, y opción del art. 93 de la LIRPF | [ITSGF 3.Cinco], [LIP 5.Uno], [LIP 5.Dos] | `Patrimonio/GrandesFortunas.lean` (`Obligacion`), `Patrimonio/ImpuestoPatrimonio.lean:338` (`AmbitoDeAplicacion`) | FALTA la casilla; la regla está FORMALIZADA |
| 718-01, `[54]` | Clave de la Comunidad Autónoma de residencia | [ITSGF 3.Dos.2] (el impuesto **no** es cedible) | `GrandesFortunas.lean` art. 3.Dos | FALTA (dato de identificación) |
| 718-01, `[55]` | Declaración complementaria | LGT 122.2 | — | FALTA |
| 718-02, `[100]` | Número de justificante de la autoliquidación del Impuesto sobre el Patrimonio del mismo ejercicio | [ITSGF 3.Quince] (la deducción se calcula con la cuota del patrimonio efectivamente satisfecha) | `GrandesFortunas.lean:1170` (`cuotaPatrimonioSatisfecha`) | FALTA (es una referencia, no un importe) |
| `[101]` `[102]` | A) inmuebles urbanos, B) rústicos | [ITSGF 3.Ocho.1] por remisión a [LIP 10.Uno] | `ImpuestoPatrimonio.lean` art. 10 | FALTA la proyección |
| `[103]` | C) bienes y derechos no exentos afectos a actividades económicas | [ITSGF 3.Ocho.1], [LIP 11] | `ImpuestoPatrimonio.lean` art. 11 | FALTA la proyección |
| — | **No hay bloques D ni H** (bienes exentos afectos y valores exentos): en el 718 los bienes exentos no se relacionan por bloques, van en `[128]` | [ITSGF 3.Cuatro] | — | Observación de estructura, no defecto |
| `[104]` | E) depósitos y cuentas financieras | [LIP 12] | `ImpuestoPatrimonio.lean` art. 12 | FALTA la proyección |
| `[105]` `[106]` | F1) deuda pública y valores negociados, F2) no negociados | [LIP 13], [LIP 14] | `ImpuestoPatrimonio.lean` arts. 13 y 14 | FALTA la proyección |
| `[107]` `[108]` `[109]` `[110]` | G1) IIC negociadas, G2) otras negociadas, G3) IIC no negociadas, G4) otras no negociadas (incluidas cooperativas) | [LIP 15.Uno] a [LIP 15.Tres], [LIP 16.Uno] a [LIP 16.Tres] | `ImpuestoPatrimonio.lean` arts. 15 y 16 | FALTA la proyección |
| `[111]` `[112]` | I) seguros de vida, J) rentas temporales y vitalicias | [LIP 17.Uno], [LIP 17.Dos] | `ImpuestoPatrimonio.lean` art. 17 | FALTA la proyección |
| `[113]` `[114]` | K) vehículos, joyas, pieles, embarcaciones y aeronaves; L) objetos de arte y antigüedades | [LIP 18], [LIP 19] | `ImpuestoPatrimonio.lean` arts. 18 y 19 | FALTA la proyección |
| `[115]` `[116]` `[117]` `[118]` | M) derechos reales de uso y disfrute, N) concesiones, O) propiedad intelectual e industrial, P) opciones contractuales | [LIP 20], [LIP 21], [LIP 22], [LIP 23] | `ImpuestoPatrimonio.lean` arts. 20 a 23 | FALTA la proyección |
| `[119]` `[120]` | Q) saldos en monedas virtuales, R) demás bienes y derechos | [LIP 24] (precio de mercado) | `ImpuestoPatrimonio.lean` art. 24 | FALTA la proyección. **Aquí sí existen Q y R**, a diferencia del 714 (ver la DISCREPANCIA 1 del §1) |
| `[121]` | Total bienes y derechos no exentos (`[101]` a `[120]`) | [ITSGF 3.Ocho.1] | `GrandesFortunas.lean:655` (`baseImponible`) | FALTA la proyección |
| `[122]` | Total deudas deducibles | [ITSGF 3.Ocho.2] por remisión a [LIP 25] | `GrandesFortunas.lean:655` | FALTA la proyección |
| `[125]` | Base imponible (`[121]` − `[122]`) | [ITSGF 3.Ocho] | `GrandesFortunas.lean:655` (`baseImponible`) | PARCIAL: la función existe, falta la casilla |
| `[126]` | Reducción por mínimo exento | [ITSGF 3.Nueve] (700.000 €) | `GrandesFortunas.lean:689` (`minimoExento`), `:742` | PARCIAL |
| `[127]` | Base liquidable (`[125]` − `[126]`) | [ITSGF 3.Nueve] | `GrandesFortunas.lean:695` (`baseLiquidable`) | PARCIAL |
| `[128]` | Patrimonio exento con progresividad | Sin texto legal expreso (ver la SIN VERIFICAR 1 del §1) | — | FALTA, con el mismo problema de anclaje que `[28]` del 714 |
| `[129]` | Cuota íntegra | [ITSGF 3.Once] (escala propia, distinta de la de la LIP) | `GrandesFortunas.lean:827` (`cuotaIntegra`) | PARCIAL |
| `[142]` | Valor neto de los elementos patrimoniales improductivos | [ITSGF 3.Doce.1] | `GrandesFortunas.lean:969` (`limiteDeLaCuotaIntegra`) y `:977` | PARCIAL |
| `[143]` `[144]` `[145]` | Base imponible general del IRPF (casilla `[0435]` del 100), base del ahorro (casilla `[0460]`) y marca de que ambas son cero | [ITSGF 3.Doce.1] | `GrandesFortunas.lean:969`, `:973` (`sumaDeLasTresCuotas`) | PARCIAL |
| `[146]` `[147]` | Dividendos de la DT 10.ª de la LIS y parte de la base del ahorro con ganancias de más de un año | [ITSGF 3.Doce.1] | `GrandesFortunas.lean:977` (`exceso`) | PARCIAL |
| — | **No hay casilla para la deducción de la cuota del patrimonio ni para el tope del 80 %**: el diseño va de `[147]` a `[210]` | [ITSGF 3.Quince], [ITSGF 3.Doce.1] | `GrandesFortunas.lean:986` (`reduccionDelLimite`), `:1170` | Observación: la deducción se calcula, pero el formulario no la desglosa en casilla |
| `[210]` | Cuota a ingresar | [ITSGF 3.Quince] | `GrandesFortunas.lean:1170` | FALTA la proyección |
| `[212]` | Diferencia a ingresar de la complementaria | LGT 122.2 | — | FALTA |
| `[I]` | Importe del ingreso | — | — | NO FORMALIZABLE |

Notas de estructura del 718 (todas del diseño de registro, no interpretación):

- La numeración salta de `[129]` a `[142]` y de `[147]` a `[210]`: **no existen las casillas `[123]`, `[124]`
  ni `[130]` a `[141]`**, ni `[148]` a `[209]`. Cualquier proyección debe respetar los huecos.
- El diseño declara el ejercicio como constante `2025` y el periodo `0A`, y el tipo de declaración admite solo
  `I` (ingreso), `U` (domiciliación) y `N` (negativa o resultado cero).
- Las seis primeras casillas de bienes del 718 (`[101]`–`[110]`) se corresponden una a una con los bloques
  A, B, C, E, F1, F2, G1, G2, G3, G4 del 714: la única diferencia de catálogo es que el 718 añade Q (`[119]`) y
  R (`[120]`) y omite D y H.
- **SIN VERIFICAR 3.** No he podido abrir el texto de la Orden HAC/652/2026 (modificación de la Orden
  HFP/587/2023): sé que existe y su fecha por la ficha de la AEAT y por el título del BOE, pero no he leído
  qué cambia en el modelo para 2025. El diseño de registro que sí he leído es el de 2025, así que las casillas
  son las de 2025; lo que queda sin verificar es **qué precepto de la Orden las introduce**.

## 3. Modelos 650 y 651 — Impuesto sobre Sucesiones y Donaciones

Aprobados por la **Orden HAP/2488/2014, de 29 de diciembre** (BOE-A-2014-13677, BOE de 31-12-2014), que aprueba
«los modelos 650, 651 y 655 de autoliquidación del ISD». Son modelos **estatales**, pero la AEAT solo los gestiona
en los supuestos en que el rendimiento no está cedido: **no residentes** (Oficina Nacional de Gestión Tributaria)
y **Ceuta y Melilla**. Para residentes en territorio común la gestión es de la Comunidad Autónoma, que usa su
propio modelo (a menudo con el mismo número y diseño distinto). Esto es decisivo para el alcance: formalizar el
650 y el 651 estatales formaliza la liquidación **estatal** (base, reducciones estatales del art. 20.2, tarifa del
art. 21.2 y coeficientes del art. 22), no las reducciones ni las tarifas autonómicas.

La AEAT **no publica diseño de registro** de estos modelos (no aparecen en
`https://sede.agenciatributaria.gob.es/Sede/ayuda/disenos-registro/resto-modelos.html`). El nivel de casilla se ha
obtenido de sus instrucciones oficiales, que numeran cada casilla y dicen qué la llena.

### 3.1 Modelo 650 (adquisición «mortis causa»)

| Casilla | Contenido | Regla de ley | Repo | Estado |
| --- | --- | --- | --- | --- |
| `01` | A) bienes inmuebles del caudal | [LISD 9.1] (valor real), [RISD 18] | `ISD/SucesionesYDonaciones.lean:635` (`baseImponible`), arte de `valorBien` | FALTA la proyección |
| `02` | B) bienes y derechos afectos a actividades empresariales | [LISD 9.1], [LISD 20.2.c] | ídem | FALTA la proyección |
| `03` | C) depósitos en cuenta corriente o de ahorro | [LISD 9.1] | ídem | FALTA la proyección |
| `04` | D) valores de cesión a terceros | [LISD 9.1] | ídem | FALTA la proyección |
| `05` | E) acciones y participaciones | [LISD 9.1], [LISD 16.1] (regla de valoración) | ídem | FALTA la proyección |
| `06` | F) joyas, vehículos, objetos de arte y antigüedades | [LISD 9.1] | ídem | FALTA la proyección |
| `07` | G) demás bienes y derechos de contenido económico | [LISD 9.1] | ídem | FALTA la proyección |
| `08` | H) cargas y gravámenes deducibles | [LISD 12] (cargas de la sucesión), [RISD 18] | `baseImponible` (`cargasYDeudasDeducibles`) | PARCIAL |
| `09` | I) ajuar doméstico: valor estimado, valor calculado (3 % del caudal relicto) y reducción del 3 % del valor catastral de la vivienda | [LISD 15], con el art. 1.321 del Código Civil | `ISD/SucesionesYDonaciones.lean` (`ajuarDomestico`), citado en `ISD/FlujosISD.lean` | PARCIAL: el ajuar está formalizado; falta la casilla y el desglose estimado/calculado |
| `10` | J) deudas deducibles | [LISD 13], [RISD 20] | `baseImponible` | PARCIAL |
| `11` | K) gastos deducibles (litigio, última enfermedad, entierro y funeral) | [LISD 14] (los enumera la ley; el [RISD 19] los desarrolla) | No localizado en `SucesionesYDonaciones.lean` | FALTA |
| `12` | L) bienes o derechos adicionables al caudal, con claves A1 a A4 | [LISD 11.1] y [LISD 11.2] (presunciones), incompatibilidad con ITP y AJD del [LISD 11.3] | `ISD/SucesionesYDonaciones.lean` (art. 11) | PARCIAL |
| `13` | M) exenciones comunes (bonos de caja de bancos industriales anteriores a la LISD) | **No está en la LISD vigente**: es una exención histórica que el formulario conserva (ver SIN VERIFICAR 7) | — | FALTA, sin anclaje claro |
| `14` | N) bienes y derechos legados a derechohabientes | [LISD 27] (porción hereditaria) | No localizado | FALTA |
| `15` | Suma de `01` a `07` | [LISD 9.1] | `baseImponible` | FALTA la casilla |
| `16` | Caudal relicto (`15` − `08`) | [LISD 9.1] | `baseImponible` | PARCIAL |
| `17` | Caudal hereditario neto (`16` − `10` − `11` − `13` + `09` + `12`) | [LISD 9.1], [LISD 15] | No hay `def` que encadene las seis magnitudes: ver **DISCREPANCIA 3** | FALTA |
| `18` | Caudal hereditario neto a repartir (`17` − `14`) | [LISD 27] | — | FALTA |
| `19` | Valor de la porción del caudal del sujeto pasivo | [LISD 27] | `ISD/FlujosISD.lean` (escenarios) | FALTA la casilla |
| `20` | Valor del legado | [LISD 27] | — | FALTA |
| `21` | Valor de los seguros de vida percibidos | [LISD 9.1.c] (las cantidades percibidas se acumulan a la porción hereditaria) | `ISD/SucesionesYDonaciones.lean` (`reduccionSeguroVida`) | PARCIAL |
| `22` | **Base imponible** (`19` + `20` + `21`) | [LISD 9.1] | `baseImponible` | PARCIAL |
| `23` | Reducción por parentesco: grupo I 15.956,87 € más 3.990,72 € por año menor de 21 (tope 47.858,59 €), grupo II 15.956,87 €, grupo III 7.993,46 €, grupo IV ninguna | [LISD 20.2.a] | `:1199` (`reduccionGrupoI`), `:1229` (`reduccionPorParentesco`) | PARCIAL |
| `24` | Reducción por discapacidad: 47.858,59 € (33 % a 64 %) y 150.253,03 € (65 % o más) | [LISD 20.2.a] | `:1247` (`reduccionPorDiscapacidad`) | PARCIAL |
| `25` | Reducción por seguros de vida: la del 100 % con el límite de 9.195,49 € y la de la DT 4.ª (contratados antes del 19-01-1987) | [LISD 20.2.b], [LISD DT4] | `:1270` (`reduccionSeguroVida`), `:1294` (terrorismo) | PARCIAL |
| `26` | Reducción del 95 % por empresa individual o participaciones exentas del art. 4.Ocho de la LIP | [LISD 20.2.c] | `:1354` (`reduccionEmpresaFamiliar`) | PARCIAL |
| `27` | Reducción del 95 % por la vivienda habitual del causante, con el límite de 122.606,47 € | [LISD 20.2.c] | `:1408` (`reduccionViviendaHabitual`) | PARCIAL |
| `28` | Reducción por explotaciones agrarias (90 %, 75 % y 50 %, con los incrementos de la Ley 19/1995) | **No está en el art. 20.2**: los beneficios de la Ley 49/1981 y de la Ley 19/1995 se aplican «en sus propios términos» (disposición final primera de la LISD) | No localizado | FALTA (depende de una ley externa: dato de entrada) |
| `29` | Reducción del 95 % por bienes del Patrimonio Histórico o Cultural | [LISD 20.2.c] | `:1593` (`reduccionPatrimonioHistorico`) | PARCIAL |
| `30` | Reducción por transmisión consecutiva «mortis causa» en 10 años | [LISD 20.3] (deducción de la base imponible de lo ya satisfecho) y [LISD 20.4] (no aplicable si sujeto pasivo o causante son no residentes) | `:1453` (`deduccionPorTransmisionesSucesivas`) | PARCIAL |
| `31`–`35` | Reducciones aprobadas por la Comunidad Autónoma (no aplicables en Ceuta y Melilla) | [LISD 20.1] por remisión a la ley autonómica | `Territorial/ISDyIPAutonomico*.lean` | FUERA DEL ALCANCE de este informe: es la capa autonómica |
| `36` | Total reducciones (`23` a `35`) | [LISD 20.1] | `:1168` (`baseLiquidable`) | PARCIAL |
| `37` | **Base liquidable** (`22` − `36`) | [LISD 20.1] | `:1168` | PARCIAL |
| `38` | Cuota íntegra (dos casillas, `a` y `b`, que suman) | [LISD 21.1], [LISD 21.2] (escala de 16 tramos) | `:1674` (`tramosTarifaEstatal`), `:1693` (`cuotaIntegraEstatal`) | PARCIAL: la escala está verificada contra el BOE |
| `39` | Coeficiente multiplicador por tramo de patrimonio preexistente y grupo | [LISD 22.2], [LISD 22.3] | `:1792` (`coeficienteEstatal`), tarifa de `:1790` | PARCIAL |
| `40` | Cuota tributaria (`38` × `39`) | [LISD 22.1] | `:1827` (`cuotaTributaria`) | PARCIAL |
| `41`–`46` | Tipo medio efectivo: base liquidable teórica (`41`), cuota íntegra teórica (`42`), coeficiente (`43`), cuota tributaria teórica (`44`), tipo medio (`45`) y cuota tributaria resultante (`46`) | [LISD 22.2] con el tipo medio de la nuda propiedad ([RISD 51]) y de la acumulación de donaciones ([RISD 61]) | No localizado | FALTA: el tipo medio de la nuda propiedad y de la acumulación no está formalizado |
| `47` | Cuota tributaria (general: `40`; tipo medio: `46`) | [LISD 22.1] | `:1827` | PARCIAL |
| `48` | Reducción por exceso de cuota (error de salto del coeficiente) | [LISD 22.2], párrafo segundo | `:1940` (`cuotaTributariaCorregida`) | PARCIAL |
| `49` | Cuota tributaria ajustada (`47` − `48`) | [LISD 22.2] | `:1940` | PARCIAL |
| `50` | Bonificación de Ceuta y Melilla (50 %, y 99 % para los grupos I y II) | [LISD 23 bis] | `:2120` (`bonificacionCeutaYMelilla`) | PARCIAL |
| `51`–`54` | Bonificaciones autonómicas (no aplicables en Ceuta y Melilla) | Ley autonómica | `Territorial/` | FUERA DE ALCANCE |
| `55` | Deducción por doble imposición internacional | [LISD 23.1], [LISD 23.2] | `ISD/SucesionesYDonaciones.lean` (art. 23) | PARCIAL |
| `56`–`58` | Deducciones autonómicas (no aplicables en Ceuta y Melilla) | Ley autonómica | `Territorial/` | FUERA DE ALCANCE |
| `59` | Otras deducciones y bonificaciones | [LISD 23] y [LISD 23 bis], residual | — | FALTA |
| `60` | Deducción de cuotas anteriores (liquidaciones parciales y complementarias) | LGT 122.2 | — | FALTA |
| `61` | Total deducciones y bonificaciones (`50` a `60`) | [LISD 23], [LISD 23 bis] | — | FALTA |
| `62` | Intereses de demora | LGT 26.4 | `LGT/` | FALTA la casilla |
| `63` | **Total a ingresar** (`49` − `61` + `62`) | [LISD 22], [LISD 23], [LISD 23 bis] | — | FALTA |

Casillas de la página 1 del 650, sin número de casilla en el modelo, con nombre propio: `G` (grupo de parentesco
I a IV), `W` (tramo de patrimonio preexistente: 0 a 402.678,11 €, hasta 2.007.380,43 €, hasta 4.020.770,98 € y
más), título sucesorio, causante, devengo, normativa aplicable, datos del documento, liquidación parcial o
complementaria, número de justificante y **cuota ingresada**. Todas ellas se proyectan como campos con nombre,
no como casillas de importe, salvo la cuota ingresada (que es la `60`).

### 3.2 Modelo 651 (adquisición «inter vivos», donaciones)

| Casilla | Contenido | Regla de ley | Repo | Estado |
| --- | --- | --- | --- | --- |
| `01` | Relación de bienes y derechos adquiridos por el donatario, con clave de bien (A1 a G) y clave de adquisición (P, N, U, H) | [LISD 9.1], [LISD 9.2] (usufructo, uso y habitación) | `ISD/SucesionesYDonaciones.lean` (arts. 9 y 26) | FALTA la proyección |
| `02` | Cargas y deudas deducibles (solo las garantizadas con derechos reales sobre lo donado, con liberación del deudor) | [LISD 16] (cargas) y [LISD 17] (deudas) | `baseImponible` | PARCIAL |
| `03` | **Base imponible** (valor neto de lo donado) | [LISD 9.1] | `baseImponible` | PARCIAL |
| `04` | Reducción del 95 % por empresa individual, negocio profesional o participaciones | [LISD 20.6] (las letras a, b y c son los requisitos, no reducciones distintas) | `:1547` (`reduccionDonacionEmpresaFamiliar`) | PARCIAL |
| `05` | Reducción por explotación agraria (incompatible con `04`) | No está en la LISD: Ley 19/1995 (ver la nota de la casilla `28` del 650) | No localizado | FALTA (dato de entrada) |
| `06` | Reducción del 95 % por bienes del Patrimonio Histórico | [LISD 20.7] | `:1593` (`reduccionPatrimonioHistorico`) | PARCIAL |
| `07`–`15` | Reducciones aprobadas por la Comunidad Autónoma (no aplicables en Ceuta y Melilla) | [LISD 20.7] | `Territorial/` | FUERA DE ALCANCE |
| `16` | Total reducciones | [LISD 20.5], [LISD 20.6] | `:1497` (`baseLiquidableEnDonacion`) | PARCIAL |
| `17` | **Base liquidable** (`03` − `16`) | [LISD 20.5] | `:1497` | PARCIAL |
| `18` | Cuota íntegra (descripción no leída: ver SIN VERIFICAR 4) | [LISD 21.1] | `:1693` (`cuotaIntegraEstatal`) | PARCIAL |
| `19` | Coeficiente multiplicador | [LISD 22.2] | `:1792` | PARCIAL |
| `20` | Cuota tributaria | [LISD 22.1] | `:1827` | PARCIAL |
| `21`–`26` | Tipo medio de la donación: base liquidable teórica (`21`), cuota íntegra teórica (`22`), coeficiente (`23`), y las tres casillas siguientes del cálculo | [LISD 22.2] con la acumulación de donaciones ([RISD 61]) | No localizado | FALTA |
| `27` | Cuota tributaria (general: la de `20`) | [LISD 22.1] | `:1827` | PARCIAL |
| `28` | Reducción por exceso de cuota | [LISD 22.2] | `:1940` | PARCIAL |
| `29` | (Descripción no leída: ver SIN VERIFICAR 4) | — | — | FALTA |
| `30` | Bonificación de Ceuta y Melilla (50 % de la parte proporcional; 99 % para grupos I y II) | [LISD 23 bis] | `:2120` | PARCIAL |
| `31`–`36` | Bonificaciones autonómicas (no aplicables en Ceuta y Melilla) | Ley autonómica | `Territorial/` | FUERA DE ALCANCE |
| `37` | Deducción por doble imposición internacional | [LISD 23.1], [LISD 23.2] | art. 23 | PARCIAL |
| `38` | Deducción de cuotas anteriores | LGT 122.2 | — | FALTA |
| `39`–`40` | Deducciones autonómicas (no aplicables en Ceuta y Melilla) | Ley autonómica | `Territorial/` | FUERA DE ALCANCE |
| `41` | Otras bonificaciones | [LISD 23 bis], residual | — | FALTA |
| `42` | Total bonificaciones y deducciones | — | — | FALTA |
| `43` | Intereses de demora | LGT 26.4 | `LGT/` | FALTA |
| `44` | **Total a ingresar** | — | — | FALTA |

Notas del ISD:

- **DISCREPANCIA 3 (el 650 tiene seis magnitudes encadenadas que la LISD no separa así).** Las casillas `15` a `18`
  del 650 introducen un desglose que la ley no usa: caudal relicto (`16`, valor menos cargas), caudal hereditario
  neto (`17`, que **suma** ajuar y adiciones y **resta** deudas, gastos y exenciones) y caudal a repartir (`18`,
  menos legados). La LISD habla solo de «valor neto de la adquisición individual de cada causahabiente» ([LISD
  9.1]) y del ajuar del art. 15. El módulo del repo calcula la base imponible como «valor de los bienes menos
  cargas y deudas deducibles» (`SucesionesYDonaciones.lean:635`), sin el paso intermedio `17`. No es un error del
  repo, pero al proyectar hay que decidir si `17` se modela como magnitud propia (con el ajuar y las adiciones
  dentro, que es lo que hace el formulario) o se deja fuera. Caso concreto: caudal relicto de 300.000 €, ajuar del
  3 % (9.000 €) y deudas de 20.000 € dan `17` = 289.000 €, mientras que la base imponible del heredero único
  (después de reducciones) parte de 309.000 € − 20.000 €.
- **SIN VERIFICAR 4.** Las descripciones literales de las casillas `18`, `24`, `25`, `26` y `29` del 651 no se han
  podido leer en las instrucciones descargadas (el texto extraído del PDF salta de la `20` a la `21` y no trae la
  `29`). Se deducen por el orden de la liquidación (cuota íntegra, cuota teórica, coeficiente teórico, tipo medio
  y cuota ajustada), pero quedan **SIN VERIFICAR a nivel de casilla individual**.
- **SIN VERIFICAR 5.** El importe de la reducción por explotaciones agrarias (casilla `28` del 650 y `05` del 651)
  depende de la Ley 19/1995 y de su desarrollo, que no está en `fuentes/es/`: no se ha verificado ninguno de sus
  porcentajes contra texto oficial.
- **SIN VERIFICAR 7 (casilla `13` del 650, exenciones comunes).** Las instrucciones describen la casilla como la
  de los «bonos de caja de bancos industriales y de negocios… cuya fecha de adquisición sea anterior al
  1901-1987» y la remiten al art. 19 de la LISD, pero el art. 19 vigente es el «derecho de adquisición por la
  Administración» y no una exención. No he localizado el precepto que hoy ampara esa exención: queda
  **SIN VERIFICAR**, y la casilla se modela como campo residual con valor cero si no hay bonos.
- El 650 y el 651 **no llevan la tarifa autonómica**: la escala del art. 21.2 y los coeficientes del art. 22 son
  estatales y son los que el repo tiene. Aplicar la tarifa autonómica es un paso posterior de la Comunidad, y por
  eso las casillas `31`–`35`, `51`–`54`, `56`–`58` (650) y `07`–`15`, `31`–`36`, `39`–`40` (651) quedan fuera.

## 4. Modelos 600, 620 y 630 — ITP y AJD

Aprobados por la **Orden de 4 de julio de 2001** (BOE-A-2001-13169, BOE de 07-07-2001), modificada por la
**Orden HAC/1927/2002, de 24 de julio** (BOE-A-2002-15340, BOE de 30-07-2002). Es el caso más claro de modelo
estatal con gestión casi enteramente autonómica: la ficha de la AEAT se titula «Modelos 600-610-615-620-630.
Transmisiones Patrimoniales y Actos Jurídicos Documentados — Autoliquidación del Impuesto (tramitación ante la
Agencia Estatal de Administración Tributaria: **Ceuta y Melilla y otros supuestos**)». De las instrucciones del
600 se lee textualmente que «las Ciudades Autónomas de Ceuta y Melilla no han asumido competencias en este
impuesto» y que, fuera de ellas, «deberán utilizarse, en su caso, los modelos aprobados por la propia Comunidad
Autónoma». La AEAT lo gestiona además para no residentes (ONGT) y para la rehabilitación y transmisión de
grandezas y títulos nobiliarios, que no está cedida.

La AEAT **no publica diseño de registro** de estos modelos. El nivel de detalle es el de los recuadros del
formulario y los corchetes de la liquidación, según sus instrucciones oficiales.

### 4.1 Modelo 600 (declaración-liquidación: TPO, operaciones societarias y AJD)

| Recuadro | Contenido | Regla de ley | Repo | Estado |
| --- | --- | --- | --- | --- |
| `(1)` | Delegación y Administración | — | — | NO FORMALIZABLE |
| `(2)` | Sujeto pasivo, con el cuadro de quién es sujeto pasivo en cada modalidad | [LITPAJD 8], [LITPAJD 29], [LITPAJD 30] | `ITPAJD/TransmisionesYActosJuridicos.lean` art. 8 | PARCIAL |
| `(3)` | Concepto: clave de tres letras (TU0, TU1, TR0, TM0, PO0, AU0, AD0, TV0, SX0, SO0, DN0, AP0…) y tipo de la clave | [LITPAJD 7], [LITPAJD 19], [LITPAJD 27], [LITPAJD 31] | `TransmisionesYActosJuridicos.lean` arts. 7, 11, 12 y 31 | FALTA la tabla del modelo (es un dato del formulario) |
| `(4)` | Devengo | [LITPAJD 49] | — | FALTA |
| `(5)` `(6)` `(7)` | Transmitente y número de transmitentes | — | — | NO FORMALIZABLE (identificación) |
| `(8)` | Tipo de documento: notarial, mercantil, judicial, administrativo o privado | [LITPAJD 27], [LITPAJD 31] | art. 31 | PARCIAL |
| `(9)` `(10)` `(11)` | Notario o fedatario, localidad y número de protocolo | — | — | NO FORMALIZABLE |
| `(12)` `(13)` | Concepto y ampliación de la naturaleza del acto | — | — | NO FORMALIZABLE |
| `(14)` `(15)` `(16)` `(17)` `(18)` `(19)` | Naturaleza urbana o rústica, referencia y valor catastral, superficie, situación y valor declarado | [LITPAJD 10] (base: el valor real), [LITPAJD 46] (comprobación) | art. 46 | PARCIAL |
| `(20)` | Valor real del bien o derecho | [LITPAJD 10.1] | `TransmisionesYActosJuridicos.lean` arts. 10 y siguientes | PARCIAL |
| `(21)` | Exento o no sujeto | [LITPAJD 45] (ocho sujetos exentos y treinta y ocho supuestos) | art. 45 | PARCIAL: el art. 45 está formalizado, la casilla no |
| `(22)` | Fundamento del beneficio fiscal o de la no sujeción | [LITPAJD 45], [LITPAJD 7.5] | arts. 7.5 y 45 | PARCIAL |
| `(23)` | Liquidación complementaria (número, fecha e importe) | LGT 122.2 | — | FALTA |
| `[1]` | Base imponible: valor real menos cargas (no las deudas) | [LITPAJD 10], [LITPAJD 11] | arts. 10 a 13 | PARCIAL |
| `[2]` `[3]` `[4]` | Porcentaje de reducción, importe de la reducción y base liquidable | [LITPAJD 45] (reducciones), [LITPAJD 11.1] | art. 45 | PARCIAL |
| `[5]` | Tipo de gravamen (en blanco si tributa por escala o cantidad fija) | [LITPAJD 11.1] (6 %, 4 % y 1 % supletorios), [LITPAJD 31.2] (0,50 % supletorio del AJD notarial), escala del [LITPAJD 12.1] | `TransmisionesYActosJuridicos.lean:1721` (`tipos supletorios`), `:1786` (`escala de arrendamientos`), `:1797` (`escala de letras`) | PARCIAL: los tipos y las dos escalas están formalizados |
| `[6]` | Cuota: tipo por base, o cuota de la escala, o cantidad fija | [LITPAJD 11], [LITPAJD 12], [LITPAJD 13] | arts. 11 a 13 | PARCIAL |
| `[7]` `[8]` `[9]` | Porcentaje de bonificación, su importe y cuota minorada | [LITPAJD 45.I.B] (bonificaciones), ley autonómica | art. 45 | PARCIAL |
| `[10]` `[11]` | Casillas disponibles: primera declaración en la complementaria, recargo del art. 61.3 de la LGT e intereses de demora | LGT 27 (recargo), LGT 26 (intereses) | `LGT/` | FALTA la casilla |
| `[12]` | **Total a ingresar** | — | — | FALTA |
| `(24)` | Presentador del documento | — | — | NO FORMALIZABLE |

### 4.2 Modelo 620 (transmisión de vehículos, embarcaciones y aeronaves usados)

| Recuadro | Contenido | Regla de ley | Repo | Estado |
| --- | --- | --- | --- | --- |
| `(1)` `(2)` `(5)` | Delegación, sujeto pasivo (el adquirente) y transmitente | [LITPAJD 8] | art. 8 | PARCIAL |
| `(3)` | Medio de transporte: vehículo, embarcación o aeronave | — | — | NO FORMALIZABLE |
| `(4)` | Fecha de transmisión (devengo) | [LITPAJD 49] | — | FALTA |
| `(6)` `(7)` `(8)` | Año de fabricación, fecha de matriculación y matrícula | — | — | NO FORMALIZABLE |
| `(9)` `(10)` `(11)` | Características técnicas del vehículo (potencia fiscal, gasolina o diésel), de la embarcación y de la aeronave | — | — | NO FORMALIZABLE |
| `(12)` `(13)` | Exento o no sujeto y su fundamento | [LITPAJD 45] | art. 45 | PARCIAL |
| `(14)` | Liquidación complementaria | LGT 122.2 | — | FALTA |
| `[1]` | Valor real del medio de transporte; potestativamente, el precio medio de venta de la Orden ministerial anual menos el porcentaje de deducción por años de uso, o el valor del contrato | [LITPAJD 10] y [LITPAJD 46] (comprobación por precios medios, con tasación pericial contradictoria) | art. 46 | FALTA como casilla y **dato externo**: los precios medios y los coeficientes salen de una Orden anual (hoy, Orden HFP/…), no de la ley |
| `[2]` | Tipo de gravamen vigente | [LITPAJD 11.1] y el tipo autonómico | `:1721` | PARCIAL |
| `[3]` | Cuota (`[1]` × `[2]`) | [LITPAJD 11] | art. 11 | PARCIAL |
| `[4]` `[5]` | Casillas disponibles (primera declaración, recargo del art. 27.2 y 5 de la LGT) | LGT 27 | `LGT/` | FALTA |
| `[6]` | **Total a ingresar** | — | — | FALTA |

### 4.3 Modelo 630 (AJD: letras de cambio y documentos que hacen sus veces)

| Recuadro | Contenido | Regla de ley | Repo | Estado |
| --- | --- | --- | --- | --- |
| `(1)` | Delegación de la AEAT | — | — | NO FORMALIZABLE |
| `(2)` | Sujeto pasivo: el librador y, si se emitió en el extranjero, el primer tenedor en España | [LITPAJD 41] | art. 41 | PARCIAL |
| `(3)` | Fecha de emisión o de primera tenencia en España | [LITPAJD 49] | — | FALTA |
| `(4)` | Número del efecto, municipio y provincia de emisión e importe y moneda | — | — | NO FORMALIZABLE |
| `(5)` | Cantidad girada en euros; si el vencimiento excede de seis meses, el duplo | [LITPAJD 37.1], [LITPAJD 37.2] | art. 37 | PARCIAL |
| liquidación | Cuota de la escala hasta 192.323,87 € y, por el exceso, a 0,018 € por cada 6,01 € o fracción, siempre en metálico | [LITPAJD 37.1] | `TransmisionesYActosJuridicos.lean:1797` (`EscalaDeLasLetrasDeCambio`) y `:3208` (`CuotaDeLetraDeCambio`, con el exceso) | FORMALIZADA la regla; FALTA la casilla |
| `[…]` `[6]` | Casillas disponibles y total a ingresar | LGT 27, LGT 26 | `LGT/` | FALTA |

Notas del ITP y AJD:

- **DISCREPANCIA 4 (el 601 no es «el otro ITP y AJD estatal»).** El modelo 601 **no existe en la AEAT**: la ficha
  de los modelos estatales de ITP y AJD (GC12) relaciona 600, 610, 615, 620 y 630 y no menciona el 601. El 601 es
  el modelo **de la Comunidad Autónoma de Andalucía** «del impuesto sobre transmisiones patrimoniales y actos
  jurídicos documentados, autoliquidación para adquisiciones continuadas de bienes muebles» (Orden de 22 de
  diciembre de 2021, BOJA núm. 250 de 30-12-2021). Otras comunidades usan también un 601 propio. No se debe
  proyectar como modelo estatal.
- **DISCREPANCIA 5 (el 621 tampoco es de la AEAT).** El modelo 621 aparece en las haciendas autonómicas (por
  ejemplo, la Agencia Tributaria de Andalucía publica su ayuda del 621 para vehículos usados), pero la AEAT solo
  publica el **620** para los medios de transporte usados. Cualquier casilla del 621 es autonómica.
- El modelo 600 tiene **tres modalidades en un solo impreso** (TPO, operaciones societarias y AJD): la clave del
  recuadro `(3)` decide cuál se liquida, y el repo ya tiene la regla de incompatibilidad del [LITPAJD 1.2] y la
  calificación por la naturaleza jurídica real del [LITPAJD 2.1]. Esa es la parte formalizable con más contenido;
  el resto de recuadros son datos identificativos.
- **SIN VERIFICAR 6.** No he comprobado contra la Orden ministerial anual los precios medios de venta ni los
  porcentajes de deducción por años de uso del modelo 620 (dato externo que cambia cada año). Tampoco he
  verificado la redacción vigente en 2025 de la Orden de 4 de julio de 2001: la AEAT sigue citándola como normativa
  del modelo y **no he encontrado una orden posterior que la sustituya** para el 600, el 620 o el 630.

## 5. Modelos que **no** son de la AEAT: 652, 653, 660, 661 y 670

Los cinco existen, pero no como modelos estatales: son modelos de Comunidad Autónoma o de Territorio Foral. Se
documentan aquí porque el encargo los mencionaba y porque es un error frecuente atribuírselos a la AEAT.

| Modelo | De quién es | Norma que lo aprueba (leída) | Contenido | Estado en el repo |
| --- | --- | --- | --- | --- |
| 652 | Cataluña (Agencia Tributaria de Cataluña) | Programa de ayuda de ISD de la ATC, que genera los modelos 650, 651, 652 y 653 (`https://atc.gencat.cat/es/utilitats/programes-ajuda/pa-isd/`) | ISD: seguros de vida («Declarar un seguro de vida por causa de muerte (modelo 652)») | NO FORMALIZABLE como modelo estatal: la base y la tarifa catalanas están en `Territorial/ISDyIPAutonomico.lean`, pero el modelo no |
| 653 | Cataluña (ATC) | Ídem | ISD: consolidación de dominio | NO FORMALIZABLE (ídem) |
| 660 | Navarra (Hacienda Foral) — y también Canarias, Castilla y León y Cantabria con modelos propios del mismo número | **Orden Foral 95/2019, de 1 de julio** (Navarra), que aprueba los modelos «651, 660 y 661» (`https://www.navarra.es/es/web/normativa-hacienda/…`) | ISD: **declaración** de sucesiones (no autoliquidación) | FUERA DE ALCANCE 2025 de este repo: régimen foral, `Territorial/RegimenesForales.lean` solo recoge parámetros |
| 661 | Navarra (Hacienda Foral) | Ídem | ISD: donaciones | FUERA DE ALCANCE 2025 (ídem) |
| 670 | Gipuzkoa (Diputación Foral) | **Orden Foral 361/2013, de 15 de abril**, que aprueba los modelos 670, 671 y 672 (`https://www.gipuzkoa.eus/es/web/ogasuna/impuestos/modelo/670`) | ISD: sucesiones | FUERA DE ALCANCE 2025 (ídem) |

Consecuencia para el repo: **no hay ninguna casilla de estos cinco modelos que formalizar como modelo de la
AEAT**. Lo que sí hay que formalizar del ISD catalán, navarro o guipuzcoano es la **tarifa, las reducciones y los
coeficientes** de cada territorio, que es lo que ya hace (o debe hacer) la capa `Territorial/`, no un formulario.

## 6. Recuento y prioridades

Unidades inventariadas y estado (contando cada casilla o grupo de casillas afín como una unidad):

| Modelo | Unidades | FORMALIZADO (regla, sin casilla) | PARCIAL | FALTA | NO FORMALIZABLE / FUERA DE ALCANCE |
| --- | --- | --- | --- | --- | --- |
| 714 | 36 filas de tabla (35 con estado) | 0 | 12 | 22 | 1 |
| 718 | 28 | 0 | 7 | 18 | 1 (más 2 filas de observación de estructura) |
| 650 | 49 | 0 | 24 | 22 | 3 (más las autonómicas, fuera) |
| 651 | 25 | 0 | 13 | 9 | 3 (más las autonómicas, fuera) |
| 600 | 21 | 0 | 11 | 5 | 5 |
| 620 | 12 | 0 | 4 | 5 | 3 |
| 630 | 7 | 1 (la escala del art. 37.1) | 2 | 2 | 2 |
| 652/653/660/661/670 | 5 modelos | 0 | 0 | 0 | 5 |

Los recuentos son los de las tablas de arriba, contando cada fila como una unidad (varias casillas contiguas
que comparten regla van en la misma fila: por ejemplo `[33]` a `[40]` del 714 o `31` a `35` del 650).

Ninguna casilla está FORMALIZADA como casilla: lo que está formalizado es la regla de ley que la llena. La tarea
pendiente es la proyección, y está detallada, tarea a tarea, en `revision/cobertura/s3m.json`.

