# Galicia: deducciones para formalizar a mano

## [Galicia 5.Dos] Incremento del 20 % para municipios pequeños (`incrementoMunicipiosPequenos20`)

La cuantía es un incremento del 20 % sobre la cuantía que corresponda por el apartado 1, no un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un recargo sobre la propia deducción.

Ficha parcial:

```json
{
  "id": "incrementoMunicipiosPequenos20",
  "nombre": "Incremento del 20 % para municipios pequeños",
  "apartados": [
    "5.Dos.1",
    "5.Dos.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía es un incremento del 20 % sobre la cuantía que corresponda por el apartado 1, no un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un recargo sobre la propia deducción.",
  "cuantia": {
    "tipo": "porcentual",
    "porcentaje": 20,
    "base_maxima": null,
    "tope_individual": null,
    "tope_conjunta": null,
    "tope_por_unidad": null,
    "unidad": null,
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "El contribuyente debe ser residente en un municipio de menos de 5.000 habitantes o en los resultantes de procedimientos de fusión o incorporación.",
    "El hijo debe haber nacido o haber sido adoptado en el período impositivo.",
    "El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto."
  ],
  "evidencias": [
    {
      "campo": "cuantia.porcentaje",
      "literal": "La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de la fusión o incorporación."
    }
  ],
  "dudas": [
    {
      "texto": "El texto no indica si el incremento del 20 % se aplica antes o después de la duplicación por discapacidad del apartado 4, ni si se extiende a las cuantías del apartado 2.",
      "caso": "Hijo con discapacidad del 33 % y residencia en un municipio de 4.000 habitantes, con cuantía base de 2.400 euros: 2.400 x 1,2 x 2 = 5.760 euros, o 2.400 x 2 = 4.800 euros incrementados después en un 20 %."
    }
  ]
}
```

## [Galicia 5.Dos] Duplicación por discapacidad del hijo (`duplicacionDiscapacidad`)

La cuantía es el doble de las cuantías fijadas en los apartados 1 y 2: el texto no expresa ninguna cifra propia ni un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un multiplicador de otra deducción.

Ficha parcial:

```json
{
  "id": "duplicacionDiscapacidad",
  "nombre": "Duplicación por discapacidad del hijo",
  "apartados": [
    "5.Dos.4",
    "5.Dos.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía es el doble de las cuantías fijadas en los apartados 1 y 2: el texto no expresa ninguna cifra propia ni un porcentaje de una base de gasto o inversión, y el esquema de cuantía no tiene campo para un multiplicador de otra deducción.",
  "cuantia": {
    "tipo": "porcentual",
    "porcentaje": null,
    "base_maxima": null,
    "tope_individual": null,
    "tope_conjunta": null,
    "tope_por_unidad": null,
    "unidad": null,
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "El hijo nacido o adoptado debe tener reconocido un grado de discapacidad igual o superior al 33 %.",
    "El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto."
  ],
  "evidencias": [],
  "dudas": [
    {
      "texto": "El texto no fija el importe duplicado, sino que remite al doble de las cuantías de los apartados 1 y 2, y no aclara si la duplicación alcanza también a las cuantías del apartado 2 ni desde qué momento debe estar reconocido el grado de discapacidad.",
      "caso": "Hijo con discapacidad del 33 % reconocida en el año siguiente al del nacimiento, con base imponible menos mínimos de 20.000 euros: no se aclara si la deducción de ese ejercicio es de 360 o de 720 euros."
    }
  ]
}
```

## [Galicia 5.Tres] Deducción por dos descendientes con discapacidad (`dosDescendientesDiscapacidad`)

