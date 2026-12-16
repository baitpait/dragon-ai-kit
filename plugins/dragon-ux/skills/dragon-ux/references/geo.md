# AI discovery

Only relevant public facts/routes. Use [scoped modes](discovery-commands.md) for audit/plan/implement/validate. Report eligibility separately from observed indexing/citations. Refresh provider policies when making a policy decision; unavailable bodies remain unknown.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Policies

<a id="disc-05"></a>
### DISC-05 — Provider-specific AI controls

**P**

- Trigger: AI discovery policy.
- Rule: inspect current policies per provider; separate search access from training and user-triggered fetching. OpenAI distinguishes OAI-SearchBot, GPTBot and ChatGPT-User; search and training settings are independent. Google AI Search uses existing Search requirements and controls; special AI files/schema are not required. Do not prescribe `llms.txt` as a ranking/citation requirement.
- Example: allow search while declining training where supported.
- Verification: dated official policy, robots/CDN behavior and owner intent; Bing limitations are recorded in sources rather than inferred from another provider. Sources: [S50](#s50), [S51](#s51), [S52](#s52), [S53](#s53).

## Observations

<a id="disc-06"></a>
### DISC-06 — Observe citations separately from interaction tests

**D**

- Trigger: GEO evaluation.
- Rule: compare consistent public facts across authoritative pages and observable AI answers; record query, provider/surface, date, locale, answer, cited URLs and whether they support the claims. Agent navigation/tool execution is a separate test category.
- Example: correct product policy with an irrelevant citation still needs a citation-quality finding.
- Verification: preserve observation/provenance and variance across runs; no guaranteed indexing, retrieval, citations or causal uplift. Sources: [S50](#s50), [S51](#s51).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S50

[Google AI features and your website](https://developers.google.com/search/docs/appearance/ai-features).

### S51

[OpenAI crawler overview](https://developers.openai.com/api/docs/bots).

### S52

[Bing Webmaster Guidelines](https://www.bing.com/webmasters/help/webmaster-guidelines-30fba23a). Current body unavailable (JavaScript shell); verify rendered official guidance before policy changes.

### S53

[Bing Webmaster Blog: content controls](https://blogs.bing.com/webmaster/2023/9/Announcing-new-options-for-webmasters-to-control-usage-of-their-content-in-Bing-Chat/). Historical 2023 guidance, not proof of current Copilot semantics.
