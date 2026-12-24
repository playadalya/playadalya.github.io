#!/usr/bin/env bash
# Oyunu kapatır (true) ya da açar (false). Yalnızca "Oyunu kapat" ve "Oyunu aç" iş akışlarının içinde çalışır.
set -euo pipefail
kapali="$1"
SUNUCU="https://uxfdzfeqasedeudfixor.supabase.co/functions/v1/oyun2?forceFunctionRegion=eu-central-1"

for deneme in 1 2 3 4 5; do
  belge="$(curl -fsS --max-time 20 -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=adalya-anahtar" | jq -r .value)" || belge=""
  if [ -n "$belge" ]; then
    echo "::add-mask::$belge"
    yanit="$(jq -n --arg jeton "$belge" --argjson kapali "$kapali" '{op: "anahtar", jeton: $jeton, kapali: $kapali}' | curl -sS --max-time 30 -H 'content-type: application/json' --data-binary @- "$SUNUCU")" || yanit=""
    if [ "$(jq -r '.kapali' <<<"$yanit" 2>/dev/null)" = "$kapali" ]; then
      if [ "$kapali" = true ]; then ileti="Oyun KAPANDI. Girenler \"Oyun şu an kapalı\" yazısını görür, oyunlar olduğu gibi bekler."; else ileti="Oyun AÇILDI. Herkes kaldığı yerden devam edebilir."; fi
      echo "$ileti"; echo "## $ileti" >> "$GITHUB_STEP_SUMMARY"; exit 0
    fi
    echo "Olmadı ($deneme): ${yanit:-sunucudan yanıt yok}" >&2
  fi
  sleep $((deneme * 5))
done
echo "## Olmadı, oyunun durumu değişmedi. Bir dakika sonra yeniden basın." >> "$GITHUB_STEP_SUMMARY"
exit 1
