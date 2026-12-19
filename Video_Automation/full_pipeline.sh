#!/usr/bin/env bash
# القالب الكامل: يشغّل السلسلة كلها على مجلد مشروع واحد
# الاستخدام: bash Video_Automation/full_pipeline.sh my_project/
#
# المتوقع جوه مجلد المشروع:
#   script.txt   (اختياري: لو مفيش voice.mp3، بنعمله تعليق صوتي)
#   voice.mp3    (اختياري: لو مفيش، بنستخدم script.txt)
#   images/      (صور الفيديو)
set -euo pipefail

PROJ="${1:?الاستخدام: bash Video_Automation/full_pipeline.sh my_project/}"
[ -d "$PROJ" ] || { echo "❌ مش لاقي المجلد: $PROJ"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$PROJ/output"
mkdir -p "$OUT"

echo "════════════════════════════════════"
echo "🎬 مشروع: $PROJ"
echo "════════════════════════════════════"

VOICE="$PROJ/voice.mp3"

# ١) التعليق الصوتي
if [ ! -f "$VOICE" ] && [ -f "$PROJ/script.txt" ]; then
  echo "▶️  ١) تحويل السكريبت لتعليق صوتي"
  bash "$HERE/../Audio/tts.sh" "$PROJ/script.txt" "$OUT/voice_raw.wav" || echo "⚠️  TTS مش متاح — كمّل بالصوت اللي عندك"
  VOICE="$OUT/voice_raw.wav"
fi

if [ ! -f "$VOICE" ]; then
  echo "❌ مفيش صوت ولا سكريبت في المشروع. حط voice.mp3 أو script.txt."
  exit 1
fi

# ٢) تنقية الصوت
echo "▶️  ٢) تنقية الصوت"
bash "$HERE/../Audio/clean_audio.sh" "$VOICE" "$OUT/voice_clean.mp3" || cp "$VOICE" "$OUT/voice_clean.mp3"

# ٣) معالجة الصور
if [ -d "$PROJ/images" ]; then
  echo "▶️  ٣) تجهيز الصور"
  ( cd "$PROJ" && bash "$HERE/../Visuals/batch_images.sh" images/ 1080 ) || echo "⚠️  اتخطّت معالجة الصور"
fi

# ٤) تركيب الفيديو
echo "▶️  ٤) تركيب الفيديو"
IMGS="$PROJ/images"
[ -d "$OUT/images" ] && IMGS="$OUT/images"
bash "$HERE/images_audio_to_video.sh" "$IMGS" "$OUT/voice_clean.mp3" "$OUT/video.mp4"

# ٥) السبتايتل + الحرقه
echo "▶️  ٥) الترجمة"
bash "$HERE/subtitles.sh" "$OUT/video.mp4" small || echo "⚠️  اتخطّت الترجمة"

echo "════════════════════════════════════"
echo "✅ خلص المشروع. النتيجة في: $OUT"
ls -lh "$OUT" 2>/dev/null | sed -n '2,10p'
