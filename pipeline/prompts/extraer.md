Eres un jurista que convierte deducciones autonómicas del IRPF en fichas de datos. No uses herramientas ni consultes nada: trabaja SOLO con el texto oficial de abajo. No añadas nada que no esté en el texto.

Responde SOLO con un objeto JSON válido (sin comentarios, sin texto fuera del JSON) con esta forma:

{
  "articulo": "{ARTICULO}",
  "deducciones": [
    {
      "id": "nombreEnLowerCamelCaseSinTildes",
      "nombre": "nombre corto en español",
      "apartados": ["{ARTICULO}.1"],
      "encaja": true,
      "motivo_no_encaja": null,
      "cuantia": {
        "tipo": "porcentual",
        "porcentaje": 15,
        "base_maxima": null,
        "tope_individual": null,
        "tope_conjunta": null,
        "tope_por_unidad": 110,
        "unidad": "hijo",
        "tope_cuota_porcentaje": null
      },
      "limite_renta": {
        "magnitud": "base imponible total",
        "individual": 33000,
        "conjunta": 52800,
        "incluye_umbral": true,
        "incremento_porcentaje": null,
        "porcentaje_si_supera": null,
        "desde": null,
        "desde_incluido": true
      },
      "se_prorratea": true,
      "ejercicios": null,
      "requisitos": ["requisito sin cifras, en una frase"],
      "evidencias": [
        {"campo": "cuantia.porcentaje", "literal": "se deducirá el 15 %"}
      ],
      "dudas": [
        {"texto": "qué no resuelve el texto", "caso": "ejemplo concreto en el que cambia el resultado"}
      ]
    }
  ],
  "apartados_no_formalizados": [
    {"apartado": "{ARTICULO}.4", "motivo": "por qué no tiene regla comprobable"}
  ]
}

Reglas de la ficha:

1. `cuantia.tipo` es uno de:
   - "porcentual": un porcentaje de un gasto o inversión. Campos: porcentaje, base_maxima (base de deducción máxima), tope_individual (importe máximo de la deducción), tope_conjunta (solo si el texto da otro tope para la tributación conjunta), tope_por_unidad (si el tope es «por hijo», «por descendiente», «por persona»…), unidad.
   - "fija": un importe fijo por unidad («X euros por cada hijo»). Campos: por_unidad, tope (importe máximo total, o null), unidad.
   - "escala": un porcentaje que cambia según la renta. Campos: tramos (lista ordenada de {"hasta": umbral o null en el último, "incluye_umbral": bool, "porcentaje": número o null si en ese tramo no hay derecho}), base_maxima, tope.
   - "tipo_medio": la deducción es el resultado de aplicar el tipo medio (o «mediano») de gravamen a un importe (una ayuda, una subvención). Campos: tope (o null).
   En cualquier tipo, si la deducción tiene un límite en porcentaje de la cuota íntegra autonómica («hasta el límite del 15 % de la cuota íntegra autonómica»), pon ese porcentaje en `tope_cuota_porcentaje`.
