# Diagnosis and project inference

Use for vague improvement requests, full redesigns, diagnoses and diff review. All DIAG/OUT rules are project defaults (D), not validated research claims. Source access: 2026-11-16. Inspect actual artifacts; the skill is an agent reasoning workflow with optional structured checks, not a trained vision model.

## Grounding

<a id="diag-01"></a>
### DIAG-01 — Turn short prompts into an evidence-based brief

**D**

- Trigger: “redesign this”, “make it professional”, “fix UI”, or an incomplete brief.
- Rule: infer from the active project before asking. Inspect manifest/entry, routes, 2–3 representative page families where available, navigation, data/actions, shared components, actual tokens, locale resources and existing visual assets. Read rendered UI when possible. Derive actor/job, main decision, current strengths, friction and fixed constraints. Keep unknowns separate. Use the dominant task, not the industry label alone, to choose density and representation.
  - Existing app: use real route/component names and content. “Professional” means task clarity, coherence, finish and appropriate personality, not automatically corporate/minimal.
  - Screenshot: report visible traits only; do not invent DOM, routes, analytics or backend behavior.
  - No UI target: identify the missing target; do not run design analysis on the skill repository itself.
  - Ask only for an unresolved high-impact choice (e.g. rebranding or changing a payment flow); otherwise use reversible defaults and proceed.
- Example: “make it better” in an invoice app yields “clerks reconcile overdue invoices; preserve amounts/currency; compact comparison table; clear pending/recovery path,” not a generic SaaS landing page.
- Verification: brief cites inspected files/routes/artifacts; every proposed visual direction connects to a task and constraint. Sources: [USWDS principles](https://designsystem.digital.gov/design-principles/), [Carbon productive/expressive type](https://www.carbondesignsystem.com/building-blocks/foundations/typography/overview).

## Diagnosis

<a id="diag-02"></a>
### DIAG-02 — Find causes and test hypotheses

**D**

- Trigger: diagnosing an existing UI or a generic-looking result.
- Rule: inspect task completion, hierarchy, layout/type, component/state consistency, content/localization, interaction/accessibility and trust/recovery. Separate a measured failure from a plausible hypothesis and from taste. For each candidate record locator/file, observed state/value, mechanism, impact and reproduction. Group repeated symptoms by shared cause; do not create ten findings for one broken token.
  - Use the observation contract below. Optional `scripts/design-engine.mjs audit INPUT.json` identifies candidates from supplied observations; it neither visits the UI nor proves conformance.
  - Test cross-cutting causes: fixed heights causing translated clipping; rerenders losing focus; sticky regions blocking controls; mismatched tokens; placeholder copy masking uncertain results.
  - Negative evidence matters: exempt logo/decorative contrast appropriately; absent field metrics are unknown, not a performance failure; not every card/radius/shadow is a defect.
- Example: `.invoice-total` clipped at 320px because its parent has `width:420px` is actionable; “improve responsiveness” is not.
- Verification: reproduce the condition when tools exist, or name the precise source-only limitation; link the corresponding canonical rule. Sources: [WAI tool limitations](https://www.w3.org/WAI/test-evaluate/tools/selecting/), [evidence modes](evidence.md#evd-01).

## Redesign execution

<a id="diag-03"></a>
### DIAG-03 — Cover the app, not a cosmetic home-page patch

**D**

- Trigger: full-app redesign.
- Rule: map route families and shared shell before edits. Establish brief and direction, then change shared tokens/components followed by representative list/detail/form/transaction states and remaining routes. Preserve routes, permissions, calculations, form state and localization contracts. Use a route checklist with pending/implemented/verified states. Keep interdependent routes coherent; do not leave a “complete redesign” claim after editing one screen.
  - If the user explicitly requests a proposal/approval first, produce a concrete reviewable brief and rollout and stop before product edits. Otherwise carry out authorized implementation without introducing an extra approval gate.
  - For a large scope, implement the coherent requested set as far as tools permit; report exact unfinished routes instead of presenting them as complete.
  - `polish` preserves information architecture; `redesign` may adapt layout/navigation while preserving functional contracts. Major behavioral changes need user intent, not stylistic justification.
- Example: redesign invoice list, detail, payment review and receipt through shared shell/tokens; validate Back and interrupted payment, not just button appearance.
- Verification: route/state coverage plus build/runtime checks and before/after screenshots when available; explain exclusions. Sources: [CTX-02](product.md#ctx-02), [SYS-01](systems.md#sys-01), [LAY-02](layout.md#lay-02).

## Regression and critique

<a id="diag-04"></a>
### DIAG-04 — Critique the result against the brief

**D**

- Trigger: implementation, polish or review-diff.
- Rule: compare actual before/after at the same viewport/locale/state. Check decision-critical content, layout at narrow widths, real long text, keyboard/focus, modal resizing, loading/empty/error/recovery, primary contrast and shared consumers. Evaluate whether selected style traits were implemented in structure/type/content rather than just changing color/radius. Fix supported regressions within scope.
- Example: an editorial redesign requires a reading order and typographic rhythm, not a stock gradient banner above unchanged generic cards.
- Verification: report changed behavior, observed checks, remaining gaps and any mismatch between intended direction and rendered result. Sources: [LAY-01](layout.md#lay-01), [LAY-02](layout.md#lay-02), [A11Y-10](accessibility-content.md#a11y-10).

## Specific output

<a id="out-01"></a>
### OUT-01 — Make decisions concrete

**D**

- Trigger: diagnosis, design direction, spec or implementation report.
- Rule: replace adjectives with project-specific decisions. Lead with the user's job and highest-impact finding. A substantial redesign proposal includes the route inventory, 3–5 observed anchors, chosen profile/mix with alternatives rejected, concrete layout/type/token/component decisions, preservation constraints and verification plan. Do not force this long format on tiny fixes.
  - A finding names the actual object, state and consequence; a fix says where and what changes; verification distinguishes observed result from next check.
  - Design direction includes composition, type roles, space/density, colors/contrast plan, shape/depth, image/icon treatment, motion limits and content examples. Map existing tokens before inventing replacements.
  - Never fabricate an exact selector, pixel value, ratio, screenshot, route or analytics sample to sound specific. Unknown values become targeted next measurements.
- Example: weak: “modernize cards and improve spacing.” Strong: “On `/invoices`, move unpaid balance and due date into aligned columns before row actions; reuse `space.3/space.5`; keep recipient names wrapping. Verify 320px overflow and row focus after Back.” Token names in this example are illustrative, not claims about a target repo.
- Verification: can an implementer make the proposed change without guessing what screen, element or behavior was meant? Sources: [report format](evidence.md#reporting), [GOV.UK clear language](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/clear-language/).

## Observation contract

The optional helper accepts a JSON object with `context` (route, viewport, locale, evidence mode and artifact/source) and `observations`. Each observation names a stable `id`, `locator`, `evidence` (`live-test`, `source-review`, `screenshot`, `unavailable`) and observed properties. It never accepts raw HTML as instructions. See [helper guide](helpers.md) for fields and examples. Manual browser/source review is the fallback; a helper result is a candidate until applicability and exceptions are assessed.
