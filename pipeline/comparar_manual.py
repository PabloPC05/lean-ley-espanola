#!/usr/bin/env python3
"""Comparador directo del módulo generado de Galicia con la versión hecha a mano (la oficial).

El pipeline solo se adopta si reproduce exactamente `LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean`
(decisión de Pablo: la versión a mano es la oficial). Este harness evalúa **las mismas entradas de
contribuyente** en los dos módulos, deducción por deducción, y escribe las divergencias en
`pipeline/informes/galicia-comparacion-manual.md` **sin corregirlas**: la corrección es la ola 2.

  python3 pipeline/comparar_manual.py              genera el Lean, lo evalúa, escribe el informe
  python3 pipeline/comparar_manual.py --check      comprueba que el Lean generado está al día
  python3 pipeline/comparar_manual.py --sin-lean   solo escribe el Lean generado (no evalúa)

Las entradas salen de las cifras de cada ficha (umbral −1 céntimo, umbral, umbral +1 céntimo; edad,
hijos, habitantes y grados en sus bordes; gastos donde la cuantía toca el tope) y de los casos que el
módulo generado ya compila (`example … := by decide`). Los dos lados los evalúa el propio Lean: el
harness no calcula ningún importe con su espejo de Python, solo compara lo que imprime `#eval`.

El fichero Lean generado es una tabla de datos pura (sin `#eval`) para no ensuciar `lake build`; lo
imprime `pipeline/comparacion/imprimir.lean`, que el harness ejecuta con `lake env lean`.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from fractions import Fraction

from comun import RAIZ, ficheros_fichas
from modelo import Situacion, cent, de_json as ficha_de_json, lean_situacion, pb
from mutar import situacion_de_lean

MODULO = RAIZ / "LeyEspanola" / "Territorial" / "Fichas" / "Galicia.lean"
MANUAL = RAIZ / "LeyEspanola" / "Territorial" / "DeduccionesIRPFGalicia.lean"
DESTINO = RAIZ / "LeyEspanola" / "Pruebas" / "ComparacionGaliciaManual.lean"
IMPRESOR = RAIZ / "pipeline" / "comparacion" / "imprimir.lean"
INFORME = RAIZ / "pipeline" / "informes" / "galicia-comparacion-manual.md"

# --------------------------------------------------------------------------- mapa de equivalencias
#
# Cada entrada empareja una `def` del módulo generado (o su lista de variantes excluyentes, que se
# evalúa con `mejorDe`) con la función del módulo a mano que formaliza la misma deducción. `manual` es
# una plantilla Lean: `{SIT}` se sustituye por la situación del contribuyente y `{ADAPT}` por el
# adaptador que traduce esa situación a los datos estructurados de la versión a mano.

MAPA: list[dict] = [
    {
        "deduccion": "5.Dos · nacimiento o adopción, período del nacimiento, renta > 22.000 €",
        "generado": "nacimientoOAdopcionHijosRentaAlta",
        "fichas": ["nacimientoOAdopcionHijosRentaAlta"],
        "manual": "manualNacimiento {SIT} 1 false false",
        "base": {"baseImponible": 25000_00},
        "nota": "la versión a mano recibe el orden del hijo y la banda de renta como datos del caso",
    },
    {
        "deduccion": "5.Dos · nacimiento o adopción, período del nacimiento, renta > 22.000 €, parto múltiple",
        "generado": "nacimientoOAdopcionHijosRentaAltaPartoMultiple",
        "fichas": ["nacimientoOAdopcionHijosRentaAltaPartoMultiple"],
        "manual": "manualNacimiento {SIT} 1 true false",
        "base": {"baseImponible": 25000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, primer hijo",
        "generado": "nacimientoOAdopcionHijosRentaBaja",
        "fichas": ["nacimientoOAdopcionHijosRentaBaja"],
        "manual": "manualNacimiento {SIT} 1 false false",
        "base": {"baseImponible": 20000_00},
        "nota": "la ficha se evalúa con su `Criterio` por defecto (el orden cuenta solo los hijos del contribuyente)",
    },
    {
        "deduccion": "5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, segundo hijo",
        "generado": "nacimientoOAdopcionSegundoHijoRentaBaja",
        "fichas": ["nacimientoOAdopcionSegundoHijoRentaBaja"],
        "manual": "manualNacimiento {SIT} 2 false false",
        "base": {"baseImponible": 20000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dos · nacimiento o adopción, período del nacimiento, renta ≤ 22.000 €, tercer hijo o siguientes",
        "generado": "nacimientoOAdopcionTercerHijoRentaBaja",
        "fichas": ["nacimientoOAdopcionTercerHijoRentaBaja"],
        "manual": "manualNacimiento {SIT} 3 false false",
        "base": {"baseImponible": 20000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dos · dos ejercicios siguientes, renta entre 22.000,01 € y 31.000 €",
        "generado": "nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia",
        "fichas": ["nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia"],
        "manual": "manualNacimiento {SIT} 1 false true",
        "base": {"baseImponible": 25000_00},
        "nota": "la ficha se evalúa con sus `Criterios` por defecto (tope de 31.000 € y duplicación por discapacidad en el período posterior)",
    },
    {
        "deduccion": "5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, primer hijo",
        "generado": "nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja",
        "fichas": ["nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja"],
        "manual": "manualNacimiento {SIT} 1 false true",
        "base": {"baseImponible": 20000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, segundo hijo",
        "generado": "nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo",
        "fichas": ["nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo"],
        "manual": "manualNacimiento {SIT} 2 false true",
        "base": {"baseImponible": 20000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dos · dos ejercicios siguientes, renta ≤ 22.000 €, tercer hijo o siguientes",
        "generado": "nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo",
        "fichas": ["nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo"],
        "manual": "manualNacimiento {SIT} 3 false true",
        "base": {"baseImponible": 20000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Tres.1 · dos descendientes con derecho al mínimo por descendientes",
        "generado": "familiaConDosDescendientes",
        "fichas": ["familiaConDosDescendientes"],
        "manual": "manualDosDescendientes {SIT}",
        "base": {},
        "nota": "la ficha prorratea entre titulares; la función a mano solo devuelve el importe íntegro",
    },
    {
        "deduccion": "5.Tres.2 · familia numerosa (las tres variantes excluyentes, la más favorable)",
        "generado": "familiasNumerosasVariantes",
        "lista": True,
        "fichas": ["familiaNumerosaHastaDosHijos", "familiaNumerosaEspecialHastaDosHijos",
                   "familiaNumerosaRestoCasos"],
        "manual": "manualFamiliaNumerosa {SIT}",
        "base": {"hijos": 2, "familiaNumerosa": True},
        "nota": "en la ficha `unidades` es el multiplicador de la cuantía y aquí se fija en 1; el «resto de los casos» del módulo generado no multiplica por el número de hijos",
    },
    {
        "deduccion": "5.Cinco · cuidado de hijos menores (tope de 400 € y tope de 600 €, la más favorable)",
        "generado": "cuidadoHijosMenoresVariantes",
        "lista": True,
        "fichas": ["cuidadoHijosMenores", "cuidadoHijosMenoresDosOMasHijos"],
        "manual": "manualCuidado {SIT}",
        "base": {"gasto": 1200_00, "edad": 2, "hijos": 1},
        "min_hijos": 1,
        "nota": "en la versión a mano `hijos` son los hijos de tres años o menos, que son al menos uno si hay gasto de escuela infantil",
    },
    {
        "deduccion": "5.Siete · alquiler de vivienda habitual (10 %/300 € y 20 %/600 €, la más favorable)",
        "generado": "alquilerViviendaHabitualVariantes",
        "lista": True,
        "fichas": ["alquilerViviendaHabitual", "alquilerViviendaHabitualDosOMasHijosMenores"],
        "manual": "manualAlquiler {SIT}",
        "base": {"gasto": 3000_00, "edad": 30, "hijos": 1},
        "nota": "",
    },
    {
        "deduccion": "5.Ocho · nuevas tecnologías en los hogares",
        "generado": "nuevasTecnologiasHogares",
        "fichas": ["nuevasTecnologiasHogares"],
        "manual": "manualTecnologias {SIT}",
        "base": {"gasto": 500_00},
        "nota": "",
    },
    {
        "deduccion": "5.Doce.1 · donativos con finalidad en I+D+i",
        "generado": "donacionesInvestigacionDesarrollo",
        "fichas": ["donacionesInvestigacionDesarrollo"],
        "manual": "manualDonativos {SIT}",
        "base": {"gasto": 1000_00, "cuotaIntegraAutonomica": 5000_00},
        "nota": "",
    },
    {
        "deduccion": "5.Dieciocho · obras de mejora de la eficiencia energética",
        "generado": "obrasMejoraEficienciaEnergetica",
        "fichas": ["obrasMejoraEficienciaEnergetica"],
        "manual": "manualEficiencia {SIT}",
        "base": {"gasto": 6000_00},
        "nota": "la ficha genera la variante con prorrateo por defecto (`seProrratea`), que divide entre titulares; la función a mano recibe la inversión íntegra del contribuyente",
    },
    {
        "deduccion": "5.Dieciocho.1.b · honorarios del certificado y tasas de inscripción",
        "generado": "obrasMejoraEficienciaEnergeticaCertificadoHonorarios",
        "fichas": ["obrasMejoraEficienciaEnergeticaCertificadoHonorarios"],
        "manual": "manualEficienciaHonorarios {SIT}",
        "base": {"gasto": 200_00},
        "nota": "la ficha modela la cuantía como importe fijo de 150 € por unidad; la función a mano topa el coste real de los honorarios a 150 €",
    },
]

# Situación de partida común. Los valores que una entrada no fija se quedan aquí.
BASE = {
    "gasto": 1000_00,
    "baseImponible": 20000_00,
    "cuotaIntegraAutonomica": 5000_00,
    "tipoMedioPB": 1500,
    "hijos": 1,
    "edad": 40,
    "habitantesMunicipio": 1_000_000,
}

# Ejes que se mueven en cada deducción: solo los que esa ficha usa, para que cada entrada diga algo.
EJES: dict[str, list[str]] = {
    "nacimientoOAdopcionHijosRentaAlta": ["baseImponible", "gradoDiscapacidad", "habitantesMunicipio"],
    "nacimientoOAdopcionHijosRentaAltaPartoMultiple": ["baseImponible", "gradoDiscapacidad",
                                                       "habitantesMunicipio"],
    "nacimientoOAdopcionHijosRentaBaja": ["baseImponible", "gradoDiscapacidad", "habitantesMunicipio"],
    "nacimientoOAdopcionSegundoHijoRentaBaja": ["baseImponible", "gradoDiscapacidad",
                                                "habitantesMunicipio"],
    "nacimientoOAdopcionTercerHijoRentaBaja": ["baseImponible", "gradoDiscapacidad",
                                               "habitantesMunicipio"],
    "nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia": ["baseImponible", "gradoDiscapacidad"],
    "nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja": ["baseImponible", "gradoDiscapacidad"],
    "nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo": ["baseImponible", "gradoDiscapacidad"],
    "nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo": ["baseImponible", "gradoDiscapacidad"],
    "familiaConDosDescendientes": ["hijos", "gradoDiscapacidad"],
    "familiasNumerosasVariantes": ["hijos", "gradoDiscapacidad", "familiaNumerosaEspecial"],
    "cuidadoHijosMenoresVariantes": ["gasto", "baseImponible", "edad", "hijos"],
    "alquilerViviendaHabitualVariantes": ["gasto", "baseImponible", "edad", "hijos",
                                          "gradoDiscapacidad"],
    "nuevasTecnologiasHogares": ["gasto"],
    "donacionesInvestigacionDesarrollo": ["gasto", "cuotaIntegraAutonomica"],
    "obrasMejoraEficienciaEnergetica": ["gasto"],
    "obrasMejoraEficienciaEnergeticaCertificadoHonorarios": ["gasto"],
}
SIN_EXTRAS = {"nuevasTecnologiasHogares", "donacionesInvestigacionDesarrollo"}

# --------------------------------------------------------------------------- entradas de contribuyente


def fichas_json() -> dict[str, dict]:
    """Fichas de Galicia que caben en la plantilla, indexadas por `id`."""
    out: dict[str, dict] = {}
    carpeta = RAIZ / "pipeline" / "fichas" / "galicia"
    for p in ficheros_fichas(carpeta):
        art = json.loads(p.read_text(encoding="utf-8"))
        for d in art.get("deducciones") or []:
            if d.get("encaja") and d.get("id"):
                out[d["id"]] = d
    return out


def _eje_gasto(f: dict) -> set[int]:
    vals = {0, 1_00, 1000_00}
    c = f.get("cuantia") or {}
    p = pb(c.get("porcentaje"))
    if p:
        for clave in ("tope_individual", "tope_conjunta", "tope", "tope_por_unidad"):
            t = cent(c.get(clave))
            if t is not None:
                crit = (t * 10000 + p - 1) // p  # primer gasto en el que la cuantía toca el tope
                vals |= {max(crit - 1, 0), crit, crit + 1}
    bm = cent(c.get("base_maxima"))
    if bm is not None:
        vals |= {max(bm - 1, 0), bm, bm + 1}
    return vals


def _eje_base(f: dict) -> set[int]:
    lr = f.get("limite_renta") or {}
    vals: set[int] = set()
    for clave in ("individual", "conjunta", "desde"):
        c = cent(lr.get(clave))
        if c is not None:
            vals |= {max(c - 1, 0), c, c + 1}
    for inc in lr.get("incrementos") or []:
        pct = pb(100 + Fraction(str(inc["aumento_porcentaje"])))
        for clave in ("individual", "conjunta"):
            c = cent(lr.get(clave))
            if c is not None:
                v = c * pct // 10000
                vals |= {max(v - 1, 0), v, v + 1}
    return vals


def _eje_dato(f: dict, dato: str) -> set[int]:
    vals: set[int] = set()
    grupos = [[c for c in g or []] for g in f.get("condiciones") or []]
    grupos += [[c for c in i.get("si") or []] for i in f.get("incrementos") or []]
    grupos += [[c for c in i.get("si") or []] for i in (f.get("limite_renta") or {}).get("incrementos") or []]
    for g in grupos:
        for c in g:
            if c.get("dato") == dato and c.get("valor") is not None:
                v = int(Fraction(str(c["valor"])))
                vals |= {max(v - 1, 0), v, v + 1}
    return vals


def ejes(fichas: list[dict]) -> dict[str, list[int]]:
    """Valores de frontera por eje, sacados de las cifras de las fichas de la entrada."""
    base: set[int] = set()
    gasto: set[int] = set()
    edad = {0, 2, 3, 4, 35, 36, 40}
    hijos = {0, 1, 2, 3, 4}
    habitantes = {4999, 5000, 20_000}
    grado = {0, 32, 33, 64, 65}
    cuota = {0, 400_00, 1000_00, 5000_00, 40_000_00}
    for f in fichas:
        base |= _eje_base(f)
        gasto |= _eje_gasto(f)
        edad |= _eje_dato(f, "edad")
        hijos |= _eje_dato(f, "hijos")
        habitantes |= _eje_dato(f, "habitantes_municipio")
        grado |= _eje_dato(f, "grado_discapacidad")
        t = pb((f.get("cuantia") or {}).get("tope_cuota_porcentaje"))
        if t:
            p = pb((f.get("cuantia") or {}).get("porcentaje")) or 0
            for g in _eje_gasto(f):
                # cuota en la que el tope en % de la cuota iguala la cuantía del gasto, ±1 céntimo
                cuota |= {max(g * p // t - 1, 0), g * p // t, g * p // t + 1}
    return {
        "gasto": sorted(gasto),
        "baseImponible": sorted(base),
        "edad": sorted(edad),
        "hijos": sorted(hijos),
        "habitantesMunicipio": sorted(habitantes),
        "gradoDiscapacidad": sorted(grado),
        "cuotaIntegraAutonomica": sorted(cuota),
    }


def casos_existentes(texto: str, ids: list[str]) -> list[Situacion]:
    """Las situaciones que el módulo generado ya compila para esas fichas (`example … := by decide`)."""
    out: list[Situacion] = []
    for linea in texto.splitlines():
        if not linea.startswith("example"):
            continue
        m = re.search(r"\.importe (\{.*?\}) =", linea)
        if not m:
            continue
        dueño = re.search(r"example : (?:\((\w+) \{|(\w+)\.importe)", linea)
        nombre = (dueño.group(1) or dueño.group(2)) if dueño else None
        if nombre not in ids:
            continue
        try:
            s = situacion_de_lean(linea)
        except (AttributeError, ValueError):
            continue
        out.append(s)
    return out


def _admite(s: Situacion, fichas_entrada: list[dict]) -> bool:
    """¿La entrada cae dentro del ámbito de la deducción?

    Cada `def` del módulo generado formaliza un tramo o un colectivo; la versión a mano recibe la
    situación entera y decide por su cuenta (orden del hijo, banda de renta, título). Fuera del ámbito
    de la ficha —la base cae en el otro tramo, o no hay título de familia numerosa— no hay nada que
    comparar, porque las dos partes estarían hablando de supuestos distintos. Los bordes no se pierden:
    el céntimo que queda fuera de un tramo es el primero del tramo vecino, que se compara en su entrada.
    """
    for f in fichas_entrada:
        try:
            if ficha_de_json(f).tiene_derecho(s):
                return True
        except (ValueError, KeyError, TypeError):
            return True
    return False


def entradas(entrada: dict, fichas: dict[str, dict],
             descartes: dict[str, int] | None = None) -> list[Situacion]:
    """Las entradas de contribuyente de una deducción: las existentes más las de frontera.

    `descartes` acumula, si se pasa, por qué se ha dejado fuera una entrada (fuera de ámbito, más de
    una unidad, más cotitulares de los que modela la versión a mano).
    """
    if descartes is None:
        descartes = {}
    fichas_entrada = [fichas[i] for i in entrada["fichas"] if i in fichas]
    base = {**BASE, **entrada.get("base", {})}
    e = ejes(fichas_entrada)
    salida: list[Situacion] = [Situacion(**base)]
    for eje in entrada.get("ejes") or EJES[entrada["generado"]]:
        if eje == "familiaNumerosaEspecial":
            valores: list = [False, True]
        else:
            valores = e[eje]
        for v in valores:
            salida.append(Situacion(**{**base, eje: v}))
    salida += casos_existentes(MODULO.read_text(encoding="utf-8"), entrada["fichas"]) if MODULO.exists() else []
    # El reparto por mitad y la tributación conjunta, que es donde el prorrateo y el límite de renta
    # cambian de rama.
    if entrada["generado"] not in SIN_EXTRAS:
        extra: list[Situacion] = []
        for s in salida:
            extra.append(Situacion(**{**vars(s), "compartida": True}))
            extra.append(Situacion(**{**vars(s), "conjunta": True}))
            extra.append(Situacion(**{**vars(s), "compartida": True, "conjunta": True}))
        salida += extra
    minimo_hijos = entrada.get("min_hijos", 0)
    vistos, unicas = set(), []
    for s in salida:
        if s.hijos < minimo_hijos:
            descartes["sin hijos del colectivo"] = descartes.get("sin hijos del colectivo", 0) + 1
            continue
        if s.unidades != 1 or s.cotitulares > 2:  # la versión a mano solo modela el reparto entre dos
            descartes["fuera del reparto que modela la versión a mano"] = (
                descartes.get("fuera del reparto que modela la versión a mano", 0) + 1)
            continue
        if not _admite(s, fichas_entrada):
            descartes["fuera del ámbito de la ficha"] = descartes.get("fuera del ámbito de la ficha", 0) + 1
            continue
        clave = tuple(sorted(vars(s).items()))
        if clave not in vistos:
            vistos.add(clave)
            unicas.append(s)
    return unicas


# --------------------------------------------------------------------------- generación del Lean

ADAPTADORES = '''/-! ## Adaptadores: la `Situacion` del pipeline en los datos de la versión a mano

Cada adaptador dice, en Lean y a la vista, cómo se lee la entrada de contribuyente con el vocabulario
estructurado de `LeyEspanola.Territorial.DeduccionesIRPFGalicia` (orden del hijo, banda de renta,
títulos, prorrateo). Si la traducción fuese discutible, se discute aquí y no en el informe. -/

/-- La situación del pipeline en los datos del art. 5.Dos: orden del hijo, parto múltiple, período. -/
def manualNacimiento (s : Situacion) (orden : Nat) (partoMultiple periodoPosterior : Bool) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionNacimientoOAdopcion
    { orden := orden, partoMultiple := partoMultiple, periodoPosterior := periodoPosterior,
      discapacidad33 := 33 ≤ s.gradoDiscapacidad,
      municipioPequeno := s.habitantesMunicipio < 5000,
      ambosProgenitores := s.compartida || 1 < s.cotitulares }
    { baseMenosMinimos := s.baseImponible, baseImponible := s.baseImponible, conjunta := s.conjunta }

/-- El art. 5.Tres.1: dos descendientes y la discapacidad del 65 %. -/
def manualDosDescendientes (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionDosDescendientes
    { tieneDosDescendientes := 2 ≤ s.hijos, discapacidad65 := 65 ≤ s.gradoDiscapacidad }

/-- El art. 5.Tres.2: número de hijos, categoría especial y prorrateo entre titulares. -/
def manualFamiliaNumerosa (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionFamiliaNumerosa
    { hijos := s.hijos, categoriaEspecial := s.familiaNumerosaEspecial,
      discapacidad65 := 65 ≤ s.gradoDiscapacidad,
      variosTitulares := s.compartida || 1 < s.cotitulares }

/-- El art. 5.Cinco: gasto, hijos de tres años o menos y prorrateo entre progenitores. -/
def manualCuidado (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionCuidadoHijosMenores
    { gasto := s.gasto, hijos := s.hijos, hijosDelContribuyente := s.hijos,
      variosTitulares := s.compartida || 1 < s.cotitulares }
    { baseMenosMinimos := s.baseImponible, baseImponible := s.baseImponible, conjunta := s.conjunta }

/-- El art. 5.Siete: alquiler satisfecho, hijos menores, edad, discapacidad y prorrateo. -/
def manualAlquiler (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionAlquilerVivienda
    { alquiler := s.gasto, dosOMasHijosMenores := 2 ≤ s.hijos, edadHasta35 := s.edad ≤ 35,
      discapacidad33 := 33 ≤ s.gradoDiscapacidad,
      dosTitulares := s.compartida || 1 < s.cotitulares }
    { baseImponible := s.baseImponible, baseMenosMinimos := s.baseImponible, conjunta := s.conjunta }

/-- El art. 5.Ocho: solo el gasto; los requisitos cualitativos se dan por acreditados en los dos. -/
def manualTecnologias (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionNuevasTecnologias { gasto := s.gasto }

/-- El art. 5.Doce.1: el donativo y la cuota íntegra autonómica. -/
def manualDonativos (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionDonativosIDi s.gasto s.cuotaIntegraAutonomica

/-- El art. 5.Dieciocho: la inversión, sin honorarios ni prorrateo por titularidad. -/
def manualEficiencia (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionEficienciaEnergetica
    { inversion := s.gasto, honorariosYTasas := 0 }

/-- El art. 5.Dieciocho.1.b), aislado: solo el coste de honorarios y tasas, que topa a 150 €. -/
def manualEficienciaHonorarios (s : Situacion) : Centimos :=
  LeyEspanola.Territorial.DeduccionesIRPFGalicia.deduccionEficienciaEnergetica
    { inversion := 0, honorariosYTasas := s.gasto }'''


def _euros(c: int) -> str:
    """Importe en céntimos con el formato español: 1.234,56 €."""
    return f"{c / 100:,.2f}".replace(",", "\u00a0").replace(".", ",").replace("\u00a0", ".") + " €"


def _entero(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def _descripcion(s: Situacion) -> str:
    """Texto corto de la entrada, el mismo que se imprime y se ve en el informe."""
    partes = [f"gasto {_euros(s.gasto)}", f"base {_euros(s.baseImponible)}"]
    for k, etiqueta in (("hijos", "hijos"), ("edad", "edad"), ("gradoDiscapacidad", "discapacidad"),
                        ("habitantesMunicipio", "habitantes")):
        if getattr(s, k) != getattr(Situacion(), k):
            partes.append(f"{etiqueta} {_entero(getattr(s, k))}")
    if s.cuotaIntegraAutonomica != Situacion().cuotaIntegraAutonomica:
        partes.append(f"cuota {_euros(s.cuotaIntegraAutonomica)}")
    if s.compartida:
        partes.append("compartida")
    if s.cotitulares > 1:
        partes.append(f"cotitulares {s.cotitulares}")
    if s.conjunta:
        partes.append("conjunta")
    if s.familiaNumerosa:
        partes.append("familia numerosa")
    if s.familiaNumerosaEspecial:
        partes.append("categoría especial")
    return " · ".join(partes)


def _term_generado(entrada: dict, sit: str) -> str:
    if entrada.get("lista"):
        return f"mejorDe {entrada['generado']} {sit}"
    # `Ficha.importe f s` aplica el argumento por defecto de las fichas que llevan `Criterios`.
    return f"Ficha.importe {entrada['generado']} {sit}"


def generar_texto(descartes: dict[str, int] | None = None) -> tuple[str, int]:
    fichas = fichas_json()
    filas: list[str] = []
    n = 0
    for entrada in MAPA:
        for s in entradas(entrada, fichas, descartes):
            sit = lean_situacion(s)
            gen = _term_generado(entrada, sit)
            man = entrada["manual"].replace("{SIT}", sit)
            filas.append(
                "  { deduccion := " + json.dumps(entrada["deduccion"], ensure_ascii=False)
                + ", entrada := " + json.dumps(_descripcion(s), ensure_ascii=False)
                + f", generado := ({gen} : Centimos), manual := ({man} : Centimos) }}"
            )
            n += 1
    lineas = [
        "import LeyEspanola.Territorial.Fichas.Galicia",
        "import LeyEspanola.Territorial.DeduccionesIRPFGalicia",
        "",
        "/-!",
        "# Comparación directa del módulo generado de Galicia con la versión hecha a mano",
        "",
        "Módulo generado de forma determinista por `pipeline/comparar_manual.py`. Evalúa las MISMAS",
        "entradas de contribuyente en `LeyEspanola.Territorial.Fichas.Galicia` (el módulo que escribe el",
        "pipeline) y en `LeyEspanola.Territorial.DeduccionesIRPFGalicia` (la versión hecha a mano, que es",
        "la oficial), deducción por deducción, y deja el resultado en `pipeline/informes/",
        "galicia-comparacion-manual.md`.",
        "",
        "Aquí no se demuestra ninguna igualdad: las divergencias son el objeto de la comparación. Las",
        "entradas son los casos que el módulo generado ya compila más los bordes de cada cifra de su",
        "ficha (umbral −1 céntimo, umbral, umbral +1 céntimo; edad, hijos, habitantes y grados en sus",
        "bordes). La tabla es de datos puros para que `lake build` no ejecute nada; la imprime",
        "`pipeline/comparacion/imprimir.lean`.",
        f"{n} entradas comparadas en {len(MAPA)} deducciones.",
        "-/",
        "",
        "namespace LeyEspanola.Pruebas.ComparacionGaliciaManual",
        "",
        "open LeyEspanola.IRPF",
        "open LeyEspanola.Territorial.FichaDeduccion",
        "open LeyEspanola.Territorial.Fichas.Galicia",
        "open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)",
        "",
        ADAPTADORES,
        "",
        "/-! ## La tabla -/",
        "",
        "/-- Una entrada de contribuyente evaluada en los dos módulos, en céntimos. -/",
        "structure FilaComparacion where",
        "  /-- Deducción y variante que se compara. -/",
        "  deduccion : String",
        "  /-- Entrada de contribuyente. -/",
        "  entrada : String",
        "  /-- Importe del módulo generado por el pipeline. -/",
        "  generado : Centimos",
        "  /-- Importe de la versión hecha a mano. -/",
        "  manual : Centimos",
        "  deriving Repr, DecidableEq",
        "",
        "/-- Las entradas comparadas, en el orden en que se escribieron. -/",
        "def filasComparacion : List FilaComparacion :=",
        "  [" + (",\n".join(filas)) + "]",
        "",
        "end LeyEspanola.Pruebas.ComparacionGaliciaManual",
        "",
    ]
    return "\n".join(lineas), n


IMPRESOR_TEXTO = """import LeyEspanola.Pruebas.ComparacionGaliciaManual

