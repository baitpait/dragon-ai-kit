# Contextual color direction

Load when creating a palette, changing color roles/themes or reviewing visual hierarchy. A palette is a product decision, not an arbitrary collection of attractive hex values. Existing [accessibility colors](accessibility-colors.md) remain the sole authority for contrast criteria and brand-safe repairs; this reference adds no competing thresholds.

### COLOR-01 — Choose a direction from product and brand evidence

Trigger: New palette or material color-direction change, with or without a logo.

Rule: Inspect the product idea, primary tasks, consequence/density, target users, actual locales/cultural context, existing tokens, imagery and brand constraints before choosing hues. Infer a bounded brief when missing. A logo is evidence of identity, not a complete UI palette: inspect actual source/vector colors and approved guidelines when available; distinguish exact brand colors from screenshot estimates. Keep the logo intact and derive interface roles without forcing every logo color into controls. Do not copy a competitor. Without a logo, derive a small original direction from the task and intended personality; do not invent an approved brand or automatically choose blue/purple. Compare two or three directions only when materially useful, then choose one with a concrete rationale and a rejected alternative. No palette is objectively best from industry alone or guaranteed to increase trust/conversion.

Example: An orange logo can remain orange while the action uses dark approved text, or a stronger approved tone where needed. A logo-free ERP may use a quiet neutral field with a clear action accent; a children's lesson can use several purposeful subject colors without making every surface saturated. Luxury commerce may let real product photography dominate. These are conditional directions, not mandatory industry colors or gender/age/culture stereotypes.

Verification: State brand evidence/uncertainty, user/task rationale, selected/rejected direction, preserved values and any proposed extension. Render representative real screens and decisions rather than judging swatches alone. If no source logo/guideline is available, label inferred brand values; if preservation and contrast conflict, follow A11Y-09's approved-first repair sequence. Missing approval evidence is not permission to redesign the logo.

Sources: [Adobe Spectrum color purpose and brand](https://spectrum.adobe.com/page/color-system/), [Carbon layering and themes](https://www.carbondesignsystem.com/building-blocks/foundations/color/guidelines), [brand-preserving repair](accessibility-colors.md#a11y-09), [product context](product.md).

### COLOR-02 — Role, relationship and proportion before decoration

Trigger: Translating a color direction into UI tokens or evaluating palette balance.

Rule: Specify background/surface/elevated surface, primary/secondary text, action/on-action, links, required borders/focus, selection and applicable semantic statuses. Separate brand/accent from success/warning/danger/information and data-series identity; preserve labels/icons/patterns for meaning. Use hue relationships (tonal/analogous, complementary or a restrained broader set) only when they support hierarchy and differentiation. Control lightness/chroma and simultaneous contrast; harmony alone never proves readability. Use perceptual spaces such as OKLCH for considered tonal exploration, checking gamut and real rendered colors through canonical A11Y rules. No automatic inverted dark theme or assumption that equal tone numbers have equal contrast across hues.

Rule: Treat area proportions and contrast ratios as different things. Choose approximate dominance by screen/task: stable supporting surfaces, less frequent grouped emphasis and selective action/brand accents. A 60/30/10 arrangement is an optional composition sketch, not a requirement, measured pixel quota or accessibility ratio. Dense workspaces may need far less accent than an expressive lesson; photography and dark themes alter perceived balance. Define what the proportions describe and whether decorative imagery is excluded. Do not force statuses, text or controls into a decorative percentage. Differentiate primary actions through hierarchy and placement as well as hue; don't make destructive actions look routine.

Example: Propose “mostly warm neutral surfaces, a smaller quiet secondary surface role, sparse orange actions” for a catalog instead of filling 60% of the page orange because it appears in the logo. An approximate 85/10/5 surface/secondary/accent starting sketch is a hypothesis to inspect, not a user-tested optimum. Keep warning and brand-orange roles distinguishable through icon/text, tone and context. For data comparison, use a separate labeled series strategy; avoid an unlabeled rainbow.

Verification: Output a compact role/token table with actual proposed values, allowed foreground/background pairs, state/theme variants and usage limits; include a plain-language proportion rationale. Apply A11Y-01/02/09 to real pairs and rendered adjacency, retaining exact unrounded measurements and applicability. Check hover/pressed/focus/selected/disabled/error, light/dark, gradients/images/opacity, compact screens and all requested locales. Check grayscale/color-vision simulations as supplementary evidence, not certification; inspect forced-colors/system overrides where available. Record candidate values versus measured results. Report unsupported colors/composites as unresolved, not passes. WCAG AA stays baseline; optional AAA remains separate and APCA/OKLCH metrics do not replace the stated WCAG calculation.

Sources: [Spectrum role relationships](https://spectrum.adobe.com/page/color-system/), [Carbon contextual tokens](https://www.carbondesignsystem.com/building-blocks/foundations/color/guidelines), [CSS OKLCH](https://www.w3.org/TR/css-color-4/#ok-lab), [canonical color rules](accessibility-colors.md).

## Command and output contract

`palette [target]` selects/reviews a context-specific direction and reports by default; explicit requests to apply/create UI permit scoped token/component edits. Inputs: product/audience/task, existing/logo evidence, theme/locale constraints and actual target. Read only affected components/tokens/brand assets and relevant references. Do not run a whole-app redesign for a small action-color repair.

Output: brief and assumptions, selected direction/rejected alternative, semantic token/pair matrix, approximate visual proportions with scope, brand changes and verification status. Reuse the optional contrast/audit helper for supported supplied observations; it does not generate or certify a palette. Without rendered tools give source-backed risks and manual state/theme checks. Without a logo derive a proposal; without brand source do not invent exact extracted colors. A palette-selection request permits useful design decisions, not unrelated policy/configuration changes.
