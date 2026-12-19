#!/usr/bin/env bash
# صور + تعليق صوتي = فيديو جاهز (FFmpeg)
# الاستخدام: bash Video_Automation/images_audio_to_video.sh images/ voice.mp3 out.mp4 [ثواني-لكل-صورة]
set -euo pipefail

IMGDIR="${1:?الاستخدام: images/ voice.mp3 out.mp4 [ثواني]}"
AUDIO="${2:?محتاج ملف الصوت}"
OUT="${3:-output/video.mp4}"
PER="${4:-}"      # مدة كل صورة بالثواني (لو فاضي، بتتحسب تلقائيًا)

W=1080            # العرض
H=1920            # الطول (رأسي). للأفقي خليه 1920x1080

[ -d "$IMGDIR" ] || { echo "❌ مش لاقي مجلد الصور: $IMGDIR"; exit 1; }
[ -f "$AUDIO" ] || { echo "❌ مش لاقي ملف الصوت: $AUDIO"; exit 1; }
command -v ffmpeg >/dev/null 2>&1 || { echo "❌ ffmpeg مش متثبت."; exit 1; }

mkdir -p "$(dirname "$OUT")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# ١) ترتيب الصور وتجهيزها بنفس المقاس
i=0
for f in "$IMGDIR"/*.{jpg,jpeg,png,JPG,JPEG,PNG}; do
  [ -e "$f" ] || continue
  i=$((i+1))
  ffmpeg -y -loglevel error -i "$f" \
    -vf "scale=${W}:${H}:force_original_aspect_ratio=decrease,pad=${W}:${H}:(ow-iw)/2:(oh-ih)/2:color=black,setsar=1" \
    "$TMP/$(printf '%04d' $i).jpg"
done
[ "$i" -gt 0 ] || { echo "❌ مفيش صور في المجلد"; exit 1; }

# ٢) حساب مدة كل صورة: طول الصوت ÷ عدد الصور (لو مش محدد)
if [ -z "$PER" ]; then
  DUR="$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$AUDIO")"
  PER="$(python3 -c "print(max(1.0, float('$DUR')/$i))")"
fi
echo "🎬 عدد الصور: $i | مدة كل صورة: ${PER}s | المقاس: ${W}x${H}"

# ٣) بناء الفيديو
ffmpeg -y -loglevel error -framerate 1/"$PER" -i "$TMP/%04d.jpg" -i "$AUDIO" \
  -c:v libx264 -pix_fmt yuv420p -r 30 -c:a aac -b:a 192k -shortest "$OUT"

echo "✅ الفيديو جاهز: $OUT"
