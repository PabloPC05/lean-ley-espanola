# Galicia: deducciones para formalizar a mano

## [Galicia 5.Nueve] Inversión en entidades innovadoras, iniciativas de empleo de base tecnológica o participadas por universidades u organismos de investigación (`inversionEntidadesInnovadorasArt5Nueve`)

La cuantía de esta variante es la del apartado 1 más un incremento del 15 % adicional del apartado 2, es decir un 45 % que el texto no formula en ningún momento como cifra única: la regla 1 no permite sumar dos porcentajes con topes distintos ni usar `incrementos`, porque la circunstancia que lo activa (pyme innovadora, iniciativa de empleo de base tecnológica o sociedad participada por universidades u organismos de investigación) no es ninguno de los datos comprobables (edad, grado de discapacidad, hijos, habitantes del municipio, familia numerosa o monoparental) y el incremento es en puntos porcentuales, no un aumento relativo. Se recoge el 30 % y el límite de 9.000 euros, sin formalizar el 15 % adicional.

Ficha parcial:

```json
{
  "id": "inversionEntidadesInnovadorasArt5Nueve",
  "nombre": "Inversión en entidades innovadoras, iniciativas de empleo de base tecnológica o participadas por universidades u organismos de investigación",
  "apartados": [
    "5.Nueve.1",
    "5.Nueve.2"
  ],
  "encaja": false,
  "motivo_no_encaja": "La cuantía de esta variante es la del apartado 1 más un incremento del 15 % adicional del apartado 2, es decir un 45 % que el texto no formula en ningún momento como cifra única: la regla 1 no permite sumar dos porcentajes con topes distintos ni usar `incrementos`, porque la circunstancia que lo activa (pyme innovadora, iniciativa de empleo de base tecnológica o sociedad participada por universidades u organismos de investigación) no es ninguno de los datos comprobables (edad, grado de discapacidad, hijos, habitantes del municipio, familia numerosa o monoparental) y el incremento es en puntos porcentuales, no un aumento relativo. Se recoge el 30 % y el límite de 9.000 euros, sin formalizar el 15 % adicional.",
  "cuantia": {
    "tipo": "porcentual",
    "porcentaje": 30,
    "base_maxima": null,
    "tope_individual": 9000,
    "tope_conjunta": null,
    "tope_por_unidad": null,
    "unidad": null,
    "tope_cuota_porcentaje": null
  },
  "limite_renta": null,
  "se_prorratea": false,
  "ejercicios": null,
  "grupo_exclusion": "inversionEntidadesNuevas",
  "variante_de": "inversionEntidadesNuevas",
  "incompatible_con": [],
  "arrastre_ejercicios": null,
  "base_maxima_por_unidad": null,
  "reparto_ejercicios": 1,
  "condiciones": [],
  "incrementos": [],
  "requisitos": [
    "Deben cumplirse todos los requisitos del número 1 del artículo.",
    "La inversión se realiza como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.",
    "Alternativamente, ha de darse una de estas circunstancias: que la entidad acredite ser pequeña y mediana empresa innovadora conforme a la Orden ECC/1087/2015, de 5 de junio; que acredite ser sociedad promotora de un proyecto empresarial calificado como iniciativa de empleo de base tecnológica conforme al Decreto 56/2007, de 15 de marzo, con inscripción en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica; o que la sociedad esté participada por universidades u organismos de investigación.",
    "El porcentaje aplicable es el 30 % del apartado 1 incrementado en un 15 % adicional por el apartado 2 (45 % en total), extremo que la ficha no formaliza en `cuantia.porcentaje` por las razones expuestas en `motivo_no_encaja`.",
    "La participación del contribuyente, computada junto con la del cónyuge o personas unidas por razón de parentesco en línea directa o colateral, por consanguinidad o afinidad hasta el tercer grado incluido, no puede ser superior al 40 % ni inferior al 1 % del capital social o de los derechos de voto, en ningún momento y durante los tres años siguientes a la constitución o ampliación.",
    "Las operaciones deben formalizarse en escritura pública, con la identidad de los inversores y el importe de la inversión respectiva.",
    "Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.",
    "Para el cálculo de la plantilla media total de la empresa y de su incremento se toman las personas empleadas en los términos que disponga la legislación laboral, teniendo en cuenta la jornada contratada en relación con la jornada completa."
  ],
  "evidencias": [
    {
      "campo": "cuantia.porcentaje",
      "literal": "el 30 % de las cantidades invertidas durante el ejercicio"
    },
    {
      "campo": "cuantia.tope_individual",
      "literal": "podrá incrementarse en un 15 % adicional, con límite de 9.000 euros"
    }
  ],
  "dudas": [
    {
      "texto": "El texto no dice si el límite de 9.000 euros del apartado 2 sustituye al de 6.000 euros del apartado 1 o se acumula a él; se ha tomado como límite único de la deducción incrementada, pero el porcentaje total del 45 % (30 % + 15 %) no aparece formulado como tal en el texto.",
      "caso": "Inversión de 25.000 euros en una pyme innovadora: con límite único la deducción queda en 9.000 euros; si los límites fueran acumulables, 15.000 euros."
    },
    {
      "texto": "No se fija porcentaje ni importe mínimo de participación de las universidades u organismos de investigación en la sociedad para entender que está «participada» por ellos.",
      "caso": "Sociedad con una participación del 1 % de una universidad: el texto no permite decidir si da derecho al 45 %."
    }
  ],
  "criterios": []
}
```
