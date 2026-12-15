# تركيب Plugin Dragon (الطريقة الموصى بها)

## الخطوة 1: أنت بتكتبها بإيدك بـ Claude Code (مش برومت)

اكتب هالأمرين واحد واحد:

/plugin marketplace add baitpait/dragon-ai-kit

/plugin install dragon@baitpait

وافق على التركيب لما يسألك، وبعدها سكّر Claude Code وافتحه من جديد.

## الخطوة 2: الصق هالبرومت (تنظيف التركيب اليدوي القديم إذا موجود)

```
ركّبت Plugin اسمه dragon. بدي أتأكد إنه ما في نسخ مكررة من تركيب يدوي قديم.

1. شوف إذا موجودين بـ ~/.claude/skills/ أي من هالمجلدات:
   production-ready، scenario-testing، clean-code-standards، arabic-rtl-ui،
   design-identity، monthly-maintenance، client-handover، project-memory،
   dragon-start، project-lifecycle، ai-mcp-security
2. شوف إذا ~/.claude/settings.json فيه hooks بتستدعي guard.sh أو run-tests.sh من ~/.claude/hooks/
3. إذا لقيت إشي منهم، اعرضلي القائمة واستنى موافقتي. بعد الموافقة:
   - انقل المجلدات (نقل، مش حذف) لـ ~/.claude/skills-backup-dragon/
   - شيل بس مدخلات guard.sh و run-tests.sh من settings.json، وخلّي كل إشي ثاني زي ما هو.
     اعرضلي settings.json النهائي قبل الحفظ.
4. بالآخر: تأكد إنه الـ Plugin مفعّل، واعرضلي أوامره (اللي بتبلّش بـ /dragon:).
```

## بعد التركيب: الأوامر الجاهزة

بأي مشروع، بتكتب الأمر مباشرة بدل ما تلصق برومت:

| الأمر | شو بيعمل |
| --- | --- |
| `/dragon:full-check` | فحص كامل قبل الإطلاق |
| `/dragon:fix-red` | تصليح الأحمر |
| `/dragon:claude-md` | تعريف المشروع للوكيل |
| `/dragon:feature وصف الميزة` | تجهيز ميزة جديدة |
| `/dragon:bug وصف الخطأ` | من خطأ لاختبار وتصليح |
| `/dragon:design` | هوية بصرية للمشروع |
| `/dragon:arabic-review` | مراجعة الواجهات العربية |
| `/dragon:maintenance` | الفحص الشهري |
| `/dragon:handover` | حزمة التسليم للزبون |
| `/dragon:memory` | تفعيل ذاكرة المشروع |
| `/dragon:enable-tests` | تفعيل حارس الاختبارات |
| `/dragon:release` | **تجهيز إصدار** لمشروع شغّال |
| `/dragon:smoke` | **فحص بعد النشر** (قراءة بس) |
| `/dragon:incident` | **لما يصير عطل أو حادثة** |
| `/dragon:upgrade` | **الترقيات وانتهاء الدعم** |
| `/dragon:portfolio` | **لوحة كل المشاريع** |
| `/dragon:lesson` | **الدرس بيرجع لـ Dragon** |
| `/dragon:ci` | **تفعيل الفحوصات التلقائية** على المشروع |
| `/dragon:schedules` | **المهام المجدولة** |
| `/dragon:dev-handover` | **حزمة تسليم للمبرمج** من تقارير الفحص |
| `/dragon:retest` | **إعادة فحص** البنود المصلّحة |
| `/dragon:qa` | **ضمان الجودة** قبل الإصدار أو التسليم |
| `/dragon:review` | **مراجعة تعديل قبل النشر** (5 وكلاء على الفرق) |
| `/dragon:start` | **من وين أبدأ:** بيسأل وبيكتشف وبيرتّب المسار |
| `/dragon:new-project` | مشروع جديد من الصفر (دورة المشروع) |
| `/dragon:threats` | فحص التهديدات حسب لغة المشروع |
| `/dragon:ai-check` | فحص الوكيل الذكي و MCP |
| `/dragon:gemini-check` | فحص استخدام Gemini (نص وصور وفيديو) |
| `/dragon:intel-refresh` | تحديث أخبار الثغرات (للمسؤول عن الريبو) |


## التحديث

لما ينزل تحديث على الريبو، اكتب:

/plugin marketplace update baitpait

وبعدها سكّر Claude Code وافتحه من جديد.
