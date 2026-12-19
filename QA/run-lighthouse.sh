#!/usr/bin/env bash
# فحص سرعة وأداء صفحة (Lighthouse)
# الاستخدام: bash QA/run-lighthouse.sh https://example.com
set -euo pipefail

URL="${1:?اكتب اللينك: bash QA/run-lighthouse.sh https://example.com}"
OUTDIR="output/qa"
mkdir -p "$OUTDIR"

if command -v lighthouse >/dev/null 2>&1; then
  echo "⚡ بنفحص: $URL"
  lighthouse "$URL" \
    --output html --output json \
    --output-path "$OUTDIR/lighthouse" \
    --chrome-flags="--headless --no-sandbox" \
    --only-categories=performance,accessibility,best-practices,seo \
    --quiet
  echo "✅ التقرير: $OUTDIR/lighthouse.report.html"
else
  echo "❌ Lighthouse مش متثبت. ثبّته بأمر:"
  echo "   npm install -g lighthouse"
  echo "   (محتاج Node.js: https://nodejs.org)"
  exit 1
fi
