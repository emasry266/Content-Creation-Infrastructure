#!/usr/bin/env bash
# يسأل نموذج ذكاء اصطناعي شغال على جهازك (Ollama) — مجاني وبدون إنترنت بعد التحميل
# الاستخدام: bash Scripts/run_local_llm.sh [اسم-النموذج] "السؤال"
set -euo pipefail

MODEL="${1:-llama3.2}"
PROMPT="${2:-اكتب 10 أفكار فيديو قصير عن موضوع مفيد}"

if ! command -v ollama >/dev/null 2>&1; then
  echo "❌ أداة ollama مش متثبتة."
  echo "   نزّلها من: https://ollama.com/download"
  echo "   وبعد التثبيت شغّل: ollama pull $MODEL"
  exit 1
fi

echo "🤖 النموذج: $MODEL"
echo "❓ السؤال: $PROMPT"
echo "─────────────────────────────"

# النتيجة تتحفظ في مجلد output كمان، عشان ترجع لها بعدين
mkdir -p output
OUT="output/llm-$(date +%Y%m%d-%H%M%S).txt"
ollama run "$MODEL" "$PROMPT" | tee "$OUT"

echo "─────────────────────────────"
echo "✅ اتحفظ في: $OUT"
