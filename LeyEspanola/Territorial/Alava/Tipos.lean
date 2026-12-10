import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.Territorial.IRPFAutonomico

/-!
# Álava: la escala de 2025 y sus parámetros

Parámetros del IRPF de la Diputación Foral de Álava para el período impositivo 2025: la escala general
del art. 75.1 de la Norma Foral 33/2013, de 27 de noviembre, del Impuesto sobre la Renta de las Personas
Físicas, la del ahorro del art. 76.1 y las tres cifras que el mismo texto fija para la base imponible
general y para la cuota íntegra (la reducción por tributación conjunta del art. 73 y las dos
minoraciones del art. 77). El módulo no liquida nada, no fija tipos medios ni aplica deducciones: fija
las tablas y las cifras para que los módulos de cálculo de este territorio las usen sin volver a
transcribirlas, y comprueba con `decide` que las cuotas acumuladas de cada escala encajan con sus
tipos.

Citas que se abrevian en los docstrings. Los cinco preceptos son de la Norma Foral 33/2013, de 27 de
noviembre, del Impuesto sobre la Renta de las Personas Físicas (B.O.T.H.A. nº 140, de 9 de diciembre de
2013); al lado de cada uno se indica la norma foral que fija esa redacción y el número del B.O.T.H.A.
donde se publica.

* [Álava 73] El art. 73, «Reducción por tributación conjunta»: la base imponible general se reduce en
  4.800 € anuales por autoliquidación cuando se opta por la tributación conjunta del art. 97, en la
  redacción del apartado Tres del artículo 1 de la Norma Foral 3/2025, de 9 de abril, para la revisión
  de determinados impuestos del sistema tributario del Territorio Histórico de Álava y de otras normas
  forales tributarias (B.O.T.H.A. nº 44, de 16 de abril de 2025), con efectos desde el 1 de enero de
  2025.
* [Álava 75.1] El art. 75, «Escala aplicable a la base liquidable general», apartado 1: ocho tramos del
  23 % al 49 %, en la redacción del número Diez del apartado Segundo del artículo 2 de la Norma Foral
  26/2023, de 22 de diciembre, de medidas tributarias para el año 2024 (B.O.T.H.A. nº 150, de 29 de
  diciembre de 2023), que es la vigente en 2024 y 2025; los apartados 2 y 3 del mismo artículo fijan el
  tipo medio de gravamen general y el ajuste por ganancias patrimoniales afectas.
* [Álava 76.1] El art. 76, «Escala aplicable a la base liquidable del ahorro», apartado 1: cinco tramos
  del 20 % al 25 %, en la redacción original de la Norma Foral 33/2013 (B.O.T.H.A. nº 140, de 9 de
  diciembre de 2013), que sigue siendo la de 2025; el apartado 2 fija el tipo medio de gravamen del
  ahorro.
* [Álava 77.1] El art. 77, «Minoración general de cuota y minoración por residencia en núcleos o zonas
  en riesgo de despoblación», apartado 1: 1.583 € por cada autoliquidación, sin que la cuota pueda
  resultar negativa, en la redacción del número Diez del apartado Tercero del artículo 2 de la Norma
  Foral 19/2024, de 20 de diciembre, de medidas tributarias para el año 2025 (B.O.T.H.A. nº 147, de 30
  de diciembre de 2024).
* [Álava 77.2] El apartado 2 del mismo artículo: 200 € más por cada autoliquidación para quien tiene su
  residencia habitual en las zonas o núcleos rurales con población igual o menor a 500 habitantes, en la
  misma redacción de 2025.

## Lo que se formaliza

* La escala general de 2025 ([Álava 75.1]): `escalaGeneralAlava2025`, con los ocho tramos que arrancan
  en 0, 17.720, 35.440, 53.160, 75.910, 105.130, 140.130 y 204.270 €, los tipos del 23 %, 28 %, 35 %,
  40 %, 45 %, 46 %, 47 % y 49 % y las cuotas íntegras acumuladas 0, 4.075,60, 9.037,20, 15.239,20,
  24.339,20, 37.488,20, 53.588,20 y 83.734,00 €.
* La escala del ahorro de 2025 ([Álava 76.1]): `escalaAhorroAlava2025`, con los cinco tramos que
  arrancan en 0, 2.500, 10.000, 15.000 y 30.000 €, los tipos del 20 %, 21 %, 22 %, 23 % y 25 % y las
  cuotas acumuladas 0, 500, 2.075, 3.175 y 6.625 €.
* Las tres cifras de 2025: `minoracionGeneral2025` (1.583 €, [Álava 77.1]), `minoracionDespoblacion2025`
  (200 €, [Álava 77.2]) y `reduccionConjunta2025` (4.800 €, [Álava 73]).
* Las comprobaciones de cada tabla: la continuidad de las cuotas acumuladas con los tipos
  (`escalaContinua`, porque `escalaCoherente` de `LeyEspanola.IRPF.CuotaYEscalas` da `true` en
  cualquier tabla), los importes en los dos extremos de cada escala, el ejemplo del manual y el
  contraste con las escalas estatales de los arts. 63.1 y 66.1 de la LIRPF, con las dos paráfrasis
  decidibles `EscalaContinua` y `EscalaCoherente`.

## Ejercicio de referencia

Las cifras son las del ejercicio 2025, el mismo de las escalas autonómicas que formalizan
`LeyEspanola.Territorial.IRPFAutonomico` y `LeyEspanola.Territorial.IRPFAutonomicoNorte`, para que los
parámetros de Álava se puedan comparar con los del régimen común sin mezclar años.

## Normas que fijan la redacción de 2025

Las cifras de 2025 no están en un solo texto:

