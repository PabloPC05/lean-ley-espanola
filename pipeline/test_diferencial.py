#!/usr/bin/env python3
"""Test diferencial determinista entre el espejo Python (`pipeline/modelo.py`) y el evaluador Lean
(`LeyEspanola/Territorial/FichaDeduccion.lean`).

Genera una batería fija de casos límite (céntimos impares, fronteras exactas y ±1 céntimo,
prorrateos entre 2 y 3 contribuyentes, incrementos por colectivo/municipio, reparto plurianual,
`mejorDe`, y `Criterios` en ambos valores), los evalúa en Python y escribe las igualdades
`example … := by decide` en `LeyEspanola/Pruebas/DiferencialFichaDeduccion.lean`.

  python3 pipeline/test_diferencial.py --generar     escribe el módulo Lean
  python3 pipeline/test_diferencial.py --check       comprueba que el módulo está al día con Python
  python3 pipeline/test_diferencial.py --verificar   comprueba al día + compila con `lake env lean`

Si Python y Lean divergen en un solo céntimo o en un solo borde (redondeo, orden de operaciones,
desigualdad estricta/no estricta), `lake build` o `--verificar` falla en el kernel.
"""
from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

from comun import RAIZ
from modelo import Condicion, Ficha, Situacion, lean_cent_val, lean_ficha, lean_situacion

DESTINO = RAIZ / "LeyEspanola" / "Pruebas" / "DiferencialFichaDeduccion.lean"


