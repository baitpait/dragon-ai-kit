# Scoped SEO and GEO

`seo [audit|plan|implement|validate] [component:NAME|page:ROUTE|feature:NAME|app]`

`geo [audit|plan|implement|validate] [component:NAME|page:ROUTE|feature:NAME|app]`

Default audit; omitted scope is the current evidenced target. Existing seo check/geo check map to audit. Component scope includes its host page/shared consumers where relevant; a component does not automatically own canonicals. Page covers route/locale and related alternates; feature covers route family/templates; app declares representative route samples and coverage, not an unperformed exhaustive crawl.

<a id="disc-07"></a>
### DISC-07 — Discovery implementation and validation boundaries

Trigger: SEO/GEO command or materially affected public content/routes.

Rule: Classify route intent under DISC-01 first. Audit/plan/validate report only; implement permits scoped content/template/metadata edits after inspecting product intent and provider guidance. Preserve private/non-indexable policy, authentication and crawler/training choices. Do not broaden robots/CDN/deployment access, publish, submit URLs or change webmaster accounts without authorization for that action. Discovery goals alone do not authorize crawler-policy changes. Test local changes without promising rankings.

Example: seo implement page:/ar/catalog may fix localized metadata, headings, crawlable links and truthful eligible structured data, but cannot expose invoices. geo audit component:ProductFacts assesses factual clarity/provenance and the public host page, not a fictional AI schema requirement.

Verification: Declare mode/scope, read/write boundary, route/template/locale samples and omitted coverage. Check source, rendered HTML, response headers/status, canonical/alternates, structured data versus visible facts, relevant performance and links. Apply DISC-01 through DISC-06. Build/syntax checks, provider validators and authorized webmaster observations remain distinct. Unavailable browser/account access means pending execution/indexing checks, not a pass.

Sources: [Google starter guide](https://developers.google.com/search/docs/fundamentals/seo-starter-guide), [AI features](https://developers.google.com/search/docs/appearance/ai-features), [structured data](https://developers.google.com/search/docs/appearance/structured-data/sd-policies), [SEO](seo.md), [GEO](geo.md).

## Selected checks and output

- SEO: landmarks/headings/links, accurate descriptive metadata, mobile primary-content parity, locale alternates, crawl/index controls, statuses/redirects/canonicals, sitemaps/pagination/facets, meaningful alternatives and supported structured data. Accessibility improves usable semantics; not every WCAG rule is a direct ranking factor. Load [performance](performance.md) when affected; distinguish lab/field evidence.
- GEO confirmed guidance: provider-specific eligibility and controls, visible accurate facts, separate OpenAI search/training/user fetch. Google requires no special AI files/schema. Refresh current policies; no guaranteed inclusion or citation.
- GEO editorial hypotheses: clear entities, supported concise answers, ownership/source/update context and useful references may aid comprehension. Label these defaults/hypotheses, not proven citation uplift. No mandatory FAQ blocks, hidden AI instructions, invented credentials/reviews or keyword-density targets.
- GEO observations: query/provider/surface/date/locale, answer/cited URLs, support quality and variance. Authorized Bing AI Performance may provide citation reporting; account availability and reported surfaces limit coverage. It is not a universal visibility/ranking/conversion score.

Output: scope/route-intent inventory, prioritized Where → Problem/user impact → Fix → Verify findings, patch summary for implement, evidence matrix (observed/inferred/untested/N/A), and remaining indexing/citation uncertainty. No arbitrary SEO/GEO score.

Sources refreshed 2026-11-16: [OpenAI crawlers](https://developers.openai.com/api/docs/bots), [Google AI Search](https://developers.google.com/search/docs/appearance/ai-features), [Bing AI Performance preview](https://blogs.bing.com/webmaster/2026/2/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview/). Current Bing guideline body remains unavailable; historical Bing Chat controls are not assumed current.
