#!/bin/bash
# اختبارات الذاكرة التلقائية (hooks/memory.sh و hooks/memory-archive.py).
# التشغيل: bash tests/memory-test.sh   (exit 0 = كله نجح)

cd "$(dirname "$0")/.." || exit 1
ROOT="$PWD"; HOOK="$ROOT/hooks/memory.sh"
pass=0; fail=0
ok()  { pass=$((pass+1)); }
bad() { fail=$((fail+1)); echo "❌ $1"; }
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
export TMPDIR="$W/tmp"; mkdir -p "$TMPDIR"
export DRAGON_REPORTS="$W/reports"
export HOME="$W/home"; mkdir -p "$HOME"
export DRAGON_LATEST_URL="file://$W/latest.json"; echo '{"version": "0.0.1"}' > "$W/latest.json"
unset CLAUDE_PROJECT_DIR CLAUDE_PLUGIN_ROOT

P="$W/shop"; mkdir -p "$P/app"; echo "<?php" > "$P/app/Order.php"
j() { python3 -c 'import json,sys;d=dict(a.split("=",1) for a in sys.argv[1:]);d={k:(v=="true" if v in("true","false") else v) for k,v in d.items()};print(json.dumps(d))' "$@"; }
run() { local mode="$1"; shift; j "$@" | bash "$HOOK" "$mode" 2>"$W/err" >"$W/out"; echo $?; }

echo "== بداية الجلسة بدون ذاكرة"
[ "$(run start session_id=s1 cwd="$P" source=startup)" = 0 ] && ok || bad "start لازم يرجع 0"
grep -q "أنشئها هلأ بدون ما تسأل" "$W/out" && ok || bad "لازم يطلب إنشاء الذاكرة"
grep -q "new-project/templates/memory" "$W/out" && ok || bad "لازم يدل على القوالب"
grep -q "AskUserQuestion" "$W/out" && ok || bad "لازم يذكّر الوكيل يسأل بالخيارات"
grep -q "مش على Git" "$W/out" && ok || bad "مشروع بدون Git لازم ينبّه"
G="$W/withgit"; mkdir -p "$G"; echo x > "$G/a.txt"; git -C "$G" init -q 2>/dev/null
run start session_id=sg cwd="$G" source=startup >/dev/null; grep -q "مش على Git" "$W/out" && bad "مشروع على Git ما لازم ينبّه" || ok

echo "== تعديل بدون توثيق ← ممنوع يخلّص"
sleep 1; echo "change" >> "$P/app/Order.php"
[ "$(run check session_id=s1 cwd="$P")" = 2 ] && ok || bad "check لازم يمنع (2) لما في تعديل بدون ذاكرة"
grep -q "حارس الذاكرة" "$W/err" && ok || bad "لازم يشرح السبب"
[ "$(run check session_id=s1 cwd="$P" stop_hook_active=true)" = 0 ] && ok || bad "stop_hook_active لازم يمرّق (بدون لف لا نهائي)"

echo "== بعد التوثيق ← مسموح"
mkdir -p "$P/docs/memory"; cp -r "$ROOT/new-project/templates/memory/." "$P/docs/memory/"
sleep 1; echo "- وصلنا" >> "$P/docs/memory/now.md"
[ "$(run check session_id=s1 cwd="$P")" = 0 ] && ok || bad "check لازم يسمح بعد تحديث now.md"

echo "== جلسة ثانية: الذاكرة بتنعرض"
echo "الخطوة الجاية: صلّح الفاتورة" >> "$P/docs/memory/now.md"
[ "$(run start session_id=s2 cwd="$P" source=startup)" = 0 ] && ok || bad "start الجلسة الثانية"
grep -q "صلّح الفاتورة" "$W/out" && ok || bad "now.md لازم ينعرض أول الجلسة"
grep -q "الفهرس" "$W/out" && ok || bad "INDEX.md لازم ينعرض"
run start session_id=s2 cwd="$P" source=compact >/dev/null; grep -q "انختصرت" "$W/out" && ok || bad "بعد الاختصار لازم ينبّه"

echo "== شجرة الذاكرة والشغل المقطوع"
mkdir -p "$P/docs/ai/delivery"; echo "# التسليمات" > "$P/docs/ai/delivery/README.md"; echo "باقي: الدفعة" > "$P/docs/ai/delivery/_progress.md"
run start session_id=s2b cwd="$P" source=startup >/dev/null
grep -q "شجرة ذاكرة" "$W/out" && ok || bad "لازم ينبّه على شجرة الذاكرة"
grep -q "docs/ai/delivery/_progress.md" "$W/out" && ok || bad "لازم يعرض الشغل المقطوع"

echo "== الذاكرة المتأخرة"
sleep 1; echo "# مواصفات" > "$P/docs/SPEC.md"
run start session_id=s2c cwd="$P" source=startup >/dev/null
grep -q "الذاكرة متأخرة" "$W/out" && ok || bad "لازم ينبّه إذا now.md أقدم من ملفات docs"
grep -q "docs/SPEC.md" "$W/out" && ok || bad "لازم يذكر الملف الأحدث"
grep -q "ما في ولا ملخص جلسة" "$W/out" && ok || bad "لازم ينبّه إذا ما في ملخص جلسات"
sleep 1; echo "- تحديث" >> "$P/docs/memory/now.md"; echo "# جلسة" > "$P/docs/memory/sessions/2026-12-21-x.md"
run start session_id=s2d cwd="$P" source=startup >/dev/null
grep -q "الذاكرة متأخرة" "$W/out" && bad "بعد التحديث ما لازم ينبّه" || ok
grep -q "ما في ولا ملخص جلسة" "$W/out" && bad "في ملخص جلسة، ما لازم ينبّه" || ok

