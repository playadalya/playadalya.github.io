#!/usr/bin/env bash
# Oyunun testlerden geçip yayınlanmış son sürümünü kaynak yayından alır ve bu deponun köküne koyar.
# Kaynak yayına yeni bir dosya eklenirse (yayin.yml içindeki "cp" satırı) adı buraya da yazılmalıdır.
set -euo pipefail
KAYNAK="https://mefecoskun0602-svg.github.io/ada-imparatorluklari"
DOSYALAR=(index.html manifest.webmanifest simge-32.png simge-180.png simge-192.png simge-512.png)

kok="$(cd "$(dirname "$0")/.." && pwd)"
gecici="$(mktemp -d)"
trap 'rm -rf "$gecici"' EXIT

for d in "${DOSYALAR[@]}"; do
  curl -fsS --retry 5 --retry-all-errors --max-time 60 -o "$gecici/$d" "$KAYNAK/$d"
done

# Yarım inen ya da bozuk bir sayfa çalışan oyunun yerine geçmesin
tail -c 20 "$gecici/index.html" | grep -q '</html>' || { echo "index.html eksik indi" >&2; exit 1; }
[ "$(stat -c %s "$gecici/index.html")" -gt 50000 ] || { echo "index.html beklenenden küçük" >&2; exit 1; }

for d in "${DOSYALAR[@]}"; do cp "$gecici/$d" "$kok/$d"; done
