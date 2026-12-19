#!/usr/bin/env python3
"""مراجعة سريعة لفيديو قبل النشر على يوتيوب.

الاستخدام:
    python YouTube/review.py video.mp4 meta.json

بيقرا مدة الفيديو (لو ffprobe متاح) وبيقرا ملف البيانات،
وبيطلع تحذيرات. التحذير مش منع نهائي — القرار لك، بس اقراه.
"""
import json
import shutil
import subprocess
import sys


def duration_seconds(path: str):
    if not shutil.which("ffprobe"):
        return None
    try:
        out = subprocess.run(
            ["ffprobe", "-v", "error", "-show_entries", "format=duration",
             "-of", "csv=p=0", path],
            capture_output=True, text=True, check=True,
        )
        return float(out.stdout.strip())
    except Exception:
        return None


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    video = sys.argv[1]
    meta_path = sys.argv[2] if len(sys.argv) > 2 else None

    warnings = []
    notes = []

    dur = duration_seconds(video)
    if dur:
        notes.append(f"مدة الفيديو: {int(dur // 60)}:{int(dur % 60):02d}")
        if dur < 60:
            notes.append("ده Short (أقل من ٦٠ ثانية) — لازم يمسك من أول ثانية.")
        elif dur > 900:
            warnings.append("الفيديو أطول من ١٥ دقيقة — تأكد إن كل جزء بيضيف قيمة فعلًا.")

    if not meta_path:
        warnings.append("مفيش ملف meta.json — المراجعة ناقصة. شوف YouTube/README.md.")
    else:
        try:
            with open(meta_path, encoding="utf-8") as f:
                m = json.load(f)
        except Exception as e:
            print(f"❌ مش قادر أقرا {meta_path}: {e}")
            sys.exit(1)

        title = (m.get("title") or "").strip()
        desc = (m.get("description") or "").strip()
        tags = m.get("tags") or []

        if not title:
            warnings.append("مفيش عنوان.")
        elif len(title) > 60:
            warnings.append(f"العنوان {len(title)} حرف — الأفضل أقل من ٦٠.")
        if not desc:
            warnings.append("الوصف فاضي — ده بيضعّف الفيديو في البحث.")
        elif len(desc) < 100:
            warnings.append("الوصف قصير جدًا — اكتب ٣–٥ أسطر حقيقية.")
        if len(tags) < 5:
            warnings.append(f"التاجات {len(tags)} بس — خليهم ٥ على الأقل ومرتبطين بالموضوع.")

        if m.get("ai_generated") and not m.get("ai_disclosure_planned"):
            warnings.append("المحتوى مولّد بالذكاء الاصطناعي ومفيش إفصاح — فعّل خيار الإفصاح في يوتيوب.")
        if not m.get("music_licensed"):
            warnings.append("الموسيقى مش موثّق إنها مرخّصة — استخدم مكتبة يوتيوب الصوتية.")
        if not m.get("images_licensed"):
            warnings.append("الصور مش موثّق إنها مرخّصة.")
        if m.get("reused_content"):
            warnings.append("معَلّم على إنه محتوى معاد استخدامه — لازم قيمة مضافة واضحة جدًا أو مت publishش.")
        if not (m.get("value_added") or "").strip():
            warnings.append("مفيش وصف للقيمة المضافة — ده أهم سبب لرفض تحقيق الربح.")
        if m.get("made_for_kids") is None:
            warnings.append("إعداد الجمهور مش محدد — حدده صح قبل النشر.")

    print("=" * 50)
    print("🔍 مراجعة الفيديو قبل النشر")
    print("=" * 50)
    for n in notes:
        print("ℹ️  " + n)

    if warnings:
        print(f"\n⚠️  {len(warnings)} تحذير:")
        for w in warnings:
            print("   • " + w)
        print("\nالخلاصة: صلّح التحذيرات دي قبل النشر، أو سجّل سبب تجاهل كل واحد.")
        print("التشيك ليست الكاملة: YouTube/pre-publish-checklist.md")
    else:
        print("\n✅ مفيش تحذيرات آلية.")
        print("بس لسه لازم تمشي على التشيك ليست اليدوية: YouTube/pre-publish-checklist.md")
    print("=" * 50)


if __name__ == "__main__":
    main()
