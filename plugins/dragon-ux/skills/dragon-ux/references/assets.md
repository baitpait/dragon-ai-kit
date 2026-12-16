# Contextual assets

Load for asset selection or visual redesign, not tiny copy edits. Consult only relevant entries in [the source catalog](../data/assets.json). This is curated metadata, not bundled artwork, a downloader or a guarantee of current rights. No source is the universal default.

## Selection and delivery contract

Input: product/task, audience/age, brand, locale, existing assets/dependencies, visual direction, intended use and available network tools. Read existing components and licenses first. In check/`assets` mode return a shortlist/report only; requested implementation may add selected assets and attribution inside the project. Do not install libraries merely to browse them. With no network, use verified existing project assets or text and mark external candidates unverified; never invent image URLs, paths, package exports or licenses.

Discovery: search the official collection/site (Iconify may locate specialized collections), then open the actual asset and its source/license. Search photography by subject, setting, audience and crop, not just “beautiful hero”. Record asset IDs and preview fit before adding files. Shortlist narrowly; never crawl or load entire catalogs into context.

Choose one main functional icon family with compatible grid, stroke, weight, optical size and filled/outline state treatment. Brand marks and specialized domain symbols are intentional exceptions. Compare at most three candidates against semantic coverage, recognizability, style, rights and delivery cost; explain the winner and one rejected alternative. A fitting installed family usually beats migration. Distinctiveness comes from composition, content and art direction as well as assets; do not rotate libraries randomly.

| Context | Plausible direction, conditional on actual brief | Avoid |
|---|---|---|
| Children's learning | Rounded Phosphor weight, labeled OpenMoji subject pictures, simple feedback; age/reading ability decides | Corporate line-only metaphors, distracting motion, unlabeled reward symbols |
| Enterprise ERP | Tabler/Fluent or existing coherent set, precise ledger/status semantics; little decorative photography | Mascots replacing payment state or decorative hero images in work queues |
| Gaming | Game-icons subject silhouettes with author credits, restrained functional navigation family | Turning all controls into unfamiliar fantasy glyphs |
| Luxury commerce | Quiet thin/regular functional icons at readable sizes, intentional product photography and crop | Tiny controls, stock photographs pretending to depict the actual product |
| Healthcare | Healthicons for clinical concepts with tested labels, existing UI family for controls | Treating a symbol as universally understood or using misleading patient imagery |

### ASSET-01 — Semantic selection

Trigger: UI needs icons or illustrative content.

Rule: Select from product evidence and the direction contract above. Use literal, recognizable meanings; retain visible labels for ambiguous, consequential or unfamiliar actions. No emoji, generic chat bubble or unrelated glyph as a substitute for a requested service logo.

Example: A WhatsApp contact link uses a verified WhatsApp mark plus “WhatsApp”; a payment receipt uses an appropriate receipt symbol and status text.

Verification: Inspect actual glyph exports and rendered small/large sizes, labels, active/disabled states and consistency across route families. Record chosen family, role and exceptions.

Sources: [Lucide selection](https://lucide.dev/guide/design/icon-design-guide), [usability heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/), [catalog](../data/assets.json).

<a id="asset-02"></a>
### ASSET-02 — Rights and provenance

Trigger: Any third-party asset is selected.

Rule: Check the selected version's repository license and individual asset metadata, attribution and modification terms before reuse. Iconify is a discovery layer with collection licenses. Simple Icons' project CC0 does not clear every brand icon or trademark. Check official brand guidance, exact logo variant, clear space and permitted color; never mirror logos for RTL. Unsplash/Pexels are custom free-use stock licenses, not open source. Check likeness/property/endorsement constraints as relevant. Do not integrate restricted providers into an automated asset service.

Example: unDraw permits many end-project uses but restricts integrations and redistribution; it is a manual candidate, not an automatically scraped illustration database. Blocked Meta guidance means brand compliance is unresolved, not approved.

Verification: Maintain a small project asset manifest: local path/use, source asset URL/ID, author, license/version URL, access date, required credit, modifications and brand-guidance status. Preserve required notices. Missing rights: use an existing cleared asset or labeled text and report the gap.

Sources: [Simple Icons disclaimer](https://raw.githubusercontent.com/simple-icons/simple-icons/develop/DISCLAIMER.md), [Iconify](https://iconify.design/docs/icons/icon-set-basics.html), [unDraw terms](https://undraw.co/license), [Unsplash license](https://unsplash.com/license), [Pexels license](https://www.pexels.com/license/).

### ASSET-03 — Framework-neutral delivery

Trigger: Implementing selected visual resources.

Rule: Vanilla HTML gets selected local SVG files, an existing sprite or audited inline SVG; no framework is required. React/Next uses explicit imports from a compatible existing package or selected local assets; verify real exports and server/client boundaries. Avoid whole-collection bundles, icon fonts, dynamic import-all maps and mandatory public-CDN runtime dependencies. Preserve viewBox and dimensions; deduplicate inline IDs. Audit untrusted SVG using trusted sanitization/parser tooling before inline rendering; reject scripts, event handlers and unwanted external references. Regex alone is not sanitization.

Example: Three interface icons do not justify loading the whole Iconify catalog. A neutral UI icon may use currentColor; a brand mark follows its own color policy.

For Next.js, use the project's installed image pipeline with truthful dimensions or a bounded fill container, accurate sizes and narrowly configured remote sources. Check framework-version documentation before choosing preload/loading options; do not automatically proxy an API image if its terms require direct hotlinking. A React icon package does not require converting an entire page to a client component. Confirm compatibility in the actual build instead of asserting every provider has every framework adapter.

Verification: Build the actual app, inspect emitted/network assets and dependency diff; compare before/after bytes, requests and layout shift. Decorative SVG is hidden from accessibility APIs; icon-only buttons have action names, meaningful images have contextual alternatives. Test contrast using existing accessibility rules.

Sources: [Iconify SVG delivery](https://iconify.design/docs/usage/svg/), [responsive images](https://web.dev/learn/design/responsive-images), [accessible images](https://www.w3.org/WAI/tutorials/images/), [Next.js images](https://nextjs.org/docs/app/api-reference/components/image), [React icon imports](https://lucide.dev/guide/react).

### ASSET-04 — Photography and illustration purpose

Trigger: Adding or replacing imagery.

Rule: Specify subject, role, authenticity, palette/light, crop/focal point and mobile art direction before searching. Use truthful product/content imagery; decorative stock cannot establish product provenance. Reserve dimensions, use appropriate responsive variants and modern formats with required fallbacks. Lazy-load below-fold imagery, not the main LCP image. Manual stock downloads and API integration are separate paths: follow Unsplash API hotlinking, credits and download-event requirements when using its API; Pexels API has its own link/credit guidance. Never put secret credentials in browser code.

Example: A luxury catalog prioritizes actual material/detail photography; an ERP empty state may need no picture at all.

Verification: Check mobile crop, text contrast over every image, alternative text, loading/error fallback, delivered resolution/bytes and attribution. Record unavailable images rather than fabricating successful downloads.

Sources: [Unsplash API](https://unsplash.com/documentation), [Pexels API](https://www.pexels.com/api/documentation/), [responsive images](https://web.dev/learn/design/responsive-images).
