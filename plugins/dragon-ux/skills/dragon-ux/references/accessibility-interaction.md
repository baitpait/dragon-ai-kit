# Accessible interaction

Load affected headings for interactive UI; test actual operation when runnable.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Keyboard

<a id="a11y-03"></a>
### A11Y-03 — Keyboard and focus

**N/R**, SC 2.1.1 A, 2.1.2 A, 2.4.3 A, 2.4.7 AA, 2.4.11 AA

- Trigger: interactive content.
- Rule: support keyboard functionality except inherently path-dependent input, no keyboard trap, meaningful focus order, visible focus, and focused components not entirely hidden by author content. Full visibility is a stronger default, not the AA minimum.
- Example: modal manages entry/return focus and Escape per its pattern.
- Verification: Tab/Shift+Tab, activation, widget keys, close/reopen, and sticky overlays; inspect APG pattern applicability. Sources: [S10](#s10), [S11](#s11), [S08](#s08), [S21](#s21), [S01](#s01).

## Targets

<a id="a11y-06"></a>
### A11Y-06 — Pointer targets and dragging

**N**, SC 2.5.8 AA, 2.5.7 AA, 2.5.1 A, 2.5.2 A

- Trigger: pointer actions.
- Rule: targets are at least 24×24 CSS px or satisfy spacing, equivalent-control, inline, UA-control, or essential-presentation exceptions. Spacing uses 24px-diameter circles centered on undersized target bounds, not a blanket 24px gap. Provide a single-pointer alternative to dragging unless essential or UA-determined and unmodified. Multipoint/path-based gestures also need single-pointer operation without a path-based gesture unless essential (2.5.1). For single-pointer activation apply 2.5.2: no down-event activation, abort/undo, up reversal or an applicable essential exception.
- Example: move lesson item with buttons.
- Verification: measure hit regions/circle intersections and exercise alternative. Sources: [S05](#s05), [S24](#s24), [pointer gestures](https://www.w3.org/WAI/WCAG22/Understanding/pointer-gestures.html), [cancellation](https://www.w3.org/WAI/WCAG22/Understanding/pointer-cancellation.html).

## Authentication

<a id="a11y-07"></a>
### A11Y-07 — Accessible authentication and repeated entry

**N**, SC 3.3.8 AA, 3.3.7 A

- Trigger: login or multi-step entry.
- Rule: cognitive authentication tests require an alternative, assistance mechanism, object-recognition or personal-content exception; allow password managers and paste. Previously entered information in the same process is auto-populated/selectable except essential re-entry, security, or invalidated data.
- Example: paste a one-time code; retain billing details after validation.
- Verification: real login routes, manager/paste support, alternative flow and documented exceptions. Sources: [S07](#s07), [S23](#s23).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S10

[Understanding 2.1.1 Keyboard](https://www.w3.org/WAI/WCAG22/Understanding/keyboard.html); [2.1.1](https://www.w3.org/TR/WCAG22/#keyboard).

### S11

[Understanding 2.4.7 Focus Visible](https://www.w3.org/WAI/WCAG22/Understanding/focus-visible.html); [2.4.7](https://www.w3.org/TR/WCAG22/#focus-visible).

### S08

[Understanding 2.4.11 Focus Not Obscured Minimum](https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html); [2.4.11](https://www.w3.org/TR/WCAG22/#focus-not-obscured-minimum).

### S21

[WAI ARIA Authoring Practices patterns](https://www.w3.org/WAI/ARIA/apg/patterns/).

### S01

[WCAG 2.2 Recommendation](https://www.w3.org/TR/WCAG22/).

### S05

[Understanding 2.5.8 Target Size Minimum](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html); [2.5.8](https://www.w3.org/TR/WCAG22/#target-size-minimum).

### S24

[Understanding 2.5.7 Dragging Movements](https://www.w3.org/WAI/WCAG22/Understanding/dragging-movements.html); [2.5.7](https://www.w3.org/TR/WCAG22/#dragging-movements).

### S07

[Understanding 3.3.8 Accessible Authentication Minimum](https://www.w3.org/WAI/WCAG22/Understanding/accessible-authentication-minimum.html); [3.3.8](https://www.w3.org/TR/WCAG22/#accessible-authentication-minimum).

### S23

[Understanding 3.3.7 Redundant Entry](https://www.w3.org/WAI/WCAG22/Understanding/redundant-entry.html); [3.3.7](https://www.w3.org/TR/WCAG22/#redundant-entry).
