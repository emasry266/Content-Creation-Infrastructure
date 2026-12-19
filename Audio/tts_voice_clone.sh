#!/usr/bin/env bash
# تقليد الصوت — XTTS-v2 (محتاج كارت شاشة أو Colab)
# الاستخدام: bash Audio/tts_voice_clone.sh my_voice.wav script.txt out.wav
set -euo pipefail

SAMPLE="${1:?محتاج عيّنة صوتك: bash Audio/tts_voice_clone.sh my_voice.wav script.txt out.wav}"
TEXT="${2:?محتاج ملف النص}"
OUT="${3:-voice_clone.wav}"

[ -f "$SAMPLE" ] || { echo "❌ مش لاقي عيّنة الصوت: $SAMPLE"; exit 1; }
[ -f "$TEXT" ] || { echo "❌ مش لاقي ملف النص: $TEXT"; exit 1; }

python3 - "$SAMPLE" "$TEXT" "$OUT" <<'PY'
import sys
sample, text_path, out = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    from TTS.api import TTS
except ImportError:
    print("❌ مكتبة TTS مش متثبتة. شغّل:")
    print("   pip install TTS")
    print("   (أو استخدم Colab المجاني لو مش عندك كارت شاشة)")
    sys.exit(1)

text = open(text_path, encoding="utf-8").read().strip()
print("🗣️  بنولّد الصوت بصوت العيّنة... (لو على CPU ده هياخد وقت)")
tts = TTS("tts_models/multilingual/multi-dataset/xtts_v2")
tts.tts_to_file(text=text, speaker_wav=sample, language="ar", file_path=out)
print("✅ اتعمل:", out)
PY

echo "ℹ️  على Colab المجاني: نفس الخطوات بالظبط، بس أسرع بكتير."
