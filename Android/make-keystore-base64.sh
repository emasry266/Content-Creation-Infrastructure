#!/usr/bin/env bash
# يحوّل ملف مفتاح التوقيع لصيغة base64 تتحط في GitHub Secret
# الاستخدام: bash Android/make-keystore-base64.sh release.jks
set -euo pipefail

KS="${1:?اكتب مسار ملف المفتاح: bash Android/make-keystore-base64.sh release.jks}"
[ -f "$KS" ] || { echo "❌ مش لاقي الملف: $KS"; exit 1; }

echo "─────────────────────────────────────────────"
echo "انسخ النص اللي تحت وحطه في السر KEYSTORE_BASE64"
echo "⚠️  النص ده سر. متحطهوش في أي ملف ولا تبعته لحد."
echo "─────────────────────────────────────────────"
base64 -w 0 "$KS" 2>/dev/null || base64 "$KS" | tr -d '\n'
echo
echo "─────────────────────────────────────────────"
