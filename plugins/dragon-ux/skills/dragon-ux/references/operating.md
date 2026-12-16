# Skill operation

Only for invocation, authoring, packaging or efficiency troubleshooting. User intent and host permissions govern actual actions. Native syntax is documented in the repository README, outside the runtime package.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Invocation

<a id="wf-01"></a>
### WF-01 — Scope automatic activation

**D**

- Trigger: matching user-facing request.
- Rule: select only relevant workflow/reference headings and preserve task boundaries. Explicit invocation can request a scoped applicability assessment.
- Example: tiny Arabic label fix loads writing/i18n, not discovery.
- Verification: invocation cases in evals; backend-only changes do not trigger UI work. Sources: [S55](#s55), [S56](#s56).

## Packaging

<a id="pkg-01"></a>
### PKG-01 — Portable core, isolated extensions

**N/P/D**

- Trigger: phase 2 packaging.
- Rule: use a matching `dragon-ux` folder and `SKILL.md` with portable name/description frontmatter, relative references and no machine-specific paths. Keep Codex metadata and Claude-specific invocation controls separate from shared rules; no host-only shell expansion in the portable body.
- Example: one canonical rule reference set, tested in each client.
- Verification: portable frontmatter, relative file links, archive contents and actual host discovery; report unavailable hosts separately. Sources: [S54](#s54), [S55](#s55), [S56](#s56).

## Efficiency

<a id="eff-01"></a>
### EFF-01 — Load and report proportionally

**D**

- Trigger: any workflow.
- Rule: startup contains purpose, trigger boundary, evidence constraints and routing only; load selected references by task/heading rather than the entire catalog. Avoid repeated rules and repeated tool dumps.
- Example: narrow copy check emits the replacement and relevant verification.
- Verification: measure comparable small/large runs per eval protocol; count actual tokenizer/API usage when available, otherwise label UTF-8 bytes/characters as proxies and do not claim token savings. Sources: [S54](#s54), [S55](#s55).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S55

[OpenAI: Build skills](https://learn.chatgpt.com/docs/build-skills).

### S56

[Claude Code: Extend Claude with skills](https://code.claude.com/docs/en/skills).

### S54

[Agent Skills specification](https://agentskills.io/specification).
