# Product typography and font delivery

Load when selecting/changing typography, locale coverage or font loading. A tiny copy edit keeps the existing font. Consult only relevant font entries in the [asset catalog](../data/assets.json); no fonts are bundled and no font is a universal default.

Support is open-ended: Arabic/Latin are examples, not limits. For every requested script follow [I18N-03](localization.md#i18n-03). Discover additional licensed fonts when absent from the catalog; choose regional CJK faces, Indic/Thai shaping coverage, Hebrew/other RTL support and needed accents/marks using actual strings. Use deliberate script-aware fallback stacks without downloading every Noto family. Confirm selected glyph coverage and shaping in the target environment; a family name, successful font load or Unicode encoding alone does not prove complete language support.

### TYPE-01 — Context and script before font fashion

Trigger: New type direction, font replacement or additional writing system.

Rule: Inspect brand, reading task, audience, existing licenses, scripts, real numerals/diacritics and current font coverage. Keep a fitting installed family. Compare at most three candidates using actual product text at body/control/display sizes, not only a specimen headline. Prefer one coherent family or a deliberate heading/body pair; more families need a concrete role. Match Arabic/Latin visual size, weight, rhythm and line boxes rather than forcing identical metrics. Set language/direction correctly; do not apply Latin tracking or artificial uppercase to Arabic. Preserve joining, marks, mixed-direction identifiers and readable line-height. Do not assume a font supports every script, italic, weight or variable axis.

Example: Enterprise Arabic UI may compare IBM Plex Sans Arabic and Noto Sans Arabic; reading-heavy Arabic may compare Noto Naskh Arabic. Cairo/Tajawal can suit an evidenced contemporary bilingual direction. Fraunces is a possible expressive display role, not automatic dense ERP body text; Inter/Source Sans 3 are options, not mandatory defaults. Children's typography prioritizes recognizable forms and reading level over decorative novelty. These are authored fit suggestions, not validated audience preference rankings.

Verification: Render real English/Arabic labels, numbers, currency, diacritics, long headings and dense data. Check character ambiguity, missing glyphs, clipping, weight, line breaks and optical icon alignment under both final and fallback fonts, compact widths and 200% text. Verify actual selected files/styles and notices from their source. Reference the existing reflow/text-spacing criteria rather than claiming font choice itself establishes accessibility.

Sources: [Google Fonts CSS API](https://developers.google.com/fonts/docs/css2), [font performance](https://web.dev/articles/font-best-practices), [font source licenses](../data/assets.json), [alignment](alignment.md), [localization](localization.md).

### TYPE-02 — Deliberate loading and fallback

Trigger: Implementing or changing web-font delivery.

Rule: Choose system fonts, self-hosting or Google Fonts delivery to fit privacy, offline/CSP, deployment and performance constraints. Google Fonts is a source/service, not a required live dependency. Verify the exact family's license, reserved-name/modification conditions and selected files; preserve required notices. Load only needed scripts/styles/weights. WOFF2 is a common web choice; compare actual bytes before assuming a variable font is smaller. Subsetting must preserve needed glyphs/shaping; text= is only for genuinely fixed text, never dynamic/user-generated multilingual UI. Use a deliberate font-display strategy and usable fallback; swap can shift layout, optional may leave fallback visible. Preload only proven critical faces, with matching URL/type/crossorigin, not every weight. Metric overrides need measured values, not invented percentages.

Example: Vanilla HTML uses a small @font-face stylesheet or intentional Google Fonts CSS request, not a framework dependency. React uses the existing build pipeline. Next.js can use installed-version next/font/google or next/font/local; verify available exports/subsets, weights and build-time network behavior. For restricted builds use approved local files or system fonts instead of pretending remote fonts downloaded. Do not load both next/font and a redundant Google stylesheet.

Verification: Test delayed, failed and blocked font requests, offline rendering, successful document.fonts loading, fallback layout and post-load bounds. Record delivered files/weights/bytes, layout-shift observations and build results. A computed font-family list does not prove the web font loaded or every glyph came from it. Fonts unavailable: preserve approved local/system fonts and mark candidates unverified; do not invent asset paths or claim a successful framework build.

Sources: [font best practices](https://web.dev/articles/font-best-practices), [Google API](https://developers.google.com/fonts/docs/css2), [Next.js font module](https://nextjs.org/docs/app/api-reference/components/font), [asset provenance](assets.md#asset-02).