def bateria() -> tuple[dict[str, Ficha], list[tuple[str, Situacion]], list[tuple[str, Ficha, Ficha, list[Situacion]]], list[tuple[str, list[str], Situacion]]]:
    """Construye las fichas y los vectores deterministas de prueba diferencial."""
    fichas: dict[str, Ficha] = {
        # 1. Porcentual con céntimos impares, base máxima por unidad y global, topes ind/conj/unidad,
        #    tope de cuota, límite con umbral incluido, prorrateo y reparto en 4 ejercicios.
        "fPorcentual": Ficha(
            tipo="porcentual",
            porcentajePB=1525,  # 15,25 %
            baseMaxima=6000_00,
            topeIndividual=750_00,
            topeConjunto=1200_00,
            topePorUnidad=400_00,
            topeCuota=1250,  # 12,50 % de la cuota
            limInd=30000_00,
            limConj=50000_00,
            incluye=True,
            prorratea=True,
            baseMaxPorUnidad=3000_00,
            reparto=4,
        ),
        # 2. Fija con importe base + por unidad + tope, condiciones CNF, incrementos encadenados,
        #    prorrateo entre 2 y 3 cotitulares.
        "fFijaBase": Ficha(
            tipo="fija",
            importeBase=250_00,
            porUnidad=250_00,
            tope=1150_00,
            prorratea=True,
            condiciones=[
                [Condicion("familia_numerosa", "desde", 1),
                 Condicion("familia_numerosa_especial", "desde", 1)],
                [Condicion("hijos", "mayor_que", 2)],
            ],
            incrementos=[
                ([Condicion("habitantes_municipio", "menor_que", 5000)], 12000),
                ([Condicion("grado_discapacidad", "desde", 65)], 20000),
            ],
        ),
        # 3. Escala por base imponible con mezcla de umbrales inclusivos/exclusivos, porcentaje si
        #    supera el límite e incrementos de límite por colectivo (el más específico primero).
        "fEscala": Ficha(
            tipo="escala",
            tramos=[
                (15000_00, False, 3000),   # < 15.000,00 → 30 %
                (25000_00, True, 2000),    # ≤ 25.000,00 → 20 %
                (None, False, 1000),       # resto → 10 %
            ],
            baseMaxima=5000_00,
            tope=900_00,
            limInd=33000_00,
            limConj=52800_00,
            incluye=False,  # estricto: base < umbral
            siSupera=5000,  # conserva el 50 % si supera
            incLimite=[
                ([Condicion("familia_numerosa_especial", "desde", 1)], 13000),
                ([Condicion("familia_numerosa", "desde", 1),
                  Condicion("monoparental", "desde", 1)], 12000),
            ],
            prorratea=True,
        ),
        # 4. Tramo de renta inferior y superior (inclusivo en ambos) + condición de edad (`menor_que` y `hasta`).
        "fTramoInclusivo": Ficha(
            tipo="fija",
            porUnidad=300_00,
            tope=None,
            limInd=31000_00,
            incluye=True,
            desde=22000_01,
            desdeIncluido=True,
            condiciones=[[Condicion("edad", "menor_que", 36)]],
        ),
        # 5. Tramo de renta estrictamente abierto en ambos extremos + condición `hasta`.
        "fTramoEstricto": Ficha(
            tipo="fija",
            porUnidad=333_33,
            tope=None,
            limInd=22000_00,
            incluye=False,
            desde=10000_00,
            desdeIncluido=False,
            prorratea=True,
            condiciones=[[Condicion("edad", "hasta", 35)]],
        ),
        # 6. Tipo medio con céntimos impares, tope, prorrateo y reparto en 3 ejercicios.
        "fTipoMedio": Ficha(
            tipo="tipo_medio",
            tope=450_01,
            prorratea=True,
            reparto=3,
        ),
    }

    casos: list[tuple[str, Situacion]] = [
        # --- fPorcentual (20 casos) ---
        ("fPorcentual", Situacion(gasto=1000_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=1333_33, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=2999_99, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=3000_00, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=3000_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=6000_00, unidades=2, baseImponible=20000_00, cuotaIntegraAutonomica=10000_00)),
        ("fPorcentual", Situacion(gasto=9000_00, unidades=3, baseImponible=20000_00, cuotaIntegraAutonomica=10000_00)),
        ("fPorcentual", Situacion(gasto=9000_00, unidades=3, conjunta=True, baseImponible=20000_00, cuotaIntegraAutonomica=10000_00)),
        # Fronteras exactas de renta y ±1 céntimo (individual y conjunta)
        ("fPorcentual", Situacion(gasto=2500_01, baseImponible=29999_99, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=2500_01, baseImponible=30000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=2500_01, baseImponible=30000_01, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=2500_01, conjunta=True, baseImponible=50000_00, cuotaIntegraAutonomica=5000_00)),
        ("fPorcentual", Situacion(gasto=2500_01, conjunta=True, baseImponible=50000_01, cuotaIntegraAutonomica=5000_00)),
        # Tope de cuota autonómica (con céntimos impares)
        ("fPorcentual", Situacion(gasto=3000_00, baseImponible=20000_00, cuotaIntegraAutonomica=1000_03)),
        ("fPorcentual", Situacion(gasto=3000_00, baseImponible=20000_00, cuotaIntegraAutonomica=0)),
        # Prorrateo entre 2 (compartida y cotitulares=2) y entre 3 (cotitulares=3), con céntimos impares
        ("fPorcentual", Situacion(gasto=2501_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, compartida=True)),
        ("fPorcentual", Situacion(gasto=2501_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, cotitulares=2)),
        ("fPorcentual", Situacion(gasto=2501_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, cotitulares=3)),
        ("fPorcentual", Situacion(gasto=2501_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, compartida=True, cotitulares=3)),
        ("fPorcentual", Situacion(gasto=2501_01, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, requisitos=False)),

        # --- fFijaBase (16 casos) ---
        ("fFijaBase", Situacion(unidades=2, hijos=2, familiaNumerosa=True)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=False)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosaEspecial=True)),
        ("fFijaBase", Situacion(unidades=4, hijos=4, familiaNumerosa=True)),  # topado en 1.150 €
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=5000)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=4999)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, gradoDiscapacidad=64)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, gradoDiscapacidad=65)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=4999, gradoDiscapacidad=65)),
        ("fFijaBase", Situacion(unidades=4, hijos=4, familiaNumerosa=True, habitantesMunicipio=4999, gradoDiscapacidad=65)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, compartida=True)),
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, cotitulares=3)),  # 1000 / 3 = 333,33 €
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=4999, cotitulares=3)),
        ("fFijaBase", Situacion(unidades=4, hijos=4, familiaNumerosa=True, cotitulares=3)),  # 1150 / 3 = 383,33 €
        ("fFijaBase", Situacion(unidades=3, hijos=3, familiaNumerosa=True, requisitos=False)),

        # --- fEscala (22 casos) ---
        ("fEscala", Situacion(gasto=2333_33, baseImponible=14999_99)),
        ("fEscala", Situacion(gasto=2333_33, baseImponible=15000_00)),  # exclusivo → pasa al 20 %
        ("fEscala", Situacion(gasto=2333_33, baseImponible=15000_01)),
        ("fEscala", Situacion(gasto=2333_33, baseImponible=24999_99)),
        ("fEscala", Situacion(gasto=2333_33, baseImponible=25000_00)),  # inclusivo → sigue en 20 %
        ("fEscala", Situacion(gasto=2333_33, baseImponible=25000_01)),  # pasa al 10 %
        ("fEscala", Situacion(gasto=5000_01, baseImponible=14000_00)),  # base máxima + tope 900 €
        # Límite estricto (< 33.000) con porcentaje_si_supera = 50 %
        ("fEscala", Situacion(gasto=3333_33, baseImponible=32999_99)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=33000_00)),  # supera por ser estricto → 50 %
        ("fEscala", Situacion(gasto=3333_33, baseImponible=33000_01)),
        ("fEscala", Situacion(gasto=3333_33, conjunta=True, baseImponible=52799_99)),
        ("fEscala", Situacion(gasto=3333_33, conjunta=True, baseImponible=52800_00)),
        # Incremento de límite +20 % (39.600) para familia numerosa / monoparental y +30 % (42.900) para especial
        ("fEscala", Situacion(gasto=3333_33, baseImponible=39599_99, familiaNumerosa=True)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=39600_00, familiaNumerosa=True)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=39599_99, monoparental=True)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=42899_99, familiaNumerosa=True, familiaNumerosaEspecial=True)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=42900_00, familiaNumerosa=True, familiaNumerosaEspecial=True)),
        # Conjunta con incremento de límite (+20 % de 52.800 = 63.360)
        ("fEscala", Situacion(gasto=3333_33, conjunta=True, baseImponible=63359_99, monoparental=True)),
        ("fEscala", Situacion(gasto=3333_33, conjunta=True, baseImponible=63360_00, monoparental=True)),
        # Prorrateo sobre el 50 % reducido con 2 y 3 cotitulares (céntimos impares)
        ("fEscala", Situacion(gasto=3333_33, baseImponible=40000_00, compartida=True)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=40000_00, cotitulares=3)),
        ("fEscala", Situacion(gasto=3333_33, baseImponible=40000_00, requisitos=False)),

        # --- fTramoInclusivo (9 casos) ---
        ("fTramoInclusivo", Situacion(baseImponible=22000_00, edad=35)),  # bajo el mínimo
        ("fTramoInclusivo", Situacion(baseImponible=22000_01, edad=35)),  # justo en el mínimo incluido
        ("fTramoInclusivo", Situacion(baseImponible=31000_00, edad=35)),  # justo en el máximo incluido
        ("fTramoInclusivo", Situacion(baseImponible=31000_01, edad=35)),  # +1 céntimo sobre máximo
        ("fTramoInclusivo", Situacion(baseImponible=25000_00, edad=36)),  # fuera de edad (< 36)
        ("fTramoInclusivo", Situacion(baseImponible=25000_00, edad=0)),
        ("fTramoInclusivo", Situacion(baseImponible=25000_00, edad=35, unidades=2)),
        ("fTramoInclusivo", Situacion(baseImponible=25000_00, edad=35, compartida=True)),  # seProrratea=false
        ("fTramoInclusivo", Situacion(baseImponible=25000_00, edad=35, cotitulares=3)),    # seProrratea=false

        # --- fTramoEstricto (9 casos) ---
        ("fTramoEstricto", Situacion(baseImponible=10000_00, edad=35)),  # excluido en el mínimo
        ("fTramoEstricto", Situacion(baseImponible=10000_01, edad=35)),  # +1 céntimo sobre mínimo
        ("fTramoEstricto", Situacion(baseImponible=21999_99, edad=35)),  # -1 céntimo bajo máximo
        ("fTramoEstricto", Situacion(baseImponible=22000_00, edad=35)),  # excluido en el máximo
        ("fTramoEstricto", Situacion(baseImponible=15000_00, edad=36)),  # fuera de edad (≤ 35)
        ("fTramoEstricto", Situacion(baseImponible=15000_00, edad=35, compartida=True)),   # 333,33 / 2 = 166,66
        ("fTramoEstricto", Situacion(baseImponible=15000_00, edad=35, cotitulares=2)),     # 333,33 / 2 = 166,66
        ("fTramoEstricto", Situacion(baseImponible=15000_00, edad=35, cotitulares=3)),     # 333,33 / 3 = 111,11
        ("fTramoEstricto", Situacion(baseImponible=15000_00, edad=35, unidades=2, cotitulares=3)),

        # --- fTipoMedio (6 casos) ---
        ("fTipoMedio", Situacion(gasto=1234_57, tipoMedioPB=1733)),
        ("fTipoMedio", Situacion(gasto=1234_57, tipoMedioPB=1733, compartida=True)),
        ("fTipoMedio", Situacion(gasto=1234_57, tipoMedioPB=1733, cotitulares=3)),
        ("fTipoMedio", Situacion(gasto=5000_00, tipoMedioPB=2500)),  # topado en 450,01 € y / 3
        ("fTipoMedio", Situacion(gasto=5000_00, tipoMedioPB=2500, compartida=True)),
        ("fTipoMedio", Situacion(gasto=5000_00, tipoMedioPB=2500, cotitulares=3)),
    ]

    # --- Criterios en ambos valores (true y false) (8 casos) ---
    crit_true = Ficha(
        tipo="fija", importeBase=250_00, porUnidad=250_00, tope=None, prorratea=True,
        condiciones=[[Condicion("familia_numerosa", "desde", 1)], [Condicion("hijos", "mayor_que", 2)]],
        incrementos=[([Condicion("habitantes_municipio", "menor_que", 5000)], 12000)],
    )
    crit_false = Ficha(
        tipo="fija", importeBase=None, porUnidad=250_00, tope=None, prorratea=True,
        condiciones=[[Condicion("familia_numerosa", "desde", 1)], [Condicion("hijos", "mayor_que", 2)]],
        incrementos=[],
    )
    criterios_casos = [
        ("fCriterio", crit_true, crit_false, [
            Situacion(unidades=3, hijos=3, familiaNumerosa=True),
            Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=3000),
            Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=3000, compartida=True),
            Situacion(unidades=3, hijos=3, familiaNumerosa=True, habitantesMunicipio=3000, cotitulares=3),
        ])
    ]

    # --- mejorDe (4 casos) ---
    mejor_casos = [
        ("mejorPorcentualOFija", ["fPorcentual", "fFijaBase"],
         Situacion(gasto=2000_00, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, unidades=3, hijos=3, familiaNumerosa=False)),
        ("mejorPorcentualOFija", ["fPorcentual", "fFijaBase"],
         Situacion(gasto=2000_00, baseImponible=20000_00, cuotaIntegraAutonomica=5000_00, unidades=3, hijos=3, familiaNumerosa=True)),
        ("mejorPorcentualOFija", ["fPorcentual", "fFijaBase"],
         Situacion(gasto=2000_00, baseImponible=35000_00, cuotaIntegraAutonomica=5000_00, unidades=3, hijos=3, familiaNumerosa=True, cotitulares=3)),
        ("mejorPorcentualOFija", ["fPorcentual", "fFijaBase"],
         Situacion(gasto=2000_00, baseImponible=35000_00, cuotaIntegraAutonomica=5000_00, unidades=1, hijos=1, familiaNumerosa=False)),
    ]

    return fichas, casos, criterios_casos, mejor_casos


