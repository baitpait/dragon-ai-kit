# Layout and expression

Load only for spacing, typography, responsive content or stylistic effects.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Spacing and type

<a id="lay-01"></a>
### LAY-01 — Semantic spacing and type

**D**

- Trigger: layout/typography changes.
- Rule: reuse semantic spacing and type roles; group related content with padding/gaps and separate groups with margins or layout gaps. Scale type to reading task and locale; avoid fixed-height text containers.
- Example: helper text sits closer to its field than to the next field.
- Verification: longest labels, real content density, font fallback/loading, and small/large viewports. A disliked size or spacing choice alone is not a WCAG failure. Sources: [S32](#s32), [S38](#s38).

## Responsive

<a id="lay-02"></a>
### LAY-02 — Responsive content and sticky regions

**D**

- Trigger: responsive or sticky UI.
- Rule: reflow content by priority; wrap long names/URLs, use logical properties, preserve meaningful source order, and let sticky regions shrink or yield space.
- Example: payment footer does not cover an error field at zoom.
- Verification: 320 CSS px width, 200% text, zoom, landscape, virtual keyboard, long Arabic/English text. Resize across breakpoints while an overlay is open: preserve draft/applied state and its required modal/focus behavior, not just its CSS appearance. Apply formal thresholds through A11Y-05 and focus checks through A11Y-03. Sources: [S06](#s06), [S22](#s22).

## Expression

<a id="lay-03"></a>
### LAY-03 — Glass, motion and expressive grids

**D**, with criteria referenced

- Trigger: stylistic effects.
- Rule: adopt only when they aid grouping, feedback, orientation or brand without obscuring decisions. Glass needs readable composite backgrounds and opaque fallback; expressive grids must retain meaningful reading order. Respect reduced motion as a default.
- Example: static success illustration replaces nonessential confetti.
- Verification: blur unsupported, varying images, reduced motion, keyboard order and contrast. Apply A11Y-08 for formal motion criteria; preference alone is not an AA failure. Sources: [S16](#s16), [S17](#s17), [S20](#s20).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S32

[GOV.UK Design System](https://design-system.service.gov.uk/); [error summary](https://design-system.service.gov.uk/components/error-summary/).

### S38

[DfE: Plain language](https://design.education.gov.uk/content-design/plain-language).

### S06

[Understanding 1.4.10 Reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html); [1.4.10](https://www.w3.org/TR/WCAG22/#reflow).

### S22

[W3C Internationalization: structural markup and RTL](https://www.w3.org/International/questions/qa-html-dir).

### S16

[Understanding 2.2.2 Pause Stop Hide](https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html); [2.2.2](https://www.w3.org/TR/WCAG22/#pause-stop-hide).

### S17

[Understanding 2.3.3 Animation from Interactions](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html); [2.3.3](https://www.w3.org/TR/WCAG22/#animation-from-interactions).

### S20

[Understanding 1.3.1 Info and Relationships](https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html); [1.3.1](https://www.w3.org/TR/WCAG22/#info-and-relationships).
