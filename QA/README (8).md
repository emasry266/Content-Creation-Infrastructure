# 🔍 QA — مراجعة تلقائية للمواقع والتطبيقات

المجلد ده فيه قوالب **بتكتشف** المشاكل لوحدها: سرعة الموقع، مشاكل الوصول (accessibility)، أخطاء الصفحات، واختبارات واجهة الأندرويد.

> **مهم تفهمها من الأول:** الأدوات دي **بتلاقي** المشكلة وبتقولك هي فين بالظبط. **الإصلاح بيتعمل بعد كده** — إما أنا بصلحه، أو إنت، أو المطوّر. الأداة مش بتصلح لوحدها، وده طبيعي: أي أداة بتقول "الملف ده فيه مشكلة في السطر ده" وبعدها القرار لك.

## القوالب

| القالب | بيفحص إيه | النتيجة |
|---|---|---|
| `run-lighthouse.sh` | سرعة وأداء أي صفحة (Lighthouse) | تقرير HTML + أرقام |
| `run-axe.sh` | مشاكل الوصول accessibility (axe-core) | تقرير HTML مفصّل |
| `playwright-check.mjs` | فحص صفحات: بتفتح؟ بتظهر؟ بتصوّر؟ | صور + تقرير أخطاء |
| `.github/workflows/qa-lighthouse.yml` | نفس فحص السرعة بس على جيت هاب تلقائيًا | Artifact |
| `.github/workflows/qa-accessibility.yml` | فحص الوصول تلقائيًا | Artifact |
| `.github/workflows/qa-playwright.yml` | فحص صفحات وتصوير تلقائي | صور + تقرير |
| `.github/workflows/qa-android-ui.yml` | اختبارات واجهة أندرويد (Espresso) | تقرير |

## ١) فحص السرعة والوصول على جهازك

```
bash QA/run-lighthouse.sh https://example.com
bash QA/run-axe.sh https://example.com
```

النتيجة بتطلع في `output/qa/`.

## ٢) فحص الصفحات بالصور (Playwright)

```
node QA/playwright-check.mjs https://example.com https://example.com/about
```

بيصوّر كل صفحة، وبيقولك: هل الصفحة فتحت؟ هل فيها أخطاء JavaScript؟ هل ظهرت عناصر أساسية؟

## ٣) على جيت هاب (تلقائي)

انسخ ملف الـworkflow اللي عايزه لمشروعك، وعدّل اللينك جواه، وبعدها من تاب **Actions** اضغط **Run workflow**.

## ٤) اختبارات واجهة الأندرويد

القالب `qa-android-ui.yml` بيشغّل اختبارات Espresso على محاكي أندرويد جوه جيت هاب. محتاج مشروع أندرويد فيه مجلد `app/src/androidTest/`.

## الأدوات المستخدمة (كلها مجانية)

| الأداة | الترخيص | اللينك |
|---|---|---|
| Lighthouse | Apache-2.0 | https://github.com/GoogleChrome/lighthouse |
| axe-core | MPL-2.0 | https://github.com/dequelabs/axe-core |
| pa11y | LGPL-3.0 | https://github.com/pa11y/pa11y |
| Playwright | Apache-2.0 | https://github.com/microsoft/playwright |
| Espresso | Apache-2.0 | https://github.com/android/android-test |

## ٥) إزاي تقرا التقرير

| اللي شوفته | معناه | الخطوة |
|---|---|---|
| درجة أداء أقل من ٥٠ | الصفحة بطيئة | صغّر الصور، شيل السكربتات الزيادة |
| `color-contrast` | لون النص مش واضح على الخلفية | غيّر اللون لواحد أغمق/أفتح |
| `image-alt` | صورة بدون وصف | اكتب وصف قصير للصورة |
| `button-name` | زرار بدون اسم | اكتب نص أو aria-label |
| صفحة فاضية في الفحص | الصفحة محتاجة تسجيل دخول أو JS | استخدم حساب اختبار أو انتظر التحميل |
