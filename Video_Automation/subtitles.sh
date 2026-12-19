#!/usr/bin/env bash
# سبتايتل من الصوت (Whisper) + حرقه على الفيديو
# الاستخدام: bash Video_Automation/subtitles.sh video.mp4 [small|medium]
set -euo pipefail

VIDEO="${1:?الاستخدام: bash Video_Automation/subtitles.sh video.mp4}"
MODEL="${2:-small}"
mkdir -p output
BASE="output/$(basename "${VIDEO%.*}")"

[ -f "$VIDEO" ] || { echo "❌ مش لاقي الفيديو: $VIDEO"; exit 1; }

# ١) استخراج الصوت
echo "🔊 بنستخرج الصوت..."
ffmpeg -y -loglevel error -i "$VIDEO" -vn -ac 1 -ar 16000 "$BASE.wav"

# ٢) تفريغ + ملف SRT
echo "📝 بنفرّغ الكلام..."
python3 - "$BASE.wav" "$MODEL" "$BASE.srt" <<'PY'
import sys
audio, size, srt = sys.argv[1], sys.argv[2], sys.argv[3]
from faster_whisper import WhisperModel
model = WhisperModel(size, device="cpu", compute_type="int8")
segments, _ = model.transcribe(audio, language="ar", vad_filter=True)

def ts(s):
    h, r = divmod(int(s), 3600); m, sec = divmod(r, 60); ms = int((s-int(s))*1000)
    return f"{h:02d}:{m:02d}:{sec:02d},{ms:03d}"

with open(srt, "w", encoding="utf-8") as f:
    for i, seg in enumerate(segments, 1):
        f.write(f"{i}\n{ts(seg.start)} --> {ts(seg.end)}\n{seg.text.strip()}\n\n")
print("✅ الترجمة:", srt)
PY

# ٣) حرق الترجمة على الفيديو
echo "🔥 بنحرق الترجمة على الفيديو..."
ffmpeg -y -loglevel error -i "$VIDEO" -vf "subtitles=${BASE}.srt:force_style='FontSize=18,Outline=1'" \
  -c:a copy "${BASE}_subtitled.mp4"

echo "✅ الفيديو النهائي: ${BASE}_subtitled.mp4"
echo "   راجع ملف ${BASE}.srt قبل النشر — التصحيح اليدوي بيحسّن النتيجة كتير."
