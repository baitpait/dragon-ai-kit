# Design systems

Use for system create/extend/apply/compare, or affected component reuse. Create only actual needed roles; extend the existing contract; apply with a usage diff; compare without edits.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Reuse

<a id="sys-01"></a>
### SYS-01 — Reuse before extending

**D**

- Trigger: component/system work.
- Rule: inventory current tokens, components, variants and behavior; reuse a fitting pattern before extending, and extend before replacing. Record why adopted, adapted or skipped.
- Example: extend the existing button's loading state rather than introducing another library.
- Verification: compare existing API and interaction contracts; check impacted consumers. Sources: [S32](#s32), [S33](#s33).

## Tokens

<a id="sys-02"></a>
### SYS-02 — Maintain semantic contracts

**D**

- Trigger: system creation/extension.
- Rule: map primitive values to semantic roles and component tokens; document purpose, variants, interaction, states, themes, accessibility and usage limits. Include default/hover/focus/active/disabled/loading/error/success when applicable; identify owner and change impact.
- Example: `action.primary.foreground` maps per theme without changing product semantics.
- Verification: render a compact state matrix, inspect actual token consumers, and avoid unused speculative variants. Sources: [S32](#s32), [S34](#s34).

## Selection

<a id="sys-03"></a>
### SYS-03 — Compare patterns, primitives and licenses

**D/P**

- Trigger: external pattern or code choice.
- Rule: evaluate product/platform fit, accessibility behavior, RTL, framework interoperability, maintenance and exact package license and compatibility with the destination project license; distinguish inspiration from code reuse.
- Example: Carbon informs dense enterprise tables; GOV.UK informs service forms; Polaris serves Shopify surfaces; Radix provides React behavior primitives rather than a full visual system.
- Verification: use the comparison and license register in sources; recheck selected version and dependencies before copying/installing. Sources: [S31](#s31), [S32](#s32), [S33](#s33), [S34](#s34), [S35](#s35), [S36](#s36).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S32

[GOV.UK Design System](https://design-system.service.gov.uk/); [error summary](https://design-system.service.gov.uk/components/error-summary/).

### S33

[Shopify Polaris references](https://shopify.dev/docs/api/polaris).

### S34

[Radix Primitives accessibility](https://www.radix-ui.com/primitives/docs/overview/accessibility).

### S31

[Carbon data-table guidelines](https://www.carbondesignsystem.com/building-blocks/core/components/data-table/guidelines).

### S35

[Carbon](https://github.com/carbon-design-system/carbon/blob/main/LICENSE); [GOV.UK Frontend](https://github.com/alphagov/govuk-frontend/blob/main/LICENSE.txt); [Radix Primitives](https://github.com/radix-ui/primitives/blob/main/LICENSE). Carbon: Apache-2.0; GOV.UK Frontend/Radix: MIT. Recheck exact versions, notices, assets and destination-license compatibility.

### S36

[Archived Polaris React LICENSE.md](https://github.com/Shopify/polaris-react-archive/blob/main/LICENSE.md). Archived Polaris React has Shopify-specific reuse restrictions; not unrestricted MIT.