La cuantía es el doble de los 250 euros, pero el importe resultante (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar, sin contener la cifra.

Ficha parcial:

```json
{
  "id": "dosDescendientesDiscapacidad",
  "nombre": "Deducción por dos descendientes con discapacidad",
  "apartados": [
    "5.Tres.1",
    "5.Tres.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía es el doble de los 250 euros, pero el importe resultante (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar, sin contener la cifra.",
  "cuantia": {
    "tipo": "fija",
    "por_unidad": null,
    "tope": null,
    "unidad": "contribuyente que tenga dos descendientes, cuando él mismo o alguno de los descendientes con derecho a la deducción tenga un grado de discapacidad igual o superior al 65 %",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "Tener dos descendientes que generen a favor del contribuyente el derecho a aplicar el mínimo por descendientes.",
    "El contribuyente o alguno de los descendientes con derecho a la deducción debe tener un grado de discapacidad igual o superior al 65 %.",
    "Las circunstancias se cumplen en la fecha de devengo del impuesto."
  ],
  "evidencias": [],
  "dudas": [
    {
      "texto": "El texto no dice si la duplicación exige que el descendiente con discapacidad sea uno de los dos que generan el derecho o si basta cualquier descendiente del contribuyente.",
      "caso": "Contribuyente con dos descendientes sin discapacidad y un tercero con un 65 %: ¿se duplica la deducción por dos descendientes?"
    }
  ]
}
```

## [Galicia 5.Tres] Deducción por familia numerosa en el resto de los casos (incremento por hijo) (`familiaNumerosaRestoIncremento`)

El texto fija un incremento de 250 euros por hijo/a, pero no determina el importe base de la deducción sobre el que se aplica ese incremento en el resto de los casos.

Ficha parcial:

```json
{
  "id": "familiaNumerosaRestoIncremento",
  "nombre": "Deducción por familia numerosa en el resto de los casos (incremento por hijo)",
  "apartados": [
    "5.Tres.2",
    "5.Tres.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "El texto fija un incremento de 250 euros por hijo/a, pero no determina el importe base de la deducción sobre el que se aplica ese incremento en el resto de los casos.",
  "cuantia": {
    "tipo": "fija",
    "por_unidad": 250,
    "tope": null,
    "unidad": "hijo/a adicional en el resto de los casos de familia numerosa (más de dos hijos/as)",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "Poseer el título de familia numerosa en la fecha de devengo del impuesto.",
    "Estar en el resto de los casos, es decir, no tratarse de una familia numerosa de hasta dos hijos/as."
  ],
  "evidencias": [
    {
      "campo": "cuantia.por_unidad",
      "literal": "en el resto de los casos, la deducción se incrementará en 250 euros adicionales por cada hijo/a"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no dice si el incremento se aplica al total de hijos/as o solo a los que exceden de dos, ni sobre qué importe se suma.",
      "caso": "Familia numerosa de cuatro hijos/as: 250 + 4×250 = 1250 euros, 250 + 2×250 = 750 euros, o solo 4×250 euros."
    }
  ]
}
```

## [Galicia 5.Tres] Deducción por familia numerosa de hasta dos hijos con discapacidad (`familiaNumerosaHastaDosHijosDiscapacidad`)

La cuantía duplicada (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 250 euros, sin contener el importe resultante.

Ficha parcial:

```json
{
  "id": "familiaNumerosaHastaDosHijosDiscapacidad",
  "nombre": "Deducción por familia numerosa de hasta dos hijos con discapacidad",
  "apartados": [
    "5.Tres.2",
    "5.Tres.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía duplicada (500 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 250 euros, sin contener el importe resultante.",
  "cuantia": {
    "tipo": "fija",
    "por_unidad": null,
    "tope": null,
    "unidad": "contribuyente con título de familia numerosa de hasta dos hijos/as, cuando él mismo o alguno de los descendientes con derecho a la deducción tenga un grado de discapacidad igual o superior al 65 %",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "Poseer el título de familia numerosa de hasta dos hijos/as en la fecha de devengo del impuesto.",
    "El contribuyente o alguno de los descendientes con derecho a la deducción debe tener un grado de discapacidad igual o superior al 65 %."
  ],
  "evidencias": [],
  "dudas": [
    {
      "texto": "El texto no aclara si la duplicación se aplica también cuando la familia numerosa tiene más de dos hijos/as.",
      "caso": "Familia numerosa de tres hijos/as con uno de ellos con un 65 % de discapacidad: ¿se duplica el incremento por hijo/a?"
    }
  ]
}
```

## [Galicia 5.Tres] Deducción por familia numerosa de categoría especial de hasta dos hijos con discapacidad (`familiaNumerosaCategoriaEspecialDiscapacidad`)

La cuantía duplicada (800 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 400 euros, sin contener el importe resultante.

Ficha parcial:

```json
{
  "id": "familiaNumerosaCategoriaEspecialDiscapacidad",
  "nombre": "Deducción por familia numerosa de categoría especial de hasta dos hijos con discapacidad",
  "apartados": [
    "5.Tres.2",
    "5.Tres.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía duplicada (800 euros) no aparece en el texto: la evidencia literal solo ordena duplicar los 400 euros, sin contener el importe resultante.",
  "cuantia": {
    "tipo": "fija",
    "por_unidad": null,
    "tope": null,
    "unidad": "contribuyente con título de familia numerosa de categoría especial de hasta dos hijos/as, cuando él mismo o alguno de los descendientes con derecho a la deducción tenga un grado de discapacidad igual o superior al 65 %",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "Disfrutar del título de familia numerosa de categoría especial en la fecha de devengo del impuesto.",
    "El contribuyente o alguno de los descendientes con derecho a la deducción debe tener un grado de discapacidad igual o superior al 65 %."
  ],
  "evidencias": [],
  "dudas": [
    {
      "texto": "El texto no precisa si la duplicación alcanza al incremento por hijo/a del resto de los casos o solo a los importes de hasta dos hijos/as.",
      "caso": "Familia numerosa de categoría especial con tres hijos/as y uno con un 65 % de discapacidad."
    }
  ]
}
```

## [Galicia 5.Tres] Deducción por familia numerosa en el resto de los casos con discapacidad (`familiaNumerosaRestoIncrementoDiscapacidad`)

El texto ordena duplicar los 250 euros por hijo/a, pero no fija el importe base de la deducción en el resto de los casos y el importe duplicado (500 euros por hijo/a) tampoco aparece literalmente.

Ficha parcial:

```json
{
  "id": "familiaNumerosaRestoIncrementoDiscapacidad",
  "nombre": "Deducción por familia numerosa en el resto de los casos con discapacidad",
  "apartados": [
    "5.Tres.2",
    "5.Tres.3"
  ],
  "encaja": false,
  "motivo_no_encaja": "El texto ordena duplicar los 250 euros por hijo/a, pero no fija el importe base de la deducción en el resto de los casos y el importe duplicado (500 euros por hijo/a) tampoco aparece literalmente.",
  "cuantia": {
    "tipo": "fija",
    "por_unidad": null,
    "tope": null,
    "unidad": "hijo/a adicional en el resto de los casos de familia numerosa, cuando el contribuyente o alguno de los descendientes con derecho a la deducción tenga un grado de discapacidad igual o superior al 65 %",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": true,
  "ejercicios": null,
  "requisitos": [
    "Poseer el título de familia numerosa en la fecha de devengo del impuesto.",
    "Estar en el resto de los casos, es decir, no tratarse de una familia numerosa de hasta dos hijos/as.",
    "El contribuyente o alguno de los descendientes con derecho a la deducción debe tener un grado de discapacidad igual o superior al 65 %."
  ],
  "evidencias": [],
  "dudas": [
    {
      "texto": "El texto no resuelve si la duplicación se aplica al incremento por cada hijo/a y desde qué hijo/a se cuenta.",
      "caso": "Familia numerosa de cuatro hijos/as con uno de ellos con un 65 % de discapacidad: ¿500 euros por cada uno de los cuatro hijos, solo por los que exceden de dos, o ninguna duplicación?"
    }
  ]
}
```

## [Galicia 5.Dieciocho] Honorarios del certificado de eficiencia energética y tasas de inscripción (`honorariosCertificadoEficienciaEnergetica`)

El texto no fija ni un porcentaje ni un importe fijo deducible: deduce el coste real de los honorarios del certificado y de las tasas de inscripción, con un límite único de 150 € prorrateado según la titularidad, de modo que la cuantía depende del gasto efectivamente satisfecho y solo el tope de 150 € es expresable como cifra.

Ficha parcial:

```json
{
  "id": "honorariosCertificadoEficienciaEnergetica",
  "nombre": "Honorarios del certificado de eficiencia energética y tasas de inscripción",
  "apartados": [
    "5.Dieciocho.1"
  ],
  "encaja": false,
  "motivo_no_encaja": "El texto no fija ni un porcentaje ni un importe fijo deducible: deduce el coste real de los honorarios del certificado y de las tasas de inscripción, con un límite único de 150 € prorrateado según la titularidad, de modo que la cuantía depende del gasto efectivamente satisfecho y solo el tope de 150 € es expresable como cifra.",
  "cuantia": {
    "tipo": "porcentual",
    "porcentaje": null,
    "base_maxima": null,
    "tope_individual": 150,
    "tope_conjunta": null,
    "tope_por_unidad": null,
    "unidad": "vivienda objeto de la obra de mejora de eficiencia energética, prorrateando el límite de 150 € en función del porcentaje de titularidad de la vivienda",
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": false,
  "ejercicios": null,
  "requisitos": [
    "Se deducen el coste de los honorarios para la obtención del certificado que justifique el salto de letra en la calificación energética del inmueble y las tasas relacionadas con su inscripción en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.",
    "La deducción es el coste efectivamente satisfecho, sin aplicar porcentaje, con el límite único de 150 € prorrateado según el porcentaje de titularidad de la vivienda.",
    "La deducción se practica en el ejercicio en que se finalice la obra de mejora de eficiencia energética.",
    "La obra debe ejecutarse en un inmueble de uso residencial vivienda y cumplir los requisitos de mejora de eficiencia energética del apartado 1.",
    "Debe presentarse, antes de que expire el plazo de autoliquidación del período impositivo en que finalice la obra, el certificado de eficiencia energética inscrito, el informe del técnico competente, las facturas (también las relativas a la obtención del certificado) y los justificantes de pago.",
    "En propiedad horizontal la documentación la aporta el representante legal de la comunidad de propietarios con certificado de las aportaciones de cada comunero; en vivienda unifamiliar, el sujeto pasivo.",
    "Debe constar en la declaración el número de inscripción del certificado de eficiencia energética posterior a la reforma en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.",
    "La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo."
  ],
  "evidencias": [
    {
      "campo": "cuantia.tope_individual",
      "literal": "con un límite único de 150 € que será prorrateado en función del porcentaje de titularidad de la vivienda"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no dice con qué porcentaje se deduce el coste de honorarios y tasas, sino solo que se deduce su coste con un límite único de 150 €; por eso la cuantía no se puede expresar como porcentaje ni como importe fijo.",
      "caso": "Honorarios y tasas de 90 €: la deducción es de 90 €; con honorarios de 200 € la deducción se corta en 150 €."
    },
    {
      "texto": "El texto no aclara cómo se materializa el prorrateo del límite de 150 € en función del porcentaje de titularidad.",
      "caso": "Dos titulares al 50 % con honorarios y tasas de 200 €: 75 € cada uno si el límite se reparte por titularidad, frente a 150 € si lo aplica íntegro el titular que soportó el pago."
    }
  ]
}
```
