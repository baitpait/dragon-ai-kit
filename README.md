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
| **A check of an existing project** | A full check across **16 areas** (code, security, auth, permissions, tenant isolation, database, secrets, dependencies, money, queues and integrations, AI/MCP, performance, UI and Arabic, tests, operations, mobile) with a coverage table, plus AI/Gemini and agent/MCP checks when detected, merged into one findings log |
| **Fixing after a check** | Reds first, one item at a time, failing test first, on a separate branch, then a targeted re-check |
| **A feature, a bug, or maintenance** | The matching prompt, with agent/MCP tests when the change touches them |
| **QA before a release or handover** | `/dragon:qa`: manual checklist per screen, device and browser matrix, regression suite, client UAT with sign-off, bug lifecycle |
| **Before deploying a change** | `/dragon:review`: parallel reviewers on the diff (code, QA, security, UI, and performance/data/operations when touched), with a clear go/no-go and deploy steps |

### Which command, when?

| When | Command |
| --- | --- |
| Starting anything | `/dragon:start` |
| Before deploying any change | `/dragon:review` |
| Before a release or a client handover | `/dragon:qa` |
| Before launch, or once a month | `/dragon:full-check` |
| A new project | `/dragon:new-project` |
| After a check | `/dragon:fix-red` |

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
| [`skills/`](skills) | 12 skills: `dragon-start`, `project-lifecycle`, `production-ready`, `scenario-testing`, `qa`, `ai-mcp-security`, `clean-code-standards`, `arabic-rtl-ui`, `design-identity`, `project-memory`, `monthly-maintenance`, `client-handover` |
| [`commands/`](commands) | 19 plugin commands: `/dragon:start`, `new-project`, `full-check`, `review`, `qa`, `threats`, `ai-check`, `gemini-check`, `fix-red`, `feature`, `bug`, `design`, `arabic-review`, `maintenance`, `handover`, `memory`, `claude-md`, `enable-tests`, `intel-refresh` |
| [`new-project/`](new-project) | Lifecycle stages, templates (brief, spec, CLAUDE.md, definition of done, ADR, findings log) and language/database selection |
| [`security-intel/`](security-intel) | Database safety with AI agents (5 layers, real incidents, test guards for Laravel/Django/Node), 2026 threat landscape, checks per language (Laravel, Next.js, Python, Flutter, .NET, Go…), and an update agent that keeps it current |
| [`ai-kits/mcp-and-agent/`](ai-kits/mcp-and-agent) | MCP server and in-app AI agent security: threat model, 56 requirements, 44 attack tests, evals, gateways and firewalls |
| [`ai-kits/gemini/`](ai-kits/gemini) | Gemini API in production: keys, spend caps, model deprecations, images and video, user prompts on a shared key |
| [`hooks/`](hooks) | Safety guard (destructive commands, secret reads, risky database access, protected folders) and a tests guard |
| [`prompts/`](prompts) | Copy-paste prompts 00–14 for every step (including change review and database lockdown), if you don't use the plugin |

## Quick start

**Install as a Claude Code plugin** (recommended):

```
/plugin marketplace add baitpait/dragon-ai-kit
/plugin install dragon@baitpait
```

Restart Claude Code, open your project, and run:

```
/dragon:start
```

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
- **One findings log.** Stable IDs and evidence levels (✔️ run / 📖 read / ❔ depends on server values).
- **Databases are locked, not trusted.** See [Database safety](#database-safety).
- **Full coverage.** Every full check fills a 16-area coverage table; an empty area means the check is not done.
- **Safe by default.** Checks are read-only, attack tests run only on local or staging, secrets are never printed, nothing is pushed without a request, and reports live outside the project and outside this repo.

---

<div dir="rtl">

## البداية السريعة

**التركيب كـ Plugin بـ Claude Code:**

```
/plugin marketplace add baitpait/dragon-ai-kit
/plugin install dragon@baitpait
```

سكّر Claude Code وافتحه، وبعدين بأي مشروع اكتب: `/dragon:start`

**أو بدون تركيب:** احكي لأي وكيل:

```
اسحب الريبو https://github.com/baitpait/dragon-ai-kit على ~/dragon-ai-kit ونفّذ RUN.md على هالمشروع.
```

## شو بيعمل Dragon؟

بيسألك سؤالين: **شو نوع الشغل؟** (مشروع جديد، فحص مشروع موجود، تصليح بعد فحص، ميزة أو خطأ أو صيانة)، و**شو بالمشروع؟** (ذكاء اصطناعي، وكيل، MCP، مصاري، عدة زباين، موبايل). وكثير منها بيكتشفه لحاله. وعلى أساس الجواب بيعطيك مسار واضح، وبيستنى موافقتك قبل كل خطوة مهمة.

## أي أمر ومتى؟

| متى | الأمر |
| --- | --- |
| بداية أي شغل | `/dragon:start` |
| قبل نشر أي تعديل | `/dragon:review` |
| قبل إصدار أو تسليم لزبون | `/dragon:qa` |
| قبل الإطلاق، أو مرة بالشهر | `/dragon:full-check` (16 مجال) |
| مشروع جديد | `/dragon:new-project` |
| بعد الفحص | `/dragon:fix-red` |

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
