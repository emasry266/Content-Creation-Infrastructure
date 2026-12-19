#!/usr/bin/env bash
# إزالة خلفية صورة → PNG شفاف (rembg)
# الاستخدام: bash Visuals/remove_background.sh photo.jpg
set -euo pipefail

IN="${1:?اكتب مسار الصورة: bash Visuals/remove_background.sh photo.jpg}"

[ -f "$IN" ] || { echo "❌ مش لاقي الصورة: $IN"; exit 1; }
mkdir -p output

if command -v rembg >/dev/null 2>&1; then
  OUT="output/$(basename "${IN%.*}")-nobg.png"
  echo "✂️  بنشيل الخلفية: $IN"
  rembg i "$IN" "$OUT"
  echo "✅ اتعمل: $OUT"
else
  echo "❌ أداة rembg مش متثبتة. شغّل: pip install rembg"
  echo "   لو ظهر خطأ في التحميل جرّب: pip install \"rembg[cpu]\""
  exit 1
fi
