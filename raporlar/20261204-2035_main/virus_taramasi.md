# Virüs ve zararlı kod taraması: mcpasayigit/Retina@main

- Tarih: 2026-12-04 20:35 UTC · süre: 66 sn · tarayıcı sürümü 1.0
- Taranan: 1450 dosya, 370.9 MB · kaynak: dal main, commit 35da3f0
- Alan adı: retina-gm.com · çevrimiçi kontroller: açık
- **Özet: yüksek 0 · orta 0 · düşük 2 · bilgi 2**
- ClamAV: 1447 dosya tarandı, **bulaşık: 0** (ClamAV 1.5.4/28201/Fri Dec  4 06:28:40 2026, 3628216 imza)

Bu rapor otomatik taramadır; her bulgu zararlı demek değildir. Her bulgunun yanında kanıt satırı vardır.

## Düşük (2)

### Yanlış uzantılı görsel (içerik gerçek bir görsel, adı başka uzantıda)
- Kural: `MAGIC` · dosya: 7 · adet: 7
- Kanıt: `içerik: JPEG · ffd8ffe000104a464946000101000001`
- Örnek dosyalar: `wp-content/uploads/2016/08/artwork-01-1.png`, `wp-content/uploads/2016/08/logo-default-1.png`, `wp-content/uploads/2016/08/logo-default-white-1.png`, `wp-content/uploads/2016/08/world-map-1.png`, `wp-content/uploads/2016/09/germany-1.png`, `wp-content/uploads/2016/09/russia-1.png`, `wp-content/uploads/2016/09/spain-1.png`

### Az sayfada (en çok 3) geçen yabancı bağlantılar: 3 alan adı (gözden geçirin)
- Kural: `NADIR_LINK` · dosya: 4 · adet: 5
- Çoğu haber/kaynak göstergesi gibi meşru olabilir; tanımadığınız bir alan adı varsa bakın.
- Kanıt: `goo.gl, suleymankaynak.com, www.anayasa.gov.tr`
- Örnek dosyalar: `iletisim/index.html`, `index.html`, `kadromuz/index.html`, `kisisel-verilerin-korunmasi-ve-islenmesi-politikasi/index.html`

## Bilgi (2)

### Boş dosya
- Kural: `BOS_DOSYA` · dosya: 3 · adet: 3
- Örnek dosyalar: `.nojekyll`, `wp-content/uploads/2019/02/20190206_195330-e1549571938269.jpg`, `wp-content/uploads/2019/02/20190206_195508-e1549571889560.jpg`

### Sayfa sitenin kendi içinde başka adrese yönlendiriyor (meta refresh)
- Kural: `META_REFRESH_IC` · dosya: 1 · adet: 1
- Kanıt: `satır 1: 0; url=/katarakt/`
- Örnek dosyalar: `hastaliklar/katarakt/index.html`

## WordPress dosya bütünlüğü (wordpress.org resmi sağlama toplamlarıyla)

| Bileşen | Sürüm | Karşılaştırılan | Eşleşen | Farklı | Not |
|---|---|---|---|---|---|
| WordPress çekirdeği | 7.0 | 16 | 16 | 0 |  |
| eklenti: formcraft3 | 3.6,7.0 |  |  |  | wordpress.org'da bulunamadı (ticari/özel eklenti): dosyalar yalnızca gizleme taramasından geçti |
| eklenti: fresh-framework | 1.43.0,7.0 |  |  |  | wordpress.org'da bulunamadı (ticari/özel eklenti): dosyalar yalnızca gizleme taramasından geçti |
| eklenti: gtranslate | 3.1.2 | 12 | 12 | 0 |  |
| eklenti: swifty-bar | 1.2.11 | 6 | 6 | 0 |  |
| eklenti: visual-form-builder-pro | 1.9.0,20141015 |  |  |  | wordpress.org'da bulunamadı (ticari/özel eklenti): dosyalar yalnızca gizleme taramasından geçti |
| tema: ark | 7.0 |  |  |  | özel/ticari tema: resmi sağlama listesi yok, yalnızca gizleme taramasından geçti |