echo "== فحص الإصدار"
v="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9.]*\)".*/\1/p' "$ROOT/.claude-plugin/plugin.json" | head -n1)"
grep -q "Dragon $v" "$W/out" && ok || bad "لازم يطبع الإصدار الحالي"
grep -q "Dragon قديم" "$W/out" && bad "الأحدث أقدم من الحالي، ما لازم ينبّه" || ok
rm -f "$HOME/.dragon/latest-version"; echo '{"version": "99.0.0"}' > "$W/latest.json"
run start session_id=s2e cwd="$P" source=startup >/dev/null
grep -q "Dragon قديم عندك: $v، والأحدث 99.0.0" "$W/out" && ok || bad "لازم ينبّه لما في إصدار أحدث"
echo '{"version": "100.0.0"}' > "$W/latest.json"
run start session_id=s2f cwd="$P" source=startup >/dev/null
grep -q "99.0.0" "$W/out" && ok || bad "لازم يستعمل الكاش ليوم (ما يفحص كل جلسة)"
DRAGON_NO_UPDATE_CHECK=1 bash "$HOOK" start < <(j session_id=s2g cwd="$P" source=startup) > "$W/out" 2>/dev/null
grep -q "Dragon قديم" "$W/out" && bad "DRAGON_NO_UPDATE_CHECK=1 لازم يوقف الفحص" || ok

echo "== جلسة بدون تعديل ← ما في منع"
run start session_id=s3 cwd="$P" source=startup >/dev/null
[ "$(run check session_id=s3 cwd="$P")" = 0 ] && ok || bad "بدون تعديلات لازم يسمح"

echo "== حد أقصى محاولتين"
run start session_id=s4 cwd="$P" source=startup >/dev/null; sleep 1; echo x >> "$P/app/Order.php"
a=$(run check session_id=s4 cwd="$P"); b=$(run check session_id=s4 cwd="$P"); c=$(run check session_id=s4 cwd="$P")
[ "$a$b$c" = "220" ] && ok || bad "المحاولات: المتوقع 220 والنتيجة $a$b$c"

echo "== الأرشيف الكامل وشيل الأسرار"
T="$W/transcript.jsonl"
cat > "$T" <<'EOF'
{"type":"user","timestamp":"2026-12-16T10:00:00Z","message":{"role":"user","content":"بدي نصلّح الفاتورة. DB_PASSWORD=Sup3rS3cret! و mysql://app:hunter22@127.0.0.1/shop"}}
{"type":"assistant","timestamp":"2026-12-16T10:00:03Z","message":{"role":"assistant","content":[{"type":"text","text":"تمام، ببلّش بتحليل الأثر."},{"type":"tool_use","name":"Bash","input":{"command":"mysql -udragon_test -h127.0.0.1 -P33999 -pTopSecret1 -e 'select 1'"}}]}}
{"type":"user","message":{"role":"user","content":[{"type":"tool_result","content":"key FAKE_GOOGLE and FAKE_ANTHROPIC"}]}}
EOF
# مفاتيح وهمية بتنبني وقت الاختبار، عشان ما تنكتب كاملة بالريبو
g="AIza""SyA1234567890abcdefghijklmnopqrstuv"; a="sk-""ant-abcdefghijklmnopqrstuvwxyz0123"
sed -i.bak "s/FAKE_GOOGLE/$g/; s/FAKE_ANTHROPIC/$a/" "$T" && rm -f "$T.bak"
[ "$(run archive session_id=s5 cwd="$P" transcript_path="$T")" = 0 ] && ok || bad "archive لازم يرجع 0"
A="$(ls "$DRAGON_REPORTS/shop/sessions/"*_s5.jsonl 2>/dev/null | head -n1)"
[ -n "$A" ] && ok || bad "ملف الأرشيف ما انعمل"
[ -f "${A%.jsonl}.md" ] && ok || bad "النسخة المقروءة ما انعملت"
grep -qE 'Sup3rS3cret|hunter22|TopSecret1|AIzaSyA123|sk-ant-abc' "$A" "${A%.jsonl}.md" && bad "في سر ظاهر بالأرشيف" || ok
grep -q "بدي نصلّح الفاتورة" "${A%.jsonl}.md" && ok || bad "كلام المستخدم لازم يكون بالأرشيف"
grep -q "P33999" "$A" && ok || bad "المنفذ لازم يضل ظاهر (مش سر)"
mode=$(stat -c %a "$A" 2>/dev/null || stat -f %Lp "$A"); [ "$mode" = 600 ] && ok || bad "صلاحية الأرشيف لازم 600 (هي $mode)"
echo '{"type":"user","message":{"role":"user","content":"رسالة جديدة"}}' >> "$T"
run archive session_id=s5 cwd="$P" transcript_path="$T" >/dev/null
[ "$(ls "$DRAGON_REPORTS/shop/sessions/"*_s5.jsonl | wc -l | tr -d ' ')" = 1 ] && ok || bad "نفس الجلسة لازم تضل بملف واحد"
grep -q "رسالة جديدة" "${A%.jsonl}.md" && ok || bad "الأرشيف لازم يتحدّث"

echo "== الإيقاف المقصود"
DRAGON_MEMORY_OFF=1 bash "$HOOK" check < <(j session_id=s4 cwd="$P") >/dev/null 2>&1; [ $? = 0 ] && ok || bad "DRAGON_MEMORY_OFF=1 لازم يوقف"

echo
echo "نجح: $pass · فشل: $fail"
[ "$fail" -eq 0 ]
