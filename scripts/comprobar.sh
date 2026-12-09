#!/usr/bin/env bash
# Comprobación completa: compila, busca atajos prohibidos, mide la cobertura, valida el registro de
# remisiones, comprueba que la auditoría está al día, pasa los tests de los scripts y detecta
# apartados reformados desde que se formalizaron (manifiesto de huellas).
# Uso: scripts/comprobar.sh [módulo de lake, p. ej. LeyEspanola.CE.TituloIII] [--rango 66-80]
set -uo pipefail
cd "$(dirname "$0")/.."
modulo="${1:-LeyEspanola}"; shift || true
fallo=0
registro=$(mktemp)
trap 'rm -f "$registro"' EXIT
echo "== lake build $modulo"
lake build "$modulo" 2>&1 | tee "$registro" | grep -vE '^(✔|info:|⣿)'
[ "${PIPESTATUS[0]}" -eq 0 ] || fallo=1
echo "== Avisos del compilador"
# Solo tumban la comprobación los avisos que delatan un problema real: una declaración probada con
# `sorry` (el grep de atajos ya lo caza, pero el aviso dice en qué línea) y el uso de algo deprecado,
# que romperá al subir de versión de Lean. Las variables sin usar y demás avisos de estilo de la
# formalización se cuentan y se listan, pero no fallan: no dicen nada sobre lo que el código afirma.
avisos=$(grep -c 'warning:' "$registro")
echo "avisos de Lean: ${avisos:-0}"
if [ "${avisos:-0}" -gt 0 ]; then
  grep 'warning:' "$registro" \
    | sed -E -e 's/^.*warning: //' -e 's/^[^ ]*:[0-9]+:[0-9]+: //' \
    | sort | uniq -c | sort -rn | sed -E 's/^ +/  /'
  graves=$(grep 'warning:' "$registro" | grep -E "declaration uses 'sorry'|deprecat")
  if [ -n "$graves" ]; then
    echo "avisos que indican un problema real:"
    echo "$graves"
    fallo=1
  fi
fi
echo "== Atajos prohibidos (sorry, admit, axiom, native_decide, implemented_by, unsafe)"
if grep -rnE '\bsorry\b|\badmit\b|^\s*(private\s+)?axiom\b|native_decide|implemented_by|\bunsafe\b' LeyEspanola LeyEspanola.lean --include='*.lean'; then
  fallo=1
else
  echo "ninguno"
fi
echo "== Cobertura"
python3 -I scripts/norma.py cobertura --faltan "$@" || fallo=1
echo "== Registro de remisiones externas (fuentes/remisiones/CE.tsv contra el texto)"
python3 -I scripts/remisiones.py lean --check \
  && echo "coherente" || { echo "el registro no casa con el texto o CE/Remisiones.lean no está regenerado"; fallo=1; }
echo "== Auditoría sincronizada con los docstrings"
python3 -I scripts/auditoria.py --check || fallo=1
echo "== Tests de los scripts"
python3 -m unittest discover -s scripts/tests -q || fallo=1
echo "== Desfase entre fuentes/ y el manifiesto de huellas (reformas sin revisar)"
python3 -I scripts/norma.py desfase || fallo=1
[ $fallo -eq 0 ] && echo "OK" || { echo "HAY ERRORES"; exit 1; }
