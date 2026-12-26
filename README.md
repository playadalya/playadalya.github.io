# Adalia

Arkadaşlarınla tarayıcıdan oynanan çok oyunculu ada ve ülke yönetimi strateji oyunu.

Oyna: https://playadalya.github.io/ (adres oyunun eski adı Adalya'dan kalma)

Oyunun sayfası, sesleri ve dilleri bu depoya her yayında derlenmiş olarak konur: `index.html`, `oyun.html`, `manifest.webmanifest`, simgeler, `dil/`, `muzik/`, `ses/`, `sehir/`. Bunları elle değiştirmeyin, bir sonraki yayında üzerine yazılır.

Tüm hakları saklıdır, ayrıntı `LICENSE` içinde.

`onizleme.png`, bağlantı bir sohbet uygulamasında paylaşılınca görünen resimdir. Oyunun kendi menü sahnesinden çekilir; ad, logo ya da sahne değişirse `node araclar/onizleme.mjs` ile yeniden üretin (Playwright gerekir).

## Oyunu kapatma ve açma

- [Oyunu kapat](https://github.com/playadalya/playadalya.github.io/actions/workflows/oyunu-kapat.yml)
- [Oyunu aç](https://github.com/playadalya/playadalya.github.io/actions/workflows/oyunu-ac.yml)

Sayfada "Run workflow" düğmesine, açılan kutuda yeşil "Run workflow" düğmesine basın. Yaklaşık yarım dakika sürer. Düğme yalnızca bu depoya yazma izni olanlara görünür. Hesaplar ve süren oyunlar silinmez.
