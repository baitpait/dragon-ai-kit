# Evidence and reporting

Use for audits, unavailable checks, hierarchy/analytics interpretation or consequential tests.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Modes

<a id="evd-01"></a>
### EVD-01 — State the evidence mode

**D**

- Trigger: any conclusion.
- Rule: label screenshot, source-review, live-test, analytics/user-study, or unavailable evidence. State artifact/version, viewport, locale, theme, environment, method and limits.
- Example: screenshot can show clipped text but cannot prove keyboard order.
- Verification: each finding links a reproducible observation; source-inferred behavior is not reported as executed. Sources: [S01](#s01).

## Observations

<a id="evd-02"></a>
### EVD-02 — Separate proposals from observed behavior

**D**

- Trigger: hierarchy overlay or analytics claim.
- Rule: proposed reading order is a hypothesis; observed clicks, scrolls or eye tracking require metric, instrument, sample size/unit, period and task/segment. Separate correlation from causation.
- Example: a numbered overlay is not a heatmap.
- Verification: no fabricated percentages, users or gaze; experiments state baseline, success metric and limitations. Sources: [S30](#s30).

## Safe tests

<a id="evd-03"></a>
### EVD-03 — Safe interactions and privacy

**D**

- Trigger: payment, deletion, permission or personal data.
- Rule: use synthetic data/sandbox for consequential tests; minimize and redact captured private information; verify role/permission states without expanding access. Treat unavailable server guarantees as unknown.
- Example: simulated duplicate-payment requests, not real transfers.
- Verification: environment and fixture identity recorded, no live charge/send/delete, authorization boundaries respected. Sources: [S29](#s29).

## Reporting

Use a compact finding record:

```text
P1 | A11Y-03 | verified/source-review/live-test as applicable
Where: route/component or file:line; artifact/build
Problem/user impact: observed barrier or clearly labeled inference
Fix: smallest scoped change (recommendation if review-only)
Verify: expected → observed, or not run with reason
Context: criterion/level, viewport/zoom, locale, theme/state, environment
Evidence: method/tool, artifact, measurement/sample and limitations
```

Use P0 for immediate task/data harm, P1 for task blockers/accessibility barriers, P2 for material comprehension/discovery/performance issues and P3 for refinements. Rank within severity by consequence, breadth, confidence and effort; do not trade away a blocker for an easy cosmetic improvement. Statuses distinguish verified, inferred, recommendation, untested/unknown and N/A. Include changed files only when changes occurred. Keep exhaustive passing checks and logs in artifacts rather than the default report.

For a large flow show the tested path, for example `prepare → review → submit [FAILED: response lost] → reconcile [untested] → receipt [untested]`. Report the failed step without pretending later steps ran. If a runtime is absent, give the useful source findings and concrete next checks. For a tiny change, the replacement and relevant verification/limitation are sufficient.

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S01

[WCAG 2.2 Recommendation](https://www.w3.org/TR/WCAG22/).

### S30

[NN/g: Progressive Disclosure](https://www.nngroup.com/articles/progressive-disclosure/).

### S29

[Understanding 3.3.4 Error Prevention](https://www.w3.org/WAI/WCAG22/Understanding/error-prevention-legal-financial-data.html); [3.3.4](https://www.w3.org/TR/WCAG22/#error-prevention-legal-financial-data).
