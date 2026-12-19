#!/usr/bin/env bash
# فحص مشاكل الوصول accessibility (axe-core عبر pa11y)
# الاستخدام: bash QA/run-axe.sh https://example.com
set -euo pipefail

URL="${1:?اكتب اللينك: bash QA/run-axe.sh https://example.com}"
OUTDIR="output/qa"
mkdir -p "$OUTDIR"

if command -v pa11y >/dev/null 2>&1; then
  echo "♿ بنفحص: $URL"
  pa11y "$URL" --standard WCAG2AA --reporter html > "$OUTDIR/accessibility.html" || true
  pa11y "$URL" --standard WCAG2AA --reporter cli | tee "$OUTDIR/accessibility.txt" || true
  echo "✅ التقرير: $OUTDIR/accessibility.html"
else
  echo "❌ pa11y مش متثبت. ثبّته بأمر:"
  echo "   npm install -g pa11y"
  exit 1
fi
