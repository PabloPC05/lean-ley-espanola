#!/usr/bin/env bash
# Comprobación completa: compila, busca atajos prohibidos, mide la cobertura y detecta
# apartados reformados desde que se formalizaron (manifiesto de huellas).
# Uso: scripts/comprobar.sh [módulo de lake, p. ej. LeyEspanola.CE.TituloIII] [--rango 66-80]
set -uo pipefail
cd "$(dirname "$0")/.."
modulo="${1:-LeyEspanola}"; shift || true
fallo=0
echo "== lake build $modulo"
lake build "$modulo" 2>&1 | grep -vE '^(✔|info:|⣿)' ; [ "${PIPESTATUS[0]}" -eq 0 ] || fallo=1
echo "== Atajos prohibidos (sorry, admit, axiom, native_decide, implemented_by, unsafe)"
if grep -rnE '\bsorry\b|\badmit\b|^\s*(private\s+)?axiom\b|native_decide|implemented_by|\bunsafe\b' LeyEspanola --include=*.lean; then
  fallo=1
else
  echo "ninguno"
fi
echo "== Cobertura"
python3 -I scripts/norma.py cobertura --faltan "$@" || fallo=1
echo "== Registro de remisiones externas (fuentes/remisiones/CE.tsv contra el texto)"
python3 -I scripts/remisiones.py lean >/dev/null && git diff --quiet -- LeyEspanola/CE/Remisiones.lean 2>/dev/null \
  && echo "coherente" || { echo "el registro no casa con el texto o CE/Remisiones.lean no está regenerado"; fallo=1; }
echo "== Desfase entre fuentes/ y el manifiesto de huellas (reformas sin revisar)"
python3 -I scripts/norma.py desfase || fallo=1
[ $fallo -eq 0 ] && echo "OK" || { echo "HAY ERRORES"; exit 1; }
