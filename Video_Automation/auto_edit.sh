#!/usr/bin/env bash
# قطع السكتات والوقفات تلقائيًا (auto-editor)
# الاستخدام: bash Video_Automation/auto_edit.sh raw.mp4 [0.06]
set -euo pipefail

IN="${1:?الاستخدام: bash Video_Automation/auto_edit.sh raw.mp4 [حساسية=0.06]}"
THRESH="${2:-0.06}"
mkdir -p output
OUT="output/$(basename "${IN%.*}")_tight.mp4"

[ -f "$IN" ] || { echo "❌ مش لاقي الملف: $IN"; exit 1; }

if command -v auto-editor >/dev/null 2>&1; then
  echo "✂️  بنقطع السكتات (حساسية: $THRESH)..."
  auto-editor "$IN" --output "$OUT" --edit "audio:threshold=$THRESH"
  echo "✅ اتعمل: $OUT"
else
  echo "❌ أداة auto-editor مش متثبتة."
  echo "   نزّلها من: https://github.com/WyattBlue/auto-editor/releases"
  echo "   أو: pip install auto-editor"
  exit 1
fi
