# Product decisions

Load Context for new/unclear tasks, Paths for flow changes, Hierarchy for ordering, Collections for filters/search/paging.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Context

<a id="ctx-01"></a>
### CTX-01 — Define the decision

**D**

- Trigger: new design or unclear improvement.
- Rule: record user, job, entry point, next decision, observable success, and constraints before selecting a pattern; distinguish observed facts from assumptions.
- Example: ERP clerk checks invoice recipient/amount before releasing payment.
- Verification: every proposed change explains which decision it supports; missing evidence is named. Sources: [S30](#s30), [S37](#s37).

<a id="ctx-03"></a>
### CTX-03 — Place navigation by need

**D**

- Trigger: navigation or action placement.
- Rule: put cross-product destinations in global navigation; task-specific actions near their object; infrequent low-consequence options in overflow. Frequency alone must not hide recovery, help, or a consequential action's meaning. Follow platform conventions and existing labels.
- Example: invoice filters local; company switcher global.
- Verification: keyboard/mobile users can locate main and recovery paths without guessing. Sources: [S21](#s21), [S30](#s30).

## Paths

<a id="ctx-02"></a>
### CTX-02 — Model paths and continuity

**D**

- Trigger: stateful flow.
- Rule: map relevant main, alternate, empty, loading, interrupted, error/recovery, and completed paths; preserve data and navigation context unless security requires clearing it.
- Example: catalog Back restores filters, page, scroll and focus when practical.
- Verification: a compact state/transition map and scenario checks cover applicable branches; mark genuinely irrelevant branches N/A. Sources: [S31](#s31), [S37](#s37).

## Hierarchy

<a id="hie-01"></a>
### HIE-01 — Order decision-critical information

**D/R**

- Trigger: competing messages/actions.
- Rule: define intended reading order; show facts needed for the next decision before commitment. Defer optional detail, not eligibility, cost or consequence.
- Example: price/availability in commerce, payable balance in ERP, current instruction in learning.
- Verification: compare visual order, DOM reading order and task walkthrough; test hypotheses with users when available. Sources: [S30](#s30).

<a id="hie-02"></a>
### HIE-02 — Choose representation by comparison task

**D**

- Trigger: a collection or metric.
- Rule: use tables for aligned multi-attribute comparison, lists for sequential scanning, cards for heterogeneous visual items, charts for relationships/trends, summaries for decision totals. Provide accessible underlying information for charts.
- Example: invoice table, product cards, lesson list.
- Verification: test a real comparison and narrow-screen rendering; do not replace all tables with cards by default. Sources: [S31](#s31), [S20](#s20), [S21](#s21).

## Collections

<a id="hie-03"></a>
### HIE-03 — Search, sort and filtering

**D**

- Trigger: collection discovery.
- Rule: choose facets from meaningful item attributes and user decisions; name sort order/default; show active filters and clear/reset behavior; distinguish no matches from no data and errors. Mobile drawers need accessible open/close/apply behavior and retained selections.
- Example: size/stock in commerce, due date/status in ERP, level/topic in learning.
- Verification: combine facets, change sort, get zero results, clear one/all, retry failure, and reopen mobile controls. Sources: [S31](#s31), [S21](#s21).

<a id="hie-04"></a>
### HIE-04 — Pagination and restored context

**D**

- Trigger: long or paged results.
- Rule: choose paging/load-more/virtualization from navigation and comparison needs; expose position/count when known, stable item identity and recoverable location. Use navigable state for shareable public filters where appropriate; avoid sensitive state in URLs.
- Example: invoice detail Back returns to the selected row.
- Verification: next/previous, refresh, Back, deep link, changed results, and keyboard focus; crawl behavior belongs to DISC-02. Sources: [S31](#s31), [S43](#s43).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S30

[NN/g: Progressive Disclosure](https://www.nngroup.com/articles/progressive-disclosure/).

### S37

[GOV.UK writing guidelines](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/); [clear language](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/clear-language/); [effective links](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/add-links/).

### S21

[WAI ARIA Authoring Practices patterns](https://www.w3.org/WAI/ARIA/apg/patterns/).

### S31

[Carbon data-table guidelines](https://www.carbondesignsystem.com/building-blocks/core/components/data-table/guidelines).

### S20

[Understanding 1.3.1 Info and Relationships](https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html); [1.3.1](https://www.w3.org/TR/WCAG22/#info-and-relationships).

### S43

[Google pagination and incremental loading](https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading).
