#!/usr/bin/env bash
# Yeni sürüm yerine konurken oyunu kısa süre durdurur (basla), sayfa gerçekten yenilenene kadar bekler (bekle) ve oyunu geri açar (bitir). Yalnızca site deposundaki "Yeni sürüm" iş akışının içinde çalışır.
# Mola en çok iki dakika sürer: bitir hiç çalışmasa da oyun kendiliğinden açılır.
set -uo pipefail
SUNUCU="${SUNUCU:-https://uxfdzfeqasedeudfixor.supabase.co/functions/v1/oyun2?forceFunctionRegion=eu-central-1}"

surumu() { grep -o 'name="surum" content="[0-9a-f]\{8\}"' | grep -o '[0-9a-f]\{8\}' | head -n 1; }
yayindaki() { curl -fsS --max-time 15 -H 'cache-control: no-cache' "$SITE" | surumu; }
yolla() { # $1: isteğin geri kalanı (JSON). GitHub'ın imzaladığı kısa ömürlü belgeyle gider, saklanan bir şifre yoktur
  local belge yanit deneme
  for deneme in 1 2 3; do
    belge="$(curl -fsS --max-time 20 -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=adalya-guncelleme" | jq -r .value)" || belge=""
    if [ -n "$belge" ]; then
      echo "::add-mask::$belge"
      yanit="$(jq -n --arg jeton "$belge" --argjson ek "$1" '{op: "guncelleme", jeton: $jeton} + $ek' | curl -sS --max-time 30 -H 'content-type: application/json' --data-binary @- "$SUNUCU")" || yanit=""
      if jq -e 'has("mola")' <<<"$yanit" >/dev/null 2>&1; then echo "Sunucu: $yanit"; return 0; fi
      echo "Olmadı ($deneme): ${yanit:-sunucudan yanıt yok}" >&2
    fi
    sleep $((deneme * 2))
  done
  return 1
}

yeni="$(surumu < index.html)"
case "$1" in
  basla)
    # Sayfa çoktan yeniyse ya da oyunun sürümü değişmediyse oyuncuları durdurmaya gerek yok
    if [ -n "$yeni" ] && [ "$(yayindaki)" = "$yeni" ]; then echo "Yayındaki sürüm zaten $yeni, mola verilmedi."; exit 0; fi
    if yolla '{"basla": true}'; then echo "Oyun güncelleme için durdu."; else echo "::warning::Oyun durdurulamadı, yayın molasız sürüyor."; fi ;;
  bekle)
    for _ in $(seq "${DENEME:-120}"); do [ "$(yayindaki)" = "$yeni" ] && { echo "Yeni sürüm yayında: $yeni."; exit 0; }; sleep "${ARA:-5}"; done
    echo "::error::Yeni sürüm ($yeni) on dakikada yayına çıkmadı. Oyun eski sürümle sürüyor."; exit 1 ;;
  bitir)
    # Sunucuya yayında gerçekten ne varsa o söylenir: olmayan bir sürüm söylenirse oyuncuların sayfası boşuna yenilenir
    sayfa="$(yayindaki)"
    if yolla "$(jq -n --arg s "$sayfa" '{basla: false, sayfa: $s}')"; then echo "Oyun açık, yayındaki sürüm: ${sayfa:-bilinmiyor}."; else echo "::warning::Sunucuya ulaşılamadı. Mola süresi dolunca oyun kendiliğinden açılır."; fi ;;
esac
exit 0
