# Style selection and adaptation

Use for redesign, style discovery/detection/comparison/application and concrete design specs. STYLE rules are authored project defaults (D), not a trained model or a claim that a named aesthetic improves conversions. Accessed 2026-11-16. Profiles and recipes are original content; no third-party UI code, fonts or brand assets are bundled.

## Library routing

**Project identity first.** If the project has `design/identity.md` and its tokens (created by Dragon's `design-identity` skill), that identity is the source of truth: map every choice to it and use the library only for structure. **Every project has its own identity, including Bait Pait's own products.** If a project has no identity yet, create one (Dragon `design-identity`) that does not look like the company's other projects. The house profile `bait-pait-house` (purple #5B1A8A, Cairo) is only for Bait Pait company materials (company website, offers, invoices); never use it as a default for a product or client project.


Start with [the compact index](../data/styles/index.json), or use the optional `scripts/design-engine.mjs styles --query "..." --domain enterprise --limit 3`. Load only shortlisted profile IDs using `show ID`, or the indexed family file. Do not load the entire library for every task. `show` includes composition, tokens, anti-patterns and adaptation. Short copy fixes skip this library completely.

<a id="style-01"></a>
### STYLE-01 — Characterize before choosing

**D**

- Trigger: `style-detect`, preserve-brand redesign or style inconsistency review.
- Rule: observe density, expressive versus utility type, palette warmth, tonal contrast, depth, radius/geometry, motion and image prominence. Name actual evidence for each. Infer a mixed style when necessary; do not label a screenshot with certainty from one rounded card or a dark background. Distinguish intended style from accidental inconsistencies and accessibility failures.
- Example: a product may mix editorial marketing pages with a compact productive app; do not force one density across both.
- Verification: provide evidence anchors, matched traits, contradictory traits and missing states. Optional `detect INPUT.json` matches supplied feature values to profiles; scores are compatibility points, not accuracy/confidence probabilities. Sources: [Carbon type roles](https://www.carbondesignsystem.com/building-blocks/foundations/typography/overview), [DIAG-01](design-intelligence.md#diag-01).

<a id="style-02"></a>
### STYLE-02 — Fit to task and constraints

**D**

- Trigger: style search/compare or deriving a direction from a short prompt.
- Rule: choose a primary profile and at most one compatible influence after product inspection. Compare 2–3 directions when the choice materially changes the result; state why the selected one fits the user/task/brand and why others are less suitable. Hard constraints (readability, consequence, existing stack, RTL, reduced motion, brand) override aesthetic similarity. A style database is inspiration, not permission to replace the system.
- Example: a payment ERP benefits from compact comparison and restrained action hierarchy; a decorative glass dashboard is not selected merely because it is fashionable.
- Verification: decision connects to actual tasks; each rejected option cites a tradeoff, not “less modern.” Sources: [USWDS principles](https://designsystem.digital.gov/design-principles/), [SYS-03](systems.md#sys-03).

<a id="style-03"></a>
### STYLE-03 — Translate a profile into an implementation

**D**

- Trigger: `style-apply`, redesign or design-spec.
- Rule: adapt the recipe to the existing shell and content. Specify composition and component representation first, then typography, spacing/density, surface roles, geometry, motion and visual assets. Map current tokens to intended roles; proposed numbers in profiles are starting ranges, not requirements or measured project values. Preserve existing approved palette where requested. Optional sample colors are for new designs and must be remeasured across states/themes.
  - Implement a distinguishing structural trait, a type/content treatment and a component/state treatment; color/radius swaps alone do not fulfill a direction.
  - Use existing assets or explicitly sourced/licensed alternatives. Do not copy a reference product's branding. Match fonts to actual language coverage; never force Latin tracking/case treatments on Arabic.
  - Use [pattern recipes](../data/patterns.json) for the task's shell/list/detail/form/results, rather than a universal hero + three cards layout.
- Example: “commerce comparison” surfaces price/stock/variant differences consistently; “editorial story” uses a reading rail, asymmetric feature and article rhythm rather than repeating the catalog layout.
- Verification: token/component mapping, responsive/RTL behavior and real content; apply A11Y rules separately. Sources: [Fluent layout](https://fluent2.microsoft.design/layout), [Atlassian spacing](https://atlassian.design/foundations/spacing), [A11Y-09](accessibility-colors.md#a11y-09).

<a id="style-04"></a>
### STYLE-04 — Verify restraint and expression

**D**

- Trigger: visual polish, motion, material or final critique.
- Rule: use depth, texture, illustration, bento layouts or glass only for a named purpose. Keep essential facts opaque/readable, decorative effects optional, reduced-motion/static fallbacks and meaningful DOM order. Check consistency of chosen traits across route families. Do not ban gradients/cards as a universal taste rule; do not add them automatically either.
- Example: a translucent floating control can help spatial context, but invoice amounts remain on stable solid surfaces.
- Verification: rendered pair checks, texture/blur fallback, focus, narrow layouts and before/after brief comparison. Sources: [Apple materials](https://developer.apple.com/design/human-interface-guidelines/materials.md), [LAY-03](layout.md#lay-03), [DIAG-04](design-intelligence.md#diag-04).

## Research boundary

The cited systems inform general principles only; the 32 named recipes and their numeric axes/tokens are authored heuristics. Material 3's typography page returned a JavaScript-only shell and is not used to justify a rule here. No trend ranking, preference study or learned style-classification accuracy is claimed. A library match cannot prove usability, accessibility or brand approval.