* El artículo 75.1, en la redacción del número Diez del apartado Segundo del artículo 2 de la Norma
  Foral 26/2023, de 22 de diciembre, de medidas tributarias para el año 2024 (B.O.T.H.A. nº 150, de 29
  de diciembre de 2023), que se mantiene en 2025.
* El artículo 76.1, en su redacción original (B.O.T.H.A. nº 140, de 9 de diciembre de 2013), que el
  manual de Renta 2025 reproduce y que no se sustituye hasta la Norma Foral 3/2025, de 9 de abril, para
  la revisión de determinados impuestos del sistema tributario del Territorio Histórico de Álava y de
  otras normas forales tributarias (B.O.T.H.A. nº 44, de 16 de abril de 2025): su apartado Cuatro del
  artículo 11 le da la tabla de nueve tramos del 19 % al 28 %, con efectos desde el 1 de enero de 2026
  por la disposición final primera.
* El artículo 73, en la redacción del apartado Tres del artículo 1 de esa misma Norma Foral 3/2025, con
  efectos desde el 1 de enero de 2025, que deja una sola cifra de 4.800 € y suprime los 4.169 € que el
  apartado 2 reconocía a las unidades familiares del artículo 98.2.
* Los artículos 77.1 y 77.2, en la redacción del número Diez del apartado Tercero del artículo 2 de la
  Norma Foral 19/2024, de 20 de diciembre, de medidas tributarias para el año 2025 (B.O.T.H.A. nº 147,
  de 30 de diciembre de 2024).
* Las cifras de 2026 con las que se contrasta, en los números del apartado Cuarto del artículo 2 de la
  Norma Foral 21/2025, de 19 de diciembre, de medidas tributarias para el año 2026 (B.O.T.H.A. nº 147,
  de 29 de diciembre de 2025): número Tres (art. 73, 4.896 €), número Cuatro (art. 75.1, primer tramo
  hasta 18.080 €) y número Cinco (art. 77.1, 1.615 €), más la tabla del ahorro del artículo 76.1 de la
  Norma Foral 3/2025.

