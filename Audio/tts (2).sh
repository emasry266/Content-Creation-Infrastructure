#!/usr/bin/env bash
# نص → تعليق صوتي. بيستخدم Piper، ولو مش متثبت بيستخدم eSpeak NG
# الاستخدام: bash Audio/tts.sh script.txt voice.wav [اسم-صوت-piper]
set -euo pipefail

IN="${1:?اكتب مسار ملف النص: bash Audio/tts.sh script.txt voice.wav}"
OUT="${2:-voice.wav}"
PIPER_VOICE="${3:-}"

[ -f "$IN" ] || { echo "❌ مش لاقي ملف النص: $IN"; exit 1; }

if command -v piper >/dev/null 2>&1; then
  if [ -z "$PIPER_VOICE" ]; then
    PIPER_VOICE="$(ls ./*.onnx ./*/*.onnx 2>/dev/null | head -1 || true)"
  fi
  [ -n "$PIPER_VOICE" ] || { echo "❌ فيه Piper بس مفيش ملف صوت .onnx. نزّل موديل عربي من صفحة piper1-gpl وحدد مساره كوسيط تالت."; exit 1; }
  echo "🗣️  Piper: $PIPER_VOICE"
  piper --model "$PIPER_VOICE" --output_file "$OUT" < "$IN"
elif command -v espeak-ng >/dev/null 2>&1; then
  echo "🗣️  eSpeak NG (صوت بسيط)"
  espeak-ng -v ar -f "$IN" -w "$OUT"
else
  echo "❌ مفيش أداة تعليق صوتي متثبتة."
  echo "   ثبّت Piper: https://github.com/OHF-Voice/piper1-gpl/releases"
  echo "   أو eSpeak NG: https://github.com/espeak-ng/espeak-ng"
  exit 1
fi

echo "✅ اتعمل: $OUT"
