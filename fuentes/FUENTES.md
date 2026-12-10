# Fuentes

Los textos vienen de [legalize-dev/legalize-es](https://github.com/legalize-dev/legalize-es)
(Markdown del BOE versionado con git: cada reforma es un commit), fijados a un commit concreto.

| Norma | Fichero | Commit de legalize-es | Última redacción |
|---|---|---|---|
| Constitución Española (BOE-A-1978-31229) | `es/BOE-A-1978-31229.md` | `b8d18522b1fae79e1d3d6dcd28a8aeaab912b31b` | 2026-05-20 (art. 69.3) |
| LO 2/1979, del Tribunal Constitucional (LOTC) | `es/BOE-A-1979-23709.md` | `b8d18522…` | 2024-08-22 |
| LO 4/1981, de los estados de alarma, excepción y sitio | `es/BOE-A-1981-12774.md` | `b8d18522…` | 1981-06-06 |
| Reglamento del Congreso de los Diputados (1982) | `es/BOE-A-1982-5196.md` | `b8d18522…` | — |
| Texto refundido del Reglamento del Senado (1994) | `es/BOE-A-1994-10830.md` | `b8d18522…` | 2025-11-15 |
| LO 5/1985, del Régimen Electoral General (LOREG) | `es/BOE-A-1985-11672.md` | `b8d18522…` | 2026-07-03 |
| LO 3/1981, del Defensor del Pueblo | `es/BOE-A-1981-10325.md` | `b8d18522…` | 2009-11-05 |
| LO 5/2005, de la Defensa Nacional | `es/BOE-A-2005-18933.md` | `b8d18522…` | 2005-12-08 |
| LO 9/1983, del derecho de reunión | `es/BOE-A-1983-19946.md` | `b8d18522…` | 2015-03-05 |
| LO 6/1985, del Poder Judicial (LOPJ) | `es/BOE-A-1985-12666.md` | `b8d18522…` | — |
| Ley 50/1997, del Gobierno | `es/BOE-A-1997-25336.md` | `b8d18522…` | 2025-04-03 |
| Ley 50/1981, Estatuto Orgánico del Ministerio Fiscal | `es/BOE-A-1982-837.md` | `b8d18522…` | 2025-04-03 |
| LO 8/1980, de Financiación de las CCAA (LOFCA) | `es/BOE-A-1980-21166.md` | `b8d18522…` | 2022-08-29 |
| LO 2/2012, de Estabilidad Presupuestaria y Sostenibilidad Financiera | `es/BOE-A-2012-5730.md` | `b8d18522…` | — |
| Texto refundido de la Ley Reguladora de las Haciendas Locales (RDLeg 2/2004) | `es/BOE-A-2004-4214.md` | `b8d18522…` | — |
| Ley 40/2015, de Régimen Jurídico del Sector Público | `es/BOE-A-2015-10566.md` | `b8d18522…` | — |
| Ley 35/2006, del Impuesto sobre la Renta de las Personas Físicas (LIRPF) | `es/BOE-A-2006-20764.md` | `b8d18522…` | 2026-11-25 (vigente 2027-01-01) |
| RD 439/2007, Reglamento del IRPF (RIRPF) | `es/BOE-A-2007-6820.md` | `b8d18522…` | 2026 |
| Ley 58/2003, General Tributaria (LGT) | `es/BOE-A-2003-23186.md` | `b8d18522…` | 2026-11-26 (vigente 2027-01-01) |
| Ley 37/1992, del Impuesto sobre el Valor Añadido (LIVA) | `es/BOE-A-1992-28740.md` | `b8d18522…` | 2026-11-25 (vigente 2027-01-01) |

Fuente de los datos: Agencia Estatal Boletín Oficial del Estado (https://www.boe.es), reutilizados
conforme a sus condiciones de reutilización.

Para actualizar una norma: `scripts/traer_norma.sh es/bb/BOE-A-1978-31229.md [commit]`, y luego
`git diff fuentes/` dice qué artículos han cambiado y, con `scripts/norma.py desfase`, qué
declaraciones de Lean los citan (el desfase se mide contra el manifiesto de huellas de
`fuentes/manifiesto/`, uno por ley formalizada: `BOE-A-1978-31229.tsv` para la Constitución y
`BOE-A-2006-20764.tsv` para la Ley 35/2006, del IRPF; las demás normas de la tabla se leen con
`--norma` y no tienen manifiesto).

Las leyes de desarrollo sirven para contrastar las interpretaciones (ver `AGENTS.md`, regla 3):
`scripts/norma.py articulo 90 --norma fuentes/es/BOE-A-1982-5196.md`. Para la doctrina, la
Sinopsis de cada artículo del Congreso: https://constitucion.congreso.es/detalle-articulo?numero=N
(no se descarga con `curl`: el servidor la bloquea; se consulta con un lector web).

## Normas tributarias

| Identificador BOE | Norma | Actualización del consolidado | Fichero |
|---|---|---|---|
| `BOE-A-2014-12328` | Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades | 2026-11-21 | `fuentes/es/BOE-A-2014-12328.md` |
| `BOE-A-1991-14392` | Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio | 2023-12-28 | `fuentes/es/BOE-A-1991-14392.md` |
| `BOE-A-2022-22684` | Ley 38/2022, de 27 de diciembre (art. 3: Impuesto Temporal de Solidaridad de las Grandes Fortunas) | 2023-12-28 | `fuentes/es/BOE-A-2022-22684.md` |
| `BOE-A-1987-28141` | Ley 29/1987, de 18 de diciembre, del Impuesto sobre Sucesiones y Donaciones | 2022-12-28 | `fuentes/es/BOE-A-1987-28141.md` |
| `BOE-A-1993-25359` | Real Decreto Legislativo 1/1993, de 24 de septiembre (ITP y AJD) | 2026-11-25 | `fuentes/es/BOE-A-1993-25359.md` |
| `BOE-A-2004-4527` | Real Decreto Legislativo 5/2004, de 5 de marzo (IRNR) | 2023-05-25 | `fuentes/es/BOE-A-2004-4527.md` |
| `BOE-A-2003-20977` | Ley 38/2003, de 17 de noviembre, General de Subvenciones | 2026-10-03 | `fuentes/es/BOE-A-2003-20977.md` |
| `BOE-A-2004-4214` | Real Decreto Legislativo 2/2004, de 5 de marzo, Texto Refundido de la Ley Reguladora de las Haciendas Locales | 2026-10-07 | `fuentes/es/BOE-A-2004-4214.md` |
| `BOE-A-2009-20375` | Ley 22/2009, de 18 de diciembre, sistema de financiación de las Comunidades Autónomas de régimen común y cesión de tributos | 2022-07-29 | `fuentes/es/BOE-A-2009-20375.md` |
| `BOE-A-1992-28741` | Ley 38/1992, de 28 de diciembre, de Impuestos Especiales | 2026-09-30 | `fuentes/es/BOE-A-1992-28741.md` |
| `BOE-A-2002-9969` | Ley 12/2002, de 23 de mayo, por la que se aprueba el Concierto Económico con la Comunidad Autónoma del País Vasco | 2025-04-30 | `fuentes/es/BOE-A-2002-9969.md` |
| `BOE-A-1990-31117` | Ley 28/1990, de 26 de diciembre, por la que se aprueba el Convenio Económico entre el Estado y la Comunidad Foral de Navarra | 2025-07-25 | `fuentes/es/BOE-A-1990-31117.md` |
| `BOE-A-1980-21166` | Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades Autónomas (LOFCA) | 2022-07-29 | `fuentes/es/BOE-A-1980-21166.md` |
| `BOE-A-2020-12355` | Ley 4/2020, de 15 de octubre, del Impuesto sobre Determinados Servicios Digitales | 2021-01-16 | `fuentes/es/BOE-A-2020-12355.md` |
| `BOE-A-2020-12356` | Ley 5/2020, de 15 de octubre, del Impuesto sobre las Transacciones Financieras | 2022-07-01 | `fuentes/es/BOE-A-2020-12356.md` |
| `BOE-A-2003-21614` | Ley 47/2003, de 26 de noviembre, General Presupuestaria | 2022-12-24 | `fuentes/es/BOE-A-2003-21614.md` |
| `BOE-A-2012-5730` | Ley Orgánica 2/2012, de 27 de abril, de Estabilidad Presupuestaria y Sostenibilidad Financiera | 2026-11-18 | `fuentes/es/BOE-A-2012-5730.md` |
| `BOE-A-2024-26694` | Ley 7/2024, de 20 de diciembre, por la que se establece un Impuesto Complementario (Pilar 2 OCDE/UE) y otras medidas tributarias | 2026-11-25 | `fuentes/es/BOE-A-2024-26694.md` |
| `BOE-A-2002-25039` | Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales al mecenazgo | 2023-12-20 | `fuentes/es/BOE-A-2002-25039.md` |
| `BOE-A-2011-18161` | Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de Galicia en materia de tributos cedidos por el Estado | 2026-05-04 | `fuentes/es/BOE-A-2011-18161.md` |
| `BOE-A-2014-6925` | Decreto Legislativo 1/2014, de 6 de junio, texto refundido de las disposiciones legales de las Illes Balears en materia de tributos cedidos por el Estado | 2026-07-24 | `fuentes/es/BOE-A-2014-6925.md` |
| `BOE-A-2024-6951` | Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario de Catalunya, que integra el texto refundido de los preceptos legales vigentes en Catalunya en materia de tributos cedidos | 2027-02-01 | `fuentes/es/BOE-A-2024-6951.md` |
| `BOE-A-2018-8159` | Decreto Legislativo 1/2018, de 10 de abril, por el que se aprueba el texto refundido de las disposiciones legales de la Comunidad Autónoma de Extremadura en materia de tributos cedidos por el Estado | 2026-08-05 | `fuentes/es/BOE-A-2018-8159.md` |

## Normas autonómicas

Las cuatro normas autonómicas anteriores no vienen de legalize-es —que solo publica el Boletín Oficial del
Estado— sino de la **API de legislación consolidada del BOE**, que sí consolida los textos autonómicos
publicados en el BOE. Se descargaron el 9 de diciembre de 2026 y se convirtieron al mismo Markdown:

| Norma | Bloques que usa el repositorio | Redacción aplicable a 2025 | URL de la API |
|---|---|---|---|
| Decreto Legislativo 1/2011 de Galicia (texto refundido de tributos cedidos) | art. 5 (Deducciones de la cuota íntegra autonómica del IRPF); art. 4 para la escala | la consolidada con vigencia de 1 de enero de 2025 (`BOE-A-2025-2145`); los apartados Dos, Cinco y Ocho vienen de la Ley 12/2014, de 22 de diciembre (`BOE-A-2015-2606`), y no cambian después. El apartado Dieciséis se suprime con efectos de 1 de enero de 2025 y se reañade por la Ley 5/2025, de 23 de diciembre, con efectos también desde el 1 de enero de 2025 | https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a5 |
| Decreto Legislativo 1/2014 de las Illes Balears (texto refundido de tributos cedidos) | art. 1 (escala) y art. 2 (incremento del mínimo personal y familiar) | el art. 2, en la redacción del art. 1 de la Ley 11/2023, de 23 de noviembre (`BOE-A-2023-24913`), sin reforma posterior; el art. 1, en la de la disposición final 2.1 de la Ley 12/2023 (`BOE-A-2024-1569`) | https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2014-6925/texto/bloque/a2 |
| Decreto Legislativo 1/2024 de Cataluña (libro sexto del Código tributario de Catalunya, texto refundido de tributos cedidos) | arts. 611-1 a 613-1 (título I del libro sexto: escala autonómica, mínimo del contribuyente y deducciones de la cuota íntegra autonómica) | la que trae el fichero: el art. 611-1, en la del art. 3.1 del Decreto-ley 5/2025, de 25 de marzo (`BOE-A-2025-10270`), con efectos de 1 de enero de 2025; el art. 612-1, en la del art. 3.2 del mismo decreto-ley, también con efectos de 1 de enero de 2025; el art. 612-3, en la del art. 3.3 de ese decreto-ley y la disposición final 3 de la Ley 8/2025, de 30 de julio (`BOE-A-2025-16833`), con esos mismos efectos; los arts. 612-11 y 612-12, añadidos con efectos de 1 de enero de 2025 por los arts. 3.4 y 3.5 del decreto-ley; los demás, sin reforma. Los arts. 612-13 a 612-15 los añade el art. 37 de la Ley 11/2026, de 9 de julio (`BOE-A-2026-24007`) sin efectos retroactivos: no existen en 2025, y el 612-15 solo rige si el Gobierno no ha aprobado el 31 de diciembre de 2026 el sistema de ayudas a las personas celiacas (disposición final 8.2 de esa ley) | https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2024-6951/texto/indice |
| Decreto Legislativo 1/2018 de Extremadura (texto refundido de tributos cedidos) | arts. 1 a 13 (escala autonómica y deducciones de la cuota íntegra autonómica del IRPF) | **no** la que trae el fichero: el consolidado que guarda, a 5 de agosto de 2026, ya aplica la Ley 2/2026, de 3 de agosto (`BOE-A-2026-17839`), que modifica con efectos de 1 de enero de 2026 los arts. 1, 3, 5.1.b), 6.f), 7.1, 8, 9.1.f), 10, 11 ter.2, 11 quater.1.d), 11 sexies.1, 11 octies.1, 12 bis y 13.1 y añade los arts. 3 bis y 11 nonies. La de 2025 es la anterior de la nota de cada artículo: el art. 1, la del art. 1.1 del Decreto-ley 4/2023, de 12 de septiembre (`BOE-A-2023-21669`, efectos de 1 de enero de 2023); el art. 9.1.f), la del art. 1.2 del mismo decreto-ley; los arts. 9 bis, 9 ter, 9 quater y 11 quinquies a 11 octies, la que añadió la Ley 1/2025, de 3 de abril (`BOE-A-2025-7444`, efectos de 1 de enero de 2025); los arts. 11 bis a 11 quater vienen de la Ley 3/2022 y de la Ley 5/2022 y no cambian a lo largo de 2025, aunque en el fichero el apartado 2 del 11 ter y la letra d) del 11 quater.1 llevan ya la redacción de la Ley 2/2026. Por eso el fichero dice 30.000 € y 55.000 € en los arts. 6.f) y 9.1.f) y 1.720,50 € en el tercer tramo de la escala, y la redacción de 2025 dice 28.000 €, 45.000 € y 1.771,00 € | https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2018-8159/texto/indice |

