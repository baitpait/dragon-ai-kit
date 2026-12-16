# Product writing

For a tiny fix load only the relevant rule. For a flow review use relevant states. Use actual resources when changing copy; see localization for key/variable rules.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Labels

<a id="copy-01"></a>
### COPY-01 — Labels and helper text

**D**

- Trigger: field/instruction writing.
- Rule: use user vocabulary and specific labels; explain format, reason or constraints before input when useful. Do not repeat the label as helper text.
- Example: “Invoice reference” with a relevant format example.
- Verification: read in context, with assistive relationships from A11Y-04, and check glossary consistency. Sources: [S37](#s37), [S38](#s38).

## Actions

<a id="copy-02"></a>
### COPY-02 — Links and calls to action

**D**

- Trigger: navigation/action copy.
- Rule: name the destination or action and consequential object; distinguish links from actions. Avoid vague repeated “Click here” and ambiguous “Continue” when commitment occurs.
- Example: “Review payment” then “Pay ₪120.00.”
- Verification: visible/accessibility names agree in meaning and the promised outcome matches behavior. Sources: [S37](#s37), [S21](#s21).

## Recovery

<a id="copy-03"></a>
### COPY-03 — Errors and recovery

**N/D**, SC 3.3.1 A; placement is a default

- Trigger: validation or failure.
- Rule: identify the affected item and explain the error in text; provide a feasible correction when known. Put field errors next to fields; use linked summary for long/multiple-error forms where useful; retain valid input.
- Example: “Enter an amount no greater than the unpaid balance.”
- Verification: submit invalid values, follow summary links and retry; do not expose sensitive server details. Sources: [S27](#s27), [S28](#s28).

<a id="copy-04"></a>
### COPY-04 — Loading and uncertain outcomes

**D**

- Trigger: delayed action.
- Rule: distinguish not started, pending, completed and unknown. Explain safe next steps; block duplicate submission in the UI while also requiring backend duplicate protection for payments. A timeout does not prove failure. Classify a credible duplicate-payment path as P0 risk; distinguish synthetic reproduction or source-inferred risk from actual financial harm.
- Example: “We’re checking whether payment completed. Don’t submit again yet.”
- Verification: delayed response, lost connection and reconciliation; source-only review must flag unverified server behavior. Sources: [S29](#s29).

## Results

<a id="copy-05"></a>
### COPY-05 — Success and status

**N/D**, SC 4.1.3 AA

- Trigger: result update without focus change.
- Rule: communicate confirmed outcome, useful reference and next step; expose qualifying status messages programmatically without requiring focus.
- Example: payment receipt with transaction reference after confirmation, not merely after click.
- Verification: accessible status announcement, persistent receipt and server-confirmed state; avoid excessive live-region chatter. Sources: [S15](#s15).

<a id="copy-06"></a>
### COPY-06 — Empty states

**D**

- Trigger: no displayed content.
- Rule: distinguish first use, no matches, unavailable permission, and failed loading; offer relevant next action without inventing data.
- Example: “No invoices match these filters” with Clear filters.
- Verification: seed each state and check retained query and navigation. Sources: [S31](#s31).

## Consequences

<a id="copy-07"></a>
### COPY-07 — Confirmation and tone

**N/D**, SC 3.3.4 AA for qualifying legal/financial/data actions

- Trigger: consequential action.
- Rule: meet reversible, checked/correctable, or reviewed/confirmed submission provisions where applicable; choose proportionate confirmation or undo. State object, consequence and recovery; never shame users.
- Example: review recipient/currency/amount before payment; gentle, actionable learning feedback.
- Verification: cancel, correct, confirm and recover using safe data. Age-appropriate tone is a hypothesis to validate with appropriate research, not a universal reading-age claim. Sources: [S29](#s29), [S38](#s38).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S37

[GOV.UK writing guidelines](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/); [clear language](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/clear-language/); [effective links](https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/add-links/).

### S38

[DfE: Plain language](https://design.education.gov.uk/content-design/plain-language).

### S21

[WAI ARIA Authoring Practices patterns](https://www.w3.org/WAI/ARIA/apg/patterns/).

### S27

[Understanding 3.3.1 Error Identification](https://www.w3.org/WAI/WCAG22/Understanding/error-identification.html); [3.3.1](https://www.w3.org/TR/WCAG22/#error-identification).

### S28

[GOV.UK error summary](https://design-system.service.gov.uk/components/error-summary/).

### S29

[Understanding 3.3.4 Error Prevention](https://www.w3.org/WAI/WCAG22/Understanding/error-prevention-legal-financial-data.html); [3.3.4](https://www.w3.org/TR/WCAG22/#error-prevention-legal-financial-data).

### S15

[Understanding 4.1.3 Status Messages](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html); [4.1.3](https://www.w3.org/TR/WCAG22/#status-messages).

### S31

[Carbon data-table guidelines](https://www.carbondesignsystem.com/building-blocks/core/components/data-table/guidelines).
