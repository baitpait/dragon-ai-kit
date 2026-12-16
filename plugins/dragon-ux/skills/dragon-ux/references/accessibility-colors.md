# Colors and brand

Load when color pairs, themes, visual indicators or brand contrast change.

Palette selection and visual proportions live in [color direction](color-direction.md); these criteria and A11Y-09 repairs remain authoritative. Decorative area ratios never override contrast requirements or justify conveying meaning by color alone.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Contrast

<a id="a11y-01"></a>
### A11Y-01 — Text contrast

**N**, SC 1.4.3 AA

- Trigger: text or background/state change.
- Rule: require 4.5:1 for normal text and 3:1 for large text: at least 18pt regular or 14pt bold (24 or about 18.67 CSS px). Exceptions cover logotypes, incidental/decorative/invisible text, inactive controls, and text in pictures with significant other visual content.
- Example: a brand button label is not exempt because the logo is.
- Verification: measure intended foreground/background pairs without rounding a subthreshold value into a pass; record font size/weight. Sources: [S03](#s03).

<a id="a11y-02"></a>
### A11Y-02 — Non-text contrast and color meaning

**N**, SC 1.4.11 AA and 1.4.1 A

- Trigger: controls, state indicators or graphics.
- Rule: required visual identification of controls/states and essential graphics needs 3:1 against adjacent colors; exceptions include inactive controls, unmodified UA appearance, and essential graphical presentation. Do not require every decorative border to pass. Color cannot be the sole means of conveying information.
- Example: add status text/icon to a red failed row.
- Verification: inspect actual adjacent colors and meaning across states, including selected/focus; do not assume text contrast proves component contrast. Sources: [S04](#s04), [S09](#s09).

## Brand

<a id="a11y-09"></a>
### A11Y-09 — Preserve brand while repairing pairs

**D**

- Trigger: measured contrast failure.
- Rule: try approved foregrounds first, then existing approved shades; if insufficient, compare perceptually close in-gamut variants using a documented space such as OKLCH. Preserve hue/role where feasible, vary lightness first and reduce chroma only as needed for gamut/contrast; select the closest passing candidate among the evaluated alternatives and record the method/candidate set. Do not claim a global optimum from a few samples. Preserve semantic role and compare visually; color distance alone cannot certify brand fit.
- Example: keep orange fill, switch white label to approved dark text.
- Verification: record original/proposed token values, pair, opacity/composited backdrop, ratio, criterion, state/theme, font and measurement method. Recheck hover/focus/active/error and light/dark themes; gradients/images require representative worst-case rendered regions. Screenshot antialias pixels are not the specified text color. Sources: [S03](#s03), [S04](#s04), [S60](#s60).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S03

[Understanding 1.4.3 Contrast Minimum](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html); [1.4.3](https://www.w3.org/TR/WCAG22/#contrast-minimum).

### S04

[Understanding 1.4.11 Non-text Contrast](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html); [1.4.11](https://www.w3.org/TR/WCAG22/#non-text-contrast).

### S09

[Understanding 1.4.1 Use of Color](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html); [1.4.1](https://www.w3.org/TR/WCAG22/#use-of-color).

### S60

[CSS Color 4: Oklab/OKLCH](https://www.w3.org/TR/css-color-4/#ok-lab). Standards draft; color representation does not certify brand fit or WCAG contrast.