Doğrulanan (resmi dosyayla birebir aynı) dosya sayısı: 34

- tanı: çekirdek 7.0: 3951 kayıt, ilk 2: [('xmlrpc.php', 'fb407463c202f1a8ab8783fa5b24ec13'), ('wp-blog-header.php', '5f425a463183f1c6fb79a8bcd113d129')]
- tanı: eklenti gtranslate 3.1.1: anahtarlar ['plugin', 'version', 'source', 'zip', 'files']; 579 dosya; ilk: [('flags/16/af.png', {'md5': 'bccdfa20ace2c67df64db49a74e1eec6', 'sha256': '5f4101d0313343b237457469eafd06598d3cad8ca223ba6be7b5719e22867332'})]
- tanı: eklenti swifty-bar 1.2.11: anahtarlar ['plugin', 'version', 'source', 'zip', 'files']; 26 dosya; ilk: [('LICENSE.txt', {'md5': '39bba7d2cf0ba1036f2a6e2be52fe3f0', 'sha256': 'f9c375a1be4a41f7b70301dd83c91cb89e41567478859b77eef375a52d782505'})]

## Dış sunucular (sitenin kendi alan adı dışında)

**script** (2 alan adı)

- `www.googletagmanager.com`: 103 sayfa (tanınan servis)
- `maps.googleapis.com`: 1 sayfa (tanınan servis)

**iframe** (3 alan adı)

- `www.googletagmanager.com`: 103 sayfa (tanınan servis)
- `www.google.com`: 3 sayfa (tanınan servis)
- `www.youtube.com`: 1 sayfa (tanınan servis)

**stil** (1 alan adı)

- `fonts.googleapis.com`: 103 sayfa (tanınan servis)

**görsel/medya** (1 alan adı)

- `www.suleymankaynak.com`: 1 sayfa

**bağlantı (a href)** (8 alan adı)

- `www.facebook.com`: 28 sayfa (tanınan servis)
- `www.instagram.com`: 28 sayfa (tanınan servis)
- `twitter.com`: 28 sayfa (tanınan servis)
- `www.google.com`: 3 sayfa (tanınan servis)
- `goo.gl`: 2 sayfa
- `youtube.com`: 1 sayfa (tanınan servis)
- `suleymankaynak.com`: 1 sayfa
- `www.anayasa.gov.tr`: 1 sayfa

**JS/CSS/SVG dosyalarında geçen, tanınmayan alan adları** (yorum satırlarındaki lisans/belge adresleri de olabilir)

