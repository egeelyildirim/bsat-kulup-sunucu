#!/bin/bash
KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"
SAYI=$(cat "$KAYNAK" | wc -l)
ZAMAN=$(date "+%Y-%m-%d %H:%M")

{
cat <<HTML
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Kulüp Duyuruları</title>
</head>
<body>
  <h1>Kulüp Duyuruları</h1>
  <p>Son güncelleme: $ZAMAN | Toplam: $SAYI duyuru</p>
  <ul>
HTML
while read -r SATIR; do
  [ -n "$SATIR" ] && echo "    <li>$SATIR</li>"
done < "$KAYNAK"
cat <<HTML
  </ul>
</body>
</html>
HTML
} > "$SAYFA"
