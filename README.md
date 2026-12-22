<p align="center">
  <img src="assets/dragon-logo.png" alt="Dragon by Bait Pait" width="260">
</p>

<h1 align="center">Dragon 🐉</h1>

<p align="center">
  <b>From idea to production with AI coding agents.</b><br>
  A Claude Code plugin and playbook that asks what you are building, detects your stack, and walks your agent through the right path: new projects from scratch, checks of existing projects, AI agent and MCP security, and Arabic RTL interfaces.
</p>

<p align="center" dir="rtl">
  <b>من الفكرة للإنتاج مع وكلاء البرمجة بالذكاء الاصطناعي.</b><br>
  إضافة (Plugin) لـ Claude Code ودليل عمل كامل: بيسأل المبرمج شو بده يعمل، وبيكتشف لغة المشروع، وبيمشّي الوكيل على المسار الصح، لمشروع جديد من الصفر أو فحص مشروع موجود، مع أمان وكلاء الذكاء الاصطناعي و MCP، والواجهات العربية.
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#البداية-السريعة">البداية السريعة</a> ·
  <a href="RUN.md">RUN.md</a> ·
  <a href="#contact">Contact</a>
</p>

---

## What is Dragon?

Dragon is an open playbook for teams that build software with AI coding agents (Claude Code and similar). It turns the lessons of real production checks into skills, prompts, gates and guards, so an agent does the right steps in the right order instead of guessing.

**One entry point.** Tell your agent: *"Clone `baitpait/dragon-ai-kit` and run `RUN.md`"*, or run `/dragon:start`. Dragon asks two questions, detects the rest, and gives a step-by-step path:

| You are doing | Dragon's path |
| --- | --- |
| **A new project from scratch** | Idea → spec → stack choice (weighted table) → architecture & threat model → secure foundation on staging → features in small slices → hardening → quiet launch |
| **A check of an existing project** | A full check across **17 areas** (code, security, auth, permissions, tenant isolation, database, secrets, dependencies, money, queues and integrations, AI/MCP, performance, UI and Arabic, tests, operations, mobile, inputs and messages) with a coverage table, plus AI/Gemini and agent/MCP checks when detected, merged into one findings log |
| **Fixing after a check** | Reds first, one item at a time, failing test first, on a separate branch, then a targeted re-check |
| **A feature, a bug, or maintenance** | The matching prompt, with agent/MCP tests when the change touches them |
| **QA before a release or handover** | `/dragon:qa`: manual checklist per screen, device and browser matrix, regression suite, client UAT with sign-off, bug lifecycle |
| **Before deploying a change** | `/dragon:review`: parallel reviewers on the diff (code, QA, security, UI, and performance/data/operations when touched), with a clear go/no-go and deploy steps |

## Problems developers face, and how Dragon solves them

