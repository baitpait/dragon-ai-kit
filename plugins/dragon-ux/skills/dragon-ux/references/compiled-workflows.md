# Compiled decision workflows

## Offline knowledge and scope

Keep the existing workflows and IDs. The compiled database adds targeted retrieval, not permission to redesign or replace dependencies. Never open PDFs, `.build-inputs`, article bodies or compiler files during ordinary UI tasks. Source titles/page locators in records are provenance, not runtime reading instructions. Original files and internet are unnecessary for retrieval. A database/tool gap routes to [fallback core](../knowledge/core.md) and relevant existing references, never a broad source reread.

Use `node scripts/knowledge.mjs query request.json` from the skill folder. Inputs: task, component, product, platform, audience, density, accessibility, locale, framework, existingSystem, budget (minimal/standard/deep) or tokens. Metadata narrows candidates, then FTS and relationships rank them. English lexical classification is a deterministic convenience; the agent interprets multilingual intent and supplies component/product codes. A no-match is unknown, not a random style. Avoid queries for trivial edits whose rules are already active. `component ID`, `source ID`, `decide request.json` and `systems request.json` provide explicit drill-down. Starter component entries need target-specific/APG inspection; they are not fully implemented widgets.

Retrieval presets target 500/900/1800 estimated knowledge tokens, with a hard UTF-8 byte envelope at three bytes per estimated token. This is a disclosed proxy, not a guarantee about a model tokenizer or total context. Benchmarks separately measure o200k token counts. Do not add embeddings unless controlled results justify them. Reuse stable project decisions rather than retrieving them repeatedly; invalidate when relevant tokens/components/contracts change. No hidden persistent query cache is used.

## Compatible command surface

Native Claude uses `/dragon-ux:design`, `/dragon-ux:ux`, etc.; Codex selects the equivalent namespaced skill. These are agent workflows, not built-in shell commands. Existing aliases keep working.

| Entry | Scope/mode | Contract |
|---|---|---|
| design component/page/system | Name, context, goal, scope | Inspect reuse; task-sized layout/component/state/asset plan; requested implementation |
| design plan / plan | component/page/feature/role/app | Report/persist a plan only when saving requested; no implicit broad UI changes |
| design redesign / redesign | Named scope | Inventory and incremental migration, preserve functional contracts; honor explicit approval |
| design audit / audit | scope; mode quick/deep; fix none/safe/review | Report by default; safe mechanical changes only within requested files; consequential fixes reviewed |
| ux ia/userflow/writing | app/role/feature/task | Existing IA, flow and copy boundaries remain authoritative |
| design knowledge / knowledge | Query and budget | Read-only decision-ready retrieval, no source ingestion |
| design refine / polish | Named target | Correct observed/inferred issues without unrelated restyling |
| design illustrations / illustrations | search/add/recolor/audit | Inspect rights, chosen style and actual downloaded asset; add/recolor only when requested |
| design resume/status / resume/status | Project | Read checkpoint and actual file changes; never assume recorded commands succeeded |

Support user flags `--budget=minimal|standard|deep`, `--research=off|targeted|extended`, `--variants=1|2|3`, `--approval=auto|milestones` as workflow preferences. The local helper accepts their JSON equivalents, not arbitrary shell strings. Existing user authorization takes precedence: no repeated confirmation for already chosen imagery or an authorized full redesign. Ask one grounded 2–3-option question only for a genuinely unresolved material direction, or before substantial avoidable expansion outside scope. State rough cost uncertainty and a lean alternative. Routine changes use established conventions and proceed.

## Plan before broad implementation

Understand → IA/role flows → layout → component/state/assets → implement a representative slice → inspect → refine → expand. A tiny edit gets a few-line micro-plan, not a new design document. A large multi-role app inventories roles/permissions/jobs, shared entities, routes, cross-role handoffs, dependencies, risks and acceptance criteria. Phase shared tokens/primitives before route-specific variants. Reuse equivalent list/search/filter behavior through data/slots/configuration; do not abstract every wrapper or duplicate the same UI per role.

For each relevant container, specify parent bounds, padding, min/max, content/hug/fill/fixed sizing, alignment, wrapping, overflow and stacking. Flex/grid children often need min-size correction, not concealed content. Intentional portals/menus/dialogs have viewport and scroll-boundary contracts. Measure child containment, not only page overflow. Keep focus visible and scrolling accessible at compact widths, real enlarged content, all locales and dynamic data. A 200% font override is not a native zoom test.

