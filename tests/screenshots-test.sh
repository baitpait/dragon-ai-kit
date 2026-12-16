#!/bin/bash
# اختبارات أمان tools/screenshots.mjs: محلي أو تجريبي بس (بدون ما يحتاج Playwright).
cd "$(dirname "$0")/.." || exit 1
pass=0; fail=0; T="tools/screenshots.mjs"
exp(){ node "$T" "${@:2}" >/dev/null 2>&1; got=$?; if [ "$got" = "$1" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "❌ المتوقع $1 والنتيجة $got ← ${*:2}"; fi; }
exp 1 https://example.com /
exp 1 https://shop.example.com / --allow-host shop.example.com
exp 1 https://staging.example.com /
exp 1 not-a-url
exp 1
echo "نجح: $pass · فشل: $fail"; [ "$fail" -eq 0 ]
