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

Bu repo özel (private) kalmalı. Site olduğu gibi kopyalandığı için içindeki olası zararlı kodlar da kopyalanmıştır;
temizlenmeden yayınlanmamalıdır (rapordaki "Dikkat" bölümüne bakın).
