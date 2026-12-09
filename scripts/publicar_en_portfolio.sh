#!/usr/bin/env bash
# Genera el explorador web y lo copia al portfolio (Astro en Vercel), que lo sirve en
# /lean-ley-espanola/explorador/. Uso: scripts/publicar_en_portfolio.sh <ruta-al-portfolio>
set -euo pipefail
destino_raiz="${1:?uso: $0 <ruta-al-portfolio>}"
[ -d "$destino_raiz/public" ] || { echo "Error: $destino_raiz no parece el portfolio (falta public/)" >&2; exit 1; }
raiz="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$raiz/scripts/web.py"
destino="$destino_raiz/public/lean-ley-espanola/explorador"
rm -rf "$destino"
mkdir -p "$destino"
cp -r "$raiz/web/." "$destino/"
echo "Copiado a $destino"
