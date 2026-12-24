// Bağlantı paylaşılınca görünen resmi (onizleme.png, 1200x630) oyunun ana menüsündeki sahneden çeker.
// Ad, logo ya da sahne değişince yeniden çalıştırın: node araclar/onizleme.mjs [oyunun adresi]   (Playwright gerekir)
// Logo ve kale ortadaki 630x630 karenin içinde kalır, çünkü bazı uygulamalar resmi kare kırpar.
import { createRequire } from 'node:module'; import { fileURLToPath } from 'node:url';
const { chromium } = createRequire(import.meta.url)('playwright');

const ADRES = process.argv[2] || 'https://playadalya.github.io/', CIKTI = fileURLToPath(new URL('../onizleme.png', import.meta.url));
const OLCEK = 1.5, SANAT = 3; // bir sanat pikseli 3 ekran pikselidir
const EN = 1200 / OLCEK, BOY = 630 / OLCEK, UST = 151, LOGO = 455;

const tarayici = await chromium.launch();
const sayfa = await tarayici.newPage({ locale: 'tr-TR', viewport: { width: EN, height: 867 }, deviceScaleFactor: OLCEK });
await sayfa.addInitScript(() => localStorage.setItem('ada.ayar', JSON.stringify({ dil: 'tr', dilSecti: 1, hareket: false })));
await sayfa.goto(ADRES); await sayfa.waitForSelector('.menu'); await sayfa.waitForTimeout(800);
await sayfa.evaluate(async ([sanat, ust]) => {
  const logo = document.querySelector('.marka img').cloneNode(); await logo.decode();
  logo.style.cssText = `position:fixed;z-index:9;left:50%;top:${ust}px;width:${logo.naturalWidth * sanat}px;height:auto;transform:translateX(-50%);image-rendering:pixelated`;
  const karart = document.createElement('div'), basamak = Array.from({ length: 24 }, (_, i) => `rgba(6,13,18,${(i / 24 * .62).toFixed(3)}) ${i * sanat}px ${(i + 1) * sanat}px`);
  karart.style.cssText = `position:fixed;z-index:8;inset:${ust - 42}px 0 0;background:linear-gradient(${basamak},rgba(6,13,18,.62) ${24 * sanat}px)`;
  document.querySelector('.orta').remove(); document.querySelector('.perde').remove(); document.body.append(karart, logo);
}, [SANAT / OLCEK, LOGO]);
await sayfa.waitForTimeout(200); await sayfa.screenshot({ path: CIKTI, clip: { x: 0, y: UST, width: EN, height: BOY } });
await tarayici.close(); console.log(CIKTI);
