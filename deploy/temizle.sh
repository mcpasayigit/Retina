#!/bin/bash
# Yayın klasöründen, depodan kaldırılmış sayfaları siler.
#
# cPanel'in `cp -a site/. $DEPLOYPATH` adımı dosyaları yalnızca ekler / üzerine yazar; depodan silinen
# bir sayfa sunucuda kalır. Bu betik deploy/silinecekler.txt'teki klasörleri yayın klasöründen kaldırır.
# Yalnızca category/ ve tag/ altındakiler, yalnızca içinde index.html'den başka bir şey olmayanlar silinir.
#
# Kullanım: bash deploy/temizle.sh /home/retinagm/public_html/
# Bir sorun olsa bile çıkış kodu 0'dır (yayın adımlarını bozmaz); sonucu "Canlı kontrol" doğrular.
set -u
PATH=/usr/local/bin:/usr/bin:/bin:${PATH:-}

HEDEF="${1:-}"
HEDEF="${HEDEF%/}"
LISTE="$(dirname -- "$0")/silinecekler.txt"

case "$HEDEF" in
  /home/*/?*) ;;
  *) echo "temizle: geçersiz hedef klasör '$HEDEF', atlandı"; exit 0 ;;
esac
[ -d "$HEDEF" ] || { echo "temizle: hedef klasör yok: $HEDEF, atlandı"; exit 0; }
[ -f "$LISTE" ] || { echo "temizle: liste yok: $LISTE, atlandı"; exit 0; }

silinen=0; yok=0; atlanan=0
while IFS= read -r satir || [ -n "$satir" ]; do
  satir="${satir%$'\r'}"
  case "$satir" in '' | '#'*) continue ;; esac
  case "$satir" in
    category/* | tag/*) ;;
    *) echo "temizle: izin verilmeyen yol, atlandı: $satir"; atlanan=$((atlanan + 1)); continue ;;
  esac
  case "$satir" in
    *..* | /* | *//* | */) echo "temizle: güvenli olmayan yol, atlandı: $satir"; atlanan=$((atlanan + 1)); continue ;;
  esac
  d="$HEDEF/$satir"
  if [ -L "$d" ]; then
    echo "temizle: sembolik bağ, atlandı: $satir"; atlanan=$((atlanan + 1)); continue
  fi
  if [ ! -d "$d" ]; then
    yok=$((yok + 1)); continue
  fi
  if [ -n "$(find "$d" -mindepth 1 ! -name index.html -print -quit 2>/dev/null)" ]; then
    echo "temizle: klasörde index.html dışında içerik var, atlandı: $satir"; atlanan=$((atlanan + 1)); continue
  fi
  if rm -f -- "$d/index.html" && rmdir -- "$d"; then
    silinen=$((silinen + 1))
  else
    echo "temizle: silinemedi: $satir"; atlanan=$((atlanan + 1)); continue
  fi
  rmdir -- "$(dirname -- "$d")" 2>/dev/null   # category/ veya tag/ tamamen boşaldıysa onu da kaldır
done < "$LISTE"

echo "temizle: $silinen klasör silindi, $yok tanesi zaten yoktu, $atlanan atlandı"
exit 0
