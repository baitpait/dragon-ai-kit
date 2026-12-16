# Purposeful motion and animated components

Read when adding, changing or evaluating animation; a static interface needs no animation dependency. A request to make an app professional is not a request to animate everything. Existing A11Y-08 owns formal pause/motion criteria. Reduced-motion support is our project default, with optional AAA clearly separate from the AA baseline.

### MOTION-01 — Decide whether movement earns its place

Trigger: Motion is proposed or existing movement is reviewed.

Rule: State the task benefit, trigger, affected element, start/end state, interruption behavior and static/reduced alternative before choosing a tool. If no meaningful benefit exists, keep it static or remove the effect. Match motion to context and attention cost: enterprise data entry favors calm immediate feedback; children's lessons may use restrained explanatory motion with controls; gaming/luxury presentation may justify richer expression without slowing core tasks. Do not add default parallax, floating cards, animated backgrounds, cursor trails, text scrambling, marquee or confetti because a library offers them.

Example: A brief transition can explain which filter changed results; a decorative invoice-table reveal adds waiting without useful information. A learning diagram may animate a relationship with a static step-by-step alternative. Progress reflects real work, not an arbitrary timer or endlessly spinning substitute for error/recovery.

Verification: Identify the user benefit and compare the static version. Confirm content/actions are available without waiting, no essential meaning relies on movement alone, and effects do not replay unnecessarily on unrelated rerenders. Unknown benefit means no new animation, not speculative decoration.

Sources: [Motion accessibility](https://motion.dev/docs/react-accessibility), [WCAG interaction motion](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html), [layout expression](layout.md#lay-03).

### MOTION-02 — Match mechanism to interaction and lifecycle

Trigger: Implementing justified motion.

Rule: Choose by behavior: CSS transitions for simple local state feedback; CSS keyframes for a bounded sequence; Web Animations API for imperative playback/cancellation; an existing compatible engine for complex orchestration/layout/gestures; Lottie for a justified authored illustration with separately verified asset rights. Inspect installed versions/APIs. Keep one animation owner per property and component, clean up listeners/timelines on unmount, and handle rapid reversal, resize, reduced-preference changes and route interruption. Prefer transform/opacity when visually suitable, but measure actual cost; compositing is not free. Avoid transition:all, unnecessary layout thrashing, permanent will-change, blanket smooth scrolling and scroll hijacking. Do not move essential targets out from under users.

Example: A disclosure opens semantically and remains usable without animation; rapid toggling reverses/cancels prior work instead of queueing delayed state. A route transition preserves focus/scroll and real URL behavior. Staggered nonessential content is optional, short and never hides primary content if JavaScript fails. Duration/easing are role-based tokens, not one spring or numeric timing applied everywhere.

Verification: Test normal/reduced settings and changes during playback, keyboard/focus, rapid interactions, cancel/unmount, short/narrow screens and slow devices where available. Reduced mode removes nonessential travel, scale, parallax and looping decoration, with a static or gentle alternative that preserves meaning. Do not merely slow the same effect. Preserve completion logic without relying solely on animationend/transitionend, which may not fire if movement is disabled/cancelled. Apply A11Y-08 pause/stop rules and flash safeguards; reduced-motion alone is not full accessibility conformance. Record actual frame/layout/network evidence if measured; no unsupported 60fps claim.

Sources: [Web Animations API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Animations_API), [reduced-motion CSS](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@media/prefers-reduced-motion), [Motion accessibility](https://motion.dev/docs/react-accessibility), [accessibility criteria](accessibility-content.md#a11y-08).

### MOTION-03 — Treat animated libraries as candidates, not design systems

Trigger: Considering animation engines or ready-made animated components.

Rule: Start with the simplest existing implementation. For a richer need compare only relevant [catalog entries](../data/assets.json), including framework/API fit, source license, dependencies, semantics, reduced-motion behavior and incremental bytes. Motion and Anime.js are MIT engine candidates; GSAP has a custom license rather than blanket open-source terms. Magic UI's selected open-source components are distinct from Pro products. React Bits and Animate UI currently have Commons Clause restrictions; do not label them plain MIT or redistribute their component code as a skill/template pack. Verify exact version/component and transitive licenses before destination-project reuse. Lottie runtime permission does not license animation artwork.

Example: Vanilla HTML does not get React, Tailwind or Motion just to animate a button hover. A React app may adapt a narrowly selected compatible component, preserving existing tokens and accessible primitive behavior, instead of importing an entire showcase. Background and text effects are optional editorial choices, never automatic ERP defaults. Unverified Motion Primitives documentation/license is a research lead, not cleared code reuse.

Verification: Inspect actual component source, props, focus/ARIA/state behavior, dependency diff and emitted assets. Test reduced mode and lifecycle yourself; a polished demo or “accessible” claim does not pass the component. Copy no remote installer commands blindly. Network/license/tool gaps: implement a simple original/static alternative, report what remains unverified and do not claim installation success.

Sources: [catalog licenses](../data/assets.json), [Motion docs](https://motion.dev/docs/quick-start), [Anime.js](https://animejs.com/documentation/), [Magic UI](https://magicui.design/docs/components), [React Bits terms](https://raw.githubusercontent.com/DavidHDev/react-bits/main/LICENSE.md), [Animate UI terms](https://raw.githubusercontent.com/animate-ui/animate-ui/main/LICENSE.md).
