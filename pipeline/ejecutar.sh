#!/usr/bin/env bash
# El pipeline de fichas de principio a fin para una norma de pipeline/normas.py.
#
#   pipeline/ejecutar.sh balears            todos los artículos de la norma
#   pipeline/ejecutar.sh balears 4bis 6ter  solo esos (los demás se quedan como estaban)
#   pipeline/ejecutar.sh --sin-llm galicia  regeneración determinista sin llamar a ningún modelo
#
# Sale con error si el Lean no compila, si el test diferencial Python↔Lean diverge o si alguna
# página de la AEAT queda sin emparejar. La revisión humana está en
# pipeline/informes/<norma>-revision.md.
set -euo pipefail
cd "$(dirname "$0")/.."

sin_llm=0
if [ "${1:-}" = "--sin-llm" ]; then
  sin_llm=1
  shift
fi

norma="$1"; shift

# Candado global del worktree: impide que dos agentes ejecuten el pipeline a la vez.
# Es global y no por norma porque todas las normas comparten pipeline/cache (que además es el
# --workdir de vibe), el test diferencial (LeyEspanola/Pruebas/DiferencialFichaDeduccion.lean)
# y los artefactos de lake build. El fichero vive en el .git de este worktree, fuera de git.
if ! command -v flock >/dev/null 2>&1; then
  echo "No se encuentra flock (util-linux); no se puede impedir una ejecución simultánea. Abortando." >&2
  exit 69
fi
LOCK="$(git rev-parse --absolute-git-dir)/pipeline-ejecutar.lock"
exec 9>"$LOCK"
if ! flock -n 9; then
  echo "Ya hay una ejecución del pipeline en curso (lock: $LOCK). Abortando." >&2
  exit 75
fi
modulo=$(python3 -c "import sys; sys.path.insert(0, 'pipeline'); from normas import NORMAS; print(NORMAS['$norma']['modulo'])")

echo "== 0. test diferencial Python↔Lean"
python3 pipeline/test_diferencial.py --check

if [ -f "fuentes/contraste/aeat-irpf-2025-$norma.md" ]; then
  echo "== 0 bis. cobertura N-a-M del Manual de la AEAT"
  python3 pipeline/aeat.py --comprobar "$norma"
fi

if [ "$sin_llm" -eq 1 ]; then
  echo "== regeneración determinista sin LLM"
  python3 pipeline/regenerar.py --compilar "$norma"
  exit 0
fi

echo "== 1-4. extraer, validar, tests ciegos, árbitro, contraste AEAT y control 2º modelo"
python3 pipeline/ciclo.py "$norma" "$@"
echo "== validación determinista final"
python3 pipeline/validar.py "$norma"
echo "== generar Lean"
python3 pipeline/generar.py "$norma"
echo "== mutación"
python3 pipeline/mutar.py "$norma" | head -1
echo "== compilar (diferencial + módulos afectados)"
lake build LeyEspanola.Territorial.FichaDeduccion \
  LeyEspanola.Pruebas.DiferencialFichaDeduccion \
  "LeyEspanola.Territorial.Fichas.$modulo" 2>&1 | tail -5
lake env lean "LeyEspanola/Pruebas/Fichas/$modulo.lean"
echo "== atajos prohibidos"
if grep -nwE 'sorry|admit|axiom|native_decide|implemented_by|unsafe' \
     "LeyEspanola/Territorial/Fichas/$modulo.lean" "LeyEspanola/Pruebas/Fichas/$modulo.lean" \
     | grep -v '^\S*:[0-9]*:\*' ; then
  echo "ERROR: atajo prohibido"; exit 1
fi
echo "== cola de revisión"
python3 pipeline/informe.py "$norma"