For unfamiliar specialized products query compiled domain/system records first. Targeted current official research can inspect graphics-editor selection/layers/tools/undo, video timelines, CAD precision, ERP reconciliation or clinical workflows when necessary and authorized. Record verified conventions, terminology and limits, not copied trade dress. Offline behavior must explicitly identify unverified domain conventions; a fetched documentation homepage is not a reviewed interaction manual.

## Shortcut/state contracts

Inventory keyboard/mouse/touch/controller bindings with scope, conflicts, discoverability and alternatives. Model event → guard → transition → effects → visible feedback → focus/selection → recovery. Ctrl/Cmd+K opens and focuses a command palette; Escape returns focus; save shows saving/saved/error; selection updates count, bulk actions and announcements. Guard text-entry/IME, permissions, disabled state, modal scope, reserved OS/browser keys and remapping. Same state model serves all input paths; data changes with stale UI are blockers. Script checks inspect supplied contracts; browser/AT execution remains separate.

## Audit and deterministic helpers

`node scripts/workflow-tools.mjs audit request.json` combines token references/cycles, supplied state/shortcut contracts and existing contrast/alignment/overflow observations. Include actual evidence/viewport/locale and trustworthy geometry. A quick/deep label does not manufacture missing tests. Also inspect reuse/duplicate candidates, names/semantics, all relevant states, writing, IA, assets, loading and applicable public discovery using available project tools. Candidate duplicate values are not automatically bugs. `tokens request.json` checks semantic references. Runtime includes no crawler or full AST/accessibility engine; missing input is explicitly unknown.

Scores use configurable authored weights (default usability25/accessibility20/hierarchy15/interaction15/consistency10/responsiveness10/writing5), supplied ratings and explicit evidence. Unknown ratings yield no aggregate. P0/P1 functional, safety or accessibility findings block delivery even if a score is high. Output severity, actual file/component, impact, repro, fix, confidence/evidence and verification status; summarize first and drill down on demand. `fix:none` is default. `fix:safe` can apply explicitly listed hash-guarded whitespace-only JSON formatting; it cannot silently recolor/redesign. Other safe fixes use actual project tooling and retests, with scope stated. `fix:review` proposes consequential changes for approval.

## Durable resumption

For multi-phase work save `.dragon-ux/progress.json` outside the database with schema, goal, constraints, direction, role/flow IDs, completed/pending tasks, files, check artifacts, blockers and precise nextAction. `checkpoint` takes `{project,state}` and atomically updates at most 16KiB; no secrets, conversation dumps or raw research. Do not create state for a trivial edit. Update before long phases or context exhaustion.

`resume`/`status` takes `{project}` and rereads actual tracked-file hashes and Git status when available. Reconcile differences, invalidate affected results and rerun only necessary checks; do not trust a checkpoint alone. Restart prompt: “Use dragon-ux resume in this project. Read the checkpoint, reconcile actual files and continue the next incomplete authorized milestone.” A fresh-process test verifies file-level continuity; it does not guarantee autonomous agent execution across a timeout.

## Editable illustration workflow

Choose subject, tone, audience, family and colors before download. First-party Open Doodles/Open Peeps/Humaaans describe CC0 use; verify selected assets/current terms. unDraw has integration/redistribution restrictions; Storyset terms and attribution are asset/account-dependent and must be read. OpenMoji share-alike obligations remain separate. Do not scrape around blocked access. Prefer one coherent family and original/project assets when appropriate; ask only for unresolved consequential art direction.

`node scripts/illustrations.mjs audit|sanitize|recolor|add request.json` is offline and never downloads silently. Require URL, author, license/licenseURL, asset ID, retrieval date, local path, modification permission and attribution. The vendored strict XML parser plus a narrow SVG allowlist removes scripts/events, external references, style/embedded content, animation and unsupported elements; DOCTYPE/entities are rejected. It is not a universal SVG-feature-preserving sanitizer. Preserve viewBox and labels; recolor permitted literal fills/strokes to safe semantic tokens. Check actual rendering and contrast afterward. Add writes a scoped new asset and provenance record, refuses overwrite/escape, and may be used by a reusable `<img>`/framework wrapper with meaningful alt and variants. Do not copy brand marks into an illustration palette or claim licensing from a parser result.

## Explicit compilation only

The build commands and original inputs live outside this runtime. Compilation reviews source changes/conflicts, rebuilds indexes and runs benchmarks; normal design work never rewrites trusted knowledge from a web page. New records require original paraphrase, source/page or verified URL, evidence type, confidence, applicability and review date. Source retrieval/extraction, substantive review and validated design outcomes are distinct.
