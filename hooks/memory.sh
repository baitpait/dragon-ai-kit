#!/bin/bash
# ذاكرة Dragon التلقائية (بيت البرمجيات). بتشتغل لحالها، بدون ما حدا يطلب.
#
#   memory.sh start    ← SessionStart: بتعرض الذاكرة للوكيل أول الجلسة (وبعد كل اختصار)
#   memory.sh archive  ← PreCompact و SessionEnd و Stop: بتأرشف المحادثة كاملة، حرف حرف
#   memory.sh check    ← Stop: إذا الوكيل عدّل ملفات وما حدّث الذاكرة، ما بيخلّص قبل ما يحدّثها
#
# الذاكرة المرتبة: جوا المشروع بـ docs/memory/ (بتنحفظ مع الكود).
# الأرشيف الكامل: برّا المشروع بـ ~/dragon-reports/<اسم-المشروع>/sessions/ (ما بينرفع على أي ريبو).
# الأسرار بتنشال من الأرشيف قبل الحفظ.
#
# متغيرات اختيارية:
#   DRAGON_REPORTS      مكان التقارير (الافتراضي ~/dragon-reports)
#   DRAGON_MEMORY_OFF=1 إيقاف الذاكرة التلقائية لهالجلسة

mode="${1:-}"
input="$(cat)"
[ "${DRAGON_MEMORY_OFF:-0}" = "1" ] && exit 0

