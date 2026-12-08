#!/usr/bin/env bash
# Baja una norma de legalize-es a fuentes/<ruta sin el prefijo de 2 letras>.
# Uso: scripts/traer_norma.sh es/bb/BOE-A-1978-31229.md [commit]
set -euo pipefail
ruta="$1"; commit="${2:-$(gh api repos/legalize-dev/legalize-es/commits/main --jq .sha)}"
ambito="${ruta%%/*}"; fichero="$(basename "$ruta")"
dest="$(dirname "$0")/../fuentes/$ambito/$fichero"
mkdir -p "$(dirname "$dest")"
curl -sfL "https://raw.githubusercontent.com/legalize-dev/legalize-es/$commit/$ruta" -o "$dest"
echo "$dest ← legalize-es@$commit"
