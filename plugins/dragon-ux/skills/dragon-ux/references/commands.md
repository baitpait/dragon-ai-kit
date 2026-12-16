# Custom command contracts

Read [the registry](../data/commands.json) for exact aliases, intent, read/write boundary, selected references and output. The native builder creates thin command skills from this registry, all pointing to the same core. Core automatic matching remains enabled; command wrappers are explicit-only to avoid duplicate automatic activations.

Use plain language in any host. Claude plugin aliases use `/dragon-ux:diagnose`, `/dragon-ux:redesign`, `/dragon-ux:styles`, etc. Codex exposes the corresponding skills through its picker; select the alias by name, then give the target. Native wrappers do not require the user to memorize arguments, and the core still recognizes short/vague UI requests.

## Defaults

- `diagnose`, `style-detect`, `style-compare`, `styles`, `design-spec`, `responsive`, `review-diff`, `a11y-audit`, `flow-audit`: report-only unless fixes are requested. A diagnostic helper output is not automatically applied.
- `redesign`, `polish`, `style-apply`: scoped implementation when requested; explicitly requested proposal/approval phases remain read-only until approval. `polish` preserves information architecture; `redesign` can adapt it while preserving functional contracts.
- Missing brief: inspect the active app and infer product/user/task; state bounded assumptions. Do not turn a short prompt into a generic questionnaire. If no app/artifact exists, identify the missing target honestly.
- Full app: inventory route families and state coverage, use shared system changes and verify consumers. Do not stop at the landing page and call it complete.
- `style-apply ID` must adapt existing brand tokens; a library palette does not override preservation instructions. `styles` may search by natural-language goals/domain. `style-compare ID ID` compares task fit, not just surface appearance.

## Examples

```text
diagnose checkout — locate blockers and explain causes; no edits
redesign — inspect this app, derive a brief and implement coherently
polish account settings — keep the structure and behavior
styles quiet enterprise invoices — shortlist fitting directions
style-detect dashboard — show observed and inferred traits
style-apply productive-console — preserve our brand
style-compare editorial-journal commerce-comparison
design-spec payment review — concrete layout/tokens/states
responsive catalog — narrow screens, zoom, RTL and overlays
review-diff — regressions in changed components and consumers
a11y-audit checkout — scoped criterion evidence, not certification
flow-audit payment — pending, interrupted and recovery paths
```

For diagnosis and professional output use [DIAG-01–04 / OUT-01](design-intelligence.md). For style work use [STYLE-01–04](style-system.md). Existing canonical commands and boundaries remain in the core; aliases do not expand permissions or install tools.

## Asset and mobile additions

`assets` reads [asset guidance](assets.md) and only relevant catalog entries; inputs are the active product/brief, intended visual roles and existing dependencies. Output: up to three sources with selection reason, rejected alternative, license/provenance status, delivery and verification steps. Report-only unless edits requested. Network unavailable: existing cleared assets or text; candidates stay unverified.

`mobile-audit` reads [mobile guidance](mobile.md) and evidence; inputs are routes, tasks, viewports, locales and available browser/source evidence. Output: expected transformations plus observed failures, severity and retest steps. Report-only unless fixes requested. Browser unavailable: source risks and manual checks, no runtime pass. `responsive` uses the same mobile contract.

## Consistent scoped workflows

New aliases: `seo`, `geo`, `ia`, `userflow`, `setup`. See [discovery modes](discovery-commands.md), [IA/flow scopes](architecture-flows.md) and [project setup](continuous.md) for exact inputs, modes, read/write limits, evidence and fallback. `flow-audit` is retained as a compatibility alias for `userflow review`; `test-flow` remains the safe execution route. `responsive` and `mobile-audit` share the mobile contract. No extra redundant alignment command: alignment is part of every relevant UI edit/review and existing polish/check workflows.

Examples: `seo audit component:ProductCard`, `seo implement page:/ar/catalog`, `geo validate app`, `ia task:create-invoice`, `ia review role:accountant`, `userflow feature:checkout`, `userflow test task:reset-password`, `setup` (propose a project instruction block); ?enable Dragon UX for this project? authorizes scoped instruction edits. Native Claude uses `/dragon-ux:seo`, etc.; Codex uses namespaced skill selection.

## Fonts and motion

`fonts [target]` selects/audits typography using [fonts](fonts.md); `motion [target]` evaluates purpose, type, delivery and [motion](motion.md) safeguards. Both report by default and permit scoped implementation when requested. Inputs: product/audience/brand, scripts, installed fonts/engines, target components, desired behavior and available browser/network evidence. Output: chosen/static direction, reason, one rejected alternative, selected license/dependencies, and verification status. Missing browser means source-only risks; missing network means existing cleared assets/system fonts/static UI rather than fabricated downloads. No font or animation database loads for a tiny copy/backend edit. Native invocation uses the same plugin namespace as other aliases.

## Color palette

`palette [target]` uses [color direction](color-direction.md) plus canonical [accessibility colors](accessibility-colors.md). Select/review reports by default; requested application permits scoped token/component edits. Brand evidence, no-logo direction, semantic roles, state/theme pairs, proportion rationale and measured/inferred/untested status form the output. CSS role proportions are not contrast ratios; 60/30/10 is optional rather than mandatory. Missing source/render tools produce explicit uncertainty and manual checks, not invented extracted logo values or passing measurements.
