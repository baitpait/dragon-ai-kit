#!/bin/bash
# اختبارات tools/quick-check.sh على مشروع وهمي: بيمسك الملفات الممنوعة والروابط بدون حماية، وبيحترم --since.
cd "$(dirname "$0")/.." || exit 1
TOOL="$PWD/tools/quick-check.sh"; pass=0; fail=0
ok(){ pass=$((pass+1)); }; bad(){ fail=$((fail+1)); echo "❌ $1"; }
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/shop/routes" && cd "$T/shop" && git init -q
printf '<?php\nRoute::get("/allclient", [A::class,"x"]);\nRoute::middleware("auth:sanctum")->get("/me", fn()=>1);\n' > routes/api.php
echo x > backup.sql; echo '<phpunit><php></php></phpunit>' > phpunit.xml
git add -A && git -c user.email=t@example.com -c user.name=t commit -qm one; first="$(git rev-parse HEAD)"
echo 'y' > new.php; git add -A && git -c user.email=t@example.com -c user.name=t commit -qm two
DRAGON_REPORTS="$T/r" bash "$TOOL" >/dev/null 2>&1 && ok || bad "لازم يخلص بدون خطأ"
R="$(ls "$T"/r/shop/quick-check-*.md)"
grep -q "backup.sql" "$R" && ok || bad "ملف .sql بالـ Git لازم ينمسك"
grep -q '/allclient' "$R" && ok || bad "رابط بدون حماية لازم ينمسك"
grep -q '/me' "$R" && bad "رابط عليه auth ما لازم يطلع" || ok
grep -q "phpunit.xml ما بيحدد قاعدة اختبار" "$R" && ok || bad "phpunit بدون قاعدة اختبار لازم ينمسك"
DRAGON_REPORTS="$T/r2" bash "$TOOL" --since "$first" >/dev/null 2>&1
R2="$(ls "$T"/r2/shop/quick-check-*.md)"
sed -n '/الملفات اللي تغيّرت/,/^## /p' "$R2" | grep -q 'new.php' && ok || bad "--since لازم يعرض الملف الجديد"
sed -n '/الملفات اللي تغيّرت/,/^## /p' "$R2" | grep -q 'backup.sql' && bad "--since ما لازم يعرض ملف قديم" || ok
[ -z "$(git status --porcelain)" ] && ok || bad "ما لازم يغيّر إشي بالمشروع"
echo "نجح: $pass · فشل: $fail"; [ "$fail" -eq 0 ]