El fichero de cada norma recoge el texto consolidado **a la fecha de actualización de la tabla** —no
solo la redacción de 2025—, con las notas de modificación del BOE al pie de cada artículo, que son las
que documentan desde cuándo rige cada redacción: en Galicia, la nota del art. 5 que da efectos desde el 1
de enero de 2025 a los apartados Dieciséis, Veinticuatro y Veinticinco; en Cataluña, el consolidado llega
al 1 de febrero de 2027 y en Extremadura al 5 de agosto de 2026, pero dentro de los arts. 611-1 a 613-1 y
1 a 13 la última reforma es de 2026 (Ley 11/2026 y Ley 2/2026): lo único de 2027 en el libro sexto catalán
es la derogación del art. 684-2, con efectos de 1 de febrero de 2027, fuera de ese título. Para leer una
redacción concreta, la API devuelve todas las versiones de cada bloque en
`.../id/<ID>/texto/bloque/<bloque>` (la última es la vigente; las anteriores llevan su
`fecha_vigencia`).

El criterio administrativo que completa estas dos normas cuando el texto deja margen —o cuando la
Agencia publica una cifra que el texto no respalda— está citado en los docstrings de
`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` y
`LeyEspanola/Territorial/IRPFAutonomicoSurEspanaInsular.lean`: Manual práctico de Renta 2025 de la AEAT,
parte 2 (deducciones autonómicas de Galicia) y capítulos 8.3.2 y 14 (mínimos), consultado el 9 de
diciembre de 2026.
