# Public SEO

Only intended public routes. Audit/check reports without changes; requested implementation follows [scoped mode boundaries](discovery-commands.md). Start with Route intent.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Route intent

<a id="disc-01"></a>
### DISC-01 — Public-route intent and indexing controls

**P/D**

- Trigger: SEO/GEO audit.
- Rule: first classify public/indexable, public/non-indexable, authenticated or internal routes. Inspect status, robots.txt, robots meta/X-Robots-Tag, crawler access and rendered content. Robots exclusion controls crawling, not confidentiality; crawlers must access a page to observe `noindex`.
- Example: do not unblock private ERP to improve search.
- Verification: route sample plus headers/rendered HTML; use authorized webmaster tools if available. Sources: [S39](#s39), [S46](#s46).

## URL lifecycle

<a id="disc-02"></a>
### DISC-02 — Canonicals, links, sitemaps and URL lifecycle

**P**

- Trigger: public duplicate/paged/filtered routes.
- Rule: align preferred URLs, internal links, redirects and sitemap entries; use permanent redirects for permanent moves; keep navigable links and distinct paginated URLs. Do not canonicalize all pages to page one. Decide facet crawl/index intent instead of generating unlimited combinations.
- Example: index a useful category but constrain disposable sort URLs.
- Verification: status/redirect chain, canonical target, sitemap and link graph; canonical hints do not guarantee selection. Sources: [S40](#s40), [S41](#s41), [S42](#s42), [S43](#s43).

## Mobile and locales

<a id="disc-03"></a>
### DISC-03 — Mobile rendering and localized metadata

**P**

- Trigger: public responsive or multilingual pages.
- Rule: keep decision-critical/indexable mobile content available to crawlers; avoid requiring interaction to fetch primary content. Give routes useful localized titles/descriptions, language-appropriate content and consistent localized canonicals. Use reciprocal/self-referencing valid hreflang sets when applicable, with deliberate `x-default` where useful.
- Example: Arabic catalog canonicalizes to Arabic, not English.
- Verification: rendered mobile/desktop content and metadata, all alternate URLs/statuses and return links. Sources: [S47](#s47), [S48](#s48).

## Structured facts

<a id="disc-04"></a>
### DISC-04 — Structured data and factual provenance

**P/D**

- Trigger: eligible public content.
- Rule: use relevant supported structured data that matches visible accurate facts; omit fabricated reviews, prices or credentials. Preserve source/owner/update provenance for changing facts.
- Example: product stock agrees in UI and markup.
- Verification: syntax and provider validator, visible-data comparison and eligibility review; valid markup does not guarantee rich results. Sources: [S49](#s49).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S39

[Google SEO Starter Guide](https://developers.google.com/search/docs/fundamentals/seo-starter-guide).

### S46

[Google: Block indexing with noindex](https://developers.google.com/search/docs/crawling-indexing/block-indexing).

### S40

[Google canonicalization](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls).

### S41

[Google SEO Starter Guide](https://developers.google.com/search/docs/fundamentals/seo-starter-guide).

### S42

[Google faceted navigation](https://developers.google.com/crawling/docs/faceted-navigation).

### S43

[Google pagination and incremental loading](https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading).

### S47

[Google mobile-first indexing](https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing).

### S48

[Google localized versions](https://developers.google.com/search/docs/specialty/international/localized-versions).

### S49

[Google structured-data policies](https://developers.google.com/search/docs/appearance/structured-data/sd-policies).
