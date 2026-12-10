#!/usr/bin/env bash
# Genera la landing y el explorador web y los copia al portfolio (Astro en Vercel) como salidas
# del post /es/projects/lean-ley-espanola:
#   - /lean-ley-espanola/            (landing con estado actual y roadmap)
#   - /lean-ley-espanola/explorador/ (explorador interactivo de la Constitución)
#
# Uso: scripts/publicar_en_portfolio.sh <ruta-al-portfolio>
set -euo pipefail
destino_raiz="${1:?uso: $0 <ruta-al-portfolio>}"
[ -d "$destino_raiz/public" ] || { echo "Error: $destino_raiz no parece el portfolio (falta public/)" >&2; exit 1; }
raiz="$(cd "$(dirname "$0")/.." && pwd)"

python3 "$raiz/scripts/landing.py"
python3 "$raiz/scripts/web.py"

destino_base="$destino_raiz/public/lean-ley-espanola"
destino_explorador="$destino_base/explorador"
rm -rf "$destino_base"
mkdir -p "$destino_explorador"
cp -r "$raiz/landing/." "$destino_base/"
cp -r "$raiz/web/." "$destino_explorador/"

echo "Landing copiada a $destino_base"
echo "Explorador copiado a $destino_explorador"