field() { # field <name> : قراءة حقل نصي من JSON الإدخال
  if command -v python3 >/dev/null 2>&1; then
    printf '%s' "$input" | python3 -c 'import json,sys
try: v=json.load(sys.stdin).get(sys.argv[1],"")
except Exception: v=""
print(str(v).lower() if isinstance(v,bool) else v)' "$1" 2>/dev/null
  else
    printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\{0,1\}\([^\",}]*\)\"\{0,1\}.*/\1/p" | head -n1
  fi
}

dir="${CLAUDE_PROJECT_DIR:-$(field cwd)}"
[ -n "$dir" ] && [ -d "$dir" ] || exit 0
mem="$dir/docs/memory"
session="$(field session_id)"; session="${session:-nosession}"
safe_session="$(printf '%s' "$session" | tr -c 'A-Za-z0-9_-' '_')"
marker="${TMPDIR:-/tmp}/dragon-mem-${safe_session}.start"
project="$(basename "$dir")"
reports="${DRAGON_REPORTS:-$HOME/dragon-reports}"
script_dir="$(cd "$(dirname "$0")" && pwd)"
plugin_root="${CLAUDE_PLUGIN_ROOT:-$(cd "$script_dir/.." && pwd)}"
templates="$plugin_root/new-project/templates/memory"
[ -d "$templates" ] || templates="$HOME/dragon-ai-kit/new-project/templates/memory"

show() { # show <file> <title> : عرض ملف بحد أقصى
  [ -f "$1" ] || return 0
  echo "----- $2 ($1) -----"
  head -c 12000 "$1"
  [ "$(wc -c <"$1")" -gt 12000 ] && echo "... (الملف أطول، اقرأه كامل إذا لزم)"
  echo
}

version_of() { # version_of <plugin.json>
  sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' "$1" 2>/dev/null | head -n1
}

check_version() {
  mine="$(version_of "$plugin_root/.claude-plugin/plugin.json")"
  [ -n "$mine" ] || return 0
  echo "🐉 Dragon $mine"
  [ "${DRAGON_NO_UPDATE_CHECK:-0}" = "1" ] && return 0
  cache_dir="$HOME/.dragon"; cache="$cache_dir/latest-version"
  if [ ! -s "$cache" ] || [ -n "$(find "$cache" -mtime +0 2>/dev/null)" ]; then
    mkdir -p "$cache_dir" 2>/dev/null
    url="${DRAGON_LATEST_URL:-https://raw.githubusercontent.com/baitpait/dragon-ai-kit/main/.claude-plugin/plugin.json}"
    latest_json="$(curl -fsS --max-time 3 "$url" 2>/dev/null)"
    latest="$(printf '%s' "$latest_json" | sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' | head -n1)"
    [ -n "$latest" ] && printf '%s\n' "$latest" > "$cache"
  fi
  latest="$(cat "$cache" 2>/dev/null)"
  [ -n "$latest" ] || return 0
  if [ "$latest" != "$mine" ] && [ "$(printf '%s\n%s\n' "$mine" "$latest" | sort -V | tail -n1)" = "$latest" ]; then
    echo "⬆️ Dragon قديم عندك: $mine، والأحدث $latest. **احكي هالسطر للمستخدم بأول ردّك** واسأله يحدّث بالخيارات: /plugin marketplace update baitpait (أو: cd ~/dragon-ai-kit && git pull)، وبعدين يسكّر Claude Code ويفتحه."
  fi
}

case "$mode" in
start)
  touch "$marker" 2>/dev/null
  source="$(field source)"
  check_version
  echo "🧠 ذاكرة Dragon لمشروع «$project»"
  if [ -d "$mem" ]; then
    show "$mem/INDEX.md" "الفهرس"
    show "$mem/now.md" "وين وصلنا"
    if [ -f "$mem/now.md" ]; then
      newer="$(find "$dir/docs" "$dir/CLAUDE.md" \( -path "$mem" -o -name doc_graph.md \) -prune -o -type f -newer "$mem/now.md" -print 2>/dev/null | head -n 3)"
      if [ -n "$newer" ]; then
        echo "⚠️ الذاكرة متأخرة: «وين وصلنا» (now.md) أقدم من ملفات تعدّلت بعده:"
        echo "$newer" | sed "s|^$dir/|  - |"
        echo "   حدّث now.md أول، قبل أي شغل جديد، واحكي للمستخدم إنها كانت متأخرة."
      fi
    fi
    nsess="$(ls -1 "$mem/sessions" 2>/dev/null | grep -vc '^TEMPLATE.md$')"
    [ "${nsess:-0}" = "0" ] && echo "⚠️ ما في ولا ملخص جلسة بـ docs/memory/sessions/. اكتب ملخص هالجلسة بآخرها."
    last="$(ls -1 "$mem/sessions" 2>/dev/null | sort | tail -n1)"
    [ -n "$last" ] && show "$mem/sessions/$last" "آخر جلسة"
  else
    echo "ما في ذاكرة لهالمشروع لسا. أنشئها هلأ بدون ما تسأل: انسخ القوالب من $templates/ إلى docs/memory/ وعبّيها من المشروع (README، وتاريخ Git، والكود)."
  fi
  if [ -n "$dir" ] && [ -d "$dir" ] && [ -n "$(ls -A "$dir" 2>/dev/null)" ] && ! git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
    echo "⚠️ المشروع مش على Git: ما في سجل للتعديلات ولا رجوع. احكي للمستخدم، وقبل أي تعديل اقترح ريبو خاص بموافقته (RUN.md القسم 1، البند 6)."
  fi
  if [ -d "$dir/docs/ai" ]; then
    echo "🌳 المشروع فيه شجرة ذاكرة (docs/ai/): قبل أي تعديل على قسم، اقرأ docs/ai/<القسم>/README.md واحكي شو قرأت."
    prog="$(find "$dir/docs/ai" -name _progress.md 2>/dev/null | sed "s|^$dir/||" | head -n 10)"
    [ -n "$prog" ] && { echo "⏸️ شغل مقطوع، اقرأه قبل ما تكمّل:"; echo "$prog" | sed 's/^/  - /'; }
  fi
  cat <<EOF
قواعد التوثيق التلقائي (إجبارية، بدون ما حدا يطلب):
- وثّق **وانت شغّال**، مش بالآخر: أي قرار ← decisions.md، أي تعديل ← changes.md، أي خطأ وسببه ← lessons.md، أي مشكلة لسا مفتوحة ← known-issues.md، أي ملف أو جزء مهم ← map.md.
- حدّث now.md بعد كل خطوة مهمة: شو انعمل، ووين وقفنا، والخطوة الجاية، والأسئلة المفتوحة.
- آخر الجلسة: ملخص بـ docs/memory/sessions/<التاريخ>-<موضوع>.md.
- ممنوع تكتب أسرار أو مفاتيح أو كلمات سر أو بيانات زبائن شخصية بالذاكرة. اكتب اسم المتغير أو المكان بس.
- المحادثة كاملة بتتأرشف لحالها برّا المشروع: $reports/$project/sessions/

🐉 Dragon: المستخدم ما لازم يعرف الأوامر. أي سؤال أو بوابة ✋ اسأله بأداة الأسئلة (AskUserQuestion) بخيارات يضغط عليها، والمقترح أول. وإذا طلبه عام («بدي أفحص»، «بدي أبلّش»)، ابدأ بمهارة dragon-start.
EOF
  [ "$source" = "compact" ] && echo "⚠️ المحادثة انختصرت هلأ. قبل أي إشي ثاني: حدّث now.md من الملخص، وإذا في تفاصيل ناقصة ارجع للأرشيف الكامل بـ $reports/$project/sessions/."
  exit 0
  ;;

archive)
  tp="$(field transcript_path)"
  [ -n "$tp" ] && [ -f "$tp" ] || exit 0
  out="$reports/$project/sessions"
  mkdir -p "$out" 2>/dev/null && chmod 700 "$reports" "$reports/$project" "$out" 2>/dev/null
  day="$(date +%Y-%m-%d)"
  base="$out/${day}_${safe_session}"
  # إذا الجلسة بلّشت بيوم سابق، خلّي نفس الملف
  existing="$(ls -1 "$out"/*_"${safe_session}".jsonl 2>/dev/null | head -n1)"
  [ -n "$existing" ] && base="${existing%.jsonl}"
  if command -v python3 >/dev/null 2>&1; then
    python3 "$script_dir/memory-archive.py" "$tp" "$base" 2>/dev/null || cp "$tp" "$base.jsonl"
  else
    cp "$tp" "$base.jsonl"
  fi
  chmod 600 "$base".* 2>/dev/null
  exit 0
  ;;

