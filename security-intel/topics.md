# قائمة المتابعة: كل المواضيع اللي بحثنا فيها

هاد الملف هو «ذاكرة البحث». وكيل التحديث بيمشي عليه بند بند، وبيدوّر على الجديد من آخر تاريخ مكتوب بملف CHANGELOG.md.

**الملفات اللي بيحدّثها الوكيل:**
- `security-intel/2026-threats.md`: التهديدات العامة
- `security-intel/languages.md`: حسب اللغة
- `ai-kits/mcp-and-agent/01-research.md` و `03-requirements.md` و `04-attack-tests.md` و `07-tools.md` و `08-firewalls.md` و `09-mcp-gateway.md`
- `security-intel/database-safety.md`
- `ai-kits/gemini/01-gemini-problems-solutions.md` و `02-user-prompts-and-shared-key.md`

---

## أ. الثغرات بالأطر اللي بنستخدمها

| الموضوع | وين ندوّر | شو نسجّل |
| --- | --- | --- |
| Next.js و React | https://github.com/vercel/next.js/security/advisories و https://react.dev/blog | أي ثغرة خطيرة، وأول إصدار فيه التصليح |
| Laravel و Livewire | https://github.com/livewire/livewire/security/advisories و https://github.com/laravel/framework/security/advisories | نفس الشي |
| WordPress والإضافات | https://wpscan.com و https://www.wordfence.com/threat-intel | الإضافات المشهورة اللي فيها ثغرات مستغلة |
| Flutter و Dart | https://github.com/flutter/flutter/security | |
| .NET و NuGet | https://github.com/dotnet/announcements/issues | |
| Python و Django | https://www.djangoproject.com/weblog/ | |
| قائمة الثغرات المستغلة فعليًا | https://www.cisa.gov/known-exploited-vulnerabilities-catalog | أي إضافة جديدة بتمس لغاتنا وأطرنا |

## ب. هجمات المكتبات (Supply Chain)

| الموضوع | وين ندوّر |
| --- | --- |
| ديدان npm (Shai-Hulud ونسخها) | Socket.dev، و Aikido، و StepSecurity، و Unit 42، و The Hacker News |
| PyPI و NuGet و Packagist و pub.dev | Sonatype، و ReversingLabs، و GitGuardian |
| هجمات على أدوات الذكاء الاصطناعي (Claude Code hooks، سيرفرات MCP خبيثة) | Socket.dev، و Snyk Labs |

## ج. الذكاء الاصطناعي و MCP

| الموضوع | وين ندوّر |
| --- | --- |
| مواصفات MCP وأمانها | https://modelcontextprotocol.io/specification و https://blog.modelcontextprotocol.io |
| OWASP للوكلاء و MCP | https://genai.owasp.org و https://cheatsheetseries.owasp.org/cheatsheets/MCP_Security_Cheat_Sheet |
| حقن الأوامر وحوادثه | https://simonwillison.net/tags/prompt-injection/ |
| أدوات الفحص (Snyk Agent Scan، Promptfoo، MCP Inspector، LlamaFirewall) | صفحات GitHub تبعهم: الإصدارات والتنبيهات |
| بوابات MCP (ContextForge وغيرها) | صفحات GitHub تبعهم + أي مقارنة مستقلة جديدة |
| جدران حماية الوكلاء (Composio Firewall والبدائل) | صفحاتهم الرسمية |
| تقييم الوكلاء (Evals) | https://www.anthropic.com/engineering |

## د. Gemini API

| الموضوع | وين ندوّر |
| --- | --- |
| النماذج اللي رح تنطفي | https://ai.google.dev/gemini-api/docs/deprecations |
| الأسعار | https://ai.google.dev/gemini-api/docs/pricing |
| الفوترة وسقف الصرف والمستويات | https://ai.google.dev/gemini-api/docs/billing |
| نوع المفاتيح وسياستها | https://ai.google.dev/gemini-api/docs/api-key و https://trufflesecurity.com/blog |
| الشروط وسياسة الاستخدام والمراقبة | https://ai.google.dev/terms و https://ai.google.dev/gemini-api/docs/usage-policies |
| الدول المسموحة (فلسطين لازم تضل فيها) | https://ai.google.dev/available_regions |
| الفيديو والصور وقيود الأشخاص | https://ai.google.dev/gemini-api/docs/video و https://discuss.ai.google.dev |
| سجل التغييرات | https://ai.google.dev/gemini-api/docs/changelog |
| حالات تعليق المشاريع والفواتير | https://discuss.ai.google.dev |

## هـ. الاختراقات العامة

| الموضوع | وين ندوّر |
| --- | --- |
| تقارير سنوية (Verizon DBIR وغيره) | لما يطلع تقرير جديد |
| سرقة الجلسات وبرامج السرقة | Okta، و CSA، و SpyCloud |
| قواعد بيانات مكشوفة (Supabase و Firebase) | UpGuard، و Supabase blog |
| هجمات المنطقة (DDoS وتشويه المواقع) | Radware، و Check Point، و Positive Technologies |
| الفدية والنسخ الاحتياطي | CISA advisories، و BleepingComputer |
| ثغرات المتصفحات والأنظمة اللي بنستخدمها | فقط إذا كانت «مستغلة فعليًا» |

## و. أدوات Anthropic اللي بنستخدمها

| الموضوع | وين ندوّر |
| --- | --- |
| Claude Code: ميزات الأمان، والـ Hooks، والـ Plugins | https://code.claude.com/docs و https://github.com/anthropics/claude-code/security/advisories |

---

## قواعد التصنيف

- **🔴 عاجل:** ثغرة مستغلة فعليًا بإطار أو مكتبة بنستخدمها، أو تغيير عند Google بيوقّف المنصة (نموذج بينطفي خلال 30 يوم، تغيير مفاتيح، تغيير شروط). **بينكتب بأول التقرير.**
- **🟠 مهم:** ثغرة خطيرة مش مستغلة لسا، أو هجوم جديد على مكتبات بنستخدم من نوعها.
- **🟡 للعلم:** أبحاث، وأدوات جديدة، وتغييرات صغيرة.

## إضافة موضوع جديد

أي موضوع جديد بنبحث فيه بالمحادثات بيتضاف هون، بنفس الشكل: الموضوع، ووين ندوّر، وشو نسجّل.
