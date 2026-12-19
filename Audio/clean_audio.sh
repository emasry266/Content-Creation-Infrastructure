#!/usr/bin/env bash
# تنقية الصوت: إزالة ضوضاء + ضبط المستوى + قص السكتات الطويلة
# الاستخدام: bash Audio/clean_audio.sh voice.mp3 clean.mp3
set -euo pipefail

IN="${1:?اكتب ملف الدخل: bash Audio/clean_audio.sh voice.mp3 clean.mp3}"
OUT="${2:-clean.mp3}"

[ -f "$IN" ] || { echo "❌ مش لاقي الملف: $IN"; exit 1; }
command -v ffmpeg >/dev/null 2>&1 || { echo "❌ ffmpeg مش متثبت. نزّله من https://ffmpeg.org/download.html"; exit 1; }

echo "🧹 بننقّي الصوت: $IN → $OUT"

# afftdn: إزالة ضوضاء ثابتة | loudnorm: توحيد مستوى الصوت لمعيار النشر
# silenceremove: قص السكتات الأطول من ثانية، مع الحفاظ على ثانية صمت في الأول
ffmpeg -y -i "$IN" \
  -af "afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11,silenceremove=start_periods=1:start_duration=1:start_threshold=-45dB:stop_periods=-1:stop_duration=1:stop_threshold=-45dB" \
  -c:a libmp3lame -q:a 2 "$OUT"

echo "✅ اتعمل: $OUT"
echo "   لو الصوت بقى مقطوع أو غريب، جرّب من غير silenceremove (شيل الجزء الأخير من الأمر)."
