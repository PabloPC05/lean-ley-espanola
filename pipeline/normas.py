"""Normas que el pipeline sabe procesar: texto, comunidad, sigla de las citas y módulo de destino."""

NORMAS = {
    "balears": {
        "fuente": "fuentes/es/BOE-A-2014-6925.md",
        "comunidad": "Illes Balears",
        "titulo": "Decreto Legislativo 1/2014, de 6 de junio, texto refundido de las disposiciones "
                  "legales de la Comunidad Autónoma de las Illes Balears en materia de tributos "
                  "cedidos por el Estado",
        "sigla": "Illes Balears",
        "modulo": "IllesBalears",
        "articulos": ["3", "3bis", "3ter", "3quater", "3quinquies", "3sexties", "4", "4bis", "4ter",
                      "4quater", "4quinquies", "4sexties", "5", "5bis", "5ter", "5quater",
                      "5quinquies", "5sexties", "6", "6bis", "6ter", "6quater", "6quinquies",
                      "6sexties", "7", "7bis", "7ter"],
    },
    "galicia": {
        "fuente": "fuentes/es/BOE-A-2011-18161.md",
        "comunidad": "Galicia",
        "titulo": "Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones "
                  "legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por "
                  "el Estado",
        "sigla": "Galicia",
        "modulo": "Galicia",
        "articulos": ["5." + o for o in ["Dos", "Tres", "Cuatro", "Cinco", "Seis", "Siete", "Ocho",
                                         "Nueve", "Diez", "Once", "Doce", "Trece", "Catorce",
                                         "Quince", "Dieciséis", "Diecisiete", "Dieciocho",
                                         "Diecinueve", "Veinte", "Veintiuno", "Veintidós",
                                         "Veintitrés", "Veinticuatro", "Veinticinco", "Veintiséis"]],
    },
}