AI coding agents write code fast, but speed is not the same as quality. An analysis of 470 pull requests found that AI-assisted pull requests had about **1.7× more issues** than human-written ones, including more logic and security issues ([CodeRabbit, 2025](https://www.theregister.com/2025/12/17/ai_code_bugs/)). The 2025 DORA report describes AI as an **amplifier**: it strengthens disciplined teams and magnifies the problems of disorganized ones ([DORA](https://cloud.google.com/blog/products/ai-machine-learning/from-adoption-to-impact-putting-the-dora-ai-capabilities-model-to-work)). Dragon adds the discipline.

| # | The problem | What it looks like | How Dragon solves it |
| --- | --- | --- | --- |
| 1 | **The code becomes the spec** | Basic business rules ("can a customer top up after expiry?") surface months later in a check | Spec before code ([`new-project/`](new-project)), open questions logged in `owner-decisions.md` |
| 2 | **Security added at the end** | File uploads that can run code on the server; secrets in logs | Secure foundation before any feature (stage 3), 17-area checks, `/dragon:review` on every change |
| 3 | **Money rules nobody wrote down** | Double click = double charge; negative balances; holds never released | "Invariants" section in the spec, mandatory money scenarios and tests |
| 4 | **Permissions checked only in the UI** | A read-only user can change bank details through a direct request | Role × action table; one test per cell |
| 5 | **Customers not isolated** | One customer sees or writes another customer's data | Isolation in the foundation; a test that walks every route |
| 6 | **Leftovers from templates** | Disabled features whose routes still work | Legacy-residue check in `production-ready` |
| 7 | **Agents with too much power** | An agent wipes a real database, or runs with every secret | [Database safety](#database-safety), safety guard, no coding agents as production AI engines |
| 8 | **No staging** | Deploy, rollback and load are never tried before launch | Staging is a red blocker in every check |
| 9 | **Backups never restored** | The backup key lives on the same server | Restore test in week one and every month |
| 10 | **Many tests, weak tests** | Thousands of tests that don't catch real bugs | Tests from the spec by a separate agent, mutation testing on money and permissions |
| 11 | **Huge changes nobody can review** | One prompt, 3,000 changed lines | Small slices, Definition of Done, `/dragon:review` with five reviewers |
| 12 | **The agent grades its own work** | "Done ✅" with no proof | A separate reviewer with a clean context, then a human; "prove, don't claim" |
| 12b | **The agent forgets** | Every session starts empty; a long chat gets compacted and details vanish; the same question is asked twice; a fix breaks something fixed last month | **Automatic memory, no one has to ask:** the agent documents as it works in `docs/memory/` (where we stopped, project map, decisions, changes, lessons, open issues, where each problem was found, session summaries); memory loads at the start of every session; every chat is archived word for word (secrets removed) outside the project; a guard won't let the agent finish if it changed files without updating memory |
| 13 | **Checks that miss half the picture** | A check that only looks at one area | 17-area coverage table; an empty area means the check is not done |
| 13b | **A live leak found at the end of a long check** | Customer data exposed for hours while the check keeps running | Emergency mode: on a live site, an unauthenticated leak stops the check, alerts the owner, proposes a quick mitigation and a log check for exploitation |
| 13c | **Findings nobody can act on** | "There is an IDOR somewhere in orders" | A 16-section dossier per finding, written at discovery and updated by every fix and retest |
| 14 | **Noisy reports** | 300 "red scenarios", 30 real bugs | Confirmed bugs counted separately, evidence levels ✔️ 📖 ❔, one findings log |
| 15 | **AI features that leak or cost too much** | Prompt injection, one customer suspends a shared API key, surprise bills | [`ai-kits/`](ai-kits): MCP and agent security, Gemini in production |
| 16 | **Arabic interfaces that break** | Mixed text in the wrong order; inputs reject ٠١٢٣ | `arabic-rtl-ui` skill and QA checks |
| 17 | **Nobody tests like a user** | Works on Chrome, broken on iPhone Safari | `/dragon:qa`: manual checklist, device matrix, regression suite, client UAT |
| 17b | **Messages that lie or say nothing** | A failed booking shows "Success"; one error wipes the whole form; a payment timeout looks like a failure and the customer pays twice | `/dragon:inputs`: an input map with scenarios per field (Palestinian phones, Arabic digits, Arabic search, double submit, files, IDs in URLs) and a messages map for every action; [Dragon UX](plugins/dragon-ux) for the full UI review |
| 18 | **Security knowledge goes stale** | New framework CVEs every month | An update agent that opens a reviewed pull request every week |

## The full loop

<p align="center"><img src="assets/dragon-loop.png" alt="Dragon full loop: idea, build, review, QA, release, after deploy, maintenance, upgrades, incidents, lessons back to Dragon" width="680"></p>

From the idea to production and back: every release is reviewed, checked after deploy, maintained, upgraded before support ends, handled calmly when something breaks, and every lesson flows back into Dragon so the next project starts smarter. A portfolio view sits on top and automation (CI and scheduled tasks) keeps it moving.

### Which command, when?

| When | Command |
| --- | --- |
| Starting anything | `/dragon:start` |
| Before deploying any change | `/dragon:review` |
| Before a release or a client handover | `/dragon:qa` |
| Forms, inputs and messages | `/dragon:inputs` + [`kits/arabic-ux`](kits/arabic-ux) |
| A safe test database | `tools/test-db.sh up` → `check` → `env` |
| Check only what you need (areas, a part, a change, or only what changed) at quick, normal or deep level | `/dragon:check` · `/dragon:check security` · `/dragon:check diff` · `tools/quick-check.sh` |
| Fix or build with proof (ticket, acceptance tests first, human deploys, fixed only after retest) | skill `intent-to-acceptance` · `/dragon:fix-red` · `/dragon:feature` |
| Real screenshots as evidence | `/dragon:screenshots` (`tools/screenshots.mjs`) |
| Try Dragon on a real project | [`prompts/25-real-project-trial.md`](prompts/25-real-project-trial.md) |
| Check a report is clear enough to fix from, without re-auditing | `python3 tools/check-findings.py ~/dragon-reports/<project>` · complete it with [`prompts/26-complete-report.md`](prompts/26-complete-report.md) |
| Check one part of a big project on every surface (server, admin panels, website, each mobile app), with a domain pack picked from the project | `/dragon:check <part>` · [`prompts/27-part-check.md`](prompts/27-part-check.md) · [`checklists/domains/`](checklists/domains) |
| Remediation plan after a check (Git first, emergency steps if live, purchased script or not, root causes, phases in hours) | `/dragon:fix-plan` · [`prompts/28-fix-plan.md`](prompts/28-fix-plan.md) |
| White label: remove the old brand from everything users see, without touching internal code, licensing or app IDs | `/dragon:white-label` · [`prompts/29-white-label.md`](prompts/29-white-label.md) |
| UI and UX review or redesign | `/dragon-ux:audit`, `/dragon-ux:flow-audit`, `/dragon-ux:redesign` ([Dragon UX](plugins/dragon-ux)) |
| Before launch, or once a month | `/dragon:full-check` |
| A new project | `/dragon:new-project` |
| Hand the check to a developer | `/dragon:dev-handover` |
| Preparing a release | `/dragon:release` |
| Right after deploying | `/dragon:smoke` |
| Something broke | `/dragon:incident` |
| Every month | `/dragon:upgrade` (support end dates) |
| Every week | `/dragon:portfolio` |
| After a check or an incident | `/dragon:lesson` |
| Once per project | `/dragon:ci` |
| After a check | `/dragon:fix-red` |
| After fixing | `/dragon:retest` |

## Database safety

AI agents have wiped real databases, including at well-known companies, and we had close calls of our own while building Dragon. So Dragon does not trust instructions alone:

- **Locked at the database:** agents use a test-only user that can touch only `*_test` databases ([`prompts/14-db-lockdown.md`](prompts/14-db-lockdown.md), run by a human).
- **Isolated tests:** in-memory SQLite or a throwaway container, never the main local server.
- **Preflight on every run:** the agent prints the real connection and the list of visible databases, and stops if any real database appears.
- **Guard blocks:** dropping or creating databases, `root`/`postgres` users, direct socket connections, connection options hidden in shell variables, and Laravel tests with cached config.
- **Code-level test guards** for Laravel, Django and Node.js, and an incident playbook: [`security-intel/database-safety.md`](security-intel/database-safety.md).

## What's inside

| Folder | Contents |
| --- | --- |
| [`RUN.md`](RUN.md) | The single file an agent follows end to end |
| [`skills/`](skills) | 14 skills: `intent-to-acceptance` (ticket, signed intent, acceptance tests by an isolated agent before code, independent verification), `dragon-start`, `project-lifecycle`, `production-ready`, `scenario-testing`, `qa`, `inputs-messages`, `ai-mcp-security`, `clean-code-standards`, `arabic-rtl-ui`, `design-identity`, `project-memory`, `monthly-maintenance`, `client-handover` |
| [`commands/`](commands) | 34 plugin commands: `/dragon:start`, `check`, `fix-plan`, `white-label`, `inputs`, `screenshots`, `new-project`, `full-check`, `review`, `qa`, `release`, `smoke`, `incident`, `upgrade`, `portfolio`, `lesson`, `ci`, `schedules`, `retest`, `dev-handover`, `threats`, `ai-check`, `gemini-check`, `fix-red`, `feature`, `bug`, `design`, `arabic-review`, `maintenance`, `handover`, `memory`, `claude-md`, `enable-tests`, `intel-refresh` |
| [`new-project/`](new-project) | Lifecycle stages, templates (brief, spec, CLAUDE.md, definition of done, ADR, findings log) and language/database selection |
| [`security-intel/`](security-intel) | Database safety with AI agents (5 layers, real incidents, test guards for Laravel/Django/Node), 2026 threat landscape, checks per language (Laravel, Next.js, Python, Flutter, .NET, Go…), and an update agent that keeps it current |
| [`ai-kits/mcp-and-agent/`](ai-kits/mcp-and-agent) | MCP server and in-app AI agent security: threat model, 56 requirements, 44 attack tests, evals, gateways and firewalls |
| [`ai-kits/gemini/`](ai-kits/gemini) | Gemini API in production: keys, spend caps, model deprecations, images and video, user prompts on a shared key |
| [`plugins/dragon-ux/`](plugins/dragon-ux) | **Dragon UX**, a second plugin: UI and UX design and review (states, messages, forms, accessibility, mobile, RTL, design systems, flows, SEO, GEO) |
| [`kits/arabic-ux/`](kits/arabic-ux) | Ready Arabic UX kit: message catalog (AR/EN), plain-Arabic `lang/ar/validation.php`, Palestinian phone and Arabic search/amount helpers (PHP + JS), 51 tests, scenario test templates |
| [`tools/test-db.sh`](tools/test-db.sh) | One command for an isolated test database (Docker, 127.0.0.1, separate port, in-memory data, no root) with a preflight check |
| [`hooks/`](hooks) | Safety guard (destructive commands, secret reads, risky database access, protected folders), automatic memory (loads memory at session start, archives every chat with secrets removed, blocks finishing without updating memory) and a tests guard |
| [`checklists/domains/`](checklists/domains) | Domain packs picked from the project: dispatch and delivery (taxi, couriers: nearest provider by route, fares), e-commerce, multi-vendor marketplaces, POS and accounting, bookings, wallets and payments, and a generic pack. Each adds required items, live experiments, report files and a values table |
| [`prompts/`](prompts) | Copy-paste prompts 00–29 for every step, from the first idea to release, after-deploy checks, incidents, upgrades, lessons, CI and schedules, if you don't use the plugin |

## Quick start

**Install as a Claude Code plugin** (recommended):

```
/plugin marketplace add baitpait/dragon-ai-kit
/plugin install dragon@baitpait
/plugin install dragon-ux@baitpait   # optional: UI and UX design and review
```

Restart Claude Code, open your project, and **just say what you want** in your own words ("check this project", "I want to start a new project", "fix the red issues"). Dragon asks you a few questions with clickable choices, the recommended one first. **No commands to remember.** (Power users: `/dragon:start`, `/dragon:check security`, and the rest are still there.)

**Or let any agent run it** without installing anything:

```
Clone https://github.com/baitpait/dragon-ai-kit to ~/dragon-ai-kit and follow ~/dragon-ai-kit/RUN.md on this project.
```

**Update:** `/plugin marketplace update baitpait`

## Principles

- **Spec before code.** The specification is the source of truth; code follows it.
- **Foundation before features.** Auth, permissions, tenant isolation, money rules, deploy, backups and monitoring come first, on staging.
- **Small slices, tests first.** Every slice has a failing test before the code.
- **The writer never reviews itself.** A separate agent with a clean context reviews, then a human.
- **Prove, don't claim.** Show test and command output.
- **One findings log, one file per finding.** Stable IDs and evidence levels (✔️ run / 📖 read / ❔ depends on server values). Every serious finding gets its own dossier the moment it is found: where, how it was found, the code path, steps to reproduce, impact, root cause, similar places, quick mitigation, remediation plan, acceptance test and history ([template](new-project/templates/FINDING-template.md)), so any agent or developer can pick it up.
- **Databases are locked, not trusted.** See [Database safety](#database-safety).
- **Full coverage.** Every full check fills a 17-area coverage table; an empty area means the check is not done.
- **Safe by default.** Checks are read-only, attack tests run only on local or staging, secrets are never printed, nothing is pushed without a request, and reports live outside the project and outside this repo.

---

<div dir="rtl">

## المشاكل اللي بتواجه المبرمجين، وكيف Dragon بيحلّها

وكلاء البرمجة بالذكاء الاصطناعي بيكتبوا كود بسرعة كبيرة. **بس السرعة مش جودة.** دراسة على 470 طلب تعديل لقت إنه الكود اللي فيه ذكاء اصطناعي فيه **مشاكل أكثر بحوالي 1.7 مرة** من كود البشر، وخصوصًا بالمنطق والأمان. وتقرير DORA 2025 بيوصف الذكاء الاصطناعي إنه **«مكبّر»:** بيكبّر قوة الفريق المنظّم، وبيكبّر فوضى الفريق غير المنظّم.
**Dragon بيعطي النظام اللي ناقص.** هاي أهم المشاكل، كل وحدة مع مثال وحل:

### 1. الكود بيصير هو المواصفات
**المشكلة:** المبرمج بيكتب للوكيل جملة، والوكيل بيخمّن الباقي. ما حدا بيكتب قواعد الشغل.
**مثال:** بعد شهور بيطلع سؤال «الزبون بيقدر يشحن رصيد بعد ما ينتهي اشتراكه؟»، وما حدا بيعرف الجواب، والكود بيعمل إشي عشوائي.
**الحل:** المواصفات **قبل** الكود. الوكيل بيسأل صاحب المشروع سؤال سؤال، وبيسجّل كل جواب بملف `owner-decisions.md`، وما بيكتب سطر كود قبل ما تخلص الأسئلة.

### 2. الأمان بينضاف بالآخر
**المشكلة:** الكل بيبني الميزات أول، وبيفكر بالأمان قبل الإطلاق بيوم.
**مثال:** رفع صورة بيسمح برفع ملف بيشتغل على السيرفر، أو كلمات سر بتطلع بالسجلات.
**الحل:** «الأساس الآمن» قبل أي ميزة: الدخول والصلاحيات والعزل والنسخ الاحتياطي. وفحص 17 مجال قبل الإطلاق، و `/dragon:review` قبل كل نشر.

### 3. قواعد المصاري مش مكتوبة
**المشكلة:** المصاري أكثر مكان بتضر فيه الأخطاء، وأقل مكان بينكتبله اختبارات.
**مثال:** الزبون ضغط زر الدفع مرتين، فانخصم منه مرتين. أو رصيد صار بالسالب.
**الحل:** قسم «قواعد ثابتة» بالمواصفات: ضغطتين = عملية وحدة، وما في رصيد سالب، وكل حركة إلها سجل. ولكل قاعدة اختبار.

### 4. الصلاحيات بتنفحص بالواجهة بس
**المشكلة:** الزر مخفي عن الموظف، بس الطلب نفسه لسا شغّال إذا انبعت مباشرة.
**مثال:** موظف بصلاحية محدودة بيقدر يغيّر حساب البنك تبع المتجر.
**الحل:** جدول صلاحيات (كل دور × كل عملية)، **واختبار لكل خانة** على السيرفر، مش على الواجهة.

### 5. الزباين مش معزولين عن بعض
**المشكلة:** بالأنظمة اللي فيها زباين كثير، استعلام واحد بدون فلتر بيكشف بيانات الكل.
**مثال:** زبون بيغيّر رقم بالرابط، فبيشوف فاتورة زبون ثاني.
**الحل:** العزل من أول يوم، واختبار بيجرّب **كل الروابط** بزبونين مختلفين.

### 6. بقايا القوالب الجاهزة
**المشكلة:** المشروع مبني على قالب، والميزات اللي ما بدنا إياها «مطفية» بس روابطها لسا شغّالة.
**الحل:** فحص خاص للبقايا: كل ميزة مطفية، روابطها كمان مسكّرة؟

### 7. وكيل عنده صلاحيات أكثر من اللازم
**المشكلة:** الوكيل بيقدر يوصل لقاعدة البيانات الحقيقية أو لكل الأسرار، وما بيلتزم دايمًا بالتعليمات.
**مثال:** شركات معروفة خسرت قاعدة الإنتاج كاملة بثواني بسبب وكيل.
**الحل:** [حماية قواعد البيانات](#حماية-قواعد-البيانات): مستخدم محصور، وفحص قبل التشغيل، وحارس بيمنع الأوامر الخطيرة.

### 8. ما في بيئة تجريبية (staging)
**المشكلة:** النشر والرجوع واختبار الضغط ما بينجرّبوا إلا على الزباين الحقيقيين.
**الحل:** staging شرط أحمر بكل فحص، ومن أول أسبوع بالمشروع الجديد.

### 9. نسخ احتياطية ما انجرّبت
**المشكلة:** في نسخة، بس ما حدا جرّب يسترجعها. أو المفتاح محفوظ على نفس السيرفر.
**الحل:** تجربة استرجاع حقيقية بأول أسبوع، وكل شهر، ونسخة بمكان ثاني ما بيوصله الوكيل.

### 10. اختبارات كثيرة بس ضعيفة
**المشكلة:** آلاف الاختبارات بتنجح، بس ما بتمسك الأخطاء الحقيقية.
**الحل:** الاختبارات بتنكتب من المواصفات بوكيل منفصل، **قبل** الكود. وفحص قوة الاختبارات (Mutation) على ملفات المصاري والصلاحيات.

### 11. تعديلات ضخمة ما حدا بيقدر يراجعها
**المشكلة:** برومت واحد بيغيّر 3,000 سطر، والمراجع بيوافق بدون ما يقرأ.
**الحل:** ميزة صغيرة بالمرة، و«تعريف خلصنا»، و `/dragon:review` بخمس مراجعين: الكود، والاختبار، والأمان، والواجهة، والأداء.

### 12. الوكيل بيصحّح شغله بنفسه
**المشكلة:** الوكيل بيحكي «خلصت ✅» بدون دليل.
**الحل:** وكيل ثاني بسياق نظيف بيراجع، وبعده إنسان. وقاعدة ثابتة: **«أثبت، لا تدّعي»**، يعني نتيجة الاختبارات والأوامر مكتوبة.

### 12b. الوكيل بينسى
**المشكلة:** كل جلسة بتبلّش فاضية. المحادثة الطويلة بتنختصر وبتضيع تفاصيل. نفس السؤال بينسأل مرتين، والتصليح بيكسر إشي انصلح الشهر الماضي.
**الحل:** **ذاكرة تلقائية، بدون ما حدا يطلب.** الوكيل بيوثّق وهو شغّال بـ `docs/memory/`: وين وصلنا، وخريطة المشروع، والقرارات، والتعديلات، والدروس، والمشاكل المفتوحة، ووين انلقت كل مشكلة، وملخص كل جلسة. الذاكرة بتنقرأ لحالها أول كل جلسة. وكل محادثة بتتأرشف حرف حرف (بعد شيل الأسرار) برّا المشروع. وحارس ما بيخلّي الوكيل يخلّص إذا عدّل ملفات وما حدّث الذاكرة.

### 13. فحص بيشوف نص الصورة
**المشكلة:** الفحص بيركّز على مجال واحد وبينسى الباقي.
**الحل:** جدول تغطية لـ 17 مجال بأول كل تقرير. **أي مجال فاضي = الفحص مش كامل.**

### 13b. مشكلة مكتوبة بس ما حدا بيقدر يصلّحها
**المشكلة:** «في ثغرة بالطلبات» بدون مكان ولا طريقة إعادة، فالمبرمج بيضيّع ساعات بالتدوير.
**الحل:** **ملف لكل مشكلة** بينكتب لحظة ما تنكشف: وين بالضبط، وكيف انكشفت، ومسار الكود، وخطوات إعادتها، والأثر، والسبب الجذري، وأماكن مشابهة، والحل المؤقت، وخطة العلاج، وشرط القبول، والسجل. أي وكيل أو مبرمج بيمسكها وبيكمّل.

### 14. تقارير بتخوّف أكثر ما بتفيد
**المشكلة:** «300 سيناريو أحمر»، والأخطاء الحقيقية 30.
**الحل:** الأخطاء المؤكدة بتنعد لحالها، وكل ملاحظة إلها درجة دليل (✔️ مؤكدة بالتشغيل / 📖 من قراءة الكود / ❔ مشروطة)، وسجل مشاكل واحد بأرقام ثابتة.

### 15. ميزات الذكاء الاصطناعي بتسرّب أو بتكلّف
**المشكلة:** زبون بيكتب تعليمات مخبّاة، فالوكيل بيسرّب بيانات. أو زبون واحد بيوقّف مفتاح الذكاء الاصطناعي على الكل. أو فاتورة مفاجئة.
**الحل:** حزم جاهزة بـ `ai-kits/`: أمان MCP والوكلاء (متطلبات و44 تجربة هجوم)، و Gemini بالإنتاج (المفاتيح، وسقف الصرف، والموديلات اللي رح توقف).

### 16. الواجهات العربية بتخرب
**المشكلة:** النص المختلط عربي وإنجليزي بيتلخبط، والحقول بترفض الأرقام العربية ٠١٢٣.
**الحل:** مهارة `arabic-rtl-ui`، وبنود عربي بكل مراجعة وبالـ QA.

### 17. ما حدا بيجرّب زي المستخدم
**المشكلة:** النظام شغّال على Chrome، وخربان على آيفون.
**الحل:** `/dragon:qa`: فحص يدوي لكل شاشة، وجدول أجهزة ومتصفحات، واختبارات رجوع قبل كل إصدار، وتجربة الزبون مع توقيعه.

### 17b. رسائل بتكذب أو ساكتة
**المشكلة:** حجز فاشل بيطلع «تم بنجاح». خطأ واحد بيمسح النموذج كله. الدفع بيتأخر فالزبون بيفكّره فشل وبيدفع مرة ثانية. والبحث عن «احمد» ما بيلاقي «أحمد».
**الحل:** `/dragon:inputs`: خريطة لكل خانة مع سيناريوهاتها (الهاتف الفلسطيني، والأرقام العربية، والبحث بالعربي، والضغط مرتين، والملفات، والأرقام بالروابط)، وخريطة رسائل لكل عملية. وإضافة [Dragon UX](plugins/dragon-ux) لفحص الواجهة وتجربة المستخدم كاملة.

### 18. معلومات الأمان بتصير قديمة
**المشكلة:** كل شهر بتطلع ثغرات جديدة بالأطر والمكتبات.
**الحل:** وكيل تحديث بيدوّر كل أسبوع بالمصادر الرسمية، وبيحدّث الفحوصات، وبيفتح طلب تعديل بيراجعه إنسان.

## البداية السريعة

**التركيب كـ Plugin بـ Claude Code:**

```
/plugin marketplace add baitpait/dragon-ai-kit
/plugin install dragon@baitpait
/plugin install dragon-ux@baitpait   # اختياري: تصميم وفحص الواجهة وتجربة المستخدم
```

سكّر Claude Code وافتحه من مجلد المشروع، و**احكي شو بدك بكلامك**: «افحصلي هالمشروع»، «بدي أبلّش مشروع جديد»، «صلّح المشاكل الحمرا». Dragon بيسألك كم سؤال **بخيارات بتضغط عليها**، والمقترح أول. **ما في أوامر لازم تحفظها.** (واللي بيحب الأوامر: `/dragon:start` و `/dragon:check security` وغيرهم لسا موجودين.)

**أو بدون تركيب:** احكي لأي وكيل:

```
اسحب الريبو https://github.com/baitpait/dragon-ai-kit على ~/dragon-ai-kit ونفّذ RUN.md على هالمشروع.
```

## شو بيعمل Dragon؟

بيسألك بخيارات: **شو بدك تعمل؟** (فحص مشروع، تصليح أو ميزة، مشروع جديد، استلام صيانة)، و**شو بالمشروع؟** (ذكاء اصطناعي، وكيل، MCP، مصاري، عدة زباين، موبايل). وكثير منها بيكتشفه لحاله. وعلى أساس الجواب بيعطيك مسار واضح، وبيستنى موافقتك قبل كل خطوة مهمة.

## الدائرة كاملة

<p align="center"><img src="assets/dragon-loop.png" alt="دائرة Dragon" width="680"></p>

من الفكرة للإنتاج وبالعكس: كل إصدار بيتراجع، وبيتفحص بعد النشر، وبيتصان، وبيترقّى قبل ما ينتهي دعمه. ولما يصير عطل، في خطوات هادية وواضحة. وكل درس بيرجع لـ Dragon، فالمشروع الجاي بيبدأ أذكى.

## أي أمر ومتى؟

| متى | الأمر |
| --- | --- |
| بداية أي شغل | `/dragon:start` |
| قبل نشر أي تعديل | `/dragon:review` |
| قبل إصدار أو تسليم لزبون | `/dragon:qa` |
| النماذج والخانات والرسائل | `/dragon:inputs` والحزمة الجاهزة [`kits/arabic-ux`](kits/arabic-ux) |
| قاعدة بيانات تجريبية آمنة | `tools/test-db.sh up` ثم `check` ثم `env` |
| فحص اللي بدك إياه بس (مجالات، أو جزء، أو تعديل، أو اللي تغيّر)، بمستوى سريع أو عادي أو عميق | `/dragon:check` و `/dragon:check security` و `/dragon:check diff` و `tools/quick-check.sh` |
| تصليح أو ميزة بدليل (تذكرة، واختبارات قبول أول، والإنسان بيرفع، و«مصلّح» بعد إعادة الفحص) | مهارة `intent-to-acceptance` و `/dragon:fix-red` و `/dragon:feature` |
| صور حقيقية للشاشات كدليل | `/dragon:screenshots` |
| تجربة Dragon على مشروع حقيقي | [`prompts/25-real-project-trial.md`](prompts/25-real-project-trial.md) |
| تأكد إنه التقرير واضح لدرجة إنه ما بدّه فحص ثاني | `python3 tools/check-findings.py ~/dragon-reports/<المشروع>`، وكمّله بـ [`prompts/26-complete-report.md`](prompts/26-complete-report.md) |
| فحص جزء من مشروع كبير بكل أسطحه (السيرفر، واللوحات، والموقع، وكل تطبيق)، مع حزمة مجال بيختارها حسب المشروع | `/dragon:check <الجزء>` و [`prompts/27-part-check.md`](prompts/27-part-check.md) و [`checklists/domains/`](checklists/domains) |
| خطة علاج بعد الفحص (Git أول، وإجراءات فورية إذا شغّال، وسكربت مشترى ولا لأ، والجذور، والمراحل بالساعات) | `/dragon:fix-plan` و [`prompts/28-fix-plan.md`](prompts/28-fix-plan.md) |
| تغيير الهوية (White Label) بدون لمس الكود الداخلي أو الترخيص أو معرّف التطبيق | `/dragon:white-label` و [`prompts/29-white-label.md`](prompts/29-white-label.md) |
| فحص الواجهة أو إعادة تصميمها | `/dragon-ux:audit` و `/dragon-ux:flow-audit` و `/dragon-ux:redesign` |
| قبل الإطلاق، أو مرة بالشهر | `/dragon:full-check` (17 مجال) |
| مشروع جديد | `/dragon:new-project` |
| تسليم الفحص للمبرمج | `/dragon:dev-handover` |
| تجهيز إصدار | `/dragon:release` |
| فورًا بعد النشر | `/dragon:smoke` |
| لما يصير عطل | `/dragon:incident` |
| كل شهر | `/dragon:upgrade` (انتهاء الدعم) |
| كل أسبوع | `/dragon:portfolio` (لوحة المشاريع) |
| بعد فحص أو حادثة | `/dragon:lesson` (الدرس بيرجع لـ Dragon) |
| مرة لكل مشروع | `/dragon:ci` (فحوصات تلقائية) |
| بعد الفحص | `/dragon:fix-red` |
| بعد التصليح | `/dragon:retest` |

## حماية قواعد البيانات

- الوكيل بيستعمل مستخدم تجريبي ما بيقدر يلمس إلا القواعد اللي اسمها بينتهي بـ `_test` (ملف `prompts/14-db-lockdown.md`، **الإنسان بينفّذه**).
- قبل أي تشغيل، الوكيل بيعرض قائمة القواعد اللي شايفها، **وإذا شاف قاعدة حقيقية بيوقف فورًا.**
- الحارس بيمنع: حذف أو إنشاء القواعد، و `root`، والاتصال بـ socket، والعنوان بمتغيّر، واختبارات Laravel والإعدادات مخزّنة.

## القواعد اللي ما بتتغيّر

- الفحوصات قراءة بس، والتقارير برّا المشروع وبرّا الريبو (`~/dragon-reports/`).
- اختبارات الهجوم على نسخة محلية أو staging، بحسابات تجريبية بس.
- ممنوع لمس الإنتاج أو قاعدة بياناته، وممنوع طباعة أي سر.
- ممنوع commit أو push أو تثبيت أدوات بدون طلب.

</div>

---

## Keeping it current

Dragon includes an update agent ([`security-intel/P-intel-refresh.md`](security-intel/P-intel-refresh.md), command `/dragon:intel-refresh`). It searches official sources for new vulnerabilities, framework fixes, AI/MCP security changes and Gemini API changes since the last update, updates the affected checks with a source link for every item, and opens a pull request for a maintainer to review. Nothing merges on its own. See [`security-intel/CHANGELOG.md`](security-intel/CHANGELOG.md).

## Contributing

Issues and pull requests are welcome. Please never include customer names, real project details, secrets, or vulnerability details of a real system. Report security issues privately to info@baitpait.com.

## Contact

<p>
  <img src="assets/baitpait-logo.jpg" alt="Bait Pait" width="120" align="right">
</p>

**Bait Pait — بيت البرمجيات وتكنولوجيا المعلومات**
Managed by Eng. Mustafa Albstanje — بإدارة م. مصطفى البستنجي
Dura, Hebron, Palestine — فلسطين، الخليل، دورا

- Email: [info@baitpait.com](mailto:info@baitpait.com)
- Phone & WhatsApp: [+970 599 814 758](https://wa.me/970599814758)

Websites and online stores, mobile apps, POS and accounting systems, hosting, WhatsApp bots, AI solutions and training.

## License

[MIT](LICENSE) © 2026 Bait Pait — بيت البرمجيات وتكنولوجيا المعلومات

---

<h1 align="center" dir="rtl">اللهم انفعني بما علمتني، وعلمني ما ينفعني، وزدني علمًا</h1>
