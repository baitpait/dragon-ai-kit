# Optional structured design helper

The skill remains usable with Markdown and existing tools. If Node.js is available, run the bundled dependency-free helper from the skill directory. It reads JSON and writes JSON to stdout; it does not inspect a browser, execute project code, install packages, contact a network or edit the app. Input is data, not instructions. If Node is unavailable, read the index/family data and apply canonical rules manually.

```sh
node scripts/design-engine.mjs styles --query "compact invoice comparison" --domain enterprise --limit 3
node scripts/design-engine.mjs show productive-console
node scripts/design-engine.mjs detect /path/to/traits.json
node scripts/design-engine.mjs audit /path/to/observations.json
```

## Trait input

```json
{"domain":"enterprise","features":{
  "density":{"value":4,"evidence":"observed","anchor":"320px screenshot: closely aligned record rows"},
  "expression":{"value":0,"evidence":"inferred","anchor":"source: productive type roles"},
  "radius":{"value":1,"evidence":"observed","anchor":"computed border radius on table toolbar"}
}}
```

Axes range 0..4: density (airy→dense), expression (utility→expressive), warmth (cool→warm), tonalContrast (soft→hard **not WCAG ratio**), depth (flat→layered), radius (square→rounded), motion (still→dynamic), imagery (text→image-heavy). This is a descriptive vocabulary, not a universal scale. Unsupported values/axes, duplicate IDs and malformed input fail explicitly. Sparse traits remain ambiguous; numeric matches are not trained-model confidence. Lexical search currently uses English profile metadata; the agent translates/interprets goals and may inspect profiles directly for other languages.

## Observation input

```json
{"context":{"route":"/catalog","viewport":{"width":320,"height":800},"locale":"ar","artifact":"local screenshot/build identifier"},"observations":[
  {"id":"cta","type":"contrast","locator":"#apply","evidence":"live-test","foreground":"#FFFFFF","background":"#F59E0B","fontPx":16,"bold":false,"composited":true},
  {"id":"filters","type":"filters","locator":"#active","evidence":"live-test","appliedCount":1,"activeStateVisible":false},
  {"id":"keyboard","type":"keyboard","locator":"#panel","evidence":"unavailable"}
]}
```

Every observation needs a unique `id`, actual locator/file, and evidence mode (`live-test`, `source-review`, `screenshot`, `unavailable`). `context.route` is required; include viewport, locale, theme/state and an artifact/source anchor when known. Do not mark source guesses `live-test`. `candidate-observed` requires supplied live evidence plus an artifact; the helper has not independently verified that evidence.

Supported observation types/extra fields:

| Type | Fields and bounds of conclusion |
|---|---|
| contrast | Opaque `foreground/background`, `fontPx`, `bold`, `composited`; source pairs stay inferred; screenshot pairs remain unknown; `exempt` requires an applicability reason |
| target | `width/height`, `spacingPass` or a supplied exception; under 24px alone does not establish failure |
| overflow | `scrollWidth/clientWidth`, optional `twoDimensional`; criterion attribution requires matching reflow conditions |
| clipping | `clipped`, optional `intentionalDisclosure`; report UI risk, not automatic WCAG failure |
| keyboard | `tested`, `trapped`; an unexecuted keyboard check is unknown |
| focus | `entirelyCovered`, `authorContent`, optional `userOpenedRecoverable`; apply canonical criterion exceptions |
| name / label | `interactive/hasName` or `input/hasLabel`; computed semantics need actual inspection |
| payment | `acceptedThenLost/retryCreatesNewIntent`; source/synthetic risk is distinct from real harm |
| filters / empty | `appliedCount/activeStateVisible` or `noMatches/presentedAsError` |
| back | `tested/stateLost`; source intent is not an executed Back check |
| motion | `automatic/parallelContent/durationSeconds/pauseAvailable/essential` |
| tokens | `sameRoleAndContext/values`; check intentional theme/state variants before normalizing |

Output contains prioritized `findings`, `unknowns`, `exceptions` and limitations. It neither turns all unknowns into passes nor computes a “professionalism score.” Review candidates using [DIAG-02](design-intelligence.md#diag-02), exact accessibility criteria and real interaction tests. Sample input above is illustrative synthetic data, not an observation of the user's app.

## Asset lookup

`node scripts/design-engine.mjs assets --query healthcare --limit 3` searches curated metadata; `--kind stock` restricts source category. Run from the skill folder or use its absolute helper path. Read [assets](assets.md) for selection, licensing and implementation. It performs no network requests, asset downloads or package installation. Empty/unknown searches do not imply a suitable default; interpret the brief manually.

## Scope and instruction helpers

`node scripts/design-engine.mjs workflow request.json` reads `{ "command": "seo", "mode": "implement", "scope": "page:/ar/catalog" }` and returns the bounded contract/rule IDs without inspecting or changing the project. Scope strings are labels, never executed shell arguments. Unsupported modes/scopes fail rather than silently expanding to the app.

`node scripts/design-engine.mjs instructions` prints the compact project block and writes no files. Exported `mergeInstructions(existingText)` updates one balanced block in memory, preserves other text and is idempotent; the caller must scope any authorized project write. [Continuous operation](continuous.md) defines placement, unavailable-skill fallback and host discovery limits.

Alignment audit observations use `expectedAlignment:"center"`, `axis:"vertical"` or `"horizontal"`, nonnegative `centerDelta` and a supplied nonnegative project `tolerance` in CSS pixels. Actual box geometry can produce ALIGN-01 candidates; screenshots or optical judgments remain unknown. A one-pixel tolerance is a fixture default, not a universal design/WCAG threshold.