Interpretación: las tablas son las de 2025 y no las del texto consolidado que la Diputación publica
hoy —actualizado a 2026—, porque el período impositivo de referencia es 2025 y porque las cifras de
2026 no son una simple actualización de las de este módulo: la escala general arranca allí en 18.080 €,
la del ahorro tiene nueve tramos del 19 % al 28 %, la reducción del art. 73 es de 4.896 € y la
minoración del art. 77.1, de 1.615 €.
Caso: una base liquidable general de 17.720 € deja en 2025 una cuota de escala de 4.075,60 €; con la
tabla de 2026 esos 17.720 € ni siquiera son una base de arranque, porque el primer tramo llega a
18.080 € y devenga 4.158,40 €.
Fuente: Manual para la declaración del IRPF, ejercicio 2025, de la Diputación Foral de Álava
(https://web.araba.eus/documents/d/araba/manual_renta_renta2025_es-pdf), cap. 11, pp. 189-193; Norma
Foral 21/2025, de 19 de diciembre, de medidas tributarias para el año 2026 (B.O.T.H.A. nº 147, de 29 de
diciembre de 2025) y Norma Foral 3/2025, de 9 de abril (B.O.T.H.A. nº 44, de 16 de abril de 2025) con su
disposición final primera, detalladas en «Normas que fijan la redacción de 2025»; Norma Foral 33/2013 en
el texto consolidado a 2026 que publica la Diputación
(https://web.araba.eus/documents/d/araba/indice_norma-foral_irpf_cas-8-pdf), arts. 73, 75.1, 76.1,
77.1 y 77.2.

## Simplificaciones

* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`; los importes con céntimos se escriben con `eurosConCentimos`, de
  `LeyEspanola.Territorial.IRPFAutonomico`, para que la tabla se lea tal como la publica la norma.
  Caso: el 23 % de 3,33 € (333 céntimos) son 0,7659 €; el modelo devuelve 76 céntimos y el redondeo al
  céntimo más próximo daría 77.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún tramo, umbral ni requisito del texto.
* El art. 76.1 de 2025 publica los tipos por partes de la base y no las cuotas íntegras acumuladas: el
  módulo declara las que resultan de esos tipos —0, 500, 2.075, 3.175 y 6.625 €— y las verifica con
  `escalaContinua`, de modo que una cuota mal transcrita rompe la comprobación.
  Caso: 30.000 € de base del ahorro dan 6.625,00 € con la tabla de 2025 (500 + 1.575 + 1.100 + 3.450);
  los 6.225,00 € que figuran en el art. 76.1 del texto consolidado a 2026 son la cuota acumulada de la
  escala de nueve tramos de ese año y, emparejados con los tipos de 2025, dejarían la tabla incoherente
  con sus propios tipos.
  Fuente: Manual de Renta 2025 de Álava, cap. 11.3, p. 191 (tabla de tipos y ejemplo del capítulo);
  Norma Foral 33/2013, art. 76.1 (B.O.T.H.A. nº 140, de 9 de diciembre de 2013); Norma Foral 3/2025, de
  9 de abril (B.O.T.H.A. nº 44, de 16 de abril de 2025) y su disposición final primera, para la tabla de
  nueve tramos que rige desde el 1 de enero de 2026, detallada en «Normas que fijan la redacción de
  2025».
* La minoración por residencia en núcleos o zonas en riesgo de despoblación se modela como una cifra
  más de 200 € por autoliquidación; el requisito de residencia del art. 77.2 —zonas o núcleos rurales
  con población igual o menor a 500 habitantes— se recibe como dato y no se formaliza aquí.
  Caso: un contribuyente con residencia habitual en un núcleo rural de 400 habitantes minora
  1.583 + 200 = 1.783 €; otro con residencia habitual en un núcleo de 900 habitantes minora 1.583 €.
  Fuente: Norma Foral 33/2013, art. 77.2 en el texto consolidado que publica la Diputación Foral de
  Álava (https://web.araba.eus/documents/d/araba/indice_norma-foral_irpf_cas-8-pdf), donde el requisito
  de población lleva notas de reforma de 2022 y de 2024 y ninguna posterior; el cap. 11.2, p. 190, del
  manual de Renta 2025 reproduce, en ese párrafo, una redacción anterior (ver «Duda»).

## Duda

* La Norma Foral 33/2013 no está entre los textos de `fuentes/`, así que `scripts/norma.py desfase` no
  vigila si sus artículos se reforman: las cifras de este módulo se contrastan a mano con el manual de
  Renta 2025 y con el texto consolidado del portal de la Diputación, y una reforma posterior no rompería
  ninguna compilación.
  Caso: el art. 77.1 pasó de 1.583 € a 1.615 € y el art. 73 de 4.800 € a 4.896 € con efectos de 1 de
  enero de 2026; el módulo, que solo conoce 2025, sigue siendo correcto para su ejercicio y ninguna
  comprobación automática avisaría de que hay una redacción posterior.
  Fuente: Norma Foral 21/2025, de 19 de diciembre, de medidas tributarias para el año 2026 (B.O.T.H.A.
  nº 147, de 29 de diciembre de 2025), detallada en «Normas que fijan la redacción de 2025»; Norma Foral
  33/2013, arts. 73 y 77.1 en el texto consolidado a 2026 que publica la Diputación Foral de Álava
  (https://web.araba.eus/documents/d/araba/indice_norma-foral_irpf_cas-8-pdf); `fuentes/` no contiene
  ninguna norma foral.
* El cap. 11.2 del manual de Renta 2025 (p. 190) describe la minoración por despoblación con una
  redacción del art. 77.2 que no es la vigente: remite el requisito a las zonas de la disposición
  adicional trigésima cuarta, mientras que la Norma Foral pide residencia habitual en zonas o núcleos
  rurales con población igual o menor a 500 habitantes. El módulo sigue la Norma Foral —la redacción de
  2025 del artículo 77.2, detallada en «Normas que fijan la redacción de 2025»—, y la diferencia no
  alcanza a la única cifra que formaliza —los 200 €— sino a quién los aplica.
  Caso: un contribuyente con residencia habitual en un núcleo de 400 habitantes que no figura en el
  listado de la disposición adicional trigésima cuarta minora 1.783 € con el texto de la Norma Foral y
  1.583 € con el del manual.
  Fuente: Norma Foral 19/2024, de 20 de diciembre (B.O.T.H.A. nº 147, de 30 de diciembre de 2024),
  detallada en «Normas que fijan la redacción de 2025»; Norma Foral 33/2013, art. 77.2 en el texto
  consolidado que publica la Diputación Foral de Álava
  (https://web.araba.eus/documents/d/araba/indice_norma-foral_irpf_cas-8-pdf); Manual para la
  declaración del IRPF, ejercicio 2025, de la Diputación Foral de Álava
  (https://web.araba.eus/documents/d/araba/manual_renta_renta2025_es-pdf), cap. 11.2, p. 190.

## Queda fuera de este módulo

El tipo medio de gravamen general y del ahorro (arts. 75.2 y 76.2), el ajuste de la cuota por las
ganancias patrimoniales afectas a actividades económicas (art. 75.3) y el gravamen especial del 3 %
sobre la transmisión de valores admitidos a negociación (disposición adicional vigésima): son reglas de
liquidación y no tablas de tipos, y este módulo solo fija parámetros.
-/

namespace LeyEspanola.Territorial.Alava.Tipos

open LeyEspanola.IRPF
open LeyEspanola.IRPF.CuotaYEscalas
  (escalaAhorroEstatal escalaCoherente escalaGeneralEstatal tiposMarginales)
open LeyEspanola.Territorial.IRPFAutonomico (eurosConCentimos)

/-! ## Comprobación de una tabla de escala

`LeyEspanola.IRPF.CuotaYEscalas.escalaCoherente` no comprueba la coherencia de una tabla: para cada
tramo `t`, `aplicarEscala escala t.hasta` elige el propio `t` y el exceso es cero, de modo que devuelve
su `cuotaPrevia` y la comprobación sale `true` en cualquier lista de tramos con bases de arranque
crecientes, también en una cuyas cuotas acumuladas sean todas cero (`escalaCoherente_noDistingue`). La
comprobación que sí distingue es `escalaContinua`, que exige que las bases de arranque crezcan y que
cada cuota acumulada sea la del tramo anterior más el tipo del anterior aplicado al tramo de base que
cubre. -/

/-- Coherencia de una tabla según `LeyEspanola.IRPF.CuotaYEscalas.escalaCoherente`, como proposición
decidible. -/
def EscalaCoherente (escala : List TramoEscala) : Prop :=
  escalaCoherente escala = true

instance (escala : List TramoEscala) : Decidable (EscalaCoherente escala) :=
  inferInstanceAs (Decidable (escalaCoherente escala = true))

/-- Continuidad de una tabla de escala: las bases de arranque crecen estrictamente y la cuota íntegra
acumulada de cada tramo es la del tramo anterior más el tipo del anterior aplicado al tramo de base que
cubre. -/
def escalaContinua : List TramoEscala → Bool
  | [] => true
  | [_] => true
  | t :: u :: ts =>
      (decide (t.hasta < u.hasta) &&
        t.cuotaPrevia + aplicarPB (u.hasta - t.hasta) t.tipoPB == u.cuotaPrevia) &&
        escalaContinua (u :: ts)

/-- Continuidad de las cuotas acumuladas de una tabla, como proposición decidible. -/
def EscalaContinua (escala : List TramoEscala) : Prop :=
  escalaContinua escala = true

instance (escala : List TramoEscala) : Decidable (EscalaContinua escala) :=
  inferInstanceAs (Decidable (escalaContinua escala = true))

/-- Tabla de dos tramos con la cuota acumulada del segundo sin escribir: el 23 % de 17.720 € son
4.075,60 € y la tabla declara cero. -/
def tablaMalTranscrita : List TramoEscala :=
  [⟨euros 0, 0, 2300⟩, ⟨euros 17720, 0, 2800⟩]

/-- [Álava 75.1] `escalaCoherente` da `true` en la tabla mal transcrita: no distingue una tabla de otra
y por eso el módulo no la usa como comprobación de las cuotas acumuladas. -/
theorem escalaCoherente_noDistingue : escalaCoherente tablaMalTranscrita = true := by decide

/-- La comprobación con contenido rechaza la tabla mal transcrita que la del IRPF acepta: sin
`escalaContinua`, las cuotas acumuladas de 2025 podrían estar inventadas y las comprobaciones saldrían
igual. -/
theorem tablaMalTranscrita_noEsContinua :
    escalaContinua tablaMalTranscrita = false ∧ escalaCoherente tablaMalTranscrita = true := by
  decide

example : ¬ EscalaContinua tablaMalTranscrita := by decide

/-- Tabla con el segundo tramo repetido: el tercero arranca en la misma base que el segundo y declara su
misma cuota, de modo que encadena sin error pero duplica un tramo que la ley no tiene. -/
def tablaConTramoRepetido : List TramoEscala :=
  [⟨euros 0, 0, 2300⟩, ⟨euros 17720, eurosConCentimos 4075 60, 2800⟩,
    ⟨euros 17720, eurosConCentimos 4075 60, 2800⟩]

/-- La tabla con un tramo repetido no es continua: las bases de arranque tienen que crecer, y sin esa
condición la cuota duplicada encadenaría con la del tramo anterior. -/
theorem tablaConTramoRepetido_noEsContinua : escalaContinua tablaConTramoRepetido = false := by
  decide

example : ¬ EscalaContinua tablaConTramoRepetido := by decide

/-! ## Escala general (art. 75.1) -/

/-- [Álava 75.1] Escala general del IRPF de Álava para 2025, en céntimos y puntos básicos: ocho tramos
del 23 % al 49 %, el último «en adelante».

| Base liquidable general hasta (€) | Cuota íntegra (€) | Resto de base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 17.720,00 | 23,00 |
| 17.720,00 | 4.075,60 | 17.720,00 | 28,00 |
| 35.440,00 | 9.037,20 | 17.720,00 | 35,00 |
| 53.160,00 | 15.239,20 | 22.750,00 | 40,00 |
| 75.910,00 | 24.339,20 | 29.220,00 | 45,00 |
| 105.130,00 | 37.488,20 | 35.000,00 | 46,00 |
| 140.130,00 | 53.588,20 | 64.140,00 | 47,00 |
| 204.270,00 | 83.734,00 | En adelante | 49,00 | -/
def escalaGeneralAlava2025 : List TramoEscala :=
  [ ⟨euros 0, 0, 2300⟩
  , ⟨euros 17720, eurosConCentimos 4075 60, 2800⟩
  , ⟨euros 35440, eurosConCentimos 9037 20, 3500⟩
  , ⟨euros 53160, eurosConCentimos 15239 20, 4000⟩
  , ⟨euros 75910, eurosConCentimos 24339 20, 4500⟩
  , ⟨euros 105130, eurosConCentimos 37488 20, 4600⟩
  , ⟨euros 140130, eurosConCentimos 53588 20, 4700⟩
  , ⟨euros 204270, eurosConCentimos 83734 0, 4900⟩ ]

/-- [Álava 75.1] Bases liquidables generales en las que arranca cada tramo de 2025, en céntimos. -/
def basesDeLaEscalaGeneralAlava2025 : List Centimos :=
  escalaGeneralAlava2025.map (·.hasta)

/-- [Álava 75.1] Cuotas íntegras acumuladas de la tabla general de 2025, en céntimos. -/
def cuotasDeLaEscalaGeneralAlava2025 : List Centimos :=
  escalaGeneralAlava2025.map (·.cuotaPrevia)

/-- [Álava 75.1] Tipos marginales de la escala general de 2025, en puntos básicos. -/
def tiposDeLaEscalaGeneralAlava2025 : List PuntosBasicos :=
  tiposMarginales escalaGeneralAlava2025

/-- [Álava 75.1] Verificación de la tabla: las bases en las que arranca cada tramo son 0, 17.720,
35.440, 53.160, 75.910, 105.130, 140.130 y 204.270 euros. -/
theorem basesDeLaEscalaGeneralAlava2025_valores :
    basesDeLaEscalaGeneralAlava2025 =
      [0, 1772000, 3544000, 5316000, 7591000, 10513000, 14013000, 20427000] := by decide

/-- [Álava 75.1] Verificación de la tabla: las cuotas íntegras acumuladas son 0, 4.075,60, 9.037,20,
15.239,20, 24.339,20, 37.488,20, 53.588,20 y 83.734,00 euros. -/
theorem cuotasDeLaEscalaGeneralAlava2025_valores :
    cuotasDeLaEscalaGeneralAlava2025 =
      [0, 407560, 903720, 1523920, 2433920, 3748820, 5358820, 8373400] := by decide

/-- [Álava 75.1] Verificación de la tabla: los tipos marginales son el 23 %, el 28 %, el 35 %, el 40 %,
el 45 %, el 46 %, el 47 % y el 49 %. -/
theorem tiposDeLaEscalaGeneralAlava2025_valores :
    tiposDeLaEscalaGeneralAlava2025 = [2300, 2800, 3500, 4000, 4500, 4600, 4700, 4900] := by decide

/-- [Álava 75.1] La tabla pasa la comprobación `escalaCoherente` del IRPF, que es la que se enuncia en
los demás módulos de escalas del repositorio y sale `true` en cualquier tabla (ver
`escalaCoherente_noDistingue`). -/
theorem escalaGeneralAlava2025_coherente : escalaCoherente escalaGeneralAlava2025 = true := by decide

/-- [Álava 75.1] Las cuotas íntegras acumuladas de la tabla son las que resultan de aplicar los tipos de
los tramos anteriores: ninguna está transcrita de más ni de menos. -/
theorem escalaGeneralAlava2025_continua : escalaContinua escalaGeneralAlava2025 = true := by decide

example : EscalaCoherente escalaGeneralAlava2025 := by decide
example : EscalaContinua escalaGeneralAlava2025 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 17.720 €: el 23 % de 17.720 € son 4.075,60 €. -/
theorem cuotaGeneralHasta17720 :
    aplicarEscala escalaGeneralAlava2025 (euros 17720) = eurosConCentimos 4075 60 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 35.440 €: 4.075,60 € más el 28 % de 17.720 €. -/
theorem cuotaGeneralHasta35440 :
    aplicarEscala escalaGeneralAlava2025 (euros 35440) = eurosConCentimos 9037 20 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 53.160 €: 9.037,20 € más el 35 % de 17.720 €. -/
theorem cuotaGeneralHasta53160 :
    aplicarEscala escalaGeneralAlava2025 (euros 53160) = eurosConCentimos 15239 20 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 75.910 €: 15.239,20 € más el 40 % de 22.750 €. -/
theorem cuotaGeneralHasta75910 :
    aplicarEscala escalaGeneralAlava2025 (euros 75910) = eurosConCentimos 24339 20 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 105.130 €: 24.339,20 € más el 45 % de 29.220 €. -/
theorem cuotaGeneralHasta105130 :
    aplicarEscala escalaGeneralAlava2025 (euros 105130) = eurosConCentimos 37488 20 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 140.130 €: 37.488,20 € más el 46 % de 35.000 €. -/
theorem cuotaGeneralHasta140130 :
    aplicarEscala escalaGeneralAlava2025 (euros 140130) = eurosConCentimos 53588 20 := by decide

/-- [Álava 75.1] Cuota íntegra acumulada hasta 204.270 €, el extremo de la tabla: 53.588,20 € más el
47 % de 64.140 €, 83.734,00 €. -/
theorem cuotaGeneralHasta204270 :
    aplicarEscala escalaGeneralAlava2025 (euros 204270) = eurosConCentimos 83734 0 := by decide

/-- [Álava 75.1] Una base liquidable general de 0 € no devenga cuota. -/
theorem escalaGeneralAlava2025_cero : aplicarEscala escalaGeneralAlava2025 0 = 0 := by decide

/-- [Álava 75.1] La escala grava desde el primer euro: 100 € de base general devengan 23 €, que es el
23 % de esos 100 € y no una cuota de arranque. -/
theorem escalaGeneralAlava2025_cienEuros :
    aplicarEscala escalaGeneralAlava2025 (euros 100) = euros 23 := by decide

/-- [Álava 75.1] En el último tramo el tipo marginal es el 49 %: el exceso de 100 € sobre 204.270 €
devenga 49 € (4.900 céntimos). -/
theorem escalaGeneralAlava2025_ultimoTramoMarginal :
    aplicarEscala escalaGeneralAlava2025 (euros 204270 + 10000) =
      eurosConCentimos 83734 0 + euros 49 := by decide

/-- [Álava 75.1] La tabla no tiene ningún tramo por encima del que arranca en 204.270 €: para toda base
liquidable general que lo alcance, la cuota es la acumulada hasta ahí más el 49 % del exceso. -/
theorem escalaGeneralAlava2025_ultimoTramo (b : Centimos) (h : euros 204270 ≤ b) :
    aplicarEscala escalaGeneralAlava2025 b =
      eurosConCentimos 83734 0 + aplicarPB (b - euros 204270) 4900 := by
  have h1 : euros 0 ≤ b := Nat.zero_le b
  have h2 : euros 17720 ≤ b := Nat.le_trans (by decide) h
  have h3 : euros 35440 ≤ b := Nat.le_trans (by decide) h
  have h4 : euros 53160 ≤ b := Nat.le_trans (by decide) h
  have h5 : euros 75910 ≤ b := Nat.le_trans (by decide) h
  have h6 : euros 105130 ≤ b := Nat.le_trans (by decide) h
  have h7 : euros 140130 ≤ b := Nat.le_trans (by decide) h
  simp [escalaGeneralAlava2025, eurosConCentimos, aplicarEscala, aplicarEscala.go,
    h1, h2, h3, h4, h5, h6, h7, h]

/-- [Álava 75.1] Por debajo de 17.720 € rige el único tipo del primer tramo: para toda base que no
alcance esa cifra, la cuota de la escala es el 23 % de la base. -/
theorem escalaGeneralAlava2025_primerTramo (b : Centimos) (h : b < euros 17720) :
    aplicarEscala escalaGeneralAlava2025 b = aplicarPB b 2300 := by
  have h0 : euros 0 ≤ b := Nat.zero_le b
  have hb : b - euros 0 = b := Nat.sub_zero b
  simp [escalaGeneralAlava2025, eurosConCentimos, aplicarEscala, aplicarEscala.go, h0,
    Nat.not_le.mpr h, hb]

/-- [Álava 75.1] El ejemplo del capítulo 11 del manual de Renta 2025: una base liquidable general de
19.350 € deja 4.532,00 € de cuota de escala, 4.075,60 € hasta 17.720 € más el 28 % de 1.630 €. -/
theorem cuotaGeneralHasta19350_delManual :
    aplicarEscala escalaGeneralAlava2025 (euros 19350) = eurosConCentimos 4532 0 := by decide

/-! ## Escala del ahorro (art. 76.1) -/

/-- [Álava 76.1] Escala del ahorro del IRPF de Álava para 2025, en céntimos y puntos básicos: cinco
tramos del 20 % al 25 %. La redacción de 2025 publica los tipos por partes de la base y no las cuotas
íntegras acumuladas, que son las que resultan de aplicarlos: 0, 500, 2.075, 3.175 y 6.625 €.

| Parte de la base liquidable del ahorro (€) | Cuota íntegra acumulada al inicio del tramo (€) | Tipo (%) |
| --- | --- | --- |
| Hasta 2.500,00 | 0,00 | 20,00 |
| De 2.500,01 a 10.000,00 | 500,00 | 21,00 |
| De 10.000,01 a 15.000,00 | 2.075,00 | 22,00 |
| De 15.000,01 a 30.000,00 | 3.175,00 | 23,00 |
| De 30.000,01 en adelante | 6.625,00 | 25,00 | -/
def escalaAhorroAlava2025 : List TramoEscala :=
  [ ⟨euros 0, 0, 2000⟩
  , ⟨euros 2500, euros 500, 2100⟩
  , ⟨euros 10000, eurosConCentimos 2075 0, 2200⟩
  , ⟨euros 15000, eurosConCentimos 3175 0, 2300⟩
  , ⟨euros 30000, eurosConCentimos 6625 0, 2500⟩ ]

/-- [Álava 76.1] Bases del ahorro en las que arranca cada tramo de 2025, en céntimos. -/
def basesDeLaEscalaAhorroAlava2025 : List Centimos :=
  escalaAhorroAlava2025.map (·.hasta)

/-- [Álava 76.1] Cuotas íntegras acumuladas de la tabla del ahorro de 2025, en céntimos. -/
def cuotasDeLaEscalaAhorroAlava2025 : List Centimos :=
  escalaAhorroAlava2025.map (·.cuotaPrevia)

/-- [Álava 76.1] Tipos marginales de la escala del ahorro de 2025, en puntos básicos. -/
def tiposDeLaEscalaAhorroAlava2025 : List PuntosBasicos :=
  tiposMarginales escalaAhorroAlava2025

/-- [Álava 76.1] Verificación de la tabla: las bases en las que arranca cada tramo son 0, 2.500,
10.000, 15.000 y 30.000 euros. -/
theorem basesDeLaEscalaAhorroAlava2025_valores :
    basesDeLaEscalaAhorroAlava2025 = [0, 250000, 1000000, 1500000, 3000000] := by decide

/-- [Álava 76.1] Verificación de la tabla: las cuotas íntegras acumuladas son 0, 500, 2.075, 3.175 y
6.625 euros. -/
theorem cuotasDeLaEscalaAhorroAlava2025_valores :
    cuotasDeLaEscalaAhorroAlava2025 = [0, 50000, 207500, 317500, 662500] := by decide

/-- [Álava 76.1] Verificación de la tabla: los tipos marginales son el 20 %, el 21 %, el 22 %, el 23 % y
el 25 %. -/
theorem tiposDeLaEscalaAhorroAlava2025_valores :
    tiposDeLaEscalaAhorroAlava2025 = [2000, 2100, 2200, 2300, 2500] := by decide

/-- [Álava 76.1] La tabla del ahorro pasa la comprobación `escalaCoherente` del IRPF, que sale `true` en
cualquier tabla (ver `escalaCoherente_noDistingue`). -/
theorem escalaAhorroAlava2025_coherente : escalaCoherente escalaAhorroAlava2025 = true := by decide

/-- [Álava 76.1] Cada cuota íntegra acumulada de la tabla del ahorro es la que resulta de aplicar los
tipos de los tramos anteriores, incluidas las tres que la redacción de 2025 no publica. -/
theorem escalaAhorroAlava2025_continua : escalaContinua escalaAhorroAlava2025 = true := by decide

example : EscalaCoherente escalaAhorroAlava2025 := by decide
example : EscalaContinua escalaAhorroAlava2025 := by decide

/-- [Álava 76.1] Cuota íntegra acumulada hasta 2.500 €: el 20 % de 2.500 € son 500 €. -/
theorem cuotaAhorroHasta2500 :
    aplicarEscala escalaAhorroAlava2025 (euros 2500) = euros 500 := by decide

/-- [Álava 76.1] Cuota íntegra acumulada hasta 10.000 €: 500 € más el 21 % de 7.500 €. -/
theorem cuotaAhorroHasta10000 :
    aplicarEscala escalaAhorroAlava2025 (euros 10000) = eurosConCentimos 2075 0 := by decide

/-- [Álava 76.1] Cuota íntegra acumulada hasta 15.000 €: 2.075 € más el 22 % de 5.000 €. -/
theorem cuotaAhorroHasta15000 :
    aplicarEscala escalaAhorroAlava2025 (euros 15000) = eurosConCentimos 3175 0 := by decide

/-- [Álava 76.1] Cuota íntegra acumulada hasta 30.000 €, el extremo de la tabla de 2025: 3.175 € más el
23 % de 15.000 €, 6.625,00 €, sin que el tramo del 25 % añada nada porque el exceso es cero. -/
theorem cuotaAhorroHasta30000 :
    aplicarEscala escalaAhorroAlava2025 (euros 30000) = eurosConCentimos 6625 0 := by decide

/-- [Álava 76.1] Una base liquidable del ahorro de 0 € no devenga cuota. -/
theorem escalaAhorroAlava2025_cero : aplicarEscala escalaAhorroAlava2025 0 = 0 := by decide

/-- [Álava 76.1] La escala del ahorro grava desde el primer euro al 20 %: 100 € de base devengan 20 €. -/
theorem escalaAhorroAlava2025_cienEuros :
    aplicarEscala escalaAhorroAlava2025 (euros 100) = euros 20 := by decide

/-- [Álava 76.1] Por encima de 30.000 € la escala no tiene más tramos: el 25 % grava todo el exceso, de
modo que 100 € más sobre el extremo devengan 25 € (2.500 céntimos). -/
theorem escalaAhorroAlava2025_ultimoTramoMarginal :
    aplicarEscala escalaAhorroAlava2025 (euros 30000 + 10000) =
      eurosConCentimos 6625 0 + euros 25 := by decide

/-- [Álava 76.1] Para toda base del ahorro que alcance los 30.000 €, la cuota es la acumulada hasta esa
cifra más el 25 % del exceso: en los cinco tramos de 2025 el último tipo es el marginal del exceso y no
un tipo único sobre el total. -/
theorem escalaAhorroAlava2025_enElLimite (b : Centimos) (h : euros 30000 ≤ b) :
    aplicarEscala escalaAhorroAlava2025 b =
      eurosConCentimos 6625 0 + aplicarPB (b - euros 30000) 2500 := by
  have h1 : euros 0 ≤ b := Nat.zero_le b
  have h2 : euros 2500 ≤ b := Nat.le_trans (by decide) h
  have h3 : euros 10000 ≤ b := Nat.le_trans (by decide) h
  have h4 : euros 15000 ≤ b := Nat.le_trans (by decide) h
  simp [escalaAhorroAlava2025, eurosConCentimos, aplicarEscala, aplicarEscala.go, h1, h2, h3, h4, h]

/-- [Álava 76.1] El ejemplo del capítulo 11 del manual de Renta 2025: una base liquidable del ahorro de
16.300 € deja 3.474,00 € de cuota en los cuatro tramos a los que alcanza (500 + 1.575 + 1.100 + 299). -/
theorem cuotaAhorroHasta16300_delManual :
    aplicarEscala escalaAhorroAlava2025 (euros 16300) = eurosConCentimos 3474 0 := by decide

/-! ## Reducción por tributación conjunta y minoraciones de cuota (arts. 73 y 77) -/

/-- [Álava 73] Reducción de la base imponible general por optar por la tributación conjunta en 2025:
4.800 € anuales por autoliquidación. La redacción de 2025 —apartado Tres del artículo 1 de la Norma
Foral 3/2025 (B.O.T.H.A. nº 44, de 16 de abril de 2025)— deja una sola cifra y suprime los 4.169 € que
el apartado 2 reconocía a las unidades familiares del artículo 98.2. -/
def reduccionConjunta2025 : Centimos := 480000

/-- [Álava 77.1] Minoración general de la cuota íntegra de 2025: 1.583 € por cada autoliquidación, una
sola vez por declaración y con el suelo de que la cuota no resulte negativa. -/
def minoracionGeneral2025 : Centimos := 158300

/-- [Álava 77.2] Minoración de la cuota por residencia habitual en las zonas o núcleos rurales con
población igual o menor a 500 habitantes —los que el precepto llama núcleos o zonas en riesgo de
despoblación—: 200 € por autoliquidación, que se suman a la minoración general. -/
def minoracionDespoblacion2025 : Centimos := 20000

/-- [Álava 73] La reducción por tributación conjunta son 4.800 € (480.000 céntimos), no un porcentaje
de la base. -/
theorem reduccionConjunta2025_valor : reduccionConjunta2025 = euros 4800 := by decide

/-- [Álava 77.1] La minoración general son 1.583 € (158.300 céntimos), no un porcentaje de la cuota. -/
theorem minoracionGeneral2025_valor : minoracionGeneral2025 = euros 1583 := by decide

/-- [Álava 77.2] La minoración por despoblación son 200 € (20.000 céntimos): con la general, 1.783 € por
autoliquidación. -/
theorem minoracionDespoblacion2025_valor :
    minoracionDespoblacion2025 = euros 200 ∧
      minoracionGeneral2025 + minoracionDespoblacion2025 = euros 1783 := by decide

/-- [Álava 77.1] La minoración es por autoliquidación y no por contribuyente: la declaración conjunta de
dos personas minora la cuota en 1.583 €, no en 3.166 €. -/
theorem la_minoracion_no_se_duplica_en_la_conjunta :
    minoracionGeneral2025 = euros 1583 ∧ minoracionGeneral2025 ≠ euros 1583 + euros 1583 := by
  decide

/-- [Álava 77.1] La minoración de 1.583 € no alcanza la cuota del primer tramo de la escala general
(4.075,60 €): quien tiene una base liquidable general de 17.720 € todavía satisface cuota. -/
theorem la_minoracion_no_anula_la_cuota_del_primer_tramo :
    minoracionGeneral2025 < aplicarEscala escalaGeneralAlava2025 (euros 17720) := by decide

/-- [Álava 73] La reducción de 4.800 € opera sobre la base y alivia tanto como el tipo del tramo en que
cae: 1.104 € al 23 %, 1.344 € al 28 % y 1.680 € al 35 %, de modo que al tipo del primer tramo alivia
menos que la minoración de cuota de 1.583 € y al del tercero, más. -/
theorem la_reduccion_conjunta_alivia_segun_el_tramo :
    aplicarPB reduccionConjunta2025 2300 = eurosConCentimos 1104 0 ∧
      aplicarPB reduccionConjunta2025 2800 = eurosConCentimos 1344 0 ∧
      aplicarPB reduccionConjunta2025 3500 = eurosConCentimos 1680 0 ∧
      minoracionGeneral2025 < aplicarPB reduccionConjunta2025 3500 := by decide

/-- [Álava 75.1] [Álava 77.1] El ejemplo del capítulo 11 del manual de Renta 2025, con las dos
minoraciones del art. 77: una base liquidable general de 19.350 € deja 4.532,00 € de escala y, minorada
en 1.583 + 200 = 1.783 €, una cuota íntegra general de 2.749,00 €. -/
theorem ejemplo_del_manual_cuotaIntegraGeneral :
    aplicarEscala escalaGeneralAlava2025 (euros 19350)
        - (minoracionGeneral2025 + minoracionDespoblacion2025) = eurosConCentimos 2749 0 := by decide

/-! ## Contraste con las escalas del régimen común (arts. 63.1, 66.1 y 76 LIRPF) -/

/-- [Álava 75.1] La escala general foral no es la estatal del art. 63.1: ocho tramos del 23 % al 49 %
frente a seis del 9,50 % al 24,50 %. -/
theorem escalaGeneralAlava2025_distintaDeLaEstatal :
    escalaGeneralAlava2025 ≠ escalaGeneralEstatal := by decide

/-- [Álava 76.1] La escala foral del ahorro no es la estatal del art. 66.1: cinco tramos del 20 % al
25 % frente a los cinco del 9,50 % al 15 % sobre bases mucho mayores. -/
theorem escalaAhorroAlava2025_distintaDeLaEstatal :
    escalaAhorroAlava2025 ≠ escalaAhorroEstatal := by decide

/-- [Álava 75.1] En los 17.720 € del primer tramo la escala foral devenga 4.075,60 € y la general
estatal 1.815,15 €: el 23 % foral desde el primer euro supera el doble del 9,50 % estatal hasta
12.450 € más el 12 % del resto. -/
theorem el_primer_tramo_foral_supera_el_doble_del_estatal :
    aplicarEscala escalaGeneralEstatal (euros 17720) = eurosConCentimos 1815 15 ∧
      aplicarEscala escalaGeneralEstatal (euros 17720) * 2
        < aplicarEscala escalaGeneralAlava2025 (euros 17720) := by decide

/-- [Álava 76.1] Con 30.000 € de base del ahorro la escala foral devenga 6.625,00 €; las dos escalas del
régimen común —la estatal del art. 66.1 y la autonómica del art. 76, que son la misma tabla— devengan
3.090,00 € cada una, 6.180,00 € entre las dos: el foral no es una de las dos, sino una sola escala con
tipos más altos. -/
theorem la_escala_foral_del_ahorro_supera_las_dos_del_regimenComun :
    aplicarEscala escalaAhorroAlava2025 (euros 30000) = eurosConCentimos 6625 0 ∧
      aplicarEscala escalaAhorroEstatal (euros 30000) = eurosConCentimos 3090 0 ∧
      aplicarEscala escalaAhorroEstatal (euros 30000)
          + aplicarEscala escalaAhorroEstatal (euros 30000)
        < aplicarEscala escalaAhorroAlava2025 (euros 30000) := by decide

/-- [Álava 75.1] [LIRPF 63.1.1.º] La escala general foral arranca en el 23 % y la estatal en el 9,50 %:
los primeros 12.450 € de base soportan 2.863,50 € en Álava y 1.182,75 € en la escala estatal. -/
theorem el_primer_tramo_foral_grava_mas_que_el_estatal :
    aplicarEscala escalaGeneralAlava2025 (euros 12450) = eurosConCentimos 2863 50 ∧
      aplicarEscala escalaGeneralEstatal (euros 12450) = eurosConCentimos 1182 75 := by decide

/-! ## Propuestas para el núcleo

`LeyEspanola.IRPF.CuotaYEscalas.escalaCoherente` no comprueba nada: en la base de arranque de un tramo,
`aplicarEscala` devuelve su propia `cuotaPrevia` porque el exceso es cero, de modo que la comprobación
sale `true` para cualquier lista de tramos (`escalaCoherente_noDistingue`). La comprobación que sí
distingue es `escalaContinua`, definida en este módulo: la cuota acumulada de cada tramo es la del
tramo anterior más el tipo del anterior aplicado al tramo de base que cubre.

Debería vivir en `Nucleo/` —o sustituir a `escalaCoherente` en `IRPF/CuotaYEscalas`— porque la
necesitan todas las escalas del repositorio: la general estatal, las cinco autonómicas del norte, las
del ahorro y las de los territorios forales. Su forma es la de una lista de `TramoEscala`, sin
dependencia de ninguna norma, así que encaja en `Nucleo/` junto a `TramoEscala` y `aplicarEscala`, que
hoy viven en `LeyEspanola.IRPF.Tipos`. Mientras no se mueva, cada módulo que transcriba una tabla
tendrá que repetirla o quedarse sin comprobación de sus cuotas acumuladas.

La forma propuesta para esa comprobación es la de `escalaContinua` de este módulo —las bases de
arranque crecen estrictamente y la cuota acumulada de cada tramo es la del anterior más el tipo del
anterior aplicado al tramo de base que cubre— más la condición de que la primera fila arranque en 0 €
con cuota 0, que es la que rechaza una tabla que empieza a gravar más arriba de cero. Cambiarla en
`IRPF/CuotaYEscalas.lean` obliga a revisar las tablas de todos los módulos que hoy llaman a
`escalaCoherente` y queda fuera del alcance de este fichero.
-/

end LeyEspanola.Territorial.Alava.Tipos
