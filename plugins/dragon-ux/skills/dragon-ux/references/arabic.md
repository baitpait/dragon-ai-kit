# Arabic and RTL in practice

Use with [localization](localization.md) (I18N-01..03) whenever the UI has Arabic, any RTL language, or mixed Arabic/Latin content. This file is the practical checklist; localization.md holds the general rules. For ready code, messages and tests, see the Dragon kit `kits/arabic-ux/` (Laravel lang files, phone and Arabic-search helpers, scenario tests, JS helpers).

## AR-01 — Direction setup

- Set `lang="ar" dir="rtl"` on `<html>` (or on the region that is Arabic). Never fake RTL with `text-align: right` alone.
- Use logical CSS only: `margin-inline-start/end`, `padding-inline-*`, `inset-inline-*`, `border-inline-*`, `text-align: start/end`. Tailwind: `ms-* me-* ps-* pe-* start-* end-*`, and `rtl:`/`ltr:` variants only for true exceptions.
- Flex and grid follow direction automatically; do not add `flex-row-reverse` for RTL. Absolute positions, transforms (`translateX`) and animations do **not** flip: check each one.
- Components from libraries: confirm their RTL support (drawers, sliders, date pickers, carousels, tooltips, toasts).

## AR-02 — What mirrors and what does not

| Mirror in RTL | Do **not** mirror |
| --- | --- |
| Back/forward/next/previous arrows, chevrons in lists and breadcrumbs | Clocks, refresh/undo circular arrows that mean time |
| Reply, send, logout/login, "open in", indent/outdent | Media play/pause/forward (they follow the tape direction) |
| Progress bars and steppers (start on the right) | Checkmarks, plus, close, search magnifier |
| Sliders/ranges, carousels, swipe direction | Logos, brand marks, real-world objects (a phone, a cart is optional) |
| Drawer side, tooltip arrow side, toast side | Charts with numeric time axes (keep the convention your audience reads; label clearly) |
| Text-with-icon order ("icon then label" stays at the start) | Phone numbers, emails, URLs, codes, math, latin brand names |

## AR-03 — Mixed direction (bidi)

- Wrap embedded LTR values (invoice IDs, phone numbers, emails, URLs, code, SKUs) in `<bdi>` or `dir="ltr"` with `unicode-bidi: isolate`. Example bug: `+970 59…` becomes `59… 970+`.
- Inputs for phone, email, URL, IBAN, codes: `dir="ltr"` on the input, label stays RTL. Use `inputmode="tel"`/`"numeric"`/`"email"` and the right `autocomplete`.
- User-generated text of unknown direction: `dir="auto"` (or `unicode-bidi: plaintext`) on the element showing it.
- Punctuation at the edges of mixed text is the most common visible bug (`!` or `.` on the wrong side). Test with real mixed strings.
- Ellipsis truncation must happen at the visual end of RTL text; test long Arabic names and mixed names.

## AR-04 — Numbers, money and dates

- Pick one numeral policy per product and apply it everywhere (most Palestinian and Levantine business UIs use Western digits 0-9 with Arabic text). **Accept** Arabic-Indic (٠-٩) and Persian (۰-۹) digits in every input and normalize them on the server.
- Decimal separator: accept `.` `٫` and `,` where unambiguous; store exact decimals (never floats) for money.
- Always show the currency with the amount. In Palestine the common currencies are ₪ (ILS), JOD (دينار) and USD ($). Keep one consistent placement (for example `120 ₪`), and keep the amount and symbol together (`white-space: nowrap`).
- Dates: be explicit. Numeric `16/12/2026` is ambiguous across audiences; prefer `16 كانون الأول 2026` or `16-12-2026` with a documented format. Levantine month names (كانون الثاني، شباط، آذار…) are expected in Palestine, Jordan, Syria and Lebanon; Egyptian/Gulf audiences usually read يناير، فبراير… Use `Intl.DateTimeFormat`/ICU with the right locale (`ar-PS`, `ar-JO`, `ar-EG`, `ar-SA`) instead of hand-built strings.
- Time zone for Palestine is `Asia/Hebron` (or `Asia/Gaza`), with daylight-saving changes: test bookings and reports around the switch dates.
- Plurals: Arabic has six plural forms (zero, one, two, few, many, other). Use the i18n engine's plural rules, never `count == 1 ? … : …`.

## AR-05 — Fonts and type

- Good UI families with Arabic and Latin: IBM Plex Sans Arabic, Noto Sans Arabic, Cairo, Tajawal, Almarai, Readex Pro. Reading-heavy: Noto Naskh Arabic. Pick by the product's identity, test with real text.
- Arabic usually needs about 1-2px larger size than Latin at the same visual weight, and a taller line-height (about 1.6-1.8 for body).
- Never apply `letter-spacing`, `text-transform: uppercase` or synthetic italics to Arabic: they break joining and look wrong. Use weight or color for emphasis.
- Check diacritics are not clipped (tight `line-height`, `overflow: hidden` on buttons/badges).
- Subset and preload only what is used; Arabic fonts are large.
- Exports (PDF, Excel, images): confirm the generator shapes Arabic (joined letters, right order). Many PDF/image libraries do not; test with a real invoice.

## AR-06 — Writing style for Arabic UI

- Simple Modern Standard Arabic for product UI; colloquial only when the brand voice is deliberately local (marketing, chat bots). Do not mix both in one screen.
- Short, direct verbs for buttons: «احفظ»، «أرسل»، «ادفع 120 ₪»، not «تم الحفظ» on a button.
- Avoid literal translations: «حدث خطأ ما» says nothing; say what happened and what to do (see the Dragon messages catalog).
- Address the user in a gender-neutral way where possible (imperatives often work; or plural/neutral phrasing), unless the product knows and uses the user's preferred form.
- Keep terms consistent: one word per concept across the product (for example «الطلب» not «الطلبية» in one place and «الأوردر» in another).
- Errors next to the field, in plain words, with the fix; never «الحقل غير صالح».

## AR-07 — Search and matching

- Normalize for search and comparison (not for display): remove diacritics and tatweel, unify أ/إ/آ → ا, ى → ي, ة → ه, digits → Western. Store a normalized search column; normalize the query the same way.
- Escape `%` and `_` in LIKE searches.
- Names: do not reject hamza, diacritics, spaces, or one-letter parts; do not force first/last name splits that do not fit Arabic names (bin/ibn, Abu, Al-).

## AR-08 — Test strings (use real ones)

- Long: «مؤسسة بيت البرمجيات وتكنولوجيا المعلومات للحلول المتكاملة»
- Mixed: «فاتورة رقم INV-2026-0042 بقيمة 1,250.50 ₪»
- Phone and email inside Arabic: «اتصل على ‎+970590000001 أو info@example.com»
- Diacritics: «مُصْطَفَى»، tatweel: «مـصـطـفـى»
- Arabic digits: «١٢٠٫٥»، percent: «٪٢٠»
- Questions and exclamations at the end: «هل تريد الحذف؟» «تم!»

Verification: render at 360px and desktop, RTL and LTR, final and fallback fonts, 200% text; check icons, progress direction, truncation, punctuation, focus order (keyboard Tab moves right-to-left), screen-reader reading order, and exports. Source inspection alone cannot prove RTL correctness.
