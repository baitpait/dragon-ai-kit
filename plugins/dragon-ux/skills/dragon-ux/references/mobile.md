# Mobile behavior and responsive acceptance

Load for new layouts, redesign or responsive work. Existing [layout](layout.md), [target/keyboard](accessibility-interaction.md) and [reflow](accessibility-content.md) rules remain canonical. These additional rules make adaptations explicit; they do not redefine WCAG.

Inputs: main task and frequency, content extremes, device/input evidence, locale, navigation/state contracts and existing breakpoints. Read implementation, actual content and available rendered UI. `responsive`/`mobile-audit` reports by default; requested fixes permit scoped edits. Without a browser, provide source-backed risks and executable manual steps, never a “mobile passed” claim.

For reels/viewers, carousels, swipe/drag/wheel or changes to control behavior, load [input-aware controls](input-controls.md). Specify the input matrix as well as breakpoints: compact rendering alone does not establish phone usability.

### MOB-01 — Behavior before breakpoints

Trigger: Creating or changing a responsive component.

Rule: Specify compact, intermediate and wide behavior by task, not device brand. Start with compact priority; expand when content permits. Choose content-driven breakpoints. Record what reflows, moves, discloses or becomes locally scrollable and which state persists. Do not hide core tasks or shrink desktop controls to fit. Preserve meaningful DOM/reading order; prefer CSS over duplicated interactive trees.

Example: Catalog filters become a labeled disclosure/sheet with active chips and Apply/Cancel semantics; ERP comparisons retain table headers and local horizontal scrolling where necessary rather than automatically becoming unrelated cards. Side navigation may collapse; a small stable destination set may justify labeled bottom navigation, not every product.

Verification: Exercise open/closed/loading/error/empty states and cross a breakpoint while a panel is open. Confirm selection, Back restoration, focus and scroll. Compare expected transformations to observed behavior, not just screenshots.

Sources: [mobile navigation research](https://www.nngroup.com/articles/mobile-navigation-patterns/), [WCAG reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html).

### MOB-02 — Reach, acquisition and choice

Trigger: Positioning mobile actions and navigation.

Rule: Treat one-handed reach as a hypothesis varying with hand, device and posture. Keep frequent primary actions reachable without covering content; separate destructive actions from routine taps. Fitts's Law supports generous, nearby hit regions; Hick–Hyman supports clear grouping and discriminable choices, not an arbitrary maximum menu size. Recognition, feedback, error prevention and user control complement these heuristics. Prefer 44–48 CSS px hit areas for routine touch actions as a project default with space between them; this is not WCAG's AA threshold. Native points/dp are not interchangeable with CSS pixels. Apply A11Y-06 for normative 24 CSS px and exceptions; optional AAA 44 CSS px is separate.

Example: An 18 px pictogram can sit inside a 48 px named button. Children's answer controls may warrant even larger targets; a dense ERP still provides safe touch controls and labeled alternatives.

Verification: Measure actual clickable bounds and spacing, not the SVG alone; test adjacent taps, landscape and left/right-handed scenarios when real hardware is available. Without hardware, label reach judgments heuristic. No hover-only or swipe/drag-only essential actions; retain keyboard and single-pointer alternatives.

Sources: [Fitts](https://www.nngroup.com/articles/fitts-law/), [Hick–Hyman](https://www.nngroup.com/videos/hicks-law-long-menus/), [touch research](https://www.nngroup.com/articles/touch-target-size/), [AA target criterion](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html).

### MOB-03 — Viewport, keyboard and safe areas

Trigger: Sticky controls, full-height views, forms or overlays.

Rule: Account for browser chrome, orientation, safe-area insets and on-screen keyboards. Use appropriate svh/dvh with fallback, not unconditional 100vh. For edge-to-edge layouts use viewport-fit=cover only intentionally and add env(safe-area-inset-*) to base padding. Reserve space for sticky actions; allow them to yield if focus/content is obscured. Safe-area padding does not solve keyboard overlap. Use semantic input types, inputmode and autocomplete without disabling zoom or paste. Sheets/dialogs need names, keyboard dismissal, focus management and reachable actions.

Example: A payment field and its error remain visible while typing; a sticky Pay bar yields or scrolls into reach instead of covering the last field. RTL uses logical spacing; logos remain unmirrored while appropriate directional arrows adapt.

Verification: Test focus near the bottom, long errors, keyboard open/closed on a real device when available, short landscape, resize and overlay dismissal/focus return. Browser emulation alone does not verify physical keyboard/chrome/inset behavior. Record that limitation explicitly.

Sources: [environment variables](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/env), [viewport units](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/length), [focus not obscured](https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html).

### MOB-04 — Responsive verification gate

Trigger: Delivering a changed interface.

Rule: Verify affected tasks with real content, long Arabic/English strings, RTL/LTR, content enlargement, reduced motion and input modes. Project sample widths: 320, 390, 768 and 1280 CSS px plus the actual failing width and short landscape; they are coverage defaults, not proof for every device. Fluid grids need min-width:0 where appropriate, bounded media and readable type; clamp must still allow enlargement. Do not use overflow-x:hidden to conceal broken layout. Genuine two-dimensional content keeps scrolling local and accessible.

Example: A product card expands for a long Arabic title; its price and purchase action remain visible. Responsive source imagery preserves the subject rather than cropping essential information.

Verification: Record viewport/locale/state, document and component bounds, target hit regions, focus/overlay outcomes, selected image dimensions, and observed versus source-only status. Test 200% text resizing and applicable 320 CSS px reflow conditions separately. Check no functionality loss, horizontal page scroll, clipped decision text or motion dependence. Prioritize task blockers/accessibility before cosmetic differences; report unexecuted cases.

Sources: [reflow](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html), [resize text](https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html), [responsive images](https://web.dev/learn/design/responsive-images), [heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/).
