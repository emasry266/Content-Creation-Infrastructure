#!/usr/bin/env bash
# صوت → نص + ملف ترجمة .srt (باستخدام faster-whisper)
# الاستخدام: bash Audio/transcribe.sh voice.mp3 [small|medium|large-v3]
set -euo pipefail

IN="${1:?اكتب مسار ملف الصوت: bash Audio/transcribe.sh voice.mp3}"
MODEL="${2:-small}"
OUTDIR="output"

[ -f "$IN" ] || { echo "❌ مش لاقي الملف: $IN"; exit 1; }
mkdir -p "$OUTDIR"

python3 - "$IN" "$MODEL" "$OUTDIR" <<'PY'
import sys, os
audio, model_size, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    from faster_whisper import WhisperModel
except ImportError:
    print("❌ faster-whisper مش متثبت. شغّل: pip install faster-whisper")
    sys.exit(1)

print(f"🎧 بنفرّغ: {audio}  (موديل: {model_size})")
model = WhisperModel(model_size, device="cpu", compute_type="int8")
segments, info = model.transcribe(audio, language="ar", vad_filter=True)

base = os.path.splitext(os.path.basename(audio))[0]
txt_path = os.path.join(outdir, base + ".txt")
srt_path = os.path.join(outdir, base + ".srt")

def ts(sec):
    h, rem = divmod(int(sec), 3600)
    m, s = divmod(rem, 60)
    ms = int((sec - int(sec)) * 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"

with open(txt_path, "w", encoding="utf-8") as ftxt, open(srt_path, "w", encoding="utf-8") as fsrt:
    for i, seg in enumerate(segments, 1):
        ftxt.write(seg.text.strip() + "\n")
        fsrt.write(f"{i}\n{ts(seg.start)} --> {ts(seg.end)}\n{seg.text.strip()}\n\n")

print(f"✅ النص:   {txt_path}")
print(f"✅ الترجمة: {srt_path}")
PY
