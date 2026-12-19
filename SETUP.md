# ⚙️ التثبيت — مرة واحدة بس

الخطوات دي بتتعمل مرة واحدة على جهازك، وبعد كده كل مشروع بيشتغل على طول.

## ١) البرامج الأساسية (٣ برامج)

| البرنامج | ليه | منين |
|---|---|---|
| Python 3.10 أو أحدث | بيشغّل معظم الأدوات | https://www.python.org/downloads/ — مهم: علّم على `Add Python to PATH` وقت التثبيت |
| FFmpeg | محرك الصوت والفيديو | https://ffmpeg.org/download.html — فك الضغط وحط مجلده في PATH |
| Git | نسخ المشاريع من GitHub | https://git-scm.com/downloads |

للتأكد إنهم اتثبتوا: افتح `PowerShell` واكتب:

```
python --version
ffmpeg -version
git --version
```

لو كل واحد طلع رقم إصدار، يبقى تمام.

## ٢) الأدوات بالبايثون (أمر واحد)

```
pip install faster-whisper moviepy pillow rembg imageio[ffmpeg]
```

| الحزمة | بتعمل إيه |
|---|---|
| `faster-whisper` | تفريغ الصوت لكلام مكتوب |
| `moviepy` | مونتاج برمجي |
| `pillow` | معالجة صور |
| `rembg` | إزالة خلفية |
| `imageio[ffmpeg]` | يخلّي بايثون يتعامل مع الفيديو |

## ٣) التعليق الصوتي Piper

1. نزّل نسخة ويندوز من: https://github.com/OHF-Voice/piper1-gpl/releases
2. فك الضغط في مجلد ثابت، مثل `C:\piper`.
3. نزّل ملف صوت عربي (`.onnx`) من صفحة الموديلات، وحطه جوه نفس المجلد.
4. أضف مجلد `C:\piper` لـ PATH.

## ٤) نموذج ذكاء اصطناعي على جهازك (اختياري بس مفيد)

1. نزّل Ollama من: https://ollama.com/download
2. بعد التثبيت، من `PowerShell`:

```
ollama pull llama3.2
```

ده بينزّل النموذج مرة واحدة (حوالي ٢ جيجا)، وبعدها بيشتغل بدون إنترنت.

## ٥) أدوات مساعدة (اختيارية)

- **ImageMagick**: https://imagemagick.org/script/download.php — لمعالجة الصور بالجملة.
- **auto-editor**: https://github.com/WyattBlue/auto-editor/releases — لقطع السكتات.
- **ComfyUI**: https://github.com/Comfy-Org/ComfyUI — لتوليد الصور (محتاج كارت شاشة كويس).

## ٦) اختبار سريع إن كل حاجة شغالة

```
python -c "import faster_whisper, moviepy, PIL; print('كل الحزم شغالة')"
ffmpeg -version
```

---

## مشاكل شائعة وحلولها

| المشكلة | الحل |
|---|---|
| `ffmpeg not found` | اتأكد إن مجلد FFmpeg مضاف في PATH، وأعد فتح PowerShell |
| `python not found` | أعد تثبيت Python وعلّم على `Add Python to PATH` |
| الصوت بيتفصّل في Piper | تأكد إن ملف الصوت `.onnx` في نفس مجلد `piper.exe` |
| النموذج بطيء | جرّب نموذج أصغر، مثل `llama3.2:1b` |
