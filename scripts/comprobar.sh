#!/usr/bin/env bash
# Comprobación completa: compila, busca atajos prohibidos, comprueba que no queda ningún módulo de
# LeyEspanola/ fuera del cierre de imports (huérfano, y por tanto sin compilar), mide la cobertura,
# valida los registros de remisiones y comprueba que su mapa tipado en Lean está regenerado, comprueba
# que las auditorías están al día, pasa los tests de los scripts, comprueba que no queda ningún
# candidato de error de redacción sin triar y detecta apartados reformados desde que se formalizaron
# (manifiesto de huellas).
#
# Uso: scripts/comprobar.sh [módulo de lake] [--rango 66-80] [--ley LEY]
#
# Sin argumentos comprueba todas las leyes registradas en `scripts/norma.py` (hoy, la Constitución y
# la Ley 35/2006, del IRPF; mañana, las que se añadan a `LEYES`). Con un módulo, solo la ley de ese
# módulo, y con --rango, solo ese tramo de apartados; así se trabaja módulo a módulo sin arrastrar
# la comprobación de las demás. `--ley` fuerza una sola ley.
set -uo pipefail
cd "$(dirname "$0")/.."

modulo=""
rango=""
ley=""
while [ $# -gt 0 ]; do
  case "$1" in
    --rango) rango="${2:-}"; shift 2 ;;
    --ley)   ley="${2:-}";   shift 2 ;;
    -*)      echo "Opción desconocida: $1" >&2; exit 2 ;;
    *)       modulo="$1";    shift ;;
  esac
done
modulo="${modulo:-LeyEspanola}"

# Las leyes salen del registro de `scripts/norma.py` (`leyes --detalle`), no de una lista escrita
# aquí: formalizar una ley nueva solo se toca en el registro. Con `--ley` se fuerza una, y sin él
# `--modulo` dice qué leyes cubre el módulo que se compila; el árbol entero y el vocabulario
# compartido (`LeyEspanola/Nucleo`) cubren todas.
claves=()
modos=()
if [ -n "$ley" ]; then
  criterio=(--ley "$ley")
else
  criterio=(--modulo "$modulo")
fi
while IFS=$'\t' read -r clave _ modo; do
  [ -n "$clave" ] && { claves+=("$clave"); modos+=("${modo:-validar}"); }
done < <(python3 -I scripts/norma.py leyes --detalle "${criterio[@]}")
if [ "${#claves[@]}" -eq 0 ]; then
  echo "Error: scripts/norma.py leyes no devuelve ninguna ley (¿«${ley:-$modulo}»?)" >&2
  exit 2
fi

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

echo "== Módulos huérfanos (fuera del cierre de imports de LeyEspanola.lean, que lake build no compila)"
# `lean_lib "LeyEspanola"` no tiene `globs`: lake solo compila lo que se alcanza por imports desde
# LeyEspanola.lean. Un .lean suelto no se compila nunca, y un arreglo suyo no lo comprueba nadie. Las
# excepciones, si alguna vez hacen falta, van en `EXCEPCIONES` de scripts/huerfanos.py.
python3 -I scripts/huerfanos.py || fallo=1

for i in "${!claves[@]}"; do
  l="${claves[$i]}"
  echo "== [$l] Cobertura"
  uso="${rango:-$(python3 -I scripts/norma.py rango --ley "$l")}"
  if [ -n "$uso" ]; then
    python3 -I scripts/norma.py cobertura --faltan --ley "$l" --rango "$uso" || fallo=1
  else
    python3 -I scripts/norma.py cobertura --faltan --ley "$l" || fallo=1
  fi

  echo "== [$l] Registro de remisiones externas (fuentes/remisiones/$l.tsv contra el texto)"
  if [ "${modos[$i]}" = "lean" ]; then
    # La ley con el registro tipado en Lean: el módulo generado tiene que estar al día.
    python3 -I scripts/remisiones.py lean --check --ley "$l" \
      && echo "coherente" || { echo "el registro no casa con el texto o LeyEspanola/$l/Remisiones.lean no está regenerado"; fallo=1; }
  else
    python3 -I scripts/remisiones.py validar --ley "$l" || fallo=1
  fi

  echo "== [$l] Auditoría sincronizada con los docstrings (auditoria/$l.md)"
  python3 -I scripts/auditoria.py --check --ley "$l" || fallo=1

  echo "== [$l] Desfase entre fuentes/ y el manifiesto de huellas (reformas sin revisar)"
  python3 -I scripts/norma.py desfase --ley "$l" || fallo=1
done

echo "== Errores de redacción (candidatos, veredictos y certificados en Lean)"
# Regenera la lista de sospechosos de las dieciocho normas, comprueba que cada uno tiene veredicto
# en redaccion/hallazgos.tsv y que los módulos de LeyEspanola/Redaccion/ están al día.
python3 -I scripts/redaccion.py candidatos || fallo=1
python3 -I scripts/redaccion.py veredictos || fallo=1
python3 -I scripts/redaccion.py lean --check || fallo=1

echo "== Landing sincronizada con el estado actual (landing/index.html y landing/estado.json)"
python3 -I scripts/landing.py --check || fallo=1

echo "== Tests de los scripts"
python3 -m unittest discover -s scripts/tests -q || fallo=1

[ $fallo -eq 0 ] && echo "OK" || { echo "HAY ERRORES"; exit 1; }
