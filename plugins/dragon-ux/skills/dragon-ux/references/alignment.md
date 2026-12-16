# Alignment and optical balance

Apply to affected components during creation, editing, refactoring and evaluation. These are project defaults, not independent WCAG criteria. Reuse sizing/spacing tokens; do not force all cards or reading content to be centered.

<a id="align-01"></a>
### ALIGN-01 — Content geometry

Trigger: Component layout or its label/icon/font changes.

Rule: Define alignment by role: centered action group, start-aligned reading content, baseline-aligned metadata or grid tracks for related fields. Prefer flex/grid with explicit gap and cross-axis alignment; flex direction changes the axes. Icon-label buttons generally use inline-flex, align-items:center and a token gap; justify-content:center centers the group. Give icons explicit dimensions, flex-shrink:0 and display:block to avoid inline baseline whitespace. Use padding/min-block-size instead of clipping fixed heights. Preserve logical padding, source order and multiline wrapping. Align card actions with grid tracks or flex column/auto margins without fixing text height.

Example: For “Scan code”, inspect the actual font and SVG viewBox, center the icon-label group and use deliberate line-height. The supplied screenshot does not prove a measured offset. Long Arabic labels must grow without collision; start/top alignment can suit multiline descriptive controls better than center alignment.

Verification: Compare relevant centers/baselines, hit bounds, padding/gap and clipping at compact/wide widths, LTR/RTL, longest content and loading/disabled/icon-only states. Test loaded/fallback fonts, 200% text and applicable text-spacing overrides. Never hide a defect using overflow:hidden. Geometry alone cannot prove optical balance.

Sources: [MDN flex alignment](https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Box_alignment/In_flexbox), [text spacing](https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html), [mobile](mobile.md).

<a id="align-02"></a>
### ALIGN-02 — Optical judgment and bounded corrections

Trigger: Mathematically aligned content still appears displaced.

Rule: Inspect visible SVG bounds, asymmetric paths, font ascenders/descenders, stroke weight and whitespace. Prefer a balanced icon variant/viewBox or correct component alignment over arbitrary offsets. A small optical adjustment needs a specific rendered reason, local scope and verification across states/locales. No global translateY fix or mirrored RTL logos to correct one glyph.

Example: A scanner glyph has uneven internal whitespace despite its centered 20 px box. Select a balanced variant or document a local correction after inspecting actual text rendering; do not shift every icon.

Verification: Rendered before/after at normal/enlarged sizes, relevant fonts/themes and breakpoints. Separate proposed optical adjustments from measured box differences. Source-only evidence stays inferred, not pixel-perfect validation.

Sources: [Lucide design language](https://lucide.dev/contribute/icons/design-principles), [alignment](https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Box_alignment/In_flexbox), [asset consistency](assets.md).
