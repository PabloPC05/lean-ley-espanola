# Galicia: deducciones para formalizar a mano

## [Galicia 5.Dieciocho] Honorarios y tasas del certificado de eficiencia energética (`honorariosYTasasCertificadoEficienciaEnergetica`)

La cuantía es el coste efectivo de los honorarios del certificado y de las tasas de inscripción, no un porcentaje de un gasto, ni un importe fijo por unidad, ni un tipo medio: el texto solo fija un límite único de 150 €, sin porcentaje ni importe de partida expresable con las reglas de cuantía.

Ficha parcial:

```json
{
  "id": "honorariosYTasasCertificadoEficienciaEnergetica",
  "nombre": "Honorarios y tasas del certificado de eficiencia energética",
  "apartados": [
    "5.Dieciocho.1",
    "5.Dieciocho.3",
    "5.Dieciocho.4"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía es el coste efectivo de los honorarios del certificado y de las tasas de inscripción, no un porcentaje de un gasto, ni un importe fijo por unidad, ni un tipo medio: el texto solo fija un límite único de 150 €, sin porcentaje ni importe de partida expresable con las reglas de cuantía.",
  "cuantia": {
    "tipo": "fija",
    "porcentaje": null,
    "base_maxima": null,
    "tope_individual": null,
    "tope_conjunta": null,
    "por_unidad": null,
    "tope": 150,
    "tope_por_unidad": null,
    "tope_cuota_porcentaje": null,
    "unidad": "coste de los honorarios del certificado y de las tasas de inscripción en el Registro, con límite único prorrateado según el porcentaje de titularidad de la vivienda"
  },
  "limite_renta": null,
  "se_prorratea": false,
  "ejercicios": null,
  "condiciones": [],
  "incrementos": [],
  "requisitos": [
    "Se deduce el coste de los honorarios para la obtención del certificado que justifique el salto de letra en la calificación energética del inmueble.",
    "Se deducen también las tasas relacionadas con la inscripción de ese certificado en el Registro de Certificados de Eficiencia Energética de Edificios de la Comunidad Autónoma de Galicia.",
    "El límite se prorratea en función del porcentaje de titularidad de la vivienda.",
    "La deducción se practica en el ejercicio en que se finalice la obra de mejora de eficiencia energética.",
    "Debe acreditarse la documentación prevista para la deducción por las obras, incluida la relativa a la obtención del certificado de eficiencia energética, presentada en plazo a través de la plataforma electrónica del Registro de Eficiencia Energética de Edificios de Galicia.",
    "Debe constar en la declaración tributaria el número de inscripción del certificado de eficiencia energética tras la reforma.",
    "La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo."
  ],
  "evidencias": [
    {
      "campo": "cuantia.tope",
      "literal": "con un límite único de 150 € que será prorrateado en función del porcentaje de titularidad de la vivienda"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no fija un porcentaje: se deduce el coste efectivo de honorarios y tasas con un tope, y no aclara si ese coste forma además parte de las «cantidades totales invertidas» de la letra a).",
      "caso": "Factura de honorarios del certificado de 400 € en una obra de 8.000 €: con titularidad única, ¿la base de la letra a) es 8.000 € y además se deducen 150 €, o los 400 € se suman a la base del 15 % y se duplican?"
    },
    {
      "texto": "El texto ordena prorratear el límite por el porcentaje de titularidad, pero no dice cómo se combina ese prorrateo con la tributación conjunta.",
      "caso": "Vivienda al 50 % entre dos cónyuges que tributan conjuntamente: ¿el tope aplicable es 150 € o 75 €?"
    }
  ],
  "criterios": []
}
```
