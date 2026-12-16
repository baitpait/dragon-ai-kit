# التركيب اليدوي (بديل للـ Plugin)

استخدم هاد **بس إذا ما بدك الـ Plugin** (برومت 0). لا تركّب الطريقتين مع بعض، عشان الحراس ما يشتغلوا مرتين.

الصق هالبرومت بـ Claude Code:

```
اسحب الريبو إذا مش موجود: git clone https://github.com/baitpait/dragon-ai-kit ~/dragon-ai-kit
اقرأ README.md فيه أول. بدي نركّب المهارات والحراس على مستوى الجهاز كله،
عشان يشتغلوا بكل مشاريع الشركة. ممنوع تعدّل أي ملف جوا أي مشروع بهالخطوة.

## 1. المهارات
انسخ كل المجلدات من ~/dragon-ai-kit/skills/ إلى ~/.claude/skills/ (كل المجلدات اللي فيها SKILL.md)
إذا في مجلد بنفس الاسم موجود، استبدل ملف SKILL.md فيه بس.

## 2. الحراس (Hooks)
- انسخ hooks/guard.sh و hooks/run-tests.sh و hooks/memory.sh و hooks/memory-archive.py إلى ~/.claude/hooks/ (استبدل إذا موجودين). وخلّي نسخة الريبو بـ ~/dragon-ai-kit (منها بتنقرأ قوالب الذاكرة).
- اقرأ ~/.claude/settings.json إذا موجود.
- ادمج فيه محتوى hooks/settings-snippet.json بدون ما تمسح أي إعداد موجود.
  إذا الحراس مضافين قبل، لا تضيفهم مرة ثانية.
- قبل ما تحفظ settings.json: اعرضلي الملف النهائي واستنى موافقتي.

## 3. جرّب حارس الأمان
الأول لازم يرجع 2 (ممنوع)، والثاني 0 (مسموح):
echo '{"tool_input":{"command":"rm -rf test"}}' | bash ~/.claude/hooks/guard.sh; echo $?
echo '{"tool_input":{"command":"npm test"}}' | bash ~/.claude/hooks/guard.sh; echo $?

## 4. بلّغني
- أول 3 أسطر من كل SKILL.md بمكانه الجديد.
- نتيجة تجربة الحارس.
- وقلّي: "تم. سكّر Claude Code وافتحه من جديد."
```