def generar_texto() -> tuple[str, int]:
    fichas, casos, criterios_casos, mejor_casos = bateria()
    n_checks = 0
    lineas = [
        "import LeyEspanola.Territorial.FichaDeduccion",
        "",
        "/-!",
        "# Test diferencial automático Python ↔ Lean sobre `FichaDeduccion`",
        "",
        "Módulo generado de forma determinista por `pipeline/test_diferencial.py`.",
        "Cada igualdad se calcula en el espejo Python (`pipeline/modelo.py`) y la demuestra",
        "el kernel de Lean con `by decide`. Si Python y Lean divergen en redondeo/truncado,",
        "orden de operaciones, desigualdades estrictas o prorrateos, la compilación falla.",
        "-/",
        "",
        "namespace LeyEspanola.Pruebas.DiferencialFichaDeduccion",
        "",
        "open LeyEspanola.IRPF",
        "open LeyEspanola.Territorial.FichaDeduccion",
        "open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)",
        "",
        "/-- Criterio de prueba para comprobar el test diferencial en sus dos valores. -/",
        "structure CriteriosDiferencial where",
        "  /-- `true` = incluye importe base e incremento; `false` = solo importe por unidad. -/",
        "  lecturaCompleta : Bool := true",
        "  deriving Repr, DecidableEq",
        "",
    ]

    for nombre, f in fichas.items():
        lineas.append(f"private def {nombre} : Ficha :=\n  {lean_ficha(f)}\n")

    for nombre, f_true, f_false, _ in criterios_casos:
        lineas.append(
            f"private def {nombre} (c : CriteriosDiferencial := {{}}) : Ficha :=\n"
            f"  match c.lecturaCompleta with\n"
            f"  | true =>\n    {lean_ficha(f_true).replace(chr(10), chr(10) + '  ')}\n"
            f"  | false =>\n    {lean_ficha(f_false).replace(chr(10), chr(10) + '  ')}\n"
        )

    lineas.append("/-! ## Batería diferencial: importe y derecho (Python vs Lean) -/\n")
    for nombre, s in casos:
        f = fichas[nombre]
        imp = f.importe(s)
        der = "true" if f.tiene_derecho(s) else "false"
        sit = lean_situacion(s)
        lineas.append(f"example : {nombre}.importe {sit} = {lean_cent_val(imp)} := by decide")
        lineas.append(f"example : {nombre}.tieneDerecho {sit} = {der} := by decide")
        n_checks += 2

    lineas.append("\n/-! ## Batería diferencial: `Criterios` en ambos valores -/\n")
    for nombre, f_true, f_false, sits in criterios_casos:
        for s in sits:
            sit = lean_situacion(s)
            lineas.append(
                f"example : ({nombre} {{ lecturaCompleta := true }}).importe {sit} = "
                f"{lean_cent_val(f_true.importe(s))} := by decide"
            )
            lineas.append(
                f"example : ({nombre} {{ lecturaCompleta := false }}).importe {sit} = "
                f"{lean_cent_val(f_false.importe(s))} := by decide"
            )
            n_checks += 2

    lineas.append("\n/-! ## Batería diferencial: `mejorDe` entre variantes excluyentes -/\n")
    for _, nombres, s in mejor_casos:
        sit = lean_situacion(s)
        esp = max(fichas[n].importe(s) for n in nombres)
        lista = ", ".join(nombres)
        lineas.append(f"example : mejorDe [{lista}] {sit} = {lean_cent_val(esp)} := by decide")
        n_checks += 1

    lineas.append("\nend LeyEspanola.Pruebas.DiferencialFichaDeduccion\n")
    return "\n".join(lineas), n_checks


