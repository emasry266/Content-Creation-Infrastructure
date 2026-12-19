#!/usr/bin/env bash
# معالجة كل صور مجلد: تصغير لأقصى عرض + تحويل لـ webp + قص مربع (اختياري)
# الاستخدام: bash Visuals/batch_images.sh images/ [أقصى-عرض=1080]
set -euo pipefail

DIR="${1:?اكتب مسار مجلد الصور: bash Visuals/batch_images.sh images/ 1080}"
MAXW="${2:-1080}"
OUTDIR="output/images"

[ -d "$DIR" ] || { echo "❌ مش لاقي المجلد: $DIR"; exit 1; }
command -v magick >/dev/null 2>&1 || command -v convert >/dev/null 2>&1 || {
  echo "❌ ImageMagick مش متثبت. نزّله من https://imagemagick.org/script/download.php"; exit 1; }

MAGICK="$(command -v magick || command -v convert)"
mkdir -p "$OUTDIR"

count=0
for f in "$DIR"/*.{jpg,jpeg,png,JPG,JPEG,PNG}; do
  [ -e "$f" ] || continue
  base="$(basename "${f%.*}")"
  echo "🖼️  $base"
  "$MAGICK" "$f" -auto-orient -resize "${MAXW}x>" -strip -quality 85 "$OUTDIR/$base.webp"
  count=$((count+1))
done

echo "✅ خلصت: $count صورة في $OUTDIR"
echo "   لو عايز قص مربع، زوّد قبل المخرج: -gravity center -extent ${MAXW}x${MAXW}"