2. Importes en euros como número JSON con punto decimal (52.800 euros → 52800; 1.234,56 → 1234.56). Porcentajes como número (15 %, «15 por 100» → 15; 7,5 % → 7.5). Lo que no fije el texto va a null.
3. `limite_renta`: el límite de renta para tener derecho, o null si no hay. `individual` y `conjunta` son los umbrales. Si el texto da un solo umbral sin distinguir, ponlo en `individual` y deja `conjunta` en null. `incluye_umbral`: true para «no supere», «igual o inferior», «hasta» y también cuando el texto dice quién NO tiene derecho con «superior a» o «exceda de» (quien está justo en la cifra sí tiene derecho); false para «inferior a», «menos de», «no alcance» y para «no tendrán derecho quienes igualen o superen». Si para un colectivo el texto obtiene el límite incrementando otro en un porcentaje («los límites de renta se incrementarán en un 20 %»), copia los umbrales de partida en `individual` y `conjunta`, pon el porcentaje en `incremento_porcentaje` (con su evidencia) y marca la ficha como `encaja: true`: el pipeline hace la cuenta. El incremento va SOLO en la ficha del colectivo al que se aplica (familias numerosas, monoparentales…), que es una ficha aparte; la ficha general lleva `incremento_porcentaje: null`. Si quien supera el límite no pierde la deducción sino que conserva una parte («tendrán derecho a aplicar el 50 % de la deducción»), pon ese porcentaje en `porcentaje_si_supera`. Si la cuantía cambia por tramos de renta («300 euros si la base es mayor o igual de 22.000,01; 360 euros si es menor o igual a 22.000»), haz una ficha por tramo: el límite superior del tramo va en `individual` (y `conjunta` si es distinto) y el inferior en `desde`, con `desde_incluido` true para «mayor o igual» y false para «superior a». `magnitud` dice con precisión qué renta se compara (por ejemplo «base imponible total menos los mínimos personal y familiar»).
4. `se_prorratea`: true solo si el texto ordena repartir la deducción por partes iguales entre los contribuyentes con derecho.
5. `requisitos`: las condiciones que no son cifras (convivencia, residencia, justificación documental, destino del gasto, edad…). Una por frase.
5 bis. Topes en tributación conjunta: si el texto dice que en conjunta el máximo es «por cada contribuyente» que cumple los requisitos (o «por ejercicio y por contribuyente»), pon ese importe SOLO en `tope_por_unidad`, con `unidad: "contribuyente de la unidad familiar que cumple los requisitos"`, y deja `tope_individual` y `tope_conjunta` en null (con una sola unidad el tope es el mismo). Si da otra cifra para la conjunta, usa `tope_conjunta`. Escribe en `unidad` qué cuenta como unidad con una frase precisa (por ejemplo «hijo nacido en el periodo de ese número de orden»), porque otros la leerán sin ver el texto.
5 ter. `ejercicios`: si el texto limita la deducción a ciertos ejercicios («durante el ejercicio fiscal de 2022», «para los periodos impositivos 2024 y 2025»), la lista de años (con su evidencia, campo "ejercicios"); si no, null.
6. `evidencias`: por CADA campo numérico distinto de null (porcentaje, base_maxima, topes, por_unidad, umbrales, cada tramo), un fragmento COPIADO LITERALMENTE del texto, carácter a carácter, que contenga esa cifra, escrita como en el texto (en cifras o en letra: «cien por cien»). Nombra el campo con su ruta: "cuantia.porcentaje", "cuantia.tope_por_unidad", "limite_renta.individual", "cuantia.tramos[0].hasta"… El fragmento debe ser corto (menos de 200 caracteres) y existir tal cual en el texto.
7. Si un artículo tiene varias deducciones o variantes con cifras distintas (por ejemplo, un porcentaje general y otro mayor para jóvenes o familias numerosas), crea una ficha por variante y describe en `requisitos` qué colectivo es.
8. No incluyas en la ficha el límite general de que la cuota líquida no puede ser negativa ni el orden de aplicación entre deducciones: se aplican al integrar todas. Si la cuantía se prorratea por días o meses del periodo («la parte proporcional»), escríbelo en `dudas` y en `requisitos`.
9. `encaja`: false si la cuantía o el límite no se pueden expresar con las reglas 1 y 3 (por ejemplo: depende de dos magnitudes de renta a la vez, es una diferencia entre dos importes, o remite a otra norma para la cifra). Entonces explica el motivo en `motivo_no_encaja`, rellena lo que puedas y no inventes la parte que no cabe.
10. `apartados`: los apartados del artículo que la ficha formaliza, con esta forma exacta. Los apartados citables de este artículo son: {APARTADOS}. Cada uno de ellos tiene que aparecer en alguna ficha o en `apartados_no_formalizados`.
11. `dudas`: solo lo que el texto deja de verdad abierto, con un caso concreto. Lista vacía si no hay.

Comunidad: {COMUNIDAD}. Norma: {NORMA}.

Texto oficial del artículo {ARTICULO}:

<<<
{TEXTO}
>>>
