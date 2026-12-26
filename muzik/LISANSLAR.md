# Müzik ve doğa sesleri

| Dosya | Ne zaman çalar | Kaynak |
|---|---|---|
| `menu.mp3` | Menü, lobi | Bas gaza |
| `savas.mp3` | Oyuncu savaşırken ya da bir bayrak kuşatmasına karışmışken | Gergin (savaş) |
| `gece.mp3` | Gece turları | Akdeniz (gece) |
| `marti.mp3` | Kıyı ekrandayken, rastgele aralıklarla | Gerçek kayıtlar |
| `gerilim.mp3` | Kendi bayrağı kuşatma altındayken | `araclar/sesler/tarifmuzik.py` |
| `son.mp3` | Oyun bitince, kupa sesinden sonra | `araclar/sesler/tarifmuzik.py` |
| `ada.mp3`, `kent.mp3` | Huzurlu turlar, yalnız Ayarlar'dan açılırsa | `araclar/sesler/tarifmuzik.py` |

Oyunun öteki sesleri, deniz ve hava dahil, `ses/` klasöründedir (`ses/LISANSLAR.md`).

## Lisanslar

- **`gerilim`, `son`, `ada`, `kent`:** ezgi ve düzenleme bu oyun için yazıldı; çalgılar VSCO 2 CE ve VCSL kayıtları, CC0 1.0 (`ses/LISANSLAR.md`). Aşağıdakiler öteki dosyalar içindir.
- **Ezgiler, akorlar, düzenlemeler, synth sesleri, yankı ve kıyı dalgası:** bu oyun için yazıldı, `araclar/muzik/` içinde hesaplanıyor. Hazır parça ya da döngü kullanılmadı.
- **Martı, su, el çırpma, kalabalık ve tef kayıtları:** npm paketi `game-sound-effects` 0.2.6, `public/sounds` içinde `opengameart` (`seagull-1, 3, 4`, `ocean_wave-1…4`, `clap-1…3`, `crowd-1`) ve `freesound` (`tambourine-1`). Paketin lisans dosyasına göre bu sesler CC0 1.0 (kamu malı); asıl kaynakları OpenGameArt ve Freesound (FSD50K).
- **Davul örnekleri:** Sonic Pi örnek paketi, CC0 1.0. Ubuntu paketi `sonic-pi-samples` 3.2.2.
- **Bölüm geçişindeki darbe ve yükselen sesler:** npm paketi `@fastmotion/sfx` (SFX Kit by Wyzowl), ses dosyaları CC0 1.0.
- **Akustik çalgılar:** MuseScore General SoundFont, MIT (bazı parçaları CC0). Telif: S. Christian Collins, Michael Cowgill, Frank Wen ve katkıcılar. Ubuntu paketi `musescore-general-soundfont` 0.2.1.

## Yeniden üretmek

1. `apt install ffmpeg fluidsynth musescore-general-soundfont`. Örnekleri bir klasöre açın ve yolunu `MUZIK_KAYNAK` ile verin: `apt/sp` (`sonic-pi-samples` paketi), `npm/s2` (`@fastmotion/sfx` arşivi), `npm/gse/x` (`game-sound-effects` arşivi).
2. `pip install "numpy<2.4" scipy numba pyloudnorm mido soundfile`
3. `araclar/muzik` içinde `python uret.py gergin-savas bas-gaza akdeniz-gece`, `python doga.py`, `python oyuna.py`; sonuç `cikti/oyun/` klasörüne yazılır. Süre ya da martı yerleri değişirse `web/parca.js` de güncellenir.

Dosyaların başında ve sonunda yarım saniyelik sarma payı vardır: döngü 0,5. saniyeden başlar, 0,5 + süre'de biter.
