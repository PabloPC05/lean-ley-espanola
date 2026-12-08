#!/usr/bin/env bash
# Baja una norma de legalize-es a fuentes/<ámbito>/<fichero>: del primer segmento de la ruta de
# origen sale el ámbito y del nombre, el fichero, de modo que se pierden los directorios
# intermedios (es/BOE-A-1978-31229.md → fuentes/es/BOE-A-1978-31229.md).
# Uso: scripts/traer_norma.sh es/BOE-A-1978-31229.md [commit]
set -euo pipefail
if [ $# -lt 1 ]; then
  echo "Uso: $0 <ruta en legalize-es, p. ej. es/BOE-A-1978-31229.md> [commit]" >&2
  exit 2
fi
ruta="$1"; commit="${2:-$(gh api repos/legalize-dev/legalize-es/commits/main --jq .sha)}"
ambito="${ruta%%/*}"; fichero="$(basename "$ruta")"
dest="$(dirname "$0")/../fuentes/$ambito/$fichero"
mkdir -p "$(dirname "$dest")"
# Descarga a un temporal y mueve al final: si falla la descarga, el destino no queda a medias.
tmp="$(mktemp "$dest.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
curl -sfL "https://raw.githubusercontent.com/legalize-dev/legalize-es/$commit/$ruta" -o "$tmp"
mv "$tmp" "$dest"
trap - EXIT
echo "$dest ← legalize-es@$commit"
