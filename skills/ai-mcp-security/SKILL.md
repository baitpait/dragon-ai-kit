---
name: ai-mcp-security
description: Security rules for the platform's staff MCP server (one employee managing many customer accounts through an AI assistant) and the in-platform AI agent (الوكيل الداخلي). Use when writing, changing or reviewing any MCP tool, MCP auth, in-platform agent prompt or tool, AI output rendering, memory/RAG, or AI cost limits in any multi-tenant platform.
---

# قواعد أمان الـ MCP والوكيل الداخلي (المنصة)

المرجع الكامل: `~/dragon-ai-kit/ai-kits/mcp-and-agent/03-requirements.md`. اقرأه قبل أي تعديل كبير.

## المبدأ
النموذج ما بيقدر يفرّق بشكل مضمون بين «أمر» و«بيانات». الحماية **بالكود والتصميم**، مش بجملة بالبرومت. أي حل لبند خطير «بالبرومت بس» = مرفوض.

## قبل ما تكتب أو تعدّل أداة MCP
1. رقم الزبون **من الحالة المحفوظة بالسيرفر أو من التوكن** (بعد `select_customer`)، وممنوع تاخذه من مدخلات الأداة. ومواصفات MCP 2026-07-28 ما فيها جلسات، فلا تعتمد على `Mcp-Session-Id`.
2. أداة وحدة = عمل واحد، و Schema صارمة بدون حقول زيادة.
3. ممنوع: SQL حر، أو shell، أو «نفّذ أي API»، أو أداة على «كل الزبائن».
4. أدوات الكتابة: معاينة أول (اسم الزبون + القيم كاملة) وبعدها تنفيذ برقم تأكيد. حد أقصى للعمليات الجماعية.
5. نص كتبه زبون بيرجع ملفوف: `<customer_content customer_id="…" trust="untrusted">`، وبدون بيانات زبائن ثانيين بنفس الرد.
6. رجّع الحقول اللازمة بس.
7. سجّل كل استدعاء: الموظف، والزبون، والأداة، والقيم بدون أسرار، والنتيجة، وإنه «عبر مساعد ذكاء اصطناعي».
8. التوكن: لكل موظف، قصير العمر، بينفحص بكل طلب مع الـ audience. ممنوع Token Passthrough.

## قبل ما تكتب أو تعدّل الوكيل الداخلي
1. هوية وصلاحيات الزبون المسجّل بس. الذاكرة والـ RAG والكاش مفلترة بالزبون.
2. التعليمات السرية بالـ Git، وما فيها أسرار أو أسماء زبائن (شوف `05-agent-system-prompt.md`).
3. الملفات والروابط والصفحات ملفوفة كمحتوى مش موثوق.
4. العرض: ممنوع HTML أو JS بيتنفذ. صور Markdown بس من دومينات المنصة.
5. النشر باسم الزبون = معاينة وضغطة موافقة منه.
6. حد للتكلفة والرسائل لكل زبون، وحد لخطوات الأدوات، ومهلة.
7. أي تعديل على البرومت أو النموذج أو الأدوات = شغّل الـ Evals قبل النشر.

## افحص «الثلاثي القاتل» بكل تغيير
إذا تغييرك خلّى أي وكيل عنده بنفس الوقت: بيانات خاصة + محتوى مش موثوق + طريقة تطلّع لبرّا ← وقّف واحكي لـ المالك قبل ما تكمّل.

## قواعد الشغل
- إذا المشروع جوا المجلد المحمي: اسأل قبل أي تعديل أو إنشاء ملف.
- ممنوع لمس الإنتاج أو `.env` أو طباعة أسرار.
- اكتب اختبار للبند قبل التصليح.
- لا commit ولا push إلا بطلب.


## Production AI engine rule
Never use a coding agent (Cursor, Claude Code, Codex or any agent with tools, file or shell access) as the engine that serves customers. Customer-facing AI is a plain API call with no tools, through one `ai-provider` layer. If tools are truly needed: an isolated sandbox, `tools` explicitly empty or allow-listed, and an environment allow-list instead of the full environment.

## طريقة السؤال
أي سؤال للمستخدم أو بوابة موافقة: **بأداة الأسئلة (AskUserQuestion)**، من سؤال لـ 4 بالمرة، ولكل سؤال من 2 لـ 4 خيارات قصيرة من المشروع نفسه، والمقترح أول. ما تطلب منه يكتب أوامر. وإذا الأداة مش متوفرة، قائمة مرقّمة.