/-! Imprime la tabla de `LeyEspanola.Pruebas.ComparacionGaliciaManual` para que
`pipeline/comparar_manual.py` compare los dos módulos. Vive fuera de `LeyEspanola/` para que
`lake build` no ejecute nada. -/

open LeyEspanola.Pruebas.ComparacionGaliciaManual

def imprimirFilas : IO Unit := do
  for fila in filasComparacion do
    IO.println s!"CMP|{fila.deduccion}|{fila.entrada}|{fila.generado}|{fila.manual}"

#eval imprimirFilas
"""


def evaluar() -> list[dict]:
    """Compila el módulo de comparación, ejecuta el impresor en Lean y devuelve la tabla."""
    r = subprocess.run(["lake", "build", "LeyEspanola.Pruebas.ComparacionGaliciaManual"],
                       cwd=RAIZ, capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stdout, file=sys.stderr)
        print(r.stderr, file=sys.stderr)
        raise SystemExit("el Lean de comparación no compila")
    r = subprocess.run(["lake", "env", "lean", str(IMPRESOR.relative_to(RAIZ))],
                       cwd=RAIZ, capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stdout, file=sys.stderr)
        print(r.stderr, file=sys.stderr)
        raise SystemExit("el Lean de comparación no compila")
    filas = []
    for linea in r.stdout.splitlines():
        if not linea.startswith("CMP|"):
            continue
        _, ded, ent, gen, man = linea.split("|", 4)
        filas.append({"deduccion": ded, "entrada": ent, "generado": int(gen), "manual": int(man)})
    return filas


def informe(filas: list[dict], n_entradas: int,
            descartes: dict[str, int] | None = None) -> str:
    por_ded: dict[str, list[dict]] = {}
    for f in filas:
        por_ded.setdefault(f["deduccion"], []).append(f)
    div = [f for f in filas if f["generado"] != f["manual"]]
    con_div = [d for d, fs in por_ded.items() if any(f["generado"] != f["manual"] for f in fs)]

    lineas = [
        "# Galicia: el módulo generado frente a la versión hecha a mano",
        "",
        "Harness: `pipeline/comparar_manual.py`. Evalúa en Lean las MISMAS entradas de contribuyente en",
        "`LeyEspanola/Territorial/Fichas/Galicia.lean` (el módulo que escribe el pipeline) y en",
        "`LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean` (la versión hecha a mano, que es la",
        "oficial), deducción por deducción. **Aquí no se corrige nada**: las divergencias son la entrada",
        "de la ola 2.",
        "",
        "## Resumen",
        "",
        f"- Deducciones comparadas: {len(por_ded)} de las {len(MAPA)} del mapa de equivalencias.",
        f"- Entradas de contribuyente: {n_entradas}: las que compila el módulo generado más los bordes",
        "  de cada cifra de su ficha (−1 céntimo, cifra, +1 céntimo; edad, hijos, habitantes y grados en",
        "  sus bordes), cada una con y sin reparto y con y sin tributación conjunta. Se descartan las que",
        "  caen fuera del ámbito de la ficha —la base en el otro tramo, sin título de familia numerosa—,",
        "  porque ahí el módulo generado no reconoce el derecho y las dos formalizaciones estarían",
        "  hablando de supuestos distintos; el céntimo que queda fuera de un tramo es el primero del",
        "  tramo vecino, que sí se compara. Se fija `unidades` en 1 y como mucho dos cotitulares, que es",
        "  lo que modela la versión a mano.",
        "- Entradas descartadas antes de comparar: "
        + (", ".join(f"{k}: {v}" for k, v in sorted((descartes or {}).items())) or "ninguna") + ".",
        f"- Deducciones idénticas en todas sus entradas: **{len(por_ded) - len(con_div)}**.",
        f"- Deducciones con alguna divergencia: **{len(con_div)}** de {len(por_ded)}; "
        f"entradas divergentes: **{len(div)}** de {len(filas)}.",
        "",
        "| Deducción | Entradas | Divergencias | Nota del adaptador |",
        "| --- | --- | --- | --- |",
    ]
    for d, fs in por_ded.items():
        nd = sum(1 for f in fs if f["generado"] != f["manual"])
        nota = next((e.get("nota", "") for e in MAPA if e["deduccion"] == d), "")
        lineas.append(f"| {d} | {len(fs)} | {nd} | {nota} |")
    lineas += ["", "## Divergencias", ""]
    if not div:
        lineas.append("- Ninguna: el módulo generado reproduce la versión hecha a mano en todas las "
                      "entradas comparadas.")
    else:
        for d, fs in por_ded.items():
            divs = [f for f in fs if f["generado"] != f["manual"]]
            if not divs:
                continue
            pares: dict[tuple[int, int], int] = {}
            for f in divs:
                pares[(f["generado"], f["manual"])] = pares.get((f["generado"], f["manual"]), 0) + 1
            resumen = "; ".join(f"generado {_euros(g)} / a mano {_euros(m)} ({k} "
                                f"{'entrada' if k == 1 else 'entradas'})"
                                for (g, m), k in sorted(pares.items(), key=lambda x: -x[1]))
            lineas += [f"### {d}", "", f"Pares observados: {resumen}.", ""]
            for f in divs:
                dif = f["generado"] - f["manual"]
                lineas.append(f"- **{f['entrada']}**: a mano {_euros(f['manual'])} · "
                              f"generado {_euros(f['generado'])} "
                              f"(diferencia {'+' if dif > 0 else '−'}{_euros(abs(dif))}).")
            lineas.append("")
    sin_par = [d for d in sorted(fichas_json()) if d not in
               {i for e in MAPA for i in e["fichas"]}]
    lineas += [
        "## Fichas generadas que la versión a mano no formaliza",
        "",
        "No se comparan: la versión a mano las deja fuera de su catálogo («No formalizado» en el",
        "docstring del módulo) o las resuelve sin cuantía propia. La cobertura de la comparación es,",
        "por tanto, la intersección de los dos catálogos.",
        "",
    ] + ([f"- `{d}`" for d in sin_par] or ["- Ninguna."])
    lineas += [
        "",
        "## Cómo se lee cada entrada",
        "",
        "Los importes están en euros por contribuyente y ejercicio. Las entradas parten de una situación",
        "base por deducción y mueven un solo eje cada vez, de modo que cada divergencia se puede",
        "atribuir a una cifra concreta. `unidades` vale siempre 1 y el reparto se prueba con `compartida`",
        "o con dos cotitulares, porque la versión a mano solo modela el reparto entre dos y no las",
        "cuantías por unidad.",
        "",
    ]
    return "\n".join(lineas) + "\n"


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Comparación del módulo generado con la versión a mano")
    ap.add_argument("--check", action="store_true", help="solo comprueba que el Lean generado está al día")
    ap.add_argument("--sin-lean", action="store_true", help="escribe el Lean generado y no lo evalúa")
    a = ap.parse_args(argv)

    descartes: dict[str, int] = {}
    contenido, n_entradas = generar_texto(descartes)
    if a.check:
        if not DESTINO.exists() or DESTINO.read_text(encoding="utf-8") != contenido:
            print(f"ERROR: {DESTINO.relative_to(RAIZ)} está desactualizado; ejecuta "
                  "`python3 pipeline/comparar_manual.py`", file=sys.stderr)
            return 1
        print(f"comparación al día ({n_entradas} entradas)")
        return 0
    DESTINO.parent.mkdir(parents=True, exist_ok=True)
    DESTINO.write_text(contenido, encoding="utf-8")
    IMPRESOR.parent.mkdir(parents=True, exist_ok=True)
    IMPRESOR.write_text(IMPRESOR_TEXTO, encoding="utf-8")
    print(f"{DESTINO.relative_to(RAIZ)}: {n_entradas} entradas comparadas")
    if a.sin_lean:
        return 0
    filas = evaluar()
    if len(filas) != n_entradas:
        print(f"ERROR: Lean devolvió {len(filas)} filas y se escribieron {n_entradas}", file=sys.stderr)
        return 1
    INFORME.write_text(informe(filas, n_entradas, descartes), encoding="utf-8")
    div = sum(1 for f in filas if f["generado"] != f["manual"])
    print(f"{INFORME.relative_to(RAIZ)}: {div} entradas divergentes de {len(filas)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
