<p align="center"><img src="../../assets/dragon-logo.png" width="120" alt="Dragon"></p>

<h1 align="center">Dragon UX</h1>
<p align="center"><b>UI and UX design, review and fixing for AI coding agents. Part of the Dragon family by Bait Pait.</b></p>
<p align="center" dir="rtl"><a href="README-ar.md">الشرح بالعربي</a></p>

Dragon UX helps Claude Code build and review interfaces the way a careful product designer would: clear states and messages, forms that keep the user's input, accessibility (WCAG 2.2 AA), mobile and responsive layouts, any language and direction (Arabic RTL included), design systems, user flows, SEO and AI-search visibility (GEO).

It works alone, and Dragon uses it automatically when both are installed (area 17 «inputs and messages», UI review, QA).

## Install

```text
/plugin marketplace add baitpait/dragon-ai-kit
/plugin install dragon-ux@baitpait
```

Update: `/plugin marketplace update baitpait`. No npm install needed. No hooks, no MCP servers, no keys, no external services. Its helper scripts write only inside `.dragon-ux/` in your project.

## Use

Just talk normally: "redesign this page", "review checkout, report only", "check the error and success messages in the signup form", "add mobile filters using existing components". The core skill (`dragon-ux`) understands short UI requests. Or call a command directly:

| Command | What it does |
| --- | --- |
| `/dragon-ux:a11y-audit` | Audit affected accessibility criteria with bounded evidence |
| `/dragon-ux:assets` | Select licensed icons, brand marks, illustrations and photography for this product |
| `/dragon-ux:audit` | Audit scoped UI with quick deep and bounded safe or review fix modes |
| `/dragon-ux:design-spec` | Produce an implementation-ready visual and behavior spec |
| `/dragon-ux:design` | Design components pages and systems using scoped compiled decisions |
| `/dragon-ux:diagnose` | Find evidence-backed UI problems and their causes |
| `/dragon-ux:flow-audit` | Inspect main, interrupted and recovery paths using safe data |
| `/dragon-ux:fonts` | Select or audit context-fitting typography, scripts, font loading and fallback |
| `/dragon-ux:geo` | Audit, plan, implement or validate public AI discovery with provider-specific evidence |
| `/dragon-ux:ia` | Generate, review, improve or document task, feature, role or app information architecture |
| `/dragon-ux:illustrations` | Search verify add recolor or audit scoped illustration assets |
| `/dragon-ux:knowledge` | Retrieve compact offline attributed design rules and alternatives |
| `/dragon-ux:mobile-audit` | Audit mobile behavior, reach, navigation, keyboard and reflow |
| `/dragon-ux:motion` | Evaluate motion purpose and implementation, including a justified static alternative |
| `/dragon-ux:palette` | Choose or review product-specific colors, semantic roles and visual proportions with accessibility checks |
| `/dragon-ux:plan` | Plan layout states shared components and phased migrations |
| `/dragon-ux:polish` | Refine finish without changing information architecture |
| `/dragon-ux:redesign` | Redesign the active app from an inferred project brief |
| `/dragon-ux:responsive` | Audit reflow, long content and overlay behavior |
| `/dragon-ux:resume` | Reconcile project checkpoints with actual files before continuing |
| `/dragon-ux:review-diff` | Review UI changes and affected shared consumers |
| `/dragon-ux:seo` | Audit, plan, implement or validate public SEO at component, page, feature or app scope |
| `/dragon-ux:setup` | Enable the compact Dragon UX gate in scoped project instructions when requested |
| `/dragon-ux:status` | Report concise persisted design progress and discrepancies |
| `/dragon-ux:style-apply` | Adapt a selected profile while preserving brand and behavior |
| `/dragon-ux:style-compare` | Compare style directions for the actual product task |
| `/dragon-ux:style-detect` | Characterize observed design traits and uncertainty |
| `/dragon-ux:styles` | Search style profiles by task and constraints |
| `/dragon-ux:userflow` | Generate, review, improve or safely test scoped user flows and recovery paths |
| `/dragon-ux:ux` | Plan IA user flows and writing with task role or feature scope |

Report commands do not change files unless you ask for fixes. Findings use **Where → Problem and user impact → Fix → How to verify**, with severity P0–P3 and an evidence level (observed, read in code, tested).

## What it checks in messages and forms

- Every state: not started, in progress, done, failed, and **unknown outcome** (a payment timeout is not a failure; never charge twice).
- Four kinds of empty screen: first use, no results, no permission, failed to load.
- Errors next to the field, in plain words, with how to fix them, **keeping the valid input**.
- Confirmation in proportion to the risk: undo for small actions, a clear confirm for dangerous ones.
- Labels, buttons, success messages, translations, numbers, dates and currency in any locale.

## Arabic and RTL

For Arabic or any RTL interface, Dragon UX applies a practical checklist ([`references/arabic.md`](skills/dragon-ux/references/arabic.md)): direction setup, what mirrors and what doesn't, mixed-direction text, numbers, money (₪ / JOD / $), dates and plurals, Arabic fonts, writing style, Arabic search, and real test strings. Ready messages and code live in Dragon's [`kits/arabic-ux`](../../kits/arabic-ux).

## License

MIT © 2026 Bait Pait. Bundled XML parser keeps its own licenses (see `skills/dragon-ux/NOTICE.md`).

---

<p align="center" dir="rtl"><b>بيت البرمجيات وتكنولوجيا المعلومات</b>، فلسطين، الخليل، دورا · بإدارة م. مصطفى البستنجي<br>info@baitpait.com · واتساب ‎+970599814758</p>
