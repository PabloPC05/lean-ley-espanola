# Illes Balears: deducciones para formalizar a mano

## [Illes Balears 3quater] Intereses de préstamos hipotecarios a tipo variable para vivienda habitual (`interesesHipotecaTipoVariableViviendaHabitual`)

La cuantía no es un porcentaje, un importe fijo, una escala ni un tipo medio: es la diferencia entre los intereses abonados en 2026 y los abonados en 2025, es decir, una diferencia entre dos importes, con el solo tope de 400 euros por contribuyente. Solo se formaliza el tope y el límite de renta.

Ficha parcial:

```json
{
  "id": "interesesHipotecaTipoVariableViviendaHabitual",
  "nombre": "Intereses de préstamos hipotecarios a tipo variable para vivienda habitual",
  "apartados": [
    "3quater.1",
    "3quater.2",
    "3quater.3",
    "3quater.4"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía no es un porcentaje, un importe fijo, una escala ni un tipo medio: es la diferencia entre los intereses abonados en 2026 y los abonados en 2025, es decir, una diferencia entre dos importes, con el solo tope de 400 euros por contribuyente. Solo se formaliza el tope y el límite de renta.",
  "cuantia": {
    "tipo": "fija",
    "porcentaje": null,
    "base_maxima": null,
    "tope_individual": 400,
    "tope_conjunta": null,
    "tope_por_unidad": null,
    "unidad": "contribuyente que cumple los requisitos",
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
    "incrementos": [],
    "porcentaje_si_supera": null,
    "desde": null,
    "desde_incluido": true
  },
  "se_prorratea": false,
  "ejercicios": [
    2026
  ],
  "condiciones": [],
  "incrementos": [],
  "requisitos": [
    "El préstamo o crédito con garantía hipotecaria se suscribió con tipo de interés variable para financiar la adquisición de vivienda.",
    "El inmueble para cuya adquisición se constituyó la hipoteca es la vivienda habitual del contribuyente.",
    "El incremento del coste debe justificarse mediante un certificado bancario, que debe mantenerse a disposición de la administración tributaria.",
    "La aplicación de la deducción exige justificación documental mediante facturas o documentos equivalentes, que deben mantenerse a disposición de la administración tributaria.",
    "La deducción es incompatible con la deducción estatal por inversión en vivienda habitual de la disposición transitoria decimoctava de la Ley 35/2006, de 28 de noviembre."
  ],
  "evidencias": [
    {
      "campo": "cuantia.tope_individual",
      "literal": "con el límite máximo de 400 euros por contribuyente"
    },
    {
      "campo": "limite_renta.individual",
      "literal": "de 33.000 euros en el caso de tributación individual"
    },
    {
      "campo": "limite_renta.conjunta",
      "literal": "el importe de 52.800 euros en el caso de tributación conjunta"
    },
    {
      "campo": "ejercicios",
      "literal": "Para el ejercicio fiscal de 2026"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no aclara si los 400 euros son un tope por cada cónyuge o un tope único de la unidad familiar en tributación conjunta, ni cómo se reparte la deducción entre cónyuges.",
      "caso": "Matrimonio en tributación conjunta en el que ambos cónyuges han abonado intereses del mismo préstamo hipotecario: con un tope único la deducción es de 400 euros; con tope por contribuyente, de 800 euros."
    },
    {
      "texto": "El texto no dice qué ocurre si los intereses abonados en 2026 son inferiores o iguales a los de 2025, ya que la cuantía es una diferencia y no fija un importe mínimo.",
      "caso": "Contribuyente cuyos intereses de 2026 son 3.000 euros y los de 2025 fueron 3.500 euros: la diferencia es negativa y el texto no aclara si hay deducción de 0 euros o si no se puede aplicar la deducción."
    }
  ],
  "criterios": []
}
```
