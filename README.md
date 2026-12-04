# retina-gm-statik

retina-gm.com sitesinin statik kopyası (HTML, CSS, JS, görseller, dokümanlar).

- `site/`: sitenin kopyası. Dosyalar sunucudan geldiği gibi, bayt bayt aynı kaydedilir. PHP ve WordPress paneli yoktur.
- `report/rapor.md`: son indirmenin raporu (eksikler, dış kaynaklar, şüpheli kod belirtileri).
- `report/manifest.json`: her dosyanın boyutu ve SHA-256 değeri.
- `scripts/mirror.py`: indirme scripti (Python, ek paket gerektirmez).
- `.github/workflows/mirror.yml`: Actions sekmesinde **Siteyi kopyala** → **Run workflow** ile yeniden indirir.

## Veridyen / cPanel'e kurulum

- `.cpanel.yml`: cPanel > Git Version Control > **Deploy HEAD Commit** ile `site/` klasörünü `/home/retinagm/public_html/` altına kopyalar. cPanel kullanıcı adı `retinagm` değilse `DEPLOYPATH` satırını değiştir.
- `deploy/htaccess`: `public_html/.htaccess` olarak kopyalanır. `www` adresini `retina-gm.com`a, `http` adresini `https`e yönlendirir ve 404 sayfasını ayarlar.
- `main` dalına zorla gönderim (force push) yapma: cPanel "Update from Remote" yalnızca ileri sarmayı (fast-forward) kabul eder.
- `scripts/verify_live.py` ve `.github/workflows/canli-kontrol.yml`: Actions sekmesinde **Canlı kontrol** → **Run workflow**. IP alanına yeni sunucunun IP adresini yazarsan DNS değişmeden o sunucudaki site, repodaki kopyayla bayt bayt karşılaştırılır; boş bırakırsan DNS'in gösterdiği sunucu denenir. Sonuç, çalıştırmanın **Summary** sayfasında görünür.
- `.github/workflows/virus-taramasi.yml` ve `scripts/virus_tarama.py`: Actions sekmesinde **Virüs taraması** → **Run workflow**. `site/` klasörünü ClamAV (güncel imzalarla) ve kendi zararlı kod/spam tarayıcısıyla tarar, WordPress çekirdek/eklenti dosyalarını wordpress.org resmi sağlama toplamlarıyla karşılaştırır, canlı sitede web shell/yedek dosyası yollarını yoklar, sayfalarda geçen Google Tag Manager kapsayıcısını Google'dan indirip içindeki özel HTML/JS etiketlerine bakar. Yalnızca okur; rapor `tarama-raporlari` dalındaki `raporlar/` klasörüne ve çalıştırmanın **Summary** sayfasına yazılır.

## Temizlik (2026-12-04) ve geri dönüş

- Virüs taramasında bulunan, siteye sonradan enjekte edilmiş içerik temizlendi: 6 sayfadaki gizli "tez yazdırma" bağlantılı cümleler çıkarıldı (`hakkimizda`, `katarakt-2`, `goz-ici-lensi`, `gozluk-muayenesi-ve-refraksiyon-kusuru`, `hastaliklar/allerjik-goz-rahatsizliklari`, `hastaliklar/yasa-bagli-makula-hastaligi`) ve kumar/kazino başlıklı 57 spam/boş arşiv sayfası (`category/` ve `tag/` altında) silindi. Başka hiçbir dosyaya dokunulmadı.
- `deploy/silinecekler.txt` ve `deploy/temizle.sh`: `cp -a` sunucuda eski dosyaları silmediği için `.cpanel.yml`'in son görevi bu sayfaları yayın klasöründen de siler. `scripts/verify_live.py` ("Canlı kontrol") bunların artık 404 verdiğini de denetler.
- `report/rapor.md` ve `report/ozet.json` ilk indirmenin (temizlik öncesi) raporudur; güncel dosya listesi `report/manifest.json`'dır.
- **Geri dönüş:** temizlikten önceki, sunucuyla bayt bayt aynı olduğu doğrulanmış hâl `yedek-2026-12-04` dalındadır. cPanel > Git Version Control > **Manage**'de önce **Update from Remote**, sonra **Checked-Out Branch** olarak `yedek-2026-12-04`'ü seç, **Deploy HEAD Commit**'e bas; eski sayfalar tekrar kopyalanır. Sonra istenirse yine `main` dalına dönülür.

Bu repo özel (private) kalmalı. Site olduğu gibi kopyalandığı için içindeki olası zararlı kodlar da kopyalanmıştır;
temizlenmeden yayınlanmamalıdır (rapordaki "Dikkat" bölümüne bakın).
