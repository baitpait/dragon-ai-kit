# Accessible content and layout

Use the affected headings; a scoped criterion result is not complete conformance.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Semantics

<a id="a11y-04"></a>
### A11Y-04 — Names, labels and relationships

**N**, SC 1.3.1 A, 3.3.2 A, 4.1.2 A

- Trigger: controls or structured content.
- Rule: expose meaningful names, roles, state/value and programmatic relationships; provide labels/instructions for input. Prefer native semantics.
- Example: icon-only close button has a name; table headers associate with cells.
- Verification: DOM/accessibility tree, accessible-name computation, keyboard and assistive-technology checks where available. A placeholder alone is not a durable visible label (project default). Sources: [S12](#s12), [S19](#s19), [S20](#s20).

## Reflow

<a id="a11y-05"></a>
### A11Y-05 — Resize, reflow and text spacing

**N**, SC 1.4.4/1.4.10/1.4.12 AA

- Trigger: layout/text.
- Rule: text resizes to 200% without loss, except captions/images of text. Reflow without two-dimensional scrolling at 320 CSS px width (vertical content) or 256 CSS px height (horizontal content), except genuinely two-dimensional content such as tables/maps; keep the exception local. Support overrides of line height 1.5, paragraph spacing 2, letter spacing .12 and word spacing .16 times font size without loss; apply only properties used by that language/script.
- Example: Arabic labels remain unclipped.
- Verification: actual resizing, 400% zoom from a 1280px viewport, and spacing overrides; token inspection alone cannot pass rendering. Sources: [S06](#s06), [S13](#s13), [S14](#s14).

## Motion

<a id="a11y-08"></a>
### A11Y-08 — Motion and optional AAA review

**N/D**

- Trigger: animation or requested enhanced review.
- Rule: avoid flashing effects and assess SC 2.3.1 A flash thresholds where relevant; reduced-motion alone does not address flashes. Apply SC 2.2.2 A pause/stop/hide for automatic moving/blinking/scrolling lasting over five seconds alongside other content unless essential; auto-updating information has its own pause/stop/hide or frequency-control condition. Optional AAA checks include interaction animation disablement (2.3.3, essential exception), text contrast 7:1 normal/4.5:1 large (1.4.6), 44px targets with exact exceptions (2.5.5), and focus appearance (2.4.13).
- Example: pause a moving lesson banner.
- Verification: test each selected criterion separately; do not label AAA defaults as AA failures. Sources: [S16](#s16), [S17](#s17), [S18](#s18), [S25](#s25), [S26](#s26), [flash thresholds](https://www.w3.org/WAI/WCAG22/Understanding/three-flashes-or-below-threshold.html).

## Claims

<a id="a11y-10"></a>
### A11Y-10 — Bound conformance claims

**N/D**

- Trigger: accessibility report.
- Rule: criterion-level results do not establish page/flow conformance; AA conformance includes all applicable A/AA criteria, full pages and complete processes. This catalog is not an exhaustive WCAG test suite.
- Example: “1.4.3 passes for the measured button” rather than “checkout is compliant.”
- Verification: report tested scope and unknowns; a full audit expands to applicable media alternatives, timing, language, orientation, hover content, input modalities, and other criteria. Sources: [S01](#s01).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S12

[Understanding 3.3.2 Labels or Instructions](https://www.w3.org/WAI/WCAG22/Understanding/labels-or-instructions.html); [3.3.2](https://www.w3.org/TR/WCAG22/#labels-or-instructions).

### S19

[Understanding 4.1.2 Name Role Value](https://www.w3.org/WAI/WCAG22/Understanding/name-role-value.html); [4.1.2](https://www.w3.org/TR/WCAG22/#name-role-value).

### S20

[Understanding 1.3.1 Info and Relationships](https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html); [1.3.1](https://www.w3.org/TR/WCAG22/#info-and-relationships).

### S06

[Understanding 1.4.10 Reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html); [1.4.10](https://www.w3.org/TR/WCAG22/#reflow).

### S13

[Understanding 1.4.4 Resize Text](https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html); [1.4.4](https://www.w3.org/TR/WCAG22/#resize-text).

### S14

[Understanding 1.4.12 Text Spacing](https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html); [1.4.12](https://www.w3.org/TR/WCAG22/#text-spacing).

### S16

[Understanding 2.2.2 Pause Stop Hide](https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html); [2.2.2](https://www.w3.org/TR/WCAG22/#pause-stop-hide).

### S17

[Understanding 2.3.3 Animation from Interactions](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html); [2.3.3](https://www.w3.org/TR/WCAG22/#animation-from-interactions).

### S18

[Understanding 1.4.6 Contrast Enhanced](https://www.w3.org/WAI/WCAG22/Understanding/contrast-enhanced.html); [1.4.6](https://www.w3.org/TR/WCAG22/#contrast-enhanced).

### S25

[Understanding 2.4.13 Focus Appearance](https://www.w3.org/WAI/WCAG22/Understanding/focus-appearance.html); [2.4.13](https://www.w3.org/TR/WCAG22/#focus-appearance).

### S26

[Understanding 2.5.5 Target Size Enhanced](https://www.w3.org/WAI/WCAG22/Understanding/target-size-enhanced.html); [2.5.5](https://www.w3.org/TR/WCAG22/#target-size-enhanced).

### S01

[WCAG 2.2 Recommendation](https://www.w3.org/TR/WCAG22/).
