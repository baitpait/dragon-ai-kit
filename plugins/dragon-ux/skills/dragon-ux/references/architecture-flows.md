# Information architecture and user flows

IA organizes information and relationships; navigation exposes paths. Flows model actions/system transitions. Load for new/changed features, navigation, roles or requested IA/flow work; a minor component edit needs a local contract only.

## Command grammar and boundaries

`ia [generate|review|improve|document] [task:NAME|feature:NAME|role:NAME|app]`

`userflow [generate|review|improve|test] [task:NAME|feature:NAME|role:NAME|app]`

Default generate; omitted scope is the current evidenced task, not the whole app. Names may be natural language. Infer from context before asking. Claude plugin examples: `/dragon-ux:ia task:create-invoice`, `/dragon-ux:userflow review role:accountant`. Codex selects `dragon-ux:ia` or `dragon-ux:userflow`, followed by the same text. Bare `/ia` is not the namespaced plugin command.

Read routes, entities/content, navigation, permissions, components/API contracts and available usage evidence. Generate/review/document outputs do not write files by default; explicit save requests permit scoped documents. Improve proposes changes unless UI implementation is requested. Test uses safe authorized synthetic interactions, not real payments/messages or permission mutations. Missing tools means source-backed proposals/manual scenarios and explicit unexecuted status.

<a id="ia-01"></a>
### IA-01 — Scoped architecture and findability

Trigger: IA command or information organization/navigation change.

Rule: Inventory observed routes/entities/labels, goals and role access first. Keep stable identifiers and distinguish observed/proposed nodes. Task scope covers required objects/screens; feature covers boundaries/dependencies; role covers permitted responsibilities; app covers route families and cross-feature relationships. Hidden navigation is not authorization. Find orphan/duplicate concepts, inconsistent labels, alternative entries and useful cross-links. Prefer task evidence and conventions over a generic sidebar template.

Example: Accountant → Billing → Invoices → Invoice detail → Create payment. Payment belongs to invoice context, with a permitted Payments cross-link; server authorization remains required.

Verification: Output node table (ID, label, parent, route/entity, role/access, observed/proposed, flow IDs), rationale and affected consumers. Validate labels/categories with findability/tree tasks and users when available; otherwise label the walkthrough heuristic. Check destinations, role restrictions, locale labels, deep links and migration impact. Do not invent analytics or tested success.

Sources: [IA versus navigation](https://www.nngroup.com/articles/ia-vs-navigation/), [tree testing](https://www.nngroup.com/articles/tree-testing/), [context](product.md).

<a id="flow-01"></a>
### FLOW-01 — Traceable actions, states and recovery

Trigger: Userflow command or changed sequence/state contract.

Rule: Map goal, role, preconditions and entries; each step has action, system response, decision/guard and next state. Cover applicable validation, denied/expired permission, loading, empty, failure, interruption/resume, alternate route, cancel/Back, retry and completion/receipt. Consequential retries preserve operation identity and reconcile ambiguous outcomes. Mark irrelevant branches N/A with reasons. Link steps to IA node IDs, real routes/components, responsive behavior and acceptance checks. Wireframes describe proposed structure, not observed behavior.

Example: Draft → validate → permission check → submit → pending → receipt. Lost response triggers reconciliation using the same intent, not a second charge; denied access has a safe permitted destination.

Verification: Output step/transition table, edge-case scenarios and implementation checklist. Optional Mermaid uses stable IDs, quoted labels and guards; render-check if tools exist, otherwise mark syntax unexecuted. Compare graph to handlers/routes and separately execute safe branches. Identify dead ends and simplification opportunities; a diagram is not a tested flow.

Sources: [task analysis](https://www.nngroup.com/articles/task-analysis/), [continuity](product.md#ctx-02), [recovery](writing.md), [safe tests](evidence.md).

## Connected implementation

Trace `invoice-detail` → `pay-review` → `PaymentSummary` → mobile stacked summary → keyboard/error association → synthetic accepted/lost/retry test. Public product detail may add canonical, localized links, visible facts and eligible structured data; private payment has no public indexing work. App scope summarizes route families and prioritizes task slices, not every permutation. Avoid new documents for a single spacing edit.
