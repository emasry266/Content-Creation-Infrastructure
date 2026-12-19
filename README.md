# 🎬 البنية التحتية لصناعة المحتوى

مستودع واحد فيه كل الأدوات اللي هنشتغل بيها في صناعة المحتوى: من الفكرة، للبحث، للسكريبت، للصوت، للصورة، للفيديو النهائي.

كل الأدوات هنا **مجانية ومفتوحة المصدر 100%** (MIT / Apache-2.0 / GPL أو ترخيص أكثر حرية منها زي BSD و Unlicense). مفيش اشتراك، مفيش أداة مدفوعة، ومفيش مفتاح API إجباري في أي خطوة.

الفكرة بسيطة: بدل ما كل مشروع جديد نبدأ من الصفر وندور على أدوات، بنفتح المستودع ده ونمشي على الخطوات والقوالب اللي جواه.

---

## ١) إزاي تقرا المستودع ده

- **`README.md`** (الملف اللي بتقراه دلوقتي): الخريطة الكبيرة، وشرح كل أداة وبتتستخدم فين.
- **`SETUP.md`**: تثبيت الأدوات على جهازك خطوة بخطوة، مرة واحدة بس.
- **٤ مجلدات**، كل واحد لتخصص:
  - **`Scripts/`**: توليد الأفكار، البحث، وكتابة السكريبت.
  - **`Audio/`**: التعليق الصوتي، تنظيف الصوت، تفريغ الصوت لكلام مكتوب.
  - **`Visuals/`**: توليد الصور، إزالة الخلفية، معالجة الصور.
  - **`Video_Automation/`**: المونتاج البرمجي، الترجمة (السبتايتل)، وإنتاج الفيديو.
  - **`Android/`**: بناء APK تلقائي على جيت هاب (GitHub Actions) مع التوقيع بالأسرار.
  - **`Windows/`**: بناء برنامج ويندوز `.exe` تلقائي (Python أو C#).
  - **`QA/`**: مراجعة تلقائية: سرعة، وصول (accessibility)، فحص صفحات، واختبارات واجهة أندرويد.
  - **`YouTube/`**: **مرحلة إجبارية قبل أي نشر** — تشيك ليست ومراجعة سريعة تحمي القناة من رفض تحقيق الربح.
- جوه كل مجلد فيه ملف `README.md` صغير يشرح أدواته، وفيه ملفات `.sh` **جاهزة للتشغيل** (قوالب) بتعمل الشغل فعليًا.

---

## ٢) خريطة المستودع

```
Content-Creation-Infrastructure/
├── README.md                  ← أنت هنا
├── SETUP.md                   ← التثبيت مرة واحدة
├── .gitignore                 ← يمنع رفع الملفات الكبيرة والأسرار
│
├── Scripts/                   ← الفكرة والبحث والسكريبت
│   ├── README.md
│   ├── prompts.md             ← قوالب أوامر جاهزة (أفكار + سكريبت + بحث)
│   └── run_local_llm.sh
│
├── Audio/                     ← الصوت
│   ├── README.md
│   ├── tts.sh                 ← تحويل النص لتعليق صوتي
│   ├── transcribe.sh          ← تحويل الصوت لكلام مكتوب (Whisper)
│   └── clean_audio.sh         ← تنقية الصوت وضبط مستواه
│
├── Visuals/                   ← الصور
│   ├── README.md
│   ├── remove_background.sh   ← إزالة الخلفية
│   └── batch_images.sh        ← معالجة صور بالجملة (قص، تصغير، تحويل)
│
├── Video_Automation/          ← الفيديو
│   ├── README.md
│   ├── images_audio_to_video.sh  ← صور + تعليق صوتي = فيديو
│   ├── subtitles.sh              ← سبتايتل من الصوت + حرقه على الفيديو
│   ├── auto_edit.sh              ← قطع السكتات تلقائيًا
│   └── full_pipeline.sh          ← يشغّل كل الخطوات مرة واحدة
│
├── Android/                   ← بناء APK تلقائي
│   ├── README.md
│   ├── signing-example.gradle
│   └── make-keystore-base64.sh
│
├── Windows/                   ← بناء exe تلقائي
│   ├── README.md
│   └── requirements-example.txt
│
├── YouTube/                   ← مرحلة إجبارية قبل النشر
│   ├── README.md
│   ├── pre-publish-checklist.md  ← التشيك ليست
│   └── review.py                 ← مراجعة سريعة آلية
│
├── QA/                        ← مراجعة تلقائية
│   ├── README.md
│   ├── run-lighthouse.sh      ← فحص السرعة
│   ├── run-axe.sh             ← فحص الوصول
│   └── playwright-check.mjs   ← فحص الصفحات بالصور
│
└── .github/workflows/         ← وصفات التشغيل التلقائي
    ├── android-build.yml      ← بناء APK
    ├── windows-build.yml      ← بناء exe
    ├── qa-lighthouse.yml      ← فحص سرعة لينك
    ├── qa-accessibility.yml   ← فحص وصول
    ├── qa-playwright.yml      ← فحص صفحات بالصور
    └── qa-android-ui.yml      ← اختبارات واجهة أندرويد
```

---

## ٣) خط الإنتاج الكامل (٦ خطوات)

```
١. فكرة        →  ٢. بحث        →  ٣. سكريبت     →  ٤. صوت        →  ٥. صور        →  ٦. فيديو
   Scripts        Scripts           Scripts          Audio            Visuals          Video_Automation
```

كل خطوة ليها أداة مجانية، وكل خطوة بتسلّم ملف الخطوة اللي بعدها. القالب `Video_Automation/full_pipeline.sh` بيوصّل الخطوات ببعضها.

---

## ٤) الأدوات — كل واحدة وبتعمل إيه

### 🧠 الخطوة ١–٣: الأفكار والبحث والسكريبت (مجلد `Scripts`)

| الأداة | الترخيص | بتعمل إيه | اللينك |
|---|---|---|---|
| Ollama | MIT | بتشغّل نماذج ذكاء اصطناعي على جهازك بدون إنترنت وبدون فلوس | https://github.com/ollama/ollama |
| llama.cpp | MIT | نفس الفكرة، محرك أخف وأسرع، بيشتغل على أجهزة ضعيفة | https://github.com/ggml-org/llama.cpp |
| Transformers | Apache-2.0 | مكتبة ضخمة فيها آلاف النماذج الجاهزة (تلخيص، ترجمة، كتابة) | https://github.com/huggingface/transformers |
| Fabric | MIT | مكتبة أوامر جاهزة للتلخيص وكتابة المحتوى، بتشتغل بسطر واحد | https://github.com/danielmiessler/fabric |
| GPT Researcher | Apache-2.0 | بتبحث في الإنترنت وتجمع لك بحث منسّق بمصادر | https://github.com/assafelovic/gpt-researcher |
| STORM | MIT | بتحوّل موضوع لمقال/سكريبت منسّق بعد بحث | https://github.com/stanford-oval/storm |
| MarkItDown | MIT | بتحوّل PDF و Word و PowerPoint لنص نضيف يسهل البحث فيه | https://github.com/microsoft/markitdown |

### 🎙️ الخطوة ٤: الصوت (مجلد `Audio`)

| الأداة | الترخيص | بتعمل إيه | اللينك |
|---|---|---|---|
| Whisper | MIT | تفريغ الصوت لكلام مكتوب بدقة عالية (المرجع الأساسي) | https://github.com/openai/whisper |
| faster-whisper | MIT | نفس Whisper بس أسرع وأخف بكتير | https://github.com/SYSTRAN/faster-whisper |
| whisper.cpp | MIT | تفريغ بدون كارت شاشة، بيشتغل على أي جهاز | https://github.com/ggml-org/whisper.cpp |
| WhisperX | BSD-2-Clause | تفريغ + توقيت دقيق لكل كلمة + تمييز المتحدثين | https://github.com/m-bain/whisperX |
| Piper | GPL-3.0 | تعليق صوتي (TTS) سريع وطبيعي، شغّال بدون إنترنت | https://github.com/OHF-Voice/piper1-gpl |
| eSpeak NG | GPL-3.0 | تعليق صوتي بسيط جدًا، احتياطي لما الباقي يفشل | https://github.com/espeak-ng/espeak-ng |
| Ultimate Vocal Remover | MIT | فصل الصوت عن الموسيقى، وتنقية التعليق من الضوضاء | https://github.com/Anjok07/ultimatevocalremovergui |
| RNNoise | BSD-3-Clause | إزالة ضوضاء الخلفية من التسجيل | https://github.com/xiph/rnnoise |
| Audacity | GPL-2.0 | تحرير صوت يدوي (قص، دمج، تسوية) | https://github.com/audacity/audacity |

### 🖼️ الخطوة ٥: الصور (مجلد `Visuals`)

| الأداة | الترخيص | بتعمل إيه | اللينك |
|---|---|---|---|
| rembg | MIT | إزالة خلفية الصورة في أمر واحد | https://github.com/danielgatis/rembg |
| backgroundremover | MIT | نفس الفكرة، وبتشتغل على الفيديو كمان | https://github.com/nadermx/backgroundremover |
| ComfyUI | GPL-3.0 | توليد صور بالذكاء الاصطناعي على جهازك (بدون اشتراك) | https://github.com/Comfy-Org/ComfyUI |
| Diffusers | Apache-2.0 | مكتبة توليد صور برمجيًا داخل بايثون | https://github.com/huggingface/diffusers |
| InvokeAI | Apache-2.0 | واجهة سهلة لتوليد الصور | https://github.com/invoke-ai/InvokeAI |
| ImageMagick | ImageMagick License (حرة) | معالجة صور بالجملة: قص، تصغير، تحويل صيغة، علامة مائية | https://github.com/ImageMagick/ImageMagick |
| Pillow | MIT-CMU | معالجة صور ببايثون | https://github.com/python-pillow/Pillow |
| OpenCV | Apache-2.0 | رؤية حاسوبية: تتبع، قص ذكي، معالجة إطارات | https://github.com/opencv/opencv |
| Real-ESRGAN | BSD-3-Clause | تكبير الصور من غير ما تخسر جودة | https://github.com/xinntao/Real-ESRGAN |

### 🎞️ الخطوة ٦: الفيديو (مجلد `Video_Automation`)

| الأداة | الترخيص | بتعمل إيه | اللينك |
|---|---|---|---|
| FFmpeg | LGPL-2.1+ | المحرك الأساسي: دمج، قص، ضغط، ترجمة، صوت — كل حاجة | https://github.com/FFmpeg/FFmpeg |
| MoviePy | MIT | مونتاج برمجي ببايثون (سكريبت يبني الفيديو) | https://github.com/Zulko/moviepy |
| auto-editor | Unlicense | بيقص السكتات والوقفات تلقائيًا، الفيديو يبقى أسرع | https://github.com/WyattBlue/auto-editor |
| Subtitle Edit | MIT | تعديل وتوليد ملفات الترجمة (SRT) | https://github.com/SubtitleEdit/subtitleedit |
| LosslessCut | GPL-2.0 | قص سريع من غير إعادة ترميز (بدون خسارة جودة) | https://github.com/mifi/lossless-cut |

> **ملاحظة عن التراخيص:** MIT و Apache-2.0 و GPL كلها مجانية ومفتوحة المصدر. بعض الأدوات ترخيصها BSD أو Unlicense، ودي **أكثر حرية** من MIT (يعني تقدر تستخدمها في أي شغل تجاري بدون قيود). كلها صفر تكلفة.

---

## ⛔ ٥) قبل أي نشر على يوتيوب (مرحلة إجبارية)

**مفيش فيديو يترفع قبل ما يعدّي المجلد `YouTube/`.** ده مش اختياري.

```
python YouTube/review.py video.mp4 meta.json      # مراجعة آلية سريعة
YouTube/pre-publish-checklist.md                  # التشيك ليست اليدوية
```

المراجعة بتغطي: المحتوى المعاد استخدامه، الإفصاح عن المحتوى المولّد بالذكاء الاصطناعي، حقوق الموسيقى والصور، الوصف والتاجات، والطول ووقت المشاهدة. سبب الرفض الشائع إن القناة تترفض من تحقيق الربح، والعلاج إن كل فيديو يعدّي المرحلة دي.

---

## ٦) القوالب الجاهزة للتشغيل

مش لازم تفتكر أي أمر. كل قالب بياخد ملفاتك ويطلّع النتيجة:

| القالب | بيعمل إيه | مثال تشغيل |
|---|---|---|
| `Scripts/run_local_llm.sh` | يسأل نموذج ذكاء اصطناعي على جهازك | `bash Scripts/run_local_llm.sh llama3.2 "اكتب 10 أفكار فيديو"` |
| `Audio/tts.sh` | يحوّل نص لمقطع صوتي | `bash Audio/tts.sh script.txt voice.mp3` |
| `Audio/transcribe.sh` | يحوّل صوت لنص + ملف ترجمة | `bash Audio/transcribe.sh voice.mp3` |
| `Audio/clean_audio.sh` | ينقّي الصوت ويضبط مستواه | `bash Audio/clean_audio.sh voice.mp3 clean.mp3` |
| `Visuals/remove_background.sh` | يشيل خلفية صورة | `bash Visuals/remove_background.sh photo.jpg` |
| `Visuals/batch_images.sh` | يعالج كل صور مجلد مرة واحدة | `bash Visuals/batch_images.sh images/ 1080` |
| `Video_Automation/images_audio_to_video.sh` | صور + تعليق صوتي = فيديو | `bash Video_Automation/images_audio_to_video.sh images/ voice.mp3 out.mp4` |
| `Video_Automation/subtitles.sh` | ترجمة من الصوت + حرقها على الفيديو | `bash Video_Automation/subtitles.sh video.mp4` |
| `Video_Automation/auto_edit.sh` | يقطع السكتات تلقائيًا | `bash Video_Automation/auto_edit.sh raw.mp4` |
| `Video_Automation/full_pipeline.sh` | يشغّل السلسلة كلها مرة واحدة | `bash Video_Automation/full_pipeline.sh my_project/` |

كل قالب بيطبع الخطوات اللي بيعملها، وبيقولك لو فيه أداة ناقصة، ومش بيمسح ملفاتك الأصلية.

---

## ٧) قوالب البناء التلقائي والمراجعة (Android / Windows / QA)

دي حاجة زيادة على صناعة المحتوى: جيت هاب بيبني لك البرامج ويراجعها لوحده.

| المجلد | بيعمل إيه | الشرح |
|---|---|---|
| `Android/` | يبني APK تلقائيًا كل مرة تعدّل الكود، ويوقّعه بمفتاح محفوظ كسر | `Android/README.md` |
| `Windows/` | يبني ملف `.exe` واحد من Python (PyInstaller) أو من C#/.NET | `Windows/README.md` |
| `QA/` | يفحص أي لينك: سرعة، وصول، صفحات بتصوير — ويقولك المشكلة فين | `QA/README.md` |

> **في المراجعة التلقائية**: الأداة **بتكتشف** المشكلة وبتحدد مكانها. **الإصلاح** خطوة بعدها — بيتعمل بالكود أو بالمحتوى. مفيش أداة بتصلح لوحدها.

القاعدة الواحدة المهمة في الاتنين: **المفاتيح والأسرار بتتحط في GitHub Secrets، وعمرها ما بتتحط في ملفات المستودع.**

---

## ٨) قواعد الأمان (مهمة)

1. **مفيش مفاتيح في المستودع.** أي مفتاح أو كلمة سر بتتحط في ملف `.env` على جهازك بس، وده ملف متجاهَل في `.gitignore` فمش بيترفع أبدًا.
2. **مفيش أدوات مدفوعة.** كل حاجة هنا مجانية. لو أداة طلبت اشتراك، يبقى مش مكانها هنا.
3. **ترشيد الاستهلاك.** النماذج بتشتغل على جهازك (Ollama / Whisper / ComfyUI) يعني مفيش استهلاك API ولا حدود.
4. **مفيش أوامر عشوائية.** القوالب مكتوبة بأوامر محددة، وبتشتغل على مجلد المشروع بس.
5. **الملفات الكبيرة مش بترفع.** الفيديوهات والنماذج بتتجاهَل في `.gitignore`، المستودع يفضل خفيف.

---

## ٩) أسئلة سريعة

**محتاج أعرف برمجة؟** لأ. القوالب بتشتغل بأمر واحد. البرمجة اختيارية لو حبيت تطور حاجة.

**محتاج إنترنت؟** للتثبيت مرة واحدة بس. بعد كده معظم الأدوات بتشتغل أوفلاين.

**بيشتغل على ويندوز؟** أيوه — الخطوات في `SETUP.md`.

**أبدأ منين في مشروع جديد؟** اعمل مجلد للمشروع، وحط جواه الصور والصوت، وشغّل `full_pipeline.sh`.