def main() -> int:
    ap = argparse.ArgumentParser(description="Test diferencial determinista Python ↔ Lean")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--generar", action="store_true", help="Escribe el módulo Lean diferencial")
    g.add_argument("--check", action="store_true", help="Comprueba que el módulo Lean coincide con Python")
    g.add_argument("--verificar", action="store_true", help="Comprueba coincidencia y ejecuta Lean")
    a = ap.parse_args()

    contenido, n_checks = generar_texto()
    if a.generar or (not a.check and not a.verificar):
        DESTINO.parent.mkdir(parents=True, exist_ok=True)
        DESTINO.write_text(contenido, encoding="utf-8")
        print(f"{DESTINO.relative_to(RAIZ)}: {n_checks} aserciones diferenciales escritas")
        if not a.verificar:
            return 0
    if a.check or a.verificar:
        if not DESTINO.exists():
            print(f"ERROR: falta {DESTINO.relative_to(RAIZ)}; ejecuta --generar", file=sys.stderr)
            return 1
        actual = DESTINO.read_text(encoding="utf-8")
        if actual != contenido:
            print(
                f"ERROR: {DESTINO.relative_to(RAIZ)} está desactualizado respecto a pipeline/modelo.py; "
                "ejecuta `python3 pipeline/test_diferencial.py --generar`",
                file=sys.stderr,
            )
            return 1
        print(f"diferencial Python↔Lean al día ({n_checks} aserciones)")
    if a.verificar:
        r = subprocess.run(["lake", "build", "LeyEspanola.Pruebas.DiferencialFichaDeduccion"],
                           cwd=RAIZ, capture_output=True, text=True)
        if r.returncode != 0:
            print(r.stdout, file=sys.stderr)
            print(r.stderr, file=sys.stderr)
            return r.returncode
        print(f"kernel Lean verificado: {n_checks}/{n_checks} aserciones diferenciales idénticas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