check)
  [ "$(field stop_hook_active)" = "true" ] && exit 0
  if [ ! -f "$marker" ]; then touch "$marker" 2>/dev/null; exit 0; fi
  counter="${marker%.start}.tries"
  tries="$(cat "$counter" 2>/dev/null || echo 0)"
  [ "$tries" -ge 2 ] && exit 0
  changed="$(find "$dir" \( -name .git -o -name node_modules -o -name vendor -o -name storage -o -name .next -o -name dist -o -name build -o -name .dragon-ux -o -path "$mem" -o -path "$dir/bootstrap/cache" \) -prune -o -type f -newer "$marker" -print 2>/dev/null | head -n 5)"
  [ -n "$changed" ] || exit 0
  if [ -f "$mem/now.md" ] && [ "$mem/now.md" -nt "$marker" ]; then exit 0; fi
  echo $((tries + 1)) > "$counter"
  {
    echo "🧠 حارس الذاكرة: عدّلت ملفات بالمشروع وما حدّثت الذاكرة."
    echo "ملفات تعدّلت، مثلًا:"; echo "$changed" | sed "s|^$dir/|  - |"
    if [ -d "$mem" ]; then
      echo "حدّث هلأ بدون ما تسأل: docs/memory/now.md (شو انعمل ووين وقفنا والخطوة الجاية)، و changes.md، وأي قرار أو درس أو مشكلة مفتوحة بملفها."
    else
      echo "أنشئ الذاكرة هلأ بدون ما تسأل: انسخ القوالب من $templates/ إلى docs/memory/ وعبّيها، وسجّل فيها هالتعديلات."
    fi
    echo "بدون أسرار أو مفاتيح أو بيانات زبائن شخصية."
  } >&2
  exit 2
  ;;
esac
exit 0
