# Illes Balears: deducciones para formalizar a mano

## [Illes Balears 3quater] Incremento de intereses de préstamo hipotecario a tipo variable para vivienda habitual (`incrementoInteresesHipotecariosTipoVariableViviendaHabitual`)

La cuantía es la diferencia entre los intereses abonados en 2026 y los intereses abonados en 2025, es decir, una diferencia entre dos importes variables que no se puede expresar como porcentaje, importe fijo, escala ni tipo medio; sólo el tope de 400 euros por contribuyente es una cifra cerrada.

Ficha parcial:

```json
{
  "id": "incrementoInteresesHipotecariosTipoVariableViviendaHabitual",
  "nombre": "Incremento de intereses de préstamo hipotecario a tipo variable para vivienda habitual",
  "apartados": [
    "3quater.1",
    "3quater.4"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía es la diferencia entre los intereses abonados en 2026 y los intereses abonados en 2025, es decir, una diferencia entre dos importes variables que no se puede expresar como porcentaje, importe fijo, escala ni tipo medio; sólo el tope de 400 euros por contribuyente es una cifra cerrada.",
  "cuantia": {
    "tipo": "fija",
    "porcentaje": null,
    "base_maxima": null,
    "tope_individual": null,
    "tope_conjunta": null,
    "tope_por_unidad": 400,
    "unidad": "contribuyente",
    "por_unidad": null,
    "tope": null,
    "tope_cuota_porcentaje": null
  },
  "limite_renta": {
    "magnitud": "base imponible total",
    "individual": 33000,
    "conjunta": 52800,
    "incluye_umbral": true,
    "incremento_porcentaje": null,
    "porcentaje_si_supera": null
  },
  "se_prorratea": false,
  "ejercicios": [
    2026
  ],
  "requisitos": [
    "El inmueble cuya adquisición se financió con la hipoteca es la vivienda habitual del contribuyente.",
    "El préstamo o crédito está garantizado con hipoteca y se suscribió para financiar la adquisición de la vivienda.",
    "El préstamo o crédito tiene tipo de interés variable.",
    "El incremento del coste debe justificarse mediante un certificado bancario, que debe mantenerse a disposición de la administración tributaria.",
    "La aplicación de la deducción exige justificación documental mediante las facturas o los documentos equivalentes correspondientes, que deben mantenerse a disposición de la administración tributaria."
  ],
  "evidencias": [
    {
      "campo": "cuantia.tope_por_unidad",
      "literal": "con el límite máximo de 400 euros por contribuyente"
    },
    {
      "campo": "limite_renta.conjunta",
      "literal": "la base imponible total no supere el importe de 52.800 euros en el caso de tributación conjunta"
    },
    {
      "campo": "limite_renta.individual",
      "literal": "de 33.000 euros en el caso de tributación individual"
    },
    {
      "campo": "ejercicios",
      "literal": "Para el ejercicio fiscal de 2026"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no dice qué ocurre si los intereses abonados en 2026 son inferiores a los abonados en 2025; no aclara si no hay deducción o si el resultado negativo se compensa.",
      "caso": "Contribuyente cuyos intereses pasan de 4.000 euros en 2025 a 3.500 euros en 2026: el texto no determina si la deducción es 0 euros o un importe negativo de -500 euros."
    },
    {
      "texto": "El texto no concreta si el límite de 400 euros por contribuyente se aplica a cada cónyuge en tributación conjunta sumando hasta 800 euros o si es un único tope para la unidad familiar.",
      "caso": "Matrimonio en tributación conjunta en el que ambos son titulares del préstamo hipotecario y cada uno ha abonado intereses: el texto no permite decidir entre 400 euros y 800 euros de deducción."
    }
  ]
}
```
