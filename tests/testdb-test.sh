#!/bin/bash
# اختبارات tools/test-db.sh بـ docker وهمي (ما بيشغّل أي سيرفر حقيقي).
cd "$(dirname "$0")/.." || exit 1
TOOL="$PWD/tools/test-db.sh"; pass=0; fail=0
ok(){ pass=$((pass+1)); }; bad(){ fail=$((fail+1)); echo "❌ $1"; }
S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT
export HOME="$S/home" DOCKER_LOG="$S/log" DOCKER_STATE="$S/state"; mkdir -p "$HOME" "$S/myshop" "$S/bin"
cat > "$S/bin/docker" <<'D'
#!/bin/bash
echo "$@" >> "$DOCKER_LOG"
case "$1" in
 info) exit 0;;
 ps) [ -f "$DOCKER_STATE" ] && echo dragon-testdb-myshop-mysql; exit 0;;
 run) touch "$DOCKER_STATE"; echo id;;
 exec) case "$*" in *"SHOW DATABASES"*) printf 'information_schema\nperformance_schema\nmyshop_test\n%s' "${EXTRA_DB:-}";; esac; exit 0;;
 inspect) echo 1;;
 port) echo "3306/tcp -> 127.0.0.1:33999";;
esac
D
chmod +x "$S/bin/docker"; export PATH="$S/bin:$PATH"; cd "$S/myshop"

bash "$TOOL" up mysql >/dev/null 2>&1 && ok || bad "up لازم ينجح"
grep -q -- '-p 127.0.0.1:33999:3306' "$DOCKER_LOG" && ok || bad "لازم يربط على 127.0.0.1 والمنفذ المعزول بس"
grep -q 'MYSQL_RANDOM_ROOT_PASSWORD=yes' "$DOCKER_LOG" && ok || bad "root لازم يكون عشوائي ومش مستعمل"
grep -qE -- '-u ?root|--user=root' "$DOCKER_LOG" && bad "ممنوع أي استعمال لـ root" || ok
grep -q -- '--tmpfs' "$DOCKER_LOG" && ok || bad "البيانات لازم تكون بالذاكرة"
[ "$(stat -c %a "$HOME/.dragon/testdb/myshop.env" 2>/dev/null || stat -f %Lp "$HOME/.dragon/testdb/myshop.env")" = 600 ] && ok || bad "ملف الإعدادات لازم 600"
out="$(bash "$TOOL" up mysql 2>&1)"; echo "$out" | grep -q 'موجود' && ok || bad "up مرتين ما لازم يعمل سيرفر ثاني"
bash "$TOOL" check >/dev/null 2>&1 && ok || bad "check لازم ينجح مع قواعد تجريبية بس"
EXTRA_DB=real_shop bash "$TOOL" check >/dev/null 2>&1 && bad "check لازم يوقف لما يظهر قاعدة حقيقية" || ok
out="$(bash "$TOOL" env 2>&1)"; echo "$out" | grep -q "$(grep ^PASS= "$HOME/.dragon/testdb/myshop.env" | cut -d= -f2)" && bad "كلمة السر انطبعت" || ok
grep -q '^DB_HOST=127.0.0.1$' .env.testing && grep -q '^DB_PORT=33999$' .env.testing && grep -q '^DB_SOCKET=$' .env.testing && ok || bad ".env.testing ناقص"
bash "$TOOL" env .env >/dev/null 2>&1 && bad "ممنوع يكتب على .env" || ok
DRAGON_TESTDB_PROJECT=other DRAGON_TESTDB_PORT=3306 bash "$TOOL" up mysql >/dev/null 2>&1 && bad "المنفذ 3306 لازم يكون ممنوع" || ok
DRAGON_TESTDB_PROJECT=other DRAGON_TESTDB_PORT=5432 bash "$TOOL" up postgres >/dev/null 2>&1 && bad "المنفذ 5432 لازم يكون ممنوع" || ok
echo | bash "$TOOL" down >/dev/null 2>&1 && bad "down بدون إنسان لازم يرفض" || ok
grep -q 'rm -f' "$DOCKER_LOG" && bad "ما لازم ينحذف إشي بدون تأكيد" || ok
echo; echo "نجح: $pass · فشل: $fail"; [ "$fail" -eq 0 ]
