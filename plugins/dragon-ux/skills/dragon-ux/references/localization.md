# Localization

Extract/sync use existing resource tooling and modify only authorized entries. Test mode is read-only. If conventions are absent, propose a small compatible structure; do not migrate the whole app. Identify draft versus reviewed translations.

Authority: N = normative criterion/format; P = provider guidance; R = research recommendation; D = project default. WAI Understanding/APG are informative. Source access: 2026-11-15. D choices are not external mandates.

## Resources

<a id="i18n-01"></a>
### I18N-01 — Resources and locale semantics

**D**

- Trigger: extract/sync/translation.
- Rule: follow existing JSON/ARB/equivalent tooling; reuse keys only when meaning/context match; preserve placeholder names/types, escaping and plural/select syntax. Use the project's locale formatter and plural engine, not concatenated fragments. Preserve source/target status and glossary; do not silently remove unmatched keys.
- Example: Arabic count cases use the engine's plural rules; amounts retain currency/precision.
- Verification: parser/build checks, missing/stale-key diff, zero/one/two/few/many/other where applicable, placeholder parity, dates/numbers and reviewed terminology. Sources: [S22](#s22), [S59](#s59).

## RTL

Practical Arabic/RTL checklist (mirroring, bidi, numbers, money, dates, fonts, writing style, search, test strings): [arabic.md](arabic.md).

<a id="i18n-02"></a>
### I18N-02 — RTL and actual rendering

**P/D**

- Trigger: RTL or mixed-direction UI.
- Rule: set language/direction semantically; use logical layout properties, isolate mixed-direction identifiers as appropriate, and mirror directional controls when their meaning requires it. Do not mirror logos or all icons automatically.
- Example: Arabic sentence containing an LTR invoice ID.
- Verification: Arabic glyph shaping, punctuation, focus/reading order, mixed IDs/URLs, long strings, fallback fonts, and actual narrow rendering. Source inspection cannot prove visual success. Sources: [S22](#s22), [S61](#s61).

## Language coverage

<a id="i18n-03"></a>
### I18N-03 — Open-ended language and script coverage

Trigger: Any locale, script, regional variant or multilingual user content is introduced or changed.

Rule: Accept any requested language; the examples and catalog are not a supported-language whitelist. Discover the project's actual BCP 47 locale, script and regional conventions rather than equating a language with one script or direction. Preserve Unicode, combining marks and grapheme clusters; no ASCII-only validation, UTF-16 slicing of visible characters or forced transliteration. Use existing ICU/CLDR-aware message and locale tooling, checking runtime locale support instead of silently formatting with the host default. Handle script-specific shaping, segmentation, line breaking, hyphenation and case behavior. CJK, Thai and Indic text must not rely on spaces between words; choose regional CJK glyphs appropriately. Use logical layout and applicable bidi isolation; vertical writing is conditional on an actual product need, not automatic for every East Asian locale.

Example: Hebrew/Persian RTL, Hindi/Bengali shaping, Thai segmentation, Japanese/Chinese/Korean wrapping, Greek/Cyrillic and accented Latin need different font and layout checks. Serbian may be Latin or Cyrillic. Turkish casing and locale collation must use the intended locale. Emoji/combining sequences remain intact. Discover suitable licensed faces outside the sample catalog when necessary; neither Noto nor any single font/runtime is guaranteed to cover every language.

Verification: Declare requested, configured, runtime-supported, translated/reviewed and rendered-tested locales separately. Check actual strings, native language names, fallback chains, missing glyphs, expansion, marks, names/addresses, numbering systems, date/time/calendar/time-zone/currency/plural behavior, locale search/sort and mixed user content. Preserve placeholders/keys. Test narrow layouts, zoom, keyboard/IME composition and accessible language declarations where relevant; do not submit/search prematurely during composition. Native-speaker review remains required for high-confidence wording. Missing fonts, locale data or reviewers must be reported explicitly; support in the workflow is not a claim that every language has passed testing.

Sources: [W3C scripts and direction](https://www.w3.org/International/questions/qa-scripts), [bidi markup](https://www.w3.org/International/articles/inline-bidi-markup/), [Unicode CLDR](https://cldr.unicode.org/), [Intl](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Intl), [font selection](fonts.md).

## Sources

Read external pages only for the current decision. Recheck time-sensitive provider/version/license details before changing policies or reusing code.

### S22

[W3C Internationalization: structural markup and RTL](https://www.w3.org/International/questions/qa-html-dir).

### S59

[ICU: Formatting Messages](https://unicode-org.github.io/icu/userguide/format_parse/messages/).

### S61

[W3C: Inline markup and bidirectional text](https://www.w3.org/International/articles/inline-bidi-markup/).
