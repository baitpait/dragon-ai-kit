#!/bin/bash
# حارس الاختبارات لبيت البرمجيات (Stop hook).
# لما Claude يخلص شغله، إذا عدّل ملفات بالمشروع، بيشغّل اختبارات المشروع.
# إذا فشلت، بيرجّع Claude يصلّحها (exit 2). أقصى 3 محاولات بالجلسة عشان ما يعلق.
#
# بيشتغل بس بالمشاريع اللي فيها ملف: .claude/test-command
# (سطر واحد فيه أمر الاختبار، مثلًا: npm test  أو  php artisan test)

input="$(cat)"

# 1) منع التكرار اللانهائي
echo "$input" | grep -qE '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0

# 2) مجلد المشروع
dir="${CLAUDE_PROJECT_DIR:-}"
if [ -z "$dir" ]; then
  dir="$(echo "$input" | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
fi
[ -n "$dir" ] && [ -d "$dir" ] || exit 0

# 3) المشروع لازم يكون مفعّل للحارس
cmd_file="$dir/.claude/test-command"
[ -f "$cmd_file" ] || exit 0
test_cmd="$(grep -v '^[[:space:]]*#' "$cmd_file" | grep -v '^[[:space:]]*$' | head -n1)"
[ -n "$test_cmd" ] || exit 0

# 4) بس إذا في تعديلات (ما في داعي نشغّل الاختبارات بعد أسئلة أو قراءة)
if git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  [ -n "$(git -C "$dir" status --porcelain -- . ':(exclude).claude' 2>/dev/null)" ] || exit 0
fi

# 5) عدّاد المحاولات لكل جلسة
session="$(echo "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
counter="${TMPDIR:-/tmp}/baitpait-tests-${session:-nosession}"
tries="$(cat "$counter" 2>/dev/null || echo 0)"
if [ "$tries" -ge 3 ]; then
  rm -f "$counter"
  exit 0
fi

# 6) شغّل الاختبارات
out="${TMPDIR:-/tmp}/baitpait-tests-out-$$.txt"
( cd "$dir" && bash -c "$test_cmd" ) >"$out" 2>&1
status=$?

if [ $status -eq 0 ]; then
  rm -f "$counter" "$out"
  exit 0
fi

echo $((tries + 1)) > "$counter"
{
  echo "⛔ حارس الاختبارات: الاختبارات فشلت بعد تعديلاتك (المحاولة $((tries + 1)) من 3)."
  echo "الأمر: $test_cmd"
  echo "آخر سطور النتيجة:"
  tail -n 60 "$out"
  echo ""
  echo "صلّح السبب الحقيقي للفشل. ممنوع تحذف أو تعطّل أو تعدّل اختبار عشان يمر بدون ما تفهم السبب وتخبر المستخدم."
} >&2
rm -f "$out"
exit 2