- `github.com`: 6 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `www.gnu.org`: 2 dosya, ör. `wp-content/plugins/fresh-framework/framework/extern/iconfonts/ff-font-et-line/ff-font-et-line.svg`
- `graphicburger.com`: 2 dosya, ör. `wp-content/plugins/fresh-framework/framework/extern/iconfonts/ff-font-simple-line-icons/ff-font-simple-line-icons.css`
- `www.opensource.org`: 2 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `getbootstrap.com`: 2 dosya, ör. `wp-content/themes/ark/assets/plugins/bootstrap/css/bootstrap.min.css`
- `jqueryvalidation.org`: 2 dosya, ör. `wp-content/themes/ark/assets/plugins/validation/additional-methods.min.js`
- `www.modernizr.com`: 1 dosya, ör. `wp-content/plugins/formcraft3/assets/js/src/fc_modal.js`
- `blog.alexmaccaw.com`: 1 dosya, ör. `wp-content/plugins/formcraft3/assets/js/src/fc_modal.js`
- `www.apache.org`: 1 dosya, ör. `wp-content/plugins/formcraft3/assets/js/vendor/tooltip.min.js`
- `fontawesome.io`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/extern/iconfonts/ff-font-awesome4/ff-font-awesome4.css`
- `www.elegantthemes.com`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/extern/iconfonts/ff-font-et-line/ff-font-et-line.svg`
- `yckart.com`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `stackoverflow.com`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `gist.github.com`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `brett-zamir.me`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `locutus.io`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/frslib/src/frslib.js`
- `daneden.me`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/themes/builder/metaBoxThemeBuilder/assets/freshGrid/extern/animate.css/animate.min.css`
- `opensource.org`: 1 dosya, ör. `wp-content/plugins/fresh-framework/framework/themes/builder/metaBoxThemeBuilder/assets/freshGrid/extern/animate.css/animate.min.css`
- `jqueryui.com`: 1 dosya, ör. `wp-content/plugins/visual-form-builder-pro/css/smoothness/jquery-ui-1.10.3.min.css`
- `bassistance.de`: 1 dosya, ör. `wp-content/plugins/visual-form-builder-pro/js/jquery.validate.min.js`
- `codecanyon.net`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/cubeportfolio/css/cubeportfolio.min.css`
- `scriptpie.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/cubeportfolio/css/cubeportfolio.min.css`
- `hpneo.github.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/google-map.js`
- `developer.mozilla.org`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/google-map.js`
- `masonry.desandro.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/jquery.masonry.pkgd.min.js`
- `bit.ly`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/jquery.masonry.pkgd.min.js`
- `stereopsis.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/jquery.smooth-scroll.js`
- `labs.rampinteractive.co.uk`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/jquery.touchSwipe.min.js`
- `www.github.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/jquery.touchSwipe.min.js`
- `dimsemenov.com`: 1 dosya, ör. `wp-content/themes/ark/assets/plugins/magnific-popup/jquery.magnific-popup.min.js`
- `themeforest.net`: 1 dosya, ör. `wp-content/themes/ark/style.css`

## Canlı site ve dış kontroller

- Yaygın web shell/yedek/yapılandırma yolları yoklandı (49 yol): yanıt dağılımı {404: 34, 403: 13, 200: 2}
  - var olmayan adres denemesi (kanarya) yanıtları: başta [[404, 'text/html', 60000], [404, 'text/html', 60000], [404, 'text/html', 60000]], sonda [[404, 'text/html', 60000], [404, 'text/html', 60000]]
  - `/robots.txt` → HTTP 200 text/plain 
  - `/sitemap.xml` → HTTP 200 application/xml 
- Sucuri SiteCheck: `{"http": 200, "warnings": {"site_issue": [{"msg": "403 Forbidden", "type": "Site issue", "info_url": "https://labs.sucuri.net/signatures/sitecheck/warning-400/?403", "location": "https://retina-gm.com/hakkimizda/kalite-politikamiz/"}, {"msg": "403 Forbidden", "type": "Site issue", "info_url": "https://labs.sucuri.net/signatures/sitecheck/warning-400/?403", "location": "https://retina-gm.com/hakkimizda/organizasyon-semasi/"}]}, "recommendations": {"tls_minor": {"no_stapled_ocsp": {}}, "headers_minor": {"csp": {"details": "script-src, object-src, base-uri, frame-src"}, "no_csp": {}, "x_frame_options": {}, "x_content_type_options": {}, "strict_transport_security": {}}, "security_minor": {"needs…`

## Google Tag Manager kapsayıcıları

- `{"id": "GTM-PC5KL729", "sayfa": 103, "http": 200, "bayt": 434713, "sha256": "5354cbf7f9a3f8ca", "etiket_turleri": {"__u": 4, "__awct": 3, "__lcl": 3, "__e": 2, "__v": 2, "__f": 1, "__gclidw": 1, "__fsl": 1}, "yayin_surumu": "6", "ozel_kod_parcasi": 0, "yabanci_alan_ozel_kod": [], "yabanci_alan_diger": [], "kod_skoru": 0}`

## Dosya türleri

jpg: 966, jpeg: 181, html: 104, png: 65, js: 45, css: 23, webp: 23, xml: 8, eot: 6, ttf: 6, woff: 6, svg: 5, docx: 3, gif: 2, pdf: 2, xsl: 2, nojekyll: 1, txt: 1, woff2: 1

